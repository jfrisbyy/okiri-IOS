# French (fr): reviews and disagreement log

```gate
language: fr
reviewer_a: reviewA:fr workflow agent 2026-12-09
reviewer_b: reviewB:fr workflow agent 2026-12-09
independent: yes
findings_a: 19
findings_b: 26
applied: 37
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 9
evidence_sources_unreachable: 1
evidence_tags_upgraded: 6
evidence_claims_corrected: 4
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviews of the four French curriculum files (`docs/curriculum/fr.md`,
`notes/fr.md`, `phonology/fr.md`, `frequency/fr.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

**The French map is special.** Ids, names, categories, levels and prerequisites belong to
`ios/Okiri/Models/ConceptTaxonomy.swift`; `fr.md` is a generated copy (C1-fr). No finding was
applied by changing a concept, a level or a prerequisite. Every finding that needs such a change
is `owner`, has its interim part applied in the notes or phonology file, and is a numbered call
in the map's "Judgement calls to verify" (calls 4 and 9–13).

**What the resolver checked today (2026-12-09)** [V]:
- Wikipedia "French grammar", raw wikitext
  (https://en.wikipedia.org/w/index.php?title=French_grammar&action=raw): §Existential clauses
  (il y a invariable 3sg, also "ago", informal [ja]); §Prepositions ("placed in front of a
  noun"); §Articles and determiners (no generic-use content, confirming A1); §Nouns (Number)
  ("often take the ending -x"); §Question formation (*n'est-ce pas*).
- Wikipedia "French phonology", raw wikitext
  (https://en.wikipedia.org/w/index.php?title=French_phonology&action=raw): /œ̃/ only "some
  dialects", merged in Paris and mainly in northern France, no mention of Belgium for it
  (confirming A3); the /a/–/ɑ/ discussion is about France (A4); §Emphatic stress, "first
  consonant-initial syllable", with the vowel-initial rule, citing Tranel 1987 (A9); §Schwa,
  *dis-le* [di.ˈlø] (A7).
- `docs/vocabulary-frequency-plan.md` parameter table: `preTeachWordsPerClip` 3 and
  `preTeachMaxLevel` A1 are proposed parameters (B14) [V-doc].

Outcome counts: 45 findings (19 + 26); 37 applied, 8 owner, 0 rejected. Each `owner` finding had
its safe interim part applied; the decision itself is the owner's. Acceptance C1–C6 pass after
the resolution (`python3 ios/tools/languages/acceptance.py --lang fr -v`); `validate.py` passes.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `definite-articles` Sources | major | False [V]: WP §Articles and determiners says nothing on generic use after *aimer*, languages or days; only the two genders are supported (§Nouns, Gender). | applied (two genders [V]; generic uses [I]; resolver re-read the section) |
| A2 | notes | `c-est-il-y-a`, `basic-prepositions` Sources | major | [V] given for sections marked "heading seen" or "not read in detail". | applied (resolver read both sections today; tags now [V] with URL and date, qualifiers removed; il y a = "ago" and [ja] added) |
| A3 | phonology | Inventory, nasal table /œ̃/ row; Varieties (Belgium) | major | False [V WP-phon]: WP says only "some dialects" keep /œ̃/; it names neither Belgium nor the south. | applied (WP quoted exactly; Belgium and the south tagged [I] in both places) |
| A4 | phonology | Varieties (Quebec); `regional-accents` Minimal pairs | major | False [V WP-phon]: WP discusses /a/–/ɑ/ only for France; nothing on Quebec /a/–/ɑ/. | applied (Quebec retagged [I]; *patte*/*pâte* tagged [V WP-phon] for France, word-final stressed syllables) |
| A5 | phonology | `guttural-r` Target | minor | Over-attribution to JIPA p. 75: no context, no *très*, no acceptance policy there. | applied (tags split: JIPA quotes; [χ] after voiceless obstruents [I]; grader policy [I]) |
| A6 | phonology, notes | Sound and spelling (*ill*); notes `sound-spelling-patterns` | minor | Exceptions *ville*, *mille* listed against the vowel + *ill* rule; consonant + *ill* /ij/ missing. | applied (two rules in both files: vowel + ill /j/; consonant + ill /ij/, except ville, mille, tranquille /il/) |
| A7 | phonology | `e-muet` Target | minor | "Never the stressed group-final vowel" contradicts WP §Schwa (*dis-le* [di.ˈlø]). | applied (reworded, imperative + *le* case added with [V WP-phon §Schwa]) |
| A8 | phonology | Sound and spelling (homophones) vs Inventory | minor | "*ses*, *sait*, *c'est*, *ces* sound alike for most speakers" contradicts the JIPA *ses*/*sait* pair. | applied (contrast kept by many in final open syllables [V JIPA]; merged by others and in the south [V WP-phon]; grader lenient) |
| A9 | phonology, notes | Prosody (Focus and emphasis); notes `rhythm-and-stress`, `expressive-intonation` | minor | Emphatic accent is on the first consonant-initial syllable, not "the first syllable". | applied (rule with the vowel-initial cases, [V WP-phon §Emphatic stress, citing Tranel 1987], in all three places) |
| A10 | notes | `everyday-connectors` Pitfalls | minor | es *por qué*/*porque* and pt-BR *por que*/*porque* are kept apart in writing; the stated reason is wrong. | applied (reworded as suggested, [I]) |
| A11 | notes | `group-task-language` Pitfalls | minor | Asterisk on the correct *je suis d'accord avec*. | applied (asterisk removed; the same misuse in `polite-disagreement` also fixed) |
| A12 | notes | `silent-final-consonants` Form | minor | r of "-er nouns" said silent; fails for *mer*, *fer*, *cher*, *hier*, *hiver*. | applied (-ier and most polysyllabic -er silent; monosyllables and some others pronounced, [I]) |
| A13 | notes | `questions` Pitfalls | minor | Simple noun-subject inversion is grammatical after *où*, *quand*, *comment*, *que*; the error is only in yes/no questions and after *pourquoi*. | applied (narrowed, [I]) |
| A14 | notes | `present-er-verbs` Form | minor | *paie/paye* implies an optional y → i for all -yer verbs; obligatory for -oyer/-uyer. | applied (-ayer both; -oyer/-uyer y → i, [I]) |
| A15 | notes | `plurals` Form | minor | -eu/-au exceptions (*bleus*, *pneus*, *landaus*, *sarraus*) missing; WP says "often". | applied (exceptions added [I]; wording "often" aligned with the [V] source, re-read today) |
| A16 | notes | `countries-prepositions` Form | minor | "From" rule misses *d'* with vowel-initial masculine countries (*d'Iran*). | applied |
| A17 | notes | `near-future`, `imperative-with-pronouns`, `possessive-pronouns` | minor | Constructed French clauses (*je vais le faire*, *lève-toi / ne te lève pas*, *c'est à moi*). | applied (replaced by labels) |
| A18 | notes | `rhythm-and-stress` Use | minor | Untagged empirical claim on intelligibility. | applied (softened, tagged *(judgement)* [I]) |
| A19 | frequency | Sources, "Why Lexique 4.15", point 4 | minor | Untagged comparison "1.7M for some other languages' subtitle lists". | applied (comparison deleted) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map, phonology | `p-segmental-inventory`; contrast notes; phonology Common errors | major | No concept covers well-known consonant difficulties (es b/v, /z/, /ʒ/; zh-Hans aspiration vs voicing, v → [w]; hi v/w; en aspiration; pt-BR palatalisation, final l). | owner (new `consonant-contrasts` proposed in judgement call 4; interim: contrast notes for all five languages, coverage-row note, phonology `sound-spelling-patterns` errors and JIPA minimal pairs *vous*/*boue*, *zoo*/*sous*, *pou*/*boue*) |
| B2 | map, notes | Judgement call 4 (`h-aspire`); `elision`, `liaison` | major | Proposed level A2/B1 is later than the A1 concepts it blocks. | owner (call 4 now proposes A1 with prerequisites `elision`, `liaison`; interim: h aspiré items in both Teach and prove fields; word list in phonology §Sound and spelling) |
| B3 | map, notes | `vowel-contrasts` (A2) | major | /y/–/u/ is needed at A1 (*tu*, *rue*, letter *u*). | owner (re-level to A1 proposed in call 4, id unchanged; interim: Say-it practice slice *tu*/*tout* in `subject-pronouns`) |
| B4 | notes | `common-verbs` (A1) | major | A1 proof needs present paradigms taught only at A2 or by no concept. | applied (A1 proof limited to infinitive after a modal/aller or je/il chunk; full paradigms assigned to `present-ir-re-verbs`) |
| B5 | notes | `negation` vs `de-after-negation`, `negation-beyond-pas` | major | A1 note teaches the forms owned by A2 and B1 concepts. | applied (A1: ne… pas, *pas de* as a chunk; jamais/plus recognition only; only ne… pas counts) |
| B6 | map | Prerequisites of `subjunctive-intro`, `conditionnel-present`, `plus-que-parfait` | major | Notes depend on concepts that are not prerequisites. | owner (judgement call 9; Swift owns prerequisites) |
| B7 | map | Prerequisites of `liaison`, `passe-simple`, `adjective-position-meaning`, `everyday-connectors` | minor | Prerequisites with no teaching dependency; real ones missing. | owner (judgement call 10) |
| B8 | notes | `french-varieties` (C1), `rare-and-literary-lexicon` (C2) | major | Recognition-only proofs on concepts that count for level-up. | owner (`french-varieties`: productive proof defined, applied; `rare-and-literary-lexicon`: interim productive slice, recognitionOnlyIds choice is judgement call 11) |
| B9 | notes | `questions`, `negation` | major | Contradicting *si* missing; *n'est-ce pas* missing. | applied (*si* in Form, choose-the-answer item, en/es/pt-BR pitfalls [I]; *n'est-ce pas* [V] §Question formation, read today) |
| B10 | notes | `numbers-time` | major | Ordinals missing (premier, -ième, deuxième/second, 1er/2e, floors, centuries). | applied (Form, pitfalls, transform and listening items, write-out rule for 1er/2e) |
| B11 | notes | `quantity-expressions`, `days-months-seasons` | minor | *tout*/*tous*/*toute*/*toutes* chunks unavoidable at A1–A2, taught only at B2. | applied (chunks in both, pointer to `indefinite-pronouns`, *tous* /tus/ flagged) |
| B12 | notes vs frequency | Vocabulary notes ("Top ~N band") | major | Notes put A1 clothing and jobs in band 4 and use rank figures instead of band numbers. | applied (every vocabulary Form now cites the band numbers of frequency/fr.md §Lessons and feed, [V-doc]) |
| B13 | frequency | Build step 9 (spoken particles) | minor | Particles routed to `argot-and-familiar-speech` (C1) instead of `spoken-fillers` (B1). | applied |
| B14 | frequency | Lessons and feed (`preTeachWordsPerClip`) | minor | Cited as in config.ts, but only proposed; `preTeachMaxLevel` A1 omitted. | applied (retagged as proposed; A1 limit stated) |
| B15 | frequency | Targets and bands / Lessons and feed | minor | No level-to-band-number mapping; no rule for band 8. | applied (band-number column; general rule L+1 for survival words; band-8 cap via `book_rank` top 20,000 [I, owner may change]) |
| B16 | frequency | Checks (coverage script) | minor | [V computed] figures come from a scratch script not in the repository. | owner (method stated in full in the file; committing a tool under `ios/tools/frequency/` is outside the curriculum files: judgement call 13) |
| B17 | phonology, notes | `nasal-vowels`; Accent page *un* /œ̃/ | minor | Two models for *un* (/ɛ̃/ in lessons, /œ̃/ on the Accent page). | owner (judgement call 12; interim note in both files: both accepted, Accent page value described as conservative) |
| B18 | notes | `false-friends` (B1) | major | Shared id is keyed by native language, but the proof is English-only. | applied (sets for en, es, pt-BR as labels [I]; zh-Hans/hi English-loan set with reason; proof restated per native language) |
| B19 | notes | Invented French strings in pitfalls (body-vocab, avoir-expressions, near-future, etre-en-train-de, si-clauses-past, passive-voice, causative-faire, reported-questions, cleft-and-dislocation, impersonal-expressions) | minor | Multi-word invented error sentences break the ground rules. | applied (replaced by labels or single erroneous forms; *gerund-en-participle* duplicate also fixed) |
| B20 | notes | `dropped-ne-in-speech` (A2) | minor | Productive use (restoring ne) proves A1 `negation`. | applied (proving use is now a listening item; transform is practice) |
| B21 | notes | `subjunctive-after-emotion`, `expressing-opinion`, `subjunctive-vs-indicative` | minor | Same items credit three concepts. | applied (ownership stated in each entry) |
| B22 | notes, phonology | `liaison`, `liaison-rules` | minor | [s]-for-[z] pitfall wrongly applied to pt-BR; pt-BR palatalisation risk missing. | applied (pitfall limited to es in all four places; pt-BR [tʃ dʒ] risk added [I]) |
| B23 | notes | `c-est-il-y-a`, `numbers-time`, `group-task-language`, `quantity-expressions` | minor | Implausible or self-contradicting pitfalls; dangling "return note". | applied (attested-type errors [I]; date-order point; asterisk removed; reference replaced) |
| B24 | notes, map | `liaison` / `linking-and-enchainement` | minor | Enchaînement needed for A1 listening but placed at B2 only. | applied (A1 recognition slice in `liaison`; coverage row p-connected-speech notes it) |
| B25 | map | Completeness checklist notes; `g-word-order-clauses` | minor | Untagged coverage notes; word-order row omits `questions`, `stylistic-inversion`. | applied (tags added; both ids added; judgement call 6 closed) |
| B26 | map | Contrast notes (hi, zh-Hans) | minor | Grammar pitfalls recorded in the notes missing from the map (hi dative experiencer and ergative agreement; zh-Hans pronoun omission and 了). | applied (one-line notes keyed to ids, [I]) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Consonant contrasts (B1) | Not raised; called the map's linguistic content accurate | A gap: no concept for b/v, s/z, ʃ/ʒ, aspiration, v/w | Interim content applied; new concept `consonant-contrasts` proposed (map call 4) | Not a contradiction: A judged accuracy, B coverage. A new id belongs to the Swift file | owner |
| 2 | `h-aspire` level (B2) | Not raised | A1, with `elision` and `liaison` | Proposal changed to A1; interim items in `elision`, `liaison` (map call 4) | New concept and level are Swift-owned | owner |
| 3 | `vowel-contrasts` level (B3) | Not raised | Re-level to A1 | Re-level proposed (map call 4); Say-it slice in `subject-pronouns` meanwhile | Levels are Swift-owned (D2 move needs the owner) | owner |
| 4 | Missing prerequisites (B6) | Not raised | Add four prerequisites | Listed as map call 9 | Prerequisites are Swift-owned | owner |
| 5 | Prerequisites without dependency (B7) | Not raised | Replace four prerequisite sets | Listed as map call 10 | Prerequisites are Swift-owned | owner |
| 6 | `rare-and-literary-lexicon` recognition only (B8) | Not raised | Mark recognition only or define a productive use | Interim productive slice applied; recognitionOnlyIds choice is map call 11; `french-varieties` fixed without owner | The map description says "recognised rather than produced", so a productive proof contradicts it; FE-21 is the owner's | owner |
| 7 | Model for *un* (B17) | A checked the nasal inventory and found the JIPA facts accurate | Two models for the same A1 word | Both accepted meanwhile; owner picks one (map call 12) | A teaching-model choice, not a fact; Accent page is in `ResourcesData.swift`, outside the curriculum files | owner |
| 8 | Coverage script (B16) | Recomputed coverage independently and confirmed the figures | Script is not in the repository, so not reproducible | Method stated in full; committing a script is map call 13 | Both right: the figures reproduce (A), but the repository should hold the tool (B); `ios/tools/` is outside this task's files | owner |
| 9 | Frequency file overall | One finding only (A19); "very good shape" | Four findings (B13–B16) | All five applied | No conflict: A checked numbers and licence, B checked routing to concepts and the band scheme | resolved |
| 10 | Asterisk on *je suis d'accord avec* | A11 | B23 (same point) | Applied once, also in `polite-disagreement` | Both reviewers agree | resolved |
| 11 | Invented French strings | A17: three short clauses (near-future, imperative, possessive) | B19: ten pitfall sentences | All thirteen replaced by labels | Same ground rule, different entries; no overlap in conflict | resolved |
| 12 | Map completeness | Map accurate; C1/C2 pass | Gaps (consonants, h aspiré, *si*, ordinals) | Gaps closed in notes where no new id is needed (*si*, ordinals); new ids to owner (rows 1–2) | C2 checks domain mapping, which passes; B's gaps are below the domain level | resolved |
| 13 | Devoiced [χ] context (A5 outcome) | A5: [χ] after voiceless obstruents tagged [I] | Not raised | Evidence pass: WP French phonology says "before or after a voiceless obstruent or at the end of a sentence"; phonology `guttural-r` corrected and tagged [V] | The earlier [I] wording ("after") was narrower than the source; the examples *très*, *quatre* stay [I] | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 under `docs/languages/STANDARD.md` ground rules: each external source the
French files cite was fetched and read, and tags changed only where a passage supports the claim.
`fr.md` (the map) was not changed: it has no external source other than the CEFR Companion Volume
(unreachable), and its ids, names, categories, levels and prerequisites belong to
`ConceptTaxonomy.swift`. The existing [V] tags that cite the fetched sources were re-checked (the
section-level [V] tags of `notes/fr.md` against the French grammar page, the [V JIPA] and [V WP-phon]
tags of `phonology/fr.md`, the licence and size facts in `frequency/fr.md`); those that held are
unchanged and not counted as upgrades.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Fougeron & Smith 1993, "French", *JIPA* 23(2) 73-76 | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E2BC8B1DD975FE4B272B088B8345B933/S0025100300004874a.pdf/div-class-title-french-div.pdf | fetched 2026-12-09 (PDF saved, text layer read with pdftotext; the page-fetch summary could not read it) | inventory counts (11 oral, 3 nasal, 17 consonants plus /ŋ/, 3 approximants), key words, mid-vowel contrast, length, rhotic, /w ɥ j/, enchaînement, liaison, prosody, abstract quotation | 0 | 2 (see below) |
| 2 | Wikipedia, French phonology (raw wikitext) | https://en.wikipedia.org/w/index.php?title=French_phonology&action=raw | fetched 2026-12-09 | 13 oral and 4 nasal vowels, /œ̃/, ses/sait and southern France, Belgium /o ɔ/, rhotic and [χ], lengthening, intonation, emphatic stress, Quebec vowels, [æ̃] (Wells) | 1 ([χ] context) | 1 (Quebec affrication downgraded) |
| 3 | Wikipedia, Liaison (French) (raw wikitext) | https://en.wikipedia.org/w/index.php?title=Liaison_(French)&action=raw | fetched 2026-12-09 | mandatory, impossible, optional, *h aspiré*, *héros*, *onze*, imperative + *en*/*y*, consonant list, enchaînement | 1 ([ʁ] and [p] liaison) | 1 (enchaînement scope) |
| 4 | Wikipedia, French grammar (raw wikitext) | https://en.wikipedia.org/w/index.php?title=French_grammar&action=raw | fetched 2026-12-09 | all 28 bare [V] tags of `notes/fr.md` (nouns, number, articles, adjectives and BAGS, negation, word order and pronoun order, question formation, existential clauses, prepositions, verbs) | 2 (-t- insertion and formality; *beau*/*bel*) | 0 |
| 5 | Lexique 4 homepage (licence, size, citation) | https://www.lexique.org/ | fetched 2026-12-09 | "Lexique est distribuée sous une licence CC BY-SA 4.0", 316M words, version 4.15, New et al. 2026 citation | 0 (already [V]; `licence_checked` kept) | 0 |
| 6 | Lexique415.zip (README, CC.BY.SA.txt, data) | https://www.lexique.org/databases/Lexique/Lexique415.zip | fetched 2026-12-09 (44,086,774 bytes) | sha256 of zip and of `Lexique4.15.txt` match the gate block; 34,029,308 bytes; 189,863 rows, 170,783 distinct forms, 37 columns; README "CC BY SA40.0" and "316M-word subtitle corpus ... 190,000 French word forms"; licence file Section 4 | 0 (already [V]) | 0 |
| 7 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | licence identity; Adapted Material definition; Section 4 "all or a substantial portion" | 0 (already [V]) | 0 |
| 8 | FLELex download page | https://cental.uclouvain.be/cefrlex/flelex/download/ | fetched 2026-12-09 (first attempt 503, second fetch succeeded) | CC BY-NC-SA 4.0; 14,236 lemmas (TreeTagger versions), 17,871 (CRF Tagger) | 1 (lemma counts, were [V-doc]) | 0 |
| 9 | FrequencyWords (hermitdave) README and `fr_full.txt` | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ; .../content/2018/fr/fr_full.txt | fetched 2026-12-09 | "MIT License for code. CC-by-sa-4.0 for content"; file 10,161,151 bytes; 834,768 lines | 1 (line count, was [V-doc]) | 0 |
| 10 | CEFR Companion Volume | https://rm.coe.int/16809ea0d4 | unreachable: HTTP 403 Forbidden from WebFetch and from a plain `curl`; not retried by other means | map level claims, `can-do.md` paraphrases | 0 | 0 |

Not re-fetched: Lexique 3.83, wordfreq, Leipzig Corpora and Lonsdale & Le Bras rows of the frequency
source table (no URL cited; their tags stay [V-doc] or "not verified at the source").

Upgrade detail: (1) `phonology` `guttural-r`, [χ] before or after a voiceless obstruent or at the end of
a sentence; (2) `phonology` `liaison`, [ʁ] from *-er* and [p] only after *trop*, *beaucoup*; (3) `notes`
`questions`, -t- insertion and register ranking; (4) `notes` `common-adjectives`, *beau*/*bel*; (5)
`frequency` FrequencyWords 834,768 lines; (6) `frequency` FLELex lemma counts.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| E1 | phonology | Inventory, oral vowels, Length | "Vowels are lengthened before /ʁ/ [V JIPA p. 75]" | "often lengthened" (JIPA: "Vowels are often lengthened before this segment") | JIPA p. 75 |
| E2 | phonology | Connected speech, Enchaînement | "It happens across most word boundaries within an utterance [V WP-liaison]" | liaison consonants and pronounced final consonants before a vowel-initial word (*cher ami*) are resyllabified; the extent is [I] | WP Liaison (French), "Realization of liaison" |
| E3 | phonology | Varieties, Quebec | "/t d/ affricated to [ts dz] before /i y/" inside a [V WP-phon] sentence | split: /ɛ̃/ → [ẽ], /ɑ̃/ → [ã] stay [V]; affrication rule [I] (the page transcribes only *petit* [pə.t͡si]) | WP French phonology, "Close vowels", "Nasal vowels" |
| E4 | phonology | `nasal-vowels` Target | "No nasal consonant follows the vowel [V JIPA p. 74]" | [I] (JIPA p. 74 says nothing on a following nasal consonant) | JIPA p. 74 |

Also: `guttural-r` [χ] context was narrower than the source ("after"); corrected as upgrade (1) and
logged as disagreement-log row 13.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (7 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-fr-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 2 | `phonology/fr.md:221` | [V WP Liaison (French), en.wikipedia.org/wiki/Liaison_(Frenc… | hold | Liaison (French) raw: enchaînement for pronounced final consonants, *cher ami* |
| 3 | `phonology/fr.md:225` | [V WP Liaison (French), en.wikipedia.org/wiki/Liaison_(Frenc… | hold | Liaison (French) raw: [p] only after *trop*, *beaucoup*; -er liaison /ʁ/ |
| 4 | `phonology/fr.md:297` | [V WP French phonology, en.wikipedia.org/wiki/French_phonolo… | hold | French phonology raw: [χ] 'before or after a voiceless obstruent or at the end of a sentence' |
| 5 | `frequency/fr.md:46` | [V computed: `wc -l` of the file fetched 2026-12-09, matchin… | hold | fr_full.txt re-downloaded: 834,768 lines |
| 6 | `frequency/fr.md:47` | [V cental.uclouvain.be/cefrlex/flelex/download/, read 2026-1… | hold | FLELex download page: 14,236 / 17,871 lemmas, CC BY-NC-SA 4.0 |
