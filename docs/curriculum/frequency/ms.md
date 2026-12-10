# Malay (ms): frequency vocabulary plan

```gate
language: ms
primary_source: FrequencyWords 2018 (Hermit Dave; OpenSubtitles 2018 via OPUS), content/2018/ms/ms_full.txt (with ms_50k.txt); interim primary until Okiri pool captions reach 2M running words
primary_url: https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/ms
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section re-read with curl today: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file is MIT for the code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Malaya stemmer (MIT, https://github.com/huseinzol05/malaya, LICENSE read 2026-12-09 by the author [V]) plus Okiri clitic splitting and root-plus-affix rules; MALINDO Morph for evaluation only until its licence is confirmed
version_pin: ms_full.txt from the master branch, 106,821 lines, 11,054,078 tokens, sha256 35e1840ab6d69bc7e1674261cf4250d6e30bed720b77a4fe9b957b4fa27554d0 (downloaded 2026-12-09 [V computed])
written_by: session 8 migration agent, 2026-12-09, from notes/ms.md §4 (author and resolver, 9 Dec 2026)
```

**Status:** the frequency plan for Malay under `docs/languages/STANDARD.md` §2.4, moved in the
STANDARD migration (9 December 2026, session 8) from the old `docs/curriculum/notes/ms.md` §4,
which both AI reviewers saw (reviewer B re-checked the licence at the source and reproduced
every figure; `docs/curriculum/reviews/ms.md`). In the migration the licence was **re-read
today** at `licence_url` with curl, the list was downloaded again and every figure below was
recomputed and matched [V computed, 2026-12-09]. AI only.

**Primary licence rule (STANDARD §2.4).** The interim primary, FrequencyWords, is CC BY-SA 4.0
for content: commercial use allowed, not NoDerivatives, in the allowed set. It clears the rule,
so no change of primary was needed. Its upstream (OpenSubtitles) has no formal licence, only an
attribution request; that question stays open ("Licence obligations").

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FrequencyWords 2018, `ms_full.txt` / `ms_50k.txt` | Word forms with counts | OPUS OpenSubtitles 2018, Malay subtitles | 106,821 types, 11,054,078 tokens [V computed] | CC BY-SA 4.0 (content), MIT (code) | [V] README and LICENSE re-read 2026-12-09 | **primary (interim)** |
| Okiri pool captions | Okiri's own counts of what the feed says | Malaysian clips in the pool | not yet ≥2M words [V-doc: brief §2.1] | okiri-own (counts); storing transcripts needs the terms review the brief names | [V-doc] | **companion**; becomes primary at ≥2M running words |
| wordfreq (`ms`) | Frequencies from 3 sources (Wikipedia, subtitles, Twitter) | mixed | not measured | CC BY-SA 4.0 (data) | [V] README read 2026-12-09 by the author | cross-check internal (server-side rank agreement); never shipped |
| Leipzig Corpora Collection (Malay news, web) | Written profile for B2+ and collocations | news, web | not measured | CC BY 4.0 claimed second-hand | [V Leipzig download page, wortschatz.uni-leipzig.de/en/download, read 2026-12-09]: served an Anubis bot-check page with no licence text; the 404s on direct download URLs were the author's [I] | rejected for now (not cleared) |
| BabelSpeech 50 h colloquial set | Spoken seed | colloquial speech | 50 h | Apache-2.0 per brief | [V-doc], not re-checked | companion if provenance checks out |
| `malaysia-ai` podcast and dialect sets | Spoken text | podcasts, dialects | not measured | CC BY-NC 4.0 | [V-doc: brief §2.1] | rejected (NonCommercial) |
| mesolitica pseudo-label sets | Spoken text | YouTube pseudo-labels | not measured | no licence stated | [V-doc: brief §2.1] | rejected (unknown licence) |

**Primary source in detail** (moved from the old notes §4.1; figures re-checked 2026-12-09):

- **What:** Hermit Dave's FrequencyWords, file `content/2018/ms/ms_full.txt` (and `ms_50k.txt`),
  word forms with counts from OPUS OpenSubtitles 2018 Malay subtitles.
  URL: https://github.com/hermitdave/FrequencyWords (files fetched from
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ms/).
- **Licence, checked at the source on 9 December 2026 [V]:** the README's licence section reads
  "MIT License for code. CC-by-sa-4.0 for content." The repository's `LICENSE` file is the MIT
  licence ("Copyright (c) 2016 Hermit Dave"), which covers the code. The frequency lists are
  content, so they are **CC BY-SA 4.0**. Commercial use is allowed; share-alike applies only to
  shared Adapted Material ("Licence obligations").
- **Upstream attribution [V]:** the OPUS OpenSubtitles page
  (https://opus.nlpl.eu/legacy/OpenSubtitles.php, read 9 December 2026) asks: "If you use the
  OpenSubtitle corpus: Please, add a link to http://www.opensubtitles.org/ to your website and
  to your reports and publications produced with the data!", and asks users to cite Lison and
  Tiedemann (2016). Okiri's credits must carry both.
- **Size and coverage [V computed, today, from `ms_full.txt`]:** 106,821 word types, 11,054,078
  tokens. Form coverage of running text: top 1,000 forms 78.4%, 2,000 84.7%, 3,000 87.9%, 5,000
  91.5%, 8,000 94.1%, 12,000 95.9%, 20,000 97.7%.
- **Variety check [V computed]:** Malaysian forms dominate: *kerana* rank 88 vs Indonesian
  *karena* 584; *bahawa* 154 vs *bahwa* 714; *boleh* 19 vs *bisa* 231; *kereta* 185 vs *mobil*
  2,101; *pejabat* 595 vs *kantor* 4,468; *nggak* 4,856. Leakage is real but small.
- **Register check [V computed, resolver re-run 9 Dec 2026 on `ms_full.txt`]:** subtitles are
  written translations, so some spoken forms are under-counted: *kat* 517 vs *di* 8 and *je* 908
  vs *sahaja* 295 (and *saja* 58) suggest a written bias; but *tak* 9 vs *tidak* 12, *dah* 42 vs
  *sudah* 45 and *nak* 35 vs *hendak* 1,051 do not (*mahu*, 63, is a separate neutral verb, not
  *nak*'s written pair). The spoken plurals are low (*korang* 1,129, *diorang* 3,662,
  *kitorang* 8,183), as are *beliau* 276 and *baginda* 5,184; *aku* (3), *kau* (6), *awak* (5)
  are over-ranked by film dialogue. Ranks for pronouns, particles and spoken forms are therefore
  **pinned by hand** ("Targets and bands") rather than taken from the list *(judgement)*.
- **Status:** the **interim** primary ranking source. The readiness brief (`docs/languages/ms.md`
  §2.1) makes pool captions primary once they reach ≥2M running words and lists OpenSubtitles as
  a down-weighted volume source; FrequencyWords holds the primary slot only until then (map §3 "Interim"). The brief itself is outside this session's files and still needs the same note
  (map §6, item 14).
- **Why this source** *(judgement)*: it is the only lemma-scale Malay list whose licence was
  confirmed at the source today (wordfreq's CC BY-SA was confirmed too, but it is frozen and
  used only as a cross-check); it is spoken-like (dialogue), large enough (11M tokens) for 12,000 ranks, and
  its licence is the same as the one already analysed for French
  (`vocabulary-frequency-plan.md` §1.2).

**Fallback and companions in detail** (old notes §4.2):

- **wordfreq** (https://github.com/rspeer/wordfreq, README read 9 December 2026 [V]): Malay `ms`
  is listed with 3 sources (Wikipedia, subtitles, Twitter); data under CC BY-SA 4.0 ("it
  includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike
  4.0 license"); the README says "the data is unlikely to be updated again" and asks that it not
  be converted to CSV because attribution gets stripped. Use: **server-side cross-check only**
  (rank agreement with FrequencyWords), never shipped.
- **Leipzig Corpora Collection** (Malay news and web): would give the written profile for B2+
  reading and `verb-noun-collocations`. **Not cleared:** the site served a bot check today and
  direct download URLs tried returned 404; the CC BY 4.0 claim is second-hand (Wiktionary,
  per `vocabulary-frequency-plan.md` §1.1). What clears it: the licence statement read on the
  Leipzig download or terms page, or in the README inside a downloaded Malay corpus archive.
- **Okiri pool captions** (brief §2.1 source 1): Okiri's own counts, server-side, re-rank the
  list towards what the feed actually says. Counting is Okiri's measurement; storing
  transcripts needs the terms review the brief names.
- **BabelSpeech 50 h colloquial set** (tagged Apache-2.0 per brief, [V-doc], not re-checked
  today): spoken seed if provenance checks out.
- Not usable for the product list: `malaysia-ai` podcast and dialect sets (CC BY-NC 4.0),
  mesolitica pseudo-label sets (no licence stated) [V-doc: brief §2.1].

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (CC BY-SA 4.0 analysis, verified there for
Lexique; the same licence applies here):
- **Server-only use** (Supabase `word_frequency`, ranks used to order teaching): nothing is
  shared, so share-alike is not triggered; attribution kept as good practice. Confidence, as in
  `vocabulary-frequency-plan.md` §1.2: **high** for copyright, **medium** for the EU *sui
  generis* database right if clients eventually receive ranks for thousands of lemmas through
  per-clip payloads ("insubstantial portions add up"). Keep per-clip payloads to band labels,
  not ranks, until the lawyer question below is answered.
- **A rank table bundled in the app** (lemma, rank, band, form-to-lemma map): that file, and only
  that file, is released under CC BY-SA 4.0, crediting Hermit Dave's FrequencyWords and
  OpenSubtitles/OPUS (link to opensubtitles.org; cite Lison and Tiedemann 2016), saying it was
  modified (lemmatised, merged, filtered, re-ranked with Okiri's counts), and published DRM-free
  at a public URL. If Okiri's pool counts are merged into that table, the merged table is
  Adapted Material and goes out under the same licence.
- **Not affected:** lessons, glosses, examples, code, backend, user data. Keep glosses in a
  separate file keyed by lemma, never as extra columns in the CC BY-SA table.
- **Malaya and Sastrawi (MIT):** code licences; include their notices if bundled; no share-alike.
- **Lawyer questions** are the same as `vocabulary-frequency-plan.md` §1.5, plus: does the
  upstream OpenSubtitles material (no formal licence, attribution request only) limit what the
  derived CC BY-SA list can grant?

**Re-read today (2026-12-09) [V]:** the FrequencyWords README "License" section ("MIT License for
code. CC-by-sa-4.0 for content."), the repository `LICENSE` (MIT, "Copyright (c) 2016 Hermit
Dave", for the code), and the CC BY-SA 4.0 legal code (Section 2 grants the right to "reproduce
and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted
Material"; Section 4 covers sui generis database rights). The OPUS attribution request was read
by the author on 9 December 2026 [V] and not re-read in the migration.

**Credits entry** (when ranks or a rank file ship): "Malay word frequencies: FrequencyWords by
Hermit Dave (CC BY-SA 4.0), from OpenSubtitles 2018 via OPUS (www.opensubtitles.org; Lison and
Tiedemann 2016); modified by Okiri (lemmatised, merged, filtered, re-ranked)."

---

## Build

**Lemmatiser and segmenter** (old notes §4.3):

- **Tokeniser:** whitespace and punctuation; hyphen kept for doubles; apostrophe kept in titles
  (*Dato'*) and Arabic loans.
- **Clitic splitter:** *-nya*, *-lah*, *-kah*, *-tah*, *-ku*, *-mu*, *ku-*, *kau-*; *pun* only
  when written apart (the joined conjunctions stay whole).
- **Stemmer:** Malaya (https://github.com/huseinzol05/malaya), **MIT** — LICENSE file read
  9 December 2026 [V] ("MIT License, Copyright (c) 2018 huseinzol05").
- **Morphological lexicon:** MALINDO Morph, once its licence is confirmed. The SEACrowd mirror on
  Hugging Face is tagged `cc-by-4.0` (API read 9 December 2026 [V, secondary]); the original
  repository could not be opened today, and another list gives CC BY-NC-SA 4.0 (map §7). Until
  the original states its licence, MALINDO Morph is used for evaluation only.
- **Indonesian fallback:** Sastrawi (https://github.com/sastrawi/sastrawi), **MIT** — LICENSE read
  9 December 2026 [V]; used only to cross-check stems, never as the lexicon (Indonesian rules).

**Normalisation** (old notes §4.4):

1. Unicode NFC, lower-case (the source is already lower-cased), strip punctuation except the
   hyphen and apostrophe.
2. Split clitics (lemmatiser above); count *-nya* and *-lah* separately as particle lemmas.
3. Doubles: a plural or intensive double counts with its base; a lexical double (exists only
   doubled, or changes meaning) is its own lemma (map §3).
4. Root plus affix: a derived word predictable from its root and a taught affix counts as known
   when both are known; derived words with their own meaning are their own lemma (map §3).
5. Spoken and written pairs (*tak/tidak*, *nak/hendak*, *dah/sudah*, *kat/di*, *je/sahaja*) are
   one lemma with two forms, counts summed.
6. Chat spellings (*x*, *nk*, *dh*, *sy*, *2*) mapped to standard forms (rare in subtitles).
7. English tokens tagged by an English lexicon minus established Malay-spelled loans, and
   removed from the Malay ranking; established loans in Malay spelling stay.
8. Indonesian-only forms (*karena*, *bahwa*, *nggak*, *mobil*, *kantor*, ...) flagged with an
   Indonesian lexicon diff and kept out of the Malay ranking; shown to learners only through
   `malaysia-indonesia-differences`.
9. Proper names (subtitle character names) removed with a names list, since the source is
   lower-cased.
10. No tone or diacritic normalisation is needed (Malay has none); *é*/schwa is stored per
    lemma from a dictionary pass, not from the list.

**Hand-pinned lists** (regardless of rank; see "Targets and bands"): numbers and classifiers;
pronouns and address titles, including the spoken plurals *korang*, *kitorang*, *diorang*
(recognition) and *beliau*; spoken forms and particles (*lah*, *kan*, *pun*, *je*, *kot*, *ke*,
*tak payah*); greetings and religious formulas; days and months; festival words; measure words;
kin titles; royal language including *baginda*; the lend form *meminjamkan* with
`confusable-verb-pairs` (rank 11,575 [V computed]).

**Version pin:** `ms_full.txt` as downloaded on 2026-12-09, 106,821 lines, sha256
`35e1840ab6d69bc7e1674261cf4250d6e30bed720b77a4fe9b957b4fa27554d0` [V computed]. The build
records this checksum; a changed file is a new version and re-runs the checks below.

---

## Targets and bands

| Level | Cumulative lemmas | Rank band (after normalisation) | Hand-pinned regardless of rank |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | numbers and classifiers, pronouns and address titles (incl. spoken plurals *korang*, *kitorang*, *diorang*, recognition), spoken forms and particles (*lah*, *kan*, *pun*, *je*, *kot*, *ke*, *tak payah*), greetings and religious formulas, days and months |
| A2 | ~2,000 | 1,001–2,000 | festival words (`festivals-and-religion-vocab`), measure words, transport and money words, *beliau* (recognition) |
| B1 | ~3,000 | 2,001–3,000 | kin titles (`birth-order-kin-titles`), admin words |
| B2 | ~5,000 | 3,001–5,000 | news and institution words, checked against a written profile once one is cleared |
| C1 | ~8,000+ | 5,001–8,000 | royal language (incl. *baginda*), legal formulas, *peribahasa* |
| C2 | ~12,000+ | 8,001–12,000+ | literary and classical items |

These are planning numbers, not research findings (map §3). Form coverage above (78.4% at 1,000
forms) is for word forms; lemma coverage after merging will be higher for the same count.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ms.bandEdges`
*(judgement)*: 1,000 / 2,000 / 3,000 / 5,000 / 8,000 / 12,000 (the defaults, curriculum-map D5),
applied to the lemma ranks after normalisation. No `ms` config exists on device or server yet
(acceptance suite R1–R2 fail), so these are the values to use when it is wired.

---

## Lessons and feed

- **Vocabulary concepts and bands** (map §2, notes entries) *(judgement)*: A1 topic sets
  (`everyday-vocab`, `numbers-time`, `family-vocab` … `common-verbs`) draw from ranks 1–1,000
  plus the A1 pins; `everyday-vocab` takes about 400 lemmas of them. A2 sets
  (`shopping-money-vocab` … `festivals-and-religion-vocab`) draw from
  1,001–2,000 plus A2 pins (`confusable-verb-pairs` is the exception: its verbs rank 23–320
  except *pinjam* 2,381 and the pinned lend form, so it reuses A1-band verbs and is keyed by pair,
  not by band; reviewer C, 2026-12-09); B1 sets (`work-and-study-vocab`, `technology-internet-vocab`,
  `housing-vocab`, `everyday-admin-vocab`, `birth-order-kin-titles`) from 2,001–3,000; B2 sets
  (`news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`,
  `science-environment-vocab`, `arts-culture-vocab`) from 3,001–5,000, checked against a written
  profile once one is cleared; C1–C2 (`academic-lexicon`, `synonym-precision`,
  `rare-and-literary-lexicon`) from 5,001–12,000+. `false-friends`, `root-word-families`,
  `word-building` and `loanword-layers` are keyed by native language or by root, not by band.
- **Root plus affix:** a derived word predictable from its root and a taught affix counts as
  known once both are known (map §3), so affix concepts (`men-prefix`, `ber-prefix`,
  `pe-and-an-nouns` …) unlock derived ranks without new vocabulary items.
- **Feed:** pre-teaching picks the highest-ranked unknown lemmas in a clip; clip ranking prefers
  clips whose unknown lemmas fall in the learner's next band. Per-clip payloads carry band
  labels, not ranks, until the database-right question is answered ("Licence obligations").
- **Spoken forms:** ranks for spoken forms and particles are hand-pinned because subtitles
  under-count some of them ("Checks"); the A1 spoken-first policy runs on these pins until pool
  captions reach ≥2M words (map §6, item 1).

---

## Checks

- **Recomputed 2026-12-09 [V computed]** from the downloaded `ms_full.txt`: 106,821 types,
  11,054,078 tokens; form coverage of running text: top 1,000 forms 78.4%, 2,000 84.7%, 3,000
  87.9%, 5,000 91.5%, 8,000 94.1%, 12,000 95.9%, 20,000 97.7% (same as the author's and reviewer
  B's figures).
- **Spoken–written ranks** [V computed, 2026-12-09]: *tak* 9 / *tidak* 12; *nak* 35 / *hendak*
  1,051; *je* 908 / *sahaja* 295; *kat* 517 / *di* 8. The variety, register and pronoun checks in
  "Sources" (from the old notes §4.1) were computed by the author and resolver on 9 December
  2026; reviewer C (post-migration check) re-downloaded the file (same sha256) and re-ran all of
  them and the `confusable-verb-pairs` ranks on 2026-12-09, and every figure matched
  [V computed].
- **Cross-check:** wordfreq `ms` rank agreement, server-side; not yet run.
- **Known data problems:** subtitles are written translations, so *kat*, *je* and the spoken
  plurals are under-counted; film dialogue over-ranks *aku*, *kau*, *awak*; Indonesian leakage is
  small but real (*karena*, *bahwa*, *nggak*); the source is lower-cased, so character names must
  be removed with a names list; English tokens must be tagged out.
- **Open licence checks:** MALINDO Morph (CC BY 4.0 on the mirror vs CC BY-NC-SA 4.0 elsewhere);
  Leipzig (not cleared); OpenSubtitles upstream rights; the database right for per-clip rank
  payloads (`vocabulary-frequency-plan.md` §1.5).
