# Swedish (sv): reviews and disagreement log

```gate
language: sv
reviewer_a: reviewA:sv workflow agent 2026-12-09
reviewer_b: reviewB:sv workflow agent 2026-12-09
independent: yes
findings_a: 27
findings_b: 22
applied: 49
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 21
evidence_sources_unreachable: 1
evidence_tags_upgraded: 51
evidence_claims_corrected: 5
q2_check: 6 sampled, 0 errors, upgrades stand
```

**What this is.** Two independent AI reviews of the four Swedish files (`docs/curriculum/sv.md`,
`notes/sv.md`, `phonology/sv.md`, `frequency/sv.md`), and the resolution pass, 9 December 2026
(STANDARD §2.6). Reviewer A read for linguistic accuracy, reviewer B for pedagogy and
completeness. Neither saw the other's findings. The resolver (a third workflow agent) judged
every finding on the merits, applied the ones it accepted in the same change, and logged the
cross-file conflicts and the one owner decision below. AI only: no native speaker has checked
any of this.

**Sources the resolver read today (2026-12-09)** to judge findings:
- https://en.wikipedia.org/w/index.php?title=Swedish_phonology&action=raw [V]: "18 vowel phonemes
  in most dialects"; short /ɛ/ and /e/ merged in central and eastern areas (*hetta* = *hätta*);
  pre-/r/ lowering to [æ]; r + l "does not uniformly cause retroflexion" (*karl* may be [kɑːr],
  *sorl* [soːɭ] or [soːrl]); Central Swedish /r/ often a fricative [ʐ].
- https://en.wikipedia.org/w/index.php?title=Swedish_grammar&action=raw [V]: the four passive types
  (s-passive, *bli*, *vara*, *få* + participle) under "Passive voice"; the s-passive formation
  (-s added, -r replaced, -e- lost except in monosyllables and -s stems) in the Verbs
  introduction; "In most dialects, the final -t of the definite neuter suffix is silent".
- https://sprakbanken.se/en/resources/suc3 [V]: SUC 3.0 "requires that every user signs an
  individual license"; the statistics file and the scrambled SUCX download are CC BY 4.0.

Counts: 27 + 22 = 49 findings; 49 applied, 0 rejected. One applied finding (B1) also needs an
owner decision (FE-21, log row 3), which is in the map's "Judgement calls to verify" (item 11).
The map gained one concept (`consonant-clusters-and-r`, A1), so it now has 232 concepts; the
notes gate `concepts` is 232 and the phonology gate `pronunciation_concepts` is 24.

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `nominalisation` | major | -ande/-ende neuters said to have an unchanged plural; they take -n (*meddelanden*), only common-gender person nouns are zero-plural (*studerande*) | applied: Form rewritten with both types; typed plural item for each type added to Teach and prove |
| A2 | map | `strong-language-awareness` | major | Description mentions illness-based swear words (a Dutch carry-over), contradicted by the note; map not fixed | applied: description in table and concepts block now names the devil-, hell- and body-based words and ends "recognition only" (merged with B8, log row 1) |
| A3 | map | Pronunciation inventory notes, ä and e | major | "kept apart before r" is inverted; short e = short ä in central Swedish, long e/ä distinct, both open before r | applied: bullet rewritten and tagged [V] (Wikipedia, Swedish phonology, read today) |
| A4 | notes | A1–B1 entries, whole file | major | Form/Use/Pitfalls of A1–B1 carry no evidence tags; intro weaker than the standard | applied: [I] added to every untagged sentence of Form, Use and Pitfalls in A1–B1 (537 sentences); intro now says every claim in every field is tagged |
| A5 | phonology | Inventory > Vowels | major | "Seventeen vowel phonemes" credited to WP, which says 18 | applied: EUR 17 [V, secondary: EUR] and WP 18 for most dialects [V, read today] stated separately; `nine-vowels` Target and the notes and map counts aligned |
| A6 | map | `weak-adjective-after-possessive` | minor | *förra* listed with the possessive pattern; it takes a definite noun | applied: *förra* removed from the pattern, noted as taking a definite noun (table and concepts block) |
| A7 | map | `infinitive-clauses` | minor | *innan* listed with an infinitive; the note says it takes a full clause | applied: description now "för att, utan att, efter att (ha) and istället för att with an infinitive; innan with a full clause" |
| A8 | notes | `present-tense-r` | minor | *bör* and *får* listed among modals with "no -r" | applied: *kan, vill, ska, måste* add no -r; *bör* has stem r, *får* the present -r; same fix in `modal-verbs-bare-infinitive` Form |
| A9 | notes | `modal-verbs-bare-infinitive` | minor | fr/es/pt-BR modals take a bare infinitive, so no de/a model for *att* | applied: claim limited to linker periphrases (*avoir à, tener que, ter que* → *måste att*) [I] |
| A10 | notes | `infinitive-with-att` | minor | *börja, sluta, försöka* given as required-att examples and as optional-att verbs | applied: required examples now *lova, glömma, vägra* [I]; the three stay in the optional list |
| A11 | notes | `possessive-determiners` | minor | Spanish has no article + possessive model | applied: claim limited to pt-BR, with its variation noted [I] |
| A12 | notes | `family-vocab` | minor | zh-Hans listed as lacking side-specific kin terms and as having them | applied: zh-Hans removed from the first list |
| A13 | notes | `nine-vowels` (vs phonology) | minor | Notes and phonology give opposite fr predictions for Swedish u | applied: notes now follow phonology ([y], merging u and y) [I] (log row 4) |
| A14 | notes | `soft-k-g-sk` | minor | *rike* given as an inflected hard-k example; it illustrates the unstressed-syllable rule | applied: *rike* moved to the unstressed rule; *bänken*, *säcken* given as inflected examples [I] |
| A15 | notes | `s-passive` | minor | Missing: -s stems keep -es (*läses*) | applied: added to Form and transform items [V, Wikipedia read today]; the conflicting "*läss*" in `passive-forms-advanced` corrected too (log row 6) |
| A16 | notes | `arts-culture-vocab` | minor | roman/novell transfer claims wrong for es and fr | applied: roman transparent for fr, pt-BR; novell a trap for en, es, pt-BR and positive for fr [I] |
| A17 | notes | `retroflex-clusters` | minor | *Karl* a poor rl example; r + l fusion is variable | applied: *Karl* dropped; rl stated as unreliable, no rl example at A1 [V, Wikipedia read today] |
| A18 | phonology | Vowels table, i row | minor | "fricated" not in the cited EUR text | applied: "often diphthongised [ij]" [V, secondary: EUR]; frication [I] |
| A19 | phonology | `question-intonation`, hi | minor | Hindi *kyā* is clause-initial, not final | applied: "clause-initial yes/no particle *kyā* plus a final rise" [I], matching the notes |
| A20 | phonology | `retroflex-clusters`, minimal pairs | minor | *fart* / *fat* not minimal (quantity and quality differ) | applied: *bord* / *bod* leads; *fart* / *fat* marked near-minimal [I]; Scoring example changed to *bod* for *bord* |
| A21 | phonology | `compound-word-accent` (vs notes) | minor | Contradictory transfer predictions in the two files | applied: one [I] prediction per language in both files (log row 5) |
| A22 | frequency | Build step 3 / Checks 4 | minor | *många* PN rows lemmatised as `mången..pn.1` | applied: `mången..pn.1` → *många* in the hand table and in Checks 4 [V-att, reviewer A's check] |
| A23 | frequency | Build step 4, *dom* fold | minor | A form-level fold would merge the noun `dom..nn.1` into the pronoun | applied: fold stated on lemgrams; `dom..nn.1` left untouched |
| A24 | frequency | Sources row 6, SUC 3.0 | minor | CC BY 4.0 applies to the statistics only; the corpus needs a signed licence | applied: row now says so [V, page re-read today by the resolver] |
| A25 | map | Pronunciation inventory notes, Azure [V] | minor | [V] with no traceable source | applied: retagged [V-doc: `docs/languages/sv.md` §4, source S5] with the URL; Azure added to Sources |
| A26 | map | Inventory notes / `nine-vowels` | minor | *u* called a rounded front vowel; it is central | applied: "the rounded front vowels y and ö and the central rounded u" in the inventory notes, table and concepts block |
| A27 | notes | B2–C2 entries | minor | Swedish forms not italicised from about `ha-deletion` on | applied: Swedish (and other target-language) forms in the Form, Use, Pitfalls and Teach and prove fields of B2–C2 italicised by a word-list pass and spot-checked; a few English homographs used as Swedish words (*fast*, *men*) were left plain where context was ambiguous |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | Recognition-only concepts (`spoken-fillers`, `regional-standard-recognition`, `strong-language-awareness`, `multiethnolect-recognition`, `literary-and-archaic-forms`, `colloquial-lexicon`) | major | Recognition only in the notes but not marked in the map, so counted for level-up | applied: the five descriptions now end "recognition only"; level-up counts exclude them until FE-21 (B1 40, C1 23, C2 14; 203 total); grading note lists them; `colloquial-lexicon` keeps a productive use (general slang), stated in its note (log row 2); FE-21 is an owner decision (log row 3) |
| B2 | map | `bli-passive` / `past-participle-forms` | major | Prerequisites run backwards | applied: `past-participle-forms` ← `supine-and-perfect`, `attributive-adjective-indefinite`; `bli-passive` ← `s-passive`, `past-participle-forms`; validate.py passes |
| B3 | notes | `object-pronouns`, `personal-pronouns` vs `written-de-dem` | major | A1 typed items would test the de/dem split deferred to B1 | applied: both notes and the map's grading notes say typed items at A1–A2 accept *dom, de, dem* and *mej/mig, dej/dig, sej/sig*; de/dem choice only from B1 |
| B4 | notes | `vowel-length-and-quantity`, `nine-vowels`, `sj-and-tj-sounds`, `word-stress`, `particle-verb-stress`, `spoken-reduced-forms` | major | Mastery defined by scorer outputs that do not exist | applied: Teach and prove rewritten to forced-choice or constrained items plus Say-it with feedback only, "practice evidence; not counted for level-up (D8)"; the map's "What can be scored automatically" now separates today from once phoneme scoring is built (log row 7) |
| B5 | map | Completeness: `p-segmental-inventory` | major | Clusters, r and v/w/b difficulties named in the contrast notes have no concept | applied: new A1 pronunciation concept `consonant-clusters-and-r` (map table, concepts block, coverage row, contrast-note pointers, notes entry, phonology entry; counts updated: 232 concepts, 24 pronunciation) |
| B6 | frequency | Lessons and feed, A1 core | major | Raw Twitter ranks skew towards news and politics for A1 | applied: Build step 6 (blended rank with the 8 Sidor and SUC 3.0 companions, deferral rule, Kelly/SVALex as internal flags only); A1 rows draw from the blended rank; later steps renumbered |
| B7 | frequency | Build step 7, `sv_forms.tsv` | major | Ambiguous spoken spellings (*ja, de, sen, å, va, dom*) mis-lemmatised by a single mapping | applied: named in Build step 4; `sv_forms.tsv` gets an `ambiguous` flag and candidate lemmas; grader and clip-enrichment rules stated |
| B8 | map | `strong-language-awareness` | major | Same as A2: map not fixed after the note corrected it | applied: see A2 (log row 1) |
| B9 | notes | `gender-neutral-hen` vs A1 pronoun notes | major | B2 concept repeats A1 morphology; register not tested | applied: B2 Teach and prove is now a register-choice task with a context-appropriate choice as productive use; A1 notes mark *hen* as met for recognition, production optional |
| B10 | map | `subjunctive-remnants` | minor | Description ends "recognition only" though *vore* is produced | applied: reordered ("Fixed subjunctives in set phrases recognised; vore ... still produced"); stays counted for level-up |
| B11 | map, notes | `indefinite-pronouns`, `ha-deletion`, `conditional-om-clauses` | minor | Incomplete prerequisites; B1 note teaches B2 past unreal pattern | applied: `inte-placement` added to `indefinite-pronouns`; `subordinate-clause-order` to `ha-deletion`; past unreal removed from the B1 note with a pointer to `unreal-past-conditionals` |
| B12 | notes | `questions-and-inversion`, `clothing-vocab` | minor | A1 items test var/vart and reflexive particle verbs before their A2 concepts | applied: A1 tests *var* only (*vart* as a chunk); *ha på sig*, *ta på sig* labelled fixed chunks until A2 |
| B13 | notes | `relaying-the-main-point`, `expressing-opinion`, `reported-speech-tense`, `summarising-a-short-text`, `informal-go-between` | minor | Clause order cannot be proved without a sentence adverb | applied: each Teach and prove requires *inte* or another sentence adverb in the clause |
| B14 | notes | `spoken-reduced-forms` / `connected-speech-reductions` | minor | Frequent final reductions (silent -t of the definite neuter, *dag*, -ig, *mycket*) unannounced before B1 | applied: added to `spoken-reduced-forms` (notes and phonology) as recognition, silent -t [V, Wikipedia read today], the others [I] |
| B15 | notes | `modal-verbs-bare-infinitive` | minor | *får* + infinitive as have to / get to missing | applied: Use, a pitfall (en, es, pt-BR, fr) and a choose-the-meaning item added [I] |
| B16 | notes | `infinitive-with-att` / `spoken-reduced-forms` | minor | och/att spelling confusion missing | applied: pitfall in both notes and a choose *och*/*att* dictation item [I] |
| B17 | map, notes | `likes-and-dislikes` / `comparative-superlative` | minor | *gärna, hellre, helst* not covered | applied: added to the `comparative-superlative` description and note (Form, Pitfalls, a choose-the-form item) [I] |
| B18 | map, notes | `g-passive`, `passive-forms-advanced` | minor | The *få* passive (fourth type) missing | applied: added for recognition to the description, the note and the g-passive coverage row [V, Wikipedia read today] |
| B19 | map | Completeness check paragraph; A1 placement | minor | Brief §5 is the wrong citation; "scored loosely" contradicts "feedback only" | applied: citation now §1 and §7; placement says feedback only, not scored (D8) |
| B20 | frequency | Targets and bands / Lessons and feed | minor | No explicit level-to-band mapping; "known" undefined | applied: level-to-band table (A1 = 1–2 ... beyond = 8), reach-back rule, "known" = per-lemma mastery with the level's bands as prior |
| B21 | frequency | Lessons and feed, phrasing concepts | minor | No rank source for lexis inside grammar and phrasing concepts; closed sets not pinned | applied: table ordering `particle-verbs`, `verb-noun-collocations`, `idioms`, `verb-and-adjective-prepositions` and others; question words, possessives and demonstratives added to the pinned lists |
| B22 | notes | `s-passive` Sources | minor | Section pointer wrong ("Passive voice" instead of the Verbs introduction) | applied: pointer changed to "Verbs", introductory paragraphs, [V] kept (re-read today) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Wording of `strong-language-awareness` | Name the devil/hell-based curses (*fan, jävla, helvete, skit-*) | "Mainly religious and bodily words; recognition only" | Merged: "mainly devil-, hell- and body-based: fan, jävla, helvete, skit- ... ; recognition only" | Both found the same defect; the merged text keeps A's forms and B's recognition-only marker | resolved |
| 2 | `colloquial-lexicon`: recognition only or productive | Not raised | Either give it a productive use or mark it recognition only | Kept productive: general slang in an informal scene; group-marked words recognition only | The note already allowed production of general slang; marking the whole concept recognition only would drop a real C1 can-do use | resolved |
| 3 | FE-21 exemption for the five recognition-only concepts outside pronunciation | Not raised | Needs FE-21 for B1 (2), C1, C2 | Counts exclude them until the owner decides (B1 40, C1 23, C2 14); added to the map's "Judgement calls to verify" item 11 | STANDARD §2.1: recognition-only concepts count for level-up only after the owner's FE-21 exemption | owner |
| 4 | fr prediction for Swedish *u* (notes vs phonology) | Pick one or state both as [I] variants | Not raised | Notes now follow phonology: fr speakers map *u* to French *u* [y], merging *u* and *y* [I] | Swedish long *u* [ʉː] is a close central rounded vowel and the letter is *u*, so both spelling and sound pull towards [y]; Swedish *o* is the [u]-like vowel | resolved |
| 5 | Compound-accent transfer predictions (notes vs phonology) | Harmonise on one [I] prediction per language | Not raised | en first-part stress (positive), accent 2 flattened; fr last part; es, pt-BR stress shifted to the last part; zh-Hans a tone per syllable; hi equal stress; same text in both files | Follows each language's own compound or word stress pattern; all [I] | resolved |
| 6 | `passive-forms-advanced` gave "*läses* beside *läss*" | -s stems keep -es (*läses*, not *läss*), raised on `s-passive` | Not raised | Both notes now say -s stems keep -es; the short-form example changed to *stärkes*/*stärks* | Wikipedia's Verbs section, read today, names "verbs where the root ends in -s" as an exception to the loss of -e- | resolved |
| 7 | What pronunciation can be scored today (map vs phonology vs notes) | Not raised | Notes promise scorer-based proof that the phonology file says does not exist | Map's scoring paragraph now separates today (transcript matching on real-word pairs) from once phoneme scoring is built; notes say practice evidence, outside level-up (D8) | The phonology Scoring fields are the more careful statement and match owner decision D8 | resolved |
| 8 | `phonology` Vowels, i row: frication of long /iː/ (reviewer A finding A18 left frication as [I]) | Frication not in the cited EUR text; keep it [I] | Not raised | Frication of long /iː, yː/ in younger speakers ("Lidingö-i") now tagged [V] to Wikipedia, Swedish phonology, Diphthongisation, read 2026-12-09; the EUR-backed diphthongisation tag is unchanged | Wikipedia states the frication and names it; A18 was right that EUR does not, and the new tag cites the page that does | resolved |

---

## Evidence pass (sources fetched)

Pass of 2026-12-09 (evidence pass brief). Each tag upgrade below was traced to a passage read in
the fetched page or file (Wikipedia articles were also fetched as raw wikitext and searched);
nothing was upgraded from memory. A V tag on a rule sentence verifies the rule as the source states
it; example words inside the sentence stay unverified unless the source gives them (stated in the
notes file's introduction). Existing V and V-doc tags that cite a fetched source were re-checked and
all held, except the points in the second table. V-doc tags were left as they are. Print sources
(SAG, Holmes and Hinchliffe, Riad, Svenska skrivregler, Kotsinas, SFI syllabi) have no URL and were
not fetched; their [I] tags are unchanged. The brief names a JIPA Swedish illustration by Engstrand
1999; the files cite Engstrand 1990, JIPA 20(1), and that is the record that was looked up.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Engstrand 1990, "Swedish", JIPA 20(1) (article text) | https://doi.org/10.1017/S0025100300004060 | unreachable: Cambridge Core shows the record and a preview only, no readable text; record gives vol. 20 issue 1, pp. 42–44 (Crossref agrees); inventory stays secondary | 2 (page range, title) | 0 | 0 |
| 2 | EURPhon, Swedish (Central) | https://eurphon.info/languages/html?lang_id=26 | fetched 2026-12-09 | 9 | 0 | 0 |
| 3 | PHOIBLE source entry swe_engstrand1990 | https://phoible.org/sources/swe_engstrand1990 | fetched 2026-12-09 (bibliography only, pp. 41–42) | 2 | 0 | 0 |
| 4 | Wikipedia, Swedish phonology (page and raw text) | https://en.wikipedia.org/wiki/Swedish_phonology | fetched 2026-12-09 | 40 | 11 | 2 |
| 5 | Wikipedia, Swedish grammar (page and raw text) | https://en.wikipedia.org/wiki/Swedish_grammar | fetched 2026-12-09 | 60 | 34 | 0 |
| 6 | Wikipedia (sv), Hen (pronomen) | https://sv.wikipedia.org/wiki/Hen_(pronomen) | fetched 2026-12-09 | 5 | 4 | 0 |
| 7 | Språklag (2009:600), riksdagen.se | https://www.riksdagen.se/sv/dokument-och-lagar/dokument/svensk-forfattningssamling/spraklag-2009600_sfs-2009-600/ | fetched 2026-12-09 (sections 4, 7, 9, 11 read) | 4 | 0 | 0 |
| 8 | Språkbanken, Twitter Mix | https://sprakbanken.se/en/resources/twitter | fetched 2026-12-09 (also the DOI https://doi.org/10.23695/r5vp-v013, which resolves to the same resource, and a HEAD request on the file: 228,854,264 bytes, Last-Modified 2025-04-22) | 12 | 0 | 0 |
| 9 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | 5 | 1 | 0 |
| 10 | Språkbanken, SUC 3.0 | https://sprakbanken.se/en/resources/suc3 | fetched 2026-12-09 (the table lists the scrambled corpus and the statistics file as CC-BY-4.0; the body text keeps the individual-licence statement for SUC itself) | 4 | 0 | 0 |
| 11 | Språkbanken, Swedish Kelly list | https://sprakbanken.se/en/resources/kelly | fetched 2026-12-09 | 6 | 0 | 0 |
| 12 | Språkbanken, SVALex | https://sprakbanken.se/en/resources/svalex | fetched 2026-12-09 | 6 | 0 | 2 |
| 13 | Språkbanken, 8 Sidor | https://sprakbanken.se/en/resources/attasidor | fetched 2026-12-09 | 3 | 0 | 0 |
| 14 | Språkbanken, Swedish Wikipedia statistics | https://sprakbanken.se/en/resources/wikipedia-sv | fetched 2026-12-09 | 3 | 0 | 0 |
| 15 | Språkbanken, SALDO | https://sprakbanken.se/en/resources/saldo | fetched 2026-12-09 | 2 | 0 | 0 |
| 16 | ACL Anthology, SVALex paper (LREC 2016) | https://aclanthology.org/L16-1032/ | fetched 2026-12-09 | 4 | 0 | 0 |
| 17 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 (pronunciation-assessment list names sv-SE) | 2 | 0 | 0 |
| 18 | svenska.se | https://svenska.se | fetched 2026-12-09 | 2 | 0 | 1 |
| 19 | Sparv and Stanza licence files | https://raw.githubusercontent.com/spraakbanken/sparv/main/LICENSE and https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE | fetched 2026-12-09 (MIT; Apache 2.0) | 2 | 0 | 0 |
| 20 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 (MIT code, CC-by-sa-4.0 content) | 2 | 0 | 0 |
| 21 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | 4 | 1 | 0 |

Upgrade totals by file: notes 38, phonology 8, map 3, frequency 2 (51). Source rows 9 and 21 are the
two frequency upgrades; row 1 adds a V for the page range in the phonology gate block but is not
counted as an upgrade of an [I]. The Leipzig Corpora page (https://wortschatz.uni-leipzig.de/en/download/Swedish)
was not fetched again: the frequency file already records that it returned an anti-bot challenge.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology | Inventory > Vowels, unstressed vowels | "unstressed *e* in endings is a centralised [ə]" [I] | in Central Standard Swedish unstressed /ɛ/ is a slightly retracted front [ɛ̠], not central [ə]; a true schwa only in the voiced release of a voiced consonant; [ə] is common in Southern Swedish [V] | Wikipedia, Swedish phonology, Vowels |
| 2 | phonology | Inventory > Main allophonic rules, dental place | "/t d n s l/ are dental" (EUR, unqualified) | EUR claim kept and qualified: /t, l/ dental, /n, d, s/ dental or alveolar, dental /n, d/ predominant in Central Standard Swedish [V] | Wikipedia, Swedish phonology, Consonants |
| 3 | map | Vocabulary targets, SVALex row | level range "A1–C1" | "six CEFR levels", as the page states; the page names a1, b2 and c1 columns as examples and no c2 column; the old range was not on the page | https://sprakbanken.se/en/resources/svalex |
| 4 | map | Vocabulary targets, SweLLex row | level range "A1–C1" | "six CEFR levels", the SVALex page saying both resources report across six levels | https://sprakbanken.se/en/resources/svalex |
| 5 | map | Orthography; Reference descriptions (SAOL); Sources | SAOL "14th edition, 2015, published online at svenska.se" with the edition-year tagged [I] | 14th edition published April 2015 [V]; svenska.se serves SAOL but shows no edition number and marks its SAOL entry "Publicerad: 2026", so that the online text is the 14th edition is not verified | https://sv.wikipedia.org/wiki/Hen_(pronomen); https://svenska.se |
| 6 | notes | `predicative-adjective-agreement`, Form | "After *är*/*blir*" with one [I] | rule upgraded to V for *är*; the tag states that the article does not mention *blir* | Wikipedia, Swedish grammar, Strong inflection |

No existing V tag had to be downgraded to [I]. Row 6 is a caveat on a new tag, not a contradiction
(not counted in `evidence_claims_corrected`, which is 5: rows 1 to 5).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 6 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (60 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-sv-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `sv.md:69` | [V Wikipedia Hen (pronomen), sv.wikipedia.org, read 2026-12-… | hold | sv.wikipedia Hen raw: 'fjortonde upplagan ... utgavs i april 2015' |
| 9 | `notes/sv.md:15` | [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12… | hold | Swedish grammar raw: masculine and feminine merged into common gender |
| 10 | `notes/sv.md:21` | [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12… | hold | raw: definite singular -en/-n common, -et/-t neuter |
| 33 | `notes/sv.md:458` | [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12… | hold | raw: *Det stora ordet* |
| 42 | `notes/sv.md:831` | [V Wikipedia Swedish grammar, en.wikipedia.org, read 2026-12… | hold | raw: Fundament, finite verb, subject if not fundament |
| 51 | `phonology/sv.md:83` | [V Wikipedia Swedish phonology, en.wikipedia.org, read 2026-… | hold | Swedish phonology raw: 'unaspirated when preceded by /s/ within the same morpheme' |
