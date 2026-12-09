# Arabic (ar): frequency vocabulary plan

```gate
language: ar
primary_source: MASC (Massive Arabic Speech Corpus, Hugging Face pain/MASC; 1,000 h from 700+ YouTube channels with their subtitles), filtered to Egyptian segments by dialect ID and counted by Okiri: the Egyptian spoken list, which leads A1–B1; interim primary until Okiri pool captions reach about 3M Egyptian words (then okiri-own)
primary_url: https://huggingface.co/datasets/pain/MASC
primary_licence: CC-BY-4.0
licence_url: https://creativecommons.org/licenses/by/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY 4.0 legal code re-read with curl, HTTP 200; MASC API record tag license:cc-by-4.0 and card front matter re-read the same day)
commercial_use: yes
share_alike: no
lemmatised: no
lemmatiser: CAMeL Tools 1.6.0 (MIT) for clitic segmentation, lemma and dialect ID, with the calima-egy-r13 and calima-msa-r13 morphology databases (GPL-2.0, server-side only)
version_pin: pain/MASC commit 99bfbcb394b70e43d6f4ff21a9f61496808b3574 (lastModified 2023-06-12) [V]
companion_source: FineWeb-2 arb_Arab (HuggingFaceFW/fineweb-2; ODC-By 1.0 plus the Common Crawl Terms of Use) for the MSA print list, which leads from B2; ODC-By 1.0 is not in the standard's allowed set (owner row OW13)
```

**Status:** migrated on 9 December 2026 (session 8, languages B) from the interim notes
(`docs/curriculum/notes/ar.md` §4 "Frequency vocabulary plan" and the frequency sources of its §6)
to `docs/languages/STANDARD.md` §2.4. The plan was written by the author, re-read at the source by
reviewer B (FineWeb-2 card, ODC-By 1.0, Common Crawl ToU) and restructured by the resolver
(finding B5: speech first for the Egyptian list). **AI only.** Nothing here is legal advice.

**Which primary, and why it changed in the migration.** The interim plan had two primaries, one
per track: **MASC** (Egyptian segments) for the Egyptian spoken list, and **FineWeb-2 `arb_Arab`**
(ODC-By 1.0) for the MSA print list. The standard's gate takes one primary, whose licence must be
in the allowed set (`STANDARD.md` §2.4). **ODC-By 1.0 is not in that set** (it allows commercial
use and has no share-alike or NoDerivatives term [V: licence text re-read today], but it is not
listed), so the MSA primary **fails the rule as written**. The gate primary is therefore **MASC
(CC BY 4.0)**, which clears it: commercial use allowed, no share-alike. This matches the readiness
brief's "real speech first" [V-doc `docs/languages/ar.md` §2 and §2.1], and the Egyptian list
leads A1–B1, where most vocabulary is taught. FineWeb-2 `arb_Arab` stays the **MSA companion**;
whether the standard should add `odc-by-1.0` to its allowed set is an owner decision (owner row
OW13, the same question `frequency/am.md` raises). If it does not, the MSA list is rebuilt from a
clearing source: the Hindawi public-domain / CC BY 4.0 book corpus [V-doc
`content-sources/by-language/asian.md` §5] or Leipzig's Arabic news corpora (CC BY 4.0 declared,
usage page unread) (§ Sources).

**Evidence tags.** [V] read today at the named URL (9 December 2026 unless dated otherwise);
[V computed] computed from a named file; [V-doc] another Okiri document; [I] unchecked;
*(judgement)* a policy choice.

## Sources

**Read again today in the migration** (curl, 9 December 2026) [V]:
- **CC BY 4.0 legal code** (https://creativecommons.org/licenses/by/4.0/legalcode.en, HTTP 200):
  §2(a)(1) grants a licence to "reproduce and Share the Licensed Material, in whole or in part;
  and produce, reproduce, and Share Adapted Material"; §3(a)(1) "If You Share the Licensed
  Material (including in modified form), You must: retain the following if it is supplied by the
  Licensor … identification of the creator(s) … a copyright notice; a notice that refers to this
  Public License …"; §4 covers Sui Generis Database Rights. No NonCommercial or NoDerivatives term.
- **MASC API record** (https://huggingface.co/api/datasets/pain/MASC, HTTP 200): tag
  `license:cc-by-4.0`; `"gated": false` today; sha `99bfbcb3…`; lastModified 2023-06-12. **Card
  front matter** (https://huggingface.co/datasets/pain/MASC/raw/main/README.md): `license: -
  cc-by-4.0`, and an `extra_gated_prompt`: "you also agree to not attempt to determine the
  identity of speakers in the MASC dataset" (an access term, not a use restriction on counts).
  Summary: "1,000 hours of speech … crawled from over 700 YouTube channels", "multi-regional,
  multi-genre, and multi-dialect".
- **ODC-By 1.0** (https://opendatacommons.org/licenses/by/1-0/, HTTP 200): §4.2 Notices ("If You
  Publicly Convey this Database, any Derivative Database … You must: a. Do so only under the
  terms of this License; b. Include a copy of this License or its Uniform Resource Identifier
  …") and §4.3 ("Creating and Using a Produced Work does not require the notice in Section 4.2.
  However, if you Publicly Use a Produced Work, You must include a notice …").
- **Re-read with WebFetch on 2026-12-09 (second read, evidence pass)** [V]: the CC BY 4.0 legal
  code (§2(a)(1) grant incl. Adapted Material, §3(a)(1)(A)(B) attribution and indication of
  modification, §4 database rights, no NC or ND term); the MASC card at
  https://huggingface.co/datasets/pain/MASC (licence cc-by-4.0, "1,000 hours of speech sampled at
  16 kHz and crawled from over 700 YouTube channels", "multi-regional, multi-genre, and
  multi-dialect"; the rendered page shows no gating prompt and a leftover template title "Dataset
  Card for Common Voice Corpus 11.0", but the raw README front matter carries the
  `extra_gated_prompt` quoted above); the API record (sha 99bfbcb3…, lastModified
  2023-06-12T19:48:45Z, `gated: false`, `license:cc-by-4.0`); ODC-By 1.0 (§3.1 "explicitly include
  commercial use", no share-alike or non-derivative term, §4.2, §4.3); the FineWeb-2 API record
  (`license:odc-by`, lastModified 2025-10-27, `gated: false`); the Common Crawl Terms of Use
  (https://commoncrawl.org/terms-of-use: names no open licence for the dataset, grants a limited
  non-transferable licence, says crawled content may carry its owners' separate terms, and
  carries an indemnification clause that expressly mentions AI use), which supports keeping
  FineWeb-2 as a companion and the lawyer check (OW2).
- **FineWeb-2 API record** (https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2, HTTP 200):
  tag `license:odc-by`, lastModified 2025-10-27.

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **MASC** (`pain/MASC`), Egyptian segments by dialect ID | Spoken-media word counts for the Egyptian list | YouTube speech and subtitles, multi-dialect | 1,000 h, 700+ channels [V] | CC BY 4.0 [V] | licence re-read today [V]; chain of title: the CC BY is the compilers' licence for the dataset [I], so counts only | **primary** (Egyptian list, A1–B1) |
| **Okiri pool captions** | Egyptian ranks from Okiri's own clip pool | Okiri captions | grows; main signal at ~3M Egyptian words [V-doc `languages/ar.md` §2.1] | okiri-own (counts, server-side) | planned | successor primary for the Egyptian list |
| **FineWeb-2 `arb_Arab`** | MSA print ranks | Common Crawl web text | 32,812,858,120 words, 61,977,525 documents, 293.59 GB [V, card table, interim read] | ODC-By 1.0 plus Common Crawl ToU [V] | not in the allowed set (OW13) | **companion** (MSA list, from B2) |
| **FineWeb-2 `arz_Arab`** | Written Egyptian (chat and social register) | Common Crawl web text | 345,040,810 words, 853,290 documents, 2.92 GB [V, interim read] | ODC-By 1.0 [V] | MSA-heavy (§ Checks) | companion, dialect-ID filtered, register checks only |
| ArzEn-MultiGenre (`HeshamHaroon/ArzEn-MultiGenre`) | Song lyrics, novels, TV subtitles | Egyptian with English | — | CC BY 4.0 tag [V, interim read] | chain-of-title caveat as MASC | cross-check internal (register profile) |
| Leipzig Corpora Collection (`ara_news_2022_*`, `ara-eg_web_2015_10K`, `arz_wikipedia_*`) | MSA news and Egypt-domain web ranks | news, web, Wikipedia | 10K–1M sentences | CC BY 4.0 declared in the API description [V, interim read]; usage page behind an anti-bot challenge, **not read** | cross-check internal; clearing MSA fallback once the usage page is read |
| Hindawi book corpus | MSA literary and non-fiction ranks | 1,745 books | — | public domain / CC BY 4.0 [V-doc `content-sources/by-language/asian.md` §5] | named | clearing MSA fallback (OW13) |
| FrequencyWords `ar_50k` (hermitdave) | Subtitle word forms | OpenSubtitles 2018 | 140,569,571 tokens counted [V computed, interim] | MIT code, CC BY-SA 4.0 content [V, interim read] | dubbing MSA, not Egyptian | cross-check internal only |
| wordfreq `ar` | Blended forms | web, Wikipedia, subtitles | — | CC BY-SA 4.0 [V, interim read]; "unlikely to be updated" | not used | rejected |
| FineWeb2-Egyptian-Arabic (`Omartificial-Intelligence-Space/…`) | Pre-cleaned `arz_Arab` | as `arz_Arab` | — | ODC-By tag [V, interim read] | — | optional copy of the companion |
| QASR (CC BY-NC 2.0), SADA 2022 (CC BY-NC-SA 4.0), UD Arabic PADT (CC BY-NC-SA 3.0), LDC CALLHOME (paid), Buckwalter & Parkinson *Frequency Dictionary of Arabic* (copyright) | — | — | — | NC, paid or copyright [V-doc `languages/ar.md` §2.1] | — | rejected for shipped data (the dictionary as a hand cross-check only) |

**Reason for the choice.** Speech first for the Egyptian track (the brief; reviewer B5), from the
only spoken Egyptian-bearing source checked whose licence allows commercial use without
share-alike; print for the MSA track, from the largest MSA source whose licence text was read in
full. The resolver's per-track split is kept; only the label "primary" moved to the source that
clears the standard's licence rule.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **MASC (CC BY 4.0), primary.** Okiri derives counts (facts) server-side and ships no MASC audio
  or text. A rank table held server-side and used to order teaching is not Shared. If a derived
  rank file is **bundled in the app** (Shared Adapted Material, or a database under §4), §3(a)
  requires attribution: the creators' identification as supplied, a notice that refers to CC BY
  4.0 with its URI, and an indication of modification [V: legal code]. No share-alike: lessons,
  glosses and the app carry no licence obligation. Credits entry: "Word frequencies derived in
  part from MASC (Massive Arabic Speech Corpus), CC BY 4.0." The gating prompt (no attempt to
  identify speakers) is honoured: no speaker-level data is stored.
- **FineWeb-2 (ODC-By 1.0), companion.** A server-side rank table is a Produced Work; nothing must
  be released. If ranks or lesson orderings are shown publicly, §4.3 asks for a notice such as
  "Contains information from FineWeb-2, which is made available under the ODC Attribution
  License"; a bundled derived rank file (publicly conveyed Derivative Database) must be conveyed
  under ODC-By with the licence URI and notices kept (§4.2) [V: licence text]. Common Crawl's
  Terms of Use apply to the crawled content; Okiri uses counts, never the text *(judgement; a
  lawyer to confirm, OW2)*.
- **Glosses** live in a separate file keyed by lemma, so no source licence reaches them
  (`vocabulary-frequency-plan.md` §1.2 pattern [V-doc]).
- **CC BY-SA cross-checks** (FrequencyWords, wordfreq) never feed a shipped file.
- **CAMeL Tools** is MIT [V, PyPI metadata, interim read]; the calima-msa-r13 and calima-egy-r13
  databases are GPL-2.0 [V, interim read] and run **server-side only**, so nothing from them ships
  *(judgement; lawyer to confirm, OW2)*; the rank table holds Okiri's own lemma ids.

## Build

- **Segmentation and lemmas:** CAMeL Tools 1.6.0 (MIT) for clitic segmentation, morphological
  analysis, lemma, root and pattern, and dialect ID; CAMeLBERT (Apache-2.0) for disambiguation
  [V-doc `languages/ar.md` S12]. Not used: Farasa (research only [I]), Stanza Arabic (UD PADT,
  CC BY-NC-SA) [V-doc].
- **Normalisation before counting** (mirrored in grading, `languages/ar.md` §E.3 [V-doc]):
  - Unicode NFC for storage, NFKC for comparison; remove tatweel, bidi controls (RLM, LRM, ALM),
    ZWJ/ZWNJ.
  - Harakat stripped for counting; the vowelled form stored per lemma for display.
  - Alef forms أ إ آ ٱ → ا for matching; final ى ↔ ي and ة ↔ ه folded for matching only; the
    standard spelling kept as the display form.
  - Persian/Urdu look-alike code points (ی ک ھ) mapped to Arabic.
  - Digits: Arabic-Indic, Extended Arabic-Indic and Western equal; numbers excluded from ranks.
  - Clitics split (و + ب + ال + noun; verb + object suffixes) and counted as grammar tokens, not
    lemmas.
  - Egyptian spelling variants (ده/دا, إيه/ايه, هـ/ح future) mapped to one house form (owner row
    OW9).
  - Arabizi in Egyptian text converted to Arabic script or excluded; English spans in Latin
    letters excluded; English loans in Arabic letters kept and tagged as loans.
  - Per-segment track tag (Egyptian, MSA, mixed) from dialect ID; mixed segments counted to both
    lists at half weight *(judgement)*; the dialect-ID threshold is set from a hand-checked
    sample (OW2).
  - Boilerplate removed by line-frequency filtering; documents dominated by Quranic quotation
    excluded from ranking *(judgement)*.
- **Hand-pinned lists:** numbers, pronouns, clitics, greetings, faith and occasion formulas,
  address terms (A1); big numbers, ordinals, loans (A2); admin form words (B1); proverbs and
  references (C1).
- **Version pin:** MASC commit `99bfbcb394b70e43d6f4ff21a9f61496808b3574` [V]; the FineWeb-2
  release used is pinned by its Hugging Face commit when the build runs.

## Targets and bands

Cumulative receptive lemma targets from the map (§ Vocabulary targets): ~900 / 2,000 / 3,500 /
5,500 / 8,000+ / 11,000+, close to the default because a learner needs two everyday vocabularies
where the tracks differ, though shared roots make the second cheaper *(judgement)*. Split per
track *(judgement)*; shared-root pairs count once:

| Level | Map target (cumulative) | Egyptian list ranks | MSA list ranks | Hand-pinned lists |
|---|---|---|---|---|
| A1 | ~900 | 1–700 | signs and menus ~200 (`signs-and-print-vocab-msa`) | numbers, pronouns, clitics, greetings, faith and occasion formulas, address terms |
| A2 | ~2,000 | 1–1,500 | 1–500, plus the top 300 `egy-msa-word-pairs` | big numbers, ordinals, loans |
| B1 | ~3,500 | 1–2,500 | 1–1,500 (`easy-news-vocab-msa`) | admin form words |
| B2 | ~5,500 | 1–3,000 | 1–3,000 (B2 news domains) | — |
| C1 | ~8,000+ | 1–4,000 plus attested idioms and proverbs | 1–6,000 (`academic-lexicon`) | proverbs, references |
| C2 | ~11,000+ | open | 6,000–10,000+ (`rare-and-literary-lexicon`) | — |

Below B1 the Egyptian list leads (MASC-Egyptian, then the pool captions, with filtered `arz_Arab`
as a supplement only); from B2 the MSA list leads (FineWeb-2 `arb_Arab`, or the clearing fallback
if OW13 goes the other way).

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ar.bandEdges`:
`[900, 2000, 3500, 5500, 8000, 11000]` *(judgement, proposed in the migration)*, matching the map's
cumulative targets over both lists. No ar config exists yet on device or server (runtime gate R1,
R2); the edges are set there when ar is wired behind the gate.

## Lessons and feed

- **Vocabulary concepts and their bands:** A1 `everyday-vocab` takes about 250 lemmas from
  Egyptian ranks 1–500; the other A1 topic sets draw from Egyptian ranks 1–700 first, then add the
  topic words the can-do needs, flagged off-band; `numbers-0-to-100`, `numbers-time` and A2
  `big-numbers-ordinals-fractions` are pinned lists; `signs-and-print-vocab-msa` is a pinned MSA
  print list. A2 sets draw from Egyptian 1–1,500 and `egy-msa-word-pairs` from the pair table; B1
  sets (including `confusable-verbs-egy`, Egyptian ranks 1–2,500 [I]) from Egyptian 1–2,500 and
  `easy-news-vocab-msa` from MSA 1–1,500; B2 domain sets from MSA 1–3,000; C1–C2 lexis
  (`academic-lexicon`, `synonym-precision`, `rare-and-literary-lexicon`) from MSA 3,000 up.
- **Link table:** pairs across the lists (`egy-msa-word-pairs`) raise the familiarity of the
  other member when one is known.
- **Feed:** each clip gets a band from the share of its caption lemmas above the learner's band,
  using the list of the clip's track (Egyptian clips the Egyptian list, MSA news the MSA list);
  words above the band that a clip needs are pre-taught on a tap card; clips are ranked so the
  learner meets mostly known words plus a few next-band words (D4).

## Checks

[V computed] in the interim session (9 December 2026) with a script that strips harakat and
tatweel, folds أ إ آ ٱ to ا, and counts Arabic-letter tokens (no clitic segmentation, so these are
**word forms**, not lemmas); "Egyptian markers" are 20 frequent Egyptian-only function words (ده,
دي, مش, عايز, إيه, بتاع, دلوقتي, إزاي, فين, كده, لسه, عشان …) and "MSA markers" 15 MSA-only ones
(هذا, هذه, الذي, ليس, سوف, لقد, ماذا, كيف, أين, الآن …), per 10,000 tokens:

| Sample | Tokens | Form types | Top 1,000 forms cover | Top 3,500 cover | Egyptian markers | MSA markers |
|---|---|---|---|---|---|---|
| FineWeb-2 `arz_Arab` test shard (5,736 docs) | 1,975,641 | 189,567 | 44.5% | 60.1% | 133.2 | 90.8 |
| Leipzig `ara_news_2022_10K` | 237,963 | 43,867 | 48.1% | 66.1% | 7.9 | 216.8 |
| Leipzig `ara-eg_web_2015_10K` (Egypt-domain web) | 208,520 | 40,987 | 47.1% | 65.5% | 8.6 | 195.8 |
| FrequencyWords `ar_50k` (counts) | 140,569,571 | 40,510 (capped list) | 65.0% | 78.6% | 4.3 | 617.1 |

What follows:
- **`arz_Arab` is Egyptian-leaning but mixed:** Egyptian markers are about 15 times the news rate,
  yet MSA markers are still frequent, so segment-level dialect ID must split it before counting.
- **Egypt-domain web is MSA:** an `.eg` domain filter is not a dialect filter.
- **FrequencyWords is subtitle MSA** (top forms include هل, ماذا, لقد, حسناً); the opposite of what
  the Egyptian speaking track needs.
- **Coverage figures are floors:** clitics make one lemma appear as many forms; 44–45% of news
  tokens begin with a clitic-like prefix [V computed, a rough prefix count].
- **Not yet computed:** MASC-Egyptian counts (the primary) and lemma coverage after segmentation;
  they are computed when the build runs (OW2).

**What would fully clear the plan** (owner row OW2): a lawyer's confirmation on counts from
Common Crawl text and server-side GPL use; Leipzig's usage page read by a person; the dialect-ID
threshold; MASC chain of title for counts; the owner's decision on `odc-by-1.0` (OW13).

**Sources read in the interim session (9 December 2026)** [V], kept for the record:
FineWeb-2 card and API record and the `arz_Arab` test shard; ODC-By 1.0; Common Crawl Terms of Use
(https://commoncrawl.org/terms-of-use); MASC API record and card; ArzEn-MultiGenre and
FineWeb2-Egyptian-Arabic API records; Leipzig API description
(https://api.wortschatz-leipzig.de/ws/v3/api-docs) and corpus downloads; FrequencyWords README,
LICENSE and `ar_50k.txt`; wordfreq README; CAMeL Tools on PyPI and its morphology database
documentation. Full URLs are in the interim notes' §6 (git history of
`docs/curriculum/notes/ar.md`).
