# Oromo (`om`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/om.md` (205 concepts, A1–C2, passes `validate.py`).

**Why this brief exists.** Oromo (Afaan Oromoo) is one of five languages "under measured review
(not yet on the list)" (`redesign-pass3-notes.md`, 8 December 2026, with Amharic, Yoruba,
Tigrinya and Hausa). The owner asked how well Okiri could serve it **at full launch level** (no
beta label, content as immersive as French or Spanish) and what is available online to close each
gap. Owner constraints applied throughout:
- **no native or volunteer reviewer panel**: where a gap cannot be closed without a human expert,
  this brief says so and proposes the cheapest compliant option as an owner decision;
- **no AI likeness of real people** (voices, faces);
- **licences must allow commercial use**, or are flagged.

A separate agent measured ASR, writing (LLM/MT) and TTS availability for the five languages this
round (`ios/tools/language-readiness/round4/RESULTS.md`, 8 December 2026). Its numbers are filled in below
and tagged **[M round 4]**. Limits: read or elicited speech only (FLEURS, WAXAL, Common Voice;
no real feed clips), open models only (no vendor API was measured), writing scored with chrF++
on 40 FLORES-200 devtest sentences against open MT (Google Translate not measured), no TTS audio
generated, and no native speaker involved. No model or audio was
downloaded for this brief.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V, secondary]** read today through a secondary summary, a search result or another
  party's claim, not the primary.
- **[M]** measured here (counts over files and listings read today; §9 method).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Oromo has the third-largest speaker base of any language Okiri has studied in Africa, and the
thinnest big-vendor speech stack; a regional vendor and new open data now close most of that.**
`african-languages.md` rated it "Low" (rubric 40 of 100): MMS WER 64.7%, no commercial TTS, thin
content [V-doc]. Since then:

- **Demand is large and unserved:** about 45.5M first-language speakers [V, secondary S21];
  a federal working language of Ethiopia since 2020 [V, secondary S21]; about 20,000 US home
  speakers [V-doc: `language-opportunity-research.md`]; no Duolingo course [V-doc].
- **Big vendors barely cover it:**
  - **ASR:** Google `chirp_2` lists `om-ET` (us-central1, europe-west4, asia-southeast1) [V S5];
    Azure lists `om-ET` for **LLM Speech only** (not real-time, fast or batch) [V S4]. AWS,
    Deepgram and ElevenLabs Scribe do not list Oromo [V S1–S3, S7]. **YouTube has no automatic
    captions for Oromo** [V S6].
  - **TTS:** no Oromo in ElevenLabs (models or voice library), Azure, Google Cloud TTS or Gemini
    TTS [V S1, S4, S8, S11].
  - **Translation:** Google Translate supports `om` [V S9]; Microsoft Translator's list read today
    has no Oromo [V S10].
- **A regional vendor covers every leg:** Addis AI (Ethiopia) sells Afaan Oromo speech-to-text
  (Addis Scribe, **$0.022 per 1,000 output characters**), text-to-speech (Addis Voices 2,
  **$0.032 per generated minute**, 56 voices across 7 languages), an Amharic and Afaan Oromo
  LLM (Addis-Aleph-1, **$0.0019 / $0.0051 per 1k input / output tokens**) and a realtime audio
  API [V S12]. It has also **published an open Oromo streaming ASR model** under OpenMDW-1.1, a
  permissive licence that allows commercial use [V S13], reporting **WER 21.1%, CER 6.8%** live
  on 150 held-out WAXAL clips against Chirp 2 at 34.8% / 9.9% batch and Gemini Flash at 29.8% /
  9.7% (vendor-run, reproducible benchmark folder) [V S13].
- **Open speech data is now large:** WAXAL `orm_asr` (Digital Umuganda, CC BY-SA 4.0): 38,185
  train, 3,078 validation and 3,782 test utterances plus 76,738 unlabelled, about 35 GB of parquet
  [M S14]; Common Voice `om` 26 validated hours [V S15]; Lesan's Horn-ASR spontaneous test set,
  1,000 Oromo utterances, 4.3 h, 572 speakers, labelled West Central, Eastern and Southern
  [V S16]. Omnilingual ASR trained on 98.5 h of `orm_Latn` (CER 7.8) [V S17].
- **Open models:** CC BY 4.0 fine-tunes report WER 24–25% on the WAXAL test set [V S18].
- **Content is large, music especially:** OBN 1.11M subscribers, OMN 1M, ETV Afaan Oromoo 520K,
  BBC News Afaan Oromoo 231K; Oromo music videos with 2–13M views; but **1 of 90 sampled videos
  had a CC badge** [M S19].
- **Text:** FineWeb-2 `gaz_Latn` 19.2M words [V S20], dominated by political sites [M]; no
  OpenSubtitles pairs at all [V S22].

**What is hard, in order:**
1. **Captions.** No YouTube auto-captions; every feed clip needs Okiri's own transcript. Best
   published real-speech WERs are 21–25% (§7.1), so captions need an LLM correction pass.
2. **Voices.** The only commercial Oromo TTS found is Addis AI (terms and voice provenance
   unread); the open alternatives are share-alike or Bible-trained (§7.1).
3. **Pronunciation scoring has no vendor**; ejectives, length and gemination need Okiri's own
   scorer.
4. **Generated-text quality** is measured only roughly: Okiri's writer model
   scored chrF++ **40.5** (95% CI 37.1–44.4) on 40 FLORES `gaz_Latn` devtest sentences, against
   NLLB-600M 29.1 (paired +11.4, +7.9 to +14.8) and above the published NLLB-54.5B score (37.5)
   [M round 4]. Naturalness and register are unmeasured.
   GPT-4o's Oromo scores on IrokoBench sit with Amharic's, well below English (§5) [V S23].
5. **Politics:** the Oromo protest movement, the armed conflict in parts of Oromia, Hachalu
   Hundessa's killing in 2020, the Finfinnee/Addis Ababa naming and OMN against state media make
   news, music and comments sensitive (§6).
6. **Spelling varies** (apostrophe glyphs, h for the glottal stop, single for double letters) [M];
   a normaliser is on the critical path of grading, counting and ASR scoring.

**Verdict in one line** (§7.4): **full launch is feasible with work**: about 75–110 working days,
**one owner decision on Addis AI** (or an own voice), and **one paid professional linguist
engagement** (owner decision) to sign off what no source can: the map's forms, the spelling policy,
the few-shots and a rated pronunciation test set.

---

## 1. Dialect and orthography

- **Variety taught: West Central Oromo** (`gaz`; Wallagga, Shewa, Finfinnee and around)
  *(judgement)*. Ethnologue splits Oromo into West Central `gaz`, Eastern `hae`, Southern `gax`,
  Orma `orc` and Waata `ssn` [V, secondary S21]. Reasons:
  - Okiri's measurement sets are West Central: FLORES-200 and Belebele `gaz_Latn`, FLEURS
    `om_et` [V S20, S23];
  - it is the bulk of written Oromo: FineWeb-2 `gaz_Latn` 19,241,747 words against 57,705 for
    Eastern `hae_Latn` [V S20];
  - it is what OBN, BBC, VOA, Fana and ETV Afaan Oromoo broadcast to everyone [I], and what the
    largest open speech sets record (WAXAL transcripts read today are West Central in vocabulary
    [I]);
  - it is widely understood across Oromia [I].
  - **Accepted and labelled:** Eastern (Harar) and Southern (Borana, Guji, Arsi) speech and forms;
    Kenyan Borana (about 627,000 Borana and Orma speakers in Kenya, with its own older spelling
    habits [V, secondary S21]). Recognised from B1, analysed at C2, never graded as errors.
- **Orthography: Qubee**, the Latin alphabet formally adopted in 1991 [V, secondary S21]:
  - digraphs ch, dh, ny, ph, sh; **c, q, x, ph are ejectives**; dh is implosive [V, secondary];
  - long vowels and double consonants written double, both contrastive (*hara* 'lake' /
    *haaraa* 'new'; *badaa* / *baddaa*) [V, secondary]; doubled digraphs often written single
    [V, secondary];
  - the glottal stop (*hudhaa*) is an apostrophe [V, secondary]; pitch accent is not written [I].
- **Real spelling varies; measured today** [M, on the FineWeb-2 `gaz_Latn` test split, 483
  documents, 169,044 tokens, and FLEURS `om_et`]:
  - the curly ’ (5,964) is four times as frequent as the plain ' (1,482), with ‘ ` ʼ also used;
    FLEURS raw transcripts use ’;
  - h for the glottal stop: *ta'uu* 361 / *tahuu* 130; *baay'ee*, *baayee*, *baayyee* all common;
  - *uummata* / *ummata* ('people') 258 / 227; *yookiin* / *yookaan* / *ykn* ('or');
  - BBC writes *Itoophiyaa*, VOA *Itiyoophiyaa* on their front pages today.
  - WAXAL transcripts show casual spellings and typos in sampled rows (*jachuun* for *jechuun*)
    [M S14].
  - **Okiri:** its own text uses standard Qubee with the plain apostrophe; the grader folds all
    apostrophe glyphs, accepts h or nothing for the glottal stop and the variant table, and never
    accepts ejective/plain confusions (`curriculum/om.md`, grading notes).
- **Naming:** "Oromo" in English UI, "Afaan Oromoo" as the native name. Never "Galla", a slur
  [I]. The language of Oromia and of Oromo communities in Kenya and the diaspora, not of "a
  region of Ethiopia" only.
- **Code-switching:** urban speech mixes Amharic and English, diaspora speech English [I];
  spans are kept in captions and tagged, not counted as Oromo vocabulary, accepted and never
  required.

---

## 2. Frequency list plan

**Principle: real speech first.** The list is server-side, ranks **lemmas** after spelling
normalisation and suffix stripping, and tags Amharic and English spans. **No subtitle seed exists**
(OPUS has no OpenSubtitles pairs for Oromo [V S22]), and web text is too political to rank on
(below).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** from the §3 allowlist (bake-off winner + LLM correction) | Real speech: drama, music talk, news, kids, podcasts | Grows with the pool; target ≥ 1.5–2M running words before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **WAXAL `orm_asr` transcripts** | Image-prompted spontaneous speech | 38,185 labelled train utterances [M S14] | CC BY-SA 4.0 [V S14] | First spoken list; spelling-variant table. Counting only (no share-alike output) [I] |
| 3 | **Common Voice `om`** sentences and validated clips | Read speech of submitted sentences | 18,521 sentences; 26 validated hours [V S15] | CC0 [V-doc] | Sentence-level checks |
| 4 | **Radio and TV transcribed by the speech worker** (BBC and VOA Afaan Oromoo, OBN) | Spoken news and magazine shows | Target 20–50 h [I] | Counting only; audio rights stay with broadcasters [I] | Second ranking source; balances drama with news |
| 5 | **FLEURS `om_et`** | Read Wikipedia-style sentences | 1,761 rows, 1,218 unique sentences [M S20] | CC BY 4.0 [V-doc] | Test set; comparability |
| 6 | **FineWeb-2 `gaz_Latn`** | Web text | 19.24M words, 47,883 documents, Bible ratio 0.000 [V S20] | ODC-By 1.0 [V-doc] | Lexicon, variants and attestation only. **Never the ranking source**: in the test split, *qabsoo* ('struggle'), *bilisummaa* ('freedom'), *qeerroo*, *wayyaanee* and *abo* are all in the top 150 words, and voaafaanoromoo.com, bilisummaa.com, qeerroo.org and kichuu.com are among the top domains [M] |
| 7 | **MADLAD-400 `om`**, **CC-100 `om`** | Web text | MADLAD clean shard 31.9 MB gz, noisy 924 MB gz [V S20]; CC-100 11.5 MB xz [V S20] | MADLAD CC BY 4.0 [I]; CC-100 Common Crawl terms [I] | Extra lexicon after dedup with FineWeb-2 |
| 8 | **Oromo Wikipedia** | Encyclopaedic text | 1,973 articles [V-doc: `african-languages.md`] (today's API call was rate-limited) | CC BY-SA | Not for ranking |
| 9 | **Bible audio-text (Open Bible Oromo)** | Read Bible | 30,413 verse rows [M S18] | CC BY-SA (models) [V S18] | Not for ranking (register) |

### 2.2 What to build first

1. **Spelling normaliser** (apostrophe glyphs, h for ', doubled letters folded for matching,
   *ykn* and other abbreviations, known variant pairs) with a variant table learnt from FineWeb-2
   and WAXAL. About 2 days [I].
2. **Suffix analyser and lemmatiser.** Options: **HornMorpho** (GPL-3.0, server only; Oromo verbs
   and nouns covered since its first release [V, secondary S24]; depth of Oromo coverage in the
   2025–2026 versions unverified [I]) or an Okiri rule-based stripper (subject -ni/-n, case -tti,
   -rraa, -f, -n, definite -icha/-ittii, plurals, verb person, tense, perfect -eera, dependent
   and converb endings, derivation -am-, -siis-, -adh-/-at-). Check on 500 hand-checked forms
   (§7.3). About 5–7 days [I].
3. **Span tagger** for Amharic (often written in Qubee in Oromo text, or in Ge'ez script) and
   English: lexicon check plus the LLM span detector. About 2–3 days [I].
4. **First list** from WAXAL and Common Voice transcripts plus the first 300–500 pool videos,
   compared with FineWeb-2 the way `lingala-frequency.md` §5 does.
5. **Add radio**, then re-rank.
6. **Hand lists, pinned:** *ni*, *hin*, *fi*, *akka*, *kan*, *-s*, *illee*, postpositions and their
   case fusions, kin and address terms, numbers, greetings, months.

### 2.3 Engine notes (Latin script with length, gemination and a glottal stop)

- **No script track.** Qubee is Latin; system fonts render it. No fonts, IMEs or tracing data are
  needed.
- **Input:** any Latin keyboard. iOS smart punctuation turns ' into ’, so input must fold
  apostrophes before grading [I]. No Oromo keyboard is needed [I].
- **Normalisation for grading:** NFC; fold ’ ‘ ` ʼ to '; accept h or nothing for '; accept single
  for double letters in chat-style answers; never fold ejective and plain consonants.
- **Tap-to-learn:** taps resolve to the lemma through the analyser; the card shows the suffixes
  (*keessatti* = *keessa* + *-tti*).
- **TTS input:** normalise apostrophes before synthesis; check every voice for ejectives, dh,
  length and gemination on a 50-word minimal-pair list (§4).

---

## 3. Content sources for the feed and marketing

YouTube subscriber counts and video views were read today from YouTube search results [M S19];
video counts were not read. Language mix and level are my judgement [I]. **Every channel needs
sign-off before it enters the allowlist** (§7.3 explains who can sign off under the owner's
constraint), plus a balance check across political lines (§6). In 6 video searches (news, music,
drama, comedy, kids' songs, sport; 90 results), **1 video had a CC badge** [M].

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [M] | Notes [I] |
|---|---|---|---|
| **News** | OBN Oromiyaa (https://www.youtube.com/@OBNoromiyaa) | 1.11M | Oromia regional state broadcaster; label as state media; also sport (*Dirree Shaampiyoonotaa*) |
| | OMN (https://www.youtube.com/@OromiaMedia) | 1M | Oromia Media Network, founded in the diaspora; strongly political; balance with state and international outlets |
| | Etv Afaan Oromoo (https://www.youtube.com/@etvafaanoromoo) | 520K | EBC's Oromo service; federal state media |
| | BBC News Afaan Oromoo (https://www.youtube.com/@BBCNewsAfaanOromoo) | 231K | Clear standard; B1–B2; strong `social-news` source |
| | AMN - Afaan Oromoo (https://www.youtube.com/@AMN-afaanoromoo) | 186K | Check owner and stance |
| | VOA Afaan Oromoo (https://www.youtube.com/@VOAAfaanOromoo) | 170K | US public broadcaster; daily programme streams |
| | Fana Afaan Oromoo (https://www.youtube.com/@fmcafaanoromoo) | 125K | Fana's Oromo service |
| | OBN Horn of Africa (https://www.youtube.com/@OBNHornofAfrica) | 55.5K | OBN regional programming |
| **Sport** | OROMIA ISPOORTII (https://www.youtube.com/@oduuispoortii) | 19.8K | Football news in Oromo (*Oduu Ispoortii*) |
| **Music** | Hachalu Hundessa (https://www.youtube.com/@HachaluHundessaa) and Topic channel | 279K + 152K | The best-known modern Oromo singer, killed in 2020; handle with care (§6) |
| | Kemer Yousuf (https://www.youtube.com/@OfficialKemerYousuf) | 107K | Artist channel |
| | Oromo DJ (https://www.youtube.com/@OromoDJ) | 79.8K | Aggregator; check rights |
| | Ali Birra Foundation (https://www.youtube.com/@DrAliBirraFoundation) | 40.9K | Classic artist's foundation; two similar channels, confirm the official one |
| | Single artists from today's music search (views per video [M]): Ibroo Ibsaa (13.1M), Adem Mohammed with Golden Records (5.9M), Eshetu Etana via Sabaaf Entertainment (5.6M), Shukri Jamal (3.2M), Felmeta Merga (2.4M), Adisu Kebede (2.3M), Naol Bula (767K), Tadele Gemechu (458K in 3 days) | — | Official channels only; two-line lyric limit |
| **Drama and film** | BORSON FILMS (https://www.youtube.com/@Borsonfilms) | 245K | Films; B1–C1 |
| | Hiree Drama (https://www.youtube.com/@HireeDrama) | 124K | Series |
| | Boonsaa Tv (https://www.youtube.com/@BoonsaaTv) | 39.7K | Shorts and drama |
| | Arada play (https://www.youtube.com/@Aradaplay-oromiyaa) | 24.5K | Drama |
| | Barkallee BG (https://www.youtube.com/@barkalleebg) | 23.1K | Drama |
| | Oroo Movies (https://www.youtube.com/@OrooMovies) | 18.9K | Comedy-drama |
| | GADAA FILMS, Latykoo media, Kichuu Tube (from video search; up to 690K views) | — | Short drama; comedy sketches are mostly inside drama channels |
| **Kids** | GOLOLCHA KIDS Afaan Oromoo (https://www.youtube.com/@gololcha1230) | 73.5K | Children's content; A1 |
| | Barrikoo Kids (https://www.youtube.com/@BarrikooKids-mz4si) | 28.6K | Songs, one at 1.6M views; A1 |
| | Kichuuf YouTube (https://www.youtube.com/@Kichuuf) | 11K | Kids' songs (554K views); A1 |
| | IlalaKids Education Afaan Oromoo (https://www.youtube.com/@IlalaKidsAfaanOromo) | 7.86K | Learning songs |
| | Akko (https://www.youtube.com/@AkkoOromo) | 413 | Lullabies with lyrics, 4K; small but clean |
| **Learning** | Learn Afaan Oromoo (https://www.youtube.com/@beresaonlineclass) | 60.8K | Possible creator partner |
| | Fariha learn oromo (https://www.youtube.com/@fariha.learnoromo) | 12.8K | Learner-directed |
| | Learn Afan Oromo with Fira (https://www.youtube.com/@LearnAfanOromowithFira) | 3.93K | Learner-directed |
| | Learning Oromo with Mrs. Chaltu (https://www.youtube.com/@Mrs.Chaltu-f7j) | 1.59K | Heritage-friendly |
| **Podcasts** | Kaameettii Podcast (https://www.youtube.com/@Kaameettii_Podcast) | 85.1K | Conversational; B2 |
| | BBI STUDIO (https://www.youtube.com/@bbistudio2458) | 29.3K | Talk; check mix |
| | Kush Podcast (https://www.youtube.com/@KushPodcast) | 11.2K | Talk |
| **Kenya** | Nagaa Radio_Kenya (https://www.youtube.com/@NagaaRadio_Kenya) | 1.5K | Borana; recognition material |

**Excluded:** "Oromo AI Music" (42.3K; AI-generated music) and politicians' personal channels; fan
re-uploads of Hachalu Hundessa and Ali Birra (dozens of small channels returned [M]).

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **OBN** (Oromia Broadcasting Network) | YouTube above; https://www.obnoromia.com returned HTTP 523 today [V] | Regional TV and radio; state media |
| **ETV Afaan Oromoo** (EBC) | YouTube above | Federal broadcaster's Oromo service |
| **Fana Afaan Oromoo** | https://www.fanabc.com/afaanoromoo/ (200 [V]) | Radio and TV |
| **BBC Afaan Oromoo**, **VOA Afaan Oromoo** | §3.3 | Radio programmes and daily streams |
| **Kenya Borana radio** | Nagaa Radio (YouTube); KBC's Borana service not checked | Kenyan Borana |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V] | Notes [I] |
|---|---|---|---|
| **BBC News Afaan Oromoo** | https://www.bbc.com/afaanoromoo | Oromo ("Oduu - BBC News Afaan Oromoo") | Best clear-standard text and video |
| **VOA Afaan Oromoo** | https://www.voaafaanoromoo.com/ | Oromo ("Sagalee Ameerikaa") | 101 of 483 FineWeb-2 test documents come from it [M] |
| **Fana Afaan Oromoo** | https://www.fanabc.com/afaanoromoo/ | Oromo section | Pro-government |
| **ENA (Oromo)** | https://www.ena.et (24 FineWeb-2 test documents [M]) | Oromo pages | State news agency; label as state media |
| **Addis Standard (Oromo edition)** | oromoo.addisstandard.com (seen in FineWeb-2 [M]); main site behind a bot check (403) | Oromo | Independent |
| **Kichuu** | https://www.kichuu.com (bot check today) | Oromo | Diaspora, political; balance |
| **Gadaa.com** | https://gadaa.net (200) | Mixed | Diaspora, political |
| **OPride** | https://www.opride.com (200) | English | For `source_language: en` stories |
| **Bariisaa** (state newspaper) | press.et (unclear today) | Oromo [I] | State |

**Balance:** state (OBN, ETV, ENA, Fana), international (BBC, VOA), independent (Addis Standard)
and diaspora (OMN, Kichuu) sources together; never one side alone (§6).

### 3.4 Music scene

- **Strong and young:** today's music search returned 15 videos with a median of about 2.3M views
  [M]. Oromo music is the strongest marketing hook for this language [I].
- **Artists** [I unless counts given]: classic Ali Birra; Hachalu Hundessa (protest-era icon); current
  artists from the search (Ibroo Ibsaa, Eshetu Etana, Shukri Jamal, Felmeta Merga, Adisu Kebede,
  Naol Bula, Tadele Gemechu, Kemer Yousuf); labels and aggregators (Sabaaf Entertainment,
  Barrikoo Entertainment, Golden Records Worldwide, Oromp3).
- **Genres:** regional styles (Wallagga, Shewa, Harar, Borana, Gujii, Arsi) are part of the
  appeal [I]; the C1 oral-genres concepts use them.
- **Rights:** official uploads only; two-line lyric limit; many protest songs are political (§6).

### 3.5 Podcasts

Kaameettii Podcast (85.1K), BBI STUDIO (29.3K), Kush Podcast (11.2K) on YouTube [M]. Spotify and
Apple charts not checked [I].

### 3.6 Marketing fit

- **`social-song`:** the strongest format; current hits with millions of views (§3.4).
- **`social-news`:** BBC and VOA Afaan Oromoo, culture stories (Irreecha, coffee, Gadaa);
  never-auto for politics and security (§6).
- **`social-story`:** athletes (Oromo distance runners are world-famous [I]; only real archive
  images, no AI likeness), Gadaa history.
- **`social-phrase`:** *Akkam?*, *Nagaa dha*, *Galatoomi*, *Nagaan turi* in real use.
- **Pitch** *(judgement)*: "For Oromo kids in Minneapolis and Toronto who want to sing along and
  talk to their grandparents."

---

## 4. Speech routing

`config.ts` has no recogniser entry for `om`, and `om` is not in `agentLanguages` [V S25].

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | **No YouTube automatic captions for Oromo** [V S6]. 1. Uploaded captions where they exist (rare: 1 of 90 [M]). 2. **Bake-off winner** among **Addis Scribe** (API, or the open OpenMDW model on the speech worker), **Google `chirp_2`** `om-ET`, **Azure LLM Speech** `om-ET`, **Gemini** (transcription by prompt), **Omnilingual** `orm_Latn`, open fine-tunes (Ethio-ASR Oromo, WAXAL Whisper-small) and an **own fine-tune** (§7.1). 3. LLM correction pass with the normaliser and the channel's glossary. Measured on 36 FLEURS `om_et` read utterances [M round 4]: MMS-1b-all **64.7% WER / 17.6% CER** (non-commercial), Omnilingual 1B 69.4 / 19.0 (worse; paired +4.7). Out-of-the-box open models are not usable for captions. Addis Scribe, Chirp 2 and Azure LLM Speech not measured (no API key) | [V S4, S5, S13, S17, S18] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `orm_Latn` (98.5 training h, published CER 7.8, Apache-2.0); **Addis Scribe Oromo streaming** (Nemotron 0.6B base, OpenMDW-1.1); **MMS-1b-all** `orm` (CC BY-NC, benchmark only; our WER 64.7%, CER 17.6% on FLEURS [V-doc]). Real-clip WER: not measured. Even on read FLEURS speech Omnilingual is at 69.4% and MMS 64.7% [M round 4], so the published 21–25% fine-tunes and Addis Scribe must be reproduced on the bake-off set before any route is chosen | [V S13, S17; V-doc] |
| **Live / learner ASR** | No Deepgram, AWS or Azure real-time route [V S2, S4, S7]. Candidates: (a) **Addis Scribe streaming** (API or self-hosted open model, 43 ms finalisation, 2.2 s first words at 1.12 s chunks, vendor-measured [V S13]) as `liveTarget`; (b) Chirp 2 streaming (42.4% WER live in the vendor's benchmark [V S13]); (c) **`chunked`** on the speech worker with the open model or Omnilingual. **Proposed launch setting: `chunked`**, moved to `liveTarget` if Addis Scribe passes a 50-attempt learner test | [V S13]; proposal [I] |
| **ElevenLabs Agents** | `om` not in `agentLanguages` [V S25], and ElevenLabs has no Oromo TTS or ASR [V S1, S3], so Agents cannot run Oromo; use Okiri's own turn-based call loop (shared with jam, pcm, kea, tw), or Addis AI's realtime API (beta) [V S12] | [V S1, S3, S12, S25] |
| **TTS** | Candidates: 1. **Addis Voices 2** (Afaan Oromo, streaming, $0.032/min [V S12]; voice provenance and terms unread). 2. **Own voice** from a paid, consented recording with a designed persona (not a real person's likeness), trained on an open base (Chatterbox + the CC BY-SA Oromo adapter, or VITS on WAXAL-style data). 3. **MMS-TTS `orm`** (CC BY-NC) for pre-commercial reference only. Okiri's measurement [M round 4]: availability only, no audio: no commercial Oromo voice from ElevenLabs, Azure, Gemini or Chirp 3 HD; MMS-TTS `orm` and OmniVoice are non-commercial; sema-tts-afro lists `om` but its training-data licences are undocumented. Addis Voices was not in that check, so it stays the only commercial candidate, found by this brief | [V S11, S12, S18] |
| **TTS checks** | 50-word minimal-pair list (length, gemination, ejectives, dh, glottal stop) per voice; numbers read correctly (the CC BY 4.0 Oromo Number TTS set, 15,001 recordings, helps here [V S18]) | [V S18]; [I] |
| **Pronunciation feedback** | **No vendor.** Okiri's forced-alignment scorer on Omnilingual or the open Oromo model, scoring vowel length, double consonants and ejective against plain; pitch played, not scored | [V S4]; approach [I] |
| **Translation** | LLM first; **Google Translate** (`om`) and **Addis-Aleph-1** as cross-checks; NLLB-200 (chrF++ 37.5 English→Oromo, 50.2 Oromo→English [V-doc]) as an open baseline | [V S9, S12; V-doc] |

**Bake-off before launch:** the **Horn-ASR Oromo** set (1,000 spontaneous utterances, 4.3 h, 572
speakers, West Central, Eastern and Southern labels; CC BY-SA 4.0, evaluation only) [V S16], the
150-clip Addis Scribe benchmark set (to reproduce the vendor's numbers) [V S13], the 41 FLEURS
`om_et` test rows, 40 real clips (news, drama, music talk, kids, podcast, a Borana clip) and 50
learner lines. Score raw WER and CER and **spelling-normalised WER** (apostrophes folded, h for ',
doubled letters folded), with Amharic and English spans scored separately. Read speech flatters
every system [V-doc: `launch-languages.md` §2.3].

---

## 5. LLM quality tier and translation

**Measured quality [M round 4]:** on 40 FLORES-200 `gaz_Latn` devtest sentences (sacrebleu 2.6
chrF++), Okiri's writer model scored **40.5** (95% CI 37.1–44.4) and
NLLB-200-distilled-600M 29.1 (24.9–33.3); paired difference **+11.4** (+7.9, +14.8). The published
NLLB-54.5B full-devtest score is 37.5 [V-doc]. Google Translate and Addis-Aleph-1 were not
measured; FLORES may be in the writer's training data; chrF++ does not see Amharic leakage,
length errors or register. Belebele was not run. The number is encouraging; it is not a check
of natural Oromo, which only the paid linguist can give (§7.3).

**Signals read today:**
- **IrokoBench** (arXiv 2406.03368v2), in-language prompting, Oromo `orm`: GPT-4o AfriXNLI 71.2,
  AfriMMLU 61.0, AfriMGSM 61.2, against English 89.2, 87.4 and 84.0; Amharic 71.8, 59.8, 57.6;
  Swahili 71.5, 77.4, 78.8. The best open model (Gemma 2 27B) scores 35.8, 33.6 and **12.8** on
  Oromo [V S23, read through a summariser: recheck against the paper's tables]. Oromo is a
  frontier-only language: open models are not usable writers.
- **NLLB-200** chrF++ 37.5 into Oromo [V-doc: `african-languages.md`], below Somali (43.0) and
  Hausa (53.5).
- **Masakhane evaluation sets** include Oromo: AfriXNLI and AfriMMLU `orm` (Apache-2.0),
  MasakhaNEWS `orm` (AFL-3.0) [V S23]; Belebele and FLORES+ `gaz_Latn` (CC BY-SA 4.0) [V S23].
- **Addis-Aleph-1** is a commercial Amharic and Afaan Oromo LLM [V S12]; quality unmeasured here.
- **Community models:** a Qwen-0.5B Oromo fine-tune trained on largely Claude-generated data
  (Apache-2.0) and Goldfish `orm_latn` monolingual models (Apache-2.0) [V S18]: perplexity checks
  only, never writers.

**Recommendation (after the round-4 measurement, which ties or beats open MT; Google Translate
was not measured, so "close to the best MT system" is unconfirmed):** the **tier-3 process without the label** (frontier
writer, linguist-written few-shots, second-model cross-check, review queue for shared items), as
`so`, `tw` and `kea`; Addis-Aleph-1 as the cross-check model if it measures well. If measured
chrF++ is close to the best MT system, tier 2.

**Known failure modes to audit** [I]:
- **Amharic leakage:** Amharic words or calques where Oromo has a common word; Amharic-style
  spelling of names;
- **length and gemination drift** (single letters where doubles are needed), which changes words;
- **wrong case suffix** (subject form missing, -tti and -rraa confused) and **missing *ni***;
- **gender agreement** with she (t-forms) and polite plural agreement with *isin*;
- **political framing** in news rewrites: the web corpora that trained these models are heavily
  political (§2.1);
- **mixing Eastern or Southern forms** into West Central text.

**Kiri's Oromo persona** *(judgement)*: greets with *nagaa* formulas before anything else; uses
*isin* with a new learner until invited otherwise; mixes English or Amharic only as an urban
speaker would; uses blessings of every faith naturally; never asks ethnicity, religion or
politics.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Politics and conflict:** the 2014–2018 Oromo protests and the *Qeerroo* youth movement, the
  armed conflict between the government and the Oromo Liberation Army (OLA, *WBO* in Oromo; it
  appears in a BBC Afaan Oromoo title today [M S19]), the Amhara–Oromo and Oromia–Somali border
  tensions. **Never auto-publish** political or security stories; no violent footage; balanced
  sources (§3.3); OMN and state media both labelled for what they are.
- **Hachalu Hundessa** was killed in June 2020 and unrest followed [I]. His songs are central to
  modern Oromo music; use only official uploads, never AI likeness, never as political framing in
  Okiri's voice.
- **Finfinnee / Addis Ababa:** the Oromo name of the capital is *Finfinnee* (193 tokens in the web
  sample [M]); the naming is political. Content uses the name the source uses and the English
  "Addis Ababa" in English copy *(judgement)*.
- **Script history:** Oromo writing in Qubee was suppressed before 1991 [I]; Qubee is a point of
  pride. Never present Oromo in Ge'ez script as standard.
- **The slur "Galla"** is never used, including in historical quotes shown to learners [I].
- **Religion:** Muslims, Orthodox and Protestant Christians and followers of Waaqeffannaa (the
  traditional faith) are all large groups [I]. Blessings of every faith; no religious jokes;
  fasting respected in food scenes.
- **Irreecha and Gadaa:** cultural heritage (Gadaa is on UNESCO's intangible heritage list [I]),
  and also political symbols; Irreecha 2016 at Bishoftu ended in a deadly stampede [I]. Present as
  culture, never as tourism spectacle, and never in Okiri's own political framing.
- **Language politics:** Afaan Oromoo is a federal working language since 2020 alongside
  Amharic, Tigrinya, Somali and Afar [V, secondary S21]. Never rank it against Amharic.
- **Heritage learners:** diaspora learners often feel judged for weak Oromo; Kiri never mocks or
  compares, and celebrates what they understand.
- **People:** no AI likeness of real people (artists, athletes, politicians, creators).

**Community partners and sources** (reachable today unless marked):
- **Addis AI** (https://www.addisassistant.com): STT, TTS, LLM, open Oromo streaming model and
  benchmarks [V S12, S13];
- **Digital Umuganda** (https://digitalumuganda.com): the WAXAL and Afrivoice Ethiopia provider
  [V S14];
- **Lesan AI** (https://lesan.ai): Horn-ASR evaluation set [V S16] (no Oromo product on its page
  today [V]);
- **Dataset.ET** (Hugging Face `snapwre`): CC BY 4.0 Oromo speech [V S18];
- **Masakhane** (https://www.masakhane.io): Oromo evaluation sets [V S23]; **Lacuna Fund**
  (https://lacunafund.org): data grants [I];
- **Universities:** Addis Ababa University (Afaan Oromoo department [I]), Jimma, Haramaya and
  Adama universities [I]: the most likely source of a paid linguist (§7.3);
- **Oromia Education Bureau** (Qubee standards, schoolbooks) and **Oromia Culture and Tourism
  Bureau** [I];
- **Oromo Studies Association** and Oromo community organisations in Minnesota and Toronto [I],
  for heritage-learner outreach;
- **Intron** (https://intron.io): lists Oromo among its Sahara v2.5 bilingual models [V S12];
- **Mozilla Common Voice** `om`: contributable today [V S15]; Okiri could sponsor recording
  drives (CC0 data back to the community).

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **No YouTube captions; real-speech ASR 21–25% WER at best** | Wrong captions and taps; noisy frequency list | Bake-off on Horn-ASR and real clips; LLM correction; own fine-tune on CC BY data (§7.1) |
| **One commercial TTS (Addis AI), terms unread** | Single-vendor dependency; voice provenance unknown | Read terms and voice-consent statement; own designed voice as fallback (§7.1) |
| **No pronunciation vendor** | Ejective and length feedback missing | Own scorer on Omnilingual or the open Oromo model; 200 rated attempts (§7.3) |
| **Generated Oromo quality** | Amharic leakage, length errors, political framing | chrF++ 40.5, +11.4 over NLLB-600M [M round 4]; naturalness unmeasured; tier-3 process; attestation and normaliser checks |
| **Political and conflict sensitivity** | Trust and safety risk in a polarised media space | Never-auto list, balanced allowlist, state and diaspora media labelled |
| **Spelling variation** | Inflated WER, learners marked wrong, split counts | Normaliser and grader tolerance (§2.3) |
| **Share-alike and unclear licences** | Copyleft on derived models; unknown provenance | Owner decision (as `african-languages.md` §5.2); train on CC BY and CC0 first; flagged sets for evaluation only |
| **Dataset licence conflict** (Afrivoice Ethiopia tagged CC BY 4.0; WAXAL lists the same provider's Oromo as CC BY-SA 4.0) | Wrong licence assumed | Ask Digital Umuganda in writing; treat as CC BY-SA until answered |
| **Example forms unverified** | Errors in core content | Attestation (done for most) + linguist pass (§7.3) |

### 7.1 Gap-closing resources

What is available online to close each gap, read today. "Commercial OK?" is the licence's answer
for shipping a product or a model trained on it; share-alike and unclear provenance are flagged.

**Speech data (ASR and TTS training and tests)**

| Item | URL | What it is | Licence (commercial OK?) | Size / quality | Gap it closes |
|---|---|---|---|---|---|
| WAXAL `orm_asr` | https://huggingface.co/datasets/google/WaxalNLP | Image-prompted spontaneous speech (Digital Umuganda) | CC BY-SA 4.0 (yes, **share-alike**) [V S14] | 38,185 train / 3,078 val / 3,782 test + 76,738 unlabelled rows; 10.7 GB train, 22.5 GB unlabelled parquet [M]; speaker-disjoint [V]; casual transcript spelling [M] | ASR fine-tune; spoken list seed |
| Afrivoice Ethiopia | https://huggingface.co/datasets/DigitalUmuganda/Afrivoice_Ethiopia | Scripted and unscripted speech, 5 Ethiopian languages | Tagged CC BY 4.0, gated [V S14]; **conflicts with WAXAL's CC BY-SA** | Oromo part pooled as 38,138 transcribed clips, 189.2 h by a third party [V, secondary S14]; likely the same collection as WAXAL [V, secondary] | ASR fine-tune if CC BY is confirmed |
| `Professor/oromo-speech-data` | https://huggingface.co/datasets/Professor/oromo-speech-data | Afrivoice Oromo transcribed clips, re-packaged | CC BY 4.0 (inherits the question above) [V S14] | ~189.2 h [V] | Same as above |
| Common Voice `om` | https://commonvoice.mozilla.org | Crowd read speech | CC0 (yes) [V-doc] | 27 h recorded, 26 h validated, 43 speakers, 18,521 sentences; contributable [V S15] | Clean CC0 fine-tune data; sponsorable drives |
| Horn-ASR (Lesan) | https://huggingface.co/datasets/LesanAI/Horn-ASR | **Spontaneous** interview speech test set | CC BY-SA 4.0 (evaluation) [V S16] | Oromo 1,000 utterances, 4.3 h, 572 speakers, West Central / Eastern / Southern labels [V] | **Real-speech bake-off** |
| Addis Scribe benchmark | https://huggingface.co/datasets/addisai/addis-scribe-benchmark | 150 WAXAL test clips with every system's output and the scorer | Mixed per item [V S13] | Vendor-run, one date [V] | Reproduce vendor numbers |
| Dataset.ET Afaan Oromoo speech | https://huggingface.co/datasets/snapwre/afaan-oromoo-speech | Crowdsourced read speech with region and age metadata | CC BY 4.0 (yes) [V S18] | 3,032 / 246 / 316 rows [M] | Fine-tune; regional robustness |
| FLEURS `om_et` | https://huggingface.co/datasets/google/fleurs | Read sentences | CC BY 4.0 (yes) [V-doc] | 1,761 rows, 1,218 sentences [M]; tiny test (41 rows) | Comparability only |
| Oromo Number TTS | https://huggingface.co/datasets/eyob7/Oromo-Number-TTS-Dataset | One speaker reading 0–15,000 | CC BY 4.0 (yes) [V S18] | 15,001 recordings, 19.9 h [V] | Number reading in TTS; test list |
| Open Bible Oromo | https://huggingface.co/datasets/davidguzmanr/open-bible-resources | Read Bible, verse-aligned | Card states no licence; derived models are CC BY-SA [V S18] | 30,413 rows, ~27.7 GB [M] | TTS pre-training only; Bible register; **real readers' voices** (likeness question) |
| `badrex/afaan_oromo-speech`, `b1n1yam/afaan-oromo-tts` | Hugging Face | Speech sets | **No licence stated (no)** [V S18] | 10,374 and 8,076 rows [M] | None until licensed |
| Sagalee (OpenSLR 157) | https://openslr.org/157/ | Read speech, 283 speakers | **CC BY-NC 4.0 (no)** [V S26] | 100 h; Whisper fine-tune 10.82% WER in the paper [V S26] | Evaluation only |
| No commercial single-speaker Oromo TTS corpus found | — | WAXAL TTS has no Oromo [V S14]; BibleTTS none [V-doc] | — | — | Own voice needs a paid recording |

**Speech models**

| Item | URL | What it is | Licence | Quality evidence | Gap |
|---|---|---|---|---|---|
| Addis Scribe Oromo streaming | https://huggingface.co/addisai/addis-scribe-oromo-streaming | 0.6B cache-aware streaming ASR (NVIDIA Nemotron base) | **OpenMDW-1.1 (yes, permissive)** [V S13]; training data not listed (**check**) | Live WER 21.1%, CER 6.8%; whole-file 22.3% on 150 WAXAL clips (vendor-run) [V] | **Captions and live ASR**, self-hosted |
| Omnilingual ASR | https://github.com/facebookresearch/omnilingual-asr | Meta's open ASR | Apache-2.0 (yes) [V-doc] | `orm_Latn` 98.5 h, CER 7.8 (7B LLM-ASR) [V S17] | Alignment, scorer, fine-tune base |
| Ethio-ASR Oromo | https://huggingface.co/badrex/Ethio-ASR-oromo | w2v-BERT 2.0 fine-tune on WAXAL | CC BY 4.0, trained on CC BY-SA data (**check**) [V S18] | WAXAL test WER 24.29 [V]; 24.8% in Addis's benchmark [V S13] | Candidate |
| WAXAL Whisper-small Oromo | https://huggingface.co/waxal-benchmarking/whisper-small-waxal-orm | Whisper-small fine-tune | CC BY 4.0 [V S18] | WER 25.2%, CER 6.8% [V] | Candidate; small enough for the worker |
| `smutuvi/ethio_w2vbert_amh_orm_waxal` | Hugging Face | Amharic + Oromo CTC | CC BY-SA 4.0 [V S18] | WER 27.9%, CER 9.4% [V] | Shared Amharic/Oromo model |
| `BuzzASR/oromo` | Hugging Face | Whisper-large-v3 fine-tune (FLEURS + CV) | MIT [V S18] | FLEURS WER 59.83%, CER 18.59% [V] | Weak; not a candidate |
| WAXAL MMS-300M Oromo; MMS-1b-all; MMS-TTS `orm` | Hugging Face | Meta MMS family | **CC BY-NC (no)** [V S18] | Our MMS WER 64.7% [V-doc] | Benchmark only |
| Sagalee-trained models (`KYAGABA/*Sagalee*`) | Hugging Face | Fine-tunes on NC data | **NC data (no)** [V S18, S26] | — | None |
| Chatterbox Afaan Oromo | https://huggingface.co/gabar-tech/chatterbox-afaan-oromo | LoRA on Chatterbox (MIT) with a text normaliser | CC BY-SA 4.0 adapter [V S18] | Demo pairs only; no metric [V] | Own voice **only with a designed or consented voice, never a cloned real person** |
| VITS / F5-TTS OpenBible Oromo | https://huggingface.co/multilingual-tts/VITS-OpenBible-Oromo | Multi-speaker TTS trained on Bible audio | CC BY-SA 4.0 [V S18] | No metric [V] | Reference only: Bible register; speakers are real readers |
| Fish-Speech and RVC Oromo weights (`HNDE/*`) | Hugging Face | TTS and voice conversion | Apache-2.0 tags, data provenance unknown; one VITS is CC BY-NC [V S18] | None | Not usable until provenance is known |

**Commercial and regional vendors**

| Vendor | Oromo offer | Pricing (public?) | Evidence |
|---|---|---|---|
| **Addis AI** | STT (Addis Scribe, live and upload), TTS (Addis Voices 2, streaming), LLM (Addis-Aleph-1), realtime audio (beta), on-prem option | **Public:** STT $0.022 / 1,000 output characters (the page says Latin-script languages cost about twice Amharic per minute and names Hausa, Sidama, Wolaytta and Swahili; Oromo is Latin-script too [I]); TTS $0.032 / min ($0.016 batch); LLM $0.0019 / $0.0051 per 1k tokens; $3.17 free credit; billed in ETB | [V S12] |
| Google Cloud STT | `om-ET` on `chirp_2` only | Not read; about $0.016/min [V-doc, I] | [V S5]; 34.8% WER batch in Addis's benchmark [V S13] |
| Google Gemini | No Oromo in the TTS list; transcription by prompt measured at 29.8% WER by Addis [V S8, S13] | Per token [I] | [V S8, S13] |
| Google Translate | `om` | Per character [I] | [V S9] |
| Azure Speech | `om-ET` for LLM Speech only; no real-time, fast or batch; no TTS; no pronunciation assessment | Not read | [V S4] |
| AWS, Deepgram, ElevenLabs (Scribe, TTS, voice library) | **No Oromo** | — | [V S1–S3, S7, S11] |
| Microsoft Translator | No Oromo in the list read today | — | [V S10] |
| Intron (Sahara v2.5) | Lists Oromo among 12 bilingual (code-switching) models | Not read | [V S12] |
| Lesan AI, Spitch, Lelapa AI, GhanaNLP (Khaya) | **No Oromo** on their pages | — | [V S12, absence on pages read] |

**Text, tools, fonts, keyboards**

| Item | URL | What | Licence | Size / quality | Gap |
|---|---|---|---|---|---|
| FineWeb-2 `gaz_Latn` | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | Web text | ODC-By 1.0 [V-doc] | 19.24M words; political skew [V S20, M] | Lexicon, variants, attestation |
| MADLAD-400 `om`; CC-100 `om` | https://huggingface.co/datasets/allenai/MADLAD-400 ; https://data.statmt.org/cc-100/ | Web text | MADLAD CC BY 4.0 [I]; CC-100 Common Crawl terms [I] | 31.9 MB clean + 924 MB noisy gz; 11.5 MB xz [V S20] | Extra lexicon |
| OPUS (en–om) | https://opus.nlpl.eu | Parallel corpora | Per corpus | NLLB 3,232,513 pairs; CCAligned 22,207; TICO-19 3,071; wikimedia 2,627; translatewiki 1,856; XLEnt 1,261; **no OpenSubtitles** [V S22] | MT checks, glossing; no subtitle seed |
| `michsethowusu/english-oromo_sentence-pairs` (+ mt560 subset, CC BY 4.0) | Hugging Face | Mined parallel pairs | Main set: no licence tag; mt560: CC BY 4.0 [V S18] | 1M–10M pairs [V] | Glossing checks |
| HornMorpho | https://github.com/hltdi/HornMorpho | Morphological analyser and generator | GPL-3.0 (server only) [V-doc: `am.md`] | Oromo verbs and nouns historically [V, secondary S24]; current Oromo depth unverified [I] | Lemmas, segmentation |
| Dictionaries: Gragg 1982, Tilahun Gamta 1989 | Print | Bilingual dictionaries | Copyright (no) [I] | Standard references [I] | Human reference only |
| Goldfish `orm_latn` | https://huggingface.co/goldfish-models/orm_latn_full | Small monolingual LMs | Apache-2.0 [V S18] | — | Perplexity and naturalness checks |
| Fonts, keyboards | System | Latin script | — | — | **No gap** (apostrophe folding only) |

**LLM support signals**

| Item | URL | Finding |
|---|---|---|
| IrokoBench | https://arxiv.org/abs/2406.03368 | GPT-4o Oromo: AfriXNLI 71.2, AfriMMLU 61.0, AfriMGSM 61.2; Gemma 2 27B 35.8 / 33.6 / 12.8 [V S23, recheck] |
| AfriXNLI, AfriMMLU, MasakhaNEWS `orm` | https://huggingface.co/masakhane | Evaluation sets (Apache-2.0; AFL-3.0) [V S23] |
| Belebele, FLORES+ `gaz_Latn` | https://huggingface.co/datasets/facebook/belebele | Round-4 measurement [M]: FLORES chrF++ 40.5 against 29.1 (NLLB-600M) on 40 devtest sentences; Belebele not run |
| Addis-Aleph-1 | https://www.addisassistant.com | Commercial Oromo LLM; unmeasured [V S12] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Caption ASR on real clips** | Bake-off (Addis Scribe API and open model, Chirp 2, Azure LLM Speech, Gemini, Omnilingual, open fine-tunes) on Horn-ASR + 40 clips; then fine-tune the best open base on CC BY / CC0 data (CV, Dataset.ET, Afrivoice if confirmed CC BY) and, if approved, WAXAL | Bake-off 3–4 days; fine-tune 6–10 days + GPU (a few hundred dollars [I]); Addis API about $0.02 per audio minute [I: about 1,000 output characters per minute of Oromo speech at §7.1 prices] | 20–25% WER is still high; LLM correction and spot checks needed |
| **Live / learner ASR** | Addis Scribe streaming (`liveTarget`), else `chunked` | 1–2 days to test | Learner speech unmeasured |
| **TTS** | Addis Voices 2 after terms and voice-consent review; fallback own designed voice (paid, consented speaker; Chatterbox + adapter or VITS) | Review 1 day; own voice 5–8 days + recording fee | Single vendor; adapter is CC BY-SA |
| **Agents / calls** | Okiri's own turn-based loop (chunked ASR → LLM → TTS), shared with five other languages; Addis realtime API as an option | Shared build | Latency |
| **Pronunciation scoring** | Own forced-alignment scorer on Omnilingual or the open Oromo model; length, gemination and ejective checks; 200 rated attempts | 6–8 days + rating (§7.3) | No vendor benchmark |
| **Generated text** | Tier-3 process; linguist-written few-shots (adapted from BBC/VOA Afaan Oromoo text); Google Translate and Addis-Aleph-1 cross-checks; Amharic-leakage and length audits | 4–6 days + few-shots | Writer +11.4 chrF++ over NLLB-600M [M round 4]; naturalness needs the linguist |
| **Frequency list** | Spoken seed (WAXAL, CV transcripts), pool captions, radio; web text for checks only | 5–7 days | Spoken data skews image-description register |
| **Analyser and lemmas** | HornMorpho if its Oromo coverage holds; else own suffix stripper | 5–7 days | GPL (server only); coverage unknown |
| **Spelling normaliser** | Variant table from FineWeb-2 and WAXAL | 2 days | Unseen variants |
| **Glossing dictionary** | LLM glosses checked against lemmas and NLLB-mined pairs; no open commercial dictionary found | 2–3 days | Gloss errors at C-levels |
| **Content supply** | Allowlist from §3; official uploads only; balance rule | 2–3 days | Polarised news; captions always ours |
| **Example forms in the map** | Attestation (done: most forms [M-att]) + linguist pass | Linguist time | Glosses and zero-count forms |

### 7.3 What cannot be closed without a human expert, and the cheapest compliant option

The owner has ruled out a native or volunteer **reviewer panel**. Four things cannot be signed off
from text sources and models alone:
1. **The map's example forms and glosses.** Attestation in web text proves a spelling exists, not
   that the gloss or the analysis is right; a handful of forms (*obboleettii*, the negative
   paradigms, the greetings) have no attestation at all (`curriculum/om.md`, judgement calls 2–7).
2. **Okiri's spelling policy** (apostrophe, *Itoophiyaa* or *Itiyoophiyaa*, doubled letters) and
   the analyser's 500-form check.
3. **Native-written few-shots** for each content type: a model cannot be its own ground truth in a
   language where open models score near chance on maths (12.8) [V S23].
4. **A native-rated pronunciation test set** (200 attempts) to calibrate the scorer, and a sign-off
   on the TTS minimal-pair test.

**Cheapest compliant option (owner decision):** a **one-off paid engagement of one professional
Oromo linguist or certified Afaan Oromoo teacher** (for example through the Afaan Oromoo department
of Addis Ababa, Jimma or Haramaya University, or a translation agency), contracted for a fixed
scope: the map's forms and judgement calls, the spelling table, 500 analyser forms, 20–30 few-shot
passages, the TTS minimal-pair sign-off and 200 rated pronunciation attempts. About **8–12 working
days** of their time [I]. A contractor deliverable, not a standing panel; after launch, learner
reports and automated checks take over (`launch-languages.md` §4.3). The channel allowlist sign-off
(§3) can be folded into the same engagement (1 extra day) [I].

### 7.4 Verdict

**Full launch is feasible with work, not feasible now.**
- **Not feasible now:** no big-vendor TTS, no YouTube captions, no pronunciation vendor, and
  out-of-the-box open ASR at 65–69% WER even on read speech [M round 4]; the vendor and fine-tune
  routes (21–25% WER reported) are unmeasured by Okiri.
- **Feasible with work X:** about **75–110 working days** (§8): the ASR bake-off and an own
  fine-tune or the open Addis model on the speech worker, the normaliser and analyser, the
  pronunciation scorer, the frequency list, the tier-3 content process, the own call loop and the
  allowlists. Round 4 puts written Oromo above open MT (chrF++ 40.5, +11.4 over NLLB-600M), which
  is encouraging but proves nothing about naturalness.
- **Not feasible without Y:**
  1. **a voice:** Addis AI's TTS (after a terms and consent review) or a paid, consented own voice
     (owner decision); every other route found is non-commercial, share-alike or Bible-trained;
  2. **one paid linguist engagement** (§7.3), without which core forms and few-shots ship
     unverified.

  If the linguist's check of generated Oromo comes back weak, add human-written shared content
  (as `ln`), which raises the content cost.
- **Recommendation after round 4: hold** until two gates pass: a voice (Addis AI terms and
  consent, or an own voice) and an ASR bake-off route at or below about 30% WER on the Horn-ASR
  spontaneous set [I: threshold proposed here].

Compared with Amharic (`am.md`, 90–125 days), Oromo needs no script track or reading aid, so it is
cheaper to build, but it depends on one regional vendor for voice where Amharic has Azure, Google
and ElevenLabs.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** (§0, §7.3, §7.4): Addis AI or own voice, paid linguist, share-alike data, launch | — | — |
| 2 | **Add `om` as a target** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, apostrophe folding, normaliser on, span handling on | 1–2 days | — |
| 3 | **Spelling normaliser** and grading fixtures | 2 days | 2 |
| 4 | **Linguist engagement:** forms, spelling table, analyser forms, few-shots, rated attempts, allowlist | 8–12 days of their time, in parallel | 1 |
| 5 | **Analyser and lemmatiser** (HornMorpho in `lang-nlp`, or own stripper) | 5–7 days | 3 |
| 6 | **ASR bake-off** (Horn-ASR, Addis benchmark clips, FLEURS, 40 clips, learner lines) | 3–4 days | 3 |
| 7 | **Own ASR fine-tune or open-model deployment** on the speech worker | 6–10 days | 6 |
| 8 | **Live route** (`liveTarget` on Addis Scribe or `chunked`) in `config.ts`; own call loop for `om` | 2–3 days (loop shared) | 6, 7 |
| 9 | **TTS:** Addis terms and consent review, minimal-pair and number tests; or own designed voice | 2–3 days (own voice 5–8 + recording) | 1, 4 |
| 10 | **Caption pipeline** (uploaded captions, winner, LLM correction, span tagging) | 2–3 days | 5, 7 |
| 11 | **Frequency list** (spoken seed, pool, radio) | 5–7 days | 5, 10 |
| 12 | **Allowlists** and never-auto rules (§3, §6) | 2–3 days | 4 |
| 13 | **LLM setup:** tier-3 process, few-shots, Amharic-leakage and length audits | 4–6 days | 4, 11 |
| 14 | **Pronunciation scorer** (length, gemination, ejectives) | 6–8 days | 4, 7 |
| 15 | **Grader:** case, focus and verb-ending matchers; tolerance table | 4–6 days | 5 |
| 16 | **Concept bundle and content:** 205 rows; A1–B1 first (135 concepts), then B2–C2 | 18–25 days authoring | 4, 13, 15 |
| 17 | **Kiri** persona (greetings, *isin*, faith-neutral blessings, no politics) | 1–2 days | 8, 9 |
| 18 | **Heritage placement check** | 2–3 days | 15, 16 |
| 19 | **Marketing:** accounts, first `social-song` and `social-news` items through `social-checks`, store listing | 3–5 days | 9, 12 |
| 20 | **Launch audit** | 2 days | all |

**Rough total:** about **75–110 working days** across parallel tracks [I]. The analyser, scorer
and call loop are shared with Amharic, Tigrinya and Somali work if those launch.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs models (Oromo not in any model's language list): https://elevenlabs.io/docs/overview/models |
| S2 | Deepgram models and languages (no Oromo): https://developers.deepgram.com/docs/models-languages-overview |
| S3 | ElevenLabs speech-to-text (no Oromo in Scribe's language list): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S4 | Azure Speech language support (`om-ET` only in the fast-transcription / LLM Speech table, with fast transcription ❌ and LLM Speech ✅; no `om-ET` elsewhere on the page, so no real-time, TTS or pronunciation assessment): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Google Speech-to-Text V2 supported languages (`om-ET` on `chirp_2` in asia-southeast1, europe-west4, us-central1): https://cloud.google.com/speech-to-text/v2/docs/speech-to-text-supported-languages |
| S6 | YouTube Help, "Use automatic captioning" (language list without Oromo): https://support.google.com/youtube/answer/6373554 |
| S7 | AWS Transcribe supported languages (no Oromo): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Gemini API speech generation (no Oromo in the TTS language list): https://ai.google.dev/gemini-api/docs/speech-generation |
| S9 | Google Cloud Translation languages (Oromo `om`): https://cloud.google.com/translate/docs/languages |
| S10 | Microsoft Translator language support (no Oromo found on the page): https://learn.microsoft.com/en-us/azure/ai-services/translator/language-support |
| S11 | ElevenLabs voice library, searched through the ElevenLabs connector (`languages: om` returned no Oromo voice; text search "Oromo" none; read-only, no credits) |
| S12 | Addis AI home and pricing pages (Afaan Oromo STT, TTS, LLM, realtime; prices): https://www.addisassistant.com , https://addisassistant.com/pricing , benchmarks https://www.addisassistant.com/benchmarks ; Intron home page (Sahara v2.5 bilingual models list Oromo): https://intron.io ; pages without Oromo: https://lesan.ai , https://www.spitch.app , https://lelapa.ai , https://ghananlp.org |
| S13 | Addis Scribe Oromo streaming model card (OpenMDW-1.1; benchmark table on 150 WAXAL clips): https://huggingface.co/addisai/addis-scribe-oromo-streaming ; OpenMDW-1.1 licence: https://openmdw.ai/license/1-1/ |
| S14 | WAXAL dataset card and listing (Oromo ASR by Digital Umuganda, CC BY-SA 4.0; speaker-disjoint; no Oromo TTS) https://huggingface.co/datasets/google/WaxalNLP ; row counts from https://datasets-server.huggingface.co/size?dataset=google/WaxalNLP&config=orm_asr ; Afrivoice Ethiopia (gated, CC BY 4.0 tag) https://huggingface.co/datasets/DigitalUmuganda/Afrivoice_Ethiopia ; `Professor/oromo-speech-data` card |
| S15 | Common Voice language stats (`om`: 27 h recorded, 26 h validated, 43 speakers, contributable, 18,521 sentences): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S16 | Horn-ASR dataset card (Oromo 1,000 utterances, 4.3 h, 572 speakers, dialect labels): https://huggingface.co/datasets/LesanAI/Horn-ASR |
| S17 | Omnilingual ASR per-language results (`orm_Latn` 98.5 h, CER 7.8): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S18 | Hugging Face model and dataset search ("oromo", "afaan", "orm") and cards: `badrex/Ethio-ASR-oromo`, `waxal-benchmarking/whisper-small-waxal-orm`, `waxal-benchmarking/mms-300m-waxal-orm`, `smutuvi/ethio_w2vbert_amh_orm_waxal`, `BuzzASR/oromo`, `KYAGABA/W2V2-Bert_Sagalee_oromo_85hr_v2`, `gabar-tech/chatterbox-afaan-oromo`, `multilingual-tts/VITS-OpenBible-Oromo`, `multilingual-tts/F5-TTS-OpenBible-Oromo`, `HNDE/*`, `facebook/mms-tts-orm`, `kkenna/afaan-oromo-qwen-0.5b-sft`, `goldfish-models/orm_latn_full`, `snapwre/afaan-oromoo-speech`, `eyob7/Oromo-Number-TTS-Dataset`, `badrex/afaan_oromo-speech`, `b1n1yam/afaan-oromo-tts`, `davidguzmanr/open-bible-resources` (Oromo config size), `michsethowusu/english-oromo_sentence-pairs*` |
| S19 | YouTube channel and video search results (subscriber counts, views, badges read by script; 6 video queries, 90 results) for every channel in §3.1 |
| S20 | FineWeb-2 language distribution (gaz_Latn 19,241,747 words, 47,883 docs; hae_Latn 57,705) https://raw.githubusercontent.com/huggingface/fineweb-2/main/fineweb2-language-distribution.csv ; gaz_Latn test split counted [M]; FLEURS `om_et` TSVs https://huggingface.co/datasets/google/fleurs/tree/main/data/om_et ; MADLAD-400 `data/om` listing https://huggingface.co/datasets/allenai/MADLAD-400 ; CC-100 `om.txt.xz` size https://data.statmt.org/cc-100/ |
| S21 | Wikipedia, Oromo language (speakers, Ethnologue codes, Kenya, Qubee 1991, ejectives, length, gemination, pitch accent, cases; federal working language reference): https://en.wikipedia.org/wiki/Oromo_language |
| S22 | OPUS API, en–om corpora: https://opus.nlpl.eu/opusapi?source=en&target=om&preprocessing=moses&version=latest |
| S23 | IrokoBench (arXiv 2406.03368v2, read through a summariser): https://arxiv.org/html/2406.03368v2 ; Hugging Face dataset configs: `masakhane/afrixnli` and `masakhane/afrimmlu` (`orm`, Apache-2.0), `masakhane/masakhanews` (`orm`, AFL-3.0), `facebook/belebele` and `openlanguagedata/flores_plus` (`gaz_Latn`, CC BY-SA 4.0) |
| S24 | HornMorpho: AfLaT page "HornMorpho: a system for morphological processing of Amharic, Oromo, and Tigrinya" https://www.aflat.org/content/hornmorpho-system-morphological-processing-amharic-oromo-and-tigrinya (via search); licence and current version from `docs/languages/am.md` S17 |
| S25 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (`agentLanguages` and `recognisers` without `om`; read only) |
| S26 | Sagalee (OpenSLR 157, CC BY-NC 4.0; 100 h, 283 speakers; arXiv 2502.00421): https://openslr.org/157/ |
| — | Repository: `docs/african-languages.md` (Oromo rows), `docs/language-opportunity-research.md` (Oromo row, S6), `docs/omnilingual-vs-mms.md`, `docs/launch-languages.md` (§2.3–2.5), `docs/languages/am.md` (shared Ethiopian resources), `docs/lingala-frequency.md`, `docs/curriculum/om.md` |

**Method.** Vendor pages, dataset cards, listings, the FLEURS TSVs, the FineWeb-2 `gaz_Latn` test
split (text only), YouTube search pages and news front pages were fetched into a session scratch
folder, treated as untrusted data, and parsed with `python3 -I`. No audio or model weights were
downloaded, no ASR or TTS was run, and no credits were spent. Nothing in the repository changed
except this file and `docs/curriculum/om.md`.
