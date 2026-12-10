# Arabic (ar): reviews and disagreement log

```gate
language: ar
reviewer_a: workflow reviewA:ar 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:ar 2026-12-09 (learning design, evidence and frequency licence)
independent: yes
findings_a: 13
findings_b: 10
applied: 23
rejected: 0
owner_findings: 0
owner_rows: 13
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 15
evidence_sources_unreachable: 1
evidence_tags_upgraded: 11
evidence_claims_corrected: 2
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/ar.md`
(the map) and the interim `docs/curriculum/notes/ar.md` (teaching notes, completeness table,
pronunciation section and frequency plan), as the author left them: 233 concepts, 233 notes
blocks, `validate.py` OK. The review was run in the interim format
(`docs/curriculum/notes/README.md` §4) and migrated the same day to `docs/languages/STANDARD.md`
§2.6. Where a finding was about a section that has since moved, the file column names where it
lives now: the old notes §1 is the map's `## Completeness checklist`, the old §3 is
`phonology/ar.md`, the old §4 is `frequency/ar.md`.

**AI only.** Both reviewers and the resolver are AI. **No native speaker of Arabic (Egyptian or
any other variety), no Arabic linguist and no Arabic teacher checked any of this work, and none
is promised.**

**Independence.** Each reviewer was a separate agent run, given only the language's files and the
cited references, never the other's findings. Reviewer A (linguistic accuracy) opened no source;
every grammar reference it cites (Ryding 2005, Abdel-Massih et al., Woidich 2006, Watson 2002,
Hinds & Badawi 1986) is [I], and so are the resolver's checks of its linguistic claims. Reviewer B
(learning design, evidence and the frequency licence) re-read the FineWeb-2 card, the ODC-By 1.0
text and the Common Crawl Terms of Use at the source [V, per its report] and spot-checked the
MASC, CAMeL Tools, calima and SAMA tags as honest; Leipzig's usage page is honestly marked unread.

**Resolution.** A third pass (resolver) checked each finding on its merits: against its own
knowledge [I], Okiri documents and code [V-doc: `ConceptTaxonomy.swift` l.36, `productive` is the
default; `languages/ar.md` §2 and §2.1; `non-latin-foundation.md` §6.2; `curriculum-map.md` §8],
or computed from the repository [V computed]. Every Arabic form in the files, including the labels
the resolver added, is [I].

**Interim verdict: PASS WITH OPEN ITEMS.** No finding was a blocker; the ten majors (A1–A5,
B1–B5) were fixed in the two files, B2 and B3 in part (the remainder is owner row OW4). After
resolution the map had 234 concepts (1 added, 1 re-levelled, 1 re-filed, 2 prerequisite edges
removed for B7 and 1 for A2) and the notes 234 blocks. Counts in the gate: 23 findings, all 23
`applied` (20 in full; A13, B2 and B3 in part with the remainder logged), 0 rejected, 0 with
outcome `owner`. The migration (below) added four concepts, so the map now has 238.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | ar.md; notes/ar.md | script track; `script-long-vowels` | major | No concept covers hamzat al-wasl (ٱ) or the dagger alif: learners who pass the reading gate will misread هذا, هذه, ذلك, لكن, الله, هؤلاء and say the article vowel and the i- of ابن, اسم, اثنان, Forms VII–X and imperatives after a preceding word; `script-long-vowels` implied long aa is always written with ا. Fix: new A1 concept `script-dagger-alif-and-wasla`, prerequisite of `script-reading-fluency`; `script-long-vowels` re-described; notes, completeness rows and connected-speech notes updated. | applied |
| A2 | ar.md; notes/ar.md | `bare-imperfect-uses`, `wanting-and-can-egy` | major | Level inversion: `bare-imperfect-uses` was B1, but A1 and A2 concepts grade the bare imperfect, and the B1 concept depended on `modals-extended-egy`. Fix: re-levelled B1 → A1 (prerequisite `present-tense-egy`; the `modals-extended-egy` edge removed), and made a prerequisite of `wanting-and-can-egy`, `modals-extended-egy`, `prohibitions-and-lets-egy` and `time-clauses-lamma` (log D2). | applied |
| A3 | notes/ar.md | `hypothetical-conditionals-egy` | major | The notes listed "ha- in the result clause" as an error, but kaan + ha- imperfect is a standard, very frequent Cairene result frame; grading would mark a correct form wrong. Fix: kaan + ha-, kaan + perfect and kaan + bi- all accepted; errors now bare ha- without kaan and omitting kaan (frequency claim: OW6). | applied |
| A4 | ar.md; notes/ar.md; phonology/ar.md (old notes §3) | `sun-and-moon-letters` | major | The sun-letter description left out ث ذ ل and said nothing of Cairene ج or optional ك ق; notes and map disagreed. Fix: the 14 sun letters plus Cairo ج and optional ك ق in map, notes and phonology. | applied |
| A5 | ar.md | Example-forms column | major | Example forms that are full clauses because Egyptian drops subject pronouns (عايز قهوة, مش عارف, ما كتبتش, ما شفتهوش, لن يذهبَ، لم يذهبْ, الراجل اللي شفته, لما وصلت، قبل ما تمشي, بنت حلوة); single inflected words borderline. Fix: eleven cells relabelled; header states the allowed label types; single-word paradigm cells and fixed formulas kept (log D1, OW8). | applied |
| A6 | ar.md; notes/ar.md; phonology/ar.md | `qaf-jim-and-interdentals` | minor | Cairene ظ given only as emphatic z (everyday words have emphatic d); ث→s and ذ→z are mainly learned-word values. Fix: everyday/learned values in map, notes and the phonology correspondence table. | applied |
| A7 | ar.md; notes/ar.md; phonology/ar.md | `vowel-length`, `word-stress-egy` | minor | Cairene long vowels occur only under stress; the stress example showed the same word twice. Fix: stress-bound length; the Cairene weight rule; example madrása against mádrasa. | applied |
| A8 | ar.md; notes/ar.md | `msa-reading-aloud-pausal`, `msa-standard-sounds` | minor | The A2 pausal concept required q, th, dh, taught by the B1 concept that depends on it. Fix: A2 models MSA sounds and accepts Egyptian values; mastery is pausal endings and wasla elision (log D3). | applied |
| A9 | notes/ar.md; ar.md | `weak-verbs-egy`, `likes-and-dislikes`, `reformulating`, `sequencing-a-story`, `clothing-vocab` | minor | Wrong labels (shufit for shuft; ana la2 glossed "me neither"; ba-ma3na aakhar; faga2; qamiiS asked as Egyptian). Fix: all five corrected. | applied |
| A10 | ar.md; notes/ar.md | `msa-passive-and-participles`, `msa-suffix-pronouns` | minor | Internal passive described but periphrastic تمّ given as example; object -nii missing. Fix: both passives described; -nii added. | applied |
| A11 | phonology/ar.md (old notes §3) | Varieties (hard contrasts es, zh-Hans) | minor | The es note was muddled (no phonemic /z/; Peninsular θ and [ð] help with ث ذ); the zh-Hans b/p point was not learner-relevant. Fix: both rewritten. | applied |
| A12 | ar.md; notes/ar.md | `imperative-egy`, `comparatives-and-elatives`, `word-building` | minor | No home for suppletive imperatives, the MSA feminine elative fu3laa or the diminutive fu3ayyil. Fix: added inside the three concepts. | applied |
| A13 | ar.md; notes/ar.md | `dual-forms`, `numbers-0-to-100` | minor | Time-unit duals are frequent in A1 speech; re-level `dual-forms` or explain two + noun at A1. Applied part: recognition note in `numbers-0-to-100` and `numbers-time`; no re-level (log D10). | applied |

**Reviewer A overall:** the dual-track design, the Egyptian grammar core, the MSA
recognition-then-production ladder, case and mood placement, the pharyngeals, emphatics, qaf/jim
correspondences, the ee/oo against ay/aw split, the 28 MSA consonants and "no tone" judged sound.
Its verdict: PASS WITH OPEN ITEMS once the five majors were fixed (they were).

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes/ar.md; ar.md | `msa-pronouns-demonstratives`, `msa-suffix-pronouns`, `msa-questions-reading`, `msa-tense-markers-reading`, `msa-sentence-types-reading` | major | Five A2 MSA reading concepts filed as grammar are productive by default (`ConceptTaxonomy.swift`), but their notes defined recognition-only mastery. Fix: a productive route and threshold for each; map grading note 9 (log D4). | applied |
| B2 | notes/ar.md | all entries (mastery) | major | Mastery evidence ignored the feed path and the two-day rule; bare thresholds; C1–C2 "rubric pass" without a rubric; "audio later" without interim evidence. Applied part: the Mastery-profiles table (G, R, V, S, P, F, O) with lesson and feed evidence, a profile on every entry, one open-task rubric, interim audio evidence; `prosody-for-precision` and `spoken-fillers` rewritten. Remainder (bespoke per-entry thresholds) logged (D9, OW4). | applied |
| B3 | notes/ar.md; ar.md | A1 production before typing | major | No answer modality for A1 Egyptian production before `script-keyboard-input`. Applied part: one rule (Say it or joined tiles before typing) in the notes Preamble and map grading note 8; two entries name the modality. Remainder (per-entry wording) logged (D8, OW4). | applied |
| B4 | ar.md | `msa-spelling-rules` | major | Pronunciation (uncounted, D8), outside the gate and prerequisite of nothing: productive MSA spelling never required on the formal-writing chain. Fix: re-filed as grammar, prerequisite of `msa-moods-in-writing` and `professional-writing-register` (log D5, OW7). | applied |
| B5 | frequency/ar.md (old notes §4.1) | Sources | major | FineWeb-2 web text was primary for both tracks, against the brief's "real speech first"; `arz_Arab` is MSA-heavy; no fallback named. Fix: speech first for Egyptian (MASC, then pool captions), FineWeb-2 `arb_Arab` for MSA, fallbacks named per track (log D6, OW2). | applied |
| B6 | ar.md (Completeness checklist, old notes §1); notes/ar.md | G3, G28; `topic-comment-and-clefts` | minor | G28 cited no concept teaching spoken ellipsis; G3 cited the wrong concepts for pro-drop. Fix: `pronouns-egy` for pro-drop; ellipsis and cross-sentence reference added to `topic-comment-and-clefts`. | applied |
| B7 | ar.md | `quantifiers-egy`, `fiih-there-is`, `reported-speech-egy` | minor | Prerequisites gated early chunks behind later concepts; `reported-speech-egy` lacked verb and suffix prerequisites. Fix: two edges removed, two added (log D7, OW3). | applied |
| B8 | ar.md | Example-forms column | minor | Clauses left in example forms (same defect as A5). Fix: as A5. | applied |
| B9 | ar.md | header; judgement calls 8 and 10 | minor | The map still promised native or community review; the README index row for ar is stale. Fix: promises removed; the README row is outside this pass (OW1). | applied |
| B10 | ar.md | Implementation list | minor | Not prerequisite-safe in seven places; added concepts appended at the end of each level. Fix: reordered within each level, siblings placed together, then a stable topological pass [V computed] (log D11). | applied |

**Reviewer B overall:** `validate.py` OK; one notes block per id; the V1 set difference only the
three example ids; track table consistent; all can-dos served; licence tags honest. Its verdict:
PASS WITH OPEN ITEMS if B1–B5 were resolved or logged (they were).

## Disagreement log

Every rejected finding (none), every point where the reviewers' positions differ or overlap or a
finding was applied only in part, and every item that needs the owner. Status is `resolved` or
`owner`; the owner rows OW1–OW13 are also items 13–25 of the map's "Judgement calls to verify".
The interim log's "open" items were each turned into an owner row in the migration.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Invented sentences (A5 = B8) | Relabel clause-like cells; single inflected words borderline | Relabel the clauses left | All named clauses relabelled (11 cells); single-word paradigm cells and fixed formulas kept as labels | Hard rule for clauses; paradigm cells are single forms (STANDARD ground rules); the owner may want them relabelled too (OW8) | resolved |
| D2 | Level of `bare-imperfect-uses` (A2) | A1, or A2 at the latest | (not raised) | A1 | `wanting-and-can-egy` (A1) grades it; only A1 removes the inversion; A1 load is OW5 | resolved |
| D3 | A2 pausal reading (A8) | Lenient criterion, or move the MSA consonants to A2 | (not raised) | Lenient criterion | Keeps `msa-standard-sounds` at B1 and its chain intact | resolved |
| D4 | A2 MSA reading grammar (B1) | (not raised) | Productive route, or recognition only with an index entry | Productive route | Avoids a README change and an FE-21 exemption | resolved |
| D5 | Category of `msa-spelling-rules` (B4) | (not raised) | Grammar or vocabulary, and gate the writing chain; the author had kept it pronunciation | Grammar | It now counts and gates the writing chain; the id is not `script-`, so the A1 gate is unaffected; vocabulary remains the owner's option (OW7) | resolved |
| D6 | Frequency primary (B5) | (not raised) | Speech first for Egyptian, a named fallback; the author had FineWeb-2 for both tracks | Per track: MASC then pool captions for Egyptian, FineWeb-2 `arb_Arab` for MSA, fallbacks named; in the migration MASC became the gate primary because ODC-By 1.0 is not in the allowed set | The brief puts speech first; legal confirmations and the ODC-By question are OW2 and OW13 | resolved |
| D7 | Removing prerequisites (A2, B7) | Remove the `modals-extended-egy` edge | Remove two chunk-blocking edges | Three removed | The interim standard spoke of adding only; the ko and el resolvers did the same; owner confirms (OW3) | resolved |
| D8 | A1 modality per entry (B3) | (not raised) | Name the modality in each A1 mastery line, or one rule | One rule plus two named entries | The rule covers every A1 entry; per-entry wording is authoring work (OW4) | resolved |
| D9 | Mastery evidence per entry (B2) | (not raised) | Every line names recognition, recall, lesson and feed routes and a threshold | Seven profiles, a profile on every entry, one rubric, interim audio evidence | Every entry is now countable; bespoke thresholds are authoring work (OW4); the feed proves no concept today | resolved |
| D10 | Dual at A1 (A13) | Re-level `dual-forms` to A1, or a recognition note | (not raised) | The note | A1 is already 78; the note solves the listening problem | resolved |
| D11 | Order of rows (B10) | (not raised) | Topological order in the implementation list | Implementation list reordered; level bullets and notes keep the level-table order | Both orders are now consistent with their own rule | resolved |
| D12 | A1 grows (A1, A2 against the author's judgement call 3) | Two fixes add to A1 | (not raised) | Both accepted; A1 78 (20 script) | Correctness first; the stall plan is OW5 | resolved |
| D13 | Sun letters, map against notes (A4) | The map's list was incomplete | (not raised) | 14 letters plus Cairo ج everywhere | Correct [I] | resolved |
| D14 | `msa-reading-aloud-pausal` and wasla (A1, A8) | A line on wasla in the pausal concept | (not raised) | Added; no new prerequisite needed | `script-reading-fluency` already requires the wasla concept | resolved |
| D15 | Frequency claims and placements (A3 and generally) | "kaan + ha- is the most frequent result frame" [I] | (not raised) | Applied as [I] | No reference or corpus was opened (OW6) | resolved |
| D16 | Inventory table against its source (evidence pass) | (not raised) | (not raised) | ع moved from the voiced fricative row to the approximant row as [ʕ̞]; JIPA citation corrected to Thelwall and Sa'adeddin 1990, pp. 37–39, with its DOI | The file said "letters as in the source table"; the Wikipedia table lists ʕ̞ as an approximant, and the Cambridge page gives 37–39 | resolved |
| OW1 | README index drift (B9) | (not raised) | `docs/curriculum/README.md` row for ar is stale (211) | Not changed (outside this pass) | Its owner updates ar to 238 (A1 78, A2 52, B1 40, B2 30, C1 22, C2 16; 198 counted for level-up) | owner |
| OW2 | Frequency plan and its legal checks (B5, D6) | (not raised) | Speech first; fallbacks | Per-track plan in `frequency/ar.md` | Owner confirms the plan; a lawyer confirms counts from Common Crawl text and server-side GPL-2.0 calima use; a person reads Leipzig's usage page; the `arz_Arab` dialect-ID threshold is set from a hand-checked sample; MASC chain of title for counts | owner |
| OW3 | Removed prerequisites (D7) | One removal | Two removals | Three removed | Owner confirms removal is acceptable | owner |
| OW4 | Mastery and modality wording (D8, D9) | (not raised) | Bespoke thresholds; per-entry A1 modality | Profiles and one rule | Content-authoring work; the feed proves no concept until feed items carry concept tags | owner |
| OW5 | A1 and A2 load (D2, D12) | Two fixes grow A1 | (not raised) | A1 78, A2 52 | Watch for stalls; move candidates in map judgement call 3 | owner |
| OW6 | Forms and placements resting on [I] (D15) | Every Arabic form and level placement is [I] | (not raised) | Applied as [I] | Check against Woidich, Abdel-Massih et al., Ryding and a published sequence (Al-Kitaab, ACTFL), including the kaan + ha- frequency claim | owner |
| OW7 | Category of `msa-spelling-rules` (D5) | (not raised) | Grammar or vocabulary | Grammar | The owner may prefer vocabulary (as zh character sets); the id is unchanged either way | owner |
| OW8 | Paradigm cells in Example forms (D1) | Borderline | (not raised) | Kept as labels | The owner may want them relabelled too | owner |
| OW9 | Egyptian house spelling | (not raised) | (not raised; author's open question) | Undecided | Owner picks ده/دا, إيه/ايه, هـ/ح (map judgement call 8) | owner |
| OW10 | Faith, occasion and taboo content | (not raised) | (not raised; author's open question) | AI review only | Check `everyday-faith-formulas`, `occasion-formulas-egy`, `religious-occasions-register`, `quranic-echoes-recognition`, `taboo-and-sensitive-topics` against published guidance before shipping | owner |
| OW11 | No native review | (AI only) | (AI only) | None promised | The owner accepts AI-only review or commissions a check | owner |
| OW12 | Migration additions not reviewed | (not seen) | (not seen) | Read by a third AI pass (reviewer C, "Post-migration check (reviewer C)"): 11 findings, all applied, no new owner row | The check this row asked for is done (AI only, like A and B) | resolved |
| OW13 | ODC-By 1.0 and the allowed licence set | (not raised) | (not raised) | MASC (CC BY 4.0) is the gate primary; FineWeb-2 `arb_Arab` (ODC-By 1.0) the MSA companion | Owner decides whether `odc-by-1.0` joins STANDARD §2.4's allowed set (as `frequency/am.md` also asks) or the MSA list moves to Hindawi or Leipzig | owner |

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `docs/languages/STANDARD.md`,
which neither reviewer saw (owner row OW12):
1. **Four new concepts**, because four universal domains of STANDARD §3.3 had no concept: A2
   grammar `manner-adverbs-egy` (`g-adverbs`: bi- + noun, adjectives as adverbs, kida, izzaay,
   awi, giddan), B1 grammar `past-perfect-kaan-egy` (`g-anteriority-past`: kaan + perfect or
   participle), B1 vocabulary `confusable-verbs-egy` (`v-confusable-verbs`: gaab/khad/wadda,
   saab/mishi/khalla, 2aal/itkallim/7aka, shaaf/baSS), B2 grammar `future-perfect-yikuun`
   (`g-future-anteriority`: ha-yikuun + perfect, MSA sa-yakuunu qad). Map 234 → 238 (A2 52, B1
   40, B2 30; 198 counted for level-up); `validate.py` OK; notes entries written; all forms [I],
   levels *(judgement)*.
2. **Completeness checklist** written in the map from the old notes §1 and the map: a row for
   every STANDARD §3.3 domain (none `n/a`); no `shared:` rows (all 103 shared ids are in the map
   [V computed]); seven `specific` rows (root-and-pattern morphology, MSA forms of the second
   track, MSA conditionals, MSA print vocabulary, faith and occasion formulas, hospitality and
   taboo, diglossia registers).
3. **Notes fields renamed** to the standard's five (mapping in the notes header). The old
   vocabulary and pronunciation blocks had no use field: their **Use** quotes the map row. The old
   phrasing and register blocks had no errors field: their **Pitfalls** is the old Register
   boundary. For 39 pronunciation concepts **Pitfalls** (and the phonology **Common errors**) were
   written in the migration [I].
4. **Phonology file** built from the old §3 and the 40 pronunciation blocks: the MSA consonant and
   vowel tables now cite Wikipedia's "Standard Arabic phonology" (citing Thelwall 1990, JIPA, and
   Watson 2002), read 9 Dec 2026 [V, secondary]; the Cairo correspondence table rests on the old
   §3 [I]; new speech-technology "not measured" items and content rules *(judgement)*.
5. **Frequency file:** the CC BY 4.0 legal code, the MASC API record and card, ODC-By 1.0 and the
   FineWeb-2 API record were re-read with curl [V]. **The gate primary changed** from the
   interim per-track pair to MASC (CC BY 4.0) alone, because the interim MSA primary FineWeb-2
   (ODC-By 1.0) is not in the standard's allowed licence set; FineWeb-2 `arb_Arab` is now the MSA
   companion (OW13). MASC's API record now reads `"gated": false` (the interim notes called it
   gated; the card still carries the gating prompt). New: proposed band edges
   `[900, 2000, 3500, 5500, 8000, 11000]` *(judgement)* and the credits wording.
6. **Outcome mapping:** the interim "accepted" and "partly" decisions became `applied`, with the
   unapplied remainder of A13, B2 and B3 logged (D8, D9, D10, OW4). The interim log's open items
   and the verdict's open items O1–O12 became owner rows OW1–OW11 (O2, "migrate to STANDARD.md",
   is done by this migration); OW12 and OW13 are new. All thirteen are map judgement calls 13–25.

## Post-migration check (reviewer C)

**Who and what.** A third, independent AI checker (workflow reviewC:ar, 9 December 2026; lens:
linguistic accuracy and evidence honesty), given STANDARD.md §2 and the five ar files, reading
**only** the material listed under "Post-review changes (migration)": the four new concepts (map
rows, level bullets, implementation rows, coverage rows, notes entries), the coverage block, the
39 pronunciation **Pitfalls** / **Common errors** written in the migration, the phonology IPA
tables and minimal pairs, the speech-technology content rules, and the frequency primary change.
AI only: no native speaker or Arabic linguist checked this pass either. Every linguistic judgement
below is [I] (no grammar or dictionary opened).

**Checked and left as is.** The four new concepts are correct for Cairene Egyptian and MSA as
described, at sensible levels (A2, B1, B1, B2) with sensible prerequisites
(`future-perfect-yikuun` after `past-perfect-kaan-egy` and `kaana-and-sisters`;
`confusable-verbs-egy` after `weak-verbs-egy`, since gaab, 2aal, wadda, mishi, khalla and 7aka are
weak verbs) [I]. The 72 coverage rows (65 domain rows and 7 `specific` rows [V computed]): no false claim found [I]. The MSA consonant table has the
28 phonemes with correct IPA and places (counted [V computed]); the Cairo correspondence table
(ق ʔ/q, ج ɡ, ث t/s, ذ d/z, ظ dˤ/zˤ) and the vowel table are right [I]. Minimal pairs given as words
are real minimal pairs: صيف / سيف, جمل / جمال (gamal / gamaal), درس / درّس (darasa / darrasa) [I];
the rest are labels. 30 migration-written entries were read in full (the four new notes entries'
Form, Use and Pitfalls, and 26 pronunciation Common errors). **Frequency:** the gate primary did
change (FineWeb-2 `arb_Arab` interim → MASC); the licence claim is accurate: the CC BY 4.0 legal
code was re-fetched with curl today (https://creativecommons.org/licenses/by/4.0/legalcode.en,
HTTP 200; §2(a)(1) grant text present; no NonCommercial term), so `commercial_use: yes` and
`share_alike: no` hold [V]; the MASC API record re-read today still gives `license:cc-by-4.0`,
sha `99bfbcb394b70e43d6f4ff21a9f61496808b3574`, lastModified 2023-06-12, `gated: false` [V],
matching `version_pin`.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | ar.md; notes/ar.md | `past-perfect-kaan-egy` | major | The map row, implementation row and notes glossed kaan + active participle as "had gone"; with motion verbs (kaan raayi7) the participle after kaan means "was going", so a lesson would teach the wrong meaning. Fix: gloss "had already eaten"; the motion-verb reading stated in Form and added to Pitfalls. | applied |
| C2 | notes/ar.md | `manner-adverbs-egy` | minor | "hi and zh-Hans learners look for a dedicated adverb suffix" is wrong for hi (noun + से parallels bi- + noun: positive transfer) and vague for zh-Hans (the marker is 地). Fix: rewritten [I]. | applied |
| C3 | notes/ar.md | `future-perfect-yikuun` | minor | Positive transfer named es and pt-BR only; fr has the same conjectural future perfect, and the conjectural use is rarer in spoken pt-BR. Fix: es, fr and pt, with the pt-BR hedge [I]. | applied |
| C4 | notes/ar.md | `confusable-verbs-egy` | minor | "About 15 verbs in four sets", but the sets list 11. Fix: "eleven verbs". | applied |
| C5 | phonology/ar.md; notes/ar.md | `script-eastern-digits` | minor | The look-alike digits were wrong: the mirror pair is ٧ (7) / ٨ (8), and ٦ (6) is the one read as a Western 7; ٦/٧ is not the usual confusion. Fix: rewritten. | applied |
| C6 | phonology/ar.md; notes/ar.md | `khaa-and-ghayn` | minor | Listed zh-Hans for خ said as k or h, but pinyin h and Spanish j are [x], close to خ (positive transfer); es has [ɣ] for g between vowels, a start for غ. Fix: rewritten [I]. | applied |
| C7 | phonology/ar.md; notes/ar.md | `script-dot-families` | minor | "ي loses its dots in some fonts at word end as ى" is false: ى is a separate letter; Egyptian print writes final -ii as dotless ى. Fix: rewritten. | applied |
| C8 | phonology/ar.md; notes/ar.md | `script-positional-forms` | minor | "Reading the final ي and ى as two letters" marked as an error, but they are two letters in MSA. Fix: the error is not linking final ـي with initial يـ. | applied |
| C9 | phonology/ar.md; notes/ar.md | `script-long-vowels`, `script-special-shapes` | minor | "Reading ى as ii" graded as an error everywhere, but in Egyptian print a final ى often stands for -ii. Fix: limited to MSA, with the Egyptian note. | applied |
| C10 | phonology/ar.md; notes/ar.md | `script-harakat` | minor | "Stressing where the haraka sits (es, pt-BR, fr)": fr written accents do not mark stress. Fix: es and pt-BR, with the reason. | applied |
| C11 | phonology/ar.md; notes/ar.md | `script-dagger-alif-and-wasla` | minor | اسم / أسماء listed under minimal pairs is a same-root wasla/qat' contrast, not a minimal pair. Fix: kept as a labelled contrast, marked "not a minimal pair". | applied |

**Outcome.** 11 findings (1 major, 10 minor), all applied; no blocker, no rejection, no new owner
row, so nothing is added to the map's "Judgement calls to verify"; owner row OW12, which asked
for this check, is now `resolved` (map judgement call 24 marked resolved). The gate block counts
(reviewers A and B) are unchanged; `owner_rows: 13` counts the OW rows of the log, one of which
(OW12) is now resolved; `open: 0`. No id was renamed or deleted; no Arabic sentence was added
(only single forms and labels).

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (one reviewer, AI only, fetched with WebFetch). No Arabic text was
added; no concept id, gate key (other than the evidence keys above) or count was changed.
`licence_checked` in `frequency/ar.md` was already `2026-12-09 [V]` from the migration read and
the licence texts were re-read in this pass, so it is unchanged. A source whose page I read
only in part is marked.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Standard Arabic phonology | https://en.wikipedia.org/wiki/Standard_Arabic_phonology | fetched 2026-12-09 (first 100,000 of 125,740 characters; the rest is navigation) | consonant table, vowels, aspiration, ج and ظ in Egypt, a-retraction, emphasis spread, stress, "final heavy syllable of a root is stressed" | 0 (already [V, secondary]) | 1 (ع row) |
| 2 | Wikipedia, Egyptian Arabic phonology | https://en.wikipedia.org/wiki/Egyptian_Arabic_phonology | fetched (first 100,000 of 113,794 characters); earlier 429 gone | reflexes of q, ج, θ, ð, ðˤ; eː oː origin; marginal p v ʒ, emphatic r l m b; long vowels and stress | 4 (Cairene correspondences ×2, marginal consonants, eː oː row) + 1 (length bullet) | 0 |
| 3 | JIPA Arabic illustration, Cambridge page | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/arabic/D54098F7BBE7821861A80617B872FA24 | fetched (metadata only; article text behind access) | authors, volume, issue, pages, DOI | 0 | 1 (pages 37–39, co-author named) |
| 4 | PHOIBLE inventory 2157 (Thelwall and Sa'adeddin 1990) | https://phoible.org/inventories/view/2157 | fetched | that it is the JIPA-based inventory; its list is a pooled superset, so not used to check phonemes | 0 | 0 |
| 5 | Unicode Arabic chart U+0600–06FF (Unicode 18.0.0) | https://www.unicode.org/charts/PDF/U0600.pdf | fetched (PDF saved and read locally; WebFetch's text summary failed, so read with pdftotext) | Arabic-Indic digits 0660–0669, tatweel, superscript alef, harakat, hamza letters | 3 (digits source tags in map, notes, phonology) | 0 |
| 6 | UAX #9 Bidirectional Algorithm v18.0.0 rev 52 | https://www.unicode.org/reports/tr9/ | fetched (first 100,000 of 134,798 characters) | Arabic-Indic digits are class AN; numbers keep left-to-right order inside right-to-left text | 3 (UAX 9 source tags in map, notes, phonology) | 0 |
| 7 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched | §2(a)(1), §3(a)(1)(A)(B), §4, no NC or ND term | 0 (already [V]) | 0 |
| 8 | MASC dataset card | https://huggingface.co/datasets/pain/MASC | fetched | licence cc-by-4.0, 1,000 h, 700+ channels, multi-dialect. The rendered page shows no gating prompt and a leftover template title | 0 (already [V]) | 0 |
| 9 | MASC raw README | https://huggingface.co/datasets/pain/MASC/raw/main/README.md | fetched | licence field, `extra_gated_prompt` wording | 0 | 0 |
| 10 | MASC API record | https://huggingface.co/api/datasets/pain/MASC | fetched | sha 99bfbcb3…, lastModified 2023-06-12, gated false, licence tag | 0 (version pin already [V]) | 0 |
| 11 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched | commercial use (§3.1), no share-alike, §4.2, §4.3 | 0 (already [V]) | 0 |
| 12 | FineWeb-2 API record | https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2 | fetched (first 100,000 of 848,600 characters) | licence odc-by, lastModified 2025-10-27, gated false | 0 (already [V]) | 0 |
| 13 | Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | fetched | no open licence named for the dataset; crawled content under owners' terms; indemnification mentions AI use | 0 | 0 |
| 14 | Leipzig API description | https://api.wortschatz-leipzig.de/ws/v3/api-docs | fetched | licence field "CC BY 4.0"; the usage page is only linked and still unread | 0 (already [V, interim read]) | 0 |
| 15 | Lisaan Masry | https://www.lisaanmasry.org | fetched | page is "Egyptian Arabic Dictionary", no licence, no spelling or level policy | 0 (existence only, unchanged) | 0 |
| 16 | JIPA page guessed before the search (invented hash) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/abs/arabic/B0F5FC0C26E1E0D0C5B5F5D5F7A3F2B1 | unreachable: HTTP 500 (a wrong guessed URL; #3 is the working page for the same article) | none | 0 | 0 |

Not fetched and left [I]: Watson 2002, Woidich 2006, Ryding 2005, Hinds and Badawi 1986,
Abdel-Massih et al., Badawi 1973, Ferguson 1959, ACTFL guidelines (no URL cited, books or paywalled),
the Unicode shaping chapter, the Leipzig usage page. No ArabicLex, Buckwalter or wordfreq page
is the frequency plan's primary source (MASC is), so no licence page of those was needed; wordfreq
and FrequencyWords stay as the file's earlier [V, interim read]. No CEFR-style Arabic inventory is
cited by the files (map line "No CEFR reference description for Arabic was found [I]" stays).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `phonology/ar.md` | Inventory, MSA consonants table | ع listed as a voiced pharyngeal fricative [ʕ] | ع listed as the approximant [ʕ̞] (source table row "Approximant") | Wikipedia, Standard Arabic phonology (#1) |
| 2 | `phonology/ar.md` | gate `inventory_source`, Sources | Thelwall 1990, JIPA 20(2): 37–41 | Thelwall and Sa'adeddin 1990, JIPA 20(2): 37–39, doi 10.1017/S0025100300004266 | Cambridge page (#3), PHOIBLE (#4) |

No existing [V] tag was downgraded: every [V] that cites a source fetched here (Wikipedia
SAP stress sentence, CC BY 4.0 clauses, ODC-By §4.2 and §4.3, MASC card, API records, FineWeb-2
licence) was found in the page text. One caution recorded, not a downgrade: the MASC card page
as rendered shows no gating prompt, but the raw README front matter does, which is what the
frequency file cites.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (13 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ar-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `ar.md:319` | [V Unicode Arabic chart U+0600–06FF, unicode.org/charts/PDF/… | hold | U0600.pdf (Unicode 18.0): 0660 ARABIC-INDIC DIGIT ZERO ... 0669 |
| 3 | `notes/ar.md:395` | [V UAX 9 Unicode Bidirectional Algorithm v18.0.0 rev 52 (Ara… | hold | UAX 9 (18.0.0, Revision 52): AN Arabic Number = Arabic-Indic digits |
| 7 | `phonology/ar.md:72` | [V]… | hold | Egyptian Arabic phonology raw vowel table has eː oː |
| 9 | `phonology/ar.md:110` | [V Wikipedia Egyptian Arabic phonology, read 2026-12-09: lon… | hold | raw: long vowels '(always stressed)'; shortened in unstressed syllables |
| 11 | `phonology/ar.md:274` | [V Unicode Arabic chart U+0600–06FF, unicode.org/charts/PDF/… | hold | as [1] |
