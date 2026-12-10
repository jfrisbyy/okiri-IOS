```gate
language: kea
primary_source: FLORES-200 kea_Latn dev + devtest text, as transcribed in FLEURS kea_cv (google/fleurs, data/kea_cv/{train,dev,test}.tsv, raw transcription column)
primary_url: https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/facebookresearch/flores/main/README.md
licence_checked: 2026-12-09 [V] (FLORES README "## Licenses: FLORES-200: CC-BY-SA 4.0" and flores200/README.md listing "Kabuverdianu | kea_Latn"; CC BY-SA 4.0 legal code https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt read the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own spelling-folding and suffix rules (okiri-own; no third-party code or licence), see Build
version_pin: google/fleurs dataset commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (lastModified 2026-05-15); kea_cv train.tsv blob bda3808b (1,461,847 bytes), dev.tsv 9ddb39da (193,587 bytes), test.tsv bb4dd49c (480,396 bytes) [V, Hugging Face API, 2026-12-09]
written_by: Claude (AI), session 8 (languages B), 2026-12-09; migrated from the interim notes/kea.md §4
```

# Cape Verdean Creole (kea, Kriolu): frequency vocabulary plan

**Status:** session 8 (languages B), 9 December 2026, written by Claude (AI). It applies
`docs/vocabulary-frequency-plan.md` to Kriolu: the most-used words surface first, in lessons and in
the feed (owner decision D4). It is the interim `docs/curriculum/notes/kea.md` §4, which two
independent AI reviewers checked (`docs/curriculum/reviews/kea.md`, B1, B2, B7, B9, B11),
moved here at the migration to `docs/languages/STANDARD.md` §2.4, with **one substantive change
the reviewers did not see** (below).

**Change at the migration: the primary source.** The interim plan made **FineWeb-2 `kea_Latn`
(ODC-By 1.0)** the primary source of the bundled rank table and kept FLEURS server-side (review
B1, route (a)). STANDARD §2.4 lists CC0-1.0, CC-BY-4.0, CC-BY-SA-4.0, ODbL-1.0, PDDL-1.0, MIT, Apache-2.0,
public-domain and okiri-own as the allowed primary licences (the acceptance suite also accepts
CC-BY-3.0 and CC-BY-SA-3.0); **ODC-By 1.0 is not in that set**, so FineWeb-2 cannot be the primary. The clearing
choice is the **FLORES-200 `kea_Latn` text, counted through the FLEURS `kea_cv` transcripts**,
under the stricter of its two stated licences, **CC BY-SA 4.0** (FLORES upstream; the FLEURS card
says CC BY 4.0). This is route (b) of review B1: the bundled table is released under CC BY-SA 4.0,
with Okiri's glosses in a separate file (case B of `vocabulary-frequency-plan.md` §1.2). FineWeb-2
stays as the main **internal cross-check**, server-side only. The switch is an owner row in
`reviews/kea.md` (O9) and map judgement call 22: if the owner adds ODC-By 1.0 to the STANDARD's
allowed set, the interim choice (FineWeb-2 primary, bundled under ODC-By) can be restored.
*(judgement; licence texts [V] read 2026-12-09)*

**The cost of the switch.** The primary is small (1,931 unique sentences, 42,042 tokens) and is
translated, read text, so its ranks beyond about 2,000 are thin. Ranking order on the server
still uses FineWeb-2 (about 25 times larger) as a cross-check, but **no FineWeb-2-derived number
enters the bundled file** under this plan. The long-term primary is unchanged: Okiri's own
corrected clip-pool captions (`okiri-own`) once about 20 hours exist (`docs/languages/kea.md` §2).

**Evidence tags.** [V] read at a named source on 9 December 2026; [V computed] computed on 9
December 2026 from files listed at the source; [V-doc] from another Okiri document (named);
[I] the author's knowledge, unchecked; *(judgement)* a policy choice.

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FLEURS `kea_cv` transcripts (the FLORES-200 `kea_Latn` sentences) | Word-form counts of read, translated Wikipedia sentences | FLORES dev + devtest, read aloud | 1,931 unique sentences, 42,042 tokens, 8,006 forms [V computed] | CC BY-SA 4.0 upstream (FLORES README [V]); the FLEURS card says CC BY 4.0 [V] | [V] | **primary** (bundled table, CC BY-SA 4.0) |
| FineWeb-2 `kea_Latn` (train and test splits) | Word-form counts of filtered web text | Common Crawl, 2,880 train documents, 2,094 kept by the author's filter | 1,077,039 tokens, 77,757 forms (train) [V computed]; test split 30 documents, about 24,900 tokens [V computed] | ODC-By 1.0 [V]; Common Crawl Terms of Use [V] | [V] | **cross-check internal** (server-side ordering only; ODC-By is not in the STANDARD's allowed set) |
| Okiri clip-pool captions | Corrected captions of real Kriolu speech | Okiri's own | none yet | okiri-own | [I] (not built) | long-term primary, once about 20 hours exist |
| APiCS CLDF (AP30, AP32) | Lemma forms and spellings for checking, not counts | Lang 2013, Swolkien 2013 | 1 language dataset each | CC BY 4.0 (`LICENSE` read [V]) | [V] | companion: lemma-form checks only |
| Lang 2002 dictionary (L02), Lang et al. 2012 grammar (L12) | Lemma forms by hand, if licensed | print and OPUS | n/a | copyright [I] | [I] | rejected for ranking; form checks only if licensed |
| Leipzig Corpora Collection | none for `kea` | | | | [V] (no `kea` among the 104 corpora its API lists) | rejected (not available) |
| Universal Dependencies | none for `kea` | | | | [V] (no matching repository) | rejected (not available) |
| wordfreq | none for `kea` | | | | [V wordfreq README "Sources and supported languages", https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, read 2026-12-09: `kea` is not in its supported-language table] | rejected (not available) |
| FrequencyWords (OpenSubtitles) | none for `kea` | | | | [I] (https://github.com/hermitdave/FrequencyWords was unreachable on 2026-12-09, HTTP 403 from the agent proxy) | rejected (not available) |
| Wikipedia, Common Voice | none for `kea` | | | | [V-doc `docs/languages/kea.md` §2] | rejected (not available) |
| jw.org and Bible text | removed from ranking | | 505 jw.org documents in FineWeb-2 train | | [V computed] | rejected (genre; excluded) |

**Reason for the choice.** Only two counted corpora exist for Kriolu; of the two, only the
FLORES/FLEURS text carries a licence in the STANDARD's allowed set, so it is the primary for the
bundled table. FineWeb-2 is larger and closer to everyday writing, and is used on the server as
the cross-check that orders teaching within bands. Both are writing or read translation, not
speech; the clip pool will replace both *(judgement)*.

**Licence texts read today (2026-12-09).**
- FLORES README, https://raw.githubusercontent.com/facebookresearch/flores/main/README.md:
  "## Licenses … FLORES-200: CC-BY-SA 4.0"; `flores200/README.md` lists "Kabuverdianu |
  kea_Latn" [V].
- CC BY-SA 4.0 legal code, https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt: §2(a)(1)
  "a worldwide, royalty-free, non-sublicensable, non-exclusive, irrevocable license to … reproduce
  and Share the Licensed Material, in whole or in part; and … produce, reproduce, and Share Adapted
  Material"; §3(b) ShareAlike: "The Adapter's License You apply must be a Creative Commons license
  with the same License Elements, this version or later, or a BY-SA Compatible License" [V]. No
  NonCommercial or NoDerivatives element: **commercial use is allowed**.
- FLEURS card, https://huggingface.co/datasets/google/fleurs/raw/main/README.md: YAML `license:
  - cc-by-4.0`; "Fleurs is the speech version of the FLoRes machine translation benchmark"; "We use
  2009 n-way parallel sentences from the FLoRes dev and devtest publicly available sets" [V].
- Carried from the interim plan, read the same day (9 December 2026) by its author and resolver:
  the FineWeb-2 card (`license: odc-by`, "also subject to CommonCrawl's Terms of Use"), the ODC-By
  1.0 text (§2.4, §4.2, §4.3), the Common Crawl Terms of Use ("CC strongly recommends that you
  obtain the advice of legal counsel before making any use, including commercial use"), and the
  APiCS CLDF `LICENSE` ("Attribution 4.0 International") [V].

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2:

- **Bundled rank table (case B, share-alike).** The `kea` lemma/rank/form table built from the
  FLORES/FLEURS counts is Adapted Material of a CC BY-SA 4.0 work. It is released under **CC BY-SA
  4.0**, with the licence URI in the file header and in its documentation, and with no extra
  terms or technical measures restricting it (§3(b)(2)–(3)) [V legal code]. The rest of the app,
  the lessons and Okiri's glosses are **not** Adapted Material of the table and stay in their own
  files keyed by lemma, as for French *(judgement)*.
- **Attribution.** About → Credits names FLORES-200 (Meta AI, CC BY-SA 4.0) and FLEURS (Google,
  CC BY 4.0 card), with links, and says the Kriolu frequency table is derived from them and
  shared under CC BY-SA 4.0.
- **Server-side cross-check (case A).** FineWeb-2 counts are used on the server only, to order
  teaching inside a band and to flag forms the small primary misses. No FineWeb-2-derived number
  is shipped. If one ever is, the shipped table falls under ODC-By §4.2 (a Derivative Database
  conveyed only under ODC-By, with its URI) and the notice "Contains information from FineWeb-2,
  made available under the ODC Attribution License" goes into the file and Credits (interim
  resolution of review B2) [V-doc interim notes].
- **Contents stay the authors'.** Okiri ships counts only, never corpus sentences, and never uses
  FLORES, FLEURS or FineWeb-2 sentences as lesson examples *(judgement)*.
- **Lawyer list** (`vocabulary-frequency-plan.md` §1.5): the FLEURS card (CC BY 4.0) vs FLORES
  (CC BY-SA 4.0) wording for the same sentences (this plan takes the stricter); Common Crawl's
  advice to take counsel before commercial use; whether a FineWeb-2 rank table would be a
  Derivative Database or a Produced Work. Owner row O6 in `reviews/kea.md`.

## Build

- **Tokeniser:** a lower-casing letter regex that keeps one hyphenated clitic (Okiri's own code).
  FLEURS: column 3 (raw transcription), one count per sentence id across train, dev and test
  [V computed]. FineWeb-2 (cross-check): jw.org documents and `.pdf` URLs removed, documents
  dropped where a 10-word Portuguese marker set outnumbers a 9-word Kriolu marker set; train and
  test splits (the interim counts covered train only; the build script includes test, review B9).
- **No Kriolu lemmatiser, tagger or treebank exists** that the author found [I; UD search V].
  Kriolu verbs do not conjugate, so lemmatisation is **spelling folding plus a few suffix and
  clitic rules**, Okiri's own code:
  1. lower-case; strip stress accents into a separate field (keep *ê*/*é* distinct only on the
     card);
  2. fold spelling variants to one ALUPEC key: *di/de*, *un/um*, *ten/tem*, *ki/ke/que*, *y/i/e*
     'and', *kusa/kuza*, *txeu/tchéu*, *tx/tch*, *x/ch*, *k/c/qu* (table seeded from FineWeb-2
     variant pairs and FLEURS, reviewed by AI only; owner row O7);
  3. split hyphenated clitics (*faze-m* → *faze* + *-m*) and count clitics as their pronoun lemma;
  4. strip *-ba* (anterior), *-du*/*-da* (passive) and plural *-s/-is* to the base when the base
     is a known lemma (closed list, to avoid stripping lexical *-s*);
  5. tag Portuguese-only tokens `pt` and English `en` but keep them; tag São Vicente forms `sv`
     (*tá, táva, bzot*) and map them to their Santiago lemma;
  6. drop numbers, URLs and names (capitalised mid-sentence forms not in the lemma table).
- **Hand-pinned lists** (ranked first whatever the counts say): the A1 grammar markers and
  function words (*ta, sa, -ba, ka, ki, ma, kel, nha, bu, nu, nhos, es, txeu, dja, sima, pamodi*
  [V-doc map]); the pronoun sets; numbers; greetings (forms waiting for the verification task,
  owner row O1).
- **Exclusions:** jw.org and Bible text; mined sentence-pair sets; lyrics (counted only for
  `song-lyric-lexicon`, never stored as text).
- **Version pin:** FLEURS commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd` and the three
  `kea_cv` TSV blobs in the gate block [V]; FineWeb-2 dataset commit
  `af9c13333eb981300149d5ca60a8e9d659b276b9` (lastModified 2025-10-27) for the cross-check [V,
  Hugging Face API, 2026-12-09]. The build records both in the table header.

## Targets and bands

| Level | Cumulative target (map) | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Function words and A1 grammar markers first, then the shared A1 vocabulary ids |
| A2 | ~2,000 | 1,001–2,000 | |
| B1 | ~3,000 | 2,001–3,000 | Includes `festivals-and-religion-vocab-kea`, `diaspora-and-emigration-vocab` |
| B2 | ~4,500 | 3,001–4,500 | Portuguese loans grow; recognition for pt/es/fr learners inflated, tracked separately |
| C1 | ~6,500+ | 4,501–6,500 | Lyric and proverb lexicon from the clip pool, not from the web or FLORES |
| C2 | ~9,000+ | 6,501–9,000+ | Literary and island-specific words; both corpora are too thin here |

- The targets are the map's planning numbers, lower than the default 1k/2k/3k/5k/8k/12k
  (curriculum-map D5) above B1 because written Kriolu borrows Portuguese vocabulary on demand above
  everyday topics *(judgement, map "Lower upper targets")*.
- With an 8,006-form primary, ranks above about 2,000 rest on single occurrences: from B1 up, the
  server orders bands by the FineWeb-2 cross-check and the clip pool when it exists *(judgement)*.
- **Band edges** (proposal for `TargetLanguageConfig.bandEdges` and
  `CONFIG.languages.kea.bandEdges` / `CONFIG.gatedLanguages`, which do not exist yet for `kea`):
  `[500, 1000, 2000, 3000, 4500, 6500, 9000]`, the French shape with Kriolu's upper targets
  *(judgement)*.

## Lessons and feed

- **Vocabulary concepts draw from their level's band.** A1 themes (`family-vocab`,
  `food-drink-vocab` …) from ranks 1–1,000; A2 themes from 1,001–2,000; and so on (each notes
  entry names its band).
- **Rank-band packs (review B7).** The theme concepts do not add up to the bands (by reviewer B's
  sum, A2 themes hold about 430 lemmas against +1,000, B1 about 290 against +1,000, B2 about 440
  against +1,500 [V-doc `reviews/kea.md` B7]). The rest of each band is taught as rank-band packs
  attached, in rank order, to one broad vocabulary concept per level, which owns them for teaching
  and for the vocabulary level gate (FE-18): A1 `everyday-vocab` (with `common-verbs` and
  `common-adjectives` for their parts of speech), A2 `daily-routine-vocab`, B1
  `work-and-study-vocab`, B2 `news-and-media-vocab`, C1 `academic-lexicon`, C2
  `rare-and-literary-lexicon` *(judgement)*. Pack sizes are set when the folded list is built.
- **Feed.** Clips are ranked by the share of their caption lemmas inside the learner's known bands;
  lemmas above the band are pre-taught as tap cards. Recognition by Portuguese, Spanish and French
  natives is inflated by cognates, so receptive and productive mastery are tracked separately and
  `false-friends` is the counterweight (map "Vocabulary targets") *(judgement)*.

## Checks

Counts made 9 December 2026 [V computed], train split for FineWeb-2:

| Corpus | Docs / sentences | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 |
|---|---|---|---|---|---|---|---|---|
| FLEURS `kea_cv` (primary) | 1,931 sentences | 42,042 | 8,006 | 49.5% | 65.4% | 73.6% | 82.2% | 92.9% |
| FineWeb-2 `kea_Latn` (filtered, cross-check) | 2,094 of 2,880 docs | 1,077,039 | 77,757 | 41.4% | 57.2% | 64.2% | 71.2% | 80.2% |

- **Heads agree** with the A1 grammar concepts. FLEURS: *di, ta, na, y, pa, un, ki, é, ku, es,
  más, ka, el, ô, ma, ten, bu, pode*; Portuguese-leaning *ser* 192, *foi* 166
  (`portuguese-continuum`). FineWeb-2 (unfolded): *di, ta, na, de, pa, ki, e, ku, un, ka, é, i,
  ma, um, a, que, n, bu, y, es, d, el, si, nu, sta, nha, o, mas, kel, nos, da, ten, tudu, se, li,
  tem, dia, ê, mi, dja* [V computed].
- **The map's 8 December counts differ** (FLEURS 41,970 words; FineWeb-2 1,853 documents, 802,740
  words) because the filters differ; heads and curves agree [V-doc map].
- **Known data problems.** Spelling pairs (*di/de, un/um, ki/que, ten/tem, y/i/e*) split counts
  until folded, which flattens the FineWeb-2 curve. The FLEURS text is translated Wikipedia
  sentences, so it over-represents encyclopaedic vocabulary and Portuguese-leaning forms. The
  jw.org count (505 here, 503 in `docs/languages/kea.md`) is unexplained, probably a different URL
  match; two documents do not change the curve. The FineWeb-2 test split (30 documents, about
  24,900 tokens, 8 jw.org) was opened by the resolver and is not in the table [V computed].
- **To check when the list is built:** that the folded primary's top 1,000 covers the A1 hand-pinned
  list; overlap of the FLEURS and FineWeb-2 top 1,000 lemmas (not computed); per-level pack sums
  against the bands (review B7).
