```gate
language: ht
reviewer_a: workflow reviewA:ht 2026-12-09 (AI, linguistic accuracy)
reviewer_b: workflow reviewB:ht 2026-12-09 (AI, pedagogy and completeness)
resolver: workflow resolver:ht 2026-12-09 (AI); migration to STANDARD.md 2026-12-09
independent: yes
findings_a: 12
findings_b: 13
applied: 25
rejected: 0
owner: 17
open: 0
```

# Haitian Creole (ht, Kreyòl ayisyen): reviews and disagreement log

**Status:** resolved, session 8 (languages B), 9 December 2026; migrated the same day from the
interim format (`docs/curriculum/notes/README.md` §4) to `docs/languages/STANDARD.md` §2.6. Every
original finding is kept, with its severity and wording; the tables now carry the file, concept and
outcome columns the standard asks for, and the interim open items are owner rows in the log.

**Files reviewed:** `docs/curriculum/ht.md` (the map) and the interim `docs/curriculum/notes/ht.md`
(the teaching notes), as the author left them: 197 concepts (183 before the author's pass; 14
added, one re-levelled), 197 notes blocks plus §1 completeness, §3 pronunciation and §4 frequency,
`validate.py` OK. At the migration those notes were split into `notes/ht.md`, `phonology/ht.md`
and `frequency/ht.md`, and the §1 table became the map's coverage block; what changed that the
reviewers did not see is listed under "Post-review changes (migration)". Section references below
of the form "notes §n" are to the interim notes file.

**Blockers.** Neither reviewer raised a blocker; the interim verdict was PASS WITH OPEN ITEMS, so
no concept is marked pending. Outcomes: all 25 findings applied (22 in full, 3 in part: B1, B3,
B7); 0 rejected; the parts not applied are owner rows in the log.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Kreyòl that nobody opened at a source today stay [I];
the owner rows of the disagreement log say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy and opened the English Wikipedia article "Haitian Creole" today. Reviewer B checked
learning design, evidence and the frequency-source licence; B re-read the ODC-By 1.0 text, the
FineWeb-2 card, the Common Crawl terms and CMU's `COPYING` today, matched the parquet sizes to
the Hugging Face API and recomputed FineWeb-2 ranks on the test split. The resolver weighed each
finding on its merits and:
- opened https://en.wikipedia.org/wiki/Haitian_Creole today [V, secondary source] and confirmed
  A's determiner table word for word ("If a word ends in mi, mou, ni, nou, or if it ends with
  any nasal vowel, then the definite article is an"; "lan" after "an oral consonant … preceded by
  a nasal vowel"; "nan … but may also be lan"; *a* after a nasal consonant + oral vowel other
  than *i*/*ou*), the 32-symbol alphabet with *ui* ("extremely rare") and *oun* ("rarely"),
  *pral* as "near or definite future", and the how-are-you greeting ending in *ye*. The page
  does not mention *va* or *sila*, so those stay [I];
- opened https://opendatacommons.org/licenses/by/1-0/ today [V] and confirmed B's quotations of
  the Derivative Database and Produced Work definitions and of §4.2, §4.3 and §4.4;
- read `ios/Okiri/Services/MasteryRule.swift` (two days, recognition + recall, a productive use
  for grammar, recognition-only concepts on recognition alone, "Watching never counts"),
  `Tuning.masteryEarnThreshold` (≈ 0.85) and `ConceptTaxonomy.baseConceptIds` (includes
  `clothing-vocab` and `weather-vocab`) [V-doc];
- read `docs/vocabulary-frequency-plan.md` §1.2 and §1.5, `docs/launch-languages.md` §2.3 and
  §4.2, and `docs/content-sources/by-language/african-creole.md` §3.2 (MIT-Haiti "**CC
  BY-NC-SA** on video credits [I, secondary]"; Sylvain and Durand at level "all") [V-doc];
- re-ran `python3 docs/curriculum/validate.py docs/curriculum/ht.md` after every map edit (OK)
  and re-checked by script that the 197 notes blocks match the 197 map ids one to one, in map
  order, with matching level and category.
Kreyòl facts in the findings that no source opened today covers (*va*/*ava*, the *gen*
elapsed-time frame, *sila*, *gen tan*, inchoative *vin*, *toujou* "still", *rara* vs *kanaval*,
*janm*, the particle positions) are accepted as [I] because they agree with the resolver's own
knowledge, and they stay [I] or (verify) in the files.

**Result after resolution:** the map still has **197** concepts (A1 46, A2 44, B1 38, B2 30,
C1 24, C2 15; 181 counted for level-up). No id was added, renamed, deleted or re-levelled. 28
descriptions were re-worded in both the table and the implementation list (12 concepts now end
"recognition only", one of them already did), 2 concepts gained a prerequisite, and the map
gained a resolver revision note, a reading-gate base-set proposal and three placement-note
changes. The notes have 197 blocks, one per id; every block now names its mastery evidence, and
the §2 intro states the engine's proof rule and the feed path. `validate.py` reports OK.

---

## Reviewer A (linguistic accuracy)

Reviewer A judged placement against the usual order of US university courses (*Ann pale kreyòl*,
FSI, ACTFL) [I] and checked forms against the English Wikipedia article "Haitian Creole" [V,
secondary]. No files were edited. Overall: PASS WITH OPEN ITEMS; four majors, no blocker.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `determiner-allomorphs`, `nasal-assimilation` | major | Determiner rule stated wrongly: *an* also after final *mi*, *mou*, *ni*, *nou* (the "family" type); *lan* is after an oral consonant that follows a nasal vowel, not "remaining nasal contexts"; *lan* is a free variant of *nan*; *a* after nasal consonant + most oral vowels. | applied; V15 confirmation owner (log L2) |
| A2 | map, notes | `ye-clause-final`, `greetings-politeness`, `directions-vocab` | major | Clause-final *ye* is A2, but the A1 how-are-you greeting and where-is question need it. | applied (chunk option); owner may prefer the move (log L1) |
| A3 | map, notes | `future-va` | major | *va* glossed as "more certain" future: backwards; *pral* is the near or definite future, *va*/*a* the plain or indefinite one; *ava* missing. | applied |
| A4 | map, notes | `duration-and-frequency-ht` | major | The native *gen* elapsed-time frame is listed as a French calque error; the grader would mark correct Kreyòl wrong. | applied |
| A5 | map, notes | `demonstrative-sa`, `everyday-transactions` | minor | The pointing demonstrative is needed at A1 for transactions; *sila* (*sila a*) missing. | applied (chunk option; log L9) |
| A6 | map, notes | `sentence-final-particles`, `spoken-fillers` | minor | Clause-initial markers (*atò*, *enben*, *alò*) mixed into the sentence-final particle list. | applied |
| A7 | map, notes (now phonology) | `official-1979-spelling`, `nasal-vowels-ht` | minor | Orthography incomplete: 32 symbols, *ui*, *oun*, *ng*, *h* missing from the concept and the §3 table. | applied |
| A8 | notes §4 (now frequency) | folding rules | minor | Folding rules 2 and 3 contradict each other on *ka*/*kapab*; rule 3 merges habitual *konn* with the verb *konnen*. | applied |
| A9 | map, notes | `completive-fin-sot`, `aspectual-verbs` | minor | *gen tan* and inchoative *vin* missing; *toujou* glossed "keep on" instead of "still". | applied; V15 check owner (log O2) |
| A10 | notes | `tma-combinations` | minor | `tma-combinations` repeats *t ap*, omits *te va*/*t a*, and claims past habitual (which is in `habitual-konn`). | applied |
| A11 | map, notes | `arts-culture-vocab` | minor | "carnival (*rara*)" conflates two traditions. | applied |
| A12 | map, notes | `duration-and-frequency-ht` | minor | *janm* ("ever") listed as a frequency adverb; *detanzantan*, *kèk fwa* missing. | applied |

## Reviewer B (pedagogy and completeness)

Reviewer B checked structure (197 blocks, one per id; all 60 can-do ids and all 103 shared ids
served; `validate.py` OK), evidence tags (spot-checks honest; FW2 test-split ranks consistent:
*te* 13, *ap* 20, *pral* 29, *bezwen* 83) and the licence at the source. Overall: no blocker,
seven majors.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes §4 (now frequency) | ODC-By reading | major | A bundled FineWeb-2 rank table is plausibly a Derivative Database, not a Produced Work, so ODC-By §4.2a and §4.4 require conveying that file under ODC-By with no added restrictions; "does not require releasing that table under the same licence" is wrong. | applied in part; lawyer question owner (log L7); superseded for the shipped path at the migration (log O12) |
| B2 | map, notes | recognition-only flags | major | About a dozen concepts the notes treat as recognition-only are not flagged in the map, so the engine would ask for recall (of insults, in one case) or a productive use the notes defer. | applied (two kept productive; log L4) |
| B3 | notes §2 | mastery evidence in all blocks | major | Mastery evidence not in the engine's terms: 26 blocks with none or a bare "rubric", many bars below 0.85, no feed-path evidence anywhere. | applied in part; per-concept feed items owner (log L6) |
| B4 | map, notes | `nasal-vowels-ht`, `no-front-rounded-vowels` and dependents | major | A1 grammar (`determiner-allomorphs`) and C2 register depend on pronunciation concepts with no proof path, so they can stall. | applied (first option; log L5) |
| B5 | map, notes | `questions-eske-and-question-words`, `greetings-politeness`, `ye-clause-final` | major | A1 question role-play needs clause-final *ye*, which is A2. | applied (same change as A2; log L1) |
| B6 | map, notes | `determiner-allomorphs` | major | An unverified, hard five-way rule gates A1; "*la* everywhere accepted with correction" contradicts an 80% A1 bar. | applied; content on nasal cases waits for V15 (log L2) |
| B7 | notes | `bare-verb-reading`, `question-intonation`, `object-pronoun-position`, `short-forms-in-speech` | major | A1–A2 blocks depend on captioned clips that do not exist yet, with no fallback source. | applied in part; policy owner (log L10) |
| B8 | notes §2–§4 | evidence tags | minor | Bare [V-doc] tags with no document; MIT-Haiti CC BY-NC-SA tagged V-doc though the doc marks it [I, secondary]. | applied |
| B9 | notes §4 (now frequency) | share-alike reasoning; `ht.` host rule; CMU conditions | minor | Share-alike reasoning inconsistent between Wikipedia text and FineWeb-2; the `ht.` host rule silently drops ht.wikipedia.org; CMU condition 1 missing. | applied |
| B10 | map, notes | `literary-and-older-forms-recognition-ht` | minor | Rhymes & tales show pre-1979 spellings to learners at all levels while the concept is C1. | applied |
| B11 | map, notes | `introducing-yourself`, `simple-online-posts`, `typing-kreyol-accents`, `official-1979-spelling` | minor | Prerequisite and evidence gaps: age needs `numbers-time`; posts need the spelling concept; `typing-kreyol-accents` mastered only on A2 answers; accents in the A1 spelling score unclear. | applied |
| B12 | map, notes §1 (now map coverage) | `word-building`, `short-forms-in-speech` | minor | §1 claims more than the map rows: verbs used as nouns not in `word-building`; the S3 fading policy in no concept. | applied |
| B13 | map | `ConceptTaxonomy.baseConceptIds` | minor | The shared reading-gate base set includes `clothing-vocab` and `weather-vocab`, which ht places at A2. | applied; bundle owner (log O8) |

## Resolution (what changed for each finding)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `determiner-allomorphs` re-described in the map (table and implementation list) with the full table; source column now cites the secondary source read today and keeps the V15 check open; notes Form, Typical errors and Teach-and-test rewritten; vocabulary entries get a determiner-shape field; `nasal-assimilation` re-described (progressive nasalisation after *m*/*n*); map judgement call 2 updated. | Confirmed word for word in the source the resolver opened today. The old rule would teach *a* on the "family" type, one of the commonest nouns. |
| A2 | accepted (second option) | A1 chunk notes on `questions-eske-and-question-words`, `greetings-politeness`, `directions-vocab` (map and notes); `ye-clause-final` says it analyses the A1 chunks; A1 and A2 placement notes rewritten. No re-level. | Matches "chunk the frames first", which the notes already said. Keeping *ye* at A2 keeps A1 at 46 and leaves the analysis where the other copula contrasts are taught. Same fix serves B5. |
| A3 | accepted | `future-va` re-described (*va*/*a*/*ava*/*av* for the plain or indefinite future, intentions and promises; *pral* near or definite; *ap* + time word scheduled); notes Form, Meaning and Teach-and-test rewritten. | The source opened today gives *pral* as near or definite; "more certain" reversed the contrast that the items grade. Fine contrast stays (verify). |
| A4 | accepted | `duration-and-frequency-ht` re-described: both *gen* and *fè* elapsed-time frames native; the notes' error line now flags French word order or a French *il y a* token, never the *gen* frame. | Marking native Kreyòl as an error would break the grader. Distribution of the two frames is (verify). |
| A5 | accepted (chunk option) | `demonstrative-sa` re-described (*sila*/*sila a* for recognition; pointing chunks from A1); `everyday-transactions` gains the *sa* chunk note (map and notes). No prerequisite added. | An A2 prerequisite on an A1 concept would fail validation ("none above its dependent"); a chunk note gives A1 the form without moving the concept. |
| A6 | accepted | `sentence-final-particles` re-described (final particles and tags only); clause-initial *atò*, *enben*, *alò*, *bon* moved to `spoken-fillers` (map and notes); §1 G27 row updated. | Position is the point being taught; a mixed list would teach the wrong position. |
| A7 | accepted | `official-1979-spelling` re-described (32 symbols, *ng*, *ui*, *oun*, *h*); `nasal-vowels-ht` names *oun*; notes §3 consonant list and four new script-table rows; map pronunciation inventory updated. | Confirmed in the source opened today. |
| A8 | accepted | Notes §4: *ka*/*kab*/*kapab* fold one way only (to *kapab*, rule 3); marker *konn* before a verb is counted as `konn(HAB)` and never folded into *konnen*. | The two rules contradicted each other and the merge would distort the marker ranks §2 quotes. |
| A9 | accepted | `completive-fin-sot` adds *gen tan* (with *deja*); `aspectual-verbs` adds inchoative *vin* and re-glosses *toujou* as "still" (*kontinye* "keep on") (map and notes). | High-frequency aspectual uses [I]; flagged in §5 item 12 for V15. |
| A10 | accepted | `tma-combinations` notes list *te ap*/*t ap*, *te pral*, *te va*/*t a* → *ta* once; past habitual cross-referenced to `habitual-konn`. | Duplicates removed; missing combinations added. |
| A11 | accepted | `arts-culture-vocab` re-described (*kanaval* and Lenten *rara* separate) in map and notes. | Two distinct traditions [I]. |
| A12 | accepted | *janm* removed from the frequency list (now pointed to `negative-words-ht`); *detanzantan*, *kèk fwa* added (map and notes). | *janm* is "ever", already covered. |
| B1 | partly | Notes §4 "Attribution" rewritten: a bundled table is probably a Derivative Database; ship that one file under ODC-By 1.0 (URI in header and Credits, no DRM/EULA restriction, preferably published openly); lessons and code stay outside; the §4 decision paragraph corrected; §5 item 7 updated. The lawyer question was **not** added to `vocabulary-frequency-plan.md` §1.5. | B's reading matches the text re-read today and is the safe one. The plan file is outside this session's files, so that part stays open. |
| B2 | accepted | Eleven map descriptions now end "recognition only" (`kreyol-french-diglossia`, `informal-messages`, `spoken-fillers`, `sentence-final-particles`, `community-and-belief-vocab`, `regional-variety-recognition`, `code-switching-awareness`, `ideophones-and-expressives`, `strong-language-awareness`, `rare-and-literary-lexicon`, `regional-accents`), and their notes blocks say so; notes §1 lists all twelve recognition-only ids and the two grammar ids needing FE-21. `reduplication-ht` and `formal-register` stay productive with explicit recall and productive criteria. | Makes `productive` derivable by the README convention, so the engine never asks for insults or a deferred production. The two kept productive have production a learner can give (B's stated alternative). |
| B3 | partly | §2 intro gains the proof rule in the engine's terms (two days, recognition + recall, productive use for grammar, recognition-only on recognition), the earn line, a default feed-path rule and a rubric rule; 74 mastery lines with 70–80% raised to the earn line; all 23 "rubric" and missing-mastery phrasing/register/grammar blocks rewritten with 2–4 SceneJudge criteria; the five sound blocks given answerable items. Per-block "feed" lines were **not** added to every block. | Every block now names its evidence. One machine-applicable feed rule covers ~190 blocks without near-identical lines that would drift; blocks override it only where needed. Whether `MasteryRule`'s owner wants per-concept feed items in data stays open. |
| B4 | accepted (first option) | `oral-vowels-ht`, `nasal-vowels-ht`, `no-front-rounded-vowels`, `r-w-y-glides`, `final-stress-and-rhythm` get recognition and spell-the-heard-word items answerable today; `nasal-vowels-ht` states it gates three concepts and must always have items. Prerequisites kept. | Removing prerequisites is not among the edits this pass may make freely, and the sound link is the reason for the teaching order; answerable items remove the stall. |
| B5 | accepted | Same change as A2; A1 mastery on those concepts scores the *ye* frames as chunks. | Same gap. |
| B6 | accepted | A1 proof for `determiner-allomorphs` = recognise all five shapes, produce *la*/*a*; full choice proven from A2 (map description, notes, A1 placement note); content on the nasal cases blocked until V15 confirms. No re-level. | Removes the contradiction with "corrected at A1" and keeps an unverified rule off the A1 gate without moving an id. |
| B7 | partly | Fallback item sources named in the four blocks (CMU speech and transcripts, permissive with acknowledgement; VOA Kreyòl audio and transcripts, public domain [V-doc]); §5 item 11 lists what cannot be tested from real audio until those are cut and aligned, and asks the owner whether reviewed, pipeline-written lesson items are allowed. | The source plan is now there; the policy question is the owner's. |
| B8 | accepted | Every bare [V-doc] now names its document (`launch-languages.md` §2.3/§4.2; `african-creole.md` §3.2); MIT-Haiti tags read "[V-doc `african-creole.md` §3.2, itself I/secondary]". | Tag honesty. |
| B9 | accepted | Notes §4 states one principle (counts are facts; the database licence binds) and restates the Wikipedia/UD line to match; notes that the `ht.` rule drops ht.wikipedia.org; adds CMU conditions 1 and 3. | Removes the contradiction and the silent side effect. |
| B10 | accepted | Rule added in the C1 block, `official-1979-spelling` (map and notes) and the C1 placement note: below C1, Rhymes & tales show the 1979 respelling as the text to learn and the printed spelling only as a labelled image. | Keeps A1 spelling policy intact for all-levels tale items. |
| B11 | accepted | Prerequisites: `introducing-yourself` + `numbers-time`; `simple-online-posts` + `official-1979-spelling`. `typing-kreyol-accents` mastered on A1 typed answers; `official-1979-spelling` notes say missing accents do not count against the A1 spelling score. `validate.py` OK. | Each mastery task used something its prerequisites did not guarantee. |
| B12 | accepted | `word-building` map description adds verbs used as nouns; `short-forms-in-speech` map description carries the reading-aid fading (inline A1, on tap A2–B1, off from B2); §1 S3 row points to it. | The app reads the map, not the notes. |
| B13 | accepted | Map gains "A1 base concepts for the reading gate (proposal for the FE-21 bundle owner)" listing ht's A1 core without clothing and weather. Swift not touched. | Prevents the ht gate waiting on two A2 concepts once bundles load. |

**Tally:** 25 findings. Accepted 22, partly 3 (B1, B3, B7), rejected 0.

**Tally:** 25 findings. Accepted 22, partly 3 (B1, B3, B7), rejected 0.

---

## Disagreement log

Every point where the reviewers disagreed with each other or with an earlier author judgement,
every partly adopted finding, and every item the interim review left open. No finding was rejected
outright. Rows L1–L10 are the interim log (four were "open"; they are owner rows here); rows
O1–O11 are the interim open items and the author's open questions; O12 is the migration's frequency
change. Every owner row is also a judgement call in the map (`docs/curriculum/ht.md`, calls 2–7,
9, 11 and 12–24). 5 rows resolved, 17 owner, none open.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| L1 | Clause-final *ye* at A1 (A2 vs B5) | Move to A1 or chunk at A1 | Same gap; same two options | Chunk at A1, analysis at A2 (`ye-clause-final` stays A2; A1 stays at 46) | The analysis belongs with the other copula contrasts; a course-order check of *Ann pale kreyòl* would settle a move (map judgement call 12) | owner |
| L2 | Determiner: correct and teach, or block (A1 vs B6) | Put the corrected table in the files, tagged [V] secondary, V15 to confirm later | Block content until V15 and VD07 are checked; narrow the A1 gate | Both: corrected table in map and notes (confirmed by the resolver in the secondary source), A1 proof narrowed to recognition plus *la*/*a*, content on the nasal cases waits for V15 | Reading V15's determiner section settles it (map judgement calls 2 and 12) | owner |
| L3 | Particles (A6 and B2) | Split final particles from clause-initial markers | Flag `sentence-final-particles` recognition only or name where its productive use lives | Both applied: clean set of final items, recognition only; production modelled at C1 in `idiomatic-fluency` | No conflict | resolved |
| L4 | Recognition-only list (B2) | Not raised | Listed `reduplication-ht` and `formal-register` among the receptive concepts | Kept productive with explicit criteria (B's own alternative) | An intensifying reduplication and a short formal turn are productions a B1 learner can give; the map row for `formal-register` already says "using the first politely" | resolved |
| L5 | Pronunciation prerequisites (B4) | Not raised (A's A1 fix depends on the nasal concepts) | Two fixes: remove prerequisites or add answerable items | Answerable items, prerequisites kept | "Hear nasal vowels, then choose the shape" is the pedagogy | resolved |
| L6 | Feed evidence granularity (B3, partly) | Not raised | A feed line in every block | One default rule in the notes header, overridden per block where needed | The `MasteryRule` owner decides whether per-concept feed items are needed in data (map judgement call 14) | owner |
| L7 | Licence category (B1 vs the author) | Not raised | Bundled table is a Derivative Database: convey under ODC-By | B's reading adopted as the working plan; since the migration FineWeb-2 is server-side only, so it no longer affects the shipped table | A lawyer's answer settles it; to be added to `vocabulary-frequency-plan.md` §1.5 by that file's owner (map judgement call 15) | owner |
| L8 | The *gen* frame (A4 vs the author) | Native, not a calque | Not raised | A's position adopted on the resolver's own knowledge [I]; *gen*/*fè* distribution stays (verify) for V15 (log O2) | Marking native Kreyòl wrong would break the grader | resolved |
| L9 | Demonstrative placement (A5) | Move to A1, or a prerequisite with a chunk note | Not raised | Chunk note only | A prerequisite from A1 on an A2 concept fails validation ("none above its dependent") | resolved |
| L10 | Clips policy (B7, partly) | Not raised | Can-do §3 rule governs maps, not lessons; fallback sources needed | CMU and VOA fallback sources named in the four blocks | Whether reviewed pipeline-written lesson items may be used is the owner's policy call (map judgement call 16) | owner |
| O1 | No native review (former open item 1) | Flags forms it cannot check in written sources | Flags unprovable items | Items stay [I] or (verify); AI reviewers check written sources only | None is promised (map judgement call 17) | owner |
| O2 | V15/VD07 checks (former open item 2; A1, A3, A4, A9; interim notes §5 items 1 and 12) | Determiner table, *va*/*pral*, *gen*/*fè*, *sila*, *gen tan*, *vin*, *toujou*, *ava* | Forms in the 14 added concepts are [I] | No content on these forms or the nasal determiner cases until an AI reviewer pass checks V15 and VD07 | Written sources can settle them; none was opened in this session (map judgement call 13) | owner |
| O3 | FE-21 exemption (former open item 6) | Not raised | Recognition-only grammar needs the exemption | Recorded for the FE-21 owner | Outside this session's files (map judgement call 18) | owner |
| O4 | `docs/curriculum/README.md` index (former open item 7) | Not raised | Index still lists ht at 183 and no recognition-only ids | Hand-off recorded | Another owner edits that file (map judgement call 19) | owner |
| O5 | Reading-gate base set (former open item 8; B13) | Not raised | Base set includes two concepts ht places at A2 | Proposal in the map summary | Needs the FE-21 bundle owner (map judgement call 20) | owner |
| O6 | Owner confirmations (former open item 9) | A1 chunk decision (A2, A5) | A1 determiner scope (B6) | C1 → B1 move of `sentence-final-particles`; chunks for *ye* and *sa*; A1 scope of `determiner-allomorphs` all applied as resolver judgements | Owner confirms (map judgement calls 12 and 21) | owner |
| O7 | Frequency build risks (former open item 10) | Folding contradictions (A8, applied) | MT-domain filter, Leipzig licence | Rules fixed; further MT domains, the Leipzig licence and the folding table remain | The folding table is AI-reviewed only, the biggest frequency risk (map judgement call 22) | owner |
| O8 | Map (verify) items (former open item 11) | Not raised | Not raised | Bare-verb rule, accepted regional forms, *tèt*/*kò*, AKA adoption, greeting time switch, the "Haitian dollar" stay (verify) | Map judgement calls 3, 4, 5, 7, 11 | owner |
| O9 | Heritage path and A1 accent leniency (interim notes §5 item 9) | Not raised | B11 (accent scoring at A1) | `typing-kreyol-accents` and `official-1979-spelling` assume call 6 as proposed | Owner decisions (map judgement calls 6 and 9) | owner |
| O10 | Spoken inventories (interim notes §5 item 10) | Not raised | Not raised | Particles, fillers and idioms need inventories from corrected captions; none invented | No captions counted yet (map judgement call 23) | owner |
| O11 | Feed-path evidence and items before the clip pool (former open items 4 and 5) | Not raised | B3, B7 | See L6 and L10 | Same owner decisions (map judgement calls 14 and 16) | owner |
| O12 | Frequency primary (migration) | Not raised | B1 (ODC-By obligations of a bundled FineWeb-2 table) | Changed at the migration: VOA Kreyòl (public domain) is the primary, CMU a companion, FineWeb-2 a server-side cross-check | STANDARD §2.4 does not list ODC-By 1.0 among allowed primary licences; the VOA licence was read 2026-12-09; the owner may add ODC-By and restore the interim choice (map judgement call 24) | owner |

## Post-review changes (migration)

Changes made on 9 December 2026 when the files were moved to `docs/languages/STANDARD.md`. The two
reviewers did not see them; a later review pass should.

1. **Frequency primary switched** (substantive; log O12, map judgement call 24). FineWeb-2
   `hat_Latn` (ODC-By 1.0) can no longer be the primary because ODC-By is not in STANDARD §2.4's
   allowed set. The primary is now **VOA Kreyòl** (www.voanouvel.com), public domain: VOA's
   Copyright Statement was re-read with curl at https://www.voanews.com/p/5338.html on 2026-12-09
   [V]; AFP, AP and Reuters material is excluded. A v0 preview was counted today from the
   www.voanouvel.com documents of FineWeb-2 `hat_Latn` train (commit af9c133; 17,969 documents,
   3,576,217 tokens, 56,035 forms; top 1,000 forms 79.4% of tokens) [V computed]. CMU text stays a
   companion, FineWeb-2 becomes a server-side cross-check (case A), so the B1 Derivative Database
   question no longer touches a shipped file. Band edges `[500, 1000, 2000, 3000, 5000, 7000,
   10000]` were proposed and version pins recorded.
2. **Completeness checklist** added to the map (coverage block, STANDARD §3.4), built from the
   interim §1 table and language-specific list. The domain assignments are the migration's
   judgement; `late:` is used for `g-relative-basic` (relatives at B1); `g-case-system` and
   `g-mood-full` are `n/a`. Every other domain had a concept (including `v-confusable-verbs`,
   mapped to `serial-verbs-motion`, `verb-short-and-long-forms` and `false-friends`), so **no
   concept was added**; ids, levels and prerequisites are unchanged and `validate.py` reports 197
   concepts, OK. The map also gained a migration note in its header, judgement calls 12–24 (this
   log's owner rows) and a line naming the new frequency primary.
3. **Notes converted to the five STANDARD fields.** Interim labels were mapped (Form, Scope,
   Contrast, Entry data, Frame by label, Content, Families → Form; Meaning and use, Situation,
   Register boundary → Use; Typical errors, Notes, Native notes → Pitfalls; Teach and test,
   Scoring, Content rule, Grader → Teach and prove), keeping the sub-labels. Fills the reviewers
   did not see: **Use** from the map row (description and can-do ids) in 93 entries; **Form** from
   the map row in 12 phrasing and register entries; **Pitfalls** from the map's contrast notes per
   native language added to 31 entries (the only pitfall source for 8) and a general note tagged
   [I] in 111 entries (no concept-specific pitfall had been recorded); a frequency-band line in
   every vocabulary entry; **Sources** in all 197 entries (the map row's source column plus the
   tags the entry carries). Cross-references to the old §1, §3, §4, §5 now point to the map's
   coverage block, `phonology/ht.md`, `frequency/ht.md` and this file.
4. **Phonology file** (`phonology/ht.md`) assembled from the interim §3 and the 16 pronunciation
   blocks. New: the IPA vowel, nasal-vowel and consonant tables re-read today from the Wikipedia
   "Haitian Creole" orthography table [V, secondary], which gives *on* as [ɔ̃] (the interim notes
   wrote [õ]) and *r* as [ɣ]; the northern *a*/*an* before possessive pronouns [V, secondary];
   per-concept **Common errors** and **Minimal pairs** where the interim blocks had none (labels
   only, tagged [I]); the speech-technology risk paragraph (French spellings and dropped short forms
   in ASR transcripts) [I].
5. **Review file** restructured to the STANDARD tables; the interim open items and the author's §5
   questions became owner rows; the interim resolution table is kept unchanged below the reviewer
   tables.

## Verdict

**PASS WITH OPEN ITEMS** (interim verdict, kept). Gate status after the migration: no open row,
17 owner rows, no blocker, no pending concept. The map validates with 197 concepts; the
notes have 197 entries, one per id, in map order.
