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

No finding was rejected. No row is open.
