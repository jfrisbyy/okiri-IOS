# Turkish (tr): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/tr.md` (the map) and `docs/curriculum/notes/tr.md` (the
teaching notes), as written by the session 8 author (238 concepts, 14 added, 238 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. That is the interim format: `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was checked
against the interim format, and migrating to STANDARD.md is an open item.

**Both reviewers were AI.** No native speaker of Turkish checked the author's work, the reviews
or the resolution, and none is promised. Reviewer A (linguistic accuracy) and Reviewer B
(learning design and evidence) worked independently and did not see each other's findings.
Every Turkish form in the two files is still [I], except where a [V] or [V computed] tag says
otherwise. The resolver checked each finding on its merits. "Verified" below means checked
against the resolver's own knowledge [I], against Okiri documents and code [V-doc], or at a
source opened or a file computed today [V], [V computed]. No reference grammar (Göksel and
Kerslake, Lewis, Kornfilt), curriculum (Maarif programme, *Yedi İklim*, Ortak Metin) or TDK text
was opened in any of the three passes.

---

## 1. Reviewer A: linguistic accuracy

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | **blocker** | Apologies and attention-getting are missing, though `cando.a2.interaction` and `cando.a2.online` require apologies. No *özür dilerim*, *pardon*, *kusura bakma/bakmayın*, *affedersiniz*, and no multi-purpose *efendim*. The R1 and G11 rows pass the gap without comment. | map `greetings-politeness`, `polite-requests`, `situational-formulas`; notes §1 |
| A2 | major | The notes give "*rağmen* with the wrong case (dative)" as the typical error, but *rağmen* governs the dative (*-masına rağmen*). Content written from it would mark the correct case as wrong. | notes `concessive-clauses` |
| A3 | major | The map breaks the no-invented-sentences rule: full clauses in `accusative-specific-object`, `hic-and-negative-pronouns`, `passive-il-in`, `nominal-complements-dik-ma`, `post-verbal-elements`, `want-istemek-infinitive`, `weather-vocab`, `body-vocab`, and in this session's `olmak-as-be`. The header allows "two- and three-word chunks", wider than `can-do.md` §3, and the notes header wrongly says there are no example sentences. | map rows and implementation list; notes header |
| A4 | major | Vowel elision (*isim*/*ismi*), consonant doubling in Arabic loans (*hak*/*hakkı*), loan disharmony from palatal consonants (*saat*/*saati*) and *nk* → *ng* have no concept in the map, and the harmony descriptions imply a rule with no exceptions. Learners would produce *isimim*, *haki*, *saatı*, *renki*. | map `consonant-softening`, both harmony concepts, `everyday-vocab` |
| A5 | major | The apostrophe rule is too broad: no apostrophe before derivational suffixes (*İstanbullu*, taught in `introducing-yourself`), but one after digits and abbreviations (*5'te*, *PTT'ye*), and abbreviation endings follow the letter names (*TDK'ye*). | map `apostrophe-proper-nouns`, `introducing-yourself`, `numbers-time`, `orthography-and-norm-points` |
| A6 | major | "Until" clauses (*-(y)ana kadar*, *-(y)ıncaya kadar*) and "instead of" clauses (*-acağına*, *-mak yerine*) have no home. | `temporal-clauses`, `advanced-converbs`, `postpositions-case-governed` |
| A7 | minor | Missing: alternative questions with two *mi* and *yoksa*; the urging imperative *-sana/-sene*; *olarak*. | `question-particle-with-tenses`, `imperative-and-in`, `third-person-imperative-sin`, `adverbs-and-ca` |
| A8 | minor | Imprecise allomorphs in the map: real conditionals are aorist + *-sa* (bare *-sa* is hypothetical or a wish); passive is *-ın* after *l*, not *-n*; aorist *-r* after vowel-final stems is missing. | `conditional-sa`, `passive-il-in`, `aorist-ir-ar` |
| A9 | minor | "Six cases" in the map leaves out the nominative and counts *-(y)la* instead; the notes count differently. | map header, A1 placement; notes G2 |
| A10 | minor | Level placement unchecked against the Turkish CEFR-linked inventories (Ortak Metin, TYS). Courses may put the future at A1 and *-sa*, *-ken*, *-(y)an* at A2. The A1 `spoken-turkish-reductions` teaches *gelcem* before the A2 future. | `future-acak`, `spoken-turkish-reductions`, `conditional-sa`, `subject-relative-an`, `temporal-clauses` |
| A11 | minor | "*daha* without the ablative" is given as an error, but *daha* alone is fine when the standard is implicit. | notes `comparative-superlative` |
| A12 | minor | §3 lacks the [β]/[w] allophone of *v* and first-member compound stress; the es note on *h* is inexact (Spanish *h* is silent, *j* is /x/). | notes §3, `word-stress-and-exceptions`, `noun-compounds-si` |
| A13 | minor | The *gidiyom* rank is given as about 245,000 and about 248,000, without saying which is raw. | notes §2, §3, §4 |

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | Mastery evidence covers the lesson path only. 224 of 238 blocks never mention the feed; no block names recall quick checks, Say-it lines or a scene target; many thresholds are bare percentages; pronunciation blocks give no Say-it isolation lines. | notes §2 |
| B2 | major | Grammar concepts with recognition-only mastery but not declared recognition only: `post-verbal-elements` (the map says produced), `compound-verbs-iver-adur` (*-ıver* produced), `reduplication`, `diminutives-cik`, `marked-word-order`. | notes blocks; map rows |
| B3 | major | `everyday-vocab` requires `consonant-softening`, whose notes say it is learnt from the word cards of `everyday-vocab`: the core A1 word set is locked behind a rule learnt from it (`AppStore.arePrerequisitesMet`). | map implementation list |
| B4 | major | The map still calls FrequencyWords MIT; the content is CC BY-SA 4.0 (re-checked at the source). The same error is in `docs/languages/tr.md` §2.1 row 8. | map vocabulary table and Sources |
| B5 | major | The map still assumes a native reviewer (header, judgement calls 1, 5, 10), against the AI-only rule. | map header and judgement calls |
| B6 | major | 40 of 43 vocabulary blocks give no frequency band; only 3 give a size; few say what each entry carries. | notes vocabulary blocks |
| B7 | major | R4: only a C1 concept; B2 feed media carry swearing with no stated filter; taboo and pejorative labels (*Almancı*, Law 5816) are not covered. | notes §1 R4; map feed row |
| B8 | minor | Licence claim correct (re-checked). Missing: the "Medium" database-right caveat for server-only use, and an answer to the plan's §1.3 item 6 ("Do not use … raw FrequencyWords"). | notes §4 |
| B9 | minor | The map tags search-result claims [V] (TDK edition, STC terms, YTP, Easy Turkish), and the notes inherit them as [V-doc]. Kenet and Penn licence files now answer HTTP 200. B reproduced the notes' [V computed] figures. | map Variety and Sources; notes §4 |
| B10 | minor | A1 frames use A2 morphology (*severim*, *-lı* origin words, *bana*) without saying they are unanalysed chunks. | `likes-and-dislikes`, `introducing-yourself`, `need-lazim-gerek` |
| B11 | minor | Prohibitions sit under the A2 third-person imperative; the A1 imperative has only positive commands. | `imperative-and-in`, `third-person-imperative-sin` |
| B12 | minor | The G27 row claims *be* and *ki* under `discourse-particles`, which the concept rows do not list; *gidiyom* raw is 247,516, and neither rank states its fold status. | notes G27, `spoken-turkish-reductions`, §3 |
| B13 | minor | A1 has 65 concepts (55 for level-up), the heaviest non-script A1; the session added to it without a load analysis. | map summary; README index |

Reviewer B confirmed as sound: `validate.py` passes (238; 65/47/47/36/26/17); exactly one notes
block per id, in map order, with matching level and category; all 60 can-dos served; all 103
shared ids present; no prerequisite points upward; the FrequencyWords licence reading in the
notes; every [V computed] figure B reproduced; the BOUN, IMST, Zemberek, TRmorph and CC BY-SA
quotes.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map and notes `greetings-politeness`: *pardon*, *affedersiniz* (excuse me, attention), *efendim* (phone, being called, "sorry?"), with register notes and an en/es/fr/pt-BR error (*özür dilerim* to get attention). Map and notes `polite-requests`: *özür dilerim*, *kusura bakma* (sen) / *kusura bakmayın* (siz), replies *önemli değil*, *sorun değil*, *estağfurullah* (recognition). Notes R1 and G11 rows updated. | Verified [I]: these are core A1–A2 formulas, and `can-do.md` A2 interaction and online rows name apologies [V-doc]. A blocker is correct: a can-do was left untaught. |
| A2 | accepted | Notes `concessive-clauses`: Form states that *rağmen* takes the dative (*-ma* + possessive + dative); the error is now the nominative or ablative, or the dative lost (*-ması rağmen*). | Correct [I]; the old note would mark the right form wrong. |
| A3 | accepted | Invented clauses replaced by labels in 18 map rows (both the table and the implementation list): the nine A3 names plus `var-and-yok`, `having-benim-var`, `need-lazim-gerek`, `directions-vocab`, `everyday-transactions`, `aorist-ir-ar`, `reported-past-mis`, `comparative-superlative`, `feelings-vocab` (*canı sıkılmak* as a citation form). Header policy narrowed to `can-do.md` §3 (lexicalised formulas only as multi-word labels); the chunk list in "Teach suffix chains" uses *-ım var* style labels. Notes header corrected. | Verified against `can-do.md` §3 [V-doc]. The resolver extended the sweep beyond A's list to every clause it found. Formulas kept as labels: see D5. |
| A4 | accepted | Map and notes `consonant-softening` widened (display name now "Stem changes: softening, dropped vowels, doubling"; id unchanged): *nk* → *ng*, the closed list of vowel-dropping nouns, the doubled consonants of Arabic loans, all carried on the word card. Both harmony concepts: loans with a palatal *l, k, t* take front endings. `everyday-vocab` entry data and profile V include the forms. | Correct [I]. Widening rather than a new id: both are allowed, and the rules are lexical card data that belong with softening (D3). |
| A5 | accepted | Map and notes `apostrophe-proper-nouns` rewritten as A proposed; `orthography-and-norm-points`, `numbers-time` (*5'te*) and `introducing-yourself` (no apostrophe before *-lı*) aligned; map orthography line and notes S1 row updated. | Correct per TDK practice as known [I]. |
| A6 | accepted | `temporal-clauses`: *-(y)ana kadar*, *-(y)ıncaya kadar*. `advanced-converbs`: *-acağına*, *-mak yerine*, *-maktansa* (recognition). Notes G18 row. | Correct [I]; frequent B1–B2 items. |
| A7 | accepted | `question-particle-with-tenses`: alternative questions with two *mi* and *yoksa* (with an error note on *veya*/*ya da*). `third-person-imperative-sin`: *-sana/-sene* (recognised A2, produced in casual tasks from B1). `adverbs-and-ca`: *olarak*. | Correct [I]. |
| A8 | accepted | Map `conditional-sa` (aorist + *-sa* real; bare *-sa* hypothetical, wishes), `passive-il-in` (*-ın* after *l*), `aorist-ir-ar` (*-r* after vowel-final stems). The notes already had the last two right. | Correct [I]; the map descriptions feed the in-app concept text. |
| A9 | accepted | Map header and A1 placement: six cases (nominative, accusative, dative, locative, ablative, genitive) plus instrumental/comitative *-(y)la*, which grammars treat as a clitic postposition or a seventh case. Notes G2 row matches. | Correct [I]. |
| A10 | partly | *gelcem* removed from the A1 `spoken-turkish-reductions` (map and notes); the contracted future now comes with `future-acak` at A2. The Ortak Metin and the TYS specification added to the map's references and Sources as [I: not opened]. Judgement call 2 records the future, *-sa*, *-ken* and *-(y)an* as candidates for moving down. `future-acak` stays at A2. | The internal inconsistency was real and is fixed. Moving the future to A1 would add to an A1 band B13 already calls too heavy, and A's placement evidence is [I]; see D4. |
| A11 | accepted | Notes `comparative-superlative`: the error is a stated standard without *-dan*, or a separate "than" word; *daha* alone is fine. | Correct [I]. |
| A12 | accepted | Notes §3: [β]/[w] allophone of *v* (ASR and TTS must accept it); compound stress on the first member, also in `word-stress-and-exceptions` (map and notes) and `noun-compounds-si`; es note reworded. TTS acceptance list (§5 item 11) widened. | Correct [I]. |
| A13 | accepted | Re-run today on `tr_full.txt` [V computed]: *gidiyom* 247,516 raw, 245,142 after the *İ* fold; *gelcem* 322,137 raw, 318,716 folded (ties ordered as in the file). Both states given in §2, §3 and §4. | The two figures were the two states, unlabelled. |
| B1 | partly | Notes §2 has a new "Mastery profiles" table (G, V, P, F, O, R) giving lesson and feed evidence for each, built on the two-day recognition, recall and production rule, with the feed's new formats (recall quick checks, ≥ 3 Say-it lines with spoken variants accepted, scene targets) and Say-it isolation lines for pronunciation. All 238 blocks end "Evidence: profile X". Every bare percentage now reads "N% of at least M items over two days"; `checking-understanding` has a countable criterion. | The gap was real. Category profiles referenced from each block meet the standard without 238 bespoke clauses; the feed formats are not built yet, so the feed still cannot prove a concept (D6). |
| B2 | accepted | `post-verbal-elements`, `compound-verbs-iver-adur` (*-ıver*), `reduplication`, `diminutives-cik`: a productive criterion (2 typed or Say-it productions, counted separately, two days). `marked-word-order`: reorder items count as production (2 correct). None made recognition only. | Correct: the grammar rule needs one productive use, and the map promises production for the first two. |
| B3 | accepted | `everyday-vocab` has no prerequisite; `consonant-softening` now requires `buffer-consonants` and `everyday-vocab`. `validate.py` passes. | Verified: the notes said the rule is learnt from those words, and prerequisites gate unlocking [V-doc: B's citation of `AppStore.swift`]. |
| B4 | accepted | Map vocabulary table and Sources: code MIT, content (word lists) CC BY-SA 4.0, pointing to notes §4. Notes §5 item 13 asks the brief's owner to fix `docs/languages/tr.md` §2.1 row 8 and S15. | Verified [V-doc: `docs/languages/tr.md` line 122 reads "FrequencyWords code MIT [V S15]"]; the README wording was read at the source by both the author and Reviewer B. |
| B5 | accepted | Map header, judgement calls 1, 5 and 10 reworded as AI-only checks against named references, with unresolved items going to notes §5. | Correct: AI-only rule of the push and `notes/README.md` §2. |
| B6 | partly | Each of the 43 vocabulary blocks has a size and a band (or "placed by can-do"); notes §4 has a "Concept sizes per level" table with the remainder of each increment routed through the vocabulary model. The per-entry data is a default list in profile V; 11 blocks add topic-specific fields and 3 already had their own entry line (stress on place names, case governed, loan tags). | Sizes and bands as asked. Per-entry data as a profile default rather than a line in every block, because the fields are the same for most sets (D8). |
| B7 | partly | B's second option, extended: `strong-language-awareness` re-described (pejorative group labels such as *Almancı*, taboo reference including Law 5816) and marked recognition only; R4 row states a feed rule (strong-tagged clips filtered until the concept is unlocked; mild-tagged clips from B2 with a strength card; A1–B1 filter both). No new concept. | Verified [V-doc: `docs/languages/tr.md` §6 lines 374, 397]. A new B1/B2 concept stays an owner choice (D7). |
| B8 | accepted | Notes §4: the database-right caveat (band only per clip, capped; case B if ranks accumulate) and a paragraph answering plan §1.3 item 6 (the processed list is not "raw FrequencyWords"). | Verified [V-doc: `vocabulary-frequency-plan.md` §1.2 line 151, §1.3 item 6]. |
| B9 | accepted | Map: the TDK edition, the *de/da* spelling source, STC, TDK, YTP, Maarif PDF and Easy Turkish claims retagged [I, from search results; not opened], in the text and in Sources. Notes §4: STC terms quoted as unverified. Kenet and Penn `LICENSE.txt` re-fetched today, HTTP 200, "The treebank is licensed under the Creative Commons License Attribution-ShareAlike 4.0 International." [V; URLs in notes §6]. | Evidence-tag rule (`notes/README.md` §2). |
| B10 | accepted | Notes `likes-and-dislikes` (*severim*), `introducing-yourself` (*-lı*, *yaşında*), `need-lazim-gerek` (*bana*): "taught as a fixed chunk; the A2 morphology is not scored here". | Correct. |
| B11 | accepted | `imperative-and-in` (A1) now includes the negative *-ma/-me* for *sen* and *siz*; `third-person-imperative-sin` keeps *-sın/-sınlar*, *-(y)ınız* (*-mayınız*) and gains *-sana/-sene*. G11 row updated. | Correct: A1 listening needs "don't". |
| B12 | partly | The map `discourse-particles` description now names sentence-final *ya*, *be* and *ki*; G27 note updated. *gidiyom* fixed as under A13. | The notes block already listed *be* and *ki*; only the map row lacked them, so the overclaim was half true. |
| B13 | partly | Notes §5 item 14: a load note (why 55 counted A1 concepts can stand: small regular rules met together in chunk lessons) and the re-levelling candidates (`with-ile-la`, `apostrophe-proper-nouns`, `noun-compounds-si`, `demonstratives-bu-su-o` beyond chunks) for the owner. Nothing re-levelled. | Re-levelling without pilot data or the reference inventories would be guesswork; the owner decides (D4). |

**Totals:** 26 findings. 20 accepted, 6 partly (A10, B1, B6, B7, B12, B13), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/tr.md` passes: 238 concepts (A1 65, A2 47, B1 47, B2 36, C1 26, C2 17), "ids unique, prerequisites resolve, none above its dependent, no cycles, can-dos covered, bullets match". 215 counted for level-up, unchanged.
- The notes have 238 blocks, one per map id; no id missing or extra; every block's level and category match the map; every block ends with an evidence profile (G 98, V 43, P 23, F 33, O 37, R 4).
- No id was added, renamed, removed or re-levelled in this pass. One display name changed (`consonant-softening`).

---

## 4. Disagreement log

The reviewers did not contradict each other outright. The entries cover where their findings
interact and every point where the resolver did not take a finding exactly as proposed.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | `third-person-imperative-sin` (A7 vs B11) | A: put *-sana/-sene* in `third-person-imperative-sin` or `imperative-and-in`. B: keep the third-person id for *-sın*/*-(y)ınız* and move prohibitions to the A1 imperative. | Both applied: prohibitions to A1 `imperative-and-in`; *-sana/-sene* in `third-person-imperative-sin` (an A2 recognition item, casual production from B1). **Settled.** |
| D2 | *gidiyom* rank (A13, B12) | A: one figure per state. B: raw is 247,516, so 245,000 is presumably folded. | Re-run: 247,516 raw, 245,142 folded; B's inference was right. **Settled.** |
| D3 | `consonant-softening` (A4 vs B3) | A widens the concept with more lexical rules; B moves it after `everyday-vocab`. | Both applied. The added rules are card data, which fits abstracting the rule from known words. **Settled.** |
| D4 | A1 load and placement (A10 vs B13) | A: consider moving the future to A1 and *-sa*, *-ken*, *-(y)an* to A2. B: A1 is already the heaviest non-script A1. | Neither moved; the inconsistency (*gelcem* at A1) fixed; candidates recorded both ways. **Open:** settled by reading the Ortak Metin level descriptors, the TYS specification and the *Yedi İklim* A1–A2 contents, plus pilot completion times for A1. |
| D5 | Formula labels (A3) | A: keep lexicalised formulas tagged as such; replace invented clauses. Resolver: kept *kolay gelsin*, *hesap lütfen*, *sen ne dersin?*, *doğru mu anladım?*, *bence öyle değil*, *rica etsem*, *verir misiniz?* as formula labels; replaced everything else. | **Settled** *(judgement)*, on the same basis as the Greek review (D4 there). **Open** only if the `can-do.md` owner rules that question formulas also count as sentences. |
| D6 | Mastery evidence per block (B1, partly) | B: a fixed Evidence line in every block naming item types and counts on both paths. Resolver: six category profiles with both paths, referenced from every block; block thresholds kept and made countable. | **Partly settled.** **Open:** whether the owner wants bespoke per-concept counts; and the feed formats (recall quick checks, Say-it lines, scene targets) are engine work outside this session, so the feed path cannot prove any tr concept until they exist. |
| D7 | R4 route (B7, partly) | B: a new B1/B2 recognition-only concept, or a stated B2 feed rule plus a wider C1 concept. Resolver: the feed rule and the wider concept, made recognition only. | **Open (owner):** confirm the feed rule or add an earlier concept (notes §5 item 5). The recognition-only flag needs the index entry (O1). |
| D8 | Per-entry vocabulary data (B6, partly) | B: an "Each entry carries" line in every vocabulary block. Resolver: a default list in profile V, with topic fields in 11 blocks (three more already had their own entry line). | **Settled** *(judgement)*: same information, less repetition. |
| D9 | G27 claim (B12, partly) | B: the concept rows do not list *be* or *ki*. Resolver: the notes block did; the map row did not. | Map row fixed. **Settled.** |
| D10 | Severity of A1 | A: blocker. B did not raise it. | Resolver agrees it is a blocker (a can-do untaught) and fixed it. **Settled.** |
| D11 | A4 route | A: widen `consonant-softening` or add a new concept. Resolver: widen, no new id. | **Settled.** A new id would add to A1 load (B13) for content that is per-word card data. |
| D12 | B13 re-levelling | B: justify or list candidates. Resolver: both, no change. | **Open (owner)**, settled by pilot data (see D4). |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker is open: A1 (apologies and attention formulas) is fixed in the map and the notes.
Every major was fixed in the two tr files. Two majors leave residues outside this session's
files, which is why the verdict is not a plain PASS: the engine honours "recognition only" only
once the ids are on the index list (B7, B1), and the feed path cannot prove any concept until the
new feed formats are built (B1).

**Open items:**
1. **O1 (B7, B1 residue).** The index owner adds `strong-language-awareness` and `code-switching-recognition` to the tr recognition-only list in `docs/curriculum/README.md` (beside `colloquial-grammar-recognition` and `archaic-and-ottoman-forms-recognition`).
2. **O2 (B1 residue, D6).** Feed formats (concept-tagged recall quick checks, Say-it lines, Talk/Text scene targets) are engine work; until built, only the lesson path proves tr concepts. Whether to set bespoke per-concept counts is the owner's call.
3. **O3 (B4 residue).** `docs/languages/tr.md` §2.1 row 8 and S15 still say "FrequencyWords code MIT" without "content CC BY-SA 4.0".
4. **O4 (A10, B13, D4, D12).** Check the level placements (future, *-sa*, *-ken*, *-(y)an*, the session's new A2 concepts) against the Ortak Metin, the TYS specification, the Maarif programme and *Yedi İklim*, none of which was opened; decide on A1 load and the re-levelling candidates.
5. **O5 (D7).** Owner confirms the R4 feed rule or asks for an earlier recognition-only strong-language concept.
6. **O6.** The README index row for tr still says 224 concepts (64/41/43/34/25/17); the map has 238 (65/47/47/36/26/17), 215 counted.
7. **O7.** Owner confirms FrequencyWords `tr_full` (processed) as the primary published source now, and case A or case B for share-alike (notes §5 items 1–2, §4 caveat).
8. **O8.** Spoken sources: METU commercial terms for the Spoken Turkish Corpus; Leipzig terms read in a browser; BOUN `.conllu` files for the lemma-split table.
9. **O9.** [I] claims still unchecked against a reference: suspended-affixation constraints; the register notes on the apology formulas; the closed lists of vowel-dropping nouns, doubled-consonant loans and front-ending loans (to be taken from a dictionary when word cards are built).
10. **O10.** Build and run the 50-item TTS acceptance list (notes §5 item 11).
11. **O11.** Migrate to `docs/languages/STANDARD.md` (session 7); this review used the interim format.
12. **O12.** There is no native review. Every Turkish label is [I], and none of the three AI passes opened a reference grammar.
