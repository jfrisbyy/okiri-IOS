# Cape Verdean Creole (kea, Kriolu): review and resolution

**Status:** resolved, session 8 (languages B), 9 December 2026. Standard:
`docs/curriculum/notes/README.md` §4 (interim format; `docs/languages/STANDARD.md` now supersedes it
and the migration is separate work).

**Who checked this work.** Both reviewers were **AI** (Claude), each working independently and
without seeing the other's findings. The resolver is also AI. **No native speaker and no Cape
Verdean linguist checked the map, the notes or this review, and none is promised.** What written
sources could not settle is logged below as open, not hidden.

**Files reviewed:** `docs/curriculum/kea.md` (the map, 190 concepts after the author's 11
additions) and `docs/curriculum/notes/kea.md` (190 notes blocks).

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

## 1. Reviewer A: linguistic accuracy

Reviewer A re-read the APiCS AP30 feature values and examples through the CLDF export. Overall
judgement: the map is broadly accurate. No invented Kriolu sentences were found; the clause-level
strings trace to APiCS examples. The problems were omissions and one mis-framed vowel contrast.
Recommended verdict: PASS WITH OPEN ITEMS once A1–A5 are applied.

| # | Severity | Finding |
|---|---|---|
| A1 | major | `questions-kea` has no 'what' (or 'which'): *kusê* 'what' [V AP30 ex 30-29] is missing although São Vicente *uk* is given; *mó(di)* variant missing [V AP30 F19]; *kal* [I]. |
| A2 | major | Polite 2SG *nhu/nha* and 2PL *nhos* have no object clitic and no possessive determiner: objects are tonic *-nho, -nha, -nhos* [V AP30 F17, F59], possessor is postposed *di nho / di nha* [V AP30 F37]. Not stated in `object-clitics-kea`, `possessive-adjectives-kea` or `polite-address-nhu-nha`; content would produce *nhu* + noun for 'your'. |
| A3 | major | Object clitics cannot follow a verb with *-ba, -du, -da*; the tonic pronoun is used [V AP30 F17]. Not stated; past narratives will produce errors the grader cannot see. |
| A4 | major | Plural marking is only partly described: the one marker goes on the first word that can take it (determiner, possessive, pre-noun adjective) [V AP30 F22]; plural possessive *nhas* [V AP30 ex 30-213] missing from `possessive-adjectives-kea`. |
| A5 | major | Vowel inventory mis-framed: closed *a* vs open *á* is a lexical contrast (*sabe/sábi*) [V AP30 F110], not unstressed reduction; plain display hides it; the glyph does not reliably mark quality (vocative *ó* is closed [V AP30 F107]). |
| A6 | minor | `modal-al` and `future-time-reference-kea` omit the conjectural 'surely will' reading of *ál* [I] and the fixed marker order *ál* + *sa* + *ta* [V AP30 F43, ex 30-100]. |
| A7 | minor | *Através* listed as an argument connector; it is a preposition 'through, by means of' [I]. |
| A8 | minor | Stress rule "usually penultimate" is incomplete (consonant- and nasal-final words are final-stressed) [I]; the fr row would mislead. |
| A9 | minor | `complement-ma` and `relative-clauses-ki` at B1 although *ma* and *ki* are top-15 forms and A2 needs "I think that…"; discourse particles start only at C1. Placement reference not stated. |
| A10 | minor | Quoting policy differs between map (quotes APiCS sentences) and notes ("never quoted"); the `negation-ka` implementation description carries two clause fragments with no citation (traced today to ex 30-42 and 30-108, so not invented). |

## 2. Reviewer B: learning design and evidence

Reviewer B re-ran `validate.py`, parsed the notes, recounted FLEURS (42,034 vs 42,042 tokens,
same curve), and re-read the licence pages at the source. Overall judgement: structurally sound
and mostly honest evidence; six majors, no blocker. Recommended verdict: PASS WITH OPEN ITEMS.

| # | Severity | Finding |
|---|---|---|
| B1 | major | The FLEURS Kriolu text is FLORES text, licensed CC BY-SA 4.0 upstream; the notes' "neither carries share-alike" ignores it. If FLEURS counts go into a bundled table, the share-alike question of `vocabulary-frequency-plan.md` §1.2 applies. |
| B2 | major | ODC-By reading incomplete: §4.2(a) requires a publicly conveyed Derivative Database to be conveyed only under ODC-By (with URI, §4.2(b); no extra restrictions, §4.4). "No share-alike term" is not the whole story for a bundled rank table. |
| B3 | major | The 11 added concepts are not wired as prerequisites of the concepts that use them (invitations, group task, checking understanding, hopes, written cohesion, hedging), plus older gaps (introducing-yourself, everyday-transactions, duration). Some rows precede their prerequisites in the list. |
| B4 | major | Several level-counted concepts are blocked "until reviewers confirm" with no source or date; since `certifiedLevel` counts authored concepts only, they silently drop out of certification (greetings and yes/no answers at A1 included). |
| B5 | major | 126 of 190 blocks have no mastery criterion; none maps to `MasteryRule`/feed proving; `object-clitics-kea` ("productive use not required at A1") and `passive-du` ("recognition 85%") contradict the rule; "live call" evidence and Say-it pronunciation evidence prove nothing. |
| B6 | major | The `negation-ka` implementation description (shipped in the app) contains two Kriolu clauses without citation; map and notes quoting policies disagree. |
| B7 | minor | Theme vocabulary sizes fall far short of the rank bands above A1 (A2 ~430 of +1,000; B1 ~290; B2 ~440 of +1,500); no concept owns the remainder. |
| B8 | minor | R4 row claims taboo coverage that the cited blocks do not deliver below C1; `false-friends` covers only meaning shifts. |
| B9 | minor | FineWeb-2 `kea_Latn` has a test split as well as train; counts cover train only; jw.org 505 vs 503 unexplained. |
| B10 | minor | Many B2–C2 phrasing and register blocks are one or two lines with no frame by label and no register boundary. |
| B11 | minor | (a) `common-verbs`, `quantifiers-kea` tag FLEURS as [V-doc] though counted today; quantifiers cite AP30 with no feature/example number. (b) `docs/curriculum/README.md` still has kea at 179 and "kea: none" recognition-only; hand-off needed. |

---

## 3. Resolution table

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

## 4. Disagreement log

The two reviewers did not contradict each other on any point; they overlapped once (A10 and B6,
same `negation-ka` text, both accepted). No finding was rejected. The entries below record every
place where the resolver did not adopt all of a proposal, and where a finding cuts against an
earlier author judgement.

| Topic | Position 1 | Position 2 | Outcome |
|---|---|---|---|
| A5: is closed *a* / open *á* contrastive in stressed syllables in general? | Reviewer A: yes, a lexical contrast "even under stress". | Resolver: F110 proves one lexical pair (*sabe/sábi*) but does not state stress position; the author's notes had framed [ɐ] as unstressed reduction. | **Partly adopted.** Lexical contrast taught; the general stressed-syllable claim stays [I]. **Open:** settled by L12's phonology chapter or L02 entries with more pairs. |
| A5 vs map decision 2: accent display | Reviewer A: plain display hides a real contrast, implying accented display. | Map (author): plain ALUPEC in running text, accents on the card only. | **Open owner decision** (map judgement call 3, notes §5 item 4). The cost of plain display is now written into judgement call 3 and S3; the card takes quality from the lemma table either way. Settled by the owner, ideally after reader-expectation evidence (FLEURS and Lang accent; most columns do not). |
| B5 vs author judgement on `object-clitics-kea` | Reviewer B: the rule requires a productive use for an A1 grammar concept. | Author: "productive use not required at A1" *(judgement)*. | **B adopted.** A typed clitic-attachment gap at A1 is cheap and makes the concept provable; recognition-only is reserved for forms natives do not produce. |
| B5 vs author on `passive-du` | Reviewer B: "recognition 85%" cannot prove a productive grammar concept. | Author: production from B2. | **B adopted** for B1 proof (typed *-du* on retold headlines); free production still developed at B2. |
| B3: reorder rows so prerequisites come first | Reviewer B: optional reordering (A1 `weather-vocab` before `days-months-seasons`; `introducing-yourself` before `greetings-politeness`; A2 `invitations-and-arrangements` before `polite-requests`). | Resolver: the engine walks the prerequisite graph (`ConceptTaxonomy` wires prerequisites into a dependency graph), not row order; reordering would also force the notes, already in map order, to move. | **Not done** (optional). **Open, low:** reorder at the STANDARD.md migration if row order is ever used for display. |
| B1: route (a) or (b) for FLEURS | Reviewer B: either keep FLEURS server-side (a) or ship it under CC BY-SA (b). | Resolver chose (a). | **Adopted (a).** Keeps the bundled file single-licence (ODC-By). Switching to (b) later is an owner decision. |
| B2: Produced Work or Derivative Database? | Reviewer B: arguably a Derivative Database. | Author: treated as either, attribution only. | **Assumed Derivative Database** (stricter, cheap). **Open:** legal classification on the lawyer list. |

---

## 5. Verdict

**PASS WITH OPEN ITEMS.**

Every major finding (A1–A5, B1–B6) has been applied in the map and the notes; `validate.py`
reports 190 concepts, OK; the notes have exactly 190 blocks, one per id, in map order. No concept id
was added, renamed, removed or re-levelled in the resolution.

Open items:
1. **[I] forms in blocked concepts (major, content-blocking).** The forms of the 11 added concepts
   and of `greetings-politeness`, `polite-requests`, `concessive-clauses-kea`, *kal*, *kantu*,
   *bus/sis* and the future reading of *ál* must be checked against L12, AP30 or the Peace Corps
   Kriolu course (notes §5 item 1) before content is authored. Until then these concepts are out
   of level certification, leaving `cando.a1.interaction` and parts of A2–B2 thin.
2. **Legal (major for shipping the table):** Common Crawl's advice to take counsel before
   commercial use; Derivative Database classification under ODC-By; the FLEURS (CC BY) vs FLORES
   (CC BY-SA) conflict. Until settled: bundled table from FineWeb-2 only, under ODC-By; FLEURS
   server-side.
3. **Accent display** (owner decision, map judgement call 3), now with the *a/á* cost stated.
4. **Vowel and stress claims** still [I] (stress default; further *a/á* pairs): notes §5 item 9.
5. **Spelling-folding table** reviewed by AI only; biggest risk to the frequency list.
6. **No Kriolu speaker** for the map's "verify with reviewers" items (greetings, *nhu/nha* in town
   and diaspora, politeness to elders, force of strong language, Badiu/Sampadjudu framing). AI
   reviewers can only check written sources; none is promised.
7. **`docs/curriculum/README.md` hand-off** (counts, recognition-only list, FE-21 exemption).
8. **FineWeb-2 test split** to be included in the build script's counts.
