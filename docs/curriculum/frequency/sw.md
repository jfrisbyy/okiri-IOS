```gate
language: sw
primary_source: Swahili Wikipedia, article namespace, dump swwiki-20261201-pages-articles.xml.bz2 (Wikimedia dumps, 1 December 2026)
primary_url: https://dumps.wikimedia.org/swwiki/20261201/swwiki-20261201-pages-articles.xml.bz2
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY-SA 4.0 legal code read; Wikimedia Terms of Use read at https://foundation.wikimedia.org/wiki/Policy:Terms_of_Use: contributed text is licensed CC BY-SA 4.0 and GFDL)
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Okiri's own rule-based Swahili stripper (LX-8, not written yet; Okiri-owned code, no third-party licence)
version_pin: swwiki-20261201-pages-articles.xml.bz2, 77,758,053 bytes, sha1 08cf92f5cc6f570b21b43b070a4835722e5e3130 [V computed 2026-12-09]
```

# Swahili (sw): frequency vocabulary plan

**Status:** migrated on 9 December 2026 (session 8) to `docs/languages/STANDARD.md` §2.4 from the
interim notes (old `notes/sw.md` §4, reviewed in `docs/curriculum/reviews/sw.md`, findings B9,
B12). It applies `docs/vocabulary-frequency-plan.md` (French) to Swahili: the most-used words
surface first, in lessons and in the feed (owner decision D4).

**The primary changed in the migration, and why.** The interim plan chose **FineWeb-2
`swh_Latn`** (ODC-By 1.0) as the primary. Its licence clears commercial use with attribution
(ODC-By §3: "These rights explicitly include commercial use, and do not exclude any field of
endeavour", read at https://opendatacommons.org/licenses/by/1-0/ [V ODC-By 1.0 legal text, opendatacommons.org, read 2026-12-09]; the dataset card
says `license: odc-by` and "ODC-By 1.0" [V FineWeb-2 card, huggingface.co/datasets/HuggingFaceFW/fineweb-2, read 2026-12-09]). At the time of the migration
ODC-By 1.0 was not in the standard's allowed set; **`STANDARD.md` §2.4 now lists ODC-By-1.0** (evidence
pass 2026-12-09), so the licence is no longer a bar. The gated primary nevertheless stays
**Swahili Wikipedia** under CC BY-SA 4.0, used **server-side** as `vocabulary-frequency-plan.md`
§1.2 describes, because the version pin, the counts and the build steps below are all computed on
the Wikipedia dump and a switch means recomputing them. FineWeb-2 stays as an **internal
cross-check**. Restoring FineWeb-2 (25 times larger, less skewed) as the primary, with Wikipedia as
a companion, is an owner decision (log row 21 in the review file).

**Evidence tags.** [V] opened today at the URL given; [V computed] computed today from the named
file; [V-doc] from an Okiri document; [I] the author's knowledge; *(judgement)* a policy choice.

## Sources

| Name | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| **Swahili Wikipedia** (dump 2026-12-01, article namespace) | Word-form counts, then lemma counts after LX-8 | Encyclopaedic text, many short stub articles | 168,886 article texts, 22.17M tokens, 580,448 word-form types [V computed] | CC BY-SA 4.0 (also GFDL) | [V] licence and Terms of Use read today; dump listed with checksum [V] | **primary** (server-side ranks) |
| **FineWeb-2 `swh_Latn`** (HuggingFaceFW) | Large filtered web text | Common Crawl, deduplicated | 569,542,024 words, 1,206,300 documents [V FineWeb-2 card language table, huggingface.co/datasets/HuggingFaceFW/fineweb-2, read 2026-12-09] | ODC-By 1.0 (card: "released under the Open Data Commons Attribution License (ODC-By) v1.0"), plus Common Crawl Terms of Use | [V] card and ODC-By re-read today (2026-12-09, evidence pass); ToU read 9 Dec (author) | **cross-check internal** (not in the standard's allowed set; owner row) |
| FLEURS `sw_ke` transcripts | Read-speech sentences | FLEURS | small | CC BY 4.0 [V FLEURS card (`cc-by-4.0`, Swahili in the language list), huggingface.co/datasets/google/fleurs, read 2026-12-09] | [V] | companion (spoken cross-check, attribution) |
| Common Voice `sw` sentences | Read-speech prompts | Common Voice | small | CC0 [V-doc `launch-languages.md` §4.1]; the dataset moved to Mozilla Data Collective [V, HF card notice, 9 Dec] | licence to re-read at Mozilla Data Collective | companion once re-confirmed |
| Okiri clip-pool transcripts | Spoken re-weighting from feed clips | Okiri's own counts | grows | storage terms open (`vocabulary-frequency-plan.md` §1.3.4) [V-doc] | [V-doc] | companion (long-term) |
| Leipzig Corpora Collection | News sentences | Leipzig | `swa_newscrawl_2011_10K` | **not cleared**: download page behind an anti-bot challenge, tarball has no licence file [V, 9 Dec] | unknown | rejected until read at the source |
| Helsinki Corpus of Swahili 2.0 | Annotated (lemma, POS) research corpus | news and books | about 25M words (verify) | usage-rights class on the Kielipankki page: CLARIN RES +PLAN+BY+NC+LOC+NORED+ND [V Kielipankki HCS page, www.kielipankki.fi/corpora/hcs/, read 2026-12-09]; the earlier "ACA+NC; commercial only via ELRA-W0119" is not on that page [I; records seen 7 Dec 2026] | NonCommercial | rejected (not even internal use without the ELRA licence; owner row) |
| FrequencyWords | — | OpenSubtitles | — | — | no Swahili list (`content/2018/sw/sw_50k.txt` 404) [V, 9 Dec] | rejected |
| wordfreq | — | — | — | — | Swahili absent from the README language table [V, 9 Dec] | rejected |
| TUKI *Kamusi ya Kiswahili Sanifu* | Headwords, lemma boundaries | dictionary | — | all rights reserved [I] | — | reference only (consulted, never copied) |

**Reason for the choice.** Wikipedia is the only Swahili text source in the allowed set found by
this session (not an exhaustive search [I]) that is large enough for 12,000 lemmas (129,124 word-form types occur five times or more [V computed]),
downloadable with a checksum, and read today. Its known skew (stubs, lists, saints and place
articles, wiki markup) is handled by filtering (Build) and by cross-checking every band against
FineWeb-2 internally (Checks) *(judgement)*.

## Licence obligations

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side ranking (the plan).** Ranks are computed and held in Supabase; clients receive
  "teach next" decisions, not the table. Nothing derived from Wikipedia is conveyed, so the
  share-alike condition is not triggered; attribution is still given as good practice in
  About → Credits ("Word frequencies computed from Swahili Wikipedia, CC BY-SA 4.0").
- **If a rank table is ever bundled in the app,** treat it as Adapted Material: ship it as a
  **separate file** under CC BY-SA 4.0 with the attribution and licence notice the legal code's
  §3(a) requires ("retain … a notice that refers to this Public License" [V]), no additional
  restrictions or technological measures on that file (§2(a)(5)(C) "No downstream restrictions"
  [V]), and keep glosses, examples and lesson content in separate Okiri-owned files so they are
  not Adapted Material *(judgement; lawyer check as in `vocabulary-frequency-plan.md` §1.5)*.
- **Never ship or show Wikipedia or FineWeb-2 text.** Counts are facts about the text; example
  sentences come from Okiri's own content pipeline, never from the corpora.
- **FineWeb-2 (internal cross-check):** ODC-By §4.3 asks for a notice only if a Produced Work is
  publicly used; internal comparison uses nothing publicly. Common Crawl's Terms of Use ("YOU
  AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES", read by the
  author 9 Dec 2026 [V]) are respected by never shipping text. The interim plan's reading of a
  bundled FineWeb-2 table (Derivative Database vs Produced Work) stays a lawyer question if
  FineWeb-2 returns as primary (owner row).
- **Do not merge** sources with different terms into one shipped table without re-checking the
  result's licence (a CC BY-SA input makes the table CC BY-SA).

## Build

- **Extraction:** article namespace only, redirects dropped; wiki markup (templates,
  references, tables, links' targets, HTML tags, URLs) stripped before tokenising; list pages
  ("Orodha ya …") and bot-generated stubs filtered by template and length *(judgement)*. The
  first count today used a crude stripper, and markup words (ref, name, align, the, of) still
  reached the top 30 [V computed]: the production extractor must use a real wikitext parser.
- **Tokenisation:** Unicode letters with an internal apostrophe allowed (for ng'); numbers, URLs
  and e-mail removed; NFC; lower-case for counting, proper nouns tagged and excluded from bands.
- **Apostrophe in ng':** U+0027, U+2019 and U+02BC all occur (Wikipedia today: 41,270 / 4,799 /
  406 tokens containing each, U+0027 inflated by wiki bold/italic markup [V computed]; FineWeb-2
  shard 2,190 / 2,442 / 1 [V computed, 9 Dec]); store as U+0027; the grader accepts all three.
- **Lemmatisation (LX-8, Okiri code):** strips subject prefix, negative prefix, tense/aspect
  marker, relative particle, object marker and the final vowel; reduces transparent passive,
  applicative and reciprocal extensions to the base verb; keeps lexicalised extended stems as
  their own lemmas; nouns: the singular with its class prefix is the lemma, plurals mapped by
  class pair; adjectives: the stem; concord-bearing function words one lemma each (map §3 rules
  [V-doc]). No open, commercially licensed Swahili lemmatiser is known to me [I]; SWATWOL/SALAMA
  (Hurskainen), behind HCS, is not openly licensed [I].
- **Normalisation:** spelling variants merged under the standard headword with a variant tag:
  Kenyan forms (the nyinyi/ninyi pronoun pair), simplified loan-consonant spellings (z/dh, s/th,
  g/gh, h/kh) and chat spellings; locative -ni and attached -je/-pi stripped; na-fused pronouns
  split into na + pronoun. Each lemma carries: class pair (nouns), origin tag (Bantu, Arabic,
  English, other), Kenyan/Tanzanian label, Sheng flag (excluded from A1–B1 bands).
- **Hand-pinned lists:** numbers (Bantu and Arabic-origin), personal and independent pronouns,
  subject prefixes as grammar (not lemmas), greetings and the respect greeting, Swahili time
  words, days and months, kinship titles, mobile-money and transport terms, taught at their
  concept's level whatever their rank.
- **Quality check:** the top 2,000 lemmas checked by two AI reviewers against TUKI headwords
  (consulted, not copied).
- **Version pin:** the gate block's dump file and sha1; re-run on a new dump only with a new pin.

## Targets and bands

Cumulative receptive targets from the map §3 (the French D5 planning numbers; no measured
Swahili CEFR figures exist [I]):

| Level | Cumulative lemmas | Rank band owned |
|---|---|---|
| A1 | ~1,000 | 1–1,000 |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~8,000+ | 5,001–8,000 |
| C2 | ~12,000+ | 8,001–12,000 |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.sw.bandEdges`
*(judgement)*: 500, 1,000, 2,000, 3,000, 5,000, 8,000, 12,000, the French config's edges
(`TargetLanguageConfig.swift`), so the first band separates the top 500 for A1 pre-teaching.
Coverage at each band is unknown until LX-8 exists; re-set the targets once measured (owner
row). Survival vocabulary (Swahili time, greetings, mobile money, transport) is pinned.

## Lessons and feed

- **Vocabulary concepts** draw their word lists from the bands: A1 concepts (`everyday-vocab`,
  `common-verbs`, `common-adjectives`, `family-vocab`, `food-drink-vocab` …) from ranks 1–1,000
  plus the pinned lists; A2 field concepts from 1,001–2,000; B1 (`work-and-study-vocab`,
  `technology-internet-vocab`, `confusable-verbs` …) from 2,001–3,000 plus the confusable pairs
  wherever they rank; B2 topic fields from 3,001–5,000; C1–C2 (`academic-lexicon`,
  `rare-and-literary-lexicon`) from 5,001–12,000. Field membership is by topic tag; the band
  decides order inside the field.
- **Origin tags** feed `arabic-loanwords`, `english-loan-adaptation`, `synonym-precision` and
  `standard-coinages-vs-loans`; the Kenyan label feeds `kenyan-tanzanian-lexical-differences`.
- **Feed:** clip ranking by the share of a clip's lemmas within the learner's known bands;
  pre-teaching of up to three out-of-band lemmas per clip; Sheng-flagged lemmas never
  pre-taught below B2.
- Because Wikipedia is written encyclopaedic text, spoken everyday words are under-ranked:
  the clip-pool transcripts re-weight the bands as they grow *(judgement)*.

## Checks

- **Wikipedia dump, counted today** [V computed, crude wikitext stripper, script in the session
  scratchpad, file pinned above]: 168,886 article texts, 22,173,655 tokens, 580,448 word-form
  types (129,124 with five or more occurrences). Word-form coverage: top 1,000 forms 66.8%,
  2,000 74.1%, 5,000 82.0%, 10,000 86.6%.
- **FineWeb-2 shard, counted 9 Dec 2026** (`data/swh_Latn/test/000_00000.parquet`, 12,669
  documents) [V computed]: 5,114,265 tokens, 224,008 types (55.7% once); top 1,000 forms 65.0%,
  2,000 73.6%, 5,000 82.4%, 10,000 87.4%; 90% of tokens needs 15,505 forms. Reviewer B recounted
  the shard independently within 0.2 points (5.12M tokens, top-1,000 64.8%) [V computed,
  `reviews/sw.md` B9]. The two sources give near-identical form coverage curves.
- **Known data problems:** Wikipedia: markup residue in a crude count (ref, name, align), many
  list and stub articles (saints, places, years: the word for saints is in the top 20 forms
  [V computed]), English words from citations (the, of); FineWeb-2: `sw.airbnb.com` template text
  (435 documents in the shard, likely machine-translated) and scripture sites to filter.
- **Form counts cannot set level targets:** agglutination scatters forms (French lemmas reach
  88.5% at 1,000, `vocabulary-frequency-plan.md` §3.7 [V-doc]); lemmatise first.
- **Planned cross-checks:** every band of the Wikipedia lemma list compared with the FineWeb-2
  lemma list (internal) and with FLEURS/Common Voice; lemmas in the top 3,000 of one list and
  outside the top 10,000 of the other are reviewed by hand.

**Sources read for this file.** Today (9 December 2026) [V]: Kielipankki HCS page (https://www.kielipankki.fi/corpora/hcs/); FLEURS card (https://huggingface.co/datasets/google/fleurs); CC BY-SA 4.0 legal code
(https://creativecommons.org/licenses/by-sa/4.0/legalcode.en); Wikimedia Terms of Use
(https://foundation.wikimedia.org/wiki/Policy:Terms_of_Use); dump index and `dumpstatus.json`
(https://dumps.wikimedia.org/swwiki/20261201/); ODC-By 1.0 (https://opendatacommons.org/licenses/by/1-0/);
FineWeb-2 card (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md).
Read by the interim author on 9 December 2026 [V]: Common Crawl Terms of Use, FLEURS card,
Common Voice 17.0 card, Leipzig pages, FrequencyWords and wordfreq URLs (old notes §6, kept in
`reviews/sw.md`). Okiri documents [V-doc]: `docs/vocabulary-frequency-plan.md`,
`docs/launch-languages.md` §4.1, `docs/curriculum/sw.md` §3.
