```gate
language: pl
reviewer_a: workflow reviewA:pl 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:pl 2026-12-09 (pedagogy and completeness)
reviewer_c: workflow checkC:pl 2026-12-09 (post-migration check of the migration material only: linguistic accuracy and evidence honesty)
independent: yes
resolver: workflow resolver:pl 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 15
findings_b: 14
applied: 28
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 14
evidence_sources_unreachable: 2
evidence_tags_upgraded: 81
evidence_claims_corrected: 13
q2_check: 11 sampled, 0 errors, upgrades stand
```

# Polish (pl): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/pl.md` (the map) and the interim `docs/curriculum/notes/pl.md`, whose
pronunciation and frequency sections are now `docs/curriculum/phonology/pl.md` and
`docs/curriculum/frequency/pl.md`. Changes made after the reviews are listed at the end
("Post-review changes").

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Polish and no Polish linguist checked any of this work, and none is promised.**
Where the AI reviewers could not settle a point, it is logged below with status `owner` (an owner decision or later check is needed), not hidden.

**What the resolver checked independently today** (so decisions do not rest on the reviewers'
word alone):
- `MasteryRule.swift` header, `FeedProving.swift` header and `QuestionType` in `Models.swift`
  [V-doc]: they say what B1, B2 and B8 report (recognition, recall and a productive use for
  grammar; recognition-only concepts on recognition alone; Say it proves nothing; question
  types multipleChoice, fillBlank, trueFalse, translation).
- `docs/languages/pl.md` §2.1 (pool captions primary, FrequencyWords sixth as a word-form check,
  "never decide a placement alone") and `vocabulary-frequency-plan.md` §1.2 row A (database right
  "Medium") and §1.3(6) ("Do not use … raw FrequencyWords (forms only, uncleaned)") [V-doc]: B3
  and B11 are accurate.
- `ConceptTaxonomy.swift` [V-doc]: a single French array with `recognitionOnlyIds`; no
  per-language loading in the file (B12(1) is accurate).
- Ranks recounted from `pl_full.txt` [V computed, today]: *powinieneś* 412, *powinienem* 464,
  *powinien* 563, *powinnam* 648 (B12(2) is accurate); *żeby* 77, *zanim* 249, *dopóki* 484.
- Polish-language claims in A1–A12 and A15 were checked against the resolver's own knowledge
  [I]; no reference grammar, PRG or PSO document was opened by anyone in this pass.
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/pl.md` reports OK
  (225 concepts; 61/45/45/33/24/17; 226 after the migration); a script confirmed 225 notes blocks whose ids, levels,
  categories and order match the implementation list exactly, with no duplicates.

---

## Reviewer A (linguistic accuracy)

Reference inventory used: PSO certificate levels and the PRG programmes from memory [I], not
opened; one web search on the 2026 RJP spelling changes (gov.pl and tvp.info results).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `numbers-time`, `genitive-after-quantities`, `numerals-and-case` | major | The numeral rule "1 agrees; 2–4 plural; 5+ genitive" is false for compounds: numbers ending in 2–4 (22–24, 32–34…) take the nominative plural; 12–14 and compounds ending in 1 (21, 31) take the genitive. The grader would mark correct prices and ages wrong. | applied |
| A2 | notes | `past-tense-gender` | major | "-a- → -e- in some 1sg/2sg" misplaces the alternation: *mieć*-type verbs keep *-a-* except before the virile *-li* (*mieli*); also *ą*/*ę* (*wziął*, *wzięła*) and *ó*/*o* (*mógł*, *mogła*). | applied |
| A3 | notes, map | `reflexive-sie`, `sie-and-clitic-placement` | major | Clause-final *się* is listed as an error and *się* is called second-position. Clause-final *się* after the verb is grammatical and frequent; *się* is not a strict second-position clitic. | applied |
| A4 | notes §3 (now phonology), map | `stress-exceptions-and-variation`, `reading-aloud-standard` | major | Careful stress of the conditional plural (*-libyśmy*, *-libyście*) is on the fourth syllable from the end, not the antepenultimate; `reading-aloud-standard` would teach the error. | applied |
| A5 | map | `ordinals-and-dates`, `days-months-seasons`, `numbers-time` | major | Dates wait until B1 although A1 needs *data urodzenia* and clock times as ordinal chunks; dates are A1–A2 survival content in the certificate tradition [I]. | applied |
| A6 | notes | `conditional-full` | minor | "Mobile *by* attaching to *że*, *gdy*, *jak*" conflates the always-solid conjunctions *żeby*, *aby*, *gdyby*, *jakby* with the mobile conditional *by*, which the 2026 rules write apart after other conjunctions (example *czy by*). | applied |
| A7 | map, notes | `nasal-vowels`, `nasal-vowel-variants` | minor | The map row says "n or m before stops" (velar [ŋ] in *ręka*, [ɲ] before *ć*); the "3pl vs 3sg" final *-ą*/*-a* pair does not exist in Polish verbs. | applied |
| A8 | map | `virile-plural` | minor | "Adjectives in -i (dobrzy, mili)": *dobrzy* ends in *-y*; after *rz*, *c*, *dz* the spelling is *-y*. | applied |
| A9 | map | `prefix-figurative-meanings` | minor | *rozpłakać się* is inchoative, not "doing enough or too much". | applied |
| A10 | map | `typing-polish-diacritics` | minor | *ź* is right Alt + x, not Alt plus its base letter; the notes say so, the map does not. | applied |
| A11 | notes | `directions-vocab`, `holidays-and-customs-vocab`, `case-system-intro`, `motion-to-places` | minor | (a) *w lewo* / *na lewo* do differ (direction vs side/location); (b) the capitalisation error line clashes with the block's own list; (c) *kim/czym* listed twice, locative should be *o kim/o czym*; (d) a garbled clause in `motion-to-places`. | applied |
| A12 | map, notes | `two-way-prepositions` | minor | *w* + accusative presented as the general directional partner of *w* + locative; direction into most places is *do* + genitive, *w* + accusative only in chunks. | applied |
| A13 | map | `pan-pani-formal`, `zeby-clauses`, `passive-and-impersonal`, `aspect-in-narrative-and-commands` | minor | Complete target-language sentences in map descriptions break `can-do.md` §3. | applied |
| A14 | map | evidence-tags line; judgement calls 1, 3, 5 | minor | "Needs native verification", "a native reviewer checks", "confirm with teachers" contradict the AI-only rule. | applied |
| A15 | map, notes §1 (now the map's completeness checklist) | G13, G14/G15 completeness | minor | Gaps: the comparative correlative *im … tym*; the posture and placement pairs *stać*/*stawiać*, *leżeć*/*kłaść*, *wisieć*/*wieszać*; the partitive genitive (only an error note). (Applied in part: (a) and (c) as asked, (b) folded into `two-way-prepositions`; log 5.) | applied |

**Reviewer A overall:** sound map; five majors (A1–A5); no blocker; PASS WITH OPEN ITEMS after the
majors are fixed, until PRG and PSO are actually read.

---

## Reviewer B (pedagogy and completeness)

Independent licence re-check at the source today: FrequencyWords README ("MIT License for
code. CC-by-sa-4.0 for content."), LICENSE (MIT, "Copyright (c) 2016 Hermit Dave"), `pl_full.txt`
(1,491,400 lines, 237,307,833 tokens; ranks and coverage figures reproduced), CC BY-SA 4.0
legal code §3(b) and §4(b), the NKJP pages and the Morfeusz licence page: all quotes accurate.
Mechanical checks: `validate.py` OK; 225 blocks, one per id; every §1 id exists; spot checks of
G8, G10, G13, G14, G25, G27, S3 and V1 hold.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | mastery lines, most entries | major | Mastery lines are bare ("rubric", "SRS", "75%") and cannot be checked against the engine; they rely on item types the app lacks (AXB, dictation, free-writing, read-aloud); A1 lines ask for free writing against the map's "free typing from A2"; ad hoc 70–80% thresholds differ from `MasteryRule`'s ~85% earn line with recognition, recall and a productive use on two days. (Applied by one convention covering all 225 lines plus rewrites of the contradicting lines; per-block productive frames: log 6, owner.) | applied |
| B2 | notes, map | recognition-only declarations (11 concepts) | major | Concepts counted for level-up have recognition- or comprehension-only mastery without being declared recognition-only (`diminutives`, `passive-and-nominal-style`, `iterative-verbs-and-aspect-nuance`, `colloquial-syntax`, `everyday-spoken-forms`, `informal-messages`, `everyday-slang-and-loans`, `feminine-titles-and-forms`, `colloquial-lexicon`, `strong-language-awareness`, `regions-and-regional-languages`), so they could never be mastered. | applied |
| B3 | notes §4 (now frequency) | primary source | major | FrequencyWords as PRIMARY contradicts `docs/languages/pl.md` §2.1 (pool captions first; FrequencyWords a word-form check) and `vocabulary-frequency-plan.md` §1.3(6), with no reconciliation; Lexique is not a precedent (it is lemmatised and cleaned). The licence claim itself is correct. | applied |
| B4 | map | A1 rows `directions-vocab`, `numbers-time`, `days-months-seasons`, `simple-online-posts` | major | A1 concepts need forms taught later with no prerequisite or chunk note: `directions-vocab` (*obok*, *za*, *przed* with their cases), `numbers-time` (ordinal clock times), `days-months-seasons` (date dictation; *w* + accusative without `accusative-singular`), `simple-online-posts` deferring to an A2 concept for diacritics. | applied |
| B5 | map | `passive-and-impersonal`, `passive-participles` | major | Prerequisite inversion: passives are produced at `passive-and-impersonal` before `passive-participles`, which depends on it, teaches participle formation. | applied |
| B6 | map, notes | review promises; `penultimate-stress` | major | Native reviewer, teachers and community speakers are promised; "teacher-model comparison" as mastery. | applied |
| B7 | map | descriptions with clause-level examples | major | Clause-level examples in descriptions that ship in the bundle (Polish is pro-drop, so these are sentences): `to-jest-and-instrumental-chunks`, `accusative-singular`, `genitive-of-negation`, `zeby-clauses`, and others. | applied |
| B8 | notes (pronunciation entries; now also phonology) | scoring of pronunciation concepts | minor | Mastery by ASR transcript match, while Say it proves nothing and transcript match mostly measures spelling bias. | applied |
| B9 | map | frequency-first rule 2; `subordinators-basic` | minor | The rule claims *żeby* (rank 77) is taught early, but no A1–A2 concept carries it, not even the same-subject purpose chunk. | applied |
| B10 | map | prerequisites of `adverbs-from-adjectives`, `pan-pani-formal` | minor | `adverbs-from-adjectives` gated behind `comparative-superlative`; `pan-pani-formal` lacks `present-conjugation-types`. | applied |
| B11 | notes §4 (now frequency) | share-alike, server-side case | minor | Server-side case stated without the plan's database-right caveat (Medium; per-clip payloads can add up to a substantial portion, CC BY-SA 4.0 §4(b)). | applied |
| B12 | notes §6, map | `powinien-should` ranks; source tags | minor | (1) ConceptTaxonomy.swift does not show per-language bundle loading; (2) wrong ranks for *powinien* forms; (3) search snippets tagged [V]. | applied |
| B13 | notes §4 (now frequency) | bands against vocabulary scopes | minor | Themed scopes (~950 / 450 / 420 / 660 / 730 lemmas) do not add up to the V2 cumulative targets; the remainder's route and its effect on level-up are not stated. | applied |
| B14 | notes | A2–C2 grammar entries, native-language errors | minor | Native-language typical errors fall off after A1 (A2 4/23, B1 7/22, B2 0/11). (18 blocks fixed and a pointer to the map's contrast notes; the rest: log 7, owner.) | owner |

**Reviewer B overall:** structure and licence sound; the learning-design link to the engine is
weak; seven majors (B1–B7) open; PASS WITH OPEN ITEMS reachable once they are resolved.

---

## Disagreement log

Every rejected finding (none) and every point where the reviewers disagreed or the resolver left
something unsettled. Status `resolved` or `owner`; an `owner` row is also an item in the map's
"Judgement calls to verify" (numbers 12–21). The interim log had items marked open; at the
migration each became an `owner` row (6–14), and the open items of the interim verdict were added
as rows 10–14.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Severity of clause-level examples (A13, B7) | minor, four rows | major: descriptions ship in the bundle and Polish is pro-drop | treated as major; every clause found replaced by labels (B7 row of the resolution detail) | `can-do.md` §3 and the no-invented-sentences rule | resolved |
| 2 | Severity of native and teacher review promises (A14, B6) | minor wording | major: contradicts the AI-only rule in the shipped map | treated as major; reworded to AI-only checks | AI-only rule | resolved |
| 3 | Where dates belong (A5, B4) | add an A1 date chunk, or re-level `ordinals-and-dates` to A2 | move date dictation out of A1 into `ordinals-and-dates` | both: an A1 chunk for a birthday and today, `ordinals-and-dates` re-levelled to A2, date dictation proven there | PRG and the PSO A1/A2 requirements, unread, would confirm the A2 placement | owner (map judgement call 12) |
| 4 | Level of `two-way-prepositions` (B4, A12) | its content was mis-stated | consider re-levelling to A2 | description corrected, kept at B1 | its prerequisites are all A2, so a later move needs no other change; the PRG A2 and B1 grammar lists decide | owner (map judgement call 12) |
| 5 | A15(b): posture and placement verbs as a new concept or inside a description | either route | not raised | folded into `two-way-prepositions`, no new id | the content is the location and direction contrast already taught there *(judgement)* | resolved |
| 6 | B1: per-block rewrite against one convention | not raised | rewrite every mastery line in engine terms | one convention maps all lines onto `MasteryRule`; contradicting lines rewritten | per-block productive frames are written with the content (session 6 owns lesson generation, STANDARD §4.3) | owner (map judgement call 13) |
| 7 | B14: native-language errors in every A2–C2 grammar entry | not raised | add them | 18 entries fixed; the map's contrast notes apply by id | the rest is content-authoring work | owner (map judgement call 14) |
| 8 | FrequencyWords as primary (author against B3) | not raised (author: size, licence, speech-likeness) | conflicts with `docs/languages/pl.md` §2.1 and `vocabulary-frequency-plan.md` §1.3(6) | interim primary with an explicit deviation note; roles swap when pool captions reach 2M words | an owner decision against two Okiri documents | owner (map judgement call 15) |
| 9 | Spelling-norm details (A6, A11(b)) | [I] or a search snippet | not raised | kept as [I] in the notes | RJP *Zasady pisowni* items and PWN *Poradnia* must be read and cited | owner (map judgement call 16) |
| 10 | Share-alike, lemma counting rule and OpenSubtitles provenance (interim verdict item 2) | not raised | B11: database-right caveat | caveat added; decision left to the owner | licence and product choices | owner (map judgement calls 8, 17) |
| 11 | FE-21 exemption for the two recognition-only grammar concepts (interim verdict item 3) | not raised | B2: recognition-only concepts must be declared | declared; exemption requested | an owner rule (FE-21) | owner (map judgement call 18) |
| 12 | Unread licences: NKJP archive file, Leipzig, tagger models (interim verdict item 5) | not raised | licence re-check | not used until read | licences must be read before use | owner (map judgement call 19) |
| 13 | Index `docs/curriculum/README.md` counts (interim verdict item 8) | not raised | not raised | left to the integrator; now 226 (61/46/45/33/24/17) | outside this session's files | owner (map judgement call 20) |
| 14 | Category of typing concepts across languages (interim verdict item 9) | not raised | not raised | pronunciation here, as Amharic; Greek uses grammar | `docs/languages/STANDARD.md` does not settle it | owner (map judgement call 21) |
| 15 | Okiri levels against the PSO annex (evidence pass, 9 Dec 2026) | not raised | not raised | PSO tags corrected to the level the regulation names; Okiri levels kept | the Okiri level is a can-do-driven, chunk-first placement *(judgement)*, not a claim about the state certificate; the tags and the map's reference note now say which is which | resolved |

No finding was rejected. No blocker was raised by either reviewer, so no concept is pending.

---

## Resolution detail (resolver, 9 Dec 2026)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map `numerals-and-case`, `genitive-after-quantities` restated (last digit 2–4 except 12–14 → nominative plural; all else from 5 incl. 12–14 and 21 → genitive, neuter singular verb). Notes `genitive-after-quantities`, `numbers-time`, `numerals-and-case`: rule, typical errors (teens vs 22–24, 21), mastery items covering 1, 2–4, 5–21, 22–24. | Correct [I]; the old rule would mark right answers wrong. |
| A2 | accepted | Notes `past-tense-gender` Form line rewritten with the three alternations and a pointer to `virile-plural`. | Correct [I]. |
| A3 | accepted | Map `reflexive-sie`: "never first; usually next to its verb, before or after; clause-final after the verb is normal". Notes `reflexive-sie` form and error lines; `sie-and-clitic-placement` meaning and errors (distance from the verb in long sentences is a style point, flagged with a note, never wrong); map `sie-and-clitic-placement` description likewise. | Correct [I]; grading would have penalised correct output. |
| A4 | accepted | Map `stress-exceptions-and-variation` and `reading-aloud-standard`; notes §3 Stress, the two blocks: antepenultimate in *-liśmy*/*-liście*, *-łbym*/*-łbyś*/*-łby*/*-liby* and *-yka*/*-ika* loans; fourth from the end in *-libyśmy*/*-libyście*; everyday penultimate accepted. | Correct [I]; B2 reading-aloud is built on this norm. |
| A5 | accepted | A1 date chunk added to `days-months-seasons` (day ordinal in *-ego* + month genitive, for a birthday and today); `numbers-time` clock times marked as chunks; **`ordinals-and-dates` re-levelled B1 → A2** with a dated note in the map header, row source and notes block; date dictation mastery moved there. Counts updated (A2 45, B1 45; level-up 42/42). | Merges A's two options with B4's (see disagreement log 3). |
| A6 | accepted | Notes `conditional-full`: two cases separated (solid conjunctions with person endings vs mobile *by* written apart after other words, e.g. *czy*); new error line for *gdy by*/*że by*. | Correct; the RJP rule number is not cited yet (open item). |
| A7 | accepted | Map `nasal-vowels`: homorganic nasal (m, n, ń, ŋ), denasalised before *l*, *ł*. Notes `nasal-vowel-variants`: the 3pl/3sg pair dropped; feminine instrumental/accusative *-ą* vs nominative *-a* kept. | Correct [I]; the map now matches its own inventory section. |
| A8 | accepted | Map `virile-plural`: "-i or -y with a stem change (mili, dobrzy, polscy)". | Correct. |
| A9 | accepted | Map `prefix-figurative-meanings`: saturative pair and inchoative *rozpłakać się* separated. | Correct; matches the notes. |
| A10 | accepted | Map `typing-polish-diacritics`: "ź on right Alt + x". | Matches the notes. |
| A11 | accepted | (a) `directions-vocab`: *w lewo* for turning, *na lewo* also for side or location. (b) `holidays-and-customs-vocab`: feast names capitalised, customs and celebrations lower case (*andrzejki* now lower case in the scope); tagged [I] with a PWN/RJP check left open. (c) `case-system-intro`: *(z) kim/czym* and *o kim/o czym*. (d) `motion-to-places`: *u* + genitive vs *do* + genitive for people. | Correct; (b) stays [I] until PWN is read. |
| A12 | accepted | Map and notes `two-way-prepositions`: location *w*/*na* + locative; direction *do* + genitive or *na* + accusative, *w* + accusative only in chunks; source *z*/*od* + genitive; cross-reference to `motion-to-places`; new typical error. | Correct [I]; the old wording would have taught *w* + accusative for "into the shop". |
| A13 | accepted | See B7 (same fix). | Same issue. |
| A14 | accepted | See B6 (same fix). | Same issue. |
| A15 | partly | (a) *im … tym* added to `correlative-structures` (map and notes) and to the G13 row. (b) Posture and placement pairs added to the `two-way-prepositions` description and notes, **not** as a new id. (c) Partitive genitive named in `verb-government` (map and notes) and the G2 row. | (b) A new id would add a concept whose content is the location/direction contrast already taught in `two-way-prepositions` *(judgement)*; the reviewer offered either route. |
| B1 | partly | Notes §2 now opens with an **evidence convention** that maps every shorthand ("recognition", "dictation", "transformation", "rubric", "SRS", "transcript match", percentages) onto `MasteryRule` evidence (recognition / recall / productive) and the feed's proving cards, states that every percentage is a content-QA target and not the mastery threshold, and gives the default proof for each category. Contradicting lines rewritten: `no-articles` and `accusative-singular` (tiles and fill-blank at A1, free typing from A2), all pronunciation blocks (see B8), and the B2 blocks. | The convention makes all 225 lines checkable against the engine at once; a per-block named productive frame for each grammar block is written with the content (open item 6). |
| B2 | accepted | Declared **recognition only** (description ends so; map grading notes list them; notes §5 Q9): `strong-language-awareness`, `regions-and-regional-languages`, and the pronunciation concepts `connected-speech-reductions`, `regional-standard-pronunciation`, `dialect-pronunciation`, `regional-accents`. Given real recall and, for grammar, productive evidence: `diminutives` (form from known bases), `passive-and-nominal-style` (rewrite into *-no*/*-to* or nominal form), `iterative-verbs-and-aspect-nuance` (*bywać* and aspect choice produced; rarer iteratives recognition), `colloquial-syntax` (topic-first or relative *co* in an informal scene), `everyday-spoken-forms` (particle reply typed), `informal-messages` (chat message in a Text scene), `everyday-slang-and-loans`, `colloquial-lexicon` (typed recall in context, offensive items excluded), `feminine-titles-and-forms` (typed form for a context). | Each decided on whether natives produce the form and whether a learner should: swearing and dialect are not for use; the rest are. |
| B3 | accepted | Notes §4: FrequencyWords reframed as the **interim** primary until pool captions reach ≥ 2M words, then roles swap as in the brief; deviation from `vocabulary-frequency-plan.md` §1.3(6) stated with the reason (Morfeusz lemmatisation, NKJP proportions and normalisation supply the cleaning); the Lexique comparison removed; "subtitle ranks never decide a placement alone" kept; owner decision added (§5 item 13). | The reviewer's reading of both documents is correct (re-read by the resolver). |
| B4 | accepted | `directions-vocab`: obok and naprzeciwko as fixed chunks, cases later; *za*/*przed* moved to `two-way-prepositions`; A1 mastery limited to chunk recognition and recall. `days-months-seasons`: prerequisite `accusative-singular` added; date chunk only; date dictation moved to `ordinals-and-dates`. `numbers-time`: clock times as chunks. `simple-online-posts` notes: the diacritics rule stated inline, citing `typing-polish-diacritics` (A1). | Re-levelling `two-way-prepositions` to A2 was considered and not done (disagreement log 4). |
| B5 | accepted | `passive-and-impersonal`: productive evidence only on *-no*/*-to* and impersonal *się*; *być*/*zostać* passives recognition there. `passive-participles`: description and notes now include the *być*/*zostać* passive built from the participles, produced there. | Removes the inversion without changing prerequisites. |
| B6 | accepted | Map evidence-tags line, judgement calls 1, 3, 5 and 9 reworded to AI-only checks against PRG, PSO, PWN *Poradnia*, RJP and the legal status texts, with unsettled items logged here. Notes `penultimate-stress`: "teacher-model comparison" replaced by stress-position choice items; TTS comparison feedback only. | AI-only rule. |
| B7 | accepted | Clause-level Polish replaced by labels in map descriptions (tables and implementation list): `to-jest-and-instrumental-chunks`, `accusative-singular`, `genitive-of-negation`, `pan-pani-formal`, `zeby-clauses`, `passive-and-impersonal`, `aspect-in-narrative-and-commands`, `dative-experiencer`, `weather-vocab`, `health-vocab`, `mobile-person-endings-recognition`, `regional-standard-pronunciation`, `colloquial-syntax`, `invitations-and-arrangements`, `checking-understanding`, `expressing-opinion`, `hopes-plans-ambitions`, `reformulating`, `argument-connectors`, `relaying-the-main-point`, `numbers-time`; four display names changed (ids unchanged): "to jest and być + instrumental", "Genitive after nie", "Dative for feelings", "Moved person endings". The frequency-first rules and placement prose also lost their clause examples. | `can-do.md` §3; the resolver widened A13's list to every clause found. |
| B8 | accepted | Notes §3 states once how pronunciation is proven (discrimination and choice items = recognition; Say it and read-aloud feedback only). Blocks `letter-sound-correspondence`, `sibilant-series`, `soft-consonants-and-i`, `y-vs-i-vowel`, `penultimate-stress`, `alphabet-and-spelling-aloud`, `consonant-clusters`, `reading-aloud-standard` rewritten accordingly. | Matches `FeedProving.swift` and the notes' own ASR section. |
| B9 | accepted | Map and notes `subordinators-basic` (A2): *żeby*/*aby* + infinitive, same subject, purpose, as a chunk; frequency-first rule 2 amended (different-subject *żeby* stays at B1). | Makes rule 2 true. |
| B10 | accepted | `adverbs-from-adjectives` now depends on `adjective-agreement-basic` only; `pan-pani-formal` gains `present-conjugation-types`. | Basic manner adverbs do not need comparison; *pan* address needs 3sg verbs. |
| B11 | accepted | Notes §4 share-alike: the database-right caveat and "band shares only, or treat as case B" added, citing `vocabulary-frequency-plan.md` §1.2 row A. | Accurate. |
| B12 | accepted | (1) Notes §6: ConceptTaxonomy is French-only today; bundle loading sourced [V-doc] to the map and `lingala-pilot.md` §2.1. (2) `powinien-should` ranks corrected (412, 464, 563, 648; recounted). (3) PSO, PRG, the ministry summary, SUBTLEX-PL and the Spokes sizes retagged [I: search snippet] in the map. | Recounted and re-read by the resolver. |
| B13 | accepted | Notes §4: the remainder of each band is taught through the frequency stream (feed tap-to-learn, per-lemma SRS); it counts toward the receptive lemma estimate, not toward level-up, which counts concepts only. | *(judgement)* consistent with D8 and the concept-based level rule. |
| B14 | partly | Native-language typical errors added to 18 A2–B2 grammar blocks (`genitive-case`, `dative-case`, `instrumental-case-full`, `motion-verbs-determinate`, `comparative-superlative`, `future-tense`, `relative-ktory`, `numerals-and-case`, `ordinals-and-dates`, `conditional-full`, `plural-declension-full`, `aspect-in-narrative-and-commands`, `reflexive-swoj`, `verb-government`, `two-way-prepositions`, `passive-participles`, `correlative-structures`, `iterative-verbs-and-aspect-nuance`); §2 intro says the map's contrast notes apply to every block by id. | The remaining blocks are left to content authoring (open item 7); the B1 one-line field style is kept to the standard's 3–8 lines. |

Counts: 29 findings; 26 accepted, 3 partly (A15, B1, B14), 0 rejected.

---

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS with
no blocker, so no blocker had to be resolved; nothing below reverses a reviewed decision.

1. **New concept `wiedziec-znac-umiec`** (A2, vocabulary; prerequisites `modal-verbs`,
   `accusative-singular`): *wiedzieć*, *znać*, *umieć* against *móc*. The universal domain
   `v-confusable-verbs` names the know/know contrast, and Polish had only a contrast line in the
   `modal-verbs` notes. Map row, implementation list, level bullets and totals updated (226
   concepts, 204 for level-up; A2 46); notes entry written; `validate.py` OK. Placement is AI
   judgement (map judgement call 12).
2. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block: a row for each of the
   65 domains of STANDARD §3.3 (none `n/a`; where Polish lacks the French category, the row names
   the concepts that teach how Polish does without it), six `specific` rows, no `shared:` rows
   (all 103 shared ids are in the map). The interim completeness table's language-specific needs
   and the reading-aids note moved with it. Judgement calls 12–21 added (the former open items).
3. **Notes reformatted to the five standard fields.** New text, all [I]: the Use line of every
   vocabulary (43) and pronunciation (22) entry; the Pitfalls line of the 69 phrasing and register
   entries and the 21 pronunciation entries that had none; every Sources line (from the map's
   Source column, with tags). Existing lines were moved, not rewritten.
4. **Phonology file** (from interim notes §3 and the pronunciation blocks). New: the inventory
   checked against Jassem (2003), *JIPA* 33(1) 103–107, read today [V]: IPA tables, unaspirated
   stops, the palatal stops, the analysis of nasal vowels as vowel plus nasal glide, initial
   clusters not simplified, the antepenultimate exceptions and initial secondary stress, and
   minimal pairs quoted from it. Jassem calls the *sz* series "laminal alveolar" where the map and
   notes say "retroflex"; both labels are now given, and the teaching target (three places kept
   apart) is unchanged. The TTS risk list in "Speech technology notes" is new and [I] ("not
   measured").
5. **Frequency file** (from interim notes §4). The CC BY-SA 4.0 legal code, the FrequencyWords
   README and LICENSE, the Morfeusz licence page and the NKJP resources page were re-read today
   [V]; `pl_full.txt` re-downloaded and pinned by sha256. The primary is unchanged and passes the
   licence rule. New and *(judgement)*: the consolidated source table, hand-pinned lists,
   tokenisation points, band edges (as French), band-to-concept plan and credits wording.
6. **This file**: the findings tables were put in the standard columns; outcomes A15 and B1
   (formerly "partly") are `applied` with their remainders logged, B14 is `owner`; the log took the
   standard columns and statuses.

---

## Interim verdict (before the migration)

Kept as written by the resolver. At the migration every open item below became an `owner` row
of the disagreement log (rows 3, 4 and 6–14) and a map judgement call (12–21); none is open.

**PASS WITH OPEN ITEMS.**

Every blocker and major finding has been applied; B1 is resolved in substance (one convention
covering all 225 mastery lines), with only the per-block frame specification left. The map
passes `validate.py`, and the notes have exactly one block per concept id in map order. The
verdict is not PASS because the placements have not been checked against any Polish reference
inventory, and owner decisions remain.

**Open items:**
1. **Placement verification:** no one has read PRG (Janowska et al.) or the PSO requirements
   (Dz.U. 2016 poz. 405). Check A1–B1 placements first, especially `ordinals-and-dates` (now
   A2), `two-way-prepositions` (B1), `powinien-should` (A2) and the cases-as-chunks plan.
2. **Owner decision:** FrequencyWords as interim primary against the brief's pool-captions-first
   order (notes §5 item 13); share-alike (bundle a CC BY-SA table or keep ranks server-side,
   item 2); the lemma counting rule (item 1); OpenSubtitles provenance (item 3).
3. **FE-21 exemption** for `mobile-person-endings-recognition` and `literary-forms-recognition`;
   the `productive` flag false for the other six recognition-only concepts.
4. **Spelling norms:** cite the RJP 2026 rule for *by* after conjunctions; check feast and custom
   capitalisation, *tą*/*tę* and *Witam* against PWN *Poradnia* (A6, A11(b); notes §5 items 8, 14).
5. **Unread licences:** the NKJP 1M archive's licence file, Leipzig, tagger models (notes §5 items
   4–6).
6. **Per-block productive frames** for grammar concepts, written with the content (B1).
7. **Native-language typical errors** for the remaining A2–C2 grammar blocks (B14).
8. **Index:** `docs/curriculum/README.md` still lists pl at 216 (60/40/42/33/24/17). It should
   read 225 (61/45/45/33/24/17), with the pl recognition-only list extended. That file is outside
   this session's files and is left to the integrator.
9. **Category of typing concepts** across languages (pronunciation here, grammar in Greek): for
   the shared standard (`docs/languages/STANDARD.md`) to settle.

Both reviewers and the resolver are AI. No native speaker checked this work.

---

## Post-migration check (reviewer C)

**Who and what.** A third, independent AI checker (workflow checkC:pl, 9 December 2026), lens
linguistic accuracy and evidence honesty, given only the material listed under "Post-review
changes (migration)" above, which neither reviewer A nor reviewer B saw: the new concept
`wiedziec-znac-umiec`, the map's completeness checklist, the notes lines written at the
migration (Use lines of the 43 vocabulary and 22 pronunciation entries, Pitfalls lines of the
phrasing, register and pronunciation entries, Sources lines), the phonology file and the
frequency file. No native speaker or Polish linguist was involved.

**What was re-read at the source today** [V]: Jassem (2003), *JIPA* 33(1) 103–107, the full PDF
(https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0025100303001191,
read 9 Dec 2026), against every [V: Jassem] claim in the phonology file; the CC BY-SA 4.0 legal
code at the gate's `licence_url` (HTTP 200; the grant and §3(b) quotes match; no NonCommercial
term); the FrequencyWords README ("MIT License for code." "CC-by-sa-4.0 for content.") and
`LICENSE` (MIT, "Copyright (c) 2016 Hermit Dave"); `pl_full.txt` downloaded again: sha256
`8b69a097…abae3cf`, 19,211,289 bytes, 1,491,400 lines and 237,307,833 tokens, all matching the
gate [V computed]; spot ranks (*pan* 45, *proszę* 53, *żeby* 77, *powinien* 563, *spoko* 1,267,
*wigilię* 17,072, *imieniny* 120,202) and coverage at 1,000, 2,000 and 12,000 forms (64.1%,
70.4%, 84.9%) recomputed and matching [V computed].

**Entries read.** The new concept's map rows and notes entry; all 43 vocabulary and 22
pronunciation Use lines; all 22 pronunciation Pitfalls and Common errors lines; the Pitfalls
lines of the 71 phrasing and register entries; 16 grammar entries sampled at random (Form, Use,
Pitfalls, Sources); 25 coverage rows of the completeness checklist; every Jassem quotation.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `wiedziec-znac-umiec`, Pitfalls | major | Said fr, es and pt-BR have "one verb for know"; they have two (*savoir*/*connaître*, *saber*/*conocer*, *saber*/*conhecer*), and the real Romance trap (*savoir*/*saber* + infinitive for a skill, which is *umieć*) was missing. "The object form kept after *nie znać*" was ambiguous. Rewritten by native language [I]; the error after *nie znać* named as the accusative kept where the genitive is needed. | applied |
| C2 | map, notes | `wiedziec-znac-umiec`, prerequisites | minor | The entry teaches the genitive after *nie znać* but did not depend on `genitive-of-negation` (A1). Added to both map rows; `validate.py` OK. | applied |
| C3 | map | `wiedziec-znac-umiec`, category | minor | As vocabulary it needs no productive use for mastery, although it carries a complement-selection rule and a case rule that grammar would prove productively. A product choice; the id stays either way. | owner (map judgement call 22) |
| C4 | phonology | Inventory, nasal vowels | major | Evidence honesty: the [V: Jassem] sentence misreported the source. Jassem's table has no nasal vowels: he treats them as vowel plus /ŋ/ ([ŋ] before *k*, *g*, a nasalised non-syllabic vocoid elsewhere), with /w̃ j̃/ as separate phonemes only as an alternative; his pair *koński* : *kąski* sets [j̃] from *ń* before a fricative against [w̃] from *ą*, so *koński* is not a nasal-vowel example. Rewritten from the PDF with a short quotation; the *ŋ* note updated. | applied |
| C5 | phonology | Inventory, consonant table | minor | The column header "Alveolar (laminal)" put *r* under a laminal label. Jassem's column is "Alveolar"; only *sz*, *ż*, *cz*, *dż* are called "laminal alveolar" (kept in the note below the table). | applied |
| C6 | phonology | `soft-consonants-and-i`, Minimal pairs | minor | *dania* against *Dania* was labelled "soft n against n plus j"; Jassem's pair is /ɲ/ against /ɲj/ (*ń* against *ń* plus *j*). | applied |
| C7 | notes, phonology | `sibilant-series`, Pitfalls and Common errors | minor | Spanish grouped with English and French as having "two places"; Spanish has one sibilant fricative *s* (plus *ch*), so all three series merge for its speakers; pt-BR (with *s* and *ch* [ʃ]) belongs with en and fr [I]. | applied |
| C8 | notes, phonology | `question-intonation`, Pitfalls and Common errors | minor | "en: rising melody on question-word questions" is unsupported: English question-word questions normally fall, as Polish ones do. Replaced by the general error of a yes/no question without *czy* said with statement melody [I]. | applied |
| C9 | notes, phonology | `prosody-for-precision`, Pitfalls and Common errors | minor | "all: focus marked by stress shift where Polish uses word order" overgeneralised to every native language and implied Polish never uses accent for focus. Narrowed to en, "more often" [I]. | applied |
| C10 | notes | `introducing-yourself`, Pitfalls | minor | "*mieć lat* for age" listed the correct Polish frame as the error. Now: en *być* for *mieć* with age; *lata* and *lat* confused [I]. | applied |
| C11 | notes | `group-task-language`, Pitfalls | minor | "the 1sg instead of the 1pl imperative": Polish has no 1sg imperative. Now: a 2sg imperative or a plain 1pl statement where the *-my* imperative is meant. | applied |
| C12 | notes | `polite-requests`, Pitfalls | minor | "es: *wy* as polite singular": Spanish *usted* takes third-person verbs, a positive transfer to *pan*/*pani*; only fr (*vous*) transfers *wy*. | applied |
| C13 | notes | `likes-and-dislikes`, Pitfalls | minor | "object form kept after *nie lubić*" was ambiguous; now says the accusative is kept where the genitive is needed. | applied |
| C14 | notes | `pan-pani-formal`, Pitfalls (pre-review text, found in passing) | minor | Same Spanish claim as C12; es and pt-BR now listed as positive transfer (*usted*, *o senhor*/*a senhora*) [I]. | applied |
| C15 | notes | `possessives-moj-twoj`, Pitfalls (pre-review text, found in passing) | minor | "fr: agreeing with possessor, not possessed" is backwards: French *son*/*sa* agree with the thing possessed, so fr and pt-BR learners pick *jego*/*jej* by the possessed noun's gender [I]. | applied |
| C16 | notes | `numbers-time`, Pitfalls (pre-review text, found in passing) | minor | The *lata*/*lat* line contradicted itself. Rewritten: *lata* only after 2–4, 22–24, 32–34 and so on; *lat* for 5–21 and 25–31 [I]. | applied |
| C17 | phonology | `typing-polish-diacritics`, Minimal pairs | minor | Doubled tag "[I] [I]". | applied |
| C18 | phonology | every [V: Jassem 2003] item | minor | Checked against the PDF: the vowel series *bity*, *byty*, *buty*, *bety*, *baty*, *boty*; *kasa*/*kasza*/*Kasia*; *zet*/*żet*/*ziet*; *kace*/*kacze*/*kacie*; *Irenka*/*maleńka*/*ręka*; *ból*/*bór*; *maja*/*mała*; *wieczny*/*wietrzny*; *dżem*/*drzewo*; *kielnia*/*kelner*; *drogie*/*drogę*; *wzgląd*, *dżdżysty*; the quotations on clusters, voicing, aspiration, laminal alveolars, spelling and secondary stress; page numbers. All are in the source and all are real words; every pair is a true minimal pair or is labelled as a contrast. Nothing else to change. | applied (verified; no change) |
| C19 | frequency | gate block and Sources | minor | Primary unchanged (FrequencyWords 2018 `pl_full`, interim, lemmatised by Okiri); CC-BY-SA-4.0 is in the allowed set; `commercial_use: yes` and `share_alike: yes` are accurate; licence URL, quotes, checksum and counts re-verified today (above). Nothing to change. | applied (verified; no change) |
| C20 | map, notes | completeness checklist; remaining migration lines | minor | The 25 coverage rows read (no sequence of tenses, no subjunctive, no future perfect, archaic pluperfect recognised, *im … tym*, *kazać*/*pozwolić*, negative concord and others), the Use lines and the remaining Pitfalls lines contain no false claim about Polish and no invented sentence; single forms only. | applied (verified; no change) |

Counts: 20 findings; 19 applied (16 with a change, 3 verified with no change), 1 owner (C3,
map judgement call 22). The gate block's counts stay those of reviewers A and B (the suite does
not count reviewer C); `open` stays 0. **No owner row asked for this check** (the disagreement
log has none naming it), so none is removed. `validate.py` and the acceptance suite (C1–C6) pass
after the changes.

---

## Evidence pass (sources fetched)

Date 2026-12-09. Reviewer role: evidence pass (sources read, tags upgraded only against a passage
read). Only the five Polish files were edited.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Jassem (2003), Polish, JIPA 33(1), 103–107 | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0025100303001191 | fetched 2026-12-09 (PDF text extracted) | all existing [V: Jassem] items: consonant and vowel inventory, commutation series, minimal pairs, stress, initial clusters, no aspiration | 0 (all already [V]; URL added to phonology) | 1 |
| 2 | Regulation of the Minister of Science and Higher Education, 26 Feb 2016, Dz.U. 2016 poz. 405, annex 1 | https://eli.gov.pl/eli/DU/2016/405/ogl/pol/pdf | fetched 2026-12-09 (PDF text extracted; adult grammar lists A1–C2 read) | 50 PSO placements (map and notes each) | 38 + 38 (map, notes) + 2 for the existence of the standards | 12 + 12 (map, notes) |
| 3 | Pomeranian Voivodeship Office, RJP spelling changes from 1 Jan 2026 | https://www.gov.pl/web/uw-pomorski/od-1-stycznia-2026-r---ortografia-i-interpunkcja-po-nowemu | fetched 2026-12-09 | the 2026 rules in the map's orthography paragraph (capitals for inhabitants, nie- with participles and with adjectives and adverbs, pół-, -by apart, 27 Oct 2025 withdrawal) | 0 (existing [V RJP-2026] tags made full) | 0 |
| 4 | Ministry of Science, new spelling rules | https://www.gov.pl/web/nauka/nowe-zasady-pisowni--prostsza-bardziej-spojna-ortografia | fetched 2026-12-09 | ministry summary named in the map's Sources | 1 | 0 |
| 5 | Rada Języka Polskiego | https://rjp.pan.pl | fetched 2026-12-09 (site has a "Zmiany pisowni 2026" section; does not itself state the 1 Jan 2026 date or the 27 Oct 2025 withdrawal) | RJP named as the norm body | 0 (the date and withdrawal are from source 3) | 0 |
| 6 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 (curl; the quoted grant, §3(b) and §4(b) strings found) | licence quotes in the frequency file; `licence_checked` | 0 (already [V]; kept) | 0 |
| 7 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 ("MIT License for code. CC-by-sa-4.0 for content."; 2018 lists from OpenSubtitles2018) | content licence, source corpus | 0 (already [V]) | 0 |
| 8 | National Corpus of Polish, IPI PAN | https://clip.ipipan.waw.pl/NationalCorpusOfPolish | fetched 2026-12-09 | "over fifteen hundred millions of words"; 1M subcorpus "available on CC-BY licence" | 0 (already [V]) | 0 |
| 9 | NKJP resources page | http://nkjp.pl/index.php?page=14&lang=1 | fetched 2026-12-09 | "available on CC-BY 4.0" for the 1M subcorpus | 0 (already [V]) | 0 |
| 10 | KWJP frequency lists | https://kwjp.pl/lists/doc/about/en | fetched 2026-12-09 | balanced corpus source; no licence stated (copyright notice only) | 0 (already [V]) | 0 |
| 11 | Morfeusz 2 licence | http://morfeusz.sgjp.pl/doc/license/ | fetched 2026-12-09 | two-clause BSD; FAQ "Nie" on a separate commercial licence | 0 (already [V]) | 0 |
| 12 | BIGOS dataset card (SpokesMix, SpokesBiz) | https://huggingface.co/datasets/pelcra/pl-asr-pelcra-for-bigos | fetched 2026-12-09 | CC BY-NC-ND 4.0 | 0 (already [V]) | 0 |
| 13 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 (pronunciation-assessment tab) | "33 supported locales", `pl-PL` listed | 0 (already [V]) | 0 |
| 14 | CLARIN-PL wiki, SpokesBiz | https://wiki.clarin-pl.eu/en/nlpapplications/list/spokesbiz | fetched 2026-12-09 (curl) | "over 650 hours of recordings" | 2 | 0 |
| 15 | Certificate examinations, certyfikatpolski.pl | https://certyfikatpolski.pl/en/certification-scheme/ | unreachable: HTTP 403 (three tries, also the site root) | PSO levels (now covered by source 2) | 0 | 0 |
| 16 | Leipzig Corpora Collection, Polish | https://wortschatz.uni-leipzig.de/en/download/Polish | unreachable: anti-bot challenge page, no licence text | licence terms | 0 | 0 |
| 17 | PWN Poradnia językowa | https://sjp.pwn.pl/poradnia | HTTP 200 only, content not read; not counted as fetched | none | 0 | 0 |

Not fetchable by URL, left as they were: PRG (Janowska et al.), Dukiewicz, Sawicka, Wierzchowska,
Madelska and Witaszek-Samborska, Sadowska, Swan, SUBTLEX-PL, the Spokes figures of 1,024 h and
8.5M words.

Totals: 14 sources fetched, 2 unreachable. Tags upgraded: 81 ([I] to [V] edits: 76 PSO tags in
the map and the notes, 2 for the PSO standard's existence, 1 ministry page, 2 SpokesBiz).
Claims corrected: 13 distinct (12 PSO placements, shown in both the map and the notes, plus
1 phonology label). Downgraded: 0. Where the regulation names a topic, the tag now reads
"PSO <level> [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]"; the level is the
first level at which the adult grammar list names the topic. Topics the annex does not name
(modal verbs, motion verbs, *pan* and *pani* with the third person, *powinien*, two-way
prepositions, verb government, connector adverbs, numerals and case, time expressions,
pronoun case forms, plural cases, adjective declension, and others) stay [I].

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | map, notes | `future-tense` | PSO A2 [I] | PSO A1: simple and compound future are in the A1 list. Okiri level unchanged | source 2, A1 2.2.1 2) a) |
| 2 | map, notes | `instrumental-z` | PSO A1 [I] | PSO A2: instrumental after *z* as noun modifier is first listed at A2 (A1 has predicate and verb uses only) | source 2, A2 2.2.3 e) |
| 3 | map, notes | `vocative-in-address` | PSO A1 [I] | PSO A2: wołacz first listed at A2 | source 2, A2 2.2.3 g) |
| 4 | map, notes | `lubic-and-podobac-sie` | PSO A1 [I] | dative with *podobać się* first listed at A2; *lubić* not listed | source 2, A2 2.2.3 c) |
| 5 | map, notes | `imperative-basic` | PSO A1 [I] | PSO A2: tryb rozkazujący first listed at A2 | source 2, A2 2.2.1 2) a) |
| 6 | map, notes | `relative-ktory` | PSO A2 [I] | PSO B1: *który* as a relative conjunction first in the B1 subordinate list (A1 and A2 have it only as an interrogative pronoun) | source 2, B1 2.2.3 3) b) |
| 7 | map, notes | `adverbs-from-adjectives` | PSO A2 [I] | PSO B2: adverbs formed from adjectives are under word formation at B2; only the comparison of adverbs is at A2 | source 2, B2 2.2.2 |
| 8 | map, notes | `passive-and-impersonal` | PSO B1 [I] | PSO B2: strona bierna and formy bezosobowe, both "w ograniczonym zakresie" | source 2, B2 2.2.1 |
| 9 | map, notes | `passive-participles` | PSO B1 [I] | PSO B2: imiesłowy przymiotnikowe czynne i bierne | source 2, B2 2.2.1 |
| 10 | map, notes | `indirect-speech-and-questions` | PSO B1 [I] | PSO B2: mowa niezależna i zależna (*czy* as a conjunction at A2) | source 2, B2 2.2.3 f) |
| 11 | map, notes | `reflexive-swoj` | PSO B1 [I] | *swój* at A2; *siebie* and *się* at B1 | source 2, A2 and B1 2.2.1 1) c) |
| 12 | map, notes | `time-clauses-zanim-dopoki` | PSO B1 [I] | *zanim* at B2; *dopóki*, *aż* at C1 | source 2, B2 and C1 2.2.3 3) b) |
| 13 | phonology | Inventory, Main allophony | *a* "fronted" in the position between palatals | *a* is Cardinal 4 (open front) there | source 1, p. 106 |

The Okiri levels of items 1 to 12 were not changed: they are can-do-driven and chunk-first
placements *(judgement)*, not claims about the state certificate, and a re-levelling would move
ids between levels. Items 1 to 12 are listed for the owner as candidates to review against the
annex (disagreement log row 15).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 11 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (109 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-pl-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 2 | `pl.md:149` | [V RJP-2026 list, gov.pl/web/uw-pomorski, read 2026-12-09]… | hold | gov.pl/web/uw-pomorski page: 'Od 1 stycznia 2026 r. - ortografia i interpunkcja po nowemu' |
| 8 | `pl.md:236` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09:… | hold | Dz.U. 2016 poz. 405 annex PDF: negated sentences at A1 (lines in section C); 'Nigdy nie byłem...' first in the A2 section (D) |
| 19 | `pl.md:249` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09:… | hold | annex: A1 narzędnik lists predicative and verb-modifier uses only; 'jako określenie rzeczownika (kawę z mlekiem)' first at A2 |
| 31 | `pl.md:330` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | annex: narzędnik with prepositions and means at A2 |
| 37 | `pl.md:342` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09:… | hold | annex: 'który' as subordinating conjunction first in the B1 section; at A2 only as an interrogative pronoun |
| 51 | `pl.md:460` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | annex: imiesłowy przymiotnikowe and przysłówkowe in the B2 section |
| 57 | `pl.md:857` | [V, read 8 and 9 December 2026]… | hold | morfeusz.sgjp.pl/doc/license/ reachable: Morfeusz 2 licence page |
| 61 | `notes/pl.md:107` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | generic PSO A1 citation; annex section C exists |
| 77 | `notes/pl.md:247` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | as [61] |
| 86 | `notes/pl.md:551` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | generic PSO A2 citation; annex section D exists |
| 93 | `notes/pl.md:649` | [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]… | hold | as [86] |
