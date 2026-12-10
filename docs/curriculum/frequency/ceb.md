# Cebuano / Bisaya (ceb): frequency vocabulary plan

```gate
language: ceb
primary_source: FineWeb-2 ceb_Latn (HuggingFaceFW/fineweb-2), filtered (bot-made encyclopaedia text and religious publishers removed), re-ranked by Okiri's own caption counts once the pool passes ~2M running words; FLEURS ceb_ph is the speech-side companion
primary_url: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2
primary_licence: ODC-By-1.0
licence_url: https://opendatacommons.org/licenses/by/1-0/
licence_checked: 2026-12-09 [V] (ODC-By 1.0 text read at licence_url on 2026-12-09, title "Open Data Commons Attribution License (ODC-By) v1.0", §3.1 "These rights explicitly include commercial use, and do not exclude any field of endeavour."; FineWeb-2 card raw README read 2026-12-09: YAML "license: odc-by", "License: Open Data Commons Attribution License (ODC-By) v1.0", "also subject to CommonCrawl's Terms of Use"; the FLEURS companion's licence facts are below)
commercial_use: yes
share_alike: no
lemmatised: no
lemmatiser: Okiri's own Cebuano affix analyser on the Tagalog analyser engine (Okiri code, okiri-own; rules not derived from a licensed database)
version_pin: HuggingFaceFW/fineweb-2 dataset commit af9c13333eb981300149d5ca60a8e9d659b276b9 (last modified 2025-10-27T18:32:07Z per the Hugging Face API, read 2026-12-09) [V]; companion google/fleurs commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (last modified 2026-05-15T09:35:34Z, read 2026-12-09) [V]
```

**Status:** migrated, session 8 (languages B), 9 December 2026, from the interim notes §4
(`docs/curriculum/notes/ceb.md`, reviewed by two independent AI reviewers,
`docs/curriculum/reviews/ceb.md`) to `docs/languages/STANDARD.md` §2.4. **AI only.**

**The primary source was restored by the evidence pass (9 December 2026).** The migration had
replaced filtered FineWeb-2 `ceb_Latn` by FLEURS `ceb_ph` because ODC-By 1.0 was not yet in the
STANDARD §2.4 licence set. STANDARD now lists ODC-By-1.0 as an allowed primary licence, and the
licence pages were read again on 2026-12-09: the FineWeb-2 dataset card says "License: Open Data
Commons Attribution License (ODC-By) v1.0" (YAML `license: odc-by`) and adds that use "is also
subject to CommonCrawl's Terms of Use"; the ODC-By 1.0 text at
https://opendatacommons.org/licenses/by/1-0/ says "These rights explicitly include commercial
use" and has no share-alike term [V]. So FineWeb-2 is the primary again (web text, large, one
licence, no share-alike), FLEURS `ceb_ph` stays as the **speech-side companion and internal
cross-check** with its upstream CC BY-SA 4.0 question (below) no longer touching the shipped
ranks, and Okiri's own caption counts remain the re-ranker. The Common Crawl Terms of Use
question stays open for the owner and a lawyer (map judgement call 18; review log D10, now
superseded by the evidence pass).

**Licence check today (9 December 2026)** [V]:
- **CC BY 4.0 legal code**, https://creativecommons.org/licenses/by/4.0/legalcode.en, read with
  curl: §2(a)(1) grants "a worldwide, royalty-free, non-sublicensable, non-exclusive,
  irrevocable license to exercise the Licensed Rights in the Licensed Material to: reproduce
  and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share
  Adapted Material", with no NonCommercial or NoDerivatives term; §3(a) requires attribution
  ("If You Share the Licensed Material (including in modified form), You must: retain …
  identification of the creator(s) …, a notice that refers to this Public License …").
- **FLEURS dataset card**, https://huggingface.co/datasets/google/fleurs (README read at
  `raw/main/README.md`): YAML `license: - cc-by-4.0`; text "All datasets are licensed under the
  Creative Commons license (CC-BY)"; `ceb_ph` is configuration 11 of the card. API: commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, `cardData.license` `cc-by-4.0`.
- **Upstream text licence (reviewer C, 9 December 2026)** [V]: the FLEURS card says "Fleurs is
  the speech version of the FLoRes machine translation benchmark" and that it uses "2009 n-way
  parallel sentences from the FLoRes dev and devtest publicly available sets". The FLoRes
  repository README (https://github.com/facebookresearch/flores, read with curl) lists
  "FLORES-200: CC-BY-SA 4.0". FLEURS was built on FLoRes-101; that its Cebuano sentences carry
  the same CC BY-SA 4.0 terms is [I] (the FLoRes-101 release terms were not opened). The card's
  CC BY 4.0 therefore may not be the whole story for the transcript text. Both licences allow
  commercial use and are in the STANDARD §2.4 allowed set, so the gate result does not change;
  what may change is share-alike on a shipped derived file (Licence obligations).
- **ODC-By 1.0**, https://opendatacommons.org/licenses/by/1-0/, re-read with curl: "These
  rights explicitly include commercial use, and do not exclude any field of endeavour." (for
  the FineWeb-2 cross-check row).

## Sources

**The situation** (interim notes §4, checked 9 December 2026). No published, lemmatised Cebuano
frequency list with a commercial-clear licence was found. FrequencyWords has no Cebuano file
(`content/2018/ceb/ceb_50k.txt` returned HTTP 404 [V]); the Leipzig Corpora Collection
download page served an anti-bot challenge, so its Cebuano holdings and terms were **not
verified**; the Omnilingual ASR corpus card (CC BY 4.0 [V]) does not list `ceb` [V computed];
Common Voice has no Cebuano locale [V-doc: `docs/languages/ceb.md` §2.1]; wordfreq has no
Cebuano [I, not checked]. So Okiri builds its own list.

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FLEURS `ceb_ph` (`google/fleurs`) | Read-speech transcripts | Translated FLoRes sentences read by speakers | 1,932 unique sentences, 48,769 words [V-doc: `docs/languages/ceb.md` §2.1] | CC BY 4.0 | [V] 9 Dec 2026 | **companion, internal cross-check** (speech-side sanity check; not the ranking base) |
| Okiri pool captions | Counts from Okiri's Cebuano clip pool (vlogs, vines, radio, *Balitang Bisdak*) | Spoken, Bislish as spoken | Grows with the pool; re-ranks from ~2M running words *(judgement)* | okiri-own (Okiri's measurements); transcript storage waits on the terms review in `backend-clip-pool.md` [V-doc: as cited in `vocabulary-frequency-plan.md` §1.1] | [V-doc] | **companion**: re-ranker, blend weight moving to speech as the pool grows |
| FineWeb-2 `ceb_Latn` (`HuggingFaceFW/fineweb-2`), filtered | Web text, 1,135,183 tokens in the test split [V computed] | Common Crawl web pages | train parquet 278,729,603 bytes; test 2,891,938 bytes [V] | ODC-By 1.0, plus Common Crawl Terms of Use [V] | [V] 9 Dec 2026 | **primary** (base ranks, filtered; ODC-By-1.0 is in the STANDARD §2.4 allowed set, licence page re-read 2026-12-09) |
| kaikki.org Cebuano (English Wiktionary extract) | 16,218 distinct words [V] | Wiktionary | — | Not stated on the page; Wiktionary is CC BY-SA and GFDL [I] | [V] page read; licence [I] | **cross-check internal**: analyser lexicon, server-side validation only |
| UD Cebuano-GJA | Annotated sentences (Tatoeba, Bunye & Yap, Tanangkingsing) | Treebank | small | CC BY-SA 4.0 [V] | [V] | **cross-check internal**: analyser test set, never shipped or quoted |
| FrequencyWords 2018 | — | OpenSubtitles | no Cebuano file (HTTP 404) [V] | CC BY-SA 4.0 | [V] | rejected (no data) |
| Leipzig Corpora Collection | Possibly news/web corpora | — | unknown | unknown (anti-bot page) | not verified | rejected for now (retry, map call 19) |
| Cebuano Wikipedia | Encyclopaedia text | Mostly Lsjbot stubs (about 6.1M articles, 6,116,371 on the page read 2026-12-09; about 99 % of the 1.4M articles of end 2015 bot-made [V Wikipedia Cebuano Wikipedia, en.wikipedia.org/wiki/Cebuano_Wikipedia, read 2026-12-09]) | — | CC BY-SA 4.0 | [V, secondary] | rejected (bot text) |
| Bible texts, KWF 2022 guide | — | — | — | Bible: various; KWF: all rights reserved [V-doc] | — | rejected (register; KWF for rules only) |

**Why FineWeb-2 is primary, and its limit** *(judgement)*: it is the largest openly licensed
Cebuano text with a licence read at the source (ODC-By 1.0, commercial use explicit, no
share-alike), about 1.1 million tokens in the test split alone, so it can order well beyond the
top 3,000 forms. Its limits are register (written web text, not Bislish as spoken), bot and
machine-translated pages (filtered below) and the Common Crawl Terms of Use. FLEURS is small
(about 49k words of read, translated sentences) and only checks the speech side; below the
corpus-supported ranks the order comes from the hand-pinned lists and, once the pool is large
enough, from Okiri's caption counts.

## Licence obligations

**Evidence pass (9 Dec):** the primary is FineWeb-2 (ODC-By 1.0) again, so a bundled rank file carries the ODC-By attribution notice and no share-alike. The earlier lead change (stricter FLORES-200 CC BY-SA 4.0 licence for FLEURS-derived counts) now applies only to the FLEURS companion: any file that ships FLEURS-derived counts is released as a separate CC BY-SA 4.0 file with attribution (FLORES-200/Meta, FLEURS/Google); server-side ranking triggers nothing. Which licence governs the FLEURS transcripts is a question for counsel (owner).


Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **FineWeb-2 (ODC-By 1.0), the primary:** attribution, no share-alike. A server-side rank table
  needs no release. If FineWeb-2 counts shape a shipped rank file, the §4.3 notice "Contains
  information from FineWeb-2 which is made available under the ODC Attribution License" goes in
  About → Credits in every case, and a shipped derived table goes out under ODC-By with notices
  intact [V, interim notes §4.6; ODC-By text re-read 2026-12-09]. The card also makes use subject
  to Common Crawl's Terms of Use [V]; the lawyer question on its third-party-copyright clause
  stays open (map call 18).
- **FLEURS (CC BY 4.0), as the companion cross-check: attribution, no share-alike.** A server-side rank table needs no
  release. If counts derived from FLEURS ship in a bundled rank file, or are shared in modified
  form, About → Credits carries the CC BY attribution to FLEURS (Conneau et al., Google), a
  link to the licence and a note that the data were modified (CC BY 4.0 §3(a)) [V].
  **Upstream share-alike, conservatively:** the sentences are FLoRes text (CC BY-SA 4.0 for
  FLORES-200 [V], assumed for FLoRes-101 [I]). Until the owner (with a lawyer, if needed)
  decides whether a word-count table is an adaptation of that text, a FLEURS-derived rank
  file that ships is released as its own CC BY-SA 4.0 file with FLoRes credited, separate
  from Okiri's glosses; a server-side table needs no release (map judgement call 21).
- **Okiri's caption counts (okiri-own):** no third-party licence; the transcript-storage terms
  review is a separate gate (`backend-clip-pool.md`).
- **Wiktionary/kaikki (CC BY-SA, [I]) and UD Cebuano-GJA (CC BY-SA 4.0 [V]):** server-side only.
  If a lemma map derived from Wiktionary must ship, it ships as its own CC BY-SA 4.0 file,
  DRM-free at a public URL, separate from the rank table and from Okiri's glosses.
- **Okiri's glosses, lessons and code** are not derived from any of these and need no release.

## Build

- **Lemmatisation.** No published Cebuano lemmatiser with a clear licence is known [I]. Okiri
  builds its own **affix analyser** on the Tagalog engine with the Cebuano affix table
  (`docs/languages/ceb.md` §2.2 [V-doc]): actor *mo-, mi-, ni-, nag-, naga-, ga-, mag-,
  maka-, naka-, mang-, nang-, magpa-*; object *gi-, gina-, -on*; locative *-an, gi- … -an*;
  conveyance *i-, gi-*; potentive *ma-, na-*; commands *-a, -i*; nouns *pag-, ka- … -an, tig-,
  inig-*; plus vowel syncope, nasal assimilation and reduplication. The lexicon keeps
  *kan-on* 'cooked rice' as its own lemma (review A7) and converts W72 length marks to stress
  (review A12). Counting unit: **root + affix pattern**, not surface form.
- **Tokenisation.** Lowercase; keep hyphen-internal words as one token (*bag-o*, glottal-hyphen
  spellings); split *'y* and contracted forms (*unsay* → *unsa* + *'y*); split a Bislish affix
  from an English root at the hyphen and route the root to the English span counts; a
  three-way span tagger (Cebuano / English / Tagalog) runs before counting
  (`docs/languages/ceb.md` §2.2 [V-doc]).
- **Normalisation.** o/u and e/i mapped to KWF spelling in native words (loans as spelled);
  chat spellings *jud* → *gyud*, *sad* → *sab*, *kaau* → *kaayo*, *kung* → *kon* (variant
  counts kept for the grader's acceptance list); *og*/*ug* counted as surface forms and
  assigned by the analyser from context, with the ambiguity rate reported; accent marks
  stripped (KWF: not used in writing [V-doc]).
- **Filtering.** English and Tagalog spans, proper names, digits and URLs excluded from Cebuano
  ranks. For the FineWeb-2 primary: remove `ceb.wikipedia.org`, other `ceb.*` subdomain
  hosts (likely machine translation [I]) and religious publishers (`www.jw.org`,
  `www.biblica.com`) [V computed].
- **Hand-pinned at A1 whatever the corpus says:** markers (*ang, sa, og, si, ni, kang, mga*),
  the three pronoun sets, kin titles, the particles of `basic-particles-ceb`, the three number
  systems, the three wheres (map and brief).
- **Version pin:** FineWeb-2 (primary) commit `af9c13333eb981300149d5ca60a8e9d659b276b9`, last
  modified 2025-10-27T18:32:07Z (Hugging Face API, read 2026-12-09) [V]; FLEURS (companion) commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd` [V].

## Targets and bands

Cumulative lemma targets from the map ("Vocabulary targets per level"); planning numbers, not
measurements. They are below the default 1k/2k/3k/5k/8k/12k above B2 because much
higher-register vocabulary is English inside Bislish and English and Tagalog spans are not
counted as Cebuano lemmas (map, following `tl.md`) *(judgement)*.

| Level | Rank band (root + affix pattern) | Cumulative target |
|---|---|---|
| A1 | 1–1,000 | ~1,000 |
| A2 | 1,001–2,000 | ~2,000 |
| B1 | 2,001–3,000 | ~3,000 |
| B2 | 3,001–5,000 | ~5,000 |
| C1 | 5,001–7,000 | ~7,000+ |
| C2 | 7,001–10,000+ | ~10,000+ |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ceb.bandEdges`:
`[1000, 2000, 3000, 5000, 7000, 10000]` (proposed; no config exists for `ceb` yet, and this
session does not touch config files).

## Lessons and feed

- **Vocabulary concepts draw from bands by level:** the A1 shared vocabulary ids and
  `three-number-systems-ceb` from band 1–1,000 (with the hand-pinned lists); A2 ids
  (`shopping-money-vocab`, `travel-transport-vocab`, `spanish-loan-layer-ceb`,
  `religion-and-fiesta-vocab-ceb`, …) from 1,001–2,000; B1 (`work-and-study-vocab`,
  `cultural-values-vocab-ceb`, `tagalog-cebuano-false-friends`, …) from 2,001–3,000; B2 from
  3,001–5,000; C1 recognition sets (`youth-slang-recognition-ceb`, `deep-binisaya-lexicon`)
  from caption-attested items whatever their rank; C2 (`rare-and-literary-lexicon`) above
  7,000. Each vocabulary entry carries stress and final-glottal data and an origin tag
  (native, Spanish, English, Tagalog) (notes entries) *(judgement)*.
- **Feed:** tap-to-learn targets Cebuano words only; English and Tagalog spans are tagged and
  not counted as Cebuano vocabulary (map Bislish rule 5). Clip ranking pre-teaches the
  highest-ranked unknown roots of a clip and prefers clips whose Cebuano roots fall mostly in
  the learner's band (`vocabulary-frequency-plan.md`, owner decision D4) [V-doc].

## Checks

- **FineWeb-2 test split** [V computed, 9 Dec 2026, `data/ceb_Latn/test/000_00000.parquet`,
  regex tokeniser `[a-zñ]+(-[a-zñ]+)*` on lowercased text]:

  | Subset | Documents | Word tokens | Word types | Top 1,000 cover | Top 3,000 | Top 5,000 | Top 10,000 |
  |---|---|---|---|---|---|---|---|
  | Whole test split | 2,017 | 1,135,183 | 60,134 | 72.2% | 82.3% | 86.6% | 91.6% |
  | After filtering | 1,082 | 600,095 | 41,957 | 71.5% | 82.1% | 86.7% | 92.0% |

  Reviewer B reproduced the counts (filtered 1,083 documents against 1,082; review file).
  Top forms after filtering include *sa, nga, ang, mga, ug, ka, usa, kini, dili, imong, na,
  alang, og, adunay, mao* [V computed]. Written-web register shows: *alang*, *apan*, *adunay*
  rank high, and *kung* out-ranks *kon* (4,064 vs 1,933 in the whole split) [V computed],
  supporting the tolerant grading of *kung*. English function words are present (*the*
  1,528 tokens after filtering) and must be removed by the span tagger.
- **Known data problems:** FLEURS is read speech of translated sentences, small, and not
  Bislish as spoken; FineWeb-2 carries machine-translated subdomains (inferred [I]) and bot
  text; *og*/*ug* is ambiguous by form. Coverage on speech must be measured on captions
  (not computed yet).
- **Cross-checks to run when the list is built:** FLEURS top 1,000 against the FineWeb-2
  filtered top 3,000 and against caption counts; report rank correlation and the
  hand-pinned items missing from each.
- **Open:** Leipzig retry and the machine-translation classifier (map call 19).
