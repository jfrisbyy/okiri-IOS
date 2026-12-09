# Vietnamese (vi): reviews and disagreement log

```gate
language: vi
reviewer_a: workflow reviewA:vi 2026-12-09 (session 8, linguistic accuracy)
reviewer_b: workflow reviewB:vi 2026-12-09 (session 8, learning design and evidence)
independent: yes
findings_a: 20
findings_b: 13
applied: 33
rejected: 0
owner: 0
owner_log_rows: 11
blockers: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 8
evidence_sources_unreachable: 3
evidence_tags_upgraded: 4
evidence_claims_corrected: 0
q2_check: 4 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/vi.md`
(the map) and `docs/curriculum/notes/vi.md` (the teaching notes, which then also held the
completeness table, the pronunciation notes and the frequency plan), as the author left them:
216 concepts, 216 notes blocks, `validate.py` OK. Reviewed in the interim format
(`docs/curriculum/notes/README.md` §4); **migrated to `docs/languages/STANDARD.md` §2.6** on
9 December 2026 (this file). The migration kept every finding; outcomes now use the STANDARD
values (`applied`, `rejected (see log)`, `owner`): all 33 findings were applied (31 accepted, 2
accepted in part with the rest resolved by another route, log rows 2 and 3). No finding was
rejected. No finding was a blocker, and the interim verdict was PASS, so no blocker had to be
fixed in the migration. Every item the interim review left open is now an `owner` row of the
log (rows 10–20) and an item of the map's "Judgement calls to verify".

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
register 21; 194 count for level-up. All 103 shared ids are now used. (Before the migration;
after it the map has 221 concepts: see "Post-review changes (migration)".)

The reviewer labels in the gate block name the two separate workflow agents of 9 December
2026; as recorded above, each worked without seeing the other's findings (STANDARD §2.6
"independent").

---

## Reviewer A (linguistic accuracy)

Reference basis as the reviewer recalled it [I]: Vietnamese-as-a-foreign-language syllabi
(Hanoi National University "Tiếng Việt cơ sở"-type courses, Moore/Nguyen, Ngô Như Bình),
Thompson, Kirby 2011. The KNL descriptors (Circular 17/2015) were not available. One check made
today: `vi_50k.txt` ranks [V computed].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `cung-and-deu` | major | The order of *cũng* and *đều* is reversed: the notes say "*đều* then *cũng*"; the standard combined order is *cũng đều*. | applied |
| A2 | notes | `question-particles-extended` | major | "*nhỉ* for information questions" is listed as an error, but Northern *nhỉ* after question words ("I wonder / remind me") is normal and frequent (rank 350). | applied |
| A3 | map, notes (§3 now phonology) | map header, notes §3, P4 | major | `question-intonation` is left out on the claim that there is no question rise. Particle-less and echo questions are marked by raised register and final lengthening over the tones (Đỗ, Trần and Boulakia 1998; Hạ 2012). | applied |
| A4 | map, notes | `question-words` | major | *bao giờ*, the main Northern "when?", is missing from `question-words`; *vì sao* too. | applied |
| A5 | map, notes | new concept, `cung-and-deu` | major | Contrastive *còn* ("and you? / as for") is missing at A1; *cũng* "me too" belongs to the same A1 exchange but sits at A2. (Partly accepted: chunk instead of re-level; log 3.) | applied |
| A6 | map, notes | new concept | major | Restrictive *chỉ ... thôi* is missing entirely. | applied |
| A7 | map, notes | new concept, `comparatives` | major | Instrumental and means *bằng* and *về* "about" are missing; means *bằng* is a classic confusion with equality *bằng*. | applied |
| A8 | map, notes | `extended-kinship-and-in-laws` | major | The kinship split in `extended-kinship-and-in-laws` is wrong for Hanoi (Northern *bác* is a parent's older sibling on either side; *cô*/*dì* are younger sisters); *thím*, *mợ*, *dượng* are missing. | applied |
| A9 | map, notes | `epistemic-hedges`, `quantifiers-moi-moi-tung` | major | `epistemic-hedges` (*chắc*, *hình như*, *có lẽ*, *có vẻ*) at B2 is too late; *mỗi* and *tất cả* are A1–A2 items. | applied |
| A10 | map, notes | `modal-verbs` | minor | *biết* plus a verb (learned skill) is missing from `modal-verbs`. | applied |
| A11 | map, notes | `yes-no-questions`, `copula-la` | minor | The *là* question frame *có phải (là) ... không* is missing, although the notes cite the error it prevents. | applied |
| A12 | notes | `respect-markers-a-da-vang` | minor | "*ạ* without a kinship word sounds odd" is overstated. | applied |
| A13 | map, notes (§3 now phonology) | map §4, notes §3, `hoi-vs-nga` | minor | Hanoi *hỏi* is described as dipping; it is mainly low falling (Kirby 2011), so the scorer would be tuned to the wrong target. | applied |
| A14 | map, notes | `centring-diphthongs` | minor | The diphthong spelling rule lacks *yê*/*ya* and the *qu*/*gi* onset rule, so mark placement would go wrong on common words. | applied |
| A15 | map, notes | `colors-vocab`, `days-months-seasons`, `numbers-time` | minor | *xanh dương* is Southern-leaning; *tháng tư* (not *bốn*), *tháng giêng*, *tháng chạp* and Northern *nhăm* are missing. | applied |
| A16 | map, notes | `choosing-the-pronoun-pair`, `southern-speech-in-media` | minor | Northern peer pair *tớ*/*cậu* and Southern *tui* are missing. | applied |
| A17 | map, notes | `location-nouns`, `svo-word-order`, `head-first-noun-phrase` | minor | *gần* is not a place noun and *bên*/*phía* compounds are missing; "Vietnamese does not" front *ở* phrases is too strong; the noun-phrase order in `head-first-noun-phrase` is imprecise. | applied |
| A18 | map, notes | `reduplication-patterns` | minor | `reduplication-patterns` names "tone matching" without the rule (register harmony). | applied |
| A19 | notes §4.1 (now frequency) | notes §4.1 | minor | Notes §4.1 figures are ranks but unlabelled, and the map gives counts for the same words, so a reader can reverse the conclusion. | applied |
| A20 | map | map §1 | minor | Map prose says A1 has "ten" pronunciation concepts; it has eleven. | applied |

**Reviewer A overall:** largely accurate for a Northern-taught course; no invented sentences.
Two wrong rules (A1, A2), one false phonological justification (A3), one wrong kinship system
(A8), four function-word gaps (A4–A7) and one late placement (A9). A1, A2 and A8 should be fixed
before content is generated.

## Reviewer B (pedagogy and completeness)

The interim brief called this lens "learning design and evidence"; it covered sequencing and
prerequisites, mastery evidence, completeness and the frequency-source licence, as STANDARD §2.6
asks of reviewer B. Reviewer B re-checked at the source today: the FrequencyWords README and LICENSE, the OPUS
attribution request and citation, the wordfreq README, the segmenter and UD VTB licences, and
reproduced the notes' counts from `vi_full.txt` exactly (94,644 entries, 26,485,901 tokens,
1.35% non-NFC, the coverage figures) [V, V computed].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | all | major | Mastery evidence covers the lesson path only; no feed-path route (Say-it, tagged quick checks, scene targets), against D6. | applied |
| B2 | map, notes | pronunciation concepts, `spoken-fillers` and their dependents | major | 13 blocks have no mastery criterion (12 pronunciation, plus `spoken-fillers`). Because the app gates on prerequisite mastery, chains such as `six-tones` → `hoi-vs-nga` → `southern-sounds-recognition` → `northern-southern-vocabulary` can block counted concepts permanently. | applied |
| B3 | map, notes | `numbers-time`, `classifiers-basic`, `no-inflection` | major | `numbers-time` depends on `classifiers-basic`, which needs numbers (the edge runs backwards); `no-inflection` mastery needs concepts taught after it. | applied |
| B4 | map, notes | `introducing-yourself`, `greetings-politeness`, `everyday-transactions`, `yes-no-questions` | major | `introducing-yourself` needs 10 concepts mastered; `greetings-politeness` and `everyday-transactions` use kinship address without the prerequisite; `yes-no-questions` mastery uses *vâng*/*dạ* taught elsewhere. | applied |
| B5 | map, notes | `typing-telex-and-vni`, `everyday-vocab`, `numbers-time`, `simple-online-posts`, `tone-marks` | major | Typed A1 answers with tone marks are required before typing is taught; the typing block contradicts itself (A1 mastery vs free typing from A2). (Partly accepted: picker instead of a prerequisite edge; log 2.) | applied |
| B6 | notes (§2 preamble, §3 now phonology) | §2 preamble, `six-tones`, §3 | major | No rule for tone errors in spoken answers on counted concepts: either pronunciation enters level-up (against D8) or ASR auto-correction gives false evidence. | applied |
| B7 | map, notes | `legal-and-administrative-formulas`, `ellipsis-in-speech`, `stylistic-choice`, recognition-only set | major | C1 and C2 grammar can-dos are served only by receptive or unmeasurable concepts; the three recognition-only grammar concepts do not cite the FE-21 exemption. | applied |
| B8 | notes | B1–C2 phrasing and register blocks, `stylistic-choice` | major | About 60 criteria from B1 to C2 are not measurable ("effect achieved", "coherent structure", "agreement reached"). | applied |
| B9 | notes | vocabulary blocks | major | 41 of 44 vocabulary blocks lack a size target and band; 37 lack an "Each entry carries" line; 87 blocks are under three lines. | applied |
| B10 | map | map header, §3, §7 | major | The map still says FrequencyWords is "MIT" in its header and §7, tagged [V]; the content is CC BY-SA 4.0. The source hierarchy differs between map §3 and notes §4. | applied |
| B11 | notes §4.2, §4.6 (now frequency) | notes §4.2, §4.6 | minor | §4.6 omits the plan's medium-confidence database-right caveat; §4.2 omits the pool-caption terms review. | applied |
| B12 | notes §1 (now the map checklist) | notes §1 | minor | Completeness rows cite forms that are not in the cited concepts (*định*, *nào*, *cấm*); P3 cites a grammar concept; G28 cites `long-noun-phrases`; S3 introduces contour-icon fading the map forbids. | applied |
| B13 | notes §1, §4.1; map §1 | notes §1, §4.1, map §1 | minor | V1 is tagged "[V computed: validator coverage OK]" but the validator does not check shared ids (the count 102/103 is right); §4.1 ranks unlabelled; "ten" pronunciation concepts. | applied |

**Reviewer B overall:** mechanics pass (validator OK, 216/216 blocks, no invented sentences,
licence and counts reproduce). Design does not yet pass: no feed route (B1), unmasterable
prerequisites (B2), the A1 order (B3, B4), typing (B5), spoken tone scoring (B6), C1/C2
grammar (B7), unmeasurable criteria (B8), vocabulary blocks (B9). Not PASS while B1–B4 and B10
are open.

---

## Disagreement log

Every point where the reviewers disagreed with the author or each other, every finding applied
only in part, and every item the interim review left open. Status is `resolved` or `owner`; no
row is `open`. Rows 1–9 are the interim log D1–D9 (the interim table is kept below as history);
rows 10–20 are the interim "Open" parts and the interim verdict's open items 1–10, now owner
rows, each also an item of the map's "Judgement calls to verify" (§6, items 14–24). Row 20 was
resolved by the post-migration check (reviewer C); row 21 is reviewer C's owner row (map item 25).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | `question-intonation` (D1: A3 vs the author; B13) | Particle-less and echo questions have raised register and final lengthening; add the id at A2 or reword | Confirmed the 102/103 count; did not contest the omission | The id was added at A2, recognition and feedback only | The old justification was too strong; adding it costs nothing for level-up (D8). The exact phonetic description is owner row 10 | resolved |
| 2 | Typing as a prerequisite (D2: B5 vs B2) | not raised | B5: make `typing-telex-and-vni` a prerequisite of `simple-online-posts`, `informal-messages`, `online-transactions`; B2: counted concepts must not depend on unreachable pronunciation mastery | Third route: a mark picker on every typed A1 item; no edge added; the typing concept has a reachable criterion | Satisfies both B5's aim and B2's constraint | resolved |
| 3 | Where *cũng* "me too" sits (D3: A5) | Re-level `cung-and-deu` to A1, or add *cũng* as a chunk | not raised | *cũng* is an A1 chunk in `con-as-for-topic-switch`; `cung-and-deu` keeps position and order work at A2 | A's second option; keeps the A2 load | resolved |
| 4 | Level of hedges (D4: A9 vs the author) | B1 by re-levelling, or A2 chunks | not raised | Re-levelled to B1 with a note; *mỗi* and *tất cả* as A2 chunks | Frequency-first rule; the KNL check is owner row 11 | resolved |
| 5 | Ranks vs counts (D5: A19, B13) | Computed counts from `vi_50k` | Computed ranks from NFC-merged `vi_full` | Both kept, labelled; ranks re-computed in the migration (2026-12-09) and matched | No conflict: both right for their files | resolved |
| 6 | Mastery criteria: bespoke or default (D6: B8) | not raised | Rewrite each criterion as observable evidence | Level defaults appended to 52 entries; hand-written for three | The defaults are countable; per-entry refinement is owner row 19 | resolved |
| 7 | Hanoi *hỏi* (D7: A13 vs the author) | Mainly low falling in Hanoi (KB) | not raised | Resolved for A, the scorer accepting both shapes | Wikipedia "Vietnamese phonology" (read 2026-12-09, secondary) gives Northern *hỏi* as mid falling(-rising), 313/323/31, consistent with A; Kirby 2011 itself is owner row 10 | resolved |
| 8 | Northern kinship (D8: A8 vs the author) | Northern *bác* for older siblings on either side; *cô*/*dì* younger sisters; *cậu* the mother's brother | not raised | Resolved for A; the resolver narrows Northern *cậu* to the mother's younger brother; marked (verify) | Both AI readers agree [I]; a kinship source read at the source is owner row 10 | resolved |
| 9 | FrequencyWords wording (D9: B10 vs the author) | not raised | A [V] tag must not stand on a wrong claim | Corrected with a dated note; the history kept in the note; re-read again in the migration | B is right | resolved |
| 10 | Linguistic fixes resting on [I] (interim open item 1; D1, D7, D8 open parts) | Raised the fixes (A1, A2, A3, A8, A13, A15, A16, A18) | not raised | Applied as [I]; owner to have them checked against a grammar, dictionary or phonetics source read at the source | No source was opened for them; AI agreement is not verification | owner |
| 11 | KNL descriptors (interim open item 2; D4) | Placement rests on memory | not raised | Every placement stays [I] *(judgement)* | Circular 17/2015 descriptors were not read by anyone | owner |
| 12 | Author's forms still to verify (interim open item 3) | not raised | not raised | Listed: *thứ nhất*/*thứ tư*, Southern birth-order names, *không phải* plus verb, *bao giờ*/*khi nào* position, number separators | Author's own [I] forms | owner |
| 13 | Tone in spoken answers (interim open item 4; B6) | not raised | No rule for tone errors in spoken answers | Tone-insensitive matching on counted concepts, tone feedback separate (notes preamble) | Keeps D8; needs the owner's confirmation | owner |
| 14 | Frequency sources and lawyer question (interim open item 5; B11) | not raised | Raised the caveats | Word-level ranks server-side; pool captions wait on the terms review; Leipzig not cleared; model-data licences unknown | Legal and terms questions are the owner's | owner |
| 15 | House style for tone-mark placement and *i*/*y* (interim open item 6) | not raised | not raised | Both accepted in grading; one style displayed, to be chosen | Map judgement call 3 | owner |
| 16 | Files outside this language's set (interim open item 7; A3, B10) | `docs/curriculum/README.md` says vi leaves out `question-intonation` | `docs/languages/vi.md` §2.1 row 3 says MIT | Not edited (out of scope for this session) | Their owners update them | owner |
| 17 | `typing-telex-and-vni` category (interim open item 8) | not raised | not raised | Filed as pronunciation (no level-up weight) | No category fits typing; owner may prefer another | owner |
| 18 | Tone scoring (interim open item 9; B6) | not raised | Raised the ASR auto-correction risk | Transcript-only today; pitch and voice-quality scoring to be validated | Needs learner audio | owner |
| 19 | Mastery defaults (interim open item 10; D6) | not raised | B8 | Defaults kept; per-entry refinement is content authoring | Scheduling is the owner's | owner |
| 20 | Migration additions not reviewed | not seen | not seen | Checked by reviewer C (post-migration check, below, 2026-12-09): `confusable-verbs`, the coverage block, the 136 Pitfalls written in the migration, the phonology tables and minimal pairs, the frequency file; 11 fixes applied, 1 new owner row (21) | The check this row asked for is done | resolved |
| 21 | *biết* vs *quen* for knowing a person (`confusable-verbs`, reviewer C finding C2) | not seen | not seen | Pitfalls now say *biết* is also used for knowing (of) a person and *quen* is the acquaintance sense, marked (verify) | Reviewer C's [I]; no dictionary was opened | owner |

### Interim disagreement log (history)

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | `question-intonation` (A3 vs the author; B13) | **Author/map:** leave the shared id out; questions are marked by particles and tones constrain pitch. **A:** particle-less and echo questions have raised register and final lengthening; add the id at A2 or reword. **B:** confirmed the 102/103 count and did not contest the omission. | **Resolved for A:** the id was added at A2, recognition and feedback only. The phonetic description rests on [I] (Đỗ, Trần and Boulakia 1998; Hạ 2012 not opened). **Open (now an owner row):** reading those studies would settle the exact description. |
| D2 | Typing as a prerequisite (B5 vs B2) | **B5:** make `typing-telex-and-vni` a prerequisite of `simple-online-posts`, `informal-messages` and `online-transactions`. **B2:** counted concepts must not depend on pronunciation concepts whose mastery may be unreachable. | **Resolved by a third route:** a mark picker on every typed A1 item, so no counted concept needs typing first; no edge added. `typing-telex-and-vni` now has a reachable criterion in case the owner wants the edge later. |
| D3 | Where *cũng* "me too" sits (A5) | **A:** re-level `cung-and-deu` to A1, or add *cũng* as a chunk. **Resolver:** chunk. | **Resolved (partly accepted):** *cũng* is an A1 chunk in `con-as-for-topic-switch`; `cung-and-deu` keeps the position and order work at A2. |
| D4 | Level of hedges (A9 vs the author) | **Author/map:** B2. **A:** B1 by re-levelling, or A2 chunks. | **Resolved:** re-levelled to B1 with a note; *mỗi* and *tất cả* as A2 chunks. **Open (now an owner row):** the KNL descriptors (unread) could move it again. |
| D5 | Ranks vs counts (A19, B13) | Both reviewers found the unlabelled ranks; A computed counts from `vi_50k`, B ranks from NFC-merged `vi_full`. | **No conflict:** both readings are right for their files; the notes now label ranks and quote the counts. The resolver re-computed the `vi_50k` figures today. |
| D6 | Mastery criteria (B8): bespoke or default | **B:** rewrite each criterion as observable evidence. **Resolver:** level defaults appended to 52 blocks, hand-written for three. | **Accepted with a method note:** the defaults are countable; per-block refinement is content authoring (open item 10). |
| D7 | Hanoi *hỏi* (A13 vs the author) | **Author/map:** dipping [I; KB]. **A:** mainly low falling in Hanoi (KB). | **Resolved for A,** with the scorer accepting both shapes. **Open (now an owner row):** reading Kirby 2011 itself would settle the wording. |
| D8 | Northern kinship (A8 vs the author) | **Author:** father's side *chú*, *bác*, *cô*; mother's side *cậu*, *dì*. **A:** Northern *bác* for older siblings on either side; *cô*/*dì* younger sisters; *cậu* the mother's brother. **Resolver:** agrees, and narrows Northern *cậu* to the mother's younger brother (older is *bác*). | **Resolved for A,** marked (verify) [I]. **Open (now an owner row):** a kinship reference or Northern teaching text read at the source would settle the *cậu* age detail. |
| D9 | FrequencyWords wording (B10 vs the author) | **Author:** keep the map's "MIT" wording as history; the notes are right. **B:** a [V] tag must not stand on a wrong claim. | **Resolved for B:** corrected with a dated note; the history is kept in the note. |

---

## Post-review changes (migration)

Substantive changes made in the STANDARD migration (9 December 2026, session 8 migration agent)
that neither reviewer saw:
1. **New concept `confusable-verbs`** (B1 vocabulary; prerequisites `common-verbs`,
   `modal-verbs`; can-dos `cando.b1.vocabulary`, `cando.b1.speaking`): *biết*/*quen*/*hiểu*,
   *mang*/*đem*/*đưa*/*lấy*, *nói*/*kể*/*bảo*, because the STANDARD domain `v-confusable-verbs`
   had no concept. Map counts 220 → 221 (B1 42 → 43; vocabulary 44 → 45; level-up 194 → 195);
   new notes entry; ranks computed today [V computed], meanings [I]. Log row 20.
2. **Coverage block** (`## Completeness checklist` in the map): every STANDARD §3.3 domain
   mapped or `n/a` (five `n/a` for an isolating language: irregular verbs, case, mood intro, mood
   full, sequence of tenses), two `late:` rows (`g-reflexive-middle`, `g-relative-basic`), and
   eight `specific` rows for the 22 concepts no domain covers. The interim completeness table
   moved into the map with it, verbatim.
3. **Notes reformatted** to the five STANDARD fields, content kept. Where a block had no error
   line, Pitfalls now carries the map §5 contrast notes for the id, or states that none was
   recorded and names the general trap [I]. Sources now carry the map row's source with
   evidence tags; untagged "CEFR", "Frequency list", "setting" were tagged [V-doc] or
   *(judgement)*.
4. **`docs/curriculum/phonology/vi.md`** (new file, from notes §3, map §4 and the pronunciation
   blocks): IPA consonant, vowel and tone tables and allophone notes from Wikipedia "Vietnamese
   phonology", read today [V, secondary]; minimal pairs quoted from it (*ba*, *bà*, *bá*, *bạ*,
   *bả*, *bã*; *da*, *gia*, *ra*; *đáp*, *mát*, *khác*; *đục*, *độc*, *đọc*); Common errors and
   Minimal pairs written for the concepts whose blocks had none [I]; speech-technology risks
   marked "not measured". The secondary source agrees with A13 (Hanoi *hỏi* falling).
5. **`docs/curriculum/frequency/vi.md`** (new file, from notes §4): the licence re-read today at
   `licence_url` with curl [V]; the CC BY-SA 4.0 legal code read; `vi_full.txt` re-downloaded and
   its figures recomputed and matched; version pin (commit and sha256); band edges proposed (the
   French edges) with `tokenizerId` `vi-pyvi-1` *(judgement)*.
6. **Map:** a dated migration note in the header; judgement calls 14–24 (the owner rows).
No id was renamed or deleted; no level or prerequisite of an existing concept changed.
`python3 docs/curriculum/validate.py docs/curriculum/vi.md` reports OK, and the acceptance suite
passes C1–C6 for vi.

---

## Resolution table (interim record)

The resolver's table from the interim review, kept verbatim. "Accepted" and "partly" here are
`applied` in the STANDARD tables above.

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

## Interim verdict (history)

The interim verdict, kept verbatim. Its open items are now owner rows 10–20 of the disagreement
log and items 14–24 of the map's "Judgement calls to verify".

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

---

## Post-migration check (reviewer C)

**Reviewer C:** workflow reviewC:vi, 9 December 2026 (session 8), an independent third AI checker
with the lens linguistic accuracy and evidence honesty, given only the material listed in
"Post-review changes (migration)" and log row 20, never the other reviewers' context. AI only;
no native speaker.

**What was checked.** The new concept `confusable-verbs` (map row, implementation row, notes
entry, level, prerequisites, coverage row); the coverage block (every domain row's language note);
all 136 Pitfalls fields written in the migration (blocks that had no "Typical errors" line in the
interim file at commit 652f980, found by script: 31 vocabulary boilerplates, 47 phrasing
boilerplates, 28 register boundaries, 30 contrast-note or pronunciation lines), with the
grammar, pronunciation and register ones read one by one; the phonology inventory tables, tone
table, allophone notes and every Minimal pairs field; the frequency gate block and figures.

**What was opened or computed today** [V, V computed, 2026-12-09]:
- Wikipedia "Vietnamese phonology" (wikitext via `action=raw`): the initial-consonant table
  (including the Southern rhotic spanning dental and retroflex), the vowel and final notes, the
  six-tone table (33; 21 or 31; 35; 3ˀ2ʔ or 3ˀ1ʔ; 313, 323 or 31; 3ˀ5 or 4ˀ5, with *ba*, *bà*,
  *bá*, *bạ*, *bả*, *bã*), the Southern tones (*hỏi*/*ngã* 214, *nặng* 12 or 212), the *da*,
  *gia*, *ra*; *chẻ*, *trẻ*; *xinh*, *sinh* comparison and the *đục*, *độc*, *đọc* and *đáp*,
  *mát*, *khác* examples. The phonology file matches the article on every point checked.
- FrequencyWords: README "License" section re-read with curl ("MIT License for code.<br>
  CC-by-sa-4.0 for content."), LICENSE (MIT, "Copyright (c) 2016 Hermit Dave"), HEAD
  `525f9b560de45753a5ea01069454e72e9aa541c6`, `vi_full.txt` 94,644 lines, sha256
  `b9063a8e…ebaf07`, 26,485,901 tokens, 3,726 non-NFC entries, 91,215 after NFC merging: all as
  in the gate block. The CC BY-SA 4.0 legal code URL answers HTTP 200. The primary did not change
  in the migration; `commercial_use: yes` and `share_alike: yes` are right for CC BY-SA 4.0.
- NFC-merged ranks recomputed: the ten `confusable-verbs` ranks (*biết* 28 … *quen* 706), *hòa*
  878 / *hoà* 2,407, and the register, variety and spelling-variant ranks in the frequency
  "Checks" section (*ạ* 2,965, *dạ* 1,105, *mày* 97, *tao* 117, *nhé* 183, *nha* 927, *bát*
  2,381, *chén* 1,977, *thìa* 5,256, *muỗng* 4,803, *nghìn* 1,803, *ngàn* 1,051, *ốm* 1,679,
  *bệnh* 343, *thủy* 923, *thuỷ* 2,290, *khỏe* 635, *khoẻ* 1,735, *kỹ* 899, *kĩ* 1,502, *lý* 221,
  *lí* 887): all match.
- `ios/Okiri/Models/TargetLanguageConfig.swift` line 250: the French band edges 500 / 1,000 /
  2,000 / 3,000 / 5,000 / 8,000 / 12,000, as the frequency file says [V-doc].

No Vietnamese grammar or dictionary was opened; linguistic judgements below are [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | phonology/vi.md | `final-consonants`, Minimal pairs | minor | *đáp*, *mát*, *khác* were given as minimal pairs; they differ in onset and vowel too, so they are not a minimal set (the source uses them only to illustrate unreleased finals) | applied: relabelled as illustrations; finals contrasted by label |
| C2 | notes/vi.md | `confusable-verbs`, Pitfalls | minor | "es, pt-BR, fr split *biết*/*quen* like saber/conocer, which helps for people" overstates the match: *biết* is also used for knowing (of) a person, *quen* is the acquaintance sense | applied: softened, marked (verify); owner row 21 for a dictionary check |
| C3 | notes/vi.md | `summarising-a-short-text`, `relaying-detailed-arguments`, `structuring-an-argument`, `argument-connectors`, `written-cohesion`, `genre-conventions`, `explaining-how-a-text-works`, `synthesis-of-sources`, `literary-and-journalistic-register`, Pitfalls | minor | The migration boilerplate named "the wrong pronoun pair or register for the listener" as the typical failure for written-text concepts with no listener: an unsupported claim | applied: the tail now names the spoken-versus-written trap the author recorded for `formal-clause-linking`, [I] |
| C4 | notes/vi.md | `verb-noun-collocations`, `idioms`, Pitfalls | minor | Same pronoun-pair boilerplate on lexical concepts, where it does not apply | applied: says no specific failure was recorded and names the expected trap as not checked [I] |
| C5 | notes/vi.md | `northern-southern-vocabulary`, Pitfalls | minor | Same boilerplate on a variety-vocabulary concept | applied: the trap is treating the other region's word as wrong (map header rule) |
| C6 | notes/vi.md | `common-verbs`, `common-adjectives`, `four-syllable-idioms`, `proverbs-and-references`, `synonym-precision`, `connotation-and-nuance`, Pitfalls | minor | The vocabulary boilerplate "nouns are learnt with their classifier" on fields that are verbs, adjectives or multi-word expressions | applied: clause removed there; kept on the noun fields |
| C7 | notes/vi.md, vi.md | `false-friends` Pitfalls and map §5 (es) | minor | "French loans (*ga*, *cà phê*) are recognisable through Spanish cognates": *ga* (French gare) has no Spanish cognate | applied in both files (a note may correct the map, STANDARD §2.2): *cà phê*/café yes, *ga* no [I] |
| C8 | notes/vi.md, phonology/vi.md | `regional-accents`, Pitfalls / Common errors | minor | Tagged [V, secondary] for "the *n*/*l* merger in parts of the Red River Delta", but the article says "many regions of Northern Vietnam" | applied: wording matches the source |
| C9 | vi.md | coverage block, `g-personal-reference` | minor | "clusive *chúng tôi*/*chúng ta*" (typo) | applied: exclusive *chúng tôi*, inclusive *chúng ta* |
| C10 | vi.md | coverage block, `g-passive` | minor | "*được* and *bị* (adversative/beneficial)" pairs the labels in the wrong order | applied: *bị* adversative, *được* beneficial |
| C11 | reviews/vi.md, vi.md | log row 20, judgement call 24 | minor | The check they asked for is now done | applied: row 20 resolved; item 24 marked done; item 25 added for row 21 |

**Confirmed without change:** `confusable-verbs` is right for Vietnamese as labelled (*mang*,
*đem*, *đưa*, *lấy*; *nói*, *kể*, *bảo*), its B1 placement as contrast work on A1 verbs and its
prerequisites `common-verbs`, `modal-verbs` are sensible, and its notes entry is complete; the
coverage block's other notes; the consonant, vowel and tone tables; the minimal pairs *ba* …
*bã*, *bả*/*bã*, *da*/*gia*/*ra*, *xinh*/*sinh*, *chẻ*/*trẻ* (Hanoi homophones), *đục*/*độc*/
*đọc*, *da*/*đa*, *can*/*căn*/*cân* (real words, one contrast each) [I for the last two]; the
register-boundary and pronunciation Pitfalls. No id was renamed or deleted, no level or
prerequisite changed, no example sentence was added. Gate counts are unchanged (the suite does
not count reviewer C); `open` stays 0.

---

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09. No example sentence was added; Vietnamese forms are unchanged.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | FrequencyWords README (licence) | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code. CC-by-sa-4.0 for content."; 2018 lists from OPUS OpenSubtitles2018 (`licence_checked` stays, matches) | 0 | 0 |
| 2 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | grant has no non-commercial limit; adapted material under same licence (matches "commercial_use: yes", "share_alike: yes") | 0 | 0 |
| 3 | wordfreq README | https://github.com/rspeer/wordfreq | fetched 2026-12-09 | Vietnamese from Wikipedia, subtitles, web; data redistributable under CC BY-SA 4.0 (README does not say which terms apply to Vietnamese; the OpenSubtitles attribution terms also appear); "unlikely to be updated again"; tokeniser is the default Unicode UAX #29 rules with no Vietnamese exception | 1 | 0 |
| 4 | OPUS OpenSubtitles page | https://opus.nlpl.eu/legacy/OpenSubtitles.php | fetched 2026-12-09 (first 100,000 of about 774,000 characters read; no licence statement in that part) | link to opensubtitles.org and citation of Lison and Tiedemann 2016 requested | 0 | 0 |
| 5 | VnCoreNLP LICENSE.md | https://raw.githubusercontent.com/vncorenlp/VnCoreNLP/master/LICENSE.md | fetched 2026-12-09 | GNU GPL, "either version 3 of the License, or (at your option) any later version" (existing [V] holds); the repository landing page does not itself name the licence | 0 | 0 |
| 6 | UD Vietnamese-VTB README | https://github.com/UniversalDependencies/UD_Vietnamese-VTB | fetched 2026-12-09 (README via raw.githubusercontent.com) | "License: CC BY-SA 4.0" (existing [V] holds) | 0 | 0 |
| 7 | Wikipedia "Vietnamese phonology" | https://en.wikipedia.org/wiki/Vietnamese_phonology | fetched 2026-12-09 | Kirby 2011 citation (41(3): 381–392, doi:10.1017/S0025100311000181) and "Kirby (2011:384)" for the vowel charts; ă and â shorter, closed syllables only; six-tone table; Hanoi *hỏi* mid falling (31) per Nguyễn and Edmondson 1998 (the existing [V, secondary] tags hold) | 2 (the *ă*/*â* length claim; with row 8 the Kirby citation) | 0 |
| 8 | Kirby 2011, JIPA 41(3), Cambridge landing page | https://www.cambridge.org/core/product/identifier/S0025100311000181/type/journal_article | fetched 2026-12-09 (abstract, authors, references only; full text is a PDF not read) | bibliographic details of the citation only | 1 (map line 138) + 1 (map Sources) | 0 |
| 9 | Kirby 2011, author PDF | http://www.lel.ed.ac.uk/~jkirby/docs/kirby2011vietnamese.pdf | unreachable: served a "Please wait while your request is being verified" bot check, no PDF | none | 0 | 0 |
| 10 | Circular 17/2015/TT-BGDĐT (KNL), thuvienphapluat.vn | https://thuvienphapluat.vn/van-ban/Giao-duc/Thong-tu-17-2015-TT-BGDDT-Khung-nang-luc-tieng-Viet-dung-cho-nguoi-nuoc-ngoai-282461.aspx | unreachable: HTTP 403 (bot challenge) | none; every level placement stays [I] | 0 | 0 |
| 11 | Circular 17/2015/TT-BGDĐT, moet.gov.vn PDF | https://moet.gov.vn/content/vanbanphapluat/Lists/Vn%20bn%20Php%20lut/Attachments/1264/17_2015_TT_BGDDT.pdf | unreachable: HTTP 503 | none | 0 | 0 |

Rows 7 and 8 together account for 4 upgrades: the *ă*/*â* length claim (`phonology/vi.md`), the wordfreq tokenisation claim (`frequency/vi.md`, row 3), and the Kirby citation in the map's source list and its Sources section. The Kirby vowel, tone and consonant claims themselves stay secondary ([V, secondary] via Wikipedia) because Kirby's text was not read; open owner row 11 (KNL descriptors) and the Hanoi *hỏi* item in D7 remain open for the same reason.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|

No claim was contradicted by a fetched source.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 4 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (4 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-vi-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `vi.md:138` | [V JIPA 41(3) 381–392, doi 10.1017/S0025100311000181, cambri… | hold | Cambridge landing page: JIPA Volume 41 Issue 3 |
| 1 | `vi.md:843` | [V cambridge.org landing page, https://www.cambridge.org/cor… | hold | as [0] |
| 2 | `phonology/vi.md:65` | [V Wikipedia "Vietnamese phonology", en.wikipedia.org, read … | hold | Vietnamese phonology raw: short vowels only occur in closed syllables |
| 3 | `frequency/vi.md:41` | [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12… | hold | wordfreq README: vi 3 sources; Vietnamese not among the tokenisation exceptions |
