# Vietnamese (vi): frequency vocabulary plan

```gate
language: vi
primary_source: FrequencyWords 2018 (Hermit Dave; OpenSubtitles 2018 via OPUS), content/2018/vi/vi_full.txt (with vi_50k.txt); syllable-level, sets syllable order; word-level ranks come from Okiri's own segmented counts (see Sources)
primary_url: https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/vi
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section re-read with curl today: "MIT License for code.<br> CC-by-sa-4.0 for content."; LICENSE file is MIT for the code, "Copyright (c) 2016 Hermit Dave"; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: none needed (Vietnamese does not inflect); the counting unit is the segmented word, from the pyvi segmenter (MIT, PyPI metadata read 2026-12-09 by the author [V]), with underthesea (Apache-2.0 [V]) as second candidate
version_pin: vi_full.txt from the master branch at commit 525f9b560de45753a5ea01069454e72e9aa541c6, 94,644 lines, 26,485,901 tokens, sha256 b9063a8ec6a40fb22db9a2f8f5f90a06784669f235a95b25d5f28ae093ebaf07 (downloaded 2026-12-09 [V computed])
written_by: session 8 migration agent, 2026-12-09, from notes/vi.md §4 (author and resolver, 9 Dec 2026)
```

**Status:** the frequency plan for Vietnamese under `docs/languages/STANDARD.md` §2.4, moved in
the STANDARD migration (9 December 2026, session 8) from the old `docs/curriculum/notes/vi.md`
§4, which both AI reviewers saw (Reviewer B re-checked the licence at the source and reproduced
every figure; `docs/curriculum/reviews/vi.md`). In the migration the licence was **re-read
today** at `licence_url` with curl, the list was downloaded again and the figures below were
recomputed and matched: 94,644 entries, 26,485,901 tokens, 3,726 non-NFC entries (1.35% of
tokens), 91,215 entries after NFC merging, *hòa* rank 878 and *hoà* rank 2,407 [V computed,
2026-12-09]. The commit hash is the repository HEAD read with `git ls-remote` today. AI only.

**Primary licence rule (STANDARD §2.4).** The primary, FrequencyWords, is CC BY-SA 4.0 for
content: commercial use allowed, not NoDerivatives, in the allowed set. It clears the rule, so no
change of primary was needed. Its upstream (OpenSubtitles) has no formal licence, only an
attribution request; that question stays open ("Licence obligations").

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `vi_full.txt` / `vi_50k.txt`** (https://github.com/hermitdave/FrequencyWords) | Space-separated token counts, i.e. **syllable** counts | OPUS OpenSubtitles 2018, Vietnamese subtitles | 94,644 entries, 26,485,901 tokens | Content CC BY-SA 4.0, code MIT | [V] README and LICENSE re-read 2026-12-09; [V computed] counts | **primary** (syllable order; one-syllable words ranked directly) |
| **Okiri pool captions** (brief `docs/languages/vi.md` §2.1 source 1) | Word-level counts after segmentation, split by Northern/Southern tag | Okiri's licensed clip pool | grows with the pool | Okiri's own measurements (okiri-own) | [V-doc]; **blocked** until the caption terms review (`docs/backend-clip-pool.md` open question 4) | companion: word-level ranks, server-side |
| **OPUS OpenSubtitles 2018 Vietnamese text** (https://opus.nlpl.eu/legacy/OpenSubtitles.php) | Running text that Okiri segments and counts itself | the same text FrequencyWords counted | not measured | attribution request, no licence [V, read 9 Dec 2026] | [V] | companion: word-level ranks, **server-side only** until the lawyer question is answered |
| **wordfreq** (https://github.com/rspeer/wordfreq) | Frequencies, Vietnamese from 3 sources (Wikipedia, subtitles, web); no Vietnamese-specific tokeniser (default Unicode UAX #29 rules; Vietnamese is not among the README's listed exceptions), so syllable-level too [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12-09] | mixed | not measured | data CC BY-SA 4.0 [V, README read 9 Dec 2026] | [V]; "unlikely to be updated again" | **cross-check internal**, never shipped |
| **Leipzig Corpora Collection** `vie_news_2022_10K` | Sentences and counts, news register | Vietnamese news 2022 | 10,000 sentences, 209,831 tokens [V computed] | **unknown**: no licence or README in the archive; terms pages served a bot check [V]; CC BY 4.0 claim only second-hand | not cleared | **rejected** until the licence is read at the source; wanted for the written profile at B2+ |
| **UD Vietnamese-VTB** (https://github.com/UniversalDependencies/UD_Vietnamese-VTB) | Gold word segmentation | news (VLSP treebank) | small; data file rate-limited (HTTP 429) on 9 Dec | CC BY-SA 4.0 [V, README and LICENSE read 9 Dec 2026] | [V] | **segmenter evaluation** only |
| VIVOS, Bud500, viVoice | speech corpora | | | CC BY-NC-SA [V-doc: brief §2.1] | NC | **rejected** |

**Why this primary, and its limit** *(judgement, old notes §4.1)*: FrequencyWords is the only
Vietnamese frequency list whose licence was confirmed at the source, it is dialogue-like
(matching the feed), and its licence is the one already analysed in
`vocabulary-frequency-plan.md` §1.2. Its limit is serious: it counts **syllables, not words**,
and syllable counts cannot be re-segmented after the fact. It therefore ranks one-syllable words
directly and sets the **order of the syllable inventory** (tone and spelling practice,
`sino-vietnamese-roots`), while **word-level ranks** come from segmented counts (pool captions,
then OPUS text). Source roles use one wording in the map §3 and here.

**Size and coverage** [V computed, from `vi_full.txt`, re-computed 2026-12-09 for entries,
tokens and NFC; the coverage figures are the author's of 9 Dec, reproduced by Reviewer B]:
coverage of running text by the top N **syllable** types: 1,000 → 89.3%, 2,000 → 94.8%,
3,000 → 96.5%, 5,000 → 97.8%, 8,000 → 98.6%, 12,000 → 99.0%. These are syllable figures and
overstate word coverage: a learner who knows *chúng* (rank 12) and *thể* (rank 31) does not
thereby know *chúng ta* or *có thể*.

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (CC BY-SA 4.0, verified there; the same licence
applies here):
- **Server-only use** (Supabase `word_frequency`, ranks used only to order teaching): nothing is
  shared, so share-alike is not triggered; attribution kept as good practice. Confidence, as in
  `vocabulary-frequency-plan.md` §1.2 Case A: high for copyright, **medium for the database
  right** if per-clip payloads eventually deliver ranks for thousands of words to clients
  ("insubstantial portions add up").
- **A rank table bundled in the app** derived from FrequencyWords (syllable, rank, band): that
  file, and only that file, goes out under CC BY-SA 4.0, credits Hermit Dave's FrequencyWords
  and OpenSubtitles/OPUS (link to opensubtitles.org; cite Lison and Tiedemann 2016), says it was
  modified (NFC-normalised, variant-merged, filtered, re-ranked), and is also published DRM-free
  at a public URL. If Okiri's word-level counts are merged into that table, the merged table is
  Adapted Material and goes out under the same licence.
- **Glosses** live in a separate file keyed by word, never as extra columns of the CC BY-SA
  table. **Not affected:** lessons, glosses, examples, code, backend, user data.
- **Upstream attribution [V]:** the OPUS OpenSubtitles page (read 9 December 2026) says: "If you
  use the OpenSubtitle corpus: Please, add a link to http://www.opensubtitles.org/ to your
  website and to your reports and publications produced with the data!", and asks users to cite
  Lison and Tiedemann (2016). Okiri's **credits entry** carries both, plus "FrequencyWords by
  Hermit Dave, CC BY-SA 4.0".
- **Segmenters:** pyvi (MIT) and underthesea (Apache 2.0) are code licences; include their
  notices if bundled; no share-alike. Nothing GPL (VnCoreNLP), AGPL or NC ships.
- **Lawyer questions:** those of `vocabulary-frequency-plan.md` §1.5, plus: may word counts that
  Okiri computes from OPUS OpenSubtitles text (attribution request, no licence) ship in the app,
  and does the unlicensed upstream limit what the CC BY-SA list can grant? Until answered,
  word-level ranks stay server-side.

---

## Build

**No lemmatiser.** Vietnamese does not inflect, so the unit is the segmented word after
normalisation (map §3).

**Segmenter** (licences checked on 9 December 2026):
- **pyvi** (Trần Việt Trung): **MIT**, per its PyPI metadata (https://pypi.org/pypi/pyvi/json:
  `license` "MIT", classifier "License :: OSI Approved :: MIT License", version 0.1.1) [V]. The
  GitHub LICENSE file was not found at the path tried (404) [V]. Training data of its model
  unknown [I]. **Recommended first segmenter** (brief §2.3), `tokenizerId` `vi-pyvi-1`.
- **underthesea:** LICENSE file Apache License 2.0 [V]
  (https://github.com/undertheseanlp/underthesea). Code cleared; each model's training-data
  licence must be checked before production use [I]. Second candidate.
- **VnCoreNLP / RDRsegmenter:** GNU GPL v3 or later [V] (https://github.com/vncorenlp/VnCoreNLP).
  **Not used** on Okiri's server or in the app.
- **Learner dictionary override:** Okiri's own word list forces taught multi-syllable words to
  stay whole (brief §2.3).
- **Evaluation:** word-boundary F1 on UD VTB and on 200 pool caption lines segmented by an AI
  reviewer pair (no native segmenter is available for this work).

**Normalisation** (in order):
1. Unicode NFC on every token (3,726 non-NFC entries in the source, 1.35% of tokens [V
   computed]).
2. Lower-case; strip punctuation; keep hyphens in loans.
3. Tone-mark placement mapped to one canonical form (*hòa*/*hoà*, *thủy*/*thuỷ*, *khỏe*/*khoẻ*)
   by a syllable rule (brief §2.3); counts summed.
4. *i*/*y* doublets merged only from a reviewed list (*kĩ*/*kỹ*, *lí*/*lý*, *tỉ*/*tỷ*), never by
   a blanket rule.
5. *đ* is never folded to *d*; marks are never stripped for counting (stripping is for search
   only).
6. Segment syllables into words; transparent compounds count with their parts, doubled words
   with their base when only degree changes, Northern–Southern pairs once (map §3).
7. Chat spellings and text without marks restored to standard forms before counting, or dropped
   if restoration confidence is low.
8. English insertions tagged and removed from the Vietnamese ranking; established loans in
   Vietnamese spelling stay.
9. Proper names removed with a names list (the source is lower-cased, so capitalisation cannot
   find them).

**Hand-pinned lists** (taught at their level regardless of rank): kinship pronouns and *chúng
tôi*/*chúng ta*, *không*, *có*, *là*, *rồi*, *chưa*, *được*, particles (*à*, *ạ*, *nhé*, *nhỉ*,
*đi*, *ơi*), *dạ*, *vâng*, *còn*, *cũng*, *bao giờ*, classifiers, numbers, place nouns and
greetings at A1; the further pins per level are in "Targets and bands". The reason is the
register check below: the list is film dialogue, so particles, pronouns and respect words are
never ranked from it *(judgement)*.

**Version pin:** `vi_full.txt` at FrequencyWords commit
`525f9b560de45753a5ea01069454e72e9aa541c6` (HEAD on 2026-12-09), sha256
`b9063a8ec6a40fb22db9a2f8f5f90a06784669f235a95b25d5f28ae093ebaf07` [V computed]. The `vi_50k`
figures quoted in the map were computed from the master branch's `vi_50k.txt` on 8–9 December
(commit not recorded then).

---

## Targets and bands

| Level | Cumulative words | Rank band (segmented words, after normalisation) | Hand-pinned regardless of rank |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | kinship pronouns and *chúng tôi*/*chúng ta*, *không*, *có*, *là*, *rồi*, *chưa*, *được*, particles (*à*, *ạ*, *nhé*, *nhỉ*, *đi*, *ơi*), *dạ*, *vâng*, *còn*, *cũng*, *bao giờ*, classifiers, numbers, place nouns, greetings |
| A2 | ~2,000 | 1,001–2,000 | measure words, *chỉ*/*thôi*, *bằng*, *về*, *vẫn*/*còn*/*nữa*/*sắp*/*định*, Tết and festival words, backchannels, Northern–Southern pairs |
| B1 | ~3,000 | 2,001–3,000 | extended kinship, admin words, discourse particles, frequent Sino-Vietnamese roots, the ten verbs of `confusable-verbs` (already in ranks 1–1,000 of the syllable list) |
| B2 | ~5,000 | 3,001–5,000 | news and institution words, checked against a written profile once one is cleared |
| C1 | ~8,000+ | 5,001–8,000 | proverbs, four-syllable idioms, legal formulas |
| C2 | ~12,000+ | 8,001–12,000+ | literary and classical items |

These are planning numbers, not research findings (map §3; the French targets, curriculum-map
D5). The syllable coverage figures in "Sources" are not word coverage; word coverage per band is
measured once segmented counts exist.

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.vi.bandEdges`
*(judgement)*: 500 / 1,000 / 2,000 / 3,000 / 5,000 / 8,000 / 12,000, the French edges
(`TargetLanguageConfig.swift` [V-doc, read 2026-12-09]), applied to **word** ranks after
segmentation and normalisation; until word ranks exist, the same edges are applied to the
syllable ranks for one-syllable words only. No `vi` config exists on device or server yet
(acceptance suite R1–R2 fail), so these are the values to use when it is wired, with
`tokenizerId` `vi-pyvi-1`.

---

## Lessons and feed

- **Vocabulary concepts and bands.** `everyday-vocab`, `common-verbs`, `common-adjectives` and
  the A1 topic fields draw from ranks 1–1,000; the A2 fields from 1,001–2,000; B1 fields from
  2,001–3,000; B2 fields (`news-and-media-vocab`, `society-politics-vocab`,
  `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`) from
  3,001–5,000, checked against a written profile once one is cleared; C1 (`academic-lexicon`,
  `proverbs-and-references`, `synonym-precision`, `four-syllable-idioms`) from 5,001–8,000 plus
  hand pins; C2 (`connotation-and-nuance`, `rare-and-literary-lexicon`) from 8,001–12,000+. The
  size and band line of each vocabulary entry in `docs/curriculum/notes/vi.md` names its band.
- **Syllable order.** The FrequencyWords syllable ranks order the syllable inventory for tone
  and spelling practice (`six-tones`, `tone-combinations`, `hoi-vs-nga`) and the Sino-Vietnamese
  roots (`sino-vietnamese-roots`).
- **Feed.** Word ranks feed pre-teaching (the words of a clip above the learner's band are
  glossed first) and clip ranking (clips whose words fall mostly inside the learner's band rank
  higher), per `vocabulary-frequency-plan.md` (French) applied to Vietnamese. Northern and
  Southern clips are tagged by variety, and a Southern word counts as its Northern pair's item
  (map §3).
- **Pairs and variants.** Northern–Southern pairs are one teaching item (Northern taught,
  Southern recognised); spelling variants are merged before ranking so the house-style decision
  does not split counts.

---

## Checks

- **Register check** [V computed, 9 Dec 2026, ranks in the NFC-merged `vi_full.txt` list]: the
  list is translated film dialogue. Respect *ạ* is rank 2,965 (300 tokens) and *dạ* 1,105, far
  below their weight in real polite speech [I]; *mày* (97) and *tao* (117) are over-ranked by
  film conflict; Northern *nhé* (183) outranks Southern *nha* (927). So particles, pronouns and
  respect words are pinned by hand, never ranked from this list *(judgement)*.
- **Variety check** [V computed; all figures are **ranks** in the NFC-merged `vi_full.txt`
  list, a lower number being more frequent]: *bát* 2,381 vs *chén* 1,977; *thìa* 5,256 vs
  *muỗng* 4,803; *nghìn* 1,803 vs *ngàn* 1,051; *ốm* 1,679 vs *bệnh* 343 (*bệnh* is also
  "disease" in both varieties). The list mixes varieties, often Southern-leaning;
  Northern–Southern pairs are merged as one teaching item before ranking (map §3).
- **Spelling-variant check** [V computed], ranks: *hòa* 878 vs *hoà* 2,407 (re-computed
  2026-12-09; counts in `vi_50k`: 3,402 vs 445, matching the map header); *thủy* 923 vs *thuỷ*
  2,290; *khỏe* 635 vs *khoẻ* 1,735; *kỹ* 899 vs *kĩ* 1,502; *lý* 221 vs *lí* 887.
- **Resolver figures** [V computed from `vi_50k.txt`, 9 Dec 2026]: *nhỉ* rank 350 (12,026
  tokens); *bao* 119, *giờ* 59, *chỉ* 54, *thôi* 60, *bằng* 215, *tớ* 96, *cậu* 34, *tui* 2,416,
  *cũng* 63, *đều* 248.
- **Migration figures** [V computed from `vi_full.txt`, 2026-12-09]: *biết* 28, *nói* 29, *đưa*
  151, *bảo* 154, *hiểu* 158, *lấy* 159, *mang* 327, *kể* 357, *đem* 689, *quen* 706
  (`confusable-verbs`).
- **Known data problems:** syllable-level counting (above); film register; variety mix; 1.35% of
  tokens not NFC; proper names lower-cased; no word-level list yet. Leipzig is not cleared, and
  the pyvi and underthesea model-data licences are unknown.
- **Not computed yet:** word coverage per band (needs segmented counts); a cross-check against
  wordfreq (server-side, when the build runs).

---

## Sources read

Read on 9 December 2026 (author, reviewers, resolver) and re-read in the migration where noted:
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords;
  `content/2018/vi/vi_full.txt` and `vi_50k.txt` [V, V computed; README, LICENSE and
  `vi_full.txt` re-read 2026-12-09 in the migration].
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V,
  read 2026-12-09 in the migration].
- OPUS OpenSubtitles page: https://opus.nlpl.eu/legacy/OpenSubtitles.php [V].
- wordfreq README: https://github.com/rspeer/wordfreq [V].
- pyvi PyPI metadata: https://pypi.org/pypi/pyvi/json [V]; GitHub LICENSE path 404 [V].
- underthesea LICENSE: https://raw.githubusercontent.com/undertheseanlp/underthesea/main/LICENSE [V].
- VnCoreNLP LICENSE: https://raw.githubusercontent.com/vncorenlp/VnCoreNLP/master/LICENSE.md [V].
- UD Vietnamese-VTB README and LICENSE: https://github.com/UniversalDependencies/UD_Vietnamese-VTB [V].
- Leipzig: https://downloads.wortschatz-leipzig.de/corpora/vie_news_2022_10K.tar.gz (downloaded;
  no licence inside) and https://wortschatz.uni-leipzig.de/en/usage (bot check) [V].
- Okiri documents [V-doc]: `docs/vocabulary-frequency-plan.md` §1, `docs/languages/vi.md` §2,
  `docs/backend-clip-pool.md` (open question 4), `docs/curriculum/vi.md` §3.
