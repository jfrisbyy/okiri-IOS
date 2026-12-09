```gate
language: zh
primary_source: wordfreq 3.1.1 Chinese list (Robyn Speer; blend of Wikipedia, OPUS OpenSubtitles 2018 and SUBTLEX, news, books, web, Twitter and the jieba wordlist; jieba-segmented), large_zh.msgpack.gz, blended with FrequencyWords 2018 zh_cn (OpenSubtitles 2018, CC BY-SA 4.0 content) as the spoken companion; interim primary, server-side only, until the Okiri caption pool reaches 3M characters
primary_url: https://github.com/rspeer/wordfreq
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl at the migration; the source's grant, README section "License": data files "may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license", re-read the same day at https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md; the companion's "CC-by-sa-4.0 for content" re-read at https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: n/a for lemmas (Chinese has no inflection; the unit is the segmented word); segmenters jieba 0.42.1 (MIT) for counting and spacy-pkuseg (MIT) for display [V, licences read 9 Dec 2026]
version_pin: wordfreq 3.1.1 (PyPI wheel sha256 4b1c6ecffc6198be3396d5cf871c4423ca71c907c231348d352dd54d62b97473), wordfreq/data/large_zh.msgpack.gz sha256 e079d7aaff1cfb92874850cb3ffbc7b611af939d9d671c1cbda932d968467cdd, 1,773,909 bytes; FrequencyWords content/2018/zh_cn/zh_cn_50k.txt sha256 25599e00347b893e55c3058a748819b3fe19403291cd12f7c03af128e7f3fe45, 50,000 lines, 565,895 bytes [V computed 2026-12-09]
```

# Chinese, Mandarin (zh): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim `docs/curriculum/notes/zh.md`, which both AI
reviewers read (reviewer A on normalisation, A7; reviewer B re-checked every licence at the
source and the measurements, B6–B8, B13; `docs/curriculum/reviews/zh.md`). It applies
`docs/vocabulary-frequency-plan.md` (French) to Chinese: the most-used words surface first, in
lessons and in the feed (owner decision D4). AI only; documents only. **New at the migration and
seen by neither reviewer:** the gate block (version pin and checksums), the band edges, the
per-concept band mapping in Lessons and feed and the source table's standard columns (map
judgement call 23); a third AI pass (reviewer C, 9 Dec 2026) re-read the licence texts,
re-computed the pins and reworded the band-edge rationale (`reviews/zh.md`, Post-migration check).

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material"; it
has no NonCommercial or NoDerivatives term (no "NonCommercial" string in the legal code); its
"No downstream restrictions" clause and attribution conditions apply. The wordfreq README's
"License" section was read again the same day: wordfreq "is freely redistributable under the
Apache license (see `LICENSE.txt`), and it includes data files that may be redistributed under a
Creative Commons Attribution-ShareAlike 4.0 license"; its top still says "the data is unlikely to
be updated again". The FrequencyWords README still says "MIT License for code. CC-by-sa-4.0 for
content." **The interim primary passes the licence rule** (CC-BY-SA-4.0 is in the allowed set,
commercial use allowed), so no other primary had to be chosen. The residual questions (the
jieba wordlist's provenance, the scope of the SUBTLEX permission outside wordfreq, the
unlicensed OpenSubtitles upstream of the companion) are counsel questions (map judgement call
21), and the reason nothing derived from wordfreq is bundled.

**Long-term primary.** The Okiri caption pool (counts only, Okiri's own facts) once it holds 3M
characters of native-made captions, as the readiness brief says (`docs/languages/zh.md` §2.1
[V-doc]); the interim source is an owner decision (map judgement call 17).

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| wordfreq 3.1.1 `zh` (large) | Segmented word frequencies, multi-genre | Wikipedia, subtitles (OPUS OpenSubtitles 2018, SUBTLEX), news, books, web, Twitter, jieba wordlist | 334,609 forms [V computed, author] | data CC BY-SA 4.0, code Apache-2.0 | [V] | **primary** (words, blended), server-side only |
| FrequencyWords 2018 `zh_cn` | Segmented word counts from subtitles | OpenSubtitles 2018 | 50,000 words; counts sum to 81,775,831 tokens [V computed] | content CC BY-SA 4.0, code MIT | [V] | **companion** (spoken weight in the word blend); **primary for character ranks**; fallback for words |
| Okiri caption pool + ASR transcripts | Native-made spoken frequencies | Okiri's own clips | grows; target 3M characters | Okiri's own counts | [V-doc] | long-term primary |
| WenetSpeech (OpenSLR SLR121) | Spoken transcripts | YouTube and podcasts, 10,000+ h | 10,000+ h | CC BY 4.0 (page); the download form's terms not read | [V] page; form [I] | companion for the pool era, after the form is read |
| HSK 3.0 lists (`hsk30` dataset) | Level check, pinned lists | GF 0025-2021 | 11,092 words [V hsk30 README, https://github.com/ivankra/hsk30, read 2026-12-09; the standard's table agrees, GF 0025-2021 pp. 1-2]; 573 grammar rows (corrected from 624, which was a physical line count; the standard says 572) | dataset MIT; the standard itself [I] | [V] | cross-check internal (levels) |
| CC-CEDICT | Segmenter dictionary, glosses | community dictionary | not counted | CC BY-SA 4.0 | [V] | companion (separate share-alike dictionary file) |
| UD_Chinese-GSDSimp | Gold segmentation | treebank | not counted | CC BY-SA 4.0 | [V] | cross-check internal (segmentation tests) |
| SUBTLEX-CH (stand-alone) | Character and word frequencies | film subtitles | 46,841,097 character tokens [M, map] | no commercial licence stated | [V-doc] | cross-check internal only; never shipped or primary |
| Leipzig Corpora Collection (Chinese) | Written word list | news and web | unknown | **not verified** (anti-bot page) | [V: failure] | rejected until a person reads the terms |

**Why this choice** *(judgement)*: wordfreq is the only checked segmented Chinese word list with
a stated overall data licence that allows commercial use, and it is multi-genre; its written
skew is corrected by blending with FrequencyWords under the same licence. The details, as
reviewed, follow.

### Primary source: wordfreq `zh` (data CC BY-SA 4.0, code Apache-2.0)

- **What it is:** Robyn Speer's wordfreq, version 3.1.1 installed today. Its Chinese list blends
  seven sources: Wikipedia, subtitles, news, books, web, Twitter and a "Miscellaneous" list
  [V: README source table row "Chinese zh [3] 7 Yes │ Yes Yes Yes Yes Yes Yes - Jieba", read
  today]. The subtitles domain is "OPUS OpenSubtitles 2018 and SUBTLEX" [V]. Chinese is
  tokenised with jieba [V: README].
- **Licence, quoted at the source today (9 Dec 2026,
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, section "License"):**
  "`wordfreq` is freely redistributable under the Apache license (see `LICENSE.txt`), and it
  includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike
  4.0 license (<https://creativecommons.org/licenses/by-sa/4.0/>)." LICENSE.txt is the Apache
  License 2.0, "Copyright 2022 Robyn Speer" [V].
- **SUBTLEX-CH inside wordfreq, quoted today:** "I (Robyn Speer) have obtained permission by
  e-mail from Marc Brysbaert to distribute these wordlists in wordfreq, to be used for any
  purpose, not just for academic use, under these conditions: Wordfreq and code derived from it
  must credit the SUBTLEX authors. It must remain clear that SUBTLEX is freely available data."
  [V]. This matters for Chinese: the stand-alone SUBTLEX-CH download states no commercial
  licence (map Sources [V-doc]), and its word frequencies **as included in wordfreq** come with
  this permission. The permission is "to distribute these wordlists in wordfreq", on condition
  that "Wordfreq and code derived from it must credit the SUBTLEX authors"; whether it covers a
  re-ranked table used or shipped outside wordfreq is **an open question for counsel** (notes, Open questions),
  not a settled any-purpose permission (review B6) *(judgement)*. Okiri still does not use the stand-alone SUBTLEX-CH files
  (including the character list the map measured) as a shipped or ranking source.
- **OpenSubtitles inside wordfreq:** "may be used with attribution to OpenSubtitles" [V].
- **Commercial use:** allowed; CC BY-SA has no NonCommercial term [V-doc:
  `vocabulary-frequency-plan.md` §1.2].
- **Three conditions read 9 Dec 2026 that shape Okiri's use** [V]:
  1. The data is frozen: "the data is unlikely to be updated again" (README, top). Words that
     appeared after about 2021 (much of `internet-slang-recognition` and newer tech words) are
     missing or under-ranked; the caption pool fills the gap.
  2. The README's question "Can I convert wordfreq to a more convenient form for my purposes,
     like a CSV file?" is answered in full: "No. The CSV format does not have any space for
     attribution or license information, and therefore does not follow the CC-By-SA license.
     Even if you tried to include the proper attribution in a header or in another file,
     someone would likely just strip it out." [V, re-read 9 Dec 2026 by the resolver]. The
     author rules out header attribution too. CC BY-SA 4.0 §3(a)(2) lets the conditions be met "in any
     reasonable manner based on the medium, means, and context" [V: legal code re-read 9 Dec 2026 at the migration], so this is the author's stated position, not a licence term, but
     Okiri follows it: wordfreq-derived ranks stay server-side (Licence obligations; review B6).
  3. The Chinese "Miscellaneous" source is "a free wordlist that comes with the Jieba word
     segmenter, whose provenance we don't really know". jieba's repository LICENSE is MIT
     ("Copyright (c) 2013 Sun Junyi") [V, read 9 Dec 2026], so the file is distributed under MIT by
     its authors, but its upstream provenance is unknown: **a residual risk for counsel** (notes, Open questions).
  Also: Chinese is stored as "Oversimplified Chinese" (every traditional character replaced by
  its simplified equivalent, "*even if* they would not be written that way in context") [V];
  Okiri's normalisation (Build, normalisation) is compatible with this.
- **Measured today** [V computed: wordfreq 3.1.1, `get_frequency_dict('zh', wordlist='large')`]:
  334,609 forms; the top 1,000 forms carry 62.2% of the list's token frequency, 2,000 carry
  71.4%, 3,000 carry 76.4%, 5,000 carry 82.0%, 10,000 carry 88.4%. Of the top 5,000, 119 are
  non-Han (digit placeholders such as 00, Latin tokens), 1,078 are one character and 3,586 two
  characters. The list is **written-skewed**: its top 40 include 与, 年, 中国, 被 and 而, and
  character frequencies derived from it give the top 300 characters only 66.2% coverage, against
  77.3% on SUBTLEX-CH [V-doc: map] and 75.7% on the spoken companion below [V computed].
- **Against HSK 3.0** [V computed: `hsk30.csv` matched to wordfreq ranks]: median wordfreq rank
  of the words at HSK level 1 is 1,193; level 2, 1,977; level 3, 1,837; level 4, 4,000; level 5,
  4,463; level 6, 5,632; levels 7–9, 12,429. Only 227 of the 497 distinct HSK level-1 words are
  in wordfreq's top 1,000.
- **Why wordfreq is primary despite the written skew** *(judgement)*: it is the only checked
  segmented Chinese word list whose overall data licence (CC BY-SA 4.0, commercial use allowed)
  is stated, with explicit permissions for SUBTLEX and OpenSubtitles; its other component
  sources (Twitter, Google Books Ngrams, OSCAR, NewsCrawl, the jieba wordlist) are not
  individually licensed in the README (review B8); it is multi-genre (B2+ reading
  needs written frequencies); and the written skew is corrected by blending with the spoken
  companion (Sources, spoken companion) under the same licence. The vocabulary plan's reasons for not using wordfreq
  for French (it has a lemmatised CC BY-SA alternative, Lexique) do not apply: Chinese has no
  inflection to lemmatise and no Lexique equivalent [V-doc: `vocabulary-frequency-plan.md` §1.3].

### Spoken companion, fallback and other sources

| Source | Role | Licence checked today | Consequence |
|---|---|---|---|
| **FrequencyWords `zh_cn` 2018** (OpenSubtitles 2018, 50,000 words; the counts in the 50k list sum to 81,775,831 tokens, and every coverage figure is within that truncated list, not the whole corpus [V computed]) | **Spoken companion**, blended with wordfreq for word ranks (weight set in Targets and bands); **primary for character ranks**; **fallback** for words if counsel rejects wordfreq's Jieba component | README: "MIT License for code. CC-by-sa-4.0 for content." LICENSE: MIT, "Copyright (c) 2016 Hermit Dave" [V, https://github.com/hermitdave/FrequencyWords, read 9 Dec 2026] | Same licence as wordfreq, so one blended CC BY-SA 4.0 table. Data is word-segmented; 130 of its top 1,000 entries are non-Han (124 Latin-only), mostly English tokens from bilingual subtitles [V computed; recounted by reviewer B], removed in Build, normalisation. Top-1,000 overlap with wordfreq: 511 [V computed] |
| **Okiri caption pool** (+ ASR transcripts) | **Long-term primary** once ≥ 3M characters of native-made captions [V-doc: `docs/languages/zh.md` §2.1] | Counting only, never redistributed [V-doc] | Counts are Okiri's own facts; ranks server-side |
| **WenetSpeech** transcripts (10,000+ h; YouTube and podcasts; drama 43.36%, reading 11.1%, interview 9.38%, news 8.68% …) | Seed for the pool-era spoken ranking; no share-alike | OpenSLR SLR121 page: "License: Creative Commons Attribution 4.0 International License (CC BY 4.0)" [V, https://www.openslr.org/121/, read 9 Dec 2026]. Download needs a Google form and password from wenet.org.cn; the form's own terms were **not** read 9 Dec 2026 | Attribution only if the form adds no restriction; to be checked before download |
| **HSK 3.0 lists** (`hsk30` dataset) | Level check and pinned lists, not a frequency source | Dataset MIT ("Copyright (c) 2023 Ivan Krasilnikov") [V, LICENSE read 9 Dec 2026]; the standard itself is a government standard [I] | No share-alike |
| **CC-CEDICT** | Segmenter dictionary and gloss cross-check | "licensed under a Creative Commons Attribution-ShareAlike 4.0 International License" [V, https://www.mdbg.net/chinese/dictionary?page=cc-cedict, read 9 Dec 2026] | Its own share-alike file, kept separate from the rank table |
| **UD_Chinese-GSDSimp** | Gold segmentation check | README metadata "License: CC BY-SA 4.0" [V, read 9 Dec 2026] | Internal testing only, nothing shipped |
| **SUBTLEX-CH** (stand-alone download) | Internal check only | No commercial licence stated [V-doc: map Sources] | Never shipped or used as the only ranking; its word data reaches Okiri only through wordfreq's permission |
| **Leipzig Corpora Collection (Chinese)** | Would be a no-share-alike written cross-check | **Not verified:** the download page served an Anubis anti-bot challenge today [V: failure] | Cleared only when a person opens the terms page or Leipzig confirms |

**Why FrequencyWords' content licence is relied on** (review B7). Its upstream, OPUS
OpenSubtitles, has no formal licence (`vocabulary-frequency-plan.md` §1.1 [V-doc]), and the
readiness brief marks OpenSubtitles `zh_cn` "Subtitle rights unclear … down-weighted"
(`docs/languages/zh.md` §2.1, row 10 [V-doc]). Okiri relies on it only as counts (facts about the
subtitles, never the text), released by the list's author under CC BY-SA 4.0, alongside
wordfreq's statement that OpenSubtitles data "may be used with attribution to OpenSubtitles" [V].
That is an interim, server-side ranking source until the pool reaches 3M characters, and the
switch from the brief's plan (pool plus WenetSpeech) is an **owner decision still open** (notes, Open questions
item 2) *(judgement)*.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side rank only** (Supabase `word_frequency`, hidden by RLS; clients get "teach these
  next" or per-clip band shares): nothing is shared, so share-alike is not triggered;
  attribution is still given in the app's Sources screen *(judgement)*.
- **The plan is server-side only** for every rank derived from wordfreq (review B6). If a
  bundled table is ever wanted, it is built from FrequencyWords alone or after counsel has
  answered notes Open questions item 4, ships in a format that carries the licence inside the data (for example a
  JSON file with licence and attribution fields), and follows the next bullet.
- **A derived word- and character-rank table bundled in the app (only on the conditions
  above):** that file, and only that file, is released under CC BY-SA 4.0 with attribution to wordfreq (Robyn Speer) and its
  sources (Wikipedia, OpenSubtitles, the SUBTLEX authors with the statement that SUBTLEX is
  freely available data, the web, news, books, Twitter and the jieba wordlist) and to
  FrequencyWords (Hermit Dave) and OpenSubtitles; a statement that it was modified (re-segmented,
  filtered, blended, re-ranked); a licence link; and the same file published at a public URL
  without DRM. A CSV with a header would not meet the wordfreq author's stated position (Sources,
  condition 2), so no CSV format is used.
- **WenetSpeech counts** (CC BY) may later be combined into the same CC BY-SA table (CC BY
  material may be adapted under CC BY-SA) [I]; pool counts are Okiri's own.
- **CC-CEDICT** glosses and the learner dictionary are their own CC BY-SA file; Okiri's own
  glosses live in a separate file keyed by word, so the share-alike boundary stays around the
  rank table and the dictionary file.
- **Not affected:** app code, lesson content, Okiri-written glosses, the backend, learner data.
- **For counsel** (`vocabulary-frequency-plan.md` §1.5): the same "substantial portion" question
  as French, plus the jieba-wordlist provenance (Sources, condition 3).

## Build

### Segmenter and lemmatiser, and their licences

- **No lemmatisation in the European sense** [V-doc: `docs/languages/zh.md` §E.1]: the unit is
  the segmented word. Separable verbs split in text link back to the whole verb; reduplicated
  forms link to the base; A-not-A links to the verb; erhua forms link to the base word, except
  the place words and the reviewed list in Build, normalisation.
- **Counting segmenter: jieba 0.42.1** (MIT [V: LICENSE read 9 Dec 2026; PyPI metadata "License:
  MIT" seen at install]), because wordfreq's Chinese units are jieba's: re-counting pool text
  with the same segmenter keeps the blend consistent *(judgement)*. FrequencyWords units come
  from OPUS tokenisation, not jieba, so before blending units are matched by string; a
  FrequencyWords unit that jieba would split is mapped to jieba's units when all of them are in
  wordfreq, and dropped otherwise (review B13) *(judgement)*.
- **Display and tap segmenter: spacy-pkuseg** (LICENSE: MIT, "Copyright (c) 2020 ExplosionAI
  GmbH, 2018-2019 pkuseg authors" [V, read 9 Dec 2026]) with the learner dictionary layered on top
  [V-doc: `docs/languages/zh.md` §E.1]. Where jieba and pkuseg disagree on a top-5,000 unit,
  the learner dictionary decides.
- **Learner dictionary:** CC-CEDICT (CC BY-SA 4.0 [V]) plus the HSK 3.0 word list (MIT [V]) plus
  pool-attested phrases, as a separate share-alike data file.
- **Avoid:** THULAC, LTP, zhconv (licences unsuitable [V-doc: `docs/languages/zh.md` §E.1]).

### Normalisation

1. Unicode NFKC for full-width Latin and digits and Kangxi radical code points; NFC for
   comparison [V-doc: `docs/languages/zh.md` §E.3].
2. **Script:** everything converted to simplified with OpenCC (traditional → simplified only,
   phrase-level tables) [V-doc: §E.3], matching wordfreq's "Oversimplified Chinese"; FrequencyWords
   `zh_cn` is already simplified.
3. **Variant characters:** after OpenCC's phrase-level conversion, fold only compatibility and
   z-variants. Never fold simplified 著 into 着: 著 is a standard simplified character (著名,
   显著, 著作 zhù), and OpenCC already converts traditional 著 to 着 in context; never fold
   台/臺 blindly either (review A7). `docs/languages/zh.md` §E.3 still lists 着/著 and 台/臺 as
   folded variants; that file's owner is asked to change it (notes, Open questions).
4. **Removed from the vocabulary ranks and pinned as grammar:** aspect particles 了, 过, 着;
   structural 的, 地, 得; sentence-final particles; measure words (pinned with numbers); pronouns
   and demonstratives.
5. **Merged:** separable verbs and their split forms; reduplications to the base; erhua place
   words with their -里 forms (哪儿 with 哪里, 这儿 with 这里, 那儿 with 那里), never 哪儿 with 哪,
   which means "which" (review A7); other erhua forms to the base, except a reviewed list of
   erhua words whose meaning differs from the base (头儿 "boss", 信儿 "news", 眼儿 "small hole",
   白面儿), which are never merged; A-not-A to the verb.
6. **Excluded:** digit placeholders (00, 0000), Latin-only tokens and English words from
   bilingual subtitles (130 in FrequencyWords' top 1,000 [V computed]), emoji, and proper names;
   transliteration characters (斯, 克, 尔 rank 1,337, 1,464 and 1,437 as words in wordfreq [V
   computed]) are filtered from the **character** ranks when they occur only in names. Latin
   letter words natives use as Chinese words (WiFi, App, PPT, K歌) are kept and tagged
   (`loanwords-and-letter-words`).
7. **Hand-pinned, not ranked:** numbers and measure words, particles, kinship and address
   terms, greetings and set phrases, festival words in season.
8. **Audit before use:** the top 3,000 blended units are reviewed by two AI reviewers for
   segmentation errors (jieba units against pkuseg and the learner dictionary) and for
   written-genre outliers, with HSK level as a tie-breaker *(judgement)*.

**Hand-pinned lists** (not ranked; from Normalisation items 4 and 7): numbers and measure words,
aspect and structural particles, sentence-final particles, pronouns and demonstratives, kinship
and address terms, greetings and set phrases, festival words in season.

**Version pin:** wordfreq 3.1.1 `large_zh.msgpack.gz` and FrequencyWords 2018 `zh_cn_50k.txt` with
the checksums in the gate block [V computed 9 Dec 2026]. wordfreq's data is frozen, so the pin
holds until the pool replaces it.

## Targets and bands

Blend for **words**: score = 0.6 × Zipf(FrequencyWords `zh_cn`) + 0.4 × Zipf(wordfreq `zh`) up to
B1, then 0.4 / 0.6 from B2, when reading weighs more *(judgement; tune against the pool)*.
**Characters** are ranked from FrequencyWords `zh_cn` (character frequency weighted by word
frequency): its top 300 characters cover 75.7% of character tokens, 700 cover 88.3%, 1,200
cover 94.5%, 1,900 cover 97.8%, 2,800 cover 99.2% [V computed], close to the map's SUBTLEX-CH
figures (77.3 / 89.7 / 95.7 / 98.7 / 99.7% [V-doc: map]), so the map's character targets hold
on a source whose content licence is stated (but see Sources on its upstream).

| Level | Word rank band (after normalisation) | Cumulative receptive words (map) | Characters (cumulative, map) |
|---|---|---|---|
| A1 | 1–600 | ~600 | 300 |
| A2 | 601–1,500 | ~1,500 | 700 |
| B1 | 1,501–3,000 | ~3,000 | 1,200 |
| B2 | 3,001–5,500 | ~5,500 | 1,900 |
| C1 | 5,501–8,500 | ~8,500 | 2,800 |
| C2 | 8,501–11,000+ | ~11,000+ | 3,500+ |

The bands are planning numbers [V-doc: map § Vocabulary targets]; thematic concepts pull
lower-ranked words forward with a note (mobile payment, metro, festival and kinship words).
HSK 3.0 levels are a check: a word at HSK level 1–2 outside the A1–A2 band is reviewed, not
moved automatically (the median HSK level-1 word ranks 1,193 in wordfreq and 930 in
FrequencyWords [V computed]).

**Band edges** *(judgement)*: `TargetLanguageConfig.bandEdges` and `CONFIG.languages.zh.bandEdges`
(when zh is wired behind the gate) = [300, 600, 1_500, 3_000, 5_500, 8_500, 11_000]: the map's
cumulative word targets per level (not the D5 defaults 1k/2k/3k/5k/8k/12k, because the map's
targets are set from HSK 3.0 word counts and character coverage), with one extra edge at 300 because
the configs take seven edges (the French config also splits A1 [V-doc: `CONFIG.languages.fr.bandEdges`;
the edge-count test in `backend/supabase/functions/tests/languages_test.ts`]); 300 echoes the A1
character target, a different unit (characters, not word ranks), so the sub-band is a pacing
choice, not a measured count *(judgement)*. No config exists for zh yet (R1, R2 fail).

## Lessons and feed

- **Vocabulary concepts and bands** [I]: A1 `everyday-vocab`, `common-verbs`, `common-adjectives`
  and the thematic A1 sets draw from ranks 1–600, with thematic words pulled forward with a note
  (prices, metro, delivery); `numbers-time` is hand-pinned. A2 sets (`shopping-money-vocab`,
  `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`,
  `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `festivals-and-zodiac-vocab`)
  from 601–1,500; B1 sets (`work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`,
  `everyday-admin-vocab`, `kinship-system`) from 1,501–3,000; B2 sets (`news-and-media-vocab`,
  `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`,
  `arts-culture-vocab`) from 3,001–5,500; C1 `academic-lexicon` and C2 `rare-and-literary-lexicon`
  from 5,501 up. `internet-slang-recognition` is taken from the pool, not the frozen lists.
- **Character sets** (`script-hanzi-core-100`, `script-hanzi-core-300`, `hanzi-set-a2` …
  `hanzi-set-c2`) follow the character ranks from FrequencyWords `zh_cn` (300 / 700 / 1,200 /
  1,900 / 2,800 / 3,500+), pulled forward when a character is in a top-500 word met in a concept
  (map § Character-frequency plan [V-doc]).
- **Feed:** clips are ranked by the share of their caption words inside the learner's band and
  the next one; words in the next band are pre-taught as tap-to-learn targets; ranks stay
  server-side and clients get "teach these next" lists or per-clip band shares (Licence
  obligations) [V-doc: `vocabulary-frequency-plan.md`].
- **HSK as a check:** a word at HSK level 1–2 outside the A1–A2 band is reviewed, not moved
  automatically (Targets and bands).

## Checks

- **wordfreq coverage** [V computed, author, 9 Dec 2026]: top 1,000 forms carry 62.2% of the
  list's token frequency, 2,000 carry 71.4%, 3,000 carry 76.4%, 5,000 carry 82.0%, 10,000 carry
  88.4%; the list is written-skewed (its top 40 include 与, 年, 中国, 被 and 而).
- **Character coverage** [V computed]: FrequencyWords `zh_cn` top 300 characters cover 75.7%,
  700 cover 88.3%, 1,200 cover 94.5%, 1,900 cover 97.8%, 2,800 cover 99.2%; wordfreq-derived
  characters give the top 300 only 66.2%; SUBTLEX-CH gives 77.3% [M, map].
- **Against HSK 3.0** [V computed]: median wordfreq rank of HSK level-1 words 1,193 (930 in
  FrequencyWords); only 227 of the 497 distinct level-1 words are in wordfreq's top 1,000.
- **Overlap:** top-1,000 overlap between wordfreq and FrequencyWords is 511 [V computed].
- **Known data problems:** 130 of FrequencyWords' top 1,000 are non-Han (124 Latin-only), mostly
  English tokens from bilingual subtitles (removed); transliteration characters (斯, 克, 尔) rank
  high as words in wordfreq and are filtered from character ranks when they occur only in names;
  wordfreq is frozen (post-2021 words under-ranked); FrequencyWords' units come from OPUS
  tokenisation, not jieba, and are mapped before blending (review B13); the top 3,000 blended
  units get a two-reviewer segmentation audit before use (Build, normalisation item 8).
- **Measured at the migration** [V computed, 9 Dec 2026]: the pinned files' checksums and sizes
  in the gate block; `zh_cn_50k.txt` has 50,000 lines and starts 的, 我, 你.
