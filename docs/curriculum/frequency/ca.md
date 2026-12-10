# Catalan (ca): the frequency vocabulary plan

**Status:** proposal for owner review, 9 December 2026. Documents only; nothing here changes code.
It applies `docs/vocabulary-frequency-plan.md` (French) to Catalan, as `docs/languages/STANDARD.md`
§2.4 requires: the most-used words surface first, in lessons and in the feed (owner decision D4).
The concept map is `docs/curriculum/ca.md`; the readiness brief is `docs/languages/ca.md`, whose §2
is the earlier frequency plan. This file is now the build reference. It keeps the brief's
"real speech first" principle and its source list, and changes one thing: the brief put Okiri's
own pool captions first, but that list does not exist yet. The gate needs a primary source that
exists today and has a checked licence, so the first build ranks from FrequencyWords (subtitles).
The pool captions take over the ranking once they are large enough (§Build, step 6).

**Evidence tags.** [V] read today, 9 December 2026, at the URL given; [V-doc] from the named Okiri
document; [V computed] computed today from a downloaded file, with the method stated; [I] my
knowledge, unverified. Catalan words below are single forms only (labels, morphemes, function
words), never example sentences.

```gate
language: ca
primary_source: FrequencyWords 2018 (hermitdave; OpenSubtitles 2018), content/2018/ca/ca_full.txt
primary_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ca/ca_full.txt
primary_licence: CC-BY-SA-4.0
licence_url: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
licence_checked: 2026-12-09 [V] (README "License" section: "MIT License for code. CC-by-sa-4.0 for content."; LICENSE file read: MIT, which covers the code; CC BY-SA 4.0 legal code read at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: spaCy ca_core_news_md (BSC-trained), GPL-3.0 [V: Hugging Face model tag license:gpl-3.0, read 2026-12-09], run server-side only; fallback simplemma 2.0.0, MIT code [V: PyPI metadata and LICENSE read 2026-12-09], Catalan data from mixed sources (Měchura lemmatization lists, ODbL [V]; others [I])
version_pin: master branch file fetched 2026-12-09; 71,184 lines; 810,300 bytes; sha256 af4cc4d9e44a3d40a5fe038d677003ae725aecc02d1fae37023f9264749c8c5f; 3,267,645 running tokens [V computed]
```

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FrequencyWords 2018, `ca_full.txt`** (hermitdave) | Word **forms** with counts, no lemmas | OPUS OpenSubtitles 2018, Catalan part | 71,184 forms; 3,267,645 tokens [V computed: line count and sum of the count column of the downloaded file] | **CC BY-SA 4.0** for content, MIT for code [V: README and LICENSE at raw.githubusercontent.com/hermitdave/FrequencyWords/master] | [V] file and licence read today | **Primary** (first build) |
| **OPUS OpenSubtitles v2018, `ca` monolingual** | The raw subtitle text that FrequencyWords counted | 832 documents, 612,276 lines, 4,645,371 tokens by OPUS's count [V: OPUS API, https://opus.nlpl.eu/opusapi/?corpus=OpenSubtitles&source=ca&preprocessing=mono&version=v2018]; file `ca.txt.gz`, 7,339,470 bytes, sha256 38e8ff47…fcb75 [V computed] | as left | No formal licence; OPUS asks for a citation of Lison & Tiedemann (2016) and a link to opensubtitles.org [V-doc: `vocabulary-frequency-plan.md` §1.1] | [V] file downloaded today; terms [V-doc] | **Repair only**: recount the forms that FrequencyWords' tokeniser breaks (§Build). Not redistributed |
| **Okiri pool captions** (brief §2.1 #1) | Real broadcast and creator Catalan, with natural Spanish turns, by variety | 3Cat, Catalunya Ràdio, RAC1, À Punt, IB3, creators, kids' channels | Target ≥ 2M running words before ranking [V-doc: `docs/languages/ca.md` §2.1] | okiri-own counts; transcripts not redistributed [I] | Not built | **Companion, then primary re-ranker** (§Build step 6) |
| **SUBTLEX-CAT** (Boada, Guasch, Haro, Demestre & Ferré; *Behavior Research Methods* 52, 2020) | Word-form frequency and contextual diversity | 84,141 subtitle files from the CCMA (TV3, 3/24, Canal 33, Esports 3), broadcast 2011–2016, including news, documentaries and debates; 278.6M word occurrences [V: article page, https://link.springer.com/article/10.3758/s13428-019-01233-1] | as left | **Unknown**: the article names no licence for the norms [V: same page]; the supplementary file URL it gives (psico.fcep.urv.cat/projectes/gip/papers/SUBTLEX-CAT.xlsx) returned 404 today [V] | [V] article; data not obtained | **Cross-check internal only.** The best Catalan list by size and register (native TV, not translated films); ask the URV authors for the file and a commercial licence |
| **wordfreq** (Robyn Speer), `ca` | Form frequencies (Zipf), 5 sources for Catalan: Wikipedia, subtitles, news, web, Twitter; "Large" list [V: README table] | Multi-source, to about 2021 | Not measured | Apache-2.0 code, **CC BY-SA 4.0** data [V: README "License"] | [V] README read today (raw.githubusercontent.com/rspeer/wordfreq/master/README.md) | **Cross-check internal**, server-side. Sunset ("the data is unlikely to be updated again" [V]); the author asks that it not be converted to CSV [V]. Not installed today: the package install was not permitted in this session |
| **CaText** (`projecte-aina/catalan_textual_corpus`) | Curated written Catalan | Written | 1M–10M rows (size tag) [V: HF API, sha 568aa2ab…, modified 2024-10-22] | **CC BY-SA 4.0** [V: HF API tag] | [V] metadata | **Companion**: written profile for Read and the B2+ bands; counts server-side |
| **Parlament Parla v3** (`projecte-aina/parlament_parla_v3`) | Transcribed speech, Parliament of Catalonia | Formal spoken | 10K–100K rows (size tag) [V: HF API, sha 10743b32…, modified 2026-10-26] | **CC BY 4.0** [V: HF API tag] | [V] metadata | **Companion**: formal spoken; weighted below pool captions |
| **Common Voice `ca`** (sentence text) | Read sentences | Wikipedia-style text | 1,167,246 sentences [V-doc: `docs/languages/ca.md` §2.1] | CC0 [V-doc: `docs/languages/tl.md` S14] | [V-doc] | Coverage check only (read text, not conversation) |
| **FineWeb-2 `cat_Latn`** | Web text | Web | 8,348,091,726 words [V-doc: `docs/languages/ca.md` §2.1] | ODC-By 1.0 plus Common Crawl terms [V-doc] | [V-doc] | Spelling variants and lemmatiser lexicon; never the ranking source |
| **Leipzig Corpora Collection** (Catalan) | Form lists from news and web sentences | Web and news | Not read | CC BY 4.0 per Wiktionary [I] | **Not verified**: every Leipzig page served an anti-bot proof-of-work challenge (Anubis) today [V]; not circumvented | Possible later cross-check, once the licence page can be read |
| **COC** (UB *Corpus Oral de Conversa Col·loquial*) | Transcribed colloquial conversation | Conversation | Not read [I] | Ask the UB [V-doc: brief §2.1] | Not obtained | Check of filler and Spanish-word ranks if the UB agrees |
| **UD Catalan-AnCora** | Lemma and part-of-speech gold standard | News | Not measured | CC BY 4.0 [I] | [I] | Lemmatiser accuracy test only (simplemma reports 0.95 on it [V: simplemma README]) |

**Why FrequencyWords is the primary.**
- It is the only Catalan list read today that both **exists as a downloadable file** and has a
  **stated licence allowing commercial use and derivatives** (CC BY-SA 4.0) [V].
- It is **spoken-like** (subtitles), matching the feed, as Lexique's subtitle counts do for French
  [V-doc: `vocabulary-frequency-plan.md` §1.3].
- **It is not lemmatised**, so Okiri lemmatises it server-side (§Build).

**Its weaknesses, stated plainly.**
- It is **small**: 3.27M tokens [V computed], about 1/85 of SUBTLEX-CAT's 278.6M [V].
- Much OpenSubtitles Catalan is **translated** film and series dialogue rather than native speech
  [I]. Native TV and talk come only with the pool captions and SUBTLEX-CAT.
- Its **tokeniser breaks Catalan forms** (§Checks): l·l words, hyphenated enclitics and
  apostrophes. The build repairs this from the same corpus.

**SUBTLEX-CAT** is the list Okiri would most like as primary. It has no licence statement, so it
is internal-only until the authors grant one. That request is action 1 in §Checks.

---

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2, which read the CC BY-SA 4.0 text and the CC FAQ for
Lexique; the same licence applies here. The legal code was re-read today
(https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V]): "Adapted Material" is material
"derived from or based upon the Licensed Material … modified in a manner requiring permission",
and Section 4 covers sui generis database rights.

| Use | Shared? | What Okiri must do |
|---|---|---|
| **A. Server-side ranking** (Supabase `word_frequency`, hidden by RLS; clients get "teach these next" and per-clip band shares) | No | Nothing required; credit anyway [V-doc: §1.2 case A] |
| **B. A bundled rank file** (lemma, rank, band, part of speech, form-to-lemma map) | Yes | That file, and only that file, under **CC BY-SA 4.0**: credit Hermit Dave's FrequencyWords and OpenSubtitles/OPUS (Lison & Tiedemann 2016), link the licence, say it was modified (lemmatised, repaired, filtered, re-ranked), no measure that blocks the licence; also publish the same TSV at a public URL, DRM-free [V-doc: §1.2 case B] |
| **C. One rank shown in the UI** ("top 500 word") | One fact | Covered by B [V-doc] |
| **D. Lessons, glosses, examples, code, backend, user data** | Not derived | Nothing released. **Glosses go in a separate file keyed by lemma**, never as columns of the CC BY-SA table [V-doc: §1.2 case D] |

**Catalan-specific points.**
- **Blending keeps the same licence.** Once pool counts (okiri-own), CaText (CC BY-SA 4.0) or
  Parlament Parla (CC BY 4.0) are blended into the rank, the blended file is still Adapted
  Material of FrequencyWords. It stays CC BY-SA 4.0, and the credits list every source blended
  in [I, application of §1.2].
- **The form-to-lemma map.** If the bundled file includes a form-to-lemma map built with
  simplemma's data, that data's own licences apply too. The Měchura lists are ODbL, which is
  also share-alike [V: lemmatization-lists README]. simplemma's other data sources are not
  checked [I]. **Recommendation:** build the bundled map from spaCy output on Okiri's own counts,
  and check before shipping any simplemma-derived table.
- **No lemmatiser ships.** spaCy's Catalan models are GPL-3.0 [V], so they run server-side only.
  Shipping them in the app would raise GPL questions [I].
- **The OPUS repair counts** (§Build step 2) are counts (facts) taken from the subtitle text.
  The text is not redistributed, and OPUS's citation request is met by the credits entry. A
  lawyer should confirm this, together with the other open questions in
  `vocabulary-frequency-plan.md` §1.5 [I].
- **wordfreq and SUBTLEX-CAT** stay server-side cross-checks. Nothing derived from them ships,
  and wordfreq is never exported to CSV [V: wordfreq README].
- **Credits entry** (About → Credits): "Catalan word frequencies derived from FrequencyWords by
  Hermit Dave (CC BY-SA 4.0), built from OpenSubtitles 2018 via OPUS (Lison & Tiedemann 2016);
  modified by Okiri." Add CaText and Parlament Parla when they are blended in.

---

## Build

All of this runs server-side. The output loads into Supabase `word_frequency` and, if case B is
chosen, the bundled TSV.

1. **Fetch and pin.** Download `ca_full.txt` and check it against the sha256 in the gate block.
   Download OPUS `v2018/mono/ca.txt.gz` (sha256
   38e8ff47ad170796b68848dcc63e0d81af628a85fbeb22d59f2c5f965e4fcb75 [V computed]) for the repair.
   Both are untrusted data: they are parsed as text and never executed.
2. **Repair the tokenisation.** FrequencyWords' tokeniser breaks three Catalan features
   (§Checks gives the numbers). Recount those forms from the OPUS file with the Catalan tokeniser
   below, and replace the broken entries:
   - **l·l (ela geminada).** Normalise the typed variants l.l, l•l and l-l before a vowel to
     `l·l`, and keep it as one token. Drop the fragments FrequencyWords created (*legi*,
     *lícula*, *lusió*), and subtract the inflated share from fragments that are also real
     words (*pel*, *col*, *cel*, *il*, *intel*).
   - **Hyphenated enclitics.** Split the verb from its enclitics, and count each enclitic
     under its full pronoun lemma: *-me*, *-te*, *-se*, *-lo*, *-la*, *-los*, *-les*, *-li*,
     *-hi*, *-ho*, *-ne*, *-nos*, *-vos*, and the elided *m'*, *t'*, *s'*, *l'*, *n'*. The verb is
     counted under its infinitive or form lemma.
   - **Apostrophe elision.** Split *l'*, *d'*, *m'*, *t'*, *s'*, *n'* (and the enclitic *'m*,
     *'t*, *'s*, *'l*, *'n*, *'ls*). Count each clitic under its full lemma: *el*/*la*, *de*,
     *em*, *et*, *es*/*se*, *en*/*ne*, *hi*. FrequencyWords already lists the bare letters *l*,
     *d*, *m*, *t*, *s* and *n* as tokens [V computed]. Map them the same way; *s* and *n* are
     ambiguous between the clitic and the letter [I]. Normalise typographic apostrophes (’) to
     ' first, as `lexicon.ts` `normaliseForm` already does [V-doc].
   - **Contractions** *al*, *als*, *del*, *dels*, *pel*, *pels*, *cal*, *can* (and *ca*): keep
     them as forms, and credit both lemmas (preposition and article), as French does with *au*
     and *du* [V-doc: `vocabulary-frequency-plan.md` §2.1]. *pel* is fixed only after the l·l
     repair above.
3. **Normalise.**
   - NFC.
   - Lower-case, except proper-noun candidates (step 5).
   - **Pre-2016 diacritics**: map the forms the IEC 2016 *Ortografia* dropped to the new
     spelling: *adéu*→*adeu*, *dóna*→*dona*, *vénen*→*venen*, *véns*→*vens*, *sóc*→*soc*,
     *nét*/*néta*→*net*/*neta*, *fóra*→*fora*, *féu*→*feu*, *vés*→*ves*, *ós*→*os* and the rest of
     the removed list [V, secondary: ca.wikipedia "Accent diacrític", raw wikitext,
     https://ca.wikipedia.org/w/index.php?title=Accent_diacr%C3%ADtic&action=raw, read
     2026-12-09, citing the IEC note of 3 November 2016; 150 diacritics reduced to 15]. These
     merges create homographs that the lemmatiser must split by part of speech and context, not
     by spelling: *venen* (*vendre* or *venir*), *dona* (noun or *donar*), *net* (adjective or
     noun), *soc* (noun or *ser*) [I].
   - **The 15 retained diacritics** stay distinct from their unaccented partners: *bé*, *déu*,
     *és*, *mà*, *més*, *món*, *pèl*, *què*, *sé*, *sí*, *sòl*, *són*, *té*, *ús*, *vós* [V,
     secondary: same page]. Compounds and derivatives of these do not keep the accent (*adeu*,
     *rodamon*, *subsol*) [V, secondary: same page]. Check against the IEC text itself before
     the first build [I: the primary text was not read].
   - **Missing accents** in amateur subtitles (*tambe*, *vosté*) map to the standard form only
     when they are not themselves a word [I].
   - Valencian and Balearic forms map to the shared lemma, and keep a variety tag (*eixir* →
     its own lemma, linked to *sortir* in `regional-lexical-variation`; *xiquet* likewise to *nen*).
4. **Lemmatise** with spaCy `ca_core_news_md` (GPL-3.0, server-side). Keep simplemma 2.0.0 as
   the fast fallback and as a disagreement check: where the two lemmatisers differ on a top-5k
   form, an AI reviewer decides, and the decision goes on a pinned override list.
   - Verb forms go to the infinitive. The auxiliary forms of the periphrastic past, *vaig*,
     *vas*, *vares*, *va*, *vam*, *vàrem*, *vau*, *vàreu*, *van*, *varen*, are tagged `aux-perif`
     **when the next token is an infinitive** (spaCy part of speech, with an enclitic-bearing
     infinitive counted as an infinitive); otherwise they stay plain *anar*. *vaig*, *vas*, *va*
     and *van* are also present forms of *anar*, so the infinitive test is the only separator
     [I]. `aux-perif` tokens count under *anar* but are reported separately, so that *anar* does
     not take a motion-verb rank it has not earned [I].
   - *Haver*, *ser*/*ésser* and *estar* stay separate lemmas. *Ésser* merges into *ser*.
5. **Filter.**
   - **Proper nouns**: capitalised in more than 80% of their OPUS occurrences, or on a names list
     [I threshold, as French].
   - **Artefacts**: subtitle tags, single letters other than the clitics, digits (none in the
     file [V computed]), and English tokens from untranslated lines (*the*, rank 843, count 322
     [V computed]).
   - **Spanish tokens** (*vale*, *bueno*, *pues*, *yo*; each 21 or fewer occurrences [V
     computed]) are tagged as a separate class. They are removed from the Catalan rank, and feed
     the acceptance list of `spanish-in-everyday-catalan` [V-doc: `docs/languages/ca.md` §2.2].
     Subtitles under-represent Spanish contact [I]; the pool captions are where it shows.
   - **Contact patterns** that token tagging cannot find, because they are built from Catalan
     words: *o sigui*, *tenir que* + infinitive, *els hi* before a verb, and neuter *lo* +
     adjective. They are counted by a bigram and construction search (on the OPUS file now, on the
     pool captions later), and the counts are reported in §Checks next to the Spanish-token
     counts. Both feed the acceptance list of `spanish-in-everyday-catalan` (map judgement
     call 4) [I: method; counts not yet run].
6. **Blend and re-rank** (later builds). Once the pool captions reach ≥ 2M running Catalan
   words, the rank becomes a weighted blend: pool 0.5, FrequencyWords (repaired) 0.3, Parlament
   Parla 0.1, CaText 0.1 [I weights, to be tuned against SUBTLEX-CAT if licensed]. Each build
   records its source versions and weights in `version_pin` here.
7. **Hand-pinned lists.** These are forced into their band whatever the corpus says:
   - **Weak pronouns**, single lemmas only (*em*, *et*, *es*, *ens*, *us*, *el*, *la*, *els*,
     *les*, *li*, *en*, *hi*, *ho*) → band 1. Step 2 splits clitic clusters, so combinations
     (*me'l*, *te'n*, *l'hi*) never exist as lemmas and are not pinned here; they go on the
     pinned multiword list below.
   - **Personal article** *en*, *na*, *l'* → band 1.
   - **Numbers** 0–100 with *un*/*una* and *dos*/*dues*, plus *cent*, *mil* and *milió* → bands
     1–2. *Dues* is rank 293 and *dos* rank 124 [V computed].
   - **Time words**: *quart*, *quarts* (ranks 2,364 and 3,511 [V computed]), *mig*, *hora*, the
     days and the months → band 2. This is the `quarts-time-system`, which the subtitles
     under-rank.
   - **Greetings and courtesy**, single lemmas: *hola*, *adeu*, *gràcies*, *perdó* → band 1.
   - **Function words**: prepositions, conjunctions, determiners and the negators *no*, *pas*,
     *gens*, *gaire*, *cap*, *res*, *ningú* → band 1–2.
   - **Valencian and Balearic everyday equivalents** of the top 500 (brief §2.2): pinned to the
     band of their Central lemma, as recognition items.
   - **Pinned multiword units** (a separate table, not lemma ranks), each keyed to the concept
     that owns it: *bon dia*, *bona nit*, *si us plau*, *d'acord* (`greetings-politeness`, A1);
     the clitic combinations *me'l*, *te'n*, *l'hi*, *n'hi* and the rest
     (`pronoun-combinations`, B1); *n'hi ha* (`haver-hi-existential`, A1).
   - **Level guard.** A pinned item, single or multiword, is never pre-taught, quick-checked or
     badged for a learner below the level of the concept that owns it: band 1 means "frequent",
     not "teach now". *en* and *hi* wait for `pronoun-en-partitive` and `pronoun-hi-locative`
     (A2) except inside the A1 chunks *n'hi ha* and *hi ha*; combinations wait for B1.
8. **Version pin.** The build script records the sha256 of every input, the spaCy model version,
   the override list's hash and the blend weights. The output TSV carries the same header and the
   licence line.

---

## Targets and bands

**Cumulative receptive lemma targets: the default 1k / 2k / 3k / 5k / 8k / 12k** (curriculum-map
D5), as already stated in the map's "Vocabulary targets per level" [V-doc: `docs/curriculum/ca.md`].
I found no verified per-CEFR vocabulary size for Catalan [V-doc: same]. The coverage curve
supports the defaults, because it is close to French's (§Checks).

| Level | Cumulative lemmas | Approx. share of subtitle tokens covered [V computed, approximate; §Checks] |
|---|---|---|
| A1 | 1,000 | 87.0% |
| A2 | 2,000 | 91.3% |
| B1 | 3,000 | 93.4% |
| B2 | 5,000 | 95.7% |
| C1 | 8,000 | 97.3% |
| C2 | 12,000 | 98.3% |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ca.bandEdges`:

```
bandEdges: [500, 1_000, 2_000, 3_000, 5_000, 8_000, 12_000]
```

These are the same 7 edges as French [V-doc: `config.ts` line 67, `TargetLanguageConfig.swift`
line 250], giving bands 1–7, with band 8 beyond 12,000. They pass `bandEdgesProblems` (7 positive
ascending integers) [V-doc: `lexicon.ts`]. Catalan has no `CONFIG.languages` entry yet; adding
one is runtime work (STANDARD §4.2), not this file.

**A caution on the deep bands.** In the 3.27M-token primary, the lemma at rank 5,000 occurs 26
times (8 per million), the one at 8,000 occurs 12 times, and the one at 12,000 only 6 [V
computed]. Bands 6–8 are therefore noisy until the blend (§Build step 6) adds volume. Until then,
the build treats ranks beyond 5,000 as a coarse "rare" class for clip ranking, and does not use
the subtitle rank to order lessons there. **Fallback order for bands 6–8 before the blend:**
items of the B2–C2 concepts that draw from those bands are ordered by their count in the
written companion (CaText) and, for spoken-formal concepts, Parlament Parla, computed
server-side; where neither has the lemma, by the concept's thematic list, with frequency as a
tiebreak only [I: method]. The band assignment itself (which items count as band 6, 7 or 8)
still comes from the subtitle rank.

---

## Lessons and feed

**Lessons.** New items are ordered by lemma rank inside each concept [V-doc:
`vocabulary-frequency-plan.md` §3]. Each vocabulary concept of the map draws from these bands
(band numbers as above; "pinned" means the hand lists in §Build step 7):

| Concept (level) | Draws from bands | Notes |
|---|---|---|
| `everyday-vocab` (A1) | 1–2 | The spine: the most frequent nouns, adjectives and adverbs not claimed by a thematic concept |
| `numbers-time` (A1) | pinned, 1–2 | Numbers with *dos*/*dues* pinned |
| `family-vocab`, `food-drink-vocab`, `home-vocab`, `clothing-vocab`, `body-vocab`, `colors-vocab` (A1) | 1–2, band 3 capped | Thematic. Band 3 (beyond the A1 target of 1,000) supplies at most 20% of a concept's items, and only survival words, each flagged; anything beyond band 3 is a flagged survival exception, as French does [V-doc: §2.5; I: the 20% cap] |
| `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab` (A1) | 1–2, band 3 capped | as above |
| `days-months-seasons` (A1) | pinned | Days and months pinned |
| `common-adjectives`, `common-verbs` (A1) | 1–2 | Rank order directly; `aux-perif` uses of *anar* excluded from the verb rank |
| `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab` (A2) | 2–3, band 4 capped | Thematic. Band 4 (beyond the A2 target) at most 20% of items, survival words only, flagged [I: cap] |
| `quarts-time-system` (A2) | pinned | Under-ranked by subtitles; pinned to band 2 |
| `saber-vs-coneixer`, `anar-venir-portar-dur` (A2) | 1–2 | High-frequency verbs taught as contrasts |
| `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `festivals-and-traditions-vocab` (B1) | 3–4, band 5 capped | Band 5 (beyond the B1 target) at most 20% of items, flagged [I: cap] |
| `false-friends` (B1) | 1–5 | Chosen by native language from the top 5k, Spanish first |
| `regional-lexical-variation` (B1) | 1–4 (Central rank) | Valencian and Balearic equivalents of band 1–4 Central lemmas, from the variety tags |
| `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab` (B2) | 4–5, band 6 capped | Written companion (CaText) and Parlament Parla weight the rank here; band 6 at most 20% of items, ordered by the bands 6–8 fallback (§Targets and bands) |
| `word-building` (B2) | 3–6 | Derivational families of lemmas the learner already knows |
| `barbarisms-and-standard-equivalents` (B2) | Spanish-tagged class + 1–5 | The Spanish tokens from §Build step 5 against their standard Catalan lemma |
| `academic-lexicon`, `synonym-precision` (C1) | 5–7 | Written companion leads; bands 6–7 ordered by the fallback (§Targets and bands) until the blend |
| `proverbs-and-references` (C1) | n/a | Attested items only, not rank-driven |
| `colloquial-and-youth-lexicon` (C1) | 3–7 (pool rank) | Needs the pool captions; subtitles do not carry it [I] |
| `connotation-and-nuance`, `rare-and-literary-lexicon` (C2) | 6–8 | Written companion; ordered by the fallback (§Targets and bands) until the blend |

Phrasing and register concepts that list vocabulary can-dos (`idioms`, `verb-noun-collocations`,
`diminutives-et` and others) take collocates from bands 1–4. They are not rank-ordered
themselves.

**Feed.** This works as `vocabulary-frequency-plan.md` §3 [V-doc]:
- **Pre-teaching:** before a clip, show its 1–3 most frequent lemmas that the learner does not
  know yet. Spanish-tagged tokens are never pre-taught as Catalan.
- **Clip ranking:** clips are ranked by the share of their tokens in bands the learner has
  covered. Band 8 and Spanish-tagged tokens count as "unknown", but Spanish ones do not lower a
  clip's level for learners whose native language is Spanish.
- **Quick checks and tap-to-learn** draw from frequent lemmas the learner has not proven yet.
  The "top 500 word" badge marks band 1.
- **Variety-tagged lemmas** (Valencian, Balearic) count as known only when the learner knows the
  Central lemma **and** has proven `valencian-recognition-basics` (Valencian forms) or
  `regional-lexical-variation` / `balearic-recognition` (Balearic and other regional words), or
  has chosen the Valencian preference and met the form in a lesson. Before that, a variety-tagged
  lemma is "unknown" for clip ranking and a pre-teach candidate (shown with its Central
  equivalent).

---

## Checks

**Coverage of the primary** [V computed: `ca_full.txt` downloaded today; tokens = sum of the
count column; forms in file order]:

| Top forms | Share of tokens |
|---|---|
| 1,000 | 78.8% |
| 2,000 | 84.2% |
| 5,000 | 90.5% |
| 8,000 | 93.2% |
| 12,000 | 95.2% |

90% of tokens take 4,598 forms, 95% take 11,390 and 98% take 25,965.

**Approximate lemma coverage** [V computed, approximate]. Method: forms were mapped to lemmas with
Měchura's `lemmatization-ca.txt` (591,534 lemma–form pairs, ODbL, downloaded today). A form
absent from that list counts as its own lemma; this covers 50.4% of tokens, mostly base forms and
function words, which the list does not repeat. An ambiguous form (9.9% of tokens) goes to the
candidate lemma that is most frequent as a form. The bare clitic letters map to their full
pronoun or article. No l·l repair and no proper-noun filter were applied.
- Top 500 lemmas cover 82.0% of tokens.
- Top 1,000 cover 87.0%.
- Top 2,000 cover 91.3%.
- Top 3,000 cover 93.4%.
- Top 5,000 cover 95.7%.
- Top 8,000 cover 97.3%.
- Top 12,000 cover 98.3%.

95% coverage takes about 4,250 lemmas. This is close to French's subtitle curve (1,000 → 88.5%;
95% at about 3,000) [V-doc: `vocabulary-frequency-plan.md` summary]. It supports the default
targets. The real build, with spaCy, will move these figures by a few points [I].

**Known data problems in the primary** [V computed, unless tagged otherwise]:
1. **l·l words are split.** No form in `ca_full.txt` contains `·`. *pel·lícula* appears as
   *pel* + *lícula*: *lícula* is rank 1,277 and *lícules* rank 2,517, and *pel* (rank 128) is
   inflated. *col·legi* appears as *col* + *legi*, and *il·lusió* as *il* + *lusió*. The OPUS
   recount (§Build step 2) restores 4,405 l·l tokens in 599 types. Its top l·l words include
   *col·lega*, *pel·lícula*, *intel·ligent*, *excel·lent* and *tranquil·la*. Normalising the typed
   variants adds back forms such as *pel.lícula* (61 occurrences in OPUS).
2. **Hyphenated and apostrophised tokens are missing or split.** No form in the file contains
   `-` or `'`. The OPUS text has about 30,700 hyphenated enclitic sequences and about 92,700
   elided clitics (counted with a regular expression). The recount found 3,605,722 tokens
   against FrequencyWords' 3,267,645. In the recount's top 100, *me*, *se* and *te* appear,
   coming from enclitics, and are absent from FrequencyWords' top 100.
3. **Rank agreement**, FrequencyWords against the Catalan-aware OPUS recount: the top 100
   overlap is 97/100, the top 1,000 is 971/1,000, and the top 5,000 is 4,782/5,000. The
   rankings are stable apart from the repaired forms. Recount-only artefacts to filter include
   *dr* and *est*.
4. **Old and missing diacritics.** *adéu* (rank 376, 889 occurrences) is far ahead of *adeu*
   (rank 7,748, 23), so the 2016 respelling must be merged. Accentless forms such as *tambe*
   (4 occurrences) and *vosté* (120) are typos to map.
5. **Small corpus and noisy tail.** See §Targets and bands: the lemma at rank 12,000 occurs only
   6 times. Lemmas with ≥ 5 occurrences number 13,810.
6. **Variety skew.** The list has Valencian *eixir* at rank 5,285 against *sortir* at 278, and
   *xiquet* at rank 4,513 against *nen* at 400. Subtitles are Central-leaning [I], so the
   variety tags and pinned equivalents (§Build step 7) carry Valencian until À Punt pool
   captions arrive.
7. **Translated register** [I]. Subtitle Catalan is mostly translated fiction. Expect
   over-ranking of film vocabulary (*senyor* is rank 101 [V computed]; swearing; police and
   crime words) and under-ranking of everyday native talk. The pool blend corrects for this.

**Cross-checks to run in the build** (not done today):
- **SUBTLEX-CAT** (internal, once obtained): top-1k and top-5k overlap, and Spearman ρ on
  shared forms.
- **wordfreq `ca`** (internal, server-side): the same overlap measures. Its package install
  was not permitted in this session, so this is not done yet.
- **CaText and Parlament Parla**: written and formal-spoken divergence. French saw 92% overlap
  between subtitle sources and 72% against books [V-doc], so expect a similar gap.
- **Lemmatisers**: spaCy against simplemma disagreements on the top 5k, adjudicated.
- **Contact-pattern counts** (§Build step 5): *o sigui*, *tenir que* + infinitive, *els hi*
  before a verb, *lo* + adjective, per million tokens, reported beside the Spanish-token counts.
- **Post-2016 merges** (§Build step 3): the share of *venen*, *dona*, *net*, *soc* split by part
  of speech, checked by hand on a sample of 100 each.
- **App content audit**: how many of the top 1,000 lemmas Okiri's Catalan content teaches,
  as `vocabulary-frequency-plan.md` §2 did for French. Not possible yet, because there is no
  Catalan lesson content.

**Actions.**
1. Ask the SUBTLEX-CAT authors (URV) for the norms file and a commercial licence.
2. Report the l·l, hyphen and apostrophe tokenisation problem to the FrequencyWords maintainer.
3. Read the Leipzig licence page once it can be reached without bypassing the bot challenge.

**Reproduce the numbers.** The scripts that produced them were run from the scratchpad, not
committed:
- the coverage figures: sum of counts and cumulative shares over `ca_full.txt`, with the
  Měchura form-to-lemma join;
- the recount: OPUS `ca.txt.gz`, lower-cased; typed l·l variants normalised; tokens matched as
  letter runs joined by `·`, with apostrophes and hyphens acting as separators.
