# Cebuano / Bisaya (`ceb`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ceb.md` (200 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Cebuano launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish.

Where live speaking or pronunciation feedback has to route differently or is less exact, that
is accepted. This brief takes that decision as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Cebuano rides on the Tagalog pipeline and differs in three places: live speech, web text and
naming.**

**What a vendor already covers:**
- **TTS:** ElevenLabs lists Cebuano (`ceb`) for Eleven v4, v4 Turbo, v3 and v3
  Conversational [V S2]. The voice library has native Cebuano voices (§4) [V S9].
- **Caption ASR (batch):** Google Chirp and Chirp 2 (`ceb-PH`, three regions) [V S4];
  ElevenLabs Scribe v3 and v2 list Cebuano, with no published accuracy bucket [V S1]; Azure
  lists `ceb-PH` for its LLM Speech transcription only [V S5].
- **Translation:** Google Translate (`ceb`) [V S11]; NLLB-200, FLORES+ and Belebele all have
  `ceb_Latn` [V S12].

**What has no vendor:**
- **live (streaming) ASR with a known accuracy:** Deepgram and Whisper do not support Cebuano
  [V S3, S13], Azure has no real-time `ceb-PH` [V S5], and Scribe v3 Live's coverage of
  Cebuano is not documented [I];
- **pronunciation assessment** (Azure does not list `ceb-PH`) [V S5];
- **ElevenLabs Agents:** `ceb` has never been tested and is not in `agentLanguages`
  [V S8]; Flash v2.5, the usual low-latency agent voice model, does not cover Cebuano [V S2];
- **Common Voice:** no Cebuano locale at all [V S14].

**Open ASR is strong:** Omnilingual reports **CER 2.0 on 196.8 training hours** for `ceb_Latn`,
more training data than Filipino's 72.1 h [V S6]. MMS has a `ceb` adapter and an MMS-TTS voice
(both CC BY-NC) [V S7, S10].

**What is genuinely Cebuano-specific:**
1. **Live speech routes through Okiri's own speech worker** (`chunked`, as Lingala and Haitian
   Creole do) until a bake-off proves a live vendor.
2. **Web text is polluted by bots.** Cebuano Wikipedia has 6.1 million articles, nearly all
   created by bots [V S15], so web corpora must be filtered before any use.
3. **Three-way span tagging:** Bislish (English) as in Taglish, plus Tagalog spans in Davao and
   Mindanao speech.

**What full launch still needs, in order** (§8):
1. Native reviewers (Metro Cebu, plus one Mindanao speaker).
2. The spoken frequency list with a Cebuano affix table on the Tagalog analyser.
3. A bake-off on real Bisaya clips for captions and live ASR, then the `ceb` routing entry.
4. An ElevenLabs Agents test for `ceb`.
5. Channel and news allowlists.
6. The shared own pronunciation scorer, with a Cebuano lexicon.
7. Native-written few-shots for the frontier writer.

---

## 1. Dialect and orthography

- **Variety taught:** urban Metro Cebu (Cebu City) Cebuano, the speech of Cebu radio and
  *Balitang Bisdak* [I].
  - **Written standard:** Wikipedia says it is traditionally based on the Carcar–Dalaguete
    (Sialo) dialect, and also names "Urban Cebuano" [V S16, secondary]. Okiri follows Metro
    Cebu speech with the KWF 2022 spelling.
  - **Recognised, not produced:**
    - Mindanao and Davao Bisaya, which mixes in Tagalog words and some grammar [V S16]: in
      the feed from A2, a named register at B2.
    - Boholano, Leyte (Kana) and Negros speech [V S16]: from B1 in listening, named at C2.
    - Deep or literary Binisaya: at C1.
- **Orthography:** the KWF *Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)* (2022),
  written with the language centres of the University of San Carlos, Cebu Normal University
  and Cebu Technological University. Read in full today [V S17]. Its rules:
  - **Alphabet:** 20 native letters plus 8 for loans and names.
  - **Vowels:** five letters over a historically three-vowel system. In native words u is
    written in non-final syllables and o in the final syllable.
  - **Accent marks:** a guide to pronunciation, **not used in writing**.
  - **Function words:** *og* (marker) is spelled apart from *ug* (and), and *kon* (if) apart
    from *kun* (or). *Kung* is called Filipino, not Cebuano.
  - **The three wheres:** *asa* for where to, *diin* for where something happened or came
    from, *hain* for where something is now.

  Okiri's own text follows these rules. The grader accepts the common chat spellings
  (`curriculum/ceb.md`, grading notes).
- **Naming** [I unless stated]:
  - Speakers call the language *Bisaya*, *Binisaya* or *Sinugbuanon*, and the KWF spells it
    *Sebwano* in Filipino [V S16].
  - Some Leyte and Mindanao speakers reject the name "Cebuano" [V S16].
  - Search behaviour supports both words: today's "learn bisaya" and "learn cebuano" result
    pages both surfaced the same learner channels [V S18].
  - Recommendation: **"Cebuano (Bisaya)"** in the app and both words in marketing. Ask
    partners (§6).
- **Bislish and Tagalog spans.** The map teaches Bislish as a register, with the Taglish rules
  of `curriculum/tl.md`. Captions keep and tag English and Tagalog spans, and neither is
  counted as Cebuano vocabulary. The grader:
  - accepts the English words natives use, and never requires them;
  - flags, but never fails, Tagalog function words such as *po* or *ng* in Cebuano answers.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.**
- The list is server-side and never shown to learners.
- It ranks Cebuano roots.
- English and Tagalog spans are counted separately. They feed the grader's acceptance lists,
  not the Cebuano ranks.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** from the allowlisted channels in §3. Manual captions where they exist, otherwise the caption pipeline's own transcripts (§4: Chirp 2, Scribe v3 or the speech worker) | Real spontaneous Bisaya: vines, vlogs, interviews, radio and news, kids' content | Grows with the pool; target ≥ 2M running words before ranking [I] | Transcripts used for counting only, never redistributed [I] | **Primary ranking source.** Tag English and Tagalog spans first |
| 2 | **FLEURS `ceb_ph`** (`google/fleurs`) | Read speech of translated Wikipedia-style sentences | **4,027 utterance rows** (train 3,261, dev 225, test 541); **1,932 unique sentences, 48,769 words**; about **15.3 h** of audio [V, counted today from the three TSVs, S12] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | Comparison set and ASR test set; under-represents conversation |
| 3 | **Radio and TV**: DYHP RMN Cebu, Bombo Radyo Cebu, Brigada News FM Cebu, GMA *Balitang Bisdak* (§3.2) | Spoken news, call-ins and commentary | Target 20–50 h [I] | **Needs permission.** Downloading YouTube audio breaks YouTube's terms (`lingala-frequency.md` §8.1). Ask the stations for transcript-only use (§6), or count only the captions of clips Okiri already plays | Second ranking source, balancing vines with news register |
| 4 | **FineWeb-2 `ceb_Latn`** (`HuggingFaceFW/fineweb-2`) | Web text | One train parquet of **278.7 MB** and a 2.9 MB test file [V S19]. The card's word-count table does not list Cebuano [V] | ODC-By 1.0 plus Common Crawl terms [V-doc: `tl.md` S13] | Spelling variants and the analyser's lexicon, **after bot filtering** (below). Never the ranking source |
| 5 | **Cebuano Wikipedia** | Encyclopaedic text | **6,116,383 articles**, nearly all created by bots (Lsjbot from December 2012; about 99% bot-made by the end of 2015) [V S15, secondary] | CC BY-SA | **Excluded.** Templated stubs about places and species would swamp any count |
| 6 | **KWF 2022 orthography guide** | Spelling rules and example words | 85 pages [V S17] | All rights reserved [V] | Rules for the spelling normaliser; no text is copied into data |
| 7 | **OPUS (OpenSubtitles en–ceb and others)** | Subtitles and parallel text | Not measured: the OPUS API reset the connection today [V that it failed] | OPUS terms [I] | Check only; mostly translated, not native [I] |
| 8 | **Common Voice** | — | **No Cebuano locale** in the stats API [V S14] | — | Nothing to use. Okiri could sponsor a new locale (§6) |
| 9 | **Bible and religious text** | Formal written Cebuano | Not measured | Varies [I] | **Excluded** from ranking: archaic and formal register [I] |

**Bot filter for web text (FineWeb-2) before any use** [I]:
- drop documents whose sentences match Lsjbot-style templates (place, coordinates and species
  formulas);
- drop documents with a very low type-to-token ratio across many near-identical sentences;
- check a 200-document sample by hand.

FineWeb-2's language identifier, GlotLID, can also confuse closely related languages
[V S19, card text], so Hiligaynon, Waray and Tagalog pages may leak in.

### 2.2 What to build first

1. **The Cebuano affix table on the Tagalog analyser** (`docs/languages/tl.md` §2.2). It is the
   same engine (prefixes, suffixes, reduplication, nasal assimilation) with a different table:
   - actor voice: mo-, mi-, ni-, nag-, naga-, ga-, mag-, maka-, naka-, mang-, nang-, magpa-;
   - object voice: gi-, gina-, -on;
   - location voice: -an and gi- … -an;
   - conveyance voice: i- and gi-;
   - potentive: ma-, na-;
   - command forms: -a, -i;
   - nouns and agents: pag-, ka- … -an, tig-, inig-.

   On top of the table it adds:
   - **vowel syncope** (*kaon* → *kan-on*, *kan-a* [I]);
   - the **o/u and e/i normaliser** from the KWF rule;
   - **contractions**: *unsay*, *naay*, *kog*, *wa*, *di*.

   - **Check it on:** 500 hand-checked forms from the native reviewer [I].
   - **Effort:** about 3–4 days on top of the Tagalog analyser [I].
2. **Three-way span tagger** (Cebuano, English, Tagalog). It extends the Tagalog English-span
   tagger with a Tagalog lexicon, which the `tl` build already produces.
   - The hard cases are words shared by both Philippine languages, and Spanish loans.
   - Function words decide: *ang*, *sa* and *og* against *ng*, *po* and *naman*.
   - **Effort:** about 2–3 days [I].
3. **First list from FLEURS plus the first 300–500 pool videos.** Compare it with
   bot-filtered FineWeb-2, as `lingala-frequency.md` §5 does.
4. **Add radio** where permission allows, then re-rank.
5. **Hand lists**, pinned so a noisy corpus cannot drop them:
   - kin and address titles;
   - particles;
   - the three number systems;
   - markers and pronouns;
   - the three wheres.

---

## 3. Content sources for the feed and marketing

YouTube subscriber and video counts were read from each channel page today by script [V S18].
Search medians are from one first-page query each, read today: noisy ranks, not volumes.
The language mix of each channel is my judgement [I]. **Every channel needs a native
reviewer's sign-off before it enters the allowlist.**

**Demand signal (first-page median views, today)** [V S18]:

| Query | Median views |
|---|---|
| "bisaya vlog" | 206,034 |
| "bisaya comedy" | 978,807 |
| "bisaya funny video" | 1,019,604 |
| "bisaya prank" | 1,351,602 |
| "bisaya song" | 1,243,098 |
| "cebuano song" | 2,476,843 |
| "learn cebuano" | 29,762 |
| "learn bisaya" | 26,099 |
| "balitang bisdak" | 15,408 |

The opportunity study measured 388,043 for "bisaya vlog" earlier
[V-doc: `language-opportunity-research.md` S28]. The difference is sampling noise.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers, videos [V] | Notes [I unless stated] |
|---|---|---|---|
| **Vines and comedy** | Siquijor Viners Production (https://www.youtube.com/@siquijorvinersofficial) | 319K, 125 | Bisaya comedy skits since 2017 [V: channel description]; one skit has 3.2M views [V] |
| | Marjung (https://www.youtube.com/@Marjung_BisayaVines) | 233K, 185 | "Bisaya Vines" comedy [V: description] |
| | Jam Pagola Official (https://www.youtube.com/@jampagola07) | 166K, 245 | Bisaya vines; 550K–620K-view uploads [V] |
| | Tres Wais TV (https://www.youtube.com/@treswaistv) | 96.7K, 957 | "English to Bisaya challenge" (1.75M views [V]): the translation-challenge format |
| | Kentoy Official 2.0 (https://www.youtube.com/@KentoyOfficial2.0) | 29.4K, 57 | Bisaya vines; 1.9M–2.5M-view uploads [V] |
| | Bisaya Bay (https://www.youtube.com/@bisayabay) | 11.9K, 60 | Episodic Bisaya romance series ("How We Met", episodes 1–3 [V]): a model for the long-form series idea |
| | Davao Conyo Vlogs (https://www.youtube.com/@Davaoconyovlogs) | 3.4K, 11 | Davao conyo comedy (Bisaya, Tagalog and English). Main audience is on TikTok; titled "TikTok's Creator of the Year" in Philippine STAR and PEP videos [V: video titles] |
| **Vlogs** | Kryzzzie (https://www.youtube.com/@kryzzzie) | 1.66M, 30 | Cebu life and style; mostly English with Bisaya; "teaching kids Bisaya" episode [V title] |
| | Eysi (https://www.youtube.com/@TheRealEysi) | 168K, 72 | Commentary by a Bisaya vlogger [V title] |
| | Felix Henk (https://www.youtube.com/@FelixHenk) | 3.04K, 43 | German expat married into a Filipino family in Surigao City [V: description]; the partner and expat audience itself |
| **Entertainment and talk** | ABS-CBN Entertainment (https://www.youtube.com/@abscbnentertainment) | 55.5M, 266K | *Kuan On One*: a Bisaya-language celebrity talk show; episodes 0.8M–2.6M views [V: search results]; official uploads only |
| **News (TV)** | GMA Regional TV (https://www.youtube.com/@GMARegionalTV) | 1.15M, 166K | *Balitang Bisdak* daily newscast in Cebuano (7 December 2026 edition seen [V]) |
| **News (radio)** | DYHP RMN Cebu (https://www.youtube.com/@dyhprmncebu612) | 357K, 1.2K | 612 kHz, Capitol Site, Cebu City [V: description]; *Unang Radyo Unang Balita*, *Sumbonganan* call-ins |
| | 90.7 Brigada News FM Cebu (https://www.youtube.com/@BrigadaNewsFMCebu) | 3.27K, 1.1K | FM news and talk; live streams |
| | Bombo Radyo Cebu (https://www.youtube.com/@bombocebu) | 3.18K, 2.3K | DYMF 963 kHz [V: description]; short Cebuano news clips |
| | SunStar Philippines (https://www.youtube.com/@SunStarPhilippines) | 48.5K, 7.5K | Mostly English video; its Superbalita papers are Cebuano (§3.3) |
| | Atty. Ruphil Bañoc (https://www.youtube.com/@RuphilFernandezBanoc) | count not read | DYHP commentary (*Straight to the Point*); 60K–135K-view political episodes [V]; opinion: label it, never use it for neutral news |
| **Music** | Vic Desucatan (https://www.youtube.com/@vicdesucatan) | 710K, 796 | Bisaya parody and reggae versions (about 1M views [V]); comedy plus music, strong for `social-song` |
| | Karencitta (https://www.youtube.com/channel/UCtrx3YdtHPSDcJ1SXwuzwww) | 404K, 79 | Cebuana rapper and singer; "Cebuana" has 34.7M views [V] |
| | Jerron Gutana (https://www.youtube.com/@jerrongutana) | 352K, 84 | "Bisaya version" covers of Tagalog hits (up to 980K views [V]): a natural Tagalog-to-Cebuano comparison |
| | Bisayang Pinulongan Official (https://www.youtube.com/@BisayangPinulonganOfficial) | 26K, 69 | Bisrock lyric videos (The Agadiers, Abscond, 1017) [V: titles]; check which uploads are licensed |
| | Missing Filemon (https://www.youtube.com/channel/UCCad3EvnUPXkReCWF__BrpQ) | 29.2K, 56 | Cebu City Bisrock band [V: description]; their Wish 107.5 live session has 2.0M views [V] |
| | Jhay-know (https://www.youtube.com/channel/UCnMsPhBGLsETfXBd11e9H_Q) | 17.8K, 7 | Bisaya rap and reggae originals [V: description]; filter lyrics |
| | Kuya Bryan (https://www.youtube.com/@KuyaBryan) | 4.17K, 95 | "Original Bisaya Music" by Bisaya songwriters [V: description]; "BISAYA" (Gerlyn Abaño and Johnel Bucog) has 20.7M views [V] |
| | Wish 107.5 (https://www.youtube.com/@WishFM1075official) | count not read today (16.1M [V-doc: `tl.md` §3.1]) | Wish Bus live sessions by Bisaya bands |
| **Kids** | Lexa Jane's Play and Learn (https://www.youtube.com/@lexajanesplayandlearn) | 63.6K, 224 | Cebuano nursery rhymes with actions [V: titles]; A1 |
| | Puddy Rock! (https://www.youtube.com/@PuddyRock) | 48.9K, 279 | "Fun way to learn Bisaya" songs and lullabies [V: title] |
| | Huni-huni (https://www.youtube.com/@Hunihuniph) | 22.4K, 54 | Songs made for mother-tongue education [V: description] |
| | MUNI MUNI TV PH (https://www.youtube.com/@MuniMuniTVPH) | 214K, 1.1K | Mostly Tagalog; has a Bisaya nursery-rhyme compilation [V: title] |
| **Learning** | Bisaya Classroom by Jonah (https://www.youtube.com/@bisayaclassroombyjonah3891) | 35.5K, 99 | Learner-directed; a 624K-view crash course [V]; possible creator partner |
| | Cebuano101 (https://www.youtube.com/@cebuano101) | 29.3K, 564 | Judy, Cebu-based, teaches conversational Cebuano [V: description]; possible partner |
| | Cebuano (Bisaya) with Ares & Sirena (https://www.youtube.com/@SirenaAres) | 176, 3 | "Spoken Cebuano", real conversation [V: description]; tiny but on-message |
| **Stories and drama** | Estoryang Kahadlokan (https://www.youtube.com/@EstoryangKahadlokan) | 3.03K, 109 | Bisaya horror stories, narrated [V: titles]; B1–B2 listening, `social-story` style |
| | Bisaya Radio Drama (https://www.youtube.com/@bisayaradiodrama) | 5.21K, 209 | Re-uploads of radio drama (*Handumanan sa Usa ka Awit*) [V: titles]; **rights unclear: do not use** |

**Not checked:**
- Super Radyo DYSS Cebu: the search returned nothing today.
- TikTok and Facebook pages, where much Bisaya comedy lives (Davao Conyo for one): the feed is
  YouTube-based, so this matters for marketing only.

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **DYHP RMN Cebu** (612 kHz) | YouTube in §3.1 | AM news, call-ins (*Sumbonganan*), commentary |
| **Bombo Radyo Cebu** (DYMF 963 kHz) | https://www.bomboradyo.com/cebu/ (Cebuano headlines today); YouTube in §3.1 | Short news items; the national network also broadcasts in Tagalog, so filter by station |
| **Brigada News FM Cebu** (90.7) | YouTube in §3.1; brigadanews.ph returned 403 | FM news and talk |
| **Aksyon Radyo Cebu** (DYRC 648 kHz) | Station ID video seen in search | Not checked further |
| **GMA Regional TV** | https://www.gmanetwork.com/regionaltv/ (responds); YouTube in §3.1 | *Balitang Bisdak* (Cebu) and *One Mindanao* |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today | Notes [I] |
|---|---|---|---|
| **SunStar Superbalita Cebu** | https://www.sunstar.com.ph/superbalita-cebu | **Cebuano**, with some English items [V: page title "Mga bag-ong balita sa Cebu City"; headlines such as "TCH gihimong discipline zone"] | Best everyday-Cebuano news text |
| **Banat** (Philstar) | https://www.philstar.com/banat | **Cebuano** [V: "a Cebuano-language local tabloid"; headlines read] | Tabloid register; C1 `literary-and-journalistic-register` |
| **Bombo Radyo Cebu** | https://www.bomboradyo.com/cebu/ | **Cebuano** [V: headlines read] | Short broadcast-style items |
| **SunStar Superbalita Davao** | https://www.sunstar.com.ph/superbalita-davao | **Cebuano** [V]; some items read were dated 2025 | Mindanao news; check freshness |
| **The Freeman** (Philstar) | https://www.philstar.com/the-freeman | English [V] | Cebu's oldest newspaper [V: page description]; for `source_language: en` |
| **Cebu Daily News** (Inquirer) | cebudailynews.inquirer.net | 403 to the script [V]; English [I] | For `source_language: en` |
| **Bisaya Magasin** (Liwayway Publishing) | liwayway.com.ph reset the connection [V] | Cebuano literary magazine [I] | For C1–C2 literary register; check by hand |

**Feed-ready English-source stories for `social-news` with `source_language: en`:** Cebu stories
from The Freeman and SunStar that Cebuanos already know [I].

### 3.4 Music scene and artists

**Scene** [I unless a count is given in §3.1]:
- **Bisrock** (Bisaya rock): Missing Filemon, Junior Kilat, Phylum ("Sabot Sabot" lyric video
  1.8M views [V]), The Agadiers, Abscond, 1017.
- **Bisaya reggae:** Junior Kilat, Jhay-know, and countless "Bisaya reggae" covers.
- **Rap and hip-hop:** Karencitta, Jhay-know, Mactown.
- **"Original Bisaya Music" (OBM)** pop and ballads: Kuya Bryan's songwriters.
- **Bisaya-version covers** of Tagalog hits: Jerron Gutana.
- **Novelty and comedy songs:** Vic Desucatan's parodies.
- **Classics everyone knows:** Max Surban, Yoyoy Villame and the folk song "Si Pilemon"
  (5.3M views for one upload [V]). Most classic uploads are third-party, so licensing must be
  checked.

**For the feed:**
- **Best sources:** official channels and live sessions (Wish 107.5).
- **Lyrics rights:** quote at most the two lines `social-song` allows. Rap and reggae lyrics
  need the content filter.
- **Christmas:** "Bisaya Christmas songs" compilations are a strong seasonal pull (2.7M views
  for one [V]).

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| **Unsa'y Cheka Sa Parlor (UCSP)** | https://www.youtube.com/@UCSP-ph (11.5K, 108 [V]) | Podcast built on Bisaya gay lingo [V: description]; C1 recognition (`youth-slang-recognition-ceb`); present respectfully |
| **Bitokbitok University** | https://www.youtube.com/@BitokbitokUniversity (96.6K, 15 [V]) | "Bisaya podcast" episodes from Surigao [V: description] |
| **A Life Of A Bai Podcast** | https://www.youtube.com/@alifeofabaipodcast (6.91K, 159 [V]) | Cebu interviews; language mix unknown [I] |
| **Kuan On One** (ABS-CBN) | §3.1 | Talk show; the strongest long-form listening source found |

### 3.6 Marketing fit

- **`social-viral`:** Bisaya vines (Siquijor Viners, Marjung, Kentoy) and the
  translation-challenge format. "English to Bisaya challenge" has 1.75M views and "Bisaya to
  Tagalog to English" 563K [V].
- **`social-understand`:** a live trend fits it well. One PH covered Charlie Puth being
  "flooded with Bisaya comments" on TikTok six days ago, and "Latinos react to Davao Conyo"
  has 147K views [V: titles]. Outsiders meeting Bisaya is a ready-made hook.
- **`social-news`:** Superbalita Cebu, Banat, Bombo Radyo Cebu, *Balitang Bisdak*.
- **`social-song`:** Vic Desucatan parodies, Bisrock, Bisaya-version covers.
- **`social-story`:** Sinulog (the January festival), Magellan and Lapulapu, Bisaya horror
  stories (*aswang* folklore, told respectfully).
- **`social-phrase`:**
  - *ambot*, *lagi*, *bitaw*, *kalami*, *mingaw*;
  - "no *po* in Cebuano";
  - the three wheres.
- **Pitch** [I]: "Talk to your Bisaya family, not just about them."

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **Manual captions** where the channel has them. 2. **Google Chirp 2** `ceb-PH` (asia-southeast1, europe-west4, us-central1; model adaptation and word confidence), with Chirp as fallback. 3. **ElevenLabs Scribe v3** with language `ceb` (listed; no accuracy bucket). 4. **Omnilingual `ceb_Latn`** on the speech worker. 5. An LLM correction pass for English and Tagalog spans. **YouTube automatic captions for Cebuano: not confirmed** (the check was rate-limited today); assume none until the bake-off | Chirp [V S4]. Scribe [V S1: Cebuano listed; absent from every WER bucket]. Omnilingual [V S6]. YouTube [I] |
| **Open or own ASR** (bake-off, alignment, own model) | **Omnilingual ASR `ceb_Latn`:** 196.8 training hours, published CER 2.0 (7B LLM-ASR), Apache-2.0. **MMS-1b-all** adapter `ceb` (CC BY-NC, pre-commercial only). **Whisper:** no Cebuano | Omnilingual [V S6]. MMS [V S7]. Whisper tokenizer has `tl` but no `ceb` [V S13] |
| **Live / learner ASR** | **Start as `chunked`** (Okiri's speech worker, Omnilingual `ceb_Latn`), like `ln` and `ht`. `ceb` has no entry in `speak.routing.recognisers` today [V S8]. Candidates for `liveTarget` after the bake-off: (a) **Scribe v3 Live** with `ceb`, if the realtime model accepts it, with multilingual mode for Bislish; (b) **Google Chirp 2 streaming** `ceb-PH`. **Not candidates:** Deepgram (no Cebuano) and Azure real-time (no `ceb-PH`). LLM span detection after the session, as in every tier | Deepgram [V S3: Tagalog listed, no Cebuano]. Azure [V S5: `ceb-PH` only in the fast-transcription table, marked ❌ for fast transcription and ✅ for LLM Speech]. Scribe realtime coverage [I, test it]. Chirp 2 streaming [I, test it] |
| **ElevenLabs Agents** (calls and scenarios) | **Untested.** `ceb` is not in `agentLanguages` [V S8]. Test it by creating a test agent with language `ceb`, as was done for the others on 8 December. Flash v2.5 lacks Cebuano [V S2], so the agent needs a voice model that has it (v3 Conversational or v4 Turbo [V S2]). If Agents reject `ceb`, scenes run on the chunked path with ElevenLabs TTS, as for `ht` and `ln` | [V S2, S8]; test [I] |
| **TTS** | 1. **ElevenLabs v4 or v3** with language `ceb`. Library voices labelled Cebuano: "Johnson Cabiling Pansoy" (male, `ceb-standard`) and "Jake" (`ceb-standard`). "Dodong Macoy" and "Ate Marcela" (Dumaguete) are described as Cebuano voice artists. Several Filipino voices carry the accent label `fil-cebuano`. 2. **MMS-TTS `ceb`** (CC BY-NC) for pre-commercial reference audio only. **Azure has no Cebuano voice** | ElevenLabs models [V S2]. Voice library search through the ElevenLabs connector, read-only, no credits [V S9]. MMS-TTS [V S10]. Azure [V S5] |
| **Omnilingual / MMS ids** | Omnilingual `ceb_Latn`; MMS-1b-all adapter `ceb` (`adapter.ceb.safetensors`, `vocabs/ceb.txt`); MMS-TTS `facebook/mms-tts-ceb`; ISO 639-3 `ceb`; FLEURS `ceb_ph`; NLLB and FLORES+ `ceb_Latn`. Related Omnilingual ids for the Tagalog side: `fil_Latn`, `tgl_Latn`; neighbours: `hil_Latn` (Hiligaynon), `war_Latn` (Waray) | [V S6, S7, S10, S12] |
| **Pronunciation feedback** | **No vendor scorer.** Azure pronunciation assessment does not list `ceb-PH`. Use **the scorer Okiri builds for Tagalog** (`tl.md` §4): (1) transcript-level checks (wrong word, voice affix or particle); (2) a **forced-alignment, goodness-of-pronunciation score** from Omnilingual `ceb_Latn` (Apache-2.0) against a lexicon that marks stress and the glottal stop; (3) comparison with ElevenLabs reference audio for stress and melody. The KWF accent marks (§1) give the lexicon its stress notation. The card is tolerant at launch and outside level-up (D8); the owner accepted less exact feedback | Azure [V S5]. Approach [I] |
| **Translation** | LLM first. **Google Translate** (`ceb`) and NLLB-200 (`ceb_Latn`) as cross-checks | [V S11, S12] |

**Bake-off (LX-2), to add before launch.**
- **Test material:**
  - 40 real clips from the §3 channels (vines, *Balitang Bisdak*, radio, *Kuan On One*), half
    Metro Cebu and half Mindanao;
  - the 40 FLEURS `ceb_ph` test sentences chosen by the existing hash rule;
  - 50 learner attempts.
- **Systems:** Chirp 2, Chirp, Scribe v3 (batch and Live), Azure LLM Speech, Omnilingual and
  MMS.
- **Scoring:**
  - WER and CER on Cebuano spans;
  - span accuracy on English and Tagalog spans;
  - spelling-normalised WER (o/u, e/i, contractions) next to the raw figure.

  Read speech flatters every system [V-doc: `launch-languages.md` §2.3].
- **Decision rule** [I]: if a live system's normalised WER on learner lines is within about 5
  points of the chunked worker's, route `ceb` to it as `liveTarget`; otherwise keep `chunked`.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer"**, with a native reviewer pass on shared content in
the launch window. This is a quality step, not a beta label.

**Quick assessment, reasoning only, not measured** [I]:
- **Resources:** Cebuano has 20M speakers
  [V-doc: `language-opportunity-research.md` S26] but much less natural web text than Tagalog.
  Its biggest web resource, Wikipedia, is bot-generated [V S15], so models have seen a lot of
  formulaic Cebuano and relatively little conversation.
- **What works:** frontier models write grammatical Cebuano and gloss it well.
- **Typical failures:**
  - **Tagalog interference:** *ng*, *po*, *naman*, *kasi*, Tagalog verb forms;
  - formal or Bible-like register that nobody speaks;
  - wrong voice with definite objects;
  - unnatural or missing particles (*man*, *diay*, *gyud*);
  - *asa*/*diin*/*hain* and *og*/*ug* confusion;
  - Bislish switches in the wrong places.

**What tier 2 means here:**
- native-written few-shot examples for each content type (vine-style dialogue, news rewrite,
  Kiri chat), covering the Bislish style at each level;
- an automatic **Tagalog-leak check**: Tagalog function words in Cebuano output, using the
  span tagger's lexicon;
- a second-model cross-check;
- per-learner rewrites constrained as `launch-languages.md` §2.4 describes.

**To measure in LX-2:**
- FLORES+ both ways (`ceb_Latn` [V S12]), and Belebele `ceb_Latn` reading [V S12];
- a 50-item native rating of generated dialogue for naturalness (1–5), with the target ≥ 4;
- the rate of Tagalog leaks per 1,000 words.

**Translation:** Google Translate supports Cebuano as `ceb` [V S11]. Use it as a cross-check,
not as the writer.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Language, not dialect.** Cebuano is a language with about 20 million native speakers.
  Never call it a "dialect" of Filipino. Present Bisaya pride (*Bisdak*) positively; the word
  is used in GMA's own newscast title [V].
- **Manila-centrism and the "Bisaya" stereotype.** National media have long cast Bisaya
  characters as maids, drivers or comic relief, and mocked the "Bisaya accent" (e/i and o/u
  swaps in English and Tagalog). Rules:
  - never imitate the accent in marketing or `social-*` videos;
  - never use accent jokes;
  - never frame Bisaya speakers as less educated.
- **Naming.** "Cebuano" against "Bisaya" is identity-laden. Mindanao speakers in particular may
  reject "Cebuano" [V S16]. Use "Cebuano (Bisaya)" and listen to partners.
- **Tagalog in Cebuano.** Do not present Tagalog words as "more correct". Present Davao's
  Tagalog-mixing as a real local variety, not as bad Cebuano.
- **Politics.** Mindanao and Davao politics are polarised and personal (the Dutertes, the ICC
  case, the Vice President's impeachment). Today's Bombo Radyo Cebu and DYHP headlines
  include the Davao death-squad case and the Vice President's wealth hearing [V S18, S20].
  - Never auto-publish political items.
  - Balance sources and label commentary (Atty. Bañoc's programme) as opinion.
- **Religion.** Cebu is strongly Catholic, and Sinulog honours the Santo Niño. Treat it as
  faith first and festival second, with no jokes. Mindanao also has large Muslim and
  Indigenous (Lumad) communities with their own languages; do not imply that Cebuano is
  everyone's language there.
- **Gender and LGBTQ+.** Bisaya gay lingo and *bayot* comedy are mainstream (the UCSP podcast).
  Present them respectfully. *Bayot* can be used as a slur, so treat it under
  `strong-language-awareness`.
- **Appearance.** Teasing about skin colour and weight is common in vines. Do not pick such
  clips for marketing.
- **Partners and expats.** Relationships between foreign men and Filipino women are a
  sensitive stereotype. Marketing to partners must show couples and families with dignity,
  never "learn Bisaya to meet women" framing.
- **Disasters and poverty.** Typhoons (Odette/Rai in 2021 [I]) and earthquakes (Bohol 2013
  [I]): present them with dignity, never as spectacle.
- **Mother-tongue education.** Republic Act 12027 (October 2024) ended mother-tongue
  instruction as the default medium for Kindergarten to Grade 3 [V S21], and Cebuano was
  central to that debate [V S21]. It is a live topic for Cebuano advocates: a reason to
  partner with them, and a topic to handle neutrally.

**Community partners worth approaching** [I]:
- **Language institutions:**
  - the **Komisyon sa Wikang Filipino**, publisher of the 2022 guide;
  - the language centres that wrote the guide: **University of San Carlos, Cebu Normal
    University, Cebu Technological University** [V S17];
  - the **University of the Philippines Cebu**.
- **Literary groups:** *Bathalan-ong Halad sa Dagang* (BATHALAD), the Cebuano writers' group,
  and *Bisaya Magasin*.
- **Media:** DYHP, Bombo Radyo Cebu, Brigada and GMA Regional TV. Ask for transcript-only use of
  broadcasts (§2) and for clip permissions.
- **Creators:**
  - learner channels as launch partners (Bisaya Classroom by Jonah, Cebuano101);
  - one or two comedy creators for marketing (Siquijor Viners, Vic Desucatan);
  - an expat creator for the partner audience (Felix Henk).
- **Heritage:** Filipino student associations in the US with Visayan members, and Visayan
  community associations (for example in Hawai'i and California).
- **Data:** Mozilla Common Voice. Propose a Cebuano locale (none exists [V S14]), sponsor
  sentence collection with a university partner, and give back CC0 data.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **No proven live ASR** [V S3, S5] | Kiri's live speaking may lag or mishear | `chunked` first (as `ln`, `ht`); bake-off Scribe Live and Chirp 2 streaming; owner accepted different routing |
| **Agents untested for `ceb`; Flash v2.5 lacks Cebuano** [V S2, S8] | Live calls may not work in the Agents product | Test on day 1; fall back to the chunked scene path with v3/v4 TTS |
| **Tagalog leaking into generated Cebuano** [I] | Content sounds Manila-made; native viewers notice at once | Tier 2 writer, Tagalog-leak check, native review of shared content |
| **Bot-polluted web text** [V S15] | Frequency list and lexicon skewed to place-name stubs | Real speech first; bot filter on FineWeb-2; exclude Wikipedia |
| **No captions on most Bisaya videos** [I] | Thin caption supply for the feed and the frequency list | Chirp 2 or Scribe captioning for allowlisted clips; bake-off to choose |
| **Voice grammar and the verb system** [I] | Drop-off at A2 | Spread over A2–B2; morpheme-level matchers; many feed examples |
| **No pronunciation-assessment vendor** [V S5] | Pronunciation card less exact | The shared own GOP scorer; tolerant at launch; owner accepted |
| **Political, religious and accent sensitivity** [I] | Trust and brand risk | Never-auto list in `social-checks`; accent rules in §6; balanced sources |
| **Music and TV rights** (many classic and drama uploads are third-party) [V: §3] | Takedowns | Official channels only; two-line lyric limit; drop the radio-drama re-uploads |
| **Example forms unverified** (most forms in the map are [I]) | Errors in core content | Native verification before content authoring (checklist step 1) |
| **Small learner channels** ("learn bisaya" median 26,099 [V]) | Weaker organic learner demand than Tagalog | Lead marketing with comedy and music (median ~1M [V]), target partners and expats; demand is a 2–3 out of 5 in the opportunity study [V-doc] |

**Full launch needs, and none of these exist yet:**
1. Native reviewers: two or more, from Metro Cebu and Mindanao.
2. The spoken frequency list, the Cebuano affix table and the three-way span tagger.
3. Bake-off results and a `ceb` entry in `speak.routing.recognisers`. `config.ts` has no `ceb`
   anywhere today [V S8].
4. An Agents test for `ceb`, and a decision on the voice model.
5. A curated, reviewed channel and news allowlist (§3).
6. Native-written few-shots for every content type, and Kiri's Cebuano persona prompt with the
   title rules (no *po*).
7. A Cebuano lexicon with stress and glottal-stop marks for the shared pronunciation scorer.
8. The heritage and Tagalog-speaker placement check.
9. Content authoring for 200 concepts with verified forms.
10. Store listing, marketing copy and per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I]. "Shared" marks steps that
reuse the Tagalog build, which is why Cebuano costs less than Tagalog.

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (Metro Cebu plus one Mindanao speaker). Verify the map's example forms and judgement calls 1–6 | 3–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `ceb` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no tones, span handling for English and Tagalog | 1 day (shared) | — |
| 3 | **Agents test:** create a test agent with language `ceb`, then record the result in `agentLanguages` or the fallback | 0.5 day | — |
| 4 | **Channel and news allowlist** from §3, reviewed natively; tag each source with level band, region and register | 2–3 days | 1 |
| 5 | **Caption pipeline:** Chirp 2 or Scribe for clips without captions, the span tagger, and a spelling normaliser with the KWF rules | 3 days (partly shared) | 2 |
| 6 | **Affix table plus first frequency list** (FLEURS plus the first 300–500 pool videos, bot-filtered web as a check), then radio with permission | 5–7 days (analyser engine shared) | 4, 5 |
| 7 | **LX-2 bake-off** on Bisaya clips and learner lines; set `speak.routing.recognisers.ceb` | 3–4 days | 5 |
| 8 | **LLM tier-2 setup:** native few-shots, the Tagalog-leak check, cross-check prompts, FLORES+ and naturalness ratings | 3–4 days | 1 |
| 9 | **Grader:** voice and verb-form matchers; Bislish acceptance list; Tagalog-word flags; spelling tolerance | 4–5 days (matcher framework shared) | 6 |
| 10 | **Concept bundle and content:** load the 200-row bundle and author A1–B1 first (135 concepts), then B2–C2 | 15–25 days of authoring plus review | 1, 8, 9 |
| 11 | **Kiri and scenes:** Cebuano persona with title rules; voice choice (Cebuano library voice on v3 or v4); scenario characters (market, jeepney, in-laws) | 2–3 days | 3, 7, 8 |
| 12 | **Pronunciation card:** Cebuano lexicon with stress and glottal stop; the shared Omnilingual scorer; reference audio | 3–5 days (scorer shared) | 6 |
| 13 | **Placement check** (heritage and Tagalog speakers; productive and receptive bands) | 2–3 days (shared design) | 9, 10 |
| 14 | **Marketing:** per-language accounts; first `social-viral`, `social-understand` and `social-song` items through `social-checks`; store listing | 3–5 days | 4, 11 |
| 15 | **Launch audit:** a native review of a sample from every content type, and a check of the sensitivity rules | 2–3 days | all |

**Rough total:** about 50–80 working days of engineering, authoring and review, run in parallel
tracks, provided the Tagalog build lands first [I]. If Cebuano is built before Tagalog, add
about 10–15 days for the analyser, scorer and span-tagger engines.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, supported languages and WER buckets (Cebuano listed for Scribe v3 and v2; absent from every bucket; multilingual mode with Scribe v3 Live): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models and languages (Cebuano `ceb` in Eleven v4, v4 Turbo, v3, v3 Conversational; Multilingual v2's 29 and Flash v2.5's 32 languages exclude it): https://elevenlabs.io/docs/models |
| S3 | Deepgram models and languages (Tagalog listed; no Cebuano): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Google Cloud Speech-to-Text supported languages (`ceb-PH` on chirp and chirp_2 in asia-southeast1, europe-west4 and us-central1): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S5 | Azure Speech language support (`ceb-PH` appears only in the fast-transcription table: fast transcription ❌, LLM Speech ✅; no real-time STT, TTS or pronunciation assessment for Cebuano): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`ceb_Latn` 196.8 h, CER 2.0; `fil_Latn` 72.1 h, CER 1.6; `hil_Latn`, `war_Latn`): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids (`ceb_Latn`, `fil_Latn`, `tgl_Latn`, `hil_Latn`, `war_Latn`): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (`adapter.ceb.bin`, `adapter.ceb.safetensors`, `vocabs/ceb.txt`; cc-by-nc-4.0): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` and `recognisers` have no `ceb` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector for "Cebuano" (11 results) and "Bisaya" (3 results); read-only, no credits spent |
| S10 | MMS-TTS Cebuano (`facebook/mms-tts-ceb`, VITS, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-ceb |
| S11 | Google Cloud Translation languages (Cebuano `ceb`): https://docs.cloud.google.com/translate/docs/languages |
| S12 | FLEURS `ceb_ph` transcripts (train, dev, test TSVs): https://huggingface.co/datasets/google/fleurs/tree/main/data/ceb_ph ; NLLB-200 codes (`ceb_Latn`): https://huggingface.co/facebook/nllb-200-distilled-600M/resolve/main/special_tokens_map.json ; FLORES+ dev (`dev/ceb_Latn.jsonl`): https://huggingface.co/datasets/openlanguagedata/flores_plus ; Belebele (`data/ceb_Latn.jsonl`): https://huggingface.co/datasets/facebook/belebele |
| S13 | Whisper tokenizer language list (`tl` present, no `ceb`): https://raw.githubusercontent.com/openai/whisper/main/whisper/tokenizer.py |
| S14 | Common Voice language stats (no `ceb` locale; `tl` 0 hours; `hil` 0 hours): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | Wikipedia, "Cebuano Wikipedia" (6,116,383 articles; nearly all bot-created; Lsjbot from December 2012): https://en.wikipedia.org/wiki/Cebuano_Wikipedia. The ceb.wikipedia.org statistics API returned HTTP 429 to the script |
| S16 | Wikipedia, "Cebuano language" (speakers, dialects, Sialo standard, vowels, naming, Bislish, Davao mixing): https://en.wikipedia.org/wiki/Cebuano_language |
| S17 | KWF, *Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)*, 2022, ISBN 978-621-450-278-3, read in full: https://kwfwikaatkultura.ph/wp-content/uploads/2024/03/Sebwano.pdf |
| S18 | YouTube search result pages (https://www.youtube.com/results?search_query=...) for 39 queries, and the channel page of every channel in §3.1 (subscriber and video counts read by script) |
| S19 | FineWeb-2 card and file tree (`ceb_Latn` config; train parquet 278,729,603 bytes; test 2,891,938 bytes; ODC-By; GlotLID caveat): https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 |
| S20 | News sites read by script for title and headlines: Superbalita Cebu, Superbalita Davao, Banat, The Freeman, Bombo Radyo Cebu, GMA Regional TV; Cebu Daily News and Brigada returned 403; liwayway.com.ph reset the connection |
| S21 | RA 12027 coverage found by web search: Inquirer (https://newsinfo.inquirer.net/1992046/use-of-mother-tongue-as-mode-of-instruction-ends-as-bill-lapses-into-law), Cebu Daily News (https://cebudailynews.inquirer.net/600005/use-of-mother-tongue-as-medium-of-instruction-ends/amp), the law text (https://lawphil.net/statutes/repacts/ra2024/ra_12027_2024.html), DepEd IRR (https://www.deped.gov.ph/2025/05/28/implementing-rules-and-regulations-of-republic-act-no-12027-titled-an-act-discontinuing-the-use-of-the-mother-tongue-as-medium-of-instruction-from-kindergarten-to-grade-3-providing-for-its-optional/); read through search summaries, not opened |
| — | Repository: `docs/language-opportunity-research.md` (Cebuano row; S6, S26, S28), `docs/launch-languages.md` (§2.3–2.5), `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/languages/tl.md`, `docs/curriculum/tl.md`, `docs/curriculum/ceb.md` |

**Method.**
- **Downloads** went into a session scratch folder and were treated as untrusted data:
  - FLEURS TSVs;
  - the Omnilingual CSV and id list;
  - the MMS and FineWeb-2 metadata;
  - the KWF PDF;
  - YouTube and news pages.

  They were parsed only, by scripts run with `python3 -I` or `pdftotext`.
- **Rate limits.** YouTube rate-limited the caption-track check (HTTP 429), so automatic
  captions are [I].
- **Nothing else changed.** Nothing in the repository changed except this file and
  `docs/curriculum/ceb.md`. No ASR or TTS was run, no ElevenLabs agent was created, and no
  credits were spent.
