# Haitian Creole (ht): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/ht.md` (the map) and `docs/curriculum/notes/ht.md` (the teaching notes), as
the author left them: 197 concepts (183 before the author's pass; 14 added, one re-levelled),
197 notes blocks, `validate.py` OK. Format: `docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Kreyòl that nobody opened at a source today stay [I];
the open items in §5 say which ones matter.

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

## 1. Reviewer A: linguistic accuracy

Reviewer A judged placement against the usual order of US university courses (*Ann pale
kreyòl*, FSI, ACTFL) [I] and checked forms against the English Wikipedia article [V]. No files
were edited. Overall: PASS WITH OPEN ITEMS; four majors, no blocker.

| # | Severity | Finding (short) | Concepts |
|---|---|---|---|
| A1 | major | Determiner rule stated wrongly: *an* also after final *mi*, *mou*, *ni*, *nou* (the "family" type); *lan* is after an oral consonant that follows a nasal vowel, not "remaining nasal contexts"; *lan* is a free variant of *nan*; *a* after nasal consonant + most oral vowels. | `determiner-allomorphs`, `nasal-assimilation` |
| A2 | major | Clause-final *ye* is A2, but the A1 how-are-you greeting and where-is question need it. | `ye-clause-final`, `greetings-politeness`, `directions-vocab` |
| A3 | major | *va* glossed as "more certain" future: backwards; *pral* is the near or definite future, *va*/*a* the plain or indefinite one; *ava* missing. | `future-va` |
| A4 | major | The native *gen* elapsed-time frame is listed as a French calque error; the grader would mark correct Kreyòl wrong. | `duration-and-frequency-ht` |
| A5 | minor | The pointing demonstrative is needed at A1 for transactions; *sila* (*sila a*) missing. | `demonstrative-sa`, `everyday-transactions` |
| A6 | minor | Clause-initial markers (*atò*, *enben*, *alò*) mixed into the sentence-final particle list. | `sentence-final-particles`, `spoken-fillers` |
| A7 | minor | Orthography incomplete: 32 symbols, *ui*, *oun*, *ng*, *h* missing from the concept and the §3 table. | `official-1979-spelling`, `nasal-vowels-ht` |
| A8 | minor | Folding rules 2 and 3 contradict each other on *ka*/*kapab*; rule 3 merges habitual *konn* with the verb *konnen*. | notes §4 |
| A9 | minor | *gen tan* and inchoative *vin* missing; *toujou* glossed "keep on" instead of "still". | `completive-fin-sot`, `aspectual-verbs` |
| A10 | minor | `tma-combinations` repeats *t ap*, omits *te va*/*t a*, and claims past habitual (which is in `habitual-konn`). | `tma-combinations` |
| A11 | minor | "carnival (*rara*)" conflates two traditions. | `arts-culture-vocab` |
| A12 | minor | *janm* ("ever") listed as a frequency adverb; *detanzantan*, *kèk fwa* missing. | `duration-and-frequency-ht` |

## 2. Reviewer B: learning design and evidence

Reviewer B checked structure (197 blocks, one per id; all 60 can-do ids and all 103 shared ids
served; `validate.py` OK), evidence tags (spot-checks honest; FW2 test-split ranks consistent:
*te* 13, *ap* 20, *pral* 29, *bezwen* 83) and the licence at the source. Overall: no blocker,
seven majors.

| # | Severity | Finding (short) | Where |
|---|---|---|---|
| B1 | major | A bundled FineWeb-2 rank table is plausibly a Derivative Database, not a Produced Work, so ODC-By §4.2a and §4.4 require conveying that file under ODC-By with no added restrictions; "does not require releasing that table under the same licence" is wrong. | notes §4 |
| B2 | major | About a dozen concepts the notes treat as recognition-only are not flagged in the map, so the engine would ask for recall (of insults, in one case) or a productive use the notes defer. | map; notes |
| B3 | major | Mastery evidence not in the engine's terms: 26 blocks with none or a bare "rubric", many bars below 0.85, no feed-path evidence anywhere. | notes §2 |
| B4 | major | A1 grammar (`determiner-allomorphs`) and C2 register depend on pronunciation concepts with no proof path, so they can stall. | `nasal-vowels-ht`, `no-front-rounded-vowels` and dependents |
| B5 | major | A1 question role-play needs clause-final *ye*, which is A2. | `questions-eske-and-question-words`, `greetings-politeness`, `ye-clause-final` |
| B6 | major | An unverified, hard five-way rule gates A1; "*la* everywhere accepted with correction" contradicts an 80% A1 bar. | `determiner-allomorphs` |
| B7 | major | A1–A2 blocks depend on captioned clips that do not exist yet, with no fallback source. | `bare-verb-reading`, `question-intonation`, `object-pronoun-position`, `short-forms-in-speech` |
| B8 | minor | Bare [V-doc] tags with no document; MIT-Haiti CC BY-NC-SA tagged V-doc though the doc marks it [I, secondary]. | notes §2–§4 |
| B9 | minor | Share-alike reasoning inconsistent between Wikipedia text and FineWeb-2; the `ht.` host rule silently drops ht.wikipedia.org; CMU condition 1 missing. | notes §4 |
| B10 | minor | Rhymes & tales show pre-1979 spellings to learners at all levels while the concept is C1. | `literary-and-older-forms-recognition-ht` |
| B11 | minor | Prerequisite and evidence gaps: age needs `numbers-time`; posts need the spelling concept; `typing-kreyol-accents` mastered only on A2 answers; accents in the A1 spelling score unclear. | `introducing-yourself`, `simple-online-posts`, `typing-kreyol-accents`, `official-1979-spelling` |
| B12 | minor | §1 claims more than the map rows: verbs used as nouns not in `word-building`; the S3 fading policy in no concept. | `word-building`, `short-forms-in-speech` |
| B13 | minor | The shared reading-gate base set includes `clothing-vocab` and `weather-vocab`, which ht places at A2. | map; `ConceptTaxonomy.baseConceptIds` |

---

## 3. Resolution table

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

---

## 4. Disagreement log

1. **Clause-final *ye* (A2 vs B5).** Both found the same gap; both offered the same two fixes
   (move to A1, or chunk at A1). **Outcome:** chunk at A1, analysis at A2. Position for moving:
   the frame is in lesson one. Position against: the analysis belongs with the other copula
   contrasts, and A1 stays at 46. **Open** only if the owner prefers the move; a course-order
   check of *Ann pale kreyòl* would settle it.
2. **Determiner: correct and teach, or block (A1 vs B6).** A wanted the corrected table in the
   files, tagged [V] secondary, with V15 confirming later. B wanted content blocked until V15 and
   VD07 are checked, and the A1 gate narrowed. **Outcome:** both: the corrected table is in the
   map and notes (the resolver confirmed it today), the A1 proof is narrowed to recognition plus
   *la*/*a*, and content on the nasal cases waits for V15. **Open:** reading V15's determiner
   section settles it.
3. **Particles (A6 and B2).** A asked to split final particles from clause-initial markers; B
   asked to flag `sentence-final-particles` recognition only or name where its productive use
   lives. **Outcome:** both applied; the split leaves a clean set of final items, flagged
   recognition only, with production modelled at C1 in `idiomatic-fluency`. No conflict.
4. **Recognition-only list (B2).** B listed `reduplication-ht` and `formal-register` among the
   receptive concepts. **Outcome:** kept productive with explicit criteria (B's own alternative):
   an intensifying reduplication and a short formal turn are productions a B1 learner can give,
   and the map row for `formal-register` already says "using the first politely".
5. **Pronunciation prerequisites (B4).** B offered two fixes. **Outcome:** answerable items, not
   removed prerequisites. Position for removal: fewer gates. Position against: the order "hear
   nasal vowels, then choose the shape" is the pedagogy, and this pass adds rather than removes
   links. No conflict with A, whose A1 fix depends on the nasal concepts.
6. **Feed evidence granularity (B3, partly).** B asked for a feed line in every block. **Outcome:**
   one default rule in the §2 intro, overridden per block where needed. **Open:** the
   `MasteryRule` owner decides whether per-concept feed items are needed in data; if so they can
   be generated from the rule.
7. **Licence category (B1 vs the author).** The author read a bundled table as a Produced Work
   (notice only); B read it as a Derivative Database (convey under ODC-By). **Outcome:** B's
   reading adopted as the working plan because it is the safer one and fits the definitions
   read today. **Open:** a lawyer's answer settles it; the question still has to be added to
   `vocabulary-frequency-plan.md` §1.5 by that file's owner.
8. **The *gen* frame (A4 vs the author).** The author listed *gen* + time as a French calque; A
   says it is native. **Outcome:** A's position adopted on the resolver's own knowledge [I];
   distribution against *fè* stays (verify) for V15.
9. **Demonstrative placement (A5).** A offered a move to A1 or a prerequisite with a chunk note.
   **Outcome:** chunk note only; a prerequisite from A1 on an A2 concept would fail validation.
10. **Clips policy (B7, partly).** B noted that the can-do §3 rule governs maps, not lessons.
   **Outcome:** sources named; the policy question is logged (notes §5 item 11). **Open:** the
   owner says whether reviewed pipeline-written items may be used.

No finding was rejected outright. A and B did not contradict each other elsewhere.

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker was found. Every major that changes what is taught has been fixed in the map and the
notes: the determiner table, the *va*/*pral* gloss, the *gen* frame, the A1 *ye* order, the
recognition-only flags, the A1 determiner scope, the proof paths for the sound concepts and the
mastery evidence. The map validates with 197 concepts and the notes have 197 blocks, one per id.
The items below stay open; three come from majors resolved only in part (B1, B3, B7).

**Open items**
1. **No native review.** Every Kreyòl form, rule and placement is AI-written and checked only by
   two AI reviewers and an AI resolver. No native-speaker check exists or is promised.
2. **V15/VD07 checks (A1, A3, A4, A9, author's §5).** The determiner table (now from a
   secondary source), the fine *va*/*pral* contrast, the *gen*/*fè* frames, *sila*, *gen tan*,
   *vin*, *toujou*, *ava*, *detanzantan*, *kèk fwa*, and the forms in the author's 14 added
   concepts. No content on the nasal determiner cases until checked.
3. **Licence (B1, partly).** Produced Work or Derivative Database under ODC-By; Common Crawl's
   commercial-use advice; whether the ODC-By and CMU notices suffice. Add to
   `vocabulary-frequency-plan.md` §1.5 (outside this session's files).
4. **Feed-path evidence (B3, partly).** The §2 default rule needs the `MasteryRule` owner's
   sign-off; per-concept feed items, if needed, are generated from it.
5. **Items before the clip pool (B7, partly).** CMU and VOA audio must be cut and aligned before
   the four clip-dependent blocks and the sound concepts can be tested from real audio; the owner
   decides whether reviewed pipeline-written lesson items are allowed.
6. **FE-21 exemption** for the recognition-only grammar ids `sentence-final-particles` and
   `literary-and-older-forms-recognition-ht`.
7. **Index not updated.** `docs/curriculum/README.md` still lists ht at 183 concepts and lists
   no ht recognition-only ids; its owner should update it (197; the twelve ids in notes §1).
8. **Reading-gate base set (B13).** The proposal in the map needs the FE-21 bundle owner.
9. **Owner confirmations:** the C1 → B1 move of `sentence-final-particles`; the A1 chunk
   decision for *ye* and *sa*; the A1 scope of `determiner-allomorphs`.
10. **Frequency source:** whether to drop more suspected machine-translated domains beyond the
    `ht.` host rule (62% of documents removed); the Leipzig licence (unread, anti-bot check);
    the spelling and short-form folding table (AI-reviewed only).
11. **Map (verify) items still open:** bare-verb rule, accepted regional forms, *tèt*/*kò*, AKA
    spelling adoption, greeting time switch, the "Haitian dollar".
