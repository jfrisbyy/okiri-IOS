```gate
language: ru
primary_source: FrequencyWords 2018 (OpenSubtitles 2018, via OPUS), content/2018/ru/ru_full.txt; bootstrap primary, lemmatised by Okiri with pymorphy3
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ru/ru_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant "CC-by-sa-4.0 for content" re-read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: pymorphy3 2.0.6 (MIT) with pymorphy3-dicts-ru 2.4.417150.4580142 (package code MIT; dictionary data CC BY-SA 3.0 per its PyPI description; compiled from OpenCorpora data, whose own licence could not be read at source) [V PyPI metadata, pypi.org/pypi/pymorphy3-dicts-ru/json, read 2026-12-09]
version_pin: hermitdave/FrequencyWords master, content/2018/ru/ru_full.txt, sha256 32dfd94138aea2667ec455dcc8512029e39bd4b8ea70b09410d569b69d511a30, 28,999,417 bytes, 1,423,050 lines, 154,661,944 tokens [V computed 2026-12-09]
```

# Russian (ru): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim `notes/ru.md`, which both AI reviewers
checked (reviewer B re-opened every licence source and reran the coverage figures;
`docs/curriculum/reviews/ru.md`, findings B10–B12). It applies
`docs/vocabulary-frequency-plan.md` (French) to Russian: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material",
with no non-commercial limit (the word "NonCommercial" does not occur in it); §3(b) ShareAlike
requires that "The Adapter's License You apply must be a Creative Commons license with the same
License Elements, this version or later, or a BY-SA Compatible License." The FrequencyWords
README was re-read the same day: under "License", "MIT License for code." and "CC-by-sa-4.0 for
content."; the `LICENSE` file is the MIT text ("Copyright (c) 2016 Hermit Dave"), which covers
the code only. **The interim primary passes the licence rule** (CC-BY-SA-4.0 is in the allowed
set; commercial use allowed), so it stays the primary. `ru_full.txt` was downloaded today and its
checksum, line count and token total recorded in `version_pin`; the repository's commit hash
could not be read (the GitHub API was not reachable from this session), so the checksum is the
pin.

**Evidence tags** as in the standard: [V] read today at the URL named; [V computed] computed
from the named file (date given); [V-doc] another Okiri document; [I] unchecked;
*(judgement)* a design choice.

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `ru_full.txt`** (Hermit Dave) | Word-form frequency list | OPUS OpenSubtitles 2018 (film and TV subtitles) | 1,423,050 forms, 154,661,944 tokens [V computed 9 Dec 2026] | Content CC BY-SA 4.0, code MIT [V FrequencyWords README, raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, read 2026-12-09] | Read and checksummed today | **Primary** (bootstrap), lemmatised by Okiri |
| FrequencyWords 2018, `ru_50k.txt` | Top 50,000 forms of the same list | as above | 144,780,175 tokens, 93.6% of the full list's tokens [V computed 9 Dec 2026] | as above | Downloaded and lemmatised on 9 Dec 2026 (coverage figures below) | Sample for the first figures; replaced by `ru_full.txt` in the build |
| wordfreq `ru` (Robyn Speer) | Word frequencies from mixed written and spoken sources | Wikipedia, subtitles, news, books, Twitter [V wordfreq README, raw.githubusercontent.com/rspeer/wordfreq/master/README.md, read 2026-12-09] | n/a | Data CC BY-SA 4.0, code Apache 2.0: README "includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license" [V]; frozen: "the data is unlikely to be updated again" [V] | Read 9 Dec 2026 | **Companion** and written cross-check; server-only, because the author asks that the data not be exported to CSV without attribution [V] |
| Okiri pool captions and Scribe verbatim transcripts (brief §2.1) | Spoken counts that keep reduced forms | Okiri's own clip pool | grows with the pool | okiri-own; storage terms open (`backend-clip-pool.md`) [V-doc] | Not built | **Long-term primary** for spoken ranks; FrequencyWords becomes a cross-check then (review log D18) |
| Leipzig Corpora Collection (Russian news and web) | Word frequencies from news and web | Leipzig corpora | several sizes | Said to be CC BY 4.0 [V-doc: `vocabulary-frequency-plan.md` §1.1, via Wiktionary]; **not verified at source**: download page behind an anti-bot challenge, and the `rus_news_2022_10K` archive has no licence file [V, 9 Dec 2026] | Licence not verified | **Rejected until cleared**; would be the best no-share-alike written source once its terms page is read |
| Russian National Corpus frequency data; Lyashevskaya & Sharoff (2009) | Lemma frequencies from the RNC | RNC | n/a | Terms not read; licence not found [V-doc: brief §2.1] | Not cleared | **Rejected** for now; ask RNC for terms |
| TRKI lexical minimums (Zlatoust); Sharoff, Umanskaya & Wilson (Routledge 2013) | Per-level learner word lists; a learner frequency dictionary | n/a | ≤ 780 (A1) to ~9,000–11,000 (C1) units [V, secondary sources] | Copyright | Exist [V, via search] | **Cross-check internal**, manual only: curriculum alignment, never imported |
| UD Russian-SynTagRus | Annotated treebank | news and fiction | n/a | CC BY-NC-SA 4.0 [V-doc: brief §E.1] | Known | **Rejected** for counting (NonCommercial); evaluation only, never trained on or shipped |

**Why FrequencyWords is the primary** *(judgement)*: it is the only Russian list found whose
licence is stated at the source and allows commercial use; it is spoken-like, matching a video
feed; and it mirrors the French choice (Lexique 4, also OpenSubtitles-derived, CC BY-SA). Its
weaknesses: forms, not lemmas (fixed by lemmatising, Build), and subtitle normalisation hides
spoken reduced forms (Checks); the spoken-form normaliser and Okiri's own transcripts fix the
latter. The brief (`docs/languages/ru.md` §2.1) ranks FrequencyWords "Check only" and makes pool
captions and Scribe transcripts the primary; this plan uses FrequencyWords as the licence-cleared
**bootstrap** primary until those counts exist (review B10; owner row D18, map judgement call
23). Upstream: the README names http://opus.nlpl.eu/OpenSubtitles2018.php as the source [V]; the
subtitle texts carry no formal licence (as `vocabulary-frequency-plan.md` §1.1 notes for French
[V-doc]), and Okiri uses **counts only**, never the text.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-only ranks** (Supabase `word_frequency`; clients get "teach these next"): nothing to
  release; attribution kept as good practice. **Caveat (medium confidence,
  `vocabulary-frequency-plan.md` §1.2 [V-doc]):** insubstantial portions can add up. The server
  sends lemma segments with every caption line (`non-latin-foundation.md` §5.3 [V-doc]); if those
  payloads also carried ranks or bands, a client could rebuild a substantial part of the table.
  **Rule: send no rank or band per caption segment**, or treat the payload as the bundled case
  (review B11).
- **A rank-and-lemma table bundled in the app:** that file, and only that file, is released under
  **CC BY-SA 4.0**, with credit to FrequencyWords (Hermit Dave) and OpenSubtitles (Lison,
  Tiedemann & Kouylekov 2018, OpenSubtitles2018 [I]), the version (`version_pin`), a statement
  that it was modified (lemmatised, normalised, re-ranked), and a link to the licence; the same
  file published DRM-free at a public URL; an About → Credits entry. If OpenCorpora (behind the
  lemmatiser's dictionary) proves to be CC BY-SA, its credit goes in the same file; it is
  believed to be CC BY-SA 3.0 [I], which changes nothing in this boundary (the same
  rank-and-lemma file).
- **Not affected:** lesson content, glosses (kept in a separate file keyed by lemma), app code,
  backend, clip-pool measurements, user data.
- **wordfreq** stays server-side (its author's attribution request).

## Build

**Lemmatiser and tokeniser** [V unless tagged]:
- **pymorphy3** 2.0.6, MIT, released 2025-10-09 [V PyPI metadata, https://pypi.org/pypi/pymorphy3/json, read 2026-12-09].
- **pymorphy3-dicts-ru** 2.4.417150.4580142: package code MIT; the PyPI description states the
  dictionary **data** is licensed CC BY-SA 3.0 (an earlier line of this file said plain MIT)
  [V PyPI metadata, https://pypi.org/pypi/pymorphy3-dicts-ru/json, read 2026-12-09]. Whether
  the CC BY-SA 3.0 data licence reaches Okiri's lemma output is an owner question, raised with the
  OpenCorpora item below. Its build
  README (https://raw.githubusercontent.com/no-plagiarism/pymorphy3-dicts/master/README.rst, read 2026-12-09, MIT scripts) says the Russian dictionary is compiled from opencorpora.org data. The **OpenCorpora
  data licence could not be read** (the site served a default page on 9 Dec 2026); owner row
  D11, map judgement call 18.
- **razdel** (MIT) tokeniser [V-doc: brief §E.1].
- Stress for display: ruaccent and silero-stress (MIT) [V-doc: brief §E.2]; not used for counting.

**Normalisation before counting:**
1. Unicode NFC; strip combining stress marks (U+0301, U+0300); lower-case.
2. **ё → е fold** for counting; ё restored for display from the dictionary; е/ё homograph pairs
   (все/всё and similar) flagged for a reviewed split by context *(judgement)*.
3. **Spoken reduced forms** mapped to their standard form by the reviewed normaliser table
   (brief §2.2) before lemmatising; the spoken form is kept for display.
4. **Homoglyphs:** Latin letters inside Cyrillic words folded to Cyrillic; all-Latin tokens and
   digits excluded from the Russian count.
5. **Particles with hyphens** (-то, -нибудь, -ка, кое-) kept attached: indefinite pronouns are
   their own lemmas.
6. **Lemma policy** (`ru.md` §3): aspect partners are two lemmas linked as one learning item;
   -ся verbs separate when the meaning differs; participles and verbal adverbs count under their
   verb; diminutives under their base unless the meaning differs (hand table, since pymorphy3
   does not link diminutives) [I].
7. **Proper names** (pymorphy3 Name, Surn, Patr, Geox tags) excluded from the teaching ranks but
   kept for the loanwords-and-names reading set (`script-loanwords-and-names`).

**Hand-pinned lists:** pronouns, быть, мочь, хотеть, знать, the particles and conjunctions (да,
нет, так, но, а, если), the prepositions (в, с, на, у, о), numbers and greetings are taught first
whatever their rank; the top 30 lemmas of the 50k sample confirm the brief §2.2 list [V computed,
9 Dec 2026].

**Version pin:** `ru_full.txt` by sha256 (gate block). The 9 December figures below come from
`ru_50k.txt`; the build reruns them on `ru_full.txt` with a committed script (Checks).

## Targets and bands

Cumulative receptive targets from `ru.md` §1 (the French D5 defaults: 1k / 2k / 3k / 5k / 8k /
12k lemmas), with the TRKI minimums as a cross-check:

| Level | Cumulative receptive target | Rank band taught | Cumulative token coverage at the band's end, 50k sample [V computed 9 Dec 2026] | Cross-check |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 (plus pinned function words and the script-track loans) | 82.1% | TRKI A1 ≤ 780 units [V, secondary] |
| A2 | ~2,000 | 1,001–2,000 | 88.4% | TRKI A2 ≤ 1,300 |
| B1 | ~3,000 | 2,001–3,000 | 91.6% | TRKI B1 ~2,300 |
| B2 | ~5,000 | 3,001–5,000 | 95.1% | TRKI B2 ~5,100 (one source) |
| C1 | ~8,000+ | 5,001–8,000 | 97.5% | TRKI C1 9,000–11,000 (sources disagree) |
| C2 | ~12,000+ | 8,001–12,000+ | 99.0% | — |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ru.bandEdges`: 1,000,
2,000, 3,000, 5,000, 8,000, 12,000 (cumulative lemma ranks), the same as the D5 defaults
*(judgement)*. No ru config exists yet (runtime gate R1–R2), so nothing is set in code by this
file.

## Lessons and feed

- **Vocabulary concepts** draw from the band at or below their level first, then add the
  low-frequency topic words the can-do needs, flagged off-band. Each vocabulary entry in
  `notes/ru.md` names its lemma target and band (review B7): A1 topic sets (`everyday-vocab`,
  `numbers-time`, `family-vocab` …) from 1–1,000; A2 sets from 1,001–2,000; B1 from 2,001–3,000;
  B2 from 3,001–5,000; C1 from 5,001–8,000; C2 from 8,001–12,000+. `script-loanwords-and-names` is
  an off-band reading set (not counted toward the A1 target).
- **Topic-set sums** per level against the new lemmas each level adds (`notes/ru.md`,
  Conventions): A1 about 860 of ~1,000; A2 about 670 of ~1,000; B1 about 650 of ~1,000; B2 about
  1,360 of ~2,000; C1 about 950 of ~3,000; C2 about 800 of ~4,000 *(judgement)*. The rest of each
  band comes from grammar and phrasing items and from the feed's frequency queue; from C1 the
  open queue carries most of the target, by design.
- **Feed:** clips are ranked by the share of their lemmas inside the learner's band; the next
  band's highest-ranked unknown lemmas in a clip are pre-taught (tap cards) before it plays;
  tapped words enter per-lemma spaced review *(judgement, as French)*.
- **Aspect pairs** are linked as one learning item (`ru.md` §3): knowing one member with a known
  prefix pattern counts the other as recognisable, not known.

## Checks

Computed on 9 December 2026 from `ru_50k.txt` [V computed; lemmatised with pymorphy3 top parse, ё
folded to е, non-Cyrillic tokens excluded]. Token filter: a form counts if it is all Cyrillic
letters (with internal hyphens allowed); the denominator is all 144,780,175 tokens of the file,
including the 0.40% non-Cyrillic ones.
- 50,000 forms, 144,780,175 tokens; forms containing ё are 1.14% of tokens; non-Cyrillic tokens
  0.40%.
- 19,072 lemmas after lemmatisation.
- Token coverage by the top N lemmas: 100 → 56.3%; 500 → 75.2%; 1,000 → 82.1%; 2,000 → 88.4%;
  3,000 → 91.6%; 5,000 → 95.1%; 8,000 → 97.5%; 12,000 → 99.0%. 80% coverage at lemma rank 803,
  90% at 2,428, 95% at 4,904.
- **Reviewer B's independent rerun** (top parse, ё folded, Cyrillic and hyphen tokens only,
  denominator not stated) gave 18,635 lemmas and 56.6 / 75.4 / 82.3 / 88.6 / 91.8 / 95.3 / 97.6 /
  99.0% at the same cut-offs; the difference comes from the token filter and the denominator and
  changes no band (owner row D7).
- **Caveat:** coverage is measured within the top 50,000 forms only, so it overstates true
  coverage. Today's download shows the top 50,000 forms hold 93.6% of the full list's
  154,661,944 tokens [V computed 9 Dec 2026], so full-list coverage at each cut-off is lower.
  The counting script was a scratch file and is not in the repository; commit it and rerun on
  `ru_full.txt` before the build (map judgement call 17).
- **Subtitles hide spoken forms** [V computed, `ru.md` §3]: the clipped "now" ranks at 6,935, the
  clipped hello at 5,290 and the clipped "what" at 2,096, while привет is at 99 and хорошо at 41.
  The spoken ranking must come from transcripts that keep spoken forms.
- **Lemmatiser artefacts seen:** ё-folding merges все and всё into one lemma; top-parse picks one
  analysis for ambiguous forms. Both go to the reviewed split table (Build, step 2).
- **Cross-checks:** the TRKI minimums by level (Targets and bands); wordfreq ranks on the server
  for written vocabulary. No coverage figure against clip transcripts yet (pool not built).
