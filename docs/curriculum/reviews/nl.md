# Dutch (nl): reviews and disagreement log

```gate
language: nl
reviewer_a: reviewA:nl workflow agent 2026-12-09
reviewer_b: reviewB:nl workflow agent 2026-12-09
independent: yes
findings_a: 18
findings_b: 25
applied: 40
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 21
evidence_sources_unreachable: 0
evidence_tags_upgraded: 5
evidence_claims_corrected: 3
q2_check: 5 sampled, 0 errors, upgrades stand
```

This file holds two independent AI reviews of the four Dutch curriculum files and the resolution pass. The files are `docs/curriculum/nl.md`, `notes/nl.md`, `phonology/nl.md` and `frequency/nl.md`. The process follows `docs/languages/STANDARD.md` §2.6, and a resolver workflow agent did the resolution on 2026-12-09. Reviewer A read for linguistic accuracy and Reviewer B for pedagogy and completeness. Neither saw the other's findings. This is AI work only: no native speaker has checked any file.

**What the resolver checked today (2026-12-09) [V]:**
- The ACL Anthology abstract of NT2Lex (https://aclanthology.org/W18-0514/). It gives "17,743 words and expressions" and "11,999 unique word senses and 8,934 distinct synsets". It does not mention 15,227.
- Taaladvies on verb-cluster order (https://taaladvies.net/werkwoordvolgorde-in-werkwoordgroepen-groepen-van-twee-werkwoorden-algemeen/). Both orders are correct, participle-first is the most usual in informal speech, and auxiliary-first is spreading in journalistic writing. The page has no Belgium/Netherlands split.
- Taaladvies on *geworden* in the passive (https://taaladvies.net/geworden-in-zinnen-in-de-lijdende-vorm/). *geworden* is "in principe overbodig" in the standard. It occurs more in Belgium than in the Netherlands, especially in official (*ambtelijke*) texts. The Belgian *geweest* passive is "in geen geval standaardtaal".
- Taaladvies on capital *U* (https://taaladvies.net/u-hoofdletter/). A capital for address was formerly usual and no longer is; it is kept for God or a holy person. The page does not mention Belgium.

`validate.py` passes after the changes, and acceptance checks C1–C6 pass.

**Outcome counts:** 43 findings (18 + 25), of which 40 were applied, 3 went to the owner and 0 were rejected. Each `owner` finding (B1, B2, B22) had its safe part applied, but it still needs an owner decision, recorded in the map's "Judgement calls to verify" (§6, calls 12 and 15). The map also gained calls 13 (the placement of the ten concepts added on 2026-12-09 and the re-levelled relative clauses) and 14 (Belgian verb-cluster order).

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `g-and-ch-sounds` (A1 row, concepts block, note Form) | major | "a k sound only in loans and in -ng" is wrong: *ng* is the nasal [ŋ], and the loan plosive is [g] (*goal*), plus [g] by assimilation (*zakdoek*). | applied (map row, concepts block, §4 and note Form, tagged [V-doc phonology P1]) |
| A2 | map, notes, phonology | §4 scoring list; `w-v-f-z-s-sounds` | major | Belgian and Surinamese Dutch have [w], so scoring "labiodental *w* vs English *w*" would mark accepted speakers wrong. | applied (§4 "reliably" list now says "once phoneme-level scoring exists"; *w* moved to "feedback only" in §4; [w] added to the header acceptance list, the description, the note Form and Pitfalls, and the phonology Target and Scoring) |
| A3 | notes, map | `verb-clusters`, `belgian-dutch-features` vs `verb-cluster-variation` | major | B1 notes say Belgian usage prefers auxiliary-first; the C1 note says participle-first. | applied (all three notes and the map description now agree: both orders are standard [V Taaladvies], Belgian usage favours participle-first [I, verify]; map §6 call 14; see log 1) |
| A4 | map | `epistemic-modals` (B2 row, concepts block) | major | The map says *mogen* for hearsay; the note corrects this to *moeten*, but the map was not fixed (STANDARD §2.2). | applied (description changed in both places; the "flagged" sentence in the note replaced by a pointer; logged here) |
| A5 | notes | `indefinite-article-een`, `jobs-vocab`, `introducing-yourself` | major | es, pt-BR and fr also use a bare profession after the copula, so these languages get positive transfer, not the error. | applied (error limited to en and to zh-Hans or hi learners via English; es, pt-BR and fr marked positive; fr *c'est un* caution; [I]) |
| A6 | map, notes, frequency | NT2Lex counts | major | "15,227 / 17,743" came from search snippets; the ACL abstract gives 17,743 words and expressions and 11,999 senses. | applied (resolver read the abstract: confirmed; 15,227 dropped; map header, §3, §7, two notes entries and frequency source row 5 corrected, tagged [V ACL abstract]) |
| A7 | map, phonology | evidence tags "[V site]", "[V, secondary]", "[V: channel found…]" | minor | These tags are not defined by STANDARD; a reachable site or a search snippet does not verify a claim. | applied (map: retagged [I] with the URL kept as a pointer, or [V-doc]; evidence-tag paragraph rewritten; phonology: "[V P3 (Wikipedia)]", so the verified source is visible, and P5 retagged [I]) |
| A8 | notes | `passive-tenses-and-modals` (B2), `passive-worden` (B1) | minor | *geworden* is superfluous and not recommended, occurs more in Belgium, especially in official texts, not in "careful writing"; the Belgian *geweest* passive is non-standard. | applied (both notes reworded per Taaladvies [V]; B1 calls it "not recommended", not an error; *geweest* recognition only) |
| A9 | frequency | Build step 3 (clitics *s*, *d*, *r*) | minor | *'s* is also the reduction of *eens*, and *d'r*/*'r* also stand for *er*. | applied (four-way *s* split and *haar*/*er* split by OPUS ratio; Checks "repair ratios" line extended) |
| A10 | map | A2, B1, B2 level tables | minor | The ten concepts added on 2026-12-09 have no level-table rows. | applied (ten rows added, with prerequisites and sources; see B3) |
| A11 | notes | `imperfect-strong-verbs` Pitfalls | minor | *gaande* is a present participle, not a regularised past. | applied (replaced; *zegde* noted as an archaic or Flemish variant that is accepted) |
| A12 | notes | `spelling-rules-and-reforms` Form | minor | *ruggengraat* is a 1995 form; *paardenbloem* is the 2005 change. | applied (dates split and tagged [I, verify against the Leidraad]) |
| A13 | map, notes | §4 and `g-and-ch-sounds`: southern soft *g* | minor | "Palatal" misplaces it; P2 gives velar or post-palatal [ɣ]/[x] with a voicing contrast. | applied (§4 and the note Form, tagged [V-doc phonology P2]) |
| A14 | map | header policy 1, §3 "Frequency resources" | minor | Still gives CGN and pool captions first; the frequency plan made FrequencyWords 2018 the primary. | applied (both rewritten: FrequencyWords 2018, CC BY-SA 4.0; CGN and captions as future re-rank and cross-check) |
| A15 | notes | untagged Use and Pitfalls sentences, A1–B1 | minor | Many factual sentences in A1–B1 carry no tag. | applied (header rule: an untagged sentence in A1–B1 is [I] unless its Sources say otherwise; the named examples and every entry edited today tagged inline; see log 6) |
| A16 | notes | `professional-writing-register` Form | minor | Capital *U* is old-fashioned, not Belgian; it is kept for God. | applied ([V Taaladvies u-hoofdletter]; "Belgian" dropped) |
| A17 | notes | `describing-people` Pitfalls | minor | Spanish *largo* = long, Portuguese *largo* = wide: two different traps. | applied ([I]) |
| A18 | phonology | Sound and spelling, diacritics | minor | *è* alone is not a Dutch word. | applied (*hè* and French loans *crème*, *scène*, [I]) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | recognition-only concepts, summary, header list | major | Nine non-pronunciation concepts are taught as recognition only, but the map does not mark them and counts them for level-up. | owner (seven descriptions now end "recognition only" (two already did); header list complete; summary gives counts with and without FE-21; FE-21 exemption is map §6 call 12) |
| B2 | notes | `strong-language-awareness` | major | "Rate strength in an explanation card" is not an item type, so the concept could never be mastered and would block C1. | owner (proof defined: a strength-rating item on masked forms, scored against the reviewed scale; map description updated; whether it counts is FE-21, call 12) |
| B3 | map | A2, B1, B2 level tables and Placement | major | The ten added concepts are missing from the tables and the Placement paragraphs. | applied (rows and one Placement sentence per level added) |
| B4 | map, notes | `relative-clauses-die-dat`, `g-relative-basic` `late:` | major | Both prerequisites are A2 and A2 can-dos need relatives; the `late:` reason does not justify B1. | applied (re-levelled to A2 with the id unchanged; scope *die*/*dat*/*waar*; *wat* after *alles* moved to `advanced-relative-clauses`; `late:` removed; bullets, counts, summary and can-do ids updated; notes entry moved to A2; map §6 call 13) |
| B5 | map, notes | `possessives-and-reduced-forms` vs `possessive-pronouns-van-mij` | major | Possession with *van* and name + *-s* is needed at A1 but placed at B1. | applied (A1 description and note extended; the B1 concept keeps *die van mij* and *de mijne*) |
| B6 | map, notes | *zo'n*/*zulk(e)*, *wat voor* | major | No concept covers these frequent determiners and question frames. | applied (extended `demonstratives-deze-die-dit-dat` and `questions-and-question-words`, with coverage notes and Pitfalls) |
| B7 | map, notes | directional postpositions and circumpositions | minor | No concept covers them. | applied (extended `basic-prepositions`: recognised from A1, produced from A2; pitfall about confusing them with separable particles; g-space-basic note) |
| B8 | map, notes, phonology | /h/ and unaspirated *p t k* | minor | Difficulties named in the contrast notes have no concept. | applied (`g-and-ch-sounds` widened to *g*, *ch* and *h*; `final-devoicing` gains unaspirated *p*, *t*, *k*, feedback only; phonology and coverage updated) |
| B9 | notes | verb-cluster order contradiction | major | Same as A3; also name the order Okiri models. | applied (auxiliary-first modelled, both accepted; see log 1) |
| B10 | notes, map | `epistemic-modals` | minor | Same as A4. | applied |
| B11 | notes | `contrastive-focus-accent`, `expressive-intonation`, `prosody-for-precision` | minor | Proofs promise scored prosody, which does not exist. | applied (the proof is now a listening item; Say-it is feedback only until D8 scoring exists) |
| B12 | notes | A1–A2 pronunciation Teach and prove | minor | The notes claim "reliably scoreable"; phonology says transcript matching misses most of these errors. | applied (seven entries: listening is the primary check; Say-it transcript match only where the error makes another word; header rule) |
| B13 | notes | article before a job | minor | Same as A5. | applied |
| B14 | notes | `zijn-and-hebben` (*ik ben koud*) | minor | es and fr transfer gives *ik heb koud*, which is also Belgian; pt-BR differs again. | applied (split by language; *ik heb koud* treated per the variety policy; [I]) |
| B15 | notes | Pitfalls naming no languages, or "(all)" against map §5 hi | minor | About 70 entries; verb-order "(all)" contradicts hi positive transfer. | applied (partial: `everyday-connectors`, `imperfect-strong-verbs`, `daily-routine-vocab`, the job and *koud* entries, `complaints-and-problems`; `verb-final-subordinate-clauses` already had the hi split; see log 7) |
| B16 | notes | `complaints-and-problems` | minor | zh-Hans is listed under both opposite errors. | applied (one direction per language group, [I]) |
| B17 | map | prerequisites of `sequencing-a-story`, `informal-go-between` | minor | Missing `perfect-vs-simple-past` and `reported-statements`. | applied (both added in the table and concepts block; validate.py passes) |
| B18 | map, notes | `perfect-tense-hebben-zijn` vs the *t*/*d* rule at A2 | minor | A1 learners would be scored on an untaught spelling rule. | applied (`verb-stem-spelling` added as a prerequisite; A1 typed items limited to unambiguous participles, in the description and the note) |
| B19 | notes | `conditional-zou` Form | minor | Contains the B2 unreal past. | applied (moved to a pointer to `conditional-past`) |
| B20 | map, notes | ordinals; *iemand*/*iets* in g-indefinites | minor | Ordinals are missing; the coverage note names words no concept teaches. | applied (ordinals in `numbers-time`; *iemand* and *iets* in `quantifiers-and-measure-phrases`) |
| B21 | map | §6 Judgement calls | minor | The placements of the ten added concepts are not listed. | applied (call 13) |
| B22 | frequency | Build step 8 and the feed's variant-pair rule | major | No NL–BE pair list exists to feed them. | owner (location and format specified, `nl-variants.tsv`; rule off until the file exists; authoring or licensing is map §6 call 15) |
| B23 | frequency | Build step 7, the band of pinned items | minor | The band is undefined, so particles and *men* could be pre-taught at A1. | applied (band = the lowest-level concept that teaches the item, listed per pinned list) |
| B24 | frequency | *kanker* `vulgar` flag | minor | A form-level flag would block the medical sense. | applied (flag made sense-level for dual-use forms) |
| B25 | frequency, notes | A1 core band: 500 vs bands 1–2 | minor | Two answers for the A1 spine. | applied (the note says bands 1–2, ranks 1–1,000; the table states band-3 words only as situational exceptions) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Belgian verb-cluster order (A3, B9) | Say both orders are standard and Belgian usage favours participle-first [I], citing Taaladvies for the register tendency | Resolve against e-ANS §18.5.7.3.ii and name the order Okiri models | Both orders standard [V Taaladvies]; Belgian participle-first tendency kept as [I, verify]; Okiri models auxiliary-first and accepts both; map §6 call 14 | The reviewers agree on the direction. The resolver read Taaladvies (no country split) but not the e-ANS text, so the regional claim stays [I] and is listed for checking. Modelling one order follows the existing `verb-cluster-variation` policy | resolved |
| 2 | Recognition-only concepts and FE-21 (B1, B2) | (not raised) | Mark the descriptions and leave them out of the level-up count, or define a recognition proof | Descriptions marked; summary shows counts both ways (203 with FE-21, 194 without); `strong-language-awareness` gets a strength-rating proof | STANDARD §2.1 makes the level-up count the owner's FE-21 decision | owner |
| 3 | NL–BE variant pair list (B22) | (not raised) | Name a concrete source and format | Format and location specified; the rule is off until the file exists | Authoring a reviewed list or licensing Van Dale or Taalunie labels is an owner decision (map §6 call 15) | owner |
| 4 | Re-level `relative-clauses-die-dat` to A2 (B4) | (not raised; A's level-table finding treated it as B1) | Re-level to A2, or give a real `late:` reason | Re-levelled to A2 with the id unchanged; *wat* after *alles* moved to B2; placement in map §6 call 13 | Both prerequisites are A2 and STANDARD §3.3 puts g-relative-basic at A2. Nothing supported B1 beyond an [I] textbook-tradition claim | resolved |
| 5 | Pronunciation scoring claims (A2, B11, B12) | Move *w* to feedback only, because [w] is an accepted variant | No note should promise scoring that the phonology file says does not exist | Both applied: map §4 "reliably" now means "once phoneme scoring exists"; *w* feedback only; notes use listening as the proof | The two findings are compatible and together make map §4, the notes and the phonology file agree | resolved |
| 6 | Untagged sentences in A1–B1 notes (A15) | Append a tag to every untagged sentence (mechanical pass) | (not raised) | Header rule (untagged = [I] unless Sources say otherwise) plus inline tags on the named examples and every entry edited today | Same approach as the Afrikaans resolution. The rule tells every reader the honest status without a 400-sentence edit made under time pressure | resolved |
| 7 | Per-language Pitfalls coverage (B15) | (not raised) | Add per-language lines to about 70 entries | Fixed the entries B named and those that contradicted map §5; the rest keep "(all)" with [I] | The contradictions (verb-final order for hi, strong verbs for en and zh-Hans, reflexives) were the risk; generic "(all)" entries are not wrong, only less specific | resolved |
| 8 | Article before a job (A5, B13) | Restrict the error to en; es, pt-BR and fr positive; fr *c'est un* caution | Same, plus zh-Hans and hi via English | Merged: en error; zh-Hans and hi via English; es, pt-BR and fr positive with the fr caution | The reviewers agree; the fixes combine | resolved |
| 9 | Ten added concepts missing from tables (A10, B3) | Add the rows with sources | Add the rows plus one Placement sentence per level and a judgement call (B21) | All done | Compatible fixes | resolved |
| 10 | Participle-first order in informal speech (evidence pass, resolver line above and A3) | (resolved row 1: "participle-first is the most usual in informal speech") | (not raised) | Wording corrected to "common in informal speech" in `notes/nl.md` (`verb-clusters`, `verb-cluster-variation`) | The Taaladvies page says the order is "in principe vrij" and that participle-before-auxiliary is common in informal speech; it does not say most usual. Source re-read 2026-12-09. | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09. Each source below was fetched or rendered and read on that date; a tag was changed only where a passage supports it. The JIPA article is a scanned PDF with no text layer, so its three pages were rendered to images and read as images. Existing tags that already cite these sources were checked as well.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Gussenhoven 1992, Dutch, JIPA 22(1-2) 45-47 | https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S002510030000459X | fetched 2026-12-09 (scan, read as page images) | inventory, key words, aspiration, diphthong key words, stress rule, passage transcription | 3 | 0 |
| 2 | Wikipedia, Dutch phonology (raw) | https://en.wikipedia.org/w/index.php?title=Dutch_phonology&action=raw | fetched 2026-12-09 | devoicing, n-deletion, schwa epenthesis, stress, loanword stress, r, w, h | 1 | 0 |
| 3 | e-ANS home page | https://e-ans.ivdnt.org | fetched 2026-12-09 (first 100,000 characters plus the chapter 19 to 30 list) | edition, version, section numbers cited in notes (1.8, 2.3.3, 3.3, 3.3.2, 4.4, 4.5, 5.2, 5.2.7, 8.6.x) | 0 | 1 |
| 4 | Taaladvies, verb order in two-verb groups | https://taaladvies.net/werkwoordvolgorde-in-werkwoordgroepen-groepen-van-twee-werkwoorden-algemeen/ | fetched 2026-12-09 | free order, informal speech, journalistic use | 0 | 1 |
| 5 | Taaladvies, geworden in the passive | https://taaladvies.net/geworden-in-zinnen-in-de-lijdende-vorm/ | fetched 2026-12-09 | superfluous, more Belgian, official texts, geweest | 0 | 0 |
| 6 | Taaladvies, capital U | https://taaladvies.net/u-hoofdletter/ | fetched 2026-12-09 | lower case, capital for God only | 0 | 0 |
| 7 | Tack et al. 2018, NT2Lex (ACL Anthology) | https://aclanthology.org/W18-0514/ | fetched 2026-12-09 | 17,743 words and expressions, 11,999 senses, 8,934 synsets, CC BY 4.0 for the paper | 0 | 0 |
| 8 | NT2Lex page (CEFRLex) | https://cental.uclouvain.be/cefrlex/nt2lex/ | fetched 2026-12-09 (failed in the first pass) | levels A1 to C1, licence not stated | 1 | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | licence elements Attribution and ShareAlike only, 3(a), 3(b), section 4 | 0 | 0 |
| 10 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | "MIT License for code", "CC-by-sa-4.0 for content", 2018 lists from OpenSubtitles2018 | 0 | 0 |
| 11 | FrequencyWords LICENSE | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE | fetched 2026-12-09 | MIT text, Hermit Dave 2016 (covers software and documentation) | 0 | 0 |
| 12 | UD Dutch-Alpino page | https://universaldependencies.org/treebanks/nl_alpino/index.html | fetched 2026-12-09 | CC BY-SA 4.0, 208,613 tokens | 0 | 0 |
| 13 | spaCy nl_core_news_sm 3.8.0 meta | https://raw.githubusercontent.com/explosion/spacy-models/master/meta/nl_core_news_sm-3.8.0.json | fetched 2026-12-09 | CC BY-SA 4.0, training data LassySmall v2.8, NLP Town NER, Alpino v2.8 | 0 | 0 |
| 14 | Stanza on PyPI | https://pypi.org/pypi/stanza/json | fetched 2026-12-09 | version 1.15.1, Apache License 2.0 | 0 | 0 |
| 15 | Stanza LICENSE | https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE | fetched 2026-12-09 | Apache 2.0 | 0 | 0 |
| 16 | wordfreq README | https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md | fetched 2026-12-09 | data CC BY-SA 4.0, five Dutch sources, sunset | 0 | 0 |
| 17 | UD Dutch-LassySmall LICENSE.txt | https://raw.githubusercontent.com/UniversalDependencies/UD_Dutch-LassySmall/master/LICENSE.txt | fetched 2026-12-09 | states BY-SA, links by-nc-sa | 0 | 0 |
| 18 | Taalportaal, Dutch phonology | https://www.taalportaal.org/taalportaal/topic/link/syntax__Dutch__phonology.13.html | fetched 2026-12-09 (topic list only, no body text) | topic list | 0 | 0 |
| 19 | ToDI second edition | https://todi.cls.ru.nl/ | fetched 2026-12-09 (title page only) | nothing beyond the title | 0 | 0 |
| 20 | Wiktionary, Dutch frequency lists | https://en.wiktionary.org/wiki/Wiktionary:Frequency_lists/Dutch | fetched 2026-12-09 | Leipzig "CC BY-4.0" statement | 0 | 0 |
| 21 | Stanza available models | https://stanfordnlp.github.io/stanza/available_models.html | fetched 2026-12-09, but it does not name the Dutch default treebank | Dutch default model (Alpino) | 0 | 0 |

Not retried or still open: Leipzig terms pages (bot check and 403 in the first pass), the old SUBTLEX-NL URL and CRR site, the Woordenlijst, the Staatsexamen NT2 pages, Verhoeven 2005 (P2) and the Dutch Taalunie spelling rules were not read in this pass, so their tags are unchanged. The Stanza claim "default Dutch model trained on UD Dutch-Alpino" stays [I].

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | `docs/curriculum/nl.md` | header (ANS bullet) and section 7 Sources | ANS "2nd ed., 1997" is the online e-ANS | the e-ANS is the third edition, version 3.1.7 (March 2026); the 1997 second edition is archived on the site | https://e-ans.ivdnt.org |
| 2 | `docs/curriculum/notes/nl.md` | `verb-clusters` Pitfalls | participle-first is "the most usual order in informal speech" [V Taaladvies] | participle-first is "common in informal speech" | Taaladvies verb order page |
| 3 | `docs/curriculum/notes/nl.md` | `verb-cluster-variation` Form | Participle-first is "the most usual order in informal speech" [V Taaladvies] | Participle-first is "common in informal speech" | Taaladvies verb order page |

Tags upgraded from [I] (5): `phonology/nl.md` voiceless stops unaspirated (JIPA); *ui* /œy/ and *eu* /øː/ (JIPA); *ei*, *ij* and *ou* transcriptions [V-att] (JIPA); loanwords keep source stress (Wikipedia); `nl.md` NT2Lex levels A1 to C1 (CEFRLex page). Also `frequency/nl.md`: the NT2Lex page status was updated from "did not answer" to read (not an upgrade).

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (8 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-nl-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `nl.md:56` | [V e-ANS home page, e-ans.ivdnt.org, read 2026-12-09]… | hold | e-ans.ivdnt.org: Versie 3.1.7 (maart 2026); 1997 edition's 2002 web version still accessible |
| 1 | `nl.md:70` | [V NT2Lex page, cental.uclouvain.be/cefrlex/nt2lex/, read 20… | hold | NT2Lex page: CEFR levels A1 A2 B1 B2 C1 |
| 2 | `nl.md:768` | [V e-ANS home page, e-ans.ivdnt.org, read 2026-12-09]… | hold | as [0] |
| 3 | `phonology/nl.md:149` | [V-att P1, cambridge.org, read 2026-12-09]… | hold | Gussenhoven 1992 PDF (rendered page 46): ɛi *ei*, ʌu *zout* |
| 7 | `frequency/nl.md:61` | [V cental.uclouvain.be/cefrlex/nt2lex/, read 2026-12-09]… | hold | NT2Lex page: levels A1-C1, no licence stated |
