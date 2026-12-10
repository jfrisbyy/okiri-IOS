# Hindi (hi): frequency vocabulary plan

```gate
language: hi
primary_source: wordfreq 3.1.1 (Robyn Speer), Hindi list `hi` (Wikipedia, web, Twitter, Reddit), used server-side through the library
primary_url: https://github.com/rspeer/wordfreq
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (the wordfreq README "License" section at https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md and the CC BY-SA 4.0 legal code, both re-read with curl in the migration session)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own rule-based suffix stripper and Okiri-authored lexicon (okiri-own); Indic NLP Library 0.92 (MIT) for normalisation and tokenisation
version_pin: wordfreq 3.1.1 (PyPI, licence field Apache-2.0 for the code); README fetched 2026-12-09, sha256 prefix 0f1db058e1df2e6b
code_licence: Apache-2.0 (the wordfreq library; the data files are CC BY-SA 4.0)
```

**Status:** 9 December 2026 (session 8, languages B). Migrated to `docs/languages/STANDARD.md`
§2.4 from the old `notes/hi.md` §4, which both AI reviewers saw (Reviewer B re-checked every
licence at the source; findings B11 and B12 changed it). The licence was **re-read today in the
migration** [V]: the wordfreq README "License" section ("it includes data files that may be
redistributed under a Creative Commons Attribution-ShareAlike 4.0 license"), the CSV question
("No. The CSV format does not have any space for attribution or license information, and
therefore does not follow the CC-By-SA license"), the Hindi row of the language table, the
README's note that "the data is unlikely to be updated again", the PyPI licence field of
`wordfreq` 3.1.1 (Apache-2.0) and `LICENSE.txt` (Apache License 2.0, "Copyright 2022 Robyn
Speer"), and the CC BY-SA 4.0 legal code §2(a)(1) ("reproduce and Share the Licensed Material,
in whole or in part; and produce, reproduce, and Share Adapted Material"), §3(b) and §4. CC BY-SA
4.0 has no NonCommercial or NoDerivatives term, so **the interim primary passes the licence rule
unchanged**; no change of primary was needed. AI only: no lawyer has reviewed this plan.

**Evidence.** [V] read at the source on 9 December 2026 (by the author, Reviewer B or the
migration, as stated); [V computed] computed that day with wordfreq 3.1.1 or the downloaded file
named; [V-doc] from an Okiri document; [I] unchecked.

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **wordfreq 3.1.1, `hi`** | Word-form frequencies (Zipf), via the library | Wikipedia, web, Twitter, Reddit; no subtitles, no news (README table, Hindi row) [V] | 26,604 forms; 23,914 Devanagari-only (97.5% of the mass) [V computed] | Data CC BY-SA 4.0; code Apache-2.0 [V wordfreq README, raw.githubusercontent.com/rspeer/wordfreq/master/README.md, read 2026-12-09; PyPI licence field, pypi.org/project/wordfreq/3.1.1/, read 2026-12-09] | [V] | **primary** (server-side only, interim) |
| IndicVoices, Hindi transcripts (AI4Bharat) | Spoken transcripts: extempore and conversational speech | 445,160 train and 5,530 validation utterances in the `hindi` config [V, Hugging Face API] | as left | Card metadata `cc-by-4.0` [V]; dataset gated, card and gate terms returned HTTP 401, **not read** [V] | [V] metadata only | companion, planned spoken primary once the gate terms are read (owner row O6) |
| FrequencyWords `hi` 2018 (Hermit Dave, from OPUS OpenSubtitles 2018) | Subtitle word-form counts | OpenSubtitles 2018 | 21,309 forms, 738,357 tokens (danda counted as a token) [V computed] | README: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE MIT [V]; upstream subtitle rights unclear (brief §2.1 [V-doc]) | [V] | cross-check internal (flags conversational words wordfreq under-ranks); never the sole source of a shipped rank |
| Okiri pool captions and Scribe transcripts | Spoken counts from the feed | Okiri's own clip pool | grows over time | okiri-own counts; transcript storage terms open (`backend-clip-pool.md`) [V-doc] | planned | long-term spoken primary once ≥ 3M words (brief §2.1 [V-doc]) |
| Shrutilipi (AIR news transcripts) | News-register spoken text | All India Radio news | not measured | Hugging Face tag `cc-by-4.0`, gated [V] | metadata only | companion for B2 news bands once the terms are read |
| Sangraha (cleaned web text) | Written web text | Web | not measured | Hugging Face tag `cc-by-4.0`, not gated [V] | metadata only | companion for C1–C2 written ranks; never the A-level spine |
| Leipzig Corpora Collection, Hindi (news, Wikipedia, mixed, web, 10K samples) | Sentence corpora with frequency lists | News and web | 10K-sentence archives answer HTTP 200 [V] | API description declares CC BY 4.0 [V]; the terms page `https://wortschatz-leipzig.de/usage` returned an anti-bot page, **not read** [V] | unverified | rejected until the terms page is read (owner row O6) |
| UD Hindi HDTB; Stanza Hindi model | Lemmas and tags for evaluation | Hindi treebank | — | README "License: CC BY-NC-SA 4.0" [V]; Stanza 1.15.1 Apache 2.0 and `stanfordnlp/stanza-hi` tagged Apache-2.0 [V] | [V] | cross-check internal, evaluation only; never shipped or trained on (owner row O7) |

**Why wordfreq is the primary** *(judgement)*: it is the only large Hindi list whose licence was
read at the source and allows commercial use. Its weaknesses: written and social register (no
film or speech), frozen ("unlikely to be updated again" [V]), word forms not lemmas, and the
author's request not to flatten it to CSV. It is therefore used **server-side only** as the
interim ranking spine and replaced by a spoken source as soon as one clears.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side ranks** (Supabase `word_frequency`; clients get "teach these next"): nothing to
  release; credit wordfreq (Robyn Speer) and its sources in About → Credits as good practice.
  Confidence: high for copyright; **medium** for database-style sharing if client payloads
  exposed ranks in bulk (CC BY-SA 4.0 §4 treats a substantial extract of a database as Adapted
  Material when included in one's own database [V, legal code re-read 9 Dec 2026]). So payloads
  carry per-clip bands and "next words" only, never rank lists.
- **The server table and the author's request.** Loading wordfreq into a server table is
  internal use, which CC BY-SA does not restrict (it governs sharing). The README's "No" to CSV
  conversion is the author's statement of how the licence applies to a flattened copy [V]; Okiri
  honours it by never exporting or publishing the table.
- **A rank-and-lemma file bundled in the app** derived from wordfreq or FrequencyWords would be
  Adapted Material under CC BY-SA 4.0: that file, and only that file, would have to be released
  under CC BY-SA 4.0 with credit, version, a modification note, a licence link and a DRM-free
  public copy (§3(a)–(b) [V]). **Decision** *(judgement)*: do not bundle a wordfreq-derived file.
  If an offline file is needed, derive it from IndicVoices (CC BY 4.0: attribution, no
  share-alike) once its gate terms are read.
- **Glosses** are kept in a separate file keyed by lemma, so they are not Adapted Material of the
  list. Lesson content, app code, backend, clip-pool measurements and user data are not
  affected.
- **Credits entry:** "Word frequencies: wordfreq by Robyn Speer (CC BY-SA 4.0); the Hindi list
  draws on Wikipedia, web text, Twitter and Reddit" (the README language table, Hindi row [V,
  re-read 9 Dec 2026 by reviewer C]). The README's full credits list (Google Books Ngrams, the
  Leeds Internet Corpus, Wikipedia, ParaCrawl, OPUS OpenSubtitles 2018 and the SUBTLEX lists,
  whose permission asks that work derived from wordfreq credit the SUBTLEX authors) is reproduced
  with it in About → Credits [V]; OpenSubtitles is not a source of the Hindi list.

## Build

1. **Normalisation** (Indic NLP Library 0.92, MIT on PyPI [V]): Unicode NFC; remove ZWJ and
   ZWNJ; drop danda (।, ॥) and punctuation tokens.
2. **Nukta:** strip U+093C for counting **except after ड and ढ** (`non-latin-foundation.md` §7.2
   [V-doc]); display keeps the nukta where the standard writes it. The flap is not optional:
   पढना without the dot is a rare misspelling of पढ़ना (about a tenth as frequent) [V computed].
3. **Nasals:** chandrabindu folded to anusvara, and a half-nasal before a consonant folded to
   anusvara (हिन्दी → हिंदी) for counting; display follows the Central Hindi Directorate
   standard.
4. **Variant spellings** from a reviewed table merged before ranking: जरूर (no nukta) is about
   twice as frequent as ज़रूर; हिन्दी and हिंदी are almost equal; गए is about four times गये; लिए
   about twelve times लिये [V computed, wordfreq 3.1.1].
5. **English spans:** Latin-letter tokens (1.72% of the mass [V computed]) excluded from the Hindi
   count and tagged as English; English words written in Devanagari (स्टेशन) counted as Hindi
   loans but flagged so they do not crowd out native words in A1 targets *(judgement)*. A
   word-level language-ID tagger is trained or checked on COMI-LINGUA (Hindi-English code-mixed,
   CC BY 4.0 per its paper [V-doc: `docs/languages/hi.md` §2.1 row 7]); the dataset terms are
   unread, so it is used for training and testing the tagger only (owner row O6).
6. **Digits** (Western and Devanagari, 0.42% of the mass [V computed]) excluded; numbers come
   from the pinned number lists.
7. **Lemmatisation:** Okiri's own rule-based suffix stripper plus an Okiri-authored lexicon
   (brief §E.1 [V-doc]), no third-party licence. Nouns under the direct singular; adjectives under
   the masculine singular; verbs under the infinitive (participles, perfectives, subjunctive and
   future forms too); irregular perfectives (गया, किया, दिया, लिया, हुआ) by table; fused pronoun
   forms (मुझे, उसे, उन्हें, मैंने) under their pronoun; causative pairs as separate lemmas linked as
   one learning item; conjunct verbs (noun + करना/होना) and compound postpositions (के लिए, के बाद)
   as multiword units. Stanza Hindi is used for evaluation only (its treebank is CC BY-NC-SA).
8. **Proper names** (people, parties, places such as मोदी, कांग्रेस, which reach wordfreq's top
   200 [V computed]) excluded from teaching ranks and kept for a reading set.
9. **Hand-pinned lists:** postpositions, auxiliaries, pronouns and their fused forms, the A1
   connectors और, लेकिन, या, numbers 1–100 and the fraction words, lakh and crore, greetings
   (brief §2.2 [V-doc]); the top of wordfreq confirms them (के, है, में, की, से, और, को, का, हैं, पर)
   [V computed].
10. **Romanised input** is not counted; IndicXlit (`ai4bharat-transliteration` 1.1.3, MIT [V])
    converts it for feedback, with its Aksharantar training-data licence still open ("cc" only on
    Hugging Face [V]; owner row O6).
11. **Version pin:** wordfreq 3.1.1 from PyPI; the build records the package version and the
    sha256 of the loaded `hi` data file in the server table's metadata.

## Targets and bands

Cumulative receptive lemma targets from the map (§ Vocabulary targets): ~1,000 / 2,000 / 3,000 /
5,000 / 7,500+ / 10,000+, lower than the default 1k/2k/3k/5k/8k/12k above B2 because much
higher-register everyday vocabulary is English inside Hinglish and English spans are not counted
*(judgement)*.

| Level | Cumulative target | Rank band taught | Form coverage at the band's end, wordfreq `hi` Devanagari forms [V computed] | Note |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000, plus pinned function words, numbers to 100 and the script-track words | 76.2% | topic sets may go off-band, flagged |
| A2 | ~2,000 | 1,001–2,000 | 83.6% | lakh/crore and festival words pinned |
| B1 | ~3,000 | 2,001–3,000 | 87.5% | register doublets add Sanskrit-derived members off-band |
| B2 | ~5,000 | 3,001–5,000 | 91.9% | news words from Shrutilipi once cleared |
| C1 | ~7,500+ | 5,001–7,500 | 94.7% | academic and Urdu poetic words off-band |
| C2 | ~10,000+ | 7,501–10,000+ | 96.5% at 10,000 forms | wordfreq's 23,914 Devanagari forms yield fewer lemmas than 10,000 plus a tail [I]; C2 needs Sangraha or Leipzig |

Coverage is over forms measured inside the list (its long tail is cut), so it is overstated;
lemma coverage will be higher at each rank because Hindi inflects [V computed for the form
figures; I for the lemma claim].

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.hi.bandEdges`:
`[1000, 2000, 3000, 5000, 7500, 10000]` *(judgement)*, matching the targets. Neither config exists
yet for hi (runtime gate R1, R2); the edges are set there when hi is wired behind the gate.

## Lessons and feed

- **Vocabulary concepts and their bands** (map § Implementation list): A1 `everyday-vocab` takes
  ~400 lemmas from ranks 1–1,000 after the topic sets; the other A1 topic sets (`family-vocab`,
  `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`,
  `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`,
  `common-adjectives`, `common-verbs`) draw from ranks 1–1,500 first, then add the
  low-frequency topic words the can-do needs, flagged off-band; `numbers-1-to-100`,
  `numbers-time` and A2 `large-numbers-lakh-crore` are pinned lists. A2 topic sets draw from
  1,001–2,000; B1 sets (including `confusable-verbs-hi`, all ranks ≤ 3,000 [I]) from
  2,001–3,000; B2 sets from 3,001–5,000 with the news companion; C1–C2 lexis
  (`tatsama-word-formation`, `academic-lexicon`, `urdu-poetic-register`,
  `rare-and-literary-lexicon`) from 5,001 up and off-band.
- **Feed:** each clip gets a band from the share of its caption lemmas above the learner's
  current band; words above the band that a clip needs are pre-taught on a tap card; clips are
  ranked so the learner meets mostly known words plus a few next-band words (D4). English spans
  in captions are never counted as unknown Hindi words.
- **Spoken correction:** until the spoken primary clears, FrequencyWords flags conversational
  words (pronouns तुम, interjections) that wordfreq under-ranks; those may be promoted by hand
  into A1–A2 targets, recorded in the pinned list *(judgement)*.

## Checks

- **Overlap** [V computed]: 626 of FrequencyWords' top 1,000 Devanagari forms are in wordfreq's
  top 1,000, and 65 of the top 100.
- **Script shares** [V computed]: Devanagari-only forms 97.5% of the mass; Latin 1.72%; digits
  0.42%.
- **Known data problems:** spelling variants split frequencies (Build step 4); proper names in
  the top 200 (step 8); no spoken register in the primary; the list is frozen; FrequencyWords
  counts the danda as a token; `hi_50k.txt` returned HTTP 404 (only `hi_full.txt` exists for 2018)
  [V].
- **Still to run** (owner row O6): the lemma yield of the stripper on the top 10,000 forms; a
  spoken-versus-written comparison once IndicVoices clears.
- **Licence re-check:** wordfreq README and the CC BY-SA 4.0 legal code re-read 9 Dec 2026 [V];
  FrequencyWords README and LICENSE, UD Hindi HDTB README, the Leipzig API description, the
  Hugging Face metadata and the PyPI fields read 9 Dec 2026 by the author and Reviewer B [V].

**Sources read** (9 December 2026) [V]: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md;
https://raw.githubusercontent.com/rspeer/wordfreq/master/LICENSE.txt; https://pypi.org/pypi/wordfreq/json;
https://creativecommons.org/licenses/by-sa/4.0/legalcode.en;
https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md and `LICENSE`;
https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hi/hi_full.txt;
https://raw.githubusercontent.com/UniversalDependencies/UD_Hindi-HDTB/master/README.md;
https://api.wortschatz-leipzig.de/ws/v3/api-docs; https://huggingface.co/api/datasets/ai4bharat/IndicVoices
(and Shrutilipi, sangraha, Aksharantar); https://huggingface.co/api/models/stanfordnlp/stanza-hi;
PyPI JSON for `indic-nlp-library`, `stanza`, `indic-transliteration`, `ai4bharat-transliteration`.
