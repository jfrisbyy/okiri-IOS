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
reviewer_c: workflow reviewerC:ht 2026-12-09 (AI, post-migration check: linguistic accuracy and evidence honesty)
findings_c: 14
applied_c: 13
owner_c: 1
evidence_pass: 2026-12-09
evidence_sources_fetched: 14
evidence_sources_unreachable: 1
evidence_tags_upgraded: 12
evidence_claims_corrected: 6
evidence_tags_downgraded: 1
q2_check: 8 sampled, 1 errors, re-checked in full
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
| E1 | AKA orthography resolutions (evidence pass) | Not raised | Not raised | The map's "2017 spelling proposals, which most writers have not adopted" is replaced by the AKA First Resolution (June 2017, re-endorsing the 1979–80 system) and Second Resolution (Sept 2023, priority); `standard-orthography-in-writing` keeps its id and level | The AKA Second Resolution PDF (akademikreyol.net) states both resolutions; adoption by writers is in no source read and stays an owner question under O8 | resolved |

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

## Post-migration check (reviewer C)

An independent third AI checker (Claude; lens: linguistic accuracy and evidence honesty), run on 9
December 2026 in a separate session with no shared context, checked **only** the material listed
under "Post-review changes (migration)". No native speaker took part. Re-read at the source in this
session [V]: the English Wikipedia "Haitian Creole" raw wikitext (orthography tables, the
grave-accent rule with its three pairs *en/èn*, *on/òn*, *an/àn*, the *ui* and *oun* notes, the
"Articles" section, the Capois possessive); the APiCS CLDF `values.csv`, `parameters.csv` and
`codes.csv` (language 49, feature 122 "Nasal vowels" = 122-2 "Present in a limited way"); the VOA
Copyright Statement at https://www.voanews.com/p/5338.html (HTTP 200; §1 public domain for material
"produced exclusively by the Voice of America", §2 AFP/AP/Reuters excluded) and the
www.voanouvel.com front page (HTTP 200, items dated 2026-12-09; its footer links to the same
statement); the Hugging Face paths-info for the FineWeb-2 pin (size 296,986,097 and LFS SHA-256
`a20a800f…62f4` match the gate). Recounted the v0 preview from that parquet [V computed]: 17,969
www.voanouvel.com documents, 3,576,907 tokens, 56,020 forms with this checker's tokeniser (the
file's 3,576,217 / 56,035 differ by the tokeniser only); coverage 49.0 / 69.8 / 79.4 / 87.4 / 94.3 /
97.1% at 100 / 500 / 1,000 / 2,000 / 5,000 / 10,000 forms; the 40-form head and the marker ranks
(*te* 9, *ap* 14, *pral* 29, *ta* 52, *bezwen* 293, *va* 351, *fin* 402, *konn* 573, *sot* 598, *fò*
786, *fèk* 1,226, *eske* 1,267, *èske* 1,897; *bonswa*, *monchè* 2 each) match within one rank.

**What was checked.** (1) No concept was added at the migration (197 ids, levels and prerequisites
unchanged), so there was no new concept to check; all 77 coverage rows were read for false claims
about Kreyòl. (2) Migration-written **Form/Use/Pitfalls** text in 46 notes entries, grammar first:
`invariant-verbs`, `pronouns-and-short-forms`, `bare-verb-reading`, `zero-copula`, `se-identity`,
`postposed-determiner-la`, `determiner-allomorphs`, `plural-yo`, `progressive-ap`, `anterior-te`,
`tma-combinations`, `ye-clause-final`, `object-pronoun-position`, `prepositions-nan-sou-ak`,
`serial-verbs-motion`, `serial-verbs-arguments`, `completive-fin-sot`, `comparison-advanced`,
`stylistic-syntax`, `complex-noun-phrases`, `agglutinated-article-nouns`, `numbers-time`,
`family-vocab`, `word-building`, `false-friends`, `academic-lexicon`, `greetings-politeness`,
`address-and-respect-terms`, `kreyol-french-diglossia`, `diglossia-in-practice`, `formal-register`,
`standard-orthography-in-writing`, `polite-requests`, `introducing-yourself`, `spoken-fillers`,
`idioms`, `literary-and-older-forms-recognition-ht`, `oral-vowels-ht`, `nasal-vowels-ht`,
`final-stress-and-rhythm` and the nine pronunciation entries with the generic pronunciation note
(`alphabet-and-spelling-aloud`, `question-intonation`, `typing-kreyol-accents`,
`connected-speech-reductions`, `nasal-assimilation`, `focus-and-emphasis-prosody`,
`expressive-intonation`, `prosody-for-precision`, `regional-accents`); plus all five generic [I]
pitfall texts and, by script, every frequency-band line against its level (all 43 match the
Targets and bands table). Every Kreyòl form in them is a single form, a marker or a frame label;
**no invented sentence was found**. (3) The phonology inventory tables, the sound-and-spelling
rules, the 16 concept notes and every **Minimal pairs** field (all are labels; no word pair is
given, so none is a false pair). (4) The frequency gate, licence and commercial-use claim.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes, map | `invariant-verbs`, `bare-verb-reading`, `completive-fin-sot` (zh-Hans contrast fill); map contrast notes, zh-Hans | minor | "like Mandarin … the bare action verb reads as completed" is false for Mandarin: a bare action verb does not by itself read as completed (completion is marked with *le*). The migration copied the map note into three Pitfalls fields. | applied (map note and the three fills reworded: separate time words transfer, the completed reading does not [I]; the interim `bare-verb-reading` line "zh: positive transfer" narrowed the same way) |
| C2 | phonology | `oral-vowels-ht`, Common errors | minor | "hi: *e/è* and *o/ò*" as a difficulty is doubtful: standard Hindi has ए/ऐ and ओ/औ (close and open mid vowels). | applied (hi: largely positive transfer [I]) |
| C3 | phonology, notes | `question-intonation`, Common errors (and its copy in notes) | minor | "en, fr, es: adding inversion or *do*-style support": Spanish has no *do*-support, and spoken French and Spanish also mark yes/no questions by a rise, so for fr and es the rise is positive transfer. | applied (en: inversion/*do*; fr, es: largely positive transfer, residual inversion [I]) |
| C4 | phonology, notes | `final-stress-and-rhythm`, Common errors / Native notes | minor | "en, es, pt-BR: penultimate habits and reduced vowels": Spanish does not reduce unstressed vowels. | applied (reduction limited to en, pt-BR; fr final prominence noted as positive transfer [I]) |
| C5 | notes | the nine pronunciation entries listed above, Pitfalls | minor | The generic fill said "no concept-specific pitfall was recorded; French spelling and pronunciation habits are the main source of error", which is off-topic for intonation and accent concepts and contradicts `phonology/ht.md`, where the migration wrote concept-specific Common errors for each. | applied (each now carries the phonology file's Common errors line, after C2–C4) |
| C6 | notes | `literary-and-older-forms-recognition-ht`, Pitfalls | minor | The generic "course-wide traps" fill (inflection, determiners before the noun, inserted copula) does not fit a recognition-only spelling concept. | applied (concept-specific [I]: reading pre-1979 etymological spellings with French values and imitating them; fr most exposed) |
| C7 | phonology | Inventory, consonant table | minor | *y* /j/ and *ui* /ɥi/ sat in the "Post-alveolar" column; /j/ is palatal and /ɥ/ labial-palatal. | applied (Palatal column added; *w* and *ui* place labelled) |
| C8 | phonology | Sound and spelling (grave accent rule); script table; `official-1979-spelling` minimal-pair labels | minor | The source lists three oral/nasal pairs, *en/èn*, *on/òn*, *an/àn*; the file gave only two, omitting *òn* /ɔn/. | applied (*òn* added in all three places) |
| C9 | phonology, map | Inventory, consonant and nasal tables | minor | The tables are tagged [V, secondary], but "(a few words)" for *h*, "(loans)" for *ng* and the place labels are not in the source; and the source itself writes *on*/*yon* as /õ/, /jõ/ in its "Articles" section against [ɔ̃] in its table, which the file did not say. | applied (glosses tagged [I]; the source's inconsistency stated, *on* quality marked (verify)); owner: settle *on* against V15 (map judgement call 25, with call 13) |
| C10 | map | coverage `g-adverbs` | minor | "No adverb-forming morphology [I]" overstates: French-derived *-man* adverbs exist (*vrèman*, *sèlman*). | applied (reworded: no productive morphology beyond French-derived *-man* words [I]) |
| C11 | phonology | Inventory, nasal vowels; `nasal-vowels-ht` Sources | minor (no defect) | The APiCS value "present in a limited way" was tagged [V-doc] (read through the map). Re-read today in the APiCS CLDF data: value 49-122-2, correct. | applied (tag upgraded to [V] with the row id) |
| C12 | frequency | gate, licence, Sources | minor (no defect) | The primary did change (FineWeb-2 ODC-By 1.0 → VOA Kreyòl, public domain). Licence URL re-fetched with curl: the quoted §1 and §2 wording is exact; public domain for VOA-produced material makes `commercial_use: yes` and `share_alike: no` accurate, with the AFP/AP/Reuters exclusion correctly carried into the build. The statement sits on voanews.com while the primary is www.voanouvel.com, which the file did not tie together; the voanouvel footer links to the same page. Version pin and preview counts reproduced (see above). | applied (one sentence added to "Reason for the choice" recording the footer link [V]) |
| C13 | notes | Use and Form fills from map rows; map contrast-note fills; frequency-band lines; the other generic [I] texts | minor (no defect) | Use and Form fills are verbatim map rows the reviewers saw; the remaining contrast fills (hi SOV/postpositions, hi three-way pronoun politeness, es five vowels, Mandarin adjectives without a copula, pt-BR open/closed *e*/*o*) are accurate; the generic [I] texts are honestly tagged and fit their categories. In `greetings-politeness` the only Pitfalls content is the heritage-learner note, which names a strength, not an error (accurate, thin). | applied (verified; no edit) |
| C14 | phonology | Minimal pairs (all 16 concept notes); Prosody; Varieties | minor (no defect) | Every Minimal pairs field is a label or "none"/"not applicable"; no word pair is offered, so none is false or invented. The Capois *a*/*an* before the possessive pronoun matches the source. | applied (verified; no edit) |

No owner row asked for this check (the post-review section said "a later review pass should"), so
none is removed; that request is now done. One new owner item: C9 (map judgement call 25, with call
13). `validate.py` and the acceptance suite were re-run after these edits (C1–C6 pass).

## Verdict

**PASS WITH OPEN ITEMS** (interim verdict, kept). Gate status after the migration: no open row,
17 owner rows, no blocker, no pending concept. After reviewer C's post-migration check: still no open row;
18 owner items (the 17 log rows plus C9). The map validates with 197 concepts; the
notes have 197 entries, one per id, in map order.

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (AI; fetched sources read, nothing upgraded without a passage). Counts above: 14 sources fetched (the Leipzig tarball counts as fetched, its licence page as the one unreachable), 12 `[I]` tags upgraded to `[V]`, 6 claims corrected, 1 `[V]` downgraded to `[I]`, and 43 existing `[V]` tags rewritten into the full form `[V <source>, <URL or host>, read 2026-12-09]` (no change of content).

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | APiCS Online, Haitian Creole (contribution 49) | https://apics-online.info/contributions/49 | fetched 2026-12-09 (WebFetch); contributor Fattier, CC BY 4.0, segment charts, no feature values on the page | 3 | 0 | 0 |
| 2 | APiCS CLDF (values, codes, parameters, languages) | https://github.com/cldf-datasets/apics (raw cldf/values.csv, codes.csv) | fetched 2026-12-09 (curl); row 49-122-2 = code 122-2 "Present in a limited way"; feature 122 text | 2 | 0 (existing [V] retagged) | 0 |
| 3 | Wikipedia, Haitian Creole (rendered page and raw wikitext) | https://en.wikipedia.org/wiki/Haitian_Creole | fetched 2026-12-09; 32-symbol table, grave-accent rule, *oun*, *ui*, Articles (five determiner shapes, *yo*, Capois possessive), tense-marker table, 1979 standardisation | about 36 | 7 (plus 38 retagged to the full format) | 1 (*a* "plain" future) |
| 4 | Wikipedia, Akademi Kreyòl Ayisyen | https://en.wikipedia.org/wiki/Akademi_Krey%C3%B2l_Ayisyen | fetched 2026-12-09; formation 4 December 2014; 2017 criticism of the first resolution; no statement on adoption | 3 | 0 | 1 (adoption claim, with row 5) |
| 5 | AKA Dezyèm Rezolisyon sou Òtograf (September 2023), linked from akademikreyol.net | https://assets.zyrosite.com/A0xVkRMJGJsZ9qOx/dezyem-rezolisyon-a2tograf_ofisyel-aka-YNqrZp6qpbTlBo2e.pdf (page: https://akademikreyol.net/) | fetched 2026-12-09 (curl, 20-page PDF, read in full); First Resolution June 2017; Second Resolution adopted January 2023; Law of 7 April 2014; Law of 18 September 1979; circular of 31 January 1980; 24 letters, 32 graphemes; /ɥ/ written *u*; oral and nasal vowel tables; letter names | 8 | 4 | 4 |
| 6 | VOA Copyright Statement | https://www.voanews.com/p/5338.html | fetched 2026-12-09; public domain for material produced exclusively by VOA; credit line; AFP/AP/Reuters excluded; `licence_checked` stands | 2 | 0 (retagged) | 0 |
| 7 | VOA Kreyòl front page | https://www.voanouvel.com/ | fetched 2026-12-09; article id pattern /a/<id>.html confirmed; the 2026-12-09 timestamps equal the fetch time | 2 | 0 | 1 downgraded to [I] |
| 8 | CMU Haitian Creole data (COPYING, landing page, two text files) | http://www.speech.cs.cmu.edu/haitian/COPYING | fetched 2026-12-09 (curl; WebFetch gave 503); conditions 1, 2, 3, 5 as cited; 13,517 and 1,619 lines; IPN 1979 orthography stated on the landing page | 3 | 0 (retagged) | 0 |
| 9 | UD Haitian Creole Autogramm README | https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Autogramm/master/README.md | fetched 2026-12-09; CC BY-SA 4.0; 144 sentences; Cap Haïtien dialect; manual lemmas | 3 | 0 (retagged) | 0 |
| 10 | UD Haitian Creole Adolphe README | https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Adolphe/master/README.md | fetched 2026-12-09; CC BY-SA 4.0; 3,314 sentences; one Bible-related source | 3 | 0 (retagged) | 0 |
| 11 | FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09; `license: odc-by`, ODC-By v1.0 plus Common Crawl terms; `hat_Latn` config exists | 2 | 0 (retagged) | 0 |
| 12 | ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09; §4.3 Produced Work notice wording as quoted in the frequency file | 1 | 0 | 0 |
| 13 | Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | fetched 2026-12-09; "CC strongly recommends … legal counsel" and the respect-copyright sentence as quoted | 1 | 0 (retagged) | 0 |
| 14 | Leipzig Wortschatz `hat_community_2017` (tarball) | https://downloads.wortschatz-leipzig.de/corpora/hat_community_2017.tar.gz | fetched 2026-12-09 (curl, 3.4 MB; 23,384 sentences); contains no licence file; licence still not verified | 1 | 0 | 0 |
| 15 | Leipzig licence page and corpus API | https://wortschatz-leipzig.de/en/download/hat ; https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora | unreachable: the download page returns a 4 KB script shell and the API list has no `hat` corpus; licence `CC BY 4.0` stays "not verified" | 0 | 0 | 0 |

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/ht.md | Sound and spelling (AKA) | AKA put forward "spelling proposals" in 2017, "tracked, not adopted" [V, secondary in the map] | AKA First Resolution June 2017 re-endorsed the 1979–80 system; Second Resolution (adopted Jan 2023, dated Sept 2023) refines it and has priority; adoption by writers [I] | AKA Second Resolution, Introduction |
| 2 | phonology/ht.md | Inventory (*ui*) | /ɥi/ "maybe only" in the word for "eight"; spelled *ui* | AKA 2023 lists /ɥ/ in *uit*, *kuit*, *pwodui*, *sue* (some with /w/ variants) and writes it *u* (named "ui"); the 1979 list (Wikipedia) has *ui* | AKA Second Resolution §1.7–1.8; Wikipedia |
| 3 | notes/ht.md | `future-a`-type entries (two lines) | Wikipedia gives *a* as "the plain future" | Wikipedia table: *a* is "future" ("some limitations on use"); "plain" is not in the source, kept only as [I] | Wikipedia, Verbs, tense-marker table |
| 4 | notes/ht.md + ht.md + phonology/ht.md | `standard-orthography-in-writing`, Sources | AKA "2017 spelling proposals" [V, secondary] | AKA First Resolution (June 2017, re-endorsing the 1979–80 system) and Second Resolution (Sept 2023, priority); text of the concept id unchanged | AKA Second Resolution, Introduction |
| 5 | notes/ht.md | `official-1979-spelling` Form | *ui* ([ɥi], perhaps only in "eight") | AKA 2023: /ɥ/ written *u*, examples *uit*, *kuit*, *pwodui*, *sue*; Wikipedia's "maybe only" kept for the 1979 list | AKA Second Resolution §1.7 |
| 6 | ht.md | Orthography policy | AKA "put forward spelling adjustments in 2017 [V, secondary], which most writers have not adopted [V, secondary]" | AKA published the First Resolution in June 2017 (re-endorsing the 1979–80 system) and a Second Resolution in 2023; "most writers have not adopted" is in no fetched source, so it is [I] | AKA Second Resolution, Introduction; Wikipedia AKA (no adoption statement) |
| 7 | frequency/ht.md | Sources table, VOA Kreyòl | front page dated 2026-12-09 [V] | [I]: the 2026-12-09 timestamps on www.voanouvel.com are the render time of the fetch, not article dates | https://www.voanouvel.com/ (fetched 2026-12-09) |

### Not resolved by the sources

- APiCS contribution 49 lists a front rounded vowel *y* and nasal *ĩ*, *ũ* in its segment chart; the legend that says whether they are major or marginal did not come through in the fetched text. `no-front-rounded-vowels` concerns the spelling and is left as written; the (verify) on "other marginal high nasal vowels" stays.
- The APiCS page shows no values for the TMA, copula, plural, possession, reduplication or reflexive features; every `APiCS 49 [I]` source cell in the map and notes stays `[I]`.
- Reference grammars (V15, L98, VD07, S&J10, DeGraff, FSI) were not reachable at one obvious URL; their `[I]` tags stand. The Leipzig licence stays unverified.
- Wikipedia's 32-symbol list has the digraph *ui*; the AKA 2023 list has 24 letters and 32 graphemes with *u* in its place. Okiri keeps the 1979 list for production (judgement call 7); the difference is now recorded in `phonology/ht.md`.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 8 sampled, 1 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (72 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ht-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 3 | `ht.md:112` | [V Wikipedia "Akademi Kreyòl Ayisyen", en.wikipedia.org/wiki… | hold | Akademi Kreyòl Ayisyen raw page; resolution PDF linked from akademikreyol.net |
| 8 | `ht.md:550` | [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian… | error | Haitian Creole raw: ⟨oun⟩ '(rarely)', example oungan; 'mostly of African origin' is not on the page. Reworded; that clause retagged [I] (also in ht.md:208, notes/ht.md, phonology/ht.md) |
| 13 | `notes/ht.md:109` | [V Wikipedia "Haitian Creole" (Grammar), en.wikipedia.org/wi… | hold | raw: verbs not inflected for tense or person; no gender |
| 16 | `notes/ht.md:155` | [V Wikipedia "Haitian Creole" (Articles), en.wikipedia.org/w… | hold | raw Orthography and Articles sections |
| 27 | `notes/ht.md:354` | [V Wikipedia "Haitian Creole" (Orthography), en.wikipedia.or… | hold | raw: 32 symbols; AKA 2023 PDF §1.7: 'ui', examples uit, kuit, pwodui, sue |
| 53 | `phonology/ht.md:185` | [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian… | hold | raw inventory table |
| 57 | `phonology/ht.md:195` | [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian… | hold | raw: kɣejɔl |
| 64 | `phonology/ht.md:255` | [V Wikipedia "Haitian Creole", en.wikipedia.org/wiki/Haitian… | hold | raw Articles section |

Full re-check of the remaining 58 upgrades (gate failed on the sample): 0 further error(s).

Re-checked against the AKA Dezyèm Rezolisyon PDF (1979 law, 1980 circular, June 2017 and January/September 2023, §1.1 24 letters, §1.3, §1.7-1.8), the Haitian Creole raw wikitext (articles, plural yo, tense markers, orthography rules, Capois possessive, 32 symbols, /ɥi/ in uit), APiCS 49 (value 49-122-2, Fattier, CC BY 4.0), VOA copyright statement, CMU COPYING, FineWeb-2 card (ODC-By), UD Haitian Creole READMEs (CC BY-SA 4.0): all hold. The only unsupported clause is 'mostly of African origin' for oun, repeated in four places; ht.md:208 is a map cell without a tag and was softened too.

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- ht.md, notes/ht.md, phonology/ht.md: 'oun ... mostly of African origin' -> 'rarely (example oungan)' [V]; 'mostly of African origin' [I]
