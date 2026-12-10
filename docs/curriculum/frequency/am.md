# Amharic (am): frequency vocabulary plan

```gate
language: am
primary_source: FLEURS am_et transcripts (google/fleurs, data/am_et train.tsv, dev.tsv, test.tsv; raw transcription column only)
primary_url: https://huggingface.co/datasets/google/fleurs
primary_licence: CC-BY-SA-4.0
licence_url: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
licence_checked: 2026-12-09 [V] (CC BY-SA 4.0 legal code read with curl at licence_url; FLORES README read with curl; FLEURS card CC BY 4.0 read earlier the same day) (cautious reading, lead session 9 Dec: FLEURS transcripts are FLORES-200 sentences; the FLORES README, read with curl 2026-12-09 [V], says "FLORES-200: CC-BY-SA 4.0"; the FLEURS card says CC BY 4.0; counsel decides, see reviews)
commercial_use: yes
share_alike: yes (cautious reading, lead session 9 Dec: FLEURS transcripts are FLORES-200 sentences; the FLORES README, read with curl 2026-12-09 [V], says "FLORES-200: CC-BY-SA 4.0"; the FLEURS card says CC BY 4.0; counsel decides, see reviews)
lemmatised: no
lemmatiser: HornMorpho (hltdi/HornMorpho v5.3.6; GPL-3.0 per docs/languages/am.md S17 [V-doc], licence file not opened; server-side only in lang-nlp, never on device), with Okiri's own clitic splitter as fallback (Okiri code, no third-party licence)
version_pin: google/fleurs commit 70bb2e84b976b7e960aa89f1c648e09c59f894dd (lastModified 2026-05-15), read via the Hugging Face API 2026-12-09 [V]
companion_source: FineWeb-2 amh_Ethi (HuggingFaceFW/fineweb-2), spam-filtered; ODC-By 1.0 plus the Common Crawl terms; ranks past the FLEURS core only after the owner decision in the Sources section
written_by: Claude, session 8 (languages B), 2026-12-09, migrated from the interim notes §4
```

**Status.** Migrated to `docs/languages/STANDARD.md` §2.4 on 9 December 2026 from the interim
notes' §4 ("Frequency vocabulary plan"), which both AI reviewers saw (`reviews/am.md`, findings
B1, B2, B3, B12 and B14). It applies `docs/vocabulary-frequency-plan.md` (French) to Amharic: the
most-used words surface first, in lessons and in the feed (owner decision D4). **AI only**;
counsel has not reviewed any licence reading here.

**The primary changed in the migration** (post-review change M1 in `reviews/am.md`). The interim
plan, after the resolver pass, made **spam-filtered FineWeb-2 `amh_Ethi`** the interim primary.
Its licence, the Open Data Commons Attribution License 1.0 (ODC-By 1.0), allows commercial use
("These rights explicitly include commercial use, and do not exclude any field of endeavour",
§3.1, re-read today at https://opendatacommons.org/licenses/by/1-0/ [V, 2026-12-09]) and has no
NoDerivatives term, but **ODC-By 1.0 is not in the standard's allowed set** (`STANDARD.md` §2.4:
CC0-1.0, CC-BY-4.0, CC-BY-SA-4.0, ODbL-1.0, PDDL-1.0, MIT, Apache-2.0, public-domain, okiri-own).
The primary that clears the rule is **FLEURS `am_et`** (CC BY 4.0, read today). FineWeb-2 stays
in the plan as a **companion** for ranks past the FLEURS core, conditional on an owner decision
(owner rows D7 and M1 in `reviews/am.md`, map judgement call 16): add `odc-by-1.0` to the
allowed set, accept FineWeb-2 as a companion, or let ranks past the core wait for Okiri's pool
captions.

**Licences read today (9 December 2026) [V]:**
- **CC BY 4.0 legal code** at https://creativecommons.org/licenses/by/4.0/legalcode.en (HTTP
  200): §2(a)(1) grants the right to "reproduce and Share the Licensed Material, in whole or in
  part; and produce, reproduce, and Share Adapted Material"; §3(a) sets the attribution
  conditions; there is no NonCommercial or NoDerivatives term.
- **FLEURS dataset card** at https://huggingface.co/datasets/google/fleurs (README.md, HTTP 200):
  `license: - cc-by-4.0`, and "All datasets are licensed under the Creative Commons license
  (CC-BY)". The Hugging Face API lists the tag `license:cc-by-4.0`, commit
  `70bb2e84b976b7e960aa89f1c648e09c59f894dd`, and the files `data/am_et/train.tsv`, `dev.tsv`,
  `test.tsv` [V].
- **ODC-By 1.0** (companion) at https://opendatacommons.org/licenses/by/1-0/ (HTTP 200): §3.1 as
  quoted above [V]. The interim notes' quotations of §4.2 and §4.3, the FineWeb-2 card and the
  Common Crawl terms (§1–3) were read on 9 Dec 2026 by the author and re-checked by reviewer B [V,
  per `reviews/am.md`].

---

## Sources

| Source | What it gives | Corpus | Size | Licence | Status | Use |
|---|---|---|---|---|---|---|
| FLEURS `am_et` transcripts | Word-form counts from read sentences | FLoRes sentences read aloud: extracted from English Wikipedia (FLoRes-101 abstract, arXiv 2106.03193, read 2026-12-09 [V]) and translated into Amharic [I], so the text is translated, not original Amharic | 1,922 sentences, 31,914 Ethiopic word tokens, 12,867 form types; 1,011 forms occur 5+ times [V computed, 9 Dec 2026] | CC BY 4.0 | [V] 2026-12-09 | **Primary**: ranks the A1 core (about the top 300 lemmas) and is the A1–A2 eligibility filter |
| FineWeb-2 `amh_Ethi`, spam-filtered | Web-text counts at scale | Common Crawl, news and web pages | test split 3,973 documents, 3,754 after the spam filter, 1,518,621 Ethiopic word tokens, 178,086 folded form types [V computed, 9 Dec 2026, interim notes]; full config 239.9M words [V-doc: brief S14] | ODC-By 1.0 + Common Crawl terms | [V] 2026-12-09 (§3.1 re-read) | **Companion** for ranks 301+, pending the owner; not in the standard's allowed set |
| Okiri pool captions | Spoken counts | Okiri's clip pool | grows with ingestion | okiri-own counts [V-doc: brief §2.1] | planned | Long-term primary once about 2M words *(judgement)* |
| Leyu Amharic dialect corpora (Addis Ababa and four regional sets) | Read-speech transcripts | mobile-recorded read speech, 8 kHz; Addis Ababa 123.71 h [V-doc: brief S12] | not counted | CC BY 4.0 (Hugging Face API metadata) | [V] 2026-12-09 (resolver) | **Cross-check**, preferred spoken column (no share-alike); provenance to check |
| BDU Amharic ASR (`chappM/amharic-bdu-asr`) | Read-speech transcripts | read speech, 36,040 utterances [V-doc: brief S12] | not counted | CC BY 4.0 (API metadata) | [V] 2026-12-09 (resolver) | **Cross-check**, spoken column |
| African Storybook (CC BY 4.0 books only), Global Storybooks (minus 11 BY-NC stories), StoryWeaver Amharic | Learner and children's text | 297, 40 and 110 books [V-doc: `african-creole.md` §1, §10] | not counted | CC BY 4.0 (filtered) | [V-doc] | **Cross-check** for the A1–A2 bands |
| WAXAL `amh_asr` (`google/WaxalNLP`) | Spoken transcripts | 44,354 utterances, 618 speakers, 1,186,929 Ethiopic tokens [V computed, 9 Dec 2026]; looks like prompted picture description [I, inferred from counts] | counted | CC BY-SA 4.0 (Digital Umuganda row of the card) | [V] 2026-12-09 | **Cross-check internal**, server-side ordering only, never in a shipped column |
| VOA Amharic archive | News text and audio | frozen archive | — | public domain [V-doc: `open-archives.md`] | [V-doc] | Not used for ranking (news register); B1+ clips |
| wordfreq | Frequency lists | — | — | — | [V] no Amharic in its table | **Rejected**: no Amharic |
| FrequencyWords 2018 | Subtitle frequency lists | OpenSubtitles | — | content CC BY-SA 4.0 [V] | [V] `content/2018/am` returns HTTP 404 | **Rejected**: no Amharic list (OpenSubtitles has only 3,011 Amharic–English pairs [V-doc: brief S15]) |
| Leipzig Corpora Collection (Amharic) | Web and news counts | Leipzig crawls | not read | **unknown**: anti-bot page, not circumvented | unverified | Rejected until a manual licence check; never primary |
| Amharic Wikipedia | Encyclopaedic text | Wikipedia | — | CC BY-SA [V-doc: brief] | [V-doc] | Rejected for ranking (encyclopaedic register) |

**Read for the evidence pass, 2026-12-09 [V]:** CC BY-SA 4.0 legal code (https://creativecommons.org/licenses/by-sa/4.0/legalcode.en: §2(a)(1) grant, §3(b) ShareAlike, only Attribution and ShareAlike elements); CC BY 4.0 legal code (https://creativecommons.org/licenses/by/4.0/legalcode.en: no NC, ND or SA term); ODC-By 1.0 (https://opendatacommons.org/licenses/by/1-0/: §3.1 "These rights explicitly include commercial use", no share-alike); FLEURS raw card (https://huggingface.co/datasets/google/fleurs/raw/main/README.md: `cc-by-4.0`, 102 languages, am_et train 3,163, validation 223, test 516 audio examples); FLORES README (https://github.com/facebookresearch/flores/blob/main/README.md: "FLORES-200: CC-BY-SA 4.0"); FLoRes-101 abstract (https://arxiv.org/abs/2106.03193: 3001 sentences from English Wikipedia, translated by professional translators into 101 languages); HornMorpho (https://github.com/hltdi/HornMorpho: GPL-3.0, version 5.3.6, Amharic, Oromo, Tigrinya, Tigre); GPL-3.0 text (https://www.gnu.org/licenses/gpl-3.0.en.html).

**Why FLEURS as primary** *(judgement)*: it is the only Amharic source read today whose licence
is in the standard's allowed set and whose text has been counted. Its weaknesses are size (32k
tokens rank only the top ~300 lemmas reliably) and register: the sentences are FLoRes sentences
extracted from English Wikipedia ("3001 sentences extracted from English Wikipedia", FLoRes-101
abstract, arXiv 2106.03193, read 2026-12-09 [V]), translated into Amharic [I] and read aloud, so
the counts carry translation effects as well as the encyclopaedic register, and conversational
words are thin (እኔ 3 tokens,
አንቺ and አንተ 0 [V computed]). The A1 core is therefore FLEURS plus the hand-pinned lists
(pronouns by gender and politeness, greetings, numbers, time words), checked against the CC BY
spoken and learner-text columns. Past the core, the plan uses FineWeb-2 once the owner clears it,
or waits for the pool. **Why not WAXAL**, the largest spoken set measured: its counts look like
prompted picture-description speech (top content words are colour and prompt words; first and
second person nearly absent; 436 of its top 1,000 forms overlap filtered FineWeb-2) [V computed;
reading I], and it is CC BY-SA 4.0, so it stays a server-side check.

## Licence obligations

**Lead change (9 Dec, after reviewer C on ha):** the gate now declares the stricter licence of the underlying FLORES-200 text, CC BY-SA 4.0, so a rank file bundled in the app is released as a separate CC BY-SA 4.0 file with attribution (to FLORES-200/Meta and FLEURS/Google). Server-side ranking triggers nothing. Which licence governs the transcripts is a question for counsel (owner).


Following `vocabulary-frequency-plan.md` §1.2:
- **FLEURS (CC BY 4.0), primary.** Attribution only, no share-alike. Server-side ranking
  (Supabase `word_frequency`, "teach next" lists, per-clip band shares) shares nothing; a rank
  file bundled in the app is Adapted Material and carries the CC BY 4.0 credit (FLEURS, Google,
  the licence URI, "modified: lemmatised and ranked") in its header and in About → Credits. No
  FLEURS sentence is shown to learners as content.
- **FineWeb-2 (ODC-By 1.0), companion, if cleared.** No share-alike on Produced Works (lessons,
  glosses, apps). A publicly conveyed Derivative Database, such as a bundled rank table, stays
  under ODC-By with the licence or its URI (§4.2(a)), and recipients get it on the same terms
  (§4.4) [V, as quoted by reviewer B on 9 Dec 2026]. Public use of a Produced Work carries the §4.3
  notice: "Contains information from FineWeb-2
  (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2), which is made available under the ODC
  Attribution License (https://opendatacommons.org/licenses/by/1-0/)." ODC-By covers the
  database, not the copyright in the crawled pages; the Common Crawl terms (last updated 7 March
  2024) have no non-commercial term and leave crawled content its originator's responsibility [V,
  reviewer B], so Okiri keeps **counts only, never text**.
- **One shipped file, one licence.** Any bundled table is built from CC BY (FLEURS) counts, or
  from FineWeb-2 counts once cleared; WAXAL (CC BY-SA 4.0) or any other BY-SA set may influence
  only the server-side ordering of what is taught (`vocabulary-frequency-plan.md` §1.2 case A)
  and never enters a shipped column, because one file cannot meet both ODC-By §4.2(a)/§4.4 and CC
  BY-SA §3(b) (review B3).
- **Leyu, BDU, African Storybook, Global Storybooks, StoryWeaver (CC BY 4.0):** attribution only;
  a credit in About → Credits if a derived column is ever used publicly.
- **HornMorpho (GPL-3.0 [V HornMorpho `setup.py` header, raw.githubusercontent.com/hltdi/HornMorpho, read 2026-12-09]; version 5.3.6 as listed on the repository page [I; github.com page not reachable in Q2 2026-12-09, version unverified]):** server only; GPL-3.0 has no network-use clause (section 0: "Mere interaction with a user through a computer network, with no transfer of a copy, is not conveying") [V GPL-3.0 text, gnu.org/licenses/gpl-3.0.en.html, read 2026-12-09]; its
  output (a lemma per form) is data Okiri computes, not HornMorpho code [I]. For counsel.
- **Pool captions:** Okiri's own counts; no third-party licence on counts [V-doc: brief §2.1].
- **For counsel** (owner row O5): combining ODC-By and CC BY-SA data in one derived database;
  whether any rank table ships at all (the map keeps ranks server-side); the HornMorpho reading;
  Leyu provenance.

## Build

- **Tokeniser:** Ethiopic syllables U+1200–U+135A and U+1380–U+1399 as word characters;
  Ethiopic punctuation U+1360–U+1368 as separators (the counts in this file used this regex
  tokeniser, Okiri code).
- **Normalisation** (from `am-fidel-v1`, brief §E.3 [V-doc], applied before counting):
  1. NFC; remove ZWJ/ZWNJ and the combining marks U+135D–U+135F.
  2. Fold homophone rows by row and order: ሐ ኀ ኸ → ሀ, ሠ → ሰ, ዐ → አ, ፀ → ጸ; the first and fourth
     orders of the h and glottal rows folded (ሀ/ሃ, አ/ኣ). The interim count script merged ሥራ/ስራ,
     ነፃነት/ነጻነት and similar pairs [V computed]. **The fold is for counting only:** ኧ in
     interjections (ኧረ, `spoken-fillers`) is a glottal ä, not ha, and the fold is never used to
     grade reading aloud (review A14).
  3. Ethiopic punctuation and the word divider ፡ are separators; :: and . are full stops.
  4. Spoken and written variants (ይሄ/ይህ) kept as separate forms, linked to one lemma.
  5. Latin-script spans tagged English and not counted as Amharic lemmas; English words written in
     fidel (ቪዲዮ, ኢንተርኔት) are loans and counted.
  6. Ethiopic numerals and digits excluded from lemma ranks; numbers come from the hand list.
- **Clitics and lemmatisation:** prepositions (የ-, በ-, ለ-, ከ-), the article, possessives, the
  object -ን and "and" (-ና, -ም) are attached to words, so form counts under-rank content words.
  **HornMorpho** segments and lemmatises (verbs to the 3sg masculine past, the dictionary
  convention; gemination with `degem=False`); **Okiri's own clitic splitter** handles names,
  loans and typos. Form coverage in filtered FineWeb-2 with clitics still attached: top 1,000 =
  43.2%, 5,000 = 64.6%, 10,000 = 73.5% [V computed, interim notes]; lemma coverage will be higher.
- **Spam and artefact filtering (FineWeb-2 companion):** a document is dropped if it contains the
  adult or gambling keywords of the counting script or its URL matches adult or betting patterns
  (219 of 3,973 test documents, 5.5%; after the filter ቪዲዮ falls from 4th to 729th) [V computed];
  site names and bylines dropped.
- **Hand-pinned lists** (brief §2.2), regardless of rank: numbers; pronouns with gender and
  politeness; greetings by gender; Ethiopian time words; the 13 months; kin terms; titles; the
  occasion formulas.
- **Version pin:** FLEURS commit `70bb2e84b976b7e960aa89f1c648e09c59f894dd`; FineWeb-2 by its
  Hugging Face commit at the first full count (the test split `data/amh_Ethi/test/000_00000.parquet`
  was counted on 8–9 Dec 2026).

## Targets and bands

Cumulative lemma targets: **~1,000 / 2,000 / 3,000 / 5,000 / 7,500+ / 10,000+** for A1–C2, the
map's planning numbers (not measured; no Amharic per-level measurement is known [I]). They sit
below the default 8k/12k at C1–C2, following the Hindi and Somali maps for a less-resourced
language *(judgement, map "Vocabulary targets per level")*.

| Level | Cumulative lemmas | Rank band | Source of the band |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | FLEURS ranks the core (~300); hand lists pinned; the rest from the companion once cleared, kept only if it also occurs in FLEURS, the CC BY spoken columns (Leyu, BDU) or the learner-text column *(judgement)* |
| A2 | ~2,000 | 1,001–2,000 | same filter; checked against the first pool captions |
| B1 | ~3,000 | 2,001–3,000 | companion + pool captions |
| B2 | ~5,000 | 3,001–5,000 | companion (news register is fine here) + pool |
| C1 | ~7,500+ | 5,001–7,500 | companion + pool; Ge'ez-layer and literary words tagged |
| C2 | ~10,000+ | 7,501–10,000+ | same, low confidence |

**Band edges** for `TargetLanguageConfig.bandEdges` and `CONFIG.languages.am.bandEdges` (when
Amharic is wired): `[500, 1_000, 2_000, 3_000, 5_000, 7_500, 10_000]` *(judgement)*, the French
edge shape cut at the map's targets.

## Lessons and feed

- **Vocabulary concepts:** each draws from its level's band (A1 topic concepts from 1–1,000, A2
  from 1,001–2,000, and so on); the notes give every vocabulary entry its band
  (`notes/am.md`, **Form**). Topic words outside the band are allowed when the topic needs them
  (Ethiopian months, kin terms) and are pinned.
- **Grammar concepts** use only words already in the learner's band or pinned.
- **Feed:** clip ranking uses the share of a clip's lemmas inside the learner's band
  (`vocabulary-frequency-plan.md`); the first out-of-band words of a chosen clip are pre-taught
  as tap-to-learn cards. Homophone spellings in captions are folded before lookup, so ሥራ and ስራ
  hit the same lemma.
- **Ranks stay server-side** (map rule); the app receives "teach next" lists and per-clip band
  shares, not a rank file.

## Checks

- **FLEURS against filtered FineWeb-2:** not yet compared; to run when the companion is cleared
  (owner row D5).
- **Interim comparison** [V computed, 9 Dec 2026]: WAXAL against filtered FineWeb-2, top-1,000
  folded forms overlap 436 of 1,000; first and second person nearly absent in WAXAL (እኔ 55 per
  million against 504 in FineWeb-2; አንቺ 0 against 30).
- **To count** (owner row D5): Leyu and BDU transcripts and the CC BY storybook texts, each
  compared with FLEURS and FineWeb-2 by top-1,000 overlap, before the A1–A2 bands are frozen.
- **Known data problems:** web spam (handled by the filter above); FLEURS's Wikipedia register and translated (not original) text
  and small size; homophone spellings (folded); clitics attached (lemmatiser); English spans and
  romanised Amharic in web text (tagged, not counted) [V computed / I].
- **Unverified:** the Leipzig licence; the HornMorpho licence file; the WAXAL collection protocol
  (owner row O4).
