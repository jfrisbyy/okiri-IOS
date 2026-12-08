# Amharic (`am`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/am.md` (209 concepts, A1–C2, passes `validate.py`),
including the Pre-A1/A1 script track for the fidel.

**Why this brief exists.** Amharic is one of five languages "under measured review (not yet on
the list)" (`redesign-pass3-notes.md`, 8 December 2026, with Yoruba, Tigrinya, Hausa and Oromo).
The owner asked how well Okiri could serve it **at full launch level** (no beta label, content
as immersive as French or Spanish) and what is available online to close each gap. Owner
constraints applied throughout:
- **no native or volunteer reviewer panel**: where a gap cannot be closed without a human
  expert, this brief says so and proposes the cheapest compliant option as an owner decision;
- **no AI likeness of real people** (voices, faces);
- **licences must allow commercial use**, or are flagged.

A separate agent measured ASR, writing (LLM/MT) and TTS availability for the five languages this
round (`ios/tools/language-readiness/round4/RESULTS.md`, 8 December 2026). Its numbers are filled in below
and tagged **[M round 4]**. Limits: read or elicited speech only (FLEURS, WAXAL, Common Voice;
no real feed clips), open models only (no vendor API was measured), writing scored with chrF++
on 40 FLORES-200 devtest sentences against open MT (Google Translate not measured), no TTS audio
generated, and no native speaker involved.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V, secondary]** read today through a secondary summary or search result, not the primary.
- **[M]** measured here (counts and checks run in a scratch folder; §9 method).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

Shared non-Latin mechanics (script cards, fading aids, segmenter plug-ins, tiles, grading
pipeline) follow `docs/non-latin-foundation.md`; Amharic would be its first abugida after Hindi.

---

## 0. Summary

**Amharic is far better served than the 2023 scoring suggested.** `language-expansion.md` put it
in tier 3, "funded data work", with a score of 45, a Whisper FLEURS WER of 140.3 and a 2023
LLM/MT ratio of 0.25 [V-doc]. Since then:

- **Commercial speech exists on every leg:**
  - **ASR:** Google `chirp`, `chirp_2` and `chirp_3` list `am-ET` [V S5]; Azure `am-ET`
    real-time, fast and batch [V S4]; AWS Transcribe `am-ET` batch and streaming [V S7];
    **Deepgram Nova-3 monolingual lists `am`** [V S3] (not in `multi`); ElevenLabs Scribe v3/v2
    lists Amharic in its "Moderate (>25% to ≤50% WER)" bucket [V S2]; Intron's Sahara models list
    Amharic [V S24]; Addis AI (Ethiopian) sells an Amharic STT [V, secondary S24].
  - **TTS:** Azure Mekdes and Ameha [V S4]; Gemini 3.8 Flash and Flash-Lite TTS list Amharic
    [V S6]; the Eleven v4 family lists Amharic [V S1]; Addis AI announces 28 Amharic and Afaan
    Oromo voices [V, secondary S24].
- **Open speech data is now large.** WAXAL `amh_asr` (Digital Umuganda, CC BY-SA 4.0; about
  10.6 GB labelled and 22.4 GB unlabelled parquet [M S10]); the Leyu dialect corpora (CC BY 4.0;
  Addis Ababa 123.7 h, Gojjam 95.8 h, plus Gondar, Wollo, Shewa [V S12]); the BDU speech set
  (CC BY 4.0, 36,040 utterances [V S12]); ALFFA read speech (MIT [V S12]); FLEURS `am_et` (3,902
  rows [M]); Lesan's Horn-ASR **spontaneous** test set (1,000 Amharic utterances, 4.38 h, 524
  speakers, CC BY-SA 4.0 [V S12]). Omnilingual ASR trained on 188.0 h of `amh_Ethi` and reports
  CER 5.7 [V S8].
- **Open models:** community CC BY 4.0 checkpoints report WER 16–25% (§7.1) [V S13].
- **Text:** FineWeb-2 `amh_Ethi` has 239.9M words (Bible share 1.0%) [V S14]; HornMorpho, a
  maintained morphological analyser with segmentation, lemmas and gemination, is GPL-3.0 [V S17];
  two CC BY 4.0 gemination lexicons exist [V S30].
- **Content is large:** EBC 2.22M subscribers, EBS 3.76M, Seifu on EBS 2.39M, Nahom Records
  3.16M, kids' songs with tens of millions of views [V S25].
- **Demand:** about 35M first-language and 25M second-language speakers [V, secondary S27]; a
  large US diaspora (grouped Census figure, §3.6); **no Duolingo course** [V-doc].

**What is hard, in order:**
1. **The script.** Fidel has about 288 letters [V, secondary] and **does not write gemination or
   whether a sixth-order letter carries a vowel** [V, secondary]. The reading aid has to supply
   both from lexicons, and its accuracy cannot be signed off from text sources alone.
2. **Caption ASR on real clips is unmeasured.** No YouTube result sampled had a CC badge (0 of
   140) [M S25]; captions depend on an ASR bake-off.
3. **Pronunciation scoring has no vendor** (Azure's assessment list has no `am-ET` [V S4]);
   ejectives and gemination need Okiri's own scorer.
4. **Generated-text quality** is measured only roughly: Okiri's writer model
   scored chrF++ 38.9 (95% CI 35.7–42.2) on 40 FLORES-200 devtest sentences, level with
   NLLB-200-600M (37.8; paired difference +1.0, −2.4 to +4.3) [M round 4]. Google Translate was not
   measured, and chrF++ says nothing about naturalness or register.
   GPT-4o's Amharic scores on IrokoBench sit well below English (§5) [V S22].
5. **Politics:** ethnic conflict, Fano, Tigray and language politics make news and comments
   sensitive (§6).
6. **No tracing data** for fidel with a commercial licence [V S21].

**Verdict in one line** (§7.4): **full launch is feasible with work**: about 90–125 working days
of engine, data and content work, plus **one paid professional linguist engagement** (owner
decision) to sign off what no source can: the romanisation and gemination aid, the spelling
policy, the stroke data, the few-shots and the example forms.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Amharic as spoken in Addis Ababa, the Amharic of EBC, Fana, BBC,
  VOA and DW Amharic, Addis films and most creators [I]. Wikipedia lists Gondar, Gojjam, Wollo,
  Shewa and Addis Ababa as dialect areas, mutually intelligible, and names no standard
  [V, secondary S27].
  - **Taught as real usage:** spoken forms (ይሄ beside ይህ, both attested [M]), the polite
    pronouns, the Ethiopian clock and calendar (EBC titles today: "የቀን 7 ሰዓት", "ኅዳር 29/2019
    ዓ.ም" [V S25]), English mixing as a register.
  - **Recognition only:** regional Amharic (C2), Addis street slang (C1), Ge'ez liturgical
    phrases (C2).
- **Orthography: the fidel as Amharic writers use it.**
  - About 34 basic rows × 7 vowel orders plus 49 "wa" letters [V, secondary]; 358 assigned
    characters in the Unicode Ethiopic block, 326 syllables; **no canonical decompositions**, so
    NFC changes nothing [M].
  - **Gemination not written** (alä "he said" / allä "there is") [V, secondary].
  - **Homophone letters** ሀ ሐ ኀ ኸ, ሰ ሠ, አ ዐ, ጸ ፀ; real text is split between the traditional
    and simplified spellings (ሥራ 1,700 / ስራ 1,169; መንግሥት 1,281 / መንግስት 1,286; ሀሳብ 339 /
    ሐሳብ 231 / ሃሳብ 218 in the FineWeb-2 sample) [M].
  - **Punctuation:** ። ፣ ፤ in use, ፡ still seen, questions with the Latin ?, "::" for a full
    stop in chat [M].
  - **Okiri:** its own text follows one reference dictionary (owner and linguist to choose); the
    grader folds all homophone variants silently and never folds a different row or order
    (`curriculum/am.md`, grading notes).
- **Naming:** "Amharic" / አማርኛ. One of Ethiopia's federal working languages (sole official
  language until 2020 [V, secondary]); never presented as "Ethiopia's language".
- **Code-switching:** urban and diaspora speech mixes English [I]; English spans are kept in
  captions and tagged, not counted as Amharic vocabulary, accepted and never required.

---

## 2. Frequency list plan

**Principle: real speech first.** The list is server-side, ranks **lemmas** from HornMorpho
after homophone folding, and tags English spans. OpenSubtitles has almost nothing for Amharic
(3,011 sentence pairs with English [V S15]), so subtitle counts, the usual seed, are not
available.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (YouTube captions where they exist, else the bake-off winner of §4 plus an LLM correction pass) | Talk shows, podcasts, news, films, kids' songs | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **WAXAL `amh_asr`** transcripts (`google/WaxalNLP`) | Transcribed natural speech [V S10] | ~10.6 GB labelled parquet (hours not stated per language) [M S10] | **CC BY-SA 4.0** (Digital Umuganda) [V S10] | **First spoken seed**: counting is not a derived work in the copyleft sense [I; confirm with legal] |
| 3 | **Leyu dialect corpora** (Addis Ababa, Gojjam, Gondar, Wollo, Shewa) | Mobile-recorded speech with transcripts, 8 kHz | Addis Ababa 123.71 h, 68 speakers; Gojjam 95.77 h [V S12] | CC BY 4.0 [V S12]; provenance to check [I] | Spoken seed; dialect check |
| 4 | **BDU speech** (`chappM/amharic-bdu-asr`, from Yohannes A. Ejigu's figshare set) | Read speech | 32,901 train + 3,139 test utterances [V S12] | CC BY 4.0 [V S12] | Counting and ASR training |
| 5 | **Radio transcribed by the speech worker** (Sheger FM, BBC, DW and VOA Amharic) | Broadcast talk and news | Target 20–50 h [I] | Counting only; audio rights stay with broadcasters [I] | Balances vlogs with news register |
| 6 | **FLEURS `am_et`**, **Common Voice `am`** | Read sentences | 3,902 rows [M]; CV 2 validated h, 60 speakers [V S9] | CC BY 4.0 [V-doc]; CC0 | Test sets |
| 7 | **FineWeb-2 `amh_Ethi`** | Web text | 239.9M words, 428,373 documents [V S14] | ODC-By 1.0 + Common Crawl terms [V-doc] | Spelling-variant table, analyser lexicon, attestation check. **Never the ranking source**: adult spam ranks in the top ten content words of the sample [M] |
| 8 | **EthioFX/massive-amharic-corpus** | Cleaned multi-domain text (news, encyclopedia, MADLAD and HPLT web) | 10M–100M rows [V S12] | ODC-By [V S12]; sources mixed [I] | Optional; provenance review first |
| 9 | **Amharic Wikipedia** | Encyclopaedic text | 15,754 articles [V S16] | CC BY-SA | Not for ranking |

### 2.2 What to build first

1. **Homophone and punctuation normaliser** (§E.3): a table by row and order; about 1 day.
2. **HornMorpho behind the `lang-nlp` service** (§E.1): segmentation, lemma, gemination; 3–4
   days including a clitic-splitting fallback for words it cannot analyse.
3. **Spam filter** for web text (adult and gambling keyword and domain lists; FineWeb-2's own
   filters did not catch it [M]): 1 day.
4. **English-span tagger** (Latin-script spans are easy; English words written in fidel, such as
   ቪዲዮ and ኢንተርኔት [M], are loans and counted): 2 days.
5. **First list** from WAXAL, Leyu, BDU and the first 300–500 pool videos; compared with filtered
   FineWeb-2.
6. **Hand lists, pinned:** numbers, pronouns with gender and politeness, greetings by gender and
   time of day, Ethiopian time words, the 13 months (all attested [M]), kin terms, titles.

---

## E. Engine requirements (non-Latin script)

Amharic uses the shared non-Latin components. Its script profile (`non-latin-foundation.md` §1):

| Field | `am` |
|---|---|
| Script class | abugida |
| Direction | LTR |
| Spaces between words | yes; prepositions, articles, possessives and "and" attach to the word |
| Letter case | no |
| Main reading aid | learner romanisation, plus a separate gemination hint |
| Unit of fade | fidel character (gemination hint: per word) |
| Analyser | HornMorpho (server only) |
| Tracing data | authored |
| Text language tag | `am` |
| Gate concept | `script-reading-fluency` |

### E.1 Segmenter, morphological analyser and lemmatiser

- **HornMorpho** (hltdi/HornMorpho, version 5.3.6, 8 April 2026, **GPL-3.0**) [V S17]: rule-based
  finite-state analysis and generation for Amharic, Tigrinya, Oromo and Tigre; morpheme
  segmentation (`seg`), lemmas, and gemination, which it hides by default and shows with
  `degem=False` [V S17]. It also normalises spelling variants [V S17].
  - **Licence class: server only** (`non-latin-foundation.md` §10), like CAMeL for Arabic: used
    inside `lang-nlp` without distribution; never on the device. GPL-3.0 (not AGPL) has no
    network-use clause [I]; confirm with the lawyer as for CAMeL.
  - Shared with Tigrinya and Oromo if those launch.
- **Fallback** for unanalysed words (names, loans, typos): a clitic splitter for የ-, በ-, ለ-,
  ከ-, -ና, -ም, -ን and the definite and possessive suffixes [I]; about 2 days.
- **What a tap returns:** the word, its segments (prefix, stem, suffixes, each linked to a
  concept), the lemma (dictionary form: third-person masculine past for verbs [I]), gender for
  nouns, person and gender for verbs, the gloss, the romanisation with gemination, and the
  register (everyday, formal, Ge'ez-derived, English loan).
- **Gloss source:** LLM glosses checked against the lemma; no open Amharic–English dictionary
  with a commercial licence was confirmed here (Kane 1990 is copyrighted [I]; Wiktionary is CC
  BY-SA [I]). Gap noted in §7.

### E.2 Reading aids: romanisation and gemination

- **Learner romanisation:** in-house, deterministic, table-driven over the 326 syllables [M],
  in the scheme proposed in the map (first order *e*, fifth *ē*, sixth *ə* only where said,
  apostrophe ejectives, doubled geminates). Not generated by an LLM
  (`non-latin-foundation.md` §12, decision 4).
- **Gemination and sixth-order vowels come from lexicons, not letters:**
  - `wendirad/amharic-gemination`: 25,812 words with the combining gemination mark U+135F, only
    unambiguous words, CC BY 4.0 [V S30];
  - `Chapimenge/amharic-gemination-lexicon` v3: 86,022 word types, built with HornMorpho and
    corrected by rules; frequency-weighted exact accuracy 95.7% against Armbruster's tables, and
    15 of 22 words right against one native listener, CC BY 4.0 [V S30];
  - HornMorpho with `degem=False` for unlisted inflected forms [V S17].
  - Words with two readings (ገና *gäna*/*gänna*) need context: the aid shows both, or the
    reading from the sentence's analysis.
- **Accuracy gate:** 99% of a 500-word sample right for gemination and sixth-order vowels before
  launch *(judgement, as the ja furigana gate)*. **This needs a human expert**; see §7.3.
- **Other schemes:** SERA (an ASCII transliteration designed for typing, most letters in two
  ASCII characters [V, secondary S23]) for romanised input; BGN/PCGN 1967 for place names
  [V, secondary S23]; a scholarly transcription in settings.

### E.3 Normalisation for grading

A `ScriptNormaliser` with id `am-fidel-v1` (`non-latin-foundation.md` §7):
1. **NFC** (a no-op for Ethiopic [M], kept for mixed text).
2. **Remove** ZWJ/ZWNJ and the combining marks U+135D–U+135F (gemination and vowel-length
   marks) [M: names and category Mn].
3. **Homophone folds, silent:** by row and order (order = (code point − U+1200) mod 8 [M]):
   ሐ ኀ ኸ → ሀ row, ሠ → ሰ row, ዐ → አ row, ፀ → ጸ row; plus the first and fourth orders of the h and
   glottal rows (ሀ/ሃ, ሐ/ሓ, ኀ/ኃ, አ/ኣ, ዐ/ዓ) [I: pronounced alike; M: ሀሳብ/ሃሳብ both frequent].
   The labialised h forms (ኋ and its homophones) fold the same way [I].
4. **Punctuation:** ። = :: = . ; ፣ = , ; ፤ = ; ; ፧ = ? ; ፡ → space [M usage].
5. **Variant table:** spoken and written forms (ይሄ/ይህ), common loan spellings; reviewed.
6. **Numbers:** Ethiopic numerals parsed (additive system, no zero [M]) and compared with
   Western digits in number items.
7. **Romanised answers** (chat tasks): converted with several candidates (SERA-like and informal
   spellings), compared in fidel.
8. **Morpheme feedback** through HornMorpho: gender of address, person, negation circumfix,
   object and definite suffixes, each linked to its concept.

**Never folded:** a different consonant row (ተ/ጠ, ከ/ቀ, ሰ/ሸ, ቸ/ጨ), a different order, a missing
suffix letter. Grading by the learner's own gender follows the optional onboarding choice
(`non-latin-foundation.md` §12, decision 4).

### E.4 Input and answer formats

- **Keyboards:** iOS lists Amharic among its QuickType keyboard languages [V S19]; third-party
  keyboards (EthioType, Keyman `gff_amharic`) exist [V S19, S20]. Phonetic input (consonant, then
  vowel) is standard [I].
- **Tiles** at A1–A2: a fidel builder (row + order), and affix tiles (definite, object,
  possessive, negation circumfix አል-…-ም, gendered endings).
- **Romanised input** accepted in chat tasks at every level; converted for feedback.
- **Speaking** through the speech stack; **tracing** for the script track.

### E.5 Layout, direction and fonts

- **Direction:** LTR; no RTL work.
- **Fonts:** **Noto Sans Ethiopic** (OFL 1.1) and **Abyssinica SIL** (OFL) for marketing, the web
  site and possibly bundling [V, secondary S18]; the iOS system Ethiopic font is Kefa [I]
  (verify on device). Check that labialised and extended letters render in every font used.
- **Metrics:** fidel glyphs are dense; add an Ethiopic row to `ScriptMetrics` (size multiplier
  and line height, set from device snapshots at Dynamic Type AX5) [I].
- **Line breaking:** at spaces only, never inside a word; ። stays with the preceding word.

### E.6 Finger-tracing data and licences

- **No open fidel stroke-order or pen-trajectory dataset with a commercial licence was found**
  [V S21]. AHCR-238 (about 130,900 character images, 238 classes) and the MIT-licensed "Fidel"
  sentence images are image datasets, not strokes [V, secondary S21].
- **Plan:** author Okiri's own medians in the Hanzi Writer format over **Noto Sans Ethiopic**
  outlines (OFL), the same legal question as hi and ar (medians traced over OFL outlines,
  `non-latin-foundation.md` §10). Coverage as the map's tracing table: the 19 frequent
  first-order letters, the regular order marks, the 100 most frequent characters [M], the -ዋ
  forms of ቋ ኳ ጓ ቷ. About 7–10 days.
- **Stroke order is not well standardised** [I]: score direction and stroke count, accept
  alternative orders (`altOrders`), and have the linguist (or a teacher they name) check
  direction for the traced set (§7.3).

### E.7 Feed cards

The standard set plus script cards: `letter` (a row, sound first), `build` (row + order mark),
`reveal` (gemination and the sixth order on a real line), `confusable` (derived rows, ejective
against plain), a homophone card ("four ways to write h"), `trace` and `gate`; and an **Ethiopian
clock and calendar card** and a **gender-of-address card**.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search pages today, and video views from 8
native-language search queries (yt_search.py, 140 results) [V S25]; rounded.

### 3.1 YouTube by category

| Category | Channels (subscribers) [V S25] | Level | Notes |
|---|---|---|---|
| News | EBC `@EBCworld` (2.22M), Fana Television `@fanamediacorporation` (2M), Amhara Media Corporation (829K), Abbay News `@AbbayTV` (702K), AMN Addis Media Network (236K), DW Amharic `@dwamharic` (212K), VOA Amharic `@VOAAmharic` (212K), BBC News አማርኛ `@BBCNewsAmharic` (150K), Hiber Radio (198K, diaspora) | B1–C1 | Median first-page views 12,961 [M]. State, regional and diaspora outlets differ sharply on politics: tag the outlet type and balance (§6) |
| Entertainment and talk | ebstv worldwide (3.76M), Seifu ON EBS (2.39M), Kana Television (1.89M), EBC Entertainment (613K) | B1–C1 | Talk shows; Kana is known for Amharic-dubbed foreign dramas [I] |
| Films | Many full-film channels (Majete Entertainment, Warka Studio, AddisNet, Nolawi cinema) | B1–C1 | Median views 409,693 on the film query [M]; rights: clip only from the rights holder's own channel |
| Music | Nahom Records Inc (3.16M), Teddy Afro (2.27M); artists in the sample include Esubalew Yitayew, Hailu Amerga, Meselu Fantahun, Veronica Adane | A2–C1 | Median views 3.2M on the music query [M]; official uploads only, two-line lyric limit |
| Children | Ye Ethiopia Lijoch Tv (935K; videos 2M–52M views), Bolabo (71.7K), Tsehay Kids (9.09K), several Amharic fairy-tale channels (videos up to 2.1M views) | A1–A2 | Clear, slow speech; the best early feed |
| Comedy | Shewaferaw Desalegn Official (174K), Minale Yaregal (Buchu Comics) (80.5K) | B2–C1 | Median views 181,750 [M]; slang; content filter |
| Podcasts | Fitsum Fiseha / Anqi Andebtoch (465K), ALIVE PODCAST (312K), MERI PODCAST (264K) | B1–C1 | Interviews and life stories; topics vary, review |
| Radio | Sheger FM 102.1 Radio (588K) | B1–C1 | Careful broadcast Amharic |
| Learner | Phanos Ethiopia (120K; alphabet video 833K views), Amharic Language Lessons, Dirasat Language, SELAM Tube | A1 | English-medium; clip the Amharic parts |

**Captions:** none of the 140 sampled results carried a CC badge [M]; `language-expansion.md`
records YouTube automatic captions for Amharic [V-doc], quality unmeasured. Plan on Okiri's own
transcription for most clips (§4).

### 3.2 Radio and TV

EBC (https://www.ebc.et), Fana (https://www.fanamc.com), Sheger FM (https://www.shegerfm.com),
all HTTP 200 today [V S26]; Walta (https://waltainfo.com/am/) [V S26]. Live streams through their
YouTube channels [V S25].

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP 200 today [V S26]: **BBC News Amharic** https://www.bbc.com/amharic, **VOA Amharic**
https://amharic.voanews.com/, **DW Amharic** https://www.dw.com/am/, **Ethiopian Reporter**
https://www.ethiopianreporter.com/, **Addis Admass** https://www.addisadmassnews.com/,
**Ethiopia Insider** https://ethiopiainsider.com/, **Ethiopian Press Agency** https://www.press.et/
(publisher of Addis Zemen [I]), **Walta**, **EBC**, **Fana**. First choice for neutral rewrites:
BBC, DW and VOA Amharic [I], with state outlets balanced by independent ones. **Easy news:** none
found [I]; Okiri's graded rewrites fill A2–B1.

### 3.4 Music scene

Contemporary Amharic pop and traditional-modern fusion dominate views [M]; the tizita and
Ethio-jazz traditions and Orthodox mezmur (hymns) are large too [I]. Lyrics often play on double
meanings (`wax-and-gold`, C1). Official uploads only; two-line lyric limit. **No AI likeness of
real artists**: real photos with credits only, as the social skills require.

### 3.5 Podcasts

The interview podcasts above; BBC, DW and VOA Amharic audio [I]; political podcasts are never
auto-published.

### 3.6 Marketing fit

- **Audiences** [I]: heritage learners (the largest group: diaspora children in the US, Canada,
  Europe, the Gulf and Israel); partners in mixed families; adoptive families; aid, health and
  development workers; travellers; learners of Ge'ez or Tigrinya.
- **US size:** the Census groups Amharic, Somali and other Afro-Asiatic languages: about 710,000
  home speakers aged 5+ in 2025, up 35.2% since 2016 for Amharic or Somali; highest shares in
  Minnesota, DC and Maryland [V, secondary S28]. An Amharic-only figure needs the ACS detailed
  table.
- **Competition:** no Duolingo course [V-doc: `language-expansion.md` row 40]; Pimsleur and
  smaller apps teach Amharic [I]. Okiri's edge: real clips, the script taught sound first, and
  live talk.
- `social-viral` hooks: four ways to write h; Ethiopian time ("7 o'clock" at 1 pm); one word,
  two meanings by gemination (ገና); "you" for a man and for a woman. Affectionate, never mocking.

---

## 4. Speech routing

`config.ts` has no recogniser entry for `am`, and `am` is not in `agentLanguages` [V S29].

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** captions (manual, then automatic). 2. Bake-off winner among **Google Chirp 3** `am-ET`, **Azure** `am-ET` (batch, fast, LLM Speech), **AWS Transcribe** `am-ET`, **Deepgram Nova-3** `am`, **ElevenLabs Scribe v3** ("Moderate"), **Omnilingual** `amh_Ethi`, and an **own fine-tune** (§7.1). 3. LLM correction pass with HornMorpho lexicon attestation; homophone-folded output. Measured on 40 FLEURS read utterances [M round 4]: MMS-1b-all 28.4% WER / 7.3% CER (non-commercial, benchmark only); Omnilingual 1B 49.0 / 9.1 raw, but **22.9% WER** (19.1–27.1) after re-joining split clitics and folding homophones, and the best space-free CER (5.5 against MMS 6.6). Vendors not measured (no API key) | [V S2–S5, S7, S8] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `amh_Ethi` (188.0 h, CER 5.7, Apache-2.0); **MMS** (CC BY-NC, benchmark only). Real-clip WER: not measured (round 4 used read FLEURS speech only, above). Omnilingual writes prefixes and suffixes as separate words (1.14× the reference word count), so it needs a clitic re-join; its output was 99.8% Ethiopic, but it has no language conditioning, so an Ethiopic-only output mask is advised (untested) [M round 4] | [V S8, S13] |
| **Live / learner ASR** | Proposed **`liveTarget`** on **Deepgram Nova-3 `am`** if the bake-off passes; else Azure real-time or AWS streaming; else **`chunked`** on the own model. Not `liveTagged` (Amharic is not in Deepgram `multi`) | [V S3, S4, S7] |
| **ElevenLabs Agents** | `am` not in `agentLanguages` [V S29]; test by creating a test agent (not created here); Okiri's own turn-based loop as the fallback | [V S29] |
| **TTS** | Candidates: **Azure** Mekdes, Ameha; **Gemini 3.8 Flash TTS**; **Eleven v4**; **Addis Voice 2** (Addis AI). A vendor-run benchmark (Addis AI, 12 August 2026, Chirp 3 as judge, 87 prompts) reports CER: Gemini 3.1 Flash TTS 2.89%, Azure Ameha 3.03%, Azure Mekdes 4.15%, Addis Voice 2 4.44%, MMS 7.86%, ElevenLabs v3 111.65% (v3 does not list Amharic) [V S31]. Okiri's measurement [M round 4]: availability only, no audio generated: Eleven v4 yes (v3 no), Azure Ameha and Mekdes, Gemini 3.8 Flash and Flash-Lite TTS, Cloud Gemini-TTS `am-ET` in preview, no Chirp 3 HD voice; Spitch probable [I, from its SDK voice names; S24 found no Amharic on Spitch's pages]. Quality unmeasured. Every voice is a designed or stock voice; **no cloning of a real person** | [V S1, S4, S6, S24, S31] |
| **Gemination in TTS input** | TTS reads unmarked fidel, so length errors are likely [I]; test whether a vendor honours U+135F or a pronunciation dictionary; otherwise prefer the voice with the fewest gemination errors on a 50-word minimal-pair list | [I] |
| **Pronunciation feedback** | **No vendor** (Azure assessment has no `am-ET` [V S4]). Okiri's own forced-alignment scorer on Omnilingual, scoring ejective against plain, geminate against single, and the central vowels where they make another word; prosody feedback only | [V S4, S8]; approach [I] |
| **Translation** | LLM first; Google Translate, Microsoft Translator [I] and **Lesan** (English, Amharic, Tigrinya [V S24]) as cross-checks; NLLB-200 as an open baseline | [V S24]; [I] |

**Bake-off before launch:** the Horn-ASR spontaneous Amharic set (1,000 utterances, 524
speakers, CC BY-SA 4.0, evaluation only) [V S12], 40 FLEURS `am_et` sentences, 40 real clips
(news, talk show, film, kids' song, comedy, a regional accent) and 50 learner lines with English
words. Score WER and CER **after homophone folding** (as the Addis AI scorer does [V S31]), with
spaces removed for CER, and English-span tagging separately.

---

## 5. LLM quality tier and translation

**Measured quality [M round 4]:** on 40 FLORES-200 `amh_Ethi` devtest sentences (sacrebleu 2.6
chrF++, `round4/score_mt.py`), Okiri's writer model scored **38.9** (95% CI
35.7–42.2) and NLLB-200-distilled-600M 37.8 (33.5–42.1); paired difference +1.0 (−2.4, +4.3), a
tie. That is band 3 against *open* MT on the `language-expansion.md` rubric, but Google Translate,
usually stronger for Amharic [I], was not measured. FLORES has been public since 2022, so the
score may be inflated by training-data overlap, and chrF++ does not measure naturalness. Belebele
was not run.

**Signals read today:**
- **IrokoBench** (arXiv 2406.03368v2), GPT-4o in-language Amharic: AfriXNLI 71.8, AfriMMLU 59.8,
  AfriMGSM 57.6, against English 89.2, 87.4 and 84.0 [V S22, read through a summariser: recheck
  against the paper's tables]. Amharic sits in the lower half of the African languages on
  AfriMMLU.
- **AfroBench:** closed models (GPT-4o, Gemini 1.5 Pro) lead; per-language figures are only in
  images [V S22].
- **2023 LLM/MT ratio 0.25** [V-doc: `language-expansion.md` row 40], the weakest tier then.
- **Community fine-tunes** exist (Llama-3.2 Amharic models by `rasyosef`, `EthioNLP`'s Amharic
  Llama, Qwen3.5 Amharic, Apache-2.0 for some) [V S13]; useful for perplexity checks, not as
  writers.

**Recommendation (after the round-4 measurement, which ties or beats open MT; Google Translate
was not measured, so "close to the best MT system" is unconfirmed):** the **tier-3 process without the label** (frontier
writer, native-written few-shots, second-model cross-check, review queue for shared items), as
`so`, `tw` and `kea`. If the measured chrF++ is close to the best MT system, tier 2.

**Known failure modes to audit** [I]:
- **Gender of address** wrong or mixed for one person;
- **homophone spelling** inconsistent within a text (harmless for grading, ugly in content): a
  spelling pass to Okiri's reference spelling;
- **calques and invented words**: lexicon attestation against filtered FineWeb-2 and HornMorpho;
- **Tigrinya or Ge'ez forms** leaking in;
- **register drift** between written and spoken forms;
- **political or ethnic framing** in news rewrites.

**Kiri's Amharic persona** *(judgement)*: እርስዎ with a new learner until invited otherwise; the
gender of address from the learner's choice; mixes English only as an Addis speaker would; uses
greeting formulas of every faith naturally; never asks ethnicity or religion.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Ethnicity and conflict:** the Tigray war, the Amhara (Fano) and Oromia conflicts, ethnic
  federalism and displacement: never auto-published; no ethnic jokes; outlet balance on
  political stories. "Fano" appears in news titles sampled today [V S25].
- **Language politics:** Amharic was the sole official language until 2020; Afaan Oromo,
  Tigrinya, Somali and Afar are now federal working languages too [V, secondary S27]. Okiri
  never ranks Amharic above them and never calls it "Ethiopian".
- **Eritrea:** Amharic is not Eritrea's language; never conflate with Tigrinya or present Eritrea
  as part of Ethiopia.
- **Religion:** Orthodox, Muslim and Protestant life shown evenly; fasting seasons respected in
  food scenes; no religious jokes.
- **The Nile dam (GERD)** and relations with Egypt and Sudan: never auto-published.
- **History:** the monarchy, the Derg and Rastafari framings handled neutrally.
- **People:** no AI likeness of real people (artists, politicians, creators).

**Community partners and sources** (HTTP 200 today unless marked [V S26]):
- **Addis Ababa University** (https://www.aau.edu.et), its linguistics department as a source
  of a paid linguist [I];
- **Ethiopian Artificial Intelligence Institute** (https://aii.et);
- **EthioNLP** (https://ethionlp.github.io; Amharic instruction data on Hugging Face [V S12]);
- **Lesan AI** (https://lesan.ai): Amharic and Tigrinya MT, the Horn-ASR test set [V S12, S24];
- **Addis AI** (https://www.addisassistant.com): Amharic STT, TTS and benchmark [V, secondary
  S24, S31];
- **Digital Umuganda** (https://digitalumuganda.com): WAXAL's Amharic provider [V S10];
- **Masakhane** (https://www.masakhane.io), **Lacuna Fund** (https://lacunafund.org);
- **Dataset.ET / Lab-et** (gemination lexicon, Amharic corpora on Hugging Face) [V S12, S30];
- **Bahir Dar University** (BDU speech data [V S12]);
- **Ethiopian Community Development Council** (https://www.ecdcus.org), a US diaspora
  organisation, for heritage-learner outreach [I on its fit].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Romanisation and gemination aid wrong** | Learners learn wrong pronunciations from the first week | Lexicon-driven aid, "length not checked" flag, 99% gate signed by a paid linguist (§7.3) |
| **Caption ASR on real clips weak or unmeasured** | Wrong captions, polluted frequency list | Bake-off on Horn-ASR and real clips; own fine-tune on open data (§7.1) |
| **No pronunciation vendor** | Feedback on ejectives and gemination missing | Own scorer on Omnilingual; native-rated test set rated by the paid linguist |
| **TTS gemination errors** | Model audio mispronounces | Minimal-pair test per voice; pronunciation dictionary from the gemination lexicon |
| **Generated Amharic quality** | Content errors | chrF++ 38.9, level with NLLB-600M [M round 4]; naturalness unmeasured; tier-3 process; attestation checks; linguist-written few-shots |
| **Political and ethnic sensitivity** | Trust and safety risk | Never-auto list, outlet balance, comment moderation rules |
| **Share-alike data** (WAXAL, Horn-ASR CC BY-SA) | Copyleft on derived models | Owner decision (as `african-languages.md` §5.2); train on CC BY sets first |
| **Community model licences** (CC BY or Apache checkpoints trained partly on CC BY-SA data, or on NC bases) | Licence chain unclear | Use for benchmarking only until provenance is checked |
| **GPL analyser** | Distribution risk | Server only (§E.1) |
| **No tracing data** | Authoring | 7–10 days plus review |
| **Example forms unverified** | Errors in core content | Linguist pass (§7.3) |

### 7.1 Gap-closing resources

What is available online to close each gap, read today. "Commercial OK?" is the licence's
answer for shipping a product or a model trained on it; share-alike and unclear provenance are
flagged.

**Speech data (ASR and TTS training and tests)**

| Item | URL | What it is | Licence (commercial OK?) | Size / quality | Gap it closes |
|---|---|---|---|---|---|
| WAXAL `amh_asr` | https://huggingface.co/datasets/google/WaxalNLP | Natural speech with transcripts (Digital Umuganda) | CC BY-SA 4.0 (yes, **share-alike**) [V S10] | ~10.6 GB labelled + ~22.4 GB unlabelled parquet [M]; speaker-disjoint splits [V] | ASR fine-tune; spoken frequency seed |
| Leyu dialect corpora | https://huggingface.co/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect (and Gojjam, Gondar, Wello, Shewa) | Mobile-recorded read speech, manually verified | CC BY 4.0 (yes; provenance to check) [V S12] | Addis Ababa 123.71 h, 68 speakers; Gojjam 95.77 h; 8 kHz [V] | ASR robustness to phone audio and dialects |
| BDU speech | https://huggingface.co/datasets/chappM/amharic-bdu-asr | Processed version of Yohannes A. Ejigu's set (arXiv 2503.18485) | CC BY 4.0 (yes) [V S12] | 36,040 utterances [V] | ASR fine-tune |
| ALFFA Amharic read speech | https://www.openslr.org/25/ | Read speech, Kaldi recipe | MIT (yes) [V S12] | 1.0 GB archive [V] | ASR fine-tune |
| Horn-ASR (Lesan) | https://huggingface.co/datasets/LesanAI/Horn-ASR | **Spontaneous** speech test set, Amharic, Oromo, Somali, Tigrinya | CC BY-SA 4.0 (evaluation use) [V S12] | Amharic 1,000 utterances, 4.38 h, 524 speakers, regions labelled [V] | **Real-speech bake-off** |
| FLEURS `am_et` | https://huggingface.co/datasets/google/fleurs | Read Wikipedia-style sentences | CC BY 4.0 (yes) [V-doc] | 3,902 rows [M] | Test set; benchmark comparability |
| Common Voice `am` | https://commonvoice.mozilla.org | Crowd read speech | CC0 (yes) [V S9] | 3.1 h recorded, 2 h validated, 60 speakers; open for contribution [V] | Tiny; Okiri could sponsor a drive |
| GSMA TeleASR-Amharic | https://huggingface.co/datasets/GSMA/TeleASR-Amharic | Telecom speech (Ethio Telecom) | Gated; terms not read [V S12] | Unknown | Phone-audio test, if terms allow |
| OVGU Amharic Speech Corpus | https://dke.ovgu.de/en/Research/Data+Sets/Amharic+Speech+Corpus.html | Read speech | **Research only (no)** [V, secondary] | 110 h [V, secondary] | Evaluation only |
| Amharic TTS benchmark (Addis AI) | https://huggingface.co/datasets/addisai/amharic-tts-benchmark | 7 TTS systems on 100 prompts, scorer and audio | Mixed (per item) [V S31] | Vendor-run, one date, ASR-judged [V] | TTS shortlist and scoring method |
| Gemination lexicons | https://huggingface.co/datasets/wendirad/amharic-gemination ; https://huggingface.co/datasets/Chapimenge/amharic-gemination-lexicon | Words with geminates marked | CC BY 4.0 (yes, attribution) [V S30] | 25,812 and 86,022 words; 95.7% vs Armbruster [V] | **Reading aid, TTS input, scorer** |
| No Amharic single-speaker TTS corpus with a commercial licence | — | WAXAL TTS has no Amharic [V S10]; BibleTTS has none [V-doc] | — | — | Own voice would need paid recording |

**Speech models**

| Item | URL | What it is | Licence | Quality evidence | Gap |
|---|---|---|---|---|---|
| Omnilingual ASR | https://github.com/facebookresearch/omnilingual-asr | Meta's open ASR | Apache-2.0 (yes) [V-doc] | `amh_Ethi`: 188.0 training h, CER 5.7 [V S8] | Alignment, scorer, fine-tune base |
| hohe-asr-amharic | https://huggingface.co/snapwre/hohe-asr-amharic | 600M CTC model fine-tuned from `badrex/Ethio-ASR-multilingual-600M` on 880 h incl. five dialects | CC BY 4.0 (check data chain) [V S13] | WER 16.1% (CER 5.4%) with a 5-gram on its own speaker-disjoint test set; self-reported [V] | Caption and live candidate |
| Ethio-ASR (Amharic) | https://huggingface.co/badrex/Ethio-ASR-amharic | w2v-BERT 2.0 fine-tuned on WAXAL Amharic | CC BY 4.0, trained on CC BY-SA data (**check**) [V S13] | WER 22.37 [V] | Candidate |
| SaarAI Amharic-ASR-v3 | https://huggingface.co/SaarAI/Amharic-ASR-v3 | CTC with LM | CC BY 4.0 [V S13] | 24.42% average WER [V] | Candidate |
| BuzzASR/amharic | https://huggingface.co/BuzzASR/amharic | Whisper large-v3 fine-tune on FLEURS + Common Voice | MIT [V S13] | Reports CER 0.02 on CV 25: implausible, likely overlap; **do not trust** [V figure, I judgement] | — |
| wav2vec2-xlsr-53-amharic | https://huggingface.co/agkphysics/wav2vec2-large-xlsr-53-amharic | XLSR fine-tune on ALFFA | MIT [V S13] | WER 26% on ALFFA validation [V] | Baseline |
| OmniVoice Amharic | https://huggingface.co/Lab-et/omnivoice-amharic | TTS with zero-shot voice cloning, ~331 h | Apache-2.0, trained partly on CC BY-SA WAXAL (**check**) [V S13] | Self-described quality; no measurement | Own voice option **only with a designed or consented voice, never cloning a real person** |
| MMS-1b-all, MMS-TTS `amh` | https://huggingface.co/facebook/mms-tts-amh | Meta MMS | **CC BY-NC 4.0 (no)** [V S13] | MMS TTS CER 7.86% in the Addis benchmark [V S31] | Benchmark only |

**Commercial and regional vendors**

| Vendor | Amharic offer | Pricing (public?) | Evidence |
|---|---|---|---|
| Google Cloud STT | `am-ET` on `chirp`, `chirp_2` (asia-southeast1, europe-west4) and `chirp_3` (eu) | Page not read; about $0.016/min [V-doc, I] | [V S5] |
| Google Gemini TTS | Amharic on 3.8 Flash TTS and Flash-Lite TTS | Per token [I] | [V S6]; 3.1 Flash TTS CER 2.89% in the Addis benchmark [V S31] |
| Google Cloud TTS | No Amharic voice found in the voice list or Chirp 3 HD pages | — | [V S5] |
| Azure Speech | STT `am-ET` (real-time, fast, batch, LLM Speech; custom speech with plain text); TTS Mekdes (F) and Ameha (M), Standard tier; **no pronunciation assessment** | STT $1.00/audio hour [V-doc] | [V S4] |
| AWS Transcribe | `am-ET` batch and streaming | Not read | [V S7] |
| Deepgram | Nova-3 monolingual `am`; not in `multi` | Not read | [V S3] |
| ElevenLabs | Scribe v3/v2 Amharic ("Moderate", 25–50% WER); TTS in the Eleven v4 family only | Scribe $0.20/audio hour [V-doc] | [V S1, S2] |
| AssemblyAI, Gladia | Amharic STT product pages | Not read | [V S24] |
| Intron (Sahara) | Lists Amharic among its conversational and code-switching models | Not read | [V S24] |
| Addis AI | STT (`addis-whisper`), TTS (Addis Voice 2; 28 Amharic and Afaan Oromo voices announced), translation, a LiveKit plugin | **Not public** | [V, secondary S24]; benchmark [V S31] |
| Lesan AI | Amharic and Tigrinya translation; translation API per a mirrored services page | Not public | [V S24] |
| Spitch, Lelapa AI, GhanaNLP (Khaya) | **No Amharic** on their pages | — | [V S24, absence on pages read] |

**Text, tools, fonts, keyboards**

| Item | URL | What | Licence | Size / quality | Gap |
|---|---|---|---|---|---|
| FineWeb-2 `amh_Ethi` | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | Web text | ODC-By 1.0 [V-doc] | 239.9M words; spam present [V S14, M] | Lexicon, variants, attestation |
| EthioFX massive corpus | https://huggingface.co/datasets/EthioFX/massive-amharic-corpus | News, encyclopedia, MADLAD, HPLT web, instructions | ODC-By [V S12] | 10M–100M rows [V] | Extra text after provenance review |
| OPUS (am–en) | https://opus.nlpl.eu | Parallel corpora | Per corpus | NLLB 16.1M pairs; CCAligned 346,518; Tanzil 93,526; GoURMET 57,836; GNOME 57,110; OpenSubtitles 3,011 [V S15] | MT evaluation and glossing checks; **no subtitle seed** |
| Amharic Wikipedia | https://am.wikipedia.org | Encyclopaedia | CC BY-SA | 15,754 articles [V S16] | Background text |
| HornMorpho | https://github.com/hltdi/HornMorpho | Morphological analyser and generator | GPL-3.0 (server only) [V S17] | v5.3.6, April 2026 [V] | **Segmenter, lemmas, gemination** |
| Gemination lexicons | see above | — | CC BY 4.0 | — | Reading aid |
| SERA, BGN/PCGN | arXiv 1509.04811; geonames.nga.mil romanisation PDF | Transliteration schemes | Public specifications [I] | — | Input and place names |
| Noto Sans Ethiopic, Abyssinica SIL | https://fonts.google.com/noto/specimen/Noto+Sans+Ethiopic ; https://fontsource.org/fonts/abyssinica-sil/about | Fonts | OFL 1.1 (yes) [V, secondary S18] | Noto: 566 glyphs per Fontsource [V, secondary] | Fonts, tracing outlines |
| iOS Amharic keyboard | Apple iOS feature availability page | QuickType keyboard | System | Listed [V S19] | Input |
| Keyman `gff_amharic`, EthioType | https://keyman.com/keyboards/gff_amharic ; App Store | Third-party keyboards | Not read [I] | — | Input fallback |
| Handwriting image sets (AHCR-238, Fidel OCR, Mendeley) | — | Character and sentence images | Mixed; Fidel MIT [V, secondary S21] | No stroke order | **Not** tracing data |

**LLM support signals**

| Item | URL | Finding |
|---|---|---|
| IrokoBench | https://arxiv.org/abs/2406.03368 | GPT-4o Amharic in-language: AfriXNLI 71.8, AfriMMLU 59.8, AfriMGSM 57.6 (English 89.2, 87.4, 84.0) [V S22, recheck] |
| AfroBench | https://mcgill-nlp.github.io/AfroBench | Closed models lead; per-language data in figures only [V S22] |
| Belebele (`amh_Ethi`), FLORES-200 | — | Round-4 measurement [M]: FLORES-200 chrF++ 38.9 against 37.8 (NLLB-600M) on 40 devtest sentences; Belebele not run |
| Community LLMs | Hugging Face | Llama-3.2 Amharic (rasyosef), EthioNLP Amharic Llama, Qwen3.5-4B Amharic (Apache-2.0) [V S13] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Caption ASR on real clips** | Bake-off of Chirp 3, Azure, AWS, Deepgram `am`, Scribe, Omnilingual and hohe-asr on Horn-ASR + 40 clips; then fine-tune Omnilingual (Apache-2.0) on CC BY sets (Leyu, BDU, ALFFA, FLEURS, CV) and, if approved, WAXAL | Bake-off 3–4 days; fine-tune 6–10 days + GPU (a few hundred dollars [I]) | Real-clip WER unknown until measured; share-alike if WAXAL is used |
| **Live / learner ASR** | Deepgram Nova-3 `am` as `liveTarget`; else Azure or AWS streaming; else `chunked` own model | 1–2 days to test | Learner speech unmeasured |
| **Pronunciation scoring** | Own forced-alignment scorer on Omnilingual with gemination and ejective checks; native-rated 200-attempt test set | 6–8 days + linguist rating (§7.3) | No vendor benchmark; scorer quality unknown |
| **TTS** | Shortlist Azure Ameha/Mekdes, Gemini Flash TTS, Eleven v4, Addis Voice 2; minimal-pair gemination test; pronunciation dictionary from the lexicon | 2–3 days | Gemination errors; Addis AI terms unknown |
| **Agents** | Create a test agent for `am`; own turn-based loop as fallback (shared with jam, pcm, kea, tw) | 0.5 day | Agents may reject `am` |
| **Generated text** | Tier-3 process; native-written few-shots (from BBC/DW/VOA Amharic text, adapted by the linguist); attestation and round-trip checks; Lesan and Google MT cross-checks | 4–6 days + linguist few-shots | Writer ties NLLB-600M (chrF++ 38.9 vs 37.8) [M round 4]; naturalness only checkable by the linguist |
| **Frequency list** | Spoken seed (WAXAL, Leyu, BDU transcripts), pool captions, radio; filtered web for checks | 5–7 days | Spoken data skews read speech |
| **Segmenter and lemmas** | HornMorpho in `lang-nlp`, clitic fallback | 3–4 days | GPL (server only); coverage of slang and loans |
| **Romanisation and gemination aid** | Deterministic scheme + gemination lexicons + HornMorpho | 5–7 days | **Cannot be signed without a human expert** |
| **Glossing dictionary** | LLM glosses checked against lemmas and NLLB-mined pairs; no commercial open dictionary found | 2–3 days | Gloss errors at C-levels |
| **Tracing data** | Author medians over Noto Sans Ethiopic | 7–10 days + review | OFL-outline legal question; stroke order not standardised |
| **Spelling policy** | One reference dictionary + silent homophone folding | 1 day + linguist | Style inconsistency in content |
| **Content supply** | Allowlists from §3; official uploads only | 2–3 days | Political polarisation; few captions |
| **Example forms in the map** | Attestation in the FineWeb-2 sample (done for many) + linguist pass | Linguist time | Glosses and zero-count forms |

### 7.3 What cannot be closed without a human expert, and the cheapest compliant option

The owner has ruled out a native or volunteer **reviewer panel**. Four things cannot be signed
off from text sources and models alone, because the script does not record the information and
no open resource has been validated for it:
1. the **gemination and sixth-order vowel accuracy** of the reading aid (the best lexicon matched
   15 of 22 words for one native listener [V S30]);
2. **Okiri's spelling policy** and the zero-count example forms in the map;
3. **stroke direction** for the traced fidel set;
4. **native-written few-shots** and a native-rated pronunciation test set.

**Cheapest compliant option (owner decision):** a **one-off paid engagement of one professional
Amharic linguist or certified teacher** (for example through Addis Ababa University's linguistics
department or a translation agency), contracted for a fixed scope: the 500-word aid sample, the
map's example forms, the spelling table, the stroke-direction sheet, 20–30 few-shot passages and
200 rated pronunciation attempts. About **8–12 working days** of their time [I]. This is a
contractor deliverable, not a standing panel; after launch, learner reports and automated checks
take over, as `launch-languages.md` §4.3 describes.

### 7.4 Verdict

**Full launch is feasible with work, not feasible now.**
- **Feasible now:** nothing is missing outright. Every speech leg has at least one commercial
  route, open data is large, content supply is large, and the text tools exist.
- **Feasible with work X:** about **90–125 working days** (§8): the ASR bake-off and an own
  fine-tune, the pronunciation scorer, the HornMorpho service, the lexicon-driven reading aid,
  authored tracing data, the frequency list, the tier-3 content process and the allowlists. The
  round-4 numbers do not block this: read-speech ASR reaches 23–28% WER (Omnilingual with a
  clitic re-join, or MMS for benchmarking), the writer ties open MT (chrF++ 38.9), and three voice
  vendors are confirmed (Azure, ElevenLabs v4, Gemini), with Spitch and Addis AI unconfirmed
  [M round 4].
- **Not feasible without Y:** **one paid linguist engagement** (§7.3). Without it, the reading
  aid, which every beginner depends on, ships unverified; that is the one gap automated checks
  cannot cover. The round-4 writing score is a tie with open MT, not proof of natural Amharic: if
  the linguist's review of generated sentences finds it weak, add human-written shared content
  (as `ln`), which raises the content cost.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** (§0, §7.3): paid linguist, share-alike data, launch | — | — |
| 2 | **Add `am` as a target** (device `TargetLanguageConfig`, server `CONFIG.languages`), script profile | 1 day | — |
| 3 | **Normaliser** (homophone folds, punctuation, numerals) and grading fixtures | 2 days | 2 |
| 4 | **HornMorpho in `lang-nlp`** with the clitic fallback | 3–4 days | 2 |
| 5 | **Reading aid:** romanisation tables, gemination lexicons, `degem=False` path, "length not checked" flag | 5–7 days | 4 |
| 6 | **Script track:** cards, builder, reveal, homophone and clock cards, gate | 6–8 days (shared layer reused) | 2, 5 |
| 7 | **Tracing data** (own medians) | 7–10 days | 6 |
| 8 | **Linguist engagement:** aid sample, spelling table, example forms, stroke sheet, few-shots, rated attempts | 8–12 days of their time, in parallel | 5, 7 |
| 9 | **ASR bake-off** (Horn-ASR, FLEURS, clips, learner lines) | 3–4 days | 3 |
| 10 | **Own ASR fine-tune** if no vendor passes on real clips | 6–10 days | 9 |
| 11 | **Agents test**; live route (`liveTarget` or `chunked`) in `config.ts` | 1–2 days | 9 |
| 12 | **TTS shortlist** with the gemination minimal-pair test; pronunciation dictionary | 2–3 days | 5 |
| 13 | **Caption pipeline** (YT, winner, LLM correction, span tagging) | 2–3 days | 4, 9 |
| 14 | **Frequency list** (spoken seed, pool, radio; spam filter) | 5–7 days | 4, 13 |
| 15 | **Allowlists** and the never-auto rules (§6) | 2–3 days | 1 |
| 16 | **LLM setup:** tier-3 process, few-shots, gender and spelling audits | 4–6 days | 8, 14 |
| 17 | **Pronunciation scorer** on Omnilingual with gemination and ejective checks | 6–8 days | 8, 9 |
| 18 | **Concept bundle and content:** 209 rows; A1–B1 first (145 concepts), then B2–C2 | 20–28 days authoring | 8, 16 |
| 19 | **Kiri and voices** (designed or stock voices only) | 2 days | 11, 12 |
| 20 | **Marketing:** accounts, first items through `social-checks`, store listing | 3–5 days | 15, 19 |
| 21 | **Launch audit** | 2 days | all |

**Rough total:** about **90–125 working days** across parallel tracks [I], more than Hindi (70–95)
because the reading aid, the ASR fine-tune and the scorer are Okiri's own work. HornMorpho and
the scorer are shared with Tigrinya and Oromo if they launch.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs models (Amharic `am` in the Eleven v4 family lists; not found in the v3 or Multilingual v2 lists): https://elevenlabs.io/docs/overview/models |
| S2 | ElevenLabs speech-to-text (Scribe v3/v2 languages; Amharic `amh` in "Moderate (>25% to ≤50% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | Deepgram models and languages (Nova-3 monolingual "Amharic: am"; `multi` list without Amharic): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support (`am-ET` real-time, fast, batch, LLM Speech, custom speech plain text; TTS am-ET-MekdesNeural, am-ET-AmehaNeural, Standard; pronunciation assessment locales without `am-ET`): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Google Speech-to-Text V2 supported languages (`am-ET` on chirp, chirp_2, chirp_3): https://cloud.google.com/speech-to-text/v2/docs/speech-to-text-supported-languages ; Cloud TTS voice list and Chirp 3 HD pages (no Amharic found): https://cloud.google.com/text-to-speech/docs/list-voices-and-types , https://cloud.google.com/text-to-speech/docs/chirp3-hd |
| S6 | Gemini API speech generation (Amharic for 3.8 Flash TTS and Flash-Lite TTS): https://ai.google.dev/gemini-api/docs/speech-generation |
| S7 | AWS Transcribe supported languages (`am-ET` batch, streaming): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Omnilingual ASR per-language results (`amh_Ethi` 188.0 h, CER 5.7): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S9 | Common Voice language stats (`am`: 3.1 h recorded, 2 h validated, 60 speakers, contributable): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S10 | WAXAL dataset card and file listing (Amharic ASR by Digital Umuganda, CC BY-SA 4.0; no Amharic TTS; parquet sizes): https://huggingface.co/datasets/google/WaxalNLP |
| S11 | FLEURS `am_et` TSVs (row counts measured): https://huggingface.co/datasets/google/fleurs/tree/main/data/am_et |
| S12 | Hugging Face dataset API and cards: `chappM/amharic-bdu-asr`, `leyu-amharic/*` dialect sets, `GSMA/TeleASR-Amharic` (gated), `LesanAI/Horn-ASR`, `EthioFX/massive-amharic-corpus`, `Lab-et/amharic-corpus`, `EthioNLP/Amharic_Instruction_dataset`; OpenSLR 25 (ALFFA, MIT): https://www.openslr.org/25/ ; OVGU corpus page (research only, via search): https://dke.ovgu.de/en/Research/Data+Sets/Amharic+Speech+Corpus.html |
| S13 | Hugging Face model API and cards: `snapwre/hohe-asr-amharic`, `badrex/Ethio-ASR-amharic`, `SaarAI/Amharic-ASR-v3`, `BuzzASR/amharic`, `agkphysics/wav2vec2-large-xlsr-53-amharic`, `Lab-et/omnivoice-amharic`, `facebook/mms-tts-amh`, `facebook/mms-1b-all`, `rasyosef/Llama-3.2-1B-Amharic`, `EthioNLP/Amharic-llama-base-model` |
| S14 | FineWeb-2 language distribution (amh_Ethi 239,936,286 words, 428,373 docs, Bible ratio 0.010): https://raw.githubusercontent.com/huggingface/fineweb-2/main/fineweb2-language-distribution.csv ; test split counted [M] |
| S15 | OPUS API, am–en corpora: https://opus.nlpl.eu/opusapi/?source=am&target=en&preprocessing=moses&version=latest |
| S16 | Amharic Wikipedia statistics (15,754 articles): https://am.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics |
| S17 | HornMorpho repository page (GPL-3.0, v5.3.6, 8 April 2026; Amharic, Tigrinya, Oromo, Tigre; seg, lemma, gemination): https://github.com/hltdi/HornMorpho |
| S18 | Fonts (via search results): Noto Sans Ethiopic on Google Fonts and Fontsource (OFL 1.1); Abyssinica SIL (OFL) on Fontsource and Fedora: https://fonts.google.com/noto/specimen/Noto+Sans+Ethiopic/about , https://fontsource.org/fonts/abyssinica-sil/about |
| S19 | Apple iOS feature availability, QuickType keyboard languages (Amharic listed): https://www.apple.com/ios/feature-availability/ ; App Store listings (EthioType and others, via search) |
| S20 | Keyman Amharic keyboard page (HTTP 200; licence not read): https://keyman.com/keyboards/gff_amharic |
| S21 | Handwriting data search (AHCR-238, Fidel OCR dataset, Mendeley handwritten characters; no stroke-order data), via search |
| S22 | IrokoBench: https://arxiv.org/html/2406.03368v2 (read through a summariser); AfroBench: https://mcgill-nlp.github.io/AfroBench |
| S23 | Romanisation: BGN/PCGN Amharic romanisation (https://geonames.nga.mil/geonames/GNSSearch/GNSDocs/romanization/ROMANIZATION_OF_AMHARIC.pdf); SERA as described in amLite (https://arxiv.org/abs/1509.04811), via search |
| S24 | Vendors: Intron (https://www.intron.io, Amharic listed); AssemblyAI (https://www.assemblyai.com/languages/amharic); Gladia (https://www.gladia.io/product/languages/amharic); Spitch (https://docs.spitch.app), Lelapa (https://docs.lelapa.ai), GhanaNLP (https://ghananlp.org): no Amharic on the pages read; Lesan (https://lesan.ai, translator with Amharic and Tigrinya); Addis AI (https://www.addisassistant.com; STT, TTS voices and LiveKit plugin per search results) |
| S25 | YouTube search pages (8 queries, 140 results, `ios/tools/language-readiness/yt_search.py`) and channel search pages (subscriber counts), read by script |
| S26 | Sites fetched for HTTP status (all 200): bbc.com/amharic, amharic.voanews.com, dw.com/am, ebc.et, fanamc.com, ethiopianreporter.com, addisadmassnews.com, ethiopiainsider.com, waltainfo.com/am, press.et, shegerfm.com, lesan.ai, addisassistant.com, aii.et, aau.edu.et, ethionlp.github.io, masakhane.io, lacunafund.org, digitalumuganda.com, keyman.com, ecdcus.org |
| S27 | Wikipedia, Amharic (script, homophones, gemination, vowels, ejectives, dialects, grammar, official status, speakers): https://en.wikipedia.org/wiki/Amharic |
| S28 | USAFacts, Amharic (grouped ACS figure): https://usafacts.org/explainers/how-many-people-speak-a-language-other-than-english-at-home/language/amharic |
| S29 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): no `am` recogniser; `am` not in `agentLanguages` |
| S30 | Gemination lexicons: https://huggingface.co/datasets/wendirad/amharic-gemination , https://huggingface.co/datasets/Chapimenge/amharic-gemination-lexicon |
| S31 | Addis AI Amharic TTS benchmark (run 12 August 2026; Chirp 3 as judge; homophone-folded scoring): https://huggingface.co/datasets/addisai/amharic-tts-benchmark |
| — | Repository: `docs/african-languages.md`, `docs/omnilingual-vs-mms.md`, `docs/language-expansion.md` (row 40, tier table), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/non-latin-foundation.md`, `docs/languages/README.md`, `docs/languages/so.md` and `hi.md` (format), `docs/redesign-pass3-notes.md` (round 4), `docs/curriculum/am.md` |

**Method.** Web pages, API listings and one FineWeb-2 text file (8.6 MB) were downloaded into a
private scratch folder, treated as untrusted data and parsed with `python3 -I`. No audio or
model weights were downloaded, no ASR or TTS was run and no credits were spent. Nothing in the
repository changed except this file and `docs/curriculum/am.md`.
