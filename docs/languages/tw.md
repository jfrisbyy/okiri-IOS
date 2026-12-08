# Twi (`tw`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/tw.md` (195 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Twi launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish.

Where live speaking or pronunciation feedback has to route differently or is less exact, that
is accepted. This brief takes that decision as given and lists what full launch still needs.

**Language code.** `tw` (ISO 639-1 Twi). Vendors use other codes for the same language:
`ak` (Deepgram, Google Translate), `aka_Latn` and `twi_Latn` (Omnilingual, FineWeb-2,
FLORES), `aka` (MMS, WAXAL ASR) and `twi` (WAXAL TTS). The routing table must map them.

**Evidence tags.**
- **[V]** read or measured today (8 December 2026), with the URL in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Twi is the hardest new launch language on speech and the richest on culture.**

**No commercial vendor covers the core speech loop:**
- **Captions:** YouTube makes no automatic captions for Twi [V], and neither ElevenLabs Scribe
  nor Google Cloud Speech nor Azure lists it [V]. Feed captions must come from Okiri's own
  ASR.
- **TTS:** ElevenLabs does not list Twi or Akan [V]. **Gemini 3.8 Flash TTS and Flash-Lite TTS
  list Akan** [V], which is the one "found" voice to test. Otherwise Okiri trains its own voice
  on CC-BY-4.0 WAXAL data [V].
- **ElevenLabs Agents:** not available for Twi (`tw`/`ak` are not in `agentLanguages` [V];
  the models page does not list it [V]). Kiri's calls and scenarios need Okiri's own loop.
- **Pronunciation assessment:** no vendor [V for Azure; I for the rest].

**What does exist:**
- **Live ASR candidate:** Deepgram Nova-3 lists **Akan `ak`** as a monolingual language [V].
  Untested; if it holds up on learner speech, `tw` can be `liveTarget`.
- **Open ASR:** Omnilingual ASR reports **CER 2.5 for `aka_Latn` on 45.1 training hours**
  (Apache-2.0) [V]. Its `twi_Latn` row is weaker (CER 11.9, 8.1 h) and `twi_Latn` is not in the
  model's language-id list, so condition on `aka_Latn` [V]. MMS has an `aka` adapter [V].
- **Open data, commercial-friendly:** WAXAL Akan ASR (University of Ghana, CC-BY-4.0):
  12,752 labelled utterances plus about 175,000 unlabelled [V]; WAXAL Twi TTS (CC-BY-4.0,
  1,093 utterances) [V]; UGSpeechData (about 1,000 hours of Akan audio, about 100 hours
  transcribed, CC BY 4.0) [V, secondary].
- **Translation:** Google Translate lists Twi (Akan) `ak` [V]; GhanaNLP's Khaya offers Twi
  translation, ASR and TTS [V that the service exists; terms unread].

**The real work:**
1. An own caption and learner ASR model (Omnilingual `aka` fine-tuned on WAXAL and
   UGSpeechData, Fante filtered out).
2. An own or found voice (Gemini Akan bake-off against an own voice on WAXAL `twi_tts`).
3. Native review, because the LLM tier is weak (FLORES chrF++ 37.9 English→Twi [V-doc]).

**The pull is strong:** a large heritage base (US 141,000 speakers; UK 112,866 Ghanaians
[V-doc]), only Pimsleur teaches it [V], and Kumawood films, highlife, gospel, Afrobeats and
Kumasi drill give the feed abundant material (Kumawood "twi movie" first-page median 148,619
views [V-doc]).

**What full launch still needs, in order** (§8):
1. Native reviewers.
2. The Unicode and spelling normaliser and the prefix analyser.
3. A speech bake-off (Deepgram `ak`, Omnilingual `aka`, MMS `aka`, Khaya, Gemini).
4. Own caption ASR in the speech worker.
5. The voice (Gemini Akan or own).
6. The spoken frequency list.
7. The routing entry in `config.ts`.
8. Channel and news allowlists.
9. Kiri's own conversation loop.
10. An own pronunciation scorer with tone feedback.

---

## 1. Dialect and orthography

- **Variety taught:** Asante Twi as spoken in Kumasi and in Twi media [I].
  - **Accepted and recognised:** Akuapem (B2 recognition; spellings always accepted).
  - **Recognition only:** Fante and Bono (C1), regional accents (C2).
  - The opportunity study made the same call [V-doc: `language-opportunity-research.md`
    §4.4].
- **Orthography:** the 1978 Unified Akan Orthography, with Asante spellings persisting
  alongside Akuapem and Fante ones [V-doc]. Okiri's own text uses the Asante forms native
  Asante writers use today (final -ɛ in *deɛ*, *berɛ*, *-foɔ*; *firi*), which are attested in
  the WAXAL Twi transcripts and on akannews.com [V]. **No tone marks.**
- **Unicode normalisation is required, not optional** [V, measured today]:
  - Canonical: ɛ U+025B, ɔ U+0254, Ɛ U+0190, Ɔ U+0186.
  - Look-alikes found today: Greek ε U+03B5 (2,060 in FineWeb-2; 98 on the akannews home
    page), ↄ U+2184 (843 in FineWeb-2; in WAXAL Twi TTS transcripts), ᴐ U+1D10 (458; on
    akannews), ɜ U+025C (24), and in WAXAL Akan ASR transcripts Ↄ U+2183 and ℇ U+2107.
  - Chat stand-ins: *3* for ɛ (*y3* for *yɛ*, 72 in FineWeb-2 [V]); plain e/o for ɛ/ɔ [I].
  - Apostrophes ' and ’ both occur in contractions [V].
- **Naming.** "Twi" in marketing (the searched term), "Twi (Akan)" in the app. Ask partners
  whether to say "Asante Twi" (§6).
- **Twi with English.** Taught as real usage: English words natives use are accepted, never
  required; English spans are tagged in captions and not counted as Twi vocabulary
  (`curriculum/tw.md`, "Dialect, orthography and the code-switching decision").

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks Twi roots after prefix stripping. English
spans are counted separately (they feed the grader's acceptance list).

**Why speech-first matters more for Twi than for any launch language so far:** the written web
is dominated by religious text. Of FineWeb-2's 6,023 `twi_Latn` documents, 3,390 come from
biblica.com and 1,558 from jw.org (82%), and *onyankopɔn* and *awurade* are in the top 30
words [V, measured today]. A web-ranked list would teach church Twi first.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **WAXAL Akan ASR** (`google/WaxalNLP`, config `aka_asr`, University of Ghana) | Transcribed natural speech: people describing pictures, with English words as spoken (*phone*, *video*, *lorry*) | 10,107 train, 1,123 validation and 1,522 test utterances; about 175,000 unlabelled; 57 GB in all [V] | CC-BY-4.0 [V] | **First ranking source** and the ASR test set. **Filter Fante first:** 2 of the 15 speakers in a 100-row sample wrote Fante forms (*dze*, *nyimpa*) [V, sampled]; the language label is `aka` for all |
| 2 | **UGSpeechData** (University of Ghana; DOI 10.57760/sciencedb.22298) | Read and prompted speech | About 1,000 h of Akan audio per language, about 100 h transcribed [V, secondary: search summary of the Data in Brief article] | CC BY 4.0 [V, WAXAL card] | Second ranking source, after de-duplicating against WAXAL (WAXAL's ASR data came from it [V]) |
| 3 | **Okiri pool transcripts:** own ASR on allowlisted video and radio (§3), with a native-corrected 5% sample | Real Kumawood, comedy, vlog, radio and news Twi | Target ≥ 1M running words before ranking [I] | Transcripts for counting only, never redistributed [I] | **Primary ranking source once it exists**; it is the only source of film, comedy and talk-radio register |
| 4 | **Common Voice `tw`** | Read sentences and their text | 1.4 h recorded, 0.3 h validated, 22 speakers; 49,180 sentences; open for contribution [V] | CC0 | Sentence text as a check; Okiri can sponsor recording (§6) |
| 5 | **WAXAL Twi TTS** (`twi_tts`) | Read, phonetically balanced Asante-spelled sentences (news, weather, folktales) | 1,093 utterances; 0.63 GB [V] | CC-BY-4.0 [V] | Spelling reference; voice training (§4) |
| 6 | **FineWeb-2 `twi_Latn`** | Web text | 6,023 documents; about 5.4M word tokens by today's count [V]; 82% Bible and JW [V] | ODC-By 1.0 plus Common Crawl terms [V-doc] | Written comparison and spelling variants only; never the ranking source |
| 7 | **BibleTTS Asante Twi and Akuapem Twi** (OpenSLR 129) | Bible readings, single speaker, studio quality | 15 GB and 16 GB; up to 80 h per language [V] | CC BY-SA 4.0 [V] | Excluded from ranking; possible voice data after a share-alike review |
| 8 | **GhanaNLP parallel corpora** (Twi, Fante, Ewe, Ga, Kusaal; arXiv 2603.13793) | English–Twi sentence pairs | Not measured | Not read [I] | Translation checks |
| 9 | **Twi Wikipedia** (Akan Wikipedia closed to editing in April 2023; Twi and Fante continue [V]) | Encyclopaedic text | Small (4,749 articles for Twi/Akan [V-doc: `african-languages.md`]) | CC BY-SA | Not for ranking |

### 2.2 What to build first

1. **Normaliser** (about 1 day [I]): the Unicode look-alikes and chat stand-ins in §1,
   apostrophes, joined or split pronoun prefixes, Akuapem↔Asante spelling pairs as variants.
2. **Prefix analyser** (rule-based, like Lingala's stemmer; about 4–6 days [I]). It strips:
   - subject prefixes me-, wo-, ɔ-/o-, ɛ-/e-, yɛ-/ye-, mo-, wɔ-;
   - aspect prefixes re-, bɛ- (and contracted mɛ-), a-/wa-, rebɛ-, kɔ-;
   - nasal negation n-/m- with assimilation;
   - the past (lengthened final vowel, Asante -ɛ/-eɛ);
   - noun prefixes and -foɔ, -ni plurals as a separate pass.

   Check it on 500 hand-analysed forms from the native reviewer.
3. **Fante filter** for WAXAL and pool text: a lexicon of Fante markers (dz-, tsy-, *nyimpa*,
   *do* for *so*) plus a small classifier; about 2 days [I].
4. **English-span tagger:** script and dual lexicon plus the LLM span detector
   (`launch-languages.md` §2.5); about 2 days, reusing Tagalog's [I].
5. **First list** from WAXAL Akan transcripts (Fante removed) plus Common Voice text, compared
   with FineWeb-2 the way `lingala-frequency.md` §5 does.
6. **Add pool and radio transcripts** once the caption ASR runs (§4), then re-rank.
7. **Hand lists, pinned:** subject and object pronouns, copulas, aspect prefixes, *no*, *bi*,
   *na*, *ne*, *sɛ*, numbers, counting forms for people, day names, greeting formulas and kin
   terms.

---

## 3. Content sources for the feed and marketing

YouTube subscriber and video counts were read from each channel page today [V] (some pages
did not expose the video count). The channel's language mix and level band are my judgement
[I]. **Every channel needs a native reviewer's sign-off before it enters the allowlist**, and
rights are checked per channel (many Kumawood uploads are by aggregators, not producers [I]).

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers, videos [V] | Notes [I] |
|---|---|---|---|
| **Kumawood films and drama** | Twi Films (https://www.youtube.com/@twifilms8295) | 420K, 459 | Full Kumawood films (Lil Win, Akrobeto, Maame Serwaa in titles [V]); B1–C1; confirm the uploader holds rights |
| | Wezzy Empire TV (https://www.youtube.com/@WezzyEmpireTVofficial) | 578K | Films with Kwadwo Nkansah (Lil Win) |
| | TRENDING TWI MOVIES (https://www.youtube.com/@TRENDINGTWIMOVIES) | 433K | Aggregator; rights unclear |
| | Blackstar Channel (https://www.youtube.com/@blackstarchannel2445) | 21.8K, 219 | Classic Akan drama (*Osofo Dadzie*, 1991 [V title]); C1 listening |
| **Comedy and entertainment** | OFFICIAL DR. LIKEE TV (https://www.youtube.com/@officialdr.likeetv7053) | 312K | Akabenezer skits; fast Kumasi Twi; B2–C1; strong for `social-viral` |
| | NYANSA COMEDY (https://www.youtube.com/@nyansacomedy) | 62.8K, 264 | Skits |
| | KWAKU MANU TV (https://www.youtube.com/@KWAKUMANU) | 552K, 2.8K | Actor-comedian; talk and gossip; B2–C1 |
| | Okukuseku THE TALK SHOW (https://www.youtube.com/@EmeliaBrobbeyfilms) | 135K, 484 | Emelia Brobbey's Twi talk show; B1–B2 interviews |
| | Onua Showtime with McBrown (https://www.youtube.com/@OnuaShowtimeTV) | 22.2K, 395 | Celebrity talk show in Twi |
| **News and current affairs** | Adom TV (https://www.youtube.com/@AdomTVGH) | 714K, 79K | Twi evening news (*Evening News on Adom TV* [V titles]); B2 |
| | UTV Ghana Online (https://www.youtube.com/@utvghanaonline) | 875K, 39K | Twi entertainment and *The Real News with Akrobeto* (comic news [V title]) |
| | Kessben TV (https://www.youtube.com/@kessbentv427) | 112K, 23K | Kumasi; *Kaseɛ* news live [V title] |
| | ABN Ghana / Angel (https://www.youtube.com/@angelfmtv) | 157K | Kumasi; political talk; partisan content, label it |
| | Onua TV (https://www.youtube.com/@OnuaTV) | 267K | Media General Twi station |
| | GhanaWeb TV (https://www.youtube.com/@GhanaWebTV) | 468K | Has Twi headline videos (*Asemsebe* [V title]) |
| | Despite Media (https://www.youtube.com/@despitemedia) | 325K | Peace FM's *Kokrokoo* morning show live [V title] |
| | Oyerepa FM (https://www.youtube.com/@oyerepafm100.70) | 255K | Kumasi; *Oyerepa Afutuo* advice show [V title] |
| **Cooking and life** | OBAAPA'S RECIPES (https://www.youtube.com/@Obaapasrecipes) | 179K, 718 | Recipes in Twi [V title]; clear visuals; A2–B1 |
| | Tatiana Haina (https://www.youtube.com/@TatianaHaina) | 286K | Rural Ghana life and cooking; language mix to check |
| **Music** (see §3.4) | Black Sherif Music (https://www.youtube.com/@BlackSherifMusic) | 1.54M, 122 | Twi rap and Afrobeats; *So It Goes* 19.5M views [V] |
| | Sarkodie (https://www.youtube.com/@OfficialSarkodie) | 1.37M | Twi rap (hiplife) |
| | Gyakie Music (https://www.youtube.com/@GyakieMusic) | 942K | Afro-R&B; *Forever (Remix)* 119M views [V] |
| | Stonebwoy (https://www.youtube.com/@Stonebwoy) | 879K, 727 | Afro-dancehall; mostly English, Patois and Ewe [I] |
| | Kofi Kinaata (https://www.youtube.com/@KofiKinaata) | 486K | **Fante** lyrics: recognition-level content |
| | King Promise (https://www.youtube.com/@kingpromiseofficial) | 417K | Afrobeats |
| | Kuami Eugene (https://www.youtube.com/@KuamiEugeneOfficial) | 269K, 76 | Highlife-pop |
| | Official Daddy Lumba (https://www.youtube.com/@OfficialDaddyLumba) | 220K | Asante highlife legend (died 26 July 2025 [V]) |
| | Piesie Esther (https://www.youtube.com/@PiesieEsther) | 210K | Twi gospel; slow, clear lyrics; A2–B1 |
| | KiDi (https://www.youtube.com/@kidimusic) | 189K | Afropop |
| | Nacee Music (https://www.youtube.com/@naceemusic) | 186K | Twi gospel (*Aseda* 18M views [V]) |
| | Lasmid (https://www.youtube.com/@lasmidofficial1) | 96.6K, 27 | Afropop |
| | DJ Sedan (https://www.youtube.com/@djsedanmixtapes) | 228K, 1.5K | Highlife mixes; discovery only, not clips |
| **Kids** | Akan Tree TV (https://www.youtube.com/@AkanTreeTV) | 11.6K | Twi nursery rhymes (*Me Ti M'Abati* 649K views [V]); A1 |
| | Kasa Kasa TV (https://www.youtube.com/@KasaKasaTV) | 7.18K, 30 | Twi songs for children (days of the week [V title]); A1 |
| | Uncle Dan Kids (https://www.youtube.com/@UncleDanKids) | 5.77K | Greetings and songs in Twi |
| **Learning** | LEARNAKAN (https://www.youtube.com/@learnakan) | 46K, 190 | Learner-directed; also learnakan.com; possible partner |
| | A Little Twi With Adwoa Lee (https://www.youtube.com/@alittletwiwithadwoalee) | 27.7K, 145 | Learner-directed; short stories in Twi; possible partner |
| | Kwabena Antwi-Boasiako (https://www.youtube.com/@Scriptlessness) | 24.6K, 154 | Anansesɛm told in Twi [V title]; B1–B2 |
| **Religion** (label it) | The Church of Pentecost (https://www.youtube.com/@TheChurchofPentecost) | 56K, 3K | Twi sermons [V title]; formal register, C1 recognition |

**Thin categories.** Twi-language vlogging and podcasting barely exist on YouTube: searches for
"twi vlog" and "twi podcast" returned English vlogs and learner channels [V, today's
searches]. Talk shows and radio fill the podcast slot (§3.5).

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **Adom FM / Adom TV** (Multimedia Group) | YouTube @AdomTVGH; adomonline.com (English text) | National Twi network; news and talk |
| **Peace FM / UTV** (Despite Media) | YouTube @despitemedia, @utvghanaonline; peacefmonline.com (English text) | Highest-profile Twi talk radio; *Kokrokoo* |
| **Kessben FM / TV** (Kumasi) | YouTube @kessbentv427 | Kumasi Twi; *Maakye* morning show [V title] |
| **Angel FM / TV** (ABN, Kumasi) | YouTube @angelfmtv | Political talk; partisan |
| **Oyerepa FM / TV** (Kumasi) | YouTube @oyerepafm100.70 | Talk and advice |
| **Onua FM / TV** (Media General) | YouTube @OnuaTV | Entertainment and talk |
| **Others to check** | Luv FM, Nhyira FM, Hello FM, Okay FM, Akoma FM, GBC's Garden City Radio [I] | Kumasi and Accra stations |

Radio is the main genre of Twi media and the main written outlets publish in English
[V: adomonline.com and peacefmonline.com home pages have no ɛ or ɔ]. The speech worker should
transcribe live-show archives from the YouTube channels above.

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today | Notes |
|---|---|---|---|
| **Akan Kaseɛbɔ** | https://akannews.com/ | **Asante Twi and Fante text** [V] | The only Twi-language news site found; small; normalise its look-alike characters |
| **Adom TV evening news** | https://www.youtube.com/@AdomTVGH | Twi video [V titles] | Real broadcast Twi; B2 |
| **GhanaWeb TV, *Asemsebe*** | https://www.youtube.com/@GhanaWebTV | Twi headline videos [V title] | Short; good for `social-news` |
| **The Real News with Akrobeto** (UTV) | https://www.youtube.com/@utvghanaonline | Twi, comic [V title] | Famous for its comedy; marketing, not news |
| **English-language outlets** for `social-news` with `source_language: en` | myjoyonline.com, citinewsroom.com, ghanaweb.com, graphic.com.gh, gbcghanaonline.com | English [V home pages read] | Stories Ghanaians know, retold in Twi |

### 3.4 Music scene and artists

**Scene** [I unless a §3.1 count is given]:
- **Highlife**, the Akan root genre: Daddy Lumba (died 26 July 2025, aged 60, widely mourned
  [V]), Amakye Dede, Kojo Antwi, Kwabena Kwabena, Ofori Amponsah.
- **Hiplife and Twi rap:** Reggie Rockstone, Obrafour, Okyeame Kwame; today Sarkodie, Amerado,
  Kweku Smoke.
- **Afrobeats and Afropop in Twi and English:** Black Sherif, King Promise, Gyakie, KiDi,
  Kuami Eugene, Lasmid.
- **Kumasi drill (asakaa, "Kumerica"):** Yaw Tog, O'Kenneth, Jay Bahd, Kawabanga. Violent
  lyrics are common: content filter.
- **Gospel**, a huge audience: Piesie Esther, Nacee, Joe Mettle, Diana Hamilton, Ohemaa Mercy.
- **Fante highlife:** Kofi Kinaata (recognition content).

**For the feed:**
- **Best sources:** official videos and lyric videos; gospel and highlife for A2–B1 (slower,
  clearer), Afrobeats and rap for B2–C1.
- **Lyrics rights:** quote at most the two lines `social-song` allows.
- **Music beds for Okiri's own videos:** use royalty-free tracks, never these artists'
  recordings, unless licensed.

### 3.5 Podcasts and talk

Twi-language audio podcasts are rare [V: today's searches found none of size]. The podcast
slot is filled by:
- **talk shows:** Okukuseku (Emelia Brobbey), Onua Showtime (McBrown);
- **radio shows on YouTube:** *Kokrokoo* (Peace FM), *Maakye* (Kessben), *Oyerepa Afutuo*;
- **storytelling:** anansesɛm channels (§3.1).

### 3.6 Marketing fit

- **`social-viral`:** Akabenezer and Kumawood moments; Akrobeto's *Real News* clips.
- **`social-song`:** Black Sherif, Sarkodie, Piesie Esther, Daddy Lumba classics.
- **`social-story`:** Ghanaian football (Asamoah Gyan, the Black Stars), Kwame Nkrumah,
  Yaa Asantewaa, kente and adinkra, the Ashanti kingdom.
- **`social-news`:** Adom TV and GhanaWeb TV clips; English stories retold in Twi.
- **`social-phrase`:** *maakye*/*yaa ɛna*, day names, *chale*, *agoo*, *ayekoo*, *ɛte sɛn*.
- **`social-understand`:** Kumawood one-liners and proverbs.
- **Pitch** [I]: "Understand Kumawood, Black Sherif and your grandma, and answer back in Twi."

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | **No vendor in the usual chain:** YouTube makes no automatic Twi captions; Scribe, Google Cloud Speech and Azure do not list Twi or Akan. **Own model in the speech worker:** Omnilingual ASR with `aka_Latn` (Apache-2.0) as the base, fine-tuned on WAXAL `aka_asr` (Fante filtered) plus UGSpeechData; then the normaliser, English-span tagging and an LLM correction pass with confidence flags (as Lingala). **Checks:** MMS-1b-all `aka` adapter (CC BY-NC, pre-commercial only), Deepgram Nova-3 `ak` batch, Khaya ASR | YouTube list [V S1]. ElevenLabs STT list [V S2]. Google [V S4]. Azure [V S5]. Omnilingual: `aka_Latn` 45.1 h, CER 2.5; `twi_Latn` 8.1 h, CER 11.9; `fat_Latn` 7.0 h, CER 22.4; `aka_Latn` and `fat_Latn` in the language-id list, `twi_Latn` not [V S6]. MMS adapter `aka`, none for `twi` [V S7]. Deepgram [V S3]. Khaya [V S12, existence only] |
| **Live / learner ASR** | **Not in `config.ts` `speak.routing.recognisers`** (no `tw` entry) [V S8]. Candidates, measured on 50 learner attempts and 40 real clips: (a) **Deepgram Nova-3 `ak`** (monolingual list) → `liveTarget` if it passes; (b) **own model in chunks** (`chunked`, as `ln`, `ht`, `ig`) as the launch default if (a) fails; (c) Khaya ASR as a check. Plus LLM span detection after the session, as every tier. Deepgram's Akan is not in its multilingual code-switching set, so English spans need the two-recogniser route of `launch-languages.md` §2.5 | Deepgram Nova-3: "Akan: `ak`" in the monolingual list, absent from the multilingual list [V S3]. Quality on Twi untested [I] |
| **ElevenLabs Agents** (calls and scenarios) | **Not available.** Kiri's calls and scenarios run on Okiri's own loop: recogniser above → LLM → TTS below, turn-based with chunked audio. Expect higher latency than Agents languages | `agentLanguages` has no `tw`/`ak` [V S8]; ElevenLabs models list no Akan or Twi [V S2]; rejection by Agents assumed, not tested [I] |
| **TTS** | 1. **Gemini 3.8 Flash TTS** (`gemini-3.8-flash-tts`) and **Flash-Lite TTS**, which list **Akan**: test first; check the terms allow app use. 2. **Own voice** trained on **WAXAL `twi_tts`** (CC-BY-4.0; 1,093 utterances; 4 speaker ids in the test split, 2 female and 2 male by the labels) [V], fine-tuned from an open multilingual TTS; optionally plus **BibleTTS Asante Twi** (CC BY-SA 4.0, studio quality, up to 80 h) after a share-alike review (`african-languages.md` owner decision). 3. **Khaya TTS** (GhanaNLP/Algorine) as a commercial option to price. 4. **MMS-TTS `aka`** (CC BY-NC) for pre-commercial reference audio only. **ElevenLabs: not listed** in any model | Gemini list [V S9]. WAXAL card and split sizes [V S10]. BibleTTS [V S11]. Khaya [V S12]. MMS-TTS `aka` [V S13]; `mms-tts-twi` does not exist [V]. ElevenLabs models [V S2] |
| **Omnilingual / MMS ids** | Omnilingual: **`aka_Latn`** for conditioning (in the id list); `twi_Latn` appears only in the results table; `fat_Latn` for Fante. MMS ASR adapter and MMS-TTS: **`aka`** | [V S6, S7, S13] |
| **Pronunciation feedback** | **No vendor scorer** (Azure pronunciation assessment has no Twi; nobody else lists it). Okiri's approach: (1) transcript-level checks as for other languages (wrong word, wrong prefix, missing negation); (2) **forced-alignment goodness-of-pronunciation** from the fine-tuned Omnilingual CTC model, against a lexicon with ɛ/e and ɔ/o and nasal vowels marked; (3) **tone:** F0 contour compared with the reference voice for the same word, shown as advisory feedback (a pitch line), not scored until a native-rated test set exists. The owner has accepted less exact feedback | Azure [V S5]. Approach [I] |
| **Translation** | LLM first, cross-checked with **Google Translate `ak`** (NMT; Twi is not in the Translation LLM list) and Khaya | Google [V S14]; Khaya [V S12] |

**Bake-off (LX-2), to add before launch.**
- **Test material:** the WAXAL `aka_asr` test split (Twi speakers only; it is speaker-disjoint
  [V]), 40 real clips from §3 (Kumawood, radio, comedy, gospel), and 50 learner attempts.
- **Systems:** Deepgram Nova-3 `ak`, Omnilingual `aka_Latn` (zero-shot and fine-tuned), MMS
  `aka`, Khaya ASR, and Gemini as an audio-understanding transcriber [I that Gemini handles
  Twi].
- **Scoring:** CER and WER after normalisation (look-alikes, chat stand-ins, Asante/Akuapem
  variants), raw scores alongside, and span accuracy on English. Read speech flatters every
  system [V-doc: `launch-languages.md` §2.3].
- **TTS:** 3 native raters score 30 sentences from Gemini Akan, the own WAXAL voice and Khaya
  for naturalness, tone and Asante pronunciation (1–5); target ≥ 4.

---

## 5. LLM quality tier and translation

**Recommendation: tier 3 quality process (frontier writer plus review queue) but with no beta
label, per the owner decision.** `launch-languages.md` §2.4 ties tier 3 to a "beta language"
label; for Twi the review queue stays and the label goes.

**Quick assessment, reasoning only, not measured** [I]:
- Twi is low-resource in text: about 5.4M words of web text, 82% of it Bible [V], against
  1.64B for Filipino and 569.5M for Swahili [V-doc].
- NLLB-200 scored chrF++ 37.9 English→Twi and 47.6 Twi→English on FLORES-200
  [V-doc: `african-languages.md`], the weakest of the launch set after Lingala.
- An earlier rubric gave Twi an LLM score of 3 [V-doc: `african-languages.md`], but that came
  from language lists, not measured quality.
- **Expected failures:**
  - Bible and Akuapem register drift (the training text is mostly Bible);
  - ɛ/ɔ spelled e/o, or wrong in the middle of words;
  - wrong negation and past forms, and aspect confusion;
  - calques from English word order instead of serial verbs;
  - invented proverbs (never allow generated proverbs: `curriculum/tw.md` grading note 6);
  - unnatural or absent English mixing.
- Glossing Twi into English (understanding direction) should be much better than writing
  Twi [I], so tap-to-learn glosses are lower risk than generated text.

**What this means:**
- **Native-written seed content:** few-shot sets per content type (dialogue, news rewrite,
  Kiri chat, scenarios) written by native reviewers, and a native-written core A1–A2 content
  set rather than generated.
- **A second-model cross-check** on every shared item.
- **A review queue** for shared items (news rewrites, packs, scenes) before they are cached,
  with native reviewers on rota during the launch window.
- **Per-learner rewrites** constrained to recombining reviewed sentences
  (`launch-languages.md` §2.4).

**To measure in LX-2:** FLORES-200 `twi_Latn` and `aka_Latn` checks both ways for the
frontier models; a 50-item native rating of generated dialogue (naturalness 1–5, target ≥ 4
before content generation is trusted).

**Translation:** Google Translate lists "Twi (Akan)" as `ak` (NMT only, not the Translation
LLM) [V S14]. Khaya offers English↔Twi translation [V S12]; a Python client exists (MIT,
third-party) [V]. Use both as cross-checks, not as writers.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Language names and Akan-centrism.** Twi is one variety of Akan; Fante speakers do not call
  their speech Twi. Ghana has many languages (Ewe, Ga, Dagbani, Dagaare and others), which
  are languages, never "dialects". Twi is a lingua franca in much of southern Ghana, and its
  spread can be sensitive for speakers of other Ghanaian languages.
- **Heritage shame.** Many diaspora Ghanaians were raised without Twi, and relatives may tease
  them for it. Kiri must never mock, correct harshly or compare; celebrate receptive
  knowledge.
- **Respect system.** Age and title matter (`respect-titles-and-elders`,
  `left-hand-etiquette`). Kiri addresses the learner politely by default and never by a bare
  name if the learner sets themselves as younger.
- **Chieftaincy and the Asantehene.** Treat with respect; avoid stool and succession disputes
  in marketing.
- **Politics.** National politics is polarised (NPP and NDC; the 2026 NPP presidential
  primaries headline Peace FM's site today [V]). Several Twi radio stations have partisan
  reputations; label them, balance sources, never auto-publish politics. Galamsey (illegal
  mining) is a major, emotive story.
- **Religion.** Christianity dominates public life and speech; there are Muslim communities
  (including Twi-speaking zongo communities) and traditional religion. Do not exoticise
  traditional religion or "juju"; Kumawood often uses witchcraft plots, so pick clips with
  care. Religious formulas are culture, not devotion (`religious-expressions-in-speech`).
- **Funerals and deaths.** Funerals are major social events. Never use a death for
  engagement; tributes to an artist who has died (Daddy Lumba, 2025 [V]) need a native
  reviewer's sign-off on tone.
- **LGBTQ+ topics.** A highly sensitive public debate in Ghana [I]; put it on the
  `social-checks` never-auto list for this language.
- **Comedy content.** Skits often tease weight, skin colour and disability; do not choose
  such clips for marketing. Skin bleaching is a sensitive topic.
- **Music.** Drill lyrics need content filtering; gospel needs respectful handling (no
  comedic edits).
- **Symbols.** Kente and adinkra carry meaning; use them with explanation, not as decoration.
- **Day names.** Get them right; a learner's day name is personal.

**Community partners worth approaching** [I unless stated]:
- **Ghanaian institutions:**
  - **University of Ghana** (Department of Linguistics; the team behind UGSpeechData and
    WAXAL's Akan data [V that UG provided the data]): data, reviewers, ASR collaboration;
  - **Bureau of Ghana Languages** (orthography questions);
  - **University of Education, Winneba** (Akan teacher training) and **KNUST** (Kumasi);
  - **GhanaNLP / Khaya (Algorine Research)**: ASR, TTS and translation partner [V that they
    exist].
- **Diaspora and teaching:**
  - US university Twi programs: Harvard's African Language Program [V, search result], Ohio
    University (Asante Twi from 2025 [V, search result]), plus Wisconsin, Indiana, Michigan
    State and Florida [I]: reviewers and placement design;
  - Ghanaian community associations in the US and UK (Asanteman associations, Ghana Union
    groups) for heritage testers.
- **Creators:** LEARNAKAN, A Little Twi With Adwoa Lee, Akan Tree TV and Kasa Kasa TV (§3.1)
  as launch partners; one Kumasi comedian for marketing.
- **Open data:** Mozilla Common Voice `tw` is open for contribution with only 0.3 validated
  hours [V]; sponsor a recording drive and give back CC0 data. Contribute to Twi Wikipedia
  through the Akan Wikimedia community.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **No caption vendor** [V] | No feed captions without own ASR; the feed is the product | Own Omnilingual `aka` model first in the build order; native-corrected samples; captions marked "auto" with confidence |
| **No commercial voice** [V] | Lessons, Kiri and scenarios have no voice | Gemini Akan test; own voice on WAXAL `twi_tts` as fallback; budget both |
| **No ElevenLabs Agents** | Kiri calls and scenarios must be built on Okiri's own loop | Turn-based chunked loop (as `ln`/`ht`); accept higher latency at launch |
| **Weak LLM Twi** [I; FLORES V-doc] | Bible-register, misspelled or ungrammatical content that heritage learners notice at once | Tier 3 process without label; native-written seed content; review queue; no generated proverbs |
| **Fante mixed into Akan data** [V, sampled] | ASR and frequency list learn Fante forms | Fante filter before training and ranking |
| **Unicode look-alikes and chat spelling** [V] | Broken matching, glosses, counts and grading | Normaliser before every text step |
| **Tone** | Pronunciation feedback incomplete | Advisory pitch-line feedback; listening-only tone items; owner accepted |
| **Deepgram `ak` untested** | Live mode may not be possible | `chunked` default; promote to `liveTarget` only on bake-off numbers |
| **Content rights** (Kumawood aggregators, music) | Takedowns | Official channels only; embed, never re-upload; two-line lyric limit |
| **Political, religious and LGBTQ+ sensitivity** | Trust and brand risk | Balanced allowlist; never-auto topics in `social-checks` |
| **Example forms unverified** (all [I] in the map unless attested) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, and none of these exist yet:**
1. Native reviewers: two or more Asante Twi speakers, one experienced with heritage learners.
2. The normaliser, prefix analyser, Fante filter and English-span tagger.
3. An own caption ASR model in the speech worker, and bake-off numbers.
4. A voice: Gemini Akan approved by raters, or an own trained voice.
5. A `tw` entry in `speak.routing.recognisers` (`config.ts` has none today [V]) and the vendor
   code map (`ak`, `aka`, `aka_Latn`).
6. Kiri's own conversation loop for a non-Agents language with chunked ASR.
7. The spoken frequency list.
8. A reviewed channel and news allowlist (§3).
9. Native-written seed content and few-shots; Kiri's Twi persona prompt with the respect
   rules.
10. The pronunciation scorer, the tone pitch-line feedback and a lexicon with vowel quality and
    nasality.
11. The heritage placement check.
12. Content authoring for 195 concepts with verified forms.
13. Store listing, marketing copy and per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (two or more Asante Twi; one heritage-experienced). Verify the map's forms and judgement calls 1–4 | 4–6 days of reviewer time, plus recruiting | — |
| 2 | **Add `tw` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script with ɛ/ɔ, keyboard help, no tone marks, English-span handling on, vendor code map | 1–2 days | — |
| 3 | **Normaliser, prefix analyser, Fante filter, English-span tagger** (§2.2) | 8–11 days | 1 (checks) |
| 4 | **Speech bake-off (LX-2)**: Deepgram `ak`, Omnilingual, MMS, Khaya, Gemini on WAXAL test, real clips and learner lines; TTS ratings for Gemini, Khaya and an own-voice prototype | 5–7 days | 3 |
| 5 | **Own caption ASR:** fine-tune Omnilingual `aka_Latn` on WAXAL plus UGSpeechData (Fante removed); deploy in the speech worker; LLM correction pass | 10–15 days plus GPU | 3, 4 |
| 6 | **Voice:** adopt Gemini Akan if raters pass it and the terms allow; otherwise train the own voice on WAXAL `twi_tts` | 2 days (Gemini) or 8–12 days (own) | 4 |
| 7 | **Set `speak.routing.recognisers.tw`** (`liveTarget` on Deepgram `ak` if it passes, else `chunked`); build Kiri's own conversation loop for non-Agents languages (shared with `ln`/`ht`) | 4–6 days (less if the `ln` loop exists) | 4, 5, 6 |
| 8 | **Channel and news allowlist** from §3, reviewed natively, tagged by level band, register and rights | 2–3 days | 1 |
| 9 | **Frequency list:** WAXAL plus Common Voice first, then pool and radio transcripts | 4–6 days | 3, 5, 8 |
| 10 | **LLM tier-3 setup without label:** native few-shots, cross-check prompts, review queue rota, FLORES and naturalness ratings | 4–6 days | 1 |
| 11 | **Grader:** prefix-level matchers for aspect and negation; spelling tolerance; Twi-English acceptance list | 5–7 days | 3, 9 |
| 12 | **Concept bundle and content:** load the 195-row bundle; native-written A1–A2 core (91 concepts), then B1–C2 with review | 20–30 days of authoring plus review | 1, 10, 11 |
| 13 | **Pronunciation card:** lexicon, forced-alignment scorer on the fine-tuned model, tone pitch line from the reference voice | 8–12 days | 5, 6 |
| 14 | **Heritage placement check** (productive and receptive bands) | 3–4 days | 11, 12 |
| 15 | **Marketing:** per-language accounts; first `social-viral`, `social-song` and `social-story` items through `social-checks`; store listing | 3–5 days | 6, 8 |
| 16 | **Launch audit:** native review of a sample from every content type; sensitivity checks | 2–3 days | all |

**Rough total:** about 90–135 working days of engineering, authoring and review in parallel
tracks [I], roughly 1.5 times Tagalog's estimate because captions, voice and the conversation
loop are all own-built.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | YouTube automatic captions language list (no Akan or Twi): https://support.google.com/youtube/answer/6373554 |
| S2 | ElevenLabs models and speech-to-text language lists (no Akan or Twi in any model; Scribe lists no Akan): https://elevenlabs.io/docs/overview/models.md, https://elevenlabs.io/docs/overview/capabilities/speech-to-text.md |
| S3 | Deepgram models and languages (Nova-3 monolingual list "Akan: `ak`"; not in the multilingual list): https://developers.deepgram.com/docs/models-languages-overview.md |
| S4 | Google Cloud Speech-to-Text supported languages (no Akan or Twi): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S5 | Azure Speech language support (no Akan or Twi, including pronunciation assessment): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR: per-language CER (`aka_Latn` 45.1 h CER 2.5; `twi_Latn` 8.1 h CER 11.9; `fat_Latn` 7.0 h CER 22.4) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids (`aka_Latn`, `fat_Latn`; no `twi_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `aka`; none for `twi`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): no `tw` in `agentLanguages` or `recognisers` |
| S9 | Gemini API speech generation, supported languages (Akan ✔ for `gemini-3.8-flash-tts` and `gemini-3.8-flash-lite-tts`): https://ai.google.dev/gemini-api/docs/speech-generation |
| S10 | WAXAL dataset card and splits (University of Ghana Akan ASR and Akan (Fante, Twi) TTS, CC-BY-4.0; `aka_asr` 10,107/1,123/1,522 labelled rows, 187,725 rows in all; `twi_tts` 1,093 rows): https://huggingface.co/datasets/google/WaxalNLP; sizes from https://datasets-server.huggingface.co/size?dataset=google/WaxalNLP&config=aka_asr |
| S11 | BibleTTS on OpenSLR (Asante Twi 15G, Akuapem Twi 16G; CC BY-SA 4.0): https://www.openslr.org/129/ |
| S12 | GhanaNLP (https://ghananlp.org/), Khaya web app (https://app.khaya.ai/, redirected from translation.ghananlp.org), `ghana-nlp` Python client (MIT; third-party): https://pypi.org/project/ghana-nlp/; Khaya App Store listing (ASR and TTS claims, seen in search results) |
| S13 | MMS-TTS Akan (`facebook/mms-tts-aka`, CC BY-NC 4.0): https://huggingface.co/facebook/mms-tts-aka; `facebook/mms-tts-twi` returns not found |
| S14 | Google Cloud Translation languages ("Twi (Akan)" `ak` in the NMT list; not in the Translation LLM list): https://docs.cloud.google.com/translate/docs/languages |
| S15 | Common Voice language stats (`tw`: 1.4 h recorded, 0.3 h validated, 22 speakers, 49,180 sentences, contributable): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S16 | FineWeb-2 `twi_Latn` (6,023 documents; domains and characters measured): https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 |
| S17 | UGSpeechData (5 languages, about 1,000 h each, about 100 h transcribed; search summary of the Data in Brief article and arXiv 2602.05406); DOI https://doi.org/10.57760/sciencedb.22298 (from the WAXAL card) |
| S18 | Akan Wikipedia closure (April 2023), Citi Newsroom: https://www.citinewsroom.com/2023/04/closing-akan-wikipedia-not-a-goodbye-but-a-hello/ |
| S19 | Pimsleur Twi course page: https://www.pimsleur.com/learn-twi |
| S20 | YouTube channel pages for every channel in §3.1 (subscriber and video counts read by script) and YouTube search result pages used to find them |
| S21 | News and radio sites read by script: akannews.com (Twi and Fante text), adomonline.com, peacefmonline.com, myjoyonline.com, ghanaweb.com, citinewsroom.com, gbcghanaonline.com (English) |
| S22 | Daddy Lumba's death on 26 July 2025: GhanaWeb, MyJoyOnline, Graphic and Africanews reports (seen in search results), e.g. https://www.africanews.com/2025/07/28/ghanaian-music-icon-daddy-lumba-passes-on-at-age-60/ |
| — | Repository: `docs/language-opportunity-research.md` (Twi row; §4.4; S6–S8, S16, S21, S26, S28), `docs/african-languages.md` (Twi/Akan rows), `docs/launch-languages.md` (§2.3–2.5), `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/curriculum/tw.md` |

**Method.** Downloads (the FineWeb-2 parquet, the WAXAL `twi_tts` test parquet, the first rows
of WAXAL `aka_asr`, the Omnilingual CSV and id list, vendor pages, YouTube and news pages) went
into a session scratch folder. They were treated as untrusted data and parsed only, with
`python3 -I`. Nothing in the repository changed except this file and
`docs/curriculum/tw.md`. No ASR or TTS was run, no agents were created and no credits were
spent.
