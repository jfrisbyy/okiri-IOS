# Twi (tw): reviews, resolution and verdict

**Status:** resolver's file, session 8 (languages B), 9 December 2026. Written to the standard
in `docs/curriculum/notes/README.md` §4. Files reviewed and resolved:
`docs/curriculum/tw.md` (the map) and `docs/curriculum/notes/tw.md` (the teaching notes).

**Who reviewed.** Both reviewers were AI. Each worked without seeing the other's findings. **No
native speaker of Twi and no Akan linguist checked any of this work, and none is promised.**
Where the AI reviewers and the resolver could not settle a point, it is logged below as open,
not hidden.

**What the resolver checked independently today**, so that decisions do not rest on the
reviewers' word alone:
- **MasakhaPOS (B1).** Fetched `https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/data/twi/train.txt`:
  HTTP 200, 234,724 bytes, 24,242 lines of token/UPOS pairs, starting "binom NOUN / wɔ VERB /
  hɔ ADV" [V]. The README has no language list and gives the POS data licence as CC-BY-4.0-NC
  [V]. B1 is accurate.
- **Ranks (B9).** Re-ran reviewer B's counting script on the same WAXAL `aka_asr` parquet files
  [V computed]: test split 1,522 utterances, 33 speakers, 51,815 tokens, 4,712 types; *ase*
  rank 78, *papa* 72, *maame* 33; *no* 1, *bi* 3, *nso* 5; *gyina* 15, *hyɛ* 16, *si* 17,
  *te* 26; *anaa* 8 tokens; *medaase*, *aane*, *daabi* 0; train 348,602 tokens, 88 chat
  *3*-tokens. B9 is accurate.
- **WAXAL revision (B8).** The Hugging Face API for `google/WaxalNLP` gives revision
  `5f4d8ca24f2b9d168b2ee545f1febaaff4b40580`, lastModified 2026-09-01, gated False [V]. The
  card copy reviewer B saved lists `arxiv: 2602.02734`, the `waxal2026` bibtex entry, and
  University of Ghana Akan under `CC-BY-4.0` in both provider tables [V-doc: reviewer B's
  download of the README].
- **The D6 evidence rule (B2).** `docs/curriculum-map.md` §8, the FEED PATH and EVIDENCE CHECK
  checklist [V-doc].
- **African Storybook (B13).** `docs/content-sources/by-language/african-creole.md` §0 row:
  Asante Twi 79 books, most of ASb under CC BY 4.0 [V-doc].
- **Twi linguistic claims** in A1–A16 were checked against the resolver's own knowledge of
  Akan descriptive grammar [I]. No reference grammar (Osam, Dolphyne, Boadi, Christaller, the
  FSI course, Kügler) was opened by anyone in this pass.
- **After the edits:** `python3 docs/curriculum/validate.py docs/curriculum/tw.md` reports OK
  (205 concepts; 53/46/38/29/23/16). A script confirmed 205 notes blocks whose ids, levels,
  categories and order match the implementation list exactly, with no duplicates
  [V computed].

---

## Reviewer A: linguistic accuracy

Reference inventory used: none opened. Judgements were made from the reviewer's knowledge of
Dolphyne 1988, Osam 1994/2004, Boadi 2005, Saah, Kügler's Akan intonation work and the FSI
*Twi Basic Course* order [I]. No CEFR-aligned inventory for Twi exists [I].

| # | Severity | Where | Finding |
|---|---|---|---|
| A1 | major | map `consecutive-clauses`, `serial-verbs-basic`, `aspect-choice-in-narrative`, `narrative-consecutive-chains`; notes | The consecutive marker is described the wrong way round. After a past first verb every verb carries the past (correct, not an error); consecutive *a-* goes on non-initial verbs after a future, progressive or other non-past first verb. The notes list correct behaviour as an error, and *a-* is never taught at A2. |
| A2 | major | map and notes `past-and-perfect-negation` | The description omits the core fact: negative past = *a-* + nasal + root; negative perfect = nasal + root + completive vowel (Asante *-eɛ*). Prefix and suffix swap relative to the positive forms. |
| A3 | major | map `future-negative`, `negation-nasal-prefix`; notes | *re-* + nasal is also the ordinary negative progressive; no concept or note says so. |
| A4 | major | map A1 grammar; notes §1 G2/G3 | No concept for possession between two nouns (possessor + possessed, no linker, tonal change). |
| A5 | major | map A2/B1 grammar; notes §1 G6/G8 | Clause-initial *na* as a past-time marker for states and the progressive is missing. |
| A6 | major | map `question-intonation`, `yes-no-questions`; notes | Question melody unspecified; invites an English-style rise. Akan polar questions use a final low or falling pitch with lengthening. |
| A7 | major | map revision note, `posture-verbs-location`, A2 placement notes; notes | Raw word-form counts cannot show that *gyina*, *si*, *te*, *hyɛ* are used as posture verbs or that they "dominate" scenes; they are homographs, and the corpus is picture description. |
| A8 | minor | map and notes `independent-pronouns` | *ɔno* for things is wrong; *ɛno* (or nothing) for inanimates. |
| A9 | minor | map and notes `demonstratives-yi-saa` | *saa* is "so, such, like that", not plain "that"; the distal is *no* after the noun or *ɛno* alone. |
| A10 | minor | map `subject-pronoun-prefixes`; notes | 3pl *wɔ-* is written *wo-* before advanced-root verbs, identical to 2sg *wo-*; tone only tells them apart. Grading must know. |
| A11 | minor | map `two-level-tones`, `syllabic-nasals` | Downstep missing at A1; syllabic nasals take the place of articulation, not the place, of the next consonant. |
| A12 | minor | notes `yes-no-questions`, §3.4 | The inference "intonation carries most questions" from 8 *anaa* tokens is invalid in a monologue corpus with almost no questions. |
| A13 | minor | map example cells | Composed [I] phrases and clauses remain (*wɔ pon no so*, *me bo afu*, *me nua*, *me dea*), and single inflected verbs are punctuated as sentences. |
| A14 | minor | map A1 placement notes, `simple-online-posts` | `cando.a1.online` asks for "what they did", but the whole past waits for A2. |
| A15 | minor | map `modals-tumi-ese-se`, `verbal-nouns-tw`; notes G12 | Necessity *hia* / *ɛhia sɛ* and learned ability *nim* missing; *adwuma* is not a transparent verbal noun. |
| A16 | minor | notes §3.5; map zh-Hans contrast notes | Hindi "aspirate awareness" is no advantage (Twi has no aspiration contrast); "level, not contours" overstates the zh-Hans difference. |

**Reviewer A overall:** core Asante Twi description broadly accurate (copula split, prefixes,
nasal negation, *re-*, *bɛ-*, *rebɛ-*, perfect, serial *ma*/*de*, causative, *sɛ … a*,
*a … no*, focus *na*, greetings, orthography); placements reasonable against FSI and US course
order [I]. Not PASS until A1–A7 are resolved or logged as open, every fix staying [I].

---

## Reviewer B: learning design and evidence

Independent licence re-check at the source today: WAXAL README (v2.0.0, 03/2026) gives
University of Ghana Akan ASR and TTS as CC-BY-4.0; HF API gated=False; UGSpeechData DOI page
`license: https://creativecommons.org/licenses/by/4.0/`; CC BY 4.0 legal code wording as quoted.
Mechanical checks: `validate.py` OK (203); one notes block per id in map order; every can-do
served; no prerequisite above its dependent.

| # | Severity | Where | Finding |
|---|---|---|---|
| B1 | major | notes header, §4.2, §4.3 | False [V] claim: the MasakhaPOS README has no language list, and the repository does contain `data/twi/train.txt`. Exclusion is still right (NC), but the stated reason is wrong and an inference was tagged [V]. |
| B2 | major | notes §2 | Mastery evidence is not concrete: 8 of 203 blocks mention it; the default omits the D6 rule (recall on a later day, two productive routes for grammar); no feed-path route is named; B1+ "Teach and test" lines are activity names with no scorable criterion. |
| B3 | major | notes `subject-pronoun-prefixes`, `past-completive`, `past-and-perfect-negation`, `optative-subjunctive`, `causative-ma` | Tone and ATR are taught after concepts that depend on them (`grammatical-tone` B1, `vowel-harmony-atr` A2); the optative/negative contrast is tone-only, so its productive use cannot be verified by typing or ASR. |
| B4 | major | notes `proverbs-recognition`, `narrative-consecutive-chains`, §4.2, §3.7 | Four places depend on or promise native review ("after native review", "native-corrected sample", "native voice when available", "until a native-rated test set exists"). |
| B5 | major | map example cells; notes `likes-and-dislikes`, `feelings-vocab` | The revision note claims invented sentences were removed, but composed [I] strings remain; *ɛyɛ me dɛ* and the feeling chunks are called attested without a source. |
| B6 | major | notes pronunciation blocks B1–C2 | The phonology can-dos B1–C2 are production statements, but every serving concept is listening-only or advisory; `prosody-for-precision` has no attainable evidence. The validator's coverage check hides this. |
| B7 | major | map `simple-online-posts`; notes | `cando.a1.online` "what they did" is not reachable at A1; the A1 block points to *ayekoo* from B1. |
| B8 | minor | notes §4.6 | CC BY 4.0 has no §3(b) (that is the BY-SA ShareAlike section); the clause is §3(a)(4). Attribution omits the citation, version and pinned revision. |
| B9 | minor | notes `locative-postpositions`, `family-vocab`, §3.6, `informal-messages` | *ase* ranks 78 (not top 40); *papa* 72 (not top 60); small drift in type, token and *3*-token counts; split not always stated. |
| B10 | minor | notes vocabulary blocks | 36 of 46 vocabulary blocks lack a size target; per-entry data stated once only; 25 blocks are 2 lines long. |
| B11 | minor | map prerequisites; A1 blocks | `imperatives-tw` waits on negation; `focus-na` waits on relatives though A1 questions use *na*; `negation-nasal-prefix` lacks `syllabic-nasals`; A1 blocks use *firi*, *te*, *ma yɛn-* without marking them as chunks. |
| B12 | minor | notes §1 S3, P3 | S3 has neither concept nor "N/A: reason"; `vowel-harmony-atr` is word-internal, not connected speech. |
| B13 | minor | notes §4.5, §4.2 | Common Voice used in the A2 band though the MDC terms were not read; African Storybook Asante Twi (CC BY 4.0) left out. |
| B14 | minor | notes passim | Undefined tags and codes (`[V-att WAX via map]`, AGY, OBENG, YANK95); WAX (twi_tts) can be confused with the aka_asr counts. |

**Reviewer B overall:** structure sound and licence correct (CC BY 4.0, commercial use, no
share-alike), with a wrong clause number. FAIL until B1–B7 are resolved or logged as owner
decisions; none needs a concept renamed or removed.

---

## Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map `consecutive-clauses` re-described (consecutive *a-* after a future, progressive or other non-past first verb; after a past every verb carries the past); `serial-verbs-basic` gains the same clause at A2. Notes `serial-verbs-basic`, `consecutive-clauses`, `narrative-consecutive-chains`: form lines rewritten; the wrong "repeats full past marking" and "over-marks each verb" errors replaced by "drops *a-* after *bɛ-*/*re-*" and "puts *bɛ-* on every verb"; mastery line names typed *a-* on the second verb. Listed for verification (notes §5 item 13). | Correct as far as the resolver knows [I]; the old text taught a correct form as an error. |
| A2 | accepted | Map and notes `past-and-perfect-negation`: *a-* + nasal + root (negative past); nasal + root + completive vowel, Asante *-eɛ* clause-final (negative perfect); the swap stated; example as morpheme split *ma-n-kɔ* and labels *a-*, *N-*, *-eɛ*. | Correct [I]; authors would otherwise invent forms. |
| A3 | accepted | Map `future-negative`: "the negative of both the progressive and the future, told apart by context and time words". Map `negation-nasal-prefix` and notes: nasal alone for habitual and imperative, with *re-* for progressive and future, with *a-* for the past. New typical error in notes. | Correct [I]; frequent in speech. |
| A4 | accepted | **Added `noun-possession-associative` (A1 grammar)**, prerequisites `possessive-pronouns`, `adjectives-after-noun`; labels only, no example phrase; notes block with errors per native language; §1 G2/G3 rows. | A1 content (family, home) cannot be built without it. |
| A5 | accepted | **Added `past-state-na` (A2 grammar)**, prerequisites `progressive-re`, `copula-wo-location-having`; notes block with the three-way *na* distinction (and, focus, past-time); §1 G6/G8 rows. | Correct [I]; statives have no other productive past. |
| A6 | accepted | Map `question-intonation` and `yes-no-questions` re-described (lengthened final vowel on a low or falling pitch, not a rise; *anaa* optional); notes block adds the en/es/fr/pt-BR final-rise error and requires the reference voice's question audio to be checked by the two AI reviewers before any item ships; English contrast note mentions it; tagged [I] with DOL88 and Kügler to check. | Avoids a false default model in TTS prompts and authoring. |
| A7 | accepted | Map row, revision-note follow-up, A2 placement note and notes G1 and the block now say "top-30 word forms … senses not disambiguated … picture description inflates location talk"; "dominate" and "prefer these to *wɔ*" removed; *wɔ* is the neutral form, the posture verb the more specific one [I]. | Counts cannot support a functional claim. |
| A8 | accepted | Map and notes `independent-pronouns`: *ɔno* for he or she, *ɛno* for things; new typical error. | Correct [I]. |
| A9 | accepted | Map and notes `demonstratives-yi-saa` re-described as proposed (id kept); new typical error "noun + *saa* for that X". | Correct [I]. |
| A10 | accepted | Notes `subject-pronoun-prefixes` and `grammatical-tone`: the written *wo-*/*wo-* ambiguity and "grading accepts either reading where context does not decide". | Needed by the prefix-level matchers. |
| A11 | accepted | Map and notes `two-level-tones` mention downstep; map `syllabic-nasals` "place of articulation … (m before p/b, n before t/d, ŋ before k/g)". | Matches the pitch-line card and the notes. |
| A12 | accepted | Notes `yes-no-questions` and §3.4 keep the count and drop the inference. | The corpus has almost no questions. |
| A13 | accepted | See B5. | Same issue. |
| A14 | accepted | See B7. | Same issue. |
| A15 | accepted | Map and notes `modals-tumi-ese-se` add *nim* (know how to) and *hia* / *ɛhia sɛ* (need, it is necessary) [I]; `verbal-nouns-tw` drops *adwuma* (kept under `work-and-study-vocab`), keeps *adesua* [V-att WAX] and *adidi* [I]; G12 row updated. | Correct [I]. |
| A16 | accepted | Notes §3.5: hi row "nasal vowels; postpositions"; zh-Hans row and map zh-Hans contrast note: two level tones underlyingly, falls and rises on long vowels and HL/LH sequences, downstep, no lexical contours like Mandarin's. | Correct [I]. |
| B1 | accepted | Notes header, §4.2 Excluded, §4.3 and §6: the MasakhaPOS claim corrected (Twi split exists, opened by the resolver; excluded because CC-BY-4.0-NC; internal evaluation only with owner acceptance, or a commercial permission request); §5 item 11 added. | Verified by the resolver at the source. |
| B2 | partly | Notes §2 preamble: the **D6 rule** stated as the default for every block, with the lesson-path and feed-path routes named (≥ 3 micro-lesson items; ≥ 2 recall quick checks on a later day; ≥ 3 Say-it lines on ASR word match; ≥ 1 Talk/Text scene with a correct-use check); tone-only contrasts by context choice; B1+ phrasing and register scored by scene frame; C1–C2 open tasks by an AI rubric with five stated criteria, pass on two separate tasks. Concrete mastery lines added to the new and corrected grammar blocks (`noun-possession-associative`, `past-state-na`, `consecutive-clauses`, `optative-subjunctive`, `causative-ma`). | A single convention makes all 205 blocks checkable at once, as in the pl resolution; concrete per-block frames are written with the content (open item 4). |
| B3 | accepted | **`grammatical-tone` re-levelled B1 → A2** with a dated note (map row source, header, A2 placement note, notes block moved to A2); added as a prerequisite of `past-and-perfect-negation`. A1 `subject-pronoun-prefixes` now tests the *wo-*/*wɔ-* split by meaning, not by ear. `optative-subjunctive` and `causative-ma`: productive evidence is the form chosen or typed in a frame where only that reading fits (map "Proving content" 2; notes blocks); if the owner rejects that, they join the exemption request (§5 item 5). | Removes the order inversion; gives tone-only grammar a verifiable route. |
| B4 | accepted | Notes `proverbs-recognition` and `narrative-consecutive-chains`: "after two independent AI reviewer passes … unresolved items logged"; §4.2 "AI-reviewer-corrected sample"; §3.7 card audio "a WAXAL `twi_tts`-trained or vendor voice", tone feedback "permanently advisory unless the owner commissions a rated test set"; §4.3 "no native checker is assumed". Map: evidence-tags line, pronunciation inventory note and judgement call 1 reworded the same way. | AI-only rule. |
| B5 | accepted | Map example cells: *me bo afu* → *bo* + *a-* + *fu* (chunk label); *wɔ pon no so* → *wɔ* … *so* (label); *me nua* → *nua*; *me dea* → *dea*, *deɛ*; *me maame* → *me*, *ne* (labels); *Me din de …* → *din* + *de* (frame label, two rows); *Misusu sɛ …* → *susu* + *sɛ*; *Merekɔ.*, *Mɛba.*, *Mempɛ.*, *Mankɔ.*, *Merenkɔ.*, *Ɔmmra.* → *me-re-kɔ*, *mɛ-ba*, *me-m-pɛ*, *ma-n-kɔ*, *me-re-n-kɔ*, *ɔ-m-mra* (still [I]). A correction bullet added to the author's revision note. Notes: *ɛyɛ me dɛ* tagged [V-att WAX via map]; *bo afu*, *werɛ ahow* marked [I], pending attestation before they ship. | `can-do.md` §3. Fixed greeting and courtesy formulas (*Wo ho te sɛn?*, *Maakye!*, *Mepa wo kyɛw.*, *Agoo! Amee.*, *Ayekoo! Yaa yie.*, *Wate?*) are kept as citation formulas (disagreement log 6). |
| B6 | accepted | Map "Proving content" item 7: tw phonology can-dos B1–C2 are evidenced receptively until a tone scorer exists (owner decision requested); Say-it lines get segment-level intelligibility feedback and an AI prosody note, both advisory. Notes blocks `nasalised-vowels`, `downstep-and-sentence-melody`, `expressive-intonation`, `prosody-for-precision` point to it; §5 item 12. | The reviewer offered either route; a scorable production route for tone does not exist, so the gap is stated, not hidden. |
| B7 | accepted | Map `simple-online-posts` (row and implementation line) and notes block: two or three high-frequency past forms as copied chunks for "what I did", recognition and copy only; *ayekoo* only as a recognised chunk; A1 placement note states this; `past-completive` now also serves `cando.a2.online`. | Merges A14's two options with B7's (disagreement log 1). Re-levelling the whole past to A1 was not done: course order puts it at A2 [I]. |
| B8 | accepted | Notes §4.6: §3(a)(4) cited; an attribution line naming WAXAL v2.0.0, the HF URL with the pinned revision hash, Google Research and the University of Ghana, CC BY 4.0 with link, the "modified" notice, and the `waxal2026` / arXiv:2602.02734 citation. Open question 1 (metadata ambiguity) kept. | Verified (revision hash read by the resolver). |
| B9 | accepted | Notes `locative-postpositions` (*so*, *mu*, *ho*, *hɔ*, *akyi*, *anim*, *nkyɛn* top 40; *ase* 78), `family-vocab` (*maame* 33, *papa* 72), `informal-messages` and §3.6 (88 *3*-tokens), §4.5 (ranks refer to the test split unless stated; counts drift ±2 with the tokeniser). | Recounted by the resolver. |
| B10 | partly | Notes §2 preamble: one shared per-entry data rule for every vocabulary entry, and a size-target table dividing each level's cumulative target among its vocabulary concepts, with a frequency-ranked or domain-pinned marker per concept and the remainder assigned to the frequency stream. | Covers the substance in one place *(judgement)*; the 2-line blocks were not lengthened (open item 5). |
| B11 | partly | `syllabic-nasals` added as a prerequisite of `negation-nasal-prefix` (same level). *firi*, *te* (`introducing-yourself`) and *ma yɛn-* (`imperatives-tw`, map and notes) marked as unanalysed chunks. `imperatives-tw` notes: positive commands first, negative commands as a second step. The prerequisite edges of `imperatives-tw` → `negation-nasal-prefix` and `focus-na` → `relative-clauses-a-no` were **not** removed. | The session rules allow adding prerequisites, not removing them; both edges stay within one level (A1) or are pedagogically defensible (B1), and the teaching order is set in the notes (disagreement log 5). |
| B12 | accepted | Notes §1 S3: "N/A as a concept: tone is never written; the pitch-line aid lives on the pronunciation card; fading is an owner decision (§5 item 6)". P3: note that `vowel-harmony-atr` counts only for prefix–root harmony across the morpheme boundary. | Accurate. |
| B13 | accepted | Notes §4.2: Common Voice used only after the MDC terms are read; African Storybook Asante Twi (79 books, per-book CC BY check) added as a written A1–A2 comparison source, never for ranking alone. §4.5 A2 row and §5 item 10 updated. | Accurate [V-doc]. |
| B14 | accepted | Notes header defines `[V-att X via map]` (spelling attested per the map; WAX = WAXAL `twi_tts`, not the `aka_asr` counts; gloss [I]) and expands AGY, OBENG, YANK95; §6 tags them. | Clarity of evidence tags. |

**Counts:** 30 findings (16 from A, 14 from B): **27 accepted, 3 partly (B2, B10, B11), 0
rejected.** Map 203 → 205 concepts (grammar 66 → 68), level-up count 188 → 190; notes 205
blocks.

---

## Disagreement log

1. **A14 (minor) against B7 (major): the A1 online can-do.** A rated it minor and offered
   either a chunk-level past at A1 or a placement note. B rated it major (a can-do nominally
   served only) and offered chunks or a setting note plus `cando.a2.online` on
   `past-completive`. **Outcome:** treated as major; both chunks at A1 and the A2 can-do link
   were applied. **Open (minor):** a US university Twi syllabus would confirm that the past
   belongs at A2 (map judgement call 5).
2. **A13 (minor) against B5 (major): composed [I] strings.** A: minor, since none is
   ungrammatical as far as A can tell. B: major, because the revision note claimed the removal
   and the cells ship in the bundle. **Outcome:** treated as major; every listed string was
   replaced and the revision note corrected.
3. **A10 (minor, a grading note) against B3 (major, re-level tone).** Not a conflict: A asks
   grading to accept either reading of written *wo-*; B asks for the order fix. **Outcome:**
   both applied.
4. **A7 against the author: posture-verb evidence.** The author drew functional claims from
   word-form counts; A showed the homographs and the corpus bias. B independently reproduced
   the counts (B9) but did not challenge the inference. **Outcome:** the counts stand as
   [V computed]; the functional claim is [I]. Not open.
5. **B11 against the session rules: removing prerequisite edges.** B proposed dropping
   `negation-nasal-prefix` from `imperatives-tw` and `relative-clauses-a-no` from `focus-na`.
   The resolver's rules allow adding prerequisites, not removing them. **Outcome:** edges kept;
   the teaching order is fixed in the notes, and the *na* in A1 question words is a chunk.
   **Open (minor):** whether `docs/languages/STANDARD.md` allows removing an edge; if it does,
   both removals are safe (neither creates a gap).
6. **B5's scope against the resolver: punctuated greeting formulas.** B listed composed
   clauses and punctuated verb forms; the map also shows fixed greeting and courtesy formulas
   with punctuation (*Wo ho te sɛn? Me ho yɛ.*, *Maakye!*, *Agoo! Amee.*). **Outcome
   (resolver):** kept as citation formulas, as the author's revision note and the pl and ln
   precedents allow. **Open (minor):** if the shared standard reads `can-do.md` §3 strictly,
   strip the punctuation.
7. **B1 against the author: MasakhaPOS.** **Outcome:** settled at the source by the resolver
   (Twi split exists). Not open.
8. **B9 against the author: ranks.** **Outcome:** settled by recount. Not open.
9. **B2 and B10: per-block lines against a convention.** **Outcome:** partly, as in the pl
   resolution: one convention and one table cover every block; concrete per-block frames are
   written with the content. **Open (minor).**
10. **A6, A1, A2, A3, A5 and A4 content: AI-only knowledge.** Reviewer B did not assess these;
    the resolver agrees with A on each [I], but no one opened Osam, Dolphyne, Kügler or the FSI
    course. **Open:** settled when an AI reviewer can open those sources (notes §5 item 13).
11. **B6: production evidence for phonology B1–C2.** Reviewer A did not address it.
    **Outcome:** stated as an owner decision. **Open (major for the owner, not a content
    error):** accept receptive evidence, or commission a rated tone test set.

No finding was rejected.

---

## Verdict

**PASS WITH OPEN ITEMS.**

Every major finding of both reviewers was applied, either in full or, for B2, as a single
convention covering all 205 blocks plus concrete lines on the corrected grammar blocks. The
map passes `validate.py` (205 concepts, bullets match) and the notes have exactly one block per
concept id, in map order and at the map's level and category. The verdict is not PASS because
the linguistic corrections rest on AI knowledge only, and owner decisions remain.

**Open items:**
1. **Verification of [I] analyses** (no native speaker exists for this work): the consecutive
   *a-* rule, negative past and perfect shapes, *re-N-* as negative progressive, past-time
   *na*, associative possession and its tone change, the question melody, *saa*, *ɛno*,
   causative *ma* + optative, the sentence-final particles. Check against Osam 2004, Dolphyne
   1988, Kügler and the FSI *Twi Basic Course* when an AI reviewer can open them (notes §5
   items 7, 13).
2. **Owner decision: phonology can-dos B1–C2** evidenced receptively in tw, or a rated tone
   test set commissioned (map "Proving content" 7; notes §5 item 12).
3. **FE-21 exemption** for `akuapem-variant-recognition` and
   `biblical-and-literary-forms-recognition`; `optative-subjunctive` and `causative-ma` only if
   the tone-free productive route is rejected (notes §5 item 5).
4. **Per-block mastery frames** for grammar and B1+ phrasing and register concepts, written
   with the content (B2).
5. **Vocabulary block detail** beyond the shared size table (B10).
6. **Licences:** WAXAL metadata ambiguity (CC BY-SA and CC BY listed; Akan under CC BY 4.0 in
   both provider tables), for a one-line confirmation and the lawyer list (notes §5 item 1);
   Mozilla Data Collective terms for Common Voice `tw` (item 10); MasakhaPOS NC use (item 11).
7. **Prerequisite removal and punctuated formulas** under the shared standard (disagreement
   log 5, 6).
8. **Index:** `docs/curriculum/README.md` still lists tw as 52/39/36/29/23/16 (195). It should
   read 53/46/38/29/23/16 (205). That file is outside this session's files and is left to the
   index owner.
9. **Fante filter heuristic** and **picture-task bias** in the primary list (notes §5 items 4,
   8).

Both reviewers and the resolver are AI. No native speaker checked this work.
