# Lingala (ln): frequency vocabulary plan

```gate
language: ln
primary_source: WAXAL (Google Research, Diack et al. 2026), dataset google/WaxalNLP, config lin_asr: all 18,109 labelled transcripts (499,081 words) of image-prompted spontaneous Lingala speech, counted by Okiri's build; shipped ranking = radio-free mix (WAXAL 0.30, web 0.20, FLEURS 0.15, renormalised, 4x cap) with WAXAL as the primary
primary_url: https://huggingface.co/datasets/google/WaxalNLP
primary_licence: CC-BY-SA-4.0
licence_url: https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md
licence_checked: 2026-12-09 [V] (dataset card re-read with curl in the migration: metadata "license: - cc-by-sa-4.0 - cc-by-4.0"; ASR provider table "Digital Umuganda | Fula, Lingala, Shona, … | `CC-BY-SA-4.0`"; source table "Digital Umuganda | AfriVoice | `CC-BY-SA 4.0`"; "Current Version: 2.0.0", "Last Updated: 03/2026". CC BY-SA 4.0 legal code re-read the same day at https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt: §3(b) Adapter's License; no NonCommercial or NoDerivatives term)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own conservative stemmer in ios/tools/frequency/ln/build_ln_frequency.py and segmenter ios/tools/frequency/ln/lntext.py (okiri-own code, no third-party licence); no public Lingala lemmatiser is known [I]; no Universal Dependencies treebank: [V Universal Dependencies treebank list, universaldependencies.org, read 2026-12-09: no Lingala entry on the front-page language list]
version_pin: WaxalNLP card version 2.0.0 ("Last Updated: 03/2026"); Hugging Face dataset commit 5f4d8ca24f2b9d168b2ee545f1febaaff4b40580 (lastModified 2026-09-01, read from the HF API 2026-12-09 [V]); raw README.md MD5 2a8ef87ced035e42e7e2560abb5a84eb [V computed]; Okiri build outputs in ios/tools/frequency/ln/data/ (balanced_v2_top1000_forms.tsv)
```

**Status.** Migrated on 9 December 2026 from the interim notes (`notes/ln.md` §4, "Frequency
vocabulary plan") to `docs/languages/STANDARD.md` §2.4. The plan is the author's and the
resolver's, reviewed by the two AI reviewers (`reviews/ln.md`, findings A5, B5, B6, B12).
**Primary licence check (migration):** the WAXAL dataset card was re-read today with curl
(https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md, HTTP 200): its licence
metadata, the ASR provider table (Lingala from Digital Umuganda, `CC-BY-SA-4.0`) and the source
table (AfriVoice, `CC-BY-SA 4.0`) are unchanged from the author pass [V, 2026-12-09]. The Hugging
Face API gives the dataset's tags `license:cc-by-sa-4.0` and `license:cc-by-4.0` and commit
`5f4d8ca2…` [V]. The CC BY-SA 4.0 legal code was re-read the same day (HTTP 200) [V]. CC BY-SA 4.0
is in the allowed set and permits commercial use (it has no NonCommercial or NoDerivatives
element), so **the interim primary passes the licence rule and is kept**. Share-alike
consequences are in "Licence obligations". Not legal advice *(judgement)*.

**Evidence tags** as in `docs/languages/STANDARD.md`: [V] read at the source on the date given;
[V computed] computed from a named file; [V-doc] from an Okiri document (named); [I] unchecked;
*(judgement)* a policy choice, equivalent to [I].

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **WAXAL** `lin_asr` (`google/WaxalNLP`) | Transcripts, counted by Okiri's build into forms and stems | Image-prompted spontaneous speech, Kinshasa-style | 18,109 transcripts, 499,081 words [V-doc `lingala-frequency.md` §1.1, §2] | CC BY-SA 4.0 for Lingala (card re-read 2026-12-09) | [V] | **Primary** |
| **FLEURS** `ln_cd` (`google/fleurs`) | Read-speech transcripts | Read Wikipedia-style sentences | 43,690 words | `license: cc-by-4.0` (card metadata, author pass 9 Dec 2026) | [V] | **Companion** (weight 0.15 in the radio-free ranking); attribution only |
| **FineWeb-2** `lin_Latn` (`HuggingFaceFW/fineweb-2`) | Web text counts | Web: news, Wikipedia, lyrics; religion and French filtered | 4.36M words after filtering [V-doc `lingala-frequency.md` §5.2] | ODC-By 1.0, "also subject to CommonCrawl's Terms of Use"; ODC-By §3 "These rights explicitly include commercial use" (author pass) | [V] | **Companion** (weight 0.20); never ship or show its text |
| **CSRC** Lingala radio (`BantuLanguagesInitiative/CSRC`) | Radio audio | Community radio | Sample transcribed by MMS | CC BY 4.0 (card, author pass) | [V] | **Cross-check internal** today (radio column of balanced v2); see MMS |
| **MMS** `facebook/mms-1b-all` | The model that transcribed the radio | — | — | CC BY-NC 4.0 (model card, author pass) | [V] | **Rejected** for the shipped ranking: treated as blocking commercial use of its transcripts *(conservative judgement: whether a weights NC licence binds outputs is uncertain)*; `lingala-frequency.md` §8.2 calls them "for pre-commercial research use" [V-doc] |
| **Omnilingual ASR** `facebook/omniASR-CTC-1B` | A commercially usable model to re-transcribe the radio | — | — | Apache-2.0 model and code; corpus CC BY 4.0 (model card, author pass); GitHub LICENSE read 2026-12-09 (https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/LICENSE, HTTP 200: "Licensed under the Apache License, Version 2.0") [V] | [V] | **Candidate companion**: would clear the radio column; Lingala WER not measured |
| **Lexique 4.15** | French lemma list | French | — | CC BY-SA 4.0 [V-doc `vocabulary-frequency-plan.md` §1.1] | [V-doc] | **Companion** only to tag French loans; already share-alike |
| **FrequencyWords** | — | — | No Lingala list (`content/2018/ln/ln_50k.txt` → 404, author pass) | — | [V] | **Rejected**: does not exist for Lingala |
| **Leipzig Corpora Collection** | Sentences and counts | — | — | Not checked (download page behind an anti-bot challenge [V-doc `docs/curriculum/frequency/sw.md`, Sources table]; re-tried 2026-12-09, https://wortschatz.uni-leipzig.de/en/download/Lingala still returned the "Making sure you're not a bot" challenge page, so unreachable) | [I] | **Rejected until read at the source** |
| **Okiri captions of feed clips** | Okiri's own counts | Feed clips | Grows with the pool | okiri-own; transcript storage terms open [V-doc `vocabulary-frequency-plan.md` §1.1] | [V-doc] | **Companion**, the long-term primary for conversation |

**Why WAXAL is the primary.** It is the largest licence-clear spoken Lingala text available, its
licence allows commercial use, and Okiri's existing list is built on it [V-doc
`lingala-frequency.md` §1–§2]. **The interim primary passes the licence rule and is kept.**

**Licence details read at the author pass (9 December 2026)** (old §4.1):

- **What:** Google's WAXAL ASR dataset, Lingala config, image-prompted spontaneous speech;
  all 18,109 labelled transcripts, 499,081 words, already counted by Okiri's build
  [V-doc `lingala-frequency.md` §1.1, §2]. It is the largest licence-clear spoken Lingala
  text available, and the existing Okiri list is built on it.
- **Licence at the source (opened 9 December 2026),**
  https://huggingface.co/datasets/google/WaxalNLP (raw `README.md`) [V]:
  - metadata: `license: - cc-by-sa-4.0 - cc-by-4.0`;
  - the ASR provider table: "Digital Umuganda | Fula, Lingala, Shona, Malagasy, Amharic,
    Oromo, Sidama, Tigrinya, Wolaytta | `CC-BY-SA-4.0`";
  - the source table: "Digital Umuganda | [AfriVoice](DigitalUmuganda/AfriVoice) |
    `CC-BY-SA 4.0`";
  - "Please check the license for the specific languages you are using, as they may differ
    between providers." Card version 2.0.0, "Last Updated: 03/2026".
  - **So Lingala is CC BY-SA 4.0**, not CC BY.
- **CC BY-SA 4.0 legal code** (https://creativecommons.org/licenses/by-sa/4.0/legalcode.en,
  opened today) [V]: §3(b): "if You Share Adapted Material You produce, the following
  conditions also apply. The Adapter's License You apply must be a Creative Commons license
  with the same License Elements, this version or later, or a BY-SA Compatible License."
  §4 (database rights): if You include "all or a substantial portion of the database contents
  in a database in which You have Sui Generis Database Rights, then the database … (but not
  its individual contents) is Adapted Material". Commercial use is not restricted.
- **Verdict: cleared for commercial use, with attribution and share-alike on anything
  derived that is shared** *(judgement, not legal advice)*; consequences in "Licence obligations".

**Companions as recorded at the author pass** (old §4.2 table):

| Resource | Licence (status today) | Role |
|---|---|---|
| FLEURS `ln_cd` (`google/fleurs`) | `license: - cc-by-4.0` [V, card metadata] | Read-speech companion (43,690 words); attribution only |
| FineWeb-2 `lin_Latn` (`HuggingFaceFW/fineweb-2`) | "released under the **Open Data Commons Attribution License (ODC-By) v1.0** … also subject to CommonCrawl's Terms of Use" [V, card]; ODC-By §3 "These rights explicitly include commercial use" [V, licence text] | Web comparison (4.36M words after filtering religion and French [V-doc `lingala-frequency.md` §5.2]); news, Wikipedia and lyric skew. Never ship or show its text |
| CSRC Lingala radio audio (`BantuLanguagesInitiative/CSRC`) | "The original dataset is distributed under Creative Commons Attribution 4.0 International (CC BY 4.0). This repackaged release is also distributed under CC BY 4.0" [V, card] | Radio column of balanced v2 |
| MMS `facebook/mms-1b-all` (the model that transcribed the radio) | `license: cc-by-nc-4.0`; "**License:** CC-BY-NC 4.0 license" [V, model card] | **Treated as blocking commercial use of today's radio transcripts** *(conservative judgement: whether a model-weights NC licence binds the model's outputs is uncertain)*. `lingala-frequency.md` §8.2 already says they are "for pre-commercial research use" [V-doc] |
| Omnilingual ASR `facebook/omniASR-CTC-1B` | `license: apache-2.0`; "Apache-2.0 (for the model and code), CC-BY-4.0 for the `facebook/omnilingual-asr-corpus` dataset" [V, model card]. The GitHub LICENSE file was read 2026-12-09 (https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/LICENSE, HTTP 200: "Licensed under the Apache License, Version 2.0") [V] | **What would clear the radio column:** re-transcribe the CSRC sample with it. Lingala support and WER not checked today |
| Lexique 4.15 | CC BY-SA 4.0 [V-doc `vocabulary-frequency-plan.md` §1.1] | Only to tag French loans; already share-alike, so it adds no new obligation |
| FrequencyWords | No Lingala list (`content/2018/ln/ln_50k.txt` 404) [V] | None |
| Leipzig Corpora Collection | Not checked today (its download page is behind an anti-bot challenge for other sessions [V-doc `docs/curriculum/frequency/sw.md`, Sources table]) | None until read at the source |
| Okiri captions of feed clips | Okiri's own counts; transcript storage terms open [V-doc `vocabulary-frequency-plan.md` §1.1] | The long-term primary for conversation |

**The commercial ranking today.** Balanced v2 (`lingala-frequency.md` §8.5) mixes in the
MMS radio column, so **as built it is treated as not commercially clear** *(conservative
judgement, see the MMS row)*. Until the radio is
re-transcribed with a commercially licensed model, the ranking used for the shipped
curriculum drops the radio column: WAXAL 0.30, web 0.20, FLEURS 0.15 (renormalised), with
the same 4× cap. Computed today within the balanced v2 top-1,000 candidate set, that
radio-free ranking shares **379 of its top 500** and **117 of its top 150** with balanced v2
[V computed, `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`, corpus sizes from
`lingala-frequency.md` §2]. No top-1,000 form depends on radio alone [V computed]. The
radio-free list is more picture-skewed, so keep the `prompt-skew` flags and delay those words
(`lingala-frequency.md` §6, item 3).

**Caveat (resolver pass, Reviewer B5).** That re-weighting was done inside the balanced v2
top-1,000 file, whose members were chosen by radio-weighted scores, so it is a re-ordering of
v2's candidates, not a true radio-free list. Reviewer B reproduced the 117/150 and 379/500
overlaps. The shipped list must be **rebuilt from the full per-source form counts**
(`ios/tools/frequency/ln/build_ln_frequency.py` with the radio input left out); the raw
per-source counts are not in the repository, so this was not done today (notes, "Open questions", item 12). Until then,
every vocabulary entry of `notes/ln.md` orders by "the radio-free ranking (Sources)", meaning this rebuild,
and the v2 ranks quoted in the notes are evidence of frequency only, not the shipped order.

**Fallback** if WAXAL's terms change: FLEURS (CC BY) + FineWeb-2 (ODC-By) + CSRC
re-transcribed with Omnilingual ASR (CC BY audio, Apache-2.0 model): all non-share-alike, but
news- and read-speech-heavy.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 (cases A–D) [V-doc]. Not legal advice *(judgement)*.

- **Server-side use** (ranks in Supabase `word_frequency`, clients get "teach next" lists):
  nothing is shared, so share-alike is not triggered (High confidence for copyright; only
  **Medium** for the database right if clients come to receive ranks for thousands of lemmas
  through per-clip payloads, "insubstantial portions add up", `vocabulary-frequency-plan.md`
  §1.2 case A [V-doc]; keep per-clip payloads to band shares, not ranks); attribute WAXAL (Digital Umuganda /
  AfriVoice, Google), FLEURS and FineWeb-2 in About → Credits as good practice
  (`vocabulary-frequency-plan.md` §1.2, case A [V-doc]). This is the current design: "the
  word-rank list stays off the app" [V-doc `lingala-frequency.md` header].
- **A bundled rank table** is Adapted Material of WAXAL (CC BY-SA §3(b), §4 [V]): that file
  must be released under CC BY-SA 4.0 with attribution, kept separate from Okiri's glosses,
  and published DRM-free at a public URL (case B pattern). ODC-By (FineWeb-2) adds its own
  notice requirement (§4.2, §4.3 of ODC-By [V]) but does not conflict.
- **Okiri's lessons, glosses and code** are not derived from WAXAL text and stay proprietary.
  **Never show WAXAL or FineWeb-2 sentences in the app** (also the no-invented-text rule's
  mirror: attested text is used to check, not shipped, unless its licence allows it).
- **The radio column** is treated as carrying a NonCommercial restriction through MMS until
  re-transcribed (Sources; a conservative judgement, since whether the model licence binds its
  outputs is uncertain). Its counts must not reach the shipped curriculum.

## Build

**Tokenisation and lemmatisation** (old §4.3):

- **Segmenter:** `ios/tools/frequency/ln/lntext.py`, Okiri's own tokeniser (lower-casing,
  tone marks stripped, ɛ→e and ɔ→o folded, hyphens and apostrophes split, digits counted
  apart) [V-doc `lingala-frequency.md` §1.2]. Okiri-owned code; no third-party licence.
- **Segmenter caveat:** a detached 1sg prefix *na-* in informal text is counted as the
  preposition *na* by the tokeniser; the build should re-attach *na* directly before a known
  verb root (or flag the merge) before ranks are trusted for *na* [I] (Reviewer A5).
- **Lemmatiser:** Okiri's conservative stemmer in `build_ln_frequency.py`: subject prefix +
  optional tense marker + known root + ending, verbs known from a seed list or an attested
  infinitive; regular noun-class pairs grouped; the supplementary ba- plural grouped;
  extended verbs kept as their own stems [V-doc `lingala-frequency.md` §1.3]. Okiri-owned
  code. Measured quality: about 96% plausible on 150 checked pairs from the top 500, expected
  5–10% wrong in the tail [V-doc].
- **No public Lingala lemmatiser** is known to me [I]; none was found by the earlier build [V-doc].
  **No Universal Dependencies treebank:** [V Universal Dependencies treebank list, universaldependencies.org, read 2026-12-09: no Lingala entry on the front-page language list].

**Normalisation** (old §4.4):

- NFC; lower-case; tone diacritics stripped for counting (kept in a separate display field
  from dictionaries or tone-marked web text).
- ɛ→e, ɔ→o (variety and transcriber inconsistency), as the grader does.
- Variant merging at stem level: *pe/mpe*, o/u alternations, joined vs separated *ko*,
  detached prefixes; the variant table `variants_top3000.tsv` records every merge [V-doc].
- Short and full copula and pronoun forms counted under one stem, the more frequent form taught
  first.
- French loans tagged `fr-loan` and kept; French function words in the `fr-in-ln` recognition
  group; digits (French numbers) handled by `numbers-time`, not ranks [V-doc
  `lingala-frequency.md` §6, §8.5].
- Each entry carries: stem, class pair (nouns), loan flag, skew flags (prompt, news),
  register flag, tone pattern when known.

**Language-specific rules.** Lingala has no compounds written as one word that need splitting
and no separable verbs; the issues are prefixes written detached or joined (*ko*, subject
prefixes), the detached 1sg *na-* against the preposition *na*, apostrophes and hyphens (split),
and diacritics (tone marks stripped for counting, ɛ/ɔ folded) [V-doc `lingala-frequency.md` §1.2;
I for the absence of compounds and separable verbs].

**Proper nouns and artefacts.** Picture-prompt artefacts are flagged `prompt-skew` and delayed;
news-skew words are flagged; religious text is filtered from the web column [V-doc
`lingala-frequency.md` §5.2, §6, §8.5]. Proper-noun filtering follows the build's filters [V-doc
`lingala-frequency.md` §1].

**Hand-pinned lists.** Numbers (`numbers-time`: Lingala numerals plus the French numbers used for
prices and times, not ranked), pronouns and subject prefixes, function words (*ya*, *na*, *té*,
*ndé*, *yango*, *te/ete*), greetings and kin titles, and market words are taught at their
concept's level whatever their rank, because no corpus contains conversation (Targets and bands)
*(judgement)*.

**Version pin.** WaxalNLP card 2.0.0, HF commit `5f4d8ca24f2b9d168b2ee545f1febaaff4b40580` [V,
2026-12-09]; the build's outputs in `ios/tools/frequency/ln/data/` (`balanced_v2_top1000_forms.tsv`,
`variants_top3000.tsv`, `summary.json`) [V-doc].

## Targets and bands

Cumulative receptive targets from the map §9 (planning numbers, *(judgement)*), by stems; a
justified language value rather than the 1k/2k/3k/5k/8k/12k default, because no Lingala corpus
can rank beyond about 5,000 lemmas (map §9) [V-doc map]:

| Level | Cumulative Lingala lemmas | Rank band owned | Rankable today? |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 (core tiers 1–150, 151–500, 501–1,000) | Yes |
| A2 | ~2,000 | 1,001–2,000 | Yes, thinning |
| B1 | ~3,000 | 2,001–3,000 | Partly: spoken ranks thin; news-skew words here, recognition first |
| B2 | ~4,500 | 3,001–4,500 | Web-weighted only |
| C1 | ~6,000 | 4,501–6,000 | **No**: tail is noise; captions needed |
| C2 | ~7,500+ | 6,001+ | **No** |

The French-in-Kinshasa layer (~150 / 300 / 500 / 800 / 1,200 / open) is counted separately
(map §9).

**Band edges (proposed for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ln.bandEdges`):**
`[1000, 2000, 3000, 4500, 6000]` (A1 | A2 | B1 | B2 | C1, with C2 above 6,000) *(judgement,
from map §9)*. No `ln` config exists on device or server yet (acceptance R1, R2); these values
are for whoever wires it.

## Lessons and feed

**Who owns the rest of each band (resolver pass, Reviewer B6).** The vocabulary concepts'
"Size and band" lines add up to about 700 lemmas at A1, about 1,000 by A2, about 1,350 by B1
and about 1,900 by B2 [V computed from the Size lines; `numbers-time` counted as about 30,
*(judgement)*], against the targets of ~1,000 / 2,000 / 3,000 / 4,500. The concepts are the
themed core. The remainder of each band is owned by the **core-words track**
(`lingala-frequency.md` §6 [V-doc]): those lemmas are met in the feed and lessons, proved per
lemma (recognition and recall on two days) through the vocabulary model, and counted toward
the level's lemma target in the level-up rule's "proven high-frequency words" part, which
uses bands up to B2 only (map §9). They are not tied to a concept id and do not gate concept
mastery. The V2 row of the old completeness table (now the map's checklist) is covered on that basis, not by the concepts alone. Survival items (greetings, prices, kin terms, market words) are taught at their
concept's level whatever their rank, because no corpus contains conversation.

**Which bands each vocabulary concept draws from.** The A1 vocabulary concepts draw from ranks
1–1,000 of the radio-free ranking (for example `everyday-vocab`: about 300 lemmas from ranks
1–500); A2 concepts from 1–2,000; B1 from 1–3,000; B2 from 1–4,500, the news and science fields
re-sourced from the web and FLEURS columns; C1 and C2 concepts are not rankable today and take
attested items only (map §12). Each vocabulary entry of `notes/ln.md` gives its own size and band
[V-doc `notes/ln.md`].

**Feed.** Clip ranking and pre-teaching use the same ranks: a clip's unknown-word share is
computed from the learner's band position; words above the learner's band in a clip are
pre-taught or glossed. French insertions are recognised through the `fr-in-ln` group, not ranked
as Lingala [V-doc `lingala-frequency.md` §6, §8.5]. Ranks stay server-side ("the word-rank list
stays off the app" [V-doc `lingala-frequency.md` header]); per-clip payloads carry band shares,
not ranks (Licence obligations).

## Checks

**Coverage** (old §4.5):

Pooled spoken corpus (542,771 words): top 500 stems 89.1%, top 1,000 stems 92.6%; on FLEURS
the top 1,000 stems cover 84.5% [V-doc `lingala-frequency.md` §3]. A WAXAL-ranked top 500
covers only 43% of radio [V-doc §8.4]: **no available corpus is conversation**, so every
figure is an upper bound for conversation.

**Radio-free ranking against balanced v2** [V computed at the author pass from
`ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`, reproduced by Reviewer B]: the
radio-free re-weighting shares 379 of its top 500 and 117 of its top 150 with balanced v2; no
top-1,000 form depends on radio alone. **Caveat (Reviewer B5):** it is a re-ordering of v2's
radio-chosen candidates, not a true radio-free list; the rebuild from full per-source counts is
an owner item (`reviews/ln.md`, disagreement log).

**Known data problems.**
- No corpus is conversation: greetings, market and family talk are missing; market and kin
  vocabulary ranks are placeholders [V-doc `lingala-frequency.md`].
- The picture-prompt genre skews WAXAL (`prompt-skew` flags) [V-doc `lingala-frequency.md` §6].
- The detached 1sg *na-* is counted as the preposition *na* until the segmenter re-attaches it
  [I] (Reviewer A5).
- The stemmer groups *lobi* ("yesterday/tomorrow") under "say", so its rank is not used [V
  computed at the resolver pass].
- Stemmer quality: about 96% plausible on 150 checked pairs from the top 500, 5–10% wrong
  expected in the tail [V-doc `lingala-frequency.md` §1.3].
- Single-form rank claims in the notes (for example *ya* 1, *yango* 7, *ee* 831) were re-checked
  by Reviewer B against the v2 file; 25 of 26 were right and the one error was fixed [V computed].
