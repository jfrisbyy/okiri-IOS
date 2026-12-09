# Jamaican Patwa (jam): reviews and disagreement log

```gate
language: jam
reviewer_a: workflow reviewA:jam 2026-12-09 (Claude, AI; lens: linguistic accuracy)
reviewer_b: workflow reviewB:jam 2026-12-09 (Claude, AI; lens: pedagogy, completeness and evidence)
resolver: workflow resolve:jam 2026-12-09 (Claude, AI); migration to STANDARD.md, session 8, 2026-12-09
reviewer_c: workflow post-migration check jam 2026-12-09 (Claude, AI; lens: linguistic accuracy and evidence honesty; migration material only)
independent: yes
findings_a: 15
findings_b: 14
applied: 25
rejected: 0
owner: 4
blockers: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 17
evidence_sources_unreachable: 2
evidence_tags_upgraded: 2
evidence_claims_corrected: 1
q2_check: 4 sampled, 0 errors, upgrades stand
```

**Status:** file 5 of 5 of the jam curriculum (`docs/languages/STANDARD.md` §2.6). Two
independent AI reviewer passes and a resolution pass ran on 9 December 2026 (session 8) over the
map (`docs/curriculum/jam.md`) and the interim teaching notes, as the author left them (188
concepts, `validate.py` OK, 188 notes blocks). The same day the files were **migrated** to the
standard: the notes split into `notes/jam.md`, `phonology/jam.md` and `frequency/jam.md`, and the
map gained its completeness checklist. What the migration changed in substance, which the
reviewers did not see, is listed under "Post-review changes (migration)" below.

**Who reviewed.** Both reviewers were **AI** (Claude), in separate runs with no shared context:
neither saw the other's findings. The resolver is also AI. **No Jamaican speaker, Patwa linguist
or Rastafari community member checked any of this work, and none is assumed or promised.** What
AI review could not settle is in the disagreement log with status `owner`, and each owner row is
also a judgement call in the map.

**Severity.** No finding was rated `blocker` by either reviewer; the highest severity was `major`
(A1–A3, B1–B7). No concept is marked pending.

**What the resolver verified today (9 Dec 2026).** The APiCS CLDF export
(https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/{parameters,codes,values,examples}.csv)
was downloaded again and filtered for language 8; every APiCS feature and example that a finding
rests on was read [V]: features 13, 17, 19, 29, 52, 84, 85, 86, 90, 95, 96, 102, 103, 104, 105,
118, 120, 124 and examples 8-4, 8-5, 8-11, 8-14, 8-17, 8-22 to 8-26, 8-31, 8-35, 8-36, 8-44,
8-46, 8-47, 8-49, 8-53, 8-59, 8-64, 8-65, 8-67, 8-69, 8-78, 8-81, 8-98, 8-119, 8-133 to 8-136,
8-138 to 8-140, 8-144, 8-145, 8-150, 8-154 to 8-158, 8-182, 8-197. The ODC-By 1.0 text
(https://opendatacommons.org/licenses/by/1-0/, §1 "Convey", §4.2, §4.3, §4.4) and the Storybooks
Jamaica page (https://global-asp.github.io/storybooks-jamaica/, one site-level
creativecommons.org/licenses/by/4.0 link) were re-fetched [V]. `MasteryRule` wording was read in
`docs/curriculum-map.md` §8 and open problem 3, and the `productive` flag in
`ios/Okiri/Models/ConceptTaxonomy.swift` [V-doc]. The Storybooks licence split was read in
`docs/content-sources/by-language/african-creole.md` (summary table) [V-doc].

---

## Reviewer A (linguistic accuracy)

Checked against APiCS language 8 (Farquharson 2013) through the CLDF export, read the same day.
No CEFR-aligned reference inventory exists for Patwa, so placement was judged against the APiCS
feature set and the can-dos. Reviewer A's verdict: PASS WITH OPEN ITEMS until A1–A3 are fixed
(all three were applied).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `questions-jam`, `question-intonation`, `progressive-a`, `focus-a-cleft` | major | Yes/no questions are described as intonation-only, citing F103, but F103 is split 50/50 between "only interrogative intonation" (ex 8-155) and "initial question particle" (ex 8-154, sentence-initial *a* glossed Q). The particle is never mentioned, and the "many *a*s" learners must tell apart is too short. | applied (analysis of initial *a*: log 4, owner) |
| A2 | map, notes | `pronouns-jam` | major | The pronoun inventory misses *i/it* "it" (ex 8-140, 8-157) and mesolect object/possessive *ar* (F86 comment); "one form each" contradicts subject-only *ihn*, *dehn* (F17); the source cell credits a mesolect gender claim to F13, which is simply "no gender distinctions" (100%). | applied |
| A3 | map, notes | `determiners-di-wan` | major | The notes have the grader flag English-leaning indefinite *a*, which APiCS attests (ex 8-150, INDF), against map decision 1; and the article/numeral note is vague where F29 says article *wahn* (nasal vowel) vs numeral *wan* (final *n*). | applied |
| A4 | map, notes | `questions-jam`, `focus-a-cleft` | minor | The compound interrogatives (F19: *wich-paat*, *wa-taim*, *wich-wie*, ex 8-23 to 8-25) are missing; fronted *a* + question word appears in A1 clips but is analysed only at B1. | applied |
| A5 | map, notes (now also phonology) | `modals-waan-kyan`, `nasal-vowels-jam`, `stress-and-rhythm-jam` | minor | The can/can't contrast is overstated: AP8 writes positive "can" *kyahn* too (ex 8-119), so nasality is not the cue; F120 comment says pitch, and "one (and the same) example", not "a few pairs"; "even rhythm" is asserted though the notes say rhythm type is not established; pitch-accent literature unmentioned. | applied (pitch shape: log 3, owner) |
| A6 | map, notes (now also phonology) | `palatal-ky-gy`, `continuum-pronunciation`, `final-consonants-jam`, `vowel-system-jam` | minor | Segmental correspondences missing: *tr*/*dr* affrication (*chrii* in the map's own forms), *s* + obstruent + sonorant reduction (F118 comment), deep *v* → *b* [I], *w*-glide after *p* [I]. | applied (unverified forms: log 8, owner) |
| A7 | map, notes | `negative-concord-jam`, `negation-with-markers`, `anterior-en-wehn` | minor | Negation inventory incomplete: the negative determiner *no* + noun in concord (ex 8-26, 8-144); fused *nehn*/*ehn* (ex 8-78, 8-67) missing from recognition; *naa* = NEG.PROG (ex 8-53) should replace the [I] for *nah*. | applied |
| A8 | map, notes | `complement-se`, `reported-speech-jam` | minor | `complement-se`: *se* is absent after both *se* "say" and *piik* "speak" and required after all other speech verbs (F95 comment); zero after cognition verbs is the mesolect form (F96 comment, ex 8-197). | applied |
| A9 | map, notes | `if-clauses`, `conditional-wuda`, `full-marker-system` | minor | The counterfactual is under-described: ex 8-67 has *ef* … *neva* in the if-clause and reduced *uda* + anterior *ehn* in the main clause. | applied |
| A10 | notes | `future-a-go` | minor | Future/volitional *wi* "will" is missing and is homophonous with *wi* "we" [I; not in APiCS examples]. | applied (form stays [I]: log 8, owner) |
| A11 | map, notes | `negation-no`, `negation-with-markers` | minor | A1 gap: progressive and future are A1 but their negative *nah/naa* waits for A2; declining is a common A1 need. | applied |
| A12 | map, notes | `serial-verbs-jam`, `comparatives-dan` | minor | JLU column has *kya kom*; *kya* is a spoken reduction (APiCS *kyar*, ex 8-145, 8-154). Comparative variant *dahn* (ex 8-64) unmentioned. | applied |
| A13 | notes | `possessive-pronoun-before-noun`, `plural-dem`, `associative-plural-dem` | minor | Cross-linguistic notes: Romance pronoun possessors precede the noun (only noun possessors follow); Mandarin *-men* is human-only, while *dem* pluralises non-humans, so transfer is partial. | applied (evidence corrected: log 2) |
| A14 | map, notes | `group-task-language`, `possessive-pronoun-before-noun`, `serial-verbs-jam` | minor | Invented multi-word strings near the line: *wa yu tink* (a clause), *mi buk*, *kya come* [I]. | applied |
| A15 | map, notes | `zero-copula-adjectives`, `aspect-nuance-jam` | minor | "Same markers" for adjectives hides that progressive + adjective is inchoative or "being X" (F52, ex 8-81), which A1 learners meet in clips. | applied |

## Reviewer B (pedagogy and completeness)

Checked completeness against the interim checklist (notes README §5) and the can-dos,
prerequisite order, mastery evidence, the invented-text rule, evidence tags, and the frequency
source's licence (re-checked at the source). Reviewer B recomputed the FineWeb-2 counts (857 kept
documents, 435,030 tokens: the author's [V computed] figures reproduce within one document).
Reviewer B's verdict: PASS WITH OPEN ITEMS at best; B1–B5 before content is written (all acted
on; the rest is in the log).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | `bare-verb-reading-jam`, `locative-de`, `steering-a-discussion`, `building-consensus`, `informal-go-between`, `facilitating-a-discussion` and others | major | §2 misstates the mastery rule as "one productive use plus recognition"; the rule is two different days, recognition and recall, plus one productive use for grammar. Ad-hoc "4 of 5" thresholds; no block says how the feed path proves anything; many phrasing/register blocks rest on scenes that do not exist. | owner (log 1, 6) |
| B2 | notes | 69 blocks | major | 69 of 188 blocks are under the 3-line minimum (25 have one line); phrasing/register blocks lack Situation, Frame by label and Register boundary; vocabulary blocks give no frequency band. | applied |
| B3 | map, notes | `strong-language-awareness`, `kiss-teeth-and-interjections`, `labrish-and-tracing`, `h-variation`, `patwa-and-english`, `word-origins-jam`, `regional-variety-recognition`, `regional-accents`, `fast-speech-reductions`, `sung-and-chanted-patwa`, `academic-lexicon`, `rare-and-literary-lexicon` | major | The notes call 12 concepts recognition-only in practice, but their map descriptions lack the "Recognition only." flag the `productive` flag and planner read, so the planner would ask for recall/production. | owner (log 5) |
| B4 | notes §4 (now frequency) | §4 | major | Licence quotes are accurate, but ODC-By §4.2(a) ("Do so only under the terms of this License"), §4.2(b) (licence URI in the database and documentation) and §4.4 (no sublicensing) are omitted, which rules out the "ship it under CC BY-SA 4.0" option. | applied |
| B5 | notes §4 (now frequency) | §4 | major | Storybooks Jamaica is called CC BY 4.0 "attribution only", though the cited doc says 29/40 CC BY and 11 BY-NC to be filtered out; the page does carry a site-level CC BY 4.0 link. | applied |
| B6 | map, notes | `rastafari-iyaric`, `greetings-politeness` | major | AI-only rule broken: Rastafari content "checked with community members", "audio from a native-rated voice", and map judgement calls 1, 7, 12, 13 and the greetings source cell depend on Jamaican reviewers. | applied |
| B7 | map, notes | `deep-patwa-production`, `continuum-shifting` | major | `deep-patwa-production` is judged "for consistency (no lect mixing)", which contradicts map decision 3 and is ungradable by AI; it is the only concept serving `cando.c2.grammar`. | applied (second C2 grammar concept: log 10, owner) |
| B8 | map, notes | several | minor | [V] used for APiCS items outside the declared read list; F103's 50% misread as "half the cases"; `tag-questions-jam` cites "WO [V-doc map]" (circular); Wikipedia kept "[V, read today]" though not re-read 9 Dec. | applied |
| B9 | map | `tag-questions-jam`, `indefinite-pronouns-jam`, `introducing-yourself`, `fi-purpose`, `checking-understanding`, `cause-and-consequence`, `polite-disagreement`, `labrish-and-tracing`, `everyday-transactions` | minor | Nine prerequisite edges the notes name are missing in the map. | applied |
| B10 | map, notes | `questions-jam`, `focus-a-cleft`, `progressive-a` | minor | Focus *a* fronts question words in A1 clips but `focus-a-cleft` is B1; `questions-jam` gives no chunking instruction. | applied |
| B11 | map, notes | `historical-dialect-texts-recognition` | minor | `historical-dialect-texts-recognition` is C1, but Jekyll is served at all levels and McKay for B2 recitation. | applied (note option chosen: log 7) |
| B12 | map, notes | `group-task-language`, `tag-questions-jam`, `hopes-plans-ambitions` | minor | Invented strings: *wa yu tink*; borderline *no true*, *hope se*. | applied |
| B13 | map, notes | `everyday-connectors`, `written-cohesion`, `topic-and-dislocation`, `informal-messages` | minor | G18 omits `everyday-connectors`; G28 spoken ellipsis/reference has no concrete item; `cando.a2.reading` served only by `informal-messages`; some can-dos served once. | owner (log 10) |
| B14 | map, notes, index files | `indefinite-pronouns-jam`, `tag-questions-jam` | minor | Index row (README) and `docs/languages/jam.md` still say 182; table vs implementation descriptions differ for two ids; token totals differ without explanation; FineWeb-2 promoted from "comparison only" without an owner decision. | owner (log 9) |

## Disagreement log

Every point where the reviewers disagree, every finding narrowed by the resolver, and every
question left to the owner. No finding was rejected outright. No row is `open`.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Severity of the AI-only and mastery issues | Passed the learning design implicitly; majors only in A1–A3 | Rated B1–B7 major | B's majors all acted on; the remaining part of B1 is the app's feed gap (row 6) | The reviewers looked at different layers, so this is not a contradiction | resolved |
| 2 | A13 evidence for non-human *dem* | Cited ex 8-31 (*pikni-dem*) | — | Finding accepted; evidence replaced with ex 8-35 (*pus-dem*) and ex 8-156 (*lai dem*) [V] | *pikni* is "child", so ex 8-31 does not show non-human *dem* | resolved |
| 3 | A5: the shape of the can/can't cue | "High, long on can't, per Cassidy" | — | Pitch [V] plus length (JLU spelling) stated; the pitch shape left [I]; map judgement call 14 | The F120 comment names pitch but no shape or length; Cassidy (1961: 29–32) or Devonish would settle it | owner |
| 4 | A1: sentence-initial *a* (ex 8-154) | A question particle, as APiCS glosses it | — | Taught as a recognition chunk either way; analysis left to the owner; map judgement call 15 | The translation ("Are you the one who…") suggests focus *a*; Farquharson on F103 or Durrleman-Tame (2008) would settle it | owner |
| 5 | B3: `kiss-teeth-and-interjections` and `patwa-and-english` | — | Flag both recognition-only | Kept productive with recall items; the owner can flip either with one description edit; map judgement call 16 | Interjections are usable and the setting-to-language choice is real recall evidence; B's position is defensible | owner |
| 6 | B1: R/C/P per entry and the feed path | — | Every entry should name R, C, P and the feed equivalent; the feed cannot prove mastery | Preamble default plus explicit R/C/P in 116 entries; since the migration the notes preamble states the default for entries that name no split; the feed gap is app-level (`curriculum-map.md` open problem 3); map judgement call 17 | Repeating the preamble in 72 more entries adds no information; no document change can close the feed gap | owner |
| 7 | B11: placement of `historical-dialect-texts-recognition` | Did not raise it | Re-level to B2, or add a note | Note chosen; the concept stays C1 and items below C1 carry a modern line | Reading old print fluently is a C1 skill; the reviewer offered this option | resolved |
| 8 | A6 and A10: forms with [I] evidence | Proposed the *p*-glide, deep *v* → *b*, *dr* → *jr* and *wi* "will" from knowledge | — | Added as [I] (verify) notes, not taught content. In the migration, deep *v* → *b* gained [V] support for older varieties from the AP8 F190 comment; the other three stay [I]; map judgement call 18 | No published source (DJE, Cassidy 1961, Patrick 1999) was read for them | owner |
| 9 | B14: index files still say 182 | — | README row and `docs/languages/jam.md` must change | Not changed (outside the session's file set); now 189 after the migration; map judgement call 19 | Session rule: only the jam curriculum files are edited | owner |
| 10 | B7 and B13: single-concept can-dos and spoken reference | — | A second concept for `cando.c2.grammar`; a G28 concept | Not added: a concrete item in `topic-and-dislocation` covers spoken reference; `cando.b2.phonology` (only `fast-speech-reductions`) and `cando.c2.grammar` (only `deep-patwa-production`) left to the owner; map judgement call 20 | A new C2 grammar id or a can-do re-assignment is an owner decision | owner |
| 11 | Frequency primary licence (migration) | Accepted the ODC-By quotes as accurate (licence finding B4 concerned obligations) | Recomputed the FineWeb-2 counts; asked for an owner decision on its promotion (B14) | Under `STANDARD.md` §2.4, ODC-By 1.0 is not in the allowed set, so the migration made Patwa Wikipedia (CC BY-SA 4.0) the primary and FineWeb-2 an internal cross-check; map judgement call 21 | The gate rule is session 7's; whether to add `odc-by-1.0` to the allowed set is an owner or session 7 decision | owner |
| 12 | `adverbs-jam` added in the migration | Not reviewed | Not reviewed | Added for the checklist domain `g-adverbs` from AP8 F8, F11 and ex 8-9, 8-10, 8-13 [V]; checked after the migration by reviewer C (C1, C2 below): placement A2, prerequisites and evidence confirmed, F11 narrowed to frequency adverbs; manner-adverb slot and no-ending claim stay [I] (map judgement call 22) | The check this row asked for is done; the remaining [I] items are evidence tags, not open decisions | resolved |

---

## Resolution record (resolver, 9 Dec 2026)

The resolver's table as written in the interim format, kept unchanged: what was changed for each
finding and why. "accepted" maps to the outcome `applied`; "partly" to `applied` with the rest
logged as an owner row, or to `owner`, as the tables above say.

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | `questions-jam` and `question-intonation` re-described (rise **or** sentence-initial *a*, F103, ex 8-154/8-155); map "Shared ids" sentence corrected; notes G10 row, §3 intonation, and the full list of *a*s in `progressive-a` (copula, progressive/habitual, focus, "to/at", question *a*, indefinite *a*). | Verified: F103 = 50% intonation only + 50% initial question particle; ex 8-154 first word glossed Q [V]. Ex 8-154's translation ("Are you the one who…") also fits a focus reading, so the notes say it overlaps with focus *a* (open item 7). |
| A2 | accepted | `pronouns-jam` re-described: *mi, yu, im, shi, i/it, wi, unu, dem*, mostly one form, exceptions subject-only *ihn*/*dehn* and mesolect *ar*; source cell now credits F13 as "no gender distinctions, 100%" and *shi* to ex 8-17. | Verified: ex 8-140 *i* 3SG, F86 comment *ar* 3SG.OBJ.FEM, F17 comment "only used in subject position", F13 100% no gender [V]. |
| A3 | accepted | `determiners-di-wan` re-described (article *wahn*, numeral *wan*, English-leaning *a* accepted); the notes' "flagged, not accepted" judgement removed. | Verified: ex 8-150 *a* INDF, ex 8-46 *wahn* INDF, F29 comment [V]. Rejecting an attested mesolect form contradicted map decision 1. |
| A4 | accepted | Compound question words added to `questions-jam` (forms and notes); *a* + question word taught as an A1 recognition chunk, analysed in `focus-a-cleft`; A1 placement note updated. | Verified: F19 "three compound expressions" 100%, ex 8-23 to 8-25, ex 8-14 [V]. Same fix as B10. |
| A5 | accepted | `modals-waan-kyan`, `nasal-vowels-jam`, `stress-and-rhythm-jam` re-described: cue is pitch and length, nasality not reliable, one well-known pair; rhythm type [I]; pitch-accent literature named [I] in map pronunciation notes and notes §3; card cue changed to "listen for length and pitch". | Verified: ex 8-119 *kyahn* = "can"; F120 comment ("depending on the tone", "only one (and the same) example", value chosen "tentatively") [V]. The reviewer's "high, long on can't" is not in the comment, so the notes keep the pitch shape [I]. |
| A6 | partly | *tr*/*dr* affrication added to `palatal-ky-gy`; *s*-cluster reduction and *v*~*b* added to `continuum-pronunciation`; `final-consonants-jam` points to it; notes §3 gained an affrication/cluster line. The *p*-glide is noted [I] (verify) only. No new concept. | *chrii* "tree" (ex 8-140) and F118 comment verified [V]; *jr*, *v*→*b* and the *p*-glide are [I] and stay "verify" (open item 6). A new id was not needed: re-describing is allowed and cheaper than a count change. |
| A7 | accepted | `negative-concord-jam` adds the determiner *no* + noun; `anterior-en-wehn` adds *nehn*/*ehn* (recognition only); `negation-with-markers` cites *naa* NEG.PROG (ex 8-53) and *neva* NEG.PST (ex 8-197) in place of [I]. | Verified: ex 8-26, 8-144, 8-53, 8-67, 8-78, 8-153 [V]. |
| A8 | accepted | `complement-se` re-described: required after speech verbs except *se* and *piik*; optional after know/think with zero as the usual mesolect choice. | Verified: F95 and F96 comments, ex 8-145, 8-197 [V]. |
| A9 | accepted | `conditional-wuda` adds *uda*; `if-clauses` re-described with the counterfactual pattern from ex 8-67; `full-marker-system` notes cite it; mesolect *did* in the if-clause kept as [I] (verify). | Verified: ex 8-67 *ef* … *neva* … *uda ehn de* [V]. |
| A10 | accepted | `future-a-go` notes add *wi* "will" as accepted and recognised, tagged [I] (verify), with the *wi* "we"/"will" position trap. No map change. | Reviewer's own evidence is [I]; adding it as a verify-before-content note is the proportionate fix (open item 6). |
| A11 | accepted | `negation-no` re-described: *nah* (no + progressive *a*) met as an A1 recognition chunk, analysed at A2; A1 placement note updated. | Verified ex 8-53 [V]; no re-level needed. |
| A12 | accepted | `serial-verbs-jam` forms: *carry* + *come* (labels) / *kyar, kyari* + *kom*; *kya* kept only as a spoken everyday spelling in the notes. `comparatives-dan` adds *dahn*. | Verified ex 8-145, 8-154 *kyar*, ex 8-64 *dahn* [V]; *kyari* as JLU citation stays [I]. |
| A13 | accepted (evidence corrected) | Romance note limited to noun possessors; Mandarin notes rewritten as partial transfer in `plural-dem` and `associative-plural-dem`. | The reviewer's evidence ex 8-31 *pikni-dem* is human, so it does not show non-human *dem*; the resolver cites ex 8-35 *pus-dem* (cats) and ex 8-156 *lai dem* (lies) instead [V]. The Romance and Mandarin facts are [I]. |
| A14 | accepted | *wa yu tink* → a label (question word *wa* + *yu* + a verb of thinking); *mi buk* → "pronoun + noun (ex 8-65)"; *kya come* → morpheme labels. | Multi-word invented strings breach `can-do.md` §3. Same fix as B12. *wah gwaan* kept as a lexicalised greeting formula (citation form). |
| A15 | accepted | `zero-copula-adjectives` re-described (progressive + adjective = "getting X" / "being X"); notes cite F52 and ex 8-81. | Verified F52 comment and ex 8-81 "He is becoming tired" [V]. |
| B1 | partly | §2 preamble now states the rule exactly (two days; recognition and recall; one productive use for grammar; recognition-only concepts excepted), defines R/C/P, says scene-based items are lesson-path typed/Say-it items until scenes exist, and says the feed can supply recognition only today. The three "4 of 5" thresholds were removed. The 116 blocks rewritten in this pass name R/C/P explicitly. | The rule and the feed gap are as stated in `curriculum-map.md` §8 and open problem 3 [V-doc]. Writing an R/C/P/feed line into all 188 blocks would repeat the preamble 188 times; the remaining 72 blocks follow the preamble default. The feed path still cannot prove mastery: an app-engineering gap, open item 1. |
| B2 | accepted | All 69 thin blocks expanded to 3–5 lines (Situation, Frame by label, Register boundary, Teach and test with R/C/P for phrasing and register; Scope, Band, Entry data, Teach and test for vocabulary). Every vocabulary block now carries a **Band** line keyed to §4; §4 gained a "themed sets against the bands" check (≈730 / 310 / 270 / 400 items at A1–B2, inside each band). | README §3 requires 3–8 lines and these fields. Verified by script: every block now has 3–8 bullet lines. |
| B3 | partly | "Recognition only." added to 10 map descriptions (table and implementation list): `h-variation`, `word-origins-jam`, `regional-variety-recognition`, `fast-speech-reductions`, `academic-lexicon`, `sung-and-chanted-patwa`, `labrish-and-tracing`, `strong-language-awareness`, `rare-and-literary-lexicon`, `regional-accents`. Map decision 1 lists them; notes blocks say so. **Not flagged:** `kiss-teeth-and-interjections` and `patwa-and-english`, which now have recall items. | For the 10, the notes already ruled out production; the map flag is what the planner reads. `kiss-teeth-and-interjections` covers the interjections, which learners can recall and use (only the click is never drilled); `patwa-and-english` has a meaningful recall item (choose the language for a named setting), and non-grammar concepts need no production under the rule. None of the 10 is grammar, so the FE-21 list is unchanged. |
| B4 | accepted | Notes §4 share-alike text now quotes §4.2(a)–(d) and §4.4, says the licence URI goes in the file header and the credits, removes the "ship under CC BY-SA 4.0" option (build without jam.wikipedia hosts is the only bundled route), adds the Derivative-Database-vs-Produced-Work question for the lawyer list, and quotes the "Convey" definition that keeps server-only case A clear. | Re-read at the source today [V]: §4.2(a) "Do so only under the terms of this License"; §4.4 "You may not sublicense the Database"; "Conveying does not include interaction with a user through a computer network". |
| B5 | accepted | Storybooks Jamaica: "29/40 CC BY (20 BY 3.0, 9 BY 4.0); 11 BY-NC excluded from any reading list, shipped content or ranked table"; A1 reading list only after a per-story licence filter; "licence text not found" corrected to "site-level CC BY 4.0 link; per-story licences not verified"; §6 updated. | `african-creole.md` summary table [V-doc]; page re-fetched, one CC BY 4.0 link [V]. |
| B6 | accepted | Notes: Rastafari items = attested published forms, two AI reviewers, open item; card audio = "TTS or a licensed recording; no native rating is assumed". Map: judgement calls 1, 6, 7, 8, 12, 13, the greetings and Rastafari source cells and the header tag "[I] (needs native verification)" reworded to AI-only procedures plus open items. Notes §5 item 12 added. | The push is AI-only by rule; promising a reviewer who does not exist hides an open item. |
| B7 | accepted | `deep-patwa-production` proof is now recognition of deep markers, recall of their mesolect equivalents, and controlled production of labelled markers in a storytelling frame, checked against attested APiCS forms (form and slot only); "no lect mixing" dropped; map C2 placement note updated. A second concept for `cando.c2.grammar` was **not** added (open item 8). | Decision 3 makes lect mixing native behaviour. The optional second concept would need a new C2 grammar id or a can-do re-assignment the owner should decide. |
| B8 | accepted | Notes header now lists every APiCS feature and example the resolver read today, so the [V] tags rest on a declared reading; F103 rephrased ("a 50% share alongside the initial-particle strategy"); map `tag-questions-jam` source "WO [V 8 Dec]"; every W/WO citation in the map re-tagged "[V 8 Dec]" with the 9 Dec HTTP 429 noted. | The resolver re-read all the listed items today [V], so [V] is now honest; Wikipedia was last read 8 Dec. |
| B9 | accepted | All nine prerequisites added in both the tables and the implementation list. | All are at the same or a lower level; `validate.py` OK (no cycles, none above its dependent). |
| B10 | accepted | Merged with A4: A1 chunk instruction in `questions-jam`; the *a* discrimination sequence in `progressive-a` now includes the question-word *a*. | Same evidence as A4. |
| B11 | partly | Kept at C1. Map placement note and notes block now say Rhymes & tales items below C1 always show a modern everyday and JLU line and never prove this concept. | Reading old print fluently is a C1 skill; earlier items do not need it because the modern line carries the meaning. The reviewer offered this option. |
| B12 | accepted | *wa yu tink* (with A14), the tag *no true* → "tag built on *no* + *true*" (map and notes), *hope se* → "*hope* + complementiser *se*". | Invented-text rule. |
| B13 | partly | G18 row adds `everyday-connectors`; `topic-and-dislocation` notes add a spoken G28 reference-tracking item and the G28 row says so; `written-cohesion` has a reference item; `cando.a2.reading` added to `shopping-money-vocab` and `relaying-the-main-point`. No G28 concept added. | A concrete item in an existing B2 grammar concept covers spoken reference without a count change. Single-concept can-dos (`cando.b2.phonology`, `cando.c2.grammar`) are logged as open item 8. |
| B14 | partly | Table descriptions of `indefinite-pronouns-jam` and `tag-questions-jam` now match the implementation list (all 188 checked by script); §4 explains the 707,883 vs 709,405 difference (different tokenisation); notes §5 item 11 asks the owner to confirm the FineWeb-2 promotion. **Not changed:** the README index row and `docs/languages/jam.md`. | Those two files are outside this session's file set (hard rule: only the jam map, notes and review). Open item 2. |

---

## Post-review changes (migration)

Made on 9 December 2026 while moving the jam files to `docs/languages/STANDARD.md`; neither
reviewer saw them.

1. **New concept `adverbs-jam`** (A2 grammar; prerequisites `common-adjectives`, `common-verbs`;
   can-do `cando.a2.grammar`): the coverage block showed that the universal domain `g-adverbs` had
   no concept. Evidence: AP8 F8 (degree word before or after the predicate adjective, 50/50, with
   comment), F11 (verb – object – adverb), ex 8-9, 8-10, 8-13 [V, read in the migration]. Map
   counts 188 → 189 (A2 36 → 37, A2 grammar 18 → 19); level bullets, A2 table, implementation list
   and summary updated; `validate.py` OK. Log row 12 (owner).
2. **Completeness checklist** added to the map: the coverage block (every §3.3 domain, `specific`
   rows; no `shared:` row needed since all 103 shared ids are in the map), plus the interim G/P/V/R/S
   table moved there from the notes. One `late:` row: `g-relative-basic` (relatives with *weh* are
   B1). `n/a`: `g-case-system` only (neutral alignment, AP8 F58, F59 [V]).
3. **Notes restructured** to the five fields. Written new: **Pitfalls** for 131 entries that had no
   "Typical errors" line (learner-error predictions marked *(judgement)*; language facts tagged),
   **Form** for 7 entries (`greetings-politeness`, `patwa-and-english`, `polite-requests`,
   `respect-and-address-terms`, `complaints-and-problems`, `strong-language-awareness`,
   `historical-dialect-texts-recognition`), **Use** from the map row's description for 60
   vocabulary and pronunciation entries, and **Sources** for all 189 (the map row's source cell
   plus the citations inside the entry). The notes preamble now states the R/C/P default for
   entries that name no split (log row 6).
4. **Phonology file** built from notes §3 and the 18 pronunciation blocks. New: IPA vowel and
   consonant tables from the APiCS segment features read in the migration [V] (including [ʔ], [ʒ]
   only in loans, [ɲ] only in loans, [h] a minor allophone); deep *v* → *b* moved from [I] to [V]
   for older varieties (AP8 F190 comment), also in the notes entry of `continuum-pronunciation`;
   ElevenLabs' models page now lists "Jamaican Creole (jam)" for Eleven v4 [V, 9 Dec 2026],
   superseding the readiness brief's "no Patwa" [V-doc].
5. **Frequency primary changed** from FineWeb-2 `jam_Latn` (ODC-By 1.0, not in the standard's
   allowed set) to the Patwa Wikipedia dump of 1 December 2026 (CC BY-SA 4.0; legal code re-read
   2026-12-09 [V]); counts computed for it and a cross-check against FineWeb-2 run [V computed];
   FineWeb-2 kept as an internal server-side cross-check; hand-pinned head lists made explicit;
   band edges proposed. Log row 11 (owner).
6. **Map judgement calls 14–22** added for the owner rows of the log; header "Migration" note added.

No blocker existed before or after the migration, so no blocker fix was needed.


---

## Post-migration check (reviewer C)

An independent third AI pass (Claude, separate run; it saw neither reviewer's working, only the
five jam files, `docs/languages/STANDARD.md` §2 and the sources) over **only** the material listed
under "Post-review changes (migration)", with the lens linguistic accuracy and evidence honesty.
Re-read on 9 December 2026 [V]: the APiCS CLDF export (`parameters.csv`, `codes.csv`,
`values.csv`, `examples.csv`), language 8, features 8, 11, 13, 17, 18, 26, 29, 40, 51, 52, 54, 58,
59, 66, 68, 74, 84, 87, 96, 103, 106, 108, 112, 117, 118–130, 131–291 (every segment), 317, 327,
330, the 33 features cited in the coverage block's grammar rows, and examples 8-9, 8-10, 8-13,
8-15, 8-17, 8-20, 8-21, 8-46, 8-81, 8-119, 8-150, 8-154, 8-155, 8-159.

**What was checked.**
- **New concept `adverbs-jam`:** right for Patwa (F8 and F11 values and comments, ex 8-9, 8-10,
  8-13 all as cited); A2 is a sensible level (A1 prerequisites `common-adjectives`,
  `common-verbs`, no later dependency); the notes entry overstated F11 and one stance claim
  (C1, C2).
- **Migration-written text:** all 132 entries whose interim block had no "Typical errors" line
  were read (4 grammar, 48 phrasing, 40 vocabulary, 22 register, 18 pronunciation), plus the 7 new
  **Form** fields; every [V] claim citing an APiCS feature was checked against its coded value or
  comment. No invented Patwa sentence was found. Wrong or over-tagged claims: C3–C9.
- **Phonology tables:** every IPA symbol in the vowel and consonant tables matches a segment
  coded "exists" (or "only in loanwords", "minor allophone" as stated) for language 8, and no
  coded segment is missing; the F124–F130 statements are accurate. Minimal pairs: *wan*/*wahn* is
  a real pair (F29 comment); *dem*/*dehn* and the *kyan*/*kyaahn* pair under the glide concept
  were not minimal pairs for what they claimed (C5, C6).
- **Coverage block:** the 33 APiCS features cited in the grammar rows match their coded values
  (e.g. F58, F59 neutral alignment for the `n/a` row; F25 plural = "they"; F62 obligatory
  pronouns) [V].
- **Frequency file:** the primary did change (FineWeb-2 → Patwa Wikipedia, as the post-review
  list says). The dump directory https://dumps.wikimedia.org/jamwiki/20261201/ was re-fetched
  (HTTP 200): `jamwiki-20261201-pages-articles.xml.bz2` downloaded, 957,333 bytes, sha256
  matches the `version_pin`, sha1 matches the dump's own `sha1sums.txt` [V]. A rough recount gave
  2,344 main-namespace pages, 552 redirects, 1,791 articles with text, as stated, and core-word
  counts within a few of the file's (e.g. *unu* 2, *pikni* 4, *nyam* 1, *afi* 24, *haffi* 2)
  [V computed]. The licence URL
  https://creativecommons.org/licenses/by-sa/4.0/legalcode.en was re-fetched with curl (HTTP
  200): the grant ("reproduce and Share the Licensed Material … produce, reproduce, and Share
  Adapted Material"), §3(b), the "Share" definition and the §4 database clause read as quoted,
  and the text has no NonCommercial term, so `commercial_use: yes` and `share_alike: yes` are
  accurate [V]; a jam.wikipedia.org article page links creativecommons.org/licenses/by-sa/4.0/
  [V]. The ODC-By 1.0 quotes ("These rights explicitly include commercial use", "Conveying does
  not include interaction with a user through a computer network") were re-read at
  https://opendatacommons.org/licenses/by/1-0/ [V]. No change needed.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes, map | `adverbs-jam` (Form, map source cell) | minor | F11 is coded for **frequency** adverbs only ("Order of frequency adverb, verb, and object"); the entry and source cell put manner adverbs under the same [V]. Narrowed: frequency adverbs [V], manner adverbs in that slot [I]. Map judgement call 22 reworded. | applied |
| C2 | notes | `adverbs-jam` (Use, Pitfalls) | minor | "*bad* as an intensifier is praise" is not in ex 8-10 (which shows only "very hot"); now intensifier [V], any further stance reading [I]. The en pitfall on adverb position was untagged; now *(judgement)*. | applied |
| C3 | notes | `aspect-nuance-jam` (Pitfalls) | minor | Called a non-inchoative reading of progressive + adjective an error, but the F52 comment says some statives give a current-state reading (*bad*, "is being bad"). Rewritten: both readings exist, depending on the adjective [V]. | applied |
| C4 | notes | `deep-patwa-recognition` (Pitfalls; Form) | minor | "*im* for all third persons" is wrong: *im* is any third-person **singular** (he, she, it; F13, ex 8-15), the plural is *dem*. Corrected in Pitfalls (migration text) and in Form. | applied |
| C5 | notes, phonology | `palatal-ky-gy` (Pitfalls, Common errors, Minimal pairs) | major | False claim: dropping the *y*-glide makes learners "miss the can/can't contrast". Both *kyan* and *kyaahn* have the glide; the cue is length and pitch (F120 comment). The *kyan*/*kyaahn* pair listed as this concept's minimal pair does not differ in the glide. Pitfall rewritten *(judgement)*; minimal pair replaced by a label pointing to `stress-and-rhythm-jam`. | applied |
| C6 | notes, phonology | `nasal-vowels-jam` (Pitfalls, Common errors, Minimal pairs) | major | "Hearing *dehn* and *dem* as the same form" was given as an error, and *dem*/*dehn* as an "object vs subject" minimal pair. Per the F17 comment they are one pronoun: *dehn* is a subject-only variant, *dem* occurs in every position, so this is a variant pair, not a contrast. Pitfall rewritten (not recognising *dehn* as *dem*); minimal pair reduced to *wan*/*wahn* [V] with the *dem*/*dehn* note. | applied |
| C7 | notes | `health-vocab` (Pitfalls) | minor | Wrong native-language claim: Spanish *me duele la cabeza* already makes the body part the subject, so es does not belong with en and fr. es removed, with a note [I]; "dummy" wording dropped. | applied |
| C8 | notes | `directions-vocab` (Pitfalls) | minor | F84 only codes that "come" and "go" directionals exist; the "speaker-centred vs English deixis" contrast was tagged [V] on it. Now: leaving out the directional is the [V]-backed pitfall; any deixis difference is [I] *(judgement)*. | applied |
| C9 | notes, phonology | `question-intonation` (Pitfalls, Common errors) | minor | "The sentence-initial *a* question needs no rise" (notes) and "a rise added to the *a*-question" as an error (phonology) are not in F103 or ex 8-154. Now: missing that initial *a* marks a question [V]; whether it also rises is undescribed, so a rise is not marked wrong [I]. | applied |
| C10 | phonology | Inventory (vowels) | minor | "Length is contrastive for three vowels" was stated as [V]; APiCS has no length feature, only coded long segments iː, aː, uː. Reworded as an inference from the segment coding [I]. | applied |
| C11 | phonology | Varieties | minor | F327 and F330 were cited as "values coded, not described"; their value is "limited" (no comment). Value added [V]. | applied |

No finding is a blocker; no owner decision is added (the [I] items above are evidence tags on
taught facts already listed with the unverified forms, verdict item 5). Log row 12, which asked
for this check, is now `resolved`. `open` stays 0.

---

## Verdict: PASS WITH OWNER ITEMS

All majors are applied or, where they reach beyond the documents, logged as owner decisions
(rows 3–6 and 8–11; row 12 resolved by the post-migration check). The map validates: `python3 docs/curriculum/validate.py
docs/curriculum/jam.md` → OK, 189 concepts (A1 48, A2 37, B1 38, B2 26, C1 24, C2 16). The notes
have exactly one entry per id, in map order, with the five fields. No invented Patwa sentences.
Both reviewers and the resolver are AI; no native speaker checked this work.

**Owner items** (each is a log row with status `owner` and a map judgement call):
1. **(major, app-level, from B1)** The feed path cannot complete mastery of any jam concept today:
   it supplies recognition only, until concept-tagged recall checks, Say-it lines and scenes are
   built (`curriculum-map.md` open problem 3). Log row 6.
2. `docs/curriculum/README.md` (jam row = 182) and `docs/languages/jam.md` ("182 concepts") must be
   updated to 189 (48/37/38/26/24/16) by the index owner. Log row 9.
3. Owner decisions carried from the interim pass: `strong-language-awareness` at C1 vs an earlier
   awareness card; the JLU reading-aid fading schedule; the 10 recognition-only flags and whether
   `kiss-teeth-and-interjections` and `patwa-and-english` should also be flagged (log row 5).
4. Licence: the frequency primary under the standard (log row 11); Derivative Database or Produced
   Work under ODC-By, Adapted Material under CC BY-SA (lawyer list, `vocabulary-frequency-plan.md`
   §1.5); per-story Storybooks licences before any reading list.
5. Unverified [I] forms and senses: *wi* "will", *p*-glide, *dr* → *jr*, the can/can't pitch shape,
   food/tea/town/foot/bad, *an dem*, softening *nuh*, the tag on *no* + *true*, *wan aneda* with
   *dem* in the mesolect, mesolect *did* in counterfactual if-clauses, obeah's legal status,
   nine-night, and (from the post-migration check) manner adverbs in the F11 slot and the absence of
   an adverb-forming ending (log rows 3, 8, 12).
6. Sentence-initial *a* (ex 8-154): question particle or focus *a* (log row 4).
7. Single-concept can-dos `cando.b2.phonology` and `cando.c2.grammar` (log row 10).
8. ~~`adverbs-jam` added in the migration without a reviewer pass~~: checked by reviewer C after the migration (log row 12, resolved); its manner-adverb slot and no-ending claim join the [I] forms of item 5.
9. No native, community or teacher review exists: Rastafari items, greeting norms, the grader's
   English-leniency test set and the pronunciation target set stay AI-checked only.

---

## Evidence pass (sources fetched)

Run 2026-12-09 by an evidence reviewer (Claude, AI). Every claim in the five files that a fetched
source covers was checked; existing `[V]` tags on those sources were re-checked and none was
contradicted (none downgraded). The APiCS CLDF tables were fetched as files with curl through the
agent proxy (WebFetch could not read 4 MB CSVs); the other sources with WebFetch.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | APiCS Online, Jamaican (contribution 8) | https://apics-online.info/contributions/8 | fetched 2026-12-09 | consonant inventory, speakers, Cassidy-JLU official system, names | 0 | 0 |
| 2 | APiCS CLDF export (parameters, codes, values, examples) | https://github.com/cldf-datasets/apics | fetched 2026-12-09 (raw.githubusercontent.com cldf/*.csv) | F62, F118-F130, segment features 252-307, F8-F111, F311-F335 | 1 | 1 |
| 3 | Wikipedia, Cassidy/JLU orthography | https://en.wikipedia.org/wiki/Cassidy/JLU_orthography | fetched 2026-12-09 | letter table, diphthong letters ie uo ai ou, -hn nasal rule, h by local speech | 0 | 0 |
| 4 | Wikipedia, Jamaican Patois | https://en.wikipedia.org/wiki/Jamaican_Patois | fetched 2026-12-09 (twice) | JLU 2002, Bible 2012, continuum, fi, no/kiaan/neva, iihn; rhoticity and b-glide not mentioned | 0 | 0 |
| 5 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 2(a)(1), 2(a)(5)(C), 3(a), 3(b), 1 (Share), 4, no NC term | 0 | 0 |
| 6 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | 3.1 commercial use, 4.2, 4.4, network interaction not conveying | 0 | 0 |
| 7 | jamwiki dump index 20261201 | https://dumps.wikimedia.org/jamwiki/20261201/ | fetched 2026-12-09 | pages-articles.xml.bz2 listed at 934 KB (pin 957,333 bytes is consistent); page states no licence | 0 | 0 |
| 8 | jam.wikipedia.org main page | https://jam.wikipedia.org/wiki/Main_Page | fetched 2026-12-09 | footer links CC BY-SA at creativecommons.org/licenses/by-sa/4.0/; 1,721 articles (site statistic) | 0 | 0 |
| 9 | FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09, only first 100,000 of 328,860 characters read: metadata says `license: odc-by`; no `jam_Latn` row seen | licence field only | 0 | 0 |
| 10 | Common Crawl terms of use | https://commoncrawl.org/terms-of-use | fetched 2026-12-09 | no express commercial prohibition | 0 | 0 |
| 11 | Storybooks Jamaica | https://global-asp.github.io/storybooks-jamaica/ | fetched 2026-12-09 | 40 stories, footer links CC BY 4.0; per-story BY-NC not visible on the landing page | 0 | 0 |
| 12 | wordfreq README | https://github.com/rspeer/wordfreq | fetched 2026-12-09 | no `jam` among supported codes | 1 | 0 |
| 13 | FrequencyWords | https://github.com/hermitdave/FrequencyWords | fetched 2026-12-09; page lists no language codes (content: CC-by-sa-4.0) | absence of `jam` not confirmable | 0 | 0 |
| 14 | Leipzig corpora API | https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora | fetched 2026-12-09 | 104 corpora, none `jam` | 0 | 0 |
| 15 | UD repository search | https://api.github.com/search/repositories?q=org:UniversalDependencies+Jamaican | fetched 2026-12-09 | total_count 0 | 0 | 0 |
| 16 | ElevenLabs models | https://elevenlabs.io/docs/overview/models | fetched 2026-12-09 | Jamaican Creole listed for Eleven v4 and v4 Turbo only | 0 | 0 |
| 17 | MMS-1b-all model card | https://huggingface.co/facebook/mms-1b-all | fetched 2026-12-09 | CC-BY-NC 4.0; `jam` supported | 0 | 0 |
| 18 | Jamaican Language Unit (UWI Mona) | https://www.mona.uwi.edu/jlu/ and https://www.mona.uwi.edu/dllp/jlu/ | unreachable: HTTP 404 on both | none | 0 | 0 |
| 19 | Printed references (Cassidy & Le Page 1967, Bailey 1966, Patrick 1999, Durrleman-Tame 2008, JLU 2009) | none (no URL) | unreachable: books, not fetched | none | 0 | 0 |

Totals: 17 fetched, 2 unreachable (rows 18-19); rows 13 and 9 were fetched but only partly cover
the claim. The files hold about 430 `[I]` tags; the remainder are forms, senses, norms and
literature that none of these sources states, and were left `[I]`.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `phonology/jam.md` | Inventory, Vowels | "APiCS has no diphthong features, so their IPA values are not given here [I]" | APiCS has diphthong features (parameters 295-307) but codes none of them for Jamaican; tagged [V] | APiCS CLDF `parameters.csv`, `values.csv` (language 8), read 2026-12-09 |

Upgrades (not corrections): `docs/curriculum/jam.md` G3 "no pro-drop in finite clauses" now
`[V]` on AP8 F62 "Obligatory pronoun words"; `frequency/jam.md` source table, wordfreq has no
`jam` list now `[V]` (FrequencyWords stays `[I]`). `notes/jam.md` open question 7 now records that
Wikipedia, re-read today, says nothing on rhoticity or the *b*-glide (both stay `[I]`). Note for
the owner: the Wikipedia "Jamaican Patois" palatalisation example is *guard*, not the *can't*,
*girl*, *cart* classes the files tag `[V 8 Dec, W]`; not changed, since the article does describe
palatalisation.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 4 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (4 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-jam-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `jam.md:858` | [V APiCS Online Jamaican F62, apics-online.info/contribution… | hold | APiCS values.csv: 8-62-1 (Jamaican, feature 62, value 1 obligatory) |
| 1 | `phonology/jam.md:49` | [V APiCS Online Jamaican, parameters.csv and values.csv, git… | hold | parameters.csv and values.csv read |
| 2 | `frequency/jam.md:54` | [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12… | hold | wordfreq README: no 'jam' code |
| 3 | `frequency/jam.md:54` | [V]… | hold | as [2] |
