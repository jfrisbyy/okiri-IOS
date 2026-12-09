# isiZulu (zu): frequency vocabulary plan

```gate
language: zu
primary_source: FLEURS zu_za transcripts (google/fleurs, data/zu_za train.tsv, dev.tsv, test.tsv; transcription column only): 4,066 rows, 1,970 unique sentences, 30,205 running words
primary_url: https://huggingface.co/datasets/google/fleurs
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY-SA 4.0 legal code and the FLORES README read with curl; FLEURS card CC BY 4.0 read earlier the same day) (cautious reading, lead session 9 Dec: FLEURS transcripts are FLORES-200 sentences; the FLORES README, read with curl 2026-12-09 [V], says "FLORES-200: CC-BY-SA 4.0"; the FLEURS card says CC BY 4.0; counsel decides, see reviews)
commercial_use: yes
share_alike: yes (cautious reading, lead session 9 Dec: FLEURS transcripts are FLORES-200 sentences; the FLORES README, read with curl 2026-12-09 [V], says "FLORES-200: CC-BY-SA 4.0"; the FLEURS card says CC BY 4.0; counsel decides, see reviews)
lemmatised: no
lemmatiser: ZulMorph 1.0.5 (PyPI zulmorph, Apache-2.0 as published, read 2026-12-09 by the author [V]) with Okiri's lemma rules; the NCHLT isiZulu Lemmatiser LemmaList (CC BY 2.5 ZA) as a cross-check only; the foma licence ZulMorph depends on is not yet read (owner row O5 in reviews/zu.md)
version_pin: google/fleurs commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (lastModified 2026-05-15), read via the Hugging Face API 2026-12-09 [V]; sha256 train.tsv 2571f6ef…548, dev.tsv 40b74049…fe2, test.tsv 7965e69f…fd9
companion_source: NCHLT Clean isiZulu Text Corpus v2.0 (SADiLaR https://hdl.handle.net/20.500.12185/321), Creative Commons Attribution 2.5 South Africa, licence field re-read in the SADiLaR API 2026-12-09 [V]; commercial use allowed with attribution, but CC BY 2.5 ZA is not in the standard's allowed set (owner row M1)
written_by: Claude (AI), session 8 (languages B), 2026-12-09; migrated from the interim notes/zu.md §4 to docs/languages/STANDARD.md §2.4
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.4 on 9 December 2026 from the interim
notes' §4 ("Frequency vocabulary plan"), which both AI reviewers saw (`reviews/zu.md`, findings
B5, B7, B8). It applies `docs/vocabulary-frequency-plan.md` (French) to isiZulu: the most-used
words surface first, in lessons and in the feed (owner decision D4). **AI only**; no lawyer has
reviewed any licence reading here.

**The primary changed in the migration** (post-review change M3 in `reviews/zu.md`). The interim
plan made the **NCHLT isiZulu Text Corpora** the primary. Its licence, Creative Commons
Attribution 2.5 South Africa, allows commercial use with attribution and has no NonCommercial,
NoDerivatives or ShareAlike term: the legal code read again today grants the rights "to create and
reproduce Derivative Works; to distribute copies of, display publicly, perform publicly, and
broadcast, the Work" and contains no "commercial" restriction
(https://creativecommons.org/licenses/by/2.5/za/legalcode) [V, 2026-12-09]; the SADiLaR record's
licence field still reads "Creative Commons Attribution 2.5 South Africa License" [V, SADiLaR
search API, 2026-12-09]. But **CC BY 2.5 ZA is not in the standard's allowed set** (`STANDARD.md`
§2.4 and the suite list CC0-1.0, CC-BY-4.0, CC-BY-3.0, CC-BY-SA-4.0, CC-BY-SA-3.0, ODbL-1.0,
PDDL-1.0, MIT, Apache-2.0, public-domain, okiri-own). So the primary that clears the rule is
**FLEURS `zu_za`** (CC BY 4.0, re-read today). FLEURS is small (30,205 running words) and
read-speech of written FLORES sentences, so it ranks only the **core** (about the top 300–500
lemmas). NCHLT stays in the plan as the **companion** for ranks past the core, pending the owner
(row M1 in `reviews/zu.md`, map judgement call 28): either the standard's allowed set gains
`cc-by-2.5` (ported licences), or the owner accepts NCHLT as a companion as it stands, or ranks
past the core wait for the pool transcripts.

**Licence read today (9 December 2026) [V]:**
- **CC BY 4.0 legal code** at https://creativecommons.org/licenses/by/4.0/legalcode.en: §2(a)(1)
  grants the right to "reproduce and Share the Licensed Material, in whole or in part; and
  produce, reproduce, and Share Adapted Material"; §3(a)(1) asks the user to "retain the following
  if it is supplied by the Licensor with the Licensed Material: identification of the creator(s)
  …"; the text has no NonCommercial and no ShareAlike term.
- **FLEURS dataset card** (`google/fleurs`, README at
  https://huggingface.co/datasets/google/fleurs/raw/main/README.md): YAML `license: cc-by-4.0`
  and "All datasets are licensed under the Creative Commons license (CC-BY)"; the Hub API
  (https://huggingface.co/api/datasets/google/fleurs) returns the tag `license:cc-by-4.0`, sha
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, lastModified 2026-05-15.
- **CC BY 2.5 ZA legal code** and the **SADiLaR licence fields** of the NCHLT records (companion;
  above and in Sources).

---

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **FLEURS `zu_za`** transcripts | Word-form counts of read FLORES sentences | Wikipedia-style news and travel prose, read aloud | 4,066 rows, 1,970 unique sentences, 30,205 tokens, 14,843 types (Okiri tokeniser, letters with internal hyphen or apostrophe) | CC BY 4.0 | [V] card, Hub tag and legal code read 2026-12-09; counts [V computed 2026-12-09] | **primary** (core ranks) |
| **NCHLT Clean isiZulu Text Corpus v2.0** (`corpora.nchlt.zu.zip`) | Word-form counts; frequency lexicon `FREQ.LEX.NCHLT.zu.txt` (54,370 lines); NE lists | 926 documents, mostly South African government text plus about 20% PulaImvula farming-magazine files (190 of 926, Reviewer B's count) | 1,471,565 tokens, 195,405 types [V computed by the author, 9 Dec 2026] | CC BY 2.5 ZA | [V] SADiLaR licence field re-read 2026-12-09; README section 4 and file header read by the author 9 Dec 2026 | **companion** for ranks past the core, pending owner (M1) |
| **African Storybook isiZulu** (CC BY 4.0 items only) | Narrative, child-directed text | 405 books: 163 approved CC BY + 129 unapproved CC BY; 31 + 9 CC BY-NC refused; 73 with no licence string excluded until hand-checked | not counted | CC BY 4.0 per item | [V-doc `docs/content-sources/by-language/african-creole.md` §12.1] | **companion** for A1–B2 low bands (resolver addition, B7) |
| Okiri pool transcripts (feed captions, second-recogniser checked) | Spoken counts | Feed clips | target ≥ 1.5–2M running words; not yet collected | Okiri's own counts; storage terms open | [V-doc `vocabulary-frequency-plan.md` §1.3, `docs/languages/zu.md` §2.1] | **companion**, long-term main ranking signal (okiri-own) |
| Ukhozi FM and SABC Izindaba transcribed by Okiri | Spoken standard register | Radio and TV | none yet | counting only; audio rights stay with SABC | [V-doc] | companion (counting only) |
| NCHLT isiZulu POS and Lemma annotated corpus (hdl 20.500.12185/712) | Gold lemmas and POS | NCHLT text | 45,921 tokens | CC BY 4.0 | [V] licence field re-read 2026-12-09 | lemmatiser test set |
| Morphologically annotated corpus for isiZulu (hdl 20.500.12185/678) | Gold morphology | NCHLT text | 45,933 tokens | CC BY 4.0 | [V] read by the author 9 Dec 2026 | lemmatiser test set |
| NCHLT isiZulu Lemmatiser (hdl 20.500.12185/317) | `LemmaList.txt` form→lemma (11,430 lines), noun and verb lists | — | covers 53.9% of NCHLT clean tokens, 2,098 lemmas [V computed by the author] | CC BY 2.5 ZA | [V] by the author 9 Dec 2026 | cross-check internal (over-reduces) |
| NCHLT isiZulu Speech Corpus (hdl 20.500.12185/275) | Prompted read speech | prompts drawn from NCHLT text | not counted | CC BY 3.0 | [V] licence field read 2026-12-09 | rejected as a frequency source (prompt text, not usage); ASR data only |
| FineWeb-2 `zul_Latn` | Web text counts | Common Crawl | not counted here | ODC-By 1.0 plus Common Crawl Terms of Use | [V] card read by the author 9 Dec 2026 | cross-check internal (variant table, analyser lexicon); never shipped |
| MADLAD-400 `zu` | Web text | Common Crawl | — | ODC-By | [V-doc `docs/languages/zu.md`] | cross-check internal (lexicon attestation) |
| isiZulu Wikipedia | Encyclopaedic text | Wikipedia | — | CC BY-SA | [V-doc] | rejected for the shipped table (would make it CC BY-SA) |
| Leipzig Corpora Collection (Zulu) | Web and news counts | — | — | **not cleared**: anti-bot challenge page on 9 Dec 2026 | [V] | rejected until a human reads the licence (owner O5) |
| FrequencyWords | OpenSubtitles counts | — | — | not checked: `zu_50k.txt` HTTP 429 on 9 Dec 2026, and HTTP 404 when the same raw URL was fetched again in the evidence pass (2026-12-09), so whether a Zulu list exists is unresolved; OpenSubtitles has no en–zu pair [V-doc] | [V] | rejected (a list, if any, would be tiny) |
| wordfreq | — | — | — | no Zulu in the README language table | [V] by the author 9 Dec 2026 | rejected |

**Why FLEURS is primary:** it is the only isiZulu frequency source found whose licence is in the
standard's allowed set *and* which is real running text: CC BY 4.0, read today. It is small and
read-style, so it **ranks the core only**; the government-heavy NCHLT corpus (1.47M tokens)
extends the ranks once the owner clears it (M1), re-weighted by African Storybook (narrative) and,
later, the pool transcripts (speech) *(judgement)*. The brief's principle "real speech first"
(`docs/languages/zu.md` §2 [V-doc]) is kept by freezing no A1–A2 band on one source (Targets and
bands).

**Fallback if NCHLT is not cleared:** FLEURS + African Storybook CC BY 4.0 items + pool
transcripts (all clear), with ranks past the core waiting for the pool.

## Licence obligations

**Lead change (9 Dec):** the gate now declares the stricter licence of the underlying FLORES-200 text, CC BY-SA 4.0: a rank file bundled in the app ships as a separate CC BY-SA 4.0 file with attribution (FLORES-200/Meta, FLEURS/Google). Server-side ranking triggers nothing. Counsel decides which licence governs (owner).


Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **FLEURS (CC BY 4.0):** attribution only, no share-alike. A lemma rank table derived from the
  transcripts is Adapted Material that Okiri may license on its own terms. **Server-side ranking**
  (Supabase `word_frequency`; clients get "teach next") needs the credit as good practice; a
  **bundled rank file** needs the §3(a) attribution (creator, licence URI, indication of changes)
  in About → Credits and the file header. The glosses file is Okiri's own work and is kept
  separate from the rank file.
- **NCHLT companion (CC BY 2.5 ZA), if the owner clears it:** not share-alike. A derived rank
  table is a Derivative Work, licensable on Okiri's terms with the full credit §4(b) of the legal
  code asks for (title, licensor URI, a credit identifying use in a Derivative Work, prominence
  equal to other data credits): "Lemma ranks derived from NCHLT Clean isiZulu Text Corpus v2.0,
  South African Department of Arts and Culture & Centre for Text Technology (CTexT, North-West
  University), https://hdl.handle.net/20.500.12185/321, licensed CC BY 2.5 ZA
  (https://creativecommons.org/licenses/by/2.5/za/)". The DRM clause of §4 applies to the Work
  (the corpus), which Okiri does not ship. **Lawyer check** (owner O5): CC BY 2.5 ZA over
  government documents and third-party PulaImvula magazine files.
- **African Storybook (CC BY 4.0 items):** attribution per item; the shipped table carries a
  per-item credit list.
- **Never in the shipped table:** FineWeb-2 and MADLAD counts (merging makes the table an ODC-By
  derivative database, `notes/sw.md` §4.7 pattern) and Wikipedia counts (CC BY-SA). They stay
  server-side checks.
- **Rule:** the shipped table is built from FLEURS + African Storybook CC BY 4.0 items + Okiri's
  own transcript counts, and NCHLT only after M1 *(judgement)*.
- **Lemmatiser data:** NCHLT LemmaList (CC BY 2.5 ZA) and the gold corpora (CC BY 4.0) need
  attribution if any derived lookup ships; ZulMorph (Apache 2.0) needs its licence and NOTICE
  retained if bundled; server-side use needs neither in the app.

## Build

- **Tokenisation:** Unicode letter tokens with internal hyphens and apostrophes; numbers, URLs and
  e-mail removed; NFC; lower-case for counting. Okiri code, no third-party licence.
- **Conjunctive writing is the main problem.** isiZulu joins concords, tense markers, locatives
  and possessives to the word, so word forms scatter: FLEURS has 14,843 types in 30,205 tokens
  [V computed, 9 Dec 2026], NCHLT 195,405 types in 1.47M tokens, 58.9% of them once [V computed
  by the author]. **Lemmatise before setting any band.**
- **Lemmatisation:** ZulMorph analyses each token to root + class; Okiri's rules choose the lemma
  (map "What counts as a lemma"): noun stem with its class pair; verb root with transparent
  extensions stripped and lexicalised ones kept (*-sebenzisa*); adjective and relative stems;
  function words and concords pinned; loans tagged by origin; English spans counted separately
  [V-doc `zu.md`]. ZulMorph + rules are measured on the two CC BY 4.0 gold corpora before ranking.
  The NCHLT LemmaList over-reduces (a causative mapped to its base root; a *kufanele* form mapped
  to *-fana*) [V computed by the author, inspection], so it is a cross-check only.
- **Clitic and coalescence splitting:** coalesced forms (na-, nga-, njenga-, possessives, kuna-)
  are split by the analyser into morpheme + noun lemma.
- **Hyphens and capitals:** hyphenated loans are split at the hyphen (prefix to the class, stem to
  the loan lemma with an English or Afrikaans origin tag); capitals inside words are folded for
  counting (*eThekwini* under its stem with a proper-noun tag).
- **Variants:** known pairs merged under one headword with a variant tag (*namuhla* / *namhlanje*:
  27 and 1 tokens in FLEURS [V computed, 9 Dec 2026]; 315 and 211 in NCHLT [V computed by the
  author]); the variant table is learnt from FineWeb-2 and FLEURS. **Click letters are never
  folded.** Disjunctive spellings in older or chat text are re-joined before counting.
- **Filtering:** proper nouns and NCHLT NE-list entries (`NELIST.NCHLT.zu.txt`) excluded from
  bands; **domain correction** for the companion: cap any single NCHLT document at 0.5% of tokens
  and down-weight government-only lemmas until the spoken sources are merged *(judgement)*.
- **Hand-pinned lists:** subject, object and possessive concords; absolute and class pronouns;
  the function words *futhi, kodwa, uma, lapho, ukuthi, manje, kakhulu, noma, kanye*; greetings
  and kin address; numbers 1–10 and the English-number tolerance; days and months.
- **Each lemma carries:** class pair (nouns), stem type (adjective or relative), origin tag,
  register flag (formal, urban, slang), the source of its rank (FLEURS core, NCHLT, ASb, pool) and
  a "spoken attested" flag from pool transcripts.
- **Version pin:** the FLEURS commit and file hashes in the gate block; NCHLT `corpora.nchlt.zu.zip`
  dated 2014-05-30, 14,032,245 bytes [V, by the author 9 Dec 2026].

## Targets and bands

Cumulative receptive targets from the map (planning numbers, not measured; no isiZulu per-level
measurement is known [I]): **~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+** for A1–C2. They
are below the default 1k/2k/3k/5k/8k/12k at C1–C2 because the map follows the Somali and Tagalog
maps for a less-resourced language *(judgement)*.

| Level | Cumulative lemmas | Rank band owned | Themed concepts own (≈) | Residual (≈) carried by |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | ~750 (`everyday-vocab` 300 + 14 themed ids ~450) | ~250, `everyday-vocab` (extended to the whole residual) |
| A2 | ~2,000 | 1,001–2,000 | ~310 | ~690, feed pre-teaching + VocabularyModel |
| B1 | ~3,000 | 2,001–3,000 | ~380 (with `confusable-verbs-zu`, ~12 pairs) | ~620, feed pre-teaching + VocabularyModel |
| B2 | ~5,000 | 3,001–5,000 | ~490 | ~1,510, feed pre-teaching + VocabularyModel |
| C1 | ~7,000+ | 5,001–7,000 | ~600 with C2 | rest, feed pre-teaching + VocabularyModel |
| C2 | ~10,000+ | 7,001–10,000 | `rare-and-literary-lexicon` | rest |

- **Residual rule** (resolver addition, B5): residual lemmas are not concepts. They are taught as
  feed pre-teaching from clip band shares and tracked per lemma by `VocabularyModel` (FE-6;
  `State/AppStore.swift`, `Models/ComprehensionContract.swift` [V-doc code]), with the same
  evidence kinds (tap + check = rec; retype or Say-it = recall). They do not gate concept mastery
  or level-up.
- **Freeze criterion** (resolver addition, B7): no A1–A2 band is frozen on one source. It needs
  FLEURS (core) + NCHLT (if cleared, with the domain correction) + African Storybook CC BY items,
  and is re-ranked when the pool transcripts reach 1.5–2M words.
- **Survival vocabulary** (greetings, kin address, taxi and spaza words, numbers) is taught at its
  concept's level whatever its rank; government-domain lemmas are held back from A1–A2 unless a
  spoken source confirms them.
- **Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.zu.bandEdges` (when
  isiZulu is wired): `[500, 1_000, 2_000, 3_000, 5_000, 7_000, 10_000]` *(judgement)*: the French
  shape with the C1 and C2 edges at the isiZulu targets. Not wired in this session.

## Lessons and feed

- **Vocabulary concepts draw from bands:** A1 themed concepts (`everyday-vocab`, `family-vocab`,
  `food-drink-vocab` …) from ranks 1–1,000 plus pinned items (`numbers-time`,
  `days-months-seasons` are pinned); A2 themed concepts from 1,001–2,000; B1 (`work-and-study-vocab`,
  `technology-internet-vocab`, `everyday-admin-vocab`, `confusable-verbs-zu` …) from 2,001–3,000,
  where the NCHLT government skew is useful (*isicelo*, *umthetho*); B2 news, politics, business
  and science concepts from 3,001–5,000; C1–C2 lexicon concepts from 5,001+, with proverbs,
  ideophones and praise items chosen from attested sources, not by rank (map grading note 5)
  [V-doc `notes/zu.md` vocabulary entries].
- **Size targets:** per vocabulary entry in `notes/zu.md` (Form field).
- **Feed:** clip ranking prefers clips whose lemmas fall mostly in the learner's band and below;
  pre-teaching picks the highest-rank unknown lemmas of a clip; English spans are not counted as
  isiZulu vocabulary; tap-to-learn resolves a tapped word to its lemma, which needs ZulMorph
  segmentation (owner row O2) [V-doc map code-switching rule 4, `notes/zu.md` feed path].

## Checks

- **FLEURS today** [V computed, 9 Dec 2026, Okiri tokeniser]: 30,205 tokens, 14,843 types; top
  forms *futhi* 424, *kanye* 422, *ukuthi* 310, *noma* 309, *kakhulu* 187, *lapho* 140, *uma* 133,
  *abantu* 123, *kodwa* 119, *phakathi* 108. The map's 8 December count (30,221 words, 15,320
  types) used a different tokeniser.
- **NCHLT** [V computed by the author, 9 Dec 2026]: top 1,000 word forms cover 41.0% of tokens,
  5,000 61.9%, 20,000 78.8%; 90% coverage needs 64,244 forms. Top forms are function words and
  government nouns (*noma, ukuthi, kanye, uma, futhi, kufanele, lapho, ukuze, kumele* … *isicelo,
  umthetho*): the function words match FLEURS; *kufanele*, *kumele*, *isicelo*, *umthetho* show the
  government skew.
- **Lemma coverage:** the NCHLT LemmaList maps 53.9% of NCHLT tokens to 2,098 lemmas [V computed by
  the author], so the A1–A2 bands are plausible. ZulMorph lemma coverage is **not computed yet**.
- **Attestation counts used by the reviews:** *woza* 2 and *yiza* 0 tokens in FLEURS; *yini* 17,
  *angithi* 0 [V computed, 9 Dec 2026]. FLEURS is read written prose, so absence there says little
  about speech (owner rows O12, O13).
- **Known data problems:** FLEURS is read-speech of translated FLORES sentences (news and travel
  register, few greetings or imperatives); NCHLT is government-heavy with magazine content; word
  forms scatter under conjunctive writing; English spans in urban text; spelling variants.
- **Cross-checks still to run:** FLEURS against NCHLT rank correlation for the top 300 lemmas;
  ZulMorph accuracy on the gold corpora; African Storybook counts once the 73 unlicensed books are
  hand-checked; the pool once it reaches 1.5M words. Not computed yet.
