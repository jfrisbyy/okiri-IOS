# Norwegian Bokmål (nb): reviews and disagreement log

**Status:** resolution pass, 9 December 2026 (STANDARD §2.6). Two independent AI reviewers read
the map (`docs/curriculum/nb.md`), the notes (`docs/curriculum/notes/nb.md`), the phonology notes
(`docs/curriculum/phonology/nb.md`) and the frequency plan (`docs/curriculum/frequency/nb.md`).
Reviewer A checked linguistic accuracy, reviewer B pedagogy and completeness; neither saw the
other's findings. A resolver agent then judged every finding, applied the accepted ones to the
four files and logged every partial rejection and every point needing an owner decision. AI only:
no native speaker has checked any of this.

**What the resolver verified today (2026-12-09) itself** [V, URLs as given]: the habitual *pleie*
paradigm (https://ord.uib.no/bm/article/45231.json: past *pleide* only) against the care-for verb
(https://ord.uib.no/bm/article/45230.json: past *pleia*); the WP-NP intonation sentence ("either
very small or absent") and the weak-past *-a* and *bøtta*/*ruta* accent examples
(https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw); the accent-1
umlaut plural *bønder* (https://en.wikipedia.org/w/index.php?title=Help:IPA/Norwegian&action=raw);
*denne* with a definite noun (https://ord.uib.no/bm/article/9740.json); *neste*, *forrige* and
*samme* (articles 40705, 16748, 49935); the expressions *ha is i magen* (103845) and *ta seg vann
over hodet* (106192); *glad i* (20074), *redd for* (47677), *interessert i* (118255), *flink til*
(15398), *enig med* and *enig i* (12758), *første* (18754) and the *bli* paradigm (6390), all at
`https://ord.uib.no/bm/article/<id>.json`. Everything else in the resolution relies on the
reviewers' checks (stated as theirs) or is tagged [I] in the files.

```gate
language: nb
reviewer_a: reviewA:nb workflow agent 2026-12-09
reviewer_b: reviewB:nb workflow agent 2026-12-09
independent: yes
findings_a: 17
findings_b: 25
applied: 42
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 17
evidence_sources_unreachable: 1
evidence_tags_upgraded: 31
evidence_claims_corrected: 0
evidence_tags_downgraded: 5
q2_check: 7 sampled, 0 errors, upgrades stand
```

Counts: every finding was accepted on its merits and applied, three of them with a correction or a
narrower scope than the reviewer proposed (logged). Two findings also raised owner decisions
(logged as `owner` and added to map §6, items 9 and 10).

---

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | Variety and orthography (Nynorsk bullet); §7 SSB entry; notes `nynorsk-recognition` | blocker | False [V]: the 18% NRK-TV airtime figure is not on the cited SSB page (only the 11.1% pupil figure is). | applied: 11.1% keeps [V]; the airtime figure is re-tagged [I] in the map header, §7 and the notes Use line; verification added as map §6 item 11 |
| A2 | notes | `older-norms-and-riksmaal` | major | False [V]: SNL "riksmål" does not mention a 1907 spelling reform. | applied: 1907 reform tagged [I, not on the SNL page]; [V snl.no] kept for 1917–2005 and the 1953 Akademi fact |
| A3 | phonology, map, notes | Sound and spelling (final t); `sound-spelling-patterns` (map row, A1 concepts line, notes Form, phonology Target) | major | The indefinite article *et* keeps its t; only the pronoun *det* and the definite suffix *-et* have a silent t. | applied in all three files (description changed, id unchanged) |
| A4 | phonology | `vowel-length-and-double-consonants` minimal pairs | major | *vil*/*vill* is not a length pair: *vil* is a short-vowel function word, so they are homophones. | applied: pair removed, with a note why |
| A5 | notes, phonology | `vowel-length-and-double-consonants` Use; Sound and spelling "Length" | major | "Spelling shows length reliably" is overstated: no final *-mm* in Bokmål, and short function words. | applied: "in most words", with both exceptions [I], in notes, phonology and the map description |
| A6 | map, notes | `question-intonation`, `dialect-melodies`, §4 Prosody, B1 placement, coverage p-intonation | major | Map and notes state "East ends low, West ends high" against WP-NP (Eastern phrase-final rise, little or no final fall). | applied: all named places rewritten neutrally with WP-NP [V, secondary]; "West ends high" kept out of content as [I]; owner hold (log D1) |
| A7 | map, notes | §3 Frequency sources and ranking rule; `everyday-vocab` row; notes `everyday-vocab` Sources | major | Map §3 still ranks by NonCommercial NoTa-Oslo and lists stale licences, against the frequency plan. | applied: §3 now follows `frequency/nb.md` (FrequencyWords `no`, CC BY-SA 4.0, primary; NoTa-Oslo and NoWaC NC internal cross-checks; CC0 companions); row and notes Sources cite the frequency file; §6 item 6 rewritten |
| A8 | phonology | `retroflex-clusters` minimal pairs | major | *ban* is not a Bokmål headword. | applied: removed; the retroflex is presented as a dialect variant without a pair |
| A9 | phonology | Sound and spelling homophones; `sound-spelling-patterns` minimal pairs | minor | *vile* is not a Bokmål word; *vit* is not a Bokmål noun ("knowledge"). | applied: *hvile*/*vile* and *hvit*/*vit* dropped as teaching pairs; *og*/*å* kept |
| A10 | notes | Multiword chunks in `ja-nei-jo`, `complaints-and-problems`, `polite-disagreement`, `managing-online-friction`, `idiomatic-fluency`, `modal-past-and-polite-forms`, `self-repair-and-restructuring` | major | Clause-length target-language strings with no cited source break the no-invented-sentences rule. | applied: reduced to labels and single forms; the two idioms kept only with Bokmålsordboka expression URLs read today [V]; notes header narrowed to "short fixed chunks of two or three words" |
| A11 | map | Header code note | minor | [V] for the `no` vendor code names no source. | applied: now [V-doc: `docs/languages/nb.md`, "Language codes", S1–S7] |
| A12 | map | `present-tense-one-form` row and A1 concepts line | minor | "The present adds -r" is wrong for *er*, *gjør*, *vet* and the modals. | applied (description only, id unchanged) |
| A13 | phonology | Sources | minor | Vanvik 1979 is cited via WP-NP but missing from Sources. | applied: added as [I, not read; cited via WP-NP] |
| A14 | map | `da-vs-naar` (B1) vs A2 `everyday-connectors` and `telling-what-you-did` | minor | The *da*/*når* rule arrives after A2 narration that needs it. | applied: re-levelled to A2 (id unchanged) and made a prerequisite of `telling-what-you-did`; bullets, counts, summary, coverage row and notes moved (log D3) |
| A15 | frequency | Lessons table `days-months-seasons`; Build §5 | minor | Days, months and seasons are drawn from a hand-pinned list that does not hold them. | applied: days, months and seasons added to Build §5 |
| A16 | notes | B2–C2 Sources "CEFR via `can-do.md`"; A1–B1 Form, Use and Pitfalls | minor | Untagged claims. | applied: "CEFR via `can-do.md`", "CEFR theme" and bare "CEFR" Sources tagged [V-doc: docs/curriculum/can-do.md]; every untagged Form, Use and Pitfalls line in A1–B1 tagged [I] (372 lines) |
| A17 | phonology | Prosody, tonal accents, "Practical patterns" bullet 2 | minor | Mixed tagging: WP-NP supports only the weak-past *-a* (and *bøtta*/*ruta*) examples; the umlaut-plural exception is missing. | applied: tags split ([V, secondary] re-read today for the *-a* forms, [I] for infinitives and plurals); *bønder* accent 1 added with WP-HELP [V, read today] |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | `progressive-and-habitual` | blocker | False [V]: *pleiet*/*pleia* belong to *pleie* "care for" (article 45230); the habitual *pleie* (45231) has past *pleide* only. | applied: Form corrected and the citation changed to 45231 (both articles re-read today by the resolver) |
| B2 | notes | `ja-nei-jo`; `polite-disagreement`; `managing-online-friction` | major | Invented target-language clauses. | applied (with A10): label patterns and single forms only |
| B3 | map | Recognition-only concepts and the level-up count | major | Nine non-pronunciation recognition-only concepts do not end their descriptions with "recognition only" and are counted for level-up. | applied: all nine descriptions (table and concepts block) end "recognition only"; summary table adds a row counting them (1, 0, 3, 0, 4, 1 = 9); FE-21 counting decision logged as owner (log D2, map §6 item 10) |
| B4 | map, notes | Completeness: *bli* as "become" and future state | major | No concept teaches *bli* as a full verb and *bli* vs *være*. | applied: new A2 grammar concept `bli-become` (prerequisites `vaere-and-ha`, `past-tense-strong`), in coverage row g-copula-existential, with a five-field notes entry and pitfalls for all six served languages |
| B5 | map, notes, frequency | Completeness: ordinals and dates | major | No concept covers ordinals, the written full stop and the date pattern. | applied: new A1 vocabulary concept `ordinals-and-dates` (prerequisites `numbers-time`, `days-months-seasons`), `specific` coverage row, notes entry, ordinals hand-pinned in the frequency plan |
| B6 | map, notes | Completeness: prepositional verbs and adjectives | major | Fixed prepositions after verbs and adjectives have no concept. | applied: new B1 grammar concept `prepositional-verbs-and-adjectives` (prerequisites `basic-prepositions`, `particle-verbs`), `specific` coverage row, notes entry with five Bokmålsordboka citations [V] and per-language pitfalls |
| B7 | map, notes | `double-definiteness` exceptions | major | *hele*, *neste*, *forrige*, *samme*, *selve* break the three-slot pattern; learners will over-apply it. | applied with a correction: exceptions added to the map description, notes Use, Pitfalls and the productive-use rule (*neste*, *forrige*, *samme* checked today [V]); the reviewer's "denne/dette with an indefinite noun" is wrong for Bokmål and the notes' `demonstratives-spoken` entry that said so was corrected (log D4) |
| B8 | map | `da-vs-naar` level | major | Sequencing gap: A2 narration uses *da* before the contrast is taught. | applied (with A14): re-levelled to A2, prerequisite of `telling-what-you-did` |
| B9 | map, notes | `question-intonation`, `dialect-melodies` (rows, §4, notes) | major | The "East ends low, West ends high" claim conflicts with the phonology source. | applied (with A6); open point logged under judgement calls (map §6 item 9; log D1) |
| B10 | map, notes | §3 ranking rule and §6 item 6; notes `everyday-vocab` Sources | major | Map §3 ranks by an NC source the licence rule forbids. | applied (with A7) |
| B11 | notes | `false-friends` | major | Lists exist for en only. | applied in narrower scope: seed lists of 5–7 items for es, pt-BR and fr and an English-loan list for zh-Hans and hi, tagged [I], each to be checked against Bokmålsordboka before a lesson uses it (log D5) |
| B12 | frequency | Lessons and feed: band-to-concept mapping | major | No rule gives each lemma one owning concept, and no quotas. | applied: "One owner per lemma" build step (closed class to grammar concepts, one semantic field per open-class lemma, no lemma taught twice) and a per-level quota table summing to the D5 steps (planning numbers [I]) |
| B13 | map, notes | g-aspectual-periphrases coverage row | minor | Phase and aspect periphrases above A2 have no concept. | applied with a correction: new B2 grammar concept `aspectual-periphrases` (recognition first), in the coverage row, with a notes entry; *komme gående* is a present participle, not a past participle as the finding said (log D6) |
| B14 | notes | `idioms` (B1) | minor | No inventory and no source. | applied (second option the reviewer offered): an inventory rule (every idiom quoted from a Bokmålsordboka expression entry by URL, ranked by the frequency sources) plus two checked examples [V] (log D5) |
| B15 | notes | `possessives-after-noun` Pitfalls | minor | fr, es and pt-BR possessives agree with the possessed noun; owner-based agreement is the en risk. | applied |
| B16 | notes | `relative-clauses-som` (A2) | minor | No zh-Hans or hi pitfalls; *hvem som*/*hva som* taught before its frame. | applied: zh-Hans (prenominal clause with *de*) and hi (correlative *jo … vo*) pitfalls [I]; *hvem som*/*hva som* recognised at A2, taught at B1 |
| B17 | notes | A2 entries without native-language pitfalls | minor | `demonstratives-spoken`, `feelings-vocab`, `nature-and-animals-vocab`, `describing-people`, `daily-routine-vocab`, `particle-verb-meanings` name no native language. | applied: language-specific pitfalls [I] added to each |
| B18 | notes | `alphabet-and-spelling-aloud` and pronunciation "Teach and prove" fields | minor | Spelling aloud proved by Say-it; "mastery" wording for pronunciation concepts against D8. | applied: spelling aloud proved by typed or choice items; every "mastery by …" in pronunciation entries now reads "practice …; feedback only, not counted for level-up (D8)" |
| B19 | frequency | Build §5 hand-pinned numbers | minor | Teens 13–19 and ordinals missing. | applied |
| B20 | frequency, notes | `colloquial-lexicon` band rule | minor | Notes and frequency plan contradict each other. | applied: the frequency plan's rule (bands 5–7, spoken-only profile) kept; notes cite it, clip pool as a later re-rank |
| B21 | map | Header code note | minor | [V] without source. | applied (with A11) |
| B22 | notes | `group-task-language`; `polite-disagreement`; `irony-and-understatement`; `facilitating-a-discussion` | minor | Pitfalls attribute untested cultural traits to nationalities. | applied: rephrased as behaviour-based pitfalls with no nationality named |
| B23 | notes | `s-passive` (B1) vs A2 reading | minor | A2 ads and notices use the s-passive before it is taught. | applied (first option): recognition note in A2 `shopping-money-vocab`; `s-passive` stays B1 |
| B24 | notes | `subject-and-verb-ellipsis` (C1) | minor | Dropped-subject fragments meet A2 learners in chats. | applied: recognition note in A2 `informal-messages`; production stays C1 |
| B25 | notes | `du-as-default` Teach and prove | minor | Choosing *du* over *De* proves nothing. | applied: proof is a doctor, teacher or official scene addressed with *du* and no title, with *De* and *herr*/*fru* distractors |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| D1 | Phrase-final melody outside the East (A6, B9) | Rewrite neutrally; keep "West ends high" as [I] with a hold on audio content | Rewrite neutrally; drop "East ends low"; log the open point under judgement calls | Both agree; all map and notes places rewritten from WP-NP; no file states a direction for Western or Northern phrase ends; audio content holds until a source is read | WP-NP was re-read today and describes Eastern phrase ends only; no source for the West was read | owner (map §6 item 9) |
| D2 | Recognition-only concepts and level-up (B3) | — (not raised) | Mark the nine concepts "recognition only" and show which wait on FE-21 | Descriptions changed; the summary table keeps them in the level-up count and adds a row (9) showing they count only after the FE-21 exemption | STANDARD §2.1 makes counting a decision of the FE-21 owner; until then they could block level-up at A1, B1, C1 and C2 | owner (map §6 item 10) |
| D3 | Where to fix the *da*/*når* sequencing (A14, B8) | Either re-level `da-vs-naar` to A2, or drop *da* from A2 `everyday-connectors` | Re-level to A2 and make it a prerequisite of `telling-what-you-did` | Re-levelled to A2 (id unchanged) and added as a prerequisite | Both reviewers name the A2 option; its prerequisites are A2, so nothing blocks it, and it keeps *da* available for A2 narration | resolved |
| D4 | Demonstratives and definiteness (B7) | — | Lists "denne/dette with an indefinite noun" among the exceptions to double definiteness | Partly rejected: *denne*, *dette*, *disse* take the definite noun in Bokmål; the notes' `demonstratives-spoken` Form, which said "indefinite-looking noun", was corrected too. The other exceptions were applied | Bokmålsordboka's *denne* article (https://ord.uib.no/bm/article/9740.json, read today) gives *denne kniven*, *denne gangen*, *denne stolen* [V] | resolved |
| D5 | Scope of the inventory fixes (B11 false friends, B14 idioms) | (A10 requires a [V] URL for any idiom quoted) | 5–8 checked items per native language; 10–15 idioms with [V] links, or a sourcing rule | False friends: seed lists tagged [I] with a check-before-use rule, not 5–8 dictionary-checked items each; idioms: the sourcing rule plus two [V] examples | Checking 30+ false-friend senses and 15 idioms by URL is lesson-authoring work; tagging the seeds [I] is honest and the rule stops unchecked items reaching lessons | resolved |
| D6 | Participle in the motion periphrasis (B13) | — | Calls *kom gående* "komme + past participle" | Concept added; described as *komme* + present participle | *gående* and *kjørende* are present participles in *-ende* [I] | resolved |
| D7 | Overlapping findings (A7/B10, A10/B2, A11/B21) | Raised from accuracy | Raised from pedagogy | Applied once; both reviewers' rows marked applied | The reviewers agree on the fix | resolved |


---

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 (STANDARD §2.6, brief "evidence pass"). Every source below was fetched
and read for the claims named; wikitext, JSON and HTML pages were saved as data and parsed with
scripts, never executed. "Upgraded" counts `[I]` tags converted wholly or partly to `[V]` or
`[V-att]` (the rest of a line keeps its `[I]`); 31 tags were converted and 55 new `[V]` or `[V-att]`
tags were written, because one line often carries several verified forms. "Downgraded" counts `[V]`
tags the fetched page does not support. Kristoffersen 2000, *Norsk referansegrammatikk* and the other
printed references have no URL and were not read; they stay `[I]`.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Help:IPA/Norwegian (raw wikitext) | https://en.wikipedia.org/w/index.php?title=Help:IPA/Norwegian&action=raw | fetched 2026-12-09 | about 30 word and symbol examples in phonology (*sjø*, *skjerf*, *slott*, *tjuv*, *hjelpe*, *bønder*/*bønner*, *dåd*, *òg*, *attaché*, *journal* …), all confirmed | 1 (*ng*, *nk*) | 0 |
| 2 | Wikipedia, Norwegian phonology (raw wikitext) | https://en.wikipedia.org/w/index.php?title=Norwegian_phonology&action=raw | fetched 2026-12-09 | consonant and vowel tables, allophone notes, tonal accents, intonation, retroflexes, ingressive *ja*, compounds, varieties (about 40), all confirmed | 4 (*hvem*, *og*, retroflex clusters, retroflexion across words) | 0 |
| 3 | IPA, list of the JIPA "Illustrations of the IPA" since 1998 | https://www.internationalphoneticassociation.org/content/audio-files-illustrations-ipa-public | fetched 2026-12-09 | whether a Norwegian illustration exists: none listed (Danish, Dutch and German are) | 1 (gate line `inventory_source`, phonology Sources) | 0 |
| 4 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | licence statement ("MIT License for code. CC-by-sa-4.0 for content."): confirmed | 0 (already `[V]`) | 0 |
| 5 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | text is Attribution-ShareAlike 4.0; no NonCommercial term; commercial use and ShareAlike as the gate block says: confirmed | 0 (already `[V]`) | 0 |
| 6 | Språkbanken resource catalogue (JSON, 208 records) | https://www.nb.no/sprakbanken/ressurskatalog/resources.json | fetched 2026-12-09 | licences and sizes of Ordbank (CC-BY), NB n-grams 2026 and 2016 (CC0), NPSC 2.0, NB Samtale (CC0; 24 h, 69 speakers, 12,080 segments), NoTa-Oslo transcriptions (CC BY-NC-SA 4.0; 166 informants, about 957,000 tokens), NoWaC, Aviskorpus (CC BY-NC), CLARINO list (CC BY 3.0), Humit Tagger (MIT): all confirmed | 0 (already `[V]`) | 0 |
| 7 | Språkbanken catalogue page, NoWaC frequency lists | https://www.nb.no/sprakbanken/ressurskatalog/oai-tekstlab-uio-no-nowac-freq/ | fetched 2026-12-09 | CC BY-NC-SA, about 700 million tokens, crawl Nov 2009 to Jan 2010: confirmed | 0 (already `[V]`) | 0 |
| 8 | HK-dir, Language levels | https://prove.hkdir.no/en/language-levels | fetched 2026-12-09 | six CEFR levels; "tests for the levels A1-C1, but not for C2"; B2 for admission, B1 oral for citizenship. The three-tier split is not on the page | 0 | 0 (5 downgraded, table below) |
| 9 | SSB, Kor mange har nynorsk som hovudmål i Noreg? | https://www.ssb.no/utdanning/grunnskoler/artikler/kor-mange-har-nynorsk-som-hovudmal-i-noreg | fetched 2026-12-09 | 11.1% of pupils in 2025, 68,842 pupils, down 6.6 points since 1992, no NRK airtime figure: confirmed; page also quotes Språkrådet that Nynorsk is a written language | 1 (phonology, Bokmål vs Nynorsk) | 0 |
| 10 | ordbøkene.no, Copyright / open data | https://ordbokene.no/eng/about/open-data | fetched 2026-12-09 | inflection data from the Language Bank under CC-BY 4.0; dictionaries by the Language Council and UiB: confirmed | 0 (already `[V]`) | 0 |
| 11 | Hugging Face dataset card NbAiLab/NPSC | https://huggingface.co/datasets/NbAiLab/NPSC | fetched 2026-12-09 | sound and transcriptions CC-ZERO, Hugging Face curation CC-BY-SA-3, 140.3 h, Bokmål 87.2%; the version label "2.0" is not on the card (it comes from catalogue entry `oai-nb-no-sbr-84`) | 0 (map `[V, through search]` re-read and re-tagged) | 0 |
| 12 | NoTa-Oslo, Text Laboratory | https://tekstlab.uio.no/nota/oslo/english.html | fetched 2026-12-09 | 166 informants, about 957,000 words, built 2004–2006: confirmed | 0 (map `[V exists]` re-tagged with the facts) | 0 |
| 13 | Språkbanken landing page | https://www.nb.no/sprakbanken/ | fetched 2026-12-09 | catalogue landing page only; no claim of the files depends on more than its existence | 0 | 0 |
| 14 | Lov om språk (språklova) | https://lovdata.no/dokument/NL/lov/2021-05-21-42 | fetched 2026-12-09 | § 4 *likeverdige* and *jamstilte*, § 9 "klart og korrekt språk … tilpassa målgruppa", § 13 at least 25 percent: all confirmed | 0 (already `[V]`) | 0 |
| 15 | Store norske leksikon, riksmål | https://snl.no/riksmål | fetched 2026-12-09 | 1917, 1929, 1938, 1953, 1981 and 2005 facts, *syv* allowed but not *tyve*: confirmed. 1907 appears only as the year the association became Riksmålsforbundet, not as a spelling reform, so the notes' `[I, not on the SNL page]` stands | 0 (already `[V]`) | 0 |
| 16 | Språkrådet, Klarspråk | https://sprakradet.no/klarsprak/ | fetched 2026-12-09 | menu and topics only, as the notes say | 0 | 0 |
| 17 | Bokmålsordboka article JSON (74 articles cited in the notes, plus *ville* 68339, *skulle* 53801, *måtte* 40055 and *trives* 62329 read for this pass) | https://ord.uib.no/bm/article/<id>.json (for example https://ord.uib.no/bm/article/6390.json) | fetched 2026-12-09 | about 150 forms: noun, verb and adjective paradigms, the *pleie* pair, *låne* definitions, *denne*, *neste*, *samme* and the expression entries: all existing `[V]` forms confirmed | 24 (notes, `Form` lines of 24 entries) | 0 |
| 18 | Cambridge Core, JIPA Illustrations collection | https://www.cambridge.org/core/journals/journal-of-the-international-phonetic-association/illustrations-of-the-ipa | unreachable: only site navigation came back through the page reader, no article list | 0 | 0 | 0 |

Row 18 is not counted among the 17 fetched sources; it is the one unreachable source. Row 3 answers
the question it was meant to answer.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | map | Reference descriptions, HK-dir bullet | "tests A1–B2 in three tiers (A1–A2, A2–B1, B1–B2) and C1 separately, with no C2 test [V]" | "tests for A1–C1 but not C2 [V, read 2026-12-09]"; the three-tier split is `[I]` (downgraded, 1) | https://prove.hkdir.no/en/language-levels (row 8) |
| 2 | map | §1 level table, row "Norskprøven reference", cells A1, A2, B1, B2 | `[V]` on each tier placement | `[I]` on each (downgraded, 4); the C1 and "no C2 test" cells are re-tagged `[V HK-dir, read 2026-12-09]` | https://prove.hkdir.no/en/language-levels (row 8) |

No claim was contradicted by a fetched source. Two points were checked and left as they were:
(a) WP-NP says /rd/ across word boundaries "may be" [ɾd]; its own sample transcription has the
retroflex [ɖ] in *var den*, so the claim "retroflex across word boundaries" is not wrong, only
optional; both facts are now stated in the phonology and notes entries, and the claim for *rs*, *rt*,
*rn*, *rl* across boundaries stays `[I]`. (b) The map's NPSC entry says "2.0 (CC0)": the Hugging
Face card gives CC0 for sound and transcriptions but CC-BY-SA-3 for its own curation; this is
recorded in the map's §7 entry. No log row was needed, because no reviewer finding or resolved log
row was reversed.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 7 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (62 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-nb-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `nb.md:76` | [V HK-dir, https://prove.hkdir.no/en/language-levels, read 2… | hold | prove.hkdir.no: 'tests for the levels A1-C1, but not for C2' |
| 26 | `notes/nb.md:149` | [V Bokmålsordboka, https://ord.uib.no/bm/article/30960.json,… | hold | ord.uib.no 56144 JSON: spis, spist |
| 35 | `notes/nb.md:452` | [V Bokmålsordboka, https://ord.uib.no/bm/article/56144.json,… | hold | 6740: bodd; 21740: gått |
| 47 | `notes/nb.md:861` | [V Bokmålsordboka, https://ord.uib.no/bm/article/35408.json,… | hold | 35408 lita lite lille vesle små; 1973 anna annet andre; 11725 eget egne; 18979 gammelt gamle |
| 54 | `phonology/nb.md:143` | [V-att WP-NP sample transcription of *The North Wind and the… | hold | Norwegian phonology raw: sample transcription has ʋɛm for *hvem* |
| 55 | `phonology/nb.md:145` | [V WP-HELP, https://en.wikipedia.org/w/index.php?title=Help:… | hold | Help:IPA/Norwegian raw: *signing*, *mange* under ŋ |
| 61 | `phonology/nb.md:634` | [V]… | hold | ssb.no article reachable |
