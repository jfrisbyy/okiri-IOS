# isiZulu (zu): review and resolution

**Status:** resolved, session 8 (languages B), 9 December 2026. Standard:
`docs/curriculum/notes/README.md` §4 (interim format; `docs/languages/STANDARD.md` now supersedes it
and the migration is separate work).

**Who checked this work.** Both reviewers were **AI** (Claude). Each worked independently and did
not see the other's findings. The resolver is also AI. **No native isiZulu speaker and no isiZulu
linguist checked the map, the notes or this review, and none is promised.** Where written sources
could not settle a point, it is logged below as open rather than hidden. Reviewer A opened no
external source and tagged every claim [I] (Doke, Poulos & Msimang 1998, Doke & Vilakazi, *Complete
Zulu*, all from memory). The forms the resolver applied on A's word therefore stay [I] and are
marked (verify) in the notes.

**Files reviewed:**
- `docs/curriculum/zu.md`, the map: 215 concepts after the author's 18 additions.
- `docs/curriculum/notes/zu.md`, the notes: 215 blocks.

**What the resolver checked itself today** (rather than taking a reviewer's word):
- `python3 docs/curriculum/validate.py docs/curriculum/zu.md` after every map edit. The final
  result is OK: 215 concepts, 53/48/44/30/23/17 [V computed].
- A script compared the notes blocks with the map's implementation list. It found 215 blocks for
  215 ids, no duplicates, and level, category and order identical to the map [V computed].
- `ios/Okiri/Services/MasteryRule.swift` (`missingProof`, `MasteryEvidenceKind`: recognition,
  recall, productive), `Tuning.masteryRequiresProductiveUse` (true for grammar only), and
  `ConceptTaxonomy.recognitionOnlyIds` (French ids only) [V-doc code]. These confirm the premise of
  B4 and B10.
- `ConceptSelector` was not re-read. The B1 claim about unlocking (a concept opens when all its
  prerequisites are mastered) is taken from Reviewer B and matches the `MasteryRule` header.
- `docs/content-sources/by-language/african-creole.md` §0 and the §12.1 row "ASb isiZulu":
  405 books, 163 approved CC BY plus 129 unapproved CC BY, 31 + 9 CC BY-NC, and 73 with no licence
  string, rated P1 for A1–B1 [V-doc]. This confirms B7.
- `docs/curriculum/README.md` line 251 still reads 52/39/37/29/23/17 = 197 [V-doc]. This confirms
  B12.
- The PulaImvula count (B8: 190 of 926 source files) was **not** recounted by the resolver. It is
  carried as Reviewer B's [V computed].

---

## 1. Reviewer A: linguistic accuracy

**Reviewer A's overall judgement:** the noun classes, concord sets, extensions, locatives, click
inventory and most placements are sound. The A1 demonstrative rule is false, and several core
forms are missing or mis-described. Recommended verdict: FAIL until A1 is fixed, then PASS WITH OPEN
ITEMS. Every claim is [I].

| # | Severity | Finding |
|---|---|---|
| A1 | **blocker** | `demonstratives-zu` says the noun keeps its initial vowel after a first-position demonstrative. The reverse is true: a preposed demonstrative takes the noun without its augment, and the augment stays only when the demonstrative follows the noun. This contradicts `augment-and-vocative-zu`, whose notes hedge "in some uses". |
| A2 | major | The counterfactual in `conditional-uma-ngabe` is built on ngabe + potential. The standard form has ukube in the if-clause and ngabe + a compound form in the main clause, and ngabe alone means 'perhaps'. ukube is absent, so G21 is half covered. |
| A3 | major | `exclusive-ka-not-yet` is placed at B2 although 'not yet' is an A2-level function. The 'never (before)' form -kaze and the emphatic past negative -zange are missing; a stray "-ke (ever)" stands in `auxiliary-deficient-verbs-zu`. |
| A4 | major | The kin possessives are misdescribed: "umama wami" is called a short form. The special forms umame, ubaba, unyoko, uyihlo, unina and uyise are missing, and unyoko also underlies a common insult (`strong-language-awareness`). |
| A5 | major | `imperative-zu`: the example *yiza* should be woza/wozani; vowel-initial stems take y-, not yi-; the -e ending with an object concord is not stated. |
| A6 | minor | Participial concords are wrong in the notes. Class 1 is e- in the participial and a- in the subjunctive; class 3 keeps u-. |
| A7 | minor | The copulative is ng- (not ngu-) before a- and o- nouns, and the pronoun copulatives (yimi, nguwe, nguye…) are missing. |
| A8 | minor | `headline-syntax-zu` says "recent past without its -ile". The attested headlines show the conjoint -we after impersonal ku-, and the disjoint -iwe with a dislocated subject. |
| A9 | minor | 'One' is conflated with -nye 'other'. 'One' with a noun is -dwa or bare prefix + -nye, and counting 'one' is kunye. |
| A10 | minor | The contraction example -fikile/-fike is the conjoint/disjoint alternation, not a contraction. The real contracted forms are -hlezi, -lele, -khathele and -mi, and they express present states. |
| A11 | minor | The locative "o- for u-nouns" is overgeneralised. um(u)- and ubu- nouns take e-; o- is mainly for class 11. |
| A12 | minor | The map calls bh "plain, as English b"; the notes call it a depressor. bh is a depressor (breathy or slack), so the Hindi warning is unclear or backwards. |
| A13 | minor | The map's click-variant list omits the voiced nasal series ngc, ngq, ngx, although its own example *-ngcono* uses it. |
| A14 | minor | The notes say an object concord forces the long present; in fact the usual conjoint/disjoint rule applies. -sebenzisa and -fundisa are called "irregular"; they are lexicalised. |
| A15 | major | Example cells contain self-composed multi-word clauses tagged [I]: *ngihamba kahle*, *ngihambe kahle*, *kwenziwa nguye*, *kunazo zonke*, *thatha isinqumo*. This breaks the no-invented-sentences rule. |
| A16 | minor | Zimbabwean Ndebele is called a separate language in the header but listed as an isiZulu accent in `regional-accents`. |
| A17 | minor | High-tone shift and depressor interaction are missing from the tone notes, and there is no working hypothesis for the question contour. |
| A18 | minor | Four small points. (a) Locative adverbs + pronoun take the possessive pronoun, not ki-. (b) intombazana and intombazane are used inconsistently. (c) -khothama is not only for the king. (d) "-ze for emphasis" is doubtful. |
| A19 | minor | The relative + na- ('who has') is missing from the relatives. |

## 2. Reviewer B: learning design and evidence

**Reviewer B's overall judgement:** the validator passes, there are 215 ids and 215 blocks, the
completeness table is honest, and the evidence tags hold up on re-fetch. Reviewer B re-read the
SADiLaR API licence field, the corpus README and header, CC BY 2.5 ZA §3/§4, the FLEURS and
FineWeb-2 cards, and ZulMorph on PyPI. A recount gave 1,471,594 tokens against the claimed
1,471,565. The licence verdict is correct. The weaknesses are in learning design. No blockers,
seven majors, five minors.

| # | Severity | Finding |
|---|---|---|
| B1 | major | An A1 bottleneck. `present-tense-ya-long-form` asks for 85% free conjoint/disjoint choice, a contrast that is graded only as a soft error. Through the prerequisite gate it blocks negation, questions, the past, `common-verbs` and most of A2. |
| B2 | major | `time-clauses-uma-lapho` hangs off `subjunctive-zu`, although uma + subjunctive is its listed error. Its A2 mastery test also needs the B1 participial paradigm. |
| B3 | major | No block says how a concept earns feed-path evidence. For isiZulu, grammar evidence from the feed needs the ZulMorph segmenter, which is not built, and the notes do not say so. |
| B4 | major | About 14 productive-flagged concepts state recognition-only mastery, which `MasteryRule` will not accept. The grammar ones are `stative-ek`, `extension-stacking`, `headline-syntax-zu`, `reversive-and-other-extensions-zu` and `fine-mood-and-aspect-choice-zu`. The vocabulary ones are `everyday-vocab`, `colors-vocab`, `loanword-adaptation-zu`, `ideophones-zu`, `academic-lexicon`, `news-and-media-vocab`, `weather-vocab`, `technology-internet-vocab` and `rare-and-literary-lexicon`. |
| B5 | major | No concept owns most of each rank band above A1. The themed sizes cover about 310 of 1,000 lemmas at A2, about 370 of 1,000 at B1 and about 490 of 2,000 at B2. |
| B6 | major | `word-division-and-spelling-zu` sits at A2 behind a loanword concept, and its mastery ("formal items written conjunctively from B1") cannot be met at A2. The fading of the S3 aid is tied to no concept. |
| B7 | major | The primary source (NCHLT) is government-skewed, the spoken sources do not exist yet, and the cleared African Storybook isiZulu (163 CC BY approved, P1 for A1–B1) is left out. |
| B8 | minor | The licence verdict is correct, but §4.7's credit string lacks what CC BY 2.5 ZA §4(b) asks for: title, URI, a derivative-work credit and prominence. About 20% of the source files (190 of 926) are the PulaImvula farming magazine, not government documents. |
| B9 | minor | B2–C2 mastery lines are not measurable ("understands news vocabulary", "comprehension", bare percentages), and many C1/C2 blocks are thin. |
| B10 | minor | Pronunciation mastery is set as evidence the app cannot record: "self-comparison", "self-assessed", and click "intelligible production" judged by an ASR with about 28% WER. |
| B11 | minor | The Form line of `descriptive-copulative-zu` (A1) includes relative stems, which are A2. |
| B12 | minor | The `docs/curriculum/README.md` index row is stale (197). No owner or replacement row is named. |

---

## 3. Resolution table

The resolver's checks are [I] where the claim is linguistic: no reference grammar was opened
today, so A's corrections are adopted as the better-supported reading and marked (verify).

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | **accepted** | Map, in the level table and the implementation row: preposed demonstratives take the noun without its augment, postposed ones keep it. Notes: `demonstratives-zu` was rewritten and a typical error added for all six native languages; "in some uses" was removed from `augment-and-vocative-zu`. | The augment concept already said the augment drops after demonstratives, so the map contradicted itself. A's rule is the standard description [I: Doke; PM98]. |
| A2 | **accepted** | `conditional-uma-ngabe` was re-described in the map and notes (uma or uma ngabe + participial; ukube … ngabe + compound; ngabe = perhaps). G21 row in §1 updated. The example cell gained ukube and ngabe. | ukube was absent everywhere, so G21 was half covered. |
| A3 | **accepted** | `exclusive-ka-not-yet` **re-levelled B2 → B1**, with a dated note in the map header, table and row and the can-do changed to `cando.b1.grammar`. The notes block moved to B1. `negative-past-and-future` gained -zange, -kaze and a recognised 'not yet' chunk at A2. The '-ke (ever)' in `auxiliary-deficient-verbs-zu` was corrected to -kaze in the map and notes. §1 G8/G9 rows updated. Counts: B1 44, B2 30; level-up 46/44/42/28/22/15. | B1 rather than A2 because the prerequisite `aspect-sa-se` is B1, so A2 would put a prerequisite above its dependent. The A2 chunk covers the A2 function. |
| A4 | **accepted** | `possessive-pronouns-zu` and `family-vocab` (map and notes) now carry umame/ubaba, unyoko/uyihlo and unina/uyise as citation-form labels. `strong-language-awareness` notes that unyoko-based insults are recognition only. | These are culturally central, and the insult link matters for R4. |
| A5 | **partly** | woza/wozani taught at A1; yi- before monosyllabic stems and y- before vowel stems; OC + stem + -e stated in `imperative-zu` and cross-referenced in `object-concord-chunks`. *yiza* was **kept as a recognised variant**, not removed. | (b) and (c) are accepted in full. For (a), the resolver's own [I] is that yiza is also heard in isiZulu speech, so it is labelled a recognised variant, not "the isiXhosa form". See the disagreement log. |
| A6 | **accepted** | Notes for `subject-concords-zu` (a- subjunctive, e- participial, aka- negative) and `participial-mood-zu` (class 1 e-, class 2 be-, class 6 e-; class 3 keeps u-) corrected. | A is right; the notes contradicted the map's own description of the participial. |
| A7 | **accepted** | `copulative-ngu-yi` (map and notes): ngu- before u- nouns, ng- before a- and o- nouns, yi- before i- nouns; the pronoun copulatives added as labels. | They are the natural A1 answer to ngubani. |
| A8 | **accepted** | `headline-syntax-zu` re-described in the map and notes (conjoint -e/-we after ku-; disjoint -ile/-iwe with a dislocated subject). **Prerequisite added:** `subject-inversion-and-topic-zu`. | The attested forms in the map contradicted its own description. |
| A9 | **accepted** | Notes for `numbers-with-nouns-zu`: 'one' = -dwa or bare prefix + -nye, counting kunye; typical error "omunye for one" added. | It conflicted with `quantifiers-onke-nye`. |
| A10 | **accepted** | Notes for `recent-past-ile`: real contracted perfects (-hlezi, -lele, -khathele, -mi) and the present-state reading; `feelings-vocab` cross-referenced. | |
| A11 | **accepted** | `locative-e-ini` (map and notes): e- for most nouns including um(u)- and ubu- nouns; o- for class 11 and a few others. | |
| A12 | **accepted** | Map row, the inventory note and the hi contrast note: bh is a depressor (slack or breathy-voiced) stop. The hi note now says "closer starting point, not identical, verify". Notes and §3.2 aligned. | The map and notes contradicted each other. |
| A13 | **accepted** | Voiced nasal series ngc, ngq, ngx added to the map's `click-variants-zu` row and to the inventory note. | The notes already had it. |
| A14 | **accepted** | `object-concords-zu` notes: the OC does not trigger -ya-; the usual rule applies. `causative-is`: "irregular" changed to "lexicalised". | |
| A15 | **partly** | Five example cells replaced by morpheme labels (`present-tense-ya-long-form`, `recent-past-ile`, `passive-agent-ngu`, `superlative-zu`, `verb-noun-collocations`); the descriptions of `superlative-zu` and `verb-noun-collocations` re-worded to labels. **Kept:** the open-slot frame *Igama lami ngu-…* in `introducing-yourself` and the proverb *umuntu ngumuntu ngabantu* (already marked "widely cited; verify source"). Single inflected verbs (*ngizohamba*) are kept as paradigm labels, as A allows. | The open frame is a frame label, which the README allows. The proverb is a cited saying, not an invented sentence, and is held to the attested-only rule for proverbs. See the disagreement log (B found no invented sentences). |
| A16 | **accepted** | Map header, `regional-accents` (map and notes) and the notes header: Zimbabwean (Northern) Ndebele is recognised as a closely related, largely mutually intelligible separate language. | |
| A17 | **accepted** | §3.1 gained high-tone shift and depressor blocking and shifting [I, verify]. §3.3 and the map's `question-intonation` gained the working hypothesis (less penultimate lengthening, higher register) [I, verify]. `tone-pairs-recognition` updated in the map and notes. | |
| A18 | **accepted** | (a) `locative-adverbs-kwa-zu`: kwa- + noun or the possessive pronoun. (b) intombazane is the citation form and intombazana a variant (map `diminutive-and-feminine-suffixes-zu`; notes in three places). (c) -khothama is for the king and royal or senior traditional leaders, never for ordinary people (map and notes). (d) -ze removed from `discourse-particles-zu` (map and notes) with a pointer to the deficient verb. | |
| A19 | **accepted** | `relative-clauses-zu` (map and notes): relative concord + coalesced na- ('who/which has'). §1 G19 row updated. | |
| B1 | **partly** | A1 mastery of `present-tense-ya-long-form` re-described as form-level: recognition and recall of the taught chunks on two days plus one productive use. The 85% free-choice bar moved to the mastery evidence of B1 `subject-inversion-and-topic-zu`. Map §5.3 states this. **Not changed:** the prerequisite edges, so `common-verbs` still depends on the -ya- concept. | Lowering the bar removes the bottleneck without touching the graph. The rules allow adding prerequisites, not removing them, and adding `subject-concords-zu` would leave the gate in place. |
| B2 | **partly** | `time-clauses-uma-lapho` A2 mastery is now uma/lapho with the participial taught as chunks for 1sg, 2sg and class 1. The notes state that the subjunctive prerequisite is ordering only and that the full participial set is B1 evidence. **Prerequisite unchanged.** | Same constraint as B1: an edge cannot be dropped. The harm (teaching the wrong mood) is handled in the block. |
| B3 | **partly** | A "Feed path and mastery evidence" section was added at the end of notes §1. It has a per-category table of the feed evidence that counts (recognition or recall), the three `MasteryRule` evidence kinds, and the explicit dependency: until the ZulMorph wrapper (owner `languages/zu.md` §2.2) segments captions, grammar earns evidence on the lesson path only. §5 item 10 records this. **Not done:** a "Feed path:" clause in each of the 215 blocks. | One table states the rule once; repeating it 215 times adds length without information. |
| B4 | **accepted** | Each of the 14 was handled. `rare-and-literary-lexicon` was added to the map's recognition-only list (vocabulary, so no exemption is needed). The 13 others got recall evidence, and grammar ones also one productive use: `stative-ek` (form -ek- in a gap fill), `extension-stacking` (build a two-extension stem), `headline-syntax-zu` (tile order + Text-scene rewrite), `reversive-and-other-extensions-zu` (form 3 reversives), `fine-mood-and-aspect-choice-zu` (transform + Text-scene use), `everyday-vocab` (recall 80%), `colors-vocab`, `loanword-adaptation-zu`, `ideophones-zu`, `academic-lexicon`, `news-and-media-vocab`, `weather-vocab`, `technology-internet-vocab`. | Keeping the grammar concepts productive avoids widening the owner exemption request beyond the two C2 grammar concepts already pending. |
| B5 | **partly** | §4.6 gained an "owned by" table (band size, themed share, residual, carrier) and a **residual rule**: residual lemmas are feed pre-teaching tracked per lemma by `VocabularyModel` with the same evidence kinds, and they do not gate concept mastery. A1's residual goes to `everyday-vocab`. **No new concepts** (`core-lemmas-*`) were added. | New concepts would make level-up depend on thousands of lemmas with no content yet. The residual rule makes ownership explicit. Owner may still add them. |
| B6 | **partly** | Mastery of `word-division-and-spelling-zu` re-described as achievable at A2: segment-the-word at 80% on unseen words, recall of joined concord + stem, and one productive use. "Formal items conjunctive from B1" stays a grading rule. The S3 aid now fades per learner when this concept is mastered (map description, notes §1 S3, §3.6 and the block). **Not done:** a new A1 `reading-long-words-zu`. | The block now says why `alphabet-and-spelling-aloud` plus the always-on segmentation aid carries A1 reading. The A2 placement stands. |
| B7 | **accepted** | §4.2 gained an African Storybook isiZulu row (CC BY 4.0 items only; the 73 without a licence string excluded until hand-checked) as the A1–B2 low-band companion. §4.7's shipped-table rule now includes it. §4.6 gained a **freeze criterion**: no A1–A2 band is frozen on NCHLT alone; it needs NCHLT + FLEURS + ASb, re-ranked once the pool transcripts reach 1.5–2M words. §5 item 11 covers the hand-check of the 73. | Confirmed against `african-creole.md` §12.1 [V-doc]. |
| B8 | **accepted** | §4.7 now has the full credit string: title "NCHLT Clean isiZulu Text Corpus v2.0", licensors, handle URI, the licence URI, and equal prominence. §4.1 and §5 item 3 now read "mostly government documents plus about 20% PulaImvula farming-magazine files", and the lawyer question was extended to third-party content. | The provenance count is Reviewer B's, not recounted by the resolver (stated in §4.1). |
| B9 | **partly** | Measurable mastery lines (item type, threshold, evidence kind) were written for the B2 vocabulary blocks named, `academic-lexicon`, `ceremony-and-custom-vocab-zu`, the three C2 grammar blocks and the two C2 vocabulary or pronunciation blocks. `fine-mood-and-aspect-choice-zu` gained a real "Meaning and use" line and native-language errors, and `izibongo-and-poetic-language` an error line. A **level-wide rule** at the head of C1 gives every C1–C2 phrasing and register block its evidence: recognition 80% + recall of frame labels + one rubric-judged productive use. **Not done:** every C1–C2 block expanded to 3–8 lines. | The level rule makes every C1–C2 mastery line measurable at once. Thin blocks stay an open quality item for the STANDARD.md migration. |
| B10 | **accepted** | `penultimate-stress-zu`: 'which syllable is long' discrimination at 80%. `prosody-for-precision`: contour matching at 80%. `clicks-c-q-x`: three-way discrimination at 80%, with production reported but not required. The same rule was applied to `syllabic-nasals-and-prenasalised-zu`, the only other self-assessed block found. Imitation is labelled practice. | |
| B11 | **accepted** | The Form line of `descriptive-copulative-zu` now covers only the eight adjective stems and se-; relative-stem predicates are whole chunks, analysed at A2. | |
| B12 | **accepted (still open)** | Notes §5 item 2 names the replacement row **53 \| 48 \| 44 \| 30 \| 23 \| 17 \| 215** (after the A3 re-level) and the owner, the session that owns `docs/curriculum/README.md`. Not edited here. | The file is outside this session's files. |

**Tally:** 31 findings. 23 accepted, 8 partly, 0 rejected.

---

## 4. Disagreement log

1. **Invented sentences: A15 against B.** Reviewer B wrote "I found no invented isiZulu
   sentences, only labels and single forms." Reviewer A found five self-composed multi-word
   clauses in the example cells.
   *Outcome:* the resolver sides with A. The five cells are two-word predications or phrases tagged
   [I] with no attestation, which `can-do.md` §3 does not allow, so they were replaced by morpheme
   labels. The open frame *Igama lami ngu-…* and the cited proverb were kept (A did not list them
   either).
   *Open:* a corpus or dictionary lookup of the remaining [I] single forms (map judgement call 2)
   would settle whether any of them is itself unattested.
2. **Where 'not yet' belongs: A3 against the author.** The author placed `exclusive-ka-not-yet` at
   B2; A asked for A2 or B1.
   *Outcome:* the concept moves to B1, and A2 gets a recognised chunk inside
   `negative-past-and-future`. A2 is impossible without dropping the B1 prerequisite `aspect-sa-se`,
   which the rules do not allow.
   *Open:* whether learners need 'not yet' productively at A2. CAPS FAL/SAL content or the
   caption-corpus frequency of -ka- negatives would settle it.
3. **A1 load: A3/A5/A7 against B1.** A adds forms at A1–A2: pronoun copulatives, kin possessives,
   imperative variants and the -zange/-kaze chunks. B warns that A1 is already gated by a hard
   concept.
   *Outcome:* no conflict in substance. A's additions sit inside existing concepts as labels or
   chunks, and B1's fix lowers the A1 bar. A1 grammar stays at 23 concepts.
4. ***yiza* (A5a): partly rejected.** A says *yiza* is the isiXhosa form, or marginal in isiZulu,
   and should give way to woza. The resolver agrees woza/wozani is the form to teach. From its own
   [I], the resolver does not accept that yiza is wrong in isiZulu speech, so it stays as a
   recognised variant.
   *Open:* attestation counts of *yiza* and *woza* in the FLEURS `zu_za` transcripts and the
   caption corpus would settle whether the variant appears in content at all.
5. **Prerequisite edges: B1 and B2 against the editing rules.** B suggested making `common-verbs`
   depend on `subject-concords-zu` and dropping or annotating the `time-clauses-uma-lapho` ←
   `subjunctive-zu` edge. The session rules allow adding prerequisites but not removing them.
   *Outcome:* both are handled by re-describing the mastery evidence; the edges are unchanged.
   *Open:* whether the owner wants the two edges removed. That is an owner decision under the
   "never rename or delete" rule, which strictly covers ids, not edges.
6. **New residual concepts (B5) and a new A1 reading concept (B6): not added.** B offered
   new-concept options for both.
   *Outcome:* the resolver chose the documented alternatives B also offered (the residual rule; the
   aid fading on mastery).
   *Open:* if the owner wants level-up to require residual lemmas, add `core-lemmas-a2-zu` to
   `core-lemmas-b2-zu` later. Adding ids is allowed.
7. **Recognition-only list against productive evidence (B4).** B allowed either route per concept.
   *Outcome:* only `rare-and-literary-lexicon` became recognition-only. `headline-syntax-zu` and
   `reversive-and-other-extensions-zu`, which B called plausible for recognition-only, were kept
   productive so that no new grammar exemption is needed.
   *Open:* whether a tile-order headline item really is a productive use in the app's sense. The
   FE-21 owner's definition of a productive use for grammar would settle it.
8. **Provenance (B8) against the author.** The author wrote "South African government
   publications"; B counted 190 PulaImvula magazine files.
   *Outcome:* the wording was corrected on B's count. The resolver did not recount; this is stated
   in §4.1.
9. **bh and the Hindi note (A12).** The map said "plain bh"; the notes and §3 said "depressor".
   *Outcome:* the map now follows the notes and A.
   *Open:* the exact phonation of bh and whether Hindi bh helps. The isiZulu Second Language
   Learner Speech Corpus audio would settle it.

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

The blocker (A1) is fixed. Every major is applied, either in full or through a documented
alternative, and no finding was rejected outright. The validator passes: 215 concepts,
53/48/44/30/23/17. The notes have 215 blocks in map order.

**Open items:**
1. **No native-speaker or linguist check.** Every isiZulu form and rule added or corrected today
   is [I], marked (verify) where it matters most: the demonstrative and augment rule, ukube …
   ngabe, -zange and -kaze, the kin possessives, the imperative forms, high-tone shift, and the
   question contour. The paid one-off linguist review proposed in `docs/languages/zu.md` §7 is an
   owner decision. It is not assumed.
2. **ZulMorph wrapper** (owner: `docs/languages/zu.md` §2.2). Until it exists, grammar concepts
   earn evidence on the lesson path only (B3).
3. **`docs/curriculum/README.md` zu row** must become 53 \| 48 \| 44 \| 30 \| 23 \| 17 \| 215. The
   owner is the session that owns the index (B12).
4. **Recognition-only grammar exemption** for `izibongo-and-poetic-language` and
   `archaic-and-literary-forms-zu` (FE-21 owner).
5. **Licence follow-ups:**
   - a lawyer check on CC BY 2.5 ZA over government and PulaImvula documents;
   - the foma licence, before bundling ZulMorph;
   - the Leipzig and FrequencyWords licences, read by a human at the source;
   - a hand-check of the 73 African Storybook isiZulu books with no licence string.
6. **Domain weighting and band freeze:** no A1–A2 band is frozen on NCHLT alone (§4.6 freeze
   criterion).
7. **A source for citation-form tone** on pronunciation cards, or derivation from reference audio.
8. **Owner choices left open:** removing the two prerequisite edges (B1, B2); adding
   residual-lemma concepts (B5) or an A1 reading concept (B6).
9. **Thin C1–C2 blocks.** They are covered by the level-wide mastery rule but should be expanded
   in the `docs/languages/STANDARD.md` migration (B9).
