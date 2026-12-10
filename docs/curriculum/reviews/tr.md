# Turkish (tr): reviews, resolution and the disagreement log

```gate
language: tr
reviewer_a: workflow reviewA:tr 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:tr 2026-12-09 (pedagogy and completeness)
independent: yes
findings_a: 13
findings_b: 13
applied: 26
rejected: 0
owner_rows: 19
open: 0
resolved_by: session 8 resolver, 2026-12-09; migrated to docs/languages/STANDARD.md §2.6 by the session 8 migration agent, 2026-12-09
evidence_pass: 2026-12-09
evidence_sources_fetched: 14
evidence_sources_unreachable: 5
evidence_tags_upgraded: 15
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Both reviewers were AI.** No native speaker of Turkish checked the author's work, the reviews or
the resolution, and none is promised. Reviewer A (linguistic accuracy) and Reviewer B (learning
design and evidence) were separate agents in separate runs that did not see each other's
findings. They reviewed the map (`tr.md`, then 238 concepts) and the interim notes
(`notes/tr.md`, which then held the completeness table now in the map, the pronunciation notes now
in `phonology/tr.md` and the frequency plan now in `frequency/tr.md`). The resolver checked each
finding on its merits. "Verified" means checked against the resolver's own knowledge [I], Okiri
documents and code [V-doc], or a source opened or a file computed that day [V], [V computed]. No
reference grammar (Göksel and Kerslake, Lewis, Kornfilt), curriculum (Maarif programme, *Yedi
İklim*, Ortak Metin) or TDK text was opened in any pass.

**Migration note.** The reviews were written in the interim format (`notes/README.md` §4) and are
restated here in the STANDARD §2.6 tables with every finding kept (the finding text is the
interim summary; "concept or section" is the interim "Where"). Outcomes: the interim "accepted"
and "partly" both map to **applied**; the part not taken of a "partly" finding is a log row. No
finding was rejected. The only blocker (A1, apologies and attention formulas) was applied in the
map and the notes by the resolver before the migration, so no blocker is outstanding and none ends
as owner. Every open item of the interim verdict (O1–O12 and the open log rows D4, D5, D6, D7,
D12) is now an **owner** row in the log and a judgement call in the map (items 13–24); O11, the
migration itself, is resolved by this file. The interim verdict was **PASS WITH OPEN ITEMS**.
The interim resolution table is kept below the log.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | tr.md; notes/tr.md | map `greetings-politeness`, `polite-requests`, `situational-formulas`; notes §1 | blocker | Apologies and attention-getting are missing, though `cando.a2.interaction` and `cando.a2.online` require apologies. No *özür dilerim*, *pardon*, *kusura bakma/bakmayın*, *affedersiniz*, and no multi-purpose *efendim*. The R1 and G11 rows pass the gap without comment. | applied |
| A2 | notes/tr.md | notes `concessive-clauses` | major | The notes give "*rağmen* with the wrong case (dative)" as the typical error, but *rağmen* governs the dative (*-masına rağmen*). Content written from it would mark the correct case as wrong. | applied |
| A3 | tr.md; notes/tr.md | map rows and implementation list; notes header | major | The map breaks the no-invented-sentences rule: full clauses in `accusative-specific-object`, `hic-and-negative-pronouns`, `passive-il-in`, `nominal-complements-dik-ma`, `post-verbal-elements`, `want-istemek-infinitive`, `weather-vocab`, `body-vocab`, and in this session's `olmak-as-be`. The header allows "two- and three-word chunks", wider than `can-do.md` §3, and the notes header wrongly says there are no example sentences. | applied (see log D5) |
| A4 | tr.md | map `consonant-softening`, both harmony concepts, `everyday-vocab` | major | Vowel elision (*isim*/*ismi*), consonant doubling in Arabic loans (*hak*/*hakkı*), loan disharmony from palatal consonants (*saat*/*saati*) and *nk* → *ng* have no concept in the map, and the harmony descriptions imply a rule with no exceptions. Learners would produce *isimim*, *haki*, *saatı*, *renki*. | applied (see log D3) |
| A5 | tr.md | map `apostrophe-proper-nouns`, `introducing-yourself`, `numbers-time`, `orthography-and-norm-points` | major | The apostrophe rule is too broad: no apostrophe before derivational suffixes (*İstanbullu*, taught in `introducing-yourself`), but one after digits and abbreviations (*5'te*, *PTT'ye*), and abbreviation endings follow the letter names (*TDK'ye*). | applied |
| A6 | tr.md | `temporal-clauses`, `advanced-converbs`, `postpositions-case-governed` | major | "Until" clauses (*-(y)ana kadar*, *-(y)ıncaya kadar*) and "instead of" clauses (*-acağına*, *-mak yerine*) have no home. | applied |
| A7 | tr.md | `question-particle-with-tenses`, `imperative-and-in`, `third-person-imperative-sin`, `adverbs-and-ca` | minor | Missing: alternative questions with two *mi* and *yoksa*; the urging imperative *-sana/-sene*; *olarak*. | applied (see log D1) |
| A8 | tr.md | `conditional-sa`, `passive-il-in`, `aorist-ir-ar` | minor | Imprecise allomorphs in the map: real conditionals are aorist + *-sa* (bare *-sa* is hypothetical or a wish); passive is *-ın* after *l*, not *-n*; aorist *-r* after vowel-final stems is missing. | applied |
| A9 | tr.md; notes/tr.md | map header, A1 placement; notes G2 | minor | "Six cases" in the map leaves out the nominative and counts *-(y)la* instead; the notes count differently. | applied |
| A10 | tr.md | `future-acak`, `spoken-turkish-reductions`, `conditional-sa`, `subject-relative-an`, `temporal-clauses` | minor | Level placement unchecked against the Turkish CEFR-linked inventories (Ortak Metin, TYS). Courses may put the future at A1 and *-sa*, *-ken*, *-(y)an* at A2. The A1 `spoken-turkish-reductions` teaches *gelcem* before the A2 future. | applied (partly: see log D4) |
| A11 | notes/tr.md | notes `comparative-superlative` | minor | "*daha* without the ablative" is given as an error, but *daha* alone is fine when the standard is implicit. | applied |
| A12 | notes/tr.md; notes §3 (now phonology/tr.md) | notes §3, `word-stress-and-exceptions`, `noun-compounds-si` | minor | §3 lacks the [β]/[w] allophone of *v* and first-member compound stress; the es note on *h* is inexact (Spanish *h* is silent, *j* is /x/). | applied |
| A13 | notes/tr.md; notes §3 (now phonology/tr.md); notes §4 (now frequency/tr.md) | notes §2, §3, §4 | minor | The *gidiyom* rank is given as about 245,000 and about 248,000, without saying which is raw. | applied (see log D2) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes/tr.md | notes §2 | major | Mastery evidence covers the lesson path only. 224 of 238 blocks never mention the feed; no block names recall quick checks, Say-it lines or a scene target; many thresholds are bare percentages; pronunciation blocks give no Say-it isolation lines. | applied (partly: see log D6) |
| B2 | tr.md; notes/tr.md | notes blocks; map rows | major | Grammar concepts with recognition-only mastery but not declared recognition only: `post-verbal-elements` (the map says produced), `compound-verbs-iver-adur` (*-ıver* produced), `reduplication`, `diminutives-cik`, `marked-word-order`. | applied |
| B3 | tr.md | map implementation list | major | `everyday-vocab` requires `consonant-softening`, whose notes say it is learnt from the word cards of `everyday-vocab`: the core A1 word set is locked behind a rule learnt from it (`AppStore.arePrerequisitesMet`). | applied (see log D3) |
| B4 | tr.md | map vocabulary table and Sources | major | The map still calls FrequencyWords MIT; the content is CC BY-SA 4.0 (re-checked at the source). The same error is in `docs/languages/tr.md` §2.1 row 8. | applied |
| B5 | tr.md | map header and judgement calls | major | The map still assumes a native reviewer (header, judgement calls 1, 5, 10), against the AI-only rule. | applied |
| B6 | notes/tr.md | notes vocabulary blocks | major | 40 of 43 vocabulary blocks give no frequency band; only 3 give a size; few say what each entry carries. | applied (partly: see log D8) |
| B7 | tr.md; notes/tr.md | notes §1 R4; map feed row | major | R4: only a C1 concept; B2 feed media carry swearing with no stated filter; taboo and pejorative labels (*Almancı*, Law 5816) are not covered. | applied (partly: see log D7) |
| B8 | notes/tr.md; notes §4 (now frequency/tr.md) | notes §4 | minor | Licence claim correct (re-checked). Missing: the "Medium" database-right caveat for server-only use, and an answer to the plan's §1.3 item 6 ("Do not use … raw FrequencyWords"). | applied |
| B9 | tr.md; notes/tr.md; notes §4 (now frequency/tr.md) | map Variety and Sources; notes §4 | minor | The map tags search-result claims [V] (TDK edition, STC terms, YTP, Easy Turkish), and the notes inherit them as [V-doc]. Kenet and Penn licence files now answer HTTP 200. B reproduced the notes' [V computed] figures. | applied |
| B10 | tr.md | `likes-and-dislikes`, `introducing-yourself`, `need-lazim-gerek` | minor | A1 frames use A2 morphology (*severim*, *-lı* origin words, *bana*) without saying they are unanalysed chunks. | applied |
| B11 | tr.md | `imperative-and-in`, `third-person-imperative-sin` | minor | Prohibitions sit under the A2 third-person imperative; the A1 imperative has only positive commands. | applied (see log D1) |
| B12 | notes/tr.md; notes §3 (now phonology/tr.md) | notes G27, `spoken-turkish-reductions`, §3 | minor | The G27 row claims *be* and *ki* under `discourse-particles`, which the concept rows do not list; *gidiyom* raw is 247,516, and neither rank states its fold status. | applied (partly: see log D9) |
| B13 | tr.md | map summary; README index | minor | A1 has 65 concepts (55 for level-up), the heaviest non-script A1; the session added to it without a load analysis. | applied (partly: see log D12) |

Reviewer B confirmed as sound: `validate.py` passes (238; 65/47/47/36/26/17); exactly one notes
block per id, in map order, with matching level and category; all 60 can-dos served; all 103
shared ids present; no prerequisite points upward; the FrequencyWords licence reading in the
notes; every [V computed] figure B reproduced; the BOUN, IMST, Zemberek, TRmorph and CC BY-SA
quotes.

## Disagreement log

The reviewers did not contradict each other outright. The rows cover where their findings
interact, every point where the resolver did not take a finding exactly as proposed (the part not
taken of a "partly"), the open items of the interim verdict (now owner rows), and the migration
changes the reviewers did not see. Owner rows are also in the map's "Judgement calls to verify"
(item numbers given).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | `third-person-imperative-sin` (A7, B11) | Put *-sana/-sene* in `third-person-imperative-sin` or `imperative-and-in` | Keep the third-person id for *-sın*/*-(y)ınız* and move prohibitions to the A1 imperative | Both applied: prohibitions to A1 `imperative-and-in`; *-sana/-sene* in `third-person-imperative-sin` (A2 recognition, casual production from B1) | The two proposals do not conflict | resolved |
| D2 | *gidiyom* rank (A13, B12) | One figure per state | Raw is 247,516, so 245,000 is presumably folded | Re-run: 247,516 raw, 245,142 folded; both states given | B's inference was right [V computed] | resolved |
| D3 | `consonant-softening` (A4, B3) | Widen the concept with more lexical stem rules | Move it after `everyday-vocab` | Both applied | The added rules are word-card data, which fits abstracting the rule from known words | resolved |
| D4 | A1 load and placement (A10 partly, B13) | Consider the future at A1 and *-sa*, *-ken*, *-(y)an* at A2 | A1 is already the heaviest non-script A1 | Neither moved; the *gelcem*-at-A1 inconsistency fixed; candidates recorded both ways | Settled only by reading the Ortak Metin, the TYS specification and *Yedi İklim* A1–A2, plus pilot completion times (map judgement call 16) | owner |
| D5 | Formula labels (A3) | Keep lexicalised formulas tagged as such; replace invented clauses | — | Kept *kolay gelsin*, *hesap lütfen*, *sen ne dersin?*, *doğru mu anladım?*, *bence öyle değil*, *rica etsem*, *verir misiniz?* as formula labels; replaced everything else | Same basis as the Greek review; needs the `can-do.md` owner's ruling on question formulas (map judgement call 23) | owner |
| D6 | Mastery evidence per block (B1 partly) | — | A fixed Evidence line in every block naming item types and counts on both paths | Six category profiles with both paths, referenced from every entry; block thresholds kept and made countable | Feed formats are engine work outside this session; bespoke per-concept counts are the owner's call (map judgement call 14) | owner |
| D7 | Strong language before C1 (B7 partly) | — | A new B1/B2 recognition-only concept, or a stated B2 feed rule plus a wider C1 concept | The feed rule and the wider concept, made recognition only | An earlier concept stays an owner choice (map judgement call 17) | owner |
| D8 | Per-entry vocabulary data (B6 partly) | — | An "Each entry carries" line in every vocabulary block | A default list in profile V, with topic fields in 11 blocks (three more had their own line) | Same information, less repetition *(judgement)* | resolved |
| D9 | G27 claim (B12 partly) | — | The concept rows do not list *be* or *ki* | The notes block did; the map row did not; map row fixed | Half of the overclaim was real and is fixed | resolved |
| D10 | Severity of A1 | Blocker | Not raised | Resolver agrees: blocker (a can-do untaught); fixed in map and notes | `can-do.md` A2 interaction and online rows name apologies [V-doc] | resolved |
| D11 | A4 route | Widen `consonant-softening` or add a new concept | — | Widen, no new id | A new id would add to A1 load (B13) for content that is per-word card data | resolved |
| D12 | B13 re-levelling (partly) | — | Justify the A1 load or list candidates | Both: a load note and the candidates `with-ile-la`, `apostrophe-proper-nouns`, `noun-compounds-si`, `demonstratives-bu-su-o`; nothing re-levelled | Re-levelling without pilot data or the reference inventories would be guesswork (map judgement call 16) | owner |
| O1 | Recognition-only index (B7, B1 residue) | — | — | The index owner adds `strong-language-awareness` and `code-switching-recognition` to the tr recognition-only list in `docs/curriculum/README.md` | Outside the tr files (map judgement call 13) | owner |
| O2 | Feed formats (B1 residue) | — | — | Recall quick checks, Say-it lines and scene targets are engine work; until built only the lesson path proves tr concepts | Outside this session (map judgement call 14) | owner |
| O3 | FrequencyWords wording in the brief (B4 residue) | — | — | `docs/languages/tr.md` §2.1 row 8 and S15 need "content (word lists) CC BY-SA 4.0" | Outside the tr curriculum files (map judgement call 15) | owner |
| O4 | Level placements against the Turkish inventories (A10, B13) | — | — | Read the Ortak Metin, the TYS specification, the Maarif programme and *Yedi İklim*; decide A1 load and the candidates | None of them was opened (map judgement call 16) | owner |
| O5 | R4 feed rule (D7) | — | — | Owner confirms the feed rule or asks for an earlier recognition-only concept | Policy choice (map judgement call 17) | owner |
| O6 | README index row | — | — | `docs/curriculum/README.md` still says 224 (64/41/43/34/25/17); the map now has 240 (65/47/49/36/26/17), 217 counted | This session may not edit the index (map judgement call 18) | owner |
| O7 | Frequency primary and share-alike | — | — | Confirm FrequencyWords `tr_full` (processed) as primary until the pool is ready, and case A or case B | Owner decision (`frequency/tr.md`; map judgement call 19) | owner |
| O8 | Spoken and companion sources | — | — | METU commercial terms for the STC; Leipzig terms read in a browser; BOUN `.conllu` files for the lemma split | Could not be read by script (map judgement call 20) | owner |
| O9 | Unchecked [I] claims | — | — | Suspended-affixation constraints; register notes on the apology formulas; the closed lists of vowel-dropping nouns, doubled-consonant loans and front-ending loans | Need a reference or dictionary (map judgement call 21) | owner |
| O10 | TTS acceptance list | — | — | Build and run the 50-item list against any commercial voice before launch | Not yet built (`phonology/tr.md`; map judgement call 22) | owner |
| O11 | Migration to STANDARD.md | — | — | Done: the five files now follow `docs/languages/STANDARD.md` and the suite runs on them | This file and the migration of 9 December 2026 | resolved |
| O12 | No native review | — | — | Every Turkish label stays [I]; no AI pass opened a reference grammar | AI-only rule of the push (map judgement call 21) | owner |
| M1 | Added concepts (migration) | not seen | not seen | `pluperfect-misti` (B1 grammar, domain `g-anteriority-past`) and `confusable-verbs` (B1 vocabulary, domain `v-confusable-verbs`) added to the map with notes entries | STANDARD §3.3: a domain with no concept that is not n/a needs one; forms [I] (map judgement call 24) | resolved (checked by reviewer C, see Post-migration check) |
| M2 | Re-description (migration) | not seen | not seen | `epistemic-modality` widened with *-mış olacak* (will have done; must have done in speech) for domain `g-future-anteriority` | No concept named the future perfect; [I] (map judgement call 24) | resolved (checked by reviewer C, see Post-migration check) |
| M3 | New wording in notes and phonology (migration) | not seen | not seen | Generic or written **Pitfalls** lines for 108 phrasing, register and vocabulary entries, 16 pronunciation entries and 2 grammar entries; the minimal-pair lines and 16 common-error lines in `phonology/tr.md` | STANDARD §2.2 and §2.3 require every field; each such line is marked "written in the migration" and is [I] (map judgement call 24) | resolved (checked by reviewer C, see Post-migration check) |
| E1 | [β]/[w] allophone of *v* (A12) | Add [β]/[w] | not seen | Evidence pass: the fetched Wikipedia page lists [v], [β̞] and [β] for /v/ and no [w]; the file now gives [β̞]/[β] as [V] and keeps [w] as [I] | A12 stays applied (the allophone exists); only the unsupported [w] is left untagged-verified, see evidence correction 2 | resolved |

## Resolution record (interim, kept)

The interim resolution table, unchanged: finding, decision, what changed, why.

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

**Totals (interim):** 26 findings. 20 accepted, 6 partly (A10, B1, B6, B7, B12, B13), 0 rejected.

**Checks after the interim resolution** [V computed, 9 Dec 2026]: `validate.py` passed with 238
concepts (A1 65, A2 47, B1 47, B2 36, C1 26, C2 17), 215 counted for level-up; the notes had 238
blocks, one per map id, each ending with an evidence profile (G 98, V 43, P 23, F 33, O 37, R 4).

## Post-review changes (migration)

Substantive changes made in the migration of 9 December 2026 that neither reviewer saw (log rows
M1–M3; map judgement call 24):
1. **Two concepts added** to the map, with full notes entries: `pluperfect-misti` (B1 grammar,
   *-mıştı*, domain `g-anteriority-past`) and `confusable-verbs` (B1 vocabulary, *bilmek/tanımak*,
   *getirmek/götürmek*, *ayrılmak/bırakmak*, domain `v-confusable-verbs`). Counts now 240
   concepts (B1 49), 217 counted for level-up.
2. **`epistemic-modality` re-described** to add *-mış olacak* (domain `g-future-anteriority`).
3. **The coverage block** (`## Completeness checklist` in the map), with two `late:` rows
   (`g-reflexive-middle`, `g-relative-basic`) and seven `specific` rows; the interim
   completeness table kept beneath it.
4. **Notes entries** restructured to the five STANDARD fields; new **Pitfalls** lines where a
   block had no error field (generic for 108 phrasing, register and vocabulary entries; written
   per concept for 16 pronunciation and 2 grammar entries); the map's contrast notes copied into
   **Pitfalls**; a **Sources** line per entry.
5. **`phonology/tr.md`**: IPA tables from a secondary source read today (Wikipedia, citing Zimmer
   and Orgun and Göksel and Kerslake), minimal-pair lines for all 23 pronunciation concepts, and
   common-error lines for the 16 that had none.
6. **`frequency/tr.md`**: licence re-read and file re-downloaded today (counts identical,
   checksum pinned); the hand-pinned list taken from `docs/languages/tr.md` §2.2 step 5; band edges
   stated; a compound-counting rule and a feed-ranking paragraph marked as written in the
   migration.
7. **Map judgement calls 13–24** added for the owner rows; map pointers to the old notes §4 and §5
   redirected to `frequency/tr.md` and this file.

No concept id was renamed, removed or re-levelled. `python3 docs/curriculum/validate.py
docs/curriculum/tr.md` passes and `python3 ios/tools/languages/acceptance.py --lang tr` passes
C1–C6 after the migration [V computed, 2026-12-09].

## Post-migration check (reviewer C)

Reviewer C: a third, independent AI checker (workflow post-migration check:tr, 2026-12-09; lens:
linguistic accuracy and evidence honesty), given only the material listed under "Post-review
changes (migration)" (log rows M1–M3, map judgement call 24) and `docs/languages/STANDARD.md` §2.
It did not see the reviewers' runs. No native speaker and no reference grammar: Göksel and
Kerslake, Lewis and Kornfilt were not opened, so every Turkish judgement below is [I] unless
tagged.

**What was checked.** (1) The two added concepts and the re-description: level, prerequisites,
map rows, coverage rows and notes entries. (2) The coverage block rows written in the migration
(all 70 rows read). (3) Pitfalls lines written in the migration: 30 entries read in full, all 16
pronunciation entries, both grammar entries (`stylistic-word-order`,
`orthography-and-norm-points`), `pluperfect-misti`, `confusable-verbs`, `epistemic-modality`, and
9 entries carrying the three generic lines (`discourse-particles`, `introducing-yourself`,
`situational-formulas`, `formal-register`, `strong-language-awareness`, `false-friends`,
`numbers-time`, plus the full id lists of all three generic lines). (4) `phonology/tr.md`: both
IPA tables, the allophone notes and the Sezer-stress statement against Wikipedia "Turkish
phonology" re-fetched today (raw wikitext, HTTP 200) [V, secondary, 2026-12-09]; every minimal
pair of the 23 concept entries. (5) `frequency/tr.md`: the primary, the gate block, the licence
URL re-fetched with curl, the hand-pinned list against its cited source, the band edges, the
compound rule and the feed paragraph.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes/tr.md | `epistemic-modality` | major | The map, the coverage row `g-future-anteriority`, the notes header and log row M2 say *-mış olacak* was added, but the notes entry still had only *-mış olmalı*, *-mış olabilir*, *-mış olsaydı*, *-mış gibi*: the domain claim had no teaching note. | applied: Form, Use and Pitfalls now give *-mış olacak* (will have done; in speech, must have done) [I] |
| C2 | notes/tr.md | `confusable-verbs`, Pitfalls | major | False native-language claim: "es and fr split it differently from Turkish". Spanish *saber/conocer*, French *savoir/connaître* and Portuguese *saber/conhecer* split "know" much as *bilmek/tanımak* do; only en has one verb [I]. | applied: one verb for know is now en only, with es, fr, pt-BR named as positive transfer; *bırakmak* for leaving a place added |
| C3 | notes/tr.md; phonology/tr.md | `connected-speech-reductions`, Common errors and Pitfalls | minor | "final *r* drops (*bi*, *şey*)": *şey* has no *r*, so it is not an example of *r* loss. | applied: examples now *bi* for *bir*, *-iyo* for *-iyor* (both files) |
| C4 | notes/tr.md | `numbers-time`, Pitfalls | minor | The generic vocabulary line (stem changes, case governed, false friends) does not describe the errors of this concept, though its own Form line names them. | applied: concept-specific line from the Form line (*bir* before *yüz*/*bin*, *geçiyor* with accusative against *var* with dative, apostrophe and harmony after digits) [I] |
| C5 | notes/tr.md | `strong-language-awareness`, Pitfalls | minor | The generic register line ("treating a casual or regional form as an error") does not fit a recognition-only strong-language concept. | applied: line on misjudged strength, context-blind reading of group labels such as *Almancı*, and no production, from the Use line [I] |
| C6 | tr.md; notes/tr.md | coverage `g-core-irregular-verbs`; `future-acak` | minor | "Turkish verbs are regular … the irregular part is the closed set of aorist -ir verbs" leaves out *demek* and *yemek*, whose stem vowel rises before *y*-initial endings (*diyecek*, *yiyecek*), and no notes entry taught it. | applied: coverage row and `future-acak` Form name it [I] |
| C7 | tr.md | coverage `g-mood-intro` | minor | "No subjunctive inflection" is too strong: the optative *-(y)a* paradigm is called subjunctive in some descriptions. | applied: "No separate subjunctive paradigm in the Romance sense" |
| C8 | phonology/tr.md | `spoken-turkish-reductions`, Target | minor | Sentence starting in lower case ("recognised from the start") after the merge of the interim fields. | applied |
| C9 | notes/tr.md | Pitfalls of 108 phrasing, register and vocabulary entries | minor | Three generic lines (50 phrasing, 40 vocabulary, 18 register entries; 106 after C4 and C5) are true and honestly tagged "generic", but they name no concept-specific error and no native language, so a lesson writer gets nothing from them that the profile does not already say. | owner: whether concept-specific Pitfalls are written before content is authored for those ids (map judgement call 25) |

**Confirmed sound** (no change):
- `pluperfect-misti`: *-mış* plus past copula, person endings of the *-dı* set, negative *-ma* before *-mış*, use as past before the past; B1 with prerequisites `reported-past-mis` and `copula-past-ydi` is sensible (some courses teach it at A2; no change proposed). Notes entry correct [I].
- `confusable-verbs`: the three pairs and the case frames (*ayrılmak* with *-dan*) are right; B1 and the prerequisites `common-verbs` and `case-governing-verbs` fit [I].
- `epistemic-modality` map row: *-mış olacak* for will have done and, in speech, must have done is right [I].
- The other coverage rows read: no false claim found beyond C6 and C7 (passive allomorphs, causatives, case count, imperative set, comparison, no tense shift, Sezer and compound stress, 29 letters).
- `phonology/tr.md` inventory: the consonant table (including the bracketed [c, ɟ], [ɫ], [ɰ]), the vowel table, the [β]/[w], *k/g/l* fronting, mid *e, o, œ*, /e/ lowering before coda sonorants, *ğ* as /ɣ/ in Zimmer and Orgun, the *kar/kâr* pair and Sezer stress all match the source re-read today [V, secondary, 2026-12-09].
- Minimal pairs: every word pair is two real words differing in one segment or in the stated feature: *kır/kir*, *kıl/kil*, *sınır/sinir*, *on/ön*, *kul/kül*, *son/sön*, *bal/bel*, *cam/çam*, *su/şu*, *ise/işe*, *don/dön*, *kâr/kar*, *hâlâ/hala*, *eti/etti*, and the stress pair *gelme* [I]. Entries that are not segmental pairs (contours, reductions, varieties, loans) say so and use labels.
- Pronunciation Common-errors lines written in the migration: no false native-language claim found other than C3 (French and Mandarin partial positives for *ö/ü*, Hindi geminates and voicing, Spanish penultimate habit, the *mi* contour) [I].
- `frequency/tr.md`: the primary did not change (FrequencyWords 2018 `tr_full`, as reviewed). The licence URL https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md answered HTTP 200 today and its License section reads "MIT License for code." / "CC-by-sa-4.0 for content." [V, 2026-12-09]; the CC BY-SA 4.0 legal code (HTTP 200 today) contains no NonCommercial term and carries the share-alike condition quoted in the file [V, 2026-12-09]. So `primary_licence: CC-BY-SA-4.0`, `commercial_use: yes`, `share_alike: yes` are accurate. The hand-pinned list matches `docs/languages/tr.md` §2.2 step 5 word for word [V-doc]; the band edges are the D5 defaults and are tagged as a judgement; the compound rule and the feed paragraph are tagged as written in the migration.

**Gate counts.** The gate block counts Reviewers A and B and is left as it was (the suite does not
read the counts). Reviewer C: 9 findings, 8 applied, 1 owner (C9, map judgement call 25). Log
rows M1–M3 are now resolved; the reference-grammar check they also asked for stays with map
judgement call 21 (no AI pass opened Göksel and Kerslake).

---

## Evidence pass (sources fetched)

Date 2026-12-09. Method: WebFetch of each cited URL, claims compared with the text returned. The
primary JIPA illustration (Zimmer and Orgun 1992), the reference grammars and the TÖMER / Yunus Emre
inventories could not be read, so their [I] tags stay.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, "Turkish phonology" (secondary, cites Zimmer and Orgun 1999, Göksel and Kerslake 2005, Sezer 1981) | https://en.wikipedia.org/wiki/Turkish_phonology | fetched 2026-12-09 (first 100,000 of 106,493 characters read) | vowel and consonant tables, k/g, l, v, r, ğ allophones, final stress, compound and pre-accenting suffixes, ZO page range, aspiration, circumflex | 9 | 3 |
| 2 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09: "MIT License for code. CC-by-sa-4.0 for content." | licence of the primary source (already [V]) | 0 | 0 |
| 3 | FrequencyWords LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE | fetched: MIT, "Copyright (c) 2016 Hermit Dave" | code licence (already [V]) | 0 | 0 |
| 4 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched: no NC or ND element; §3(a) attribution, §3(b) ShareAlike | share-alike and commercial-use statements (already [V]) | 0 | 0 |
| 5 | Unicode SpecialCasing.txt | https://www.unicode.org/Public/UCD/latest/ucd/SpecialCasing.txt | fetched: `tr` rows for U+0130, U+0049, U+0069 | casing claim (already [V], date refreshed) | 0 | 0 |
| 6 | UD Turkish-BOUN LICENSE.txt | https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/master/LICENSE.txt | fetched: CC BY-SA 4.0 | licence (already [V]) | 0 | 0 |
| 7 | UD Turkish-Penn LICENSE.txt | https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Penn/master/LICENSE.txt | fetched: CC BY-SA 4.0 | licence (already [V]) | 0 | 0 |
| 8 | UD Turkish-Kenet LICENSE.txt | https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Kenet/master/LICENSE.txt | fetched: CC BY-SA 4.0 | licence (already [V]) | 0 | 0 |
| 9 | UD Turkish-IMST LICENSE.txt | https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-IMST/master/LICENSE.txt | fetched: CC BY-NC-SA 3.0 | licence and rejection (already [V]) | 0 | 0 |
| 10 | Zemberek-NLP LICENSE | https://raw.githubusercontent.com/ahmetaa/zemberek-nlp/master/LICENSE | fetched: Apache License 2.0 | licence (already [V]) | 0 | 0 |
| 11 | TRmorph LICENSE | https://raw.githubusercontent.com/coltekin/TRmorph/master/LICENSE | fetched: copyright line "Çöltekin 2011-2015", permission and warranty text, licence not named | "MIT-style notice" (already [V]; consistent) | 0 | 0 |
| 12 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched: pronunciation-assessment tab lists 33 locales, tr-TR absent (tr-TR is in speech-to-text and text-to-speech tables) | "Azure pronunciation assessment does not list tr-TR" (tr.md, phonology) | 2 | 0 |
| 13 | Spoken Turkish Corpus (METU) | https://std.metu.edu.tr/en | fetched: demo "for inspection and non-commercial use by researchers" under a signed User Agreement; "None of the materials may be used for commercial purposes"; demo has 18 recordings, aim one million words | STC terms (tr.md reference list, sources, vocabulary table; frequency table) | 4 | 0 |
| 14 | Easy Turkish | https://www.easy-languages.org/easy-turkish | fetched: names the "Easy Turkish Podcast"; no "Slow News in Turkish: Gündem" | podcast title | 0 | 0 (stays [I]) |
| 15 | Zimmer and Orgun (1992), JIPA 22 (Cambridge Core) | https://doi.org/10.1017/S0025100300004746 and the Cambridge page it redirects to | unreachable: the identifier resolves to a different article (Thai, JIPA 23); no readable copy of the Turkish illustration | inventory tables (taken from source 1 instead) | 0 | 0 |
| 16 | Türkiye Maarif Vakfı programme PDF | https://turkoloji.turkiyemaarif.org/uploads/2024/11/16436c12901a55.pdf | unreachable: HTTP 404 | A1–C1 level placement | 0 | 0 |
| 17 | TDK Yazım Kılavuzu PDF | https://tdk.gov.tr/wp-content/uploads/2025/08/z_-kitaplik-_-Sukru-Haluk-Akalin.pdf | unreachable: PDF body compressed, text not readable; metadata gives no title or edition | edition and circumflex rules | 0 | 0 |
| 18 | Turkish National Corpus | https://www.tnc.org.tr | unreachable: HTTP 403 | size and access terms | 0 | 0 |
| 19 | Leipzig Corpora Collection, Turkish | https://wortschatz.uni-leipzig.de/en/download/Turkish | unreachable: anti-bot proof-of-work page, no licence text | licence | 0 | 0 |

The sources are counted as 14 fetched (rows 1–14, one each) and 5
unreachable (rows 15–19). Not fetched at all: the TÖMER / Yunus Emre *Ortak Metin* and the *Yedi
İklim* books (no URL is cited; no obvious one exists), Göksel and Kerslake, Lewis, Kornfilt (books,
no URL). Their [I] tags stay.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/tr.md | gate `inventory_source` | Zimmer and Orgun (1999) "pp. 154–156" | pp. 154–158 (also added to the map's reference list) | source 1, reference list |
| 2 | phonology/tr.md | Inventory, allophone of *v* | "bilabial [β] or [w] next to rounded vowels (*tavuk*, *dövmek*)" | [v] weakened to [β̞] between vowels with at least one rounded and to [β] before or after a rounded vowel; [w] and the two examples kept as [I] (the page lists neither) | source 1 |
| 3 | phonology/tr.md | Inventory, allophones of *k, g* | "in loans the fronted values also occur next to *a* and *u*" | in loans and proper nouns the palatal and velar values contrast; the circumflex marking is "increasingly archaic" | source 1 |

Downgrades: none. Existing [V] tags whose source was fetched (rows 2–14) all held. Upgrades
(15): phonology: no phonemic diphthongs; *k, g* fronting; *l* clear and velarised; *v*
allophones; *r* devoicing; *ğ* appears only after a vowel; final stress as the default; compound
stress on the first element; pre-accenting *-ma, mi, -ca, -la*, copula; Azure locale claim
(V-doc to V); map: Azure locale claim; STC terms in four places (map reference line, map sources,
map vocabulary table, frequency table). Left [I] on purpose: aspiration being non-contrastive,
yes/no question pitch peak before *mi* (the page itself marks it citation needed), *-ken* stress,
vowel length in loans and the
circumflex as a long-vowel mark (the page does not say so), the eight-vowel harmony grid.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (18 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-tr-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 2 | `tr.md:898` | [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkis… | hold | Turkish phonology raw reference list: Zimmer & Orgun 1999 pages 154–158 |
| 4 | `phonology/tr.md:6` | [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkis… | hold | as [2] |
| 8 | `phonology/tr.md:69` | [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkis… | hold | raw: [β] before or after a rounded vowel; 'Some speakers have only one bilabial allophone' |
| 13 | `phonology/tr.md:115` | [V Wikipedia Turkish phonology, en.wikipedia.org/wiki/Turkis… | hold | raw: final accent disappears when the word is the second part of a compound |
| 15 | `phonology/tr.md:347` | [V Azure Speech language support, learn.microsoft.com/en-us/… | hold | Azure pronunciation-assessment table: 33 locales, tr-TR absent |
