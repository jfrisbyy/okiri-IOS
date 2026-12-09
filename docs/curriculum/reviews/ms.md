# Malay (ms): reviews and disagreement log

```gate
language: ms
reviewer_a: workflow reviewA:ms 2026-12-09 (session 8, linguistic accuracy)
reviewer_b: workflow reviewB:ms 2026-12-09 (session 8, learning design and evidence)
independent: yes
findings_a: 18
findings_b: 13
applied: 26
rejected: 0
owner: 5
blockers: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 3
evidence_tags_upgraded: 10
evidence_claims_corrected: 2
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/ms.md`
(the map) and `docs/curriculum/notes/ms.md` (the teaching notes, which then also held the
pronunciation notes and the frequency plan), as the author left them: 218 concepts, 218 notes
blocks, `validate.py` OK. Reviewed in the interim format (`docs/curriculum/notes/README.md` §4);
**migrated to `docs/languages/STANDARD.md` §2.6** on 9 December 2026 (this file). The migration
kept every finding; outcomes now use the STANDARD values (`applied`, `rejected (see log)`,
`owner`): the 26 findings the resolver accepted are `applied`, and the 5 it accepted only in part
(A5, A15, B4, B6, B7) are `owner`, because what remains needs an owner decision or a document
outside these files; each has a log row. No finding was rejected. No finding was a blocker, and
the interim verdict was PASS WITH OPEN ITEMS, so no blocker had to be fixed in the migration.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Malay that nobody opened at a source today stay [I];
the open items in the interim verdict (end of this file) and the owner rows of the disagreement
log say which ones matter.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic
accuracy. Reviewer B checked learning design, evidence and the frequency-source licence (B
re-fetched the FrequencyWords README and LICENSE, wordfreq's README and the Malay list today and
reproduced every figure). The resolver weighed each finding on its merits and:
- downloaded `content/2018/ms/ms_full.txt` from
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ms/ms_full.txt
  (106,821 lines) and computed ranks [V computed]: *nak* 35, *hendak* 1,051, *mahu* 63; *je* 908,
  *sahaja* 295, *saja* 58; *dah* 42, *sudah* 45; *korang* 1,129, *diorang* 3,662, *kitorang*
  8,183; *beliau* 276; *baginda* 5,184;
- read `docs/vocabulary-frequency-plan.md` §1.2 for the database-right wording and
  `docs/languages/ms.md` §2.1 for the source order [V-doc];
- re-ran `python3 docs/curriculum/validate.py docs/curriculum/ms.md` after every map edit (OK) and
  re-checked by script that the 218 notes blocks match the 218 map ids one to one.
Malay facts in the reviewers' findings (h, *sangat*, pronouns, *setengah*, decimal point, meN-
exceptions and so on) were not checked at a source today: they are accepted as [I] because they
agree with the resolver's own knowledge, and stay [I] in the files.

**Result after resolution:** the map still has **218** concepts (A1 57, A2 48, B1 42, B2 31,
C1 24, C2 16; 195 counted for level-up). No id was added, renamed, deleted or re-levelled. 28
descriptions were re-worded (7 of them now end "recognition only"), 3 concepts gained
prerequisites and 4 can-do citations were added. The notes have 218 blocks, one per id, in map
order; no block has fewer than 3 lines. `validate.py` reports OK.

---

## Reviewer A (linguistic accuracy)

Reviewer A worked from [I] knowledge of Tatabahasa Dewan, Asmah Haji Omar and Malaysian usage,
and opened no outside source. (In the migration, Wikipedia "Malay phonology", read 2026-12-09
[V, secondary], was found to agree with A1: *h* is clear between like vowels and light or silent
elsewhere for some speakers; see `phonology/ms.md`.)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `h-sound`, `vowel-sequences` | major | The h rule is backwards: h between **like** vowels is stable (the *mahal*, *bahasa* type); the h that drops in speech is between **unlike** vowels (the *tahu* → *tau* type) and word-initially (the *hitam*/*itam* type). | applied |
| A2 | map, notes | `adjective-predicates` | major | *sangat* after the adjective is listed as an error; it is standard and commoner in speech. | applied |
| A3 | map, notes | `personal-pronouns`, `kami-vs-kita`, `informal-messages` | major | Colloquial plural pronouns *korang*, *kitorang*/*kitaorang*, *diorang*/*dorang* are missing; in speech *kitorang* carries exclusive "we". | applied |
| A4 | map, notes | `personal-pronouns`, `honorifics-in-the-news`, `royal-language` | major | *beliau* (respectful third person) and *baginda* (rulers) are absent; B1 news listening has a gap. | applied |
| A5 | map | `di-passive`, `object-focus`, `verb-chains`, `formal-copulas` | major | Placement rests on memory; BIPA (Permendikbud 27/2017, BIPA 1–7) and the *Bahasa Melayu Komunikasi* syllabi should be named as cross-checks. | owner (log 5) |
| A6 | notes, map | `kami-vs-kita` | minor | "Every launch native language lacks the distinction": Mandarin has 咱们 vs 我们. | applied |
| A7 | map, notes | `numbers-time`, `greetings-politeness`, `malaysia-indonesia-differences` | minor | Missing Malaysia–Indonesia traps: clock *setengah* order; *selamat siang* is Indonesian. | applied |
| A8 | map, notes | `large-numbers-and-figures` | minor | Decimal separator left as "verify" (Malaysia: point; Indonesia: comma); approximatives *puluhan*, *ratusan*, *ribuan*, *jutaan* missing. | applied |
| A9 | map, notes | `personal-pronouns` | minor | *ia* glossed "non-human" is too narrow. | applied |
| A10 | map, notes | `personal-pronouns`, `ellipsis-in-speech` | minor | Pro-drop is only at C1; subject omission must be recognised from A1. | applied |
| A11 | map, notes | `ke-an-nouns`, `malaysia-indonesia-differences` | minor | "Excessive" *ke-...-an* (too big) is Indonesian colloquial, not Malaysian. | applied |
| A12 | map, notes | `object-focus`, `di-passive` | minor | Object focus: aspect/modal word goes before the pronoun agent; *di-*...*-nya* and *dia* + bare verb missing from the passive notes. | applied |
| A13 | map, notes | `final-k-glottal-stop` | minor | Glottal k applies syllable-finally inside words too (the *rakyat* type). | applied |
| A14 | map, notes | `men-prefix` | minor | meN- rule has no exceptions: cluster and loan roots keep the consonant (the *memproses* type); irregulars (the *mempunyai* type). | applied |
| A15 | map, notes | `kena-passive`, `modal-words-nak-boleh-kena` | minor | Adversative *kena* is met at A2; B1 is late, and the modal/adversative confusion arises at A1–A2. | owner (log 4) |
| A16 | map, notes | `connected-speech-reductions`, `place-and-manner-demonstratives`, `spoken-and-written-pairs` | minor | *camtu* and *je* are A1 in one concept and new at B1 in `connected-speech-reductions`. | applied |
| A17 | map, notes | `ada-existential`, `reciprocal-and-rhyming-doubles`, `modal-words-nak-boleh-kena`, `address-terms` | minor | Missing: colloquial *ada* + verb; *ber-...-an* reciprocal; *si*/*Sang*; *tak payah*. | applied |
| A18 | notes (now frequency), map | `spoken-and-written-pairs` | minor | §4.1 compares *nak* with *mahu* (not its written pair *hendak*); map says A1 pronunciation has "eight" concepts, it has ten. | applied |

**A's overall view:** four errors that would teach something false (A1–A4); the variety choice,
vowels, meN-/peN- shapes, voice system, *yang*, *-nya*, classifiers, clitics and royal
vocabulary otherwise correct; no tone or length errors; no invented sentences found.

---

## Reviewer B (pedagogy and completeness)

Reviewer B checked learning design, evidence and the frequency-source licence (B re-fetched the
FrequencyWords README and LICENSE, wordfreq's README and the Malay list and reproduced every
figure).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes | G3 pro-drop; `personal-pronouns`, `ellipsis-in-speech` | major | Pro-drop (G3) is taught only at C1 (`ellipsis-in-speech`); the G3 row hides the gap. | applied |
| B2 | map, notes | recognition-only flags (9 concepts) | major | Recognition-only status is not machine-readable for about 9 concepts (description does not end "recognition only"), so `productive` and `MasteryRule` would demand production the notes never collect. | applied |
| B3 | map | `cando.c1.grammar` | major | `cando.c1.grammar` (productive accuracy) is served only by the recognition-only `classical-sentence-markers`. | applied |
| B4 | notes | mastery evidence, feed path | major | Mastery evidence covers the lesson path only; no grammar block says what feed-path evidence (taps, clip items) earns. | owner (log 6) |
| B5 | notes, map | 30 B2–C2 phrasing and register blocks | major | 30 B2–C2 phrasing and register blocks have 2 lines and uncheckable mastery; `cando.b2.online` and `cando.c2.speaking` each rest on one of them. | applied |
| B6 | map, notes, brief | human-review promises (map §5, §6; notes; brief §2.2) | major | The map still promises or requires native or human review (§5 en, §6.1, §6.7, §6.10; notes `festivals-and-religion-vocab`; brief §2.2 step 2). | owner (log 7) |
| B7 | notes, map, brief | frequency source and licence (notes §4, now `frequency/ms.md`) | minor | Licence re-checked at source and correct; figures reproduce. Gaps: (a) database-right caveat missing; (b) "only list confirmed" ignores wordfreq; (c) subtitle list as primary contradicts brief §2.1 and map §3. | owner (log 7) |
| B8 | notes | `spoken-and-written-pairs` | minor | `spoken-and-written-pairs` mastery requires producing the spoken form, against the map's "never mark either wrong". | applied |
| B9 | notes | `spoken-and-written-pairs`, frequency ranks | minor | *je* compared with *saja* (58) instead of *sahaja* (295); *dah*/*sudah* near-equal not mentioned. | applied |
| B10 | map | `location-nouns`, `hopes-plans-ambitions`, `written-cohesion` | minor | G15 motion verbs, G23 *semoga*, G28 *tersebut*/*berkenaan* appear only in notes, not in the map descriptions the app loads. | applied |
| B11 | map | `directions-vocab`, `comparatives`, `describing-people` | minor | Prerequisite gaps: `directions-vocab` lacks `location-nouns` and `place-and-manner-demonstratives`; `comparatives` teaches *ter-* without `ter-prefix`; `describing-people` gated only by `comparatives`. | applied |
| B12 | notes | mastery criteria | minor | Most mastery criteria have no item count, threshold or spacing. | applied |
| B13 | notes, map | V1 row, counts, id.md paragraph | minor | V1 row cites the validator for shared-id use (it does not check that); stale "eight"; the "no Indonesian map" paragraph only partly flagged as history. | applied |

**B's overall view:** structure sound, validator OK, 218/218 blocks, all 60 can-dos served, all
103 shared ids used, every [V] tag honest, licence correct at the source, no invented Malay
sentences. Weaknesses are in learning design (B1–B6). B's verdict: PASS WITH OPEN ITEMS once
B1–B6 are resolved; no blocker.

---

## Disagreement log

Every point where the reviewers disagreed or a finding was only partly applied. Status is
`resolved` or `owner`; every `owner` row is also in the map's "Judgement calls to verify"
(§6, items 11–16).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Pro-drop remedy (A10, B1) | A note in an A1 block | A new A1 concept (`dropped-subjects-and-objects`) or a re-description of `personal-pronouns` | `personal-pronouns` re-described (map and notes): subject drop recognised from A1, production accepted; `ellipsis-in-speech` narrowed to multi-element C1 ellipsis; no new id | Satisfies A's fix and B's stated alternative without changing counts. A separate mastery item for subject drop would need a new concept; nobody asked for it beyond B's first option | resolved |
| 2 | `honorifics-in-the-news`: recognition or production (A4, B2) | *beliau* produced in formal tasks from B1 | Description should end "recognition only" | Titles recognised; *beliau* produced in formal reports, with a productive mastery criterion | B's own alternative was "give each one an explicit productive criterion"; *beliau* is central to news reference | resolved |
| 3 | `verbs-as-whole-words` (B2) | not raised | Recognition-only in practice | Kept productive with an explicit criterion (either form produced) | An A1 grammar concept used in every utterance; recognition-only would leave A1 verbs without production evidence | resolved |
| 4 | `kena-passive` level (A15) | Re-level to A2, or keep B1 and flag recognition at A1 | not raised | Second fix applied (recognition flagged at A1 in `modal-words-nak-boleh-kena`); re-level not done | For re-level: bare verb, heard at A2. Against: its productive task disambiguates it from `di-passive` and feeds `complaints-and-problems` and `choosing-the-voice`. A course-order question for the owner (map §6, item 11) | owner |
| 5 | Placement anchors (A5) | Name BIPA and *Bahasa Melayu Komunikasi* and check placements against them | not raised | Named in the map with the BIPA→CEFR mapping marked *(judgement)*; the check itself not run | Neither document was opened; an [I] check would add nothing. Reading the Permendikbud 27/2017 annex and one BMK syllabus settles `verb-chains`, `di-passive`, `object-focus`, `kena-passive`, `formal-copulas` (map §6, item 12) | owner |
| 6 | Feed evidence granularity (B4) | not raised | A "Feed evidence:" clause in every block | One default feed-path rule in the notes introduction | ~195 near-identical lines would drift; the rule is mechanical. The `MasteryRule` owner decides whether per-concept feed items are needed in data (map §6, item 13) | owner |
| 7 | Readiness brief reconciliation (B6, B7c) | not raised | Edit `docs/languages/ms.md` §2.1 and §2.2 | Map and notes fixed; the brief not edited | The brief is outside this session's files; its owner adds the interim-primary note and replaces the native-review step (map §6, item 14) | owner |
| 8 | Overlaps (A18 with B13; A16 with the A1 spoken-pairs policy) | "eight" vs ten; *camtu*/*je* taught twice | "eight" vs ten | Both fixed once | Same fix; no contradiction between A's linguistic and B's design findings elsewhere | resolved |
| 9 | FE-21 exemption for recognition-only grammar ids (from B2) | not raised | Recognition-only flags must be machine-readable | Flags applied; `pronoun-clitics-ku-mu`, `classical-sentence-markers`, `classical-malay-reading` need the owner's FE-21 exemption to count for level-up | The exemption is an owner decision by definition (STANDARD §2.1) (map §6, item 15) | owner |
| 10 | `confusable-verb-pairs` (added in the migration) | not seen | not seen | Added at A2 to cover the STANDARD domain `v-confusable-verbs`; checked by reviewer C after the migration (C1, C2 below): level, prerequisites and pairs kept, colloquial *pinjam* for lend accepted in speech | The later review pass this row asked for has been done; nothing left for the owner (map §6, item 16, struck) | resolved |
| 11 | `even-stress` word-stress target (evidence pass) | not raised | not raised | Target corrected from "usually penultimate unless the penult has schwa" to "no reliable word stress; English listeners perceive penultimate unless the penult has schwa" (map, notes, phonology) | Wikipedia "Malay phonology", "Stress", read 2026-12-09: accounts conflict and instrumental work finds no phonemic or predictable stress; reviewer C's check ("no stress" matches) agrees | resolved |

---

## Post-review changes (migration)

Substantive changes made in the STANDARD migration (9 December 2026, session 8 migration agent)
that neither reviewer saw:
1. **New concept `confusable-verb-pairs`** (A2 vocabulary, prerequisites `common-verbs`,
   `suffix-kan`; can-dos `cando.a2.vocabulary`, `cando.a2.speaking`), because the STANDARD domain
   `v-confusable-verbs` had no concept. Map counts 218 → 219 (A2 48 → 49; vocabulary 43 → 44;
   level-up 195 → 196). Notes entry new; its ranks computed today [V computed]. Log row 10.
2. **Coverage block** (`## Completeness checklist` in the map): every STANDARD §3.3 domain mapped
   or `n/a` with a reason (`g-case-system`, `g-mood-intro`, `g-mood-full`,
   `g-sequence-of-tenses` are `n/a`); 17 concepts listed as `specific`. The interim checklist
   table moved from the notes into the map unchanged.
3. **Notes restructured** to the five STANDARD fields. New text the reviewers did not see: a
   **Sources** field for every concept (from the map's Source column); **Pitfalls** written for
   14 pronunciation concepts that had no "Typical errors" and for 10 phrasing and register
   concepts whose register boundary named no learner error.
4. **Phonology file** (`phonology/ms.md`) new: IPA consonant and vowel tables, sound–spelling,
   prosody, connected-speech and varieties facts tagged to Wikipedia "Malay phonology" (read
   today, [V, secondary]), minimal pairs or "none" with a reason for 17 concepts that had none,
   and speech-technology risks marked "not measured".
5. **Frequency file** (`frequency/ms.md`): licence re-read today at the source [V]; the list
   re-downloaded and every figure recomputed and matched; version pinned by sha256; band edges,
   the vocabulary-concept-to-band mapping and a credits line added *(judgement)*. Primary
   unchanged (CC BY-SA 4.0 clears the STANDARD rule).
6. **Map "Judgement calls to verify"** gained items 11–16 (the `owner` rows of the log).

---

## Resolution table (interim record)

Kept as written by the resolver. Section numbers such as notes §2, §4.1 or §4.6 refer to the
pre-migration notes file (git history): notes §1 is now the map's completeness checklist, §3 is
`phonology/ms.md`, §4 is `frequency/ms.md` and §5 is the notes' "Open questions" section.

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map row and implementation line of `h-sound` re-described; `vowel-sequences` linked to it; notes blocks for both rewritten (minimal-pair family "h between like vowels vs glottal break"); notes §3 "Connected speech" and map §4 "Stops and h" corrected. | Matches standard Malay phonology as the resolver knows it [I]: h keeps like vowels apart, so it cannot be the one that drops. The old text would teach learners to keep the h natives drop. |
| A2 | accepted | `adjective-predicates` notes: *sangat* before or after (after commoner in speech); error replaced by stacking with *paling*/*ter-* and *sangat* with action verbs; mastery accepts both orders. | The old error line would mark a frequent native order wrong, breaking map policy 3. |
| A3 | accepted (first option) | `personal-pronouns` description and notes: *korang*, *kitorang*, *diorang* recognised A1, production accepted A2; `kami-vs-kita` re-described (*kitorang* as spoken exclusive); `informal-messages` adds *korg*, *diorg*; notes §4.5 pins them at A1. Ranks recorded: *korang* 1,129, *diorang* 3,662, *kitorang* 8,183 [V computed]. | High-frequency in speech [I] and under-counted by subtitles, so they must be pinned. Re-describing kept the concept count stable. |
| A4 | accepted | *beliau* added to `personal-pronouns` (recognition A2) and `honorifics-in-the-news` (produced in formal reports, rule "not for oneself or the listener"); *baginda* added to `royal-language`; both pinned in §4.5 (*beliau* 276, *baginda* 5,184 [V computed]). | *beliau* is central to news reference; without it B1 news listening has a gap. |
| A5 | partly | Map "Reference descriptions", §6.3 and §7 now name BIPA (Permendikbud 27/2017, BIPA 1–7, mapping to CEFR marked *(judgement)*) and the *Bahasa Melayu Komunikasi* syllabi as placement cross-checks, tagged [I, not read]. Notes §5.6 lists the placements to check. | Naming the anchors is right. Running the check needs the documents, which nobody opened today, so the placements stay judgement and the check stays open (§5). |
| A6 | accepted | `kami-vs-kita` notes Typical errors corrected; zh-Hans contrast note added to map §5. | 咱们/我们 is a real inclusive/exclusive contrast in northern Mandarin [I]. |
| A7 | accepted | `numbers-time` (map and notes) states the Malaysian *setengah* order and the Indonesian contrast; `greetings-politeness` lists *selamat pagi*, *tengah hari*, *petang*, *malam* and flags *selamat siang*; both added to `malaysia-indonesia-differences` notes. | Classic misreading traps between the two standards [I]. |
| A8 | accepted | `large-numbers-and-figures` (map and notes): decimal point and thousands comma stated, Indonesian reversal for recognition, *puluhan*/*ratusan*/*ribuan*/*jutaan* added; notes §5.5 turns the separator into a confirmation check. | Malaysian prices are written with a point (RM-and-sen) [I]; leaving it open hid the very risk the block names. |
| A9 | accepted | *ia* gloss widened in the `personal-pronouns` notes. | Over-restrictive gloss would mislead in B2 reading. |
| A10 | accepted (with B1) | See B1. | Same gap, same fix. |
| A11 | accepted | `ke-an-nouns` notes: "excessive" use removed from meaning; listed as an Indonesian colloquial reading under Typical errors and in `malaysia-indonesia-differences`. | Teaching it would produce Indonesianisms in Malay production. |
| A12 | accepted | `object-focus` Form: aspect/modal word, then pronoun, then bare verb; `di-passive` Form: *di-*...*-nya* and *dia* + bare verb. | Standard rules the mastery tests depend on [I] (TD). |
| A13 | accepted | `final-k-glottal-stop` re-described in map (row, implementation, §4) and notes, with the medial case and the apostrophe spelling. | Learners would otherwise release medial k. |
| A14 | accepted | `men-prefix` description and notes: cluster and loan exceptions, irregulars learnt whole; grader takes the correct form from the analyser lexicon. | The old rule would mark correct forms wrong. |
| A15 | partly | Kept at B1. `modal-words-nak-boleh-kena` (map and notes) now flags adversative *kena* for recognition at A1, with one disambiguation item. Re-levelling logged as open (notes §5.12). | A's second option fixes the confusion where it first arises without moving a B1 concept whose production depends on `di-passive`; whether to move it is a placement question for the same course-order check as A5. |
| A16 | accepted | `connected-speech-reductions` re-described: *camni*, *camtu*, *je* are A1 prerequisites; B1 covers *takpe*, *pastu*, *pe*, *mende*. | Removes double teaching. |
| A17 | accepted | (a) colloquial *ada* + verb in `ada-existential` notes (recognition); (b) *ber-...-an* in `reciprocal-and-rhyming-doubles` (map and notes); (c) *si* and *Sang* in `address-terms` (map and notes, recognition); (d) *tak payah* in `modal-words-nak-boleh-kena` (map and notes) and pinned at A1. | Frequent items with no home; no new ids needed. |
| A18 | accepted | §4.1 now compares *nak* (35) with *hendak* (1,051) and treats *mahu* (63) separately [V computed]; map "eight" → "ten". | The old comparison did not show written bias; the new figures show *nak* is not under-counted. |
| B1 | accepted (B's alternative) | `personal-pronouns` description and notes now cover subject drop (recognition A1, production accepted); `ellipsis-in-speech` re-described for multi-element C1 ellipsis; G3 row updated. No new id. | Both reviewers found the gap. Re-describing gives an A1 home without adding a concept and re-running counts; B offered this as an alternative. |
| B2 | accepted | Descriptions of `royal-language`, `jawi-script-recognition`, `dialect-phonology-recognition`, `regional-accents`, `connected-speech-reductions`, `strong-language-awareness`, `classical-malay-reading` now end "recognition only". `verbs-as-whole-words` and `honorifics-in-the-news` given explicit productive criteria instead. Notes §1 has a "Recognition-only ids" list flagging the three grammar ids for the FE-21 exemption. | Makes `productive` derivable by the `ln.md` §12 convention. The two productive ones do have production the learner can give (either verb form; *beliau* after A4). |
| B3 | accepted | `cando.c1.grammar` now also cited by `legal-and-official-formulas` and `ellipsis-in-speech`, each with a productive accuracy criterion in its notes block. | The can-do is now backed by production. |
| B4 | partly | Notes §2 intro now has a feed-path/lesson-path rule: feed evidence earns recognition credit for every concept; recognition-only concepts can be mastered from the feed; productive concepts need one lesson-path production item; the clip-side item is a tap or comprehension item on the block's own listed forms. Per-block "Feed evidence:" clauses were **not** added to all ~195 blocks. | One machine-applicable rule covers every block without 195 near-identical lines; blocks state an override only where they differ. Whether the app needs per-concept feed items is an owner question (§5). |
| B5 | accepted | All 30 blocks rewritten to Situation, Frame (labels), Register boundary, Mastery with task, minimum length or turns, AI-judge dimensions and threshold. `cando.b2.online` gains `polite-disagreement`; `cando.c2.speaking` gains `self-repair-and-restructuring` (map descriptions adjusted). | Mastery is now checkable and both can-dos have two servers. |
| B6 | partly | Map §5 en, §6.1, §6.7, §6.10 and the notes `festivals-and-religion-vocab` and false-friends lines rewritten as AI-reviewer checks plus logged open items; map header revision note added. The brief (`docs/languages/ms.md` §2.2 step 2) is outside this session's files and was not edited; logged as notes §5.11. | AI-only rule. The brief needs its owner. |
| B7 | partly | (a) Database-right caveat (high for copyright, medium for the database right if per-clip payloads carry ranks) added to §4.6 with "band labels, not ranks" until answered; (b) §4.1 now says "only lemma-scale list" and notes wordfreq; (c) FrequencyWords labelled the **interim** primary source in notes §4.1 and map §3 "Interim". The brief §2.1 was not edited (out of scope; notes §5.11). | (a)–(c) are right; only the brief part is left to its owner. |
| B8 | accepted | `spoken-and-written-pairs` mastery: recognise both, produce either; spoken preference is feedback only. | Consistent with map policy 3. |
| B9 | accepted | Ranks in `spoken-and-written-pairs` and §4.1 now set *je* (908) against *sahaja* (295) and cite *dah* 42 / *sudah* 45 [V computed]. | Correct pairs; resolver recomputed the same numbers as B. |
| B10 | accepted | `location-nouns` (motion verbs), `hopes-plans-ambitions` (*semoga*, *moga-moga*), `written-cohesion` (*tersebut*, *berkenaan*, *hal ini*, topic *-nya*) re-described in map table and implementation list; §1 rows say so. | The app loads the map, not the notes. |
| B11 | accepted | Prerequisites added: `directions-vocab` +`location-nouns`, `place-and-manner-demonstratives` (A1); `comparatives` +`ter-prefix` (A2, no cycle); `describing-people` +`adjective-predicates`, `common-adjectives`. `comparatives` now says `se-prefix-uses` extends *se-*. Validator OK. | Each mastery task used something its prerequisites did not guarantee. |
| B12 | accepted | Default mastery rule in the §2 intro: ≥80% over ≥10 items across ≥2 sessions, one production item for productive concepts; AI-judge rubric defined (0–4 per dimension, pass ≥3 in two tasks on different days). | Makes every criterion computable. |
| B13 | accepted | V1 retagged [V computed: can-do.md §2 ids vs map ids, 103/103]; "eight" → "ten" (same as A18); the id.md paragraph struck through with an inline "Superseded" note. | Evidence tags must cite what proves the claim. |

**Tally:** 31 findings. Accepted 26, partly 5 (A5, A15, B4, B6, B7), rejected 0.

---

## Interim verdict (history)

**PASS WITH OPEN ITEMS.**

Every blocker-class error the reviewers found has been fixed (the h rule, *sangat*, the missing
pronouns, *beliau*/*baginda*, pro-drop placement, the recognition-only flags, the C1 grammar
can-do, the thin B2–C2 blocks, the human-review promises in the map and notes). The map
validates with 218 concepts and the notes have 218 blocks. The items below stay open; two of them
come from majors that could only be partly resolved here (A5, B4), and one from a major whose
remaining part is outside this session's files (B6).

**Open items**
1. **No native review.** Every Malay form, rule and placement is AI-written [I] and checked only
   by two AI reviewers and an AI resolver. No native-speaker check exists or is promised.
2. **Placement check not run (A5, A15).** Read the BIPA 1–7 standard (Permendikbud 27/2017) and
   one *Bahasa Melayu Komunikasi* syllabus; confirm or move `verb-chains` (A2), `di-passive`
   (A2), `object-focus` (B1), `kena-passive` (B1), `formal-copulas` (B2).
3. **Feed-path evidence (B4).** The §2 default rule needs the `MasteryRule` owner's sign-off; if
   per-concept feed items are needed in data, generate them from that rule.
4. **Brief not reconciled (B6, B7c).** `docs/languages/ms.md` §2.1 (interim primary source) and
   §2.2 step 2 (native reviewer) need the brief's owner.
5. **FE-21 exemption** for the recognition-only grammar ids `pronoun-clitics-ku-mu`,
   `classical-sentence-markers`, `classical-malay-reading`.
6. **Spoken-form ratio.** Subtitle ranks under-count *kat*, *je* and the spoken plurals; the A1
   spoken-first policy runs on hand pins until pool captions reach ≥2M words.
7. **Licences still unsettled:** MALINDO Morph (CC BY 4.0 vs CC BY-NC-SA 4.0; evaluation only
   until the original states it); Leipzig (not cleared); OpenSubtitles upstream rights; the
   database-right question for per-clip rank payloads (`vocabulary-frequency-plan.md` §1.5).
8. **DBP rule checks:** the joined-compound list, the strict *pada*/*kepada*/*daripada* rule, the
   joined-*pun* list, relative *di mana*; decimal-point practice as confirmation only.
9. **Religious formulas and community-marked interjections:** guidance for non-Muslim learners
   and which reaction words belong to particular communities; cannot be settled in an AI-only
   pass.
10. **Index and sibling map:** `docs/curriculum/README.md` still lists ms at 199 concepts (now
    218); the 19 author-added ms concepts have no counterparts in `id.md`, and the map's
    shared-id plan has not been reconciled with `id.md`.

---

## Post-migration check (reviewer C)

**Who and when:** an independent third AI checker (workflow post-migration check, 9 December
2026), lens: linguistic accuracy and evidence honesty, limited to the material listed under
"Post-review changes (migration)". It did not see reviewers A or B at work; it read
`docs/languages/STANDARD.md` §2 and the five ms files. AI only; no native speaker.

**What was checked and how:**
- **New concept `confusable-verb-pairs`:** map row, implementation line, coverage row, notes
  entry, frequency mentions. `ms_full.txt` re-downloaded (sha256 `35e1840a…554d0`, same as the
  pin); all nine ranks re-computed and matched (*tahu* 23, *pergi* 32, *bawa* 170, *balik* 234,
  *pulang* 275, *kenal* 320, *pinjam* 2,381, *pinjamkan* 5,545, *meminjamkan* 11,575)
  [V computed]. Level A2 and prerequisites (`common-verbs` A1, `suffix-kan` A2) are sensible
  *(judgement)*.
- **Migration-written text in the notes:** all 14 new pronunciation Pitfalls, all 10 new
  phrasing and register Pitfalls, the new entry's Form, Use and Pitfalls, and 12 of the
  vocabulary Pitfalls carried over from "Each entry carries" (`everyday-vocab`, `numbers-time`,
  `family-vocab`, `home-vocab`, `colors-vocab`, `clothing-vocab`, `directions-vocab`,
  `common-verbs`, `nature-and-animals-vocab`, `technology-internet-vocab`,
  `birth-order-kin-titles`, `society-politics-vocab`): 39 entries. No Malay sentence was found
  in any of them; the false or incomplete claims are rows C3–C5 and C1.
- **Phonology file:** the IPA consonant and vowel tables, the allophone notes and the
  prosody, connected-speech and varieties facts were compared with the raw text of Wikipedia
  "Malay phonology" fetched today with curl [V, secondary]: the consonant inventory (with loan
  phonemes in parentheses), six vowels, coda glottal stop, no liaison, glottal stop at
  *di-*/*ke-* boundaries, the floating final *r*, RTM broadcasters' final *r*, the /a/- and
  schwa-variety regions, the three diphthongs and the *kedai*/*kain* type, the hamzah in Jawi,
  "no stress" and "more syllable-based than British English" all match. The table puts /w/
  under labial and /ʔ/ without parentheses where the source has /w/ under velar and (ʔ); both
  are common presentations and the notes explain the glottal stop, so no change. Every
  "minimal pair" entry is a label or "none" with a reason; none claims a pair of real words
  that is not one.
- **Frequency file:** primary unchanged (FrequencyWords 2018, CC BY-SA 4.0). The README licence
  section was re-read with curl today ("MIT License for code. CC-by-sa-4.0 for content.") and
  the CC BY-SA 4.0 legal code URL answered HTTP 200 [V]; commercial use yes, share-alike yes,
  not NoDerivatives, so the STANDARD rule is met. Token total (11,054,078), the coverage
  figures at 1k–20k, and the variety, register and pronoun ranks were re-run and all match
  [V computed].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `confusable-verb-pairs` (Pitfalls) | minor | Called *pinjam* for "lend" a learner error without saying that colloquial Malaysian speech uses *pinjam* (and *bagi pinjam*) in that sense, so a speaking task would mark a native spoken form wrong (map policy 3); the zh-Hans positive model 知道/认识 was missing. Both added [I]; written tasks still expect *meminjamkan*. | applied |
| C2 | map, notes, frequency | `confusable-verb-pairs` (level, prerequisites, ranks) | minor | Confirmed: A2 with `common-verbs` and `suffix-kan` is sensible, the pairs are real Malay contrasts [I], every rank matches [V computed]. Log row 10 and map §6 item 16 were waiting for this check; both now resolved. | applied |
| C3 | notes, phonology | `six-vowels` (Pitfalls / Common errors, written in the migration) | major | False claim: "es, pt-BR and fr learners, with no schwa of their own". French has a schwa (*e caduc*). Re-worded: es and pt-BR have none; fr learners have the sound but French spelling habits still mislead them. | applied |
| C4 | notes, phonology | `two-e-sounds` (Pitfalls / Common errors) | minor | Same grouping of fr with es and pt-BR; re-worded so fr learners know both sounds but get no accent mark in Malay. | applied |
| C5 | notes, phonology | `r-sound` (Pitfalls, Common errors, Scoring) | minor | "pt-BR transfer positively" is only half true: Brazilian word-initial and doubled *r* is a glottal or velar fricative, which pt-BR learners carry onto word-initial Malay *r*; only the tap between vowels transfers [I]. Pitfalls, Scoring and Teaching re-worded. | applied |
| C6 | phonology | `h-sound` (Target) | minor | The source the migration cites also lists a light or silent final *h* for some speakers (the *indah* type); the Target said only that final *h* is pronounced. Added, with the taught norm kept and a dropped final *h* given feedback only. | applied |
| C7 | frequency | "Lessons and feed" | minor | `confusable-verb-pairs` was said to draw from the A2 band 1,001–2,000, but its verbs rank 23–320 (*pinjam* 2,381; the lend form pinned). Now keyed by pair, not by band. | applied |
| C8 | frequency | "Checks" (evidence tag) | minor | The file said the variety, register and pronoun checks were "not all re-run in the migration". Reviewer C re-ran them all today; the line now says so, with [V computed]. | applied |
| C9 | map | Completeness checklist, `p-varieties` row | minor | Note said "Recognition only", but `broadcast-pronunciation` is optional in production and Singapore and Brunei forms are accepted in grading. Note corrected. | applied |
| C10 | notes | 21 other migration-written Pitfalls (`final-a-as-schwa`, `alphabet-and-spelling-aloud`, `final-diphthongs-in-speech`, `old-spellings-and-names`, `connected-speech-reductions`, `contrastive-emphasis`, `broadcast-pronunciation`, `expressive-intonation`, `dialect-phonology-recognition`, `prosody-for-precision`, `regional-accents`, and the 10 phrasing and register entries `relaying-simple-information` … `self-repair-and-restructuring`) | minor | No false claim found; the native-language attributions agree with map §5 and are tagged [I]; the vocabulary Pitfalls are the old "Each entry carries" lists with a fixed lead-in, not new claims. No change. | applied |

**Result:** 10 findings (1 major, 9 minor), all applied, none for the owner; no blocker. No id
was added, renamed, deleted or re-levelled; counts unchanged (219 concepts). The gate block
counts above are for reviewers A and B and are unchanged; open stays 0.

---

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (session 8, evidence reviewer). Each source below was fetched and read
on 2026-12-09 before any tag was changed. Existing `[V]` tags that cite these sources were checked
against what was read and stand, apart from the two corrections listed.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, "Malay phonology" | https://en.wikipedia.org/wiki/Malay_phonology | fetched 2026-12-09 | consonant and vowel inventories, loan-only phonemes, coda /k/, /t/, /r/, /h/, final voiced stops, final /a/, diphthongs, stress, rhythm, Baku history, orthography, source list | 9 | 2 |
| 2 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | licence ("MIT License for code. CC-by-sa-4.0 for content."), OpenSubtitles 2018 source | 0 (already [V]) | 0 |
| 3 | FrequencyWords LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE | fetched 2026-12-09 | MIT, "Copyright (c) 2016 Hermit Dave" | 0 (already [V]) | 0 |
| 4 | wordfreq README | https://github.com/rspeer/wordfreq | fetched 2026-12-09 | `ms` with 3 sources, CC BY-SA 4.0 data, "unlikely to be updated again", no CSV conversion | 0 (already [V]) | 0 |
| 5 | Malaya LICENSE | https://raw.githubusercontent.com/huseinzol05/malaya/master/LICENSE | fetched 2026-12-09 | MIT, "Copyright (c) 2018 huseinzol05" | 0 (already [V]) | 0 |
| 6 | Sastrawi LICENSE | https://raw.githubusercontent.com/sastrawi/sastrawi/master/LICENSE | fetched 2026-12-09 | MIT | 0 (already [V]) | 0 |
| 7 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | Section 2(a)(1) grant, Section 3(b) ShareAlike, Section 4 database rights, commercial use allowed | 0 (already [V]) | 0 |
| 8 | OPUS OpenSubtitles page | https://opus.nlpl.eu/legacy/OpenSubtitles.php | fetched 2026-12-09 (first 100,000 of 773,720 characters read; no licence text seen there) | attribution request (link to opensubtitles.org), Lison and Tiedemann (2016) | 0 (already [V]) | 0 |
| 9 | MALINDO Morph, SEACrowd mirror (API) | https://huggingface.co/api/datasets/SEACrowd/malindo_morph | fetched 2026-12-09 | `license:cc-by-4.0` on the mirror | 0 (already [V, secondary]) | 0 |
| 10 | PRPM (DBP) | https://prpm.dbp.gov.my | fetched 2026-12-09 (home page only: reference portal, nothing on pronunciation or *sebutan baku*) | whether the site states pronunciation rules | 0 (rules stay [I]) | 0 |
| 11 | Leipzig Corpora Collection download page | https://wortschatz.uni-leipzig.de/en/download | fetched 2026-12-09: Anubis bot-check page only, no licence text | the "not cleared" status | 1 (status tag) | 0 |
| 12 | Clynes and Deterding 2011, JIPA 41(2) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/ | unreachable: HTTP 500 (article URL guessed; DOI not located); Brunei facts used only through Wikipedia | n/a | 0 | 0 |
| 13 | NIE repository / Lim Kit Siang statement on *sebutan baku* | https://www.limkitsiang.com/archive/2000/jan00/lks0137.htm | unreachable: HTTP 403 (the NIE repository URL has no path in the files) | n/a | 0 | 0 |
| 14 | *Tatabahasa Dewan* 3rd ed. (DBP), Asmah Haji Omar | none | unreachable: print works with no URL; not opened | n/a | 0 | 0 |

Rows 12 to 14 are the 3 unreachable sources in the gate block; rows 1 to 11 are the 11 fetched.
The 10 upgrades are 9 `[I]` to `[V]` tags in `phonology/ms.md` (concepts `h-sound`, `six-vowels`,
`final-a-as-schwa`, `final-k-glottal-stop`, `r-sound`, `unaspirated-stops`, `two-e-sounds`,
`loanword-sounds`, `vowel-sequences`) and 1 in `frequency/ms.md` (Leipzig status). A neighbouring
`[I]` clause was left as `[I]` wherever the page does not state it (for example *d* dental, recent
English loans keeping *k*, clusters in English loans).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `phonology/ms.md`, `notes/ms.md`, `ms.md` (scope text, section 4 row and the prosody summary row) | `even-stress` | "weak lexical stress, usually penultimate unless the penult has schwa" | no reliable word stress (instrumental work finds none); English listeners perceive penultimate stress unless the penult has schwa; phrase-final prominence kept [I] | Wikipedia "Malay phonology", "Stress", read 2026-12-09 |
| 2 | `phonology/ms.md` | Inventory, vowels | diphthongs "in open final syllables" | "in open syllables" | Wikipedia "Malay phonology", "Diphthongs", read 2026-12-09 |

No existing `[V]` tag was downgraded: every `[V]` that cites a fetched source matched it.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (13 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ms-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 3 | `phonology/ms.md:173` | [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_… | hold | Malay phonology raw: schwa-varieties in Peninsular Malaysia; Baku standard 'officially used and enforced in Singapore' aligns with /a/-varieties |
| 7 | `phonology/ms.md:201` | [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_… | hold | raw: instrumental investigation finds no stress; English speakers perceive penultimate stress unless the penult has schwa |
| 8 | `phonology/ms.md:222` | [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_… | hold | raw: /p t k/ unaspirated; /t/ dental in most varieties |
| 9 | `phonology/ms.md:236` | [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_… | hold | raw: [e ɛ ə] written e; diacritics only in dictionaries |
| 10 | `phonology/ms.md:250` | [V Wikipedia "Malay phonology", en.wikipedia.org/wiki/Malay_… | hold | raw: /f v z ʃ ð θ q/ only in loanwords |
