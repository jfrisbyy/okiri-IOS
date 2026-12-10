# Greek (el): reviews, resolution and the disagreement log

```gate
language: el
reviewer_a: workflow reviewA:el 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:el 2026-12-09 (pedagogy and completeness)
independent: yes
findings_a: 16
findings_b: 10
applied: 26
rejected: 0
owner_rows: 17
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 15
evidence_sources_unreachable: 2
evidence_tags_upgraded: 16
evidence_claims_corrected: 5
resolved_by: session 8 resolver, 2026-12-09; migrated to docs/languages/STANDARD.md §2.6 by the session 8 migration agent, 2026-12-09
q2_check: 5 sampled, 0 errors, upgrades stand
```

**Both reviewers were AI.** No native speaker of Greek checked the author's work, the reviews or
the resolution, and none is promised. Reviewer A (linguistic accuracy) and Reviewer B (learning
design and evidence) were separate agents in separate runs that did not see each other's
findings. They reviewed the map (`el.md`, then 240 concepts) and the interim notes
(`notes/el.md`, which then held the pronunciation notes and the frequency plan now in
`phonology/el.md` and `frequency/el.md`). The resolver checked each finding on its merits.
"Verified" means checked against the resolver's own knowledge [I], Okiri documents and code
[V-doc], or a source opened that day [V]. No reference grammar (HMP, Triantafyllidis, Arvaniti)
was opened in any pass.

**Migration note.** The reviews were written in the interim format (`notes/README.md` §4) and are
restated here in the STANDARD §2.6 tables with every finding kept. Outcomes: the interim
"accepted" and "partly" both map to **applied**; the part not taken of a "partly" finding is a
log row. No finding was rejected. The only blocker (A1, age with είμαι) was applied in the map and
the notes before the migration, so no blocker is outstanding and none ends as owner. Every open
item of the interim verdict is now an **owner** row in the log and a judgement call in the map
(§6 items 12–22). The interim verdict was **PASS WITH OPEN ITEMS**.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | el.md; notes/el.md | map `eimai-and-echo`, `introducing-yourself`; notes same blocks | blocker | Age is given as said with έχω or είμαι. Standard Modern Greek uses only είμαι + years in the genitive (the χρονών/ετών label). The `eimai-and-echo` note also called the es/fr "have" transfer correct, when it is the error. | applied |
| A2 | el.md; notes/el.md | `large-numbers-and-fractions` | major | "χιλιάδες + genitive" is wrong after a numeral multiplier: the counted noun keeps its own case, and the multiplier agrees with feminine χιλιάδες. Missing: εκατό is invariable, and εκατομμύριο is a neuter noun. | applied |
| A3 | notes/el.md | notes `verb-stem-classes` | major | The -εύω perfective stem is -εψ- (the δούλεψα type), not -ευ(σ)-. The -άω subclasses in -ασ- and -εσ- are missing. | applied |
| A4 | el.md; notes/el.md | `present-tense-conjugations` | major | The vowel-stem present class (λέω, τρώω, ακούω, κλαίω) and πάω are missing, although they are among the most frequent verbs. | applied |
| A5 | el.md; notes/el.md | `days-months-seasons` | major | Seasons are written in lower case. Only days and months are capitalised. | applied |
| A6 | el.md; notes/el.md | map `script-accent-mark`, header orthography line; notes | major | The map says the accent is "not written on capitals". In fact it is written before an initial capital and dropped only in all-capital words. The monosyllables that carry it (ή, πού, πώς) and the disambiguating accent on an enclitic are missing. | applied |
| A7 | el.md; notes/el.md | `final-n-rule` | minor | τον, έναν and αυτόν keep -ν always in current school grammar. The conditional rule applies to την, δεν and μην. Usage varies (moderate confidence). | applied (partly: see log D2) |
| A8 | el.md; notes/el.md | `noun-endings-nominative`, `numbers-gender-agreement` | minor | The masculine -ές/-ούς nouns (καφές, παππούς; plurals -έδες/-ούδες) and the feminine -ού nouns are missing. 11 does not change for gender; 13, 14, 21 and the like do. | applied |
| A9 | el.md; notes/el.md | `dates-and-ordinals` | minor | Dates use cardinal numbers, with an ordinal only for the 1st. The en transfer error is missing. | applied |
| A10 | notes/el.md | notes `indirect-object-pronouns` | minor | Spanish *se lo* has the same clitic order as Greek. Only French *le lui* reverses it. | applied |
| A11 | el.md; notes/el.md §3 (now phonology/el.md) | `script-consonant-digraphs`; notes §3 | minor | The γχ/γξ [ŋ] digraphs are missing. §3 leaves out the palatal stops [c ɟ] and [ŋ]. | applied |
| A12 | el.md; notes/el.md §3 (now phonology/el.md) | `question-intonation`; notes §3 | minor | The polar-question tune is a low accent (L*) on the questioned word followed by a rise-fall edge (H- L%), not only a rise-fall. | applied |
| A13 | el.md; notes/el.md | `middle-verbs-frequent`, `weather-vocab`, `tapped-r` | minor | The middle-verb list has "like to think", which is garbled, and should read "think, be glad". κάνει takes weather nouns, not adjectives. pt-BR has an intervocalic tap, so the transfer is positive. | applied |
| A14 | el.md | map §2 A1 Placement, §6 item 1 | minor | CGL-linked A1 coursebooks appear to introduce the aorist and the perfective after θα/να at A1. Okiri's A2 placement is its own judgement and must not be presented as CGL's. | applied (placement check: owner row D9) |
| A15 | el.md; notes/el.md | `script-capitals-and-punctuation` | minor | Greek capitalises nationality nouns. Nationality adjectives and language names are in lower case. | applied |
| A16 | el.md; notes/el.md | `short-reactions` | minor | The nonverbal "no" (upward head tilt or raised eyebrows, often with a tongue click) is missing. It is very common in clips and is misread as a nod. | applied (partly: see log D3) |

Reviewer A also asked the resolver to confirm that the fixed formulae πόσο κάνει and δεν μου
αρέσει count as formula labels (log D4).

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | el.md; notes/el.md | map rows; notes; `ConceptTaxonomy.swift` l.36; `MasteryRule.swift` | major | Six concepts are taught for recognition only in the notes but are not flagged that way in the map. The engine sets `productive = true` unless an id is on the recognition-only list, so it would ask for recall or production (for example, a C2 learner writing Katharevousa). Affected: `katharevousa-texts`, `everyday-spoken-forms`, `cypriot-greek-awareness`, `strong-language-awareness`, `slang-and-youth-lexicon`, `learned-forms-in-news`. | applied (residue outside the language files: owner row O1) |
| B2 | notes/el.md | notes script blocks; `non-latin-foundation.md` §2.4 | major | Two A1 script concepts in the el reading gate cannot be mastered as written. `script-greek-overview` has only a recognition tap. `script-i-and-o-spellings` is "per ending" and has no A1 threshold. The script blocks also name no recall or productive item. | applied |
| B3 | notes/el.md | notes §2 | major | Only 17 of 240 blocks state mastery evidence, and almost none say what counts on the feed path. The B2–C2 open tasks have no rubric. | applied (partly: see log D6) |
| B4 | el.md | map §7 | major | Map §7 still says FrequencyWords is "MIT". The lists are CC BY-SA 4.0 (README re-checked at the source). | applied (brief wording outside the language files: owner row O2) |
| B5 | notes/el.md §4.5 (now frequency/el.md) | notes §4.5 | minor | Above A1, the concept vocabulary sizes add up to much less than the cumulative lemma targets, and nothing says where the rest is taught or proved. | applied |
| B6 | notes/el.md §4.6, §5 (now frequency/el.md) | notes §4.6, §5 | minor | The source plan departs from the brief (FrequencyWords "Check only") and from the plan §1.3 without logging it. §4.6 treats server-side use as the default, but the plan recommends bundling the table (case B). | applied |
| B7 | el.md | map prerequisites | minor | `word-order-and-focus` (counted grammar) depends on a pronunciation concept that cannot be proved (D8). `articles-and-gender` waits for the whole six-step script chain via `script-accent-mark`, which goes against the sound-first, interleaved design. | applied |
| B8 | notes/el.md; el.md §4 | notes block | minor | `stress-shift-in-inflection` says spoken stress is "reliable" to score. §3 says ASR hides stress errors. | applied |
| B9 | el.md; notes/el.md | map, notes §1 | minor | R3 cites English mixing that the map row does not mention. S3 is "covered" by engine behaviour with no N/A statement. The swearing source tag is weaker in the map ([I]) than in the notes ([V computed]). | applied |
| B10 | notes/el.md | notes header | minor | `notes/README.md` is superseded by `docs/languages/STANDARD.md`. The notes header does not say so. | applied |

Reviewer B confirmed several points as sound: `validate.py` passed, there were exactly 240 blocks
matching the map ids, levels and categories, all prerequisites resolved, all 103 shared ids were
present, no invented sentences were found, the `el_50k.txt` figures and ranks reproduced, the
letter shares reproduced, and the wordfreq, Simplemma, UD-GUD and kaikki claims were correct. The
Leipzig bot challenge was confirmed.

## Disagreement log

The two reviewers did not contradict each other on any point. The rows cover places where their
findings interact, every finding the resolver did not take exactly as proposed, every open item
of the interim verdict (O1–O11), and the post-review changes of the migration (M1–M3).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | `script-accent-mark`: A6 against B7 | Make the accent concept fuller (capitals, monosyllables, enclitics) | Remove it as the prerequisite of `articles-and-gender` | Both applied: fuller concept; it gates spelling-graded items, typing and `stress-and-accent`, not the first nouns | No conflict between the two findings | resolved |
| D2 | `final-n-rule` (A7, partly) | τον, έναν, αυτόν always keep -ν; accept both spellings only for την before other consonants | (no finding) | Rule stated as A proposes; the grader also accepts both spellings of τον/έναν, with a note | Older grammars and much native writing apply the conditional rule to τον too; A's confidence was moderate. Settled by reading the final-ν section of the current Gymnasium grammar and Triantafyllidis (map judgement call 12) | owner |
| D3 | Nonverbal "no" (A16, partly) | Add the upward tilt for no, and the side-to-side tilt "that does not mean no" | (no finding) | Upward tilt added; the sideways shake hedged as possibly "what?" [I]; recognition items on it wait | Resolver less sure of the sideways gesture. Settled by a gesture-studies source or labelled pool clips (map judgement call 13) | owner |
| D4 | Formula labels (A's question) | Confirm πόσο κάνει and δεν μου αρέσει are acceptable labels | (no finding) | Kept as labels: fixed two- or three-word formulae named as frames, like θα ήθελα | Not invented example sentences *(judgement)* | resolved |
| D5 | `script-greek-overview` (B2) | (no finding) | Mark it recognition only, or give it a recall item | Recall item (hear and type the letter) | Recognition only needs the index list to change before the engine honours it; the A1 gate would stay locked | resolved |
| D6 | Mastery evidence per block (B3, partly) | (no finding) | One bespoke mastery clause in every block | Seven category profiles referenced from every entry; bespoke counts kept where they existed | Meets the evidence requirement without 240 bespoke clauses. Whether the owner wants bespoke thresholds per concept is the owner's call (map judgement call 14) | owner |
| D7 | `everyday-spoken-forms` (B1 option) | (no finding) | Recognition only, or a choose-the-word recall item | Recognition only | Use is taught and proved at B1 in `discourse-particles` | resolved |
| D8 | `learned-forms-in-news` (B1 option) | (no finding) | Recognition only at B2, production in an existing C1 id | Production proved in `learned-syntax-in-writing` (C1) | The C1 id reaches the learned layer through `learned-participles` and `nominalisation`; FE-21 exemption via O1 | resolved |
| D9 | CGL placement of aspect (A14) | CGL-linked A1 coursebooks introduce the aorist at A1; do not imply CGL support for A2 | (no finding) | Attribution corrected; the A2 placement kept as Okiri's frequency-first judgement | Settled by the CGL syllabus book and the *Κλικ στα ελληνικά* A1 contents (map judgement calls 1 and 15) | owner |
| O1 | Recognition-only index list (B1 residue) | (no finding) | Engine asks recall unless the id is on the list | Seven el ids to be added to `curriculum/README.md` by the index owner; two need FE-21 | Outside the language files (map judgement call 16) | owner |
| O2 | Brief licence wording (B4 residue) | (no finding) | FrequencyWords lists are CC BY-SA 4.0, not MIT | Map fixed; `docs/languages/el.md` §2.1 still says MIT | Outside the language files (map judgement call 17) | owner |
| O3 | CGL grammar placements | see D9 | see D9 | see D9 | Same item as D9 | owner |
| O4 | Index counts | (no finding) | (no finding) | `curriculum/README.md` to say 241 concepts, 221 counted | Outside the language files (map judgement call 18) | owner |
| O5 | Leipzig terms | (no finding) | Bot challenge confirmed | Not used until a person reads the terms | Map judgement call 19; `frequency/el.md` Sources | owner |
| O6 | Script-concept category | (no finding) | (no finding) | Grammar for el and ru, pronunciation in the other non-Latin maps | Owner decision `non-latin-foundation.md` §12 (map judgement call 11) | owner |
| O7 | Frequency source and bundled table (B6) | (no finding) | Deviation from the brief and plan was unlogged | Logged; FrequencyWords interim primary, bundled table case B | Owner confirms (map judgement call 20) | owner |
| O8 | Three unsettled points | see D2, D3, D6 | see D2, D3, D6 | see D2, D3, D6 | Same items as D2, D3, D6 | owner |
| O9 | Swearing in Kids | (no finding) | (no finding) | Recommend never | Owner decision (map judgement call 21) | owner |
| O10 | Migration to STANDARD.md | (no finding) | B10: notes header did not name the supersession | Done on 9 Dec 2026: five files, gate blocks, coverage block | Acceptance suite C1–C6 pass after the migration | resolved |
| O11 | No native review | (no finding) | (no finding) | Every Greek label stays [I]; map judgement call 9 lists the labels to check | AI-only rule (STANDARD ground rules); a known limit, not a defect to fix | owner |
| M1 | `confusable-verbs` added in the migration | (not reviewed) | (not reviewed) | Added so that domain `v-confusable-verbs` has a concept | Post-review change; checked by the post-migration check (reviewer C), which corrected the ξέρω/γνωρίζω and transfer wording (C1, C3); map judgement call 22 closed | resolved |
| M2 | `aspect-nuances` re-described in the migration | (not reviewed) | (not reviewed) | Phase verbs with an imperfective να-clause, for domain `g-aspectual-periphrases` | Post-review change; checked by the post-migration check (reviewer C): correct, no change; map judgement call 22 closed | resolved |
| M3 | Generic Pitfalls lines and mapped fields in the notes | (not reviewed) | (not reviewed) | 118 entries got Pitfalls (and vocabulary Use) lines built from their existing fields | Post-review change; checked by the post-migration check (reviewer C): no false claim found; the generic phrasing lines are a new owner row (C5, map judgement call 23) | resolved |
| M4 | Vowel quality of /e o/ in `phonology/el.md` (post-migration check C matched the chart to Wikipedia) | (no finding) | (no finding) | Text qualified: /e/ is closer to open-mid, /o/ close-mid; the Wikipedia chart is kept with a note | Arvaniti 1999 (read 2026-12-09) says /e/ is between close-mid and open-mid and closer to the latter; check C compared only with the secondary source, so the two do not conflict on the chart symbols | resolved |

## Resolution details (interim pass, kept)

What the resolver changed for each finding, and why (interim decision: accepted or partly).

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

**Checks after the resolution** [V computed, 9 Dec 2026]: `validate.py` passed with 240 concepts;
the notes had 240 blocks, one per map id, each ending with a mastery profile; no id was renamed,
removed or re-levelled.

## Post-review changes (migration)

Made on 9 December 2026 while migrating to `docs/languages/STANDARD.md`; the two reviewers did not
see them (log rows M1–M3, map judgement call 22):

1. **Added `confusable-verbs`** (B1 vocabulary; prerequisites `common-verbs`, `two-stems-aspect`;
   can-do `cando.b1.vocabulary`) because the universal domain `v-confusable-verbs` had no concept.
   Map row, B1 bullet and counts, summary table and implementation list updated: 241 concepts, 221
   counted for level-up; `validate.py` passes. Its notes entry cites ranks computed today from the
   pinned `el_50k.txt` [V computed].
2. **Re-described `aspect-nuances`** (adds phase verbs with an imperfective να-clause) so that the
   domain `g-aspectual-periphrases` is honestly realised. Id, level and prerequisites unchanged.
3. **Notes migrated to five fields.** Field renames only for grammar; for vocabulary, **Use** is the
   map row's description and **Pitfalls** is built from "Each entry carries"; for phrasing and
   register, **Pitfalls** is a new generic line built from the register boundary [I]; every
   **Sources** line is the map row's source with its tags. No teaching content was dropped.
4. **Consistency fix in the stress scoring** of `stress-and-accent` (notes and phonology): spoken
   stress is feedback only until a scorer exists, as B8 already fixed for
   `stress-shift-in-inflection` and as the map §4 line says.
5. **Phonology file:** the inventory tables now cite a secondary source read today (Wikipedia,
   "Modern Greek phonology", adapting Arvaniti 2007) [V]; minimal-pair lines added for the eight
   pronunciation concepts that had none, marked "added in the migration".
6. **Frequency file:** the FrequencyWords licence was re-read today at the README (CC BY-SA 4.0 for
   content) together with the CC BY-SA 4.0 legal code; `el_50k.txt` re-downloaded and pinned by
   checksum. The primary is unchanged (it clears the licence rule). Band edges proposed as the
   French edges.
7. **Map:** the `## Completeness checklist` coverage block (from the interim notes §1) and
   judgement calls 12–22 (the owner rows) were added.

## Post-migration check (reviewer C)

Reviewer C is a third AI agent (lens: linguistic accuracy and evidence honesty), run on
2026-12-09 after the migration, that checked **only** the material listed under "Post-review
changes (migration)" above and log rows M1–M3. It did not re-review the two reviewers' material.
No native speaker was involved. What was checked:

- **New concept `confusable-verbs`** (map row, implementation line, notes entry, coverage row):
  right category and level (B1; the verbs are A1 vocabulary, the contrast with frames is B1
  work); prerequisites `common-verbs` and `two-stems-aspect` sensible. Its seven rank figures
  were recomputed from a fresh download of `el_50k.txt` (sha256 matches `frequency/el.md`):
  ξέρω 51, γνωρίζω 688, φεύγω 913, παίρνω 936, αφήνω 1,740, μένω 1,854, φέρνω 4,035 [V computed,
  2026-12-09]. Wording fixed (C1, C3).
- **Re-described `aspect-nuances`**: phase verbs (αρχίζω, σταματάω, συνεχίζω as labels) take να
  with the imperfective stem; the stated learner error (perfective after a phase verb) is
  plausible for aspect-less or differently-aspected native languages [I]. Correct; no change.
- **Migration-written Pitfalls/Use/Form text**: all 118 new Pitfalls lines read (46 vocabulary,
  72 phrasing and register), plus every grammar entry compared field by field against the
  interim notes (commit 652f980): the grammar fields are renames only, except `aspect-nuances`.
  Vocabulary claims checked and correct [I]: invariable colour words, gender forms of 1, 3 and 4,
  the genitive month in dates, mostly neuter English loans, quantity + noun without "of", σε +
  article contraction, κάνει/impersonal weather use. No invented Greek sentence was found. The
  phrasing lines are generic but make no false claim (C5).
- **Completeness coverage block** (map): every row's gloss read; no false claim found (e.g. είχα +
  the invariable perfective form, θα + imperfect for unreal conditions, causatives with βάζω,
  κάνω and αφήνω + να, no tense shift in reported speech) [I].
- **Phonology tables**: the consonant table (Labial, Dental, Alveolar, Velar; t under Alveolar;
  prenasal ᵐb ⁿd ᵑɡ; tap ɾ; approximant l) and the vowel chart (i u, e̞ o̞, central ɐ) match the
  source exactly; the allophone, rhotic, stress-shift, enclitic and sandhi statements match it
  [V: https://en.wikipedia.org/w/index.php?title=Modern_Greek_phonology&action=raw, read
  2026-12-09]. The eight migration minimal-pair lines use labels only (no invented words); one
  was misleading (C2). One source tag corrected (C4).
- **Frequency file**: the primary did not change (FrequencyWords 2018 `el`). Licence re-checked
  with curl: the README at the licence URL still reads "MIT License for code." / "CC-by-sa-4.0
  for content." [V, 2026-12-09]; CC BY-SA 4.0 has no NonCommercial term, so `commercial_use: yes`
  and `share_alike: yes` are accurate; the legal-code URL answers HTTP 200. `el_50k.txt`: 50,000
  lines, sha256 7ec8f6de…978c, token total 251,785,885 and the coverage shares (51.5%, 75.2%,
  80.8%, 84.0%, 87.8%, 91.0%, 93.5%) all reproduced [V computed]. The band edges match the
  French config `[500, 1000, 2000, 3000, 5000, 8000, 12000]` [V-doc: `TargetLanguageConfig.swift`].

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | el.md; notes/el.md | `confusable-verbs` (map row, implementation line, notes Form) | minor | The map split ξέρω and γνωρίζω as "a fact or a skill versus a person or place", the saber/conocer model. ξέρω is the everyday "know" for people too, in every register; γνωρίζω also means get to know or meet and is the more formal "know". The notes Pitfalls called ξέρω-with-a-person "casual speech". Rewritten in map, implementation line and notes; the bring/take item now says taking something to a place is usually πάω. | applied |
| C2 | phonology/el.md | `alphabet-and-spelling-aloud`, minimal pairs (added in the migration) | minor | "ήτα, ιώτα and ύψιλον (all said with i)" reads as if the three names sound alike; ιώτα begins with a glide (commonly written γιώτα). Rewritten: the three letters read /i/ (and the two read /o/, όμικρον and ωμέγα) are told apart by name when spelling aloud. | applied |
| C3 | notes/el.md | `confusable-verbs` Pitfalls | minor | Native-language error claims: fr partir/laisser was listed as a trap, but it splits as φεύγω/αφήνω do (positive transfer); the fr trap is quitter (φεύγω από for a place, αφήνω for a person). "en live against μένω" omitted that ζω is also heard for residence, which must not be marked wrong. es/pt-BR/fr saber/conocer-type over-strict mapping added. | applied |
| C4 | phonology/el.md | Inventory, vowel paragraph source tag | nit | The tag credited the whole paragraph to the 2007 tables; the source cites Arvaniti 2007 pp. 25 and 28 for vowel quality and Arvaniti 1999 for the devoicing point. Tag corrected. | applied |
| C5 | notes/el.md | 72 phrasing and register Pitfalls lines (log M3) | minor | The lines are one template ("Crossing the register boundary (X), and translating the frame word for word…"); no false claim, but where X is "neutral", "both" or "all" they say little. Bespoke pitfalls need authoring, not a checker's rewrite. | owner |

Counts: 5 findings, 4 applied, 1 owner (map judgement call 23). The gate block counts above
describe the two reviewers' pass and are left unchanged (the acceptance suite reads only `open`);
after this check the disagreement log has 14 owner rows (M1–M3 now resolved) and this table 1.
`open` stays 0.

## Evidence pass (sources fetched)

Session 8 evidence pass, 2026-12-09. Every tag below was changed only where a passage read that day supports the claim.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Arvaniti (1999), JIPA 29(2), Illustrations of the IPA: Standard Modern Greek | https://doi.org/10.1017/S0025100300006538 | fetched 2026-12-09 (Cambridge PDF, text layer read) | 14 | 7 | 3 |
| 2 | CGL A1 specification (adolescents and adults) | https://www.greek-language.gr/certification/node/97.html | fetched 2026-12-09 | 2 (existing [V]) | 0 | 0 |
| 3 | CGL syllabus publications page | https://www.greek-language.gr/certification/node/13.html | fetched 2026-12-09 | 2 | 0 | 0 |
| 4 | CGL, Guide to the examination for the certificate of attainment in Greek (2013) | https://www.greek-language.gr/certification/sites/greeklanguage.gr.certification/files/guide.pdf | fetched 2026-12-09 (PDF text) | 4 | 2 | 1 |
| 5 | SFU Hellenic Studies, Ellinomatheia page | https://www.sfu.ca/hellenic-studies/about-us/greek-language/ellinomatheia.html | fetched 2026-12-09 (six levels only; no CEFR, skills or use-of-language) | 1 | 0 | counted in row 4 |
| 6 | UCLA Hellenic page | https://hellenic.ucla.edu/?p=1338 | unreachable: bot-check page | 0 | 0 | 0 |
| 7 | FrequencyWords README, LICENSE and `content/2018/el` listing | https://github.com/hermitdave/FrequencyWords | fetched 2026-12-09 (README: "MIT License for code. CC-by-sa-4.0 for content."; OpenSubtitles2018 via opus.nlpl.eu; `el_50k.txt` listed) | 5 (existing [V]) | 0 | 0 |
| 8 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 (no NC or ND term; BY and SA elements) | 1 (existing [V]) | 0 | 0 |
| 9 | Wikipedia, Modern Greek phonology | https://en.wikipedia.org/wiki/Modern_Greek_phonology | fetched 2026-12-09 (23 phonemes, stress and allophone statements agree with the existing [V] tags) | 6 (existing [V]) | 0 | 0 |
| 10 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 (data CC BY-SA 4.0, code Apache, el supported, no more updates) | 1 (existing [V]) | 0 | 0 |
| 11 | Simplemma LICENSE | https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE | fetched 2026-12-09 (MIT) | 1 (existing [V]) | 0 | 0 |
| 12 | Dimitropoulou et al. (2010), SUBTLEX-GR | https://www.frontiersin.org/article/10.3389/fpsyg.2010.00218/abstract | fetched 2026-12-09 (27,761,198 tokens, 597,540 types) | 3 | 3 | 0 |
| 13 | kaikki.org Greek dictionary | https://kaikki.org/dictionary/Greek/index.html | fetched 2026-12-09 (source: enwiktionary dump; no licence wording, so the Wiktionary licence tag stays [I]) | 1 | 0 | 0 |
| 14 | UD Greek-GUD README | https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/master/README.md | fetched 2026-12-09 (CC BY-SA 4.0; no claim in the four files depends on it) | 0 | 0 | 0 |
| 15 | Portal for the Greek Language (home, grammars page, Λεξικό της Κοινής Νεοελληνικής page) and Hellenic National Corpus (https://hnc.ilsp.gr) | https://www.greek-language.gr ; https://www.greek-language.gr/greekLang/modern_greek/tools/grammars/index.html ; https://www.greek-language.gr/greekLang/modern_greek/tools/lexica/triantafyllides/index.html ; https://hnc.ilsp.gr | fetched 2026-12-09 | 4 | 4 | 1 |
| 16 | Leipzig Corpora Collection usage page | https://wortschatz.uni-leipzig.de/en/usage | unreachable: proof-of-work bot page | 0 | 0 | 0 |

Fetched sources: 14 rows fetched plus the Portal and HNC pages counted together in row 15 (15 in the gate block, counting the two portal and HNC hosts as one). Unreachable: 2 (rows 6 and 16).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology/el.md | Inventory, vowels | /e o/ "true-mid [e̞ o̞]", a near-open central /a/ | /o/ close-mid; /e/ between close-mid and open-mid, closer to open-mid; /a/ central and somewhat raised; chart kept with a note | Arvaniti 1999, vowels section |
| 2 | phonology/el.md | Inventory, main allophones | voiced stops pre-nasalised "rarely word-initially" | "never word-initially"; pre-nasalisation declining among younger Athenians | Arvaniti 1999, plosives |
| 3 | phonology/el.md | Inventory, main allophones | /ɾ/ "sometimes an approximant between vowels" | tap word-initially, between vowels and before a consonant; short trill after a plosive or fricative; approximant in fast speech | Arvaniti 1999, rhotics |
| 4 | el.md | Reference descriptions (CGL) and §7 | six levels, skills and use-of-language "[V via secondary sources: SFU, UCLA, Greek Ministry of Foreign Affairs pages]" | re-sourced to the CGL Guide (2013); the SFU page lists the levels only, the UCLA page was unreachable; the CEFR link is now [I] | CGL Guide, "Established certificates" and "The nature of test items" |
| 5 | el.md | §7 Triantafyllidis entry | both works attributed to the "Triantafyllidis Institute" | dictionary credited to the Institute of Modern Greek Studies, Aristotle University of Thessaloniki (1998) | greek-language.gr dictionary page |

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (19 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-el-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 3 | `el.md:764` | [V, read 2026-12-09]… | hold | greek-language.gr reachable |
| 6 | `phonology/el.md:24` | [V Arvaniti 1999 JIPA 29(2), https://doi.org/10.1017/S002510… | hold | Arvaniti 1999 PDF: /e/ between close-mid and open-mid, closer to the latter; /a/ central and somewhat raised |
| 14 | `phonology/el.md:294` | [V, full text read 2026-12-09 from the Cambridge PDF: conson… | hold | PDF read: inventory, prenasalisation, palatals, stress; no intonation section |
| 15 | `frequency/el.md:40` | [V Dimitropoulou et al. 2010, https://www.frontiersin.org/ar… | hold | Frontiers article: 27,761,198 tokens, 597,540 types |
| 17 | `frequency/el.md:41` | [V HNC, https://hnc.ilsp.gr, read 2026-12-09]… | hold | hnc.ilsp.gr: 'σχεδόν 97.000.000 λέξεις' |
