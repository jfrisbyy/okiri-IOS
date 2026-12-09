```gate
language: ja
primary_source: wordfreq 3.1.1 Japanese list (Robyn Speer; blend of Wikipedia, OpenSubtitles 2018, web, Twitter and Reddit), large_ja.msgpack.gz; interim bootstrap primary, server-side only, until the Okiri caption pool reaches 5M characters
primary_url: https://github.com/rspeer/wordfreq
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant, README section "License": data files "may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license", re-read today at https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, with NOTICE.md)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: SudachiPy + SudachiDict (Apache-2.0, mode B normalised dictionary form) [V, licences read 9 Dec 2026]; fugashi + UniDic (modified BSD option of the GPL/LGPL/BSD triple licence) for readings [V]
version_pin: wordfreq 3.1.1 (PyPI), wordfreq/data/large_ja.msgpack.gz sha256 e6ab743b939c1802fc03791f1d58dee2861e822ceecdcdee3f0e05b863ef26d8, 1,217,884 bytes, 214,960 forms, frequencies summing to 0.990 [V computed 2026-12-09]
```

# Japanese (ja): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim `docs/curriculum/notes/ja.md`, which both AI
reviewers read (reviewer B re-checked the wordfreq licence, the FrequencyWords paths and the
coverage figures; `docs/curriculum/reviews/ja.md`, findings B5, B8, B9). It applies
`docs/vocabulary-frequency-plan.md` (French) to Japanese: the most-used words surface first, in
lessons and in the feed (owner decision D4). AI only; documents only.

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material", and
it has no NonCommercial or NoDerivatives term. The wordfreq README's "License" section was read
again the same day: wordfreq "is freely redistributable under the Apache license (see
`LICENSE.txt`), and it includes data files that may be redistributed under a Creative Commons
Attribution-ShareAlike 4.0 license"; its top still says "the data is unlikely to be updated
again", and its CSV answer still begins "No. The CSV format does not have any space for
attribution or license information" [V]. NOTICE.md was fetched again (HTTP 200) [V].

**Which primary, and why it passes the gate.** The interim plan names two sources in order: the
Okiri caption pool plus Scribe transcripts is the long-term primary once it reaches 5M
characters (it does not exist yet), and wordfreq is the interim bootstrap ranking until then,
server-side only. The gate records **wordfreq**, because it is the source the build uses today.
Its data licence, CC-BY-SA-4.0, is in the allowed set and allows commercial use, so the interim
primary passes the licence rule and no other source had to be chosen. When the pool takes over,
`primary_source` becomes the pool (`okiri-own`) and wordfreq a server-side cross-check. Using
wordfreq at all departs from `vocabulary-frequency-plan.md` §1.3 item 6; that is an owner
decision (map judgement call 16; review log D7).

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **wordfreq 3.1.1, `ja`** | Word-form frequencies (MeCab units), frozen about 2021 | Wikipedia, OpenSubtitles 2018, web, Twitter, Reddit | 214,960 forms [V computed] | Data CC BY-SA 4.0, code Apache-2.0 | [V] README, LICENSE.txt, NOTICE.md, legal code read 9 Dec 2026 | **Primary (interim bootstrap), server-side only** |
| **Okiri caption pool + Scribe transcripts** | Spoken frequencies from the feed | YouTube captions and ElevenLabs Scribe output | 0 today; target ≥ 5M characters | Okiri's own counts, never redistributed [V-doc: `docs/languages/ja.md` §2.1] | [V-doc] | **Long-term primary**, blended with wordfreq |
| **Tatoeba Japanese sentences**, counted with Sudachi | Conversational check; source for any in-app table | Tatoeba | 249,021 sentences [V-doc: map S6] | CC BY 2.0 FR or CC0 per sentence [V: terms of use, 8–9 Dec] | [V] | **Companion** (fallback ranking with no share-alike) |
| **UD_Japanese-GSD** | Gold segmentation to test the lemmatiser | Treebank | — | CC BY-SA 4.0 [V: LICENSE.txt] | [V] | **Cross-check, internal** (nothing shipped) |
| **scriptin/kanji-frequency** | Kanji sets per level | Aozora Bunko, Wikipedia, Wikinews | — | CC BY 4.0 [V-doc: map S3] | [V-doc] | **Companion** (kanji, not words) |
| **FrequencyWords (hermitdave), ja 2016** | Word counts from subtitles | OpenSubtitles 2016 | 50k file loads; 2018 path 404 [V] | Content CC BY-SA 4.0 | [V] | **Rejected**: top entries are kana fragments (い, の, は, て, た), since Japanese subtitles have no spaces |
| **Leipzig Corpora Collection, Japanese** | Written word list | News and web | — | Not verified (anti-bot page, download host 403) | [V: failure only] | **Rejected until verified** |
| **BCCWJ frequency list; CSJ** | Balanced written and spoken lists | NINJAL corpora | — | Research and education only; CSJ paid [V-doc: map S7] | [V-doc] | **Cross-check internal** only if NINJAL grants commercial use; not used now |

**Reason for the choice** (interim notes 4.1, unchanged): no cleared Japanese word list without
share-alike and with a spoken component exists today; wordfreq is the only checked,
commercial-use, word-level Japanese list with a spoken-like component *(judgement)*.

### The interim analysis (interim notes 4.1, as reviewed): Sources in order, and the interim list: wordfreq `ja` (data CC BY-SA 4.0, code Apache-2.0), server-side only

**Deviation from two Okiri documents, stated (resolver, review B5).** The readiness brief makes
the Okiri caption pool the **primary** ranking source and wordfreq a "Cross-check of the top
10,000" kept server-side [V-doc: `docs/languages/ja.md` §2.1, row 5], and
`vocabulary-frequency-plan.md` §1.3 item 6 says "Do not use wordfreq (sunset, forms only)"
[V-doc]. This file follows the brief: **the caption pool plus Scribe transcripts is the primary
source** once it reaches ≥ 5M characters. Until then wordfreq is used as an **interim bootstrap
ranking, server-side only (case A, Licence obligations)**, because no cleared Japanese word list without
share-alike and with a spoken component exists today (below), and afterwards it stays as the
brief's cross-check. The plan's "do not use" was written for French, where Lexique is a better
lemmatised list; for Japanese the plan's reasons (sunset, forms only) are handled by the pool
blend and by re-lemmatising (Build). This is an owner decision (notes, Open questions item 10; map judgement call 16). Nothing derived from
wordfreq is ever shipped in the app.

- **What it is:** Robyn Speer's wordfreq, version 3.1.1 installed today; its Japanese list
  blends five sources: Wikipedia, subtitles (OPUS OpenSubtitles 2018), web, Twitter and Reddit
  [V: README source table row "Japanese ja 5 … Yes Yes - - Yes Yes Yes -", read today].
- **Licence, quoted at the source today (9 Dec 2026,
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, section "License"):**
  "`wordfreq` is freely redistributable under the Apache license (see `LICENSE.txt`), and it
  includes data files that may be redistributed under a Creative Commons
  Attribution-ShareAlike 4.0 license (<https://creativecommons.org/licenses/by-sa/4.0/>)." The
  same section adds that its OpenSubtitles data "may be used with attribution to OpenSubtitles"
  and lists Wikipedia, ParaCrawl and the Leeds Internet Corpus among its CC-licensed sources [V].
- **Commercial use:** allowed (CC BY-SA has no NonCommercial term) [V-doc:
  `vocabulary-frequency-plan.md` §1.2].
- **Two conditions read today that shape Okiri's use** [V]:
  1. The data is frozen: "the data is unlikely to be updated again" (README, top). Words that
     appeared after about 2021 are missing or under-ranked; Okiri's caption pool fills the gap.
  2. The README answers "Can I convert wordfreq to a more convenient form … like a CSV file?"
     with, in full: "No. The CSV format does not have any space for attribution or license
     information, and therefore does not follow the CC-By-SA license. Even if you tried to
     include the proper attribution in a header or in another file, someone would likely just
     strip it out." [V, re-read by the resolver today]. The author asks that the data not be
     exported to a table at all, with or without a header; Okiri therefore ships no table
     derived from wordfreq (Licence obligations).
  3. **Credit naming** (NOTICE.md, which LICENSE.txt points to for the data): "Robyn Speer must
     be credited as Robyn Speer … Crediting Robyn Speer by a different name than one of the
     above is a serious violation of the license" [V,
     https://raw.githubusercontent.com/rspeer/wordfreq/master/NOTICE.md, read today]. Okiri's
     Sources screen and internal build notes use that name.
- **Size and coverage computed today** [V computed: wordfreq 3.1.1, `get_frequency_dict('ja')`,
  values sorted in descending order, recomputed by the resolver after review B8]: 214,960 forms;
  the frequencies sum to 0.990. The top 1,000 forms carry 72.0% and the top 2,000 carry 78.4%
  of the raw frequency mass (72.7% and 79.2% when divided by the list total of 0.990). The
  author's first figures (70.6% and 77.0%) could not be reproduced and are withdrawn. These are **forms** (MeCab
  short units with particles and endings), not lemmas: the top 40 include の, に, て, は, が, た,
  を, です, ます and inflection fragments such as なっ and まし [V computed]. Lemma coverage will
  be lower per rank once particles and endings are moved to grammar.
- **Why wordfreq and not the others:** the large spoken and written Japanese lists are
  restricted (BCCWJ list free for research and education only; CSJ paid; ReazonSpeech limited to
  Article 30-4 purposes) [V-doc: `docs/languages/ja.md` §2 and map source S7]; FrequencyWords'
  2018 Japanese path returns 404, but its 2016 file
  (https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2016/ja/ja_50k.txt)
  loads, and its top entries are kana fragments (い, の, は, て, た, に, な, を, る) because
  Japanese subtitles have no word spaces [V, read today by the resolver], so its counts are not
  words and it is rejected; Leipzig could not be
  verified (below). wordfreq is the only checked, commercial-use, word-level Japanese list with
  a spoken-like component (subtitles, Twitter, Reddit). *(judgement)*

### Fallback and companions (interim notes 4.2, as reviewed)

| Source | Role | Licence checked today | Consequence |
|---|---|---|---|
| **Tatoeba Japanese sentences** (249,021 sentences [V-doc: map S6]) counted with Sudachi | **Fallback** ranking with no share-alike; conversational check | Terms of use read today: sentences carry CC BY 2.0 FR or CC0; "We are not generally opposed to using our content for commercial purposes. However, this choice depends primarily on contributors." [V https://tatoeba.org/en/terms_of_use] | Attribution only; per-sentence licences must be respected (CC BY and CC0 sentences only); counts derived by Okiri are facts [I] |
| **UD_Japanese-GSD** treebank | Gold segmentation check for the lemmatiser | "licensed under the Creative Commons License Attribution-ShareAlike 4.0 International" [V LICENSE.txt today] | Internal testing only; nothing shipped |
| **Okiri caption pool + Scribe transcripts** | **Long-term primary** once ≥ 5M characters [V-doc: `docs/languages/ja.md` §2.1] | Counting only, never redistributed [V-doc] | Blended with wordfreq; ranks stay server-side |
| **scriptin/kanji-frequency** | Kanji sets per level | CC BY 4.0 [V-doc: map S3, verified 8 Dec] | Attribution |
| **Leipzig Corpora Collection (Japanese)** | Would be a no-share-alike written cross-check | **Not verified:** the site served an anti-bot challenge and the download host a 403 today | Cleared only when a person opens the terms page or Leipzig confirms by email; Wiktionary's claim of CC BY 4.0 [V-doc: `vocabulary-frequency-plan.md` §1.1] is secondary |
| **BCCWJ frequency list, CSJ** | Comparison only if NINJAL grants commercial use | Research and education only; CSJ paid [V-doc] | Not used until NINJAL agrees in writing |

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]. In short: wordfreq ranks stay
server-side (case A), so share-alike is not triggered by shipping anything; Okiri also honours
the README's request not to turn the data into a table, so no wordfreq-derived rank file is
bundled (case B is closed for wordfreq); attribution names Robyn Speer exactly as NOTICE.md
requires, plus the sources the README names, in the app's Sources screen (the credits entry);
glosses (JMdict, CC BY-SA) live in their own file.

### Detail (interim notes 4.6, as rewritten by the resolver after review B5)

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], rewritten by the resolver (review B5):
- **wordfreq: server-side rank only (case A).** Ranks live in Supabase `word_frequency`, hidden by
  RLS; clients get "teach these next" or per-clip band shares. Nothing derived from wordfreq is
  shared, so share-alike is not triggered; attribution (Robyn Speer, by that name, per NOTICE.md,
  and the sources the README names) is still given in the app's Sources screen *(judgement)*.
- **No wordfreq-derived table in the app (case B is closed for wordfreq).** The wordfreq README
  asks that its data not be turned into a table at all, because attribution in a header or a
  side file tends to get stripped (Sources). Okiri honours that request even though CC BY-SA alone
  would allow a licensed table.
- **If an in-app lemma table is needed** (offline tap-to-learn, the plan's case B), it is built
  only from Tatoeba counts (CC BY 2.0 FR and CC0 sentences; attribution to Tatoeba and its
  contributors) and caption-pool counts (Okiri's own facts), and carries no wordfreq values. No
  share-alike applies to it [I].
- **Not affected:** app code, lesson content, glosses (JMdict glosses are themselves CC BY-SA and
  live in their own file [V-doc: `docs/languages/ja.md` §4]), the backend and learner data.
- **For counsel** (`vocabulary-frequency-plan.md` §1.5): whether per-clip band shares derived
  from server-side wordfreq ranks add up to a substantial portion; the same question as French.

## Build

### Segmenter, lemmatiser and their licences (interim notes 4.3)

- **SudachiPy + SudachiDict** (mode B, normalised dictionary form) for lemmas. SudachiPy's
  LICENSE file is the Apache License 2.0 [V, read today]; SudachiDict's README says "SudachiDict
  by Works Applications Co., Ltd. is licensed under the Apache License, Version2.0" [V, read
  today, https://raw.githubusercontent.com/WorksApplications/SudachiDict/develop/README.md].
- **fugashi + UniDic** for readings and accent types. NINJAL's commercial-use page, read today:
  "GPL v2.0 / LGPL v2.1 / 修正BSD のトリプルライセンスですので、営利目的での利用は自由に行うことができます"
  ("as a triple licence of GPL 2.0, LGPL 2.1 and modified BSD, it may be used freely for
  profit"), for written UniDic 2.x and later and spoken UniDic 2.2.x and later [V,
  https://clrd.ninjal.ac.jp/unidic/commerce_use.html]. Okiri takes it under modified BSD.
- wordfreq's own Japanese tokenisation is MeCab with ipadic [V: README]; its forms are
  re-analysed with Sudachi before ranking (normalisation, below).

### Normalisation, filtering and hand-pinned lists (interim notes 4.4)

1. Unicode NFKC (half-width katakana and full-width Latin folded) [V-doc: `docs/languages/ja.md` §E.3].
2. Each wordfreq form is analysed with Sudachi; its frequency is credited to the **normalised
   dictionary form** (分かる, わかる and 解る merge; 食べ and 食べる merge).
3. **Removed from the vocabulary ranks and pinned as grammar:** particles, the copula, auxiliary
   verbs and endings (ます, た, ない, れる/られる, そう, らしい), inflection fragments (なっ, まし).
4. **Spoken contractions** (-てる, -ちゃう, -なきゃ, じゃん) map to their full forms for counting;
   the spoken form is kept for display [V-doc: `docs/languages/ja.md` §2.2].
5. **Variants merged:** okurigana variants, loanword long-vowel variants (コンピューター and
   コンピュータ), iteration marks, old character forms; hiragana and katakana spellings of the
   same native word merge when Sudachi gives one normalised form.
6. **Excluded:** digits, Latin-only tokens, emoji, kaomoji, w and 笑 (pinned to
   `informal-messages`), and proper nouns (person and place names), except place names in the
   A1–A2 hand lists.
7. **Hand-pinned to the top, not ranked:** particles, こそあど, numbers and counters, greetings and
   set phrases, aizuchi and fillers [V-doc: `docs/languages/ja.md` §2.2].
8. **Audit before use:** the top 2,000 lemmas are reviewed by two AI reviewers for segmentation
   errors (wordfreq's MeCab units against Sudachi's), with Tatoeba and caption-pool ranks as
   tie-breakers *(judgement)*.

**Tokenisation notes specific to Japanese** [I]: there are no spaces, so every count, tap and
grade works on analyser words, never on characters (`docs/languages/ja.md` §E); suru-verbs are
counted under the noun with する as grammar; okurigana and kana/kanji spelling variants merge
under Sudachi's normalised form; katakana long-vowel variants merge; numbers with counters are
hand-pinned, not ranked.

**Version pin:** wordfreq 3.1.1 from PyPI, `large_ja.msgpack.gz`, sha256
`e6ab743b939c1802fc03791f1d58dee2861e822ceecdcdee3f0e05b863ef26d8` [V computed, 9 Dec 2026]. The
Sudachi and UniDic versions are pinned when the build script is written (not yet in the
repository).

## Targets and bands

### Rank bands per level (interim notes 4.5)

Cumulative lemma targets from the map (§ Vocabulary targets); ranks are lemma ranks after 4.4,
hand-pinned closed classes excluded.

| Level | Lemma rank band | Cumulative receptive target | Kanji (cumulative) |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | ~100 |
| A2 | 1,001–2,000 | ~2,000 | ~300 |
| B1 | 2,001–3,500 | ~3,500 | ~650 |
| B2 | 3,501–6,000 | ~6,000 | ~1,000 |
| C1 | 6,001–10,000 | ~10,000 | ~1,600 |
| C2 | 10,001–15,000+ | ~15,000+ | 2,136 Jōyō + common others |

The bands are planning numbers [V-doc: map]; thematic concepts can pull a lower-ranked word
into an earlier level (konbini, station and admin words) with a note.

**Coverage at the band ends** [V computed, 9 Dec 2026: wordfreq 3.1.1 `get_frequency_dict('ja')`,
values sorted descending, share of the raw frequency mass; these are forms, not lemmas, so lemma
coverage per rank will differ]: 1,000 forms 72.0%; 2,000 78.4%; 3,500 83.4%; 6,000 87.9%; 10,000
91.5%; 15,000 93.8%.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ja.bandEdges` (or
`CONFIG.gatedLanguages.ja` once wired): 1,000, 2,000, 3,500, 6,000, 10,000, 15,000 (cumulative
lemma ranks), the map's targets rather than the D5 defaults (1k/2k/3k/5k/8k/12k), because of the
three lexical layers and the Sino-Japanese compounds above B1 (map § Summary across levels)
*(judgement)*. No ja config exists yet (runtime gate R1–R2), so nothing is set in code by this
file.

## Lessons and feed

- **Vocabulary concepts draw from the bands of their level** [I] *(judgement)*: the A1 thematic
  sets (`everyday-vocab`, `family-vocab`, `food-drink-vocab` and the rest) from ranks 1–1,000
  plus the hand-pinned lists; A2 sets (`shopping-money-vocab`, `travel-transport-vocab`,
  `feelings-vocab`, `loanwords-and-wasei-eigo`, `onomatopoeia-everyday` …) from 1,001–2,000; B1
  (`work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`,
  `kango-compounds`) from 2,001–3,500; B2 (`news-and-media-vocab`, `society-politics-vocab`,
  `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`,
  `word-building`, `mimetics-extended`) from 3,501–6,000; C1 (`academic-lexicon`,
  `synonym-precision`, `yojijukugo`, `proverbs-and-references`, `net-slang-recognition`) from
  6,001–10,000; C2 (`rare-and-literary-lexicon`, `connotation-and-nuance`) above 10,000. A
  thematic concept may pull a lower-ranked word into its level (konbini, station and admin
  words) with a note (interim 4.5).
- **Kanji sets** (`kanji-set-a1` … `kanji-set-c2`) follow the kanji plan in the map
  (scriptin/kanji-frequency), not the word ranks; a word is shown in kanji only once its kanji
  are in a proved set, otherwise in kana with furigana rules (map § Reading aids).
- **Feed:** clips are ranked by the share of their analyser words inside the learner's band
  (server-side band shares, never the ranks themselves); words above the band and in the
  clip's key line are pre-taught by tap-to-learn; words of the next band are the "teach these
  next" list [V-doc: `vocabulary-frequency-plan.md`, the French design] [I for Japanese].

## Checks

- **Coverage reproduced** [V computed, 9 Dec 2026]: top 1,000 forms 72.0% and top 2,000 78.4% of
  the raw mass (72.7% and 79.2% of the 0.990 total), the same as reviewer B and the resolver; the
  author's first figures (70.6%, 77.0%) stay withdrawn (review B8).
- **Forms, not lemmas:** the top 40 include の, に, て, は, が, た, を, です, ます and inflection
  fragments (なっ, まし) [V computed, interim]; they move to grammar in the build.
- **Frozen data:** words after about 2021 are missing or under-ranked; the caption pool fills
  the gap.
- **Segmentation mismatch:** wordfreq's MeCab/ipadic units against Sudachi's; the top 2,000
  lemmas get a two-reviewer AI audit with Tatoeba and pool ranks as tie-breakers *(judgement)*.
- **Not cross-checked yet:** no Tatoeba or BCCWJ comparison has been computed; the build script
  is not in the repository.
