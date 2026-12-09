# Polish (pl): reviews, resolution and verdict

**Status:** resolver's file, session 8 (languages B), 9 December 2026. Written to the standard
in `docs/curriculum/notes/README.md` §4. Files reviewed and resolved:
`docs/curriculum/pl.md` (the map) and `docs/curriculum/notes/pl.md` (the teaching notes).

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Polish and no Polish linguist checked any of this work, and none is promised.**
Where the AI reviewers could not settle a point, it is logged below as open, not hidden.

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
  (225 concepts; 61/45/45/33/24/17); a script confirmed 225 notes blocks whose ids, levels,
  categories and order match the implementation list exactly, with no duplicates.

---

## Reviewer A: linguistic accuracy

Reference inventory used: PSO certificate levels and the PRG programmes from memory [I], not
opened; one web search on the 2026 RJP spelling changes (gov.pl and tvp.info results).

| # | Severity | Where | Finding |
|---|---|---|---|
| A1 | major | map and notes: `numbers-time`, `genitive-after-quantities`, `numerals-and-case` | The numeral rule "1 agrees; 2–4 plural; 5+ genitive" is false for compounds: numbers ending in 2–4 (22–24, 32–34…) take the nominative plural; 12–14 and compounds ending in 1 (21, 31) take the genitive. The grader would mark correct prices and ages wrong. |
| A2 | major | notes `past-tense-gender` | "-a- → -e- in some 1sg/2sg" misplaces the alternation: *mieć*-type verbs keep *-a-* except before the virile *-li* (*mieli*); also *ą*/*ę* (*wziął*, *wzięła*) and *ó*/*o* (*mógł*, *mogła*). |
| A3 | major | notes `reflexive-sie`, `sie-and-clitic-placement` | Clause-final *się* is listed as an error and *się* is called second-position. Clause-final *się* after the verb is grammatical and frequent; *się* is not a strict second-position clitic. |
| A4 | major | notes §3 and `stress-exceptions-and-variation`; map row | Careful stress of the conditional plural (*-libyśmy*, *-libyście*) is on the fourth syllable from the end, not the antepenultimate; `reading-aloud-standard` would teach the error. |
| A5 | major | map `ordinals-and-dates` (B1), `days-months-seasons`, `numbers-time` (A1) | Dates wait until B1 although A1 needs *data urodzenia* and clock times as ordinal chunks; dates are A1–A2 survival content in the certificate tradition [I]. |
| A6 | minor | notes `conditional-full` | "Mobile *by* attaching to *że*, *gdy*, *jak*" conflates the always-solid conjunctions *żeby*, *aby*, *gdyby*, *jakby* with the mobile conditional *by*, which the 2026 rules write apart after other conjunctions (example *czy by*). |
| A7 | minor | map `nasal-vowels`; notes `nasal-vowel-variants` | The map row says "n or m before stops" (velar [ŋ] in *ręka*, [ɲ] before *ć*); the "3pl vs 3sg" final *-ą*/*-a* pair does not exist in Polish verbs. |
| A8 | minor | map `virile-plural` | "Adjectives in -i (dobrzy, mili)": *dobrzy* ends in *-y*; after *rz*, *c*, *dz* the spelling is *-y*. |
| A9 | minor | map `prefix-figurative-meanings` | *rozpłakać się* is inchoative, not "doing enough or too much". |
| A10 | minor | map `typing-polish-diacritics` | *ź* is right Alt + x, not Alt plus its base letter; the notes say so, the map does not. |
| A11 | minor | notes `directions-vocab`, `holidays-and-customs-vocab`, `case-system-intro`, `motion-to-places` | (a) *w lewo* / *na lewo* do differ (direction vs side/location); (b) the capitalisation error line clashes with the block's own list; (c) *kim/czym* listed twice, locative should be *o kim/o czym*; (d) a garbled clause in `motion-to-places`. |
| A12 | minor | map and notes `two-way-prepositions` | *w* + accusative presented as the general directional partner of *w* + locative; direction into most places is *do* + genitive, *w* + accusative only in chunks. |
| A13 | minor | map `pan-pani-formal`, `zeby-clauses`, `passive-and-impersonal`, `aspect-in-narrative-and-commands` | Complete target-language sentences in map descriptions break `can-do.md` §3. |
| A14 | minor | map evidence-tags line; judgement calls 1, 3, 5 | "Needs native verification", "a native reviewer checks", "confirm with teachers" contradict the AI-only rule. |
| A15 | minor | map and notes §1 (G13, G14/G15) | Gaps: the comparative correlative *im … tym*; the posture and placement pairs *stać*/*stawiać*, *leżeć*/*kłaść*, *wisieć*/*wieszać*; the partitive genitive (only an error note). |

**Reviewer A overall:** sound map; five majors (A1–A5); no blocker; PASS WITH OPEN ITEMS after the
majors are fixed, until PRG and PSO are actually read.

---

## Reviewer B: learning design and evidence

Independent licence re-check at the source today: FrequencyWords README ("MIT License for
code. CC-by-sa-4.0 for content."), LICENSE (MIT, "Copyright (c) 2016 Hermit Dave"), `pl_full.txt`
(1,491,400 lines, 237,307,833 tokens; ranks and coverage figures reproduced), CC BY-SA 4.0
legal code §3(b) and §4(b), the NKJP pages and the Morfeusz licence page: all quotes accurate.
Mechanical checks: `validate.py` OK; 225 blocks, one per id; every §1 id exists; spot checks of
G8, G10, G13, G14, G25, G27, S3 and V1 hold.

| # | Severity | Where | Finding |
|---|---|---|---|
| B1 | major | notes, most blocks | Mastery lines are bare ("rubric", "SRS", "75%") and cannot be checked against the engine; they rely on item types the app lacks (AXB, dictation, free-writing, read-aloud); A1 lines ask for free writing against the map's "free typing from A2"; ad hoc 70–80% thresholds differ from `MasteryRule`'s ~85% earn line with recognition, recall and a productive use on two days. |
| B2 | major | notes; map | Concepts counted for level-up have recognition- or comprehension-only mastery without being declared recognition-only (`diminutives`, `passive-and-nominal-style`, `iterative-verbs-and-aspect-nuance`, `colloquial-syntax`, `everyday-spoken-forms`, `informal-messages`, `everyday-slang-and-loans`, `feminine-titles-and-forms`, `colloquial-lexicon`, `strong-language-awareness`, `regions-and-regional-languages`), so they could never be mastered. |
| B3 | major | notes §4 | FrequencyWords as PRIMARY contradicts `docs/languages/pl.md` §2.1 (pool captions first; FrequencyWords a word-form check) and `vocabulary-frequency-plan.md` §1.3(6), with no reconciliation; Lexique is not a precedent (it is lemmatised and cleaned). The licence claim itself is correct. |
| B4 | major | map A1 rows | A1 concepts need forms taught later with no prerequisite or chunk note: `directions-vocab` (*obok*, *za*, *przed* with their cases), `numbers-time` (ordinal clock times), `days-months-seasons` (date dictation; *w* + accusative without `accusative-singular`), `simple-online-posts` deferring to an A2 concept for diacritics. |
| B5 | major | map `passive-and-impersonal`, `passive-participles` | Prerequisite inversion: passives are produced at `passive-and-impersonal` before `passive-participles`, which depends on it, teaches participle formation. |
| B6 | major | map lines 35, 705, 712, 722; notes `penultimate-stress` | Native reviewer, teachers and community speakers are promised; "teacher-model comparison" as mastery. |
| B7 | major | map descriptions | Clause-level examples in descriptions that ship in the bundle (Polish is pro-drop, so these are sentences): `to-jest-and-instrumental-chunks`, `accusative-singular`, `genitive-of-negation`, `zeby-clauses`, and others. |
| B8 | minor | notes, pronunciation blocks | Mastery by ASR transcript match, while Say it proves nothing and transcript match mostly measures spelling bias. |
| B9 | minor | map frequency-first rule 2 | The rule claims *żeby* (rank 77) is taught early, but no A1–A2 concept carries it, not even the same-subject purpose chunk. |
| B10 | minor | map prerequisites | `adverbs-from-adjectives` gated behind `comparative-superlative`; `pan-pani-formal` lacks `present-conjugation-types`. |
| B11 | minor | notes §4 share-alike | Server-side case stated without the plan's database-right caveat (Medium; per-clip payloads can add up to a substantial portion, CC BY-SA 4.0 §4(b)). |
| B12 | minor | notes §6, `powinien-should`; map PSO/PRG tags | (1) ConceptTaxonomy.swift does not show per-language bundle loading; (2) wrong ranks for *powinien* forms; (3) search snippets tagged [V]. |
| B13 | minor | notes vocabulary blocks, §4 | Themed scopes (~950 / 450 / 420 / 660 / 730 lemmas) do not add up to the V2 cumulative targets; the remainder's route and its effect on level-up are not stated. |
| B14 | minor | notes, A2–C2 grammar blocks | Native-language typical errors fall off after A1 (A2 4/23, B1 7/22, B2 0/11). |

**Reviewer B overall:** structure and licence sound; the learning-design link to the engine is
weak; seven majors (B1–B7) open; PASS WITH OPEN ITEMS reachable once they are resolved.

---

## Resolution table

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

## Disagreement log

1. **A13 (minor) against B7 (major): severity of clause-level examples.** A: minor, four rows.
   B: major, because the descriptions ship in the bundle and Polish is pro-drop. **Outcome:**
   treated as major; every clause found was replaced (B7 row above).
2. **A14 (minor) against B6 (major): severity of native and teacher review promises.** A: minor
   wording. B: major, because it contradicts the session's AI-only rule in the shipped map.
   **Outcome:** treated as major; reworded.
3. **A5 against B4: where dates belong.** A: add an A1 date chunk, or re-level
   `ordinals-and-dates` to A2. B: move the date-dictation mastery out of A1 into
   `ordinals-and-dates`, which would leave all dates at B1. **Outcome:** both: an A1 chunk for a
   birthday and today, the re-level to A2, and date dictation proven there. Open: PRG and the
   PSO A1/A2 requirements would confirm the A2 placement.
4. **B4 (consider re-levelling `two-way-prepositions` to A2) against A12 (its content was
   mis-stated).** **Outcome:** description corrected and kept at B1; its prerequisites are all
   A2, so a later move to A2 is possible without other changes. **Open:** settled by the PRG A2
   and B1 grammar lists (notes §5 item 7).
5. **A15(b): new concept or description.** A offered either. **Outcome (resolver):** folded into
   `two-way-prepositions`, no new id. Not open.
6. **B1: per-block rewrite against a convention.** B asked for each block's mastery line to be
   rewritten in engine terms. **Outcome:** partly: a single convention covers all 225 lines and
   the contradicting lines were rewritten; per-block productive frames are written with the
   content. **Open (minor):** settled when the content items exist.
7. **B14: native-language errors in every A2–B2 grammar block.** **Outcome:** partly (18
   blocks, plus a pointer to the map's contrast notes). **Open (minor).**
8. **Author against B3: FrequencyWords as primary.** The author argued size, licence and
   speech-likeness; B showed the conflict with the brief and the plan. **Outcome:** interim
   primary with an explicit deviation note. **Open:** owner decision (notes §5 item 13).
9. **A6 and A11(b): spelling-norm details.** Both are [I] or rest on a search snippet. **Open:**
   settled by reading the RJP *Zasady pisowni i interpunkcji polskiej* items and PWN
   *Poradnia*, and citing them.

No finding was rejected.

---

## Verdict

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
