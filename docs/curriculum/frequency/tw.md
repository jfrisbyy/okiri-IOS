```gate
language: tw
primary_source: WAXAL v2.0.0, Akan ASR transcripts (config aka_asr, University of Ghana; `transcription` column; Akan natural speech describing pictures)
primary_url: https://huggingface.co/datasets/google/WaxalNLP
primary_licence: CC-BY-4.0
licence_url: https://creativecommons.org/licenses/by/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY 4.0 legal code re-read at licence_url in the migration: grant, §3(a) attribution, Adapter's License clause, §4 database rights, no NonCommercial term; WAXAL card re-read the same day at https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md: "University of Ghana / Akan, Ewe, Dagbani, Dagaare, Ikposo / CC-BY-4.0" in the ASR table, "Current Version: 2.0.0", "Last Updated: 03/2026")
commercial_use: yes
share_alike: no
lemmatised: no
lemmatiser: Okiri's own rule-based Twi prefix analyser (docs/languages/tw.md §2.2; not written yet; Okiri-owned code, no third-party licence)
version_pin: google/WaxalNLP revision 5f4d8ca24f2b9d168b2ee545f1febaaff4b40580 (Hugging Face API, lastModified 2026-09-01, re-read 2026-12-09 [V]); files data/ASR/aka/aka-test-00000.parquet and aka-train-00000…00005.parquet
```

# Twi (tw): frequency vocabulary plan

**Status:** migrated on 9 December 2026 (session 8) to `docs/languages/STANDARD.md` §2.4 from the
interim notes (old `notes/tw.md` §4, reviewed in `docs/curriculum/reviews/tw.md`, findings B1,
B8, B9, B13). It applies `docs/vocabulary-frequency-plan.md` (French) to Twi: the most-used words
surface first, in lessons and in the feed (owner decision D4). AI-written; no native speaker
checked the lists, and none is promised.

**The primary did not change in the migration.** The interim primary, the WAXAL Akan ASR
transcripts under **CC BY 4.0**, is in the standard's allowed set and clears commercial use.
Re-read today (9 December 2026) [V]: the CC BY 4.0 legal code at
https://creativecommons.org/licenses/by/4.0/legalcode.en ("the Licensor hereby grants You a
worldwide, royalty-free, non-sublicensable, non-exclusive, irrevocable license to exercise the
Licensed Rights in the Licensed Material to: reproduce and Share the Licensed Material, in whole
or in part; and produce, reproduce, and Share Adapted Material"; no NonCommercial or
NoDerivatives term); and the WAXAL dataset card, whose ASR provider table lists "University of
Ghana | Akan, Ewe, Dagbani, Dagaare, Ikposo | `CC-BY-4.0`" and whose TTS table lists "University
of Ghana | Akan (Fante, Twi), Baoule, Ewe | `CC-BY-4.0`". The card's top-level metadata still
lists both `cc-by-sa-4.0` and `cc-by-4.0` for the whole multi-language dataset; the per-provider
table is specific, so Akan is treated as CC BY 4.0, and the one-line confirmation stays an owner
item (`reviews/tw.md`). The Hugging Face API still gives revision
`5f4d8ca24f2b9d168b2ee545f1febaaff4b40580`, lastModified 2026-09-01, gated False [V, re-read
today].

**Evidence tags.** [V] opened at the URL given on the stated date; [V computed] counted from the
named file on 9 December 2026 (author and resolver); [V-doc] from an Okiri document; [I] the
author's knowledge; *(judgement)* a policy choice.

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **WAXAL `aka_asr`** (Google Research; University of Ghana), v2.0.0 | Word-form counts from natural speech, then lemma counts after the prefix analyser | People describing pictures in Akan, with English loans as spoken | train 10,107 and test 1,522 utterances; train 348,601 tokens, 14,905 types; test 51,815 tokens, 4,711 types (±2 by tokeniser) [V computed] | CC BY 4.0 (provider table) | [V] card and legal code re-read 9 Dec 2026 | **primary** |
| UGSpeechData (University of Ghana, Science Data Bank, DOI 10.57760/sciencedb.22298) | Upstream of WAXAL Akan; extra transcripts after de-duplication | Same project | not measured | CC BY 4.0 (landing-page metadata) | [V, opened 9 Dec 2026 by the author] | companion |
| WAXAL `twi_tts` | Read, Asante-spelled sentences: spelling reference | Scripted TTS prompts | 104 test transcripts, 4 speakers [V, map] | CC BY 4.0 (TTS provider table) | [V] | companion (spelling only, not ranking) |
| Okiri pool transcripts | Own ASR on allowlisted Kumawood, comedy, radio; AI-reviewer-corrected sample | Okiri's own counts | grows | storage terms open [V-doc `docs/languages/tw.md` §2.1] | [V-doc] | companion (long-term primary for B1 and up) |
| African Storybook, Asante Twi | Written A1–A2 comparison | 79 books | small | CC BY 4.0 per book for most [V-doc `content-sources/by-language/african-creole.md` §0] | per-book check before use | companion (never for ranking alone) |
| Common Voice `tw` | Read-speech prompts | Common Voice | small | CC0 [V-doc]; moved to Mozilla Data Collective from October 2025 [V, HF record] | MDC terms not read | companion only after the MDC terms are read (owner item) |
| FineWeb-2 `twi_Latn` | Written web text | Common Crawl; 82% Bible and Jehovah's Witness pages [V, map] | 6,023 documents in the first file [V, map] | ODC-By 1.0 + Common Crawl terms [V-doc] | not in the standard's allowed set | **cross-check internal** (spelling variants only, never ranking) |
| MasakhaPOS Twi split | POS-tagged tokens | `data/twi/train.txt`, 24,242 lines [V, resolver] | small | POS data CC-BY-4.0-NC [V] | NonCommercial | rejected for the product; internal evaluation only with owner acceptance (owner item) |
| BibleTTS Akan; Twi Wikipedia | Bible and encyclopaedic text | — | — | CC BY-SA 4.0 | [V-doc] | rejected for ranking (keeps share-alike out of the table; Bible register) |

**Reason for the choice** (old notes §4.1): it is natural spoken Akan with English loans as
spoken, it is licence-clear for a paid app, and the written alternative (FineWeb-2) is 82% Bible
and Jehovah's Witness text [V-doc: map and `docs/languages/tw.md` §2]. Its known skew (a
picture-description task, some Fante speakers) is handled in Build and Checks.

**The primary as read by the author on 9 December 2026** (old notes §4.1, kept):

- **What:** the `transcription` field of `google/WaxalNLP`, config `aka_asr` (Akan natural
  speech, people describing pictures), 10,107 train and 1,522 test utterances read today
  [V computed].
- **Licence checked at the source today (9 December 2026):** the dataset card
  https://huggingface.co/datasets/google/WaxalNLP (README, "Current Version: 2.0.0", "Last
  Updated: 03/2026") lists, in its ASR table, "University of Ghana | Akan, Ewe, Dagbani,
  Dagaare, Ikposo | `CC-BY-4.0`", and in its curation table "University of Ghana |
  UGSpeechData | `CC BY 4.0`" [V]. It also says: "Please check the license for the specific
  languages you are using, as they may differ between providers." The card's top-level
  metadata lists both `cc-by-sa-4.0` and `cc-by-4.0` for the whole multi-language dataset
  [V]; the per-provider table puts Akan under CC BY 4.0. Treat Akan as CC BY 4.0 and keep the
  card's wording on file (open question 1).
- **Licence wording (CC BY 4.0 legal code, read today at
  https://creativecommons.org/licenses/by/4.0/legalcode.en):** "the Licensor hereby grants You
  a worldwide, royalty-free, non-sublicensable, non-exclusive, irrevocable license to exercise
  the Licensed Rights in the Licensed Material to: reproduce and Share the Licensed Material,
  in whole or in part; and produce, reproduce, and Share Adapted Material." Attribution (§3(a)):
  "If You Share the Licensed Material (including in modified form), You must: retain …
  identification of the creator(s) …; a notice that refers to this Public License; … indicate
  if You modified the Licensed Material …". No share-alike clause; "If You Share Adapted
  Material You produce, the Adapter's License You apply must not prevent recipients of the
  Adapted Material from complying with this Public License." Database right (§4): "if You
  include all or a substantial portion of the database contents in a database in which You
  have Sui Generis Database Rights, then the database … (but not its individual contents) is
  Adapted Material; and You must comply with the conditions in Section 3(a) if You Share all
  or a substantial portion of the contents of the database." [V]
- **Commercial use:** allowed; no NonCommercial term [V].
- **Why it is the primary:** it is natural spoken Akan with English loans as spoken, it is
  licence-clear for a paid app, and the written alternative (FineWeb-2) is 82% Bible and
  Jehovah's Witness text [V-doc: map and `docs/languages/tw.md` §2].

**Fallbacks and companions as planned** (old notes §4.2, kept):

1. **UGSpeechData** (University of Ghana, Science Data Bank, DOI 10.57760/sciencedb.22298):
   its landing page's metadata gives `"license":"https://creativecommons.org/licenses/by/4.0/"`
   [V, opened today]. The upstream of WAXAL Akan; use for de-duplicated extra transcripts.
2. **WAXAL `twi_tts`** (CC-BY-4.0 per the same card [V]): read, Asante-spelled sentences; a
   spelling reference, not a ranking source (scripted text).
3. **Okiri pool transcripts** (own ASR on allowlisted Kumawood, comedy, radio; an
   AI-reviewer-corrected sample): the long-term primary for B1 and up; counts only, never redistributed
   [V-doc: `docs/languages/tw.md` §2.1].
4. **Common Voice `tw`** (CC0 [V-doc]); its Hugging Face record says datasets moved to Mozilla
   Data Collective from October 2025 [V]; the Collective's terms were not read today, so it is
   **used only after the MDC terms are read**.
6. **African Storybook, Asante Twi** (79 books; CC BY 4.0 per book for most of the
   collection, per-book licence checked before use) [V-doc: `content-sources/by-language/african-creole.md`
   §0]: a licence-clear written comparison source for A1–A2 coverage, never for ranking
   alone (resolver, 9 Dec 2026).
5. **FineWeb-2 `twi_Latn`** (ODC-By 1.0 plus Common Crawl terms [V-doc]): written comparison
   and spelling variants only, never ranking.
- **Excluded:** BibleTTS (CC BY-SA 4.0, Bible register) and Twi Wikipedia (CC BY-SA) from the
  ranking table, so that share-alike never reaches it. **MasakhaPOS** has a Twi split
  (`data/twi/`, opened by the resolver 9 Dec 2026 [V]), but the POS data is CC-BY-4.0-NC [V],
  so it is excluded for a paid app; it may serve only as an internal evaluation set for the
  prefix analyser if the owner accepts the NC risk, or after a commercial permission request
  to Masakhane (§5 item 11).

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (old notes §4.6, corrected by the resolver for
finding B8):

- **None from the primary.** CC BY 4.0 has no share-alike term. If a derived rank table is
  bundled in the app (`vocabulary-frequency-plan.md` §1.2 case B), Okiri must credit the
  University of Ghana and Google Research (WAXAL), name CC BY 4.0 with a link, say the data
  was modified (normalised, filtered, lemmatised, re-ranked), and not apply terms or
  technological measures that stop recipients exercising the licence on that file; publishing
  the same file DRM-free at a public URL is the cheap safeguard the plan already recommends.
  The table may carry any licence that does not prevent recipients from complying with
  CC BY 4.0 (§3(a)(4), the Adapter's License clause quoted under Sources; corrected by the resolver).
- **Attribution line** for any shipped derivative: "Contains data derived from WAXAL v2.0.0
  (Google Research; Akan ASR provided by the University of Ghana),
  https://huggingface.co/datasets/google/WaxalNLP at revision
  5f4d8ca24f2b9d168b2ee545f1febaaff4b40580, licensed CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/). Modified by Okiri: normalised, filtered,
  lemmatised and re-ranked." Cite the card's requested reference (bibtex `waxal2026`,
  arXiv:2602.02734) in the credits [V: card read by reviewer B; revision hash from the
  Hugging Face API, read by the resolver 9 Dec 2026, lastModified 2026-09-01].
- **Server-only use** (case A) requires nothing beyond good-practice attribution.
- **Keep the table free of share-alike inputs:** no BibleTTS, Wikipedia or CC BY-SA WAXAL
  languages in the Twi ranking. If any is added, the bundled table falls under CC BY-SA 4.0
  and §1.2 of the plan applies in full.
- FineWeb-2 used for comparison only adds ODC-By attribution if any of its counts ship.

## Build

**Lemmatiser and segmenter** (old notes §4.3):

- **No open Twi lemmatiser or POS tagger was found that is licence-clear** [I]. MasakhaPOS
  has Twi POS data but under CC-BY-4.0-NC [V, above]. Okiri builds its own rule-based prefix analyser
  (`docs/languages/tw.md` §2.2): Okiri-owned code, no third-party licence. It strips subject
  prefixes, aspect prefixes (*re-*, *bɛ-*/*mɛ-*, *a-*/*wa-*, *rebɛ-*, *kɔ-*), nasal negation
  with assimilation, the past length and Asante *-ɛ*, and noun plural prefixes and *-foɔ* as a
  separate pass; checked on 500 hand-analysed forms by an AI reviewer pair; no native
  checker is assumed (open question 3).
- **Segmenter:** whitespace and punctuation after normalisation; apostrophe contractions split
  into possessive + noun (*w'* → *wo*); serial-verb combinations counted as phrase entries in
  a second pass.

**Normalisation and filtering, as run on 9 December 2026** (old notes §4.4):

- NFC; look-alikes mapped to canonical ɛ U+025B and ɔ U+0254 (ℇ, Ↄ, ↄ, ε, ᴐ, ɜ); ’ → ';
  lower-case; tokens `[a-zɛɔ0-9']+` [V computed].
- **Fante filter:** a speaker is "Fante-leaning" when Fante marker forms (*dze*, *nyimpa*,
  *tsir*, *dzi*, *hɔn*, *kor*, *ɔmo*, *do*, *nkwadaa* …) exceed 30% of Asante marker forms
  (*wɔn*, *baako*, *nnipa*, *so*, *mmofra*, *deɛ*). Today: 18 of 101 train speakers, leaving
  280,097 of 348,601 tokens; 6 of 33 test speakers [V computed]. The heuristic is crude
  (open question 4).
- **Variants:** Akuapem↔Asante pairs (*abien*/*mmienu*, *fi*/*firi*) merged under the Asante
  headword with the variant kept.
- **English spans:** tagged and counted separately (*table* 316, *car* 194, *laptop* 118,
  *phone* 103 in filtered train [V computed]); they feed the grader's acceptance list, not the
  Twi lemma count.
- **Domain correction:** the corpus is picture description, so colour words, posture verbs,
  clothing and spatial nouns are inflated (filtered top 60 includes *fitaa*, *tuntum*,
  *kɔkɔɔ*, *gyina*, *hyɛ*, *si* [V computed]) and conversational words are missing
  (*medaase*, *aane*, *daabi*: 0 in test [V computed]). Pinned hand lists fill the gap
  (greetings, kin terms, day names, function words) [V-doc: `docs/languages/tw.md` §2.2 item 7].

**Hand-pinned lists:** greetings and courtesy formulas, kin terms, day names, numbers and
people-counting forms, pronouns and prefixes, copulas and function words (*no*, *bi*, *na*,
*ne*, *sɛ*), because the picture-description corpus has almost none of the conversational
words (*medaase*, *aane*, *daabi*: 0 in test [V computed]) [V-doc: `docs/languages/tw.md` §2.2
item 7].

**Version pin:** WAXAL revision `5f4d8ca24f2b9d168b2ee545f1febaaff4b40580`, parquet files as in
the gate block; the build records the analyser version and the normalisation table with every
rank file.

## Targets and bands

Cumulative receptive targets from the map's summary table (planning numbers, a little below the
French D5 defaults because Twi shares no vocabulary with any of the six native languages
*(judgement)*): ~900 / ~1,800 / ~2,800 / ~4,500 / ~6,500+ / ~9,000+.

Counts today on the Fante-filtered WAXAL train transcripts (word forms, before prefix
stripping) [V computed]: 280,097 tokens, 11,356 types, 3,757 types with frequency ≥ 3 and
2,541 with frequency ≥ 5. Coverage of running tokens by the top N forms: 100 → 64.7%,
500 → 84.6%, 900 → 89.5%, 1,800 → 93.7%, 2,800 → 95.7%, 4,500 → 97.3%. (Unfiltered: 348,601
tokens, 14,905 types; top 1,000 → 88.2%. Test split alone: 51,815 tokens, top 1,000 → 89.7%.)
Ranks quoted in `notes/tw.md` refer to the **test** split unless a block says otherwise. Type and token
counts depend on the tokeniser and drift by ±2 between runs (reviewer B recounted 4,712 test
types and 348,602 train tokens) [V computed].

| Level | Cumulative lemma target (map) | Ranked from | Reliability |
|---|---|---|---|
| A1 | ~900 | WAXAL ranks 1–900 (after prefix stripping) + pinned hand lists | Good for function words and core nouns; domain-corrected |
| A2 | ~1,800 | WAXAL ranks 901–1,800 + UGSpeechData; Common Voice text only after the MDC terms are read; African Storybook Asante Twi as a written check | Usable: ranks ≤ ~2,500 forms have frequency ≥ 5 |
| B1 | ~2,800 | WAXAL tail + pool transcripts | Weak until pool transcripts reach ~1M tokens |
| B2 | ~4,500 | Pool and radio transcripts | Not rankable from WAXAL; themed lists from concept domains meanwhile *(judgement)* |
| C1 | ~6,500+ | Pool, radio, news text (akannews) | As B2 |
| C2 | ~9,000+ | As C1 plus proverbs as phrase entries | As B2 |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.tw.bandEdges` (or
`CONFIG.gatedLanguages.tw`) *(judgement)*: 500, 900, 1,800, 2,800, 4,500, 6,500, 9,000, the map's
level targets with a first edge at 500 for A1 pre-teaching. No tw config exists yet (runtime gate
R1/R2); when one is written, both sides carry these edges. The French config's edges (500, 1,000,
2,000, 3,000, 5,000, 8,000, 12,000) are the fallback if the owner prefers one shape for every
language.

## Lessons and feed

- **Vocabulary concepts** draw their word lists from the bands, in the sizes of the size-target
  table in `docs/curriculum/notes/tw.md` (R = frequency-ranked from WAXAL, P = domain-pinned):
  A1 concepts (`everyday-vocab`, `common-verbs`, `common-adjectives`, `home-vocab`, `body-vocab`,
  `colors-vocab`, `numbers-time`) from ranks 1–900 after prefix stripping and domain correction;
  `family-vocab`, `food-drink-vocab`, `akan-day-names`, `counting-people-forms` and the other P
  concepts from pinned lists; A2 R concepts (`daily-routine-vocab`, `describing-people`,
  `nature-and-animals-vocab`, `clothing-vocab`) from ranks 901–1,800; B1 and up are domain-pinned
  until the pool transcripts can rank them (`confusable-verbs` is a pinned set of about 20 verbs).
- **English spans** are tagged and counted separately; they feed the grader's acceptance list
  and `twi-english-everyday-mixing`, never the Twi lemma count.
- **Akuapem variants** are kept under the Asante headword and feed
  `akuapem-variant-recognition`.
- **Serial-verb combinations** are counted as phrase entries in a second pass and feed
  `serial-verbs-basic` and `complex-serial-constructions`.
- **Feed:** clip ranking by the share of a clip's lemmas within the learner's known bands;
  pre-teaching of up to three out-of-band lemmas per clip; English spans never pre-taught;
  slang- and Fante-flagged lemmas never pre-taught below C1 *(judgement)*.

## Checks

- **Coverage** of running tokens by the top N forms on the Fante-filtered WAXAL train
  transcripts (word forms, before prefix stripping) [V computed, 9 Dec 2026]: 100 → 64.7%,
  500 → 84.6%, 900 → 89.5%, 1,800 → 93.7%, 2,800 → 95.7%, 4,500 → 97.3%. Unfiltered top 1,000 →
  88.2%; test split alone top 1,000 → 89.7%.
- **Recounts:** the resolver re-ran reviewer B's counting script on the same parquet files
  [V computed]: test 1,522 utterances, 33 speakers, 51,815 tokens, 4,712 types; *ase* rank 78,
  *papa* 72, *maame* 33; *no* 1, *bi* 3, *nso* 5; *gyina* 15, *hyɛ* 16, *si* 17, *te* 26; *anaa*
  8 tokens; train 348,602 tokens, 88 chat *3*-tokens. Counts drift by ±2 with the tokeniser.
- **Known data problems:** picture-task bias (colour words, posture verbs, clothing and spatial
  nouns inflated; conversational words missing); a crude Fante filter (some markers such as *do*
  are also Asante words) [I]; homographs not disambiguated by word-form counts (*te*, *si*)
  (finding A7); written comparison sources skewed to Bible register.
- **Cross-checks:** UGSpeechData (same project) and African Storybook Asante Twi (written) for
  A1–A2 coverage; FineWeb-2 internally for spelling variants only; Common Voice text only after
  the MDC terms are read.
- **Open (owner items in `reviews/tw.md`):** the WAXAL metadata confirmation, the MDC terms, the
  MasakhaPOS NC question, the Fante filter and picture-task bias, and validation of the prefix
  analyser by an AI reviewer pair on 500 hand-analysed forms (no native checker is assumed).
