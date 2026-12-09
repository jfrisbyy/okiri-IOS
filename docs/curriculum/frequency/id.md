# Indonesian (id): frequency vocabulary plan

```gate
language: id
primary_source: FrequencyWords 2018 (OpenSubtitles 2018), content/2018/id/id_50k.txt (Hermit Dave)
primary_url: https://github.com/hermitdave/FrequencyWords
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section re-read with curl in the migration: "MIT License for code." / "CC-by-sa-4.0 for content."; CC BY-SA 4.0 legal code re-read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt the same day)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: nlp-id 0.1.24.0 (MIT, PyPI licence field read 2026-12-09 [V]) as lemmatiser of record, plus Okiri's own clitic splitter and pair-merge table; Stanza (Apache-2.0 code, models trained on CC BY-SA treebanks) only if the model-licence question is settled
version_pin: id_50k.txt from the master branch, MD5 6e15e6cb530ff762f72a1b069fe18b7f (downloaded 2026-12-09 by the author and again in the migration; same MD5), 50,000 lines
```

**Status.** Migrated on 9 December 2026 from the interim notes (`notes/id.md` §4) to
`docs/languages/STANDARD.md` §2.4. The plan is the author's and the resolver's, reviewed by the
two AI reviewers (`reviews/id.md`, findings A1, B12–B15). **Primary licence check (migration):**
the FrequencyWords README was re-read today with curl, and its "License" section still reads
"MIT License for code." / "CC-by-sa-4.0 for content." [V, 2026-12-09]. CC BY-SA 4.0 is in the
allowed set and permits commercial use, so the interim primary passes the licence rule and is
kept. `id_50k.txt` was downloaded again today and its MD5 matches the author's
(`6e15e6cb530ff762f72a1b069fe18b7f`) [V computed].

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords** `id_50k.txt` (Hermit Dave) | Word forms with counts, lower case, not lemmatised | OPUS OpenSubtitles 2018 (translated film and TV subtitles) | 50,000 forms; 54,684,802 tokens in the list [V computed] | CC BY-SA 4.0 for content, MIT for code (README, re-read 2026-12-09) | [V] | **Primary** |
| **wordfreq** `id` (Robyn Speer) | Word frequencies through the library | Wikipedia, subtitles, Twitter (3 sources for Indonesian) [V] | No "Large" Indonesian list; small list covers words seen at least once per million [V-doc: reviewer B, 9 Dec 2026] | Data CC BY-SA 4.0, code Apache-2.0 (README read 9 Dec 2026) [V]; the author asks that the data not be converted to CSV and says it is "unlikely to be updated again" [V] | [V] | **Companion** and cross-check, queried on the server; never exported to CSV; not a C2 fallback (reviewer B14) |
| **Okiri pool captions** | Okiri's own counts from transcripts | Okiri's clip pool | Target ~3M tokens (brief) | okiri-own; storing transcripts needs the terms review in `backend-clip-pool.md` [V-doc: brief §2.1] | [V-doc] | **Companion:** re-ranking source for the colloquial layer once large enough |
| **Leipzig Corpora Collection** `ind_news_2022_10K` | Sentences and counts | News 2022 | 183,136 tokens [V computed from its meta file] | Not verified: download page returned an anti-bot challenge and the tarball has no licence file; CC BY is reported elsewhere [I] | [I] | **Rejected until cleared** (licence page read at the source or written confirmation) |
| **UD Indonesian GSD and CSUI** | Gold lemmas and tags | Treebanks | Small | CC BY-SA 4.0 (`LICENSE.txt` of both, read 9 Dec 2026) [V] | [V] | **Cross-check internal:** evaluates the lemmatiser; too small to rank |
| **BabelSpeech colloquial set, Common Voice, FLEURS** | Speech with transcripts | Speech | Varies | See brief §2.1 (gated or speech-first) [V-doc] | [V-doc] | **Cross-check internal:** colloquial spot checks only, after provenance checks |
| **IndoCollex** | Colloquial word-formation patterns | Informal Indonesian | Dataset | MIT (LICENSE file, read 9 Dec 2026) [V] | [V] | **Companion:** seeds the colloquial normaliser and pair table |
| **MALINDO Morph** | Morphological dictionary | Malay and Indonesian | Dataset | Conflicting listings [V-doc: map, `ms.md`] | [V, secondary] | **Rejected until cleared** |

**Why FrequencyWords is the primary.** It is the largest Indonesian list found with a
commercial-use licence stated at the source; wordfreq is also CC BY-SA 4.0 but smaller for
Indonesian and has no "Large" list (reviewers B12, B14).

**Upstream.** The README states the 2018 lists were generated from OPUS OpenSubtitles 2018 [V,
re-read 2026-12-09]. The URL it gives (http://opus.nlpl.eu/OpenSubtitles2018.php) returned 404
to reviewer B; the live page is https://opus.nlpl.eu/legacy/OpenSubtitles-v2018.php [V, read
9 Dec 2026 by the resolver]. That page asks users to "add a link to http://www.opensubtitles.org/
to your website and to your reports" and to cite P. Lison and J. Tiedemann, 2016 [V]. OPUS gives
no formal licence for the subtitle text [V-doc: `vocabulary-frequency-plan.md` §1.1]. Okiri uses
word counts (facts), not the subtitle text, the same position the French plan takes for Lexique
*(judgement; a lawyer question, owner row in `reviews/id.md`)*.

**Register skew [V computed from `id_50k.txt`].** The list reflects translated subtitles written
in standard Indonesian:
- rank 1 *aku*, rank 2 *kau*, rank 18 *anda*, rank 30 *adalah*: translationese pronouns and
  copulas are far above their weight in real conversation [I];
- *tidak* is rank 4 (1,072,190); the spoken *nggak* is rank 1,197 (4,555), *gak* 848 (6,615),
  *enggak* 7,937 (386), together about 1.1% of *tidak*;
- *sudah* is rank 28 while *udah* is rank 2,779; *saja* 32 against *aja* 1,986; *gue* is 866.

So the list is a good standard-lemma ranking and a poor guide to the colloquial layer, which is
the gap the map's policy (both layers from A1) depends on. The pair-merge rule (Build, rule 5)
gives a colloquial form the rank of its standard partner, and the pool captions re-rank as they
grow.

## Licence obligations

CC BY-SA 4.0 legal code, Section 3(b), re-read 9 December 2026 [V]: "In addition to the
conditions in Section 3(a), if You Share Adapted Material You produce, the following conditions
also apply. 1. The Adapter's License You apply must be a Creative Commons license with the same
License Elements, this version or later, or a BY-SA Compatible License."

Applied as in `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side ranks only** (Supabase `word_frequency`; clients receive "teach next" and band
  shares): nothing is shared, so share-alike is not triggered; attribution kept as good
  practice. Confidence as in that plan's §1.2 row A [V-doc]: **high** for copyright, **medium**
  for the database right if clients eventually receive ranks for thousands of lemmas through
  per-clip payloads ("insubstantial portions add up"; reviewer B13).
- **A derived rank table bundled in the app:** release that file, and only that file, under CC
  BY-SA 4.0; credit Hermit Dave's FrequencyWords and OpenSubtitles via OPUS (with a link to
  http://www.opensubtitles.org/ and the Lison and Tiedemann 2016 citation that the OPUS page asks
  for), in About → Credits as well; say it was modified (lemmatised, pair-merged, re-ranked); and
  publish the same file DRM-free at a public URL.
- **Okiri's glosses, lessons and code** stay in separate files keyed by lemma and are not
  Adapted Material.
- **wordfreq** (also CC BY-SA 4.0) follows the same rule; its author's no-CSV request is honoured
  by querying it on the server.
- **Why this departs from `vocabulary-frequency-plan.md` §1.3 item 6** (which advises against raw
  FrequencyWords and wordfreq): no lemmatised, commercially licensed Indonesian list exists, so
  the raw form list is lemmatised and cleaned in-house rather than used raw *(judgement)*.
- **Stanza models** trained on CC BY-SA treebanks: whether their output lemmas are Adapted
  Material is an owner question; the lemmas are facts [I]. Until settled, nlp-id (MIT) is the
  lemmatiser of record.

## Build

**Tools** (licences read 9 December 2026 [V]):

| Tool | Licence | Role |
|---|---|---|
| **nlp-id** 0.1.24.0 (kumparan) | PyPI "MIT", classifier "OSI Approved :: MIT License" [V] | Lemmatiser of record; test on colloquial text before adoption |
| **PySastrawi** 1.2.1 | PyPI "MIT" [V] | Fallback root finder (known to over-stem [I]; never the lexicon) |
| **Stanza** 1.15.1 | Code Apache-2.0 (LICENSE file and PyPI [V]); Indonesian models trained on UD GSD/CSUI, CC BY-SA 4.0 [V] | Standard-text lemmatiser only if the model-licence question is settled |
| **IndoCollex** | MIT ("Copyright (c) 2021 Haryo Akbarianto Wibowo") [V] | Seed patterns for the colloquial normaliser |
| **Clitic splitter** | Okiri's own code | Splits *-nya*, *-ku*, *-mu*, *-lah*, *-kah*, *-tah*; *ku-*/*kau-* on verbs, only under the lexical guard of rule 2 (reviewer A1) |

**Normalisation rules** *(judgement; match map §3 and brief §2.3)*:
1. Unicode NFC, lower case; *ê* = *e*.
2. Split clitics before counting (*padaku* counts as *pada* + *-ku*), **with a lexical guard**
   (resolver, reviewer A1): a clitic string is split only when (a) the whole form is not a KBBI
   headword and (b) the remaining stem is one. Frequent roots that end in the same letters are
   never split: *-lah* (*sekolah*, *masalah*, *jumlah*, *salah*, *telah*, *Allah*), *-tah*
   (*pemerintah*, *perintah*, *entah*), *-kah* (*langkah*, *nikah*), *-ku* (*buku*, *aku*,
   *suku*, *saku*), *-mu* (*ilmu*, *tamu*, *jamu*) [I]. Lexicalised *-nya* words count as their
   own lemmas: *sebenarnya*, *biasanya*, *akhirnya*, *rupanya*, *katanya*, *kayaknya*,
   *tampaknya*, *sepertinya*, *setidaknya*. Check before adoption: compare the top 2,000 forms
   before and after splitting; any root whose rank falls sharply joins the exception list.
3. Repair spacing variants of *di* and *ke* before places (*disini* counts as *di* + *sini*).
4. Map chat spellings to their standard form (*yg*, *dgn*, *bgt*, *gak*, *ga*).
5. **Pair merge:** the standard and neutral colloquial forms are one lemma (*tidak*/*nggak*/
   *enggak*/*gak*; *sudah*/*udah*; *saja*/*aja*); KBBI *cak* labels and IndoCollex seed the
   table; the lemma takes the higher rank of its members.
6. Nasal-prefix and *-in* forms count with their standard derived form.
7. Doubles: plural or intensive doubles count with the base; lexicalised doubles are own lemmas.
8. Derived words: transparent root + taught affix counts as known; own-meaning derivatives are
   own lemmas (map §3).
9. Exclude numbers, personal names, English insertions (tagged span list) and interjections
   (*oh*, *hei*, *yeah*); flag Malaysian-only forms.
10. Down-weight film-genre artefacts (*membunuh*, *mati*, *tuhan* rank in the top 200 [V
    computed]) by blending with pool captions when available.

**Hand-pinned lists** (added on top of the ranks, per level in Targets and bands): numbers,
classifiers, pronouns, address titles, days and months, the particles *ya*, *kan*, *nih*, *tuh*
(A1), the colloquial members of the top 500 pairs, religious formulas and holidays (A2), the
particles *sih*, *dong*, *kok*, *deh*, *lho* (B1), acronyms and blends (B2).

**Version pin:** `id_50k.txt`, MD5 `6e15e6cb530ff762f72a1b069fe18b7f`, 50,000 lines [V computed,
2026-12-09]. `id_full.txt` returned an empty body to the author (rate limit) and was not used.

## Targets and bands

Cumulative lemma targets from the map (curriculum-map D5 defaults; planning numbers, not
research findings):

| Level | Cumulative lemmas | Band after normalisation | Pinned hand lists added on top |
|---|---|---|---|
| A1 | ~1,000 | ranks 1–1,000 | numbers, classifiers, pronouns, address titles, days and months, *ya*, *kan*, *nih*, *tuh* (reviewer B15) |
| A2 | ~2,000 | 1,001–2,000 | colloquial members of the top 500 pairs, religious formulas, holidays, the *pinjam*/*meminjamkan* pair |
| B1 | ~3,000 | 2,001–3,000 | particles *sih*, *dong*, *kok*, *deh*, *lho* with `discourse-particles` |
| B2 | ~5,000 | 3,001–5,000 | acronyms and blends counted as lemmas from here |
| C1 | ~8,000+ | 5,001–8,000 | regional words, Malaysian look-alikes (recognition) |
| C2 | ~12,000+ | 8,001–12,000+ | literary and archaic words |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.id.bandEdges`
*(judgement)*: 1,000, 2,000, 3,000, 5,000, 8,000, 12,000 (the D5 defaults). The 50k form list
will yield fewer lemmas than forms once clitics are split and pairs merged; whether it reaches
12,000 lemmas is to be computed after lemmatisation (owner row in `reviews/id.md`). wordfreq is
not a C2 fallback (reviewer B14): only 26,248 forms of `id_50k.txt` reach one per million [V
computed by reviewer B]. If the lemma yield is under ~12,000, the C2 band stays short until the
pool captions are large enough or a Leipzig corpus clears its licence.

## Lessons and feed

- **Vocabulary concepts draw from the bands** as their notes entries state (`notes/id.md`):
  `everyday-vocab`, `common-adjectives`, `common-verbs` from ranks 1–1,000; A1 themed sets from
  1–3,000 with dish names, numbers and days pinned; A2 sets (`shopping-money-vocab` 1,000–3,000
  and the rest) and `tahu-kenal-and-confusable-verbs` from 1–2,000, with the *pinjam*/*meminjamkan*
  pair pinned (form ranks 3,394–7,189 [V computed, 9 Dec 2026]); B1 sets
  (`work-and-study-vocab` 2,000–4,000); B2 sets (`news-and-media-vocab` 3,000–6,000, with
  written sources weighing more); C1 `academic-lexicon` 5,000–8,000; C2
  `rare-and-literary-lexicon` 8,000–12,000+.
- **Each word card carries** the root, a register badge (*baku* / *cakapan* / *Jakarta*), the
  paired form where one exists, the schwa/é vowel on every *e*, and a Malaysian-only flag where
  relevant (`notes/id.md`, `everyday-vocab`).
- **Feed:** clip ranking prefers clips whose unknown words fall in the learner's next band;
  pre-teaching picks the top-ranked unknown lemmas of a clip; English insertions are tagged and
  never counted as Indonesian; heavily mixed ("Jaksel") clips are held back until B1 (map §1)
  *(judgement)*.
- **Colloquial forms** inherit their partner's rank until the pool captions reach ~3M tokens;
  this over-ranks Jakarta-only items, which is why AI reviewers check the top 500 pair table.

## Checks

- **Coverage [V computed from `id_50k.txt`]:** the top 1,000 forms cover 77.1% of the tokens in
  the 50k list; 2,000, 83.7%; 3,000, 87.2%; 5,000, 91.0%; 8,000, 94.0%; 12,000, 96.0%. These
  are forms, not lemmas, and the denominator is the 50k list, not the whole corpus. Reviewer B
  reproduced the MD5, counts, coverage and ranks on 9 December 2026 [V].
- **Known data problems:** translationese pronouns and copulas over-ranked; colloquial forms
  under-ranked (see Sources); clitics not split; chat and misspelt forms included (*yg*,
  *disini*); film-genre artefacts (*membunuh*, *mati*, *tuhan* in the top 200) [V computed].
- **To run (owner rows in `reviews/id.md`):** the before/after comparison of the top 2,000 forms
  for the clitic guard; the lemma yield after normalisation; a cross-check of the top 2,000
  lemmas against wordfreq and the UD treebanks; the pair table checked by the AI reviewers.
