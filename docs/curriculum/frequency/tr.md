# Turkish (tr): frequency vocabulary plan

```gate
language: tr
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/tr/tr_full.txt (Hermit Dave), processed by Okiri (Turkish casing, normalisation, Zemberek lemmatisation)
primary_url: https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/tr
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section re-read today with curl, HTTP 200: "MIT License for code." and "CC-by-sa-4.0 for content."; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Zemberek-NLP, Apache-2.0 (LICENSE re-read 2026-12-09 [V]); cross-check TRmorph, MIT-style notice [V, 9 Dec 2026]; ambiguous forms split by UD Turkish-BOUN proportions (CC BY-SA 4.0 [V, 2026-12-09])
version_pin: tr_full.txt, 2,035,629 lines (word-form types), 224,163,257 tokens, sha256 62fed3d295a3250920f8a151f597cb28208633b6ff6e7bff90faed51ee86a9a5, downloaded 2026-12-09 from the master branch [V computed]
written_by: session 8 migration agent, 2026-12-09, from the interim notes/tr.md §4 (author and resolver, 9 Dec 2026)
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.4 on 9 December 2026 from the interim
`notes/tr.md` §4, which both AI reviewers checked (`reviews/tr.md` A13, B4, B8, B9; Reviewer B
re-checked the licence at the source and reproduced the [V computed] figures). The plan applies
`docs/vocabulary-frequency-plan.md` (French) to Turkish: the most-used words surface first, in
lessons and in the feed (owner decision D4). AI only.

**Licence check today (2026-12-09) [V].** The FrequencyWords README was fetched again at the
licence URL (HTTP 200); its "License" section reads "MIT License for code." and "CC-by-sa-4.0 for
content." The repository `LICENSE` file, also re-read (HTTP 200), is the MIT licence ("Copyright
(c) 2016 Hermit Dave"), which covers the code only. The lists are content, so the primary licence
is **CC BY-SA 4.0**, which is in the allowed set: it allows commercial use and derivatives (the
legal code, read today, has no NonCommercial or NoDerivatives term) and requires attribution and
share-alike for adapted material (legal code §3(a), §3(b): "The Adapter's License You apply must be
a Creative Commons license with the same License Elements, this version or later, or a BY-SA
Compatible License."). **The interim primary therefore clears the STANDARD rule; no change of
primary was needed.** The file `tr_full.txt` was downloaded again today and matches the interim
counts exactly (2,035,629 types, 224,163,257 tokens; first forms *bir, bu, ne, ve, için*),
checksum in `version_pin` [V computed].

**Evidence tags.** [V] read today at the named URL; [V computed] computed today from a named file;
[V-doc] another Okiri document (named); [I] the writers' knowledge; *(judgement)* a choice.

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018 `tr_full`** (Hermit Dave) | Word-form frequency list | OpenSubtitles 2018 via OPUS | 2,035,629 types, 224,163,257 tokens [V computed] | CC BY-SA 4.0 (content), MIT (code) | [V] read 2026-12-09 | **primary** (published source, processed and lemmatised here) |
| **Okiri pool captions and transcripts** | Okiri's own counts | Okiri feed | grows | okiri-own | [V-doc: `docs/languages/tr.md` §2.1 rows 1–2] | companion now; **long-term primary** once ≥2M running words exist (owner row O7) |
| **UD Turkish-BOUN** | Hand-annotated lemmas and tags, for splitting ambiguous forms | Mixed written genres | not given (data files not downloaded: GitHub 429 on 9 Dec) | CC BY-SA 4.0 | [V] `LICENSE.txt` re-read 2026-12-09 | companion (lemma-split proportions) |
| **UD Turkish-Kenet, UD Turkish-Penn** | Treebanks | Mixed | not given | CC BY-SA 4.0 | [V] re-fetched by the resolver, 9 Dec 2026 | companion, if needed |
| **UD Turkish-IMST** | Treebank | Mixed | not given | CC BY-NC-SA 3.0 | [V] read 9 Dec 2026 | **rejected**: NonCommercial; never used for anything Okiri ships or trains |
| **wordfreq** (Robyn Speer) | Multi-genre frequencies through a library | Subtitles, web, Wikipedia | Turkish supported | Data CC BY-SA 4.0 | [V-doc: `vocabulary-frequency-plan.md` §1.1] | cross-check internal (frozen, forms only) |
| **Leipzig Corpora Collection** | Written news and web frequencies | News, web | not read | not cleared: anti-bot page and download directory 403 on 9 Dec 2026; CC BY per Wiktionary only [V-doc: `vocabulary-frequency-plan.md` §1.1] | not read | rejected until a person reads the terms (owner row O8) |
| **Spoken Turkish Corpus** (METU) | Spontaneous conversation | Speech | not checked | non-commercial research under a signed agreement; "None of the materials may be used for commercial purposes" [V STC site, std.metu.edu.tr/en, read 2026-12-09] | [V] read 2026-12-09 | rejected unless METU gives written commercial terms (owner row O8) |
| **Turkish National Corpus** (Mersin) | ~50M words written, some spoken | Mixed 1990–2009 | ~50M words [I] | research access after registration [I]; site responds [V-doc: map] | [I] | cross-check internal, if licensable |

**Why FrequencyWords is primary** *(judgement)*: it is the only large Turkish list whose licence
was readable at the source and allows commercial use; subtitles are the closest open proxy for the
dialogue the feed carries (the same reasoning as Lexique for French,
`vocabulary-frequency-plan.md` §1.3) [V-doc]; and it is the same family of list other languages-B
maps use, so the pipeline is shared.

**Why the readiness brief ranked it "check only"** [V-doc: `docs/languages/tr.md` §2.1 row 8]:
real speech is the goal, and the pool does not exist yet. This plan keeps that goal: the subtitle
list bootstraps the A1–B2 bands now and is re-weighted by pool counts once the pool reaches the
brief's ≥2M running words. The change of role is the author's *(judgement)*; the owner confirms it
(owner row O7).

**Not "raw FrequencyWords"** [V-doc: `vocabulary-frequency-plan.md` §1.3 item 6 says "Do not use …
raw FrequencyWords (forms only, uncleaned)"]: what Okiri ranks is the processed list, re-cased with
Turkish rules, normalised (ASCII, spoken and circumflex forms), lemmatised with Zemberek and split
by BOUN proportions, so the plan's objection (forms only, uncleaned) is met by the method in Build.

**Its weaknesses, measured on `tr_full`** [V computed, 9 Dec 2026]:
1. **Locale-blind lower-casing.** Capital *İ* was left upper-case: 41,363 types contain *İ*, 0.88%
   of all tokens; *İyi* ranks 60 beside *iyi* at 27. Capital *I* was lower-cased to *i*, creating
   false forms: *işık* ranks 5,320 beside the real *ışık* at 1,642. No stray combining dot (U+0307)
   was found.
2. **ASCII-typed subtitles.** Among the top 5,000 forms, 23 are ASCII twins of a higher-ranked
   Turkish-letter form (for example *degil*, *hayir*, *icin*, *sey*, *iste*), and some are real
   words in their own right (*su* and *şu*, *ise* and *işe*, *don* and *dön*), so blind restoration
   is wrong.
3. **Spoken forms nearly absent:** *gidiyom* 245,142 and *gelcem* 318,716 after the *İ* fold
   (247,516 and 322,137 raw, re-run by the resolver); chat forms *slm* about 116,000 and *tmm* about
   135,000 (after the *İ* fold).
4. **Translation bias:** much of the corpus is translated English-language film [I], so Turkish
   realia rank low (*bayram* about 11,900, *Ramazan* about 43,200 after folding).
5. The underlying subtitles carry no formal licence (OPUS asks for citation) [V-doc:
   `vocabulary-frequency-plan.md` §1.1].

**Fallback if share-alike is unacceptable to the owner:** pool counts alone once ≥2M words exist,
with the hand-pinned A1 list (`docs/languages/tr.md` §2.2 step 5) until then. What would clear a
spoken source: written commercial terms from METU for the STC, or a Leipzig licence read at the
source (owner row O8).

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]; CC BY-SA 4.0 §3(b) read today [V].
- **Server-only use (case A):** ranks in Supabase `word_frequency`, used to order teaching and tag
  clips. Nothing is shared, so share-alike is not triggered for copyright; attribution kept as
  good practice. **Caveat** [V-doc: `vocabulary-frequency-plan.md` §1.2, case A, confidence
  "Medium for the database right, if clients eventually receive ranks for thousands of lemmas
  through per-clip payloads"]: per-clip payloads carry a band only, never a rank, and are capped at
  the lemmas of that clip; if clients ever accumulate ranks for thousands of lemmas, treat it as
  case B.
- **A rank table bundled in the app (case B)** (lemma, rank, band, form-to-lemma map): that file,
  and only that file, is released under CC BY-SA 4.0, credited to FrequencyWords (Hermit Dave) and
  OpenSubtitles/OPUS (Lison and Tiedemann 2016), marked as modified (re-cased, normalised,
  lemmatised with Zemberek), and published DRM-free at a public URL. If BOUN proportions are baked
  into it, BOUN is credited too (also CC BY-SA 4.0, compatible).
- **The glosses file** is separate, keyed by lemma, and is not an adaptation of the list.
- **Not affected:** lesson content, glosses, app code, backend, pool counts, user data.
- **Credits entry:** FrequencyWords (CC BY-SA 4.0), OpenSubtitles/OPUS citation, and Zemberek
  (Apache-2.0: if it is ever bundled, its licence and NOTICE go into the app's credits [I]).
- **Owner decision:** case A or case B (owner row O7).

## Build

**Lemmatiser and segmenter: Zemberek-NLP** (morphological analysis, disambiguation,
normalisation). Licence re-read today [V]: the `LICENSE` file begins "Copyright 2018 Ahmet A.
Akın, Mehmet D. Akın. Licensed under the Apache License, Version 2.0". **Cross-check: TRmorph**
(finite-state analyser and generator), whose `LICENSE` is an MIT-style permission notice
("Copyright (c) 2011-2015 Çağrı Çöltekin. Permission is hereby granted, free of charge, …") [V,
9 Dec 2026]. Nothing GPL, AGPL or NC is used (VNLP is AGPL-3.0 [V-doc: `docs/languages/tr.md`
§2.3]).

**Method** *(judgement)*:
1. Turkish-aware case folding first (below), then the spoken-form and ASCII table
   (`docs/languages/tr.md` §2.2 step 2).
2. Analyse each form with Zemberek. Forms with one lemma add their full count to it.
3. Forms with several analyses (frequent in Turkish: a possessive *-ı* against an accusative *-ı*,
   *-ma* negative against verbal noun, homographs) split their count by the proportions the same
   form shows in BOUN (hand-annotated, CC BY-SA); forms absent from BOUN split by Zemberek's own
   disambiguator run over pool sentences once they exist; otherwise equally, with a flag. Flagged
   forms in the top 12,000 lemmas get an LLM check with a confidence flag.
4. Lemma = root plus derivation for opaque derivations; **transparent derivations**
   (`productive-suffixes-ci-li-siz-lik`, `diminutives-cik`) and **noun + light verb** pairs
   (`light-verbs-etmek-olmak`) count with their root, and **doublets** (`loanword-doublets`) count
   separately (map, "Vocabulary targets per level") [V-doc].
5. Forms that stay unanalysed (names, English, typos) are dropped from ranking and logged.

**Normalisation** *(judgement for the choices; facts [V computed] where marked)*:
- Unicode NFC; strip any stray U+0307.
- **Turkish casing:** map *İ* → *i* and *I* → *ı* before lower-casing (Python has no Turkish
  locale lower-casing [V-doc: `docs/languages/tr.md` §2.3]). On this file, *İ* survives as a
  capital, so folding it merges forms like *İyi* into *iyi* [V computed]. False *i*-forms from a
  locale-blind *I* → *i* (*işık*) are repaired only when the form is unknown to Zemberek and the
  *ı*-variant is known; otherwise they are left alone.
- **ASCII spellings:** restore a Turkish letter only when the ASCII form is not itself a Turkish
  word and exactly one restoration is known; ambiguous pairs (*su/şu*, *ise/işe*) are dropped from
  ranking, never guessed.
- **Spoken forms** (*bi*, *-iyo*, *-iyom*, contracted futures) and chat abbreviations map to their
  standard lemmas; their own ranks for the spoken-form card come from pool counts.
- **Circumflex:** *â, î, û* folded to *a, i, u* for counting only, except the pairs where it
  separates words (*kâr/kar*, *hâlâ/hala*), which stay apart.
- **Apostrophe forms:** endings after an apostrophe count to the proper name, and proper names are
  dropped from ranking except place, holiday and institution names that vocabulary concepts teach.
- **Compounds:** noun compounds written as one word (*başkent*) are lemmas of their own; two-word
  compounds with *-(s)ı* count to both nouns *(judgement; added in the migration, not seen by the
  reviewers)*.

**Hand-pinned lists** above rank 1 (`docs/languages/tr.md` §2.2 step 5) [V-doc]: pronouns and
their case forms, *var* and *yok*, *değil*, *mi*, *de*, the particles (*yani*, *işte*, *hani*,
*ya*, *şey*, *zaten*), greetings, thanks and the formulas of the moment, and numbers.

**Version pin:** `tr_full.txt` with the checksum in the gate block; any re-download is checked
against it before the ranks are rebuilt.

## Targets and bands

**Rank bands per level** (cumulative lemma targets from the map, after the Build steps)
*(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms (raw / after the *İ* fold) [V computed, `tr_full`, 9 Dec 2026] |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 57.0% / 57.2% |
| A2 | 1,001–2,000 | ~2,000 | 64.2% / 64.4% |
| B1 | 2,001–3,000 | ~3,000 | 68.3% / 68.6% |
| B2 | 3,001–5,000 | ~5,000 | 73.4% / 73.6% |
| C1 | 5,001–8,000+ | ~8,000+ | 77.9% / 78.1% |
| C2 | 8,001–12,000+ | ~12,000+ | 81.4% / 81.6% |

The targets are the French D5 defaults (1k / 2k / 3k / 5k / 8k / 12k); the map explains why
Turkish may need different numbers once derivation and light-verb pairs are counted (map,
"Vocabulary targets per level") and keeps the defaults until the lemma curve is measured. Form
coverage is a floor: one Turkish lemma has a very large number of forms, so lemma coverage at the
same count is far higher; the lemma curve is computed after the Zemberek step, not estimated here.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.tr.bandEdges`: 1,000 /
2,000 / 3,000 / 5,000 / 8,000 / 12,000 *(judgement: the D5 defaults, matching the bands above;
stated in the migration because STANDARD §2.4 asks for them)*.
No tr config exists yet on device or server (runtime gate R1, R2), so these are the values to use
when it is wired.

## Lessons and feed

**Concept sizes per level** (added by the resolver; each vocabulary entry in `notes/tr.md` gives
its size and band) *(judgement)*:

| Level | Vocabulary concepts and sizes (lemmas) | Sum | Level increment | Rest of the increment |
|---|---|---|---|---|
| A1 | everyday 400, common verbs 100, common adjectives 80, food and drink 80, numbers and time 60, home 50, places 45, family 35, body 35, jobs 35, clothing 30, weather 25, days and months 25, directions 20, colours 15 | 1,035 | ~1,000 | none; grammar and phrasing chunks overlap the list |
| A2 | travel 90, shopping 80, leisure 80, nature 80, health 70, describing people 70, routine 60, feelings 50, holidays 40 | 620 | ~1,000 | ~380 |
| B1 | work and study 120, technology 100, admin 100, housing 80, slang 60, false friends 40, confusable verbs 20 (added in the migration) | 520 | ~1,000 | ~480 |
| B2 | news 200, politics 200, word building 200, business 180, science 180, arts 150, doublets 120 | 1,230 | ~2,000 | ~770 |
| C1 | academic 600, synonyms 300, colloquial 250, proverbs 150 | 1,300 | ~3,000 | ~1,700 |
| C2 | rare and literary 800, connotation 300 | 1,100 | ~4,000 | ~2,900 |

- **Lessons:** each vocabulary concept draws its entries from the band of its level (lemma ranks
  in the table above), after the hand-pinned list; can-do-driven items (holidays, formulas, admin
  words, regional words) are placed by can-do, not by rank, and tagged so they do not distort the
  coverage audit. Each entry carries the profile V fields (`notes/tr.md`, Mastery profiles).
- **The rest of each increment** is met in the feed and proved per lemma through the vocabulary
  model; those lemmas count toward the level's lemma target, are not tied to a concept id, and do
  not gate level-up.
- **Feed** *(judgement; this bullet was written in the migration from `vocabulary-frequency-plan.md`
  and `docs/languages/tr.md` §2, not seen by the reviewers)*: clips are ranked by the share of their lemmas inside the learner's band and the next
  one; out-of-band lemmas in a clip are pre-taught on tap-to-learn cards; per-clip payloads carry a
  band, never a rank (Licence obligations). Spoken forms in captions are mapped to their lemmas
  before ranking.

## Checks

- **Reproduced today** [V computed, 2026-12-09]: 2,035,629 types and 224,163,257 tokens in
  `tr_full.txt`, the same as the interim figures Reviewer B reproduced on 9 December.
- **Interim figures** (author and resolver, 9 Dec 2026, reproduced by Reviewer B) [V computed]: the
  casing, ASCII, spoken-form and realia figures under Sources; *gidiyorum* rank 498 (497 after the
  *İ* fold), *bilmiyorum* 96; the coverage figures under Targets and bands.
- **Cross-checks to run** (owner rows O7, O8): wordfreq for the written balance; pool counts once
  ≥2M words; BOUN lemma proportions once the `.conllu` files download.
- **Known data problems:** locale-blind casing, ASCII twins, near-absence of spoken forms,
  translation bias (Sources). Each is handled in Build or by the pool re-weighting.

## Sources read

Read today (2026-12-09) [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md (HTTP 200)
- FrequencyWords LICENSE: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE (HTTP 200)
- FrequencyWords Turkish list (downloaded, counted, checksummed): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/tr/tr_full.txt
- Creative Commons BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
- Zemberek-NLP licence: https://raw.githubusercontent.com/ahmetaa/zemberek-nlp/master/LICENSE
- UD Turkish-BOUN licence: https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/master/LICENSE.txt

Read on 9 December 2026 by the author or the resolver [V], not re-read in the migration:
- UD Turkish-IMST licence: https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-IMST/master/LICENSE.txt
- TRmorph licence: https://raw.githubusercontent.com/coltekin/TRmorph/master/LICENSE
- UD Turkish-Kenet and -Penn licences:
  https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Kenet/master/LICENSE.txt,
  https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Penn/master/LICENSE.txt

Tried, not read (9 Dec 2026): Leipzig Corpora Collection (https://wortschatz.uni-leipzig.de/en/download/Turkish,
anti-bot page; https://downloads.wortschatz-leipzig.de/corpora/, 403); UD Turkish-BOUN data files
(GitHub 429).

Okiri documents [V-doc]: `docs/vocabulary-frequency-plan.md` §1; `docs/languages/tr.md` §2;
`docs/curriculum/tr.md` (vocabulary targets); `docs/content-sources/by-language/slavic-greek-turkish.md`.
