# Greek (el): frequency vocabulary plan

```gate
language: el
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/el/el_50k.txt and el_full.txt (Hermit Dave)
primary_url: https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/el
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section re-read today: "MIT License for code. CC-by-sa-4.0 for content."; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: own lookup table from English-Wiktionary Greek inflection tables via kaikki.org (Wiktionary text CC BY-SA 4.0 [I]); fallback Simplemma (MIT [V, 9 Dec 2026])
version_pin: el_50k.txt, 50,000 lines, sha256 7ec8f6de52c38f36a04add5d1613b116aed576e10c5e3b40d0001e8572de978c, downloaded 2026-12-09 from the master branch [V computed]
written_by: session 8 migration agent, 2026-12-09, from the interim notes/el.md §4 (author and resolver, 9 Dec 2026)
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.4 on 9 December 2026 from the interim
`notes/el.md` §4, which both AI reviewers checked (`reviews/el.md` B4, B5, B6). The plan applies
`docs/vocabulary-frequency-plan.md` (French) to Greek: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**Licence check today (2026-12-09) [V].** The FrequencyWords README was fetched again at the
licence URL; its "License" section reads "MIT License for code." and "CC-by-sa-4.0 for content."
The lists are content, so the primary licence is **CC BY-SA 4.0**, which is in the allowed set:
it allows commercial use and derivatives (the legal code, read today, has no NonCommercial or
NoDerivatives term) and requires attribution and share-alike for adapted material (legal code
§3(a), §3(b)). The interim primary therefore clears the STANDARD rule; no change of primary was
needed. The `el_50k.txt` file was downloaded again today: 50,000 lines, first forms να, το, δεν,
checksum in `version_pin` [V computed].

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018 `el`** (Hermit Dave) | Word-form frequency list | OpenSubtitles 2018 via OPUS | 50k forms in `el_50k.txt` (251,785,885 tokens counted in the list) [V computed]; `el_full.txt` | CC BY-SA 4.0 (content), MIT (code) | [V] read 2026-12-09 | **primary** (interim, lemmatised and normalised here) |
| **wordfreq** (Robyn Speer) | Multi-genre word frequencies through a library | Subtitles, Wikipedia, web, news | Greek supported | Data CC BY-SA 4.0, code Apache 2.0 | [V] read 9 Dec 2026 | companion: cross-check for the written balance, through the library on the server; never exported as a bare CSV; data no longer updated |
| **Okiri pool captions and Scribe transcripts** | Okiri's own counts | Okiri feed | grows | okiri-own | [V-doc: `docs/languages/el.md` §2.1] | companion now; **long-term primary** once ≥ 2M words exist (owner row O7) |
| **Leipzig Corpora Collection** `ell_news_*`, `ell_wikipedia_2021`, `ell_newscrawl_2017` | Written news frequencies | News, Wikipedia | `ell_news_2023_10K`: 219,713 tokens, 36,136 types [V] | **Not cleared**: no licence file in the archive; terms page behind a bot challenge [V]; Wiktionary lists Leipzig as CC BY [V-doc] | [V] archive opened, terms not read | rejected until a person reads the terms (owner row O5) |
| **SUBTLEX-GR** (Dimitropoulou et al. 2010) | Subtitle word frequencies, about 27M words | Subtitles | 27,761,198 tokens, 597,540 types [V Dimitropoulou et al. 2010, https://www.frontiersin.org/article/10.3389/fpsyg.2010.00218/abstract, read 2026-12-09] | not read | [I] | cross-check internal, if licensable |
| **Hellenic National Corpus** (ILSP) | Balanced written corpus | Mixed nearly 97 million words of written text [V HNC, https://hnc.ilsp.gr, read 2026-12-09] | free for research since June 2020 after registration, "all rights reserved" [V HNC, https://hnc.ilsp.gr, read 2026-12-09]; the linked Terms of Use not read | [I] |  rejected for now; ask ILSP |

**Why FrequencyWords is primary** *(judgement)*: it is the only Greek list whose licence was read at
the source and that is cleared for commercial use; it is spoken-like (subtitles), matching the feed;
and it is large. Weaknesses: forms not lemmas, no cleaning (names, English tokens, subtitle
artefacts), accents as typed by subtitlers.

**Interim detail (old §4.1, kept).**

- **What:** word-form frequency list for Greek from OPUS OpenSubtitles 2018;
  `content/2018/el/el_50k.txt` (50,000 forms) and `el_full.txt`.
- **Licence, read at the source today (9 December 2026):** the repository README at
  https://github.com/hermitdave/FrequencyWords (raw README fetched) says, under "License":
  **"MIT License for code. CC-by-sa-4.0 for content."** The LICENSE file in the repository root is
  the MIT licence ("Copyright (c) 2016 Hermit Dave"), which covers the code [V].
- **Correction to the map and brief:** `curriculum/el.md` §7 and `docs/languages/el.md` §2.1 call
  the repository "MIT"; for the **lists** that is wrong: the content is **CC BY-SA 4.0** [V]. The
  same reading is already in `vocabulary-frequency-plan.md` §1.1 [V-doc]. Logged in §5 for the
  resolver; the map's §7 line is left for the resolver to fix with the map's other sources.
- **Upstream text rights:** the counts come from OpenSubtitles via OPUS; OPUS asks for citation of
  Lison & Tiedemann (2016) and attribution to opensubtitles.org [V-doc:
  `vocabulary-frequency-plan.md` §1.1; wordfreq README, read today, says OpenSubtitles 2018 data
  "may be used with attribution to OpenSubtitles"] [V]. Okiri uses counts (facts), not text.
- **What it gives (computed today from `el_50k.txt`):** 251,785,885 tokens in the 50k list; the
  top 100 forms cover 51.5% of those tokens, top 1,000 75.2%, 2,000 80.8%, 3,000 84.0%, 5,000
  87.8%, 8,000 91.0%, 12,000 93.5% [V computed]. These are shares **within the 50k list**, of
  word forms, not lemmas, so they overstate lemma coverage at the low end and understate it
  higher up. Ranks quoted in §2 (να 1, δεν 3, θα 5, πρέπει 37, κύριε 104, είπα 137, εμένα 196,
  μήπως 311, εαυτό 316, ώστε 391, ρε 468, ήρθα 501, χιλιάδες 958, σιγά 1,131, the swear filler
  1,500) are from this file [V computed].
- **Why primary** *(judgement)*: it is the only Greek list whose licence I could read at the
  source today and that is cleared for commercial use (CC BY-SA allows commercial use); it is
  spoken-like (subtitles), matching the feed; and it is large. Its weaknesses: forms not lemmas,
  no cleaning (names, English tokens, subtitle artefacts), accents as typed by subtitlers.

**Companions (old §4.2, kept).**

| Source | Licence status today | Role |
|---|---|---|
| **wordfreq** (Greek supported) | Data **CC BY-SA 4.0**, code Apache 2.0, read in its README today: "includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license" [V]. The README also says it should not be converted to CSV and that the data is no longer updated [V-doc: `vocabulary-frequency-plan.md` §1.1] | **Fallback** and cross-check (multi-genre: subtitles, Wikipedia, web, news) for the written balance; use through the library on the server, never exported as a bare CSV |
| **Leipzig Corpora Collection** `ell_news_*`, `ell_wikipedia_2021`, `ell_newscrawl_2017` | **Not cleared.** Archives download (opened `ell_news_2023_10K`: 219,713 tokens, 36,136 types, built 2024-12-05) [V], but the archive has no licence file and the terms page is behind a bot challenge that I did not get around [V]. Wiktionary lists Leipzig as CC BY [V-doc: `vocabulary-frequency-plan.md` §1.1] | Written-news comparison only after its terms are read by a person in a browser |
| **SUBTLEX-GR** (Dimitropoulou et al. 2010) | Not read (distribution page did not respond on 8 Dec [V-doc: brief §2.1]) | Comparison, if licensable |
| **Okiri pool captions and Scribe transcripts** | Okiri's own counts [V-doc: brief §2.1] | **Long-term primary** once ≥ 2M words exist; replaces FrequencyWords ranks for A1–B1 |
| **Hellenic National Corpus (ILSP)** | Main page read 2026-12-09 (https://hnc.ilsp.gr): free for research, registration, all rights reserved; Terms of Use not read [V] | Ask ILSP |

## Licence obligations

Per `vocabulary-frequency-plan.md` §1.2 [V-doc]: CC BY-SA 4.0 allows commercial use. **Expected
case: B (resolver, after Reviewer B, B6).** The plan's "Delivery" recommends shipping the derived
table in the app and publishing it openly, so the el plan assumes a **bundled el rank table** and
plans its obligations now, not conditionally: the table (and only that file) is released under
CC BY-SA 4.0, credits FrequencyWords (Hermit Dave), OpenSubtitles/OPUS (Lison & Tiedemann 2016)
and Wiktionary (via kaikki.org, for the lemma column), says it was modified, appears in About →
Credits, and is published DRM-free at a public URL as well. Held only **server-side** (Supabase
`word_frequency`), nothing would have to be released; that remains the fallback if the owner
decides not to bundle. The Wiktionary-derived lemma table carries the same obligation when it
ships. Okiri's lesson content, glosses and code stay outside the share-alike boundary as long as they
live in separate files keyed by lemma.

## Build

**Tokeniser, lemmatiser and training data (old §4.3).**

- **Tokeniser:** in-house; splits at spaces and punctuation, keeps the elision apostrophe with the
  shortened word; an elision expander restores full forms for counting [V-doc: brief §E.1,
  `non-latin-foundation.md`].
- **Lemmatiser:** **own lookup table** built from English-Wiktionary Greek inflection tables via
  **kaikki.org** (the Greek dictionary page lists 81,938 distinct word forms today [V]; the page
  itself states no licence; Wiktionary text is CC BY-SA 4.0 (and GFDL) [I]). Server-side only; if
  the table ships, it ships under CC BY-SA with attribution.
- **Fallbacks:** **Simplemma** (LICENSE read today: MIT, "Copyright (c) 2021, Adrien Barbaresi"
  [V]); greek-stemmer (MIT [V-doc: brief §E.1]); LLM with a confidence flag.
- **Training data allowed:** UD Greek-GUD (README today: "License: CC BY-SA 4.0" [V]). **Not
  allowed:** UD Greek-GDT and spaCy `el_core_news_*` (CC BY-NC-SA 3.0 [V-doc: brief §E.1]).
- **Two-stem linking:** perfective stems map to the verb's lemma (one lemma, two stems,
  `two-stems-aspect`); middle-passive forms under the active lemma when meaning is predictable.

**Normalisation before counting (old §4.4).**

1. Unicode NFC; Greek question mark and ano teleia restored to standard characters [V-doc:
   brief §E.3].
2. Lower-case with Greek-aware case folding; **final sigma folded to σ** for counting.
3. Accents: keep for lemma lookup (they distinguish words); where a form arrives accentless (all
   caps, careless typing), restore the accent from the lexicon if unambiguous, otherwise drop the
   token from ranking.
4. Polytonic marks mapped to monotonic (oxia → tonos, breathings and grave removed).
5. Elided forms expanded (σ' → σε and the like) before lemmatising.
6. Latin homoglyphs inside Greek words mapped to Greek; fully Latin tokens (Greeklish, English)
   excluded from the Greek ranking and counted separately.
7. Proper names and subtitle artefacts filtered with the Wiktionary part-of-speech data and a stop
   list.

**Language-specific rules.** Greek has no separable verbs or productive spelling compounds that need
splitting [I]; the elision apostrophe (σ', θ', μ' as labels) is kept with the shortened word and
expanded before lemmatising; diacritics are normalised as above (tonos kept, polytonic folded);
final sigma folded. **Hand-pinned lists** (taught regardless of rank, A1): articles, the weak and
strong pronouns, να, θα, δεν, μην, the numbers 0–100 with their gender forms, greetings and
reactions (`short-reactions`), είμαι and έχω [I]. **Version pin:** see the gate block; the rank table
records the file checksum it was built from.

## Targets and bands

| Level | Cumulative lemmas | Band (lemma ranks) | Note |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000, function words pinned first (articles, clitics, να, θα, δεν, μην, είμαι, έχω, reactions) | The A1 vocabulary concepts draw from here |
| A2 | ~2,000 | 1,001–2,000 | Second stems of A1 verbs are added, not counted as new lemmas |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~5,000 | 3,001–5,000, reweighted toward written news (wordfreq) | Learned forms enter here |
| C1 | ~8,000+ | 5,001–8,000+ | |
| C2 | ~12,000+ | 8,001–12,000+ | Literary and rare words from reading |

Targets are planning numbers (map §3); bands are re-cut once the lemmatised list exists.

**Where the rest of each band is taught** (resolver, after Reviewer B, B5). The topic
vocabulary concepts in §2 add up to about 1,050 lemmas at A1 (plus about 150 loanwords), but only
about 540 at A2, 320 at B1 (plus morpheme sets), 560 at B2 and 640 at C1 [V-doc: Reviewer B's sum
of the "Size and band" lines]. The concepts are the taught, themed core, not the whole band. The
remaining lemmas of each band are met in the feed (tap-to-learn on captions, the frequency-ordered
word cards) and proved word by word through the vocabulary model (`VocabularyModel`: graded
recognition and recall per lemma). They count toward the level's lemma target, but they are not
tied to a concept id and do not gate level-up. *(judgement)*

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.el.bandEdges` (when the
language is wired): `[500, 1000, 2000, 3000, 5000, 8000, 12000]`, the French edges, because the el
targets are the French D5 targets (map §3) [V-doc: `TargetLanguageConfig.swift`, French config]
*(judgement)*.

## Lessons and feed

- **Concepts and bands.** The A1 vocabulary concepts (`everyday-vocab`, `numbers-time`,
  `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`,
  `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`,
  `common-adjectives`, `common-verbs`) draw from ranks 1–1,000 (each concept's size and band is in
  its `notes/el.md` entry); `script-loanwords-and-names` is chosen for decodability, not rank. A2
  concepts draw from 1,001–2,000, B1 (including `confusable-verbs`) from up to 3,000, B2 from
  3,001–5,000 reweighted toward written news, C1 and C2 from 5,001 upwards [I, planning].
- **The rest of each band** is met in the feed and proved per lemma through the vocabulary model
  (see "Where the rest of each band is taught" above; review finding B5).
- **Feed.** Ranks drive pre-teaching (the highest-ranked unknown lemmas of a clip are taught
  before it) and clip ranking (clips whose unknown lemmas fall in the learner's next band rank
  higher), as in `vocabulary-frequency-plan.md` for French [V-doc].
- **Two stems.** A verb's perfective stem is linked to its lemma and is taught at A2 as part of the
  same lemma, not a new one (`two-stems-aspect`).

## Checks

- **Coverage within the 50k list** (word forms, not lemmas): the top 100 forms cover 51.5% of the
  list's tokens, top 1,000 75.2%, 2,000 80.8%, 3,000 84.0%, 5,000 87.8%, 8,000 91.0%, 12,000 93.5%
  [V computed, 9 Dec 2026]. They overstate lemma coverage at the low end and understate it higher up.
- **Ranks quoted in the notes** (να 1, δεν 3, θα 5, πρέπει 37, κύριε 104, είπα 137, εμένα 196,
  μήπως 311, εαυτό 316, ώστε 391, ρε 468, ήρθα 501, χιλιάδες 958, σιγά 1,131, the swear filler
  1,500) were computed from `el_50k.txt` [V computed, 9 Dec 2026]; Reviewer B reproduced them.
  The `confusable-verbs` ranks were computed on 2026-12-09 from the file pinned above [V computed].
- **Cross-checks planned:** wordfreq (library) for the written balance at B2+; the pool counts once
  they exist; SUBTLEX-GR if its licence allows.
- **Known data problems:** subtitle artefacts and names; English tokens and Greeklish; accents as
  typed (all-capital lines arrive without accents); word forms, not lemmas, so verb forms split
  across many ranks until lemmatised [I].

## Sources read

- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md [V, read 2026-12-09]
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE [V, 9 Dec 2026]
- FrequencyWords Greek list: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/el/el_50k.txt [V, downloaded and checksummed 2026-12-09]
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V, read 2026-12-09]
- wordfreq README, Simplemma LICENSE, UD Greek-GUD README, kaikki.org, Leipzig: as listed in `notes/el.md` Sources [V, 9 Dec 2026]
- Okiri: `docs/vocabulary-frequency-plan.md` §1; `docs/languages/el.md` §2; `ios/Okiri/Models/TargetLanguageConfig.swift` [V-doc]
