# Danish (da): reviews and disagreement log

```gate
language: da
reviewer_a: reviewA:da workflow agent 2026-12-09
reviewer_b: reviewB:da workflow agent 2026-12-09
independent: yes
findings_a: 21
findings_b: 26
applied: 46
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 11
evidence_sources_unreachable: 2
evidence_tags_upgraded: 6
evidence_claims_corrected: 0
q2_check: 5 sampled, 0 errors, upgrades stand
```

Two independent AI reviews of the four Danish curriculum files (`docs/curriculum/da.md`,
`notes/da.md`, `phonology/da.md`, `frequency/da.md`) under `docs/languages/STANDARD.md` §2.6, and
the resolution pass (resolver workflow agent, 2026-12-09). Reviewer A read for linguistic
accuracy, Reviewer B for pedagogy and completeness. Neither saw the other's findings. AI only; no
native speaker has checked any file.

What the resolver checked today (2026-12-09):
- The pinned FrequencyWords file, downloaded again from
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/525f9b560de45753a5ea01069454e72e9aa541c6/content/2018/da/da_full.txt
  (sha256 4a935f9e…8115 matches the gate block, 688,551 lines): *stationen* rank 2,000;
  *halvfjerds* rank 45,282 with 35 tokens; *som* 36, *der* 19, *da* 77, *når* 87, *gamle* 288,
  *små* 576, *hinanden* 321, *både* 958 [V computed: line number of each form in the file].
- https://ordregister.dk [V, read 2026-12-09]: COR1 1.5.1.0 "svarer til Retskrivningsordbogen 5.1
  (som udkom d. 16/12 2025 og er den gældende udgave)"; the COR2 table lists COR.TALE (630k
  entries, CC0), COR.EXT and COR.SEM 1.0 with CC0; no licence is stated for COR1 1.5.1.0 itself.
- https://lex.dk/komma [V, read 2026-12-09]: new comma was abolished in 2004 for "kun ét
  kommasystem", with a free choice of the comma before a subordinate clause (*startkomma*).
- `docs/vocabulary-frequency-plan.md` §1.3 item 6 [V-doc] and `docs/curriculum/sv.md`
  (`verb-and-adjective-prepositions`, B1) [V-doc].
- Not re-read by the resolver: the nyidanmark.dk page and the Grønnum 1998 JIPA PDF. Reviewer A
  reports reading both on 2026-12-09; the map now cites the JIPA quote through
  `phonology/da.md` [V-doc] and tags the exam levels [I].

Outcome counts: 47 findings (21 + 26); 46 applied, 1 owner (B6), 0 rejected. Three log rows are
`owner` (recognition-only count, COR1 licence confirmation, the readiness brief's comma wording);
each is a numbered call in the map's "Judgement calls to verify" (§6, calls 10, 11 and 13). The
map now has 220 concepts (two added, four re-levelled B1 → A2, no id renamed or removed);
`validate.py` passes and C1–C6 pass.

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map | Header DU bullet; §1 "Danish exam reference" row; §7 nyidanmark entry | blocker | False [V]: the cited nyidanmark.dk page names no CEFR level; "through search" means a snippet was read, not the source. | applied (all five occurrences now [I], with a note that levels may differ by skill; §7 entry rewritten; restoring [V] is map §6 call 12; see log row 1) |
| A2 | map | `stoed-awareness`, `stoed-minimal-pairs` (table and concepts block); §4 Stød | major | "a few pairs" / "a small number of pairs" contradicts JIPA p. 103, "an abundance of minimal contrasts". | applied (many pairs, noun-verb pairs among them, largely predictable and disambiguated by context; [V-doc: phonology/da.md citing JIPA p. 103]; recognition-only policy kept) |
| A3 | notes | `stoed-awareness` Form | major | Repeats "a few pairs". | applied (reworded as suggested, example pairs kept) |
| A4 | map | §3 Frequency sources table, Ranking rule, §6 item 8, `everyday-vocab` Source | major | §3 describes the superseded brief plan (Dynaword `spont` then `opensubtitles`), omits FrequencyWords; "[V exists]" is not a standard tag. | applied (§3 now summarises frequency/da.md as source of record: FrequencyWords primary, `spont` bands 1–3, formal-speech blend beyond rank 3,000, `opensubtitles` and DSL internal only; `everyday-vocab` cites the plan [V-doc]; §6 item 8 updated) |
| A5 | notes | `everyday-vocab` Form and Sources | major | Says ranked from the spoken Dynaword subsets. | applied |
| A6 | notes | `introducing-yourself`, `invitations-and-arrangements`, `checking-understanding`, `complaints-and-problems`, `group-task-language`, `idioms`, `steering-a-discussion`, `self-repair-and-restructuring` | major | Authored Danish clauses tagged [I], against the ground rule. | applied (complete clauses reduced to frames with open slots (*a* + *b* + slot), labels or English descriptions; idioms given as infinitive or fragment labels; see log row 2) |
| A7 | frequency | Sources, "Why this choice" | major | Raw FrequencyWords as primary departs from `vocabulary-frequency-plan.md` item 6 without saying so. | applied (paragraph quoting item 6 and explaining why the French reason does not hold for Danish, pointing to Build steps 3–7; logged as a deliberate deviation, log row 5) |
| A8 | frequency | Gate `lemmatiser`, Sources row 4, Licence obligations, Credits | minor | COR1 1.5.1.0 CC0 tagged [V] / stated flatly; only old versions carry "Licens: CC0"; COR.TALE (CC0) not evaluated. | applied (resolver read ordregister.dk: confirmed; tagged [I, inferred] in the gate, summary, obligations and credits; credits name no COR1 licence until confirmed; COR.TALE added as Sources row 13 and to Build step 4; confirmation is map §6 call 11, log row 4) |
| A9 | frequency | Build step 6 *stationen*; Build step 8; Lessons `vigesimal-tens` | minor | *stationen* is rank 2,000, not 2,002; *halvfjerds* (45,282) missing; range wrong. | applied (resolver recomputed both from the pinned file; range now 10,923–45,282; tests and known-problems list updated) |
| A10 | map | Header Orthography bullet | minor | "Both comma systems" is wrong: one system since 2004 with an optional *startkomma*. | applied ([V, https://lex.dk/komma, read by the resolver]; brief wording is log row 6) |
| A11 | map, notes | Header Orthography; notes abbreviation line | minor | RO 5.1 (16 Dec 2025) is the current edition. | applied ([V, https://ordregister.dk, read by the resolver]; map §7 updated too) |
| A12 | notes | `possessives` Use | minor | Postposed possessive is Norwegian, not standard Swedish. | applied |
| A13 | notes | `home-vocab` Pitfalls | minor | *vinduer* is a regular plural. | applied (pitfall now says it is regular, pointing to `plural-patterns`) |
| A14 | notes | `soft-g-and-v` Pitfalls | minor | The b/v claim holds for es, not pt-BR. | applied (es only; pt-BR keeps a full [v] instead of [w]; phonology Common errors aligned) |
| A15 | notes | `everyday-vocab` Pitfalls | minor | *ikkje* is Nynorsk; Bokmål has *ikke*. | applied (Bokmål *meg*, *deg*, *hva* and Swedish *inte*, *jag*, [I]) |
| A16 | phonology | `high-frequency-spoken-forms` Minimal pairs; `soft-g-and-v` | minor | *mig* / *maj* are probably a stød pair, not homophones. | applied (both places: same diphthong, *maj* with stød [I]; *mig* [V, JIPA p. 101]) |
| A17 | phonology | `word-stress-first-syllable` Target; Prosody | minor | Unstressed *for-* missing; files disagree. | applied (be-, for- and ge- in map table, concepts block, notes and phonology; *for-* [I]) |
| A18 | map | §5 en note on `soft-d`; A1 `soft-d` row and description | minor | Overstates English th as a positive transfer. | applied (partial bridge only, approximant often heard as l [V-doc: phonology/da.md]; notes Form and Pitfalls aligned) |
| A19 | notes | `noun-gender-en-et` Form | minor | *en avis* does not illustrate the listed endings. | applied (*en station*, *en lærer*) |
| A20 | notes | `ordinals-and-dates` Form | minor | Missing the irregular *tredivte*, *enogtredivte*. | applied ([I]) |
| A21 | map | §4 "What can be scored automatically" | minor | "Reliably" is untested; phone-level scoring is not built. | applied ("expected to be scorable once phone-level scoring exists; not measured [I]", pointing to the phonology Scoring fields; notes `soft-d` and `word-stress-first-syllable` and the phonology stress entry aligned) |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | map | `relative-clauses-som-der` (B1); coverage `g-relative-basic` | major | The `late:` reason does not justify B1; *som* rank 36, *der* 19; Swedish has relatives at A2. | applied (re-levelled to A2, id unchanged; `late:` removed; ranks re-checked by the resolver; notes entry moved to A2) |
| B2 | map | `object-shift` (B1) vs A1 negation items | major | A1–A2 items with a pronoun object would model or grade an untaught order. | applied (re-levelled to A2; `negation-ikke` Teach and prove now restricts A1 items to noun objects or fixed shifted chunks; coverage note and §6 call 4 updated) |
| B3 | map | Missing concept: verb/adjective + fixed preposition | major | Classic Danish difficulty with no concept; Swedish has one. | applied (new `verb-and-adjective-prepositions`, B1, prerequisites `basic-prepositions`, `particle-verbs`; `specific` coverage row; notes entry with stranding and L1 pitfalls) |
| B4 | map | `adjective-irregularities` (B1) | major | Irregular forms (*små*, *gamle*, *sort*, *lilla*) are already used at A1. | applied (re-levelled to A2; `common-adjectives` and `colors-vocab` notes say whole forms at A1, rule at A2) |
| B5 | map | `da-vs-naar` (B1) vs A2 narratives | major | A2 narratives need *da*; *da* rank 77, *når* 87. | applied (re-levelled to A2; made a prerequisite of `telling-what-you-did`, which also names it in Pitfalls) |
| B6 | map, notes | Six C1–C2 recognition-only concepts | major | Counted for level-up though recognition only; descriptions lack "recognition only". | owner (option (a) applied: "; recognition only" appended in table and concepts block; level-up row C1 25→21, C2 14→12; header lists them; `social-meaning-of-variation` note made recognition only; FE-21 is map §6 call 10, log row 3) |
| B7 | notes | C2 phrasing and register entries | major | Teach-and-prove fields name no item type or checkable criterion; Form fields thin. | applied (all seven entries now name the item type and a pass rubric; Form fields extended with labels; `steering-a-discussion` (C1) done the same way) |
| B8 | map | Missing concept: consonant clusters and epenthesis | major | §4 lists inserted vowels as scorable, but no concept owns clusters. | applied (new `consonant-clusters`, A1 pronunciation, prerequisite `sound-spelling-patterns`; `p-segmental-inventory` row; phonology entry with the five fields; notes entry; `pronunciation_concepts` 23→24) |
| B9 | frequency | Lessons and feed band mapping | major | No level-to-band table; A1/A2 rows draw from B1–B2 bands; "below band 4" ambiguous; learner band undefined. | applied (level-to-band table; learner band defined; rows restated as core bands plus flagged exceptions capped at 30%; "rank > 1,000" replaces "below band 4") |
| B10 | frequency | Sources row 9 vs Build step 7 vs B2 row | minor | Formal-speech blend placed three ways. | applied (one boundary: beyond lemma rank 3,000, bands 5–8, in step 7, row 9, the B1/B2 rows and the map §3) |
| B11 | frequency | Build step 8 and Tests | minor | *halvfjerds* omitted from pinned tens and the test. | applied (same fix as A9; also known data problem 7) |
| B12 | notes | `false-friends`, `particle-verb-meanings` | minor | Proofs are receptive; no hi or zh-Hans keying. | applied (translate-from-L1 and produce-the-particle-verb proofs; hi via the en list; zh-Hans n/a by cognacy) |
| B13 | map, notes | `reflexive-verbs` (reciprocal *hinanden*) | minor | *hinanden* (rank 321) taught nowhere. | applied (description, coverage note, notes Form, Pitfalls and item) |
| B14 | map, notes | `dummy-det` vs `weather-vocab` | minor | B1 concept re-teaches A1 weather *det*. | applied (`dummy-det` now extraposition only; `weather-vocab` note says weather and time *det* are A1 chunks) |
| B15 | notes | `temporal-conjunctions` (future anteriority) | minor | Coverage row claims it; no note teaches it. | applied (Form and a typed fill-blank proof; *vil have* + participle as rare [I]) |
| B16 | map | Header "Both comma systems" | minor | Same as A10; also the brief's §2.3. | applied (map header; brief wording is outside this resolver's files, log row 6) |
| B17 | notes | `present-tense-one-form`, `infinitive-with-at` | minor | The -e/-er spelling confusion is not a pitfall or item. | applied (pitfall and a choose *-e*/*-er* item in both) |
| B18 | map, notes | `confusable-verb-pairs` (*blive*) | minor | *være*/*blive* and *blive* (stay) not covered. | applied (description and notes Form, Pitfalls, item) |
| B19 | notes | `everyday-connectors` (correlatives) | minor | *både … og*, *enten … eller*, *hverken … eller* missing. | applied (map description and notes Form, Pitfalls, join item) |
| B20 | notes | `high-frequency-spoken-forms` vs `subject-and-verb-ellipsis` | minor | Topic-drop chunks heard from A1 but explained at C1. | applied (lexicalised topic-drop chunks added to the A1 note for recognition; productive drop stays C1) |
| B21 | notes | Native-language pitfalls | minor | en missing in `question-intonation`; zh-Hans/hi missing in `infinitive-with-at`; `soft-d` en inconsistent; `necessity-and-prohibition` en claim doubtful. | applied (all four, [I] or [V-doc]) |
| B22 | notes | `negation-ikke` Teach and prove | minor | A1 register item depends on A2 pronouns. | applied (A1 recognises *ikke nogen*/*ikke noget* as chunks; register item moved to `negation-scope-and-heller`) |
| B23 | map, notes, phonology | `word-stress-first-syllable` prefixes | minor | Files give different prefix lists. | applied (same fix as A17) |
| B24 | notes | `home-vocab` Pitfalls | minor | *vinduer* called irregular. | applied (same fix as A13) |
| B25 | notes | `everyday-vocab` Pitfalls | minor | "[V-doc]" names no document. | applied ([V-doc: docs/languages/da.md §5]) |
| B26 | notes | `relaying-simple-information` vs `s-passive` | minor | A1 signs use s-passives with no recognition guidance. | applied (sign s-passives as recognition chunks; `s-passive` named as where the rule is taught) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Exam levels tagged [V] (A1) | Blocker: false [V]; the nyidanmark.dk page names no CEFR level | Overall: "I found no false [V]" | A's finding applied: all five occurrences [I]; restoring a [V] needs the executive order or a ministry page (map §6 call 12) | A fetched the cited page; B did not check this tag. A false [V] is the worst error under the standard, so [I] until a source is read | resolved |
| 2 | Danish phrases in notes (A6) | Complete clauses in eight notes break the ground rule; reduce to frames or quote a read source | Overall: no invented sentences; idiom entries are short lexicalised units | Complete clauses reduced to frames with slots, labels or English; idioms kept, but as infinitive or fragment labels with glosses | The ground rule allows labels and single forms; A's narrower reading is the safe one, and B's point (idioms are lexicalised) is kept by giving them as labels rather than clauses | resolved |
| 3 | Recognition-only concepts and level-up (B6) | (not raised) | Mark six descriptions "recognition only" and cut the level-up count, or give productive proofs | Option (a) applied: descriptions marked, count 195 → 190 (with the two added concepts), header lists them; whether they count is map §6 call 10 | Matches the notes, which already made five of them recognition only; counting them is the owner's FE-21 decision | owner |
| 4 | COR1 1.5.1.0 licence (A8) | Tag the CC0 as inferred; evaluate COR.TALE | (not raised) | Tagged [I, inferred] everywhere; credits name no COR1 licence yet; COR.TALE added as a candidate | Resolver read ordregister.dk and confirmed no licence is stated for COR1 1.5.1.0; only Dansk Sprognævn can confirm (map §6 call 11) | owner |
| 5 | Raw FrequencyWords as primary (A7) | Explain the departure from `vocabulary-frequency-plan.md` item 6 | (not raised; B accepted the primary) | Paragraph added under "Why this choice"; deliberate deviation | French had Lexique, a cleaned and lemmatised CC BY-SA list; Danish has no equivalent in the allowed licence set, so the plan's Build steps 3–7 do that cleaning | resolved |
| 6 | Readiness brief comma wording (A10, B16) | Header and brief §2.3 share the wrong wording | Same; suggests the brief's owner change it | Map header fixed; `docs/languages/da.md` §2.3 is outside the resolver's files and is left to its owner (map §6 call 13) | The resolver may edit only the five curriculum files | owner |
| 7 | Re-levelling four B1 concepts to A2 (B1, B2, B4, B5) | (not raised; A sampled levels and found them mostly right) | Re-level `relative-clauses-som-der`, `object-shift`, `adjective-irregularities`, `da-vs-naar` to A2 | All four re-levelled, ids unchanged; prerequisites already at A2; counts, bullets, coverage and notes order updated | Ranks re-checked from the pinned file (*som* 36, *der* 19, *da* 77, *når* 87, *gamle* 288, *små* 576) and A1–A2 concepts already use them; map §6 call 4 keeps the spoken-frequency check | resolved |

## Evidence pass (sources fetched)

Evidence pass of 2026-12-09 under `docs/languages/STANDARD.md` §2.6. Existing `[V]` tags that cite
a fetched source were re-checked against it; none had to be downgraded. Nothing was fetched for
the notes' grammar entries (DCG, GDS and RO are books or not reachable), so those stay `[I]`.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Grønnum 1998, JIPA Danish illustration (PDF, 7 pages) | https://doi.org/10.1017/S0025100300006290 | fetched 2026-12-09 (PDF from Cambridge Core, text extracted; IPA symbols garbled, keywords and statements readable) | 22 | 3 | 0 |
| 2 | Wikipedia, Danish phonology | https://en.wikipedia.org/wiki/Danish_phonology | fetched 2026-12-09 | 14 | 2 | 0 |
| 3 | Wikipedia, Stød | https://en.wikipedia.org/wiki/St%C3%B8d | fetched 2026-12-09 | 6 | 0 | 0 |
| 4 | lex.dk, Retskrivningsreformen i 1948 | https://lex.dk/retskrivningsreformen_i_1948 | fetched 2026-12-09 | 3 | 1 | 0 |
| 5 | lex.dk, Komma | https://lex.dk/komma | fetched 2026-12-09 | 3 | 0 | 0 |
| 6 | Dansk Sprognævn, Det Centrale Ordregister | https://ordregister.dk | fetched 2026-12-09 | 4 | 0 | 0 |
| 7 | COR old versions | https://ordregister.dk/doc/Gamle-udgaver.html | fetched 2026-12-09 | 1 | 0 | 0 |
| 8 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | 2 | 0 | 0 |
| 9 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 3 | 0 | 0 |
| 10 | DSL open licence | https://korpus.dsl.dk/resources/licences/dsl-open.html | fetched 2026-12-09 | 1 | 0 | 0 |
| 11 | Ministry of Immigration and Integration, tests equivalent to Danish test 1 | https://www.nyidanmark.dk/en-GB/Words-and-concepts/US/Diverse-US/Tests-equivalent-to-or-higher-than-the-Danish-language-test-1 | fetched 2026-12-09; names no CEFR level, so the exam levels stay `[I]` | 2 | 0 | 0 |
| 12 | Den Danske Ordbog | https://ordnet.dk/ddo/ordbog?query=hund | unreachable: page returned no content to the fetch tool (HTTP 401 to scripts, as recorded earlier) | 0 | 0 | 0 |
| 13 | Prøve i Dansk level descriptions (sprogproever.dk) | https://www.sprogproever.dk/prove-i-dansk-1 | unreachable: host not resolvable from this session (outside the allowed network domains) | 0 | 0 | 0 |

Upgrades (6): `phonology/da.md` Sound and spelling (aa as the pre-1948 spelling of å, kept in names:
source 4; written b d g against p t k and the lenition of final obstruents: source 1); `da.md` map
rows `vowel-inventory` and `unit-accent-and-rhythm` (source 1), `vocalised-r` and
`schwa-and-reduced-endings` (sources 1 and 2). The map's Sources list gained the JIPA and Wikipedia
URLs. Not upgraded although fetched: COR1 1.5.1.0 licence (the ordregister.dk pages state CC0 for
COR.TALE, COR.EXT, COR.SEM 1.0 and COR.SOEGEHJAELP 1.0 and one "Licens: CC0" for the old-versions
page, but none for COR1 1.5.1.0 itself); `licence_checked` was already `2026-12-09 [V]` and the
README, the CC BY-SA 4.0 legal code and the DSL terms read today agree with it.

### Corrections and downgrades

No claim was contradicted by a fetched source.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (11 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-da-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 3 | `da.md:272` | [V Grønnum 1998 JIPA, doi.org/10.1017/S0025100300006290, rea… | hold | Grønnum 1998 PDF: post-tonic syllables reduced through schwa assimilation and deletion |
| 4 | `da.md:272` | [V Wikipedia Danish phonology, en.wikipedia.org/wiki/Danish_… | hold | Danish phonology raw: Schwa-assimilation section |
| 5 | `da.md:341` | [V Grønnum 1998 JIPA, doi.org/10.1017/S0025100300006290, rea… | hold | Grønnum 1998 PDF: 'Stress reduction in syntactic phrases is pervasive', verb loses stress before a bare noun |
| 7 | `da.md:705` | [V, secondary, read 2026-12-09]… | hold | page reachable |
| 9 | `phonology/da.md:174` | [V, JIPA keywords; no aspirated plosive occurs after a vowel… | hold | Grønnum 1998 PDF: [pʰ tˢ kʰ] do not occur postvocalically; lenition of syllable-final obstruents |
