# English (en): reviews and disagreement log

```gate
language: en
reviewer_a: reviewA:en workflow agent 2026-12-09
reviewer_b: reviewB:en workflow agent 2026-12-09
independent: yes
findings_a: 23
findings_b: 23
applied: 45
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 22
evidence_sources_unreachable: 4
evidence_tags_upgraded: 17
evidence_claims_corrected: 5
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviews of the four English curriculum files (`docs/curriculum/en.md`,
`notes/en.md`, `phonology/en.md`, `frequency/en.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

**What the resolver checked today (2026-12-09).**
- Wikipedia, "Lingua Franca Core", raw text
  (https://en.wikipedia.org/w/index.php?title=Lingua_Franca_Core&action=raw): the core list
  (rhotic syllable-final /r/; intervocalic [t] rather than the flap; word-initial /p t k/
  aspirated; pre-fortis clipping; checked–free contrast kept "quantitatively, not necessarily
  qualitatively"; NURSE quality; contrastive stress) and the non-core list (θ, ð and dark l;
  finer vowel quality; weak forms; some connected-speech features; pitch movement; lexical
  stress; stress-timed rhythm), quoted from Jenkins 2002, pp. 96–98 [V, secondary]. This confirms
  findings A1, A2 and B4.
- The pinned FrequencyWords file (`en_full.txt`, sha256 7fea67ab…c506, matches the gate block):
  0 entries with an ASCII capital; 139 entries contain Turkish capital `İ` (U+0130), and these are
  all the entries that are not lower case (`İt` rank 65,727, `İf` 149,368, `İs` 154,007,
  `İstanbul` 227,786) [V, computed: scan of the pinned file]. This confirms finding A22.
- The online English Grammar Profile was not checked (Reviewer B reports it is a JavaScript app
  that a fetch cannot read); the EGP placements stay [I] and are judgement call 3 in the map.

**Outcome counts.** 46 findings (23 + 23): 45 applied, 1 owner, 0 rejected. The `owner` finding
(B10, the Indian English grader list) had its safe part applied: a proposed per-feature list is in
the map's judgement call 2, and the map and notes now point to it. The decision is the owner's.
Every `owner` row in the log is also a numbered call in the map's "Judgement calls to verify"
(§6, calls 2, 3, 11, 12, 13). The map went from 244 to 247 concepts (three added, none renamed or
removed), and `capitals-and-punctuation` moved from A2 to A1 with its id unchanged.
`validate.py` passes, and C1–C6 pass.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | phonology, notes, map | `word-stress` (Target, Sources; notes Use; map §4 "Core, scored from A1–A2") | major | All three files call word stress LFC core. In Jenkins it is non-core; the core prosodic item is nuclear (contrastive) stress. | applied (verified today [V, secondary]; all three places now say LFC non-core, and word stress is scored at A1 by Okiri judgement for intelligibility to GA listeners; see log 1) |
| A2 | map, notes | B1 placement note `rhotic-r-and-flap-t`; notes Use | major | The map says rhotic r and the flap are B1 "because neither affects intelligibility (LFC)". The LFC makes rhotic [ɹ] core and prefers non-flapped [t]. | applied (placement note and notes Use rewritten: B1 by judgement, GA r encouraged in production from A1, flap taught for recognition, [t] always accepted; phonology Target also updated) |
| A3 | map | §5 pt-BR false friends | major | *exquisito* is the Spanish spelling and duplicates *esquisito*; the notes pointed out the error but the map was not fixed (STANDARD §2.2). | applied (removed from pt-BR, added to the es list as es *exquisito* = delicious; the notes sentence about the map removed) |
| A4 | map | `vowel-length-and-quality` (table and concepts block) | minor | Calls TRAP–DRESS a tense–lax pair; the notes and phonology say it is a quality contrast between two lax vowels. | applied (both places: "Tense vs lax pairs (FLEECE–KIT, GOOSE–FOOT), the TRAP–DRESS quality contrast …", with NURSE added per B4) |
| A5 | map | §6 judgement call 8 | minor | Says English X-Lex is higher than D5 at A2–C1 (§4); it is higher than French, and D5 matches X-Lex at A2–B1 and exceeds it from B2. Wrong cross-reference. | applied (rewritten as suggested, pointing to §3) |
| A6 | map | §3 candidate frequency table; §7 NGSL entry | minor | NGSL URL is the .org spam domain; NGSL and SUBTLEX-US licence cells are stale against `frequency/en.md`. | applied (§3 table replaced by a pointer to `frequency/en.md` with its verified result [V-doc]; §7 now newgeneralservicelist.com, NGSL 1.2 (2023), CC BY-SA 4.0 [V-doc]) |
| A7 | map | Coverage `g-reflexive-middle`, `g-relative-basic` `late:` reasons | minor | "Reflexives are few and mostly emphatic" is wrong (argument reflexives dominate); both late placements rest on recalled EGP and may be A2. | applied (reason rewritten as suggested; `defining-relative-clauses` made the first check of judgement call 3; `reflexive-pronouns-and-each-other` already listed there, now with the consequence for the `late:` row; see log 5) |
| A8 | notes | `past-perfect-continuous`, `fronting-and-end-weight` Form; functional exponents | major | Two invented English clauses, and several full invented utterances in phrasing entries. | applied (clauses replaced by labels; utterances cut to two- or three-word lexical frames or labels; see log 3) |
| A9 | notes | `be-questions-negatives` Form | minor | "*aren't I* only in tags" is inaccurate: it is also the normal negative-question form. | applied |
| A10 | notes | `present-continuous` Pitfalls | minor | "fr has no progressive" ignores *être en train de*; untagged. | applied (as suggested, tagged [I]) |
| A11 | notes | `third-person-s` Pitfalls (hi) | minor | Hindi auxiliaries do agree in person (*hū̃*, *hai*, *haĩ*). | applied |
| A12 | notes | `distancing-and-tentative-forms` Pitfalls | minor | es *quería* is the imperfect, not the conditional. | applied ("imperfect or conditional", es *quería*/*querría*, pt-BR *queria*, fr *je voudrais*) |
| A13 | notes | `directions-vocab`, `colors-vocab` Pitfalls | minor | *a la izquierda*/*à esquerda* would give *at/to the left*, not *in*; *roxo* is an es–pt confusion, not an English pitfall. | applied (both sources of error given; *roxo* sentence deleted) |
| A14 | notes | `everyday-admin-vocab`, `health-vocab`, `connotation-and-nuance` | minor | pt-BR *firma* also means signature; *fever* is BrE too; *mean* = unkind is normal in BrE. | applied (all three corrected and tagged [I]) |
| A15 | notes | `rhotic-r-and-flap-t` Form vs phonology /l/ | minor | Notes say GA dark l is syllable-final only; phonology says GA l is dark in most positions. | applied (notes now match phonology, [I: Wells 1982]) |
| A16 | notes | B2–C2 Pitfalls fields | minor | Many native-language claims untagged. | applied (60 untagged B2–C2 Pitfalls fields now end in [I], and the header states the rule; see log 12) |
| A17 | phonology | Inventory, GA LOT/PALM row | minor | *hard* is START, not PALM. | applied (keywords *father*, *spa* [I]; *hard* stays on the START line) |
| A18 | phonology | Inventory, /r/ bullet | minor | S1 charts /ɹ/ as alveolar; only S2 says post-alveolar. | applied (as suggested) |
| A19 | phonology | `s-ending-pronunciation` Sources | minor | S1 has no *-es*/*-'s* suffix; GA /əz/ is an extrapolation from *succeeded*. | applied ("GA /əz/ [I: Wells 2008 LPD], by analogy with S1 /əd/ [V S1]") |
| A20 | phonology | `stress-shift-in-word-families`; `rhotic-r-and-flap-t` Minimal pairs | minor | *ECONomy* mis-marks stress; writer/rider is not merged if the vowel cue survives. | applied (*eCONomy*; pair note rewritten as suggested) |
| A21 | phonology, map | `vowel-length-and-quality` Target vs map §4 | minor | Phonology teaches quality first (S1), map §4 scores it as LFC length; the rationales are not reconciled. | applied (reconciling sentence in both files; see log 4) |
| A22 | frequency | Build step 5; Checks "0 entries with a capital letter" | minor | True only for ASCII: 139 entries contain Turkish `İ`, a lower-casing artefact. | applied (resolver recounted the pinned file: confirmed; steps 3 and 5, Checks and Known data problems 4 updated) |
| A23 | map | Header evidence tags; §7 "Checked for this document [V]"; "can-do §2" cells | minor | No [V-doc] in the scheme; repository documents tagged [V]; "CEFR; can-do §2" cells untagged. | applied ([V-doc] added to the header; repository documents moved to an "Okiri documents used [V-doc]" list; the 53 source cells now read "CEFR [I]; can-do §2 [V-doc]") |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | frequency | Build: "How NGSL adjusts the order" | major | The rule can never fire (inside the top 3,000, but needs a 3,000-place gap), so the 33 written-core NGSL top-1,000 headwords stay in C1/C2 bands. | applied (rule rewritten: an NGSL headword more than 1,000 places below its NGSL rank, or above 3,000, is placed at its NGSL rank; Checks states that all 33 are expected to move into the A1 band [I], exact counts at the lemma build; see log 10) |
| B2 | notes | All 25 pronunciation entries' Teach and prove | major | Proofs promise Say-it scoring of stress, intonation, th and vowel quality, which the phonology Scoring fields and D8 rule out; `elision-and-assimilation` had no criterion. | applied (every pronunciation proof is now the receptive item or isolated-word minimal-pair Say-it that the phonology Scoring field allows, each ending "Under D8: practice only; productive scoring waits for phone-level (GOP) scoring"; elision has an explicit criterion) |
| B3 | notes | Teach and prove fields using unbuilt item types | major | Reorder, dictation, sorting, spot-the-error, ranking, pitch display and map items are not engine types, so those proofs cannot be built. | applied (notes header gives a fallback for each unbuilt type, and the proof counts on the fallback; key entries rewritten inline; engine needs listed and added as map judgement call 13; see log 11) |
| B4 | map, notes, phonology | §4 pronunciation priorities; B1 note; `word-stress` | major | LFC misstated: word stress is non-core, rhotic r core and flap dispreferred; aspiration, pre-fortis clipping and NURSE are core but not named. | applied (verified today [V, secondary]; map §4 rewritten with the core and non-core lists, aspiration, pre-fortis clipping and NURSE named; NURSE added to `vowel-length-and-quality`; merged with A1, A2; log 1) |
| B5 | map | p-segmental-inventory / A2 pronunciation | major | No concept for aspiration of word-initial /p t k/, an LFC core feature and a known es, pt-BR, fr difficulty. | applied (new `aspirated-voiceless-stops`, A2, prerequisite `word-stress`, can-dos cando.a2.phonology, cando.a2.listening; coverage row, §5 notes, notes entry, phonology entry; pronunciation 25 → 26; phonology gate 26) |
| B6 | map | Grammar A2: noun modifiers | major | Noun + noun modification first appears at C1, though A1–A2 vocabulary is full of compounds and the of-chain and plural-modifier errors appear from A1. | applied (new `noun-modifiers-and-compounds`, A2, prerequisites `possessive-s`, `plural-s-and-irregular-plurals`; in g-modification-basic; notes entry with es, pt-BR, fr, zh-Hans, hi pitfalls) |
| B7 | map | Grammar A2: two-object verbs | major | No concept for the double-object and to/for dative before B2; the *explain me* error is only a pitfall elsewhere. | applied (new `two-object-verbs`, A2, prerequisite `subject-object-pronouns`; in g-object-reference; notes entry with clitic transfer, *gěi* and *ko* pitfalls; `reporting-verbs` now lists it as a prerequisite) |
| B8 | map, notes | Five concepts recognition only in the notes but not in the map | major | STANDARD §2.1 requires "recognition only" in the map description; the counted-for-level-up figures count them. | applied (`strong-language-awareness`, `literary-and-journalistic-register`, `world-englishes-awareness`, `social-meaning-of-variation` marked "recognition only" in table and block; `us-uk-spelling-and-vocabulary` given a productive proof instead; counted-for-level-up C1 29 → 26, C2 15 → 14; judgement call 12; see log 9) |
| B9 | map, notes | `cando.a1.online`; g-future-near `late:` row | major | A1 past and plan chunks are named nowhere and never proved. | applied (chunks named as single forms in `simple-online-posts` Form with their own proof; placement note and `late:` row point to them; re-levelling `going-to-future` to A1 kept as the owner's alternative, judgement call 11; see log 7) |
| B10 | map, notes | §5 Hindi notes vs header variety policy | major | Indian English grader policy contradicts itself (error vs "in American English") between §5, the header and the notes. | owner (safe part applied: a proposed per-feature list in judgement call 2, error before C1 for statement order in direct questions, inversion in indirect questions, *discuss about*, pluralised uncountables; "in American English" for continuous with state verbs, invariant tags, *according to me*, present perfect with past adverbials; §5 hi bullets and notes for `wh-questions`, `indirect-questions`, `question-tags`, `countable-uncountable-some-any` point to it; see log 6) |
| B11 | frequency | Build steps 13–14; Targets; Lessons and feed | major | Strong words (ranks 285, 299) sit in the A1 band and are neither excluded from targets nor from the known-word estimate. | applied (step 14: `strong`, `foreign` and proper-noun lemmas do not count toward targets and never count as known; `strong` unknown below C1 and `colloquial` unknown below B1 in clip ranking and pre-teaching) |
| B12 | notes | `present-simple` Teach and prove | minor | The proof tests simple vs continuous before the continuous and the contrast concept. | applied (base vs *-s* form and time-word-cued fill-blank; contrast left to A2) |
| B13 | map | `capitals-and-punctuation` (A2) vs A1 proofs | minor | A1 proofs grade capitals taught at A2. | applied (re-levelled to A1, id unchanged, prerequisites A1, can-do cando.a1.writing; bullets, tables, counts and notes order updated; see log 8) |
| B14 | notes | `would-like-and-could` vs `polite-requests`; `indirectness-and-softening` vs `distancing-and-tentative-forms` | minor | One production satisfies two concepts; B1 Form contains the C1 distancing forms. | applied (distinct proofs: wants, offers and permission vs frame chosen by relationship; past and continuous distancing moved out of the B1 Form, owned by the C1 concept) |
| B15 | map | §5 pt-BR; §7 NGSL URL; §3 frequency table | minor | Stale content: *exquisito*, the .org URL, the unverified licence table. | applied (merged with A3, A6; log 2) |
| B16 | notes, phonology, map | `countable-uncountable-some-any`, `numbers-time`, `rhotic-r-and-flap-t` | minor | Missing hi pluralised uncountables, zh-Hans *wàn* counting, pt-BR final-l vocalisation; zh l/n and l/r not in any map description. | applied (all added, tagged [I]; map description of `rhotic-r-and-flap-t` now includes l kept distinct from r and n) |
| B17 | notes | Clause-length formulas in C1–C2 phrasing and register entries | minor | Unsourced clause-length strings against the ground rules. | applied (replaced by labels and two- or three-word frames; merged with A8; log 3) |
| B18 | map | Coverage `shared:question-intonation` n/a | minor | The reason is partly false: declarative and echo questions are marked by a rise alone. | applied (n/a reason reworded as suggested; A1 placement note, judgement call 5 and the `be-questions-negatives` notes updated) |
| B19 | map, notes | `wh-questions` (*whose*), `reported-statements` prerequisites, one/ones | minor | *whose* at A1 before `possessive-pronouns`; `past-perfect` missing from `reported-statements`; one/ones only at C1. | applied (*whose* moved out of the A1 Form; `past-perfect` added as a prerequisite in table and block; one/ones as a chunk in `demonstratives-this-that` Form) |
| B20 | map, notes | for vs during vs while | minor | No concept or note covers the contrast; es, pt-BR, fr use one word. | applied (single forms in `in-on-at-time` and `past-continuous` notes with pitfalls; named in the g-time-relations coverage row, which now lists `in-on-at-time` and `past-continuous`) |
| B21 | frequency | Lessons and feed table | minor | B1 and B2 rows reach into the next band against the stated rule; no interim order before the lemma build. | applied (one-band exception stated, capped at 30 words per concept; rows narrowed to own band first; interim order given) |
| B22 | notes | `articles-specific-generic`, `article-nuance-advanced` | minor | Open-ended paragraph proofs with no threshold. | applied (bounded cloze or short typed answer, 4–6 decisions, 5 of 6 correct; paragraph is practice) |
| B23 | map | Coverage `g-relative-basic` `late:` | minor | B1 placement of defining relatives rests on recalled EGP; subject relatives are commonly A2, and B1 is the heaviest grammar band. | applied (made the first EGP check of judgement call 3, with the re-level and the `late:` row removal stated as the consequence; no re-level today, as the EGP could not be read; log 5) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Lingua Franca Core in the scoring priorities (A1, A2, B4) | Word stress is non-core and rhotic r core; fix the three files and give word stress as an Okiri judgement | Same, and add aspiration, pre-fortis clipping and NURSE to the core list | Both applied together; map §4 rewritten with the full core and non-core lists; word stress kept at A1 and scored receptively by judgement | The two reviewers agree; the resolver verified the lists today in a secondary source quoting Jenkins 2002 pp. 96–98. B's additions follow from the same source | resolved |
| 2 | Stale map content (A3, A6 vs B15) | Remove *exquisito*; fix NGSL URL and licence cells | Same, and replace the §3 table by a pointer | Pointer to `frequency/en.md` (B's option), with the verified result summarised [V-doc] | Agreement; the pointer avoids two licence tables drifting apart | resolved |
| 3 | Clause-length strings (A8 vs B17) | Replace the two invented clauses; cut the utterances to frames (*can everyone live with*, *leave it there*, *came out wrong*) or label them | Replace with labels; keep only bare two- or three-word lexical chunks | Clauses replaced by labels; utterances replaced by labels, keeping only two- or three-word chunks (*came out wrong*, *live with*, *lose sight of*, *coming back to*, *what if*) | The ground rules allow single forms and short lexical chunks, not utterances; both reviewers accept this boundary | resolved |
| 4 | Vowel priority: quality vs length (A21, B4) | Reconcile: LFC length, GA quality, teach both, quality first | Name NURSE and pre-fortis clipping as LFC core | Both: the concept teaches quality first for GA, with length and pre-fortis clipping as the intelligibility cue; NURSE added to the target | Compatible findings; S1 [V] supports quality for GA, the LFC summary [V, secondary] supports length and NURSE | resolved |
| 5 | EGP-dependent placements (A7, B23) | Reflexives and subject relatives may be A2; add both to judgement call 3 | Make defining relatives the first EGP check; re-level if A2 | Judgement call 3 now starts with `defining-relative-clauses`, lists reflexives with the `late:` consequence, and adds the three new A2 concepts; no re-level today | The online EGP could not be read today, so a re-level would rest on [I] against [I]; the check is the owner's (call 3) | owner |
| 6 | Indian English feedback per feature (B10) | — | One list per feature (error or "in American English") | Proposed list written into judgement call 2; map §5 and notes point to it | Where the line falls between learner error and variety feature is a policy decision the map already reserved for the owner | owner |
| 7 | A1 past and plan chunks vs re-levelling `going-to-future` (B9) | — | Either name and prove the chunks, or re-level `going-to-future` to A1 | Chunks named and proved in `simple-online-posts`; re-level offered as the alternative in judgement call 11 | Naming chunks keeps the A1 band and the EGP check of call 3 consistent; the re-level depends on that check | owner |
| 8 | `capitals-and-punctuation`: re-level vs drop A1 grading (B13) | — | Either re-level to A1 or remove capital grading from A1 proofs | Re-levelled to A1 | `cando.a1.writing` (forms, names) needs capitals; the prerequisites are A1, so the move is validator-safe | resolved |
| 9 | Recognition-only concepts (B8) | — | Mark "recognition only" or give a productive proof, per concept | Four marked recognition only; `us-uk-spelling-and-vocabulary` given a productive GA-spelling proof | The map description of the US/UK concept already says GA is produced; the other four are awareness concepts whose descriptions are receptive. Their counting waits on FE-21 (judgement call 12) | resolved |
| 10 | NGSL rule: counts of moved headwords (B1) | — | Rewrite the rule and list in Checks how many of the 33 move | Rule rewritten; Checks says all 33 are expected to move into the A1 band [I], exact counts at the lemma build | The lemmatiser has not been run, so lemma ranks do not exist; a count today would be invented | resolved |
| 11 | Unbuilt item types (B3) | — | Per-entry fallbacks, or an engine-needs line | One fallback table in the notes header that applies to every entry, plus inline rewrites of the key proofs; engine needs in map judgement call 13 | One rule keeps the 247 entries consistent and is what a lesson writer reads first; the engine work is an owner scheduling decision | resolved |
| 12 | Evidence tags in B2–C2 Pitfalls (A16) | Add [I] per field or per Sources entry | — | [I] appended to the 60 untagged B2–C2 Pitfalls fields, and a header rule | The suggested fix; per-claim tagging inside each field would add no information, as all are Swan & Smith or the writers' knowledge | resolved |
| 13 | GA dark l (A15, evidence pass E1, E2) | Notes and phonology made consistent: GA l dark "in most positions, onsets included" [I: Wells 1982] | — | Corrected in both files to "generally dark, but to varying degrees: before stressed vowels … neutral or only slightly velarized" [V, secondary] | The English phonology page, citing Wells 1982 p. 490, says so; "onsets included" overstated it | resolved |
| 14 | LFC core stress item (A1, B4, evidence pass E4, E5) | The core prosodic item is "nuclear (contrastive) stress" | Same | Wording narrowed to "contrastive stress", the term in the summary of Jenkins's list that was read; "nuclear" kept only as [I] | The review resolution tagged "nuclear" [V] but the page says "Contrastive stress is present"; the finding itself (word stress non-core) stands | resolved |

No finding was rejected. No row is open.

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 under the evidence brief: the sources the four English files cite were
fetched and read, and only claims a passage supported were re-tagged. The JIPA PDFs were saved by
the fetch tool and read as text; the Wikipedia pages were read as raw wikitext; data files were
re-downloaded and re-computed. `[V ...]` tags added carry the source name, host and date.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | licence "MIT License for code. CC-by-sa-4.0 for content."; 2018 data from OpenSubtitles2018; `en_50k.txt` named | 0 (already [V]; confirmed) | 0 |
| 2 | FrequencyWords `en_full.txt` and repo HEAD | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/en/en_full.txt | fetched 2026-12-09 | HEAD 525f9b56…, 19,977,552 bytes, 1,656,996 lines, sha256 7fea67ab…, 734,777,659 tokens: all reproduced | 0 (already [V computed]; confirmed) | 0 |
| 3 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | title, §2(a)(1) grant, §3(b) ShareAlike, no NonCommercial or NoDerivatives element | 0 (already [V]; confirmed) | 0 |
| 4 | NGSL main page | https://www.newgeneralservicelist.com/new-general-service-list | fetched 2026-12-09 | 2,809 words, NGSL 1.2, CC BY-SA 4.0 wording, "released in April of 2023", "daily life for second language learners", "for research purposes", "only official site" | 0 (already [V]; confirmed) | 0 |
| 5 | NGSL word lists | https://www.newgeneralservicelist.com/word-lists | fetched 2026-12-09 | "All lists are released under Creative Commons and may be used commercially"; NGSL-S 721 words; NGSL-GR to 5,000 | 0 (already [V]; confirmed) | 0 |
| 6 | NGSL FAQ | https://www.newgeneralservicelist.com/faqs-4 | fetched 2026-12-09 | no commercial-use sentence on this page (only "least restrictive Creative Commons License"); the file's commercial-use evidence is the word-lists page, not this one | 0 | 0 |
| 7 | NGSL data files | https://www.newgeneralservicelist.com/s/NGSL_12_alphabetized_description.txt (also `NGSL_1.2_stats.csv`, `NGSL_12_lemmatized_for_research.csv`) | fetched 2026-12-09 | "273 million words", 2,809 words and ~92%; stats file 2,809 rows, sha256 2098bab8…; research table says "not for pedagogical purposes" | 0 (already [V]; confirmed) | 0 |
| 8 | BNC user licence | https://www.natcorp.ox.ac.uk/docs/licence.html | fetched 2026-12-09 | clauses 2(f), 2(g) quoted in the frequency file | 0 (already [V]; confirmed) | 0 |
| 9 | SUBTLEX-US page | https://www.ugent.be/pp/experimentele-psychologie/en/research/documents/subtlexus | fetched 2026-12-09 | no licence text; 51 million words; 74,286 words; CD | 0 (already [V]; confirmed) | 0 |
| 10 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | CC BY-SA 4.0 data, Apache code, SUBTLEX permission "for any purpose", "unlikely to be updated again", CSV answer "No" | 0 (already [V]; confirmed) | 0 |
| 11 | wordfrequency.info home | https://www.wordfrequency.info/ | fetched 2026-12-09 | "Purchase data", 60,000 lemmas, top 5,000 | 0 (already [V]; confirmed) | 0 |
| 12 | LemmInflect LICENSE | https://raw.githubusercontent.com/bjascob/LemmInflect/master/LICENSE | fetched 2026-12-09 | MIT | 0 (already [V]; confirmed) | 0 |
| 13 | spaCy `en_core_web_sm` card | https://huggingface.co/spacy/en_core_web_sm/raw/main/README.md | fetched 2026-12-09 | version 3.7.1, licence MIT | 0 (already [V]; confirmed) | 0 |
| 14 | simplemma README and PyPI | https://raw.githubusercontent.com/adbar/simplemma/main/README.md | fetched 2026-12-09 | English 0.97 on UD EN-LinES, LemmInflect named, MIT; PyPI 2.0.0 | 0 (already [V]; confirmed) | 0 |
| 15 | UD English-EWT LICENSE | https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/master/LICENSE.txt | fetched 2026-12-09 | CC BY-SA 4.0 text | 0 (already [V]; confirmed) | 0 |
| 16 | Hillenbrand 2003, JIPA 33(1) (S1) | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/5A8CECE6958DD48F85113A210E6554F4/S0025100303001221a.pdf/american-english-southern-michigan.pdf | fetched 2026-12-09 (PDF text extracted) | consonant keywords, "applies as well" for Ladefoged, /ɑ/ vs /ɔ/ contrast, Northern Cities /æ/ raised and /ɛ/ lowered, table 1 duration ratios, broad and narrow transcriptions | 0 (all existing [V S1] tags confirmed) | 0 |
| 17 | Roach 2004, JIPA 34(2) (S2) | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D4AFF0A7118E7081ACF7C7586FF87590/S0025100304001768a.pdf/british-english-received-pronunciation.pdf | fetched 2026-12-09 (PDF text extracted) | consonant chart and keywords, fortis/lenis, aspiration, glottal stop, clear/dark l, syllabic consonants, vowel table, schwa, free and fixed stress, stress-timed rhythm | 0 (all existing [V S2] tags confirmed) | 0 |
| 18 | Wikipedia, "English phonology" (S3) | https://en.wikipedia.org/w/index.php?title=English_phonology&action=raw | fetched 2026-12-09 | 24 consonants, flap, glottalisation, aspiration, GA /l/, TRAP before nasals, LOT/PALM sets, yod-dropping, clusters, syllabic consonants, Canadian raising | 5 | 2 |
| 19 | Wikipedia, "Lingua Franca Core" | https://en.wikipedia.org/w/index.php?title=Lingua_Franca_Core&action=raw | fetched 2026-12-09 | core and non-core lists (Jenkins 2002 pp. 96–98) against 17 LFC statements in the map, notes and phonology | 10 | 3 |
| 20 | Wikipedia, "Academic Word List" | https://en.wikipedia.org/w/index.php?title=Academic_Word_List&action=raw | fetched 2026-12-09 | 570 families, ten sublists, Victoria University of Wellington (notes `academic-lexicon`) | 0 (already [V]; confirmed) | 0 |
| 21 | Wikipedia, "English Profile" | https://en.wikipedia.org/wiki/English_Profile | fetched 2026-12-09 | EGP built on the Cambridge Learner Corpus; gives no counts | 0 (no count claim can rest on it) | 0 |
| 22 | Capel 2012, English Profile Journal 3, e1 | https://www.cambridge.org/core/product/identifier/S2041536212000013/type/journal_article | fetched 2026-12-09 | "around 4,700 headwords … up to B2", "6,970 headwords … A1 to C2", "around 15,000 senses and phrases" | 2 (map §3, frequency EVP row) | 0 |
| 23 | English Grammar Profile and English Vocabulary Profile | https://www.englishprofile.org/ (also /english-grammar-profile, /english-grammar-profile/egp-online, /wordlists/evp, /wordlists, /about-english-profile) | unreachable: the home page is a JavaScript app with no readable text and every content path returned HTTP 404 | every EGP and EVP placement in the map and notes | 0 | 0 |
| 24 | SUBTLEX-UK | http://crr.ugent.be/programs-data/subtitle-frequencies/subtlex-uk | unreachable: HTTP 404 | licence of SUBTLEX-UK | 0 | 0 |
| 25 | COCA terms | https://www.wordfrequency.info/terms.asp and https://www.english-corpora.org/coca/ | unreachable: HTTP 404 and HTTP 403 | COCA terms of use | 0 | 0 |
| 26 | O'Keeffe and Mark 2017, EGP methodology | https://doi.org/10.1075/ijcl.22.4.01oke | unreachable: HTTP 404 | the "about 1,200 can-do statements" figure in the map header | 0 | 0 |

Rows 1–22 are the 22 sources fetched, rows 23–26 the 4 unreachable (counts in the gate block).
The 17 upgrades are: Capel totals (map §3 and the frequency EVP row; counted as 2), five
claims from "English phonology" (GA dark l in the rhotic-r entry, TRAP before nasals, LOT/PALM in GA,
yod-dropping, flap across word boundaries) and ten Lingua Franca Core statements (th substitution
in phonology and notes; consonant clusters in phonology Target and Sources and in notes Use and
Sources; vowel-length use and Sources; final-voicing Sources; contrastive stress in notes). The JIPA
illustrations (S1, S2) needed no change: every [V S1] and [V S2] tag was re-read against the PDF and
held. Claims that still rest on Wells (1982), Cruttenden (2014), Roach (2009), Celce-Murcia et al.
(2010), Swan and Smith (2001), the EGP, EVP, PEU, CI and H&F stay [I]: none could be read.

**Corrections and downgrades**

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| E1 | phonology | Inventory, /l/ bullet | "GA: /l/ is dark in most positions, onsets included" [I] | GA /l/ is "generally dark, but to varying degrees: before stressed vowels it is neutral or only slightly velarized" [V] | English phonology (Wikipedia), citing Wells 1982 p. 490 |
| E2 | notes | `rhotic-r-and-flap-t` Form | same "onsets included" claim | same correction as E1 (keeps the notes in line with the phonology file, as review A15 required) | English phonology (Wikipedia) |
| E3 | notes | `consonant-clusters-no-added-vowel` Use | "Clusters carry inflections and are a core LFC area" [I] | clusters in general are not core: initial clusters are core, "omission of consonants in clusters is allowed word-medially and finally (but not initially)" and vowel epenthesis is allowed [V]; the inflection claim stays [I] | Lingua Franca Core (Wikipedia), citing Jenkins 2002 pp. 96–98 |
| E4 | phonology, notes, map | `sentence-stress-and-rhythm` Target; notes `word-stress` Use; map §4 | the LFC's core prosodic item called "nuclear" stress under a [V] tag | "contrastive stress", the term in the summary that was read; Jenkins's own "nuclear stress" wording is kept only as [I] in the map and the notes `contrastive-and-emphatic-stress` Use | Lingua Franca Core (Wikipedia): "Contrastive stress is present." |
| E5 | notes | `contrastive-and-emphatic-stress` Use | "The Lingua Franca Core counts nuclear stress placement as essential for intelligibility" [I] | split: "contrastive stress is present" among core features [V]; placement on the nuclear syllable and "essential" stay [I] | Lingua Franca Core (Wikipedia) |

No existing [V] tag was downgraded to [I]: every [V] tag citing a source that was fetched (S1, S2, S3, the licence texts, the NGSL, BNC, SUBTLEX-US, wordfreq, spaCy, LemmInflect, simplemma, UD EWT and AWL pages) was re-read and held, apart from the wording corrections E4.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (18 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-en-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 5 | `notes/en.md:711` | [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins… | hold | Lingua Franca Core raw: 'Pre-fortis clipping is present' |
| 7 | `notes/en.md:1343` | [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins… | hold | raw: 'Contrastive stress is present' |
| 9 | `phonology/en.md:114` | [V Wikipedia "English phonology" (secondary), en.wikipedia.o… | hold | English phonology raw: /æ/ in American speech tenser and more closed 'such as before a nasal consonant' |
| 10 | `phonology/en.md:115` | [V Wikipedia "English phonology" (secondary), en.wikipedia.o… | hold | raw: General American /ɑ/ (LOT and PALM) |
| 15 | `phonology/en.md:504` | [V Wikipedia "Lingua Franca Core" (secondary, citing Jenkins… | hold | as [5] |
