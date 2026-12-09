```gate
language: pl
primary_source: FrequencyWords 2018 (OpenSubtitles 2018, via OPUS), content/2018/pl/pl_full.txt; interim primary, lemmatised by Okiri with Morfeusz 2
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/pl/pl_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant "CC-by-sa-4.0 for content" re-read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Morfeusz 2 with the SGJP/Polimorf inflection data (IPI PAN), two-clause BSD for the program and the inflection data [V, http://morfeusz.sgjp.pl/doc/license/ read 2026-12-09]; ambiguous forms split by NKJP 1M proportions (CC BY 4.0 [V])
version_pin: hermitdave/FrequencyWords master, content/2018/pl/pl_full.txt, sha256 8b69a097e502a32a42db6ca37a74781f66ddc4027fe5d66b6d98b6467abae3cf, 19,211,289 bytes, 1,491,400 lines, 237,307,833 tokens [V computed 2026-12-09]
```

# Polish (pl): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim notes, which both AI reviewers checked
(reviewer B re-read every licence quote at the source; `docs/curriculum/reviews/pl.md`). It applies
`docs/vocabulary-frequency-plan.md` (French) to Polish: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material", with
no non-commercial limit; §3(b) ShareAlike requires that "The Adapter's License You apply must be a
Creative Commons license with the same License Elements, this version or later, or a BY-SA
Compatible License." The FrequencyWords README was re-read the same day: under "License", "MIT
License for code." and "CC-by-sa-4.0 for content."; the `LICENSE` file is the MIT text
("Copyright (c) 2016 Hermit Dave"), which covers the code only. The file `pl_full.txt` was
downloaded again and its checksum, line count and token total recorded in `version_pin`; they
match the counts of 8 and 9 December. **The primary passes the licence rule** (CC-BY-SA-4.0 is in
the allowed set; commercial use allowed). Morfeusz 2's licence page and the NKJP resources page
("available on CC-BY 4.0") were also re-read today [V].

**Evidence tags** as in the standard: [V] read today at the URL named; [V computed] computed today
from the named file; [V-doc] another Okiri document; [I] unchecked; *(judgement)* a design choice.

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FrequencyWords 2018 `pl_full` (H. Dave) | word forms with counts | OpenSubtitles 2018 via OPUS, mostly translated films | 237,307,833 tokens, 1,491,400 types [V computed] | CC BY-SA 4.0 content, MIT code [V] | [V] | **primary (interim)**, lemmatised by Okiri |
| NKJP 1M (IPI PAN) | hand-disambiguated lemmas and tags | balanced written, spoken and web Polish | 1M words | CC BY 4.0 per two IPI PAN pages [V]; licence file inside the archive unread | [V] (pages) | **companion**: lemma calibration, written register, split of ambiguous forms |
| Okiri pool captions | Okiri's own counts | the clip pool | target ≥ 2M running words [V-doc: `docs/languages/pl.md` §2.1] | okiri-own, storage terms to clear | planned | future primary (roles swap, see reconciliation) |
| Morfeusz 2 + SGJP/Polimorf | lemmatiser and generator | inflection data | — | two-clause BSD [V] | [V] | lemmatiser |
| Leipzig Corpora Collection | form frequencies | news and web | — | CC BY per Wiktionary [V-doc: `vocabulary-frequency-plan.md` §1.1]; pages returned an anti-bot page, terms not read | [I] | rejected until read |
| Spokes, SpokesBiz (PELCRA) | spoken frequencies | conversation | about 8.5M words [I: snippet] | CC BY-NC-ND 4.0 (open release) [V-doc: map] | [V-doc] | cross-check internal only (NonCommercial, NoDerivatives) |
| SUBTLEX-PL (Mandera et al. 2015) | word and lemma frequencies | subtitles | not checked | "research purposes" [I: snippet] | [I] | cross-check internal only |
| KWJP lists (IPI PAN) | lemma and form lists | balanced corpus | not stated | no licence stated [V-doc: map] | [V-doc] | rejected until terms are known |

**Why this primary** *(judgement)*: it is the largest Polish list with a licence that allows
commercial use; subtitles are the closest open proxy for the speech the feed carries; and it is
the same list the map already used for its A1 evidence.

**As recorded by the author on 9 December 2026 (kept unchanged):**
- **Licence checked at the source today (9 December 2026)** [V]: the repository README says,
  under "License": "MIT License for code. CC-by-sa-4.0 for content." The `LICENSE` file is the
  MIT licence text ("Copyright (c) 2016 Hermit Dave"), which covers the code only. URL:
  https://github.com/hermitdave/FrequencyWords (README and LICENSE read through
  raw.githubusercontent.com).
- **The file** `content/2018/pl/pl_full.txt` was downloaded today: **1,491,400 word-form types,
  237,307,833 tokens** [V computed], matching the map's figures of 8 December. Format: one
  lower-case form and its count per line. The README names the source as the OPUS
  OpenSubtitles 2018 corpus.
- **Reconciliation with the brief and the plan** (resolver, 9 Dec 2026). This deviates from two
  Okiri documents, and says so: `docs/languages/pl.md` §2.1 ranks Okiri pool captions first and
  FrequencyWords sixth, as a word-form check, and `vocabulary-frequency-plan.md` §1.3(6) says not
  to use "raw FrequencyWords (forms only, uncleaned)" [V-doc]. (Lexique, chosen for French, is a
  lemmatised, cleaned list, so it is not a precedent for raw FrequencyWords.) The deviation is
  limited: (a) FrequencyWords is the **interim** primary only, for the lemma table built before
  the pool captions reach the brief's target of at least 2M running words; then the roles swap
  as in the brief, pool captions primary and FrequencyWords a check. (b) What is used is not the
  raw list: Morfeusz 2 lemmatisation, NKJP 1M proportions for ambiguous forms and the
  normalisation below supply the lemmas and the cleaning that the plan's objection is about.
  (c) The brief's rule stands: **subtitle ranks never decide a placement alone**; can-do-driven
  items are placed by can-do. The choice is logged as an owner decision (map "Judgement calls to verify" 15; notes "Open questions" 13).
- **Its weaknesses:** word forms, not lemmas; mostly translated English-language films [V-doc:
  `docs/languages/pl.md` §2.1 caveat], so it overstates some words and understates Polish
  realia (*wigilię* ranks about 17,000 and *imieniny* about 120,000 [V computed]); the raw
  subtitles behind it carry no formal licence (map judgement call 17).

**Companion (written register and lemma calibration): NKJP 1M**, the manually annotated
one-million-word subcorpus of the National Corpus of Polish. **Licence checked today** [V]:
IPI PAN's page says it is "available on CC-BY licence (NKJP tagset)", and the NKJP project
page says "The manually annotated 1-million word subcorpus of the NJKP, available on CC-BY
4.0." (sic). The archive `NKJP-PodkorpusMilionowy-1.2.tar.gz` is listed (170,796,368 bytes per
the server's header today) but was not opened; the licence file inside it is unread. CC BY has
no share-alike, so counts from it carry attribution only.

**Fallback if share-alike is unacceptable to the owner:** NKJP 1M alone (CC BY 4.0) for the
A1–B2 bands (a 1M-word corpus gives stable ranks only to a few thousand lemmas [I]), plus
Okiri's own pool-caption counts for B2–C2 once storage terms are cleared (`docs/languages/pl.md`
§2.1 rows 1–2). **Not cleared today:** the Leipzig Corpora Collection (CC BY per Wiktionary
[V-doc: `vocabulary-frequency-plan.md` §1.1]; its pages returned an anti-bot page today, so the
licence was not read at the source); Spokes and SpokesBiz (CC BY-NC-ND 4.0, NonCommercial
[V-doc: map]); SUBTLEX-PL (research only [V-doc: map]); KWJP (no licence stated [V-doc: map]).

---

## Licence obligations

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2, which this follows; CC BY-SA
4.0 §3(b) read today [V]: "if You Share Adapted Material You produce … The Adapter's License You
apply must be a Creative Commons license with the same License Elements, this version or later,
or a BY-SA Compatible License."):
- **Server-side ranking only** (Supabase `word_frequency`, clients get "teach next" and per-clip
  band shares): nothing is shared, so share-alike does not trigger; attribution as good practice.
  This is safe for copyright, but `vocabulary-frequency-plan.md` §1.2 rates the database-right
  side only Medium: if clients come to receive per-lemma ranks for large parts of the list
  through per-clip payloads, insubstantial portions can add up to a substantial one (CC BY-SA 4.0
  §4(b)). Then treat it as the bundled case below, or keep payloads to band shares only
  [V-doc: `vocabulary-frequency-plan.md` §1.2, row A].
- **A lemma-rank table bundled in the app:** that file, and only that file, is released under CC
  BY-SA 4.0, credited to FrequencyWords (Hermit Dave) and OpenSubtitles 2018 via OPUS, marked as
  modified (lemmatised, normalised, re-ranked), and published DRM-free at a public URL. NKJP 1M
  proportions used inside it add a CC BY credit to IPI PAN. Morfeusz 2 is credited under its BSD
  notice wherever its data or program ships (BSD needs the copyright notice kept).
- **Not released:** lesson content, glosses (kept in a separate file keyed by lemma), code,
  backend, clip pool and user data.

Credits entry (app and site): "Word frequencies: FrequencyWords by Hermit Dave (CC BY-SA 4.0), from
OpenSubtitles 2018 via OPUS; modified (lemmatised, normalised, re-ranked) by Okiri. Lemma
proportions: NKJP 1M, IPI PAN (CC BY 4.0). Morphology: Morfeusz 2 and SGJP data, IPI PAN (BSD)."
*(judgement; wording to confirm with the owner)*. Glosses stay in a separate file keyed by lemma,
so they are not Adapted Material of the list [V-doc: `vocabulary-frequency-plan.md` §1.2].

---

## Build

**Lemmatiser:** **Morfeusz 2 with the SGJP/Polimorf inflection data**, IPI PAN. **Licence
checked today** [V]: the licence page states that "Program i zawarte w nim dane fleksyjne
zostają niniejszym nieodpłatnie udostępnione na tzw. dwuklauzulowej licencji BSD" (the program
and its inflection data are released free of charge under the two-clause BSD licence), and its
FAQ answers "Czy istnieje osobna licencja komercyjna na Morfeusza SGJP? Nie." (Is there a
separate commercial licence for Morfeusz SGJP? No.) The same page notes that only the analysis
data (the list of inflected forms), not the whole SGJP dictionary, is BSD. URL:
http://morfeusz.sgjp.pl/doc/license/. **Disambiguation:** forms in a frequency list have no
context, so a tagger cannot be run on them. Method *(judgement)*:
1. Analyse each form with Morfeusz 2. Forms with one lemma add their count to that lemma.
2. Forms with several lemmas (for example *mam*, *są*, *tym*, *mi*) split their count in the
   proportions the same form shows in NKJP 1M (CC BY), where it is hand-disambiguated.
3. Forms absent from NKJP 1M split equally and are flagged; flagged forms in the top 12,000
   lemmas get an LLM check with a confidence flag.
4. Unknown forms (names, English, typos, forms without diacritics) go to the normalisation
   step below; what survives unanalysed is dropped from ranking and logged.
Nothing GPL or NC is used (spaCy `pl_core_news_*` is GPL-3.0 [V-doc: `docs/languages/pl.md`
§2.3]).

**Normalisation** [I unless marked; *(judgement)* for the choices]:
- Unicode NFC; lower case (the file is already lower case [V computed: first lines]).
- Drop tokens with digits or non-letters, single letters other than the prepositions *w*, *z*,
  *o*, *i*, *a*, *u*, and subtitle artefacts.
- **Missing diacritics:** subtitle files sometimes lack them. A diacritic-less form that is not
  itself a Polish form and has exactly one restoration is merged into the restored form; if
  ambiguous (*zona* / *żona*), it is dropped, not guessed.
- **English tokens** (*okej*, *sorry*) are kept when Morfeusz or the Polish loan list accepts
  them, else dropped.
- **Proper names** dropped by the Morfeusz name tags, except place and holiday names that
  vocabulary concepts teach.
- **2026 spelling changes** do not affect lower-case counts except *nie* + participle written
  together; both spellings count to the same lemma.
- **Lemma linking:** aspect pairs (*robić*/*zrobić*), transparent diminutives (*kawka*/*kawa*)
  and feminine job titles stay separate lemmas in the ranking but are linked, so the learner's
  known-lemma count can treat a transparent pair as one item (map, "Vocabulary targets"; the
  counting rule is an open owner decision, map judgement call 8).

**Hand-pinned lists** *(judgement)*: numbers 0–1,000 and the ordinals, personal pronouns in all
cases, *pan*, *pani*, *państwo*, the function words (prepositions, conjunctions, *nie*, *się*,
*czy*), the greetings of `greetings-politeness` and the spoken forms of `everyday-spoken-forms` are
placed in band 1 whatever their computed rank, because the A1 can-dos need them.

**Polish tokenisation points** [I]: compounds are written as one word and need no joining; the
moved person endings (*-ś*, *-śmy*), the conditional *-by* and the particle *-że* attach to their
host and are segmented by Morfeusz's own analysis, and a form whose segmentation is ambiguous
(*gdzieś* as an adverb or as *gdzie* plus *-ś*) follows the NKJP split in step 2; diacritic
normalisation as above; apostrophes occur only in foreign names.

**Version pin:** see the gate block (file, checksum, counts, read 9 December 2026).

---

## Targets and bands

Cumulative lemma targets: the default 1k / 2k / 3k / 5k / 8k / 12k (curriculum-map D5), kept for
Polish *(judgement; measure before changing)*; the map's "Vocabulary targets per level" gives the
counting questions for aspect pairs, diminutives and feminine forms.

**Rank bands per level** (cumulative lemma targets from the map; lemma ranks after the steps
above) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms (not lemmas) [V computed, `pl_full`] |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | top 1,000 forms cover 64.1% of tokens |
| A2 | 1,001–2,000 | ~2,000 | 2,000 forms: 70.4% |
| B1 | 2,001–3,000 | ~3,000 | 3,000 forms: 73.9% |
| B2 | 3,001–5,000 | ~5,000 | 5,000 forms: 78.1% |
| C1 | 5,001–8,000+ | ~8,000+ | 8,000 forms: 81.9% |
| C2 | 8,001–12,000+ | ~12,000+ | 12,000 forms: 84.9% |

Form coverage is shown only as a floor: one Polish lemma has many forms, so lemma coverage at
the same count is much higher.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.pl.bandEdges`:
`[500, 1000, 2000, 3000, 5000, 8000, 12000]`, the same as French [V-doc:
`ios/Okiri/Models/TargetLanguageConfig.swift`, the French config], because the targets are the
same. No Polish config exists yet (runtime gate R1, R2).

---

## Lessons and feed

**How the bands relate to the vocabulary concepts** *(judgement)*: the themed vocabulary
concepts name only part of each band (A1 scopes about 950 lemmas, A2 about 450 more, B1 about
420, B2 about 660, C1 about 730; reviewer B's count). The rest of each band is taught through
the frequency stream: tap-to-learn in the feed and per-lemma SRS, in rank order within the
learner's band. That stream counts toward the receptive lemma target (the known-lemma estimate
shown to the learner), **not** toward level-up, which counts concepts only; a vocabulary concept
is mastered on its own named scope. The lemma curve is computed after the Morfeusz step, not
estimated here. Can-do-driven items (holidays, admin, regional words) are placed by can-do, not
by rank, and are tagged so they do not distort the coverage audit.

**Which bands each vocabulary concept draws from** *(judgement)*: A1 vocabulary concepts
(`everyday-vocab`, `common-verbs`, `common-adjectives` and the themed A1 fields) from ranks
1–1,000; A2 fields from 1–2,000; B1 from 1–3,000; B2 from 1–5,000; C1 from 1–8,000;
`rare-and-literary-lexicon` beyond 12,000. Culture-bound items (`holidays-and-customs-vocab`,
`everyday-admin-vocab`) are placed by can-do whatever their rank (*wigilię* ranks about 17,000 and
*imieniny* about 120,000 in the subtitle list [V computed]).

**Feed** *(judgement)*: clips are ranked by the share of their lemmas inside the learner's band;
words above the band that a clip needs are pre-taught on its card; per-clip payloads carry band
shares, not per-lemma ranks (see Licence obligations).

---

## Checks

- **Coverage** [V computed, `pl_full`, 8–9 December 2026]: the top 1,000 forms cover 64.1% of
  tokens; 2,000: 70.4%; 3,000: 73.9%; 5,000: 78.1%; 8,000: 81.9%; 12,000: 84.9% (forms, not
  lemmas; lemma coverage at the same count is higher).
- **Ranks used in the map** [V computed]: *proszę* 53, *pan* 45, *pani* 73, *panie* 118, *chcę*
  71, *żeby* 77, *dobra* 89, *dzięki* 113, *czemu* 147, *mamo* 283, *tato* 301, *chciałbym* 351,
  *spoko* 1,267; *powinieneś* 412, *powinienem* 464, *powinien* 563, *powinnam* 648 (recounted by
  the resolver); *zanim* 249, *dopóki* 484.
- **Cross-checks** (internal only): NKJP 1M lemma ranks for the top 3,000 once the archive's
  licence file is read; Spokes and SUBTLEX-PL are NonCommercial or research-only and may be used
  only as internal sanity checks, never shipped [V-doc: map].
- **Known data problems:** translated-film bias (Polish realia under-ranked); missing diacritics
  in some subtitle files; names and English tokens; the raw subtitles behind OpenSubtitles carry
  no formal licence (owner item, map judgement call 17) [V-doc: `vocabulary-frequency-plan.md`
  §1.1].
- **Owner decisions open** (map "Judgement calls to verify" 15, 17, 19): the interim primary
  against the brief's pool-captions-first order; share-alike (server-side ranks or a bundled CC
  BY-SA rank file); OpenSubtitles provenance; the NKJP archive licence file, Leipzig and any
  tagger model before use.
