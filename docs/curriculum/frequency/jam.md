# Jamaican Patwa (jam): frequency vocabulary plan

```gate
language: jam
primary_source: Patwa Wikipedia (jam.wikipedia.org) articles dump of 2026-12-01, jamwiki-latest-pages-articles.xml.bz2, main-namespace articles without redirects, counted by Okiri
primary_url: https://dumps.wikimedia.org/jamwiki/20261201/
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V]
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: none needed (Patwa has no inflection); Okiri's own normalisation table (to build) folds spelling variants; tokeniser is Python standard-library re (PSF licence)
version_pin: jamwiki dump 20261201, file 957,333 bytes, sha256 1de7a624e73e37f22b5e327804732ddc84520fe43b41ec69cc274bccc7f41271
written_by: Claude (AI), session 8 (languages B), 9 Dec 2026; migrated from notes/jam.md §4 to docs/languages/STANDARD.md §2.4
```

**Status:** file 4 of 5 of the jam curriculum (`docs/languages/STANDARD.md` §2.4), built in the
migration of 9 December 2026 from the interim teaching notes' §4 ("Frequency vocabulary plan"),
which both AI reviewers saw. **The primary changed in the migration** and the reviewers did not
see the change (logged in `docs/curriculum/reviews/jam.md`, "Post-review changes"):

- The interim primary was **FineWeb-2 `jam_Latn`** under the **Open Data Commons Attribution
  License (ODC-By) 1.0**. ODC-By allows commercial use ("These rights explicitly include
  commercial use, and do not exclude any field of endeavour", §3.1, re-read at
  https://opendatacommons.org/licenses/by/1-0/ on 2026-12-09 [V]), but it is **not in the
  standard's allowed set** (CC0, CC BY, CC BY-SA, ODbL, PDDL, MIT, Apache-2.0, public domain,
  okiri-own). Under the standard it may only be an internal cross-check.
- The new primary is the **Patwa Wikipedia dump** (CC BY-SA 4.0), the only Patwa text of any size
  found under an allowed licence. It is licence-clear but small and encyclopedic (see Checks), so
  the plan leans on hand-pinned lists for the A1–A2 head and keeps the long-term primary,
  **Okiri's own spoken corpus** (`okiri-own`), as the target.
- Owner decision (notes open question 17): confirm, or ask session 7 to add `odc-by-1.0` to the
  allowed set, after which FineWeb-2 (larger, more conversational) can return as primary for the
  A1–A2 head.

Evidence tags as in `docs/curriculum/notes/jam.md`. Counts tagged [V computed] were computed on
9 December 2026 by the scripts described under Build, from the files named there.

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **Patwa Wikipedia dump** 2026-12-01 (`jamwiki-latest-pages-articles.xml.bz2`) | Word-form counts; JLU-spelling lexicon for the converter | Encyclopedia articles, JLU spelling | 2,344 main-namespace pages, 552 redirects, 1,791 articles with text; 165,475 tokens, 20,789 types, 11,582 hapaxes [V computed] | CC BY-SA 4.0 (site footer links creativecommons.org/licenses/by-sa/4.0/ [V, page fetched 2026-12-09]; legal code read 2026-12-09 [V]) | [V] | **primary** |
| **Okiri's own spoken corpus** (clip-pool corrected captions, then the collected comedy, call-in and vlog corpus; `docs/languages/jam.md` §2) | Spoken counts in everyday spelling | Okiri's own captions | Does not exist yet (20 h first) | okiri-own | [V-doc] | **long-term primary** (replaces the Wikipedia ranking for A1–B1 once it exists) |
| **Hand-pinned lists** (Build) | Function words of the A1–A2 grammar concepts, pronouns, numbers, greetings, Patwa-only items | Okiri's own selection from the map | about 150 items | okiri-own | *(judgement)* | **companion** (overrides ranks at the head) |
| **FineWeb-2 `jam_Latn`** (HuggingFaceFW/fineweb-2, `data/jam_Latn/train/000_00000.parquet`, 1,717,160 bytes) | Larger written counts, mixed spelling, more conversational | Web crawl; bible.is and listen.bible.is removed | 1,410 documents, 709,405 tokens in all; 858 documents, 435,848 tokens kept without bible hosts; 489 documents, 325,588 tokens also without Wikipedia hosts [V computed] | ODC-By 1.0 + Common Crawl terms of use [V, read 2026-12-09] | [V] | **cross-check internal** (server-side only; not in the allowed set) |
| **Storybooks Jamaica** (global-asp.github.io/storybooks-jamaica, 40 stories) | Graded A1 reading texts | Children's stories | 40 stories | 29 CC BY (20 BY 3.0, 9 BY 4.0); 11 BY-NC [V-doc `docs/content-sources/by-language/african-creole.md`]; site-level CC BY 4.0 link [V] | [V-doc] | **companion** (CC BY stories only, after a per-story licence filter; BY-NC excluded everywhere) |
| MMS-1b-all `jam` adapter vocabulary | Character set of JLU-trained ASR | — | — | CC-BY-NC 4.0 [V-doc map] | [V-doc] | **rejected** for ranking (NC); character-set check only |
| Leipzig Corpora Collection | — | — | no Jamaican corpus in the API list of 104 corpora [V, 9 Dec 2026] | — | [V] | **rejected** (not available) |
| Universal Dependencies | — | — | no Jamaican treebank (GitHub search, 0 results) [V, 9 Dec 2026] | — | [V] | **rejected** (not available) |
| FrequencyWords (https://github.com/hermitdave/FrequencyWords) / OpenSubtitles, wordfreq (https://github.com/rspeer/wordfreq) | — | — | wordfreq: `jam` is not among the language codes in its README (github.com/rspeer/wordfreq, ar to vi list) [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12-09]; FrequencyWords: its repository page lists no language codes, so the absence of a `jam` list is unconfirmed [I] | — | [V] for wordfreq, [I] for FrequencyWords | **rejected** (not available) |
| Bible text (*Di Jamiekan Nyuu Testiment*, bible.is pages) | — | — | 549 FineWeb-2 documents | copyrighted translation | [V-doc map] | **rejected** for ranking (register and rights), as for Lingala |

**Why this choice.** The standard requires a primary in the allowed set. Of the sources found,
only Patwa Wikipedia (CC BY-SA 4.0) and Okiri's own data qualify; Okiri's spoken corpus does not
exist yet. Wikipedia is therefore the primary for now, with its known bias (encyclopedic, JLU
spelling, few conversational words) corrected by the hand-pinned head and, server-side only, by
the FineWeb-2 cross-check.

---

## Licence obligations

Following `docs/vocabulary-frequency-plan.md` §1.2 (the CC BY-SA 4.0 analysis made for Lexique),
whose reasoning applies unchanged to the Wikipedia list. The CC BY-SA 4.0 legal code was re-read
at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en on 2026-12-09 [V]:

- **Commercial use is allowed:** the licence grants the right to "reproduce and Share the Licensed
  Material, in whole or in part; and produce, reproduce, and Share Adapted Material" with no
  NonCommercial term [V].
- **Share-alike triggers only when Okiri shares Adapted Material:** "if You Share Adapted Material
  You produce … The Adapter's License You apply must be a Creative Commons license with the same
  License Elements, this version or later, or a BY-SA Compatible License" (§3(b)) [V]; "Share
  means to provide material to the public" (§1) [V]. The database clause (§4): if Okiri puts "all
  or a substantial portion of the database contents in a database in which You have Sui Generis
  Database Rights, then the database … (but not its individual contents) is Adapted Material"
  [V].
- **Case A, server-side ranking** (the `word_frequency` table, hidden from clients): nothing is
  shared, so nothing is required; attribution is still given in About → Credits *(inferred, as in
  the plan)*.
- **Case B, a bundled rank file:** release that file, and only that file, under CC BY-SA 4.0,
  credit "Wikipedia contributors, jam.wikipedia.org, dump of 1 December 2026", link the licence,
  say it was modified (normalised, re-ranked), apply no measure that restricts the licence on the
  file, and publish the same file at a public URL. "No downstream restrictions" (§2(a)(5)(C)) [V].
- **Separate glosses file.** Okiri's glosses, JLU forms and notes go in a separate file keyed by
  word, never as extra columns in the CC BY-SA table, so the share-alike boundary stays around the
  rank file (plan §1.2, case D).
- **FineWeb-2 (cross-check):** used only server-side, so under ODC-By nothing is conveyed
  ("Conveying does not include interaction with a user through a computer network" [V]); its
  counts are never shipped and never merged into the shipped rank file. If FineWeb-2 is ever
  shipped (only after the owner decision above), ODC-By §4.2 (same-licence conveyance, licence URI
  in the file and the documentation, notices intact) and §4.4 (no sublicensing) apply [V], and the
  Wikipedia and BY-NC Storybooks pages must be removed from it first.
- **Storybooks:** the CC BY stories need attribution only; the BY-NC stories are excluded from any
  reading list, shipped content or ranked table.
- **Okiri's spoken corpus:** no third-party terms on the counts; the audio stays on YouTube and is
  not redistributed (`docs/languages/jam.md` §2) [V-doc].
- **Lawyer list** (`docs/vocabulary-frequency-plan.md` §1.5): whether a rank table is a Derivative
  Database (ODC-By) or Adapted Material (CC BY-SA), and how much of a database is "substantial".

---

## Build

- **Input:** main-namespace pages of the dump that are not redirects; wikitext stripped of
  templates, tables, references, tags, file and category links and interlanguage links; link
  text kept; URLs removed.
- **Tokenisation:** lowercase; tokens are runs of `[a-zàèìòùáéíóúñ']`; apostrophes stripped at word
  edges (older and everyday spellings use them); Unicode NFC; per-document cap of 5,000 tokens so
  one long article does not dominate. Fused forms (*ago*, *nah*) stay single tokens and are mapped
  by the normalisation table.
- **No lemmatiser:** Patwa has no inflection (map `no-inflection-jam`; AP8 F54 no suppletion) [V].
  The "lemmatiser" is the **normalisation table** (Okiri's own, to build; `docs/languages/jam.md`
  §2, §7 item 2): every everyday variant and JLU form maps to one key (*nuh/no*, *deh/de*,
  *cyaan/kyaan/kyaahn*, *inna/ina*, *pon/pan*, *smaddy/smadi*, *seh/se*, *yuh/yu*); subject forms
  *ihn*/*dehn* fold to *im*/*dem*; English mesolect *-s* and *-in* fold to the Patwa key where the
  stem is a Patwa word *(judgement)*.
- **English tagging:** English-only tokens (*the*, *of*, *and*) are tagged `en` and kept as data but
  excluded from the Patwa rank, as Lingala's French loans are *(judgement)*. Ambiguous items (*no*,
  *a*, *in*, *we*) count as Patwa.
- **Filtering:** proper nouns (capitalised in the source; place and person names, which are heavy
  in an encyclopedia: *jumieka* is in the top 25 [V computed]) are flagged and dropped from the
  teaching rank; numbers and markup artefacts dropped.
- **Hand-pinned lists** (override ranks at the head) *(judgement)*: the pronouns (*mi, yu, im, shi,
  i, wi, unu, dem*); the A1–A2 grammar function words (*di, wan/wahn, a, de, no, nah, did, don,
  a go, fi, se, mek, weh, ina, pan, wid, dan, haffi, waan, kyan, kyaahn*); numbers 1–100 and
  prices; days and months; greetings and politeness formulas; the Patwa-only core (*nyam, pikni,
  yaad, unu, duppy*). These are under-ranked in Wikipedia (Checks).
- **Version pin:** dump directory https://dumps.wikimedia.org/jamwiki/20261201/, file 957,333
  bytes, sha256 `1de7a624e73e37f22b5e327804732ddc84520fe43b41ec69cc274bccc7f41271` [V computed].
  The script (kept in the scratchpad, not in the repo) uses `bz2`, `xml.etree` and `re` from the
  Python standard library; the FineWeb-2 cross-check reads the parquet with `pyarrow`.

---

## Targets and bands

Cumulative Patwa keys after normalisation, from the map's vocabulary targets (planning numbers,
lower than the D5 default 1k / 2k / 3k / 5k / 8k / 12k because written Patwa borrows English
vocabulary on demand above everyday topics and its lists thin out early; map "Vocabulary targets
per level") *(judgement)*:

| Level | Cumulative keys | Rank band | Note |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | hand-pinned head first (function words of the A1 grammar concepts, Patwa-only items) |
| A2 | ~2,000 | 1,001–2,000 | |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~4,500 | 3,001–4,500 | English-loan topical words enter on demand |
| C1 | ~6,500 | 4,501–6,500 | |
| C2 | ~9,000 | 6,501–9,000 | the written corpora cannot rank this band reliably (hapaxes are 56% of Wikipedia types and 66% of FineWeb-2 types) [V computed] |

**Band edges** (proposed for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.jam.bandEdges`
when jam is wired; the same seven-edge shape as French): `[500, 1_000, 2_000, 3_000, 4_500, 6_500,
9_000]` *(judgement)*. Not yet in either config (the runtime gate R1–R2 reports that).

---

## Lessons and feed

- **Vocabulary concepts draw from the bands:** every A1 vocabulary concept of the map
  (`everyday-vocab`, `numbers-time`, `family-vocab`, … `common-verbs`) draws from ranks 1–1,000 with
  Patwa-only items pulled forward; A2 concepts from 1,001–2,000; B1 from 2,001–3,000; B2 from
  3,001–4,500; `academic-lexicon` (C1) from 4,501–6,500 where ranked; `connotation-and-nuance` and
  `rare-and-literary-lexicon` (C2) from 6,501–9,000 and beyond. The notes entries give each
  concept's band under Form (`docs/curriculum/notes/jam.md`).
- **Themed sets against the bands** *(judgement)*: the vocabulary entries' "about N" sizes sum to
  about 730 items at A1 (plus about 100 grammar function words), about 310 at A2, about 270 at B1
  and about 400 at B2, each inside its level's band; the rest of each band is filled from the rank
  list in order. Origin-, attestation- and lyric-selected sets (`word-origins-jam`,
  `dancehall-and-music-lexicon`, `rastafari-iyaric`, `proverbs-and-references`) sit outside the
  bands.
- **Grammar concepts:** the function words of the A1–A2 grammar concepts are the hand-pinned head,
  so frequency and grammar order agree at the start (map decision 4).
- **Feed:** clips are ranked by the share of their caption tokens inside the learner's known bands
  (server-side, as for French); words outside the learner's band in a clip's key line are
  pre-taught on the micro-lesson card; Patwa-only words are pre-taught before English-looking
  ones *(judgement)*. Until the spoken corpus exists, clip captions in everyday spelling are
  normalised to the JLU-keyed table before lookup.
- **Receptive vs productive:** English-cognate recognition inflates scores for English natives,
  so receptive and productive vocabulary are tracked separately (map "Vocabulary targets")
  *(judgement)*.

---

## Checks

- **Wikipedia coverage of its own text** [V computed]: top 100 forms 43.0%, top 500 61.0%, top
  1,000 69.5%, top 2,000 77.7%, top 3,000 82.2%, top 5,000 87.3%.
- **FineWeb-2 coverage** (858 documents without bible hosts) [V computed]: top 100 38.1%, top 500
  55.7%, top 1,000 63.6%, top 2,000 71.5%, top 3,000 75.9%, top 5,000 81.0%. An independent recount
  by Reviewer B gave 857 documents and 435,030 tokens, within one document.
- **Cross-check, Wikipedia against FineWeb-2 without bible and Wikipedia hosts** (489 documents,
  325,588 tokens) [V computed]: the top lists share 36 of 100, 163 of 500 and 308 of 1,000 forms.
  Conversational core words are badly under-ranked in Wikipedia: *mi* 45 vs 4,848, *yu* 46 vs
  1,470, *unu* 2 vs 228, *pikni* 4 vs 552, *nyam* 1 vs 114, *nuh* 7 vs 617, *gwaan* 22 vs 337
  (Wikipedia vs FineWeb-2 counts). Hence the hand-pinned head and the owner question.
- **English contamination:** *the*, *and*, *of*, *in* are in Wikipedia's top 100; FineWeb-2's top
  100 has ten common English words (*the, and, of, to, it, is, in, that, was, for*) [V computed].
  Both are handled by English tagging.
- **Spelling split:** Wikipedia is JLU (*smadi* 118, *smaddy* 0; *afi* 24, *haffi* 2); everyday
  spelling dominates FineWeb-2's non-wiki text (*smaddy* 84, *haffi* 142) [V computed]. The
  normalisation table must fold both before ranks are compared.
- **Register:** both corpora are written; neither ranks spoken Patwa. The spoken corpus is what
  would make the plan fully cleared, with the normalisation table reviewed by two AI reviewers
  against attested captions and a lawyer's answer on the plan's §1.5 questions.
- **Bible exclusion:** bible.is (530 documents, 260,577 tokens) and listen.bible.is (19, 11,254)
  removed from FineWeb-2 before any count [V computed].
