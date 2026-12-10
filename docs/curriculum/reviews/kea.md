```gate
language: kea
reviewer_a: workflow reviewA:kea 2026-12-09 (AI, linguistic accuracy)
reviewer_b: workflow reviewB:kea 2026-12-09 (AI, pedagogy and completeness)
resolver: workflow resolver:kea 2026-12-09 (AI); migration to STANDARD.md 2026-12-09
independent: yes
findings_a: 10
findings_b: 11
applied: 21
rejected: 0
owner: 11
open: 0
reviewer_c: workflow reviewerC:kea 2026-12-09 (AI, post-migration check: linguistic accuracy and evidence honesty)
findings_c: 12
applied_c: 11
owner_c: 1
evidence_pass: 2026-12-09
evidence_sources_fetched: 16
evidence_sources_unreachable: 1
evidence_tags_upgraded: 10
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Cape Verdean Creole (kea, Kriolu): reviews and disagreement log

**Status:** resolved, session 8 (languages B), 9 December 2026; migrated the same day from the
interim format (`docs/curriculum/notes/README.md` §4) to `docs/languages/STANDARD.md` §2.6. Every
original finding is kept, with its severity and wording; the tables now carry the file, concept and
outcome columns the standard asks for, and the interim open items are owner rows.

**Who checked this work.** Both reviewers were **AI** (Claude), each working independently, in
separate runs, without seeing the other's findings; reviewer A had the linguistic-accuracy lens,
reviewer B the pedagogy-and-completeness lens. The resolver is also AI. **No native speaker and no
Cape Verdean linguist checked the map, the notes or this review, and none is promised.**

**Files reviewed:** `docs/curriculum/kea.md` (the map, 190 concepts) and the interim
`docs/curriculum/notes/kea.md` (190 blocks plus §1 completeness, §3 pronunciation, §4 frequency).
At the migration those notes were split into `notes/kea.md`, `phonology/kea.md` and
`frequency/kea.md`; what changed that the reviewers did not see is listed under "Post-review
changes (migration)".

**Blockers.** Neither reviewer raised a blocker; the interim verdict was PASS WITH OPEN ITEMS, so
no concept is marked pending.

**What the resolver checked itself today** (rather than taking a reviewer's word):
- APiCS CLDF `values.csv` and `examples.csv`
  (https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/), read today [V]. They
  confirm AP30 F17 (no clitic for polite 2SG or 2PL; no clitic after *-ba/-du/-da*), F19
  (*mó(di)*, *ki ténpu* variants, focalising *ki*), F22 (plural on the first word), F37 (*di nho /
  di nha* postposed), F43 (order MOD + PROG + IPFV), F59 (tonic *-nho, -nha, -nhos*), F95 (*ma,
  kuma, kumâ*), F107 (vocative *ó* closed), F110 (*sabe* closed *a* / *sábi* open *a*), F123; and
  examples 30-29 (*kusê* 'what'), 30-42, 30-100, 30-108, 30-121, 30-213 (*nhas* glossed my-PL).
- FLORES README, licences section ("FLORES-200: CC-BY-SA 4.0"), and `flores200/README.md` listing
  `kea_Latn`; the FLEURS card lines naming FLoRes as its text source [V].
- ODC-By 1.0 §4.2 text [V].
- FineWeb-2 `kea_Latn` tree: `train/` and `test/`; the test parquet (72,820 bytes) opened: 30
  documents, 8 jw.org, about 24,900 word tokens [V computed].
- `ios/Okiri/Services/MasteryRule.swift` and `FeedProving.swift` headers, and
  `AppStore.authoredConceptsByBand` (used by `certifiedLevel`) [V-doc code].
- `validate.py` after every map edit: 190 concepts, OK [V computed].

---

## Reviewer A (linguistic accuracy)

Reviewer A re-read the APiCS AP30 feature values and examples through the CLDF export. Overall
judgement: the map is broadly accurate. No invented Kriolu sentences were found; the clause-level
strings trace to APiCS examples. The problems were omissions and one mis-framed vowel contrast.
Recommended verdict: PASS WITH OPEN ITEMS once A1–A5 are applied.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `questions-kea` | major | `questions-kea` has no 'what' (or 'which'): *kusê* 'what' [V AP30 ex 30-29] is missing although São Vicente *uk* is given; *mó(di)* variant missing [V AP30 F19]; *kal* [I]. | applied |
| A2 | map, notes | `object-clitics-kea`, `possessive-adjectives-kea`, `polite-address-nhu-nha` | major | Polite 2SG *nhu/nha* and 2PL *nhos* have no object clitic and no possessive determiner: objects are tonic *-nho, -nha, -nhos* [V AP30 F17, F59], possessor is postposed *di nho / di nha* [V AP30 F37]. Not stated in `object-clitics-kea`, `possessive-adjectives-kea` or `polite-address-nhu-nha`; content would produce *nhu* + noun for 'your'. | applied |
| A3 | map, notes | `object-clitics-kea` | major | Object clitics cannot follow a verb with *-ba, -du, -da*; the tonic pronoun is used [V AP30 F17]. Not stated; past narratives will produce errors the grader cannot see. | applied |
| A4 | map, notes | `plural-marking-kea`, `possessive-adjectives-kea` | major | Plural marking is only partly described: the one marker goes on the first word that can take it (determiner, possessive, pre-noun adjective) [V AP30 F22]; plural possessive *nhas* [V AP30 ex 30-213] missing from `possessive-adjectives-kea`. | applied |
| A5 | map, notes (now phonology) | `vowels-kea`, `stress-kea`; pronunciation inventory | major | Vowel inventory mis-framed: closed *a* vs open *á* is a lexical contrast (*sabe/sábi*) [V AP30 F110], not unstressed reduction; plain display hides it; the glyph does not reliably mark quality (vocative *ó* is closed [V AP30 F107]). | applied in part; the general stressed-syllable claim and the display question went to owner (see log O2, O3) |
| A6 | map, notes | `modal-al`, `future-time-reference-kea`, `tam-combinations-kea` | minor | `modal-al` and `future-time-reference-kea` omit the conjectural 'surely will' reading of *ál* [I] and the fixed marker order *ál* + *sa* + *ta* [V AP30 F43, ex 30-100]. | applied |
| A7 | map, notes | `argument-connectors` | minor | *Através* listed as an argument connector; it is a preposition 'through, by means of' [I]. | applied |
| A8 | map, notes (now phonology) | `stress-kea`; prosody | minor | Stress rule "usually penultimate" is incomplete (consonant- and nasal-final words are final-stressed) [I]; the fr row would mislead. | applied (the rule stays [I]; see log O2) |
| A9 | map | `complement-ma`, `relative-clauses-ki`; A2 placement | minor | `complement-ma` and `relative-clauses-ki` at B1 although *ma* and *ki* are top-15 forms and A2 needs "I think that…"; discourse particles start only at C1. Placement reference not stated. | applied |
| A10 | map, notes | quoting policy; `negation-ka` | minor | Quoting policy differs between map (quotes APiCS sentences) and notes ("never quoted"); the `negation-ka` implementation description carries two clause fragments with no citation (traced today to ex 30-42 and 30-108, so not invented). | applied |

## Reviewer B (pedagogy and completeness)

Reviewer B re-ran `validate.py`, parsed the notes, recounted FLEURS (42,034 vs 42,042 tokens,
same curve), and re-read the licence pages at the source. Overall judgement: structurally sound
and mostly honest evidence; six majors, no blocker. Recommended verdict: PASS WITH OPEN ITEMS.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes §4 (now frequency) | licence of the FLEURS text | major | The FLEURS Kriolu text is FLORES text, licensed CC BY-SA 4.0 upstream; the notes' "neither carries share-alike" ignores it. If FLEURS counts go into a bundled table, the share-alike question of `vocabulary-frequency-plan.md` §1.2 applies. | applied (route (a)); superseded at the migration, owner (see log O9) |
| B2 | notes §4 (now frequency) | ODC-By reading | major | ODC-By reading incomplete: §4.2(a) requires a publicly conveyed Derivative Database to be conveyed only under ODC-By (with URI, §4.2(b); no extra restrictions, §4.4). "No share-alike term" is not the whole story for a bundled rank table. | applied; legal classification owner (see log O6) |
| B3 | map | prerequisites of the 11 added concepts and others | major | The 11 added concepts are not wired as prerequisites of the concepts that use them (invitations, group task, checking understanding, hopes, written cohesion, hedging), plus older gaps (introducing-yourself, everyday-transactions, duration). Some rows precede their prerequisites in the list. | applied; optional row reordering owner (see log O4) |
| B4 | notes §5 (now reviews and map) | blocked concepts; certification | major | Several level-counted concepts are blocked "until reviewers confirm" with no source or date; since `certifiedLevel` counts authored concepts only, they silently drop out of certification (greetings and yes/no answers at A1 included). | applied; the verification task is owner (see log O1) |
| B5 | notes §2 | mastery evidence in all 190 entries | major | 126 of 190 blocks have no mastery criterion; none maps to `MasteryRule`/feed proving; `object-clitics-kea` ("productive use not required at A1") and `passive-du` ("recognition 85%") contradict the rule; "live call" evidence and Say-it pronunciation evidence prove nothing. | applied |
| B6 | map | `negation-ka` implementation description | major | The `negation-ka` implementation description (shipped in the app) contains two Kriolu clauses without citation; map and notes quoting policies disagree. | applied |
| B7 | notes §4 (now frequency) | rank bands vs theme sizes | minor | Theme vocabulary sizes fall far short of the rank bands above A1 (A2 ~430 of +1,000; B1 ~290; B2 ~440 of +1,500); no concept owns the remainder. | applied |
| B8 | notes §1 (now map coverage), map, notes | `false-friends`, `informal-messages`; taboo | minor | R4 row claims taboo coverage that the cited blocks do not deliver below C1; `false-friends` covers only meaning shifts. | applied |
| B9 | notes §4 (now frequency) | FineWeb-2 test split | minor | FineWeb-2 `kea_Latn` has a test split as well as train; counts cover train only; jw.org 505 vs 503 unexplained. | applied; build-script inclusion owner (see log O11) |
| B10 | notes §2 | B2–C2 phrasing and register entries | minor | Many B2–C2 phrasing and register blocks are one or two lines with no frame by label and no register boundary. | applied |
| B11 | notes; `docs/curriculum/README.md` | `common-verbs`, `quantifiers-kea`; README hand-off | minor | (a) `common-verbs`, `quantifiers-kea` tag FLEURS as [V-doc] though counted today; quantifiers cite AP30 with no feature/example number. (b) `docs/curriculum/README.md` still has kea at 179 and "kea: none" recognition-only; hand-off needed. | applied (a); owner (b), README hand-off (see log O10) |

## Resolution (what changed for each finding)

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map row and implementation description of `questions-kea` add *kusê* 'what', *kal* 'which', *mó*; Forms cite ex 30-29 and F19 [V], *kantu, kal* [I; verify]. Notes block: seven chunked question words, *o que* → *kusê* contrast. | Verified today: ex 30-29 glossed 'what'; F19 lists *mó(di)*. 'What' is a first-day need. |
| A2 | accepted | `object-clitics-kea`, `possessive-adjectives-kea`, `polite-address-nhu-nha` re-described (map row, implementation list, notes); typical error added to those blocks and to `polite-requests`; A1 placement paragraph explains why the forms are taught at A1. | F17, F37, F59 verified today, wording as quoted by A. |
| A3 | accepted | `object-clitics-kea` description: no clitic after *-ba, -du, -da* (tonic pronoun instead), also not as second object; error added to `object-clitics-kea`, `anterior-ba`, `tam-combinations-kea` notes; cross-reference only, prerequisites unchanged. | F17 comment verified today. |
| A4 | accepted | `plural-marking-kea`: marker on the first word that can take it (*kes*, *nhas*, pre-noun adjective) [V F22, ex 30-213]; `possessive-adjectives-kea` adds *nhas* [V] and *bus, sis* [I; verify]; `family-vocab` teaching note; §1 G2 row. | F22 and ex 30-213 (gloss my-PL=child) verified today. |
| A5 | partly | `vowels-kea` re-described (open vs closed *a* separates words, *sabe/sábi*; glyph not a safe guide to quality); `stress-kea`, §3 inventory, ASR scoring and card lines, judgement call 3, §1 S3 row, minimal-pair families rewritten; card reads quality from the lemma table. **Not adopted:** the claim that the contrast holds "even under stress" in general. | F110, F107, F123 verified today. F110 shows a lexical pair but says nothing about stress position, so the general claim stays [I] (open item 9 in notes §5). |
| A6 | accepted | Marker order *ál* + *sa* + *ta* + verb (+ *-ba*) added to `tam-combinations-kea` and `modal-al` [V F43, ex 30-100]; conjectural future *ál* added to `modal-al` and `future-time-reference-kea` as [I; verify], on the L12 list. | F43 and ex 30-100 verified today; the future reading is unverified and stays content-blocked. |
| A7 | accepted | *através* dropped from `argument-connectors` (map Forms and notes); *entantu* kept; other connectors as [I; verify] labels. | A frequency count shows occurrence, not function; *através* is a preposition [I, uncontested]. |
| A8 | accepted | Two-way stress default (vowel-final: next-to-last; consonant- or nasal-final: last) in `stress-kea` (map and notes) and §3, tagged [I; verify with L12 and the ALUPEC text]; fr row reworded. | Sound [I] claim; the old wording was incomplete. Kept [I] because neither reviewer nor resolver read L12. |
| A9 | accepted | Ids and levels kept. A2 placement paragraph adds recognition chunks ("opinion verb + *ma*" in `group-task-language` and `invitations-and-arrangements`; subject relatives with *ki* in A2 reading), and says *nton*/*ó* are chunks from A1/B1 with `discourse-particles-kea` covering the full system; notes blocks updated; *kumâ* added to `complement-ma` [V F95]; map header states the placement reference (no Kriolu inventory; general CEFR progression and QuaREPE/Camões, [I]). | Frequency evidence supports early exposure; re-levelling ids content may already use is unnecessary. |
| A10 | accepted (with B6) | Policy recorded in the map header and the notes header: quoted APiCS examples only in the Forms column of the map's level tables, always numbered; implementation list and notes use labels and example numbers only. `negation-ka` implementation description now "ka + verb … ka + ta, ka + sa ta … ê ka"; Forms cite ex 30-42, 30-108, 30-121. | Both reviewers found the same text; the shipped field must carry labels only. |
| B1 | accepted | Notes §4: FLORES CC BY-SA 4.0 row added to the licence table with URLs; route (a) chosen: **FLEURS counts server-side only** (case A), no FLEURS-derived number in the bundled table; decision paragraph, ranking paragraph and verdict corrected; conflict added to the §5 legal item; map Sources line notes the FLORES upstream licence. | Verified today: FLEURS card names FLoRes as its source; FLORES licences FLORES-200 CC BY-SA 4.0 and lists `kea_Latn`. |
| B2 | accepted | Notes §4: §4.2 quoted; "No share-alike term" replaced; Okiri **assumes the bundled table is a Derivative Database**: it ships under ODC-By 1.0 with the URI and notice in the file and in Credits, glosses in a separate file; classification question added to the §5 lawyer item. | §4.2 text verified today. Assuming the stricter reading costs nothing (ODC-By is permissive). |
| B3 | accepted | Prerequisites added exactly as proposed (map table and implementation list, cross-checked equal for all 190 ids): `invitations-and-arrangements` + `future-time-reference-kea`, `hortative-nu-kea`; `group-task-language` + `hortative-nu-kea`; `checking-understanding` + `yes-no-answers-and-tags-kea`; `hopes-plans-ambitions` + `future-time-reference-kea`; `written-cohesion` + `reference-and-ellipsis-kea`; `hedging-and-nuance` + `necessity-and-possibility-kea`, `complement-ma`; `introducing-yourself` + `copula-sta`, `prepositions-kea`; `everyday-transactions` + `greetings-politeness`, `polite-address-nhu-nha`; `duration-and-ago-kea` + `ten-have-and-there-is`. `validate.py` OK. The optional row reordering was not done (see disagreement log). | Recomputed: every added edge respects the level rule; no cycles. |
| B4 | accepted | Notes §5 item 1 is now a dated verification task with a table: each blocked concept, the forms, and the written source (L12 open access; AP30 CLDF examples; L02; Peace Corps Kriolu course, PD in the US per `african-creole.md` §8, licence abroad to confirm); owner = an AI reviewer pass, before A1/A2 content is authored. States the certification drop-out (`certifiedLevel` reads `authoredConceptsByBand`) and names the thin can-dos. Each blocked block's mastery line says "Blocked". | Code read today confirms certification counts authored concepts only. |
| B5 | accepted | Every one of the 190 blocks now ends with a **Mastery evidence** line in `MasteryRule` terms (recognition + recall on 2 days; productive use for grammar; recognition-only flag; which feed item serves it); §2 intro explains that free-form "Mastery: 80%" figures are item targets. `object-clitics-kea` gets an A1 typed clitic-attachment item; `passive-du` a typed *-du* headline item; "live call" evidence replaced by Talk/Text scenes (`checking-understanding`, `self-repair-and-restructuring`); pronunciation blocks state D8 and practice-only (Say it proves nothing). | Verified against the Swift headers today. No re-level or split needed once a productive item exists. |
| B6 | accepted (with A10) | See A10. | Same text. |
| B7 | accepted | Notes §4: residual band lemmas are allocated as **rank-band packs** to one broad vocabulary concept per level (A1 `everyday-vocab` with `common-verbs`/`common-adjectives`; A2 `daily-routine-vocab`; B1 `work-and-study-vocab`; B2 `news-and-media-vocab`; C1 `academic-lexicon`; C2 `rare-and-literary-lexicon`), checked against the bands when the list is built *(judgement)*. | The reviewer offered either route; packs keep theme concepts teachable and give FE-18 an owner for every band lemma. |
| B8 | accepted | `false-friends` (map and notes) now includes taboo look-alikes (recognition, force ratings from written sources); `informal-messages` adds glossed recognition of rude words met in chat (A2); R4 row rewritten to say taboo awareness starts at A2/B1, full treatment C1. | The old R4 row over-claimed. |
| B9 | accepted | Notes header and §4: train and test files listed; test split opened (30 docs, 8 jw.org, ~24,900 tokens) and stated as not in the counts, with the build script to include it; 505 vs 503 jw.org logged as unexplained (two documents; curve unaffected). | Tree listing and parquet verified today. |
| B10 | accepted | 29 B2–C2 phrasing and register blocks gain a frame by label (concept ids where forms are unverified) and a register boundary (elders, Portuguese-leaning formal, online). All blocks stay within 2–8 bullet lines. | README §3 asks for situation, frame and boundary. |
| B11 | accepted | (a) `common-verbs` and `quantifiers-kea` re-tagged [V computed, FLEURS counts today]; quantifiers cite AP30 ex 30-48, 30-106 (no single feature covers them). (b) Hand-off recorded below and in notes §5 item 3. | Tags must say what was opened today. |

**Totals:** 21 findings: 20 accepted, 1 partly (A5), 0 rejected.

**Hand-off to the owner of `docs/curriculum/README.md`** (outside this task's file scope): update
the kea row to 51 / 37 / 37 / 27 / 22 / 16 = 190; list kea's recognition-only concepts
(`portuguese-style-spelling`, `sao-vicente-sounds`, `sao-vicente-variety`, `song-lyric-lexicon`,
`batuku-and-finason-register`, `literary-and-older-grammar-kea`) in place of "kea: none"; record the
FE-21 exemption for `literary-and-older-grammar-kea`, the map's only recognition-only grammar
concept.

---

## Disagreement log

Every point where the reviewers disagreed with each other or with an earlier author judgement, every partly adopted finding, and every item the interim review left open. No finding was rejected outright. The interim log's "open" items are owner rows here, each also a judgement call in the map (`docs/curriculum/kea.md`, calls 3 and 14–22).

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| O1 | Blocked [I] forms (former open item 1; B4) | Several forms in A1–B2 rows are [I] (A6 for future *ál*; A1 for *kal*) | B4: blocked concepts silently drop out of certification; needs a dated task | A dated verification task (an AI reviewer pass against L12, AP30 examples, the Peace Corps Kriolu course) before A1/A2 content; concepts marked Blocked in their notes | Written sources can settle the forms; no Kriolu speaker is available; the certification gap must be seen by the owner (map judgement call 17) | owner |
| O2 | A5: is closed *a* / open *á* contrastive in stressed syllables in general? Stress default (former open item 4; A8) | Yes, a lexical contrast "even under stress"; the stress rule is incomplete (A8) | Not raised | Lexical contrast taught (*sabe/sábi*); the general stressed-syllable claim stays [I]; two-way stress default added as [I] | AP30 F110 proves one pair and says nothing of stress position; L12 and L02 were not read (map judgement call 14) | owner |
| O3 | A5 vs map decision 2: accent display (former open item 3) | Plain display hides a real contrast, implying accented display | Not raised | Plain ALUPEC in running text, accents on the card; the cost is written into judgement call 3; the card reads quality from the lemma table either way | A display policy is an owner decision, ideally after reader-expectation evidence (map judgement call 3) | owner |
| O4 | B3: reorder rows so prerequisites come first | Not raised | Optional reordering (A1 `weather-vocab` before `days-months-seasons`; `introducing-yourself` before `greetings-politeness`; A2 `invitations-and-arrangements` before `polite-requests`) | Not done at the resolution, and not done at the migration | The engine walks the prerequisite graph, not row order; reordering would only matter for display (map judgement call 15) | owner |
| O5 | B5 vs author: `object-clitics-kea` productive use at A1 | Not raised | The rule requires a productive use for an A1 grammar concept | B adopted: a typed clitic-attachment gap at A1 | Cheap and makes the concept provable; recognition-only is reserved for forms natives do not produce | resolved |
| O6 | B2: Produced Work or Derivative Database? Legal items (former open item 2) | Not raised | Arguably a Derivative Database under ODC-By §4.2 | Interim: assumed Derivative Database (stricter, cheap). Since the migration no FineWeb-2 number is shipped, so the question matters only if one ever is; FLEURS vs FLORES wording and Common Crawl counsel stay on the lawyer list | Legal classification needs counsel, not an AI review (map judgement call 16) | owner |
| O7 | Spelling-folding table (former open item 5) | Not raised | Not raised | Kept; reviewed by AI only | The single biggest risk to the frequency list; only native review or a native-rated test set can settle it (map judgement call 18) | owner |
| O8 | No Kriolu speaker for "verify with reviewers" items (former open item 6) | Flags forms it cannot check in written sources | Flags unprovable items | Items stay marked verify; AI reviewers check written sources only | None is promised; the owner decides whether one is ever sought (map judgement call 19) | owner |
| O9 | B1: route (a) or (b) for FLEURS; the primary frequency source | Not raised | Either keep FLEURS server-side (a) or ship it under CC BY-SA (b) | Resolution chose (a) with FineWeb-2 (ODC-By) as primary. **Changed at the migration to (b):** FLORES/FLEURS text as primary under CC BY-SA 4.0, FineWeb-2 as internal cross-check | STANDARD §2.4 does not list ODC-By 1.0 among allowed primary licences; CC BY-SA 4.0 is allowed (licence texts read 2026-12-09). The owner may add ODC-By and restore the interim choice (map judgement call 22) | owner |
| O10 | `docs/curriculum/README.md` hand-off (former open item 7; B11(b)) | Not raised | README still says 179 and "kea: none" recognition-only | Hand-off recorded; outside this session's file scope | Another owner edits that file (map judgement call 20) | owner |
| O11 | FineWeb-2 test split in counts (former open item 8; B9) | Not raised | Counts cover train only | Test split opened and recorded; the build script includes it (frequency plan, Build) | Not yet built; confirm when the list is built (map judgement call 21) | owner |
| O12 | B5 vs author: `passive-du` proof | Not raised | "Recognition 85%" cannot prove a productive grammar concept | B adopted for B1 proof (typed *-du* on retold headlines); free production at B2 | Makes the concept provable under `MasteryRule` | resolved |
| O13 | A10 and B6: the same `negation-ka` text | Two clause fragments in the shipped description, quoting policy inconsistent | The shipped description carries uncited clauses | Both accepted: description reduced to frame labels; policy recorded in map and notes headers | The two reviewers agreed; recorded here because they overlapped | resolved |

## Post-review changes (migration)

Changes made on 9 December 2026 when the files were moved to `docs/languages/STANDARD.md`. The two
reviewers did not see them; a later review pass should.

1. **Frequency primary switched** (substantive; log O9, map judgement call 22). FineWeb-2 `kea_Latn`
   (ODC-By 1.0) can no longer be the primary because ODC-By is not in STANDARD §2.4's allowed set.
   The primary is now the FLORES-200 `kea_Latn` text counted through the FLEURS `kea_cv`
   transcripts, under CC BY-SA 4.0 (licence texts re-read 2026-12-09 with curl: the FLORES README,
   `flores200/README.md` and the CC BY-SA 4.0 legal code [V]); the bundled table becomes
   share-alike (case B), glosses stay separate, and FineWeb-2 is a server-side cross-check. This
   reverses the resolution of B1 (route (a)). Band edges `[500, 1000, 2000, 3000, 4500, 6500,
   9000]` were proposed and version pins recorded (FLEURS and FineWeb-2 dataset commits from the
   Hugging Face API).
2. **Completeness checklist** added to the map (coverage block, STANDARD §3.4). The domain
   assignments are the migration's judgement, built from the interim §1 table; `late:` is used for
   `g-relative-basic` (relatives at B1, recognition chunks at A2) and `g-literary-forms` (C2
   recognition-only concept); `g-case-system` is `n/a`. Every domain had a concept, so **no
   concept was added**; ids, levels and prerequisites are unchanged and `validate.py` reports 190
   concepts, OK.
3. **Notes converted to the five STANDARD fields.** Interim labels were mapped (Form, Scope,
   Contrast, Size, Entry data, Frame → Form; Meaning and use, Situation, Register boundary → Use;
   Typical errors, Notes → Pitfalls; Teach and test, Scoring, Pairs, Mastery evidence, Blocked →
   Teach and prove), keeping the sub-labels. Fills the reviewers did not see: **Use** taken from the
   map row in 62 entries (vocabulary and pronunciation blocks had none); **Pitfalls** from the map's
   contrast notes per native language in 7 entries and added to 17 more, from the interim
   hard-contrast table in 7 pronunciation entries, and a general note tagged [I] in 119 entries
   (no concept-specific pitfall had been recorded); **Form** from the map row in 16 phrasing and
   register entries; a frequency-band line in every vocabulary entry; **Sources** in all 190
   entries (the map row's source column plus the tags the entry carries). The map's [M] tag is
   written [V computed]; section cross-references point to the new files.
4. **Phonology file** (`phonology/kea.md`) assembled from the interim §3 and the pronunciation
   blocks: IPA vowel and consonant tables (symbols are the author's rendering [I]; features cited),
   a concept entry for each of the 17 pronunciation concepts, and speech-technology notes. New
   lines not in the interim files, all tagged [I]: some common errors per native language (for
   example question-word or inversion habits for `question-intonation`), and the "known risks for
   content" paragraph (Portuguese-leaning words and numbers in ASR).
5. **Review file** restructured to the STANDARD tables; open items became owner rows O1–O11 (with
   O5, O12, O13 resolved), and the map's judgement calls 14–22 were added for them.

## Post-migration check (reviewer C)

An independent third AI checker (Claude; lens: linguistic accuracy and evidence honesty), run on 9
December 2026 in a separate session with no shared context, checked **only** the material listed
under "Post-review changes (migration)". No native speaker took part. Re-read at the source in this
session [V]: the APiCS CLDF `values.csv`, `examples.csv`, `parameters.csv`, `codes.csv`
(AP30 F1–F7, F9, F12–F17, F19, F22, F25–F29, F33–F37, F40, F43, F51, F54, F59, F65, F77, F86–F96,
F100–F130; AP32 F100–F130; examples 30-11, 30-13, 30-29, 30-30, 30-36, 30-40, 30-42, 30-46, 30-48,
30-100, 30-106, 30-108, 30-109, 30-113, 30-118, 30-121, 30-142, 30-143, 30-158, 30-162, 30-186,
30-192, 30-208, 30-213, 30-225); the FLORES README licence section and `flores200/README.md`
(`kea_Latn` listed); the CC BY-SA 4.0 legal code (§2(a)(1), §3(b)); the FLEURS card
(`license: cc-by-4.0`, FLoRes dev + devtest); the Hugging Face API for google/fleurs (commit
`70bb2e84…`, lastModified 2026-05-15; the three `kea_cv` blob ids and sizes match the gate).
Recounted the FLEURS primary [V computed]: 1,931 unique sentence ids, 42,034 tokens, 8,004 forms
with this checker's tokeniser (the file's 42,042 / 8,006 differ by the tokeniser only); the head
(*di, ta, na, y, pa, un, ki, é, ku, es, más, ka, el, ô, ma, ten, bu, pode*; *ser* 192, *foi* 166,
*tinha* 76) matches.

**What was checked.** (1) No concept was added at the migration (190 ids, levels and
prerequisites unchanged), so there was no new concept to check; the 69 coverage rows were read
against the cited features. (2) Migration-written **Form/Use/Pitfalls** text in 38 notes entries
(priority grammar): `no-inflection-kea`, `bare-verb-reading-kea`, `imperfective-ta`,
`progressive-sa-ta`, `copula-e`, `copula-sta`, `negation-ka`, `no-definite-article`,
`plural-marking-kea`, `possessive-adjectives-kea`, `possessor-di`, `polite-address-nhu-nha`,
`anterior-ba`, `past-copula-forms`, `complement-ma`, `everyday-connectors`,
`cause-and-consequence`, `expressing-opinion`, `polite-requests`, `group-task-language`,
`titles-and-kin-address`, `idioms`, `portuguese-continuum`, `kriolu-and-portuguese`,
`diaspora-code-switching`, `false-friends`, `everyday-vocab`, `numbers-time`, `body-vocab`,
`colors-vocab`, `weather-vocab`, `common-adjectives`, `jobs-vocab`, `vowels-kea`,
`nasal-vowels-kea`, `tx-dj-x-j-sounds`, `syllabic-n-and-prenasals`, `alupec-spelling`; plus the
four generic [I] pitfall texts (frame, word field, register, pronunciation). Every Kriolu form in
them is a single form or traces to a numbered APiCS example; **no invented sentence was found**.
The native-language claims were sound except row C5. (3) The phonology inventory, concept notes
and minimal pairs. (4) The frequency gate, licence and commercial-use claim.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | phonology | Inventory, vowel table | major | [ɐ] (closed *a*) was placed in the close-mid row; AP30 F123 says it has "the same degree of aperture as the open e and the open o", i.e. open-mid. | applied (moved to the open-mid row, F123 quoted) |
| C2 | phonology, map | `vowels-kea`, `stress-kea`; Inventory; Prosody | major | *sabe* / *sábi* is given as a minimal pair, but the words also differ in the final vowel (*-e/-i*): a near pair. It was also listed as the stress-kea minimal pair, which it is not (it is a vowel-quality pair). The gloss 'nice' is not F110's ('beautiful; joy, luck'). | applied (both Minimal pairs fields now "none verified" with labels; near pair stated; F110 gloss quoted); owner: find a true *a/á* minimal pair (map judgement call 23, with call 14) |
| C3 | phonology | Inventory, consonants; `syllabic-n-and-prenasals` | minor | "*N* is a syllable of its own before the verb [V-doc AP30 ex 30-36]": the example shows *N=ta=bai* but says nothing of syllabicity; the tag over-claims. | applied (form [V ex 30-36]; syllabicity [I]) |
| C4 | phonology | Inventory, consonants | minor | [z] listed without AP30 F126's comment that it is "mostly found in recent loanwords". | applied (bullet added [V F126]) |
| C5 | phonology, notes | `vowels-kea` common errors; Hard-for lists in `vowels-kea`, `tx-dj-x-j-sounds` | minor | "hi: open vs closed *o*" as a difficulty is doubtful: standard Hindi has ओ/औ and ए/ऐ. "en: no open/closed *e/o*" is also inaccurate (English has /ɛ/ and, in many accents, /ɔ/; the trap is diphthongising closed *e, o*). | applied (hi: transfer expected [I]; en: diphthongisation) |
| C6 | notes | `tx-dj-x-j-sounds`, `alupec-spelling`, one pronunciation entry (pt-BR Hard-for line) | minor | "Portuguese spelling habits (*c, ç, qu, h, lh*)" contradicts the ALUPEC rows that list *lh* as an ALUPEC letter. | applied (clarified: *lh* where Santiago has *dj*, as in *fidju* [V ex 30-213]; *lh* is itself ALUPEC) |
| C7 | map | coverage `g-relative-extended` | minor | "Resumptive pronouns because prepositions cannot be stranded [V AP30 F93]": the no-stranding comment is in F94 (instrument relatives); F93 has optional resumption in object relatives. | applied (F94 and F93 cited for what each says) |
| C8 | map | coverage `g-core-irregular-verbs` | minor | ten/tene called suppletion with F77; F77 describes permanent vs momentary possession, not tense suppletion (F54 covers the copula, including *sérba*). | applied (reworded) |
| C9 | frequency | Status, "Change at the migration" | minor | Claimed STANDARD §2.4 allows CC-BY-3.0 and CC-BY-SA-3.0; the STANDARD list does not name them (the acceptance suite accepts them). | applied (reworded) |
| C10 | frequency | gate, licence | minor (no defect) | Primary did change (FineWeb-2 ODC-By → FLORES/FLEURS CC BY-SA 4.0). Licence URL re-fetched with curl: "FLORES-200: CC-BY-SA 4.0"; `kea_Latn` listed; CC BY-SA 4.0 has no NC/ND element, so `commercial_use: yes` and `share_alike: yes` are accurate; version pin matches the API. No change needed. | applied (verified; no edit) |
| C11 | map | coverage, other rows | minor (no defect) | Read against F3, F9, F22, F28, F29, F33, F40, F59, F87, F89, F103, F120 and ex 30-186 (*ka bu* prohibitive): consistent. `g-modification-basic` "mostly after the noun" is an interpretation of F3 (both orders, Romance-like rules), kept. | applied (verified; no edit) |
| C12 | notes | generic [I] pitfall texts; map-row Use fills | minor (no defect) | Accurate and honestly tagged (the optional feminine *-a* matches F40; Use fills are verbatim map rows the reviewers saw). The pronunciation Hard-for lists are copied whole into each entry, so some lines are off-topic for the concept (pedagogy, not accuracy). | applied (verified; no edit) |

No owner row asked for this check (the post-review section said "a later review pass should"), so
none is removed; that request is now done. One new owner item: C2 (map judgement call 23).

## Verdict

**PASS WITH OPEN ITEMS** (interim verdict, kept). Gate status after the migration and reviewer C's check: no open row; eleven owner rows (ten in the log, plus C2).

Every major finding (A1–A5, B1–B6) has been applied in the map and the notes; `validate.py`
reports 190 concepts, OK; the notes have exactly 190 blocks, one per id, in map order. No concept id
was added, renamed, removed or re-levelled in the resolution.

Former open items (now owner rows; see the log):
1. **[I] forms in blocked concepts (major, content-blocking).** The forms of the 11 added concepts
   and of `greetings-politeness`, `polite-requests`, `concessive-clauses-kea`, *kal*, *kantu*,
   *bus/sis* and the future reading of *ál* must be checked against L12, AP30 or the Peace Corps
   Kriolu course (log O1) before content is authored. Until then these concepts are out
   of level certification, leaving `cando.a1.interaction` and parts of A2–B2 thin.
2. **Legal (major for shipping the table):** Common Crawl's advice to take counsel before
   commercial use; Derivative Database classification under ODC-By; the FLEURS (CC BY) vs FLORES
   (CC BY-SA) conflict. Interim position was a FineWeb-2 table under ODC-By with FLEURS server-side; since the
   migration the bundled table is the FLORES/FLEURS one under CC BY-SA 4.0 (log O6, O9).
3. **Accent display** (owner decision, map judgement call 3), now with the *a/á* cost stated.
4. **Vowel and stress claims** still [I] (stress default; further *a/á* pairs): log O2.
5. **Spelling-folding table** reviewed by AI only; biggest risk to the frequency list.
6. **No Kriolu speaker** for the map's "verify with reviewers" items (greetings, *nhu/nha* in town
   and diaspora, politeness to elders, force of strong language, Badiu/Sampadjudu framing). AI
   reviewers can only check written sources; none is promised.
7. **`docs/curriculum/README.md` hand-off** (counts, recognition-only list, FE-21 exemption).
8. **FineWeb-2 test split** to be included in the build script's counts.

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (AI, one agent, sources read before any tag was changed). Reading
method: web pages through WebFetch; the APiCS CLDF files, the FLORES, FLEURS, FineWeb-2, wordfreq and
MMS texts downloaded and searched with a script (feature values joined to `codes.csv` and
`parameters.csv`; examples searched by form).

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | APiCS Online, structure dataset 30 (Santiago), page and segment chart | https://apics-online.info/contributions/30 | fetched 2026-12-09 | consonant and vowel inventory, affricates, palatal plosives, orthography statement | 2 | 1 |
| 2 | APiCS Online, structure dataset 32 (São Vicente), page and segment chart | https://apics-online.info/contributions/32 | fetched 2026-12-09 | consonant chart (affricates), orthography statement | 0 (supports the correction) | 0 |
| 3 | APiCS CLDF `values.csv`, `codes.csv`, `parameters.csv`, `languages.csv` | https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/values.csv | fetched 2026-12-09 | AP30/AP32 F3, F12, F17, F19, F22, F35, F37, F40, F43, F48, F59, F65, F67, F95, F103, F110, F119-F130, F139, F140, F145, F146; existing [V] tags agree | 0 | 1 (F139, F140, F145, F146) |
| 4 | APiCS CLDF `examples.csv` | https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/examples.csv | fetched 2026-12-09 | ex 30-16, 30-20, 30-29, 30-36, 30-40, 30-48, 30-98, 30-100, 30-109, 30-142, 30-143, 30-161, 30-163, 30-190, 30-200, 30-205, 30-213, 30-218, 30-223, 30-258, 30-259, 32-216 | 4 (*óra ki*, *debe*, *dexa*, *mai*) | 0 |
| 5 | APiCS CLDF `LICENSE` | https://raw.githubusercontent.com/cldf-datasets/apics/master/LICENSE | fetched 2026-12-09 (opens "Attribution 4.0 International") | licence of the companion source | 0 | 0 |
| 6 | Wikipedia, Cape Verdean Creole | https://en.wikipedia.org/wiki/Cape_Verdean_Creole | fetched 2026-12-09 (first 100,000 of about 133,000 characters read; the inventory table and the ALUPEC section are in that part) | Decree-Law 67/98 and 8/2009, not mandatory, letters tx x j k, eight oral vowels | 3 | 0 |
| 7 | FLORES README (licences) | https://raw.githubusercontent.com/facebookresearch/flores/main/README.md | fetched 2026-12-09 ("FLORES-200: CC-BY-SA 4.0") | primary licence | 0 (already [V]; agrees) | 0 |
| 8 | FLORES-200 language list | https://raw.githubusercontent.com/facebookresearch/flores/main/flores200/README.md | fetched 2026-12-09 ("Kabuverdianu, kea_Latn") | `kea_Latn` is in FLORES-200 | 0 (already [V]) | 0 |
| 9 | FLEURS dataset card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | fetched 2026-12-09 (`license: cc-by-4.0`; "2009 n-way parallel sentences from the FLoRes dev and devtest") | card licence and text source | 0 (already [V]) | 0 |
| 10 | FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | fetched 2026-12-09 (`license: odc-by`; "also subject to CommonCrawl's Terms of Use"; `kea_Latn` config with train and test) | licence, config | 0 (already [V]) | 0 |
| 11 | ODC-By 1.0 | https://opendatacommons.org/licenses/by/1-0/ | fetched 2026-12-09 | §2.4, §4.2, §4.3 as quoted in `frequency/kea.md` | 0 (already [V]) | 0 |
| 12 | Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | fetched 2026-12-09 (§3 advises legal counsel "before making any use, including commercial use") | quotation | 0 (already [V]) | 0 |
| 13 | Afrobarometer article on officialising Kriolu | https://www.afrobarometer.org/articles/a-oficializacao-do-crioulo-continua-a-nao-ser-um-tema-consensual-entre-os-cabo-verdianos/ | fetched 2026-12-09 (Portuguese official, Constitution art. 9; 2024 survey: 56 % for official status, 41 % widely spoken but not official) | "making Kriolu official is debated" | 0 (already [V]; agrees) | 0 |
| 14 | Leipzig Corpora Collection API | https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora | fetched 2026-12-09 (104 corpora, none `kea`) | no `kea` corpus | 0 (already [V]) | 0 |
| 15 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 (supported-language table has no `kea`) | no `kea` in wordfreq | 1 | 0 |
| 16 | MMS-1b-all `kea` vocabulary | https://huggingface.co/facebook/mms-1b-all/resolve/main/vocabs/kea.txt | fetched 2026-12-09 (contains é á í ô ó ê ú) | accent letters in the ASR vocabulary | 0 (already [V]; agrees) | 0 |
| 17 | FrequencyWords (OpenSubtitles) | https://github.com/hermitdave/FrequencyWords | unreachable: HTTP 403 from the agent proxy for the repository tree and API | whether `kea` is listed | 0 | 0 |

The ALUPEC decree text itself (Decree-Law 67/98, 8/2009) is cited by no URL in the five files and was
not located; the decree claims are now verified against Wikipedia only (secondary). The CC BY-SA 4.0
legal code was not re-fetched in this pass; its existing [V] tag stands from the earlier reading.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `phonology/kea.md` | Inventory, consonant table; Sound and spelling letter table; `tx-dj-x-j-sounds` target and common-errors lines | Santiago has the affricates [tʃ dʒ] (written *tx, dj*) | Santiago: palatal plosives [c ɟ] in APiCS's analysis (AP30 F139 and F140 "does not exist", F145 and F146 "exists as a major allophone", ex 30-258 *txuba*, 30-259 *djondjo*; AP30 chart lists c, ɟ and no affricate); São Vicente: [tʃ] major, [dʒ] minor allophone (AP32 F139, F140). Wikipedia's letter value (*tx* = [tʃ]) is kept as the letter value. Added [ŋ], [j], [w] and the trill note from the AP30 chart | https://apics-online.info/contributions/30 ; https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/values.csv ; https://apics-online.info/contributions/32 |
| 2 | `notes/kea.md` | `tx-dj-x-j-sounds`, `portuguese-style-spelling`-adjacent pt-BR hard-for lines (three entries) | "*tx, dj* are the affricates" | "*tx, dj* are palatal plosives [c ɟ] in AP30's analysis of Santiago and affricates only in São Vicente" | same as row 1 |

No existing [V] tag was downgraded: every [V] tag whose source was fetched in this pass agreed with
the text read. No correction contradicts a reviewer finding or a resolved log row (neither reviewer
treated the affricate status), so the Disagreement log is unchanged.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (30 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-kea-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 1 | `kea.md:324` | [V-att APiCS AP30 ex 30-200, https://raw.githubusercontent.c… | hold | APiCS examples.csv: 30-200 'óra ki óla ta kába'; 30-101 kántu; 30-107 inkuántu |
| 6 | `notes/kea.md:348` | [V APiCS AP30 F139, F140, F145, F146, AP32 F139, F140, apics… | hold | values.csv: AP30 F139/F140 'does not exist', F145/F146 exist; AP32 F139 exists, F140 minor allophone |
| 17 | `phonology/kea.md:37` | [V Wikipedia "Cape Verdean Creole", en.wikipedia.org, read 2… | hold | contributions/30 chart lists ə; Cape Verdean Creole raw: eight oral vowels |
| 28 | `phonology/kea.md:314` | [V, read 2026-12-09]… | hold | page reachable |
| 29 | `frequency/kea.md:62` | [V wordfreq README "Sources and supported languages", https:… | hold | wordfreq README: no kea |
