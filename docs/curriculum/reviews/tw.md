```gate
language: tw
reviewer_a: workflow reviewA:tw 2026-12-09 (linguistic accuracy, interim pass)
reviewer_b: workflow reviewB:tw 2026-12-09 (pedagogy and completeness, interim pass)
independent: yes
findings_a: 16
findings_b: 14
applied: 30
rejected: 0
owner: 12
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 9
evidence_sources_unreachable: 3
evidence_tags_upgraded: 3
evidence_claims_corrected: 0
q2_check: 3 sampled, 2 errors, re-checked in full
```

# Twi (tw): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
`docs/languages/STANDARD.md` §2.6. The two reviews and the resolution were run on the interim
files (`docs/curriculum/tw.md` and the interim `docs/curriculum/notes/tw.md`, written to
`docs/curriculum/notes/README.md` §4). The migration moved their content into the five standard
files: map, `notes/tw.md`, `phonology/tw.md`, `frequency/tw.md` and this file. In the tables
below, "file" names where the finding applied at review time and, in brackets, where that text
lives now. Every original finding is kept with its wording; the interim resolution table is kept
in full under "Resolution detail".

**Reviewers.** Reviewer A (linguistic accuracy) and reviewer B (learning design and evidence)
were separate AI agent runs, each given the language's files and the cited references, never
the other's findings. The resolver was a third pass. **No native speaker of Twi and no Akan
linguist checked any of this work, and none is promised.** Where the AI reviewers and the
resolver could not settle a point, it is logged below with status `owner`, not hidden ("open" in
the interim file); every `owner` row is also a numbered item in the map's "Judgement calls to
verify" (items 13–24).

**Outcome counts.** 30 findings (A 16, B 14); all 30 applied (B2, B10 and B11 in part, with the
remainder as `owner` rows 5 and 9); none rejected. No finding was a blocker, so no concept is
marked pending. The interim verdict was "PASS WITH OPEN ITEMS"; the migration turned each open
item into an `owner` row.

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

## Reviewer A (linguistic accuracy)

Reference inventory used: none opened. Judgements were made from the reviewer's knowledge of
Dolphyne 1988, Osam 1994/2004, Boadi 2005, Saah, Kügler's Akan intonation work and the FSI
*Twi Basic Course* order [I]. No CEFR-aligned inventory for Twi exists [I].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | map `consecutive-clauses`, `serial-verbs-basic`, `aspect-choice-in-narrative`, `narrative-consecutive-chains`; notes | major | The consecutive marker is described the wrong way round. After a past first verb every verb carries the past (correct, not an error); consecutive *a-* goes on non-initial verbs after a future, progressive or other non-past first verb. The notes list correct behaviour as an error, and *a-* is never taught at A2. | applied |
| A2 | map, notes | map and notes `past-and-perfect-negation` | major | The description omits the core fact: negative past = *a-* + nasal + root; negative perfect = nasal + root + completive vowel (Asante *-eɛ*). Prefix and suffix swap relative to the positive forms. | applied |
| A3 | map, notes | map `future-negative`, `negation-nasal-prefix`; notes | major | *re-* + nasal is also the ordinary negative progressive; no concept or note says so. | applied |
| A4 | map, notes | map A1 grammar; notes §1 G2/G3 | major | No concept for possession between two nouns (possessor + possessed, no linker, tonal change). | applied |
| A5 | map, notes | map A2/B1 grammar; notes §1 G6/G8 | major | Clause-initial *na* as a past-time marker for states and the progressive is missing. | applied |
| A6 | map, notes | map `question-intonation`, `yes-no-questions`; notes | major | Question melody unspecified; invites an English-style rise. Akan polar questions use a final low or falling pitch with lengthening. | applied |
| A7 | map, notes | map revision note, `posture-verbs-location`, A2 placement notes; notes | major | Raw word-form counts cannot show that *gyina*, *si*, *te*, *hyɛ* are used as posture verbs or that they "dominate" scenes; they are homographs, and the corpus is picture description. | applied |
| A8 | map, notes | map and notes `independent-pronouns` | minor | *ɔno* for things is wrong; *ɛno* (or nothing) for inanimates. | applied |
| A9 | map, notes | map and notes `demonstratives-yi-saa` | minor | *saa* is "so, such, like that", not plain "that"; the distal is *no* after the noun or *ɛno* alone. | applied |
| A10 | map, notes | map `subject-pronoun-prefixes`; notes | minor | 3pl *wɔ-* is written *wo-* before advanced-root verbs, identical to 2sg *wo-*; tone only tells them apart. Grading must know. | applied |
| A11 | map | map `two-level-tones`, `syllabic-nasals` | minor | Downstep missing at A1; syllabic nasals take the place of articulation, not the place, of the next consonant. | applied |
| A12 | notes (now phonology) | notes `yes-no-questions`, §3.4 | minor | The inference "intonation carries most questions" from 8 *anaa* tokens is invalid in a monologue corpus with almost no questions. | applied |
| A13 | map | map example cells | minor | Composed [I] phrases and clauses remain (*wɔ pon no so*, *me bo afu*, *me nua*, *me dea*), and single inflected verbs are punctuated as sentences. | applied |
| A14 | map, notes | map A1 placement notes, `simple-online-posts` | minor | `cando.a1.online` asks for "what they did", but the whole past waits for A2. | applied |
| A15 | map, notes | map `modals-tumi-ese-se`, `verbal-nouns-tw`; notes G12 | minor | Necessity *hia* / *ɛhia sɛ* and learned ability *nim* missing; *adwuma* is not a transparent verbal noun. | applied |
| A16 | map, notes (now phonology) | notes §3.5; map zh-Hans contrast notes | minor | Hindi "aspirate awareness" is no advantage (Twi has no aspiration contrast); "level, not contours" overstates the zh-Hans difference. | applied |

**Reviewer A overall:** core Asante Twi description broadly accurate (copula split, prefixes,
nasal negation, *re-*, *bɛ-*, *rebɛ-*, perfect, serial *ma*/*de*, causative, *sɛ … a*,
*a … no*, focus *na*, greetings, orthography); placements reasonable against FSI and US course
order [I]. Not PASS until A1–A7 are resolved or logged as open, every fix staying [I].

---

---

## Reviewer B (pedagogy and completeness)

Independent licence re-check at the source today: WAXAL README (v2.0.0, 03/2026) gives
University of Ghana Akan ASR and TTS as CC-BY-4.0; HF API gated=False; UGSpeechData DOI page
`license: https://creativecommons.org/licenses/by/4.0/`; CC BY 4.0 legal code wording as quoted.
Mechanical checks: `validate.py` OK (203); one notes block per id in map order; every can-do
served; no prerequisite above its dependent.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes (now frequency) | notes header, §4.2, §4.3 | major | False [V] claim: the MasakhaPOS README has no language list, and the repository does contain `data/twi/train.txt`. Exclusion is still right (NC), but the stated reason is wrong and an inference was tagged [V]. | applied |
| B2 | notes | notes §2 | major | Mastery evidence is not concrete: 8 of 203 blocks mention it; the default omits the D6 rule (recall on a later day, two productive routes for grammar); no feed-path route is named; B1+ "Teach and test" lines are activity names with no scorable criterion. | applied (convention; remainder owner, log 9) |
| B3 | notes | notes `subject-pronoun-prefixes`, `past-completive`, `past-and-perfect-negation`, `optative-subjunctive`, `causative-ma` | major | Tone and ATR are taught after concepts that depend on them (`grammatical-tone` B1, `vowel-harmony-atr` A2); the optative/negative contrast is tone-only, so its productive use cannot be verified by typing or ASR. | applied |
| B4 | notes (now phonology) | notes `proverbs-recognition`, `narrative-consecutive-chains`, §4.2, §3.7 | major | Four places depend on or promise native review ("after native review", "native-corrected sample", "native voice when available", "until a native-rated test set exists"). | applied |
| B5 | map, notes | map example cells; notes `likes-and-dislikes`, `feelings-vocab` | major | The revision note claims invented sentences were removed, but composed [I] strings remain; *ɛyɛ me dɛ* and the feeling chunks are called attested without a source. | applied |
| B6 | notes (now phonology) | notes pronunciation blocks B1–C2 | major | The phonology can-dos B1–C2 are production statements, but every serving concept is listening-only or advisory; `prosody-for-precision` has no attainable evidence. The validator's coverage check hides this. | applied |
| B7 | map, notes | map `simple-online-posts`; notes | major | `cando.a1.online` "what they did" is not reachable at A1; the A1 block points to *ayekoo* from B1. | applied |
| B8 | notes (now frequency) | notes §4.6 | minor | CC BY 4.0 has no §3(b) (that is the BY-SA ShareAlike section); the clause is §3(a)(4). Attribution omits the citation, version and pinned revision. | applied |
| B9 | notes (now phonology) | notes `locative-postpositions`, `family-vocab`, §3.6, `informal-messages` | minor | *ase* ranks 78 (not top 40); *papa* 72 (not top 60); small drift in type, token and *3*-token counts; split not always stated. | applied |
| B10 | notes | notes vocabulary blocks | minor | 36 of 46 vocabulary blocks lack a size target; per-entry data stated once only; 25 blocks are 2 lines long. | applied (convention; remainder owner, log 9) |
| B11 | map | map prerequisites; A1 blocks | minor | `imperatives-tw` waits on negation; `focus-na` waits on relatives though A1 questions use *na*; `negation-nasal-prefix` lacks `syllabic-nasals`; A1 blocks use *firi*, *te*, *ma yɛn-* without marking them as chunks. | applied (edges kept; owner, log 5) |
| B12 | notes | notes §1 S3, P3 | minor | S3 has neither concept nor "N/A: reason"; `vowel-harmony-atr` is word-internal, not connected speech. | applied |
| B13 | notes (now frequency) | notes §4.5, §4.2 | minor | Common Voice used in the A2 band though the MDC terms were not read; African Storybook Asante Twi (CC BY 4.0) left out. | applied |
| B14 | notes | notes passim | minor | Undefined tags and codes (`[V-att WAX via map]`, AGY, OBENG, YANK95); WAX (twi_tts) can be confused with the aka_asr counts. | applied |

**Reviewer B overall:** structure sound and licence correct (CC BY 4.0, commercial use, no
share-alike), with a wrong clause number. FAIL until B1–B7 are resolved or logged as owner
decisions; none needs a concept renamed or removed.

---

---

## Resolution detail

The interim resolution table, kept as the resolver wrote it ("partly" there is "applied" above,
with the remainder in the log). Section numbers refer to the interim notes: §1 is now the map's
Completeness checklist, §2 `notes/tw.md`, §3 `phonology/tw.md`, §4 `frequency/tw.md`, §5 the
`owner` rows below.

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

Every point where the reviewers disagreed, where a reviewer's option was declined, or where an
item could not be closed inside these files. Rows 1–11 are the interim log (its "open" rows are
now `owner`); rows 12–17 are the interim verdict's open items and the interim notes' §5 open
questions that had no log row. No finding was rejected.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | A1 online can-do (A14 against B7) | minor; chunk past at A1 or a placement note | major; chunks or a setting note plus `cando.a2.online` on `past-completive` | Treated as major; chunks at A1 and the A2 can-do link applied. The remaining question (does a US university syllabus put the past at A2?) goes to the owner | Course-order evidence was not opened; map judgement call 13 | owner |
| 2 | Composed [I] strings (A13 against B5) | minor; none ungrammatical as far as A can tell | major; the revision note claimed removal and the cells ship | Treated as major; every listed string replaced and the revision note corrected | `can-do.md` §3 | resolved |
| 3 | Grading note against re-levelling tone (A10, B3) | grading accepts either reading of written *wo-* | re-level `grammatical-tone` to A2 | Both applied | Not a conflict | resolved |
| 4 | Posture-verb evidence (A7 against the author) | word-form counts cannot show posture use | reproduced the counts (B9), did not challenge the inference | Counts stay [V computed]; the functional claim is [I] | Homographs and picture-task bias | resolved |
| 5 | Removing prerequisite edges (B11 against the session rules) | — | drop `negation-nasal-prefix` from `imperatives-tw` and `relative-clauses-a-no` from `focus-na` | Edges kept; teaching order set in the notes; *na* in A1 question words is a chunk | `docs/languages/STANDARD.md` is silent on removing an edge (it rules only on ids and re-levelling); the owner decides; map judgement call 14 | owner |
| 6 | Punctuated greeting and courtesy formulas (B5 scope against the resolver) | — | listed composed clauses and punctuated verb forms | Fixed greeting formulas (*Wo ho te sɛn? Me ho yɛ.*, *Maakye!*, *Agoo! Amee.*) kept as citation formulas, tagged [I] | STANDARD's ground rule allows longer target-language strings only when quoted from a cited source; the formulas are conventional, not invented, but uncited; owner decides (cite, strip punctuation, or keep); map judgement call 15 | owner |
| 7 | MasakhaPOS (B1 against the author) | — | false [V] claim | Settled at the source by the resolver (Twi split exists; NC) | Verified | resolved |
| 8 | Ranks (B9 against the author) | — | ranks drifted | Settled by recount | Verified [V computed] | resolved |
| 9 | Per-block lines against a convention (B2, B10) | — | concrete mastery evidence and vocabulary detail per block | One D6 convention and one size table cover every block; the migration wrote a Teach-and-prove field for every entry from the interim lines; concrete per-concept frames are written with the content | As in the pl resolution; map judgement call 16 | owner |
| 10 | AI-only knowledge behind A1–A6 content | proposed the corrections [I] | did not assess | Resolver agrees with A on each [I]; no one opened Osam, Dolphyne, Kügler or the FSI course | Settled only when an AI reviewer can open those sources; map judgement call 17 | owner |
| 11 | Production evidence for phonology B1–C2 (B6) | did not address | stated the gap | Stated as an owner decision (map "Proving content" 7) | No tone scorer exists; accept receptive evidence or commission a rated tone test set; map judgement call 18 | owner |
| 12 | FE-21 exemption (former verdict open item 3) | — | — | `akuapem-variant-recognition` and `biblical-and-literary-forms-recognition` need the recognition-only exemption; `optative-subjunctive` and `causative-ma` join only if the tone-free productive route is rejected | Owner decision; map judgement call 19 | owner |
| 13 | WAXAL licence metadata (former verdict open item 6; notes §5 item 1) | — | licence correct (CC BY 4.0), clause number wrong (B8, applied) | Akan treated as CC BY 4.0 per the provider tables, re-read 9 Dec 2026 [V]; top-level metadata also lists CC BY-SA 4.0 | One-line confirmation from Google Research or the University of Ghana; lawyer list; map judgement call 20 | owner |
| 14 | Common Voice MDC terms and MasakhaPOS NC use (former verdict open item 6; notes §5 items 10, 11) | — | B13, B1 | Common Voice out of the ranking until the MDC terms are read; MasakhaPOS excluded (NC) | Owner decision or permission request; map judgement call 21 | owner |
| 15 | Index counts in `docs/curriculum/README.md` (former verdict open item 8; notes §5 item 2) | — | — | The index should read 53/46/39/29/23/16 (206) after the migration | Outside this session's files; map judgement call 22 | owner |
| 16 | Fante filter, picture-task bias, prefix analyser validation (former verdict open item 9; notes §5 items 3, 4, 8) | A7 (homographs, picture task) | B9 (recounts) | Documented in `frequency/tw.md` Build and Checks | Needs a better filter, pool transcripts and an AI-reviewer pair on 500 forms; map judgement call 23 | owner |
| 17 | Pitch-line fading and the quantifier re-level (notes §5 items 6, 9; B12) | — | S3 N/A wording (applied) | Pitch line kept on the card; `quantifiers-tw` at A2 | Owner decision on fading; confirm no A2 content assumes B1; map judgement call 24 | owner |

---

## Post-review changes (migration)

Substantive changes made on 9 December 2026 in the migration to the shared standard, which
neither reviewer saw. All Twi claims in them are [I].

1. **Added `confusable-verbs` (B1 vocabulary)** to the map, with a notes entry, because the
   universal domain `v-confusable-verbs` (`STANDARD.md` §3.3) had no concept: *hunu*/*hwɛ*,
   *te*/*tie*, *ka*/*kasa*/*kyerɛ*, *sua*/*kyerɛ*, and bring and take as the serials *de* … *ba*
   and *de* … *kɔ*. Counts 205 → 206; B1 vocabulary 7 → 8; level-up 190 → 191; the notes'
   size-target table gives it about 20 pinned verbs. Glosses to verify (judgement call 17).
2. **`past-state-na`, Use:** one sentence added: with the perfect *a-*, clause-initial *na*
   gives the past before the past [I]. It realises the domain `g-anteriority-past` in the
   coverage block. To verify (judgement call 17).
3. **Coverage block** written from the interim §1 table: 65 domain rows (every §3.3 domain), `shared:false-friends`
   n/a, five `specific` rows; `g-relative-basic` carries a `late:` reason (relatives are B1);
   `g-case-system` is n/a. The interim tables moved verbatim into the map under it.
4. **Notes rewritten to the five-field format.** Pitfalls were written new for the 45
   vocabulary entries and 14 pronunciation entries that had no "Typical errors" line, and
   supplemented for `question-intonation` (from the old hard-contrasts table for pronunciation,
   [I] for vocabulary). Sources fields name the map's
   source codes and example cells.
5. **Phonology:** the IPA consonant and vowel tables were checked against a secondary source
   read today (English Wikipedia "Twi-Fante language", citing Osam 1994 and Schachter 1968)
   [V, secondary]. It describes three tones (H, M, L) with terracing where the map has two
   levels with downstep; both give the same pitch line for teaching, and the choice is
   judgement call 17. Minimal-pair lines are labels; no pair is cited from a dictionary.
6. **Frequency plan:** licence text re-read today at the CC BY 4.0 legal code and the WAXAL card
   (`licence_checked: 2026-12-09 [V]`); the primary is unchanged (CC BY 4.0 is in the allowed
   set). Proposed band edges 500, 900, 1,800, 2,800, 4,500, 6,500, 9,000 *(judgement)*.
7. **Map judgement calls 13–24** added (the `owner` rows above).

---

## Verdict

**PASS (curriculum documents), with owner items.** Every finding of both reviewers was applied;
none was a blocker; no disagreement is open. The owner rows are decisions or checks that cannot
be closed inside these files (sources not openable, licences to confirm, policy choices). The
linguistic corrections rest on AI knowledge only.

Both reviewers, the resolver and the migration are AI. No native speaker checked this work.

---

## Post-migration check (reviewer C)

A third, independent AI pass (workflow checker, 9 December 2026; lens: linguistic accuracy and
evidence honesty) over **only** the material listed under "Post-review changes (migration)".
It did not see reviewers A and B's working, only this file and the five tw files. No native
speaker or Akan linguist was involved; Twi judgements below are AI knowledge [I] unless tagged.

**What was checked.** (1) `confusable-verbs`: map row, level, prerequisites, coverage row and
notes entry. (2) The one sentence added to `past-state-na`. (3) The migration's new Pitfalls:
all 45 vocabulary and 14 pronunciation entries, plus `question-intonation`; and, prioritising
grammar, the Form, Use and Pitfalls fields of all 68 grammar entries as converted in the
migration (well over the 25-entry minimum). (4) `phonology/tw.md`: the consonant, allophone and
vowel tables and the tone statement were compared line by line with the source they cite,
re-fetched today (`https://en.wikipedia.org/w/index.php?title=Twi-Fante_language&action=raw`,
HTTP 200, 9 Dec 2026 [V, secondary]); every Minimal pairs line. (5) `frequency/tw.md`: the
primary, the licence and the version pin, re-fetched today: CC BY 4.0 legal code at
`https://creativecommons.org/licenses/by/4.0/legalcode.en` (HTTP 200; grant wording as quoted;
no NonCommercial or NoDerivatives term) [V]; WAXAL card
`https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md` (HTTP 200; ASR and TTS
provider tables list University of Ghana Akan under `CC-BY-4.0`; top-level metadata lists
`cc-by-sa-4.0` and `cc-by-4.0`; "Current Version: 2.0.0", "Last Updated: 03/2026") [V]; Hugging
Face API revision `5f4d8ca24f2b9d168b2ee545f1febaaff4b40580`, lastModified 2026-09-01, gated
False [V].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `confusable-verbs` Pitfalls | major | The pitfall said learners wrongly use *ka* (say) for "speak a language" and should use *kasa*. That is backwards: *ka* + language name is the usual frame for speaking a language, and *kasa* is "speak, talk" without such an object [I]. Rewritten so the trap is treating *ka* as "say" only | applied |
| C2 | notes | `confusable-verbs` Form | minor | *te* glossed "understand" without the frame; "understand" is *te … ase* [I]. Gloss tightened; commands for bring and take with *fa* … *bra*, *fa* … *kɔ* added as labels (they are the common imperative serials) [I] | applied |
| C3 | map, notes | `confusable-verbs` placement and edges | minor | Checked: B1 matches the domain's latest level (`STANDARD.md` §3.3); prerequisites `common-verbs` (A1), `instrumental-de` and `itive-ventive-prefixes` (A2) exist and are lower; coverage row `v-confusable-verbs` names it; glosses *hunu*/*hwɛ*, *te*/*tie*, *kyerɛ*, *sua*, *de* … *ba*/*kɔ* are right as far as AI knowledge goes [I]. No change | applied |
| C4 | notes | `past-state-na` Use (added sentence) | minor | Checked: *na* with the perfect *a-* for "had done" is the standard description of the Akan past perfect as far as AI knowledge goes [I]; correctly tagged [I] and routed to judgement call 17. No change | applied |
| C5 | notes | `word-building` Pitfalls | major | False claim: it said English speakers build compounds "in English order (modifier first) instead of possessor + possessed". Twi noun compounds are possessor or modifier first (*fie wura*), the same order as English; the transfer error belongs to es, fr, pt-BR (head first) [I]. Rewritten | applied |
| C6 | notes | `places-town-vocab` Pitfalls | minor | "*dwam* and *gua* differ in use" is not right: *gua* (Asante) and *dwa* (Akuapem) both mean market, and *dwam* is "in public" [I]. Rewritten as a variety-recognition trap | applied |
| C7 | notes | `family-vocab` Pitfalls | minor | "Using a bare kin noun without a possessive in address" flags normal usage as an error: bare *maame*, *papa*, *nana* are ordinary vocatives [I]. Moved the trap to reference (talking about a relative) | applied |
| C8 | notes | `colors-vocab` Pitfalls | minor | "Over-using *kɔkɔɔ* for orange and brown" marks native usage as an error: the core term covers red, orange and reddish brown [I]. Reframed as en reading it as red only | applied |
| C9 | notes | `shopping-money-vocab` Pitfalls | minor | The Twi plural *mpɛsewa* was given as the correct form with no attestation; it may be invented. Replaced by a statement that needs no unattested form (plural marking on loans varies; accepted either way) [I] | applied |
| C10 | notes, phonology | `question-intonation` Pitfalls / Common errors | minor | Stray punctuation "a final rise.;" in the supplemented line. Fixed in both files | applied |
| C11 | notes | other new Pitfalls (vocabulary 41, pronunciation 13) and grammar Form/Use/Pitfalls (68) | minor | Spot-checked; no false claim found about Twi or about the native-language errors (e.g. *nua* covering cousins, *wofa* and matriliny, *ɔhemmaa* as queen mother, *Ɔmampanin*, *kaseɛbɔ*, *atenten*, *kɔɔ*/*bra*, *mankɔ*, *merenkɔ*, *ɛnnɛra*/*ɔkyena*). No invented sentences; tags honest ([I] on unchecked claims) | applied |
| C12 | phonology | Inventory tables, allophones, tone | minor | Re-fetched the cited source: the consonant table, the allophones (/k/ [tɕ~cç], /ɡ/ [dʑ~ɟʝ], /kʷ/ [tɕᶣ], /r/ [ɾ, r, ɽ], /w/ [w, ɥ] …), the vowel table and the H/M/L terracing statement match it [V, secondary]. The 22-letter alphabet and the missing *c, j, q, v, x, z* agree with its orthography table. No change | applied |
| C13 | phonology | Minimal pairs (15 entries) | minor | All are labels or same/different instructions, none cited as dictionary pairs, so none is a false pair. The label examples are real words or forms: *kɔ* (go)/*ko* (fight), *me-pɛ*/*me-m-pɛ*, *ɔkɔ*/*odi*, *Kwadwo*, *Adwoa*, *mmienu*/*abien*, *firi*/*fi* [I]. No change | applied |
| C14 | frequency | gate block, Sources, Licence obligations | minor | Primary unchanged (WAXAL `aka_asr`, CC BY 4.0); `commercial_use: yes` and `share_alike: no` are accurate for CC BY 4.0; licence URL, card wording and revision pin re-verified today (above). The top-level `cc-by-sa-4.0` metadata stays owner row 13 / judgement call 20. No change | applied |

**Counts.** 14 rows, 3 of them corrections of false or invented claims (C1, C5, C9), 5 minor
corrections (C2, C6, C7, C8, C10), 6 confirmations with no change. No new `owner` row: the
remaining uncertainty (glosses and the *na* + perfect reading) is already judgement call 17.
No owner row in the disagreement log asked for this check, so none is closed here. The gate
block counts are for reviewers A and B and are unchanged; open stays 0. No id renamed or
removed; no example sentence added.

## Evidence pass (sources fetched)

Evidence pass of 9 December 2026. Sources are the ones the five Twi files cite; each was read for the claims listed.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | English Wikipedia, "Akan language" | https://en.wikipedia.org/wiki/Akan_language | fetched 2026-12-09 | 22-letter alphabet; c, j, q, v, x, z only in loanwords; seven vowel letters; 14-15 vowels, five unwritten nasal vowels; tongue-root harmony; Asante palatalisation and labialisation; three phonemic tones with terracing; 1978 unified orthography | 3 (alphabet in phonology and notes; letters line in map) | 0 |
| 2 | English Wikipedia, "Twi-Fante language" (raw) | https://en.wikipedia.org/w/index.php?title=Twi-Fante_language&action=raw | fetched 2026-12-09 | existing [V, secondary] inventory tags: vowel count, nasal vowels, harmony, palatalisation, alphabet, tone count | 0 (tags already verified) | 0 |
| 3 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | grant, attribution, Adapter's License, database rights, no NC or SA term | 0 (already [V]) | 0 |
| 4 | WAXAL dataset card | https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md | fetched 2026-12-09 | ASR and TTS rows "University of Ghana ... CC-BY-4.0"; version 2.0.0; last updated 03/2026; per-language licence caveat; top-level metadata lists cc-by-sa-4.0 and cc-by-4.0 | 0 (already [V]) | 0 |
| 5 | Hugging Face API, WaxalNLP | https://huggingface.co/api/datasets/google/WaxalNLP | fetched 2026-12-09 | revision 5f4d8ca2..., lastModified 2026-09-01, gated false | 0 (already [V]) | 0 |
| 6 | WALS, Akan (akn) page and Redden et al. 1963 record | https://wals.info/refdb/record/Redden-et-al-1963 | fetched 2026-12-09 | record exists: *Twi basic course*, Redden and Owusu, FSI 1963; the Akan page lists no feature values, only Dolphyne 1988, Schachter and Fromkin 1968, Stewart 1967 as sources | 0 | 0 |
| 7 | MasakhaPOS README and Twi split | https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/README.md | fetched 2026-12-09 | POS data licence CC-BY-4.0-NC; `data/twi/train.txt` has 24,242 lines (counted) | 0 (already [V]) | 0 |
| 8 | Common Voice 17 record | https://huggingface.co/api/datasets/mozilla-foundation/common_voice_17_0 | fetched 2026-12-09 | "Effective October 2025 ... exclusively available through Mozilla Data Collective" confirmed; no licence field; `tw` not listed in the metadata | 0 (already [V]) | 0 |
| 9 | UGSpeechData (DOI redirect to scidb.cn) | https://doi.org/10.57760/sciencedb.22298 | fetched 2026-12-09, title only ("UGSpeechData: A Multilingual Speech Dataset of Ghanaian Languages"); page body not rendered | licence CC BY 4.0 not confirmed by this fetch; the existing [V] tag is left (earlier landing-page read) and stays an owner check | 0 | 0 |
| 10 | Wikipedia "Akan orthography" | https://en.wikipedia.org/wiki/Akan_orthography | unreachable: 404 | alphabet | 0 | 0 |
| 11 | PHOIBLE, Akan | https://phoible.org/languages/akan | unreachable: 404 | phoneme inventory | 0 | 0 |
| 12 | WALS language page (feature values) | https://wals.info/languoid/lect/wals_code_akn | fetched, no feature rows (counted in row 6) | tone, vowel and consonant features | 0 | 0 |

Not fetched (no URL cited or not obvious): JIPA Akan illustration (none exists to cite), Dolphyne 1988, Schachter and Fromkin 1968, Osam, Bureau of Ghana Languages orthography, FSI 1963 text. Their [I] tags stay.

### Corrections and downgrades

No claim was contradicted by a fetched source. One difference is already logged: Wikipedia (both the "Akan language" and "Twi-Fante language" articles) states three phonemic tones (H, M, L) with terracing, where the map teaches two level tones with downstep; the map's analysis and owner item 17 stand, and the claim stays [I]. No tag was downgraded.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| none | | | | | |

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 3 sampled, 2 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (3 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-tw-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `tw.md:132` | [V English Wikipedia "Akan language", https://en.wikipedia.o… | hold | Twi-Fante language raw (Akan language redirects there): 'C, J, Q, V, X and Z are also used, but only in loanwords' |
| 1 | `notes/tw.md:383` | [V English Wikipedia "Akan language", https://en.wikipedia.o… | error | the page gives no letter count; '22-letter alphabet' not stated. Downgraded to [I] |
| 2 | `phonology/tw.md:172` | [V English Wikipedia "Akan language", https://en.wikipedia.o… | error | as [1]; downgraded to [I] |

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- notes/tw.md and phonology/tw.md: '22-letter Akan alphabet' retagged [I]
