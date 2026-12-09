# Amharic (am): reviews and disagreement log

```gate
language: am
reviewer_a: workflow reviewA:am 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:am 2026-12-09 (pedagogy, completeness, evidence and licence)
resolver: workflow resolver:am 2026-12-09; migration to STANDARD.md by session 8 on 2026-12-09
independent: yes
findings_a: 15
findings_b: 14
applied: 28
rejected: 1
owner_rows: 14
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 17
evidence_sources_unreachable: 2
evidence_tags_upgraded: 9
evidence_claims_corrected: 0
q2_check: 5 sampled, 1 errors, re-checked in full
```

**What was reviewed.** `docs/curriculum/am.md` (the map) and `docs/curriculum/notes/am.md` (the
interim notes: per-concept blocks, completeness check, pronunciation notes and frequency plan),
as the author left them on 9 December 2026: 218 concepts, 218 notes blocks, `validate.py` OK.
The interim format was `docs/curriculum/notes/README.md` §4. The same day the files were migrated
to `docs/languages/STANDARD.md` (session 7's standard): the completeness check became the map's
coverage block, the pronunciation notes became `phonology/am.md` and the frequency plan
`frequency/am.md`. The reviewers did not see the migrated files; what changed in substance is in
"Post-review changes (migration)" below.

**Independence.** Reviewer A (linguistic accuracy) and reviewer B (pedagogy and completeness,
plus evidence tags and the frequency-source licence) were separate workflow agents with no shared
context; neither saw the other's findings. A resolver then judged each finding on its merits.

**AI only.** Both reviewers and the resolver are AI. **No native speaker or Amharic linguist
checked any of this work, and none is promised.** Every grammar correction below comes from the
reviewers' and the resolver's memory of Leslau (1995, 2000) and Appleyard (1995) [I]. None of
those books was opened at the page today. The owner rows say which claims matter most.

The resolver checked these claims against the repository and the web:
- the `MasteryRule.swift` header: two days, recognition and recall, a productive use for grammar
  (typed or `SceneJudge`), "say it" proves nothing, the recognition-only exemption, and both the
  lesson and feed paths booking evidence through one recorder [V-doc];
- `ConceptTaxonomy.recognitionOnlyIds` and how `productive` is set from it [V-doc];
- `non-latin-foundation.md` §2.4, the gate rule B4 quotes (two `gate` passes on different days,
  10 known words, 9 of 10, a per-script time budget) [V-doc];
- the prerequisite rows that B4, B9, B10 and B11 name, in the implementation list;
- `docs/languages/am.md` §2.1 rows 3, 4 and 7, and `african-creole.md` §1 (ASb, Global
  Storybooks, StoryWeaver figures) [V-doc];
- the Leyu (Addis Ababa) and BDU licences, read in the Hugging Face API metadata: both
  `cc-by-4.0` [V: https://huggingface.co/api/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect,
  https://huggingface.co/api/datasets/chappM/amharic-bdu-asr].

The resolver did not re-open the FineWeb-2, ODC-By, Common Crawl or WAXAL pages; Reviewer B's
re-check of all four is accepted as reported.

**Result after resolution (interim):**
- the map had **218 concepts** and the notes **218 blocks**, one per id, in map order
  [V computed, resolver script];
- one concept re-levelled: `hypothetical-conditional-bi` B1 → A2 (71/48/35/27/21/16; level-up
  184);
- seven prerequisites added, none removed; no id renamed or deleted; the recognition-only list
  grew from 9 to 11;
- `python3 docs/curriculum/validate.py docs/curriculum/am.md` reported OK [V computed].

**After the migration:** 219 concepts (one added, `confusable-verbs-am`, see Post-review
changes), 71/48/36/27/21/16, level-up 185; `validate.py` OK [V computed, 9 Dec 2026].

**Severity and blockers.** Reviewer A raised two **blockers** (A1 `without-sa-m`, A2
`aspectual-auxiliaries-am`). Both were applied in the interim resolver pass, before the
migration, and the interim verdict was **PASS WITH OPEN ITEMS** (kept verbatim below). No blocker
is outstanding, none ends as `owner`, and no concept is marked pending.

---

## Reviewer A (linguistic accuracy)

Reviewer A judged forms and placements against Leslau 1995/2000 and Appleyard 1995, all from
memory [I]. No CEFR-style inventory exists for Amharic. Reviewer A opened no external source and
ran `validate.py` (OK). Overall: sound in most places (fidel facts, inventory, core A1
morphology, the Ethiopian clock and calendar, most of the nine additions); two blockers (A1, A2)
and four majors (A3–A6) taught false grammar or left gaps; not PASS from A's side until A1–A6
were resolved, which they were.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `without-sa-m` | blocker | "Without / before doing" was described as ሳ- with the negative -ም. The construction is ሳ- + the negative imperfective with **no** final -ም (the map's own ሳይሄድ has none). As written, learners would add -ም and produce a non-existent form. | applied |
| A2 | map, notes §1 (now map coverage block), notes §5 | `aspectual-auxiliaries-am`; G8, G23 | blocker | Converb + ኖረ was labelled experiential ("has ever done"). It is the inferential/mirative ("it turns out"); the experiential is converb + ዐወቀ (ያውቃል type). "Finish" normally takes the converb + ጨረሰ, and the durative is mostly እየ- + imperfective + ቆየ. The G23 row's "no evidential system" left the inferential with no home. | applied |
| A3 | map, notes | `conditional-ke`, `hypothetical-conditional-bi`, `counterfactual-past-am` | major | The conditionals were framed the wrong way round. ቢ- + imperfective is the ordinary "if" for real and unreal conditions; ከ- + perfective is the narrower "if/once". The counterfactual takes ቢ- … ኖሮ in the if-clause and ነበር in the main clause. | applied (re-levelled `hypothetical-conditional-bi` B1 → A2; log D2) |
| A4 | map, notes | `negation-al-m` | major | The negation rule gave wrong 1sg forms. The present-future 1sg negative is አል- … -ም (አልሄድም, አላውቅም), not አይ-, and it differs from the 3sg past negative አልሄደም only by the last letter's order. | applied |
| A5 | map, notes | `polite-you-ersso`, `possessive-suffixes`; G29 | major | Polite እርስዎ was called "plural-like". It takes 3rd-person-plural agreement, the copula ነዎት and the possessive -ዎ, not the 2pl forms. The notes claimed fr and hi transfer the T/V idea well, but vous and आप are 2pl in form, so the predictable error is 2pl agreement. The possessive list lacked -ዎ. | applied (log D10) |
| A6 | map, notes | `past-copula-neber`, `copula-new`, `possibility-yichalal`, `hopes-plans-ambitions`; G1, G7 | major | ሆነ as the copula's future, infinitive and "become" (ይሆናል, መሆን, ሆኗል) had no home. ይሆናል sat only under "probably", which contradicted the G7 row. | applied |
| A7 | notes, map | `ethiopian-time-and-calendar` | minor | Off-by-one Ethiopian hour: the notes said the day starts at about 6 a.m. as "hour 1". 7 a.m. is 1 o'clock; 6 a.m. is 12 o'clock. | applied |
| A8 | map, notes | `past-copula-neber`, `object-suffixes-on-verbs`, `script-ethiopic-numerals`, `present-future-imperfective` | minor | (a) ነበር inflects as copula or existential but is invariant as an auxiliary; (b) "her" is -(ኣ)ት; (c) Ethiopic numerals are multiplicative-additive, not additive; (d) the imperfective ending is -al with he, -allähu with I. | applied |
| A9 | map, notes | `script-derived-rows`, `script-irregular-forms`, map Confusables | minor | The derived-row pairs omitted ጠ/ጨ. The irregular-forms block in the notes ("third and fourth orders") did not match the map (second-order ሩ, ፉ). | applied |
| A10 | map, notes §3 (now phonology/am.md) | map inventory notes, Reading aids item 1, judgement call 3 | minor | The romanisation used ə for the sixth order while the inventory glossed the first-order ä as "(ə)". That blurs the very ä/ɨ contrast `seven-vowels-am` teaches. | applied |
| A11 | map, notes | `prepositions-and-postpositions-am` | minor | The comitative ከ- … ጋር ("with") was missing from the A1 frames. | applied |
| A12 | map, notes | `religious-everyday-formulas` | minor | The map said the shown formula is "used by Christians and Muslims", the notes "by Christians". The shown formula is Christian; the faith-neutral ተመስገን was missing. | applied |
| A13 | map, notes | `want-and-can`, `present-progressive-eye`, `compound-verbs-ale`, `possibility-yichalal`, `past-copula-neber` | minor | Some map example forms were clauses, not labels (መሄድ እፈልጋለሁ, እየሄደ ነው, ዝም አለ, ሊሆን ይችላል, ሄዶ ነበር). Fixed social formulas may stay. | applied (log D1) |
| A14 | map, notes §4 (now frequency/am.md) | map Dialect section, `regional-accents`, `regional-varieties-recognition-am`; normalisation rule 2 | minor | The taught model is "Addis Ababa and Shewa speech", yet Shewa was listed among recognition-only regional varieties. The ኸ→ሀ fold also folds ኧ of interjections; acceptable for counting, not for grading reading. | applied |
| A15 | map, notes §5 | map "Reference descriptions" | minor | Level placements rest on memory only; no published learner sequence (Leslau 2000 lesson order, FSI/DLI, the Ethiopian MoE L2 syllabus) is named as an open check. | applied (open check logged as owner row O2) |

## Reviewer B (pedagogy and completeness)

Reviewer B re-checked on 9 Dec 2026: `validate.py` (OK; 218 concepts; can-dos covered); the 218
notes blocks against the map (one per id, in order, level and category matching); the 103 shared
ids of `can-do.md` §2; the unfiltered FineWeb-2 `amh_Ethi` test file, re-counted (3,973
documents, 1,810,902 tokens); the 25 WAXAL `amh` parquet files; FrequencyWords (no `2018/am`,
404, with a 200 control for fr) and wordfreq (no Amharic); and the licences at the source [V]:
the FineWeb-2 README (`license: odc-by`, plus the Common Crawl terms), ODC-By 1.0 §4.2–4.4, the
Common Crawl terms of use (last updated 7 March 2024) §1–3, and the WAXAL README (Digital
Umuganda, including Amharic: `CC-BY-SA-4.0`). Overall: the structure is sound and the evidence
tags mostly honest; every [V] item was reproducible; FAIL from B's side until B1–B9 were resolved
(no blockers, nine majors).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, notes §4–§5 (now frequency/am.md) | map "Vocabulary targets"; frequency plan; open question 1 | major | The notes make spam-filtered FineWeb-2 the primary ranking source, but the map's "Vocabulary targets per level" still said web text is "never the ranking source", and the map's revision note did not mention the change. §5 Q1 named only the brief. | applied (the choice itself: log D7, M1) |
| B2 | notes §4 (now frequency/am.md) | frequency plan | major | The source choice measured only WAXAL (the one share-alike spoken set) and never assessed the CC BY candidates already listed: Leyu, BDU, the public-domain VOA archive, and the CC BY learner texts (ASb, Global Storybooks, StoryWeaver). None appeared even under "Not chosen". | applied (in part; remainder logged, see log D5) |
| B3 | notes §4 (now frequency/am.md) | frequency plan | major | Licence mixing: the A1 band was "FineWeb-2 re-weighted by WAXAL", while WAXAL was "server-side only" and a bundled FineWeb-2 rank table was planned. A bundled WAXAL-influenced table cannot meet both CC BY-SA §3(b) and ODC-By §4.2(a)/§4.4. | applied |
| B4 | map, notes | `script-reading-fluency`, `script-remaining-rows`, `script-irregular-forms`, `script-ejective-letters`, `script-punctuation`, `script-handwriting-strokes`, `script-keyboard-input` | major | The reading gate was undefined ("threshold to be tuned"), and six A1 script concepts sat outside its prerequisite closure, including `script-ejective-letters`. A learner could finish A1 without proving ejective against plain. `non-latin-foundation.md` §2.4 already fixes the gate. | applied |
| B5 | notes | §2 preamble; `numbers-time`, `seven-vowels-am`, `gemination-contrast`, `labialised-consonants-am` | major | Mastery notes asked for evidence the app cannot record: "typed in fidel or spoken" in the default, "one spoken price", "an intelligible repeat", including for gemination, which no recogniser outputs. The two-day rule was never mentioned. | applied |
| B6 | notes | §2 preamble; `greetings-politeness`, `everyday-transactions`, `polite-you-ersso` and others | major | Mastery was never described for the feed path. Many criteria need multi-turn Talk scenes ("a full exchange with an elder", "completing a purchase", "polite forms throughout a role play"). | applied (in part; remainder logged, see log D6 and O9) |
| B7 | map, notes | `frequentative-stems`, `amharic-english-mixing`, `religious-everyday-formulas`, `idioms`, `proverbs-and-references`, `ideophones-and-expressive-verbs`, `irony-and-understatement`, `ejectives-in-connected-speech` | major | The notes gave recognition-only mastery to more concepts than the map's list of nine. Under `MasteryRule`, `frequentative-stems` could never be mastered. | applied (log D8) |
| B8 | notes | `summarising-a-short-text`, `polite-disagreement`, `debate-and-persuasion`, `storytelling-and-anecdote`, `building-consensus`, `managing-online-friction`, `fine-modification`, `self-repair-and-restructuring`, `connotation-and-nuance` | major | B2–C2 criteria could not be checked: "rated polite", "rated effective", "rated engaging", "one rated success", "fluent repair", "gist", "mastery is 80%", with no item type, rubric or grader, while Amharic LLM quality is unvalidated (brief §5). | applied (grader validation: owner row O3) |
| B9 | map, notes | `ethiopian-time-and-calendar`, `days-months-seasons`, `relaying-simple-information` | major | Calendar arithmetic gated basic A1 concepts: `days-months-seasons` (a base id) and `relaying-simple-information` depend on `ethiopian-time-and-calendar`, whose mastery was converting time and date both ways. Weekday names need none of it. | applied (in part; remainder logged, see log D4) |
| B10 | map, notes | `introducing-yourself`, `obligation-allebet`, `greetings-politeness`, `topic-and-discourse-clitics-am` | minor | Concepts used morphology their prerequisites did not include: `introducing-yourself` (ስሜ, ከ-), `obligation-allebet` (-ብ-, ያስፈልገኛል), and the A1 greetings' -ስ "and you?" (taught at B1). | applied |
| B11 | map | `seven-vowels-am`, `ejective-consonants`, `gemination-contrast`, `labialised-consonants-am` | minor | "Sound first" was reversed in the prerequisites: the sound concepts depend on their script concepts, so heritage learners who hear but cannot read are held back. | rejected (see log) |
| B12 | notes §4 (now frequency/am.md) | licence obligations | minor | Licence conclusions right, wording incomplete: the planned notice lacked the §4.3 "available under this License" wording; "no share-alike" needed the §4.2(a)/§4.4 qualifier for a conveyed derivative database; only the Common Crawl introduction had been read (B read §1–3: no non-commercial term; crawled content stays the originator's responsibility). | applied |
| B13 | notes, map | `past-copula-neber`, `greetings-politeness` | minor | New clause-length chunks in the notes: ሄዶ ነበር (constructed) and ደህና ነኝ (a full sentence copied from the map). | applied (log D1) |
| B14 | notes §4 (now frequency/am.md) | WAXAL reading | minor | "Picture-description speech" was tagged [V computed] but is an inference from counts; the WAXAL card calls the set "transcribed natural speech". The counts themselves re-checked fine. | applied (protocol check: owner row O4) |

**Counts:** 29 findings (A: 2 blockers, 4 majors, 9 minors; B: 9 majors, 5 minors). Outcomes:
**28 applied** (25 in full; B2, B6 and B9 in part, the remainders logged as rows D4, D5, D6 and
O9), **1 rejected** (B11, logged as D3 with status `owner`), 0 left to the owner as findings.
Owner decisions arising from the review are log rows with status `owner`.

---

## Disagreement log

Every point where the reviewers, the author or the resolver disagreed (D1–D10), every open item of
the interim verdict (O1–O9, now owner rows) and the migration's owner questions (M1, M2). Each
`owner` row is also a judgement call in the map (`docs/curriculum/am.md`, "Judgement calls to
verify", calls 13–26).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Fixed greeting formulas as examples (A13 vs B13) | Fixed social formulas such as ደህና ነኝ may stay as lexicalised chunks | ደህና ነኝ is a full sentence; describe it by label | For B on ደህና ነኝ (now "ደህና + copula 1sg"); single-unit formulas not clause-shaped in use (ጤና ይስጥልኝ, እንኳን … as a label, እግዚአብሔር ይመስገን) stay as attested citation formulas *(judgement)* | The no-invented-sentences rule; attested formulas are quoted, not authored | resolved |
| D2 | How to fix the conditionals (A3) | Re-level `hypothetical-conditional-bi` to A2, or at least add ቢ- recognition to `conditional-ke` | (no finding) | Re-levelled to A2 with a revision note; the author had ቢ- at B1 as "hypothetical" | Recognition-only at A2 would leave the most frequent "if" unproduced for a whole level | resolved |
| D3 | Sound concepts gated by script (B11, rejected) | (no finding) | Remove the script prerequisites from the four sound concepts, or invert them | Not changed: removal is outside the interim pass's permitted edits (add, re-level, re-describe, add prerequisites) and inversion creates cycles; the planner may schedule listening items as practice before the script concept is proved | An owner decision on removing prerequisites, or an engine rule that lets listening practice run ahead (map call 13) | owner |
| D4 | Calendar prerequisite (B9, in part) | (no finding) | Remove `ethiopian-time-and-calendar` as a prerequisite of `days-months-seasons`, and lighten its A1 mastery | Lightened only (A1 reads a clock time and recognises a date; conversion moved to A2 `invitations-and-arrangements`); prerequisite kept | Prerequisites could be added, not removed, in that pass; the overload is gone; the owner may drop the prerequisite (map call 14) | owner |
| D5 | Spoken check columns (B2, in part) | (no finding) | Check Leyu and BDU licences and count them; add storybook counts | Licences checked (`cc-by-4.0` [V]) and columns named in `frequency/am.md`; counting not done | A measurement job: count Leyu, BDU and the CC BY storybooks and compare top-1,000 with FLEURS and FineWeb-2 before the A1–A2 bands are frozen (map call 15) | owner |
| D6 | Feed evidence depth (B6, in part) | (no finding) | A feed line in each block where it differs, and Talk-scene markers | A default in the notes preamble plus markers and lines in the edited blocks; the migrated **Teach and prove** field holds them | The default is countable and matches `MasteryRule`; per-entry refinement is content authoring (O9) | resolved |
| D7 | Interim primary ranking source (author vs brief §2.1; B1) | (no finding) | Filtered FineWeb-2 is acceptable only if the map says the same and licence mixing is fixed | Map and notes made to agree and the licence split fixed (B3); after the migration FLEURS `am_et` is the primary and FineWeb-2 a companion (M1) | The brief says web text is "never the ranking source"; the owner confirms the role of FineWeb-2 and updates the brief (map call 16) | owner |
| D8 | Recognition-only or recall (B7) | (no finding) | Either give recall or productive evidence, or add to the recognition-only list | Per concept: recognition-only for `frequentative-stems` (forms unverified) and `religious-everyday-formulas` (never required); recall for the six others | Every concept now has a path `MasteryRule` can book | resolved |
| D9 | Evidentials (A2 vs the author's G23 row) | Converb + ኖረ is an inferential/mirative strategy | (no finding) | For A: the G23 row names two evidential strategies (converb + ኖረ, reportative አሉ); "no evidential morphology" stays true | The author's "no evidential system" left the inferential homeless | resolved |
| D10 | Polite-you transfer (A5 vs the author) | fr and hi predict 2pl agreement errors | (no finding) | For A in the notes and the map's fr and hi contrast notes; the author had said es, fr, pt-BR, hi transfer the T/V idea well | vous and आप are 2pl in form; እርስዎ takes 3pl | resolved |
| O1 | Grammar corrections rest on AI memory [I] | ሳ- without -ም; converb + ኖረ against + ዐወቀ; ቢ- as the general if and ቢ- … ኖሮ … ነበር; 1sg አል-; polite 3pl with ነዎት and -ዎ; ሆነ as suppletive copula; multiplicative numerals; ጠ/ጨ and the irregular-form list | Condolence formulas, verb type labels, the clitics -ስ and -ማ (from the author's open questions) | Read Leslau 1995 or 2000 at the page before content is written on these | No source was opened; AI only (map call 17) | owner |
| O2 | Level order against a published learner sequence (A15) | Leslau 2000 lesson order, FSI/DLI, the Ethiopian MoE L2 syllabus | — | Order stays *(judgement)* until one is opened and cited [V] | Nothing was opened (map call 18) | owner |
| O3 | Amharic grader validation for the B2–C2 criteria (B8) | — | The criteria are checklists; the grader is unvalidated for Amharic | Validate the frontier-model grader against a small hand-checked set (two models agreeing) before these criteria count | Brief §5 puts Amharic LLM quality at the tier-3 process (map call 19) | owner |
| O4 | WAXAL collection protocol (B14) | — | The card says "transcribed natural speech"; the counts suggest prompted description | Read the WAXAL paper's protocol | Inference from counts only (map call 20) | owner |
| O5 | Counsel questions | — | ODC-By with CC BY-SA in one derived database; whether any rank table ships | Listed in `frequency/am.md`, Licence obligations; with the HornMorpho GPL-3.0 server-only reading (licence file not opened) and Leyu provenance | Legal reading needs counsel (map call 21) | owner |
| O6 | FE-21 recognition-only exemption | — | Two grammar ids need it (`geez-and-archaic-forms-recognition`, `frequentative-stems`) | `recognitionOnlyIds` must list all 11 recognition-only ids when Amharic is wired | Owner's FE-21 decision (map call 22) | owner |
| O7 | Curriculum index counts | — | — | `docs/curriculum/README.md` should read am 219 (71/48/36/27/21/16), not 209 | Out of scope for this session (file owned elsewhere) (map call 23) | owner |
| O8 | Author's open questions | Neither reviewer objected to the questions | — | Answering negative yes/no questions; intonation contours; the timing of strong language; Leipzig (unverified); the map's judgement calls 1–12; a paid linguist review (not assumed) | Need a published source or an owner decision (map call 24) | owner |
| O9 | Per-entry feed lines and Talk-scene markers (B6/D6) | — | Wanted in every phrasing and register entry | Category default applies until entries are refined by hand | Content-authoring scope (map call 25) | owner |
| M1 | Frequency primary licence under the standard (migration) | — | — | FineWeb-2's ODC-By 1.0 allows commercial use and has no ND term but is not in `STANDARD.md` §2.4's allowed set; FLEURS `am_et` (CC BY 4.0, read today) is the primary and FineWeb-2 a companion for ranks past ~300, pending the owner: add `odc-by-1.0` to the allowed set, accept it as a companion, or wait for the pool | The suite's licence rule; no source was dropped (map call 16) | owner |
| M2 | New concept `confusable-verbs-am` (migration) | — | — | Added at B1 for the domain `v-confusable-verbs`, which had no concept; checked by reviewer C (Post-migration check, C1): pairs, glosses, level and prerequisites agree with the checker's recall; the forms ወሰደ, አመጣ, ዐወቀ, ተዋወቀ stay [I] under the general rule for [I] forms (map call 6) | The independent check this row asked for is done; no text change was needed (map call 26) | resolved |

---

## Post-review changes (migration)

Substantive changes made on 9 December 2026 while migrating to `STANDARD.md`, which neither
reviewer saw. No concept id was renamed, re-levelled or removed; `validate.py` reports OK with
219 concepts.
1. **Map coverage block.** `## Completeness checklist` added to `docs/curriculum/am.md` with a row
   for each of the 65 domains of `STANDARD.md` §3.3 and seven `specific` rows, built from the
   interim §1 table (kept beneath the block). No domain is `n/a` and none needs `late:`. Domains
   the interim checklist did not name were mapped to existing concepts with an [I] note:
   `g-adverbs` (no adverb suffix; manner by a word + አለ, frequency words, preverbal position),
   `g-future-anteriority` (ከ- + perfective), `g-sequence-of-tenses` (none: relative tense from the
   main verb), `g-mood-full` (እንዲ- against እንደ-), `g-case-system` (only accusative -ን and
   genitive የ-).
2. **One concept added:** `confusable-verbs-am` (B1, vocabulary; prerequisites `common-verbs`,
   `verb-types-and-irregular-verbs-am`; can-do `cando.b1.vocabulary`), because
   `v-confusable-verbs` had no concept. Counts 218 → 219, B1 35 → 36, vocabulary 45 → 46,
   level-up 184 → 185. Its forms are [I] except ሄደ (FineWeb-2) and ወጣ, ገባ (FLEURS) [V-att]. Owner
   row M2.
3. **Notes restructured** to the five fields. The interim fields were carried over without loss
   (mapping in the notes header). **New text:** the **Pitfalls** of the vocabulary,
   pronunciation, phrasing and register entries that had no errors line, and of `reciprocal-stems`
   and `by-doing-be-me` (from the map's contrast notes where one exists, otherwise [I]); a
   **Form** line naming the prerequisites' frames for phrasing and register entries that had no
   frame line; the **Sources** field of every entry (quoting the map row's sources and example
   forms, with the map's [M-att] quoted as [V-att: FineWeb-2 sample, via map]); the level rank
   band in each vocabulary **Form**.
4. **Frequency primary changed** from FineWeb-2 (ODC-By 1.0) to FLEURS `am_et` (CC BY 4.0) to
   meet the standard's licence rule; FineWeb-2 is kept as a companion pending the owner (M1). The
   CC BY 4.0 legal code, the FLEURS card and its commit, and ODC-By §3.1 were read today [V]; the
   FLEURS `am_et` transcripts were downloaded and counted (1,922 sentences, 31,914 tokens)
   [V computed]. Proposed band edges `[500, 1_000, 2_000, 3_000, 5_000, 7_500, 10_000]` are new
   *(judgement)*. The map's "Vocabulary targets per level" method was rewritten to match.
5. **Phonology file.** IPA consonant and vowel tables and the allophone rules transcribed today
   from Wikipedia's *Amharic* "Phonology" section, which cites Hayward and Hayward (1999) [V,
   secondary]. They add what the interim notes did not say: /b/ → [β̞] between sonorants, /sʼ/
   mostly [tsʼ], the tap/trill split by gemination, fronting and rounding of the central vowels,
   and the article's "no consensus on stress". The labialised h of `labialised-consonants-am` is
   not in the source table and is flagged [I]. The **Common errors** and **Minimal pairs** lines
   of the 34 pronunciation entries are new (map contrast notes or [I]); "Speech technology notes"
   adds numbers, abbreviations and loanwords as "not measured".
6. **Map judgement calls 13–26** added for the owner rows above, a migration revision note in the
   map header, and the FLEURS and Wikipedia readings added to the map's Sources.
7. **Blockers:** none outstanding. A1 and A2 were applied in the interim pass; the migration did
   not reopen them.

---

## Interim resolution table (9 Dec 2026, kept verbatim)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `without-sa-m` re-described in the map row, implementation line (display name now "Without / before doing: ሳ-") and notes: ሳ- + negative imperfective stem (ሳ- + ይ-/ት-/ል-…), **no final -ም**, meanings "without" and "before"; the id keeps "-m" for permanence only. Typical error "adding -ም by analogy with `negation-al-m`" added. | The map's own example has no -ም; the resolver's recall agrees [I]. |
| A2 | accepted | `aspectual-auxiliaries-am` re-described (map row, implementation line, notes): experiential converb + ዐወቀ (ያውቃል type); inferential/mirative converb + ኖረ, recognition first; inceptive infinitive + ጀመረ; completive converb + ጨረሰ; durative እየ- + imperfective + ቆየ (also converb + ቆየ); ገና + negative. Mastery now one typed experiential, one "not yet" and recognition of the inferential. G8 and G23 rows rewritten: no evidential morphology, but two evidential strategies (converb + ኖረ, reportative አሉ). §5 item 3 updated. | Agrees with the resolver's recall [I]. As written the concept taught a false meaning. |
| A3 | accepted | `hypothetical-conditional-bi` **re-levelled B1 → A2** and re-described as the general conditional ቢ-/ብ-/ብት-/ብን- + imperfective (real and hypothetical; -ም for "even if"), with a Revision note and an A2 placement bullet. `conditional-ke` re-described as "if/once" (condition seen as realised). `counterfactual-past-am` re-described as ቢ- + imperfective + ኖሮ, main clause + ነበር. Typical-error lines corrected. G21 row updated. | ቢ- is the "if" learners hear first [I]. Re-levelling (rather than recognition inside `conditional-ke`) lets A2 learners produce it; prerequisites (`conditional-ke`, `past-copula-neber`) are A2, so validate stays OK. See D2. |
| A4 | accepted | `negation-al-m` (map row, implementation line, notes): the present-future 1sg is አል- … -ም (አይ- + እ- → አል-); contrast አልሄድም with አልሄደም by the last letter's order, added as a typical error and a minimal-pair item; አልሄድም added to the example column as [I]. | Among the most frequent A1 forms; the resolver's recall agrees [I]. |
| A5 | accepted | `polite-you-ersso` (map row, implementation line, notes) and the G29 row: 3rd-person-plural agreement, the copula ነዎት, the possessive -ዎ, never the 2pl forms. The transfer line now predicts 2pl errors for fr and hi; the map's fr and hi contrast notes say the same. -ዎ added to `possessive-suffixes` (map and notes). | Correct [I]; the old transfer claim would have mis-steered fr and hi content. |
| A6 | accepted | `past-copula-neber` re-described (map and notes): ሆነ supplies the copula's future ይሆናል, infinitive መሆን and "become" (ሆነ, ሆኗል). `possibility-yichalal` separates the future reading of ይሆናል from "probably". `hopes-plans-ambitions` and `want-and-can` point to መሆን for "want to become". G7 row fixed. | A real gap at A2 [I]; A2 rather than A1 because ነው covers A1 needs *(judgement)*. |
| A7 | accepted | The notes block now reads: 7 a.m. is 1 o'clock, noon is 6 o'clock, 6 p.m. is 12 o'clock; add or subtract six hours. The map description adds "(7 a.m. is 1 o'clock)". | The old line taught an off-by-one conversion. |
| A8 | accepted | (a) the ነበር rule by use; (b) "her" -(ኣ)ት; (c) "multiplicative-additive: ፻ and ፼ multiply the sign before them"; (d) the map and notes give -al with he, -allähu with I, -allä- before other endings. | Small, correct [I]. |
| A9 | accepted | ጠ/ጨ added to `script-derived-rows` (map row, implementation line, notes) and to the map's Confusables. The `script-irregular-forms` notes block now matches the map (second-order ሩ, ፉ, plus fourth/sixth-order shapes to list from a school chart, verify). | Consistency; ጨ/ቸ was already a confusable. |
| A10 | accepted | Inventory now "i, ɨ, u, e, ä, o, a" (no "(ə)"). The learner romanisation writes the sixth order *ɨ*, with a note that scholarly schemes use ə for the first order; judgement call 3 and the notes' `script-sixth-order` and §3 follow. | Removes a symbol clash in the contrast the vowel concept teaches *(judgement)*; scheme stays open (call 3). |
| A11 | accepted | ከ- … ጋር added to the A1 frames (map row, implementation line, example column [I], notes), with እንደ- as a label in the notes. በ- … ምክንያት not added (optional in the finding). | A1-frequency frame [I]. |
| A12 | accepted | Map and notes now list the Christian እግዚአብሔር ይመስገን, the faith-neutral ተመስገን and the Muslim Arabic-origin formula by description (fidel spelling to verify; no fidel written for it). The concept also became recognition-only (see B7). | Removes the contradiction without inventing a spelling. |
| A13 | accepted | Example columns now hold labels: "infinitive + ፈለገ, infinitive + ቻለ" (with the single word እችላለሁ), "እየ- + imperfective + ነው", "ዝም + አለ", "ሊሆን, ይችላል, ይሆናል, ይመስለኛል" (single words; the description says ሊ- + ሆነ + ቻለ). The notes repeat the labels; ሄዶ ነበር became "converb + ነበር". | `can-do.md` §3. Fixed formulas: see D1. |
| A14 | accepted | The recognition-only varieties now say "rural northern Shewa (e.g. Menz)", the urban Shewa speech of the capital being the model (map Dialect section, both C2 rows and implementation lines, notes). Notes §4 rule 2: the ኸ→ሀ fold is for counting only; ኧ in interjections is a glottal ä. | Removes a contradiction; keeps the fold safe. |
| A15 | accepted | Map "Reference descriptions" gains a "Not yet checked" bullet (Leslau 2000 lesson order, FSI/DLI, Ethiopian MoE L2 syllabus); notes §5 item 11. Order stays *(judgement)*. | An honest open item; nothing was opened today. |
| B1 | accepted | The map's "Vocabulary targets per level" method now states the interim FineWeb-2 primary (owner to confirm) and why; the map's resolver Revision note records it; notes §5 Q1 names both the brief and the map. | One plan in both documents. The choice itself stays an owner decision (D7). |
| B2 | partly | Leyu (Addis Ababa) and BDU licences **checked at the source today: `cc-by-4.0`** [V]. Notes §4 now names them as the preferred spoken check columns (no share-alike), with their limit (read speech, 8 kHz); adds a CC BY learner-text column for A1–A2 (ASb CC BY books, Global Storybooks minus 11 BY-NC, StoryWeaver) [V-doc]; puts VOA under "not used for ranking" with the reason; demotes WAXAL to an optional third column. | **Not done:** counting the Leyu, BDU and storybook texts and comparing their top-1,000 (notes §5 item 14). That is a measurement job, not a text fix. |
| B3 | accepted | The A1 band row no longer says "re-weighted by WAXAL". Notes §4: any bundled table is built from FineWeb-2 counts only; WAXAL or any BY-SA set may influence only the server-side ordering (`vocabulary-frequency-plan.md` §1.2 case A); the map's server-side-ranks rule is preferred. Counsel question added (§5 item 16). | As B proposed. |
| B4 | accepted | `script-reading-fluency` adopts §2.4 (two `gate` passes on different days, 10 known words, aids off, 9 of 10, time budget); only the Ethiopic budget is a judgement (3 s per word proposed). **Prerequisites added:** `script-ejective-letters`, `script-remaining-rows`, `script-irregular-forms`, `script-punctuation`. `validate.py` OK. | The gate now covers every A1 reading concept; handwriting and keyboard input are writing skills and stay outside it *(judgement)*. |
| B5 | accepted | The §2 default paragraph now follows `MasteryRule`: two days, recognition and recall, a typed or `SceneJudge` productive use for grammar, spoken repeats as practice only. `numbers-time` asks a typed price from audio. `seven-vowels-am`, `ejective-consonants`, `gemination-contrast`, `labialised-consonants-am` and `ejectives-in-connected-speech` are mastered by heard-pair discrimination plus dictation until phoneme scoring exists. | Matches the code. |
| B6 | partly | The default paragraph adds the feed path (card types for recognition, recall and a single-turn typed productive item) and a **Talk scene** marker for multi-turn evidence, routed by the planner for feed-only learners. Blocks edited in this pass carry the marker or a feed line (`greetings-politeness`, `polite-you-ersso`, `introducing-yourself`, `summarising-a-short-text`, the B2–C2 blocks of B8). | Per-block feed lines in the remaining ~60 phrasing and register blocks are content-authoring work; the default covers them (D6). |
| B7 | accepted | Reconciled to one authoritative list (the map's, now 11). Added: `frequentative-stems` (forms unverified; FE-21 exemption extended) and `religious-everyday-formulas` (never required). Given recall evidence instead: `amharic-english-mixing` (type the Amharic frame around a given English word), `idioms` and `proverbs-and-references` (type the missing word of an attested item), `ideophones-and-expressive-verbs` (type the attested ideophone), `irony-and-understatement` (type a plain paraphrase), `ejectives-in-connected-speech` (dictation). | Every concept now has a path `MasteryRule` can book. See D8. |
| B8 | accepted | The nine named blocks now name the item type, a threshold and observable criteria (e.g. polite pronoun and 3rd-plural agreement + one listed hedge + an acknowledgement + no bare imperative), graded by the frontier model with a second-model cross-check; `fine-modification` and `connotation-and-nuance` are checked against an answer set; "gist" in the C2 recognition blocks became "four of five content questions". Notes §5 item 13 asks to validate the Amharic grader first. | Criteria are now checklists, not impressions. |
| B9 | partly | `ethiopian-time-and-calendar` at A1 now asks only reading an Ethiopian clock time and recognising a ዓ.ም date; full date conversion moved to `invitations-and-arrangements` (A2), which already depends on it. `days-months-seasons` asks weekday recall and month recognition, no arithmetic; `relaying-simple-information` asks a clock time read, no date conversion. | **Prerequisite kept:** this pass may add prerequisites but not remove them (D4). The overload B named is removed through the mastery evidence. |
| B10 | accepted | Prerequisites added: `introducing-yourself` ← `possessive-suffixes`, `prepositions-and-postpositions-am`; `obligation-allebet` ← `prepositional-suffixes-l-b`. The greetings block says the -ስ "and you?" is a chunk before B1, and the clitics block says so too. | No cycles; `validate.py` OK. |
| B11 | rejected for this pass | No prerequisite changed. Notes §5 item 12 records the question for the owner and allows the planner to schedule listening items as practice before the script concept is proved. | Removing a prerequisite is outside this pass's permitted edits, and B's alternative (script depends on sound) creates cycles. See D3. |
| B12 | accepted | Notes §4: the §4.3 notice is given on the §4.3(a) model with both links; "no share-alike on Produced Works; a conveyed derivative database stays under ODC-By (§4.2(a), §4.4)"; the Common Crawl §1–3 reading is recorded as reviewer B's [V]. | Precise wording. |
| B13 | accepted | ሄዶ ነበር → "converb + ነበር"; ደህና ነኝ → "ደህና + copula 1sg" in the notes and the map's example column. | `can-do.md` §3. See D1. |
| B14 | accepted | Notes §4 now tags the counts [V computed] and the reading "[I, inferred from counts]", quotes the card's "transcribed natural speech", and opens §5 item 15 (read the WAXAL paper's protocol). | Evidence-tag honesty. |

**Counts:** 29 findings (A: 2 blockers, 4 majors, 9 minors; B: 9 majors, 5 minors). Decisions:
**25 accepted, 3 partly** (B2, B6, B9), **1 rejected for this pass** (B11).

---

## Interim verdict (9 Dec 2026, kept verbatim)

**PASS WITH OPEN ITEMS.** Both blockers (A1, A2) and all four of Reviewer A's majors (A3–A6) are
fixed in `docs/curriculum/am.md` and `docs/curriculum/notes/am.md`. Six of Reviewer B's nine
majors are fully fixed (B1, B3, B4, B5, B7, B8). Three are partly fixed (B2, B6, B9), and their
remainders are listed below as open majors. The map has 218 concepts (71/48/35/27/21/16; 184 for
level-up), the notes have 218 blocks, and `validate.py` reports OK. Both reviewers and the
resolver were AI. **No native speaker checked this work.**

**Open items:**
1. **(open major, B2)** Count the CC BY check columns: Leyu and BDU transcripts (spoken) and the
   ASb, Global Storybooks and StoryWeaver Amharic texts (learner). Compare their top-1,000 with
   filtered FineWeb-2 before the A1–A2 bands are frozen.
2. **(open major, B1/D7)** The owner confirms filtered FineWeb-2 as the interim primary ranking
   source and updates `docs/languages/am.md` §2.1.
3. **(open major, B9/D4)** The owner decides whether to drop `ethiopian-time-and-calendar` as a
   prerequisite of `days-months-seasons`. The A1 overload is already removed through mastery
   evidence.
4. **(open, B6/D6)** Per-block feed lines and Talk-scene markers for the phrasing and register
   blocks not edited in this pass.
5. **Grammar corrections rest on AI memory [I].** These need a reading of Leslau 1995 or 2000 at
   the page:
   - ሳ- without -ም;
   - converb + ኖረ (inferential) against converb + ዐወቀ (experiential);
   - ቢ- as the general "if", and ቢ- … ኖሮ … ነበር;
   - the 1sg negative አል-;
   - polite 3pl agreement with ነዎት and -ዎ;
   - ሆነ as the suppletive copula;
   - the multiplicative numerals;
   - ጠ/ጨ and the irregular-form list;
   - the condolence formulas, verb type labels and the clitics -ስ and -ማ.
6. **Level order** against a published learner sequence (A15; notes §5 item 11).
7. **Sound-before-script prerequisites** (B11/D3; notes §5 item 12).
8. **Amharic grader validation** for the B2–C2 criteria (notes §5 item 13).
9. **WAXAL collection protocol** (B14; notes §5 item 15).
10. **Counsel:**
    - combining ODC-By and CC BY-SA data in one derived database;
    - whether any rank table ships;
    - the HornMorpho GPL-3.0 server-only reading (its licence file was not opened);
    - the Leyu provenance.
11. **FE-21 exemption** for two grammar ids (`geez-and-archaic-forms-recognition`,
    `frequentative-stems`). `recognitionOnlyIds` must list all 11 recognition-only ids when
    Amharic is wired.
12. **Index out of scope:** `docs/curriculum/README.md` still shows am at 209
    (70/42/33/27/21/16). It should read 218 (71/48/35/27/21/16).
13. **Author's open questions** carried forward (notes §5):
    - answering negative yes/no questions;
    - intonation contours;
    - the timing of strong language;
    - Leipzig (unverified);
    - the map's judgement calls 1–12;
    - a paid linguist review, which is an owner decision and is not assumed.

The interim open items 1–13 above are now the owner rows of the Disagreement log (D3, D4, D5, D7, O1–O9); none is open.

---

## Post-migration check (reviewer C)

**Who and what.** A third AI checker (workflow reviewer C, 9 Dec 2026; lens: linguistic accuracy
and evidence honesty), independent of reviewers A and B and of the migration author, checked only
the material listed in "Post-review changes (migration)" above. **AI only:** no native speaker
checked this either.

**What was read or re-run today (9 Dec 2026):** `STANDARD.md` §2 ground rules; the new concept
`confusable-verbs-am` (map row, implementation line, coverage row, notes entry); the coverage
block's 65 domain rows and 7 `specific` rows; the Pitfalls of all 151 vocabulary, pronunciation,
phrasing and register entries plus `reciprocal-stems` and `by-doing-be-me` (about 90 read in
full, the rest scanned; grammar first), with their migration-written Form lines; the phonology
IPA tables against Wikipedia's *Amharic* raw wikitext (consonant and vowel tables, allophones,
stress, gemination; fetched with curl today [V, secondary]); all 34 **Common errors** and
**Minimal pairs** lines; the frequency gate block, re-fetching `licence_url` (CC BY 4.0 legal code,
HTTP 200, §2(a)(1) text present, no NonCommercial or NoDerivatives term [V]), the FLEURS card
(`license: - cc-by-4.0`) and the Hugging Face API (commit `70bb2e84…`, tag `license:cc-by-4.0`)
[V], ODC-By 1.0 §3.1 (quotation matches [V]) and the FLoRes-101 abstract (arXiv 2106.03193 [V]).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | map, notes | `confusable-verbs-am` | minor | Checked: ወሰደ take (away) / አመጣ bring, ዐወቀ (also spelt አወቀ) know facts and people / ተዋወቀ get acquainted, ሄደ / ወጣ / ገባ agree with the checker's recall [I]; B1 and the prerequisites `common-verbs`, `verb-types-and-irregular-verbs-am` are sensible; the es/fr/pt-BR saber/savoir pitfall is right in direction. No text change. | applied (M2 resolved) |
| C2 | notes | 71 phrasing and register entries (shared Pitfalls sentence) | minor | The migration's shared line "word-for-word transfer of the learner's own frame order (verb before object …)" was false for hi, which is verb-final like Amharic (map contrast notes, hi). Now names en, es, fr, pt-BR, zh-Hans for verb before object and says hi is verb-final. | applied |
| C3 | notes | `family-vocab` | minor | Pitfall claimed en learners miss maternal/paternal distinctions, but English has none either; Amharic አጎት/አክስት cover both sides [I]. Rewritten: the side is said descriptively; hi and zh-Hans learners expect separate terms [I] (verify). | applied |
| C4 | notes | `home-vocab` | minor | "ቤት is both house and room" overstated: room is ክፍል; ቤት heads compounds for rooms and places [I]. Rewritten, (verify). | applied |
| C5 | notes | `cause-and-consequence` | minor | "ስለ- on a noun (about)" omitted "because of", its other common reading [I]. Now "about, or because of" against ስለ- + relative verb. | applied |
| C6 | notes | `reciprocal-stems` | minor | Pitfall said en and fr learners wrongly "add each other as a separate word", but Amharic itself can add እርስ በርስ (the entry's own Use says so), and fr marks reciprocals with se. Rewritten. The Form gains the reduplicated type (ተረዳዳ type) [I] (verify). | applied |
| C7 | map | coverage row `g-adverbs` | minor | "manner is a word + አለ" left out the main manner strategy, በ- + noun [I]. Row now names it and adds `prepositions-and-postpositions-am`. | applied |
| C8 | map | coverage row `g-sequence-of-tenses` | minor | "reported speech keeps the speaker's tense" was ambiguous; now "a direct quote with አለ that keeps the original speaker's persons and tense" [I], matching `informal-go-between`. | applied |
| C9 | frequency | Sources table, "Why FLEURS", Checks | minor | FLEURS text was called "Wikipedia-derived" without saying it is translated from English (FLoRes-101 abstract: "sentences extracted from English Wikipedia" [V]; translation [I]). Translation effects now stated as a known weakness of the primary. | applied |
| C10 | phonology | Inventory, Length | minor | "Almost every consonant can be geminated" was tagged [V, secondary], but the Wikipedia section says only that gemination is contrastive, and is marked unreferenced. Tag split: contrast [V, secondary, unreferenced section]; "almost every" [I]. | applied |
| C11 | phonology | Inventory, Tone | minor | "None [V, secondary: the article describes no tone]" used absence of mention as verification. Re-tagged [I]. | applied |
| C12 | phonology | IPA tables, allophones, stress | none | Consonant and vowel tables, the four allophone rules and the stress quotation match the wikitext read today, including the Ethiopianist ⟨ə⟩/⟨ä⟩ notation. The hʷ flag stays [I]. | applied (no change needed) |
| C13 | phonology | 34 Minimal pairs lines | none | Every line is letter labels, a description or real words: ገና gäna/gänna, አለ alä/allä, ሂድ/ሂጂ, ቋንቋ, ኳስ, ሥራ/ስራ. No line offers a non-pair as a pair; ብር bərr is honestly given as a single example. Nothing removed. | applied (no change needed) |
| C14 | frequency | gate block | none | The primary did change (FineWeb-2 ODC-By → FLEURS `am_et` CC BY 4.0). `primary_licence: CC-BY-4.0`, `commercial_use: yes`, `share_alike: no` are accurate; `licence_url` re-read today (HTTP 200); `version_pin` matches the API. ODC-By stays out of the primary as the suite requires (M1 unchanged). | applied (no change needed) |
| C15 | map, notes | C2–C9 corrections | minor | The corrections above rest on the checker's recall [I], like the reviewers' own. | owner (map call 27) |

**Spot-check result.** About 90 migration-written Pitfalls and Form lines read in full, grammar
first. Six had a false or misleading claim (C2–C6, C8). No invented target-language sentence was
found in the migration material: every target-language string is a label, a single form or a
two-word chunk. Remaining entries had no finding. **Counts:** 15 rows (12 minor, of which C1 needed no
text change; 3 checks with severity none), 14 applied, 1 owner (C15, map call 27). The log's M2 is now resolved; `owner_rows` drops
from 15 to 14. Nothing is open. Re-run after the edits: `validate.py` OK and
`acceptance.py --lang am` C1–C6 pass.

## Lead note (9 Dec 2026): FLEURS licence made consistent

Reviewer C for Hausa found that FLEURS transcripts are FLORES-200 sentences, and the FLORES README says "FLORES-200: CC-BY-SA 4.0" (re-read with curl by the lead today [V]). For consistency across languages, `frequency/am.md` now declares `CC-BY-SA-4.0` with `share_alike: yes`. Commercial use is unaffected. Counsel decides which licence governs (owner item, as for ha).


## Evidence pass (sources fetched)

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Amharic (phonology, writing system, grammar, references) | https://en.wikipedia.org/wiki/Amharic | fetched 2026-12-09 (two chunks; summary form, tables not verbatim) | consonant and vowel tables, allophones, 34 + 49 script counts, homophone series incl. tsʼ, stress, H&H 1999 pp. 44-51 reference, SOV, dialects | 3 | 0 |
| 2 | WALS 13A Amharic | https://wals.info/valuesets/13A-amh | fetched: "No tones", cites Hayward and Hayward 1999 | tone | 2 | 0 |
| 3 | WALS 81A Amharic | https://wals.info/valuesets/81A-amh | fetched: SOV, cites Leslau 1995 | word order (no [I] left to upgrade; map cites Leslau 2000) | 0 | 0 |
| 4 | WALS language page | https://wals.info/languoid/lect/wals_code_amh | fetched, value table empty | none | 0 | 0 |
| 5 | PHOIBLE language page | https://phoible.org/languages/amha1245 | fetched: SPA 131 (59 listed), UPSID 219 (37), UZ 2156 (68) | inventories exist | 0 | 0 |
| 6 | PHOIBLE SPA 131 | https://phoible.org/inventories/view/131 | fetched | hʷ present | 1 | 0 |
| 7 | PHOIBLE UZ 2156 | https://phoible.org/inventories/view/2156 | fetched (Hayward and Hayward 1992) | geminate list; "almost every consonant geminated" not supported, left [I] | 0 | 0 |
| 8 | Unicode Ethiopic chart | https://www.unicode.org/Public/18.0.0/charts/PDF/U1200.pdf | fetched (PDF read locally) | XWA U+1288, punctuation U+1361-1368, numerals | 1 | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched | grant, ShareAlike, commercial use | 0 (already [V]) | 0 |
| 10 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched | no NC/ND/SA | 0 (already [V]) | 0 |
| 11 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched | §3.1 commercial use, no share-alike | 0 (already [V]) | 0 |
| 12 | FLEURS card (raw README) | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched (first 100k chars) | cc-by-4.0, 102 languages, am_et splits | 0 (already [V]) | 0 |
| 13 | FLORES README | https://github.com/facebookresearch/flores/blob/main/README.md | fetched | "FLORES-200: CC-BY-SA 4.0" | 0 (already [V]) | 0 |
| 14 | FLoRes-101 abstract | https://arxiv.org/abs/2106.03193 | fetched | 3001 sentences, 101 languages, professional translators; Amharic's membership not in the abstract, so "translated into Amharic" stays [I] | 0 | 0 |
| 15 | HornMorpho repository | https://github.com/hltdi/HornMorpho | fetched | GPL-3.0, 5.3.6 | 1 | 0 |
| 16 | GPL-3.0 text | https://www.gnu.org/licenses/gpl-3.0.en.html | fetched | no network-use clause | 1 | 0 |
| 17 | FLEURS dataset page (HTML) | https://huggingface.co/datasets/google/fleurs | unreachable: only navigation returned (page truncated); raw README used instead | - | 0 | 0 |
| 18 | JIPA "Amharic" (Hayward and Hayward 1999) | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/article/amharic/ | unreachable: HTTP 404 (and the Handbook is a book, not that journal article) | - | 0 | 0 |
| 19 | Wikipedia, Gemination | https://en.wikipedia.org/wiki/Gemination | fetched, no Amharic alä/allä mention in the first 100k chars; existing tag naming it left as is | - | 0 | 0 |

Rows 17 and 18 are unreachable (2); the other 17 were fetched (row 4 returned no values).
The upgrade count is 9 tags (3 + 2 + 1 + 1 + 1 + 1 from rows 1, 2, 6, 8, 15, 16).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|

No claim was contradicted by a fetched source.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 1 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (11 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-am-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 2 | `phonology/am.md:61` | [V PHOIBLE SPA 131, phoible.org/inventories/view/131, read 2… | hold | U1200.pdf: 1288 ETHIOPIC SYLLABLE XWA; PHOIBLE 131 lists hʷ |
| 4 | `phonology/am.md:90` | [V, secondary; ጸ/ፀ as one tsʼ written in two series: Wikiped… | hold | Amharic raw syllabary: ጸ and ፀ rows both [sʼ] ~ [t͡sʼ] |
| 6 | `phonology/am.md:450` | [V Wikipedia Amharic, en.wikipedia.org/wiki/Amharic, read 20… | hold | raw reference list: Hayward & Hayward 1999, Handbook, pp. 44–51 |
| 7 | `phonology/am.md:451` | [V]… | hold | generic |
| 10 | `frequency/am.md:117` | [V GPL-3.0 text, gnu.org/licenses/gpl-3.0.en.html, read 2026… | unverified | github.com/hltdi/HornMorpho page returns 403 through the session proxy; GPL-3.0 confirmed from the raw setup.py header and the GPL text (section 0 quote found), but 'version 5.3.6 listed on the repository page' could not be verified: retagged [I] |

Full re-check of the remaining 6 upgrades (gate failed on the sample): 1 further error(s).

| # | file:line | result | note |
|---|---|---|---|
| 9 | `frequency/am.md:117` | unverified | as [10] |

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- frequency/am.md HornMorpho: GPL-3.0 [V setup.py header]; 'version 5.3.6 listed on the repository page' [I, page unreachable]
