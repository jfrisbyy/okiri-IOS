```gate
language: hr
primary_source: FrequencyWords 2018 (OpenSubtitles 2018, via OPUS), content/2018/hr/hr_50k.txt and hr_full.txt; the aggregate list with neighbour-standard forms subtracted (build option 1), lemmatised by Okiri with CLASSLA
primary_url: https://github.com/hermitdave/FrequencyWords
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today, HTTP 200; the source's grant "CC-by-sa-4.0 for content" re-read the same day in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, section "License", HTTP 200)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: CLASSLA (CLARIN.SI fork of Stanford Stanza), standard and non-standard Croatian pipelines; code Apache-2.0 [V, LICENSE read 2026-12-09 by the author]; model licence not yet read (CLARIN.SI returned HTTP 429), expected CC BY-SA 4.0 [I]
version_pin: hermitdave/FrequencyWords commit 525f9b560de45753a5ea01069454e72e9aa541c6 (HEAD on 2026-12-09); content/2018/hr/hr_50k.txt sha256 prefix 725f57e0bd122f46, 630,560 bytes, 50,000 lines [V computed 2026-12-09, re-downloaded at the pinned commit in the migration]; hr_full.txt sha256 prefix da16b6f9931902d0, 18,376,088 bytes [V computed by the resolver 2026-12-09]
```

# Croatian (hr): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim notes, which both AI reviewers checked (reviewer B
re-read every licence quote at the source; reviewer B's finding B4 and B5 are applied below;
`docs/curriculum/reviews/hr.md`). It applies `docs/vocabulary-frequency-plan.md` (French) to Croatian:
the most-used words surface first, in lessons and in the feed (owner decision D4). **Principle** (map
§3, brief §2): real speech first; ranks are lemma ranks, held server-side.

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read with
curl at the `licence_url` (HTTP 200): it is the Attribution-ShareAlike 4.0 International licence, its
grant covers reproducing and sharing the Licensed Material and producing and sharing Adapted
Material, and it has no NonCommercial or NoDerivatives term. The FrequencyWords README was re-read
(HTTP 200): its "License" section still reads "MIT License for code." and "CC-by-sa-4.0 for content.";
the repository `LICENSE` file is still the MIT licence ("Copyright (c) 2016 Hermit Dave"). The pinned
`hr_50k.txt` was re-downloaded at commit `525f9b56` and its SHA-256 prefix matches the author's
(`725f57e0bd122f46`) [V computed].

**Primary choice.** The interim notes named FrequencyWords as the primary and left the build option
to the owner (aggregate list with neighbour forms subtracted, CC BY-SA 4.0 declared by the compiler;
or a per-file OPUS rebuild with no licence, counts only). A per-file rebuild would have no licence and
would fail the standard's licence rule as a primary, so this file names **option 1** as the primary;
option 2 stays an internal cross-check the owner may choose to build (review log O3; map judgement
call 12). The upstream subtitles carry no licence in either case (chain of title, below).

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords Croatian** (hermitdave, `content/2018/hr`) | Word-form counts | OPUS OpenSubtitles 2018, Croatian | 50k list: 50,000 forms, 202,438,751 tokens; full list: 1,517,660 forms, 213,829,154 tokens [V computed] | CC BY-SA 4.0 for content, declared by the compiler; code MIT | [V, 9 Dec 2026] | **primary** (option 1, neighbour forms subtracted) |
| OPUS OpenSubtitles 2018, Croatian, rebuilt per file | Counts per subtitle file, so neighbour-standard files can be dropped | OpenSubtitles | as above | no formal licence; counts only, server-side (`vocabulary-frequency-plan.md` §1.1) | [V-doc] | cross-check internal (owner may choose it as the build, O3) |
| **ParlaSpeech-HR 2.0** (CLARIN.SI, hdl 11356/1914) | Word-aligned transcripts | Croatian parliament | 3,061 h, 922,679 segments | CC BY-SA 4.0 | [V: landing page, 9 Dec 2026] | companion (spoken check, formal bias) |
| Okiri clip-pool caption counts | What learners hear | Okiri's clips | grows; long-term primary at ≥ 2M words | Okiri's own counts (okiri-own); transcript storage needs the terms review | [V-doc brief §2.1] | companion, later primary |
| wordfreq `hr` | Blended frequencies | Several | — | data CC BY-SA 4.0 | [V: README read 9 Dec 2026] | rejected: one shared list for Bosnian, Croatian and Serbian; "unlikely to be updated again" |
| Leipzig Corpora Collection (hrv) | Written-register counts | News and web | — | not verified (anti-bot page) | [I] | cross-check internal, only after its terms are read |
| hrWaC and CLASSLA web corpora; Croatian Wikipedia | Written web Croatian | Web, Wikipedia (237,154 articles [V count]) | — | per corpus; Wikipedia CC BY-SA 4.0 | [I / V-doc] | cross-check internal (reading-difficulty profile) |

**Why the primary:** the only Croatian list found with a declared content licence that is spoken-like
(subtitle dialogue, matching the feed) and has volume. It is forms only, so Okiri lemmatises it.

Interim §4.1 and §4.2 as reviewed (kept unchanged; section numbers refer to the interim notes, now
this file and `phonology/hr.md`):

### Interim 4.1 Primary source: FrequencyWords Croatian (OpenSubtitles 2018), lemmatised by Okiri

- **What:** `content/2018/hr/hr_50k.txt` (and `hr_full.txt`) in the FrequencyWords repository,
  word forms with counts from the OPUS OpenSubtitles 2018 Croatian subtitles.
  https://github.com/hermitdave/FrequencyWords [V, 9 Dec 2026].
- **Licence, quoted at the source today:** README, section "License": "MIT License for code." and
  "CC-by-sa-4.0 for content." The repository `LICENSE` file is the MIT licence ("Copyright (c)
  2016 Hermit Dave … Permission is hereby granted, free of charge …"), covering the code
  [V, read 9 Dec 2026 at
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md and
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE].
- **Commercial use:** allowed (CC BY-SA 4.0 has no NonCommercial term) [V-doc:
  `vocabulary-frequency-plan.md` §1.2, licence text verified there].
- **Upstream caveat:** OPUS OpenSubtitles itself carries no formal licence; OPUS asks for citation
  of Lison & Tiedemann (2016) and a link to opensubtitles.org [V-doc: `vocabulary-frequency-plan.md`
  §1.1, inferred there]. Okiri uses counts, not subtitle text, which the French plan treated the
  same way *(judgement)*.
- **What I computed today from the downloaded `hr_50k.txt`** (SHA-256 prefix `725f57e0bd122f46`)
  [V computed]:
  - 50,000 forms, 202,438,751 tokens counted across them; the top 1,000 forms cover 72.1% and the
    top 5,000 forms 85.8% of those tokens;
  - 19 forms contain Cyrillic letters;
  - **neighbour contamination:** for marker pairs, the ekavian or neighbour-standard form makes up
    8.9–12.3% of the pair's tokens (*lepo*/*lijepo* 11.6%, *gde*/*gdje* 10.1%, *dete*/*dijete* 8.9%,
    *vreme*/*vrijeme* 10.1%, *mleko*/*mlijeko* 10.3%, *hiljada*/*tisuća* 12.3%, *hleb*/*kruh* 10.9%,
    *voz*/*vlak* 11.8%). Roughly a tenth of the counted text is therefore likely Serbian- or
    Bosnian-standard subtitles filed under Croatian, consistent with the map's warning (§3). The
    list must be filtered (4.4) and cannot be used raw.
  - Spoken forms are present at useful ranks (*jel* rank 780, *ajde* 1,266, *bok* 243), so the
    list supports `high-frequency-spoken-forms`.
- `hr_full.txt` failed for the author (GitHub HTTP 429); the resolver downloaded it later on 9 Dec
  2026 (https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_full.txt,
  HTTP 200, 18,376,088 bytes, SHA-256 prefix `da16b6f9931902d0`) and counted it [V computed]:
  - 1,517,660 forms, 213,829,154 tokens; form coverage of all tokens: top 5,000 81.2%, top 8,000
    84.6%, top 12,000 87.3%, top 20,000 90.3%, top 50,000 94.7%;
  - count at rank 8,000 is 1,850, at 12,000 is 1,132, at 50,000 is 165; 106,834 forms occur at least
    50 times and 183,938 at least 20 times, so the C1–C2 bands (to rank 12,000+ in lemmas) sit well
    inside the countable range once forms are lemmatised;
  - 10,366 forms contain Cyrillic letters (dropped in 4.4 step 2);
  - the marker shares match the 50k file (*lepo*/*lijepo* 11.6%, *gde*/*gdje* 10.1%,
    *hiljada*/*tisuća* 12.3%, *hleb*/*kruh* 10.9%, *voz*/*vlak* 11.8%), so contamination is the same
    across the long tail.
  The lemma yield (how many lemmas the 12,000-lemma C2 band needs in forms) is computed only when
  CLASSLA runs (§5).
- **Why this one:** the only Croatian list found today with a declared content licence that is spoken-like (subtitle
  dialogue, matching the feed) and has volume. It is forms only, so Okiri lemmatises it.

### Interim 4.2 Fallbacks and checks

| Source | Role | Licence (status today) |
|---|---|---|
| **ParlaSpeech-HR 2.0** (CLARIN.SI, hdl 11356/1914): word-aligned transcripts of 3,061 h of parliamentary speech | Spoken check on the ranking, not the leader (formal, political bias) | CC BY-SA 4.0 [V: landing page links the CC BY-SA 4.0 deed, 9 Dec 2026] |
| **Okiri clip-pool caption counts** | Long-term primary once ≥ 2M words [V-doc brief §2.1] | Okiri's own counts; transcript storage needs the terms review [V-doc] |
| **wordfreq** `hr` | Not used: its README says Bosnian, Croatian and Serbian "use the same underlying word list", so it cannot separate Croatian; data CC BY-SA 4.0; "unlikely to be updated again" | [V, README read 9 Dec 2026] |
| **Leipzig Corpora Collection** (hrv) | Possible CC BY written-register cross-check | **Not verified today** (anti-bot page); do not use until the terms page is read |
| **hrWaC / CLASSLA web corpora, Croatian Wikipedia** | Reading-difficulty profile only | Per corpus; Wikipedia CC BY-SA 4.0 [I / V-doc] |

## Licence obligations

### Interim 4.6 Share-alike consequence

Follows `vocabulary-frequency-plan.md` §1.2 [V-doc]: a rank used only server-side to order teaching
shares nothing and needs no release (attribution still given). If Okiri **ships** the derived
lemma–rank table in the app, that file (and only that file) is Adapted Material under CC BY-SA 4.0:
release it under CC BY-SA 4.0, credit FrequencyWords (Hermit Dave) and OPUS OpenSubtitles 2018
(Lison & Tiedemann 2016), say it was lemmatised, filtered and re-ranked, link the licence, and publish
the same file DRM-free at a public URL. ParlaSpeech-derived counts, if merged into the shipped
table, add the CLARIN.SI attribution under the same licence. Lesson content, glosses, the app and
user data are not derived from the list and need not be released; keep glosses in a separate file
keyed by lemma.

**Licence basis per build option** (reviewer B finding B4):
- **Option 1, the FrequencyWords aggregate list, neighbour forms subtracted:** licence declared by
  the compiler, CC BY-SA 4.0 for content [V]; attribution to FrequencyWords (Hermit Dave) and OPUS
  OpenSubtitles 2018 (Lison & Tiedemann 2016, link to opensubtitles.org); share-alike applies only to
  a shipped rank file, as above.
- **Option 2, a per-file rebuild from OPUS OpenSubtitles:** FrequencyWords' content is not used, so
  its CC BY-SA terms do not apply. The source is the raw OPUS corpus, which has no formal licence;
  the basis is "counts are facts", used server-side only, as `vocabulary-frequency-plan.md` §1.1
  reasons; cite Lison & Tiedemann (2016) and link opensubtitles.org [V-doc].
- **Chain of title:** in both options the underlying subtitles carry no licence. The CC BY-SA grant
  is the compiler's, laid over an unlicensed upstream corpus; it does not clear the subtitles
  themselves. This is the same lawyer question as for the other subtitle-based lists.

**Database right** (copied from `vocabulary-frequency-plan.md` §1.2, case A [V-doc]): a rank held
server-side to order teaching shares nothing; confidence is **high** for copyright and **medium**
for the EU database right if clients eventually receive ranks for thousands of lemmas through
per-clip payloads ("insubstantial portions add up"). Clients therefore receive only band shares
and "teach next" lists, never raw ranks.

**Verdict:** a primary list with a declared licence exists (CC BY-SA 4.0 content, declared by the
compiler and verified at the source today; upstream corpus unlicensed), usable for a commercial app
with attribution and share-alike on a shipped rank file only (option 1). Option 2 has no licence
and rests on counts-only, server-side use. Still uncleared: the CLASSLA model licence (read the
CLARIN.SI model entries), the Leipzig terms and the upstream chain of title; none blocks the
server-side build.

## Build

### Interim 4.3 Lemmatiser and its licence

- **CLASSLA** (the CLARIN.SI fork of Stanford Stanza), with standard and non-standard (Internet)
  Croatian models: README read today confirms Croatian standard and non-standard pipelines and
  `classla.download('hr', type='nonstandard')` [V]. **Code licence:** the repository `LICENSE` is
  the Apache License 2.0 ("Copyright 2019 The Board of Trustees of The Leland Stanford Junior
  University … Licensed under the Apache License, Version 2.0") [V,
  https://raw.githubusercontent.com/clarinsi/classla/master/LICENSE]. PyPI metadata for `classla`
  2.2.3 states no licence [V].
- **Model licence: not verified today** (CLARIN.SI repository returned HTTP 429). The models are
  trained on resources such as UD_Croatian-SET, whose `LICENSE.txt` reads "distributed under the
  Creative Commons Attribution-ShareAlike 4.0 International license (CC BY-SA 4.0)" [V]. Expect the
  models to be CC BY-SA 4.0 [I]. Running a model server-side to produce lemma counts does not share
  the model; the derived rank table is the shared artefact (4.6).
- Clitics (*sam*, *ću*, *mi*, *se*, *li*) count as their own lemmas; *neću*/*nisam*/*nemam* split
  into negation + lemma for ranking but kept as forms for teaching.

### Interim 4.4 Normalisation

1. Unicode NFKC (folds the single-code-point *ǉ ǌ ǆ* into two letters) [V-doc brief §2.3]; lower-case.
2. Drop forms with Cyrillic letters (19 in the 50k file) [V computed].
3. **Neighbour filter on the source, not the list:** rebuild from OPUS per file where possible
   (note: this changes the licence basis, see 4.6), and drop files scoring ekavian or neighbour-marked (markers: *tko*/*ko*, *kruh*/*hleb*,
   *tisuća*/*hiljada*, *vlak*/*voz*, ijekavian vs ekavian, Croatian month names, *da li* ratio,
   one-word futures). If only the aggregated list is used, subtract ekavian forms and
   neighbour-only lemmas from a reviewed marker list, and flag the residual 10% contamination as a
   known bias *(judgement)*.
4. **Diacritic recovery only by lexicon look-up, never as a string rule.** A form with *dj* is mapped
   to *đ* only when a lexicon look-up shows the *dj* form is not a word and the *đ* form is (*dj* is a
   correct and frequent sequence: *gdje*, *djeca*, *djevojka*, *djed*, *vidjeti*); the same for *c* →
   *č*/*ć* and *s* → *š*. Diacritic-less duplicates (*sto* for *što*) are merged only where the
   look-up is unambiguous.
5. Spoken variants (*jel*, *di*, *oćeš*, *ko*) mapped to their standard lemma for ranking and kept as
   spoken-form annotations for `high-frequency-spoken-forms`.
6. No tone or length marks exist in the source; stress/length come from the dictionary side (card
   data), not the frequency list.

**Hand-pinned lists** (outside the ranking, taught where the map places them): numbers
(`numbers-time`, `numbers-and-noun-forms`), personal pronouns and their clitics, the clitics of
*biti* and *htjeti*, the particles (`everyday-particles`), greetings (`greetings-politeness`), and the
Croatian month names (`days-months-seasons`) *(judgement)*.

**Version pin:** see the gate block (commit, file hashes).

## Targets and bands

Cumulative lemma targets: the default 1k / 2k / 3k / 5k / 8k / 12k (curriculum-map D5), kept for
Croatian *(judgement)*; no open CEFR-levelled Croatian list was found (map §3) [I].

### Interim 4.5 Rank bands per level (cumulative lemma targets from the map)

Themed vocabulary sets draw first from their level's band; the rest of each band belongs to the
level's frequency-band concept, so every rank up to the target has a concept that can collect
mastery evidence (resolver, 9 Dec 2026; reviewer B finding B3).

| Level | Cumulative lemmas | Rank band introduced | Concept carrying the untheme'd band | Themed sets (sum of ~N sizes) | Note |
|---|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | `everyday-vocab` | ~1,000 incl. `everyday-vocab` | Plus pinned hand lists (numbers, pronouns, clitics, particles, greetings) |
| A2 | ~2,000 | 1,001–2,000 | `frequent-words-a2` | ~515 | Themed sets fill gaps (holidays, transport) |
| B1 | ~3,000 | 2,001–3,000 | `frequent-words-b1` | ~465 | Admin, housing, work |
| B2 | ~5,000 | 3,001–5,000 | `frequent-words-b2` | ~900 | News and media; ParlaSpeech check most useful here |
| C1 | ~8,000+ | 5,001–8,000 | `frequent-words-c1` | ~450 | `hr_full.txt` counted today (4.1); written-only items flagged |
| C2 | ~12,000+ | 8,001–12,000+ | `frequent-words-c2` | small | Literary and regional items from curated lists, not frequency alone |

Themed-set sums are the author's ~N sizes as computed by reviewer B [V computed by the reviewer];
the band concepts' sizes are the remainder, fixed when the filtered list is lemmatised
*(judgement)*.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.hr.bandEdges` (when hr is
wired): `[500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]`, the same edges as the French config
(`TargetLanguageConfig.swift`) [V-doc], so band 2 ends at the A1 target and each later edge is a level
target *(judgement)*.

## Lessons and feed

- **Lessons:** each themed vocabulary concept of the map draws first from its level's band (A1
  ranks 1–1,000, A2 1,001–2,000, B1 2,001–3,000, B2 3,001–5,000, C1 5,001–8,000, C2 8,001–12,000+);
  the rest of each band belongs to the level's frequency-band concept (`everyday-vocab` at A1, then
  `frequent-words-a2` … `frequent-words-c2`). Items outside the band are pinned by hand and flagged.
  Every vocabulary entry in `notes/hr.md` names its band.
- **Recognition-only sets** (`everyday-slang-and-loans`, `regional-lexical-variation`,
  `colloquial-lexicon`) are curated, not ranked from the list, and never produced.
- **Feed:** clips are ranked by the share of their lemmas the learner knows; unknown lemmas in the
  learner's next band are pre-taught; spoken variants (*jel*, *di*, *oćeš*) map to their standard
  lemma for ranking and keep a spoken-form tag (`high-frequency-spoken-forms`) [V-doc: interim notes
  §4.4 step 5].
- **Clients** receive band shares and "teach next" lists only, never raw ranks (database right,
  under Licence obligations).

## Checks

- **Computed** [V computed, 9 Dec 2026]: `hr_50k.txt`: top 1,000 forms cover 72.1% and top 5,000
  forms 85.8% of the list's tokens; 19 forms contain Cyrillic. `hr_full.txt`: top 5,000 forms cover
  81.2%, top 8,000 84.6%, top 12,000 87.3%, top 20,000 90.3%, top 50,000 94.7%; 10,366 forms contain
  Cyrillic; 183,938 forms occur at least 20 times. Figures from interim §4.1 above.
- **Known data problem: neighbour contamination.** Ekavian or neighbour-standard forms make up
  8.9–12.3% of marker pairs in both files (*hiljada*/*tisuća* 12.3%, *voz*/*vlak* 11.8%) [V computed];
  about a tenth of the counted text is likely Serbian- or Bosnian-standard subtitles. The list is
  filtered (Build, step 3) and the residue flagged as a known bias.
- **Cross-checks:** ParlaSpeech-HR for spoken words outside entertainment (formal bias: it checks the
  ranking, never leads it); the Okiri caption pool once it reaches 2M words.
- **Not yet computed:** lemma yield (how many forms the 12,000-lemma C2 band needs) until CLASSLA
  runs (owner item O5); the CLASSLA model licence and the Leipzig terms are unread.
