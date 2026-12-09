# Greek (el): reviews, resolution and verdict

**Status:** resolver pass, session 8 (languages B), 9 December 2026.
**Files reviewed:** `docs/curriculum/el.md` (the map) and `docs/curriculum/notes/el.md` (the
teaching notes), as written by the session 8 author (240 concepts, 20 added, 240 notes blocks).
**Format:** `docs/curriculum/notes/README.md` §4. This is the interim format. `notes/README.md`
says that `docs/languages/STANDARD.md` (session 7) now supersedes it. This review was checked
against the interim format, and migrating to STANDARD.md is an open item.

**Both reviewers were AI.** No native speaker of Greek checked the author's work, the reviews or
the resolution, and none is promised. Reviewer A (linguistic accuracy) and Reviewer B (learning
design and evidence) worked independently and did not see each other's findings. Every Greek
form in the two files is still [I], except where a [V] or [V computed] tag says otherwise. The
resolver checked each finding on its merits. "Verified" below means checked against the
resolver's own knowledge [I], against Okiri documents and code [V-doc], or at a source opened
today [V]. No reference grammar (HMP, Triantafyllidis, Arvaniti) was opened in any of the three
passes.

---

## 1. Reviewer A: linguistic accuracy

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| A1 | **blocker** | Age is given as said with έχω or είμαι. Standard Modern Greek uses only είμαι + years in the genitive (the χρονών/ετών label). The `eimai-and-echo` note also called the es/fr "have" transfer correct, when it is the error. | map `eimai-and-echo`, `introducing-yourself`; notes same blocks |
| A2 | major | "χιλιάδες + genitive" is wrong after a numeral multiplier: the counted noun keeps its own case, and the multiplier agrees with feminine χιλιάδες. Missing: εκατό is invariable, and εκατομμύριο is a neuter noun. | `large-numbers-and-fractions` |
| A3 | major | The -εύω perfective stem is -εψ- (the δούλεψα type), not -ευ(σ)-. The -άω subclasses in -ασ- and -εσ- are missing. | notes `verb-stem-classes` |
| A4 | major | The vowel-stem present class (λέω, τρώω, ακούω, κλαίω) and πάω are missing, although they are among the most frequent verbs. | `present-tense-conjugations` |
| A5 | major | Seasons are written in lower case. Only days and months are capitalised. | `days-months-seasons` |
| A6 | major | The map says the accent is "not written on capitals". In fact it is written before an initial capital and dropped only in all-capital words. The monosyllables that carry it (ή, πού, πώς) and the disambiguating accent on an enclitic are missing. | map `script-accent-mark`, header orthography line; notes |
| A7 | minor | τον, έναν and αυτόν keep -ν always in current school grammar. The conditional rule applies to την, δεν and μην. Usage varies (moderate confidence). | `final-n-rule` |
| A8 | minor | The masculine -ές/-ούς nouns (καφές, παππούς; plurals -έδες/-ούδες) and the feminine -ού nouns are missing. 11 does not change for gender; 13, 14, 21 and the like do. | `noun-endings-nominative`, `numbers-gender-agreement` |
| A9 | minor | Dates use cardinal numbers, with an ordinal only for the 1st. The en transfer error is missing. | `dates-and-ordinals` |
| A10 | minor | Spanish *se lo* has the same clitic order as Greek. Only French *le lui* reverses it. | notes `indirect-object-pronouns` |
| A11 | minor | The γχ/γξ [ŋ] digraphs are missing. §3 leaves out the palatal stops [c ɟ] and [ŋ]. | `script-consonant-digraphs`; notes §3 |
| A12 | minor | The polar-question tune is a low accent (L*) on the questioned word followed by a rise-fall edge (H- L%), not only a rise-fall. | `question-intonation`; notes §3 |
| A13 | minor | The middle-verb list has "like to think", which is garbled, and should read "think, be glad". κάνει takes weather nouns, not adjectives. pt-BR has an intervocalic tap, so the transfer is positive. | `middle-verbs-frequent`, `weather-vocab`, `tapped-r` |
| A14 | minor | CGL-linked A1 coursebooks appear to introduce the aorist and the perfective after θα/να at A1. Okiri's A2 placement is its own judgement and must not be presented as CGL's. | map §2 A1 Placement, §6 item 1 |
| A15 | minor | Greek capitalises nationality nouns. Nationality adjectives and language names are in lower case. | `script-capitals-and-punctuation` |
| A16 | minor | The nonverbal "no" (upward head tilt or raised eyebrows, often with a tongue click) is missing. It is very common in clips and is misread as a nod. | `short-reactions` |

Reviewer A also asked the resolver to confirm that the fixed formulae πόσο κάνει and δεν μου
αρέσει count as formula labels under `can-do.md` §3 (see the disagreement log, D4).

## 2. Reviewer B: learning design and evidence

| # | Severity | Finding (summary) | Where |
|---|---|---|---|
| B1 | major | Six concepts are taught for recognition only in the notes but are not flagged that way in the map. The engine sets `productive = true` unless an id is on the recognition-only list, so it would ask for recall or production (for example, a C2 learner writing Katharevousa). Affected: `katharevousa-texts`, `everyday-spoken-forms`, `cypriot-greek-awareness`, `strong-language-awareness`, `slang-and-youth-lexicon`, `learned-forms-in-news`. | map rows; notes; `ConceptTaxonomy.swift` l.36; `MasteryRule.swift` |
| B2 | major | Two A1 script concepts in the el reading gate cannot be mastered as written. `script-greek-overview` has only a recognition tap. `script-i-and-o-spellings` is "per ending" and has no A1 threshold. The script blocks also name no recall or productive item. | notes script blocks; `non-latin-foundation.md` §2.4 |
| B3 | major | Only 17 of 240 blocks state mastery evidence, and almost none say what counts on the feed path. The B2–C2 open tasks have no rubric. | notes §2 |
| B4 | major | Map §7 still says FrequencyWords is "MIT". The lists are CC BY-SA 4.0 (README re-checked at the source). | map §7 |
| B5 | minor | Above A1, the concept vocabulary sizes add up to much less than the cumulative lemma targets, and nothing says where the rest is taught or proved. | notes §4.5 |
| B6 | minor | The source plan departs from the brief (FrequencyWords "Check only") and from the plan §1.3 without logging it. §4.6 treats server-side use as the default, but the plan recommends bundling the table (case B). | notes §4.6, §5 |
| B7 | minor | `word-order-and-focus` (counted grammar) depends on a pronunciation concept that cannot be proved (D8). `articles-and-gender` waits for the whole six-step script chain via `script-accent-mark`, which goes against the sound-first, interleaved design. | map prerequisites |
| B8 | minor | `stress-shift-in-inflection` says spoken stress is "reliable" to score. §3 says ASR hides stress errors. | notes block |
| B9 | minor | R3 cites English mixing that the map row does not mention. S3 is "covered" by engine behaviour with no N/A statement. The swearing source tag is weaker in the map ([I]) than in the notes ([V computed]). | map, notes §1 |
| B10 | minor | `notes/README.md` is superseded by `docs/languages/STANDARD.md`. The notes header does not say so. | notes header |

Reviewer B confirmed several points as sound: `validate.py` passes, there are exactly 240 blocks
that match the map ids, levels and categories, all prerequisites resolve, all 103 shared ids are
present, no invented sentences were found, the `el_50k.txt` figures and ranks reproduce, the
letter shares reproduce, and the wordfreq, Simplemma, UD-GUD and kaikki claims are correct. The
Leipzig bot challenge was confirmed.

---

## 3. Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map `eimai-and-echo`: "being (with a nominative, and for age with the years in the genitive) and having, also used for pain, illness and 'there is'". Map `introducing-yourself`: age with είμαι + genitive (χρονών label; never έχω). Notes `eimai-and-echo`: form, meaning, and the es/fr/pt-BR έχω transfer as a top A1 error. Notes `introducing-yourself`: frame. | Correct [I]. Age with είμαι + genitive is standard. The CGL A1 page lists giving one's age as an A1 skill [V: greek-language.gr node/97], so this would have been a false core form. |
| A2 | accepted | Map and notes `large-numbers-and-fractions`: multiplier agreement with feminine χιλιάδες, the counted noun keeps its case, bare χιλιάδες + genitive for recognition, εκατό invariable, εκατομμύριο/δισεκατομμύριο as neuter nouns. New typical error added. | Correct [I]. The old rule would mis-teach every price and population. |
| A3 | accepted | Notes `verb-stem-classes` Form: -εψ- (learned -ευσ- for recognition), -ιξ-/-αξ- minorities, -άω default -ησ- with the -ασ-/-εσ- subclasses, and a pointer to `irregular-aorists`. | Correct [I]: δούλεψα, γέλασα and μπόρεσα are high-frequency forms. |
| A4 | accepted | Map and notes `present-tense-conjugations`: vowel-stem class (λέω, τρώω, ακούω labels: -ς, -ει, -με, -τε, -νε) and πάω. λέω, πάω and τρώω are named among the 15 productive verbs. | Correct [I]. These are week-one verbs. |
| A5 | accepted | Map: "Days and months, capitalised, and seasons, in lower case". Notes: scope plus an instruction that the grader must not require a capital on seasons. | Correct [I]. |
| A6 | accepted | Map `script-accent-mark` row and implementation line, the header orthography line, and the notes Form line: accent before an initial capital, dropped only in all-capital words, carried by ή, πού, πώς and by an ambiguous enclitic. | Correct [I]. The map description feeds the in-app concept text, so it had to match the notes. |
| A7 | partly | Map and notes `final-n-rule`: τον (article and pronoun), έναν and αυτόν keep -ν; the conditional rule applies to την, δεν and μην. The grader accepts both spellings of την before other consonants, and of τον/έναν, with a note. | The rule is accepted as the school-grammar position [I]. Grading is made more lenient than the reviewer asked (both τον/έναν spellings accepted too), because grammars and usage differ. See D2. |
| A8 | accepted | Map and notes `noun-endings-nominative`: -ές/-ούς (-έδες/-ούδες) and feminine -ού. Map and notes `numbers-gender-agreement`: compounds from 13 up, not 11. | Correct [I]. καφές is core A1 vocabulary. |
| A9 | accepted | Map and notes `dates-and-ordinals`: cardinal day, ordinal only for the 1st (πρώτη). en ordinal-day error added. | Correct [I]. |
| A10 | accepted | Notes `indirect-object-pronouns`: fr reverses the order (le lui); es has the same order (se lo), positive transfer. | Correct [I]. |
| A11 | accepted | Map and notes `script-consonant-digraphs`: γχ, γξ (ŋx, ŋks) for recognition. Notes §3 inventory: palatal stops [c ɟ] and velar nasal [ŋ]. | Correct [I]. The A1 palatals concept relies on them. |
| A12 | accepted | Map `question-intonation` row and implementation line, notes block and §3: low pitch on the questioned word, then a rise-fall with the peak on the last stressed syllable (L* H-L%). | Matches Arvaniti's analysis as the resolver knows it [I]. |
| A13 | accepted | Map and notes `middle-verbs-frequent`: "(come, sit, remember, be called, think, be glad)". Notes `weather-vocab`: κάνει with weather nouns. Notes `tapped-r`: pt-BR intervocalic tap positive, initial/strong r uvular. | Correct [I]. |
| A14 | accepted | Map §2 A1 Placement and §6 item 1: the A2 aspect placement is stated as Okiri's *(judgement)*, not CGL's. The CGL A1 specification page was opened and has no grammar inventory [V]. The grammar is in the printed syllabus and in *Κλικ στα ελληνικά* A1, neither of which was opened. | The reviewer is right that the map implied CGL support it does not have. The underlying placement stays. See open item O3. |
| A15 | accepted | Map and notes `script-capitals-and-punctuation`: capitals for nationality nouns; lower case for seasons, nationality adjectives and language names. en over-capitalisation error added. | Correct [I]. |
| A16 | partly | Map and notes `short-reactions`: the upward head tilt or raised eyebrows (often with a click) meaning no, recognised from clips. The notes add the side-to-side shake "which can mean 'what?' rather than no" [I]. | The nonverbal "no" is accepted. The reviewer's wording "side-to-side tilt that does not mean no" was hedged, because the resolver is less sure what that gesture means. See D3. |
| B1 | accepted | Map rows now end "recognition only" for `katharevousa-texts`, `cypriot-greek-awareness`, `strong-language-awareness`, `slang-and-youth-lexicon`, `everyday-spoken-forms` (used from B1 through `discourse-particles`) and `learned-forms-in-news` (B2 recognition only; production proved at C1 in `learned-syntax-in-writing`). The notes blocks match and use profile R. Notes §5 item 5 lists all seven new ids for the index owner. | Verified in code [V-doc: `ConceptTaxonomy.swift` l.36, `MasteryRule.swift` l.120–133]. The index list in `curriculum/README.md` is outside this session's files, so the engine flag stays open (O1). |
| B2 | accepted | `script-greek-overview`: recognition (hear and pick the letter) plus recall and productive use (hear and type the letter), profile S, ≥ 85% over 12 items on two days. `script-i-and-o-spellings`: an A1 slice (spellings in the A1 endings -ω, -ος, -η, -ει, -οι and ο/ω in them), ≥ 85% over 20 items on two days, with later endings proved in their own concepts. All 12 productive script concepts use profile S, which names the recall and productive items. | Verified against `non-latin-foundation.md` §2.4 [V-doc]. A recall item was chosen for the overview, rather than recognition only, so that the A1 gate works without waiting for an index change. See D5. |
| B3 | partly | Notes §2 has a new "Mastery profiles" table: G, S, V, P, F, O and R, each with lesson and feed evidence mapped to the engine's item-to-evidence rules. Profile O is a four-criterion AI rubric for B2–C2 open tasks (0–4 each; pass ≥ 11/16, no criterion below 2, two tasks on different days; lesson only, and the feed is not expected to prove production). Every one of the 240 blocks now ends "Mastery: profile X", and a block's own threshold overrides the default count. | The gap is real. A profile per category, referenced from every block, meets the standard's "what counts as mastery evidence" without 240 bespoke clauses. Per-concept thresholds can be refined at authoring time. See D6. |
| B4 | accepted | Map §7: "MIT for the code; the lists are CC BY-SA 4.0 (README … read 9 Dec 2026) [V]". | Re-checked today [V: raw README, lines 24–26, "MIT License for code. CC-by-sa-4.0 for content."]. `docs/languages/el.md` §2.1 still says MIT, and that file is not in scope (O2). |
| B5 | accepted | Notes §4.5: the topic concepts are the themed core. The rest of each band is met in the feed and proved per lemma through `VocabularyModel`. These lemmas count toward the level's lemma target, are not tied to a concept id, and do not gate level-up. | Reviewer B's sums are plausible, so the gap needed a stated route. |
| B6 | accepted | Notes §5 item 1a logs the deviation: FrequencyWords is the lemmatised interim primary until the pool reaches 2M words, and wordfreq is a cross-check only. §4.6 is rewritten for case B (bundled table under CC BY-SA 4.0, credits to Hermit Dave, OpenSubtitles/OPUS and Wiktionary, DRM-free public copy), with server-side only as the fallback. | Verified [V-doc: brief §2.1 row 4 "Check only"; plan §1.3 item 6 and "Delivery"]. |
| B7 | accepted | `articles-and-gender` now has the prerequisite `script-letters-false-friends` (was `script-accent-mark`). `word-order-and-focus` no longer has `rhythm-and-sentence-stress` as a prerequisite, and its notes block mentions the link instead. | Correct. A counted concept should not wait on one that cannot be proved, and nouns should not wait for the whole decoding chain. `validate.py` passes. |
| B8 | accepted | Notes `stress-shift-in-inflection`: reliable only in typed and spelling items, and spoken stress is not scored until a prosody scorer exists. Map §4 "reliably" line: "once a phoneme or prosody scorer exists". | Internal contradiction confirmed. |
| B9 | accepted | Map `slang-and-youth-lexicon` now covers English loans and code-switching. Notes S3 now reads "N/A as a concept: reading aids are engine behaviour…". Map tag for `swearing-recognition-basics`: "[V computed: rank 1,500 in `el_50k.txt`]". | Correct. Reviewer B reproduced the rank. |
| B10 | accepted | Notes header: "interim format; to be migrated to `docs/languages/STANDARD.md`, session 7". This review states which standard it was checked against. | `notes/README.md` line 3 confirms the supersession [V-doc]. |

**Totals:** 26 findings. 23 accepted, 3 partly (A7, A16, B3), 0 rejected.

**Checks after the resolution** [V computed, today]:
- `python3 docs/curriculum/validate.py docs/curriculum/el.md` passes: 240 concepts (A1 71, A2 46, B1 47, B2 34, C1 25, C2 17), "ids unique, prerequisites resolve, none above its dependent, no cycles, can-dos covered, bullets match".
- The notes have 240 blocks, one per map id. No id is missing or extra, and every block's level and category match the map.
- All 240 blocks end with a mastery profile.
- No id was renamed, removed or re-levelled. No concept was added in this pass.

---

## 4. Disagreement log

The two reviewers did not contradict each other on any point. The entries below cover places
where their findings interact, and every point where the resolver did not take a finding exactly
as proposed.

| # | Topic | Positions | Outcome |
|---|---|---|---|
| D1 | `script-accent-mark`: A6 against B7 | A6 makes the accent concept more complete: capitals, monosyllables, enclitics. B7 removes it as the prerequisite of `articles-and-gender`, so that nouns do not wait for it. | No conflict. Both were applied: the accent concept is fuller, and it still gates spelling-graded items, typing (`script-typing-greek`) and `stress-and-accent`, but not the first nouns. **Settled.** |
| D2 | `final-n-rule` (A7, partly) | A: τον, έναν and αυτόν always keep -ν. Accept both spellings only for την before other consonants. Resolver: the rule is stated as A proposes, but the grader also accepts both spellings of τον/έναν, because older grammars and much native writing apply the conditional rule to τον too, and A's confidence was moderate. | **Open:** settled by reading the final-ν section of the current Greek school grammar (the Gymnasium grammar) and the Triantafyllidis grammar. If both require τον always, the grader can drop the leniency for τον. |
| D3 | Nonverbal "no" (A16, partly) | A: add the upward tilt for no and "the side-to-side tilt that does not mean no". Resolver: the upward tilt is added. For side-to-side, the resolver's knowledge is that a sideways shake can signal "what?" or incomprehension, and it is less clear than the reviewer's wording suggests, so it is hedged [I]. | **Open:** settled by an ethnographic or gesture-studies source on Greek head gestures, or by labelled clips from the pool. Recognition items on the sideways gesture wait until then. |
| D4 | Formula labels (A's question) | A: confirm that πόσο κάνει and δεν μου αρέσει are acceptable labels under `can-do.md` §3. Resolver: they are fixed two- or three-word formulae named as frames, of the same kind as θα ήθελα and χρόνια πολλά. They are not invented example sentences, so they are acceptable as labels. | **Settled** *(judgement)*. Labels stay. No sentence-length Greek was added in this pass. |
| D5 | `script-greek-overview` (B2) | B offers two fixes: mark it recognition only, or give it a recall item. Resolver: recall item (hear and type the letter), because recognition only needs the index owner to update the list before the engine honours it, and the A1 gate would stay locked in the meantime. | **Settled.** It can switch to recognition only later if the owner prefers. |
| D6 | Mastery evidence per block (B3, partly) | B: one bespoke mastery clause in every one of the 240 blocks, with item type, count, threshold, days and feed evidence. Resolver: seven category profiles, each with lesson and feed evidence and the B2+ rubric, referenced from every block. Bespoke counts are kept where a block already had one. | **Partly settled.** Every block now states its evidence through its profile. Per-concept item counts beyond the profile defaults are left to authoring. **Open:** whether the owner wants bespoke thresholds per concept. |
| D7 | `everyday-spoken-forms` (B1 option) | B: either recognition only, or say that A1 recall is a choose-the-right-word item. Resolver: recognition only, because use is already taught and proved at B1 in `discourse-particles`, and that avoids asking A1 learners to produce ρε or βρε. | **Settled.** |
| D8 | `learned-forms-in-news` (B1 option) | B: make the B2 id recognition only and send production to an existing C1 id. Resolver: production is proved in `learned-syntax-in-writing` (C1), which already depends on `learned-participles` and `nominalisation`. No prerequisite was added, because the C1 id reaches the learned layer through those concepts. | **Settled.** Being a grammar id, it needs the FE-21 exemption entry (O1). |
| D9 | CGL placement of aspect (A14) | A: CGL-linked A1 coursebooks introduce the aorist at A1, so the map should not imply CGL support for A2. Author: chunk-first A1 with the system at A2. Resolver: the attribution was corrected and the placement kept as Okiri's frequency-first judgement. | **Open:** settled by the CGL syllabus book (*Νέο αναλυτικό εξεταστικό πρόγραμμα*) and the *Κλικ στα ελληνικά* A1 contents. The A1 specification page opened today has no grammar list. |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

No blocker is open: A1 (age) is fixed in the map and the notes. Each major was fixed in the two
el files. One major, B1, still has a residue outside this session's files: the engine honours
"recognition only" only once the ids are on the index list. That is why the verdict is not a
plain PASS.

**Open items:**
1. **O1 (from B1, major residue).** The index owner adds seven el ids to the recognition-only list in `docs/curriculum/README.md`: `katharevousa-texts` and `learned-forms-in-news` (grammar, so they need the FE-21 exemption request), and `swearing-recognition-basics`, `strong-language-awareness`, `cypriot-greek-awareness`, `everyday-spoken-forms` and `slang-and-youth-lexicon`. Until then the engine asks recall and, for the two grammar ids, a productive use.
2. **O2 (from B4).** `docs/languages/el.md` §2.1 row 4 and S13 still call FrequencyWords "Repository MIT". The brief's owner should change this to "MIT for code, CC BY-SA 4.0 for the lists".
3. **O3 (A14, D9).** Check the A1–B1 grammar placements against the CGL syllabus book and the *Κλικ στα ελληνικά* A1 contents. Every CGL grammar placement stays [I].
4. **O4.** The index counts in `curriculum/README.md` still say el has 220 concepts (69/39/38/32/25/17). The map has 240 (71/46/47/34/25/17), 220 of which count for level-up. "15 script-track concepts" means the 14 `script-` ids plus `alphabet-and-spelling-aloud`. The index owner should update this.
5. **O5.** Leipzig Corpora Collection terms: a person must read them in a browser, because of the bot challenge. Leipzig is not used until then.
6. **O6.** The owner decides on the script-concept category: grammar for el and ru, pronunciation for the other non-Latin maps (`non-latin-foundation.md` §12, decision 1).
7. **O7.** The owner confirms the frequency-source deviation (notes §5 item 1a) and the bundled-table case B (§4.6).
8. **O8 (D2, D3, D6).** Three items are still unsettled: the final-ν rule for τον/έναν, the meaning of the sideways head gesture, and whether to set bespoke per-concept mastery thresholds.
9. **O9.** The owner decides whether `swearing-recognition-basics` ever appears in Kids. The recommendation is never.
10. **O10.** Migrate to the format in `docs/languages/STANDARD.md` (session 7). This review was checked against the interim `notes/README.md` format.
11. **O11.** There is no native review. Every Greek label is [I], and the two AI reviewers did not open a reference grammar. Labels that need a native check before authoring are listed in map §6 item 9.
