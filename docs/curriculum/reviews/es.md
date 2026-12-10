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
evidence_pass: 2026-12-09
evidence_sources_fetched: 16
evidence_sources_unreachable: 4
evidence_tags_upgraded: 152
evidence_claims_corrected: 40
q2_check: 21 sampled, 2 errors, re-checked in full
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
| 9 | PCIC departures kept by judgement after the evidence pass (extends row 8) | A4, A23 asked for each departure to be declared | (B16 only) | The map level is kept and the row states the PCIC level for 18 concepts: A1 `ir-a-future`, `querer-poder-infinitive` (poder); A2 `tener-que-hay-que`, `muy-vs-mucho`, `prepositional-pronouns` (PCIC level corrected, map level equal or earlier), `reflexive-verbs`, `relative-que-donde`, `apocope-adjectives`, `pero-vs-sino`; B1 `neuter-lo`, `ser-estar-meaning-shift`, `relative-lo-que-el-que`, `accidental-se`; B2 `si-clauses-past-unreal` (PCIC level corrected), `como-si`, `relatives-formal-cuyo`; pronunciation `spirant-b-d-g`, `emphatic-stress-and-focus`. Listed in map Judgement call 1 | The PCIC inventories (Gramática C1–C2 and Pronunciación read today) place these items at another level than the map. The map's sequencing reasons (what a learner needs first) are unchanged, and ids and levels are not moved without the owner (log row 8 applies) | resolved |
| 10 | Murcian (2015) and Eastern Andalusian (2020) JIPA illustrations (A, `phonology/es.md` Inventory and Sources) | Reported them as listed in the English Wikipedia article "Spanish phonology" | (not raised) | The statement is no longer made as a fact: the article's reference list, read today, shows Castilian (2003), Argentine (2018) and Martínez Celdrán (2004) and no Murcian or Eastern Andalusian JIPA entry in the part of the page that was visible | The tail of the page (further reading) was not visible, so the claim is neither confirmed nor refuted; no curriculum claim rests on it | resolved |
| 11 | Glottal stops before vowel-initial words (`linking-and-synalepha`) | (not raised) | (not raised) | The note "no glottal stops before word-initial vowels [I]" is replaced by Avelino 2018's statement that a glottal stop is non-phonemic but may be inserted as the onset of an onsetless syllable [V] | The Mexico City illustration transcribes one such insertion in its passage; the learner target (no strong break between words) is unchanged | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (one language, one agent): the sources the four curriculum files cite
were fetched and read, and evidence tags were changed only where a passage supported (or
contradicted) the claim. The PCIC inventories are banded in two levels per page for Pronunciación
(A1–A2, B1–B2, C1–C2) and listed per level column for Gramática. Files touched: `es.md`,
`notes/es.md`, `phonology/es.md`, `frequency/es.md` and this file. No concept id was renamed or
removed and no map level was changed; still 243 concepts.

### Sources

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | PCIC Gramática A1–A2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/02_gramatica_inventario_a1-a2.htm | fetched 2026-12-09, level columns parsed | 40 concept placements (map rows) | 59 tags (map and notes) | 10 |
| 2 | PCIC Gramática B1–B2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/02_gramatica_inventario_b1-b2.htm | fetched 2026-12-09, level columns parsed | 35 concept placements | 58 tags | 6 |
| 3 | PCIC Gramática C1–C2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/02_gramatica_inventario_c1-c2.htm | fetched 2026-12-09, level columns parsed | 8 concept placements | 12 tags | 2 |
| 4 | PCIC Pronunciación y prosodia A1–A2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/03_pronunciacion_inventario_a1-a2.htm | fetched 2026-12-09 | 5 concept placements and the seseo, yeísmo and ll/y distinction regions | 12 tags plus 2 region claims | 0 |
| 5 | PCIC Pronunciación y prosodia B1–B2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/03_pronunciacion_inventario_b1-b2.htm | fetched 2026-12-09 | 3 concept placements and the coda s regions | 3 tags plus 1 region claim | 1 |
| 6 | PCIC Pronunciación y prosodia C1–C2 | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/niveles/03_pronunciacion_inventario_c1-c2.htm | fetched 2026-12-09 | 3 concept placements and the n, r/l and [h] regions | 3 tags plus 3 region claims | 1 |
| 7 | PCIC index page | https://cvc.cervantes.es/ensenanza/biblioteca_ele/plan_curricular/ | fetched 2026-12-09 | inventory names; no publication year given on the page | 0 | 0 |
| 8 | JIPA "Castilian Spanish" (Martínez-Celdrán et al. 2003) | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/39B1C556856D62AF8FC53D3F22435750/S0025100303001373a.pdf/castilian-spanish.pdf (via https://doi.org/10.1017/S0025100303001373) | fetched 2026-12-09, all five pages | existing [V] quotations and page numbers re-checked (vowels, consonants, conventions, prosody, dialectal differences) | 0 | 1 downgrade (table 2) |
| 9 | JIPA "Mexico City Spanish" (Avelino 2018) | https://doi.org/10.1017/S0025100316000232 | fetched 2026-12-09, full text | existing [V] claims (no [θ], /ʝ/ continuum, flap and trill distribution) re-checked; glottal-stop passage | 0 | 1 |
| 10 | JIPA "Argentine Spanish" (Coloma 2018) | https://doi.org/10.1017/S0025100317000275 | fetched 2026-12-09, full text | existing [V] claims (merger of /ɟʝ/ and /ʎ/, [ʃ]) re-checked | 0 | 0 |
| 11 | FrequencyWords README, LICENSE and `es_full.txt` | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09; file re-downloaded | licence line, MIT code licence, 1,202,520 lines, 423,290,924 tokens, sha256 (all equal the version pin) | 0 (already [V]) | 0 |
| 12 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | "Share", "Adapted Material", the grant; no NonCommercial term | 0 (already [V]) | 0 |
| 13 | ODbL 1.0 text | https://opendatacommons.org/licenses/odbl/1-0/ | fetched 2026-12-09 | §4.3 Produced Work notice, §4.4 share alike, definitions | 1 (share-alike clause) | 0 |
| 14 | CC list of BY-SA compatible licences | https://creativecommons.org/share-your-work/licensing-considerations/compatible-licenses/ | fetched 2026-12-09 | BY-SA 4.0 and GPLv3 only; ODbL not listed | 1 | 0 |
| 15 | Lemmatization lists (Měchura) README and `lemmatization-es.txt` | https://github.com/michmech/lemmatization-lists | fetched 2026-12-09 (README through WebFetch, file by raw download) | "Available under the Open Database License", file `LICENCE`; 497,560 lines, sha256 equal to the version pin; 811 of the top 5,000 forms missing from the list re-computed | 0 (already [V]) | 0 |
| 16 | English Wikipedia "Spanish phonology" | https://en.wikipedia.org/wiki/Spanish_phonology | fetched 2026-12-09, final part not fully visible | the reported Murcian and Eastern Andalusian JIPA illustrations | 0 | 1 (log row 10) |
| 17 | ELELex download page | https://cental.uclouvain.be/cefrlex/elelex/download/ | unreachable: HTTP 503 (WebFetch) and no response (curl) | licence and item count (stay as recorded earlier today) | 0 | 0 |
| 18 | CORPES XXI (RAE) | https://www.rae.es/banco-de-datos/corpes-xxi | unreachable: HTTP 403 | terms of use | 0 | 0 |
| 19 | DPD entry *seseo* (RAE) | https://www.rae.es/dpd/seseo | unreachable: HTTP 403 | every DPD and OLE claim stays [I] | 0 | 0 |
| 20 | Leipzig Corpora Collection download page | https://wortschatz.uni-leipzig.de/en/download/Spanish | unreachable: bot-check page (Anubis), no content | licence of the news lists | 0 | 0 |

Rows 1–16 are the 16 sources fetched; rows 17–20 are the four unreachable. In the PCIC
Pronunciación rows the "region claims" are the upgraded [I] clauses of the Varieties table of
`phonology/es.md` (coda s, word-final n, merged r and l, the ll/y distinction regions) and of the
map's pronunciation notes. Tags counted: 152 upgraded in total: 143 PCIC source-cell tags in the
map, the notes and the phonology concept notes (an entry that cites two inventories is counted
under each in the table, so the column sums are larger than 143), and 9 clauses elsewhere (3 region
clauses of the Varieties table, 2 ll/y region clauses in `phonology/es.md`, the consonant block and
the ll/y regions of the map's pronunciation notes, the ODbL share-alike clause and the CC
compatibility clause in `frequency/es.md`).

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | es.md | `ir-a-future` | PCIC A1 [I] | A1 -> A2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 12.1, ir a; 9.1.1, programmed future with the present |
| 2 | es.md | `querer-poder-infinitive` | PCIC A1 [I] | A1 -> A1/A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 9.4.1, 15.1.1 |
| 3 | es.md | `tener-que-hay-que` | PCIC A1-A2 [I] | A1-A2 -> A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 12.1, 9.4.1 |
| 4 | es.md | `muy-vs-mucho` | PCIC A1-A2 [I] | A1-A2 -> A1; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 2.5 and 8.2, muy; 6.1, mucho |
| 5 | es.md | `prepositional-pronouns` | PCIC A1-A2 [I] | A1-A2 -> A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.6 |
| 6 | es.md | `reflexive-verbs` | PCIC A2 [I] | A2 -> A1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.4, reflexive pronoun |
| 7 | es.md | `relative-que-donde` | PCIC A2 [I] | A2 -> A1 for que (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.2 and 15.2, relative que |
| 8 | es.md | `apocope-adjectives` | PCIC A2 [I] | A2 -> B1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 2.4, buen, mal, gran |
| 9 | es.md | `pero-vs-sino` | PCIC A2-B1 [I] | A2-B1 -> pero A1, sino B2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 14.3 |
| 10 | es.md | `ser-estar-meaning-shift` | PCIC B1 [I] | B1 -> B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 12.1, adjectives with ser and estar: change of meaning |
| 11 | es.md | `relative-lo-que-el-que` | PCIC B1 [I] | B1 -> B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 7.2, el que and lo que |
| 12 | es.md | `neuter-lo` | PCIC B1 [I] | B1 -> A2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.2, neuter lo; 2.6, nominalisation with neuter lo |
| 13 | es.md | `accidental-se` | PCIC B1-B2 [I] | B1-B2 -> B2 (B1 judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 7.1.4, se me + verb |
| 14 | es.md | `si-clauses-past-unreal` | PCIC B2-C1 [I] | B2-C1 -> B2; Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 15.3.6 and 9.1.10, past unreal conditions |
| 15 | es.md | `como-si` | PCIC B2 [I] | B2 -> C1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática C1–C2, 15.3.3, como si + subjunctive |
| 16 | es.md | `relatives-formal-cuyo` | PCIC B2 [I] | B2 -> C1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática C1–C2, 2.1.3 cuyo; 7.2 |
| 17 | notes/es.md | `ir-a-future` | PCIC A1 [I] | A1 -> A2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 12.1, ir a; 9.1.1, programmed future with the present |
| 18 | notes/es.md | `querer-poder-infinitive` | PCIC A1 [I] | A1 -> A1/A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 9.4.1, 15.1.1 |
| 19 | notes/es.md | `tener-que-hay-que` | PCIC A2 [I] | A1-A2 -> A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 12.1, 9.4.1 |
| 20 | notes/es.md | `muy-vs-mucho` | PCIC A2 [I] | A1-A2 -> A1; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 2.5 and 8.2, muy; 6.1, mucho |
| 21 | notes/es.md | `prepositional-pronouns` | PCIC A2 [I] | A1-A2 -> A2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.6 |
| 22 | notes/es.md | `reflexive-verbs` | PCIC A2 [I] | A2 -> A1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.4, reflexive pronoun |
| 23 | notes/es.md | `relative-que-donde` | PCIC A2 [I] | A2 -> A1 for que (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.2 and 15.2, relative que |
| 24 | notes/es.md | `apocope-adjectives` | PCIC A2 [I] | A2 -> B1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 2.4, buen, mal, gran |
| 25 | notes/es.md | `pero-vs-sino` | PCIC A2 [I] | A2-B1 -> pero A1, sino B2; Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 14.3 |
| 26 | notes/es.md | `ser-estar-meaning-shift` | PCIC B1 [I] | B1 -> B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 12.1, adjectives with ser and estar: change of meaning |
| 27 | notes/es.md | `relative-lo-que-el-que` | PCIC B1 [I] | B1 -> B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 7.2, el que and lo que |
| 28 | notes/es.md | `neuter-lo` | PCIC B1 [I] | B1 -> A2 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática A1–A2, 7.1.2, neuter lo; 2.6, nominalisation with neuter lo |
| 29 | notes/es.md | `accidental-se` | PCIC B1 [I] | B1-B2 -> B2 (B1 judgement); Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 7.1.4, se me + verb |
| 30 | notes/es.md | `si-clauses-past-unreal` | PCIC B2-C1 [I] | B2-C1 -> B2; Source cell now cites the PCIC item [V] | PCIC Gramática B1–B2, 15.3.6 and 9.1.10, past unreal conditions |
| 31 | notes/es.md | `como-si` | PCIC B2 [I] | B2 -> C1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática C1–C2, 15.3.3, como si + subjunctive |
| 32 | notes/es.md | `relatives-formal-cuyo` | PCIC B2 [I] | B2 -> C1 (judgement); Source cell now cites the PCIC item [V] | PCIC Gramática C1–C2, 2.1.3 cuyo; 7.2 |
| 33 | es.md | `spirant-b-d-g` | PCIC A2 [I] | A2 -> B1-B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia B1–B2, 5.2.2, fricative or approximant allophones alternating with stops |
| 34 | es.md | `emphatic-stress-and-focus` | PCIC B2 [I] | B2 -> C1-C2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia C1–C2, 3.2.3, stress for emphasis |
| 35 | notes/es.md | `spirant-b-d-g` | PCIC A2 [I] | A2 -> B1-B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia B1–B2, 5.2.2, fricative or approximant allophones alternating with stops |
| 36 | notes/es.md | `emphatic-stress-and-focus` | PCIC y prosodia B2 [I] | B2 -> C1-C2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia C1–C2, 3.2.3, stress for emphasis |
| 37 | phonology/es.md | `spirant-b-d-g` | PCIC A2 [I] | A2 -> B1-B2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia B1–B2, 5.2.2, fricative or approximant allophones alternating with stops |
| 38 | phonology/es.md | `emphatic-stress-and-focus` | PCIC B2 [I] | B2 -> C1-C2 (judgement); Source cell now cites the PCIC item [V] | PCIC Pronunciación y prosodia C1–C2, 3.2.3, stress for emphasis |
| 39 | phonology/es.md | `linking-and-synalepha` Target | no glottal stops before word-initial vowels [I] | a glottal stop is non-phonemic but may be inserted before a vowel-initial syllable (Mexico City passage) [V] | Avelino 2018, https://doi.org/10.1017/S0025100316000232 |
| 40 | phonology/es.md | Inventory and Sources, Murcian and Eastern Andalusian JIPA illustrations | "also exist according to reviewer A" [I] | reported, not confirmed: not in the article's visible reference list [V] | https://en.wikipedia.org/wiki/Spanish_phonology |
| 41 | phonology/es.md | Inventory, Vowels (downgrade) | no phonemic length [V JIPA 2003, pp. 256–257] | no phonemic length [I]; the vowel quality and no-outstanding-reduction clauses keep [V] | JIPA 2003 p. 256 and p. 257 (the illustration does not state it) |

Table 2 holds 40 corrections (rows 1–38 are the map, notes and phonology Source cells whose PCIC
level the inventory contradicted: the same concept can appear once per file; rows 39–40 are the
glottal-stop note and the reported Wikipedia listing) and 1 downgrade (row 41). The map levels of
the 18 concepts in rows 1–38 are unchanged; the Source cell now states the PCIC level and the
row says *(judgement)* for the map's placement (log row 9, map Judgement call 1).

Checked and left unchanged: the existing [V] PCIC tags (personal a, the three past tenses, the
future, the conditional, the pluperfect, the present, imperfect and perfect subjunctive, "Leísmo
de persona", si + present at A2) were re-read in the inventories and hold; the existing [V] JIPA
2003, Avelino 2018 and Coloma 2018 quotations were re-checked and hold apart from row 41.
Unchanged [I]: Gramática rows with no matching inventory item (`tener-expressions`,
`basic-prepositions`, `saber-vs-conocer`, `adjective-position-meaning`, `motion-verbs-deixis`,
`diminutives-ito`, `mood-contrast-meaning`, `verbs-of-change`, `cleft-sentences`,
`causative-hacer-dejar`, `word-building`), all Funciones, Nociones, Ortografía rows, every RAE
(NGLE, OLE, DPD, CORPES) claim, Hualde 2005 and Sosa 1999 claims, and the learner-transfer
(pitfall) clauses.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 21 sampled, 2 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (205 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-es-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `es.md:21` | [V]… | hold | meta |
| 17 | `es.md:188` | [V, PCIC Pronunciación y prosodia A1–A2 inventory, cvc.cerva… | hold | PCIC Pron A1-A2 §5.1 fonemas vocálicos |
| 32 | `es.md:250` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | PCIC Gram A2 §6.1 nada, nadie; §8.2 nunca |
| 35 | `es.md:253` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | §8.1 Adverbios en -mente |
| 44 | `es.md:271` | [V, PCIC Pronunciación y prosodia B1–B2 inventory, cvc.cerva… | hold | PCIC Pron B1-B2 §5.2.2 fricativas sonoras en alternancia con oclusivas |
| 52 | `es.md:315` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B1 §9.2.1 para que + subjuntivo; §15.3.5 Finales |
| 54 | `es.md:319` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B1 §9.1.2, §9.1.3 |
| 56 | `es.md:321` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | error | B1 §15.3.5 is Finales (para only); por causal is §15.3.4 Causales. Section description corrected |
| 59 | `es.md:324` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | error | A1-A2 inventory has no §2.6; 'sustantivación mediante el neutro lo' is B1 §2.6 in the B1-B2 inventory. Reference corrected |
| 60 | `es.md:325` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B1 §9.1.2 estilo indirecto |
| 95 | `notes/es.md:37` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | A1 §1.3 |
| 98 | `notes/es.md:58` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | A1 §7.1.1 |
| 115 | `notes/es.md:466` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | A2 §7.1.2 |
| 123 | `notes/es.md:522` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | A2 §15.3.1 desde |
| 127 | `notes/es.md:550` | [V, PCIC Gramática A1–A2 inventory, cvc.cervantes.es, read 2… | hold | A2 §8.1 |
| 139 | `notes/es.md:762` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B1 §9.2.1, §15.1.2 |
| 147 | `notes/es.md:832` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B1 §7.1.4, §7.1.5 |
| 159 | `notes/es.md:986` | [V, PCIC Pronunciación y prosodia B1–B2 inventory, cvc.cerva… | hold | Pron B1-B2 §2.2.4, §2.3 |
| 168 | `notes/es.md:1170` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B2 §9.2.1, §15.3.1, §15.3.9 |
| 171 | `notes/es.md:1198` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | B2 §12.1, §9.4.3 |
| 175 | `notes/es.md:1289` | [V, PCIC Gramática B1–B2 inventory, cvc.cervantes.es, read 2… | hold | §12.2.5 |

All 197 PCIC-tagged claims were checked by script against the six inventory pages (section number exists in the cited level's inventory) and by eye for topic: all exist except the two 'A2 2.6' instances; every heading matches the concept. Non-PCIC upgrades: Avelino 2018 PDF confirms the glottal-stop onset claim; JIPA 2003 PDF reachable; the Creative Commons compatible-licences page also names the Free Art License 1.3, which the frequency file omitted (wording corrected, verdict unchanged).

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- es.md and notes/es.md `por-vs-para`: §15.3.5 described as por and para -> §15.3.4 causales (por), §15.3.5 finales (para)
- es.md and notes/es.md `neuter-lo`: 'A2 (2.6)' -> B1 §2.6 of the B1-B2 inventory, tagged to that inventory
- frequency/es.md: BY-SA 4.0 compatible list also names the Free Art License 1.3
