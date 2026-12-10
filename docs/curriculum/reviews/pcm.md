# Nigerian Pidgin (pcm, Naijá): reviews and disagreement log

```gate
language: pcm
reviewer_a: workflow reviewA:pcm 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:pcm 2026-12-09 (pedagogy, completeness and evidence)
resolver: workflow resolver:pcm 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
independent: yes
findings_a: 16
findings_b: 15
applied: 29
rejected: 0
owner: 2
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 10
evidence_sources_unreachable: 1
evidence_tags_upgraded: 23
evidence_claims_corrected: 0
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Status.** `docs/languages/STANDARD.md` §2.6. The two reviews and the resolution were run on
9 December 2026 in the interim format (`notes/README.md` §4) over the map (`docs/curriculum/pcm.md`)
and the interim notes, which then also held the pronunciation notes and the frequency plan now in
`phonology/pcm.md` and `frequency/pcm.md`. This file keeps every original finding with its original
wording, severity and file; the migration on the same day only re-laid it into the standard's tables,
set each outcome to `applied`, `rejected (see log)` or `owner`, turned every open item into an `owner`
row (each also added to the map's "Judgement calls to verify"), and added "Post-review changes
(migration)".

**Who reviewed.** Two independent AI reviewers (A: linguistic accuracy; B: learning design,
completeness and evidence) worked in separate runs without seeing each other's findings and edited no
files. The resolver, also AI, checked each claim before deciding. **No native speaker of Naija and no
Nigerian linguist checked any of this work, and none is assumed or promised.**

**Verdict carried over.** Interim verdict: PASS WITH OPEN ITEMS. The only blocker (B1) was applied in
full by the resolver; no blocker is outstanding, none ends as `owner`, and no concept of the map is
pending. Outcomes: 29 applied, 0 rejected, 2 owner (B7 and B9, whose applied parts are
described in their rows).

**What the resolver verified today (9 December 2026).**
- UD_Naija-NSC: `LICENSE.txt` and `README.md` re-fetched from
  https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/master/ (HTTP 200; licence
  wording as quoted in the notes; README "License: CC BY-SA 4.0", contributors line read) [V].
  The test split `pcm_nsc-ud-test.conllu` downloaded (HTTP 200; identical to Reviewer B's copy by
  MD5) [V]. Every UD figure cited by either reviewer was recounted from the train, dev and test
  `.conllu` files (FORM, UPOS and DEPREL columns, and the `text_orthographic` tier) [V computed].
  All of them reproduced.
- APiCS language 17: the CLDF `values.csv`, `parameters.csv`, `codes.csv` and `examples.csv` that
  Reviewer A fetched from https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/ were
  re-read: F23, F41, F42, F44, F52, F70, F92, F100, F103, F108, F112, F113, F120 and examples 17-8,
  17-9, 17-73, 17-75, 17-78, 17-87, 17-99, 17-101, 17-103 to 17-106, 17-157, 17-158, 17-184,
  17-189, 17-260, 17-262 [V]. Every APiCS claim of Reviewer A holds.
- `ios/Okiri/Services/MasteryRule.swift` (header) and `docs/languages/pcm.md` §4 (no pcm
  recogniser, pcm not an Agents language) [V-doc]; `docs/vocabulary-frequency-plan.md` §1.2 (DRM
  and database-right rows) [V-doc].
- `validate.py` after all edits: 187 concepts, OK [V computed].

---

## Reviewer A (linguistic accuracy)

Sources used by A: APiCS 17 CLDF export [V]; UD_Naija-NSC train + dev recounted by UPOS and
deprel [V computed]; everything else [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map; notes | `pronouns-pcm`, decision 2, `everyday-spelling-pcm`; notes §4 rule 2, §5 Q3 | major | UD *de* is the 3pl subject pronoun "they" (PRON nsubj 1,076 of 1,104), not a spelling of *dey*; `pronouns-pcm` omits it and the *dey/de* fold would merge two words | applied |
| A2 | map; notes | `complement-sey`, decision 2; notes §4 rule 2 | major | *say* is the speech verb (630, all VERB); only *sey* is the complementiser (1,595 SCONJ). Counting "sey 1,698, say 720" as complementiser evidence and folding *sey/say/se* corrupts the rank list | applied |
| A3 | map | table and implementation list | major | Concept descriptions shipping to the app contain unsourced Naija clauses and altered APiCS examples (17-8, 17-184, 17-106, 17-99) | applied |
| A4 | map; notes | `complement-sey`; A1/A2 mediation blocks | major | `complement-sey` at B1 though *sey* is a top-ten spoken form and A1/A2 relay frames use *dem sey*; suggests re-level to A2 (and, lighter, simple *wey* relatives at A2) | applied (re-level); *wey* at A2: owner, log 3 |
| A5 | map; notes | `deep-naija-recognition` | major | `deep-naija-recognition` lists realis *kom* as deep and recognition-only; APiCS *ko̱m* is the A2 *con* | applied |
| A6 | map | `negation-no-pcm`, `negation-with-markers-pcm` | minor | "*no* before the marker for every negative" is too strong: irrealis *for* precedes *no* (F44, ex 17-73) | applied |
| A7 | map | `possessive-before-noun-pcm`, `pronouns-pcm` | minor | Possessives omit *your* and *our*; 1sg object should display as *me* (UD 867) not *mi* (2) | applied |
| A8 | map | `questions-pcm`, `everyday-connectors` | minor | *abi* is mostly a tag (initial 10, medial 30, final 8), not only "in front"; *abi* "or" missing | applied ("or" reading stays [I]: owner, log 4) |
| A9 | map; notes | `body-vocab` | minor | "leg covers leg and foot" mis-sourced to F113 (finger/toe, differentiated) | applied |
| A10 | map | `interjections-and-clicks-pcm` | minor | Only the teeth-suck click described; APiCS records a click meaning "no" (F108, ex 17-189) | applied |
| A11 | map; notes | pronunciation notes, notes §3 | minor | Tone notes miss the rare downstep, the stress contour rule and the single-tone vs fully specified split (F120) | applied |
| A12 | notes | `stative-verbs-as-adjectives`, `comparative-pass` | minor | Two wrong transfer notes: Hindi needs *hai*; the zh-Hans comparative note is garbled | applied |
| A13 | notes | §4, §5, `quantifiers-pcm` | minor | Open items settleable now: *meh* = *make*; *plenty* is a stative verb (F23); *de* by A1 | applied |
| A14 | map | `serial-verbs-pcm`, `take-instrument-chains` | minor | Comitative *follow* chain missing (F70) | applied |
| A15 | map | `comparative-pass` | minor | "*pass* alone for 'too much'" unsourced and untagged | applied |
| A16 | map; notes | `relative-clauses-wey` | minor | Resumptive pronoun presented as the norm in *wey* relatives; F92 is the Port Harcourt lect, gaps are common in UD | applied |

A's overall view: well grounded in APiCS; no blockers; PASS once the five majors are resolved.

## Reviewer B (pedagogy and completeness)

Sources used by B: `validate.py`, scripts over both files, `MasteryRule.swift`, `curriculum-map.md`
§2, `docs/languages/pcm.md` §4, UD train/dev/test downloaded today, UD `LICENSE.txt` and `README.md`
re-fetched (HTTP 200), FineWeb-2 card.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | descriptions (about 20 rows) | blocker | About 20 Naija sentences (invented or altered APiCS examples) in the descriptions that ship as `Concept.description` | applied |
| B2 | notes | all blocks | major | Only 16 of 187 blocks state mastery evidence, and those invent thresholds ("80%", "4 of 5") the app does not use | applied (rule stated once by category; log 5) |
| B3 | notes | about 19 grammar concepts | major | About 19 grammar concepts (incl. core A1 and both C1 grammar concepts) have recognition items only, so they can never be mastered under MasteryRule | applied |
| B4 | notes | §2 preamble | major | The feed path is never addressed; no block says which feed item proves it | applied |
| B5 | map | `regional-variety-recognition`, `strong-language-awareness`, `sung-and-chanted-naija`, `regional-accents` | major | Four concepts are recognition-only in the notes but unflagged in the map; the planner would ask learners to produce insults | applied |
| B6 | notes | speaking-proof blocks | major | Several proofs depend on scored speech, which does not exist for pcm at launch | applied |
| B7 | map | `deep-naija-production`, `cando.c2.grammar`, `cando.c2.interaction` | major | `cando.c2.grammar` served only by `deep-naija-production` (deep Delta style, AI-rubric only); `cando.c2.interaction` has one server | owner (second servers applied; level-up counting: log 6) |
| B8 | notes; map | A1 frames | major | Early frames use later forms with no prerequisite or chunk note (A1 *dem sey*, *make* counter-offer, particle *o*, *dey stay*, *dey sweet*) | applied |
| B9 | notes | V2, §4 | major | V2 marked covered, but concepts carry only ~930/1,267/1,597/2,130 lemmas; the rest of each band has no home | owner (route written; shipping: log 7) |
| B10 | map; notes | judgement calls, tag legend | major | Verification still routed to native speakers who do not exist | applied |
| B11 | map; notes | prerequisites | minor | Odd prerequisites: `complement-sey` ← `anterior-bin`; `if-clauses-pcm` ← `irrealis-for-conditional`; `hopes-plans-ambitions` ← `irrealis-for-conditional` (and a wrong *for* + VERB plans frame); `weather-vocab` ← `days-months-seasons` | applied |
| B12 | notes | §4 (now frequency file) | minor | Licence claim correct (re-checked), but understates the no-ETM obligation, drops the database-right caveat and the README contributors | applied |
| B13 | map; notes | new rows, §5 Q8, §4 | minor | Counts reproduce; open item 8 stale (test split downloads); new rows mix train+dev [V computed] with the map's full [M]; bigram rule unstated | applied |
| B14 | notes | §4 (now frequency file) | minor | Rank bands above ~2,000 cannot come from UD (counts of 1–2); splice method with FineWeb-2 unstated; low-confidence flag too late | applied |
| B15 | notes; map | §1, `labial-velars-kp-gb`, G30, R4 | minor | P1 consonants only inside `vowel-system-pcm`; G30 claim untagged and untested; R4 exposure from A2 | applied |

B's overall view: structure sound; FAIL until B1 is fixed; then PASS WITH OPEN ITEMS once B2–B10 are
resolved or logged.

## Disagreement log

Every point where the reviewers disagreed, every finding resolved only in part, and every item left
open by the interim resolution. There were no rejections: every claim the resolver could check (UD
counts, APiCS values and examples, licence wording, MasteryRule text, `docs/languages/pcm.md` §4)
reproduced. `owner` rows are also numbered items 14–25 of the map's "Judgement calls to verify"
(row 14 refers to items 1–13 themselves).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Severity of the invented sentences (A3 vs B1) | major; no blockers | blocker: the descriptions ship as `Concept.description` | Treated as a blocker and fixed in full (B1) | `notes/README.md` §4 defines a blocker as something that would teach something false; an invented sentence shown to every learner meets it. Both agree on the fix | resolved |
| 2 | How to repair the *sey* ordering problem (A4 vs B8) | re-level `complement-sey` to A2 | chunk note for the A1 frame or a real prerequisite | Both: re-levelled to A2, and the A1 frame keeps *dem sey* as a fixed chunk | Frequency verified (1,711 tokens); an A1 concept cannot take an A2 prerequisite; B11's prerequisite change is consistent | resolved |
| 3 | Simple *wey* relatives at A2 (A4, lighter part) | *wey* (1,501) is frequent enough to start at A2 | not raised | Not adopted now; `g-relative-basic` carries `late:` in the coverage block; map judgement call 14 | The map puts clause-building at B1; a learner-data check of A2 clip lines needing *wey* would settle it | owner |
| 4 | A8, *abi* as "or" | reading tagged [I] | not raised | Kept [I] (verify); map judgement call 15 | UD tags 25 of 55 *abi* as CCONJ cc, which supports but does not prove the meaning; reading the 25 sentences against their `text_en` glosses would settle it | owner |
| 5 | B2, a mastery line in every block | not raised | a clause in each of 187 blocks | Rule stated once by category in the notes preamble; conflicting thresholds removed | Nothing in MasteryRule depends on repetition; blocks that differ say so | resolved |
| 6 | B7, whether `deep-naija-production` counts for level-up | not raised | make it optional | Owner decision; map judgement call 16 | The map format has no field for optional concepts; C2 grammar no longer depends on it | owner |
| 7 | B9, band concepts vs the vocabulary model | not raised | band concepts or the vocabulary model | Vocabulary model and feed route chosen (frequency file, Lessons and feed); map judgement call 17 | Depends on the vocabulary model shipping for pcm | owner |
| 8 | B13, *now now* 26 vs 30 | 26 (train + dev, `text_orthographic`) | 30 (different tier and tokeniser) | Tier and bigram rule stated (frequency file, Build) | Not a disagreement about the data | resolved |
| 9 | Feed and Text-scene items for every grammar concept (verdict open item 3; notes open question 11) | not raised | B3, B4 | Must be built before a pcm level is certified; map judgement call 18 | Implementation, not a document change | owner |
| 10 | `docs/curriculum/README.md` index row for pcm still 182 (verdict 4; notes Q1) | not raised | not raised | Should read 48 | 38 | 35 | 27 | 23 | 16 = 187; map judgement call 19 | Out of scope for session 8 (file owned elsewhere) | owner |
| 11 | Readings still [I] (verdict 5; notes Q2, Q13) | A8, A12 | not raised | Listed in map judgement call 20 with the sources that would settle them | No published source read and no corpus test run; AI-only rule | owner |
| 12 | Common Voice CC0 not re-verified; Leipzig `pcm` unknown (verdict 7; notes Q7) | not raised | B12 (licences) | Common Voice kept as an internal cross-check only (frequency file); map judgement call 21 | Licence page not readable; anti-bot page | owner |
| 13 | FE-21 exemption for `deep-naija-recognition` (verdict 8; notes Q10) | A5 | B3 | Recognition-only grammar concept needs the exemption; map judgement call 22 | Owner decision FE-21 | owner |
| 14 | Map judgement calls 1–13 (verdict 9; notes Q9) | — | B10 | Each needs a published source or a corpus test, or stays [I] | AI-only rule | owner |
| 15 | Habitual *kin* (verdict 10; notes Q5) | not raised | not raised | Stays out (0 tokens in UD train + dev); map judgement call 23 | Only a published source could add it | owner |
| 16 | `strong-language-awareness` at C1 while skits reach learners from A2 (notes Q6) | not raised | B15 (R4 exposure) | Kept at C1 with early warnings in `interjections-and-clicks-pcm` and an A2 feed content-strength label; map judgement call 24 | Placement vs content policy is an owner choice | owner |
| 17 | Fields written during the migration (see Post-review changes) | not reviewed | not reviewed | Listed below; checked by an independent third AI pass ("Post-migration check (reviewer C)", 15 findings, all applied); map judgement call 25 marked resolved | Neither reviewer saw them; reviewer C covered the coverage mapping, the new Use, Pitfalls and Sources text, the phonology tables and pairs, and the frequency licence | resolved |

## Resolution detail (kept from the interim record)

The resolver's table as written on 9 December 2026, unchanged. "Partly" there corresponds to
"applied" plus a log row here (A4, A8 via logs 3 and 4; B2 via log 5) or to "owner" (B7, B9 via logs 6
and 7).

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `pronouns-pcm` adds *de* "they" (subject before a marker or verb) and *me*; decision 2 grader list, `everyday-spelling-pcm` (map and notes), notes §4 rule 2: *de* folds into *dey* only in a marker or verb slot; §5 Q3 closed | Recounted: full treebank *de* 1,226, PRON 1,226, nsubj 1,193; next token AUX 716 / VERB 438 [V computed] |
| A2 | accepted | `complement-sey` Forms now *sey* alone (1,711 SCONJ; discourse/quotative 258); notes block and §4 rule 2 count *say* as the verb lemma; grader still accepts *say/se* for the complementiser | Recounted: *say* 707, all VERB [V computed] |
| A3 | accepted | Same fix as B1 (below) | Rule `can-do.md` §3 |
| A4 | partly | `complement-sey` re-levelled B1 → A2 with a note, prerequisite dropped, can-dos now `cando.a2.grammar`, `cando.a2.speaking`; `relaying-the-main-point` gains `complement-sey` as prerequisite; A1 `relaying-simple-information` teaches *dem sey* as a fixed chunk. Not adopted: moving simple *wey* relatives to A2 | Frequency (*sey* 1,711) and the A1/A2 frames; *wey* at B1 is a judgement call A marked "lighter" and the map already defers clause-building to B1 |
| A5 | accepted | `deep-naija-recognition` (map and notes) drops *kom*, cites F100 completives *finish, taya, kpákpá*, says *kom* = mainstream *con*; inchoative reading pointed to `aspect-nuance-pcm` | F44, F52, ex 17-87 [V] |
| A6 | accepted | "every" → "nearly every"; *for* + *no* + *bin* + *dey* order added to both negation concepts and the irrealis concept | F44 comment, ex 17-73 [V] |
| A7 | accepted | Possessives *my, your, im (his/her), our (awa), una, dem*; *me* is the display object form, *mi* the SNO/APiCS layer | UD full: *your* 559, *our* 237, *me* 958, *mi* 2 [V computed] |
| A8 | accepted | `questions-pcm`: *abi/shebi* before the statement or *abi* as a tag; `everyday-connectors` adds *abi* "or", tagged [I] (verify) with the UD count | Full: initial 10, medial 35, final 10; 25 of 55 tagged CCONJ cc [V computed], which supports but does not prove the "or" reading |
| A9 | accepted | `body-vocab`: hand/arm F112 [V]; finger/toe differentiated F113 [V]; leg/foot [I] (verify) | F113 is about finger/toe [V] |
| A10 | accepted | Alveolar click "no" added (map description and Forms; notes Situation) | F108, ex 17-189 [V] |
| A11 | accepted | Notes §3 Tone and `stress-and-rhythm-pcm` block carry the downstep, the HL/LH contour rule and the single-tone vs fully specified split | F120 comment [V] |
| A12 | accepted | hi moved to the "insert a copula" group; zh-Hans note rewritten (standard after *pass*, reverse of A 比 B ADJ; Cantonese 過 matches) | [I], uncontroversial; F41/F42 [V] |
| A13 | accepted | *meh* folded into *make* (AUX/SCONJ) and §5 Q4 closed; `quantifiers-pcm` notes *plenty* as a state verb (map and notes) | *meh* full 191: AUX 140, SCONJ 39 [V computed]; F23 comment [V] |
| A14 | accepted | `serial-verbs-pcm` adds *follow* + PERSON + VERB; `take-instrument-chains` cites F70 for the contrast | F70 comment [V] |
| A15 | accepted | "*pass* alone for 'too much'" removed from the description; *too*, *too much* for excess added; source column records the removal | No source; *too much* 20 [V computed] |
| A16 | accepted | `relative-clauses-wey` (map and notes): gap and resumptive pronoun both taught and accepted, ex 17-157/17-158 cited | F92 (90/10 in the Port Harcourt lect) [V]; UD next token PRON 709 vs AUX/VERB 589 [V computed] |
| B1 | accepted | Every Naija clause in the "What it covers" column and implementation list replaced by a slot frame or an APiCS number: `object-clitic-am`, `possessive-before-noun-pcm`, `plural-dem-pcm` (Forms), `stative-verbs-as-adjectives`, `locative-dey`, `negation-no-pcm`, `have-get`, `weather-vocab`, `likes-and-dislikes`, `completive-don`, `negative-concord-pcm`, `emphatic-possessive-own`, `comparative-pass`, `make-subjunctive`, `health-vocab`, `feelings-vocab`, `group-task-language`, `relative-clauses-wey`, `irrealis-for-conditional`, `passive-dem-impersonal`, `take-instrument-chains`, `expressing-opinion`, `checking-understanding`, `predicate-cleft-pcm`, `topic-and-dislocation-pcm`. The resolver also found and replaced one more invented clause in the en contrast notes (`bare-verb-reading-pcm`) | Rule `can-do.md` §3; descriptions ship to the app |
| B2 | partly | §2 preamble now states the mastery rule in `MasteryRule` terms (earn line, two days, recognition + recall, one productive use for grammar, recognition-only exception) and maps it per category; every invented threshold ("80%", "4 of 5", "5 of 5", "mastery = …") removed; blocks that name items say which proof each supplies. Not done: a separate "Mastery evidence" line in all 187 blocks | One rule stated once and applied by category is the same evidence, without 187 repetitions; blocks that differ say so |
| B3 | accepted | Recall and productive items added to all 19 named concepts, incl. a concept-own typed item for `no-inflection-pcm` and typed items for `aspect-nuance-pcm` and `stance-particles-nuance` (the C1 grammar servers); also `copula-na-be`, `determiners-di-one`, `object-clitic-am` | MasteryRule needs recall and productive use for grammar |
| B4 | accepted | §2 preamble "Feed path": tagged recall quick checks + Text-scene targets per category; Say it proves nothing | `MasteryRule.swift` header |
| B5 | accepted | "Recognition only." appended to `regional-variety-recognition`, `strong-language-awareness`, `sung-and-chanted-naija`, `regional-accents`; decision 1 list updated; notes blocks updated | Planner reads the flag; nobody is asked to produce insults |
| B6 | accepted | Typed Text-scene proof routes for `introducing-yourself`, `everyday-transactions`, `spoken-fillers`, `structuring-an-argument`, `storytelling-and-anecdote`, `debate-and-persuasion`; AI rubric for `deep-naija-production` is explicitly not mastery evidence; §2 preamble states speech is not a pcm proof route at launch | `docs/languages/pcm.md` §4: recogniser not built, pcm not an Agents language |
| B7 | partly | `self-repair-and-restructuring` also serves `cando.c2.grammar` (re-described: control of markers, clefts and reference while restructuring); `building-consensus` also serves `cando.c2.interaction`. Not decided: whether `deep-naija-production` should count for level-up (the map has no field for that) | C2 grammar no longer depends on deep Delta production; the counting question is an owner decision |
| B8 | accepted | Chunk notes for *dem sey/e sey* (A1 relay), *make* counter-offer, particle *o* (`simple-online-posts`, `greetings-politeness`), *dey stay* (`introducing-yourself`); `likes-and-dislikes` gains `progressive-habitual-dey`; `relaying-the-main-point` gains `complement-sey` (now A2) | Same-or-lower prerequisites where possible, chunk otherwise |
| B9 | partly | Notes §4 "Words beyond the topic concepts": the rest of each band is taught and counted through the vocabulary model and the feed, toward receptive targets, never toward concept mastery; V2 row says so. Not done: per-level band concepts | Adding band concepts would duplicate the vocabulary model; whether that model ships for pcm is an open implementation item |
| B10 | accepted | Judgement calls 1, 5, 8, `greetings-politeness` source, header tag legend, notes `greetings-politeness`, §3 and §5 reworded to published sources (Faraclas 1996, Deuber 2005, BBC usage), corpus tests, or "stays [I]" | AI-only rule |
| B11 | accepted | `complement-sey` ← none; `if-clauses-pcm` ← `future-go`; `hopes-plans-ambitions` ← `future-go`, `modals-wan-fit` and the *for* + VERB plans frame removed; `weather-vocab` ← none | Prerequisites must reflect what is needed |
| B12 | accepted | §4 share-alike paragraph: no-ETM obligation stated, DRM-free TSV as the required mitigation, EU database-right caveat for per-clip payloads, README contributors named | Re-fetched LICENSE.txt and README [V]; `vocabulary-frequency-plan.md` §1.2 [V-doc] |
| B13 | accepted | Five new map rows recounted on the full treebank and tagged [M UD] (e.g. *all* 367, *inside* 304, *now now* 28, *church* 49, *dat one* 150); notes keep their train + dev counts with the label explained in the header; §5 Q8 closed; bigram rule stated in §4 | Resolver reproduced author (26) and B (30) for *now now*: the difference is the tier (`text_orthographic` vs `text` with prosodic marks); the rule now names the tier |
| B14 | accepted | Rank bands: B1 and above from FineWeb-2 (de-Bibled) + clip pool, UD as a cross-check; splice rule (common key, per-million rates, spoken ≥ written weight); low confidence from B2 | 3,816 lemma types in train + dev [V computed] |
| B15 | accepted | `labial-velars-kp-gb` re-described to cover *ny* and prenasalised sounds (map and notes); G30 tagged [I] with one recognition item each in `religious-register-pcm` and `literary-and-journalistic-register`; R4: A2 feed content-strength label written into `interjections-and-clicks-pcm` | Coverage claims should match concept content |

## Post-review changes (migration)

Made on 9 December 2026 by the migration agent, after the reviews; **neither reviewer saw them**
(log row 17):

1. **Map:** new `## Completeness checklist` with the ```coverage block (STANDARD §3.4): a row for each
   of the 65 universal domains (one `n/a`: `g-case-system`; one `late:`: `g-relative-basic`, which
   starts at B1 by the resolver's decision, log 3), no `shared:` rows (all 103 shared ids are in the
   map), and `specific` rows for the remaining Naija-specific concepts. Mapping choices that go beyond
   the interim table: `no-inflection-pcm` realises `g-nominal-classification`; `common-verbs`,
   `copula-na-be`, `have-get` realise `g-core-irregular-verbs`; `institutional-and-diplomatic-register`
   realises `g-nominal-style`; `full-marker-system-pcm` and `make-subjunctive` realise `g-mood-full`.
   The interim checklist table (old notes §1) moved into the same section verbatim. Judgement calls
   14–25 added. No concept added, re-levelled, renamed or removed; `validate.py` still 187, OK.
2. **Notes:** re-laid to STANDARD §2.2 (gate block, `## A1`…`## C2`, `### id` entries, five
   fields). New text: the **Use** and **Pitfalls** of the 44 vocabulary and 17 pronunciation entries and
   the **Pitfalls** of the 70 phrasing and register entries (each tagged *(judgement)*, [I] or with the
   source it repeats); every **Sources** field (built from the map's source column, with the map's [M]
   tags rendered as [V computed]). Old §3 moved to `phonology/pcm.md`, old §4 to `frequency/pcm.md`.
3. **Phonology file** (new): IPA vowel, consonant and tone tables. APiCS 17 F119–F130 re-read today
   from the CLDF export [V]; one fact the reviewers did not see: F125 records only [ʃ] among the
   palato-alveolar sibilants, so [ʒ] (SNO *zh*) is noted as marginal [I]. Consonant cells not stated by
   APiCS or SNO are tagged [I]. The "Speech technology notes" section (failure points, content rule) is
   new text, tagged [I] / *(judgement)*.
4. **Frequency file** (new): gate keys; licence re-read today (LICENSE.txt, README and the CC BY-SA
   4.0 legal code, all HTTP 200) [V]; version pin = UD_Naija-NSC master commit
   `8877d801f1ad9e5e7eb52f509d83f25d6695c2e1`; a sources table that also lists the candidates
   rejected; proposed band edges `[500, 1_000, 2_000, 3_000, 4_500, 6_500, 9_000]` *(judgement)*; a
   filtering rule (PROPN and artefacts) and hand-pinned lists *(judgement)*. The primary source is
   unchanged; it clears the licence rule.
5. **This file:** outcomes normalised; open items 3–10 of the interim verdict and the notes' open
   questions became `owner` log rows 9–16.

## Post-migration check (reviewer C)

Run on 9 December 2026 by a third, independent AI agent (workflow checker, separate run; lens:
linguistic accuracy and evidence honesty), over **only** the material listed in "Post-review changes
(migration)" above. No native speaker or Nigerian linguist was involved. What was read and re-checked:
STANDARD.md §2; the map's coverage block (all 65 domain rows and 5 `specific` rows) and judgement
calls 14–25; the Use and Pitfalls of all 61 vocabulary and pronunciation entries and the Pitfalls of
all phrasing and register entries in the notes (every Pitfalls line carrying *(judgement)*, [I] or an
undefined tag, about 80 entries), and the Sources field of all 56 grammar entries against the map's
source column; the whole phonology file; the whole frequency file.

Re-verified today: the APiCS CLDF export (`parameters.csv`, `values.csv`, `codes.csv`, `examples.csv`,
`languages.csv` from https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/, HTTP 200):
language 17 features F1, F13, F17, F18, F21, F23, F28–F30, F40, F41, F42, F44, F54, F58, F65–F68, F70,
F90, F92, F100, F103, F108–F130 and the segment features F131–F291, every grammar feature number
cited in the grammar Sources fields (names match the claims), examples 17-26, 17-64, 17-99 to
17-105, 17-189, 17-190, 17-191, 17-198, 17-200 to 17-203, 17-213, 17-214, 17-220, 17-260, and
language 8 (Jamaican) F122 [V]. The frequency licence: `LICENSE.txt` at the gate's `licence_url`
(HTTP 200, CC BY-SA 4.0 wording as quoted), `README.md` ("License: CC BY-SA 4.0", contributors as
listed), the CC BY-SA 4.0 legal code (HTTP 200; Effective Technological Measures clause and "same
License Elements" clause present; "NonCommercial" absent), and `git ls-remote` of UD_Naija-NSC master
= `8877d801f1ad9e5e7eb52f509d83f25d6695c2e1`, the gate's pin [V]. The primary source is unchanged by
the migration; `commercial_use: yes` and `share_alike: yes` are accurate. The default band edges in
`TargetLanguageConfig.swift` are `[500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]`, so "the default's
first four edges" is accurate [V-doc]. No concept was added by the migration (187, unchanged); no id
was renamed or deleted in this check. Tone pairs *sista*/*sìsta* (ex 17-213) and *de*/*dè* (ex 17-214)
are real APiCS pairs; *bába*/*baba* (SNO guide) was not re-read and stays [V-doc map].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | phonology | Inventory, consonant table | major | The rhotic was given as [r]; APiCS F183 (trill [r]) is "does not exist" and F184 (flap [ɾ]) is "exists (as a major allophone)" | applied: [ɾ] [V F184], row renamed "Flap, lateral" |
| C2 | phonology | Inventory, consonant table | minor | "Cells marked [I] are not stated by either source": false, APiCS segment features F131–F221 state every one of them | applied: each cell tagged with its feature number [V]; gate `inventory_source` names the segment features |
| C3 | phonology | Inventory, consonants | minor | [ʒ] kept as "marginal" without the APiCS value; F196 says it does not exist. [kʷ] (F148, major allophone) and the minor allophones [ʔ ɣ tʃʰ kʰ ᵐb] not mentioned | applied: F196 cited; one line lists F148, F155, F201, F161, F163, F231 |
| C4 | phonology | Inventory, consonants | minor | "Prenasalised segments occur in African-origin words (F129 [V])": F129 has no comment and says nothing about origin | applied: F129 for existence, F231 for [ᵐb], origin claim tagged [I] |
| C5 | phonology | Inventory, vowels | minor | Seven vowels sourced only to Wikipedia; "vowel length is not contrastive [I]" although APiCS records long vowels as minor allophones only; "unlike Patwa" untagged | applied: F252–F259, F263, F273, F274–F281, F287 and APiCS 8 F122 cited [V] |
| C6 | phonology | `tone-and-pitch-pcm` Target | minor | Pronoun emphasis by tone attributed to F120; the source is F17 (independent vs dependent pronouns by tone) | applied |
| C7 | phonology | Connected speech; `connected-speech-pcm` Sources | minor | *e* for *im* attributed to AP17 F17; F17 gives only dependent 1sg *à* | applied: *à* [V F17 comment], *e* for *im* [I] |
| C8 | phonology | Tone; `labial-velars-kp-gb` Sources | minor | Examples 17-213, 17-214, 17-220, 17-260 tagged [V-doc map] although checkable; 17-214 is "be vs INCOMPLETIVE AUXILIARY" | applied: re-read, tagged [V], gloss aligned |
| C9 | notes | 69 phrasing and register Pitfalls | minor | Pitfalls end with the tag `{J}`, which is not an evidence tag of the standard or the map legend (migration artefact) | applied: rendered *(judgement)* |
| C10 | notes | `false-friends` Pitfalls | minor | *leg* for leg and foot cited to F112 [V-doc]; F112 is hand/arm only and the leg reading is [I] (map judgement call 20) | applied |
| C11 | notes | 16 pronunciation Teach and prove; `object-clitic-am`, `everyday-vocab`, `religious-register-pcm`, `stress-and-rhythm-pcm`, open question 3 | minor | Cross-references to old §3 and §4, which moved to other files; doubled full stops; "transcript-only today … today" | applied: pointed to `phonology/pcm.md` and `frequency/pcm.md` |
| C12 | map | coverage `g-nominal-classification` | minor | Cites F54 (suppletion) and F58 (case alignment), which say nothing about gender or noun class | applied: F13, F40 [V]; noun class and animacy [I] |
| C13 | map | coverage `g-negation-basic` | minor | "One negator no before verb or marker" repeats the claim review A6 corrected in the concept (irrealis *for* precedes *no*; *never* replaces *no* + *don*) | applied: F44, F100, F101 [V] |
| C14 | map | coverage `g-case-system` (n/a) | minor | Justification "pronoun forms differ mainly by tone" describes independent vs dependent pronouns (F17), not case | applied: F58 (no case on full NPs) and F59 (pronoun subject/object) [V]; `n/a` kept |
| C15 | map | coverage `g-word-order-clauses`, `g-core-irregular-verbs` | minor | F1 tagged [V-doc map contrast notes] though checkable; "no suppletive verbs" unsourced | applied: F1 [V], F54 [V] |

Not findings: the coverage mapping choices named in "Post-review changes" item 1 (`no-inflection-pcm`
for `g-nominal-classification`, `common-verbs`/`copula-na-be`/`have-get` for `g-core-irregular-verbs`,
`institutional-and-diplomatic-register` for `g-nominal-style`, `full-marker-system-pcm`/`make-subjunctive`
for `g-mood-full`) are defensible for a language without the morphology; the vocabulary and
pronunciation Use lines invent no Naija sentences; the native-language error claims are tagged
*(judgement)* or [I] and none contradicts a checked source (the zh-Hans 比 vs Cantonese 過 order and the
F65–F68, F108, F115–F117 claims were checked [V]). Outcomes: 15 applied, 0 owner, so nothing new goes to
the map's judgement calls; log row 17 and map judgement call 25 are resolved. After the edits:
`acceptance.py --lang pcm -v` C1–C6 pass, curriculum gate pass; `validate.py` 187 concepts, OK
[V computed].

## Evidence pass (sources fetched)

Tags upgraded: 23 (1 `[I]` to `[V-att]`; 22 `[V-doc]` or search-summary `[V]` tags re-verified from a page read today, each only for the claim the page states). No `[V computed]` tag was touched.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | APiCS Online 17 (page) | https://apics-online.info/contributions/17 | fetched 2026-12-09 (feature table not rendered; licence line only) | licence CC BY 4.0 | 1 | 0 |
| 2 | APiCS CLDF export (values, parameters, codes, examples) | https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/ | fetched 2026-12-09 | F41, F42, F48, F74, F112, F113; examples 17-9, 17-62, 17-120, 17-121; 269 examples for language 17 | 1 | 0 |
| 3 | SNO guide (IFRA-Nigeria page) | https://ifra-nigeria.org/research/former-projects/89-guide-to-standard-naija-orthography-an-nla-harmonized-writing-system-for-common-naija-publications | fetched 2026-12-09 | 23 letters + 5 digraphs (ch gb kp sh zh), e/o cover two qualities, high tone only marked, bába/baba, July 2009 conference, wok/woka, awa and mi | 12 | 0 |
| 4 | Wikipedia, Nigerian Pidgin | https://en.wikipedia.org/wiki/Nigerian_Pidgin | fetched 2026-12-09 | seven vowels, two tones, pitch-accent view, no tone marking in most texts, dialect list, 4.65M L1 / 116M L2 | 5 | 0 |
| 5 | UD_Naija-NSC README | https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/master/README.md | fetched 2026-12-09 | licence, genre, lemmas, contributors (already `[V]`); README intro says 9,242 sentences and 140,729 tokens (punctuation included), unlike the computed 9,240 / 101,090 orthographic words; not changed, different counting basis | 0 | 0 |
| 6 | FineWeb-2 metadata | https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2 | fetched 2026-12-09 (`license: odc-by`; `pcm_Latn` config not visible in the truncated list) | licence front matter | 1 | 0 |
| 7 | Nigerian Pidgin ASR 1.0 metadata | https://huggingface.co/api/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 | fetched 2026-12-09 | `license: cc-by-4.0` | 1 | 0 |
| 8 | Common Voice statistics | https://commonvoice.mozilla.org/api/v1/stats/languages | fetched 2026-12-09 | pcm 13 h, 60 speakers, 987 sentences; CC0 licence not on this page, stays `[I]` | 1 | 0 |
| 9 | Naija Wikipedia siteinfo | https://pcm.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics&format=json | fetched 2026-12-09 | 1,743 articles | 1 | 0 |
| 10 | BBC News Pidgin home page | https://www.bbc.com/pidgin | WebFetch blocked; read with curl (HTTP 200); headlines contain kpai, afta, pipo, wetin, dey (existing `[V BBC]` tags confirmed); BBC terms not read | existing tags | 0 | 0 |
| 11 | Leipzig Corpora Collection | https://wortschatz.uni-leipzig.de/en/download/ | unreachable: anti-bot challenge recorded 9 Dec; not retried | none | 0 | 0 |

Not re-fetched: CC BY-SA 4.0 legal code and `LICENSE.txt` (`licence_checked` already `[V]` with both read on 9 Dec); Common Voice CC0 licence (Mozilla Data Collective, JavaScript page) stays `[I]`.

### Corrections and downgrades

No claim was contradicted by a fetched source.

Note on source 5: the map's 9,240 sentences is a computed figure over the conllu files; the README's 9,242 is a different count and is left as a note for the next rebuild.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (26 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-pcm-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 2 | `notes/pcm.md:361` | [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12… | hold | Nigerian Pidgin raw: 23 consonants, seven vowels, two tones; SNO page: tone marking |
| 4 | `notes/pcm.md:401` | [V SNO guide, ifra-nigeria.org, read 2026-12-09]… | hold | SNO page (ifra-nigeria.org): 28 letters = 23 single + 5 digraphs ch, gb, kp, sh, zh; high tones marked (´) |
| 9 | `phonology/pcm.md:32` | [V SNO guide, ifra-nigeria.org, read 2026-12-09]… | hold | generic |
| 21 | `frequency/pcm.md:45` | [V Common Voice stats API, commonvoice.mozilla.org/api/v1/st… | hold | Common Voice stats API: pcm 987 sentences, 13 validated hours, 60 speakers |
| 22 | `frequency/pcm.md:46` | [V Nigerian Pidgin ASR 1.0 card metadata, huggingface.co/api… | hold | HF dataset API: license cc-by-4.0 |
