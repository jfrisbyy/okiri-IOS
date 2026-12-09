# Dutch (nl): reviews and disagreement log

```gate
language: nl
reviewer_a: reviewA:nl workflow agent 2026-12-09
reviewer_b: reviewB:nl workflow agent 2026-12-09
independent: yes
findings_a: 19
findings_b: 25
applied: 41
rejected: 0
open: 0
```

This file holds two independent AI reviews of the four Dutch curriculum files and the resolution pass. The files are `docs/curriculum/nl.md`, `notes/nl.md`, `phonology/nl.md` and `frequency/nl.md`. The process follows `docs/languages/STANDARD.md` §2.6, and a resolver workflow agent did the resolution on 2026-12-09. Reviewer A read for linguistic accuracy and Reviewer B for pedagogy and completeness. Neither saw the other's findings. This is AI work only: no native speaker has checked any file.

**What the resolver checked today (2026-12-09) [V]:**
- The ACL Anthology abstract of NT2Lex (https://aclanthology.org/W18-0514/). It gives "17,743 words and expressions" and "11,999 unique word senses and 8,934 distinct synsets". It does not mention 15,227.
- Taaladvies on verb-cluster order (https://taaladvies.net/werkwoordvolgorde-in-werkwoordgroepen-groepen-van-twee-werkwoorden-algemeen/). Both orders are correct, participle-first is the most usual in informal speech, and auxiliary-first is spreading in journalistic writing. The page has no Belgium/Netherlands split.
- Taaladvies on *geworden* in the passive (https://taaladvies.net/geworden-in-zinnen-in-de-lijdende-vorm/). *geworden* is "in principe overbodig" in the standard. It occurs more in Belgium than in the Netherlands, especially in official (*ambtelijke*) texts. The Belgian *geweest* passive is "in geen geval standaardtaal".
- Taaladvies on capital *U* (https://taaladvies.net/u-hoofdletter/). A capital for address was formerly usual and no longer is; it is kept for God or a holy person. The page does not mention Belgium.

`validate.py` passes after the changes, and acceptance checks C1–C6 pass.

**Outcome counts:** 44 findings (19 + 25), of which 41 were applied, 3 went to the owner and 0 were rejected. Each `owner` finding (B1, B2, B22) had its safe part applied, but it still needs an owner decision, recorded in the map's "Judgement calls to verify" (§6, calls 12 and 15). The map also gained calls 13 (the placement of the ten concepts added on 2026-12-09 and the re-levelled relative clauses) and 14 (Belgian verb-cluster order).

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | `g-and-ch-sounds` (A1 row, concepts block, note Form) | major | "a k sound only in loans and in -ng" is wrong: *ng* is the nasal [ŋ], and the loan plosive is [g] (*goal*), plus [g] by assimilation (*zakdoek*). | applied (map row, concepts block, §4 and note Form, tagged [V-doc phonology P1]) |
| A2 | map, notes, phonology | §4 scoring list; `w-v-f-z-s-sounds` | major | Belgian and Surinamese Dutch have [w], so scoring "labiodental *w* vs English *w*" would mark accepted speakers wrong. | applied (*w* moved to "feedback only" in §4; [w] added to the header acceptance list, the description, the note Form and Pitfalls, and the phonology Target and Scoring) |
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
| A19 | map | §4 "What can be scored automatically" (scoring list wording, raised with A2) | minor | The "reliably" list must not imply that today's scorer catches these errors. | applied (the list now says "once phoneme-level scoring exists", with a pointer to phonology Scoring; see B12) |

Note on the count: Reviewer A's JSON has 18 objects. A19 is the §4 wording point that Reviewer A raised inside A2 ("Move w from 'reliably'…") and that the resolver logged separately because its fix covers the whole list. findings_a counts it.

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
| 5 | Pronunciation scoring claims (A2, A19, B11, B12) | Move *w* to feedback only, because [w] is an accepted variant | No note should promise scoring that the phonology file says does not exist | Both applied: map §4 "reliably" now means "once phoneme scoring exists"; *w* feedback only; notes use listening as the proof | The two findings are compatible and together make map §4, the notes and the phonology file agree | resolved |
| 6 | Untagged sentences in A1–B1 notes (A15) | Append a tag to every untagged sentence (mechanical pass) | (not raised) | Header rule (untagged = [I] unless Sources say otherwise) plus inline tags on the named examples and every entry edited today | Same approach as the Afrikaans resolution. The rule tells every reader the honest status without a 400-sentence edit made under time pressure | resolved |
| 7 | Per-language Pitfalls coverage (B15) | (not raised) | Add per-language lines to about 70 entries | Fixed the entries B named and those that contradicted map §5; the rest keep "(all)" with [I] | The contradictions (verb-final order for hi, strong verbs for en and zh-Hans, reflexives) were the risk; generic "(all)" entries are not wrong, only less specific | resolved |
| 8 | Article before a job (A5, B13) | Restrict the error to en; es, pt-BR and fr positive; fr *c'est un* caution | Same, plus zh-Hans and hi via English | Merged: en error; zh-Hans and hi via English; es, pt-BR and fr positive with the fr caution | The reviewers agree; the fixes combine | resolved |
| 9 | Ten added concepts missing from tables (A10, B3) | Add the rows with sources | Add the rows plus one Placement sentence per level and a judgement call (B21) | All done | Compatible fixes | resolved |
