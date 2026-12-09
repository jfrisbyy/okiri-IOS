# Tagalog / Filipino (tl): frequency vocabulary plan

```gate
language: tl
primary_source: FLEURS fil_ph (google/fleurs, Hugging Face), transcriptions of the train/dev/test TSVs (1,718 unique sentences), re-ranked by Okiri's own caption counts once the pool passes ~2M running words
primary_url: https://huggingface.co/datasets/google/fleurs
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY-SA 4.0 legal code read with curl at licence_url; CC BY 4.0 legal code read at https://creativecommons.org/licenses/by/4.0/legalcode.en; FLEURS card at primary_url, YAML "license: - cc-by-4.0" and "All datasets are licensed under the [Creative Commons license (CC-BY)]"; FLORES README at https://github.com/facebookresearch/flores, "FLORES-200: CC-BY-SA 4.0"; the stricter licence is declared, see Sources)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own Tagalog affix analyser (Okiri code, okiri-own; rules not derived from a licensed database), arbitrating calamanCy tl_calamancy_md 0.2.0 lemma proposals (MIT [V, read 9 Dec 2026 by the author]) server-side only
version_pin: google/fleurs dataset commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (last modified 2026-05-15T09:35:34Z per the Hugging Face API, read 2026-12-09) [V]; data/fil_ph train.tsv sha256 af55ce1e4bfa1e47b6675b9428d7268a53779e74144a956a844842c7210c529f, dev.tsv c91a86fbc6b62fb914787afb017a827efdea66931e2bc40489bca9257c1f5846, test.tsv 3e23f5be5ebf6ae133fb2f2c3a9f4ef21498fc2de0ce9161b02b94b3f2bb553b [V computed 2026-12-09]
written_by: session 8 migration agent, 2026-12-09, from notes/tl.md old §4 (author and resolver, 9 Dec 2026)
```

**Status:** migrated, session 8 (languages B), 9 December 2026, from the interim notes §4
(`docs/curriculum/notes/tl.md`, reviewed by two independent AI reviewers,
`docs/curriculum/reviews/tl.md`) to `docs/languages/STANDARD.md` §2.4. **AI only.**

**The primary source changed in the migration.** The interim plan proposed filtered FineWeb-2
`fil_Latn` (ODC-By 1.0) as the licence-clear base ranks, pending an owner decision (review B5,
an open major). ODC-By 1.0 allows commercial use (re-read today, below) but is **not in the
licence set allowed by STANDARD §2.4** (CC0-1.0, CC-BY-4.0, CC-BY-SA-4.0, ODbL-1.0, PDDL-1.0,
MIT, Apache-2.0, public-domain, okiri-own), so it cannot be the gated primary. The clearing
primary is **FLEURS `fil_ph`**, a Tagalog speech-transcript source in the allowed set whose
licence was read at the source today, with Okiri's own caption counts as the re-ranker (the other
allowed-set lists in the table, FrequencyWords 2016 and wordfreq `fil`, both CC BY-SA 4.0, are
as small or forms-only and frozen, so they stay cross-checks *(judgement)*). This is also what the
map's "Vocabulary targets per level" and the readiness brief already said: the list is built
from real speech (pool captions, FLEURS, radio) and FineWeb-2 is "never the ranking source"
[V-doc: `docs/languages/tl.md` §2.1]. FineWeb-2 becomes an **internal cross-check**; whether
ODC-By 1.0 should join the allowed set, and FineWeb-2 rank again, is an owner decision (map
judgement call 15; review log D6).

**Why the gate says CC BY-SA 4.0 although the FLEURS card says CC BY 4.0.** FLEURS speakers
read FLoRes sentences, and the FLORES repository's README states "FLORES-200: CC-BY-SA 4.0"
[V, read with curl 9 Dec 2026]. The interim notes had this as an unread question (review B6).
Until a lawyer or the owner rules that the FLEURS card's CC BY 4.0 governs the `fil_ph`
transcriptions, Okiri treats them as **CC BY-SA 4.0**, the stricter of the two: commercial use
allowed, attribution and share-alike on anything derived that ships *(judgement)*. Both
licences are in the allowed set.

**Licence check today (9 December 2026)** [V]:
- **CC BY-SA 4.0 legal code**, https://creativecommons.org/licenses/by-sa/4.0/legalcode.en,
  read with curl: §2(a)(1) grants "a worldwide, royalty-free, non-sublicensable, non-exclusive,
  irrevocable license to exercise the Licensed Rights in the Licensed Material to: reproduce
  and Share the Licensed Material, in whole or in part; and produce, reproduce, and Share
  Adapted Material"; "the License Elements of this Public License are Attribution and
  ShareAlike". No NonCommercial or NoDerivatives term.
- **CC BY 4.0 legal code**, https://creativecommons.org/licenses/by/4.0/legalcode.en: the same
  §2(a)(1) grant; §3(a) "If You Share the Licensed Material (including in modified form), You
  must: retain … identification of the creator(s)".
- **FLEURS dataset card**, https://huggingface.co/datasets/google/fleurs (README at
  `raw/main/README.md`): YAML `license: - cc-by-4.0`; text "All datasets are licensed under the
  [Creative Commons license (CC-BY)]"; `fil_ph` is a configuration of the card. API: commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, `cardData.license` `['cc-by-4.0']`.
- **FLORES**, https://github.com/facebookresearch/flores (README "Licenses"): "FLORES-200:
  CC-BY-SA 4.0".
- **ODC-By 1.0**, https://opendatacommons.org/licenses/by/1-0/, re-read with curl: "These rights
  explicitly include commercial use, and do not exclude any field of endeavour." (for the
  FineWeb-2 cross-check row).

## Sources

URLs read on 2026-12-09 for the tags in this file: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en, https://creativecommons.org/licenses/by/4.0/legalcode.en, https://huggingface.co/datasets/google/fleurs (README at `raw/main/README.md`), https://github.com/facebookresearch/flores, https://opendatacommons.org/licenses/by/1-0/, https://github.com/rspeer/wordfreq, https://github.com/hermitdave/FrequencyWords. Re-read today: the CC BY-SA 4.0 §1(7) and §2(a)(1) and §3(a)/(b) wording, the CC BY 4.0 §2(a)(1) and §3(a), the FLEURS YAML `license: cc-by-4.0`, the card sentence "All datasets are licensed under the Creative Commons license (CC-BY)", the `fil_ph` config (1,884 train, 418 validation, 964 test rows = 3,266 [V computed matches]), the FLoRes derivation sentence, FLORES-200 "CC-BY-SA 4.0", and ODC-By §3.1 commercial use.

**The situation** (interim notes §4, checked 9 December 2026). No published, lemmatised Tagalog
frequency list with a commercial-clear licence and a usable size was found. FrequencyWords has
only a 2016 Tagalog list of 6,033 lines totalling 47,566 tokens [V computed by the author];
`content/2018/tl/tl_50k.txt` returned HTTP 404 [V]. wordfreq lists Tagalog (`fil`) but its data
are forms only and "unlikely to be updated again" [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12-09]; the README gives the code as Apache-licensed and the data files as CC BY-SA 4.0, and lists `fil` with three sources (Wikipedia, subtitles, web). The Leipzig Corpora
Collection served an anti-bot page, so its Tagalog holdings and terms were **not verified**.
So Okiri builds its own list.

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FLEURS `fil_ph` (`google/fleurs`) | Read-speech transcriptions | FLoRes sentences, translated, read by speakers | 3,266 utterance rows, 1,718 unique sentences, 43,843 word tokens, 8,335 types [V computed 9 Dec 2026] | CC BY 4.0 (card) over CC BY-SA 4.0 (FLORES); treated as CC BY-SA 4.0 | [V] 9 Dec 2026 | **primary** (base ranks for the top band, speech-side sanity check) |
| Okiri pool captions (and radio transcripts by the speech worker) | Counts from Okiri's Tagalog clip pool: vlogs, talk shows, news, kids' content, talk radio | Spoken Taglish as spoken | Grows with the pool; re-ranks from ~2M running words [I, brief] | okiri-own (Okiri's measurements); transcript storage waits on the terms review in `backend-clip-pool.md` [V-doc: as cited in `vocabulary-frequency-plan.md` §1.1] | [V-doc] | **companion**: the re-ranker, blend weight moving to speech as the pool grows (brief §2.1 rows 1 and 3) |
| FineWeb-2 `fil_Latn` (`HuggingFaceFW/fineweb-2`), filtered | Web text; 1,636,238,017 words in 2,349,050 documents per the card [V] | Common Crawl web pages | test parquet 31,963,848 bytes; train 3,586,228,404 bytes [V, author] | ODC-By 1.0, plus Common Crawl Terms of Use [V] | [V] 9 Dec 2026 | **cross-check internal**: spelling-variant lexicon, analyser lexicon, written comparison (not in the STANDARD allowed set; owner decision, map call 15) |
| kaikki.org Tagalog (English Wiktionary extract) | 34,331 distinct words, extracted 2026-10-30 [V, author] | Wiktionary | — | Not stated on the page; Wiktionary is CC BY-SA and GFDL [I] | [V] page read; licence [I] | **cross-check internal**: analyser lexicon, server-side validation only |
| UD Tagalog-TRG | 55 annotated sentences from Schachter & Otanes 1972 and De Vos 2010 [V, README] | Treebank | small | CC BY-SA 4.0 [V] | [V] | **cross-check internal**: analyser test set, never shipped or quoted |
| calamanCy `tl_calamancy_md` 0.2.0 and its training data (UD Tagalog-NewsCrawl, TLUnified-NER) | Lemma and POS proposals | News (Leipzig-derived) and web | 12,495 train sentences, 286,891 tokens [V, card] | Model MIT [V]; TLUnified-NER GPL-3.0 [V]; UD-NewsCrawl no licence field [V computed] | [V] | **cross-check internal**: server-side tool only; nothing of it ships |
| FrequencyWords 2016 `tl` | Subtitle word list | OpenSubtitles | 47,566 tokens [V computed, author] | CC BY-SA 4.0 [V FrequencyWords README, github.com/hermitdave/FrequencyWords, read 2026-12-09] ("MIT License for code. CC-by-sa-4.0 for content"; lists generated from OpenSubtitles) | [V] | **cross-check internal** (too small to rank) |
| wordfreq `fil` | Word frequencies, forms only | Wikipedia, subtitles, web | not measured | CC BY-SA 4.0 data [V wordfreq README, github.com/rspeer/wordfreq, read 2026-12-09] | [V] | **cross-check internal** (forms only, frozen) |
| OpenSubtitles en–tl (OPUS) | Subtitle dialogue | Subtitles, much of it translated | 1.07M pairs [V-doc: brief] | OPUS terms; subtitle rights unclear [I] | [V-doc] | **cross-check internal** only |
| Tagalog Wikipedia | Encyclopaedia text | Wikipedia | 50,915 articles [V-doc: brief] | CC BY-SA | [V-doc] | rejected for ranking (formal, often deep Tagalog) |
| Leipzig Corpora Collection Tagalog | Possibly news and web corpora | — | unknown | unknown (anti-bot page) | not verified | rejected for now (retry, map call 19) |
| Common Voice `tl` | — | — | 0 validated hours [V-doc: brief] | CC0 | [V-doc] | rejected (no data yet) |

**Why FLEURS, and its limit** *(judgement)*: its licence is in the allowed set and was read at
the source today, it is transcribed speech, and the other allowed-set lists (FrequencyWords
2016, 47,566 tokens; wordfreq `fil`, forms only and frozen) are no better. It is small (43,843 word tokens of read,
translated sentences) and written in register: *ay* has 1,458 tokens and *kasi* and *po* none
[V computed]. So it can order roughly the top 1,000 forms, with the hand-pinned spoken lists
on top (Build); below that the order comes from the hand-pinned lists and, once the pool is
large enough, from Okiri's caption counts. FineWeb-2 may inform the order internally (a
cross-check) until the owner decides.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **FLEURS (treated as CC BY-SA 4.0): attribution and share-alike.** A server-side rank table
  needs no release. If counts derived from FLEURS ship in a bundled rank file, that file is
  Adapted Material and goes out under CC BY-SA 4.0 as **its own file**, published DRM-free at a
  public URL, separate from Okiri's glosses and from any other rank table, with About → Credits
  carrying the attribution to FLEURS (Conneau et al., Google) and FLORES (Meta AI), a link to
  the licence and a note that the data were modified (CC BY-SA 4.0 §3(a), §3(b)) [V]. If the
  owner or a lawyer rules that the card's CC BY 4.0 governs, only the attribution remains.
- **Okiri's caption counts (okiri-own):** no third-party licence; the transcript-storage terms
  review is a separate gate (`backend-clip-pool.md`).
- **FineWeb-2 (ODC-By 1.0), as a cross-check:** if FineWeb-2 counts ever shape the shipped order
  (only after the owner admits ODC-By), the §4.3 notice "Contains information from FineWeb-2,
  which is made available under the ODC Attribution License" goes in About → Credits in every
  case, linked to the dataset card and to the licence, and a shipped derived table goes out
  under ODC-By with notices intact [V, interim notes §4.6; ODC-By re-read today]. The lawyer
  question on Common Crawl's third-party-rights clause stays open (map call 15).
- **calamanCy (MIT) and TLUnified-NER (GPL-3.0):** server-side only; nothing of the model or its
  training data ships, so the GPL does not reach the app *(judgement; lawyer question, map call
  15)*.
- **Wiktionary/kaikki (CC BY-SA, [I]), UD Tagalog-TRG (CC BY-SA 4.0 [V]), FrequencyWords and
  wordfreq (CC BY-SA 4.0 [V]):** server-side only. If a lemma map derived from Wiktionary must
  ship, it ships as its own CC BY-SA 4.0 file, DRM-free at a public URL, separate from the rank
  table and from Okiri's glosses.
- **Okiri's glosses, lessons and code** are not derived from any of these and need no release.

## Build

- **Lemmatisation.** Okiri's own **affix analyser** (brief §2.2 [V-doc]): rule-based stripping
  of *mag-, nag-, ma-, na-, maka-, naka-, makapag-, pag-, pang-/pam-/pan-, ipa-, ipag-, ika-*,
  infixes *-um-, -in-*, suffixes *-in, -an, -hin, -han*, CV reduplication; it undoes nasal
  assimilation and keeps a variant table (o/u, e/i, d/r, apostrophe forms). Allomorphy
  conditions as in the notes (review A10): prefix *um-*/*in-* on vowel-initial roots, *ni-*
  before *l*/*y*/*w*, *-hin*/*-han* only after vowel-final roots without a final glottal stop
  [I]. It arbitrates calamanCy's lemma proposals on affixed verbs. Counting unit: **root + affix
  pattern**, not surface form (map "Vocabulary targets"). The analyser keeps both reduplication
  types (*nakakatawa* and formal *nakatatawa*) in its variant table (review A8).
- **Tokenisation.** Lowercase; keep hyphen-internal words as one token (*mag-aral*-type glottal
  hyphens, full reduplications); split the clitic *'y* and contractions (*'di* → *hindi*,
  *'yung* → the *iyong*/*yung* class); split a Taglish affix from an English root at the hyphen
  and route the English root to the English span counts and the affix pattern to grammar
  counts; the English-span tagger runs before counting (brief §2.2 [V-doc]).
- **Normalisation** (interim notes §4.4): *'yung*/*yung* → *iyong* (keeping the possessive
  *iyong* apart by context), *'to* → *ito*, *'yan* → *iyan*, *'yun* → *iyon*, *'wag* → *huwag*,
  *meron* → *mayroon*, *kase* → *kasi*, *kesa* → *kaysa*, *pano* → *paano* (variant counts kept
  for the grader's acceptance list); *rin* → *din*, *raw* → *daw*, *rito* → *dito*, *roon* →
  *doon*; *o*/*u* and *e*/*i* in native roots mapped to the dictionary spelling, loans as spelled;
  *ng* and *nang* counted as separate surface forms, with the misspelling rate reported for the
  `nang-vs-ng` grader; accent marks stripped (stress and glottal stop come from the lexicon);
  older spellings (*manga*, *c*/*qu*) mapped only for the reading shelf and excluded from ranking.
- **Filtering.** English spans (counted separately for the Taglish acceptance list), proper
  names, digits, URLs and Spanish-only spans are excluded from Tagalog ranks. For the FineWeb-2
  cross-check: remove SEO-spam hosts, `tl.`/`fil.` subdomain hosts other than Wikipedia (likely
  machine translation [I]), religious publishers and Tagalog Wikipedia [V computed, interim
  notes §4.1]; the word-list spam filter is to be replaced by a classifier (map call 19).
- **Hand-pinned at A1 whatever the corpus says:** markers (*ang, ng, sa, si, ni, kay, mga*), the
  three pronoun sets, the linker, demonstratives, *may*/*mayroon*/*wala*, *hindi*/*huwag*,
  *po*/*opo*, the particles of `basic-particles`, kin titles, the three number systems. **At A2:**
  the interjections of `interjections-tl` and the tags of `tag-questions-diba`. All of these are
  under-counted in written text: *po* has no token in FLEURS `fil_ph` and *opo* 333 in about
  10.4M FineWeb-2 test-split tokens [V computed].
- **Held at their map level whatever their rank** (review B7) *(judgement)*: written-register
  items that FLEURS and FineWeb-2 over-rank stay out of the A1–A2 bands until caption re-ranking
  starts: the `formal-connectors` set (*upang*, *sapagkat*, *subalit*, *ngunit*, *bagaman* …),
  *ay* as a production target (`ay-inversion` is recognition at A2), formal reduplication types
  (`nakaka-adjectives`, `formal-register`) as production targets, and `deep-tagalog-lexicon`
  items.
- **Version pin:** FLEURS commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd` and the three
  `fil_ph` TSV checksums in the gate block [V]; FineWeb-2 cross-check commit
  `af9c13333eb981300149d5ca60a8e9d659b276b9` (last modified 2025-10-27) [V, interim notes §4.1].

## Targets and bands

Cumulative lemma targets from the map ("Vocabulary targets per level"); planning numbers, not
measurements. They are below the default 1k/2k/3k/5k/8k/12k above B2 because much
higher-register vocabulary is English inside Taglish, and English spans are not counted as
Tagalog lemmas (map) *(judgement)*.

| Level | Rank band (root + affix pattern) | Cumulative target |
|---|---|---|
| A1 | 1–1,000 | ~1,000 |
| A2 | 1,001–2,000 | ~2,000 |
| B1 | 2,001–3,000 | ~3,000 |
| B2 | 3,001–5,000 | ~5,000 |
| C1 | 5,001–7,000 | ~7,000+ |
| C2 | 7,001–10,000+ | ~10,000+ |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.tl.bandEdges`:
`[1000, 2000, 3000, 5000, 7000, 10000]` (proposed; no config exists for `tl` yet, and this
session does not touch config files).

## Lessons and feed

- **Vocabulary concepts draw from bands by level:** the A1 shared vocabulary ids
  (`everyday-vocab` ~300 roots, `numbers-time`, `family-vocab`, `food-drink-vocab` …) and
  `three-number-systems` from band 1–1,000 with the hand-pinned lists; A2 ids
  (`shopping-money-vocab`, `travel-transport-vocab`, `spanish-loan-layer`,
  `religion-and-fiesta-vocab-tl`, `interjections-tl` …) from 1,001–2,000; B1
  (`work-and-study-vocab`, `technology-internet-vocab`, `cultural-values-vocab`, `false-friends`
  …) from 2,001–3,000; B2 (`news-and-media-vocab`, `society-politics-vocab`, `word-building` …)
  from 3,001–5,000; C1 recognition sets (`youth-slang-recognition`, `deep-tagalog-lexicon`) from
  caption-attested items whatever their rank; C2 (`rare-and-literary-lexicon`,
  `connotation-and-nuance`) above 7,000. Each vocabulary entry carries root, affix pattern,
  stress and final-glottal data, a Spanish/English loan flag and register (notes entries)
  *(judgement)*.
- **Feed:** tap-to-learn targets Tagalog words only; English spans are tagged and not counted as
  Tagalog vocabulary (map Taglish rule 4). Clip ranking pre-teaches the highest-ranked unknown
  roots of a clip and prefers clips whose Tagalog roots fall mostly in the learner's band
  (`vocabulary-frequency-plan.md`, owner decision D4) [V-doc]. The grader's Taglish acceptance
  list comes from the English spans with high counts in Okiri's own captions (map judgement
  call 2).

## Checks

- **FLEURS `fil_ph`** [V computed, 9 Dec 2026, the three TSVs pinned above, unique sentence ids
  only, regex tokeniser `[a-zñ]+(-[a-zñ]+)*` on the lowercased transcription column, forms not
  lemmas]: 1,718 unique sentences, 43,843 tokens, 8,335 types; 3,319 types occur at least twice
  and 1,977 at least three times. The top 100 forms cover 54.8% of tokens, the top 500 67.8%,
  the top 1,000 74.8%. Top forms: *ng, sa, ang, na, mga, ay, at, isang, ito, para, hindi, may,
  o, kung, nang*. Register signals: *ay* 1,458, *upang* 171 against *para* 281, *dahil* 118
  against *kasi* 0, *po* 0; *ng* 3,315 against *nang* 191; English *the* 7.
  Re-count by the post-migration checker (reviewer C, 9 Dec 2026, same commit, checksums
  matched, first transcription kept per sentence id) [V computed]: 3,266 rows, 1,718 unique
  sentences, 43,844 tokens, 8,334 types, the same coverage figures and register counts; the
  one-token difference comes from which duplicate transcription is kept.
- **FineWeb-2 test split** (cross-check) [V computed by the author, 9 Dec 2026,
  `data/fil_Latn/test/000_00000.parquet`, same tokeniser]:

  | Subset | Documents | Word tokens | Word types | Top 1,000 cover | Top 3,000 | Top 5,000 | Top 10,000 |
  |---|---|---|---|---|---|---|---|
  | Whole test split | 20,096 | 12,058,158 | 245,378 | 68.3% | 78.8% | 83.6% | 89.2% |
  | After filtering | 14,710 | 8,152,866 | 209,537 | 66.4% | 77.2% | 82.2% | 88.2% |

  Filters: 164 SEO-spam hosts (3,160 documents), 2,028 `tl.`/`fil.` subdomain documents, 112
  religious-publisher documents, 86 Tagalog Wikipedia documents. Top forms after filtering:
  *sa, ng, ang, na, mga, at, ay, isang, ito, hindi, para, kung*; *ay* 142,311, *upang* 25,925
  against *para* 49,074, *dahil* 21,867 against *kasi* 6,880, *iyong* 23,456 against *yung*
  9,060, *po* 15,067, English *the* 43,509; *ng* 429,939 against *nang* 18,830. Reviewer B
  reproduced these counts (review file).
- **Known data problems:** FLEURS is read speech of translated sentences, small and formal, with
  no particles of everyday speech; FineWeb-2 is written news and web register with spam and
  likely machine translation; neither is Taglish as spoken. Coverage on speech must be measured
  on captions (not computed yet).
- **Cross-checks to run when the list is built:** FLEURS top 1,000 against the filtered
  FineWeb-2 top 3,000 (internal), the FrequencyWords 2016 and wordfreq `fil` lists (internal),
  and the caption counts; report rank correlation and the hand-pinned items missing from each.
- **Open:** Leipzig retry and the machine-translation classifier (map call 19); the ODC-By
  decision and the lawyer questions (map call 15).
