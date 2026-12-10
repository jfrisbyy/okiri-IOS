# Finnish (fi): reviews and disagreement log

```gate
language: fi
reviewer_a: reviewA:fi workflow agent 2026-12-09
reviewer_b: reviewB:fi workflow agent 2026-12-09
independent: yes
findings_a: 23
findings_b: 26
applied: 48
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 5
evidence_tags_upgraded: 32
evidence_claims_corrected: 1
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviewer passes over the four Finnish files (`docs/curriculum/fi.md`,
`docs/curriculum/notes/fi.md`, `docs/curriculum/phonology/fi.md`,
`docs/curriculum/frequency/fi.md`), under `docs/languages/STANDARD.md` §2.6. Reviewer A read
for linguistic accuracy and evidence honesty, reviewer B for pedagogy and completeness; neither
saw the other's findings. The resolver (a third workflow agent, 2026-12-09) judged every finding
on its merits, applied the ones it accepted to the four files, and logged below every point where
the reviewers disagree, every fix that departs from the reviewer's suggestion, and the one owner
item. No finding was rejected outright. No concept id was renamed, removed or added; one concept
(`adverbs-sti`) was re-levelled from B1 to A2 with its id unchanged. `validate.py` and the
acceptance checks C1–C6 pass after the changes.

**What the resolver checked itself on 2026-12-09.** The taajuussanasto9996 README
(https://www.kielipankki.fi/download/taajuussanasto9996/README.txt: "License: CC BY-ND-NC 1.0",
"the most common 9996 lemmas", "compiled in 2004 from a source material containing 43,999,826
words") [V]; the YKI article (https://en.wikipedia.org/wiki/YKI_test: six levels matching CEFR,
B1 = 3) [V]; the Kotus open-data URL cited in the map, which returned Kotus's "page not found"
page [V]; the sha256 of the pinned `fi_full.txt` (matches the gate block) and the form ranks of
*paska* 469, *helvetti* 578, *vittu* 709, *jumalauta* 1,840, *saatana* 2,080, *perkele* 2,422,
*anna* 89, *mökki* 11,962 and *sauna* 39,046 [V computed]. The linguistic corrections (potential
connegative, plural total object, *tääl*/*siel*, *onks*, and so on) are applied as [I]: the
resolver agrees with the reviewer from its own knowledge but did not read a grammar today.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `potential-mood-recognition` | major | Negative potential given as *ei mene*, which is the present indicative; it is *ei menne* | applied: Form now gives *ei menne* (connegative of the potential) [I] |
| A2 | map | `object-cases` (A2 table and concepts block) | major | Total object described as "-n (no ending in the plural)"; the plural total object takes -t, as the notes say | applied: "-n in the singular and -t in the plural" in both places |
| A3 | notes | `spoken-finnish-reductions` | major | *tääl* and *siel* listed as dropping final -i; they drop -ä/-a, as the phonology file says | applied: split into final -i (*kaks*, *yks*) and final -a/-ä after -ll- (*tääl*, *siel*) |
| A4 | notes | whole file (Form, Use, Pitfalls) | major | Most claims untagged; a [V] on a Sources line does not cover per-language pitfalls | applied: header states the scope of a Sources-line [V] and that untagged Form/Use/Pitfalls statements are [I]; all 210 untagged Pitfalls fields now end in [I] |
| A5 | notes | 28 Sources lines citing a Wikipedia heading as [V] | major | A section heading verifies no forms; [V] in name only | applied: 26 heading-only citations downgraded to [I] ("section seen; forms not verified there"); `outer-local-cases` keeps [V] only for the case-table endings; `zero-person` keeps [V] on reviewer A's own check; the *toista* numerals line keeps [V] on reviewer B's check (see log D1) |
| A6 | phonology | `assimilation-across-words` (Target) | major | n + l, r, m assimilation tagged [V WP; V KORP], but neither source states it | applied: n + l/r/m now [I] (Karlsson 1982 or ISK to verify); [V WP] kept only for the dialectal *mu* + *vaimo* example and [V KORP] for [ŋ]/[m]/[ɱ] (see log D2) |
| A7 | map, notes | `agent-participle` | major | Notes widen the map's scope to speech without fixing the map or logging it; dangling "return report" reference | applied: map description now "in writing, fixed phrases and short spoken forms (mun tekemä)", two-track rule 3 notes the exception; dangling reference replaced by a pointer to this log |
| A8 | map | Sources: taajuussanasto9996, Kotus open data, YKI | minor | "[V, via search result]" is not a source actually read | applied: taajuussanasto README and YKI article read today, tagged [V, read 2026-12-09], lexicon size added; Kotus page returned "page not found", so its CC BY 4.0 claim is now [I]; Migri page now [I] |
| A9 | frequency | Sources row 11 (taajuussanasto9996) | minor | Size missing; it is a lemma list (9,996 lemmas from 43,999,826 words, 2004), the only lemma-level cross-check | applied: size and "already lemmatised" filled in [V README]; added to Checks as the lemma-level sanity check for the top-1,000 overlap, internal only (ND, NC) |
| A10 | phonology | Connected speech 5 (*-ks*) | minor | *onks* derived from *-ko* + *se*; it is *-ko* + the clitic *-s* (*onkos* > *onks*) | applied in phonology [I]; the notes entry `spoken-finnish-reductions` gives the same derivation |
| A11 | map | `compound-nouns` | minor | "the first part is often a genitive" points the wrong way and invites over-generation | applied: "usually in the basic form, sometimes a genitive (kaupungintalo)" in map and notes |
| A12 | map | `partitive-singular` | minor | "with haluta" implies *haluta* governs the partitive | applied: *haluta* removed from the description |
| A13 | notes | `colors-vocab` | minor | "Most colour words are -nen adjectives" is false for the list given | applied: "Several basic colour words (punainen, sininen, keltainen, valkoinen) are -nen adjectives" [I] |
| A14 | notes | `subordinators-etta-kun-koska-jos` | minor | "A comma always precedes the subordinator" is wrong for sentence-initial clauses | applied: comma separates the clauses; before the subordinator when the clause follows, after the clause when it comes first [I] |
| A15 | notes | `partitive-plural` (Use) | minor | *paljon*/*monta* rule muddled | applied: *monta* + singular partitive; *paljon* + singular partitive with mass nouns, plural partitive with countables [I] |
| A16 | notes | `participles-as-adjectives-basic` | minor | "-ttava/-ttävä (syötävä)" contradicts its own example | applied: "-(t)tava/-(t)tävä, single t after a long vowel or diphthong stem (syötävä, luettava)" [I] |
| A17 | notes | `describing-people`, `possession-minulla-on`, `object-cases` error examples | minor | Invented target-language clauses used as error examples | applied: replaced by labelled descriptions of the error (nominative where the partitive is needed; adjective + plural noun after *on* instead of the adessive pattern) (see log D3) |
| A18 | notes, phonology | `alphabet-and-spelling-aloud` | minor | The two files give different letter and symbol lists (w missing; @ named differently) | applied: one list in both files: *kaksoisvee* added, @ as *ät* or *at-merkki* (also *miukumauku*), all [I] pending Kielitoimiston ohjepankki |
| A19 | map | `quantity-in-endings` | minor | Map scope (illative, plural) disagrees with the phonology notes (illative, partitive, passive) | applied: map now "(illative, partitive, passive)" |
| A20 | map | `ma-infinitive-forms` vs `matta-and-maton` | minor | *-matta* taught in two concepts | applied: removed from the B1 description and notes; owned by `matta-and-maton` (B2) |
| A21 | notes | `literary-and-archaic-forms` | minor | Third-person imperative (*olkoon*) is current in formal Finnish, not archaic | applied: relabelled "current in formal modern Finnish (legal texts, fixed expressions), otherwise literary" [I] |
| A22 | notes | `zero-person` (Pitfalls) | minor | "fr speakers se for on" cannot be parsed | applied: "fr speakers render French on with the Finnish passive or with me where the zero person is expected" [I] |
| A23 | frequency | Build steps 3 and 4 (*anna*) | minor | Step 3 gives the whole count to *antaa*, step 4 splits it; *anna* is also a first name | applied: one rule, split by the running-text ratio (name vs imperative); step 3 sentence replaced, step 4 lists the name reading |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | frequency | Build step 8 / Lessons (vulgar lemmas) | major | No vulgar, teaching_hold or situational flag, yet swear words sit in bands 1–2 and A1 orders straight from the rank list | applied: Build step 3 adds `vulgar` (the six forms, ranks re-computed by the resolver [V computed]), `teaching_hold` (the genre words) and `situational`; Lessons says vulgar lemmas are never taught, pre-taught or badged and are reached only through `strong-language-awareness`; build test added |
| B2 | frequency | Targets and bands / Lessons and feed | major | No band-ownership table, learner's band undefined, A1 concepts reach band 5, no lemma-to-concept method, no item counts, §3.3/§3.7 misread | applied: §3.7-style ownership table (A1 bands 1–2 … C2 band 7), learner's band defined, out-of-band items flagged situational, reviewed LLM-drafted lemma-to-concept table with 15–40 items per concept, core-words track and the vocabulary gate (`vocabLevelGateShare` 0.8) quoted correctly |
| B3 | notes | vocabulary entries (Form) | major | Notes number bands differently from the frequency plan (band 1 = top 1,000 vs ranks 1–500) | applied: every vocabulary Form now cites the frequency plan's bands with its numbering; the notes header gives the band edges and names the frequency plan as the single source |
| B4 | map | recognition-only descriptions and grading notes | major | Only `potential-mood-recognition` ends with "recognition only" though the notes treat many more that way | applied: the descriptions of `possessive-suffix-recognition`, `rare-cases-recognition`, `literary-and-archaic-forms`, `dialect-awareness`, `strong-language-awareness` (strong words), `connected-speech-reductions`, `boundary-gemination`, `assimilation-across-words`, `dialect-pronunciation` and `regional-accents` now end with "recognition only"; the grading notes list the full set |
| B5 | map, notes, phonology | pronunciation scoring and proofs | major | Map says length, vowels and stress are scored "reliably"; phonology says practice only (D8); notes demand pairs "said distinctly" | applied: phonology is the authority; map says scorable once duration and forced-alignment scoring exist (planned, not built); every A1–A2 pronunciation note (and `prosody-for-precision`) is proven by listening discrimination, Say-it is practice only |
| B6 | map, notes | `vowel-harmony` | major | Harmony is filed as pronunciation (D8) but grading charges written ending errors to it, so the rule behind every ending never counts | applied (reviewer's alternative fix): the notes of `inner-local-cases`, `partitive-singular` and `yes-no-questions-ko` make the harmony variant part of the productive proof; the grading note charges a typed harmony error to the concept that owns the ending; no new concept (see log D5) |
| B7 | notes | `passive-as-we` (Teach and prove) | major | A1 proof demands written *-mme*, which the map makes recognition only at A1 | applied: proof is one spoken we-form or bare-passive suggestion; *-mme* recognised; its production is proven in `formal-register` (B1) and `spoken-vs-written-finnish` |
| B8 | map | `verb-types-present`, `negative-verb` prerequisites | major | Verb proofs need gradation but `consonant-gradation-basics` is not in their prerequisite closure | applied: `consonant-gradation-basics` added to `verb-types-present` (`negative-verb` inherits it); no cycle |
| B9 | map | `introducing-yourself`, `possession-minulla-on` prerequisites | major | Proofs need local cases and the partitive, which are not prerequisites | applied: `inner-local-cases` and `partitive-singular` added to `introducing-yourself`; `partitive-singular` to `possession-minulla-on` |
| B10 | map | `past-tense-imperfect`, `liking-with-elative`, `relative-joka` prerequisites | major | Closures miss `verb-types-present` and, for joka, the plural stem and plural partitive | applied: `verb-types-present` added to both A1/A2 concepts; `plural-stem-i` and `partitive-plural` added to `relative-joka` |
| B11 | notes, map | A1 band (scope of productive proof) | major | 49 level-up A1 concepts with productive proofs, some using forms taught later | owner: chunk rule and per-entry chunk notes applied (`introducing-yourself`, `everyday-transactions`, `relaying-simple-information`, `kirjakieli-and-puhekieli`), `outer-local-cases` proof narrowed to pronoun chunks and listed place names; re-levelling `compound-nouns` left to the owner, Judgement call 11 (see log D4) |
| B12 | notes, map | `no-articles-no-gender`, coverage row g-determiners-definiteness | major | A1 teaches object case as a definiteness marker, setting up the error the C1 note corrects | applied: map description, coverage row and A1 note now say object case marks boundedness and quantity, not definiteness; the A2 `object-cases` note has the explicit pitfall |
| B13 | notes | `object-cases`, `question-words` (Pitfalls, hi) | minor | Hindi-specific pitfalls missing (*-ko* object marking; wh-in-situ) | applied: both added [I] |
| B14 | map, notes | overlapping concept scopes | minor | *-matta*, *vaikka*, the bare-passive let's, the A1/A2 connectors, slang words and particles each taught in two or three concepts | applied: *-matta* only in `matta-and-maton`; *vaikka* only in `more-subordinators`; the spoken let's only in `passive-as-we`; slang lists made disjoint across B1, B2 and C1; a one-owner evidence rule added to the grading notes; the connectors fix departs from the suggestion (see log D6); particles already disjoint (B1 basic, C1 stressed and combined) |
| B15 | map | pronunciation prerequisites of level-up concepts; `relaying-detailed-arguments` | minor | Level-up concepts blocked by never-scored pronunciation prerequisites; a spoken mediation can-do requires a written-only construction | applied: `everyday-colloquial-finnish` now needs `spoken-vs-written-finnish` and `everyday-slang-and-loans`; `irony-and-understatement` needs `hedging-and-nuance` and `idioms`; `dialect-awareness` needs `spoken-vs-written-finnish`; `relaying-detailed-arguments` needs `summarising-a-short-text` and `indirect-questions`, the referative construction optional in its note |
| B16 | notes, map | `agent-participle` | minor | Same as A7: note contradicts the map without logging; dangling reference | applied with A7 |
| B17 | notes | entries whose Sources carry only [V] | minor | Learner-language pitfalls read as verified | applied with A4: every Pitfalls field tagged [I] |
| B18 | map | Sources section | minor | Three "[V, via search result]" lines | applied with A8 |
| B19 | map | coverage rows g-modality-basic, g-time-relations | minor | "must" missing at A1; "just" and "since" not covered; "in progress" arrives at B1 without saying so | applied: *täytyy*/*pitää* as A1 chunks in `infinitive-after-verbs`, row adds `necessity-genitive-subject`; *juuri* and *lähtien*/*alkaen* added to `time-expressions-cases`; the row states that in progress is B1 |
| B20 | map | `adverbs-sti` level | minor | -sti adverbs and *hyvin* are needed at A2 but the concept is B1 | applied: re-levelled to A2, id unchanged, can-do `cando.a2.grammar`; bullets, counts, summary table, coverage row and the notes order updated |
| B21 | notes | `false-friends` | minor | Items only for en; the proof cannot be authored for five native languages | applied (reviewer's second option): lists for es, pt-BR, fr, hi and zh-Hans marked pending in the note and in the map's Judgement call 12; no false friends invented |
| B22 | notes | `conversation-norms` (Teach and prove) | minor | "chosen or said" lets a recognition item count as productive | applied: "said or typed"; choose-the-reply is practice |
| B23 | notes | `noun-stem-types`, `prosody-for-precision` | minor | *kiviin* is a correct form; *tuulli* is not a word | applied: *huonessa* for *huoneessa*; the prosody list uses the phonology file's Wiktionary-checked pairs |
| B24 | notes | `alphabet-and-spelling-aloud` | minor | *w* (*kaksoisvee*) missing | applied with A18 |
| B25 | frequency | Lessons and feed, A2 row (*sauna*, *mökki*) | minor | *sauna* pinned at A2 though the map teaches it in A1 `home-vocab` | applied: *sauna* pinned in the A1 `home-vocab` row, *mökki* in A2 `leisure-sports-vocab` |
| B26 | phonology | Varieties (Helsinki slang) | minor | Phonology says no production; the B2 note allows optional production | applied: phonology now says recognition first, optional production in informal chat from B2 |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Wikipedia "Finnish grammar" citations in the notes | 28 entries cite only a section heading as [V]; a heading verifies nothing (A5) | The cited sections, spot-checked today, support the grammar statements; no false [V] found | A's fix applied: heading-only citations downgraded to [I]; [V] kept only where a reviewer read the specific content (zero person by A, the *toista* numerals by B) and for the case-table endings | STANDARD: [V] only for what was actually read. B's spot checks covered a handful of sections, not the 26 entries' forms, so they cannot carry [V] for all of them | resolved |
| D2 | Phonology evidence tags | One false [V]: n + l/r/m assimilation attributed to WP and KORP, which do not state it (A6) | Found no false [V] tags in phonology | A's fix applied: the claim is [I], the dialectal *mu* + *vaimo* example keeps [V WP] | A quoted what each source does say; B's overall check did not address this line. A false [V] is the worst error the standard names | resolved |
| D3 | Invented target-language text | Whole invented clauses used as error examples (A17) | No invented sentences; the short chunks are labels | A's fix applied: the clauses are replaced by labelled error descriptions and single forms | The ground rules allow labels, single forms and two- or three-word chunks; a four-word ungrammatical clause goes beyond that, so the stricter reading is taken | resolved |
| D4 | A1 proving load (B11) | Not raised | 49 A1 level-up concepts with productive proofs; prove more by recognition, re-level `compound-nouns` production to A2 | Chunk rule, per-entry chunk notes and the narrower `outer-local-cases` proof applied; the re-level of `compound-nouns` and any wider narrowing of A1 proofs are left to the owner (map Judgement call 11) | Compounds run through A1 vocabulary, so the resolver does not move the concept on its own; how much A1 grammar is proven productively is a curriculum design choice tied to the owner's two-track decision (Judgement call 2) | owner |
| D5 | `vowel-harmony` and written endings (B6) | Not raised | Add a grammar concept `harmony-in-endings`, or make harmony part of the ending concepts' proofs | The second option applied; no new concept | Same effect without a new id, coverage row and notes entry: the ending concepts already prove the endings, and a harmony error is an error in that ending. The sound side stays a D8 pronunciation concept | resolved |
| D6 | Connector overlap (B14, part) | Not raised | Let `everyday-connectors` own only *kun*, *koska*, *jos* and *sitten* at A2 | Not applied as written; instead the description says the forms are owned by the two grammar concepts and the grading notes add a one-owner evidence rule (the task's target decides which concept is credited) | *kun*, *koska* and *jos* are also the forms of `subordinators-etta-kun-koska-jos` (A2), so the suggestion would move the overlap rather than remove it. A phrasing concept about linking sentences naturally uses grammar forms; the evidence rule removes the double count | resolved |
| D7 | Is the frequency plan ready? | Accurate: every [V computed] figure and licence claim checks out; two small fixes (A9, A23) | Accurate, but lessons cannot use it: no vulgar flag, no band ownership, no topic assignment, band numbering out of step with the notes (B1–B3) | Both accepted: A's corrections and B's additions applied | The reviews answer different questions (are the facts right; can a lesson writer use it). Nothing in B's additions changes a fact A verified | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 under `docs/languages/STANDARD.md` §2.6. Every upgrade below is traceable to a passage read on that date. A fetched page that did not state a claim left the claim at [I].

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| S1 | Wikipedia, Finnish grammar (raw wikitext) | https://en.wikipedia.org/wiki/Finnish_grammar | fetched 2026-12-09 | 45: pronoun, demonstrative, interrogative, relative, reflexive and indefinite tables; tense-aspect forms; imperative; potential; passive; negation; infinitives; participles; plural; adpositions; marginal cases | 25 (notes) + 1 (map, *mä oon*) + 1 (phonology, *oon*) | 0 |
| S2 | Wikipedia, Finnish phonology (raw wikitext) | https://en.wikipedia.org/w/index.php?title=Finnish_phonology&action=raw | fetched 2026-12-09 | 30 existing [V WP] tags re-checked (inventory, allophones, gemination, glottal stop, stress, diphthongs, syllable structure) | 0 | 1 (timing wording) |
| S3 | Korpela, Pronunciation of Finnish in a nutshell | https://jkorpela.fi/suomi/fon.html | fetched 2026-12-09 | 18 existing [V KORP] tags re-checked; 8 [I] claims asked about (schwa, intonation, å, alphabetical order, hyphenation, half-long vowel, glottal stop): not stated, left [I] | 0 | 0 |
| S4 | Puhutsä suomee? course page | https://sites.google.com/view/puhekielikurssi/puhekielen-verkkokurssi/for-students | fetched 2026-12-09 | colloquial forms in module titles | 5 (phonology) + 1 (notes) + 1 (map) | 0 |
| S5 | IPA, list of Illustrations of the IPA in JIPA since 1998 | https://www.internationalphoneticassociation.org/content/audio-files-illustrations-ipa-public | fetched 2026-12-09 | whether a JIPA Finnish Illustration exists (Suomi, Toivanen & Ylitalo 2008 is a book, not a JIPA Illustration): none listed | 1 | 0 |
| S6 | FrequencyWords README and LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | licence "CC-by-sa-4.0 for content", MIT for code, OpenSubtitles 2018 pointer: match the gate block | 0 (already [V]) | 0 |
| S7 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | title, no NonCommercial element, §3(a) attribution, §3(b) ShareAlike: match `commercial_use: yes`, `share_alike: yes` | 0 (already [V]) | 0 |
| S8 | taajuussanasto9996 README | https://www.kielipankki.fi/download/taajuussanasto9996/README.txt | fetched 2026-12-09 | CC BY-ND-NC 1.0, 9,996 lemmas, 43,999,826 words, 2004 | 0 (already [V]) | 0 |
| S9 | YKI test (Wikipedia) | https://en.wikipedia.org/wiki/YKI_test | fetched 2026-12-09 | six levels = CEFR A1-C2, numbered 1-6 | 0 (already [V]) | 0 |
| S10 | Omorfi COPYING, Turku parser LICENSE, wordfreq README, Wikimedia dumps legal page, Stanza and libvoikko PyPI JSON, UD Finnish-TDT page | URLs as cited in `frequency/fi.md` Sources rows 4-9 | fetched 2026-12-09 | GPL-3.0; Apache-2.0; wordfreq `fi` row and the sunset and CSV statements; GFDL + CC BY-SA 4.0; Stanza 1.15.1 Apache-2.0; libvoikko 4.3 classifiers; 201,949 tokens, 15,136 sentences, CC BY-SA 4.0 | 0 (already [V]) | 0 |
| S11 | OPUS OpenSubtitles API (v2018, latest), Kielipankki Parole list page, Wikimedia fiwiki dump listing, Kielipankki Suomi24 page | URLs as cited in `frequency/fi.md` Sources rows 1, 2, 10, 12, 14 | fetched 2026-12-09 | 64,439 and 139,983 documents; 17 million tokens; 995,405,825 bytes dated 01-Dec-2026; PUB and ACA versions | 0 (already [V]) | 0 |
| S12 | Iso suomen kielioppi (VISK) | https://scripta.kotus.fi/visk/ (also kaino.kotus.fi) | unreachable: HTTP 403 on every attempt | all VISK-based [I] claims | 0 | 0 |
| S13 | Suomi, Toivanen & Ylitalo (2008) | https://jultika.oulu.fi (open PDF) | unreachable: HTTP 403 (recorded in the phonology gate block; not retried) | STY-based [I] claims | 0 | 0 |
| S14 | Migri YKI page | https://migri.fi/en/national-certificate-of-language-proficiency-yki- | unreachable: HTTP 403 | YKI level placement beyond the Wikipedia article | 0 | 0 |
| S15 | Kotus open data and licensing | https://kotus.fi/en/corpora_and_other_material/about_the_corpora_and_other_material/open_data_and_licensing | unreachable: HTTP 404 (Kotus "page not found") | claim "CC BY 4.0" stays [I] | 0 | 0 |
| S16 | Kotus Parole licence record | http://urn.fi/urn:nbn:fi:lb-20140730146 | unreachable: HTTP 403 | licence stays unverified | 0 | 0 |

Counts: 11 source rows fetched (S10 and S11 each group several pages that were all read), 5 unreachable (S12 to S16; the VISK host kaino.kotus.fi is counted with S12). The YKI levels, the licence text of the frequency plan's primary source and its README were read and match the gate block; `licence_checked` is unchanged (2026-12-09 [V]). The English Wikipedia articles are secondary sources for Iivonen & Harnud (2005) and Suomi et al. (2008); the primary texts were not read.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| C1 | phonology | Prosody, Rhythm and timing | "Finnish is not truly syllable-timed or stress-timed [V WP]" | "not really isochronic at any level" (the source does not use the terms syllable-timed or stress-timed) [V WP] | S2 |

No existing [V] tag was downgraded. No claim was contradicted by a fetched source; C1 narrows a paraphrase to what the source says. Notes: `verb-types-present` keeps the six-type scheme as [I]; the Wikipedia article says verbs are "usually divided into seven groups", a counting difference that is now recorded in that entry's Sources line and is not resolved.


## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (40 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-fi-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 4 | `notes/fi.md:27` | [V Wikipedia Finnish grammar, en.wikipedia.org/wiki/Finnish_… | hold | Finnish grammar raw: mä oon, sä oot, me ollaan, te ootte, ne on |
| 12 | `notes/fi.md:356` | [V-att PSK]… | hold | puhekielikurssi page: module titles Mä ja sä, Sul on flunssa!, Onks, Meneeks, Mennäänks, Ootsä jo muuttanu? |
| 14 | `notes/fi.md:435` | [V Wikipedia Finnish grammar, en.wikipedia.org/wiki/Finnish_… | hold | raw: imperfect formed with -i- plus personal suffixes, e.g. otin |
| 33 | `phonology/fi.md:27` | [V-att PSK]… | hold | as [12] |
| 36 | `phonology/fi.md:229` | [V-att PSK]… | hold | raw table: mä oon |
