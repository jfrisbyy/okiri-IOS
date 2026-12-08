# Somali (`so`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/so.md` (206 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Somali launches at **full launch level**:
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

**Somali is strong on voice and demand, and weak on recognition.**

**What works today:**
- **TTS:** ElevenLabs Eleven v4 and v3 list Somali [V]; Azure has two neural voices, Ubax and
  Muuse [V].
- **Agents:** ElevenLabs Agents accept `so` [V-doc: `config.ts` `agentLanguages`, test agents
  created 8 December 2026]. Accepted is not quality: Somali recognition inside Agents is
  unmeasured (the `config.ts` comment says so).
- **Translation:** Google Translate supports Somali (`so`); the Translation LLM lists it as
  experimental [V].
- **Commercial batch and streaming ASR exists:** Azure `so-SO` real-time, fast and batch [V];
  AWS Transcribe `so-SO` batch and streaming [V]; Google `chirp` and `chirp_2` `so-SO` [V];
  ElevenLabs Scribe lists Somali in its "Moderate" (over 25% to 50% WER) bucket [V].

**The weak leg is recognition:**
- **YouTube has no automatic captions for Somali** [V]. Every feed clip without uploaded
  captions needs Okiri's own transcription, which no other launch language except Lingala and
  Haitian Creole needs at this scale.
- **Measured open ASR is weak:** MMS 42.4% WER, Whisper large-v3 88.3% [V-doc:
  `african-languages.md`]. Omnilingual reports CER 6.1 on 501.2 training hours for `som_Latn`
  [V], a high error for that much data, which points to inconsistent spelling in the training
  and test text (FLEURS transcripts write long vowels short [V]).
- **No Deepgram model lists Somali** [V], so `liveTagged` and the Deepgram `liveTarget` route
  are unavailable.
- **No pronunciation-assessment vendor** (Azure's 33 locales exclude `so-SO`) [V].
- **Common Voice Somali has 0 hours** and is not open for contribution [V].

**What full launch still needs, in order** (§8):
1. Native reviewers from the North and the South, and a heritage-learner specialist.
2. A caption bake-off on real Somali clips, with a spelling-normalised WER.
3. A transcription pipeline (the winner plus an LLM correction pass and human review for
   marketing clips), then a `so` entry in `config.ts`.
4. A spoken frequency list with a Somali suffix analyser and spelling normaliser.
5. Channel and news allowlists with a neutral political balance.
6. An own pronunciation scorer.
7. More native ElevenLabs voices (the library has one native Somali voice [V]).
8. Native-written few-shots and a review pass for the frontier writer; a heritage placement check.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Somali, the Northern-based standard [V, secondary: Wikipedia,
  "Northern Somali forms the basis for Standard Somali"]. It is the language of BBC Somali, VOA
  Somali, national broadcasting and most writing [I].
  - **Accepted and labelled:** Benaadir (Mogadishu) forms; the **dh/r** variation between vowels
    (*yidhi*/*yiri*), with both spellings accepted at every level; Northern and Southern
    everyday words; Djibouti, Ethiopian and Kenyan Somali accents [I].
  - **Not taught:** Maay, treated as a separate language that is partly intelligible with
    Somali; its speakers often use Standard Somali as a lingua franca [V, secondary]. It
    appears at C2 for recognition only.
- **Orthography:** the official Latin alphabet, formally introduced in October 1972
  [V, secondary: Wikipedia "Somali alphabet"].
  - **Letters:** the English alphabet without p, v and z; the digraphs dh, kh and sh; c and x for
    the pharyngeals [V, secondary; c and x I].
  - **Long vowels** are written double [I]; **tone is not written** [V, secondary]; the
    **glottal stop** is an apostrophe, never word-initial [V, secondary].
  - **Real spelling varies.** FLEURS `so_so` transcripts write *aya* for *ayaa* and other
    long vowels short [V, read today]. Chat spelling varies more [I].
  - **Okiri:** its own text uses the standard spelling with dh; the grader accepts single for
    double vowels in chat-style answers, a missing apostrophe and dh or r, and never accepts
    c/x/h confusions (`curriculum/so.md`, grading notes).
- **Naming.** "Somali" (*Af-Soomaali*) in the app and marketing. The language is presented as
  the language of Somalia, Somaliland, Djibouti, Ethiopia's Somali Region and north-eastern
  Kenya, never as the language of one state (§6).
- **Code-switching.** Diaspora Somali mixes English words; everyday speech everywhere uses
  Arabic religious formulas [I]. The map teaches both as real usage:
  - English and Arabic spans are kept in captions and tagged;
  - English spans are not counted as Somali vocabulary;
  - the grader accepts the English words natives use, and never requires them.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks Somali lemmas after suffix stripping and
spelling normalisation. English spans are counted separately.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** from the allowlisted channels in §3: uploaded captions where they exist, otherwise the bake-off winner (§4) with an LLM correction pass | Real speech: talk shows, vlogs, news, dramas, kids' content | Grows with the pool; target ≥ 1.5–2M running words before ranking [I] | Transcripts for counting only, never redistributed [I] | **Primary ranking source.** Normalise spelling first; tag English spans |
| 2 | **FLEURS `so_so`** (`google/fleurs`) | Read speech of translated Wikipedia-style sentences | 4,600 utterance rows; 1,996 unique sentence ids; about 18.8 h [V, measured today from the train, dev and test TSVs] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1 for FLEURS] | First list and ASR test set; inconsistent vowel-length spelling [V], so normalise before counting |
| 3 | **Radio transcribed by the speech worker** (BBC Somali, VOA Somali and Radio Ergo programmes; §3.2) | Spoken news and magazine radio | Target 20–50 h [I] | Transcripts for counting only; audio rights stay with the broadcasters [I] | Second ranking source; balances vlogs with news register |
| 4 | **FineWeb-2 `som_Latn`** (`HuggingFaceFW/fineweb-2`) | Web text | 368.8M words [V-doc: `african-languages.md`]; one train parquet of 998,755,699 bytes [V] | ODC-By 1.0 plus Common Crawl terms [V-doc] | Written comparison, the spelling-variant table and the analyser's lexicon. Never the ranking source |
| 5 | **Somali Wikipedia** | Encyclopaedic text | 14,198 articles [V-doc: `african-languages.md`] | CC BY-SA | Not for ranking (formal) |
| 6 | **Small community sets on Hugging Face** (for example `maanka2/somali-web-corpus`, MIT, 100K–1M rows; `HusseinBashir/somali_speech`, Apache-2.0, under 1K rows) | Web text; tiny speech sets | As listed [V] | As listed [V]; provenance unchecked [I] | Optional checks only, after a provenance review |
| 7 | **Common Voice `so`** | — | **0 validated hours; not contributable; 266 of 750 target sentences** [V] | CC0 | Nothing to use yet; Okiri could sponsor sentence collection (§6) |
| 8 | **WAXAL and the Omnilingual ASR corpus** | — | **No Somali** in either listing [V] | — | Not available |

### 2.2 What to build first

1. **Spelling normaliser** (fold doubled vowels for matching, dh/r, apostrophe, common loan
   spellings) with a variant table learnt from FineWeb-2 and FLEURS. Effort: about 2 days [I].
2. **Somali suffix analyser** (rule-based, like Lingala's stemmer). It strips the article,
   remote, demonstrative and possessive suffixes with their assimilated variants (-ka/-ga/-ha/-a,
   -ta/-da/-sha/-dha and so on), subject-case forms, verb agreement and tense endings, and splits
   fused clitic clusters (*waan*, *buu*, *loo*, *ugu*, *kaga*) into their markers.
   - **Check it on:** 500 hand-checked forms from a native reviewer [I].
   - **Effort:** about 5–7 days [I].
3. **English-span tagger.** A lexicon check (FineWeb-2 Somali against an English list) with the
   LLM span detector for ambiguous words; hybrid forms with Somali articles on English roots are
   split (root counted under English spans, the suffix under grammar). Effort: about 2–3 days [I].
4. **First list from FLEURS plus the first 300–500 pool videos**, compared with FineWeb-2 the way
   `lingala-frequency.md` §5 does.
5. **Add radio**, then re-rank.
6. **Hand lists, pinned:** sentence markers and clitics (*waa*, *baa*, *ayaa*, *waxaa*, *ma*,
   *u*, *ku*, *ka*, *la* and their fusions), kin and address terms, numbers, religious formulas.

---

## 3. Content sources for the feed and marketing

YouTube subscriber counts were read from YouTube's channel search results today [V]; video
counts were not read. The channel's language mix and level are my judgement [I]. **Every
channel needs a native reviewer's sign-off before it enters the allowlist**, and a balance
check across regions and political lines (§6).

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **Vlogs** | Soumali Vlogz (https://www.youtube.com/@SoumaliVlogz) | 644K | Somali vlogs; check language mix |
| | Somali Royal Family (https://www.youtube.com/@somaliroyalfamily5028) | 210K | Family vlogs; A2–B1 if mostly Somali |
| | The Somaliland Tourists – Samiya Hashi (https://www.youtube.com/@thesomalilandtourists-SamiyaHa) | 102K | Travel in Somaliland; good visuals; A2–B1 |
| | Yamaari_traveler (https://www.youtube.com/@Yamaari_vlogs) | 63.9K | Travel vlogs |
| | okayasmin (https://www.youtube.com/@okayasmin) | 70.6K | Diaspora; likely mostly English, check |
| **Comedy and drama** | Abukar Mahdi (https://www.youtube.com/@AbukarMahdi) | 1.3M | Drama and sketches; B1–C1 |
| | ZAAK FILMS (https://www.youtube.com/@ZAAKFILMS) | 823K | Films and series |
| | Sollywood (https://www.youtube.com/@SollywoodSeries) | 240K | Series; B1–B2 |
| | Fadumiina Comedy official (https://www.youtube.com/@FadumiinaComedyofficial) | 148K | Comedy; C1 |
| | Somallywood (https://www.youtube.com/@Somallywood25) | 114K | Films |
| **Talk and interviews** | Abdijaliil Show (https://www.youtube.com/@Abdijalilshow) | 1.01M | Interviews; B1–C1 |
| | Somali Stream (https://www.youtube.com/@SomalistreamSO) | 245K | Talk and interviews |
| **News** | Astaan (https://www.youtube.com/@astaanmedia) | 1.97M | News and programmes; Astaan also runs music, sport and religious channels |
| | Horn Cable TV (https://www.youtube.com/@HornCableTV1) | 1.46M | Hargeisa-based [I]; Northern standard |
| | Universal TV (https://www.youtube.com/@univsomalitv) | 1.34M | Major satellite channel |
| | Somali National Television, SNTV (https://www.youtube.com/@SNTVNEWS) | 1.06M | Somalia's state broadcaster; label as state media |
| | BBC News Somali (https://www.youtube.com/@BBCNewsSomali) | 1.03M | Clear standard; B1–B2; strong `social-news` source |
| | HBN Online TV (https://www.youtube.com/@HBNOnlineTV) | 871K | News and programmes |
| | Garaad TV (https://www.youtube.com/@GaraadTV) | 803K | News |
| | MM Somali TV (https://www.youtube.com/@mmsomalitv) | 790K | News |
| | SAAB TV (https://www.youtube.com/@SAABTV) | 681K | News |
| | VOA Somali (https://www.youtube.com/@VOASomali) | 639K | Clear standard; B1–B2 |
| | Somali Cable (https://www.youtube.com/@Somalicabletv) | 522K | News |
| | SLNTV (https://www.youtube.com/@SLNTVs) | 427K | Somaliland National TV; label as state media |
| | Arabsiyo News (https://www.youtube.com/@Arabsiyonewsz) | 287K | Northern news |
| | Dalsan TV (https://www.youtube.com/@dalsantv3735) | 285K | Mogadishu-based [I] |
| | Kalsantv Official (https://www.youtube.com/@KalsantvMainOffice) | 270K | News |
| | Goobjoog (https://www.youtube.com/@GoobjoogMedia) | 174K | Mogadishu media group [I] |
| | Risaala TV (https://www.youtube.com/@risaalatv) | 116K | News |
| | Hargeysa Today (https://www.youtube.com/@HargeisaToday) | 105K | Hargeisa news |
| **Music** | Astaan Music (https://www.youtube.com/@astaan_music) | 204K | Music videos and live sessions |
| | Aar Maanta (https://www.youtube.com/@aarmaanta) | 138K | UK-based singer; clear lyrics |
| | Unique Somali Music (https://www.youtube.com/@Uniquesomalimusic) | 48.3K | Aggregator; check rights before use |
| | Leento Music (https://www.youtube.com/@LeentoMusic1) | 40.1K | Label or aggregator; check rights |
| **Kids** | Somali Kids (https://www.youtube.com/@SomaliKidsSongs) | 207K | Children's songs; A1 |
| | Learn Somali with Miss Mariam (https://www.youtube.com/@SomaliForBabiesAndToddlers) | 16.7K | Toddler content; A1; possible creator partner |
| | Somali Kids Learning (https://www.youtube.com/@Somalikidslearning) | 6.38K | A1 |
| **Learning** | Afsomali101 (https://www.youtube.com/@afsomali101) | 33.8K | Learner-directed; possible creator partner |
| | Somali with Abzi (https://www.youtube.com/@somaliwithabzi) | 21.6K | Learner-directed, heritage-friendly; possible creator partner |
| | Learn Somali (https://www.youtube.com/@LearnSomali) | 8.84K | Learner-directed |
| **Food and culture** | Xawaash FoodBlog (https://www.youtube.com/@XawaashFoodBlog) | 200K | Somali cooking; may be mostly English, check |
| | SAN Cooking (https://www.youtube.com/@SANCooking) | 80.6K | Cooking; A2 |
| | Abwaan Dahabside (https://www.youtube.com/@AbwaanDahabside) | 17.2K | Poetry recitation; C1 |
| | Somali Literature Media (https://www.youtube.com/@SomaliLiteratureMedia) | 8.02K | Literature and poetry |

**Not checked and excluded:**
- Many official artist channels could not be told apart from fan re-uploads in search results
  (Nimco Happy, Hodan Abdirahman, Sahra Halgan, Mursal Muuse each returned several small
  channels) [V]. Use YouTube "Topic" channels and label channels only after a reviewer confirms
  them.
- **Do not allowlist** channels that cover the Somali community from outside in a hostile or
  sensational way; one such US channel appeared in the "Somali interview show" search results
  today [V] (§6).

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **BBC Somali** | https://www.bbc.com/somali (Somali headlines today [V]) | Radio, TV and web; the reference standard |
| **VOA Somali** | https://www.voasomali.com/ (title "VOA Somali – Codka Mareykanka" [V]) | Radio, TV and web; also carries a *Sesame* children's segment in Somali (seen today [V]) |
| **Radio Ergo** | https://www.radioergo.org/ (Somali humanitarian news today [V]) | Humanitarian radio about rural life, drought and displacement; clear speech; check reuse terms |
| **Radio Mogadishu** (state) | https://www.radiomuqdisho.so/ returned 403 [V] | Somalia's state radio |
| **Radio Hargeisa** (Somaliland state) | Not checked | Somaliland's state radio |
| **Radio Dalsan** | https://www.radiodalsan.com/ (responds; English headlines on the home page [V]) | Mogadishu FM |
| **Radio Kulmiye** | https://www.radiokulmiye.net/ returned 500 [V] | Mogadishu FM |
| **TV** | SNTV, SLNTV, Universal, Horn Cable, Astaan, Somali Cable, Dalsan, Kalsan, Goobjoog [V: §3.1 channels] | All have the YouTube channels in §3.1 |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V] | Notes [I] |
|---|---|---|---|
| **BBC News Somali** | https://www.bbc.com/somali | **Somali** | Best clear-standard news text and video |
| **VOA Somali** | https://www.voasomali.com/ | **Somali** | US public broadcaster |
| **Hiiraan Online** | https://www.hiiraan.com/ | **Somali** ("Wararka Maanta") | Long-running diaspora news portal |
| **Caasimada Online** | https://www.caasimada.net/ | **Somali** | Mogadishu-focused |
| **Goobjoog** | https://goobjoog.com/ | **Somali** ("Isha Dadweynaha") | Mogadishu media group |
| **Horseed Media** | https://www.horseedmedia.net/ | **Somali** | Puntland-focused |
| **Hadhwanaag** | https://www.hadhwanaag.ca/ | **Somali** (social and family articles today) | Northern; good B1 reading |
| **Radio Ergo** | https://www.radioergo.org/ | **Somali** | Humanitarian; rural life |
| **SONNA** (Somali National News Agency) | https://sonna.so/ | English headlines on the home page | State agency; label as state media |
| **Somali Guardian** | https://www.somaliguardian.com/ | English | For `source_language: en` stories |
| **Somaliland Chronicle** | https://www.somalilandchronicle.com/ | Responds; English [I] | Somaliland perspective in English |
| Excluded | jamhuuriya.info (the domain now serves unrelated content), saxafimedia.com (account suspended), kaabtv.com (406), geeskaafrika.com (placeholder content) [V] | — | Check Somaliland Somali-language outlets by hand |

**Balance:** the allowlist must include Mogadishu, Puntland and Somaliland outlets and the
international broadcasters (BBC, VOA), and must label state media (§6).

### 3.4 Music scene and artists

**Scene and artists** [I unless a channel count is given in §3.1]:
- **Classic era:** the Waaberi ensemble, Magool, Maryam Mursal, Hasan Adan Samatar, Mohamed
  Mooge Liibaan, and the Dur-Dur Band (funk and soul from 1980s Mogadishu).
- **Current artists with large audiences:** Nimco Happy (whose "Isii Nafta" went viral
  worldwide on TikTok), Hodan Abdirahman, Aar Maanta (§3.1), Sahra Halgan (Somaliland), Mursal
  Muuse, Kiin Jamac.
- **Song and poetry are close:** many songs set poems (*hees*), and recited poetry draws large
  audiences (§3.1, culture channels).

**For the feed:**
- **Best sources:** TV stations' music channels (Astaan Music), artists' official channels once
  confirmed, and live performances.
- **Lyrics rights:** quote at most the two lines `social-song` allows.
- **Religious views on music differ** (§6): offer a "no music" feed setting for Somali.

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| **Guntiino Podcast** | https://www.youtube.com/@GuntiinoPodcast (57.7K [V]) | Conversational; check language mix |
| **The Diary Room Podcast** | https://www.youtube.com/@thediaryroompodcast (43K [V]) | Check language mix (likely diaspora, mixed) [I] |
| **IN MY OPINION PODCAST** | https://www.youtube.com/@IMOPODCAST (38.3K [V]) | Check language mix |
| **Innovation Somalia Podcast** | https://www.youtube.com/@innovationsomaliapodcast9123 (26.6K [V]) | Tech and business |
| **ABTI Network** | https://www.youtube.com/@AbtiNetwork (15.2K [V]) | Talk |
| Spotify and Apple charts | — | Not checked today [I] |

### 3.6 Marketing fit

- **`social-news`:** BBC Somali, VOA Somali, Radio Ergo (humanitarian stories told with dignity).
- **`social-story`:** Somali history, poets and athletes (for example Mo Farah, a
  Somali-British athlete [I]); Radio Ergo human stories.
- **`social-song`:** Nimco Happy, Aar Maanta, classic Waaberi-era songs, with rights checked.
- **`social-phrase`:** *walaal*, *iska warran*, *nabad*, *waxaan rabaa*, *inshaa Allaah* in real use.
- **Pitch** (from `language-opportunity-research.md`): "For Somali kids in London and
  Minneapolis who want to talk to their grandparents."

The opportunity study measured a first-page median of 157,000 views for Somali [V-doc:
`language-opportunity-research.md`], so the content supply is real; music and viral comedy are
thinner than for Tagalog or Patwa [V-doc: the same study's ★ ratings].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | **No YouTube automatic captions for Somali.** 1. Uploaded captions where a channel has them (BBC, VOA and some dramas may [I]). 2. **The bake-off winner** among: ElevenLabs **Scribe v3** (Somali, "Moderate" bucket, over 25% to 50% WER); **Google `chirp_2`** `so-SO` (us-central1, europe-west4, asia-southeast1; also `chirp`); **Azure** fast or batch `so-SO`; **AWS Transcribe** batch `so-SO`; **Omnilingual** `som_Latn` (own worker). 3. An LLM correction pass with the spelling normaliser and the channel's glossary. 4. **Human review** of every clip used in marketing, and of feed clips through the launch window | YouTube list without Somali [V S1]. Scribe bucket [V S2]. Google [V S5]. Azure [V S6]. AWS [V S7]. Omnilingual [V S8] |
| **Open or own ASR** (bake-off, alignment, own model) | **Omnilingual ASR** `som_Latn`: 501.2 training hours, published CER 6.1 (7B LLM-ASR), Apache-2.0: the commercial base for an own model. **MMS-1b-all** adapter `som` (CC BY-NC, pre-commercial only): measured 42.4% WER, 12.3% CER. **Whisper large-v3:** measured 88.3% WER, not usable | Omnilingual [V S8]. MMS adapter [V S9]. MMS and Whisper measurements [V-doc: `african-languages.md` ASR table] |
| **Live / learner ASR** | **Not in `config.ts` `speak.routing.recognisers`** (no `so` entry) [V S10]. **No Deepgram model lists Somali** [V S4], so neither `liveTagged` nor the Deepgram `liveTarget` route exists. Candidates, to be measured on 50 learner attempts (heritage and non-heritage) and 40 real clips: (a) **Azure real-time `so-SO`** as `liveTarget`; (b) **AWS Transcribe streaming `so-SO`** as `liveTarget`; (c) **Scribe v3 Live** (no Live language list published [V S2]); (d) **`chunked`** through Okiri's speech worker on Omnilingual or a fine-tuned model. **Recommended launch setting: `chunked`**, moved to `liveTarget` if Azure or AWS wins the learner bake-off. LLM span detection after the session, as in every tier | Azure [V S6]. AWS [V S7]. Scribe [V S2]. Recommendation [I] |
| **ElevenLabs Agents** (calls and scenarios) | `so` accepted. Somali recognition inside Agents is unmeasured; test 30 learner calls before relying on it, and keep the speech-worker transcript as the record for the after-call analysis | [V-doc: `config.ts` `agentLanguages` and its comment, test agents created 8 December 2026] |
| **TTS** | 1. **ElevenLabs Eleven v4 / v3** (Somali `so`). Multilingual v2, Flash v2.5 and Turbo v2.5 do **not** list Somali, so the low-latency models are unavailable; check Agents' latency with v3/v4 [I]. **Voice library:** one native Somali voice ("Salma", `so-standard`, young female) and one English-described "old Somalian elder" voice. Okiri needs more: design voices or professional voice clones from consenting native speakers (male, elder, female adult, child-friendly). 2. **Azure:** `so-SO-UbaxNeural` (female), `so-SO-MuuseNeural` (male). 3. **MMS-TTS `som`** (CC BY-NC) for pre-commercial reference audio only | ElevenLabs models [V S3]. Voice library search through the ElevenLabs connector, read-only, no credits [V S11]. Azure [V S6]. MMS-TTS [V S12] |
| **Pronunciation feedback** | **No vendor scorer.** Azure pronunciation assessment covers 33 locales and **not** `so-SO`. Okiri's own approach: (1) transcript-level checks as for other languages (wrong word, wrong marker, wrong verb ending); (2) a **forced-alignment, goodness-of-pronunciation score** from Omnilingual (Apache-2.0) against a lexicon that marks vowel length, double consonants and the pharyngeals, the three features learners most often get wrong and the easiest to score [I]; (3) pitch is played from reference audio and **not scored at launch**. The card is tolerant at launch and outside level-up (D8). The owner has accepted less exact feedback | Azure list [V S6]. Approach [I] |
| **Translation** | LLM first; **Google Translate** NMT (`so`) and the Translation LLM (Somali listed as experimental) as cross-checks. NLLB-200 chrF++ 43.0 English→Somali, 52.8 Somali→English | Google [V S13]. NLLB [V-doc: `african-languages.md`] |

**Bake-off (LX-2), to add before launch.**
- **Test material:** 40 real clips from the §3 channels (news, talk shows, vlogs, drama, radio),
  half Northern and half Southern speech, plus the 40 FLEURS `so_so` test sentences chosen by
  the existing hash rule.
- **Systems:** Scribe v3, Google `chirp_2`, Azure, AWS Transcribe, Omnilingual, MMS (reference).
- **Scoring:**
  - **WER and CER** on the raw output;
  - **spelling-normalised WER** (doubled vowels folded, dh/r folded, apostrophes removed) next
    to the raw WER, because reference transcripts themselves vary [V: FLEURS];
  - **English-span accuracy** on diaspora clips.

  Read speech flatters every system [V-doc: `launch-languages.md` §2.3].
- **Own model:** if no vendor reaches usable caption quality on real clips, fine-tune Omnilingual
  on reviewed Okiri captions (step 6 in §8). This is the same route as Lingala and Haitian Creole.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", plus the tier-3 review queue without its label**
*(judgement)*. Tier 3 in `launch-languages.md` §2.4 carries a "beta language" label, which the
owner has ruled out; the review queue itself is a quality step, not a label.

**Quick assessment, reasoning only, not measured** [I]:
- Somali is mid-to-low resource in web text: FineWeb-2 has 368.8M words for `som_Latn`, against
  569.5M for Swahili and 1.64B for Tagalog [V-doc: `african-languages.md`, `docs/languages/tl.md`].
- Machine translation quality is lower than Swahili's: NLLB chrF++ 43.0 into Somali against 58.6
  into Swahili [V-doc].
- Frontier models write readable Somali and gloss it well, but **typical failures** are:
  - **vowel length and spelling drift** (short for long vowels, as in much web text);
  - **wrong sentence marker** (*waa* where *baa* or *waxaa* is natural) and wrong verb form
    after a focused subject;
  - **gender and plural agreement** errors, especially plurals that switch gender;
  - **calques from English** and over-formal Arabic-origin vocabulary;
  - **mixing Northern and Southern forms** within one text.

**What this means here:**
- native-written few-shot examples per content type (vlog-style dialogue, news rewrite, Kiri chat),
  in the Northern standard;
- a second-model cross-check;
- **every shared item (news rewrite, pack, scene) passes a native reviewer in the launch window**;
  per-learner rewrites stay constrained as `launch-languages.md` §2.4 describes.

**To measure in LX-2:**
- a FLORES-200 check both ways (`som_Latn`), like the Swahili and Haitian Creole checks in
  `launch-languages.md` §2.3;
- a 50-item native rating of generated dialogue for naturalness (1–5). Target ≥ 4 before the
  review pass can be sampled instead of total.

**Translation:** Google Translate supports Somali (`so`), and the Translation LLM lists it as
experimental [V S13]. Use it as a cross-check, not the writer.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Somaliland.** Somaliland declared independence in 1991 and governs itself; its
  international status is contested and has been in the news [I; check the current position
  before launch]. The England and Wales census lists "Somalilander" as a separate ethnic
  identity (25,446 people) [V-doc: `language-opportunity-research.md` S8].
  - Never present Somaliland as "part of Somalia" or as independent in Okiri's own voice: name
    places as they are (Hargeisa, Somaliland), and avoid maps and flags in content.
  - News cards from Somaliland outlets say "Somaliland"; from Mogadishu outlets, follow the
    outlet's wording and attribute it.
  - Northern and Southern learners both need to see their speech accepted (dh/r, words).
- **Clan and lineage.** Clan is central to politics and sensitive in conversation. Kiri never
  asks a learner's clan, scenarios never use clan as a plot device, and content never jokes about
  clans. Clan references are taught for recognition only (`clan-and-lineage-awareness`).
- **Religion.** Somalis are overwhelmingly Muslim. Religious formulas are everyday language and
  are taught respectfully; Quranic quotations are never used as teaching examples or in jokes.
  - Scenarios avoid alcohol, pork, dating and romance; dress in images is modest.
  - **Some families consider music inappropriate.** Offer a "no music" option for the Somali
    feed and keep music out of default kids' content.
  - Ramadan and Eid timing matters for marketing and for scenario content.
- **Conflict and security news.** Fighting around Baidoa led Somali headlines today [V: BBC
  Somali, Caasimada, Horseed, Somali Guardian]. Al-Shabaab, clan conflict and federal-state
  disputes are frequent topics.
  - Never auto-publish political or security stories (`social-checks` never-auto list).
  - Do not use violent footage, and do not frame Somalia only through war, famine or piracy.
  - Label state media (SNTV, SLNTV, SONNA) and balance sources (§3.3).
- **Diaspora politics.** Somali communities, especially in Minnesota, have been the target of
  hostile political rhetoric and sensational coverage in the US [I]. Marketing must never touch
  this, and channels that cover the community in a hostile way are excluded (§3.1).
- **Humanitarian imagery.** Drought and displacement stories are told with dignity (Radio Ergo
  is a good model), never as pity or spectacle.
- **Heritage shame.** Many diaspora learners feel judged for weak Somali, and families sometimes
  worry about children losing the language and culture. Kiri must never mock, correct harshly or
  compare. Celebrate what the learner understands (`language-opportunity-research.md` §4.4).
- **Names.** Somalis usually carry a given name, the father's name and the grandfather's name,
  with no family surname [I]. Forms and scenarios must not assume a surname.
- **Gender.** Address terms and some verb forms differ by gender; Kiri asks how to address the
  learner instead of guessing.

**Community partners worth approaching** [I unless stated]:
- **Language institutions:**
  - the **Regional Somali Language Academy** (*Akadeemiyada Goboleed ee Af-Soomaaliga*),
    established in June 2013 in Djibouti City by the governments of Djibouti, Somalia and
    Ethiopia [V, secondary], for orthography and terminology;
  - Somaliland's cultural institutions, for example the **Hargeisa Cultural Centre** and the
    **Hargeisa International Book Fair** (Redsea Cultural Foundation).
- **Diaspora culture and heritage:**
  - **Kayd Somali Arts and Culture** (London; https://www.kayd.org/, responds [V]), organiser of
    Somali Week;
  - the **Somali Museum of Minnesota** (https://somalimuseum.org/, responds [V]);
  - Somali youth organisations in Minneapolis and London, and Somali student associations, for
    heritage testers.
- **Universities:** SOAS (London) and US universities that have taught Somali (for example the
  University of Minnesota and Ohio State) for reviewers and placement design; the **Somali
  Studies International Association**.
- **Creators:** learner-directed creators (Somali with Abzi, Afsomali101, Learn Somali with
  Miss Mariam; §3.1) as launch partners, and one or two mid-size vloggers for marketing.
- **Data:** Mozilla Common Voice. Sponsor completion of the `so` sentence set (266 of 750 [V])
  and opening the language for recording, giving back CC0 data.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **No YouTube automatic captions** [V] | Every uncaptioned feed clip needs Okiri's own transcript; cost and delay | Bake-off winner plus LLM correction; prioritise channels that upload captions; human review in the launch window; own Omnilingual fine-tune |
| **Weak ASR on real speech** (MMS 42%, Scribe "Moderate", Omnilingual CER 6.1) [V, V-doc] | Wrong captions and taps; Kiri mishears learners | Spelling-normalised bake-off; `chunked` route at launch; tolerant grading; fine-tune on reviewed captions |
| **Inconsistent spelling in real text** [V: FLEURS] | Inflated WER; learners marked wrong for native spellings; noisy frequency counts | Spelling normaliser; grader tolerance rules (`curriculum/so.md`) |
| **One native ElevenLabs voice** [V] | Every character sounds the same | Design voices or consented professional clones; Azure's two voices as a fallback |
| **No pronunciation-assessment vendor** [V] | Pronunciation card less exact | Own GOP scorer on length, double consonants and pharyngeals; pitch unscored; owner accepted |
| **LLM errors in markers, agreement and spelling** [I] | Content sounds translated; heritage learners notice at once | Tier 2 with native few-shots, cross-check and a native review pass on all shared content |
| **Political, clan and Somaliland sensitivity** [I] | Trust and brand risk in a small, connected community | Neutral naming, balanced sources, state media labelled, never auto-publish politics, reviewers from North and South |
| **Music and drama rights; religious views on music** [I] | Takedowns; families opting out | Official uploads only; two-line lyric limit; "no music" setting |
| **Heritage placement** | Bored heritage learners at A1, or lost ones at B1 | Productive-skill level check; separate receptive and productive bands |
| **Example forms unverified** (every form in the map without [V-att] is [I]) | Errors in core content | Native verification before content authoring (checklist step 1) |

**Full launch needs, and none of these exist yet:**
1. Native reviewers: two or more, from the North and the South, one experienced with heritage
   learners.
2. The caption bake-off, the transcription pipeline and a `so` entry in
   `speak.routing.recognisers` (`config.ts` has `so` only in `agentLanguages` [V]).
3. The spelling normaliser, the suffix analyser and the spoken frequency list.
4. A curated, reviewed and politically balanced channel and news allowlist (§3).
5. Native-written few-shots for every content type, and Kiri's Somali persona prompt with the
   address-term, religion and clan rules.
6. More ElevenLabs Somali voices.
7. The own pronunciation scorer and a lexicon with vowel length, double consonants and
   pharyngeals marked.
8. The heritage placement check.
9. Content authoring for 206 concepts with verified forms.
10. Store listing, marketing copy and per-language social accounts in Somali and English.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (two or more: Northern and Southern; one experienced with heritage learners). Verify the map's example forms and judgement calls 1–7 | 3–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `so` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no written tone, spelling normaliser on, English-span handling on | 1–2 days | — |
| 3 | **Channel and news allowlist** from §3, reviewed by a native reviewer; tag each source with level band, region and stance; label state media | 2–3 days | 1 |
| 4 | **Caption bake-off (LX-2)** on 40 real clips and 40 FLEURS sentences: Scribe, Chirp 2, Azure, AWS, Omnilingual, MMS; raw and normalised WER | 3–4 days | 3 |
| 5 | **Transcription pipeline:** bake-off winner in the speech worker, LLM correction pass, spelling normaliser, English-span tagger, human review queue for marketing clips | 5–7 days | 4 |
| 6 | **Own model (if step 4 shows no usable vendor):** fine-tune Omnilingual on reviewed captions and FLEURS; re-run the bake-off | 8–12 days plus review | 5 |
| 7 | **Suffix analyser plus first frequency list** (FLEURS plus the first 300–500 pool transcripts), then radio | 7–10 days | 5 |
| 8 | **Learner ASR bake-off** (50 learner attempts): Azure and AWS streaming against `chunked` → set `speak.routing.recognisers.so` | 2–3 days | 5 |
| 9 | **LLM tier-2 setup:** native-written few-shots per content type, cross-check prompts, FLORES and naturalness ratings, review queue | 3–5 days | 1 |
| 10 | **Voices:** design or clone three to four native Somali voices (with consent), choose Kiri's voice, check Agents latency on v3/v4 | 2–4 days | 1 |
| 11 | **Grader:** marker-level matchers (*waa*, *baa*/*ayaa*, *waxaa* and the verb form each needs), gender and plural agreement, spelling tolerance and English-span rules | 5–7 days | 7 |
| 12 | **Concept bundle and content:** load the 206-row bundle and author proving content A1–B1 first (134 concepts), then B2–C2 | 15–25 days of authoring plus review | 1, 9, 11 |
| 13 | **Kiri and Agents:** Somali persona with address-term, religion and clan rules; scenario characters; 30 test calls | 2–3 days | 8, 9, 10 |
| 14 | **Pronunciation card:** lexicon with vowel length, double consonants and pharyngeals; forced-alignment scorer on Omnilingual; reference audio from Northern and Southern speakers | 6–10 days | 7, 10 |
| 15 | **Heritage placement check** (productive and receptive bands) | 3–4 days | 11, 12 |
| 16 | **Marketing:** per-language accounts, first `social-news`, `social-story` and `social-phrase` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 17 | **Launch audit:** a native review of a sample from every content type; check the sensitivity rules | 2–3 days | all |

**Rough total:** about 70–110 working days of engineering, authoring and review, run in parallel
tracks [I]. Somali costs more than Tagalog mainly because of captions (steps 4–6).

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | YouTube Help, "Use automatic captioning" (the language list for long-form videos and Shorts does not include Somali): https://support.google.com/youtube/answer/6373554 |
| S2 | ElevenLabs speech-to-text, languages and accuracy buckets (Somali `som` in "Moderate", over 25% to 50% WER; Scribe v3 Live multilingual mode with no language list): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | ElevenLabs models and languages (Somali in Eleven v4 and v3; not in Multilingual v2, Flash v2.5 or Turbo v2.5): https://elevenlabs.io/docs/models |
| S4 | Deepgram models and languages (no Somali entry): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Google Cloud Speech-to-Text supported languages (`so-SO` on `chirp` and `chirp_2` in us-central1, europe-west4, asia-southeast1): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S6 | Azure Speech language support (`so-SO` real-time, monolingual post-stream refinement, batch, fast transcription; TTS `so-SO-UbaxNeural` and `so-SO-MuuseNeural`; pronunciation assessment's 33 locales, without `so-SO`): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S7 | AWS Transcribe supported languages (Somali `so-SO`, batch and streaming): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Omnilingual ASR: per-language CER table (`som_Latn`, 501.2 h, CER 6.1) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids (`som_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py; corpus listing (no `som_Latn`) https://huggingface.co/datasets/facebook/omnilingual-asr-corpus |
| S9 | MMS-1b-all model files (adapter `som`; CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-1b-all |
| S10 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only) |
| S11 | ElevenLabs voice library, searched through the ElevenLabs connector (`languages: so`: one voice, "Salma", `so-standard`; text search "Somali": two voices; read-only, no credits) |
| S12 | MMS-TTS Somali (`facebook/mms-tts-som`, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-som |
| S13 | Google Cloud Translation languages (Somali `so`; Translation LLM lists Somali as experimental): https://docs.cloud.google.com/translate/docs/languages |
| S14 | FLEURS `so_so` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/so_so |
| S15 | FineWeb-2 file listing (`data/som_Latn/train/000_00000.parquet`, 998,755,699 bytes): https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 |
| S16 | Common Voice language stats (`so`: 0 hours, not contributable, 266/750 sentences): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S17 | WAXAL dataset card (language list without Somali): https://huggingface.co/datasets/google/WaxalNLP |
| S18 | Hugging Face dataset search "somali" and cards for `maanka2/somali-web-corpus` (MIT) and `HusseinBashir/somali_speech` (Apache-2.0) |
| S19 | YouTube channel search results for every channel in §3.1 (subscriber counts read by script) |
| S20 | News sites read by script for title and headlines: BBC News Somali, VOA Somali, Hiiraan Online, Caasimada Online, Goobjoog, Horseed Media, Hadhwanaag, Radio Ergo, SONNA, Somali Guardian, Somaliland Chronicle, Radio Dalsan, Kayd, Somali Museum of Minnesota; others' HTTP status as noted |
| S21 | Wikipedia, Somali language (https://en.wikipedia.org/wiki/Somali_language) and Somali alphabet (https://en.wikipedia.org/wiki/Somali_alphabet), secondary sources for dialects, status, the Academy and the alphabet |
| — | Repository: `docs/language-opportunity-research.md` (Somali row; §4.3, §4.4; S6–S8), `docs/african-languages.md` (ASR, TTS, text and rubric rows), `docs/launch-languages.md` (§2.3–2.5), `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/curriculum/so.md` |

**Method.** Downloads (FLEURS TSVs, the Omnilingual CSV and id list, vendor documentation pages,
YouTube search pages and news pages) went into a session scratch folder. They were treated as
untrusted data and parsed only, with `python3 -I`. Nothing in the repository changed except this
file and `docs/curriculum/so.md`. No ASR or TTS was run and no credits were spent.
