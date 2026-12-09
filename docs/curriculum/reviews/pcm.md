# Nigerian Pidgin (pcm, Naijá): review record

**Status:** resolver pass, session 8 (languages B), 9 December 2026. Format: `notes/README.md` §4.
Files reviewed: `docs/curriculum/pcm.md` (the map) and `docs/curriculum/notes/pcm.md` (the notes).

**Who reviewed.** Two independent AI reviewers (A: linguistic accuracy; B: learning design and
evidence) worked without seeing each other's findings and edited no files. The resolver, also AI,
checked each claim before deciding. **No native speaker of Naija and no Nigerian linguist checked
any of this work, and none is assumed or promised.** Where neither reviewers nor resolver could
settle a point from a published source or a corpus count, it is logged as open below.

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

## Reviewer A: linguistic accuracy

Sources used by A: APiCS 17 CLDF export [V]; UD_Naija-NSC train + dev recounted by UPOS and
deprel [V computed]; everything else [I].

| # | Severity | Finding (short) | Files |
|---|---|---|---|
| A1 | major | UD *de* is the 3pl subject pronoun "they" (PRON nsubj 1,076 of 1,104), not a spelling of *dey*; `pronouns-pcm` omits it and the *dey/de* fold would merge two words | map `pronouns-pcm`, decision 2, `everyday-spelling-pcm`; notes §4 rule 2, §5 Q3 |
| A2 | major | *say* is the speech verb (630, all VERB); only *sey* is the complementiser (1,595 SCONJ). Counting "sey 1,698, say 720" as complementiser evidence and folding *sey/say/se* corrupts the rank list | map `complement-sey`, decision 2; notes `complement-sey`, §4 rule 2 |
| A3 | major | Concept descriptions shipping to the app contain unsourced Naija clauses (*I dey house*, *I get car*, …) and altered APiCS examples (17-8, 17-184, 17-106, 17-99) | map table and implementation list |
| A4 | major | `complement-sey` at B1 though *sey* is a top-ten spoken form and A1/A2 relay frames use *dem sey*; suggests re-level to A2 (and, lighter, simple *wey* relatives at A2) | map; notes A1/A2 mediation blocks |
| A5 | major | `deep-naija-recognition` lists realis *kom* as deep and recognition-only; APiCS *ko̱m* is the A2 *con* | map, notes |
| A6 | minor | "*no* before the marker for every negative" is too strong: irrealis *for* precedes *no* (F44, ex 17-73) | map `negation-no-pcm`, `negation-with-markers-pcm` |
| A7 | minor | Possessives omit *your* and *our*; 1sg object should display as *me* (UD 867) not *mi* (2) | map `possessive-before-noun-pcm`, `pronouns-pcm` |
| A8 | minor | *abi* is mostly a tag (initial 10, medial 30, final 8), not only "in front"; *abi* "or" missing | map `questions-pcm`, `everyday-connectors` |
| A9 | minor | "leg covers leg and foot" mis-sourced to F113 (finger/toe, differentiated) | map, notes `body-vocab` |
| A10 | minor | Only the teeth-suck click described; APiCS records a click meaning "no" (F108, ex 17-189) | map `interjections-and-clicks-pcm` |
| A11 | minor | Tone notes miss the rare downstep, the stress contour rule and the single-tone vs fully specified split (F120) | map, notes §3 |
| A12 | minor | Two wrong transfer notes: Hindi needs *hai*; the zh-Hans comparative note is garbled | notes `stative-verbs-as-adjectives`, `comparative-pass` |
| A13 | minor | Open items settleable now: *meh* = *make*; *plenty* is a stative verb (F23); *de* by A1 | notes §4, §5, `quantifiers-pcm` |
| A14 | minor | Comitative *follow* chain missing (F70) | map `serial-verbs-pcm`, `take-instrument-chains` |
| A15 | minor | "*pass* alone for 'too much'" unsourced and untagged | map `comparative-pass` |
| A16 | minor | Resumptive pronoun presented as the norm in *wey* relatives; F92 is the Port Harcourt lect, gaps are common in UD | map, notes `relative-clauses-wey` |

A's overall view: well grounded in APiCS; no blockers; PASS once the five majors are resolved.

## Reviewer B: learning design and evidence

Sources used by B: `validate.py`, scripts over both files, `MasteryRule.swift`, `curriculum-map.md`
§2, `docs/languages/pcm.md` §4, UD train/dev/test downloaded today, UD `LICENSE.txt` and `README.md`
re-fetched (HTTP 200), FineWeb-2 card.

| # | Severity | Finding (short) | Files |
|---|---|---|---|
| B1 | blocker | About 20 Naija sentences (invented or altered APiCS examples) in the descriptions that ship as `Concept.description` | map |
| B2 | major | Only 16 of 187 blocks state mastery evidence, and those invent thresholds ("80%", "4 of 5") the app does not use | notes |
| B3 | major | About 19 grammar concepts (incl. core A1 and both C1 grammar concepts) have recognition items only, so they can never be mastered under MasteryRule | notes |
| B4 | major | The feed path is never addressed; no block says which feed item proves it | notes |
| B5 | major | Four concepts are recognition-only in the notes but unflagged in the map; the planner would ask learners to produce insults | map |
| B6 | major | Several proofs depend on scored speech, which does not exist for pcm at launch | notes |
| B7 | major | `cando.c2.grammar` served only by `deep-naija-production` (deep Delta style, AI-rubric only); `cando.c2.interaction` has one server | map |
| B8 | major | Early frames use later forms with no prerequisite or chunk note (A1 *dem sey*, *make* counter-offer, particle *o*, *dey stay*, *dey sweet*) | notes, map |
| B9 | major | V2 marked covered, but concepts carry only ~930/1,267/1,597/2,130 lemmas; the rest of each band has no home | notes |
| B10 | major | Verification still routed to native speakers who do not exist | map, notes |
| B11 | minor | Odd prerequisites: `complement-sey` ← `anterior-bin`; `if-clauses-pcm` ← `irrealis-for-conditional`; `hopes-plans-ambitions` ← `irrealis-for-conditional` (and a wrong *for* + VERB plans frame); `weather-vocab` ← `days-months-seasons` | map, notes |
| B12 | minor | Licence claim correct (re-checked), but understates the no-ETM obligation, drops the database-right caveat and the README contributors | notes §4 |
| B13 | minor | Counts reproduce; open item 8 stale (test split downloads); new rows mix train+dev [V computed] with the map's full [M]; bigram rule unstated | map, notes |
| B14 | minor | Rank bands above ~2,000 cannot come from UD (counts of 1–2); splice method with FineWeb-2 unstated; low-confidence flag too late | notes §4 |
| B15 | minor | P1 consonants only inside `vowel-system-pcm`; G30 claim untagged and untested; R4 exposure from A2 | notes §1, map |

B's overall view: structure sound; FAIL until B1 is fixed; then PASS WITH OPEN ITEMS once B2–B10 are
resolved or logged.

---

## Resolution table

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

**Counts:** 31 findings; 27 accepted, 4 partly, 0 rejected.

---

## Disagreement log

1. **Severity of the invented sentences (A3 vs B1).** A rated it major ("no blockers"); B rated it a
   blocker because the descriptions ship as `Concept.description`. **Outcome:** treated as a blocker
   and fixed in full (B1 resolution). The resolver agrees with B: `notes/README.md` §4 defines a
   blocker as something that would teach something false, and an invented sentence shown to every
   learner meets it. Both reviewers agree on the fix.
2. **How to repair the *sey* ordering problem (A4 vs B8).** A proposed re-levelling `complement-sey`
   to A2; B proposed either a chunk note for the A1 frame or a real prerequisite. **Outcome:** both:
   re-level to A2 (A's argument from frequency, verified: 1,711 tokens), and the A1 frame keeps
   *dem sey* as a fixed chunk because an A1 concept cannot take an A2 prerequisite. B11's prerequisite
   change for `complement-sey` (drop `anterior-bin`) is consistent with both.
3. **A4's lighter suggestion, simple *wey* relatives at A2.** Not adopted. A's position: *wey*
   (1,501) is frequent enough to start at A2. Resolver's position: the map places all clause-building
   at B1 and `relative-clauses-wey` now teaches gap and resumptive forms, which is more than an A2 load;
   learners meet *wey* chunks in clips before B1 anyway. **Open:** a learner-data check of A2 clip lines
   containing *wey* (share of A2 feed lines that need it) would settle it.
4. **A8, *abi* "or".** A tagged the reading [I]. The resolver found UD tags 25 of 55 *abi* tokens as
   CCONJ cc, which supports the reading. Kept [I] (verify) in the map, because a CCONJ tag does not by
   itself show the "or" meaning. **Open:** reading the 25 sentences against their `text_en` glosses
   would settle it.
5. **B2, a mastery line in every block.** B asked for a clause in each of 187 blocks; the resolver
   stated the rule once by category in the §2 preamble and removed every conflicting threshold.
   **Outcome:** partly. Nothing in MasteryRule depends on the line being repeated, and blocks that
   differ (recognition-only, typed scene routes) say so.
6. **B7, whether `deep-naija-production` should count for level-up.** B suggested making it optional;
   the map format has no field for that. **Open:** owner decision.
7. **B9, band concepts vs the vocabulary model.** B offered two fixes; the resolver chose the
   vocabulary model and feed route. **Open:** depends on the vocabulary model shipping for pcm.
8. **B13, *now now* 26 vs 30.** Not a disagreement about the data: the author counted the
   `text_orthographic` tier (26 train + dev, 28 full), B a token stream with a different tokeniser.
   Resolved by stating the tier and bigram rule in notes §4.
9. **No rejections.** Every claim the resolver could check (UD counts, APiCS values and examples,
   licence wording, MasteryRule text, `docs/languages/pcm.md` §4) reproduced.

---

## Verdict

**PASS WITH OPEN ITEMS.** The blocker (B1) and all majors are resolved in the files, apart from
the remaining parts of the two majors resolved only in part (B7 and B9), which are owner or
implementation decisions listed below. `validate.py` passes: 187 concepts (A1 48, A2 38, B1 35,
B2 27, C1 23, C2 16), and the notes have exactly 187 blocks in map order with matching level and
category. Both reviewers and the resolver are AI; no native speaker checked the work.

**Open items**
1. B7 remainder: should `deep-naija-production` count for level-up, given that its only proof is a
   typed scene and no rated reference data exist? (owner)
2. B9 remainder: the words beyond the topic concepts (roughly 700 at A2, 700 at B1, 1,000 at B2,
   more above) rely on the vocabulary model and feed word cards; confirm that route ships for pcm.
3. The typed slot fills and Text-scene targets now named in the notes must be built for every grammar
   concept before a pcm level can be certified (notes §5 item 11).
4. `docs/curriculum/README.md` index row for pcm still reads 182 (48 | 34 | 35 | 26 | 23 | 16); it
   should read 48 | 38 | 35 | 27 | 23 | 16 = 187. Out of scope for this session.
5. Readings still [I]: *abi* as "or"; *leg* for leg and foot; equality forms and *no reach* in
   `comparative-pass`; the position of *small*; place-word order; *don tay*; *now now*; the functions
   in `reference-and-ellipsis-pcm`; the readings in `obligation-must-suppose`, `causative-make` and
   `naim-sequencing` (to check against Faraclas 1996, Deuber 2005 and UD deprels).
6. *wey* relatives at A2 (disagreement 3).
7. Common Voice CC0 licence not re-verified (Mozilla Data Collective); Leipzig `pcm` unknown.
8. FE-21 exemption for `deep-naija-recognition` from the one-productive-use rule.
9. Map judgement calls 1–13 stay open without a published source or a corpus test.
10. Habitual *kin* (0 tokens in UD) stays out unless a published source confirms it.
