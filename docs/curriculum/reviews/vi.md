# Vietnamese (vi): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/vi.md` (the map) and `docs/curriculum/notes/vi.md` (the teaching notes), as the
author left them: 216 concepts, 216 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Vietnamese that nobody opened at a source today are
still [I], and the open items below say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence. The
resolver checked each finding on its merits. What the resolver opened or computed today:
- the FrequencyWords README "License" section (https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md):
  "MIT License for code.<br> CC-by-sa-4.0 for content." [V];
- `vi_50k.txt` from the same repository: *nhỉ* rank 350 (12,026 tokens); *hòa* rank 893
  (3,402) and *hoà* rank 2,579 (445), matching the map header; *bao* 119, *giờ* 59, *chỉ* 54,
  *thôi* 60, *bằng* 215, *tớ* 96, *cậu* 34, *tui* 2,416, *cũng* 63, *đều* 248 [V computed];
- `ios/Okiri/State/AppStore.swift` lines 514–518 and 3157–3162: Foundation items are blocked
  while a prerequisite is not mastered, as Reviewer B said [V-doc];
- `docs/curriculum/README.md` lines 123–133 (the FE-21 exemption list and the old
  `question-intonation` note), `docs/vocabulary-frequency-plan.md` §1.2 Case A (medium
  confidence for the database right) and `docs/backend-clip-pool.md` open question 4 (terms
  review before storing transcripts) [V-doc];
- the prerequisite graph before and after the changes [V computed]: `introducing-yourself` had
  10 ancestors and now has 5; `numbers-time` had 3 and now has none.

The resolver opened no Vietnamese grammar, dictionary or KNL text today. Every linguistic
correction below rests on [I] from Reviewer A and the resolver agreeing.

**Result after resolution:** the map has **220 concepts** (four added, one re-levelled), and the
notes have 220 blocks, one per id with no duplicates, in map order, with level and category
matching the map. `python3 docs/curriculum/validate.py docs/curriculum/vi.md` reports OK. No id
was renamed or deleted. Counts: grammar 78, vocabulary 44, pronunciation 26, phrasing 51,
register 21; 194 count for level-up. All 103 shared ids are now used.

---

## 1. Reviewer A: linguistic accuracy

Reference basis as the reviewer recalled it [I]: Vietnamese-as-a-foreign-language syllabi
(Hanoi National University "Tiếng Việt cơ sở"-type courses, Moore/Nguyen, Ngô Như Bình),
Thompson, Kirby 2011. The KNL descriptors (Circular 17/2015) were not available. One check made
today: `vi_50k.txt` ranks [V computed].

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | major | The order of *cũng* and *đều* is reversed: the notes say "*đều* then *cũng*"; the standard combined order is *cũng đều*. | `cung-and-deu` |
| A2 | major | "*nhỉ* for information questions" is listed as an error, but Northern *nhỉ* after question words ("I wonder / remind me") is normal and frequent (rank 350). | `question-particles-extended` |
| A3 | major | `question-intonation` is left out on the claim that there is no question rise. Particle-less and echo questions are marked by raised register and final lengthening over the tones (Đỗ, Trần and Boulakia 1998; Hạ 2012). | map header, notes §3, P4 |
| A4 | major | *bao giờ*, the main Northern "when?", is missing from `question-words`; *vì sao* too. | `question-words` |
| A5 | major | Contrastive *còn* ("and you? / as for") is missing at A1; *cũng* "me too" belongs to the same A1 exchange but sits at A2. | new concept, `cung-and-deu` |
| A6 | major | Restrictive *chỉ ... thôi* is missing entirely. | new concept |
| A7 | major | Instrumental and means *bằng* and *về* "about" are missing; means *bằng* is a classic confusion with equality *bằng*. | new concept, `comparatives` |
| A8 | major | The kinship split in `extended-kinship-and-in-laws` is wrong for Hanoi (Northern *bác* is a parent's older sibling on either side; *cô*/*dì* are younger sisters); *thím*, *mợ*, *dượng* are missing. | `extended-kinship-and-in-laws` |
| A9 | major | `epistemic-hedges` (*chắc*, *hình như*, *có lẽ*, *có vẻ*) at B2 is too late; *mỗi* and *tất cả* are A1–A2 items. | `epistemic-hedges`, `quantifiers-moi-moi-tung` |
| A10 | minor | *biết* plus a verb (learned skill) is missing from `modal-verbs`. | `modal-verbs` |
| A11 | minor | The *là* question frame *có phải (là) ... không* is missing, although the notes cite the error it prevents. | `yes-no-questions`, `copula-la` |
| A12 | minor | "*ạ* without a kinship word sounds odd" is overstated. | `respect-markers-a-da-vang` |
| A13 | minor | Hanoi *hỏi* is described as dipping; it is mainly low falling (Kirby 2011), so the scorer would be tuned to the wrong target. | map §4, notes §3, `hoi-vs-nga` |
| A14 | minor | The diphthong spelling rule lacks *yê*/*ya* and the *qu*/*gi* onset rule, so mark placement would go wrong on common words. | `centring-diphthongs` |
| A15 | minor | *xanh dương* is Southern-leaning; *tháng tư* (not *bốn*), *tháng giêng*, *tháng chạp* and Northern *nhăm* are missing. | `colors-vocab`, `days-months-seasons`, `numbers-time` |
| A16 | minor | Northern peer pair *tớ*/*cậu* and Southern *tui* are missing. | `choosing-the-pronoun-pair`, `southern-speech-in-media` |
| A17 | minor | *gần* is not a place noun and *bên*/*phía* compounds are missing; "Vietnamese does not" front *ở* phrases is too strong; the noun-phrase order in `head-first-noun-phrase` is imprecise. | `location-nouns`, `svo-word-order`, `head-first-noun-phrase` |
| A18 | minor | `reduplication-patterns` names "tone matching" without the rule (register harmony). | `reduplication-patterns` |
| A19 | minor | Notes §4.1 figures are ranks but unlabelled, and the map gives counts for the same words, so a reader can reverse the conclusion. | notes §4.1 |
| A20 | minor | Map prose says A1 has "ten" pronunciation concepts; it has eleven. | map §1 |

**Reviewer A overall:** largely accurate for a Northern-taught course; no invented sentences.
Two wrong rules (A1, A2), one false phonological justification (A3), one wrong kinship system
(A8), four function-word gaps (A4–A7) and one late placement (A9). A1, A2 and A8 should be fixed
before content is generated.

## 2. Reviewer B: learning design and evidence

Reviewer B re-checked at the source today: the FrequencyWords README and LICENSE, the OPUS
attribution request and citation, the wordfreq README, the segmenter and UD VTB licences, and
reproduced the notes' counts from `vi_full.txt` exactly (94,644 entries, 26,485,901 tokens,
1.35% non-NFC, the coverage figures) [V, V computed].

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| B1 | major | Mastery evidence covers the lesson path only; no feed-path route (Say-it, tagged quick checks, scene targets), against D6. | all |
| B2 | major | 13 blocks have no mastery criterion (12 pronunciation, plus `spoken-fillers`). Because the app gates on prerequisite mastery, chains such as `six-tones` → `hoi-vs-nga` → `southern-sounds-recognition` → `northern-southern-vocabulary` can block counted concepts permanently. | pronunciation concepts, `spoken-fillers` and their dependents |
| B3 | major | `numbers-time` depends on `classifiers-basic`, which needs numbers (the edge runs backwards); `no-inflection` mastery needs concepts taught after it. | `numbers-time`, `classifiers-basic`, `no-inflection` |
| B4 | major | `introducing-yourself` needs 10 concepts mastered; `greetings-politeness` and `everyday-transactions` use kinship address without the prerequisite; `yes-no-questions` mastery uses *vâng*/*dạ* taught elsewhere. | `introducing-yourself`, `greetings-politeness`, `everyday-transactions`, `yes-no-questions` |
| B5 | major | Typed A1 answers with tone marks are required before typing is taught; the typing block contradicts itself (A1 mastery vs free typing from A2). | `typing-telex-and-vni`, `everyday-vocab`, `numbers-time`, `simple-online-posts`, `tone-marks` |
| B6 | major | No rule for tone errors in spoken answers on counted concepts: either pronunciation enters level-up (against D8) or ASR auto-correction gives false evidence. | §2 preamble, `six-tones`, §3 |
| B7 | major | C1 and C2 grammar can-dos are served only by receptive or unmeasurable concepts; the three recognition-only grammar concepts do not cite the FE-21 exemption. | `legal-and-administrative-formulas`, `ellipsis-in-speech`, `stylistic-choice`, recognition-only set |
| B8 | major | About 60 criteria from B1 to C2 are not measurable ("effect achieved", "coherent structure", "agreement reached"). | B1–C2 phrasing and register blocks, `stylistic-choice` |
| B9 | major | 41 of 44 vocabulary blocks lack a size target and band; 37 lack an "Each entry carries" line; 87 blocks are under three lines. | vocabulary blocks |
| B10 | major | The map still says FrequencyWords is "MIT" in its header and §7, tagged [V]; the content is CC BY-SA 4.0. The source hierarchy differs between map §3 and notes §4. | map header, §3, §7 |
| B11 | minor | §4.6 omits the plan's medium-confidence database-right caveat; §4.2 omits the pool-caption terms review. | notes §4.2, §4.6 |
| B12 | minor | Completeness rows cite forms that are not in the cited concepts (*định*, *nào*, *cấm*); P3 cites a grammar concept; G28 cites `long-noun-phrases`; S3 introduces contour-icon fading the map forbids. | notes §1 |
| B13 | minor | V1 is tagged "[V computed: validator coverage OK]" but the validator does not check shared ids (the count 102/103 is right); §4.1 ranks unlabelled; "ten" pronunciation concepts. | notes §1, §4.1, map §1 |

**Reviewer B overall:** mechanics pass (validator OK, 216/216 blocks, no invented sentences,
licence and counts reproduce). Design does not yet pass: no feed route (B1), unmasterable
prerequisites (B2), the A1 order (B3, B4), typing (B5), spoken tone scoring (B6), C1/C2
grammar (B7), unmeasurable criteria (B8), vocabulary blocks (B9). Not PASS while B1–B4 and B10
are open.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `cung-and-deu` notes: "when both occur the order is *cũng đều*; *đều cũng* is not the taught form"; new error "putting *đều* before *cũng*". | Correct [I]; the old text would have taught and graded the wrong order. |
| A2 | accepted | `question-particles-extended`: the *nhỉ* error deleted; *nhỉ* described as agreement-seeking after statements and a self-directed "I wonder" softener after question words (Northern), with Southern *ha*/*hen*; new error: *nhỉ* in a request to an elder with no *ạ*. | Rank 350 in `vi_50k` [V computed]; natural Northern usage must not be marked wrong. |
| A3 | accepted | **Added** A2 pronunciation `question-intonation` (prerequisites `six-tones`, `yes-no-questions`; recognition and feedback only, receptive mastery). Map header, map §4, notes §3, P4 and V1 rewritten; all 103 shared ids now used. | The old justification was too strong. Adding the shared id costs nothing for level-up (D8). `docs/curriculum/README.md` lines 132–133 are out of scope and logged (open item 7). |
| A4 | accepted | `question-words` re-described (map row, implementation list, notes): *bao giờ* (Northern, frequent) and *khi nào* (both regions), the same position rule, *vì sao* beside *tại sao*. | A core A1 Northern question word was untaught. |
| A5 | partly | **Added** A1 grammar `con-as-for-topic-switch` (*còn* plus noun or pronoun, *còn ... thì*, and *cũng* as the "me too" chunk); prerequisites `personal-reference-kinship`, `greetings-politeness`; now a prerequisite of `topic-thi`. `cung-and-deu` stays at A2. | The gap is real. *cũng* is taught as a chunk at A1 instead of re-levelling `cung-and-deu`, which keeps its full position and order work at A2 (log D3). |
| A6 | accepted | **Added** A2 grammar `only-chi-thoi` (prerequisites `numbers-time`, `svo-word-order`; contrast with *mới*). §1 G14 updated; *chỉ*/*thôi* pinned at A2 in §4.5. | grep confirmed no *chỉ* anywhere; *chỉ* is rank 54 and *thôi* 60 [V computed]. |
| A7 | accepted | **Added** A2 grammar `means-bang-and-about-ve` (prerequisite `location-o-and-motion-verbs`); `comparatives` notes gain the means/equality *bằng* error. §1 G15 updated. | Core for transport, food and language talk. |
| A8 | accepted | `extended-kinship-and-in-laws` re-described (map and notes): Northern *bác* for a parent's older sibling on either side, *chú*/*cô* for the father's younger brother/sister, *cậu* for the mother's (younger, Northern) brother, *dì* for her younger sister; Southern system accepted; *thím*, *mợ*, *dượng* by label; marked (verify). | Correct for Hanoi as both AI readers know it [I]; the old split would reject correct Northern forms. The resolver added "younger, in Northern usage" for *cậu* (log D8). |
| A9 | accepted | `epistemic-hedges` **re-levelled B2 → B1** with a note (map Revision, B1 Placement, notes block); can-do ids moved to `cando.b1.grammar`, `cando.b1.speaking`. *mỗi* and *tất cả* added as A2 chunks in `daily-routine-vocab`. `hedging-and-nuance` stays B2. | Re-levelling is allowed and the frequency-first rule supports it. B1 rather than A2 chunks, so the A2 load stays as it is (log D4). |
| A10 | accepted | `modal-verbs` re-described: *biết* plus a verb for learned skills; new error: *có thể* where *biết* is natural. | Standard A1 point [I]. |
| A11 | accepted | `yes-no-questions` (map and notes) and `copula-la` notes: *có phải (là) ... không* and tag *phải không*, answered *phải*/*không phải*. | Needed for asking about jobs and nationality. |
| A12 | accepted | `respect-markers-a-da-vang` boundary rewritten: bare short replies plus *ạ* are natural; *ạ* to a younger person or peer is odd or ironic. | The old rule would flag natural speech. |
| A13 | accepted | Map §4, notes §3 and `hoi-vs-nga`: Hanoi *hỏi* is mainly low falling, with a final rise mostly in careful or isolated speech; Southern *hỏi*/*ngã* is the dipping or rising realisation; the scorer accepts both shapes. | Kirby 2011 as recalled by A and the resolver [I]; not opened today (log D7). |
| A14 | accepted | `centring-diphthongs` (map and notes): *yê* at syllable start and after glide *u*, *ya* after glide *u*; after *qu*/*gi* the mark goes on the next vowel. | Without this, a placement rule mis-marks common words. |
| A15 | accepted | `colors-vocab`: Northern *xanh da trời*/*xanh nước biển* taught, *xanh dương* accepted. `days-months-seasons` (map and notes): *tư* in *thứ tư* and *tháng tư*, *tháng giêng* and *tháng chạp* recognised, size line added. `numbers-time`: Northern *nhăm* accepted and recognised. | Prevents a generated wrong form (*tháng bốn*). |
| A16 | accepted | *mình*/*bạn* and Northern *tớ*/*cậu* added to `choosing-the-pronoun-pair` (recognised, optionally produced); *tui* added to `southern-speech-in-media`. §1 G3 updated. | *tớ* rank 96, *tui* 2,416 [V computed]. |
| A17 | accepted | (a) `location-nouns`: *gần* moved to `directions-vocab` (map and notes), *bên*/*phía* compounds added. (b) `svo-word-order`: locative *ở* phrases normally follow the verb phrase; fronted as a topic they are accepted. (c) `head-first-noun-phrase`: "(quantifier), number, classifier, noun, adjective, possessor and demonstrative; both orders of possessor and demonstrative accepted (verify)". | All three as proposed. |
| A18 | accepted | `reduplication-patterns` (map and notes): register harmony stated by tone names, {*ngang*, *sắc*, *hỏi*} or {*huyền*, *ngã*, *nặng*}, tagged [I] (verify); a choose-the-tone item added. | Makes the error scorable. |
| A19 | accepted | Notes §4.1: the variety and spelling bullets now say the figures are ranks in the NFC-merged `vi_full.txt` list, with the `vi_50k` counts for *hòa*/*hoà*. | Verified [V computed]; the same point as B13. |
| A20 | accepted | Map §1: "eleven concepts (ten sound concepts plus typing)". | Verified against the A1 table. |
| B1 | accepted | §2 preamble defines feed evidence per category (MCQ, later-day tagged quick check, three Say-it lines with accepted variants, Talk/Text scene target). A **Feed:** line was added to all 150 grammar, phrasing and register blocks that lacked one; recognition-only blocks say "recognition only". | As proposed (D6). |
| B2 | accepted | Every pronunciation block and `spoken-fillers` now has a receptive criterion reachable without speech scoring. Pronunciation prerequisites removed from four counted concepts: `northern-southern-vocabulary`, `southern-speech-in-media`, `ellipsis-in-speech`, `wordplay-and-humour` (map Revision note). `sino-vietnamese-roots` ← `syllable-structure` and `social-meaning-of-variation` ← `central-and-regional-accents` stay, because both prerequisites now have receptive criteria. | AppStore gating verified [V-doc]. Both fixes together remove the risk of a permanent block. |
| B3 | accepted | `numbers-time` has no prerequisite; `classifiers-basic` needs `plural-cac-nhung` and `numbers-time`. `no-inflection` mastery is now recognition (spot and reject invented markers); productive evidence lives in `time-words-not-tense` and `aspect-da-dang-se`. | Verified in the graph; validate.py reports no cycle. |
| B4 | accepted | `introducing-yourself` needs only `personal-reference-kinship`, `copula-la`, `greetings-politeness` (5 ancestors, was 10); its block says "chunks first". `greetings-politeness` and `everyday-transactions` gain `personal-reference-kinship`. `yes-no-questions` mastery accepts a plain *có*/*không* or *phải*/*không phải* answer. | As proposed. |
| B5 | partly | §2 preamble: every typed A1 item on both paths offers a mark picker or tone tiles. `typing-telex-and-vni` (map and notes) aligned: picker at A1, free typing practised from A2, mastery reachable with Telex, VNI or the picker. The A1 mastery lines that said "typed" now say "entered (mark picker at A1)". **Not done:** making `typing-telex-and-vni` a prerequisite of counted concepts. | With a picker, no counted concept needs typing taught first, and adding the edge would re-create the gating risk of B2 (log D2). |
| B6 | accepted | §2 preamble: written answers strict (placement variants accepted); spoken answers on counted concepts judged with tone-insensitive matching (NFC, marks folded for that comparison only); tone feedback separate and never failing. Logged as owner decision §5 item 11. | Keeps D8 and avoids false evidence from ASR auto-correction. |
| B7 | accepted | `register-switching` and `written-cohesion` now also cite `cando.c1.grammar` (productive, with C1 rubric lines). `stylistic-choice` has a concrete productive criterion (two rewrites with a named change, rubric ≥ 3 of 4). `legal-and-administrative-formulas` and `ellipsis-in-speech` criteria made countable and partly productive. The §2 preamble lists the recognition-only ids and cites the FE-21 exemption. | Validator still OK; a productive C1 concept now carries the grammar can-do. |
| B8 | accepted | 52 phrasing and register blocks from B1 to C2 got a **Mastery evidence:** line (task length, what the judge checks, rubric dimensions 1–4, threshold, two days, by level); recognition-only ones get "comprehension at 8 of 10". Hand-written criteria for `stylistic-choice`, `legal-and-administrative-formulas`, `ellipsis-in-speech`. | Level defaults are countable; per-block refinement is authoring work (log D6, open item 10). |
| B9 | accepted | 41 vocabulary blocks got a **Size and band** line (count and §4.5 rank band, or "hand-pinned"); 37 got an **Each entry carries** line (NFC spelling, tone names, classifier, variant tag, audio; register tag from B2). No block is now under three bullet lines. | Checked by script after the edit. |
| B10 | accepted | Map header FW line and §7 now say content CC BY-SA 4.0, code MIT, tagged [V 9 Dec 2026] with a dated correction note; map §3 and the Revision note use the notes' wording for source roles. Notes §5 items 9–10 updated. `docs/languages/vi.md` §2.1 row 3 is out of scope and logged. | Re-read today [V]. |
| B11 | accepted | §4.6 carries the high/medium confidence caveat for the database right; §4.2 item 1(a) and §5 item 12 log the pool-caption terms review as blocking word-level ranks. | Both read today in the plan and the clip-pool doc [V-doc]. |
| B12 | accepted | *định* added to `still-no-longer-about-to`; *nào* and *cấm* added to `imperatives-and-invitations` (map and notes). P3 now cites `tone-combinations`, not `ellipsis-in-speech`. G28 cites `formal-clause-linking` and `argument-connectors`, not `long-noun-phrases`. S3 and §3 drop contour-icon fading (icon on request, not faded). | As proposed; the map has no fading aid. |
| B13 | accepted | V1 retagged (now 103/103; the earlier 102/103 computed against `can-do.md` §2, not by the validator); §4.1 ranks labelled (A19); "eleven" (A20). | Verified. |

**Counts:** 33 findings (A 20, B 13): **31 accepted, 2 partly (A5, B5), 0 rejected.**

---

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | `question-intonation` (A3 vs the author; B13) | **Author/map:** leave the shared id out; questions are marked by particles and tones constrain pitch. **A:** particle-less and echo questions have raised register and final lengthening; add the id at A2 or reword. **B:** confirmed the 102/103 count and did not contest the omission. | **Resolved for A:** the id was added at A2, recognition and feedback only. The phonetic description rests on [I] (Đỗ, Trần and Boulakia 1998; Hạ 2012 not opened). **Open:** reading those studies would settle the exact description. |
| D2 | Typing as a prerequisite (B5 vs B2) | **B5:** make `typing-telex-and-vni` a prerequisite of `simple-online-posts`, `informal-messages` and `online-transactions`. **B2:** counted concepts must not depend on pronunciation concepts whose mastery may be unreachable. | **Resolved by a third route:** a mark picker on every typed A1 item, so no counted concept needs typing first; no edge added. `typing-telex-and-vni` now has a reachable criterion in case the owner wants the edge later. |
| D3 | Where *cũng* "me too" sits (A5) | **A:** re-level `cung-and-deu` to A1, or add *cũng* as a chunk. **Resolver:** chunk. | **Resolved (partly accepted):** *cũng* is an A1 chunk in `con-as-for-topic-switch`; `cung-and-deu` keeps the position and order work at A2. |
| D4 | Level of hedges (A9 vs the author) | **Author/map:** B2. **A:** B1 by re-levelling, or A2 chunks. | **Resolved:** re-levelled to B1 with a note; *mỗi* and *tất cả* as A2 chunks. **Open:** the KNL descriptors (unread) could move it again. |
| D5 | Ranks vs counts (A19, B13) | Both reviewers found the unlabelled ranks; A computed counts from `vi_50k`, B ranks from NFC-merged `vi_full`. | **No conflict:** both readings are right for their files; the notes now label ranks and quote the counts. The resolver re-computed the `vi_50k` figures today. |
| D6 | Mastery criteria (B8): bespoke or default | **B:** rewrite each criterion as observable evidence. **Resolver:** level defaults appended to 52 blocks, hand-written for three. | **Accepted with a method note:** the defaults are countable; per-block refinement is content authoring (open item 10). |
| D7 | Hanoi *hỏi* (A13 vs the author) | **Author/map:** dipping [I; KB]. **A:** mainly low falling in Hanoi (KB). | **Resolved for A,** with the scorer accepting both shapes. **Open:** reading Kirby 2011 itself would settle the wording. |
| D8 | Northern kinship (A8 vs the author) | **Author:** father's side *chú*, *bác*, *cô*; mother's side *cậu*, *dì*. **A:** Northern *bác* for older siblings on either side; *cô*/*dì* younger sisters; *cậu* the mother's brother. **Resolver:** agrees, and narrows Northern *cậu* to the mother's younger brother (older is *bác*). | **Resolved for A,** marked (verify) [I]. **Open:** a kinship reference or Northern teaching text read at the source would settle the *cậu* age detail. |
| D9 | FrequencyWords wording (B10 vs the author) | **Author:** keep the map's "MIT" wording as history; the notes are right. **B:** a [V] tag must not stand on a wrong claim. | **Resolved for B:** corrected with a dated note; the history is kept in the note. |

---

## 5. Verdict

**PASS.** No blocker or major finding is open. All nineteen majors (A1–A9, B1–B10) are fixed in
`docs/curriculum/vi.md` and `docs/curriculum/notes/vi.md`; the two partly accepted findings (A5,
B5) are fixed in substance by another route (D2, D3). The map has 220 concepts and the notes 220
blocks, and `validate.py` reports OK. **Both reviewers and the resolver were AI, and no native
speaker checked this work.** Several fixes rest on [I] agreed by two AI readers, not on a source
opened today; they are listed below so they are not hidden.

**Open items** (none is a major):
1. **Linguistic fixes resting on [I]:** the Northern kinship system and Southern variants (D8);
   the tone-register harmony rule; *cũng đều*; *nhỉ* after question words; Hanoi *hỏi* (D7); the
   `question-intonation` description (D1); *tớ*/*cậu*, *tui*, *nhăm*, *xanh da trời*. A grammar,
   dictionary or phonetics source read at the source would settle each.
2. **KNL descriptors** (Circular 17/2015) not read by anyone, so every level placement, including
   the `epistemic-hedges` re-level, is [I] *(judgement)*.
3. **Author's forms still to verify:** *thứ nhất* and *thứ tư* as the only special ordinals;
   Southern birth-order names; *không phải* plus a verb for "no need"; the *bao giờ*/*khi nào*
   position rule; number separators.
4. **Owner decision:** tone-insensitive matching for spoken answers on counted concepts (notes §2
   preamble, §5 item 11).
5. **Frequency:** the only cleared list is syllable-level; word-level ranks wait on segmented
   counts, and pool captions wait on the terms review (`backend-clip-pool.md` open question 4).
   Leipzig is not cleared; the pyvi and underthesea model-data licences are unknown. Lawyer
   question: may word counts computed from OPUS OpenSubtitles text ship in the app?
6. **House style** for tone-mark placement and *i*/*y* (map judgement call 3) is undecided.
7. **Files out of scope:** `docs/curriculum/README.md` still lists vi at 200 concepts and says vi
   leaves out `question-intonation` (lines 132–133); `docs/languages/vi.md` §2.1 row 3 still says
   the FrequencyWords licence is MIT. Their owners must update them.
8. **`typing-telex-and-vni` category:** filed as pronunciation because no category fits; the
   owner may prefer another.
9. **Tone scoring:** pitch and voice-quality scoring must be validated on learner audio before it
   gives tone feedback.
10. **Mastery defaults (D6):** 52 rubric lines and 150 feed lines are category or level defaults;
    refining them per block is content-authoring work.
