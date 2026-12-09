```gate
language: ko
primary_source: FrequencyWords 2018 (OpenSubtitles 2018, via OPUS), content/2018/ko/ko_full.txt with ko_50k.txt (Hermit Dave); eojeol forms, lemmatised by Okiri with Kiwi; re-weighted by Okiri's own caption counts once the pool passes ~3M eojeol
primary_url: https://github.com/hermitdave/FrequencyWords/tree/master/content/2018/ko
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (legal code read with curl today; the source's grant "MIT License for code. CC-by-sa-4.0 for content." re-read in https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Kiwi via kiwipiepy 0.25.1 (Apache-2.0) with kiwipiepy_model 0.25.0 (Apache-2.0) [V, PyPI dist-info metadata read 2026-12-09]
version_pin: hermitdave/FrequencyWords master, content/2018/ko/ko_50k.txt, sha256 8d00401b6728c8d6feeaa5455583c1a33408dd020aae4aa55609b25004d1d99d, 695,053 bytes, 50,000 lines, 5,182,889 tokens [V computed 2026-12-09]; ko_full.txt answered HTTP 200 the same day and is pinned by checksum when the build downloads it
companion: NIKL 한국어 학습용 어휘 목록 (2003), KOGL type 1 (commercial use and derivatives allowed, attribution, no share-alike), re-read at https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 and https://www.kogl.or.kr/info/licenseType1.do on 2026-12-09 [V]
```

# Korean (ko): frequency vocabulary plan

**Status:** moved at the migration to the shared standard (`docs/languages/STANDARD.md` §2.4),
session 8, 9 December 2026, from §4 of the interim `notes/ko.md`, which both AI reviewers checked
(reviewer B re-opened the NIKL and KOGL pages, the Leipzig API description and the Hugging Face
mirror tags; `docs/curriculum/reviews/ko.md`, finding B12 and B13). It applies
`docs/vocabulary-frequency-plan.md` (French) to Korean: the most-used words surface first, in
lessons and in the feed (owner decision D4).

**The primary changed in the migration.** The interim plan made the **NIKL learner vocabulary
list** (2003, KOGL type 1) the primary source. KOGL type 1 allows commercial use and derivatives
with attribution and no share-alike [V], but it is **not one of the licence values the standard
allows for a primary** (`STANDARD.md` §2.4: CC0, CC BY, CC BY-SA, ODbL, PDDL, MIT, Apache-2.0,
public domain, Okiri's own). The rule is checked by the acceptance suite, so the migration made
**FrequencyWords 2018 (CC BY-SA 4.0)** the primary, as for Russian, Polish, Indonesian and Malay,
and kept the NIKL list as the **companion** that anchors levels A1–B2 with its grades. Nothing is
lost: the NIKL grades still lead the A1–B1 bands (Targets and bands). Whether KOGL type 1 should
join the allowed set (it is attribution-only, like CC BY) is an owner decision (review log D22,
map judgement call 22). This change was not seen by the reviewers (`reviews/ko.md`, Post-review
changes).

**Licence check today (9 December 2026, migration)** [V]: the CC BY-SA 4.0 legal code was read
with curl at the `licence_url` above. Its grant lets the licensee "reproduce and Share the
Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material", with
no non-commercial restriction; Adapted Material that is shared must carry the same or a
BY-SA-compatible licence. The FrequencyWords README was re-read the same day: "MIT License for
code. CC-by-sa-4.0 for content." The NIKL English download page was re-read the same day (HTTP
200) and still carries the KOGL type 1 statement ("공공저작물 자유이용허락 표시 기준(공공누리, KOGL)
제1 유형 조건에 따라 저작물의 출처를 구체적으로 표시한 후 이용할 수 있습니다"), and the KOGL type 1 terms
page still reads "이 저작물은 영리 목적으로 이용할 수 있습니다" and "2차적 저작물로 변경하여 이용 가능",
with the condition "저작물의 출처를 표시하셔야 합니다" [V].

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018** `ko_full.txt` / `ko_50k.txt` (Hermit Dave) | Eojeol (spoken-word) frequencies, not lemmas | OpenSubtitles 2018 via OPUS: film and TV subtitles, spoken-like | 50k list: 50,000 forms, 5,182,889 tokens [V computed] | CC BY-SA 4.0 (content), MIT (code) | [V] README and legal code read today; file downloaded today | **Primary** (ranks), lemmatised by Okiri |
| **NIKL 한국어 학습용 어휘 목록** (국립국어연구원, May 2003) | 5,965 words with grade A/B/C and a rank (순위) from the 2002 *Survey of the frequency of modern Korean* | Mostly written sources [I] | 5,897 ranked rows; grade A 960 ranked rows (median rank 1,100), B 2,081 (median 2,499), C 2,856 (median 4,449) [V computed, author pass 9 Dec] | KOGL type 1 (commercial, derivatives, attribution, no share-alike) | [V] both NIKL pages and the KOGL terms read 9 Dec (author and resolver), re-read today | **Companion**: level anchor for A1–B2 (grades), not the rank source |
| **Okiri pool captions** (`docs/languages/ko.md` §2.1 source 1) | Counts from what learners actually hear | The feed pool | grows | okiri-own (server-side, never redistributed) | [V-doc] | **Re-weighting** once the pool reaches ~3M eojeol [V-doc], then the main ranking signal |
| **Leipzig Corpora Collection, Korean** (`kor_news_2022_1M`, `kor_wikipedia_2021_1M`, `kor_news_2020_1M`) | Sentence corpora for re-ranking and modern vocabulary | News, Wikipedia (written) | 1M sentences each | The API description declares CC BY 4.0 [V]; the download licence and usage page are behind an anti-bot challenge and were **not** read; the 10K archive holds no licence file [V computed]; some Hugging Face mirrors of Leipzig subsets are tagged cc-by-nc-4.0 [V: tags only] | unconfirmed | **Cross-check internal** only until the download licence is confirmed (review log D17) |
| **wordfreq** | Form frequencies, Korean tokenised with mecab-ko-dic | mixed | — | CC BY-SA 4.0 data | [V] README read 9 Dec | Rejected: sunset, form-based (`vocabulary-frequency-plan.md` §1.3 [V-doc]) |
| **NIKL Modu Corpus, Korean Basic Dictionary (CC BY-SA), AI Hub** | Large corpora, dictionary | various | — | Modu commercial terms unconfirmed [V-doc: `docs/languages/ko.md` §2.1] | — | Not used until terms are confirmed |

**Why this choice.** FrequencyWords is subtitle-based, so its order is close to what learners
hear in the feed, and its licence is in the allowed set with commercial use [V]. Its weaknesses are
that it counts eojeol (a stem with its particles and endings: 내가, 난 are among the top five forms
[V computed]), that part of OpenSubtitles Korean is translated rather than original speech [I],
and that it is 2018 data. Lemmatising with Kiwi fixes the first; the NIKL grades and, later, the
pool captions correct the other two.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side ranking** (`word_frequency` table) is use, not redistribution: no share-alike
  obligation arises from ordering lessons and feed items with FrequencyWords ranks.
- **A bundled rank file** derived from FrequencyWords (for offline mode) is Adapted Material: it
  ships under CC BY-SA 4.0, with attribution to Hermit Dave / FrequencyWords and OpenSubtitles,
  a link to the licence and a "modified (lemmatised, filtered)" note. Okiri's own glosses and
  example data stay in a **separate file** under Okiri's terms, so share-alike does not reach them.
- **The NIKL layer** (grades, ranks) may ship without share-alike; it needs the attribution in
  KOGL's format (agency, year, title, link, the KOGL type 1 mark) and no wording that implies NIKL
  endorses Okiri [V].
- **Credits entry** in About → Credits for FrequencyWords (CC BY-SA 4.0), NIKL (KOGL type 1),
  and, once confirmed, Leipzig (CC BY 4.0).
- **Recommendation** (unchanged from the interim plan, adapted): keep ranks server-side; if the
  offline mode needs a bundled list, build it from the NIKL layer first (no share-alike), and add
  FrequencyWords-derived ranks only as a separate CC BY-SA file.

## Build

1. **Download and pin** `ko_full.txt` (sha256 recorded at download; the 50k file's checksum is in
   the gate block).
2. **Normalise:** Unicode NFC; compatibility jamo mapped to conjoining jamo before analysis.
3. **Lemmatise with Kiwi** (Apache-2.0, server-side): lemma = Kiwi stem; verbs, adjectives and
   auxiliaries get -다 (가다 from any inflected form). Cross-check with MeCab-ko via
   `python-mecab-ko` (BSD-3-Clause) and mecab-ko-dic (Apache-2.0) [V-doc: `docs/languages/ko.md`
   S9; mecab-ko-dic licence I]. KoNLPy and soynlp (GPL-3.0) are not shipped [V-doc].
   **Caveat:** FrequencyWords rows are isolated eojeol, so Kiwi analyses them without sentence
   context; homographs are resolved by the analyser's default and are re-checked against the
   pool captions *(judgement)*.
4. **Noun + 하다 / 되다 / 시키다** are joined into one verb lemma (공부하다), and the noun is also
   counted on its own *(judgement)*; the NIKL list lists both kinds of entries.
5. **Grammar is not vocabulary:** particles (J*), endings (E*), the copula (VCP) and affixes (XS*,
   XP*) go to a separate grammar table that feeds the grammar concepts, not lemma ranks.
6. **Homographs:** merge the same form across VV/VA/VX tags into one lemma for ranking; keep sense
   distinctions (NIKL's numbered homonyms such as 가구03 / 가구04) in the gloss layer keyed to
   Standard Korean Dictionary sense numbers.
7. **Contractions and spoken forms** map to their full lemma for ranking (뭐 → 무엇, 거 → 것,
   근데 → 그런데, 그럼 → 그러면, 난 → 나) and keep the spoken form for display.
8. **Excluded from ranks:** Latin-script spans (SL), Hanja (SH), digits (SN), URLs and emoji;
   proper nouns (NNP) go to a separate names list; subtitle artefacts (credits, translator notes)
   are filtered by a stop list.
9. **Loanwords** in Hangul are ranked as Korean lemmas, tagged `loan`; non-standard loan spellings
   fold to the loanword-orthography form.
10. **Hand lists pinned** regardless of rank: both number systems, counters, honorific and humble
    verbs, kinship terms, greetings and set phrases (`docs/languages/ko.md` §2.2 [V-doc]).
11. **Level anchoring:** a lemma in NIKL grade A that ranks below 1,000 in FrequencyWords is pulled
    into the A1–A2 bands if it is a survival word; grade C items above rank 3,500 stay where the
    ranks put them *(judgement)*.

## Targets and bands

Cumulative lemma targets from the map (`docs/curriculum/ko.md`, Vocabulary targets; planning
numbers, not research findings [I]). Coverage figures are [V computed 2026-12-09] from
`ko_50k.txt` lemmatised with Kiwi 0.25.1 (content morphemes only, proper nouns excluded; 50,000
forms → 10,053 lemma types, 5,139,029 content tokens). Because the 50k file truncates the tail,
coverage at 6,000 and above is inflated; the full list will give lower figures.

| Level | Cumulative target | Rank band owned | Lemma coverage of content tokens at band end (50k list) | Source that leads |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | 85.9% | FrequencyWords ranks, cross-checked with NIKL grade A; survival words pinned |
| A2 | ~2,000 | 1,001–2,000 | 92.6% | FrequencyWords ranks plus NIKL grades A–B |
| B1 | ~3,500 | 2,001–3,500 | 96.4% | FrequencyWords ranks plus NIKL grades B–C |
| B2 | ~6,000 | 3,501–6,000 | 98.7% (inflated) | FrequencyWords ranks; NIKL grade C as a check |
| C1 | ~9,000+ | 6,001–9,000 | 99.8% (inflated) | FrequencyWords full list, then pool captions; Leipzig only once confirmed |
| C2 | ~12,000+ | 9,001–12,000 | 100% (artefact of the 50k cut) | Pool captions and the full list, filtered for literary and rare items |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ko.bandEdges`: 1,000,
2,000, 3,500, 6,000, 9,000, 12,000 (cumulative lemma ranks), matching the map's targets
*(judgement)*. No ko config exists yet (runtime gate R1–R2), so nothing is set in code by this
file.

## Lessons and feed

- **Vocabulary concepts draw from bands by level:** the A1 vocabulary concepts (`everyday-vocab`,
  `two-number-systems`, `numbers-time`, `family-vocab` … `common-verbs`) from ranks 1–1,000 plus
  the hand lists; the A2 thematic sets from 1,001–2,000; B1 (`work-and-study-vocab`,
  `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `sino-korean-roots`,
  `mimetic-words`) from 2,001–3,500; B2 topic sets (`news-and-media-vocab` …
  `arts-culture-vocab`, `word-building`) from 3,501–6,000; C1–C2 sets from 6,001–12,000, with the
  recognition-only sets (`neologisms-and-abbreviations`, `hanja-in-headlines-recognition`)
  attested in captions or a cited source. Each concept's own band note is in its notes entry
  (`notes/ko.md`, Teach and prove).
- **Within a set,** the most frequent lemmas come first; a lemma enters a lesson only when its
  rank is inside or below the learner's current band, except pinned survival words.
- **Feed:** clips are ranked by the share of their lemmas inside the learner's known band;
  lemmas above the band are pre-taught (at most three per clip) or tapped (tap-to-learn shows the
  lemma, the pronunciation spelling and the gloss) *(judgement)*, as in
  `vocabulary-frequency-plan.md` [V-doc].
- **Tap-to-learn works on morphemes** from Kiwi, never on space-separated eojeol
  (`docs/languages/ko.md` §E [V-doc]).

## Checks

- **Coverage** [V computed 2026-12-09, `ko_50k.txt`, Kiwi 0.25.1]: top 1,000 / 2,000 / 3,500
  lemmas cover 85.9% / 92.6% / 96.4% of content tokens; the same thresholds of raw eojeol forms
  cover only 53.9% / 62.7% / 69.6% of tokens, which is why lemmatisation is required. The top
  lemmas are 하다, 나, 있다, 거, 되다, 말, 우리, 보다, 너, 것.
- **Known data problems:** (1) translated subtitles: 당신 ranks in the top 20 lemmas [V computed],
  far above its use in natural speech, where it is avoided (`address-terms-and-titles`) [I]; such
  translationese items are demoted by hand, and the pool captions correct them over time. (2)
  Context-free lemmatisation of isolated forms (Build step 3). (3) 2018 data: newer loans and
  internet vocabulary come from the pool captions. (4) Upstream text: the CC BY-SA 4.0 grant is
  the FrequencyWords repository's; the OpenSubtitles corpus it counts carries no formal licence
  of its own (`vocabulary-frequency-plan.md`, OPUS row, *inferred* there) [V-doc]. Okiri uses
  counts only, never the subtitle text.
- **Interim cross-check (author pass, 9 Dec 2026)** [V computed from the Leipzig
  `kor_news_2022_10K` sample with Kiwi]: 169,144 content tokens, 19,907 lemma types; 82.8% of NIKL
  grade A words occur in the sample, but only 27.4% are in its top 1,000: news ranks are a poor
  guide to A1–A2 spoken vocabulary. This is why written news does not lead the lower bands.
- **To do at build time:** overlap of the FrequencyWords top 1,000 lemmas with NIKL grade A
  (expected to be much higher than the news sample's 27.4%; not yet computed); a hand review of the
  top 2,000 for subtitle artefacts.
- **What would clear Leipzig:** a readable copy of `https://wortschatz-leipzig.de/usage` (a browser
  session or an email to `wort@informatik.uni-leipzig.de`, the contact in the API description
  [V]) confirming CC BY 4.0 for the downloadable Korean corpora (review log D17).

## Sources read

- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
  [V, 9 Dec 2026, migration]; `ko_50k.txt` downloaded the same day [V computed]; `ko_full.txt`
  HTTP 200 [V].
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V, 9 Dec 2026].
- NIKL learner vocabulary list pages: https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70
  [V, re-read 9 Dec 2026] and https://www.korean.go.kr/front/etcData/etcDataView.do?mn_id=46&etc_seq=71
  [V, author pass 9 Dec 2026]; the list itself [V computed, author pass].
- KOGL type 1 terms: https://www.kogl.or.kr/info/licenseType1.do [V, re-read 9 Dec 2026].
- Leipzig API description https://api.wortschatz-leipzig.de/ws/v3/api-docs [V, author pass];
  usage and download pages behind an anti-bot challenge (not read).
- wordfreq README [V, author pass]; Kiwi LICENSE https://raw.githubusercontent.com/bab2min/Kiwi/main/LICENSE
  [V, author pass]; kiwipiepy 0.25.1 and kiwipiepy_model 0.25.0 dist-info metadata [V, re-read
  in the migration].
- Okiri documents [V-doc]: `docs/languages/ko.md` (§2, §E, S9), `docs/vocabulary-frequency-plan.md`
  §1.2, §1.3, §3.7, `docs/curriculum/ko.md`.

**Method.** Downloads went into a private scratch folder, were treated as untrusted data and
parsed with `python3 -I`; Kiwi was installed into that folder. Nothing in the repository depends on
them.
