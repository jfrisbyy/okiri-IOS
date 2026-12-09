# Malay (ms): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:**
`docs/curriculum/ms.md` (the map) and `docs/curriculum/notes/ms.md` (the teaching notes), as
the author left them: 218 concepts, 218 notes blocks, `validate.py` OK. Format:
`docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker checked any of this
work, and none is promised.** Claims about Malay that nobody opened at a source today stay [I];
the open items in §5 say which ones matter.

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

## 1. Reviewer A: linguistic accuracy

Reviewer A worked from [I] knowledge of Tatabahasa Dewan, Asmah Haji Omar and Malaysian usage,
and opened no outside source.

| # | Severity | Finding (short) | Concepts |
|---|---|---|---|
| A1 | major | The h rule is backwards: h between **like** vowels is stable (the *mahal*, *bahasa* type); the h that drops in speech is between **unlike** vowels (the *tahu* → *tau* type) and word-initially (the *hitam*/*itam* type). | `h-sound`, `vowel-sequences` |
| A2 | major | *sangat* after the adjective is listed as an error; it is standard and commoner in speech. | `adjective-predicates` |
| A3 | major | Colloquial plural pronouns *korang*, *kitorang*/*kitaorang*, *diorang*/*dorang* are missing; in speech *kitorang* carries exclusive "we". | `personal-pronouns`, `kami-vs-kita`, `informal-messages` |
| A4 | major | *beliau* (respectful third person) and *baginda* (rulers) are absent; B1 news listening has a gap. | `personal-pronouns`, `honorifics-in-the-news`, `royal-language` |
| A5 | major | Placement rests on memory; BIPA (Permendikbud 27/2017, BIPA 1–7) and the *Bahasa Melayu Komunikasi* syllabi should be named as cross-checks. | `di-passive`, `object-focus`, `verb-chains`, `formal-copulas` |
| A6 | minor | "Every launch native language lacks the distinction": Mandarin has 咱们 vs 我们. | `kami-vs-kita` |
| A7 | minor | Missing Malaysia–Indonesia traps: clock *setengah* order; *selamat siang* is Indonesian. | `numbers-time`, `greetings-politeness`, `malaysia-indonesia-differences` |
| A8 | minor | Decimal separator left as "verify" (Malaysia: point; Indonesia: comma); approximatives *puluhan*, *ratusan*, *ribuan*, *jutaan* missing. | `large-numbers-and-figures` |
| A9 | minor | *ia* glossed "non-human" is too narrow. | `personal-pronouns` |
| A10 | minor | Pro-drop is only at C1; subject omission must be recognised from A1. | `personal-pronouns`, `ellipsis-in-speech` |
| A11 | minor | "Excessive" *ke-...-an* (too big) is Indonesian colloquial, not Malaysian. | `ke-an-nouns`, `malaysia-indonesia-differences` |
| A12 | minor | Object focus: aspect/modal word goes before the pronoun agent; *di-*...*-nya* and *dia* + bare verb missing from the passive notes. | `object-focus`, `di-passive` |
| A13 | minor | Glottal k applies syllable-finally inside words too (the *rakyat* type). | `final-k-glottal-stop` |
| A14 | minor | meN- rule has no exceptions: cluster and loan roots keep the consonant (the *memproses* type); irregulars (the *mempunyai* type). | `men-prefix` |
| A15 | minor | Adversative *kena* is met at A2; B1 is late, and the modal/adversative confusion arises at A1–A2. | `kena-passive`, `modal-words-nak-boleh-kena` |
| A16 | minor | *camtu* and *je* are A1 in one concept and new at B1 in `connected-speech-reductions`. | `connected-speech-reductions`, `place-and-manner-demonstratives`, `spoken-and-written-pairs` |
| A17 | minor | Missing: colloquial *ada* + verb; *ber-...-an* reciprocal; *si*/*Sang*; *tak payah*. | `ada-existential`, `reciprocal-and-rhyming-doubles`, `modal-words-nak-boleh-kena`, `address-terms` |
| A18 | minor | §4.1 compares *nak* with *mahu* (not its written pair *hendak*); map says A1 pronunciation has "eight" concepts, it has ten. | `spoken-and-written-pairs` |

**A's overall view:** four errors that would teach something false (A1–A4); the variety choice,
vowels, meN-/peN- shapes, voice system, *yang*, *-nya*, classifiers, clitics and royal
vocabulary otherwise correct; no tone or length errors; no invented sentences found.

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (short) | Files |
|---|---|---|---|
| B1 | major | Pro-drop (G3) is taught only at C1 (`ellipsis-in-speech`); the G3 row hides the gap. | map, notes |
| B2 | major | Recognition-only status is not machine-readable for about 9 concepts (description does not end "recognition only"), so `productive` and `MasteryRule` would demand production the notes never collect. | map, notes |
| B3 | major | `cando.c1.grammar` (productive accuracy) is served only by the recognition-only `classical-sentence-markers`. | map |
| B4 | major | Mastery evidence covers the lesson path only; no grammar block says what feed-path evidence (taps, clip items) earns. | notes |
| B5 | major | 30 B2–C2 phrasing and register blocks have 2 lines and uncheckable mastery; `cando.b2.online` and `cando.c2.speaking` each rest on one of them. | notes, map |
| B6 | major | The map still promises or requires native or human review (§5 en, §6.1, §6.7, §6.10; notes `festivals-and-religion-vocab`; brief §2.2 step 2). | map, notes, brief |
| B7 | minor | Licence re-checked at source and correct; figures reproduce. Gaps: (a) database-right caveat missing; (b) "only list confirmed" ignores wordfreq; (c) subtitle list as primary contradicts brief §2.1 and map §3. | notes, map, brief |
| B8 | minor | `spoken-and-written-pairs` mastery requires producing the spoken form, against the map's "never mark either wrong". | notes |
| B9 | minor | *je* compared with *saja* (58) instead of *sahaja* (295); *dah*/*sudah* near-equal not mentioned. | notes |
| B10 | minor | G15 motion verbs, G23 *semoga*, G28 *tersebut*/*berkenaan* appear only in notes, not in the map descriptions the app loads. | map |
| B11 | minor | Prerequisite gaps: `directions-vocab` lacks `location-nouns` and `place-and-manner-demonstratives`; `comparatives` teaches *ter-* without `ter-prefix`; `describing-people` gated only by `comparatives`. | map |
| B12 | minor | Most mastery criteria have no item count, threshold or spacing. | notes |
| B13 | minor | V1 row cites the validator for shared-id use (it does not check that); stale "eight"; the "no Indonesian map" paragraph only partly flagged as history. | notes, map |

**B's overall view:** structure sound, validator OK, 218/218 blocks, all 60 can-dos served, all
103 shared ids used, every [V] tag honest, licence correct at the source, no invented Malay
sentences. Weaknesses are in learning design (B1–B6). B's verdict: PASS WITH OPEN ITEMS once
B1–B6 are resolved; no blocker.

---

## 3. Resolution table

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

## 4. Disagreement log

1. **Pro-drop remedy (A10 vs B1).** Both found that subject omission first appears at C1. A
   wanted a note in an A1 block; B wanted a new A1 concept (`dropped-subjects-and-objects`) or a
   re-description of `personal-pronouns`. **Outcome:** re-description of `personal-pronouns`
   (map and notes), which satisfies A's fix and B's stated alternative; `ellipsis-in-speech`
   narrowed to multi-element C1 ellipsis. No new id. Open only if the owner wants subject drop
   tracked as its own mastery item; a new A1 concept would settle that.
2. **`honorifics-in-the-news`: recognition or production (A4 vs B2).** B listed it among
   concepts that should end "recognition only" (its description ended "; recognition"). A asked
   for *beliau* to be **produced** in formal tasks at B1 through this concept. **Outcome:** A
   wins for this id: the description now says titles are recognised and *beliau* is produced in
   formal reports, and the notes give a productive mastery criterion (B's own alternative:
   "give each one an explicit productive criterion"). Titles stay recognition.
3. **`verbs-as-whole-words` (B2).** B listed it as recognition-only in practice. **Outcome:**
   kept productive with an explicit criterion (either form produced), because it is an A1
   grammar concept the learner uses in every utterance; making it recognition-only would leave
   A1 verbs without production evidence. Not a disagreement with A, who did not raise it.
4. **`kena-passive` level (A15, partly).** A offered two fixes: re-level to A2, or keep B1 and
   flag recognition at A1. **Outcome:** second fix applied; re-level not done. Position for
   re-level: the construction takes a bare verb and is heard at A2. Position against: its
   productive mastery task disambiguates it from `di-passive` (A2) and feeds
   `complaints-and-problems` and `choosing-the-voice`. **Open:** settled by the course-order
   check (BIPA / *Bahasa Melayu Komunikasi*) in notes §5.6.
5. **Placement anchors (A5, partly).** A wanted BIPA and *Bahasa Melayu Komunikasi* named and
   the placements checked against them. **Outcome:** named in the map with an explicit BIPA→CEFR
   mapping marked *(judgement)*; the check itself not run, because neither document was opened
   today and an [I] check would add nothing. **Open:** reading the Permendikbud 27/2017 annex
   and one university BMK syllabus would settle `verb-chains` (A2), `di-passive` (A2),
   `object-focus` (B1), `kena-passive` (B1) and `formal-copulas` (B2).
6. **Feed evidence granularity (B4, partly).** B asked for a "Feed evidence:" clause in every
   grammar, vocabulary, phrasing and register block. **Outcome:** one default rule in the §2
   intro instead. Position for per-block clauses: explicit is easier for content authors.
   Position against: ~195 near-identical lines that drift; the rule is mechanical (a tap or
   comprehension item on the block's listed forms). **Open:** the owner of `MasteryRule` decides
   whether per-concept feed items are needed in the data; if so, they can be generated from the
   rule.
7. **Brief reconciliation (B6, B7c, partly).** B asked for `docs/languages/ms.md` to be edited.
   The task limits this session to the map, notes and review. **Open:** the brief's owner adds
   "FrequencyWords is the interim primary source until pool captions reach ≥2M words" to §2.1
   and replaces the native-review step in §2.2 with two AI reviewers plus a logged open item.
8. **Overlap, no conflict.** A18 and B13 both caught "eight" vs ten; A16 and the author's own
   A1 spoken-pairs policy agree once *camtu*/*je* are prerequisites. A's linguistic findings and
   B's design findings did not contradict each other elsewhere.

No finding was rejected outright.

---

## 5. Verdict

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
