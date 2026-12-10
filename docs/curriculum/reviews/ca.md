# Catalan (ca): reviews and disagreement log

```gate
language: ca
reviewer_a: reviewA:ca workflow agent 2026-12-09
reviewer_b: reviewB:ca workflow agent 2026-12-09
independent: yes
findings_a: 26
findings_b: 24
applied: 48
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 9
evidence_sources_unreachable: 2
evidence_tags_upgraded: 26
evidence_claims_corrected: 3
q2_check: 7 sampled, 1 errors, re-checked in full
```

Two independent AI reviewer passes over the four Catalan files (`docs/curriculum/ca.md`,
`notes/ca.md`, `phonology/ca.md`, `frequency/ca.md`), resolved by a third pass (the resolver,
workflow agent, 9 December 2026) under `docs/languages/STANDARD.md` §2.6. Reviewer A read for
linguistic accuracy, reviewer B for pedagogy and completeness; neither saw the other's findings.
AI only: no native speaker or Catalan linguist has checked any of this.

**What the resolver checked today (2026-12-09).**
- ca.wikipedia "Accent diacrític", raw wikitext
  (https://ca.wikipedia.org/w/index.php?title=Accent_diacr%C3%ADtic&action=raw) [V, secondary]:
  the 15 diacritics kept by the IEC in 2016 (*bé, déu, és, mà, més, món, pèl, què, sé, sí, sòl,
  són, té, ús, vós*), the removed ones including *dóna*, *néta/nét*, *véns/vénen*, *sóc*,
  *fóra*, *féu*, *vés*, citing the IEC note of 3 November 2016. This confirms A5, A6, A16, A17,
  B2 and B3.
- ca.wiktionary *fam* (https://ca.wiktionary.org/w/index.php?title=fam&action=raw) [V]: native
  noun from Latin *fames*, 12th century. Confirms A9 and B4.
- ca.wiktionary *segons* (https://ca.wiktionary.org/w/index.php?title=segons&action=raw) [V,
  secondary]: preposition and conjunction, with *segons que* as a compound. Supports A15.
- DIEC2 and Optimot entries for *o sigui* and *deure* could not be read in this pass; those
  points stay with the owner (map judgement calls 12 and 13).

**Outcome.** 48 findings applied, 0 rejected, 2 left for the owner (A14, B20), 6 log rows. One
concept was added (`negation-extended-sino-ni`, B1 grammar): the map goes from 224 to 225
concepts, and the notes gate to 225. No id was renamed or removed; `validate.py` passes.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `pronoun-combinations` (B1) | major | Form gave l'hi for li + la and els hi for els + el/la as standard; contradicts the C1 `normative-pronoun-system` table (la hi; els el, els la …). | applied: B1 Form now uses the C1 table; spoken els hi accepted, not counted; cross-reference added |
| A2 | notes, map | `irregular-present-core`, `periphrastic-past`; map row | major | The auxiliary is called "the present of anar", but vam and vau are not anem and aneu; learners will produce *anem + infinitive. | applied: map description (table and implementation list) and both notes rewritten as a special auxiliary; *anem/*aneu pitfall and a vam/anem contrast item added |
| A3 | map | `numbers-time` (A1) | major | "dos-centes" should be dues-centes. | applied: "dues-centes forms (masculine dos-cents)" |
| A4 | map | `article-contractions` (A1) | major | "the cal of ca la" is wrong: cal = ca + el, can = ca + en, ca la does not contract. | applied |
| A5 | phonology | Sound and spelling, diacritics; `vowel-system`, `stress-and-written-accent` | major | dona/dóna presented as a current diacritic pair; removed in the 2016 IEC reform, so the scoring claim fails too. | applied: pair moved to post-2016 homographs; 15-word retained list added with source; Scoring restated with mes/més, es/és, te/té |
| A6 | frequency | Build step 3, surviving diacritic pairs | major | vénen/venen listed as surviving; it lost its accent in 2016. | applied: removed; pre-2016 merge list (vénen, véns, dóna, sóc, nét/néta, fóra, féu, vés …) and the 15 retained words added; homograph lemmatisation note added |
| A7 | notes, map, phonology | `voicing-across-words` | major | Final stops do not voice before a vowel in Central; only sibilants and affricates do. | applied in all three files; stop clause tagged [I] pending Wheeler (2005) or the IEC phonetics volume |
| A8 | notes | `stress-and-written-accent` (A1) | major | Third accent rule (paroxytones with other endings: fàcil) missing. | applied: three-part rule with source |
| A9 | notes | `tenir-expressions` (A1) | major | *tenir fam marked as a Spanish error; fam is native and tenir fam standard, usual in Valencian and Balearic. | applied: both accepted; gana/ganas false friend kept; ca.wiktionary cited [V] |
| A10 | map | `velar-verbs` (A2) | minor | prendre (pres) and dir (dit) have non-velar participles. | applied |
| A11 | map | `plural-formation` (A1) | minor | -os only after stressed final -s, -x, -ç; unstressed -s invariable; gua/qua changes missing. | applied, aligned with the notes |
| A12 | map | `imperfect-subjunctive` (B2), Dialect section | minor | Valencian imperfect subjunctive also has -ira. | applied in both places (and in the `valencian-recognition-basics` note) |
| A13 | map | Pronunciation inventory notes, Azure | major | "which no other new launch language can" is false: Azure lists several launch languages. | applied: claim replaced with the list, tagged [V] to the Microsoft Learn page |
| A14 | notes, map | `spoken-fillers`, `spanish-in-everyday-catalan`, grading note 3 | minor | *o sigui* may be accepted by the normative guides; classing it as a Spanish calque may wrongly flag learners. | owner: claim tagged [I] in all places, *o sigui* never flagged until DIEC2 and Optimot are checked; map judgement call 12 (log 1) |
| A15 | notes | `relaying-detailed-arguments` (B2) | minor | *segons que* is a standard conjunctive locution, not an error. | applied: asterisk removed, cited to ca.wiktionary [V, secondary]; DIEC2 still [I] |
| A16 | notes | `imperative`, `conditional-perfect`, `literary-simple-past`, `archaic-and-literary-forms` | minor | vés, fóra, féu are pre-2016 spellings. | applied: ves, fora, feu, with the old forms as accepted spellings and the source |
| A17 | phonology | `vowel-system` minimal pairs | minor | néta is pre-2016; both are now neta. | applied: presented as a post-2016 homograph needing verified audio |
| A18 | phonology, notes | x row; `letter-sound-correspondences` | minor | /ɡz/ of initial ex- missing; *extra* is not intervocalic. | applied: /ɡz/ added in both files; *màxim* as the intervocalic example |
| A19 | map, notes | `focus-constructions`, `pronoun-en-partitive`, `body-vocab`, `health-vocab`, `agradar-construction`, `indirect-object-pronouns`, `indefinites-res-ningu-mai-cap`, `haver-hi-existential` | minor | Invented short clauses where only labels are allowed. | applied: each replaced by a pattern written as labels, in the map and the notes |
| A20 | notes | A1–B1 Form, Use, Pitfalls | minor | Claims untagged; header promises tags. | applied: every untagged Form, Use or Pitfalls line in A1–B1 now ends with [I] (368 lines); the unsupported la Maria and enfadat/enfant claims dropped or reworded; header updated |
| A21 | notes | `numbers-time` (A1) | minor | "units-i-tens" reverses the structure. | applied |
| A22 | notes | `possessives-with-article` (A1) | minor | "*la seu" is a real word; the agreement error is *el seu casa. | applied |
| A23 | notes | `formal-register` (B1) | minor | Standard and Spanish-origin forms mixed in one list. | applied: written as pairs |
| A24 | frequency | Build step 4, `aux-perif` | minor | Missing vaig, vau and the variants; no rule to separate the auxiliary from present anar. | applied: full list, tagged only before an infinitive |
| A25 | map | Wikipedia source tags in rows | minor | Plain [V] where the header defines Wikipedia as [V, secondary]. | applied in the five rows and the inventory notes |
| A26 | phonology | `voicing-across-words` Target and minimal pairs | minor | Repeats the voicing over-generalisation; cub/cup etc. are homophones, not minimal pairs. | applied: Target restricted; relabelled as homophones showing final devoicing |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | `valencian-recognition-basics`, `balearic-recognition`, `regional-lexical-variation` (and `dialect-vowel-differences`) | major | Notes make them recognition-only, but the map descriptions do not end "recognition only" and grading note 1 omits them, so they could block level-up. | applied: the four descriptions end "; recognition only" (table and implementation list); grading notes 1 and 2 updated; FE-21 exemption need stated |
| B2 | phonology | `vowel-system`, `stress-and-written-accent` | major | dona/dóna and néta/neta used as live accented pairs; removed in 2016. | applied (same fix as A5, A17) |
| B3 | frequency | Build step 3 | major | vénen/venen kept as a surviving pair. | applied (same fix as A6) |
| B4 | notes | `tenir-expressions` | major | *tenir fam marked as an error. | applied (same fix as A9) |
| B5 | notes, map | `periphrastic-past` | major | Auxiliary called the present of anar; *anem + infinitive pitfall missing. | applied (same fix as A2), with the contrast item |
| B6 | notes | `conditional-perfect` (B2) | major | *hauria de* + infinitive glossed "should have". | applied: should have = hauria d'haver + participle; pitfall rewritten as a three-way confusion |
| B7 | notes | `pronoun-combinations` vs `normative-pronoun-system` | major | B1 and C1 tables conflict; the French order claim is wrong. | applied: one table in both; 'reverse of Catalan' removed; B1 grader scope stated |
| B8 | notes | `deure-probability`, `conditional-simple`, `hedging-and-nuance` | minor | Three notes disagree on deure (probability, obligation, deuria). | applied: one position in all three (probability taught; obligation sense recognised; deuria not taught), unambiguous meaning-check contexts; source check left to the owner (log 2, judgement call 13) |
| B9 | map, notes | Spanish personal direct-object *a* | major | Classic es interference with no concept or pitfall. | applied: pitfall in `direct-object-pronouns`, pair in `barbarisms-and-standard-equivalents`, es contrast note, grading note 3; exceptions [I] |
| B10 | map | `g-negation-extended`: sinó, ni … ni, tampoc | minor | Only one A2 concept covers the B1 domain. | applied: new B1 grammar concept `negation-extended-sino-ni` (prerequisite `indefinites-res-ningu-mai-cap`), notes entry, coverage row, counts, summary table |
| B11 | map, notes | Exclamatives | minor | quin/quina + noun and que + adjective not covered. | applied: added to `question-words-and-que` (map description and notes), with the no-accent pitfall |
| B12 | notes | `numbers-time` ordinals | minor | No concept teaches ordinals and their abbreviations; quart ambiguity. | applied: ordinals and abbreviations in the notes Form and the map description; quart pitfall |
| B13 | notes | `group-task-language`, `reflexive-verbs` (A2) | minor | A2 notes rely on B1 material (en, subjunctive, me'n vaig). | applied: marked as fixed chunks; proposo que moved out of the A2 Form; nothing B1 counted for A2 mastery |
| B14 | frequency | Build step 7, pinned combinations and greetings | major | Combinations and multiword greetings cannot be lemma ranks; band 1 would pre-teach B1 forms to A1 learners. | applied: single clitic lemmas only; separate pinned multiword list keyed to concepts; level guard added |
| B15 | frequency | Targets and bands vs Lessons table | major | No ordering for bands 6–8 before the blend. | applied: fallback order (CaText, Parlament Parla, thematic list) stated and referenced in the lessons table |
| B16 | frequency | Feed, variety-tagged lemmas | major | Variety forms counted as known too early. | applied: known only after the variety concept is proven or the Valencian preference is chosen and the form met |
| B17 | frequency | Lessons, band ranges vs level targets | minor | Thematic rows draw one band above the level target with no limit. | applied: each row narrowed to its level target, with the next band capped at 20% (survival words, flagged) [I: cap] |
| B18 | notes | `vowel-system`, `vowel-reduction`, `voicing-across-words` | minor | Mastery depends on an Azure scorer that is not wired. | applied: mastery today = listening and dictation; Say-it practice only until scoring is wired and checked |
| B19 | notes | C2 `fine-modification`, `genre-conventions`, `social-meaning-of-variation`, `cross-cultural-mediation`, `explaining-how-a-text-works`, `building-consensus` | minor | Productive-use criteria cannot be checked. | applied: each has a checkable rubric of named moves or forms |
| B20 | map | `northern-and-alguerese-recognition` category; C2 grammar | minor | Filed as grammar; C2 grammar rests entirely on the FE-21 exemption. | owner: not re-categorised (log 3); map judgement call 14 |
| B21 | notes | `professional-writing-register` vs `tu-voste-vosaltres` | minor | vós produced at B2 but recognition-only elsewhere. | applied: vós kept recognition-only; production limited to vostè/vostès; Valencian follow-up for the owner (log 4, judgement call 15) |
| B22 | map | Contrast notes, Spanish | minor | Major es interference points missing from the contrast section. | applied: gender, abans de que/de que, neuter lo, personal a and sinó entries added, tagged [I] |
| B23 | map | Coverage, `g-future-anteriority` | minor | subjunctive-time-purpose is not anteriority. | applied: replaced by `perfect-subjunctive` (quan + hagi + participle); subjunctive-time-purpose stays in `g-mood-intro` |
| B24 | frequency | Build step 5, Spanish-token class | minor | Contact forms built from Catalan words (o sigui, tenir que, els hi, lo) cannot be found by token tagging. | applied: pattern-count step added, reported in §Checks |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | *o sigui* (A14, B24) | Built from native material, probably accepted by the normative guides as és a dir [I]; do not flag it | Treats it as one of the Spanish-contact forms whose frequency should be counted | Count it with the contact patterns (B24) but never flag it in formal items until DIEC2 and Optimot are checked; tag the calque claim [I] everywhere | Neither claim was verified today (DIEC2 not reachable in usable form); the safe default is not to penalise a learner | owner |
| 2 | *deure* + infinitive for obligation (B8) | Not raised | The three notes disagree; pick one position | Probability taught for production; obligation sense recognised; *deuria* not taught for "should"; map judgement call 13 | A consistent answer key is needed now; the normative status of the obligation sense is [I] and needs GIEC or Optimot | owner |
| 3 | `northern-and-alguerese-recognition` category and C2 grammar (B20) | Levels and categories defensible; nothing wrongly levelled | Re-categorise to register; C2 grammar rests on the FE-21 exemption | Not re-categorised; the concept also covers morphology (Northern first person *parli*), so grammar is defensible. Owner decides between granting FE-21, re-categorising (id kept) or adding a productive C2 grammar concept: map judgement call 14 | A category change alters counts and the exemption question is already the owner's (grading note 1) | owner |
| 4 | Formal written *vós* (B21) | Not raised | Conflicting guidance between A1 and B2 notes | vós recognition-only at every level; B2 produces vostè/vostès; whether Valencian learners should produce administrative vós is map judgement call 15 | Removes the conflict now; the Valencian policy is an owner decision (judgement call 3) | owner |
| 5 | Invented example clauses (A19) | Several invented short clauses in map and notes | Found no invented target-language example sentences | A's reading accepted: each clause replaced by a pattern of labels | The ground rules allow labels and single forms only; a two-to-five-word clause not quoted from a source is an invented example | resolved |
| 6 | Level placement of A2 notes (B13) | Nothing wrongly levelled | A2 notes depend on B1 material | No concept re-levelled; the B1 material inside A2 notes is marked as fixed chunks and excluded from A2 mastery | Both are right: the concept levels hold, but the notes leaked B1 analysis into A2 items | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (`docs/languages/STANDARD.md` §2.6). Every upgrade below rests on a
passage read in the fetched source. "Upgraded" counts `[I]` claims turned into `[V ...]` or
`[V-att ...]`; where a claim already carried `[V, secondary]` and the primary source now confirms it,
the primary tag was added next to it and is not counted as an upgrade. AI only: no native speaker or
Catalan linguist has checked any of this.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Carbonell & Llisterri (1992), "Catalan", JIPA 22(1-2): 53-56 (Illustration of the IPA) | https://doi.org/10.1017/S0025100300004618 | fetched 2026-12-09 (Cambridge Core PDF, 4 pages, read in full; page images checked against the text layer) | 19: seven stressed vowels and their word list; unstressed reduction (Eastern) and no reduction (Western); consonant inventory (no /ts dz/, no /v/ in Central); affricates /tʃ dʒ/; /ŋ/; lenition of /b d g/; final devoicing; velarised /l/; geminates; final /r/ and cluster loss; stops voiceless before a vowel; diphthongs; stress placement, compounds and -ment adverbs, stress contrast; letter-to-sound word list | 9 (phonology 2, map 7) | 0 |
| 2 | Wikipedia, "Catalan grammar" (raw wikitext) | https://en.wikipedia.org/wiki/Catalan_grammar | fetched 2026-12-09 | 24: articles and contractions, personal article, noun plural rules, adjective patterns, possessives, personal pronouns, unstressed pronouns, perfect with haver and participle agreement, periphrases (haver de, caldre, pensar, estar + gerund, acabar de, soler, tenir que), comparison, -íssim, -ment | 16 | 3 |
| 3 | Wikipedia, "Valencian language" (raw wikitext) | https://en.wikipedia.org/wiki/Valencian_language | fetched 2026-12-09 | 3: meua against meva, three-way demonstratives este, eixe, aquell, lo and los in some Valencian dialects | 1 | 0 |
| 4 | FrequencyWords README (licence) | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | 2: "MIT License for code. CC-by-sa-4.0 for content."; 2018 lists from OpenSubtitles2018 | 0 (already [V]; confirmed) | 0 |
| 5 | FrequencyWords `ca_full.txt` | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ca/ca_full.txt | fetched 2026-12-09 | 4 [V computed] figures recomputed: 71,184 lines, 810,300 bytes, sha256 af4cc4d9…8c5f, 3,267,645 tokens; all match | 0 (already computed; confirmed) | 0 |
| 6 | Creative Commons, CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 1: text is Attribution-ShareAlike 4.0 International, with a ShareAlike condition in Section 3 | 0 (already [V]; confirmed) | 0 |
| 7 | OPUS API, OpenSubtitles v2018 `ca` mono | https://opus.nlpl.eu/opusapi/?corpus=OpenSubtitles&source=ca&preprocessing=mono&version=v2018 | fetched 2026-12-09 | 3: 832 documents, 612,276 lines, 4,645,371 tokens; all match | 0 (already [V]; confirmed) | 0 |
| 8 | Boada et al. (2020), SUBTLEX-CAT, Behavior Research Methods 52 | https://link.springer.com/article/10.3758/s13428-019-01233-1 | fetched 2026-12-09 | 5: 84,141 subtitle files, 278.6 million word occurrences, volume 52 (2020), no licence named; the URV supplementary URL returns 404 (checked by direct request) | 0 (already [V]; confirmed) | 0 |
| 9 | Microsoft Learn, Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 (pronunciation-assessment tab, read at offset 200000) | 1: 33 pronunciation-assessment locales, ca-ES among them | 0 (already [V]; confirmed) | 0 |
| 10 | IEC, Gramàtica de la llengua catalana (GIEC) | https://giec.iec.cat/ | unreachable: the page answers HTTP 200 but carries only a title and a JavaScript shell; the chapter text is loaded by script from a separate service, so no grammar text could be read | 0 | 0 | 0 |
| 11 | IEC, Gramàtica essencial de la llengua catalana (GEIEC) | https://geiec.iec.cat/ | unreachable: same cause as row 10 | 0 | 0 | 0 |

Not fetched: Optimot and the CPNL level programmes (*Nivell llindar*) are cited in the notes by name
only, with no URL, so nothing was fetched; the claims that cite them (and the many that cite the GIEC)
stay `[I]`. Wikipedia "Catalan phonology", "Catalan orthography" and "Catalan dialects" were already
read in the resolution pass; their existing `[V, secondary]` tags were not re-checked here.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | notes | `definite-articles` Form | "A colloquial masculine lo (and los) is heard in North-Western speech [I]" | "A dialectal masculine lo (and los) is used in Western Catalonia", tagged [V] | Wikipedia "Catalan grammar", Dialectal variation: "In Western Catalonia the dialectal versions lo and los are used" |
| 2 | notes | `perfet-compost` Form | participle agreement only "with a preceding third-person la or les (l'he vista)" | agreement with a preceding third-person direct-object pronoun el or l', la, els, les (l'he vist, l'he vista, els he vistos, les he vistes); no agreement with ho or en/ne; optionality in the GIEC stays [I] | Wikipedia "Catalan grammar", the passage on the participle in compound tenses with haver |
| 3 | notes | `personal-article` Sources | "the Central la is not described there" | the page lists el, la and l' as the ordinary forms and en, na and n' as alternatives, naming no variety | Wikipedia "Catalan grammar", Articles for personal names |

Not corrected, noted for the owner:
- `participle-agreement-with-pronouns` (notes, B2): the entry says the participle agrees with the
  quantified noun after partitive *en*; the same Wikipedia passage says agreement "does not occur
  with the pronouns ho and en/ne". The entry now carries this as an unresolved `[I: ...]` conflict
  and asks for a GIEC check; the source is secondary, and the claim was not changed.
- `vowel-system` (phonology): the JIPA glosses /ɔ/ *soc* as 'log' and gives *cec* for /e/; the file
  keeps Wikipedia's 'clog' and *sec* 'fold' and now also quotes the JIPA set beside them.
- Phonology consonant table: the JIPA lists no /ts/ and no /dz/; the table keeps Wikipedia's analysis
  and now says so.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 7 sampled, 1 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (65 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ca-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 7 | `ca.md:618` | [V JIPA Catalan (Carbonell & Llisterri 1992), doi.org/10.101… | error | JIPA PDF: plosives voiceless before a vowel, fricatives assimilate voicing before a vowel; affricates are not mentioned. Affricate clause retagged [I] |
| 20 | `notes/ca.md:135` | [V Wikipedia Catalan grammar, en.wikipedia.org/wiki/Catalan_… | hold | Catalan grammar raw: Estar + gerund |
| 28 | `notes/ca.md:174` | [V, secondary, read 2026-12-09]… | hold | raw: Possessives section |
| 38 | `notes/ca.md:494` | [V Wikipedia Catalan grammar, en.wikipedia.org/wiki/Catalan_… | hold | raw: Haver de, Caldre, Haver-se de |
| 40 | `notes/ca.md:501` | [V Wikipedia Catalan grammar, en.wikipedia.org/wiki/Catalan_… | hold | raw: Més ... que, El més ... de |
| 41 | `notes/ca.md:515` | [V Wikipedia Catalan grammar, en.wikipedia.org/wiki/Catalan_… | hold | raw: Acabar de, Soler |
| 57 | `phonology/ca.md:350` | [V JIPA Catalan (Carbonell & Llisterri 1992), doi.org/10.101… | hold | JIPA PDF: stressed vowels and word list |

Full re-check of the remaining 43 upgrades (gate failed on the sample): 1 further error(s).

| # | file:line | result | note |
|---|---|---|---|
| 9 | `notes/ca.md:37` | error | Catalan grammar raw has the rules (-os after a sibilant, -ns after a stressed vowel) but not the examples pa/pans, gas/gasos, braç/braços, llapis that the tag claimed as the source's own. Note corrected, examples [I] |

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- ca.md voicing line: 'final sibilants and affricates voice before a vowel' -> 'fricatives assimilate voicing before a vowel'; affricates [I]
- notes/ca.md `plural-formation` tag note: the page has the rules, not the examples pa/pans, gas/gasos, braç/braços, llapis
