# isiZulu (`zu`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/zu.md` (197 concepts, A1–C2, passes `validate.py`).

**The owner's question (8 December 2026):** how well could Okiri serve isiZulu at **full launch
level** (no beta label, content as immersive as French or Spanish), and what is available online to
close each gap? This brief answers it and does not assume the decision.

**Owner constraints applied throughout:**
- **No native or volunteer reviewer panel.** Where a gap cannot be closed without a human isiZulu
  speaker, this brief says so and proposes the cheapest compliant option (a paid professional
  linguist for a bounded one-off job) as an owner decision (§7.3).
- **No AI likeness of real people.** No cloned voices or generated faces of real artists,
  presenters or creators; voices are designed or recorded with a commercial release.
- **Licences must allow commercial use, or are flagged** (⚑ in the tables).

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[M]** measured here (counts on downloaded text only; no audio, no models).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.
- **[M: round4b]** measured on 8 December 2026 by the round-4b measurement agent (40 FLORES
  sentences or 40 FLEURS utterances per cell, 95% bootstrap intervals; method and scripts in
  `ios/tools/language-readiness/round4b/RESULTS.md`). Filled in by the round-4b synthesizer;
  where nothing was measured, the cell says "not measured" and why.

---

## 0. Summary

**isiZulu is the best-served African language Okiri has looked at after Swahili. Captions, live
recognition, translation and LLM support all have a commercial route today. The real gaps are
voice variety, pronunciation scoring, a spoken frequency list, and the quality of generated
isiZulu without native review.**

**What works today:**
- **YouTube automatic captions include Zulu** [V S1]. Somali, Hausa and Haitian Creole do not have
  them. Most feed clips arrive with captions (quality unmeasured).
- **Five commercial ASR routes list `zu-ZA`:**
  - Azure real-time, batch and fast transcription, plus Azure LLM Speech [V S6];
  - AWS Transcribe batch **and streaming** [V S7];
  - Google `chirp`, `chirp_2` and `chirp_3` [V S5];
  - Deepgram **Nova-3 monolingual `zu`** [V S4], a `liveTarget` route like Swahili's;
  - ElevenLabs Scribe, in the "Moderate" bucket (over 25% to 50% WER) [V S2].
- **Regional vendor:** Lelapa AI's Vulavula lists isiZulu ASR and translation as production-ready
  [V S8].
- **TTS:**
  - ElevenLabs Eleven v4 and v4 Turbo list Zulu; v3, Multilingual v2 and Flash do not [V S3];
  - Azure has two neural voices, `zu-ZA-ThandoNeural` (female) and `zu-ZA-ThembaNeural` (male)
    [V S6].
- **Agents:** `zu` is in `config.ts` `agentLanguages` [V S10]. Recognition quality inside Agents is
  unmeasured.
- **LLM signal:** on IrokoBench, GPT-4o scores 67.5 (AfriXNLI), 68.2 (AfriMMLU) and 57.2 (AfriMGSM)
  in isiZulu, against 89.2, 87.4 and 84.0 in English [V S12]. Usable, clearly weaker than English.
- **Open data is unusually rich:**
  - NCHLT isiZulu speech (about 56 h, CC BY 3.0) [V S13];
  - South African Next Voices (Swivuriso), 500 h of isiZulu, CC BY 4.0, ASR only (TTS use
    prohibited) [V S14];
  - an L2-learner speech corpus annotated for pronunciation errors (CC BY-SA 4.0) [V S15];
  - several Apache, MIT and CC BY fine-tuned ASR checkpoints [V S16].
- **Measured open ASR:** MMS 33.3% WER, Omnilingual 1B 28.4% WER and 5.5% CER on 40 FLEURS
  utterances (paired −4.8 WER in Omnilingual's favour, significant). The click letters *c*, *q*,
  *x* survive only 50–92% of the time, mostly confused with each other [M: round4b; first run
  V-doc: `omnilingual-vs-mms.md`].
- **Measured LLM translation:** English→isiZulu chrF++ 52.5 and 55.5 on two 40-sentence FLORES
  samples, about 3 points above NLLB-600M [M: round4b]. Good enough to generate with checks.
- **Demand:** Duolingo's Zulu course has about 720,600 learners from English [V-doc:
  `language-opportunity-research.md`]. About 12M L1 speakers [V-doc], and far more L2 speakers
  inside South Africa [I].

**The weak legs:**
1. **Voices.** One commercial voice family on ElevenLabs (v4 only, not the low-latency models) and
   two Azure voices. No open TTS corpus is usable commercially: Lwazi TTS is CC BY-NC-ND [V S17],
   and Next Voices forbids TTS use [V S14].
2. **Pronunciation assessment.** No vendor covers isiZulu; Azure's 33 locales exclude `zu-ZA`
   [V S6].
3. **Frequency list.** OPUS has **no OpenSubtitles en–zu** and only 72 Tatoeba pairs [V S19], so
   the list must come from captions and radio, with a morphological analyser because isiZulu is
   written conjunctively.
4. **Generated text without native review.** Agreement, concord and register errors are the
   expected failure [I], and the owner rules out a panel.

**Verdict (detail in §7.4):** *full launch is feasible with work.* About 55–80 working days,
mostly in caption checking, the analyser and frequency list, voices, the pronunciation scorer and
content authoring. Full launch quality is **not** reachable without one paid linguist one-off
(about 6–8 days); this is offered as an owner decision.

---

## 1. Dialect and orthography

- **Variety taught: standard isiZulu**, the written standard of schools, Isolezwe, Ilanga, SABC
  Izindaba and Ukhozi FM [I]. It is KwaZulu-Natal-based [I].
  - **Accepted and labelled:**
    - urban Durban and Gauteng isiZulu with English mixing;
    - English numbers, prices and times in speech;
    - known spelling variants (*namuhla*/*namhlanje*, both in FLEURS [V-att]).
  - **Recognition only:** iscamtho (township slang), youth slang, hlonipha avoidance words,
    Zimbabwean Ndebele and other regional accents.
- **Orthography:** the isiZulu spelling and orthography rules of the isiZulu National Language
  Body (PanSALB). PanSALB published revised rules in a July 2023 Gazette notice [V S20]. Their text
  was not read in this pass.
  - **Conjunctive writing:** concords and markers are joined to the verb, and locatives and
    possessives to the noun [V, secondary S21].
  - **Capitals inside words** (*eThekwini*, *eGauteng*) and **hyphens before loans and acronyms**
    (*yi-albhamu*, *nge-GNU*) [V-att: Isolezwe, Ilanga headlines today].
  - **No written tone or vowel length** [I].
  - **Real text is inconsistent.** Scholars report uneven application of the rules in newspapers
    and SABC news [V, secondary S21]; the grader folds known variants (`curriculum/zu.md`).
- **Script, fonts, keyboards:** Latin script with no diacritics. Any Latin keyboard types isiZulu,
  and system fonts cover it [I]. Gboard and the iOS keyboard list have isiZulu layouts for
  autocorrect [I, verify]. No font or IME work is needed.
- **Naming:** "isiZulu" in the app and in isiZulu text; "Zulu" in English store copy.
- **Code-switching:** English words and numbers are normal in city speech [I]. English spans are
  kept and tagged in captions and not counted as isiZulu vocabulary. The grader accepts the English
  words natives use and never requires them.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks **lemmas** (stems with class, verb roots), not
word forms.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts**: YouTube automatic captions [V S1], checked by a second recogniser (§4); uploaded captions where they exist | Real speech: talk, vlogs, news, drama, comedy, music | Grows with the pool; target ≥ 1.5–2M running words before ranking [I] | Transcripts for counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Ukhozi FM and SABC Izindaba** transcribed by the speech worker (§3.2) | Spoken radio and news isiZulu, standard register | Target 30–50 h [I] | Counting only; audio rights stay with SABC [I] | Second ranking source; balances urban mixed speech |
| 3 | **FLEURS `zu_za`** | Read Wikipedia-style sentences | 4,066 rows, 1,970 unique sentences, 20.26 h, 30,221 running words, 15,320 word types [M] | CC BY 4.0 [V-doc] | First check list and ASR test set; formal register |
| 4 | **FineWeb-2 `zul_Latn`** | Web text | 71.7M words [V-doc: `african-languages.md`]; one train parquet of 218,755,118 bytes [V S18] | ODC-By 1.0 plus Common Crawl terms [V-doc] | Written comparison, spelling-variant table, analyser lexicon. Never the ranking source |
| 5 | **MADLAD-400 `zu`** | Web text, clean and noisy splits | First clean shard 94.0 MB, gzip [V S18] | ODC-By (dataset card) [V S18] | Lexicon attestation for the automated checks |
| 6 | **isiZulu Wikipedia** | Encyclopaedic text | 13,118 articles [V-doc] | CC BY-SA ⚑ (share-alike) | Not for ranking |
| 7 | **Government parallel text:** Vuk'uzenzele and ZA-gov-multilingual (dsfsi) | Plain-language government isiZulu, aligned with English | Not counted [I] | ⚑ Conflicting statements: CC BY-SA 4.0 (paper) vs CC BY 4.0 / MIT (repos) [V S22]; read the LICENSE files | B1–B2 reading model; MT test material |
| 8 | **OPUS en–zu** | Parallel text | NLLB mined 4.59M pairs (noisy), CCAligned 126K, wikimedia 16K, bible-uedin 15.9K, tico-19 3.1K, **Tatoeba 72; no OpenSubtitles** [V S19] | Per corpus | No subtitle list exists; NLLB pairs only as glossary candidates |
| 9 | **Common Voice `zu`** | — | 0.5 h recorded, **0 validated**, 14 speakers, open for contribution, 1,321 sentences [V S23] | CC0 | Nothing to use yet |

### 2.2 What to build first

1. **Morphological analyser.** **ZulMorph** (Pretorius and Bosch) is on PyPI as version 1.0.5
   (6 November 2025). It is listed as Apache-2.0 and needs foma [V S24]. One SADiLaR record still
   lists a Xerox non-commercial toolkit requirement [V S24]: confirm the licence file ⚑. A neural
   Nguni tagger (2025) is a fallback [V S24].
   - **Use:** strip concords, tense and mood markers, locatives and possessives, and fold
     coalesced vowels.
   - **Effort:** about 3–5 days to wrap and test [I].
2. **Spelling normaliser and variant table** (known variant pairs, capitals inside words, hyphens),
   learnt from FineWeb-2, MADLAD and FLEURS. About 2 days [I].
3. **English-span tagger:** a lexicon check plus the LLM span detector. English roots with isiZulu
   prefixes (*i-albhamu*) count under English spans. About 2 days [I].
4. **First list** from FLEURS plus the first 300–500 pool videos, compared with FineWeb-2 as
   `lingala-frequency.md` §5 does; then add radio and re-rank.
5. **Hand lists, pinned:** concords, *-ya-*, *-zo-*, the possessive concords, function words
   (*futhi*, *kodwa*, *uma*, *lapho*, *ukuthi*: the five most frequent FLEURS words [M]), kin and
   address terms, numbers.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read today from YouTube's channel search results [V S25]; video counts were
not read. The language mix and level of each channel are my judgement [I]. Without a reviewer
panel, every channel goes through an **automated language check**: the share of isiZulu tokens in
its auto-captions against the analyser lexicon, with a threshold of at least 60% isiZulu tokens
(judgement). Channels below it are tagged "mixed" or dropped.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S25] | Notes [I] |
|---|---|---|---|
| **News** | SABC Izindaba (`@SABCIzindaba`) | 180K | SABC1 isiZulu bulletins, 13:00 and 19:00 (channel description); B1–B2; best clear standard |
| | Ukhozi FM TV (`@UkhoziFMTV`) | 62.6K | Studio video from the largest isiZulu radio station; talk, interviews, sport |
| | Izindaba Zomphakathi Ukhozi FM (`@IzindabaZomphakathiUkhoziFM`) | 1.33K | Community news segment |
| | Isolezwe (`@Isolezwe_news`) | 1.25K | Newspaper video; small |
| **Radio** | Gagasi FM (`@GAGASIFM`) | 190K | Durban commercial station; urban, mixed isiZulu and English; its old web domain now serves gambling spam [V S26], so do not link it |
| **Drama and TV** | MzansiMagicOfficial (`@mzansimagic`) | 1.67M | Multilingual channel with many isiZulu dramas; pick clips per show |
| | Shaka iLembe (`@official_Shaka_ilembe`) | 29.7K | Historical drama; plus Shaka iLembe Music (9.01K) |
| | Star Khanya (`@starkhanyatv`) | 23.8K | isiZulu entertainment (channel description) |
| | TUSH TV (`@tushfilms`) | 42K | Township films and humour; check the language mix |
| | Uzalo, Imbewu, Isibaya | — | **Only fan re-uploads found** [V S25]; excluded. Use the broadcasters' own channels only |
| **Comedy** | MDM Sketch Comedy (`@MDMsketchcomedy2025`) | 1.63M | Mthandeni Mahlaba's isiZulu sketches; C1 |
| | GWEJ_COMEDY (`@GWEJE_OFFICIAL`) | 47.1K | Sketches; check language |
| **Music: maskandi** | Khuzani Mpungose (`@khuzanitv6988`) | 355K | Maskandi star; also vlogs |
| | Limit Nala - Topic | 232K | Maskandi (auto-generated Topic channel) |
| | Maskandi Nation (`@maskandination_yt`) | 113K | Aggregator ⚑ rights unclear |
| **Music: other** | Sjava (`@Sjava_ATM`) | 327K | isiZulu-language hip hop and afro-soul |
| | Big Zulu (`@bigzulu4088`), Inkabi Zezwe (`@inkabizezwe`) | 152K, 145K | Rap in isiZulu |
| | Nomcebo Zikode (`@Nomcebo_Zikode`) | 142K | Singer of "Jerusalema" (Master KG) |
| | Ladysmith Black Mambazo (`@OfficialLadysmithBlackMambazo`) | 43.2K | Isicathamiya; world-known |
| | Gospel Intune (`@GospelIntune`), Umthombo Wokuphila | 34.1K, 31.1K | isiZulu gospel; **AI-music check needed** (some music channels found today describe themselves as AI-powered, for example "Maskandi Vibes" [V S25]; exclude those) |
| **Learning** | Zulu Lessons with Thando (`@ZuluLessonswithThando`) | 50.8K | Learner-directed; A1–A2; possible creator partner |
| | IsiZulu: Grade 12 Intervention (`@isizulugrade12`) | 10.1K | School isiZulu; B1–B2 reading and literature |
| | Zamani Zulu (`@ZamaniZuluLearnisiZulu`), Learn Zulu with Zenzi, Usiba Luka Zulu | 6.05K, 4.72K, 3.21K | Learner-directed; A1–A2 |
| **Kids** | Zulu Fairy Tales (`@ZuluFairyTales`) | 24.1K | Stories in isiZulu; A1–A2 |
| | Zulu Kids Songs (`@ZuluKidsSongs`) | 18K | Songs; **the channel description is in Bashkir** [V S25], so it is likely a multi-language mass producer; check quality |
| | Mama Thando's isiZulu Classroom | 3.71K | Songs for little ones |
| **Podcasts and talk** | Khatholika Podcast (`@KhatholikaPodcast`) | 14K | Catholic talk in isiZulu (channel description) |
| | Israel Matseke Zulu Podcast | 73K | "Zulu" is the host's surname; probably English, check |
| **Vlogs** | Mandy Careswa (`@mandy_careswa`) | 128K | Greets in isiZulu in the description; check the language mix |
| | MaZulu Zulu, Langelihle Zulu | 6.93K, 6.56K | Small isiZulu vlogs |

**Gaps:**
- Large isiZulu-only vlog, cooking and sport channels did not come up by search [V S25];
  isiZulu YouTube is led by TV, music and comedy.
- Search median first-page views for Zulu were 72,744 [V-doc: `african-languages.md`], enough for
  a full feed, with music and comedy strongest.

### 3.2 Radio and TV

| Station | Where | Notes |
|---|---|---|
| **Ukhozi FM** (SABC) | https://www.ukhozifm.co.za/ ("Listen Live" link to SABC Plus; past podcasts such as *Is'gubhu Sak'dala* and *Ezimtoti*) [V S26] | Claims a listenership of 7.9 million and calls itself the largest station in Africa [V S26, self-reported]. Sport (*Prime Time Sport*, *Ezemidlalo*), music, talk |
| **SABC1** isiZulu news (Izindaba) | YouTube `@SABCIzindaba` [V S25] | TV news in isiZulu twice daily |
| **Gagasi FM** | YouTube only (domain lost) [V S25, S26] | Urban Durban; mixed register |
| **Mzansi Magic, Moja Love, e.tv** | Mzansi Magic official channel [V S25]; Moja Love and e.tv returned only small or unofficial channels [V S25] | Drama and reality TV; clip rights per show |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V S26] | Notes [I] |
|---|---|---|---|
| **Isolezwe** | https://www.isolezwe.co.za/ | **isiZulu** ("Amaphephandaba esiZulu Ansukuzonke"); 21 headlines read today | Daily; Independent Media; B2 reading, strong headline style |
| **Ilanga** | https://www.ilanganews.co.za/ | **isiZulu**; news, sport, culture | Long-running KwaZulu-Natal paper; sport pages useful |
| **SABC News** isiZulu | YouTube `@SABCIzindaba` | isiZulu video | Public broadcaster |
| **Vuk'uzenzele** | https://www.vukuzenzele.gov.za/ | Responds; government newspaper in all official languages | Plain-language B1 reading; label as government |
| **BBC** | https://www.bbc.com/zulu returns 404 [V S26] | — | **No BBC isiZulu service**; use English outlets for `source_language: en` stories |

### 3.4 Music scene and artists

- **Maskandi:** guitar-led isiZulu music with dense, idiomatic lyrics (Khuzani, Limit Nala) [I];
  C1 material, and a strong `social-song` fit.
- **Isicathamiya and choral:** Ladysmith Black Mambazo [V S25: official channel], and gospel
  (Joyous Celebration and Spirit of Praise Topic channels exist [V S25]).
- **Afro-house, gqom and amapiano:** many hits carry isiZulu hooks. "Jerusalema" (Master KG
  featuring Nomcebo Zikode) is the best-known worldwide [I].
- **Hip hop and afro-soul:** Sjava, Big Zulu, Inkabi Zezwe [V S25].
- **Rules for the feed:** official artist and label channels only; at most two lyric lines
  (`social-song`); no AI-generated music channels; no AI likeness of artists in marketing.

### 3.5 Captions

YouTube auto-captions exist for Zulu [V S1], so a clip normally arrives with a caption track. Its
accuracy on real speech is unmeasured: **not measured in round 4b**, which had no real-clip
reference transcripts and did not score YouTube captions. The only Zulu ASR numbers are on FLEURS
read speech: Omnilingual 1B 28.4% WER / 5.5% CER, MMS 33.3% / 6.7% [M: round4b]. Until then, treat
YouTube auto-captions as a first draft, checked by a second recogniser (§4).

### 3.6 Marketing fit

- **`social-news`:** SABC Izindaba and Isolezwe stories, non-political (sport, culture, weather,
  community).
- **`social-song`:** maskandi, isicathamiya, amapiano hooks; "Jerusalema" as the hook everyone knows.
- **`social-viral`:** click consonants (the "Click Song" curiosity) and MDM Sketch Comedy moments.
- **`social-phrase`:** greetings and the plural of respect (*sawubona*/*sanibonani*), kin-term
  address, and *ngiyabonga*. Forms must come from the caption corpus or a dictionary, never
  invented.
- **Audience pitch** [I]: "The isiZulu you didn't get at school": South Africans who did years of
  school isiZulu and still can't hold a conversation; partners and in-laws; Duolingo graduates.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YouTube automatic captions** (Supadata), then uploaded captions. 2. A **second recogniser** for cross-system agreement (`launch-languages.md` §4.3), the bake-off winner among: Deepgram Nova-3 `zu`; Google `chirp_3`; Azure fast `zu-ZA`; AWS Transcribe `zu-ZA`; ElevenLabs Scribe; Lelapa Vulavula; Omnilingual 1B or a fine-tuned open model in the speech worker. 3. LLM correction with the normaliser and channel glossary. 4. Disagreement above a threshold → "captions may be wrong" label; no human queue (owner constraint). Bake-off numbers: **not measured** (no real-clip bake-off in round 4b; YouTube captions and the vendors were not scored). Only the open models were measured, on FLEURS read speech (next row) [M: round4b] | YouTube [V S1]. Deepgram [V S4]. Google [V S5]. Azure [V S6]. AWS [V S7]. Scribe [V S2]. Vulavula [V S8] |
| **Open or own ASR** | **Omnilingual 1B** (Apache-2.0): 28.4% WER, 5.5% CER on 40 FLEURS utterances. **MMS** (CC BY-NC ⚑, pre-commercial only): 33.3% WER. Candidates to measure: **badrex/w2v-bert-2.0-zulu-asr** (CC BY 4.0; 250 h of Next Voices; in-domain WER "below 16.3%", self-reported); **asr-africa** W2V2-BERT (MIT) and Whisper (Apache-2.0) fine-tunes on NCHLT and FLEURS (63 h); the asr-africa MMS fine-tunes are CC BY-NC ⚑; **TheirStory/whisper-medium-zulu** (Apache-2.0; WER 19.9% on its own set; training data provenance unclear ⚑); **BuzzASR/zulu** (MIT; Whisper large-v3 fine-tune; FLEURS WER 48.6%). Benchmark paper: W2v-BERT 7.89% and Whisper 8.20% WER at 50 h of NCHLT read speech. **Our measurement (40 FLEURS `zu_za` utterances):** Omnilingual 1B **28.4% WER (95% CI 24.1–32.7), 5.5% CER (4.4–6.6)**; MMS 33.3% (28.3–38.2), 6.7% CER; paired Omni − MMS **−4.8 WER (−8.9, −1.4)**, significant. Click letters kept (Omni / MMS): *c* 73% / 70% (n=40), *q* 92% / 88% (n=24), *x* 50% / 50% (n=10); most misses are another click letter (*c*→*q*), so clicks are recognised worse than the ~94% character average. Real-time factor 0.30 on a shared CPU [M: round4b]. The fine-tunes above were not measured | Omnilingual and MMS [V-doc: `omnilingual-vs-mms.md`]. Checkpoints [V S16]. Benchmark [V S27] |
| **Live / learner ASR** | Not in `speak.routing.recognisers` (no `zu` entry) [V S10]. **Candidate `liveTarget`: Deepgram Nova-3 `zu`** (monolingual; Zulu is **not** in the `multi` code-switching set) [V S4]. Alternatives: AWS Transcribe streaming `zu-ZA` [V S7]; Azure real-time `zu-ZA` [V S6]; `chunked` through the speech worker. To measure on 50 learner attempts, taken from the **isiZulu L2 learner corpus** (9,639 learner recordings) [V S15]. English spans: LLM span detection after the session (§2.5 route 3), or a parallel English recogniser (route 2). Recommended launch setting: **`liveTarget` on Deepgram** if it wins the learner test; otherwise `chunked`. Learner-speech WER: **not measured** (round 4b did not download the L2 learner corpus or call any streaming vendor); the 50-attempt test is still to run | [V] as cited; recommendation [I] |
| **ElevenLabs Agents** | `zu` accepted [V S10]. Recognition inside Agents unmeasured; test 30 calls with learner recordings before relying on it; keep the speech-worker transcript as the record. Agents latency on v4: **not measured** (no Agents call was made in round 4b; no credits spent) | [V-doc: `config.ts` comment] |
| **TTS** | 1. **ElevenLabs Eleven v4 / v4 Turbo** (Zulu); not v3, Multilingual v2 or Flash, so the low-latency models are unavailable. 2. **Azure** `zu-ZA-ThandoNeural`, `zu-ZA-ThembaNeural`. 3. **No Google Cloud TTS or Gemini TTS for Zulu** (Gemini TTS's GA and Preview lists exclude it). 4. **Lelapa** lists isiZulu TTS as "coming soon". 5. **No open commercial TTS data:** Lwazi isiZulu TTS is CC BY-NC-ND ⚑; Next Voices prohibits TTS use; WAXAL has no isiZulu. ElevenLabs library voice count and quality: **not measured**: round 4b checked availability only (v4 / v4 Turbo yes; v3, Multilingual v2 and Flash v2.5 no; Azure's two voices have no phoneme, custom-lexicon or viseme support; MMS-TTS has no Zulu) [M: round4b, V]. No voice was listened to | ElevenLabs [V S3]. Azure [V S6]. Gemini TTS [V S28]. Lelapa [V S8]. Lwazi [V S17]. Next Voices [V S14]. WAXAL [V S29] |
| **Pronunciation feedback** | **No vendor scorer** (Azure's 33 locales exclude `zu-ZA`) [V S6]. Own approach: (1) transcript-level checks (wrong word, wrong concord, wrong final vowel); (2) a **forced-alignment GOP score on Omnilingual** (Apache-2.0) for the clicks, hl/dl and aspiration, the features learners get wrong and the easiest to score [I]; (3) tone played from reference audio, **not scored at launch**. Round 4b found the click letters recognised only 50–92% of the time and mostly confused with each other [M: round4b], so per-click scores need their own calibration on the learner corpus before they are shown. **Evaluation set: the isiZulu L2 learner corpus** (2,493 teacher gold recordings and 9,639 learner recordings, annotated by teachers for phonemic and tonal errors; CC BY-SA 4.0 ⚑) [V S15]. Share-alike binds a redistributed derivative of the corpus, not a scorer evaluated on it [I]; confirm before training on it | [V S6, S15]; approach [I] |
| **Translation** | LLM first; Google Translate and Lelapa Vulavula translation (en↔zu, production) as cross-checks [V S8]. NLLB-200 chrF++ 53.3 English→isiZulu and 61.5 isiZulu→English [V-doc]. FLORES `zul_Latn` check, English→isiZulu: **Claude 52.5 chrF++ (49.3–56.0)** on sample A and **55.5 (52.3–59.0)** on sample B; NLLB-200-distilled-600M 49.2 / 52.6; Claude ahead by +3.3 (+1.1, +5.7) on A and +2.9 (−0.4, +6.8) on B [M: round4b]. isiZulu→English not measured this round | [V-doc: `african-languages.md`] |

**Bake-off (LX-2), to run before launch.**
- **Test material:** 40 real clips from §3 (news, Ukhozi FM talk, drama, comedy, music, vlogs) and the
  40 FLEURS `zu_za` sentences of the existing hash rule.
- **References without a panel:** clips with uploaded human captions where they exist; otherwise
  cross-system agreement between the two best systems, as `launch-languages.md` §4.3 allows. Report
  this as agreement, not WER. Real WER on uncaptioned clips needs a human reference (see §7.3).
- **Systems:** YouTube auto-captions, Deepgram `zu`, Chirp 3, Azure, AWS, Scribe, Vulavula,
  Omnilingual 1B, and the best open fine-tune.
- **Scoring:** WER and CER, raw and normalised (variants and capitals folded); English-span accuracy
  on urban clips.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", plus automated gates in place of the review queue**
*(judgement)*. Tier 3's queue assumes human reviewers, which the owner rules out. The gates of
`launch-languages.md` §4.3 replace them, with one paid linguist calibration (§7.3).

**What is known** [V unless tagged]:
- **IrokoBench**, isiZulu in-language: GPT-4o 67.5 AfriXNLI, 68.2 AfriMMLU, 57.2 AfriMGSM; best
  open models 55.3 (Aya-101), 42.2 and 34.4 (Gemma 2 27B); English 89.2, 87.4, 84.0 [V S12]. That is
  a 2024 model. Current frontier models are likely better, but this is not measured [I].
- **Belebele** has `zul_Latn` (CC BY-SA 4.0) [V S30]; **FLORES-200** has `zul_Latn` [V-doc].
- **NLLB-200 chrF++:** 53.3 into isiZulu and 61.5 out of it, close to Hausa and far above Yoruba or
  Fula [V-doc].
- **Open African LLMs** are not usable as the writer:
  - InkubaLM-0.4B is CC BY-NC ⚑ [V S31];
  - MzansiLM (125M, 2026) is "for research purposes" with no licence stated ⚑ [V S31].
- **Measured this round** [M: round4b]: English→isiZulu only (the reverse direction and a
  free-generation probe were not run). Claude (the model family of Okiri's LLM tier), one pass,
  no references: **chrF++ 52.5 (49.3–56.0)** and **55.5 (52.3–59.0)** on two 40-sentence FLORES
  samples, against NLLB-200-distilled-600M 49.2 and 52.6. That is the band of the published
  NLLB-54.5B score (53.3) and of Hausa in round 4: **usable for generated text with the usual
  checks, not a rewrite.** chrF++ does not see register, naturalness or concord drift across
  sentences, so the gates below and the §7.3 calibration still apply.

**Typical failures to gate against** [I]:
- wrong class concord (agreement drift across a sentence);
- *-ya-* in the wrong place (long form before an object);
- missing vowel coalescence (*na + i* written *nai*);
- disjunctive spelling;
- calques from English and over-literal translation;
- textbook-formal register where speech would mix English.

**Automated gates (no panel):**
1. **Morphological validity:** every generated word must analyse in ZulMorph or occur in the
   lexicon (FineWeb-2, MADLAD, the caption corpus) at least N times. Unanalysable words go to
   regeneration.
2. **Concord agreement check:** the analyser tags class prefixes and concords; a rule checks that
   subject concords agree with the subject noun class.
3. **Round trip** through a second model family and through Google or Vulavula translation.
4. **Naturalness:** perplexity under an n-gram model trained on captions plus FineWeb-2; outliers
   are regenerated.
5. **Learner signals:** "this sounds wrong" taps; abnormal skip rates.

**Few-shots:** written by the paid linguist one-off (§7.3), not by volunteers. Without them, few-shots
come only from attested text (Isolezwe sentences, caption lines, Vuk'uzenzele), rewritten as little
as possible.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **The Zulu royal house.** The succession to the late King Goodwill Zwelithini was disputed in the
  courts [I]. Never take sides; refer to the king as the outlet does and attribute. Royal and
  amakhosi news is frequent in Ilanga and Isolezwe [V-att: headlines today].
- **KwaZulu-Natal politics.** Party politics (ANC, IFP, MK and others) and political violence are
  sensitive. Never auto-publish political stories (`social-checks` never-auto list).
- **Xenophobia and migrants.** Arrests and raids on "foreigners" appear in today's headlines
  [V-att: Ilanga, Isolezwe]. Never use such stories for marketing. Scenarios never stereotype
  migrants.
- **Ethnic framing.** Never present isiZulu speakers as "warriors" or Shaka-era clichés, and never
  treat clicks as a novelty to laugh at. Clicks are taught with pride, not as a party trick.
- **Language and history.** Conjunctive writing was imposed in schools under Bantu Education [V,
  secondary S21]. isiZulu's dominance in Gauteng can annoy speakers of other South African
  languages. Okiri does not claim isiZulu is "South Africa's language".
- **Custom and religion.** Ancestors (*amadlozi*), traditional healers, ilobolo and coming-of-age
  ceremonies are explained respectfully, never as exotica. Avoid virginity testing and *ukuthwala*
  in scenarios.
- **Respect.** Kiri addresses the learner as they choose, uses kin terms and plurals with elders in
  scenarios, and never asks a learner's clan name. Clan names are taught for recognition and use
  when invited (`clan-names-izithakazelo`).
- **Crime and violence news** (a large share of Isolezwe's front page today [V-att]) stays out of
  marketing and out of A1–B1 content.

**Community and organisations** (as data, content and licensing partners; **not** reviewers,
per the owner constraint):
- **SADiLaR** (South African Centre for Digital Language Resources; https://www.sadilar.org/, responds
  [V S26]): hosts NCHLT, Lwazi, the learner corpus and ZulMorph. The licensing contact for
  NC-licensed resources.
- **PanSALB** and its isiZulu National Language Body: orthography authority. The site returned 403
  to the script [V S26].
- **DSFSI, University of Pretoria** (Next Voices, Vuk'uzenzele, gov-za corpora) [V S14, S22].
- **Lelapa AI** (Johannesburg): Vulavula ASR and translation; possible vendor [V S8].
- **UKZN** (isiZulu-medium teaching and the 2021 orthography book) [V, secondary S21]; **Stellenbosch
  University** (Niesler's code-switched soap-opera speech corpus, about 14–21 h; access terms
  unknown ⚑) [V S32].
- **Indiana University** authors of the L2 learner corpus (Tyers and colleagues) [V S15].
- **Masakhane** (MasakhaNER and MasakhaNEWS include isiZulu) [V, secondary S33].
- **Media:** SABC (Ukhozi FM, SABC Izindaba) and Independent Media (Isolezwe) for clip and text
  licensing; creators like Zulu Lessons with Thando as paid partners.

---

## 7. Risks, and what full launch needs

| Risk | Impact | Mitigation |
|---|---|---|
| **Generated isiZulu unchecked by any native speaker** (owner constraint) | Concord and register errors in shared content; South African learners notice | Automated gates (§5); attested-only forms; one paid linguist calibration (§7.3); learner reports |
| **Thin voice supply** (ElevenLabs v4 only; Azure 2 voices) [V] | Characters sound alike; no low-latency voice for Agents | Designed ElevenLabs voices (not clones of real people); one commissioned voice actor with a commercial release as an owner decision (§7.3) |
| **No pronunciation-assessment vendor** [V] | Pronunciation card less exact | Own GOP on Omnilingual for clicks, hl/dl and aspiration, evaluated on the L2 learner corpus; tone unscored |
| **Caption accuracy on real speech unknown** | Wrong taps and captions | Two-recogniser agreement and confidence labels. Measured only on FLEURS read speech: Omnilingual 1B 28.4% WER / 5.5% CER [M: round4b]; real clips unmeasured |
| **No subtitle frequency list** [V] | Vocabulary order rests on captions | Caption plus radio list with ZulMorph lemmas; FLEURS and FineWeb-2 as checks |
| **Conjunctive writing** | Tap-to-learn on long words; noisy counts | Analyser-driven tap (stem plus morpheme breakdown) |
| **Licences** ⚑ | MMS, InkubaLM, Lwazi TTS, the asr-africa MMS fine-tunes and Vulavula terms bar or limit commercial use; Next Voices bars TTS; the gov-za licence is unclear | Use only the Apache, MIT and CC BY items in §7.2; record each licence in the model registry |
| **Political, royal-house and xenophobia sensitivity** [I] | Brand risk | Never-auto list; attribute; neutral naming |
| **Rights for drama and music clips** | Takedowns | Official channels only; two-line lyric limit; no AI-music channels |

**Full launch needs, none of which exist yet:**
1. Caption bake-off and two-recogniser agreement pipeline; a `zu` entry in
   `speak.routing.recognisers`.
2. ZulMorph wrapper, normaliser, English-span tagger and the spoken frequency list.
3. Automatically language-checked channel and news allowlists.
4. Automated text gates and few-shots for every content type.
5. Three to four designed ElevenLabs voices, plus Kiri's voice.
6. Own pronunciation scorer evaluated on the learner corpus.
7. Heritage placement check.
8. Content authoring for 197 concepts with attested forms.
9. The owner decisions in §7.3.

### 7.1 Gap-closing resources

Everything found today that could help. Commercial use: **✓** allowed; **⚑** blocked or unclear.

**Speech data**

| Resource | What it is | Licence | Size and quality evidence | Gap it closes |
|---|---|---|---|---|
| NCHLT isiZulu Speech Corpus (SADiLaR) https://repo.sadilar.org/handle/20.500.12185/275 | Prompted read speech, smartphone | CC BY 3.0 ✓ [V S13] | About 56 h, 8-speaker test suite [V S13]; 210 speakers per a mirror [V, secondary] | Fine-tuning data for an own ASR; alignment lexicon |
| NCHLT isiZulu Auxiliary Speech Corpus https://repo.sadilar.org/handle/20.500.12185/517 | Recordings left out of the 2014 release | Check page ⚑ | 20–170 h per language across the auxiliary sets [V S13] | More ASR data |
| South African Next Voices (Swivuriso) https://huggingface.co/datasets/dsfsi-anv/za-african-next-voices | Scripted and unscripted speech: agriculture, health, finance, sport, culture | CC BY 4.0 ✓ for ASR; **TTS, cloning and synthesis prohibited** ⚑; gated (contact sharing) [V S14] | 500 h isiZulu target, 100% released; 48 kHz; speaker-disjoint splits [V S14] | The biggest ASR fine-tuning set; real topics |
| isiZulu Second Language Learner Speech Corpus https://repo.sadilar.org/handle/20.500.12185/685 | Teacher gold and learner recordings, annotated for phonemic and tonal errors | CC BY-SA 4.0 ⚑ (share-alike) [V S15] | 2,493 gold and 9,639 learner recordings (2024) [V S15] | **Pronunciation scorer evaluation**; learner-ASR test set |
| FLEURS `zu_za` | Read Wikipedia sentences | CC BY 4.0 ✓ [V-doc] | 20.26 h, 1,970 sentences [M] | Test set; already used |
| Common Voice `zu` | Crowd read speech | CC0 ✓ | 0.5 h, 0 validated [V S23] | Nothing yet |
| Google WAXAL | ASR and TTS for many African languages | CC BY / CC BY-SA | **No isiZulu** in the file tree [V S29] | — |
| Lwazi isiZulu TTS corpus https://repo.sadilar.org/handle/20.500.12185/465 | TTS recordings (2013), 61 MB | **CC BY-NC-ND 3.0 ZA** ⚑ [V S17] | — | Would close TTS only with a commercial licence from the rights holder (ask SADiLaR) |
| Stellenbosch code-switched soap-opera corpus | isiZulu–English speech from SA soap operas | Unknown ⚑ [V S32] | About 14.3 h, later 21 h, across four languages [V S32] | Code-switching ASR test data, if licensable |
| AfriSpeech, NaijaVoices, BibleTTS, Ethiopian and Eritrean sets | Nigerian, West African and Horn data | — | No isiZulu content found or expected [I] | — |
| Lacuna Fund | Funder | — | No isiZulu speech dataset found today [I] | — |

**Models (open checkpoints)**

| Model | Licence | Evidence | Gap it closes |
|---|---|---|---|
| Omnilingual ASR 1B (`omniASR_CTC_1B_v2`) | Apache-2.0 ✓ | 28.4% WER and 5.5% CER on our 40 FLEURS utterances; 4.8 WER better than MMS (significant); clicks kept 50–92% [M: round4b] | Base for the speech worker and GOP |
| badrex/w2v-bert-2.0-zulu-asr | CC BY 4.0 ✓ | 250 h of Next Voices; in-domain WER "below 16.3%" (self-reported) [V S16] | Strongest open candidate; measure on real clips |
| asr-africa W2V2-BERT (MIT ✓) and Whisper (Apache-2.0 ✓) on NCHLT and FLEURS, 63 h | ✓ | 12 Zulu models in the collection [V S16]; the paper reports 7.89% (W2v-BERT) and 8.20% (Whisper) WER at 50 h of NCHLT read speech [V S27] | Candidates; read speech flatters them |
| asr-africa MMS-1B fine-tunes | CC BY-NC ⚑ | [V S16] | Pre-commercial only |
| TheirStory/whisper-medium-zulu | Apache-2.0 ✓; data provenance unclear ⚑ | WER 19.9% on its own evaluation set [V S16] | Candidate after a provenance check |
| BuzzASR/zulu (Whisper large-v3) | MIT ✓ | FLEURS WER 48.6% [V, search result S16] | Weak |
| uctnlp/omniASR-CTC-300m-v2-Zulu | Not stated ⚑ | No card data [V S16] | Ask the authors |
| MMS-1b-all `zul` | CC BY-NC ⚑ | 33.3% WER [V-doc] | Measurement only |
| InkubaLM-0.4B (Lelapa) | CC BY-NC ⚑ [V S31] | Small LLM including isiZulu | Not usable |
| MzansiLM (125M) | No licence stated ⚑ [V S31] | Research model | Not usable |

**Commercial and regional vendors**

| Vendor | isiZulu offer | Pricing (public) | Gap it closes |
|---|---|---|---|
| YouTube automatic captions | Zulu listed [V S1] | Free (via Supadata, already in use) | First-draft captions |
| Deepgram Nova-3 | `zu` monolingual; not in `multi` [V S4] | Pay-as-you-go [I] | Live learner ASR (`liveTarget`) |
| Google Cloud STT | `zu-ZA` on chirp, chirp_2 (asia-southeast1, europe-west4) and chirp_3 (eu) [V S5] | About $0.016/min standard [I, `language-expansion.md`] | Caption second opinion |
| Azure Speech | STT real-time, batch, fast and LLM Speech; plain-text custom speech; TTS Thando and Themba; speech translation; no pronunciation assessment [V S6] | STT $1.00 per audio hour [V-doc: `language-expansion.md`] | Captions, live, 2 voices |
| AWS Transcribe | `zu-ZA` batch and streaming [V S7] | Per minute [I] | Live alternative |
| ElevenLabs | TTS v4 and v4 Turbo; Scribe "Moderate"; Agents accept `zu` [V S2, S3, S10] | Existing Okiri plan | Main TTS; calls |
| Lelapa AI Vulavula | isiZulu ASR, diarisation and en↔zu translation production-ready; language ID beta; TTS "coming soon" [V S8] | Dev Pass $9.99/month for 1,000 API calls; usage pricing on AWS Marketplace [V, pricing page via search] | Local ASR and MT second opinion; future TTS |
| Google Translate | isiZulu supported [I; measurement agent] | Paid API | MT cross-check |
| Spitch, Intron, Ghana NLP (Khaya), Lesan AI | No isiZulu product found; they focus on West African or Ethiopian languages [I] | — | — |
| Gemini TTS, Google Cloud TTS | **No Zulu** [V S28] | — | — |

**Text, lexicon and tools**

| Resource | Licence | Size and evidence | Gap it closes |
|---|---|---|---|
| FineWeb-2 `zul_Latn` | ODC-By ✓ | 71.7M words [V-doc]; 218.8 MB parquet [V S18] | Lexicon attestation; perplexity model |
| MADLAD-400 `zu` | ODC-By ✓ | Clean and noisy shards [V S18] | More attestation |
| OPUS en–zu | Per corpus | NLLB 4.59M (noisy), CCAligned 126K, wikimedia 16K, bible 15.9K, tico-19 3.1K, Tatoeba 72 [V S19] | Glossary candidates; no subtitles |
| Vuk'uzenzele and ZA-gov-multilingual (dsfsi) | ⚑ conflicting (CC BY-SA vs CC BY) [V S22] | Government text in all official languages | Plain B1 reading; MT tests |
| Umsuka en–isiZulu parallel corpus | Check ⚑ | 5,000 isiZulu sentences from NCHLT and the UKZN corpus, translated [V, secondary S33] | Clean MT test set |
| ZulMorph | Apache-2.0 on PyPI; one record lists a Xerox NC dependency ⚑ [V S24] | v1.0.5, 2025; foma | Lemmatiser, gates, tap-to-learn |
| Morphologically annotated isiZulu corpus (SADiLaR) | Check ⚑ | [V S24] | Training a neural tagger |
| MasakhaNER, MasakhaNEWS (isiZulu) | Per dataset | [V, secondary S33] | Names and news classification for the feed |
| Dictionaries: isiZulu.net (online, morphosyntactic info) [V, secondary]; Cambridge English–isiZulu/isiZulu–English dictionary; Doke and Vilakazi (1948) [I]; Colenso (19th century, public domain) [V, secondary] | isiZulu.net: terms unknown ⚑; Cambridge and Doke–Vilakazi under copyright ⚑ | — | Form checks (look-up, not copying) |
| PanSALB orthography rules (2023 revision) | Public notice | [V S20] | Writer and grader spelling rules |
| CAPS isiZulu FAL and SAL | Public | [V S34] | Level calibration |
| Fonts and keyboards | System | Latin, no diacritics [I] | No gap |
| Diacritizers, tone restorers, romanisation | — | Not needed: no tone marks in the standard orthography [I] | — |

**LLM support signals**

| Signal | Finding |
|---|---|
| IrokoBench (2024) | GPT-4o isiZulu at 76–78% of its English score on XNLI and MMLU, 68% on maths [V S12] |
| AfroBench | Includes isiZulu tasks; per-language table not read [V, search S12] |
| Belebele `zul_Latn` | Available, CC BY-SA ⚑ (evaluation use) [V S30] |
| FLORES-200 `zul_Latn`, NLLB chrF++ | 53.3 / 61.5 [V-doc] |
| Measured this round | Claude en→zu chrF++ 52.5 (49.3–56.0) and 55.5 (52.3–59.0) on two FLORES samples; NLLB-600M 49.2 / 52.6; Claude +3.3 (significant) and +2.9 (borderline) [M: round4b] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| Caption accuracy on real clips | YouTube auto-captions plus a second recogniser (Deepgram, Chirp 3 or the w2v-BERT fine-tune), agreement-based confidence labels | 5–7 days; vendor cost about $1/audio hour | Medium: errors on fast urban speech and song lyrics; no human WER without §7.3 |
| Live learner ASR | Deepgram Nova-3 `zu` as `liveTarget`, tested on the L2 learner corpus | 2–3 days | Low–medium: English spans need LLM span detection (no `multi`) |
| Own ASR (lasting asset) | Fine-tune Omnilingual 1B or w2v-BERT on NCHLT plus Next Voices (both commercial for ASR) plus checked captions | 8–12 days plus GPU | Low |
| TTS voice variety | Design 3–4 ElevenLabs v4 voices (not likenesses); Azure Thando and Themba as fallback; Lelapa when it ships | 2–4 days | Medium: v4 only, no low-latency model; voices unrated by natives |
| Natively rated voice quality | Automatic intelligibility (synthesise → recognise → compare) plus learner reports; **or** §7.3 linguist rating | 1–2 days | Medium without a human rating |
| Pronunciation scoring | Own GOP on Omnilingual for clicks, hl/dl and aspiration, calibrated on the L2 learner corpus' teacher annotations | 6–10 days | Medium: tone unscored; click letters recognised only 50–92% [M: round4b], so per-click scoring needs calibration |
| Frequency list | Caption plus radio corpus with ZulMorph lemmas; FLEURS and FineWeb-2 as checks | 7–10 days | Low–medium |
| Generated-text quality | Tier 2 writer plus automated gates (§5) | 5–7 days | **High without a human calibration**: concord and register errors slip through gates that only check validity |
| Few-shots and map verification | Attested-only few-shots; §7.3 linguist writes and checks them | 3 days, or §7.3 | Medium–high without §7.3 |
| Channel allowlist | Automated language-share check plus licence and AI-content screen | 2–3 days | Low |
| Sensitivity | Never-auto list, neutral naming | 1 day | Low–medium |

### 7.3 Owner decisions (where a human is genuinely needed)

1. **One paid professional isiZulu linguist, one-off, about 6–8 days** *(recommended; the cheapest
   compliant option)*. The scope is fixed in advance; this is not a standing panel:
   - verify the concept map's [I] forms and judgement calls 1–7 (2 days);
   - write about 30 few-shot examples across content types (2 days);
   - rate 100 generated items and 20 TTS samples on a 1–5 scale to calibrate the automated gates
     (1–2 days);
   - transcribe 40 uncaptioned bake-off clips as a WER reference (1–2 days).

   Cost: about $1,500–3,500 at South African professional rates [I; get quotes, for example
   through SATI-accredited translators or UKZN language services]. Without it, Okiri can launch,
   but the quality of generated isiZulu is unknown, and §7.2 rates that risk high.
2. **Commissioned voice (optional):** one professional isiZulu voice actor recorded under a
   commercial release, for a cloned brand voice, or for an own VITS voice later. About $500–1,500
   [I]. This is a performer, not a reviewer, and is not an AI likeness of a public figure.
3. **Share-alike data:** accept using the CC BY-SA learner corpus and Belebele for evaluation only.
4. **Licensing asks:** write to SADiLaR about a commercial licence for Lwazi TTS. Write to the
   authors about `uctnlp/omniASR-CTC-300m-v2-Zulu` and the Stellenbosch corpus.
5. **Common Voice:** optionally sponsor recording for `zu` (CC0), for long-term data.

### 7.4 Verdict

**Full launch is feasible with work. Its text quality cannot be guaranteed without decision 1.**
- **Feasible now:** captions (YouTube plus a second recogniser), live recognition (Deepgram `zu`),
  TTS (ElevenLabs v4, Azure), Agents, translation cross-checks, feed volume (news, TV, music,
  comedy).
- **What the round-4b measurements support** [M: round4b]: generated isiZulu at 52–56 chrF++
  (about 3 points above NLLB-600M) is good enough to write with automated checks; Omnilingual 1B
  at 28.4% WER / 5.5% CER on read speech is good enough for caption correction and tolerant
  feedback, not for scoring single clicks. Still unmeasured: vendor and YouTube caption accuracy
  on real clips, learner-speech WER, voice quality and Agents latency.
- **Feasible with work (about 55–80 days, §8):** the analyser and frequency list, voices, the own
  pronunciation scorer, the automated gates and content authoring.
- **Not feasible to the full-launch standard without a human:** a native-quality check of
  generated text and voices, and a true caption WER on real clips. The cheapest compliant fix is
  decision 1. Without it, isiZulu launches with unmeasured text quality and relies on learner
  reports.

Compared with the other two languages of this round, isiZulu needs the least new infrastructure:
it has captions and a live vendor route, and needs no own voice from scratch [I].

---

## 8. Build checklist (in order, with effort)

Effort is in engineer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions** in §7.3; if approved, book the linguist | — | — |
| 2 | **Add `zu` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no written tone, conjunctive tokenisation, normaliser on, English-span handling on | 1–2 days | — |
| 3 | **ZulMorph wrapper, normaliser, English-span tagger** | 5–7 days | — |
| 4 | **Channel and news allowlist** from §3 with the automated language-share check and licence and AI-content screen; label government and state media | 2–3 days | 3 |
| 5 | **Caption bake-off (LX-2)** on 40 real clips and 40 FLEURS sentences; agreement-based confidence | 3–4 days | 4 |
| 6 | **Caption pipeline:** YouTube captions plus the second recogniser, LLM correction, confidence labels | 4–6 days | 5 |
| 7 | **Learner ASR test** on the L2 learner corpus: Deepgram `zu`, AWS and Azure streaming, `chunked` → set `speak.routing.recognisers.zu` | 2–3 days | 2 |
| 8 | **Frequency list:** FLEURS plus the first 300–500 pool transcripts, then Ukhozi FM and SABC radio | 5–7 days | 3, 6 |
| 9 | **Tier-2 writer and automated gates** (§5); few-shots (linguist or attested) | 5–7 days | 3 |
| 10 | **Voices:** design 3–4 ElevenLabs v4 voices, choose Kiri's, check Agents latency on v4 | 2–4 days | — |
| 11 | **Grader:** concord-level matchers, long/short present rule, variant folding, click letters never folded, English-span rules | 5–7 days | 3 |
| 12 | **Concept bundle and content:** load the 197-row bundle; author A1–B1 first (128 concepts), then B2–C2 | 15–25 days | 8, 9, 11 |
| 13 | **Pronunciation card:** Omnilingual GOP for clicks, hl/dl and aspiration; calibrate on the learner corpus; tone played, not scored | 6–10 days | 7, 10 |
| 14 | **Own ASR fine-tune** (optional at launch): Omnilingual or w2v-BERT on NCHLT plus Next Voices plus checked captions | 8–12 days | 6 |
| 15 | **Heritage placement check** | 2–3 days | 11, 12 |
| 16 | **Marketing:** per-language accounts, first `social-song`, `social-news` and `social-phrase` items through `social-checks`; store listing | 3–5 days | 4, 10 |
| 17 | **Launch audit:** automated gate report on a sample of every content type; sensitivity rules; linguist sample check if decision 1 was approved | 2–3 days | all |

**Rough total:** about 55–80 working days without step 14, run in parallel tracks [I]. isiZulu is
cheaper than Somali mainly because YouTube captions and a live vendor already exist.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | YouTube Help, "Use automatic captioning" (Zulu in the long-form and Shorts list): https://support.google.com/youtube/answer/6373554 |
| S2 | ElevenLabs speech-to-text (Zulu `zul` in "Moderate", over 25% to 50% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | ElevenLabs models (Zulu in Eleven v4 and v4 Turbo; not v3, Multilingual v2, Flash v2.5, Turbo v2.5): https://elevenlabs.io/docs/models |
| S4 | Deepgram models and languages (Nova-3 `zu` monolingual and in a multilingual row with `xh`; not in `multi`): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Google Cloud STT supported languages (`zu-ZA` on chirp and chirp_2 in asia-southeast1 and europe-west4, chirp_3 in eu): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S6 | Azure Speech language support (`zu-ZA` STT real-time, batch, fast, LLM Speech; custom speech plain text; TTS `zu-ZA-ThandoNeural`, `zu-ZA-ThembaNeural`; speech translation; pronunciation assessment 33 locales without `zu-ZA`): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S7 | AWS Transcribe supported languages (Zulu `zu-ZA` batch and streaming): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Lelapa AI Vulavula language support (isiZulu ASR, diarisation, translation production-ready; language ID beta; TTS coming soon): https://docs.lelapa.ai/overview/language-support ; pricing (Dev Pass $9.99/month, 1,000 calls; search result): https://lelapa.ai/pricing |
| S10 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (`zu` in `agentLanguages`; no `zu` recogniser) (read only) |
| S12 | IrokoBench (Adelani et al.), Tables 3, 5, 6, isiZulu rows: https://arxiv.org/html/2406.03368v2 ; AfroBench: https://mcgill-nlp.github.io/AfroBench |
| S13 | NCHLT isiZulu Speech Corpus (about 56 h, CC BY 3.0): https://repo.sadilar.org/handle/20.500.12185/275 ; auxiliary corpus: https://repo.sadilar.org/handle/20.500.12185/517 ; NCHLT auxiliary paper: https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8814303/ |
| S14 | South African Next Voices dataset card (isiZulu 500 h; CC BY 4.0; TTS and cloning prohibited; gated): https://huggingface.co/datasets/dsfsi-anv/za-african-next-voices ; paper: https://arxiv.org/abs/2512.02201 ; Zenodo: https://zenodo.org/records/17776290 |
| S15 | isiZulu Second Language Learner Speech Corpus (Indiana University, 2024; CC BY-SA 4.0): https://repo.sadilar.org/handle/20.500.12185/685 |
| S16 | Model cards via the Hugging Face API: `badrex/w2v-bert-2.0-zulu-asr`; the `asr-africa` Zulu collection https://huggingface.co/collections/asr-africa/zulu-66e1d8c419ce4dfba1d500b1 ; `TheirStory/whisper-medium-zulu`; `BuzzASR/zulu`; `uctnlp/omniASR-CTC-300m-v2-Zulu` |
| S17 | Lwazi isiZulu TTS corpus (CC BY-NC-ND 3.0 ZA, 2013): https://repo.sadilar.org/handle/20.500.12185/465 |
| S18 | Hugging Face file listings: FineWeb-2 `data/zul_Latn/train/000_00000.parquet` (218,755,118 bytes); MADLAD-400 `data/zu/zu_clean_0000.jsonl.gz` (94,000,830 bytes) |
| S19 | OPUS API, en–zu corpora (latest, moses): https://opus.nlpl.eu/opusapi/?source=en&target=zu&preprocessing=moses&version=latest |
| S20 | PanSALB board notice on revised spelling and orthography rules (July 2023): https://www.gov.za/sites/default/files/gcis_document/202307/49028bn464.pdf |
| S21 | UKZN orthography book launch: https://pressoffice.mg.co.za/UniversityofKwaZulu-Natal/content/lwrKx73KkzK7mg1o ; Alternation article on orthography in practice: https://alternation.ukzn.ac.za/wp-content/uploads/2025/11/10-Hlo-FIN-min.pdf (secondary, via search) |
| S22 | Vuk'uzenzele and ZA-gov-multilingual: https://aclanthology.org/2023.rail-1.3 ; https://github.com/dsfsi/gov-za-multilingual |
| S23 | Common Voice language stats (`zu`: 0.5 h recorded, 0 validated, contributable, 14 speakers, 1,321/750 sentences): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S24 | ZulMorph on PyPI (1.0.5, Apache-2.0, needs foma): https://pypi.org/project/zulmorph/ ; SADiLaR records: https://repo.sadilar.org/handle/20.500.12185/496 ; neural Nguni tagging: https://arxiv.org/html/2505.12949v1 |
| S25 | YouTube channel search results for every channel in §3.1 (subscriber counts read by script, 8 December 2026) |
| S26 | Sites read by script for title, status and headlines: Isolezwe, Ilanga, Ukhozi FM, Vuk'uzenzele, SADiLaR (200); gagasifm.co.za (200, unrelated gambling content); bbc.com/zulu (404); pansalb.org (403); sabcnews.com isiZulu section and isizulu.net (timed out) |
| S27 | Benchmarking ASR models for African languages (Zulu from NCHLT): https://huggingface.co/papers/2512.10968 |
| S28 | Gemini-TTS available languages (no Zulu): https://docs.cloud.google.com/text-to-speech/docs/gemini-tts |
| S29 | Google WAXAL file tree (no `zul`): https://huggingface.co/datasets/google/WaxalNLP |
| S30 | Belebele file listing (`data/zul_Latn.jsonl`; CC BY-SA 4.0): https://huggingface.co/datasets/facebook/belebele |
| S31 | InkubaLM-0.4B card (CC BY-NC 4.0): https://huggingface.co/lelapa/InkubaLM-0.4B ; MzansiText and MzansiLM: https://huggingface.co/papers/2603.20732 |
| S32 | Van der Westhuizen and Niesler (2018), South African code-switched soap-opera corpus: https://aclweb.org/anthology/L18-1451.pdf ; later papers https://arxiv.org/pdf/2004.04054 |
| S33 | MasakhaNER and related (search results): https://arxiv.org/pdf/2210.12391 ; NGLUEni and Umsuka (secondary, via search): https://aclanthology.org/2024.lrec-main.1071.pdf |
| S34 | DBE CAPS isiZulu FAL and SAL Grades 10–12: https://www.education.gov.za/Curriculum/CAPS/tabid/419/Default.aspx |
| — | Repository: `docs/african-languages.md`, `docs/omnilingual-vs-mms.md`, `docs/language-opportunity-research.md`, `docs/language-expansion.md`, `docs/launch-languages.md` (§2.2–2.5, §4.3), `docs/languages/so.md` (format), `docs/curriculum/zu.md` |

**Method.** Text downloads (FLEURS `zu_za` TSVs, Common Voice stats, the OPUS listing, Hugging Face
file and model listings, YouTube search pages, news home pages) went into a session scratch folder.
They were treated as untrusted data and parsed only, with `python3 -I`. No audio was downloaded, no
model was run, and no credits were spent. Nothing in the repository changed except this file and
`docs/curriculum/zu.md`.
