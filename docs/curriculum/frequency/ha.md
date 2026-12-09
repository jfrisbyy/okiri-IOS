# Hausa (ha): frequency vocabulary plan

```gate
language: ha
primary_source: FLEURS ha_ng transcripts (google/fleurs, data/ha_ng train.tsv, dev.tsv, test.tsv; text column only)
primary_url: https://huggingface.co/datasets/google/fleurs
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V]
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own rule-based Hausa lemmatiser (Okiri code, no third-party licence; to be built, readiness brief §2.2); no open commercial Hausa lemmatiser exists (MasakhaPOS data is CC BY-NC 4.0)
version_pin: google/fleurs commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (lastModified 2026-05-15), read via the Hugging Face API 2026-12-09 [V]
companion_source: FineWeb-2 hau_Latn (HuggingFaceFW/fineweb-2), ODC-By 1.0 plus Common Crawl terms; ranks past the FLEURS core only after the owner decision in the Sources section
written_by: Claude, session 8 (languages B), 2026-12-09, migrated from the interim notes §4
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.4 on 9 December 2026 from the interim
notes' §4 ("Frequency vocabulary plan"), which both AI reviewers saw (`reviews/ha.md`, findings
B7 and B8). It applies `docs/vocabulary-frequency-plan.md` (French) to Hausa: the most-used words
surface first, in lessons and in the feed (owner decision D4). **AI only**; counsel has not
reviewed any licence reading here.

**The primary changed in the migration** (item 3 of "Post-review changes (migration)" and log
row M1 in `reviews/ha.md`). The interim
plan made **FineWeb-2 `hau_Latn`** the launch primary. Its licence, the Open Data Commons
Attribution License 1.0 (ODC-By 1.0), allows commercial use ("These rights explicitly include
commercial use, and do not exclude any field of endeavour", §3.1, re-read today at
https://opendatacommons.org/licenses/by/1-0/ [V, 2026-12-09]) and has no NoDerivatives term, but
**ODC-By 1.0 is not in the standard's allowed set** (`STANDARD.md` §2.4 lists CC0-1.0, CC-BY-4.0,
CC-BY-SA-4.0, ODbL-1.0, PDDL-1.0, MIT, Apache-2.0, public-domain, okiri-own). So the primary that
clears the rule is **FLEURS `ha_ng`** (card CC BY 4.0; text treated as CC BY-SA 4.0, see
below). FineWeb-2 stays in the plan as
a **companion** for ranks past the FLEURS core, conditional on an owner decision (owner row in
`reviews/ha.md`, map judgement call 13): either the standard's allowed set gains `odc-by-1.0`, or
the owner accepts FineWeb-2 as a companion, or ranks past the core wait for the pool.

**Licence read today (9 December 2026) [V]:**
- **CC BY 4.0 legal code** at https://creativecommons.org/licenses/by/4.0/legalcode.en: §2(a)(1)
  grants the right to "reproduce and Share the Licensed Material, in whole or in part; and
  produce, reproduce, and Share Adapted Material"; §3(a) attribution conditions (creator
  identification, notice of the licence, URI "to the extent reasonably practicable", indication of
  modification); no NonCommercial or NoDerivatives term.
- **FLEURS dataset card** at https://huggingface.co/datasets/google/fleurs (README.md):
  `license: - cc-by-4.0`, and "All datasets are licensed under the Creative Commons license
  (CC-BY)"; the Hugging Face API lists the tag `license:cc-by-4.0`, commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, and the files `data/ha_ng/train.tsv`, `dev.tsv`,
  `test.tsv` [V].
- **The FLEURS text is the FLoRes sentences** (card: "Fleurs is the speech version of the FLoRes
  machine translation benchmark ... 2009 n-way parallel sentences from the FLoRes dev and devtest
  publicly available sets") [V, card read 9 Dec 2026]. The FLORES repository README
  (https://github.com/facebookresearch/flores) lists "FLORES-200: CC-BY-SA 4.0" [V, read 9 Dec
  2026 by reviewer C]; FLORES-200 carries the FLoRes-101 dev/devtest sentences [I]. The gate
  therefore records the stricter licence of the text column Okiri counts, **CC BY-SA 4.0**, whose
  legal code was read today at https://creativecommons.org/licenses/by-sa/4.0/legalcode.en (§2(a)(1)
  as in CC BY; §3(b) adapter's licence "with the same License Elements"; no NonCommercial or
  NoDerivatives term) [V, 2026-12-09]. Commercial use is allowed under either reading; whether the
  card's CC BY 4.0 governs the transcripts is a counsel question (reviews/ha.md, C9).
- **ODC-By 1.0** (companion) at https://opendatacommons.org/licenses/by/1-0/: §3.1 quoted above
  [V, re-read 9 Dec 2026 by reviewer C]. The interim notes' further quotations (definition of Convey, §4.2, §4.3) and the Common
  Crawl terms were read on 9 Dec 2026 by the author and re-checked by reviewer B [V, per
  `reviews/ha.md`].

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FLEURS `ha_ng` transcripts | Word-form counts from read sentences | FLoRes sentences read aloud by Nigerian speakers | 1,973 unique sentences, 48,365 tokens [V-doc: map, counted 8 Dec 2026] | card CC BY 4.0; text from FLoRes, CC BY-SA 4.0 (FLORES README) | [V] 2026-12-09 | **Primary**: ranks the A1 core (about the top 300 lemmas) and is the A1–A2 eligibility filter |
| FineWeb-2 `hau_Latn` | Web-text counts at scale | Common Crawl, GlotLID-filtered; news-heavy (hausa.legit.ng, leadership, BBC, VOA, DW) | test split 5,579 docs, 2,420,415 tokens, 76,605 types [V computed, 9 Dec 2026]; full config ~273.4M words [V-doc: `african-languages.md` via `docs/languages/ha.md`] | ODC-By 1.0 + Common Crawl terms | [V] 2026-12-09 (ODC-By §3.1 re-read) | **Companion** for ranks 301+, pending the owner decision above; not in the standard's allowed set |
| Okiri pool and radio transcripts | Spoken counts | Okiri's clip pool | grows with ingestion | okiri-own counts; storing transcripts needs the terms review in `backend-clip-pool.md` [V-doc] | planned | Long-term primary (spoken) once ≥ 1.5M running words *(judgement)* |
| Common Voice `ha` | Sentence counts | Crowd-sourced read sentences | not counted | brief says CC0 [V-doc]; datasets moved to Mozilla Data Collective from Oct 2025 [V, 9 Dec 2026, HF card]; licence there **not re-checked** | [I] | Cross-check once the licence is read at the Data Collective |
| Leipzig Corpora Collection (Hausa) | Web and news counts | Leipzig crawls | not read | **unknown**: anti-bot page, not circumvented | unverified | Rejected until a manual licence check; never primary |
| Wiktionary via kaikki.org | Glosses and tone/length marks | Wiktionary Hausa entries | 2,193 entries, 2,010 words [V, 8–9 Dec 2026] | CC BY-SA (and GFDL) [I; brief V-doc] | [V] index read | Sound-line seed and glosses only, never ranks |
| MasakhaPOS Hausa | POS-tagged data | news | — | data **CC BY-NC 4.0** [V: README, https://github.com/masakhane-io/masakhane-pos, read 2026-12-09]; code: README says "based on HuggingFace implementation (License: Apache 2.0)", sidebar shows an MIT licence link [V, read 2026-12-09] | [V] | **Rejected**: NonCommercial; not used to train a tagger or lemmatiser |

**Why FLEURS as primary** *(judgement)*: it is the only source verified today whose licence is in
the allowed set under either reading (CC BY 4.0 or CC BY-SA 4.0), and it is spoken-style (read
aloud), which matches the brief's spoken-first
principle (`docs/languages/ha.md` §2.1). Its weakness is size: 48k tokens can rank only the top
~300 lemmas reliably. Past that, the plan uses FineWeb-2 once the owner clears it, or waits for
the pool.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2:
- **FLEURS (text treated as CC BY-SA 4.0), primary.** Server-side ranking (Supabase
  `word_frequency`, "teach next" lists, per-clip band shares) shares nothing; a rank file bundled
  in the app is treated as Adapted Material under CC BY-SA 4.0: it carries the credit (FLEURS,
  Google, FLoRes, the licence URI, "modified: lemmatised and ranked") in the file header and in
  About → Credits, is itself offered under CC BY-SA 4.0, and stays separate from Okiri's glosses
  file, as for the Wiktionary sound lines. No sentence from FLEURS is shown to learners as
  content. If counsel holds that the card's CC BY 4.0 governs, the share-alike step drops.
- **FineWeb-2 (ODC-By 1.0), companion, if cleared.** No share-alike in the CC BY-SA sense, but
  §4.2a: a Derivative Database Okiri *publicly conveys* (a rank table bundled in the app) goes out
  under ODC-By 1.0 with the licence URI and the FineWeb-2 credit, with Okiri's glosses in a
  separate file keyed by lemma. Server-only ranks are not "conveying" by the licence's definition,
  but once a Produced Work (frequency-ordered lessons, teach-next lists) is publicly used, the
  §4.3 notice ("Contains information from FineWeb-2 … ODC Attribution License") goes in About →
  Credits. ODC-By covers the database, not the copyright in the crawled pages; the Common Crawl
  terms ask users to respect that copyright, so Okiri keeps **counts only, never sentences**, and
  never redistributes the corpus [V-doc: interim notes §4.6, reviewed (B7)].
- **Wiktionary-derived sound lines (CC BY-SA):** a bundled file containing them is CC BY-SA 4.0
  and stays separate from the rank and gloss files; server-only use triggers nothing.
- **The hook restorer** is trained on Hausa Wikipedia (CC BY-SA, brief §2.1); its outputs
  (restored spellings that are counted) are not an adaptation of Wikipedia text, so the rank file
  carries no share-alike *(inferred; for counsel)*.
- **For counsel** (owner row): whether ODC-By §4.2a reaches per-clip rank payloads; whether the
  Common Crawl terms add anything for counts-only commercial use; the Common Voice licence at the
  Data Collective; whether the FLEURS transcripts are CC BY 4.0 (card) or CC BY-SA 4.0 (FLoRes).

## Build

- **Tokenisation and segmenter:** whitespace plus a Hausa rule keeping word-internal apostrophes
  (*'yan*, *ma'aikata*, *a'a*) as letters; U+0027, U+2019 and U+02BC folded to one code point;
  numerals and URLs dropped.
- **Normalisation:**
  1. NFC; lower-case with the hooked capitals (Ɓ Ɗ Ƙ Ƴ) mapped correctly.
  2. 'y, ’y, ʼy and ƴ folded to one form.
  3. **Hook restoration before counting:** a plain form (*kasar*) is counted under the hooked
     one (*ƙasar*) only when the restorer and the lexicon agree; otherwise it keeps its own count
     and is reviewed. Homographs such as *da*/*ɗa* are never merged blindly. Needed because web
     text drops hooks in 83.5% of the tokens of hooked families (FineWeb-2) and FLEURS in 56.5%
     [V computed / V-doc: `phonology/ha.md`].
  4. Word division folded (*za su*/*zasu*, *ko da yake*/*koda yake*, *shi ne*/*shine*); the split
     spelling is canonical, as Okiri writes it. In FineWeb-2 *za su* split outnumbers joined
     2,385 to 993 [V computed].
  5. Tone and length marks stripped if present; tone-only homographs stay one written lemma
     unless a marked lexicon separates them.
  6. English spans tagged and counted separately (brief §2.2.4).
  7. Boilerplate filter (FineWeb-2): drop lines repeated across ≥ 20 documents *(judgement)*.
- **Lemmatisation** (Okiri's own rule-based lemmatiser, Okiri code; brief §2.2, 5–7 days): strip
  the linker and definite -n/-r, possessive suffixes and grade endings; map verbal nouns and
  pre-object forms to the verb; list irregular plurals; one lemma each for the pronoun-aspect
  forms (*ya*, *ta*, *sun*, *suka*, *yana*, *zai*, *an*, *ake* …) and particles (*ne*, *ce*, *da*,
  *kuma*, *ba*). Checked on a hand-marked sample before use (owner decides who marks it). Word-form
  lists under-rank nouns and verbs because of attached linkers and grade shapes, so the top 2,000
  are checked by hand [V-doc: map "What counts as a lemma"].
- **Proper nouns and artefacts:** capitalised-only forms, site names and bylines dropped.
- **Hand-pinned lists:** pronoun-aspect forms, particles, numbers, days and months, greetings and
  the religious formulas, kin and address terms.
- **Version pin:** FLEURS commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd`; FineWeb-2 by its
  Hugging Face commit at the time of the first full count (test split counted 9 Dec 2026; train
  parquet 591,066,003 bytes [V: file listing, 9 Dec 2026]).

## Targets and bands

Cumulative lemma targets: **~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+** for A1–C2, the
map's planning numbers (not measured; no Hausa per-level measurement is known [I]). They are
below the default 1k/2k/3k/5k/8k/12k at C1–C2 because the map follows the Somali and Tagalog maps
for a less-resourced language *(judgement)*.

| Level | Cumulative lemmas | Rank band | Adjustments |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | FLEURS ranks the core (~300); pinned: pronoun-aspect forms, particles, greetings, numbers, days, kin and address terms. **News filter** *(judgement)*: a FineWeb-2 lemma enters A1–A2 only if it also occurs in FLEURS or Common Voice sentences, or in the first pool batch at ≥ 20 per million words; otherwise it is deferred to `news-and-media-vocab` (B2) |
| A2 | ~2,000 | 1,001–2,000 | Same news filter; pool counts re-weight spoken items upward |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~5,000 | 3,001–5,000 | News and politics items placed here |
| C1 | ~7,000+ | 5,001–7,000 | Proverbs, song and praise items are item-based, not rank-based |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and public-domain-text vocabulary |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.ha.bandEdges` (when
Hausa is wired): `[500, 1_000, 2_000, 3_000, 5_000, 7_000, 10_000]` *(judgement)*: the French
shape with the C1 and C2 edges at the Hausa targets. Not wired in this session.

Each list row: lemma (hooked canonical spelling), gender, plural(s), verbal noun for verbs,
origin tag (Arabic, English, French), rank, band, source of the rank (FLEURS or companion), raw
and normalised counts, and a sound-line field filled only from a verified marked source.

## Lessons and feed

- **Vocabulary concepts draw from bands:** A1 topic concepts (`everyday-vocab`, `family-vocab`,
  `food-drink-vocab` …) from ranks 1–1,000 plus pinned items; `numbers-time` and
  `days-months-seasons` are pinned; A2 topic concepts from 1,001–2,000; B1 (`work-and-study-vocab`,
  `technology-internet-vocab` …) from 2,001–3,000; B2 news, politics, business and science
  concepts from 3,001–5,000, where the news filter parks news-register words; C1–C2 lexicon
  concepts from 5,001+, with proverbs, songs and praise items chosen from attested sources, not by
  rank (map grading note 6) [V-doc: `notes/ha.md` vocabulary entries].
- **Size targets:** per vocabulary entry in `notes/ha.md` (default 40–80 lemmas at A1–A2, 60–120
  from B1) *(judgement)*.
- **Feed:** clip ranking prefers clips whose tokens fall mostly in the learner's band and below;
  pre-teaching picks the highest-rank unknown lemmas of a clip; English spans are not counted as
  Hausa vocabulary; tap-to-learn targets Hausa words [V-doc: map code-switching rule 4].

## Checks

- **Coverage on FineWeb-2 test split** (word forms, not lemmas) [V computed, 9 Dec 2026]: the top
  100 forms cover 44.4% of tokens, the top 500 64.8%, the top 1,000 73.6%.
- **Register skew:** the top FineWeb-2 domains are news sites, so *kasar*, *jihar*, *shugaban*
  sit in the top 60 forms [V computed]; hence the news filter.
- **FLEURS size:** 48,365 tokens; ranks past ~300 lemmas are noise, so FLEURS ranks the core and
  filters, and does not rank the long tail [V-doc: map count].
- **Sound-line coverage:** about 236 of the 1,000 most frequent FLEURS word forms (about 40% of
  their tokens) have Wiktionary tone and length marks [V-doc: map, counted 8 Dec 2026].
- **Known data problems:** dropped hooks (Build step 3); variable word division (step 4);
  homographs by tone and length; English and Pidgin spans in urban text; news boilerplate.
- **Cross-checks still to run:** FLEURS against FineWeb-2 rank correlation for the top 300; Common
  Voice once its licence is read; the pool once it reaches 1.5M words. Not computed yet.
