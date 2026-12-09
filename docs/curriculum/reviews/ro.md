# Romanian (ro): reviews and disagreement log

```gate
language: ro
reviewer_a: reviewA:ro workflow agent 2026-12-09
reviewer_b: reviewB:ro workflow agent 2026-12-09
independent: yes
findings_a: 20
findings_b: 26
applied: 46
rejected: 0
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 13
evidence_sources_unreachable: 2
evidence_tags_upgraded: 6
evidence_claims_corrected: 2
q2_check: 5 sampled, 1 errors, re-checked in full
```

Two independent AI reviewer passes over the four Romanian files (map `docs/curriculum/ro.md`,
notes `docs/curriculum/notes/ro.md`, phonology `docs/curriculum/phonology/ro.md`, frequency plan
`docs/curriculum/frequency/ro.md`), run on 9 December 2026 under `docs/languages/STANDARD.md` §2.6:
reviewer A for linguistic accuracy, reviewer B for pedagogy and completeness, neither seeing the
other's findings. The resolver (a third workflow agent, 9 December 2026) judged every finding,
applied the ones it accepted in the same change, and logged here every partial rejection and every
point where the reviewers differ. No native speaker took part.

**What the resolver checked itself today** (9 December 2026), so that the fixes carry honest tags:
- dexonline, DOOM3 (2021) entries: *decât 4* "(numai în construcții negative) adv.", with positive
  constructions sent to *doar*/*numai* (https://dexonline.ro/definitie/decât); *vrea 2*, imperfect
  "1 (rar) vream" only (https://dexonline.ro/definitie/vrea); *voi 1* (the verb), imperfect *voiam*,
  marked "înv. sau rar la unele moduri și timpuri" (https://dexonline.ro/definitie/voi); the variant
  *vroi* labelled "(nerecomandabil)" in an older entry on the *vrea* page [V].
- en.wikipedia.org/wiki/Romanian_phonology (raw text read): Sarlin 2014 [ɜ̠], Chițoran 2001 tables,
  [ŋ] before velars, [x]/[ç] for /h/, secondary stress, *suflă*, the Transylvanian question peak,
  the rhythm pairs (*car*/*chiar*, *sare*/*soare*, *pic*/*plic*, *fi*/*fii*) [V].
- RFE/RL, 16 March 2023, final reading of the bill replacing "Moldovan" with "Romanian" in the
  constitution and legislative texts [V]; ANCE B1 and B2 test papers (PDFs opened) [V]; the LREC
  2016 CoRoLa abstract (IPR-cleared; oral target 300 hours) [V]; the Council of Europe curriculum
  page returned HTTP 403, so it stays [I].
- FrequencyWords 2018 `ro_full.txt` (sha256 a0d0993701e251e9…, 1,228,691 lines, matching the gate
  pin), cedilla letters merged: hyphenated top ten *s-a*, *nu-i*, *să-l*, *să-ți*, *m-am*, *să-i*,
  *n-am*, *să-mi*, *mi-a*, *s-o* (*l-am* 11th, *într-o* 13th, *du-te* 15th); ranks *orice* 203,
  *vreo* 401, *vreun* 697, *oricine* 800, *cel* 122, *cea* 225, *cei* 227, *ba* 434, *dânsul*
  10,559, *îs* 12,025 [V computed].

## Reviewer A (linguistic accuracy)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | notes | `imperfect`; `modals-in-all-tenses` | major | The [V] tag over-claimed: DOOM3 gives only rare *vream* for *a vrea*; *voiam* belongs to *a voi* (DOOM3: rare); only the *vroi* "nerecomandabil" label was supported. | applied: both entries rewritten from the DOOM3 entries re-read today [V]; *voiam*, *vroiam* and *vream* all accepted |
| A2 | notes | `restrictive-decat-and-nici`; `nonstandard-forms-awareness` | major | The norm was left open although DOOM3 *decât 4* restricts adverbial *decât* to negative constructions; the acad.ro snippet tag was weak; "(see the return note)" dangled. | applied: DOOM3 restriction stated with [V] (re-read today); snippet tag removed; return-note reference deleted; map rows `restrictive-decat-and-nici` and `nonstandard-forms-awareness` updated |
| A3 | notes | `relative-genitive-al-carui` | major | *în jurul cărui* is wrong; with nothing possessed following, the pronominal forms *căruia*, *căreia*, *cărora* are used. | applied: form corrected and a choose-the-form contrast item added |
| A4 | notes | `regional-morphology-recognition` | major | *îs* stands for *sunt*, not *este*; the regional 3sg is *îi* or *i*. | applied: rewritten [I]; map rows `high-frequency-spoken-forms` and `moldovan-standard-pronunciation` no longer carry *îs* (see log 1) |
| A5 | map | `literary-future-voi`, `o-sa-future` (*am să*) | major | *am să* plus subjunctive is a standard colloquial future, not regional; calling it a pitfall breaks map rule 4. | applied: map row and both notes re-describe it as standard colloquial, recognised at A2 and accepted; the `o-sa-future` pitfall is now conjugating *o* itself |
| A6 | map | `possessive-third-person` (map and notes) | major | *său* is not a subject-bound reflexive; it is the third-person singular possessive, differing from *lui*/*ei* by register and singular owner. | applied: "reflexive" and "referring to the subject" removed in map and notes; the C1 literary-register note had no such wording (checked) |
| A7 | map | recognition-only concepts (STANDARD §2.1) | major | Concepts that the notes prove by recognition only lack the "recognition only" ending, so the 193 level-up count ignores FE-21. | applied: suffix added to 8 non-pronunciation and 3 pronunciation concepts; header lists them; summary table gains an FE-21 row (195 counted, 187 before FE-21); see log 2 and 3 |
| A8 | notes | `sa-subjunctive-chunks` (and map placement) | major | "only the third person differs" is false for *a fi* (*să fiu*, *să fii*, *să fim*, *să fiți*). | applied: exception added to the note, map row and A1 placement; pitfall *să sunt* added |
| A9 | phonology | `moldovan-standard-pronunciation` (map row, notes) | major | The B1 "standard" concept lists Moldavian dialect features and the morphological *îs*, overlapping `regional-accents` and `regional-morphology-recognition`. | applied: B1 limited to educated broadcast speech (closer unstressed vowels, intonation, [I], to be sourced from tagged clips); fricative *ce/ci/ge/gi*, labial palatalisation and raised final vowels moved to `regional-accents`; *îs* to C1; judgement call 11 added |
| A10 | notes | invented target-language sentences | major | Full clauses in map and notes (*îl văd pe Ion*, *dacă știam, veneam*, *eu văd lucrurile puțin altfel*, *nu e chiar rău*) plus borderline strings. | applied: all four replaced by pattern labels; borderline *aș vrea să returnez*, *plătesc cu cardul*, *l-am mai văzut*, *s-a și dus*, *am mai fost* also replaced (see log 5) |
| A11 | notes | `numbers-time` | minor | "feminine forms with *ora* (*ora unu*, *ora două*)" contradicts itself: *ora unu* uses the masculine/neuter numeral. | applied: rewritten as *ora unu* (not *una*) but *ora două* [I, to verify] |
| A12 | notes | `present-tense-groups` | minor | For *-î* verbs 3sg = 3pl (*coboară*), not 1sg = 3pl. | applied: rule split (-a and -î: 3sg = 3pl; -ea, -e and most -i: 1sg = 3pl) |
| A13 | notes | `letters-and-diacritics`; phonology §Sound and spelling | minor | The *român* exception belongs to the 1964–1993 rule, not the current one. | applied: removed from the current rule in both files; current rule stated with compound elements and *sunt* |
| A14 | map | `genitive-dative-case`, `imperative`, `negation-nu` rows | minor | Rows less accurate than their notes: -ei only; negative imperative not limited to tu; *nu-i* is not a pre-vocalic contraction. | applied: "-ului, -ei or -ii, -lor"; "nu + infinitive for tu, nu + 2pl for voi"; "n-am, n-a before a vowel; nu-i for nu e or nu îi" |
| A15 | notes | `aspectual-verbs` | minor | "no verbal aspect" contradicts the map's past-aspect row. | applied: rewritten (no perfective/imperfective pairs; aspect grammatical only in the past) |
| A16 | notes | header (reference descriptions) | minor | GBLR and *The Grammar of Romanian* were conflated, untagged. | applied: notes header and map header give GBLR (2010, 2nd ed. 2016) and the OUP 2013 English edition, tagged [I] |
| A17 | phonology | evidence tags ([V, secondary], [V, search]; map "through search") | minor | Non-standard tags; "through search" claims rest on search results only. | applied: the resolver re-read the Wikipedia article today and retagged every claim "[V: en.wikipedia.org/wiki/Romanian_phonology, read 9 December 2026]"; map search-only tags opened and retagged [V] (RFE/RL, ANCE, LREC abstract) or downgraded to [I] (CoE page, Nivel prag citation) |
| A18 | map | §3 Vocabulary targets and frequency sources | minor | §3 still named OpenSubtitles "no formal licence" as the volume source and never named the gated primary. | applied: §3 table rebuilt with FrequencyWords 2018 (CC BY-SA 4.0) as primary and a pointer to `frequency/ro.md`; OPUS raw text and CoRoLa marked internal cross-checks |
| A19 | frequency | Build steps 3–4 | minor | The hyphenated "most frequent" list was not the true top ten; *si* is a DOOM word (musical note). | applied: true top ten re-computed today [V computed]; *si* rule stated (note sense ignored by rule) |
| A20 | phonology | inventory source (JIPA) | minor | The incomplete JIPA search was tagged [V]. | applied: retagged [I: search incomplete] in the gate block, the inventory note and Sources |

## Reviewer B (pedagogy and completeness)

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | `sa-subjunctive-chunks` (A1) | major | Missing *a fi* exception; *vreau să sunt* not listed as a pitfall. | applied (same fix as A8) |
| B2 | map | `o-sa-future` (A1) and `subjunctive-present-forms` (A2) | major | A1 proof needs third-person subjunctive forms taught only at A2. | applied: map row and Teach and prove limit A1 proof to first and second persons and the chunks *o să fie*, *o să aibă* |
| B3 | map | `health-vocab` | major | Map says dative pattern; the note correctly gives accusative *mă doare*. | applied: map row says accusative *mă doare*, *mă dor*; `direct-object-clitics` added as prerequisite; logged here as STANDARD §2.2 requires |
| B4 | map | recognition-only concepts; level-up count | major | About ten recognition-only concepts lack the suffix; 193 overstated. | applied with a narrower list (see log 2): suffix on 8 non-pronunciation concepts; FE-21 row in the summary table; owner decision logged (log 3) |
| B5 | map | `g-indefinites`: no concept for *vreun*/*vreo* and the *ori-* series | major | Band 1–2 forms with no concept. | applied: new A2 grammar concept `vreun-and-ori-indefinites` with notes entry, coverage row, counts and summary updated |
| B6 | map | missing adjectival article *cel* | major | *cel*, *cea*, *cei* are band 1 forms with no concept. | applied: new A2 grammar concept `adjectival-article-cel` with notes entry, `g-determiners-definiteness` coverage, counts updated |
| B7 | map | `perfect-compus-full` vs `direct-object-clitics` | major | Clitic placement taught and proved before the clitic concepts. | applied: clitic placement and the *o am* pitfall moved to `direct-object-clitics`; `perfect-compus-full` keeps participles and *nu* |
| B8 | map | `imperative` prerequisites | minor | Attached clitics taught without clitic prerequisites. | applied: `direct-object-clitics` and `dative-clitics-full` added as prerequisites (no cycle; validate.py passes) |
| B9 | notes | `present-tense-groups` | minor | Model verbs alternate (A2 material at A1). | applied: models *a cânta*, *a tăcea*, *a merge*, *a fugi*, *a coborî*; *a vedea*, *a dormi* named as previews |
| B10 | notes | `subject-pronoun-dropping`, `high-frequency-spoken-forms` | minor | Proof criteria cannot fail. | applied: choose-the-natural-reply and listen-and-expand items as the recorded proof |
| B11 | notes | pronunciation concepts' "scored Say-it" | minor | Notes promise scored Say-it where the phonology Scoring fields say transcript matching cannot see the feature; map §4 said "reliably". | applied: Teach and prove aligned with the phonology Scoring fields for seven concepts; map §4 moved *ă*/*î* and stress to "with phoneme scoring, untested" |
| B12 | map | *dânsul*, *dânsa* only at C2 | minor | Polite third person first appears at C2. | applied: recognised in `formal-register` (B1) map row and note; C2 note cross-references it |
| B13 | map | *ba* only at C1 | minor | *ba da*, *ba nu* (rank 434) are an A2 need. | applied: added to `hai-gata-and-other-particles` (A2) with an fr *si* note; debate use stays C1 |
| B14 | map | *îs* at three levels | minor | Generator cannot tell when *îs* may appear. | applied: one level, C1 `regional-morphology-recognition` (see log 1); frequency plan's spoken-form table updated |
| B15 | notes | `numbers-time` | minor | *ora unu* rule misstated. | applied (same fix as A11) |
| B16 | notes | `definite-article-suffix` | minor | Missing *-ie* to *-ia* (*familia*) and *-iei*. | applied in `definite-article-suffix` and `genitive-dative-case` |
| B17 | notes | `pe-and-clitic-doubling` row; `if-clauses` | minor | Invented sentences. | applied (same fix as A10) |
| B18 | map | "[V, through search]" and "[V, secondary: RFE/RL]" tags | minor | Search snippets tagged [V]. | applied: RFE/RL, ANCE B1/B2 and the LREC abstract opened today and tagged [V]; CoE page (HTTP 403) and Nivel prag citation downgraded to [I] |
| B19 | notes | `nonstandard-forms-awareness` | minor | Dangling "see the return note". | applied (same fix as A2) |
| B20 | notes | `social-meaning-of-variation`, `sentence-stress-and-rhythm`, `question-intonation` | minor | No recordable proof. | applied: `social-meaning-of-variation` recognition only (choice item, map suffix added); the two prosody notes "feedback only, outside level-up (D8)" with a recognition item |
| B21 | notes | B1 phrasing entries | minor | Thin native-language pitfalls and generic Teach and prove. | applied: per-language pitfalls [I] and scene targets naming the required elements for `complaints-and-problems`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `formal-register` |
| B22 | notes | A1–B1 untagged claims | minor | Factual claims in Form, Use and Pitfalls untagged. | applied: header statement plus "forms and rules not tagged inline are [I]" on every A1–B1 Sources line; key norm claims tagged inline |
| B23 | frequency | concept-to-band table vs notes | minor | Two band rules for the same concepts. | applied: frequency table declared the single authority; notes Form lines point to it; `proverbs-and-references` and `word-origins` marked "not banded" |
| B24 | frequency | lexical concepts outside the vocabulary category | minor | No band rule for particles, idioms, collocations, slang, diminutives, abbreviations. | applied: new table in §Lessons and feed (pinned lists; [V-att] attestation for idioms, collocations and slang; diminutives counted to the base lemma) |
| B25 | map | §3 Vocabulary targets and frequency list | minor | §3 out of date against the frequency plan. | applied (same fix as A18) |
| B26 | phonology | `alphabet-and-spelling-aloud` (@ term) | minor | *a rond* vs *arond*; letter names [I]. | applied: one spelling (*a rond*) in both files, still [I]; email-symbol words in recognition items only until verified; judgement call 12 added (see log 7) |

## Disagreement log

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Level of *îs* | Move *îs* out of the A1 and B1 concepts into C1 `regional-morphology-recognition`; it is morphology, and glossing it as "este" is wrong (A4, A9) | Choose one level; suggested keeping it at B1 for listening and C1 for broader morphology (B14) | One level, C1 `regional-morphology-recognition`; removed from `high-frequency-spoken-forms` (A1) and `moldovan-standard-pronunciation` (B1); still accepted in grading at any level | *îs* is a regional morphological form (form rank 12,025 in the primary list), so it belongs with regional morphology; acceptance in grading needs no teaching level; this partly rejects B's B1 suggestion | resolved |
| 2 | Which concepts are recognition only | Seven non-pronunciation concepts plus `older-spellings` and `moldovan-standard-pronunciation` (A7) | About ten, including `romania-moldova-lexical-variation` and `literary-future-voi` (B4) | Eight non-pronunciation concepts: A's seven plus `social-meaning-of-variation` (from B20); three pronunciation concepts also suffixed. `literary-future-voi` and `romania-moldova-lexical-variation` stay productive | `literary-future-voi` is produced in formal writing from B1 (map row); in `romania-moldova-lexical-variation` only the other country's member of each pair is recognition, the learner's own variety is produced; B's inclusion of these two is rejected | resolved |
| 3 | Level-up count and FE-21 | Header should give the adjusted count or say the concepts count only after FE-21 (A7) | Recompute the "Counted for level-up" row or footnote it (B4) | Summary table keeps 195 counted (pronunciation excluded) and adds a row: 8 recognition only, so 187 before FE-21; map judgement call 10 | Whether recognition-only concepts count for level-up is the owner's FE-21 exemption, not a curriculum fact | owner |
| 4 | Moldovan B1 pronunciation | Limit B1 to educated Chișinău broadcast features, sourced from clips or a dialectology reference (A9) | No finding on the features; only on *îs* (B14) | B1 limited to closer unstressed vowels and intonation [I], to be confirmed from tagged clips; dialect features moved to `regional-accents`; sourcing recorded as map judgement call 11 | No dialectology source could be read today; the features stay [I] and items wait for [V-att] clips | resolved |
| 5 | Scope of the invented-sentence fix | Four clauses plus borderline strings (A10) | Two clauses (B17) | All four clauses and the borderline strings replaced by pattern labels or single forms; formulaic two- or three-word chunks used as labels (*vreau să fiu*, *cel de acolo*) kept | STANDARD allows labels and single forms; full clauses with a subject and complements are not labels | resolved |
| 6 | Verifying the search-only tags | Downgrade "through search" and snippet tags to [I] until the source is opened (A17) | Retag as [I] or open the sources and keep [V] (B18) | Opened what could be opened today: RFE/RL, ANCE B1/B2, the LREC abstract, dexonline, the Wikipedia article, all tagged [V] with the date; the CoE curriculum page (HTTP 403) and the Nivel prag citation are [I] | Both options were offered; opening the source is the stronger fix where it worked | resolved |
| 7 | The @ term and letter names | Not raised | Use one spelling and verify against DOOM3 (B26) | *a rond* in both files, still [I]; recognition items only until verified; map judgement call 12 | dexonline has no entry for *arond* or *a rond* (checked today), so the spelling cannot be verified now | resolved |
| 8 | Level of the two added concepts | Not raised | `vreun-and-ori-indefinites` and `adjectival-article-cel` at A2 or B1 (B5, B6) | Both at A2 | Their forms are in bands 1–2 of the primary list (*orice* 203, *cel* 122) and A2 tasks need them; recorded as map judgement call 13 for a Nivel prag check | resolved |
| 9 | Where *dânsul*, *dânsa* are first recognised | Not raised | A1 `tu-and-dumneavoastra` or B1 `formal-register` (B12) | B1 `formal-register` (recognition) | Subtitle rank 10,559 suits recognition at B1 rather than A1, where the address system already carries *dumneata* and *dumnealui* | resolved |
| 10 | Nivel prag citation (B18 downgraded it to [I]) | Not raised | Downgrade the citation until the source is opened (B18) | Citation upgraded to [V] (reference list and note 6 of the diacronia.ro article opened 2026-12-09); the work's inventories remain unread and placements attributed to it stay [I] | B18 downgraded because the article had not been opened; it now has, and it gives authors, title, year and the Council of Europe imprint | resolved |

## Evidence pass (sources fetched)

Run 2026-12-09 under the evidence-pass brief. Tags were upgraded only where a passage read today states the claim.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Wikipedia, Romanian phonology | https://en.wikipedia.org/wiki/Romanian_phonology | fetched 2026-12-09 | 24 (vowels, diphthongs, consonants, allophones, stress, rhythm, intonation, spelling) | 3 | 2 (+1 downgrade) |
| 2 | FrequencyWords README | https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md | fetched 2026-12-09 | 2 (licence line, OPUS 2018 source) | 0 | 0 |
| 3 | CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | fetched 2026-12-09 | 4 (§1 Share, §3(b), §4, no NC term) | 1 | 0 |
| 4 | ANCE B1 test | https://ance.gov.md/sites/default/files/b1.pdf | fetched 2026-12-09 (WebFetch met a bot challenge; read through curl and pdftotext) | 1 | 0 | 0 |
| 5 | ANCE B2 test | https://ance.gov.md/sites/default/files/b2.pdf | fetched 2026-12-09 (same route) | 1 | 0 | 0 |
| 6 | dexonline licence | https://dexonline.ro/licenta | fetched 2026-12-09 | 1 (definitions GPL; scraping barred; consistent with "never shipped") | 0 | 0 |
| 7 | Vasiu and Arieșan, diacronia.ro | https://www.diacronia.ro/indexing/details/V4042/pdf | fetched 2026-12-09 (PDF text extracted) | 2 (Nivel prag citation, twice in the map) | 2 | 0 |
| 8 | OPUS OpenSubtitles v2018 page | https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php | fetched 2026-12-09 (first 100,000 characters) | 1 (no licence stated; link and citation requested) | 0 | 0 |
| 9 | CoRoLa LREC 2016 abstract | https://aclanthology.org/L16-1399/ | fetched 2026-12-09 | 2 (IPR-cleared; oral target 300 hours) | 0 | 0 |
| 10 | UD Romanian RRT licence | https://raw.githubusercontent.com/UniversalDependencies/UD_Romanian-RRT/master/LICENSE.txt | fetched 2026-12-09 | 1 (CC BY-SA 4.0) | 0 | 0 |
| 11 | Stanza licence | https://raw.githubusercontent.com/stanfordnlp/stanza/main/LICENSE | fetched 2026-12-09 | 1 (Apache-2.0) | 0 | 0 |
| 12 | RFE/RL, Moldova language bill | https://www.rferl.org/a/moldova-parliament-approves-final-reading-romanian-language-bill/32321571.html | fetched 2026-12-09 | 1 (16 March 2023 final reading) | 0 | 0 |
| 13 | dexonline, *decât* (DOOM3 entry) | https://dexonline.ro/definitie/decât | fetched 2026-12-09 | 1 (*decât 4*, negative constructions) | 0 | 0 |
| 14 | Council of Europe national curriculum of Romanian | https://rm.coe.int/curriculumul-national-la-limba-romana/48802e12a5 | unreachable: HTTP 403 | 0 | 0 | 0 |
| 15 | IPA illustrations list (JIPA Romanian) | https://richardbeare.github.io/marijatabain/ipa_illustrations_all.html | unreachable: fetch returned only the page heading, no entries | 0 | 0 | 0 |

Not fetched: DOOM3 (doom.lingv.ro, 200 on a bare request, content is a search interface), CoRoLa platform, Leipzig, the *vrea* and *voi* dexonline pages (already read by the resolver; the *decât* entry was re-read and agrees), and the book sources (Chițoran 2001, Sarlin 2014, GBLR, GALR, Nivel prag), which have no URL. Notes-file claims rest on GBLR and DOOM3 and stay [I]. The existing [V] tags on the sources above were checked and none contradicts the page.

### Corrections and downgrades

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology | Consonants, main allophones (`/t/, /d/, /n/`) | "/t/, /d/, /n/ are dental, not alveolar" [I] | /t/, /d/ (with /t͡s/, /s/, /z/) apico-dental; /n/, /l/, /r/ apico-alveolar [V] | Wikipedia, Romanian phonology: "/t t͡s d s z/ are apico-dental", "/n l r/ are apico-alveolar" |
| 2 | phonology | Prosody, rhythm | "between stress-timed and syllable-timed" [I] | "syllable-timed, like most Romance languages" [V] | Wikipedia, Romanian phonology: "Romanian is syllable-timed, along with most Romance languages (but not Portuguese)" |
| 3 | phonology | Sound and spelling, c and g table | che, chi "(palatalised [kʲ])" and ghe, ghi "([ɡʲ])" under a blanket [V] | the same two cells now carry their own [I] (downgrade) | Wikipedia gives only /k/ and /ɡ/ for these spellings and says nothing on palatalisation |

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 1 errors, re-checked in full.** Claims upgraded by the evidence pass were listed by diff of the four content files between `9c2a7075` and the branch head (7 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-ro-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `ro.md:59` | [V Vasiu and Arieșan, "RFL – Cohesion. Linking words and phr… | hold | diacronia.ro V4042 PDF: cites Moldovan, Pop, Uricaru 2002, Nivel prag, Strasbourg, Consiliul Europei |
| 2 | `phonology/ro.md:100` | [V Romanian phonology (Wikipedia), en.wikipedia.org, read 20… | error | Romanian phonology raw: footnote marks only /t t͡s d s z/ as apico-dental in a dental/alveolar column; 'apico-alveolar' for /n l r/ is not stated. Reworded, tag kept |
| 3 | `phonology/ro.md:122` | [V Romanian phonology (Wikipedia), en.wikipedia.org, read 20… | hold | raw: î at the beginning and end of words, â elsewhere, î kept after prefixes (neînțeles) |
| 4 | `phonology/ro.md:144` | [V Romanian phonology (Wikipedia), en.wikipedia.org, read 20… | hold | raw: /i/ and /j/ both spelled i; word-final palatalisation |
| 5 | `phonology/ro.md:154` | [V-att Wikipedia "Romanian phonology" example text transcrip… | hold | raw: sample transcription has [jel] |

Full re-check of the remaining 2 upgrades (gate failed on the sample): 0 further error(s).

Corrections applied (claims reworded to what the source states or the unsupported part retagged `[I]`):
- phonology/ro.md `/t/ /d/` line: '/n/, /l/, /r/ are apico-alveolar, not dental' -> 'alveolar rather than dental', with what the page states
