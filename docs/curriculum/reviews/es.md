# Spanish (es): reviews and disagreement log

```gate
language: es
reviewer_a: reviewA:es workflow agent 2026-12-09
reviewer_b: reviewB:es workflow agent 2026-12-09
independent: yes
findings_a: 24
findings_b: 26
applied: 50
rejected: 0
open: 0
```

This file records two independent AI reviews of the four Spanish curriculum files
(`docs/curriculum/es.md`, `notes/es.md`, `phonology/es.md`, `frequency/es.md`) under
`docs/languages/STANDARD.md` §2.6, and the resolution pass (resolver workflow agent, 2026-12-09).
Reviewer A read for linguistic accuracy and Reviewer B for pedagogy and completeness. Neither saw
the other's findings. The process is AI only: no native speaker has checked any file.

**What the resolver checked today (2026-12-09):**
- **PCIC Gramática inventories** [V]: A1–A2 and B1–B2 at
  https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/02_gramatica_inventario_a1-a2.htm
  and `…_b1-b2.htm`, with the level columns parsed. Confirmed:
  - A1: the regular present plus ser, estar, haber and ir; cardinals including *quince mil*; ordinals to 10.º.
  - A2: the vowel and consonant irregularities of the present, with saber and dar; the imperfect, preterite and perfect; the gerund and estar + gerund; personal a; si + present indicative (15.3.6); the Hispanoamérica note on estar + gerund with a punctual value.
  - B1: the future (9.1.4), the conditional (9.1.5), the pluperfect (9.1.8) and the present subjunctive (9.2.1).
  - B2: the imperfect (9.2.2) and perfect (9.2.3) subjunctive, with the Hispanoamérica note preferring -ra and reserving -se for formal registers; "Leísmo de persona".
- **JIPA 2003 "Castilian Spanish" PDF** [V], via https://doi.org/10.1017/S0025100303001373. The vowel paragraph says only that experimental studies do not confirm Navarro Tomás's open variants. The rhotic paragraph ends "In other contexts, the tap is usual." The /ʎ/ sentence ends "in all the large cities in the Iberian Peninsula", and the article says the voiced palatals "do not exist as fricatives".
- **Avelino 2018 "Mexico City Spanish" and Coloma 2018 "Argentine Spanish"** [V]: Crossref metadata, then the full text through Cambridge Core.
- **`ios/Okiri/Models/TargetLanguageConfig.swift`** [V-doc]: it has a `bandEdges` property.

**Outcome counts:**
- 50 findings: 24 from A and 26 from B.
- 50 applied, 0 rejected.
- 4 overlap pairs were applied once each: A9/B20, A10/B5, A17/B9 and A4/B25.
- Two decisions are left to the owner (log rows 1 and 3). They are also map Judgement calls 12 and 11.
- The map still has 243 concepts; no id was renamed or removed. `si-clauses-real` was re-levelled from B1 to A2. `python3 docs/curriculum/validate.py docs/curriculum/es.md` passes.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | phonology | Inventory, "Which description"; gate `inventory_source` | major | The file calls JIPA 2003 "the only JIPA illustration for Spanish", which is false: there are also Mexico City (Avelino 2018) and Argentine (Coloma 2018). Castilian is therefore not the forced inventory source. | applied: "only" deleted. Avelino 2018 was read and is now the `inventory_source` for the taught variety, with JIPA 2003 as co-source for Peninsular recognition and Coloma 2018 for Rioplatense. The Murcian and Andalusian illustrations are noted as reported by A but not checked [I]. |
| A2 | map | A1 Placement; `stem-changing-verbs`, `irregular-yo-forms` Source | major | The PCIC places the present irregularities at A2, not A1. | applied: the Placement paragraph is rewritten with PCIC A2 [V] and the A1 placement marked *(judgement)*. Both Source cells and both notes Sources are fixed. The placement is for the owner to confirm (log row 1). |
| A3 | map | `futuro-simple` (A2), A2 Placement | major | The PCIC puts the future at B1 (9.1.4), not at A2. | applied: kept at A2 and retagged *(judgement)*, PCIC B1 [V]. The Placement paragraph, Judgement call 1 and the notes Sources are updated. Not moved to B1 (log row 1). |
| A4 | map | Header "Reference descriptions used"; PCIC [I] rows | major | The PCIC inventories can be read; several [I] placements are checkable and some are wrong. | applied: the header "Verified" paragraph is rewritten. 17 rows are retagged [V]. The departures are marked *(judgement)* with the PCIC level: `stem-changing-verbs`, `irregular-yo-forms`, `estar-gerund-progressive`, `futuro-simple` and `leismo-recognition`. `si-clauses-real` was re-levelled to A2 to match the PCIC (with B16). Non-Gramática rows stay [I] (Judgement call 1). |
| A5 | phonology | `five-vowels` Target | major | The tag "[V JIPA 2003 p. 256]" covers "true mid /e o/, open central /a/", which the article does not say. | applied: retagged [I] (Hualde 2005), plus "JIPA 2003 rejects the open/closed variants [V]". The resolver confirmed the claim against the PDF. |
| A6 | phonology | `tapped-and-trilled-r` Target | major | JIPA does not say that either rhotic is possible before a consonant or a pause. | applied: "the tap elsewhere" stays [V] (JIPA, and Avelino 2018 for word-final and cluster taps), and the variation clause is retagged [I]. |
| A7 | phonology | Consonant table, palatal cell | minor | The table cites JIPA [V] but puts /ʝ/ under fricatives; JIPA classes it as an affricate. | applied: the table keeps /ʝ/ in the fricative row with footnote ¹. Avelino 2018 names it "the palatal fricative /ʝ/" [V], and the footnote also gives JIPA's affricate classification [V] (log row 5). |
| A8 | phonology | Inventory /ʎ/ quotation; Varieties "northern Spain" | minor | The quotation drops "in the Iberian Peninsula", and "northern" is not in JIPA. | applied: the full phrase is quoted, and Latin American yeísmo is now backed by Avelino and Coloma [V]. In the Varieties table "Castile, central Spain [V]; also northern Spain [I]". |
| A9 | notes | `indefinite-articles`, `negation-no`, `reflexive-verbs`, `subjunctive-emotion`, `stressed-possessives`, `accidental-se`, `everyday-vocab`, `adverbs-mente` | major | The notes contain invented Spanish clauses. | applied: every one is replaced by a labelled frame of single forms (same fix as B20). |
| A10 | notes | B2–C2 entries | major | Norm and distribution claims are untagged from B2 on. | applied: every Form, Use and Pitfalls field that had no tag now ends with [I] (443 fields across the file). A header rule says a field-end tag covers the untagged clauses of that field. Claims that the PCIC supports are now [V] (`imperfecto-subjuntivo`, `leismo-recognition`, `estar-gerund-progressive`). Same fix as B5 (log row 7). |
| A11 | notes | `imperfecto-subjuntivo` Use | minor | The note implies that -se is the more frequent form in Spain. | applied: now reads "-ra predominates everywhere; -se relatively more in Spain and formal registers [I]", with the PCIC B2 Hispanoamérica note [V]. |
| A12 | notes | `estar-gerund-progressive` Use | minor | Estar + gerund with *ir* and *venir* is common and accepted in Latin America (PCIC). | applied: the note now says it is accepted in answers and not taught for production at A1, with the PCIC A1–A2 note cited [V]. |
| A13 | notes | `indefinite-articles` Pitfalls | minor | The pitfall contradicts itself: it lists fr speakers among those who add *un*. | applied: "en speakers add *un*; fr transfers the bare noun (positive) [I]". |
| A14 | notes | `tener-expressions`, `hay-existential`, `comparatives-superlatives` Pitfalls | minor | Three pitfalls are garbled. | applied: each is rewritten as one clear contrast. |
| A15 | notes | `false-friends` Form | minor | pt-BR *rato* means rat, not mouse. | applied: "pt-BR rat". |
| A16 | notes | `regional-accents` Form | minor | The velar rr is Puerto Rican, not Caribbean-wide; the feature list is untagged; "ch fronting" is vague. | applied: "velarised rr in Puerto Rico [I]"; each feature is tagged. Rioplatense [ʃ ~ ʒ], Chilean fricative ch and Mexico City final vowel reduction are now [V] (Coloma 2018, Avelino 2018); Lipski 1994 is cited [I]. |
| A17 | map | Vocabulary targets: candidate table, Recommendation; Judgement call 9 | major | The map recommends CORPES XXI and contradicts `frequency/es.md`. | applied: the table and the Recommendation are replaced by a pointer to `frequency/es.md` (FrequencyWords CC BY-SA 4.0 is the primary; ELELex CC BY-NC-SA 4.0 is internal only). Judgement call 9 and the Sources are updated (same fix as B9). |
| A18 | map | Pronunciation notes, laterals | minor | "Survives only in some Andean and Paraguayan speech" contradicts JIPA. | applied: reworded to "…and in parts of non-urban Spain", with JIPA's phrase quoted [V via phonology]. |
| A19 | map | Coverage `g-past-aspect` tag | minor | The row cites the map itself as its evidence (circular [V-doc]). | applied: retagged [V, PCIC Gramática A1–A2 inventory, 9.1.2–9.1.3, read 2026-12-09]. |
| A20 | map | `stem-changing-verbs` description | minor | The description omits that vosotros is also unchanged. | applied in both copies: "with the nosotros (and vosotros) forms unchanged". |
| A21 | frequency | Band edges paragraph | minor | The file does not say that the edges must go into both configs. | applied: added that the edges go into `TargetLanguageConfig` and `CONFIG` and that R2 compares them. The resolver checked the Swift `bandEdges` property [V-doc]. |
| A22 | notes | `stress-and-written-accent`, `demonstratives` | minor | The notes omit that the accented *sólo* and *éste* remain acceptable, so the grader must accept them. | applied to both notes: the accented forms are acceptable (RAE 2023 statement [I]) and the grader accepts both spellings. The frequency merge is unchanged. |
| A23 | map | `leismo-recognition` placement | minor | The PCIC puts "Leísmo de persona" at B2. | applied: the B1 placement is marked *(judgement)* with PCIC B2 [V], in the map row, the B1 Placement paragraph and the notes. |
| A24 | phonology | Rioplatense [ʃ] and other [I] variety claims | minor | Avelino 2018 and Coloma 2018 could verify these claims. | applied: both were read. Rioplatense [ʃ ~ ʒ], the palatal continuum, the Mexico City rhotics and seseo are now [V]. Mexican intonation stays [I] (not checked in the articles). |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | 12 recognition-only concepts | blocker | The notes say "Recognition only", but the map descriptions lack the STANDARD §2.1 marker, so C2 cannot be completed. | applied: "Recognition only." now ends the descriptions of `vosotros-recognition`, `leismo-recognition`, `voseo-recognition`, `variety-awareness`, `ra-form-indicative-recognition`, `regional-colloquial-lexicon`, `wordplay-and-humour`, `strong-language-awareness`, `future-subjunctive-recognition`, `literary-enclisis-and-archaism`, `rare-and-literary-lexicon` and `social-meaning-of-variation`, in the table and in the block. A per-level count is added to the summary table. The FE-21 exemption is for the owner (log row 3, Judgement call 11). |
| B2 | map | `subject-pronouns` | major | The description accidentally ends with "recognition only". | applied: reworded in both copies to "…(vosotros and vos are shown for recognition)". |
| B3 | map | `numbers-time` | major | No concept teaches years or *millón*. | applied: the description (both copies), the notes Form and proof, and the frequency pinned list now cover numbers to a million, invariable *mil*, *millón de* and years. The PCIC A1 cardinals are cited [V]. |
| B4 | map | `numbers-time` / ordinals | major | No concept covers ordinals, although the frequency plan pins them. | applied: ordinals to the tenth, with agreement, *primer*/*tercer* and *1.º* (PCIC A1 [V]), are added to `numbers-time`, and the proving set must include a year or an ordinal. No new id. |
| B5 | notes | B2–C2 inline tags | major | Only 10 of the 91 B2–C2 entries carry inline tags. | applied as A10 (log row 7). |
| B6 | notes | Hindi pitfalls A2–C2 | major | Hindi pitfalls almost disappear after A1. | applied: specific hi transfer points [I] are added to `relatives-formal-cuyo`, `subjunctive-relative-clauses`, `relative-lo-que-el-que`, `si-clauses-hypothetical`, `si-clauses-past-unreal`, `passive-voice`, `causative-hacer-dejar`, `double-object-pronouns`, `information-structure` and `cleft-sentences`. The other 42 B1–C2 grammar entries now say "hi: no specific transfer point recorded [I]". |
| B7 | frequency | Band-to-concept mapping needs POS and domains | major | No source in the build provides part of speech or domain tags. | applied: new §Build 11 takes POS from UD Spanish-AnCora by majority tag, with review of the top 5,000. It also adds a reviewed `ios/tools/frequency/es/domains.tsv` covering at least the top 3,000 lemmas, with the one-owner rule and the `everyday-vocab` / `common-verbs` / `common-adjectives` fallbacks. |
| B8 | frequency | Feed rule for `variety:ES` | major | Peninsular lemmas count as unknown below B1, which contradicts `vosotros-recognition` at A2. | applied: `variety:ES` lemmas are recognition targets from A2 and `variety:AR` from B1. Changed in §Build 8, the Lessons rules and the clip-ranking rule. |
| B9 | map | Vocabulary resources, Judgement call 9 | major | The map's resource section is stale. | applied as A17. |
| B10 | notes | Proofs of thematic vocabulary concepts | major | One word proves a whole field. | applied: 32 vocabulary notes now require N distinct lemmas from the band list (8 at A1–A2, 10 at B1 and above). The same rule is in `frequency/es.md` §Lessons and feed (log row 6). |
| B11 | notes | `word-order-and-subject-position` proof | major | VS is preferred, not required, with unaccusatives, so the proof cannot be graded. | applied: the productive proof is limited to obligatory inversion (a question word with an overt subject, and the postverbal subject of gustar-type verbs). Other orders become recognition items, never scored wrong for SV. |
| B12 | map | `si-clauses-hypothetical` prerequisites | minor | `si-clauses-real` is missing from the prerequisites. | applied (both copies). |
| B13 | map | `aunque-mood` prerequisites | minor | The note teaches an imperfect-subjunctive reading without that prerequisite. | applied: `imperfecto-subjuntivo` added (same level, validator passes). |
| B14 | map | `imperative-tu-usted` prerequisites | minor | Stem changes and attached pronouns are missing from the prerequisites. | applied: `stem-changing-verbs`, `direct-object-pronouns` and `reflexive-verbs` added (all A2 or below). |
| B15 | map | `everyday-connectors` prerequisites | minor | Relative clauses are not needed for y, pero and porque. | applied: the prerequisite is now `present-ar-er-ir`. |
| B16 | map | `si-clauses-real` level | minor | Re-level to A2; the PCIC has si + present at A2. | applied: re-levelled B1 → A2, id unchanged. The PCIC A2 placement (15.3.6) is [V]. Can-dos, bullets, counts, summary table, coverage note and notes order are updated (log row 1). |
| B17 | map | soler; ya no / todavía | minor | Neither item is covered anywhere. | applied: *soler* is added to `verbal-periphrases` (description and notes) and as a chunk in `imperfecto`. *Ya no* and *todavía (no)* are added to `indefinite-and-negative-words` and to the `g-negation-extended` row. |
| B18 | map | zh-Hans clusters; `p-segmental-inventory` row | minor | The cluster difficulty has no concept, and `letter-sound-correspondences` is missing from the coverage row. | applied: `linking-and-synalepha` (description, notes and phonology entry) now covers onset clusters and final consonants. The contrast note is updated, and `letter-sound-correspondences` is added to the coverage row. |
| B19 | notes | `spoken-fillers` proof | minor | Hesitation sounds may not appear in transcripts. | applied: the proof uses word fillers or a typed choose-the-filler item; hesitation sounds are noted as not scoreable [I]. |
| B20 | notes | Invented clauses | minor | Some notes use invented short clauses. | applied as A9. |
| B21 | notes | `hay-existential`, `ser-vs-estar` text errors | minor | One pitfall is garbled and a full stop is missing. | applied. |
| B22 | notes | Vocabulary Form band references | minor | The notes still say "when it exists", and rank ranges are mixed up with band numbers. | applied: every vocabulary Form now gives the band numbers of `frequency/es.md` [V-doc], and the stale clause is removed. |
| B23 | notes | `false-friends` level | minor | The traps appear in A1–A2 but are reviewed only at B1. | applied: the note says the pairs are surfaced in the owning A1–A2 concepts and consolidated at B1. pt-BR *apellido*, *oficina* and *exquisito* and fr *salir* are added to their owning entries [I]. |
| B24 | map | `g-future-anteriority`; hedging vs fine contrasts | minor | The coverage row names the wrong concept, and the quizás mood point is taught twice. | applied: the row now names `perfecto-subjuntivo`. The basic mood choice stays in `hedging-and-nuance` (B2), and the C1 `subjunctive-fine-contrasts` description and note are trimmed to the finer points (log row 4). |
| B25 | map | Completeness checklist intro | minor | The PCIC check claim is untagged. | applied: tagged [I] (headings from memory), with a pointer to the inventories read later. |
| B26 | frequency | §Build 10 scripts in the scratchpad | minor | The computed figures cannot be reproduced. | applied: the scratchpad paths are removed, each script's algorithm is described, and the [V computed] figures are marked provisional until the builder is committed. Reviewer A's independent re-derivation is noted. |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Level of `futuro-simple`, the present irregulars and `si-clauses-real` (A2, A3, A4, B16) | Move `futuro-simple` to B1 (PCIC 9.1.4), or keep it at A2 marked *(judgement)*. Mark the A1 present irregulars as a departure. | Move `si-clauses-real` to A2. This needs `futuro-simple` at A2 or below, because it is a prerequisite. | `futuro-simple` stays at A2 *(judgement)*, PCIC B1 [V]. `si-clauses-real` moves to A2, where the PCIC places si + present [V]. The present irregulars stay at A1 *(judgement)*, PCIC A2 [V]. | The two suggestions conflict only if the future moves. A offered keeping it. The A2 placement serves A2 phrasing (invitations, group tasks), and every departure from the PCIC is now declared. Whether to follow the PCIC strictly is a syllabus choice for the owner (Judgement call 12). | owner |
| 2 | Are there false [V] tags in phonology? (A5, A6, A7, A8) | Yes: `five-vowels`, `tapped-and-trilled-r`, the palatal cell and the /ʎ/ quotation claim more than JIPA 2003 says. | "The quoted passages are genuine, so no false [V]". | A's findings are applied. | The resolver read the JIPA PDF: the quoted passages are genuine (B is right on that), but the vowel and rhotic claims tagged [V] go beyond the text, and the /ʎ/ quotation was cut (A is right). | resolved |
| 3 | Recognition-only concepts and level-up (B1) | (not raised) | Blocker: mark 12 concepts "recognition only" and list them for FE-21, or give some a productive proof. | All 12 are marked; none gets an invented productive proof. Listed as Judgement call 11. | This matches the notes, the variety policy (Peninsular and voseo forms are never produced) and STANDARD §2.1. Whether they count for level-up is the owner's FE-21 decision. | owner |
| 4 | Where mood after quizás and tal vez is taught (B24) | (not raised) | Give it to `subjunctive-fine-contrasts` (C1), or keep it in `hedging-and-nuance` (B2) and trim the C1 description. | Kept at B2; C1 trimmed to the finer points (placement after the verb; *a lo mejor* + indicative). | The basic choice is needed to hedge at B2, which is a B2 can-do. | resolved |
| 5 | Palatal cell of the consonant table (A7) | Move it to the affricate row as /ɟʝ/, or keep /ʝ/ in the fricative row and tag it. | (not raised) | /ʝ/ stays in the fricative row, with a footnote giving both analyses [V]. | The taught-variety source, Avelino 2018, calls it "the palatal fricative /ʝ/". JIPA 2003 (Castilian) calls it an affricate. Both descriptions are cited. | resolved |
| 6 | Size of N in the vocabulary-field proof (B10) | (not raised) | N distinct lemmas, "for example 8 at A1–A2, 10 at B1+". | B's example values adopted and tagged [I, a proposal] in both files. | Beta data can tune N. The values are a proposal, not a verified threshold. | resolved |
| 7 | How to tag the B2–C2 claims (A10, B5) | Tag each normative or distributional claim. | Tag inline in every field; a tag in Sources does not cover the claims. | A tag at the end of every untagged Form, Use or Pitfalls field, with a header rule that it covers the field. Claims backed by the PCIC or JIPA get [V]. | This meets B's per-field requirement and A's per-claim aim at the granularity the evidence supports, and leaves no factual clause untagged. | resolved |
| 8 | PCIC placements kept as judgement (A4, A23): `estar-gerund-progressive` A1 (PCIC A2), `leismo-recognition` B1 (PCIC B2) | Keep them if wanted, but declare them *(judgement)*. | (B16 only: re-level `si-clauses-real`) | Kept and declared, each with its PCIC level, in the map rows, the Placement paragraphs, Judgement call 1 and the notes. | The map's reasons still hold: "what are you doing" is an A1 exchange, and the B1 feed reaches Peninsular media. A asked only that the departures be declared. | resolved |
