# English (en): the frequency vocabulary plan

**Status:** written 9 December 2026 (session 7, STANDARD §2.4). Documents only; nothing here
changes code or data. It applies `docs/vocabulary-frequency-plan.md` (French) to English as a
target language: the most-used words surface first, in lessons and in the feed (owner decision
D4). There is no English readiness brief (`docs/languages/en.md` does not exist), so the
starting points are the "Candidate frequency resources" table of `docs/curriculum/en.md` §3 and
the English content survey (`docs/content-sources/by-language/germanic-nordic.md` §3). This file
supersedes that table for the build. AI only: no native speaker has checked any of it.

```gate
language: en
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/en/en_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/en/en_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (licence statement in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, "CC-by-sa-4.0 for content"; CC BY-SA 4.0 legal code read at licence_url)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: spaCy en_core_web_sm 3.7.1 (MIT, [V] model card 2026-12-09) for contextual recounts; LemmInflect (MIT, [V] LICENSE 2026-12-09) for the context-free form list; NGSL 1.2 "lemmatized for research" form table (CC BY-SA 4.0, [V] 2026-12-09) as the checked map for its 2,809 headwords
version_pin: repo HEAD 525f9b560de45753a5ea01069454e72e9aa541c6 (git ls-remote, 2026-12-09); en_full.txt 19,977,552 bytes, 1,656,996 lines, sha256 7fea67ab954e2c01df6c608c9826e594cf36f8823b3243554f88245fb75dc506
```

**Evidence tags** follow STANDARD ground rules: [V] read today (9 December 2026) at the URL
given; [V-doc] from an Okiri document (named); [V computed] computed today from a downloaded file
named in the same line; [I] my knowledge, unverified.

**In one paragraph.** The English frequency lists that researchers use most (SUBTLEX-US,
SUBTLEX-UK, COCA, the BNC lists) are not usable as a primary: SUBTLEX-US states no licence on
its page [V], COCA's full data is sold [V] and the BNC licence forbids commercial use of extracts
[V]. The primary is therefore **FrequencyWords** (subtitle word forms from OpenSubtitles 2018,
content CC BY-SA 4.0): 1.66M forms over 735M tokens [V computed], spoken-like, which matches
the feed, but **lower-cased, not lemmatised, and with contractions split at the apostrophe**.
The build lemmatises it, rejoins contractions, folds British spellings into the General American
production standard, and filters subtitle artefacts and names. The **New General Service List
(NGSL 1.2)**, a lemmatised 2,809-word core list under CC BY-SA 4.0 that "may be used
commercially" [V], is the **companion**: it checks and adjusts the A1–B1 lemma order and
brings the written-register words that subtitles under-rank.

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords** 2018, `en_full.txt` (hermitdave, GitHub) | Word forms with raw counts, one per line, lower-cased | OPUS OpenSubtitles 2018 (film and TV subtitles; English originals plus some translated subtitles) [I for the mix] | 1,656,996 forms; 734,777,659 tokens [V computed: line count and sum of counts]; a 50k cut also exists [V: README format example names `en_50k.txt`] | **CC BY-SA 4.0** for content, MIT for code [V: README "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file is the MIT text] | [V] file downloaded today, pinned in the gate | **Primary** |
| **NGSL 1.2** (Browne, Culligan & Phillips; newgeneralservicelist.com), released April 2023 [V] | 2,809 lemmatised headwords "of general English and daily life for second language learners", with SFI rank and adjusted frequency per million (`NGSL_12_stats.csv`); a form-to-headword table (`NGSL_12_lemmatized_for_research.csv`); a spoken core list NGSL-S (721 words) and a graded-reader extension NGSL-GR (to 5,000) [V: word-lists page] | "a carefully selected academic corpus of 273 million words" [V: `NGSL_12_alphabetized_description.txt`]; the corpus is the Cambridge English Corpus [I] | 2,809 lemmas [V computed: `NGSL_12_stats.csv` has 2,809 data rows; sha256 2098bab8955a120a9766c6282a51d7d578c6cb0a7d946600d2ffb73ba25a0b44] | **CC BY-SA 4.0**: "New General Service List by Browne, C., Culligan, B., and Phillips, J. is licensed under a Creative Commons Attribution-ShareAlike 4.0 International License" [V: https://www.newgeneralservicelist.com/new-general-service-list]; "All lists are released under Creative Commons and may be used commercially" [V: https://www.newgeneralservicelist.com/word-lists] | [V] | **Companion**: lemma-level order check and adjustment for A1–B1, written-register core words, NGSL-S for the spoken survival core. Too short (2,809) to be the primary for 12,000-lemma targets. Note: the `.org` domain is not the project (it serves casino spam today [V]); only `.com` is official ("The only official site of the NGSL Project is newgeneralservicelist.com" [V]) |
| **NGSL "plus stats and frequencies to 31k"** (`NGSLwithSFI-31K.xlsx`, same site) | ~31,000 lemmas with SFI, U, D, F and coverage columns [V computed: one sheet "SFI adj", 31,252 shared strings, header `Lemma, Wordlist, SFI, U, D, F, Coverage`] | as NGSL | ~31k lemmas | The page offers it "for research purposes" [V]; the site-wide statement says all lists may be used commercially [V]; whether the 31k extension is one of "the lists" is **not clear** | [V] ambiguous | **Cross-check internal only** until the authors confirm (one e-mail; the page names the contact). If confirmed CC BY-SA, it is the best candidate for a lemmatised written companion beyond B1 |
| **SUBTLEX-US** (Brysbaert & New 2009) | Subtitle word frequencies (51M words, 74,286 words, CD measure, POS) [V: Ghent page] | US film and TV subtitles | 74,286 words [V] | **No licence stated** on https://www.ugent.be/pp/experimentele-psychologie/en/research/documents/subtlexus (no licence or terms text found on the page today) [V]. wordfreq's README reports that Brysbaert gave permission by e-mail to redistribute SUBTLEX lists *inside wordfreq* "for any purpose" with credit [V: wordfreq README]; that permission is not ours | [V] | **Cross-check internal only** (the GA production standard makes it the natural check of US rank order); never shipped, never the primary |
| **SUBTLEX-UK** (van Heuven et al. 2014) | British subtitle frequencies | BBC broadcasts [I] | — | Not read: http://crr.ugent.be/programs-data/subtitle-frequencies/subtlex-uk returned 404 today [V] | [I] | **Cross-check internal only**, if its terms allow even that |
| **COCA word frequency data** (Davies; wordfrequency.info) | Top 60,000 lemmas by genre, plus free top-5,000 samples [V: wordfrequency.info home page] | ~1 billion words, balanced genres [V: page title] | 60k lemmas (paid) | **Sold** ("Purchase data") [V]; terms page `terms.asp` 404 and english-corpora.org behind a JavaScript challenge today [V]; terms not read | [V] for paid status | **Rejected** as a source. The free top-5,000 sample may be a **cross-check internal only** by hand once its terms are read |
| **BNC** (British National Corpus) and lists derived from it | British spoken and written frequencies | 100M words, 1990s [I] | — | User licence: the licensee "may not publish in print or electronic form or exploit commercially in any form whatsoever any extracts from the BNC Processed Material" and gets no right "to use all or any part of the BNC Texts in commercial products or services" [V: https://www.natcorp.ox.ac.uk/docs/licence.html] | [V] | **Rejected.** Third-party lists derived from it inherit doubt [I]; not even an internal cross-check without clearing that |
| **wordfreq** (Robyn Speer) | Zipf form frequencies for English from Wikipedia, subtitles, news, books, web, Twitter, Reddit [V: README language table] | mixed, to ~2021 | — | Apache-2.0 code, CC BY-SA 4.0 data, plus Google Books Ngrams data under Google's terms and SUBTLEX data under the Brysbaert permission [V: README "License"] | [V] | **Rejected as a source**: "the data is unlikely to be updated again" [V], forms only, and the README answers "No" to converting it to CSV [V]. Internal sanity check of rank order only |
| **Leipzig Corpora Collection** (English news/web/Wikipedia) | Word-form frequency lists | web, news, Wikipedia [I] | not checked | CC BY 4.0 per en.wiktionary [V-doc: `frequency/de.md` read the Wiktionary claim]; at the source **not verified**: wortschatz-leipzig.de download and usage pages returned an Anubis anti-bot challenge today, which I did not get around [V] | [I] | **Companion, pending**: a written-register form list for B2 topic concepts, once its licence is read at the source. Not used until then |
| **English Vocabulary Profile** (Cambridge) | CEFR level per word sense | Cambridge Learner Corpus [V-doc: `curriculum/en.md` §3] | ~6,970 headwords A1–C2 ("6,970 headwords in the EVP resource from A1 to C2 levels", "around 15,000 senses and phrases") [V Capel 2012, English Profile Journal 3, e1, cambridge.org, read 2026-12-09] | No licence to redistribute the data [V-doc, itself [I]] | [I] | **Cross-check internal only** for level placement, by hand; nothing copied |
| **EFLLex** (CEFRLex, UCLouvain) | Lemma frequency per CEFR level from EFL textbooks | EFL textbooks | — | Probably non-commercial, as FLELex [V-doc: `curriculum/en.md` §3, itself [I]] | [I] | **Cross-check internal only**, only if its terms allow; a commercial licence could be asked for, as for FLELex (`vocabulary-frequency-plan.md` §1.3 [V-doc]) |
| **Okiri's own clip pool** (English YouTube captions) | Counts from transcripts the pool already processes, with a contextual parser | YouTube captions | grows with the pool | Okiri's own counts; storing transcripts needs the terms review (`backend-clip-pool.md`, open question 4) [V-doc via `vocabulary-frequency-plan.md` §1.1] | [I] | **Long-term companion**: re-weights contractions, phrasal verbs and accent-specific forms toward what the feed actually says |

**Why FrequencyWords.** It is the only large English list whose licence I could read today and
which allows commercial use and adaptation: CC BY-SA 4.0 has no NonCommercial or NoDerivatives
term; the legal code grants the right to "produce, reproduce, and Share Adapted Material" [V].
It is subtitle-based, which matches the spoken English of the feed, as Lexique 4 does for French
(`vocabulary-frequency-plan.md` §1.3 [V-doc]), and it is large (735M tokens, about 14 times
SUBTLEX-US's 51M [V computed / V]). Its weaknesses (forms, not lemmas; lower case; split
contractions; no cleaning) are fixed in the build (§Build) and listed in §Checks.

**Why not NGSL as the primary.** It is lemmatised and openly licensed [V], but it stops at
2,809 lemmas, so it cannot rank the B1–C2 bands (targets up to 12,000). Its corpus leans
written and academic: 33 of its top 1,000 headwords are outside the top 5,000 FrequencyWords
forms, among them *involve*, *economic*, *establish*, *occur*, *indicate* [V computed, §Checks].
That is exactly why it is the companion: it corrects the spoken bias of the primary inside the
A1–B1 core.

**Underlying corpus rights.** OpenSubtitles carries no formal licence; OPUS asks users to cite
Lison & Tiedemann (2016) and link opensubtitles.org (`vocabulary-frequency-plan.md` §1.1, there
[I]). Okiri uses counts derived from the corpus, not its text [I that counts are facts, not
protected expression; see §1.2 of the French plan].

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (the analysis of CC BY-SA 4.0, verified there and
re-read today at `licence_url`: §1 "Share means to provide material to the public by any means
or process that requires permission under the Licensed Rights…", "Adapted Material means
material subject to Copyright and Similar Rights that is derived from or based upon the Licensed
Material…", and §4 on Sui Generis Database Rights [V]). Both the primary and the companion are
CC BY-SA 4.0, so one share-alike boundary covers both.

| Use | Shared? | What Okiri must do | Confidence |
|---|---|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden from clients by RLS); clients receive only "teach these next" and per-clip band shares | No | Nothing required. Credit anyway | [I], as French case A: high for copyright, medium for the database right if per-clip payloads add up to a substantial portion |
| **B. A bundled rank file** (`lemma`, `rank`, `band`, `pos`, optionally a form-to-lemma map) in the app | Yes | Release **that file only** under CC BY-SA 4.0; credit both sources (text below); link the licence; state that it was modified (lemmatised, filtered, merged, re-ranked with NGSL); no measure that blocks the licence on it; publish the same TSV at a public URL, DRM-free | Obligations [V] in the legal code; application [I] |
| **C. One word's rank shown in the UI** ("one of the 500 most common words") | One fact | Nothing on its own; covered by B | [I] |
| **D. Lessons, glosses, examples, code, backend, user data** | Not adapted from the list | Nothing. Keep **glosses in a separate file keyed by lemma** (es, zh-Hans, hi, pt-BR, fr glosses), never as extra columns of the CC BY-SA table | [I] |

**English-specific points.**
- **Merging two CC BY-SA sources** into one rank file is allowed: both are the same licence, and
  §3(b) requires "a Creative Commons license with the same License Elements, this version or
  later, or a BY-SA Compatible License" [V, legal code read today], so the adapted file is
  CC BY-SA 4.0 with both attributions [I for the application; not legal advice].
- **The lemmatisers.** spaCy `en_core_web_sm` 3.7.1 is MIT [V: model card], trained on
  OntoNotes 5 (an LDC corpus) with WordNet 3.0 [V: model card "Sources"]; LemmInflect is MIT
  [V: LICENSE], its own lemma data derived from AGID [V: README cites AGID as its test set; the
  data derivation is [I]]. We run them as tools; their outputs are counts and a form map, and no
  model or dictionary is redistributed [I]. **Rule:** a bundled form-to-lemma map is built only
  from the NGSL research table (CC BY-SA 4.0 [V]) and UD English-EWT (CC BY-SA 4.0 [V: its
  LICENSE.txt and README]); a map generated by LemmInflect stays server-side (case A) until the
  lawyer confirms AGID's terms (question for `vocabulary-frequency-plan.md` §1.5 when that file
  is next edited).
- **NGSL 31k file**: internal only until its terms are confirmed (§Sources); nothing from it is
  bundled.
- **Credits entry** (About → Credits): "English word frequencies: FrequencyWords (Hermit Dave),
  CC BY-SA 4.0, derived from OpenSubtitles 2018 (opensubtitles.org); New General Service List
  1.2 by Browne, C., Culligan, B., and Phillips, J., CC BY-SA 4.0
  (newgeneralservicelist.com). Lemmatised, filtered and combined by Okiri." The NGSL page asks
  for the citation "Browne, C., Culligan, B. (2013). The New General Service List. Retrieved from
  https://www.newgeneralservicelist.com" [V]; use it in the published TSV's header.
- **Leipzig**, if adopted later as companion, is CC BY (no share-alike) per Wiktionary
  [V-doc]: attribution only, after its licence is read at the source.

## Build

**Pipeline** (offline script, one run per pin; the output is the `word_frequency` rows for `en`):

1. **Read** `en_full.txt` at the pinned commit and checksum (gate block). Parse `form count`
   (split on the last space).
2. **Contractions (the main English defect of this list).** The tokeniser that built the list
   split at the apostrophe and kept the apostrophe on the second part: `'s` is rank 6, `'t` 10,
   `'m` 26, `'re` 32, `'ll` 44, `'ve` 63, `'d` 104, and `don` is rank 31, `didn` 105, `isn` 198,
   `doesn` 188, `wasn` 259, `wouldn` 276, `haven` 305, `couldn` 336, `aren` 405, `ain` 432; no
   entry such as *don't*, *can't*, *it's* or *i'm* exists [V computed]. Rules:
   - `'m` → *be*; `'re` → *be*; `'ve` → *have*; `'ll` → *will*; `'t` → *not* (the negative
     contraction, with its host verb credited to its own lemma: `don` → *do*, `didn` → *do*,
     `isn` → *be*, `doesn` → *do*, `wasn` → *be*, `wouldn` → *would*, `haven` → *have*,
     `couldn` → *could*, `aren` → *be*, `ain` → *be*/*have* split 50/50, a documented
     approximation [I]).
   - `'s` is ambiguous (*is*, *has*, possessive, *us* in *let's*): split by a **ratio table**
     from the contextual recount (step 10); until then 60% *be*, 15% *have*, 25% possessive
     (credited to no lemma), tagged [I].
   - `'d` → *would*/*had* split by the recount; until then 50/50 [I].
   - **Negative modals whose host changes form**: `won` (rank 163, 571,621 tokens [V computed])
     mixes past *won* and *won't*; `ca` (rank 9,826) is too rare to hold *can't*, so *can't* was
     split as `can` + `'t` [I, inferred from the counts]. Split `won` by the recount; until then
     the past-tense share is estimated from `win` and `wins` counts [I].
   - Contractions are also **taught as units** (the map teaches them in `be-forms`,
     `will-future-offers-decisions` and `informal-messages`, and keeps them out of
     `formal-register` [V-doc: `curriculum/en.md`]): *don't*, *I'm*, *it's* keep an entry flagged `contraction`
     with the count of their parts, so a learner meets them as words in the feed.
   - Clipped forms kept as their own entries, flagged `colloquial`: `'cause` (579), `'em`
     (6,805), `'til`, `'bout`, and `'mon` (2,465) [V computed]; `'all` (1,606) is the second part
     of *y'all* (`y` rank 975), `'clock` (2,055) of *o'clock*, `'am` (737) of *ma'am* [I for the
     pairing, counts V computed]; rejoin them.
   - OCR and encoding artefacts of apostrophe words are merged into their real form: `'ii`
     (rank 1,167) is `'ll` [I], `` `s`` and `` don`t`` use a backtick [V computed].
3. **Artefact filter.** Drop forms containing digits (55,352 entries [V computed]) except
   ordinals that are vocabulary (`1st`, `2nd`, `3rd` are in the top 20,000 [V computed]; mapped
   to *first*, *second*, *third*), decades (`80s`, `70s`), URL parts (`com`, rank 8,229), subtitle
   colour codes (`ch00ffff`, rank 7,533) and subtitle credit words that are inflated
   (`subtitles` rank 2,772, `sync` 3,718, `corrected` 4,665 [V computed]; real words, so
   down-weight, do not drop). Merge homoglyph artefacts into their ASCII word: `yöu` (rank 5,020)
   and `yοu` with a Greek omicron (rank 8,474) are *you* [V computed]; Turkish capital `İ`
   (U+0130), a lower-casing artefact, is folded to `i` (`İt` rank 65,727, `İf` 149,368, `İs`
   154,007 → *it*, *if*, *is*; `İstanbul` 227,786 → a name) [V computed, resolver recount of the
   pinned file, 2026-12-09]. Strip a trailing full stop
   that is punctuation, not abbreviation (`yeah.`, `yes.`, `it.` are in the top 20,000
   [V computed]).
4. **Abbreviations.** Forms with internal or final full stops (`mr.`, `dr.`, `mrs.`, `ms.`,
   `st.`, `u.s.`, `a.m.`, `p.m.`, `l.a.`, `o.k.`, `i.d.`, `d.c.` in the top 20,000 [V computed])
   are mapped to their word or abbreviation entry (`o.k.` and `ok` (215) → `okay` (82)); `u.s.`
   is kept as a proper-noun entry, excluded from teaching bands. Single letters followed by a
   full stop (`b.`, `j.`, spelled names) are dropped.
5. **Case.** The file has no ASCII capital letters (0 entries [V computed]); the only entries
   that are not lower case are 139 containing Turkish capital `İ` (U+0130), a lower-casing
   artefact handled in step 3 [V computed, resolver recount 2026-12-09]. So the pronoun *I*
   is `i` (rank 2), and homographs with names or titles merge: *may/May*, *will/Will*,
   *mark/Mark*, *bill/Bill*, *us/US* [I for which are frequent]. The hand list (step 8) fixes
   *I*; the rest are split by the recount ratio table (step 10).
6. **Spelling variety.** The production standard is General American, with British forms
   accepted (`curriculum/en.md` "Variety" [V-doc]). The list mixes both: `color` 1,512 vs `colour`
   3,448; `center` 1,535 vs `centre` 3,118; `realize` 994 vs `realise` 3,087; `theater` 2,657 vs
   `theatre` 3,566; `traveling` 3,457 vs `travelling` 5,353; `learned` 1,178 vs `learnt` 5,820
   [V computed]. **Fold** each British spelling into the GA lemma (counts added), keep a
   `variant_of` link so `us-uk-spelling-and-vocabulary` can list them, and never mark the British
   form wrong at lookup. Lexical pairs (*apartment/flat*, *truck/lorry*) are **not** folded: they
   are different lemmas, linked as variety pairs by hand.
7. **Diacritics.** English is ASCII; loanwords keep their accents in the table and fold for
   lookup: `fiancé` 6,509, `café` 7,248, `naïve` 34,384 [V computed] match `fiance`, `cafe`,
   `naive`. Spanish forms from dialogue (`señor`, top 20,000 [V computed]) are flagged `foreign`.
8. **Hand-pinned lists** (ranked first in their concepts whatever the corpus says, their
   lemmatisation checked by hand; written from the concept map, not the corpus): subject and
   object pronouns and possessives (*I* restored from `i`), articles and demonstratives, *be*,
   *have*, *do* and the modals, numbers 0–1,000 and ordinals, days and months, greetings and
   politeness formulas (*hello* rank 203, *hi* 255, *please* 122, *thanks* 209, *sorry* 127
   [V computed]), question words, the core prepositions and conjunctions, and the frequent
   contractions as units (step 2).
9. **Lemmatisation.** LemmInflect (MIT [V]) on each surviving form, with the POS left open and
   all candidate lemmas proposed; the NGSL research table (form → headword, CC BY-SA [V]) wins
   for its 2,809 headwords; spaCy `en_core_web_sm` 3.7.1 (MIT [V]) in context for the recount.
   simplemma reports 0.97 accuracy for English on UD EN-LinES, and itself names LemmInflect as
   the English alternative [V: simplemma README table]; either works, LemmInflect is chosen for
   its English irregular-verb coverage [I]. Isolated-form accuracy will be lower than in context
   [I]. Forms without a lemma stay their own lemma, queued for review if in the top 20,000.
10. **Contextual recount** (later; the ranks stay FrequencyWords-based until the owner switches):
    spaCy over Okiri's own clip transcripts and CC BY-SA / public-domain English text (VOA
    Learning English, public domain; Simple English Wikipedia, CC BY-SA
    [V-doc: `germanic-nordic.md` §3.2]). It gives the ratio tables for steps 2 and 5 (`'s`,
    `'d`, `won`, case homographs) and the **phrasal verb** counts.
11. **Phrasal verbs.** A form list cannot see them: *get up*, *look after* count as *get*, *up*,
    *look*, *after* [I]. Particles therefore rank as words. Phrasal verbs are ranked by the
    recount (dependency label `prt`, [I]) and, until then, by a hand list for
    `common-phrasal-verbs` (A2) and `phrasal-verbs-by-particle` (B1) ordered by their verb's rank.
    They are **multiword lemmas** in the table (flag `phrasal`), not counted toward the
    single-word targets twice: the verb lemma keeps its own rank.
12. **Compounds and hyphens.** English writes compounds open, closed or hyphenated; the list has
    314 hyphenated forms in the top 20,000 [V computed]. Hyphenated and closed forms of the same
    compound are merged (*e-mail* → *email* [I]); open compounds are multiword and not ranked by
    this list. No compound discount is applied to the targets (unlike German): English closed
    compounds are few in the top 12,000 [I].
13. **Proper nouns.** No capitals, so names are found with a names list (first names and place
    names from Wikidata labels, CC0 [I]) plus the NGSL check (a name is never an NGSL headword
    [I]). Top-1,000 names that must go: *john* 584, *jack* 614, *sam* 717, *george* 800,
    *david* 809, *frank* 810, *charlie* 864, *mike* 867, *tom* 890, *peter* 936 [V computed].
    Names that are also words (*frank*, *mark*, *bill*, *will*) keep the word share from the
    recount. Country and city names that are vocabulary (*America*, *London*) are kept via the
    hand list.
14. **Strong language.** Subtitles rank swear words high (`shit` 285, `fuck` 299 [V computed]).
    They are kept and flagged `strong`; they are never taught before
    `strong-language-awareness` (C1 [V-doc: `curriculum/en.md`]) whatever their rank, and the feed
    labels them. **Excluded from targets and known-word estimates:** lemmas flagged `strong`,
    `foreign` (step 7) or proper-noun (`u.s.`-type entries, step 4; names, step 13) do not count
    toward the cumulative lemma targets of §Targets and bands, and are never counted as known in a
    learner's band estimate. In clip ranking and pre-teaching a `strong` lemma is treated as
    unknown (and labelled) below C1; a `colloquial` lemma (clippings such as `'em`, `'cause`,
    step 2) is treated as unknown below B1, where `spoken-fillers` first teaches reduced spoken
    forms *(judgement)*. The band edges are unchanged; these lemmas keep their rank, so the
    teachable lemmas of each band slide down to fill the target.
15. **Output.** `lemma, pos, rank, band, count, ngsl_rank, flags` for the top 30,000 lemmas,
    with the pin (FrequencyWords commit and sha256, NGSL file sha256, script version) in the
    header. Glosses in a separate file (§Licence obligations).

**Version pin.** FrequencyWords: commit and sha256 in the gate block. NGSL 1.2: `NGSL_12_stats.csv`
62,566 bytes, sha256 2098bab8955a120a9766c6282a51d7d578c6cb0a7d946600d2ffb73ba25a0b44,
downloaded 9 December 2026 from https://www.newgeneralservicelist.com/s/NGSL_12_stats.csv
[V computed].

**How NGSL adjusts the order** (A1–B1 bands): every NGSL 1.2 headword whose FrequencyWords lemma
rank is more than 1,000 places below its NGSL rank, or is above 3,000 (wherever its NGSL rank
puts it), is placed at its NGSL rank, and so in that rank's band (it is a written-core word that
subtitles under-rank). Every other lemma keeps its FrequencyWords lemma rank, and the lemmas
displaced by a lifted headword move down one place each. Above rank 3,000 FrequencyWords alone
decides for non-NGSL lemmas. The rule is a planning choice *(judgement)*, tuned once the
lemma-level overlap is computed (§Checks). *Corrected 2026-12-09 (review B, `reviews/en.md`): the
first version applied only inside the top 3,000 and required a gap of 3,000 places, so it could
never fire.*

## Targets and bands

**Cumulative receptive lemma targets** (curriculum-map D5, the default, kept for English in
`curriculum/en.md` §3 "Okiri targets (D5, kept)" [V-doc]):

| Level | Cumulative lemma target | Band "owned" by the level |
|---|---|---|
| A1 | ~1,000 | 1–1,000 |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~8,000 | 5,001–8,000 |
| C2 | ~12,000 | 8,001–12,000 |

**Why the default holds for English.** The map keeps the French planning numbers so that levels
compare across languages, and notes that they sit inside or near the English X-Lex ranges up to
B1 (A2 1,500–2,500; B1 2,750–3,250) and exceed them above B1 because X-Lex stops at 5,000
(`curriculum/en.md` §3, Milton & Alexiou figures there [V-doc]). The NGSL's 2,809 headwords,
which its authors say give "92%+ coverage of general English" [V], fall at the A2–B1 boundary
of these targets, which is consistent [I]. These are planning numbers, not research findings.
Phrasal verbs and contractions-as-units are flagged and **not counted** toward the single-word
lemma target (§Build steps 2 and 11).

**Coverage (form level, not lemma level).** Token coverage of the top N **word forms** in
`en_full.txt` before any filtering [V computed: cumulative count of the first N lines divided by
the sum of all counts, 734,777,659]: top 1,000 forms 82.7%; 2,000 87.4%; 3,000 89.8%; 5,000
92.4%; 8,000 94.5%; 12,000 95.8%; 20,000 97.2%; 50,000 98.7%; 100,000 99.2%. These are higher
than the same figures for German (77.6% at 1,000 forms, `frequency/de.md` [V-doc]) because
English inflects little and because the split contractions (`'s`, `'t`, `'m`…) are very frequent
single tokens. Lemma coverage at the same N is higher still and was **not computed** today
(the lemmatiser was not run in this session). Webb & Rodgers' film figures (about 3,000 word
families plus proper nouns for 95%) are word families, not comparable [V-doc: `curriculum/en.md`
§3, itself [I]].

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.en.bandEdges` (or
`CONFIG.gatedLanguages`):

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

The same edges as French [V-doc: `TargetLanguageConfig.swift` line 250 and `config.ts` line 67
carry these values]. The 500 edge splits A1 into a survival core and the rest of A1; for
English, the top 500 forms alone already carry the function words, the contractions' parts and
the greetings (*please* 122, *sorry* 127, *hello* 203 [V computed]), so the core band is
well defined [I]. Ranks above 12,000 fall in the open band 8.

**Survival vocabulary is the exception.** A1/A2 situational words (rooms, foods, clothes,
transport) are taught at their concept's level whatever their rank, as in French §3.7.

## Lessons and feed

**Which bands each vocabulary concept of the map draws from.** New words for a concept are drawn
first from its own level's band, then from earlier bands (review), and from later bands only for
the hand-pinned or situational words the concept needs. **One exception, stated:** B1 and B2
topic concepts may also reach **one band above** their own (B1 into band 5, B2 into band 6),
capped at 30 words per concept, because topic vocabulary is less evenly spread by rank than core
vocabulary *(judgement)*. **Until the lemma build runs** there are no lemma ranks: lessons then
use the FrequencyWords form ranks with contractions rejoined and names, artefacts and `strong`
entries removed (§Build steps 2–4, 13–14), with the NGSL 1.2 order for A1–B1 where the two
disagree. Concept ids are those of
`docs/curriculum/en.md` [V-doc]; none is added or changed here.

| Level (band) | Concepts | Draws from |
|---|---|---|
| A1 (bands 1–2, ranks 1–1,000) | `everyday-vocab`, `common-verbs`, `common-adjectives` | Ranks 1–1,000 by final rank (FrequencyWords lemmas adjusted by NGSL, §Build); `common-verbs` takes *have*, *make*, *do*, *get*, *take* first (hand-pinned, as the map says) |
| A1 | `numbers-time`, `days-months-seasons`, `colors-vocab`, `directions-vocab` | **Hand-pinned closed sets**, whatever their rank; `colors-vocab` uses the GA spelling with the British one accepted (§Build step 6) |
| A1 | `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `jobs-vocab` | Topic lists (situational), ordered by rank inside the topic; words above rank 3,000 allowed (survival exception); US/UK lexical pairs taught GA-first with the British word shown |
| A1 phrasing and register | `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`, `greetings-politeness`, `titles-and-first-names` | Formulas from the hand-pinned greetings and politeness list; content words from bands 1–2; contractions as units (§Build step 2) |
| A2 (band 3, 1,001–2,000) | `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` | Topic lists, rank-ordered, mainly ranks 1–2,000; NGSL headwords inside the topic are preferred when two words tie |
| A2 | `common-phrasal-verbs` | Multiword `phrasal` entries (§Build step 11), ordered by recount count, until then by the hand list; their verbs from band 1–2 |
| A2 phrasing and register | `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `informal-messages`, `polite-requests` | Function words and formulas from bands 1–3 |
| B1 (band 4, 2,001–3,000) | `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab` | Topic lists, ranks 2,001–3,000 first, then up to 5,000 under the one-band exception (cap 30 per concept); `everyday-admin-vocab` and `work-and-study-vocab` are written-register, so they rank NGSL headwords first (the companion's written bias is what they need) |
| B1 | `false-friends` | Keyed by native language (es, pt-BR, fr mainly; hi and zh-Hans have few cognates [I]); pairs chosen among ranks 1–5,000 |
| B1 | `phrasal-verbs-by-particle`, `dependent-prepositions`, `confusable-verb-pairs` | Phrasal and chunk entries grouped by particle or preposition, from the recount; confusable pairs are fixed by the map and all in the top 3,000 forms [I] |
| B1 | `us-uk-spelling-and-vocabulary` | The `variant_of` links of §Build step 6 (spelling) and the hand-linked lexical pairs, ordered by the GA lemma's rank |
| B1 phrasing | `spoken-fillers`, `idioms` and the other B1 phrasing concepts | Fillers are very frequent in subtitles (*yeah* 62, *okay* 82, *gonna* 96 [V computed]) and hand-pinned; idioms are multiword and **not ranked** by this list |
| B2 (band 5, 3,001–5,000) | `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` | Topic lists, ranks 3,001–5,000 first, then up to 8,000 under the one-band exception (cap 30 per concept). Subtitles under-rank news vocabulary [I; the NGSL check in §Checks shows the effect for written-core words], so these concepts switch to a written companion (Leipzig once verified, or the NGSL 31k file once cleared) first |
| B2 | `word-building`, `phrasal-verbs-idiomatic` | Derivation families from the lemmatiser's links (*-ness*, *-ment*, *un-*); idiomatic phrasal verbs from the `phrasal` entries above rank 1,000 |
| B2 phrasing and register | `verb-noun-collocations`, `phrasal-vs-latinate-register` and the other B2 concepts | Multiword; not ranked by this list; content words from bands 1–5; `phrasal-vs-latinate-register` pairs a `phrasal` entry with its Latinate lemma |
| C1 (band 6, 5,001–8,000) | `academic-lexicon`, `synonym-precision`, `proverbs-and-references`, `colloquial-and-slang-vocab` | `academic-lexicon` from the NGSL project's academic list NAWL 1.2 (960 words, same CC licence [V: word-lists page]) once downloaded and pinned, ranked by this list; `colloquial-and-slang-vocab` from entries flagged `colloquial` and `strong` (§Build steps 2 and 14; teaching of `strong` words governed by `strong-language-awareness`); the others from ranks 5,001–12,000 |
| C2 (band 7, 8,001–12,000; band 8 above) | `connotation-and-nuance`, `rare-and-literary-lexicon` | Ranks above 8,000 and literary sources (Standard Ebooks CC0, Gutenberg, `germanic-nordic.md` §3.2 [V-doc]) |

**The feed.**
- **Pre-teaching.** For a clip, the words above the learner's estimated band that carry the most
  tokens are pre-taught (up to the per-clip limit in `vocabulary-frequency-plan.md` §3.4
  [V-doc]). Contractions are matched to their unit entry and phrasal verbs as one lemma when the
  clip's transcript is parsed (§Build steps 2, 10, 11), never as stem plus particle.
- **Clip ranking.** Per-clip band shares are computed server-side from the clip transcript and
  the `en` rank table (case A: nothing shared). Names are not counted as unknown words.
- **Variety.** A clip tagged UK, AU, IE, IN, NG or ZA (the accents of the content survey
  [V-doc: `germanic-nordic.md` §3.1]) is scored with British spellings folded to the GA lemma;
  variety-specific words (*lorry*, *lakh* [I]) are linked to their GA lemma where one exists,
  otherwise scored at their own rank.

## Checks

**Cross-checks** (internal; nothing copied):
- **NGSL 1.2** (computed today, see below): headword placement in the FrequencyWords form list.
- **SUBTLEX-US** rank order of the top 5,000, as the GA reference, once downloaded for internal
  use [I].
- **English Vocabulary Profile** by hand for the A1–B1 bands (level per sense) [I].
- **COCA free top-5,000** by hand once its terms are read [I].
- **wordfreq** English rank order as a sanity check of the top 5,000 [I].

**Computed today** [V computed, from `en_full.txt` at the pinned checksum and `NGSL_12_stats.csv`
at its sha256, with a short Python script that sums the second column, inspects the first, and
looks up each NGSL headword's rank among the forms]:
- 1,656,996 entries; 734,777,659 tokens.
- Form coverage: 82.7% (top 1,000), 87.4% (2,000), 89.8% (3,000), 92.4% (5,000), 94.5% (8,000),
  95.8% (12,000), 97.2% (20,000), 98.7% (50,000), 99.2% (100,000).
- Top of the list: *you, i, the, to, a, 's, it, and, that, 't* (ranks 1–10): conversational and
  second-person-heavy, typical of subtitles, with two contraction fragments in the top 10.
- 0 entries with an ASCII capital letter; 139 entries contain Turkish capital `İ` (U+0130), a
  lower-casing artefact (`İt`, `İf`, `İs`, `İstanbul`) [V computed, resolver recount of the
  pinned file 2026-12-09]; 40,247 with an apostrophe (none with a typographic one);
  55,352 with a digit; 58,454 with a non-ASCII character; 225 entries outside `a–z`, apostrophe
  and hyphen in the top 20,000; 15 apostrophe entries in the top 3,000.
- **NGSL headwords vs FrequencyWords forms.** NGSL top 1,000 headwords found as a form in the
  FrequencyWords top 1,000: 56.5%; top 3,000: 87.8%; top 5,000: 96.7%; top 10,000: 99.7%. All
  2,809 headwords: 24.7% / 57.5% / 74.3% / 90.8% within the top 1,000 / 3,000 / 5,000 / 10,000
  forms. This is a form-vs-lemma comparison, so it understates agreement (the lemma *be* is not
  the form `be`'s rank). The 33 NGSL top-1,000 headwords outside the top 5,000 forms are
  written-register words (*involve*, *economic*, *regard*, *reduce*, *establish*, *occur*,
  *indicate*, *income*, *estimate*…), which is the spoken bias the NGSL adjustment (§Build)
  corrects. Under the corrected rule all 33 move: their form rank is above 5,000, so their lemma
  rank is expected above 3,000 as well, and each is placed at its NGSL rank, inside the A1 band
  (NGSL rank ≤ 1,000) [I: inference from the form ranks; the exact count of moved headwords,
  all NGSL headwords included, is computed when the lemma build runs and recorded here].

**Known data problems.**
1. **Contractions split at the apostrophe** (`'s` rank 6, `'t` 10, `don` 31, `won` merging
   *won't* and past *won*) (§Build step 2). The biggest English-specific defect.
2. **Not lemmatised, lower-cased** (§Build steps 5 and 9): *I* is `i`; homographs with names
   (*will/Will*, *mark/Mark*) merge.
3. **Mixed spelling varieties** (`colour` and `color` both ranked) (§Build step 6).
4. **Encoding and OCR artefacts**: homoglyph *you* (`yöu`, Greek-omicron `yοu`), Turkish `İ`
   for `i` (139 entries), `'ii` for `'ll`, backtick apostrophes, trailing full stops (§Build steps 2–3).
5. **Subtitle boilerplate**: colour codes, `subtitles`, `sync`, `corrected`, URL parts (§Build
   step 3).
6. **Names** high in the list (*john* 584, *jack* 614) (§Build step 13).
7. **Register**: spoken and informal (*yeah* 62, *gonna* 96, swear words in the top 300); written,
   administrative, academic and news vocabulary under-ranked (the NGSL check above). Phrasal
   verbs invisible (§Build step 11).
8. **Variety**: OpenSubtitles English is mostly US film and TV [I], which suits the GA standard;
   Indian, Nigerian and South African English lexis is under-represented, hence linked at lookup,
   not ranked.
9. **Corpus rights**: OpenSubtitles has no formal licence (§Sources); the CC BY-SA licence
   covers the derived list, not the subtitles [I].

**Lemma-level numbers to compute when the build runs** (not done today): lemma coverage at each
target; the `'s`/`'d`/`won` ratio tables; NGSL lemma-rank overlap at 1,000 and 2,809 after
lemmatisation; the share of EVP A1 and B1 words per band; the top-1,000 overlap with the
contextual clip-pool recount.

**Sources read today (9 December 2026).**
- https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md (licence statement)
  and …/LICENSE (MIT code licence); …/content/2018/en/en_full.txt (downloaded);
  `git ls-remote https://github.com/hermitdave/FrequencyWords HEAD`.
- https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (CC BY-SA 4.0 legal code).
- https://www.newgeneralservicelist.com/new-general-service-list (NGSL 1.2, licence statement,
  file links), https://www.newgeneralservicelist.com/word-lists ("may be used commercially"),
  https://www.newgeneralservicelist.com/faqs-4; files `NGSL_12_stats.csv`,
  `NGSL_12_alphabetized_description.txt`, `NGSL_12_lemmatized_for_research.csv`,
  `NGSLwithSFI-31K.xlsx` (downloaded from …/s/).
- https://www.ugent.be/pp/experimentele-psychologie/en/research/documents/subtlexus (SUBTLEX-US;
  no licence text on the page).
- https://www.wordfrequency.info/ (COCA data: free top 5,000, paid full data).
- Evidence pass 2026-12-09, re-read: the same FrequencyWords, CC BY-SA 4.0, NGSL (new-general-service-list, word-lists, faqs-4, description file, `NGSL_1.2_stats.csv` 2,809 rows sha256 match), BNC licence, SUBTLEX-US, wordfreq README, LemmInflect, spaCy model card and wordfrequency.info pages (see `reviews/en.md`); https://www.cambridge.org/core/product/identifier/S2041536212000013/type/journal_article (Capel 2012, EVP headword totals).
- https://www.natcorp.ox.ac.uk/docs/licence.html (BNC user licence).
- https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md (status, licence, SUBTLEX
  permission).
- https://raw.githubusercontent.com/adbar/simplemma/main/README.md (English accuracy, LemmInflect
  named) and https://pypi.org/pypi/simplemma/json (2.0.0, MIT).
- https://raw.githubusercontent.com/bjascob/LemmInflect/master/LICENSE (MIT) and …/README.md.
- https://huggingface.co/spacy/en_core_web_sm/raw/main/README.md (model card: version 3.7.1, MIT,
  OntoNotes 5 / ClearNLP / WordNet 3.0 sources).
- https://raw.githubusercontent.com/UniversalDependencies/UD_English-EWT/master/LICENSE.txt and
  …/README.md (CC BY-SA 4.0).
- Not readable today: wortschatz-leipzig.de (Anubis anti-bot challenge, not bypassed);
  crr.ugent.be SUBTLEX-UK page (404); wordfrequency.info/terms.asp (404);
  english-corpora.org/coca (JavaScript challenge).
