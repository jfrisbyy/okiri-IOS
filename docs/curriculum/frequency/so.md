# Somali (so): frequency vocabulary plan

```gate
language: so
primary_source: FLEURS so_so transcripts (google/fleurs, Hugging Face), train/dev/test, one count per unique sentence; interim primary until Okiri's own clip-pool and radio transcripts reach about 1.5-2M running words (then okiri-own)
primary_url: https://huggingface.co/datasets/google/fleurs/tree/main/data/so_so
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY-SA 4.0 legal code re-read with curl at licence_url in the migration, HTTP 200: Section 2 grants the right to "reproduce and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material", no NonCommercial term; FLEURS card re-read the same day: YAML "license: cc-by-4.0", "All datasets are licensed under the Creative Commons license (CC-BY)", "We use 2009 n-way parallel sentences from the FLoRes dev and devtest publicly available sets"; FLoRes README re-read: "FLORES-200: CC-BY-SA 4.0". The text is treated as CC BY-SA 4.0, the stricter of the two)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own rule-based Somali analyser (suffix stripping and clitic splitting against a closed lemma list, Okiri code, okiri-own; lexicon seeded from FineWeb-2 som_Latn counts, ODC-By 1.0); no open Somali lemmatiser or treebank exists [V, UD search 9 Dec 2026]
version_pin: google/fleurs dataset commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (lastModified 2026-05-15T09:35:34Z, Hugging Face API, read 2026-12-09); data/so_so/train.tsv sha256 0f5e05fd66226e9c05ec71819f3a9b4256d35e151d4bbebe29f37aba3cc740cf (3,149 lines), dev.tsv sha256 470cf31482c2879c7b5b73c10b8c38c6e45aa92dd569e6046ef09822e81a0f14 (432), test.tsv sha256 b93774f7f13a5f91b156bf6e59943a1eebbeef066ac4d40352cc6a3e67c170fe (1,019) [V computed 2026-12-09]
written_by: session 8 migration agent, 9 December 2026, from the reviewed interim notes (old `notes/so.md` §4, author and resolver, 9 Dec 2026)
```

**Status.** `docs/languages/STANDARD.md` §2.4. This is the interim notes' §4, reviewed by both AI
reviewers (findings B1, B2, A12, A13, B8 in `docs/curriculum/reviews/so.md`), re-laid into the
six sections. **AI only.** Evidence tags: [V] read today at the URL given; [V computed] counted
today by Okiri's own script; [V-doc] another Okiri document; [I] unverified.

**The primary, and the one change the migration made.** The reviewed decision (resolver, 9 Dec
2026, following `docs/languages/so.md` §2.1–2.2) is: Okiri's own corrected clip-pool
transcripts are the ranking source; until they exist, the v0 list is **FLEURS `so_so` plus the
first 300–500 pool videos**, with FLEURS counts held server-side only; FineWeb-2 is never the
ranking source. The pool transcripts do not exist yet and have no licence text to read, so for
the gate the **primary is FLEURS `so_so`**, the source that actually orders the v0 list today,
with its text treated as **CC BY-SA 4.0** (FLoRes-derived). This passes the licence rule
(commercial use allowed, not NoDerivatives). The switch to `okiri-own` once the pool reaches
about 1.5–2M running words is unchanged, and is map judgement call 26. Nothing else about the
reviewed plan changed.

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| Okiri clip-pool and radio transcripts | Spoken frequency in the register learners hear | Okiri's corrected captions | none yet in volume | okiri-own (counts only) | [V-doc: `docs/languages/so.md` §2.1 rows 1 and 3] | **ranking source once it exists** (replaces the primary) |
| FLEURS `so_so` | Read-speech transcripts of FLoRes sentences | FLoRes-200 dev/devtest read aloud | 1,996 unique sentences, 44,738 tokens, 12,352 forms [V computed] | card: CC BY 4.0; text: FLoRes CC BY-SA 4.0, treated as BY-SA [V] | [V] card, README and legal code re-read 9 Dec 2026 | **primary** (v0 order, server-side only) |
| FineWeb-2 `som_Latn` | Web text: analyser lexicon, spelling-variant table, written comparison column | Common Crawl web pages | test split 10,523 docs, 3,233,763 tokens, 172,573 forms [V computed]; train parquet 998,755,699 bytes, not downloaded | ODC-By 1.0 + Common Crawl terms [V] | [V] card and licence read 9 Dec 2026 | **companion** (never ranking: news-skewed head) |
| Leipzig Corpora Collection | Web/news frequency | — | — | CC BY | API lists 104 corpora, none Somali [V]; Somali download page returned a bot challenge, not circumvented [V] | rejected for now (map judgement call 23) |
| FrequencyWords 2018 | Subtitle frequency | OpenSubtitles | — | CC BY-SA 4.0 content | `so/so_50k.txt` HTTP 404 [V] | rejected (no Somali list) |
| wordfreq | Multi-source frequency | — | — | — | README lists no Somali [V] | rejected |
| Universal Dependencies | Treebank and lemmatiser training | — | — | — | GitHub search "UD_Somali": 0 results [V] | rejected (none exists) |
| Somali Wikipedia | Encyclopaedic text | Wikipedia | — | CC BY-SA | [V-doc: `docs/languages/so.md` §2.1 row 5] | rejected for ranking (formal text) |
| Common Voice `so` | Read speech | — | 0 validated hours | CC0 | [V-doc: `docs/languages/so.md`, read 8 Dec] | rejected (empty) |

**Licences read at the source on 9 December 2026** (author, reviewer B and resolver; FLEURS,
FLoRes and CC BY-SA 4.0 re-read in the migration):

| Source | URL read | Licence wording (quoted) |
|---|---|---|
| FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | YAML header `license: odc-by`; "The dataset is released under the **Open Data Commons Attribution License (ODC-By) v1.0** … The use of this dataset is also subject to CommonCrawl's Terms of Use." [V] |
| ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | §4.3: "Creating and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You must include a notice …". §2.4: "this License does not cover any rights (other than Database Rights or in contract) in individual Contents contained in the Database." No share-alike clause [V; page re-fetched in the migration, HTTP 200] |
| Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content. …" [V] |
| FLEURS dataset card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | YAML `license: - cc-by-4.0`; "All datasets are licensed under the Creative Commons license (CC-BY)."; "We use 2009 n-way parallel sentences from the FLoRes dev and devtest publicly available sets" [V, re-read in the migration] |
| FLoRes repository README | https://raw.githubusercontent.com/facebookresearch/flores/main/README.md | "## Licenses … FLORES-200: CC-BY-SA 4.0" [V, re-read in the migration] |
| CC BY-SA 4.0 legal code | https://creativecommons.org/licenses/by-sa/4.0/legalcode.en | Section 2(a)(1): "reproduce and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share Adapted Material"; no NonCommercial or NoDerivatives term [V, read in the migration] |

## Licence obligations

Following `docs/vocabulary-frequency-plan.md` §1.2:
- **FLEURS (primary, text treated as CC BY-SA 4.0).** The card says CC BY 4.0, but its sentences
  are FLoRes sentences and FLORES-200 is CC BY-SA 4.0 [V], so FLEURS counts are treated as
  BY-SA *(judgement on application; licence texts [V])*. **Case A (server-side ranking):** the
  counts stay on the server and order words; nothing is released. **Case B (a bundled rank
  file):** a FLEURS-derived column would make that file an Adapted Material, released under
  CC BY-SA 4.0 with FLoRes and FLEURS credit; the glosses stay in a separate Okiri file, which
  is not derived from FLEURS. Okiri chooses case A.
- **FineWeb-2 (companion, ODC-By 1.0).** Attribution-only. If a table built on it is bundled,
  that is public use of a Produced Work: "Contains information from FineWeb-2, made available
  under the ODC Attribution License" with the licence URI goes in About → Credits and the table
  header. Server-only use needs no notice under §4.3, though credit is good practice. ODC-By
  §2.4 does not license the web texts, and Common Crawl asks users to respect third-party
  rights: Okiri ships counts only, never FineWeb-2 sentences, and never uses them as lesson
  text. Common Crawl's advice to take counsel before commercial use is on the lawyer list
  (`vocabulary-frequency-plan.md` §1.5; map judgement call 15).
- **Credits entry:** FLEURS (CC BY 4.0 card) and FLoRes-200 (CC BY-SA 4.0) as sources used
  server-side; FineWeb-2 (ODC-By 1.0) when a FineWeb-2-derived table ships.
- **Pool and radio counts** are Okiri's own; Somali Wikipedia and FrequencyWords (both BY-SA)
  are not used.

## Build

- **Counting.** Tokeniser: lower-case, curly apostrophes folded to `'`, regex
  `[a-z]+('[a-z]+)*'?` (Okiri's own script, no third-party licence). FLEURS: raw transcription
  column, one count per unique sentence id. FineWeb-2: the whole `som_Latn` test split (no
  jw.org or `.pdf` URLs present) [V computed].
- **Lemmatiser.** No open Somali lemmatiser or treebank was found (UD search [V]; spaCy and
  Stanza have no Somali model [I]). The analyser is Okiri's own rule-based code, as planned in
  `docs/languages/so.md` §2.2 step 2, with a lexicon seeded from FineWeb-2 counts and checked by
  the two AI reviewers (no native check is available).
- **Lemma conventions** (map "Vocabulary targets per level"): the bare singular noun, the verb
  root (singular command form) and the bare adjective are lemmas; markers and clitics are their
  own lemmas; loans count and are tagged by origin; spelling variants fold to one lemma.
- **Normalisation, in order:**
  1. Unicode NFC; lower-case; fold ’ ‘ \` to '; drop URLs, numbers and mid-sentence capitalised
     names not in the lemma table.
  2. Fold spelling variants to one key: *dh*/*r* between vowels (*yidhi*/*yiri*), single vs
     double vowels where the double form is in the lexicon (*aya* → *ayaa*), a missing
     apostrophe, common loan spellings; keep the variant as a tag. *waxa* and *waxaa* stay
     **separate keys**, with an equivalence tag only in the cleft frame (*waxa* is also the
     relative head *wax* + *-a*; review finding A13).
  3. Split fused clusters into markers: *waan* → *waa* + *aan*; *buu* → *baa* + *uu*; *loo* →
     *la* + *u*; *ugu*, *kaga*, *kula* → their prepositions; *inay* → *in* + *ay*.
  4. Strip noun suffixes with assimilated variants (*-ka/-ga/-ha/-a*, *-ta/-da/-sha/-dha*,
     *-kii/-tii*, *-ku/-tu*, *-kan/-kaas*, possessives) and verb endings (*-aa, -ay, -ayaa,
     -ayay, -o, -in*, person endings), only when the remaining stem is a known lemma (closed
     list, to avoid stripping lexical endings).
  5. Tag English spans (`en`) and Arabic formulas (`ar`) and count them separately.
- **Exclusions from ranking:** Bible and jw.org text (none in the test split [V computed]);
  machine-translated or mined parallel pages where detected; lyrics (counted only for C1
  culture items, never stored).
- **Hand-pinned lists:** markers (*waa, baa, ayaa, waxaa, ma*), subject and object clitics, the
  preverbal prepositions *u, ku, ka, la* and their fusions, *soo*/*sii*, numbers, pronouns,
  greetings and the religious formulas are pinned first, then the A1 shared ids. Until pool
  transcripts exist, the A1 and A2 themed lists are pinned by hand (`docs/languages/so.md` §2.2
  step 6), news-domain lemmas (*sheegay, dalka, gobolka* …) are excluded from A1–A2, and
  FineWeb-2 ranks only order words inside the hand-pinned sets.
- **Version pin:** the FLEURS commit and file hashes in the gate block; FineWeb-2 test parquet
  `data/som_Latn/test/000_00000.parquet` (9,993,497 bytes) [V, Hugging Face API listing].

## Targets and bands

Cumulative lemma targets from the map (planning numbers, not measured; below the default 12k at
C2 because no Somali per-level measurement exists and the web corpus is too news-heavy to rank
rare words; map judgement call 8):

| Level | Cumulative target | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Markers, clitics, prepositions and *soo*/*sii* pinned first, then the A1 shared ids |
| A2 | ~2,000 | 1,001–2,000 | Plurals, verb + preposition chunks, `quantifiers-so` words |
| B1 | ~3,000 | 2,001–3,000 | News and admin words; pastoral vocabulary pinned for proverbs |
| B2 | ~5,000 | 3,001–5,000 | Political and economic vocabulary rises; neutral wording checked |
| C1 | ~7,000+ | 5,001–7,000 | Poetry and proverb lexicon from cited sources, not from FineWeb-2 |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and pastoral rarities; web text is too news-heavy here |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.so.bandEdges` (when
Somali is configured): `[1000, 2000, 3000, 5000, 7000, 10000]` *(judgement: the map's targets)*.

## Lessons and feed

- **Vocabulary concepts and bands.** `everyday-vocab` draws ~400 everyday content lemmas from
  ranks 1–1,000 not covered by a themed id; the A1 themed ids (`numbers-time`, `family-vocab`,
  `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `weather-vocab`,
  `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`,
  `common-adjectives`, `common-verbs`) draw from band 1 and the hand-pinned lists; the A2 ids
  from band 2; `work-and-study-vocab`, `housing-vocab`, `everyday-admin-vocab`,
  `camel-and-pastoral-vocab` and `large-numbers-and-ordinals` from band 3; the B2 news, society,
  business, science and culture ids from band 4; `academic-lexicon`, `poetry-genres-vocab` and
  `proverbs-and-references` from band 5 and cited sources; `rare-and-literary-lexicon` from
  band 6 and cited sources. Each entry carries gender with article form, plural, pitch pattern
  (audio), loan-origin tag and Benaadir variant if any (notes, `everyday-vocab`).
- **Feed.** Clip ranking counts the share of a clip's folded lemmas inside the learner's known
  bands; tap-to-learn targets Somali lemmas only (English spans are tagged and not counted as
  Somali vocabulary); pre-teaching picks the clip's highest-rank lemmas above the learner's band.
  Ranking: the clip-pool transcripts (primary once they exist) with FLEURS server-side in the v0
  list, then radio added and re-ranked with genre weights once about 1.5–2M running words exist
  (`docs/languages/so.md` §2.1–2.2).

## Checks

**Counts made on 9 December 2026** [V computed]:

| Corpus | Docs / sentences | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 |
|---|---|---|---|---|---|---|---|---|
| FLEURS `so_so` | 1,996 sentences | 44,738 | 12,352 | 40.7% | 55.9% | 63.7% | 72.0% | 83.6% |
| FineWeb-2 `som_Latn` test | 10,523 docs | 3,233,763 | 172,573 | 39.3% | 54.8% | 62.4% | 70.0% | 79.5% |

Reviewer B reproduced the coverage figures exactly; its FineWeb-2 token count was 3,233,920
(different tokeniser edge cases), and the resolver's regex `[a-z']+` gave 3,234,144 [V computed].
These are **word-form** coverages: Somali stacks suffixes and clitics, so forms are many and
the curve is flat; lemma coverage will be much higher, which is why counting is on lemmas.

- **Head of FineWeb-2 (forms):** *oo ka ku ah ay ee iyo in u ayaa uu la soo lagu ugu waxaa si
  waa kale aad loo mid waxa aan waxay badan laga inay wax sheegay sida dalka soomaaliya kala
  tahay magaalada ama wuxuu yahay leh markii dadka*. Markers, prepositions and clitics dominate
  (confirming the hand-pinned list); *sheegay, dalka, soomaaliya, magaalada, gobolka, muqdisho,
  somaliland* show the news skew [V computed].
- **Variant pairs (FineWeb-2):** *ayaa/aya* 44,881/214; *yidhi/yiri* 1,550/2,765;
  *odhan/oran* 224/175; *dhammaan/dhaman* 1,578/8. *waxaa/waxa* 17,642/13,823 is not a pure
  variant pair (see Build step 2) [V computed].
- **Focus markers:** free-standing *ayaa* 44,881 vs *baa* 940 (FLEURS 693 vs 11). With fused
  forms on both sides (*ayaa/ayuu/ayay/ayaan/ayaad/ayey/ayaynu/ayaannu* vs
  *baa/buu/bay/bey/baan/baad/baynu/baannu*): 54,002 vs 2,604, about 21:1 [V computed,
  resolver]. Cliticised *baa* is not counted and *ayaan* includes the name *Ayaan*, so the
  ratio is approximate; speech counts are needed (map judgement call 17).
- **Other resolver counts:** *u baahan* 1,139 and *baahan* 1,831; *xaggee* 27, *xagee* 34;
  *hal* 1,770, *kow* 72; *wada* 3,753, *kala* 9,032; *ma aha* 444, *miyaa* 99, *kuma* 635,
  *tuma* 10 [V computed].
- **Known data problems:** FLEURS is read FLoRes text (formal, translated), not conversation;
  FineWeb-2 is news-heavy; real spelling is inconsistent (long vowels short, apostrophe dropped:
  0.54% of FineWeb-2 tokens carry one); the FineWeb-2 lemma yield is still to be computed once
  the analyser exists (map judgement call 16).
- **What would make the list strong:** the clip-pool and radio transcripts, and, if openable by
  ordinary means, a Leipzig Somali corpus as a CC BY written cross-check.
