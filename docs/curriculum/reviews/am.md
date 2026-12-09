# Amharic (am): reviews, resolution and verdict

**Date:** 9 December 2026 (session 8, languages B). **Files reviewed:** `docs/curriculum/am.md`
(the map) and `docs/curriculum/notes/am.md` (the teaching notes), as the author left them: 218
concepts, 218 notes blocks, `validate.py` OK. Format: `docs/curriculum/notes/README.md` §4.

**AI only.** Both reviewers and the resolver are AI. **No native speaker or Amharic linguist
checked any of this work, and none is promised.** Every grammar correction below comes from the
reviewers' and the resolver's memory of Leslau (1995, 2000) and Appleyard (1995) [I]. None of
those books was opened at the page today. The open items say which claims matter most.

Each reviewer worked without seeing the other's findings. Reviewer A checked linguistic accuracy.
Reviewer B checked learning design, evidence and the frequency-source licence. The resolver judged
each finding on its merits and checked these claims against the repository and the web:
- the `MasteryRule.swift` header: two days, recognition and recall, a productive use for grammar
  (typed or `SceneJudge`), "say it" proves nothing, the recognition-only exemption, and both the
  lesson and feed paths booking evidence through one recorder [V-doc];
- `ConceptTaxonomy.recognitionOnlyIds` and how `productive` is set from it [V-doc];
- `non-latin-foundation.md` §2.4, the gate rule B4 quotes (two `gate` passes on different days,
  10 known words, 9 of 10, a per-script time budget) [V-doc];
- the prerequisite rows that B4, B9, B10 and B11 name, in the implementation list;
- `docs/languages/am.md` §2.1 rows 3, 4 and 7, and `african-creole.md` §1 (ASb, Global
  Storybooks, StoryWeaver figures) [V-doc];
- the Leyu (Addis Ababa) and BDU licences, read today in the Hugging Face API metadata:
  both `cc-by-4.0` [V: https://huggingface.co/api/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect,
  https://huggingface.co/api/datasets/chappM/amharic-bdu-asr].

The resolver did not re-open the FineWeb-2, ODC-By, Common Crawl or WAXAL pages; Reviewer B's
re-check of all four today is accepted as reported and tagged as such in the notes.

**Result after resolution:**
- `docs/curriculum/am.md` still has **218 concepts**, and the notes still have **218 blocks**:
  one per id, in map order, each with the map's level and category [V computed, resolver
  script].
- One concept was re-levelled: `hypothetical-conditional-bi` moved from B1 to A2. Per-level
  counts are now 71/48/35/27/21/16. The level-up count stays at 184 (49/42/33/26/20/14).
- Seven prerequisites were added and none removed. No id was renamed or deleted.
- The recognition-only list grew from 9 to 11.
- `python3 docs/curriculum/validate.py docs/curriculum/am.md` reports OK [V computed].

---

## 1. Reviewer A: linguistic accuracy

Reviewer A judged forms and placements against Leslau 1995/2000 and Appleyard 1995, all from
memory [I]. No CEFR-style inventory exists for Amharic. Reviewer A opened no external source
today and ran `validate.py` (OK).

| # | Severity | Finding (summary) | Concept ids |
|---|---|---|---|
| A1 | blocker | "Without / before doing" was described as ሳ- with the negative -ም. The construction is ሳ- + the negative imperfective with **no** final -ም (the map's own ሳይሄድ has none). As written, learners would add -ም and produce a non-existent form. | `without-sa-m` |
| A2 | blocker | Converb + ኖረ was labelled experiential ("has ever done"). It is the inferential/mirative ("it turns out"); the experiential is converb + ዐወቀ (ያውቃል type). "Finish" normally takes the converb + ጨረሰ, and the durative is mostly እየ- + imperfective + ቆየ. The G23 row's "no evidential system" left the inferential with no home. | `aspectual-auxiliaries-am`; notes §1 G8, G23; §5 item 3 |
| A3 | major | The conditionals were framed the wrong way round. ቢ- + imperfective is the ordinary "if" for real and unreal conditions; ከ- + perfective is the narrower "if/once". The counterfactual takes ቢ- … ኖሮ in the if-clause and ነበር in the main clause. | `conditional-ke`, `hypothetical-conditional-bi`, `counterfactual-past-am` |
| A4 | major | The negation rule gave wrong 1sg forms. The present-future 1sg negative is አል- … -ም (አልሄድም, አላውቅም), not አይ-, and it differs from the 3sg past negative አልሄደም only by the last letter's order. | `negation-al-m` |
| A5 | major | Polite እርስዎ was called "plural-like". It takes 3rd-person-plural agreement, the copula ነዎት and the possessive -ዎ, not the 2pl forms. The notes claimed fr and hi transfer the T/V idea well, but vous and आप are 2pl in form, so the predictable error is 2pl agreement. The possessive list lacked -ዎ. | `polite-you-ersso`, `possessive-suffixes`; notes §1 G29 |
| A6 | major | ሆነ as the copula's future, infinitive and "become" (ይሆናል, መሆን, ሆኗል) had no home. ይሆናል sat only under "probably", which contradicted the G7 row. | `past-copula-neber`, `copula-new`, `possibility-yichalal`, `hopes-plans-ambitions`; notes §1 G1, G7 |
| A7 | minor | Off-by-one Ethiopian hour: the notes said the day starts at about 6 a.m. as "hour 1". 7 a.m. is 1 o'clock; 6 a.m. is 12 o'clock. | `ethiopian-time-and-calendar` |
| A8 | minor | (a) ነበር inflects as copula or existential but is invariant as an auxiliary; (b) "her" is -(ኣ)ት; (c) Ethiopic numerals are multiplicative-additive, not additive; (d) the imperfective ending is -al with he, -allähu with I. | `past-copula-neber`, `object-suffixes-on-verbs`, `script-ethiopic-numerals`, `present-future-imperfective` |
| A9 | minor | The derived-row pairs omitted ጠ/ጨ. The irregular-forms block in the notes ("third and fourth orders") did not match the map (second-order ሩ, ፉ). | `script-derived-rows`, `script-irregular-forms`, map Confusables |
| A10 | minor | The romanisation used ə for the sixth order while the inventory glossed the first-order ä as "(ə)". That blurs the very ä/ɨ contrast `seven-vowels-am` teaches. | map inventory notes, Reading aids item 1, judgement call 3 |
| A11 | minor | The comitative ከ- … ጋር ("with") was missing from the A1 frames. | `prepositions-and-postpositions-am` |
| A12 | minor | The map said the shown formula is "used by Christians and Muslims", the notes "by Christians". The shown formula is Christian; the faith-neutral ተመስገን was missing. | `religious-everyday-formulas` |
| A13 | minor | Some map example forms were clauses, not labels (መሄድ እፈልጋለሁ, እየሄደ ነው, ዝም አለ, ሊሆን ይችላል, ሄዶ ነበር). Fixed social formulas may stay. | `want-and-can`, `present-progressive-eye`, `compound-verbs-ale`, `possibility-yichalal`, `past-copula-neber` |
| A14 | minor | The taught model is "Addis Ababa and Shewa speech", yet Shewa was listed among recognition-only regional varieties. The ኸ→ሀ fold also folds ኧ of interjections; acceptable for counting, not for grading reading. | map Dialect section, `regional-accents`, `regional-varieties-recognition-am`; notes §4 rule 2 |
| A15 | minor | Level placements rest on memory only; no published learner sequence (Leslau 2000 lesson order, FSI/DLI, the Ethiopian MoE L2 syllabus) is named as an open check. | map "Reference descriptions"; notes §5 |

**Reviewer A overall:** sound in most places: the fidel facts, the inventory, the core A1
morphology, the Ethiopian clock and calendar examples and most of the nine additions. Two
blockers teach false grammar (A1, A2), and four majors (A3–A6). Not PASS from A's side until
A1–A6 are resolved. All of A's grammar judgements are [I].

## 2. Reviewer B: learning design and evidence

Reviewer B re-checked these today:
- `validate.py` (OK; 218 concepts; can-dos covered);
- the 218 notes blocks against the map (one per id, in order, level and category matching);
- the 103 shared ids of `can-do.md` §2;
- the unfiltered FineWeb-2 `amh_Ethi` test file, re-counted (3,973 documents, 1,810,902 tokens;
  the notes' filtered figures sit slightly below, as expected);
- the 25 WAXAL `amh` parquet files exist; FrequencyWords has no `2018/am` file (404, with a 200
  control for fr); wordfreq has no Amharic;
- licences, re-fetched at the source [V]:
  - the FineWeb-2 README (`license: odc-by`, plus the Common Crawl terms);
  - ODC-By 1.0 §4.2–4.4;
  - the Common Crawl terms of use (last updated 7 March 2024), §1–3;
  - the WAXAL README (Digital Umuganda, including Amharic: `CC-BY-SA-4.0`).

| # | Severity | Finding (summary) | Concept ids / place |
|---|---|---|---|
| B1 | major | The notes make spam-filtered FineWeb-2 the primary ranking source, but the map's "Vocabulary targets per level" still said web text is "never the ranking source", and the map's revision note did not mention the change. §5 Q1 named only the brief. | map "Vocabulary targets"; notes §4, §5 Q1 |
| B2 | major | The source choice measured only WAXAL (the one share-alike spoken set) and never assessed the CC BY candidates already listed: Leyu, BDU, the public-domain VOA archive, and the CC BY learner texts (ASb, Global Storybooks, StoryWeaver). None appeared even under "Not chosen". | notes §4 |
| B3 | major | Licence mixing: the A1 band was "FineWeb-2 re-weighted by WAXAL", while WAXAL was "server-side only" and a bundled FineWeb-2 rank table was planned. A bundled WAXAL-influenced table cannot meet both CC BY-SA §3(b) and ODC-By §4.2(a)/§4.4. | notes §4 |
| B4 | major | The reading gate was undefined ("threshold to be tuned"), and six A1 script concepts sat outside its prerequisite closure, including `script-ejective-letters`. A learner could finish A1 without proving ejective against plain. `non-latin-foundation.md` §2.4 already fixes the gate. | `script-reading-fluency`, `script-remaining-rows`, `script-irregular-forms`, `script-ejective-letters`, `script-punctuation`, `script-handwriting-strokes`, `script-keyboard-input` |
| B5 | major | Mastery notes asked for evidence the app cannot record: "typed in fidel or spoken" in the default, "one spoken price", "an intelligible repeat", including for gemination, which no recogniser outputs. The two-day rule was never mentioned. | notes §2 preamble; `numbers-time`, `seven-vowels-am`, `gemination-contrast`, `labialised-consonants-am` |
| B6 | major | Mastery was never described for the feed path. Many criteria need multi-turn Talk scenes ("a full exchange with an elder", "completing a purchase", "polite forms throughout a role play"). | notes §2 preamble; `greetings-politeness`, `everyday-transactions`, `polite-you-ersso` and others |
| B7 | major | The notes gave recognition-only mastery to more concepts than the map's list of nine: `frequentative-stems`, `amharic-english-mixing`, `religious-everyday-formulas`, `idioms`, `proverbs-and-references`, `ideophones-and-expressive-verbs`, `irony-and-understatement`, `ejectives-in-connected-speech`. Under `MasteryRule`, `frequentative-stems` could never be mastered. | as listed |
| B8 | major | B2–C2 criteria could not be checked: "rated polite", "rated effective", "rated engaging", "one rated success", "fluent repair", "gist", "mastery is 80%", with no item type, rubric or grader, while Amharic LLM quality is unvalidated (brief §5). | `summarising-a-short-text`, `polite-disagreement`, `debate-and-persuasion`, `storytelling-and-anecdote`, `building-consensus`, `managing-online-friction`, `fine-modification`, `self-repair-and-restructuring`, `connotation-and-nuance` |
| B9 | major | Calendar arithmetic gated basic A1 concepts: `days-months-seasons` (a base id) and `relaying-simple-information` depend on `ethiopian-time-and-calendar`, whose mastery was converting time and date both ways. Weekday names need none of it. | `ethiopian-time-and-calendar`, `days-months-seasons`, `relaying-simple-information` |
| B10 | minor | Concepts used morphology their prerequisites did not include: `introducing-yourself` (ስሜ, ከ-), `obligation-allebet` (-ብ-, ያስፈልገኛል), and the A1 greetings' -ስ "and you?" (taught at B1). | `introducing-yourself`, `obligation-allebet`, `greetings-politeness`, `topic-and-discourse-clitics-am` |
| B11 | minor | "Sound first" was reversed in the prerequisites: the sound concepts depend on their script concepts, so heritage learners who hear but cannot read are held back. | `seven-vowels-am`, `ejective-consonants`, `gemination-contrast`, `labialised-consonants-am` |
| B12 | minor | Licence conclusions right, wording incomplete: the planned notice lacked the §4.3 "available under this License" wording; "no share-alike" needed the §4.2(a)/§4.4 qualifier for a conveyed derivative database; only the Common Crawl introduction had been read (B read §1–3: no non-commercial term; crawled content stays the originator's responsibility). | notes §4 |
| B13 | minor | New clause-length chunks in the notes: ሄዶ ነበር (constructed) and ደህና ነኝ (a full sentence copied from the map). | `past-copula-neber`, `greetings-politeness` |
| B14 | minor | "Picture-description speech" was tagged [V computed] but is an inference from counts; the WAXAL card calls the set "transcribed natural speech". The counts themselves re-checked fine. | notes §4 |

**Reviewer B overall:** the structure is sound and the evidence tags are mostly honest; every
[V] item was reproducible today and the licence facts are right at the source. The weaknesses
are in learning design and the frequency plan. FAIL from B's side until B1–B9 are resolved (no
blockers, nine majors).

---

## 3. Resolution table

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

## 4. Disagreement log

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | Fixed greeting formulas as examples (A13 vs B13) | **A:** fixed social formulas such as ደህና ነኝ may stay as lexicalised chunks. **B:** ደህና ነኝ is a full sentence; describe it by label. | **Resolved for B** on ደህና ነኝ (now "ደህና + copula 1sg"). Single-unit formulas that are not clause-shaped in use (ጤና ይስጥልኝ, እንኳን … as a label, እግዚአብሔር ይመስገን) stay as attested citation formulas *(judgement)*. |
| D2 | How to fix the conditionals (A3) | **A:** re-level `hypothetical-conditional-bi` to A2, or at least add ቢ- recognition to `conditional-ke`. **Author:** ቢ- at B1 as "hypothetical". | **Resolved: re-levelled to A2** with a Revision note. Recognition-only at A2 would leave the most frequent "if" unproduced for a whole level. |
| D3 | Sound concepts gated by script (B11, rejected for this pass) | **B:** remove the script prerequisites from the four sound concepts, or invert them. **Resolver:** removal is outside the permitted edits (add, re-level, re-describe, add prerequisites); inversion creates cycles. | **Open.** Settled by an owner decision on removing prerequisites, or by an engine rule that lets listening practice run ahead of prerequisites. Logged in notes §5 item 12. |
| D4 | Calendar prerequisite (B9, partly) | **B:** remove `ethiopian-time-and-calendar` as a prerequisite of `days-months-seasons`, and lighten its A1 mastery. **Resolver:** lighten only; keep the prerequisite. | **Partly settled.** The overload is gone (A1 asks reading a clock time and recognising a date). **Open:** the owner may drop the prerequisite (notes §5 item 17). |
| D5 | Spoken check columns (B2, partly) | **B:** check Leyu and BDU licences today and count them, add storybook counts. **Resolver:** licences checked and recorded, columns named; counting not done in this pass. | **Open:** the counts and the top-1,000 comparison (notes §5 item 14). |
| D6 | Feed evidence depth (B6, partly) | **B:** a feed line in each block where it differs, and Talk-scene markers. **Resolver:** a default in the preamble plus markers and lines in the edited blocks. | **Partly accepted.** The default is countable and matches `MasteryRule`; the rest is content-authoring work. |
| D7 | Interim primary ranking source (author vs brief §2.1; B1) | **Brief:** spoken first; web text "never the ranking source". **Author:** filtered FineWeb-2 as interim primary, since WAXAL looks like prompted description speech. **B:** acceptable only if the map says the same and licence mixing is fixed. | **Partly settled:** map and notes now agree, and the licence split is fixed (B3). **Open:** the owner confirms the choice and updates the brief (notes §5 item 1). |
| D8 | Recognition-only or recall (B7) | **B:** either give recall/productive evidence or add to the recognition-only list. | **Resolver chose per concept:** recognition-only for `frequentative-stems` (forms unverified) and `religious-everyday-formulas` (never required); recall for the six others. |
| D9 | Evidentials (A2 vs the author's G23 row) | **Author:** "no grammatical evidential system". **A:** converb + ኖረ is an inferential/mirative strategy. | **Resolved for A:** the G23 row now names two evidential strategies; "no evidential morphology" stays true. |
| D10 | Polite-you transfer (A5 vs the author) | **Author:** es, fr, pt-BR, hi transfer the T/V idea well. **A:** fr and hi predict 2pl agreement errors. | **Resolved for A** in the notes and the map's fr and hi contrast notes. |

Only one finding (B11) was rejected, and only for this pass; it is logged above as open.

---

## 5. Verdict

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
