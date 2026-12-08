# Tagalog / Filipino (`tl`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/tl.md` (202 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Tagalog launches at **full launch level**:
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

**Tagalog is the easiest new launch language on speech and the hardest on register.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube auto-captions [V-doc] and ElevenLabs Scribe "High" (5–10% WER) [V].
  Google Chirp 2/3 and Azure are the fallbacks [V].
- **Live ASR:** Azure real-time fil-PH [V]. Deepgram Nova-3 lists Tagalog in its multilingual
  set [V]; whether that set code-switches per word is untested.
- **TTS:** ElevenLabs v4 and v3 [V], over 30 native Filipino library voices, several built
  for Taglish [V], and Azure's two voices [V].
- **Agents:** ElevenLabs Agents accept `tl` [V-doc: `config.ts`].
- **Translation:** Google Translate and Google's Translation LLM [V].

**What has no vendor:**
- pronunciation assessment (Azure does not list fil-PH [V]);
- Common Voice data (0 hours [V]).

**Open ASR is strong:**
- Omnilingual reports CER 1.6 on 72.1 training hours for `fil_Latn` [V];
- MMS has a `tgl` adapter [V].

**The real work is Taglish.** Real Manila video mixes English constantly. The map teaches it
as a register: Tagalog frame, natives' English words accepted, pure Tagalog never wrong
(`curriculum/tl.md` "Dialect, orthography and the Taglish decision"). The pipeline has to
caption, tap, grade and count vocabulary with English spans handled on purpose.

**What full launch still needs, in order** (§8):
1. Native reviewers.
2. A spoken frequency list with a Tagalog affix analyser.
3. A Taglish bake-off on real clips for captions and live ASR.
4. The routing entry in `config.ts`.
5. Channel and news allowlists.
6. An own pronunciation scorer.
7. Native-written few-shots for the frontier writer.
8. A heritage placement check.

---

## 1. Dialect and orthography

- **Variety taught:** Manila Tagalog-based Filipino as spoken in Metro Manila media and by
  most creators [I].
  - **Accepted for recognition:** Southern Tagalog (Batangas, Quezon) and Bulacan features
    (C2), and Tagalog spoken by first-language speakers of other Philippine languages (B1 in
    listening, named at C2).
  - **Recognition only (C1):** deep or purist Tagalog.
- **Orthography:** the KWF *Ortograpiyang Pambansa* (2013, in effect 2014; sources differ on
  the year) and the *Manwal sa Masinop na Pagsulat* (2014) [V, secondary: Wikipedia and the
  KWF library catalogue; kwf.gov.ph returned 403 to the script].
  - **Alphabet:** 28 letters with ñ and ng [V, secondary].
  - **Accent marks:** optional; Okiri writes without them [V, secondary].
  - **ng and nang:** distinguished [V, secondary].
  - **Loans:** new loans may keep their original spelling [V, secondary]. English stays in
    English spelling inside Taglish.
- **Naming.** Use "Tagalog" in marketing (the searched term) and "Tagalog (Filipino)" in the
  app. Ask community partners (§6).
- **Taglish.** It is taught as a register across five concepts, A1 to C2. The policy:
  - English spans are kept in captions and tagged;
  - English spans are not counted as Tagalog vocabulary;
  - the grader accepts the English words natives use, and never requires them.

  Details are in the map.

---

## 2. Frequency list plan

**Principle: real speech first, as `lingala-frequency.md` did for Lingala.** The list is
server-side, never shown to learners, and ranks Tagalog roots. English spans are counted
separately: they feed the grader's Taglish acceptance list, not the Tagalog ranks.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Filipino captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real spontaneous Taglish: vlogs, talk shows, news, kids' content | Grows with the pool; target ≥ 2M running words before ranking [I] | Captions used for counting only, never redistributed [I] | **Primary ranking source.** Tag English spans first (script plus lexicon plus the LLM span detector, `launch-languages.md` §2.5) |
| 2 | **FLEURS `fil_ph`** (`google/fleurs`) | Read speech of translated Wikipedia-style sentences | 3,266 utterance rows; about 14.5 h; about 1,700 unique sentence ids [V, measured today from the train, dev and test TSVs] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1 for FLEURS] | Comparison set and ASR test set; it under-represents conversation |
| 3 | **Radio and TV transcribed by the speech worker** (DZRH, Bombo Radyo, Radyo Pilipinas, TV5 and GMA news segments from their YouTube channels; §3) | Spoken news and talk radio | Target 20–50 h [I] | Transcripts for counting only; rights to the audio stay with the stations [I] | Second ranking source, balancing vlogs with news register |
| 4 | **OpenSubtitles en–tl** (OPUS) | Subtitle dialogue | 1.07M English–Tagalog pairs [V-doc: `launch-languages.md` §1.2] | OPUS terms; subtitle rights unclear [I] | Check only; much of it is translated, not native |
| 5 | **FineWeb-2 `fil_Latn`** (`HuggingFaceFW/fineweb-2`) | Web text | 1,636,238,017 words in 2,349,050 documents; one 3.59 GB parquet file for train [V] | ODC-By 1.0 plus Common Crawl terms [V] | Written comparison, spelling variants, and the morphological analyser's lexicon. Never the ranking source |
| 6 | **TLUnified** (Cruz & Cheng) and **TLUnified-NER** | Filipino news and web text; NER annotations | Not measured | TLUnified-NER is GPL-3.0 [V]; TLUnified's licence is unverified [I] | Optional check; GPL data stays out of anything shipped |
| 7 | **calamanCy** (`ljvmiranda921/tl_calamancy_md`) | spaCy pipelines for Tagalog (tokeniser, POS, NER) | — | MIT [V] | Tokenisation and POS to help the affix analyser |
| 8 | **Common Voice `tl`** | — | **0 validated hours; not contributable; 901 of 2,000 target sentences** [V] | CC0 | Nothing to use yet; Okiri could sponsor sentence collection (§6) |
| 9 | **Wikipedia `tl`** | Encyclopaedic text | 50,915 articles [V-doc: `launch-languages.md` §1.1] | CC BY-SA | Not for ranking (formal, often deep Tagalog) |

### 2.2 What to build first

1. **Tagalog affix analyser** (rule-based, like Lingala's stemmer). It strips:
   - prefixes: mag-, nag-, ma-, na-, maka-, naka-, makapag-, pag-, pang-/pam-/pan-, ipa-,
     ipag-, ika-;
   - infixes: -um-, -in-;
   - suffixes: -in, -an, -hin, -han;
   - CV reduplication.

   It undoes nasal assimilation and keeps a variant table: o/u, e/i, d/r, and *'yung*/*iyong*
   style chat spellings.
   - **Check it on:** calamanCy POS and 500 hand-checked forms from the native reviewer [I].
   - **Effort:** about 4–6 days [I].
2. **English-span tagger.** Script plus a dual lexicon (FineWeb-2 Tagalog against an English
   list), with the LLM span detector for ambiguous words: *pag* vs English, proper nouns,
   Spanish loans that look English.
   - Hybrid words (*nag-text*) are split into a Tagalog affix plus an English root. The root is
     counted under English spans, the affix pattern under grammar.
   - **Effort:** about 3 days [I].
3. **First list from FLEURS plus the first 300–500 pool videos.** Compare it with FineWeb-2,
   the same way `lingala-frequency.md` §5 does.
4. **Add radio** (step 3 above), then re-rank.
5. **Hand lists:**
   - kin and address terms;
   - particles;
   - the three number systems;
   - markers and pronouns, kept as function words.

   They are pinned so a noisy corpus cannot drop them.

---

## 3. Content sources for the feed and marketing

YouTube subscriber and video counts were read from each channel page today [V]; a few pages
did not expose the count to the script (marked "count not read"). The channel's language mix
is my judgement [I]. **Every channel needs a native reviewer's sign-off before it enters the
allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers, videos [V] | Notes [I] |
|---|---|---|---|
| **Vlogs** | Ivana Alawi (https://www.youtube.com/@IvanaAlawi) | 21.3M, 272 | Family and prank vlogs, heavy Taglish; A2–B2 |
| | Alex Gonzaga Official (https://www.youtube.com/@AlexGonzagaOfficial) | 15.5M, 580 | Comedy vlogs; fast; B1–C1 |
| | Cong TV (https://www.youtube.com/@CongTheVlogger) | 12.8M, 626 | Barkada (friend group) vlogs; fast slang; B2–C1 |
| | mimiyuuuh (https://www.youtube.com/@mimiyuuuh) | 4.48M, 264 | Comedy, gay lingo; C1 recognition |
| | Ninong Ry (https://www.youtube.com/@NinongRy) | 2.81M, 1.2K | Cooking with comedy; clear visuals; A2–B1 |
| **Comedy and entertainment** | Vice Ganda (https://www.youtube.com/@vicegandaofficial) | 8.65M, 569 | Comedy, wordplay; C1 |
| | ABS-CBN Entertainment (https://www.youtube.com/@abscbnentertainment) | 55.5M, 266K | Teleserye, *It's Showtime*; official uploads |
| | GMA Network (https://www.youtube.com/@gmanetwork) | 41.8M, 262K | Teleserye, variety shows |
| | ABS-CBN Star Cinema (https://www.youtube.com/@ABSstarcinema) | 12.6M, 24K | Film clips and trailers |
| | GMA Public Affairs (https://www.youtube.com/@gmapublicaffairs) | count not read | *Kapuso Mo, Jessica Soho* feature stories; B1–B2, good for `social-story` |
| **Interviews and talk** | Toni Gonzaga Studio (https://www.youtube.com/@ToniGonzagaStudio) | 8.59M, 578 | Long celebrity interviews; B1–B2 |
| **News** | ABS-CBN News (https://www.youtube.com/@abscbnnews) | 19.3M, 307K | *TV Patrol*; Filipino broadcast register |
| | GMA News (https://www.youtube.com/@gmanews) | 18.3M, 492K | *24 Oras*, *Balitanghali* |
| | UNTV News and Rescue (https://www.youtube.com/@UNTVNewsandRescue) | 5.53M, 148K | Measured as a strong daily-show source in `language-opportunity-research.md` |
| | TV5 News Philippines (https://www.youtube.com/@TV5NewsPH) | 5.13M, 160K | News5 programmes |
| | Rappler (https://www.youtube.com/@Rappler) | 2.82M, 68K | Mostly English, some Filipino |
| | PTV Philippines (https://www.youtube.com/@ptvph) | 2.43M, 389K | State broadcaster |
| | INQUIRER.net (https://www.youtube.com/@inquirerdotnet) | 2.32M, 51K | Mostly English |
| **Music** | Wish 107.5 (https://www.youtube.com/@WishFM1075official) | 16.1M, 3.2K | Live OPM performances in the Wish Bus; ideal for `social-song` |
| | ABS-CBN Star Music (https://www.youtube.com/@starmusicph) | 10.4M, 15K | Label channel |
| | SB19 Official (https://www.youtube.com/@officialSB19) | 4.28M, 1.6K | P-pop |
| | Moira Dela Torre (https://www.youtube.com/@moirarachelle) | 3.4M, 140 | Ballads; slow, clear lyrics; A2–B1 |
| | BINI Official (https://www.youtube.com/@biniph) | 3.39M, 1.2K | P-pop |
| | Ben&Ben (https://www.youtube.com/@benandbenmusic) | 3.32M, 307 | Folk-pop, Tagalog lyrics |
| | FLOW G (https://www.youtube.com/@FLOWG) | 2.79M, 93 | Hip-hop; lyrics need content filtering |
| | Zack Tabudlo (https://www.youtube.com/@ZackTabudloOfficial) | 2.34M, 343 | Pop, Taglish lyrics |
| | HEVABIDOWNTOWN (Hev Abi) (https://www.youtube.com/@110treyhevabi) | 607K, 128 | Rap; filter lyrics |
| | Dionela (https://www.youtube.com/@dionelaofficial) | 507K, 36 | R&B, Taglish |
| **Kids** | Hiraya TV (https://www.youtube.com/@HirayaTVPH) | 950K, 103 | Tagalog children's songs and stories [I]; A1 |
| | MUNI MUNI TV PH (https://www.youtube.com/@MuniMuniTVPH) | 214K, 1.1K | Children's content [I]; A1 |
| **Learning** | Talk to Me in Tagalog (https://www.youtube.com/@TalkToMeInTagalog) | 166K, 852 | Learner-directed; possible creator partner |
| | Learn Filipino with FilipinoPod101.com (https://www.youtube.com/@FilipinoPod101) | 156K, 989 | Competitor; learner-directed A1 |
| | Tagalog Time with Pat (https://www.youtube.com/@tagalogtimepat) | 100K, 1.1K | Learner-directed; possible creator partner |
| | Speak Filipino, Learn Tagalog (https://www.youtube.com/@SpeakFilipino) | 98.1K, 203 | Learner-directed |

**Not checked:**
- **Further handles** (DZBB Super Radyo, Kapamilya Online Live): the script found no channel
  page. Look them up by hand.
- **Teleserye and film clips:** use official uploads only (embed, never re-upload), because the
  networks are strict about re-uploads [I].

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **DZRH** (Manila Broadcasting Company) | https://www.dzrh.com.ph/; YouTube https://www.youtube.com/@DZRHTV (678K subscribers, 47K videos) | AM news and talk; *DZRH Classic Radio Drama* channel seen in search: radio drama, good B1–B2 listening |
| **Bombo Radyo** | https://www.bomboradyo.com/ (Tagalog headlines today); YouTube https://www.youtube.com/@BomboRadyoPhilippines (250K, 16K) | National network; regional stations also broadcast in Cebuano and Ilocano, so filter by station |
| **RMN Networks** | https://rmn.ph/ (Tagalog headlines today) | National radio network |
| **Radyo Pilipinas** (PBS, state) | https://www.youtube.com/@RadyoPilipinas (78.2K, 4K) | State radio; pbs.gov.ph returned 403 |
| **TV networks** | GMA, ABS-CBN (Kapamilya Channel, A2Z, ALLTV), TV5, PTV, UNTV, NET25 [I] | All have the YouTube channels in §3.1 |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today | Notes [I] |
|---|---|---|---|
| **GMA News Online, Balitambayan** | https://www.gmanetwork.com/news/balitambayan/ | **Tagalog** [V: page title "Balita Sa Tagalog Ngayong Araw", Tagalog headlines] | Best everyday-Tagalog news text |
| **Pilipino Star Ngayon** (Philstar) | https://www.philstar.com/pilipino-star-ngayon | **Tagalog** [V] | Tabloid register; C1 `literary-and-journalistic-register` |
| **Pang-Masa** (Philstar) | https://www.philstar.com/pang-masa | Responds [V]; language not read | Tabloid |
| **Bombo Radyo News** | https://www.bomboradyo.com/ | **Tagalog** [V] | Short broadcast-style items |
| **RMN** | https://rmn.ph/ | **Tagalog** [V] | Short items |
| **Pinoy Weekly** | https://pinoyweekly.org/ | Tagalog and English [V] | Progressive, activist outlet; tag its stance and balance it |
| **ABS-CBN News** | https://www.abs-cbn.com/news | Responds [V]; mostly English text [I] | Video in Filipino |
| **Abante**, **Bandera** (Inquirer), **Balita** (Manila Bulletin), **Remate**, **Brigada News** | abante.com.ph, bandera.inquirer.net, balita.mb.com.ph, remate.ph, brigadanews.ph | 403 to the script [V that it blocked]; Tagalog tabloids [I] | Check by hand |
| **Philippine News Agency** | https://www.pna.gov.ph/ | Responds [V]; mostly English [I] | State agency |

**Taglish-friendly English-source news for `social-news` with `source_language: en`:**
Rappler and Inquirer English stories that Filipinos already know [I].

### 3.4 Music scene and artists

**Scene and artists** [I unless a channel count is given in §3.1]:
- **Genres:** OPM (Original Pilipino Music) spans ballads, band rock, P-pop, hip-hop and
  indie-folk.
- **Current artists with large audiences:**
  - P-pop: SB19, BINI;
  - indie-folk: Ben&Ben;
  - ballads: Moira Dela Torre;
  - pop and R&B: Zack Tabudlo, Dionela;
  - hip-hop: Flow G, Hev Abi;
  - also December Avenue, Cup of Joe, Maki and Arthur Nery.
- **Classics everyone knows:** Eraserheads, Rivermaya, Parokya ni Edgar, Gloc-9, Sarah
  Geronimo, Regine Velasquez [I].

**For the feed:**
- **Best sources:** live sessions (Wish 107.5) and official lyric videos.
- **Lyrics rights:** quote at most the two lines `social-song` allows. Rap and hip-hop lyrics
  need the content filter.

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| **Ang Walang Kwentang Podcast** (Antoinette Jadaone and JP Habac [I]) | https://www.youtube.com/@AngWalangKwentangChannel (203K, 465 [V]) | Conversational Taglish; B2–C1 |
| **Barangay Love Stories** (Barangay LS 97.1) | https://www.youtube.com/@BarangayLS971 (1.45M, 2.8K [V]) | Dramatised listener love stories; clear Tagalog narration; B1–B2; strong for `social-story` |
| **Linya-Linya Show** | https://www.youtube.com/@linya_linya (11.3K, 281 [V]) | Talk and culture |
| **Wake Up with Jim & Saab** | https://www.youtube.com/@saabmagalona (95.6K, 661 [V]) | Family Taglish talk; mostly English [I] |
| Spotify Philippines charts | — | Not checked today [I] |

### 3.6 Marketing fit

- **`social-viral` (Taglish):** vlog and comedy clips.
- **`social-news`:** Balitambayan, Bombo Radyo.
- **`social-song`:** Wish 107.5 sessions.
- **`social-story`:** *Kapuso Mo, Jessica Soho* and Barangay Love Stories.
- **`social-phrase`:** *po*, *Ate*/*Kuya*, *nakakahiya*, *kilig*, *sana all*.

The opportunity study measured a median of 517,961 views for first-page "pinoy vlog tagalog"
videos [V-doc: `language-opportunity-research.md` S28]. Its pitch is "Learn the Tagalog your
Lola speaks, Taglish and all".

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions for Filipino. 2. **ElevenLabs Scribe v3** (Filipino `fil`, "High Accuracy", over 5% to 10% WER). 3. **Google Chirp 3** (`fil-PH`, eu) or **Chirp 2** (`fil-PH`, asia-southeast1 and europe-west4). 4. **Azure** fast transcription or batch (`fil-PH`). 5. LLM correction pass for Taglish spans. | YT automatic captions for Filipino [V-doc: `launch-languages.md` §1.1]. Scribe bucket [V S1]. Google [V S4]. Azure [V S5] |
| **Open or own ASR** (bake-off, alignment, own model) | **Omnilingual ASR** `fil_Latn` (also `tgl_Latn` in the id list): 72.1 training hours, published CER 1.6 (7B LLM-ASR), Apache-2.0. **MMS-1b-all** adapter `tgl` (CC BY-NC, pre-commercial only). **Whisper:** FLEURS WER 13.8 | Omnilingual [V S6]. MMS adapter [V S7]. Whisper [V-doc: `launch-languages.md` §1.1] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `tl` entry) [V S8]. Candidates, to be measured on 50 learner attempts and 40 real Taglish clips: (a) **Deepgram Nova-3**, which lists Tagalog `tl` in its general multilingual set and monolingual set; if that set is the per-word `multi` mode, `tl` becomes `liveTagged`, which would suit Taglish best. (b) **ElevenLabs Scribe v3 Live** with multilingual mode (mid-sentence switches) as `liveTarget`. (c) **Azure real-time `fil-PH`** for learner lines. Plus LLM span detection after the session, as every tier | Deepgram [V S3: Tagalog listed for Nova-3 multilingual and monolingual; Nova-2 not]. Scribe multilingual mode [V S1]. Azure [V S5]. Whether Deepgram's Tagalog entry is per-word code-switching [I, test it] |
| **ElevenLabs Agents** (calls and scenarios) | `tl` accepted | [V-doc: `config.ts` `agentLanguages`, test agents created 8 December 2026] |
| **TTS** | 1. **ElevenLabs v4** (Filipino `fil`; also v3, Multilingual v2, Flash v2.5, Turbo v2.5). Native Filipino library voices include ones described as Taglish-capable ("Starla", "Arcel", "Luigi", "Kuya Pido") and Tagalog narrators. 2. **Azure:** `fil-PH-BlessicaNeural`, `fil-PH-AngeloNeural` and their DragonHD versions. 3. **MMS-TTS `tgl`** (CC BY-NC) for pre-commercial reference audio only | ElevenLabs models [V S2]. Voice library search through the ElevenLabs connector, read-only, no credits [V S9]. Azure [V S5]. MMS-TTS [V S10] |
| **Pronunciation feedback** | **No vendor scorer.** Azure pronunciation assessment covers 33 locales and **not** fil-PH. Okiri's own approach: (1) transcript-level checks as for other languages (wrong word, wrong affix, missing particle); (2) a **forced-alignment, goodness-of-pronunciation score** from an open CTC model (Omnilingual, Apache-2.0; MMS pre-commercial) against a lexicon that marks stress and the glottal stop; (3) comparison with ElevenLabs or Azure reference audio for stress and melody. The card is tolerant at launch and outside level-up (D8). The owner has accepted less exact feedback | Azure list [V S5]. Approach [I] |
| **Translation** | LLM first; **Google Translate** NMT (`fil` or `tl`) and Google's **Translation LLM** (both `fil` and `tl` listed) as cross-checks | [V S11] |

**Bake-off (LX-2), to add before launch.**
- **Test material:** 40 real Taglish clips from the §3 channels (vlogs, news, radio), plus the
  40 FLEURS `fil_ph` test sentences chosen by the existing hash rule.
- **Systems:** YT auto-captions, Scribe v3, Deepgram Nova-3 (`tl` and `multi`), Chirp 3,
  Azure, Omnilingual and MMS.
- **Scoring:**
  - **WER and CER** on Tagalog spans;
  - **span-level accuracy** on English spans;
  - **spelling-normalised WER** (o/u, e/i, d/r, apostrophe forms) next to the raw WER.

  Read speech flatters every system [V-doc: `launch-languages.md` §2.3].

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer"** (`launch-languages.md` §2.4 already planned
"sw (and tl later)").

**Quick assessment, reasoning only, not measured** [I]:
- Tagalog is mid-resource in web text: FineWeb-2 has 1.64B words for `fil_Latn` [V], against
  569.5M for Swahili [V-doc].
- Frontier models write fluent, grammatical Tagalog and gloss it well.
- **Typical failures:**
  - **register drift towards formal or "deep" Tagalog** that natives do not say;
  - unnatural or missing particles (*naman*, *pala*, *po*);
  - wrong focus with definite objects;
  - *ng*/*nang* errors;
  - **unnatural Taglish:** switching at points natives would not, or avoiding English where
    natives always use it.

**What tier 2 means here:**
- native-written few-shot examples per content type (vlog-style dialogue, news rewrite, Kiri
  chat), covering the Taglish style for each level;
- a second-model cross-check;
- a **native reviewer pass on shared content during the launch window.** This is a quality
  step, not a beta label.

Per-learner rewrites stay constrained as `launch-languages.md` §2.4 describes.

**To measure in LX-2:**
- a FLORES-200 check both ways (`tgl_Latn`), like the Swahili and Haitian Creole checks in
  `launch-languages.md` §2.3;
- a 50-item native rating of generated Taglish dialogue for naturalness (1–5). Target ≥ 4.

**Translation:** Google Translate supports Filipino as `fil` or `tl`, and both are in the
Translation LLM list [V S11]. Use it as a cross-check, not the writer.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Naming and Manila-centrism.**
  - "Filipino" vs "Tagalog" is a live question.
  - Speakers of other Philippine languages (Cebuano, Ilocano, Hiligaynon and others) can
    resent the framing of Tagalog as "the" language of the Philippines.
  - Never call other Philippine languages "dialects". Present Tagalog as one of the country's
    languages and the base of the national language.
  - Cebuano is a separate launch language.
- **Heritage shame.** Many Filipino Americans were raised without Tagalog and feel judged for
  it. Kiri must never mock, correct harshly or compare. Celebrate receptive knowledge
  (`language-opportunity-research.md` §4.4 makes the same point for all heritage learners).
- **Accent mockery.** The "Filipino accent" is a common target of jokes in US media. Never use
  accented English as comedy in marketing, and never let `social-*` videos imitate an accent.
- **Respect system.** *Po*/*opo* and kin titles are central. Kiri uses *po* with learners who
  set themselves as younger, or by default in coach mode [I]. Decide the default with
  partners.
- **Politics.** News today includes the Vice President, ethics complaints, an anti-corruption
  rally and the ICC (headlines read on Philstar PSN, Bombo Radyo and RMN today [V]).
  - Partisan framing (for example Marcos and Duterte camps) and "red-tagging" of activist
    outlets are sensitive.
  - The news pipeline needs a balanced source set and must not editorialise.
  - Pinoy Weekly is an activist outlet; label its stance.
  - Some news channels are linked to religious groups (UNTV, NET25 [I]); label this.
- **Religion.** The Philippines is mostly Catholic, with Muslim communities in Mindanao and
  Iglesia ni Cristo among others [I]. Avoid religious jokes. Religious expressions in speech
  (*Diyos ko*, *bahala na*) are cultural, not devotional, content.
- **Gender and LGBTQ+.** Gay lingo (swardspeak) and *bakla* comedians are mainstream. Present
  them respectfully, never as a joke about the people.
- **Colourism and appearance.** Teasing about weight and skin colour is common in vlogs and
  comedy. Do not pick such clips for marketing.
- **Overseas work (OFW) and poverty.** Present migration, remittances and disasters
  (typhoons) with dignity, not pity or as exotic.
- **Food.** Avoid stereotypes (balut "challenges", dog-meat myths).

**Community partners worth approaching** [I]:
- **Language institutions:**
  - the **Komisyon sa Wikang Filipino** (orthography, naming, possible endorsement);
  - the **UP Diliman Department of Filipino and Philippine Literature** and **Sentro ng Wikang
    Filipino**.
- **Heritage and diaspora:**
  - **US university Filipino/Tagalog programs** (University of Hawai'i at Mānoa's Filipino
    program, UCLA, UC Berkeley, University of Michigan) for reviewers and placement design;
  - the **Filipino American National Historical Society (FANHS)**;
  - **Filipino student associations** (the Pilipino Cultural Night circuit) for heritage
    testers.
- **Creators:** learner-directed creators (Tagalog Time with Pat, Talk to Me in Tagalog;
  §3.1) as launch partners, and one or two mid-size vloggers for marketing.
- **Data:** Mozilla Common Voice. Sponsor completion of the `tl` sentence set (901 of 2,000
  [V]) and a recording drive, giving back CC0 data.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Taglish breaks "the target language"** in captions, tap-to-learn, the grader and vocabulary counts | Tapped English words; Taglish answers marked wrong; inflated vocabulary | English-span tagger (§2.2); Taglish acceptance list from the frequency data; grader rules in `curriculum/tl.md` |
| **Focus grammar** is the hardest part for every native group [I] | Drop-off at A2 | Spread over A2–B2; morpheme-level matchers; many feed examples of definite object focus |
| **No pronunciation-assessment vendor** [V] | Pronunciation card less exact | Own GOP scorer (§4); tolerant at launch; owner accepted |
| **LLM register drift and unnatural Taglish** [I] | Content sounds "textbook" or translated, which heritage learners notice at once | Tier 2 with native few-shots and a native reviewer pass on shared content |
| **Live ASR on learner Taglish untested** | Kiri mishears mixed sentences | Bake-off (§4); Deepgram multilingual vs Scribe Live vs Azure |
| **Political and religious sensitivity in news** | Trust and brand risk | Balanced allowlist; never auto-publish politics; `social-checks` never-auto list |
| **Music and teleserye rights** | Takedowns | Embed official uploads only; two-line lyric limit |
| **Orthography drift** (KWF vs real chat spelling) | Learners marked wrong for native spellings | Tolerant grader for chat spellings; Okiri's own text in KWF style |
| **Heritage placement** | Bored heritage learners at A1, or lost ones at B1 | Productive-skill level check; separate receptive and productive bands |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before content authoring (checklist step 1) |

**Full launch needs, and none of these exist yet:**
1. Native reviewers: two or more, one of them a heritage-learner specialist.
2. The spoken frequency list, the affix analyser and the English-span tagger.
3. Taglish bake-off results and a `tl` entry in `speak.routing.recognisers` (`config.ts` has
   `tl` only in `agentLanguages` [V]).
4. A curated, reviewed channel and news allowlist (§3).
5. Native-written few-shots for every content type, and Kiri's Tagalog persona prompt with the
   *po* and kin-title rules.
6. The own pronunciation scorer, and a lexicon with stress and glottal-stop marks.
7. The heritage placement check.
8. Content authoring for 202 concepts with verified forms.
9. Store listing, marketing copy and per-language social accounts in Tagalog and English.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (two or more, Manila Tagalog; one experienced with heritage learners). Verify the map's example forms and judgement calls 1–4 | 3–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `tl` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, no tones, English-span handling on | 1–2 days | — |
| 3 | **Channel and news allowlist** from §3, reviewed by a native reviewer; tag each source with level band and register | 2–3 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, English-span tagger, spelling normaliser | 3–4 days | 2 |
| 5 | **Affix analyser plus first frequency list** (FLEURS plus the first 300–500 pool videos), then radio | 6–9 days | 3, 4 |
| 6 | **LX-2 bake-off** on Taglish clips and learner lines (captions and live ASR) → set `speak.routing.recognisers.tl` | 3–4 days | 4 |
| 7 | **LLM tier-2 setup:** native-written few-shots per content type, cross-check prompts, FLORES and naturalness ratings | 3–5 days | 1 |
| 8 | **Grader:** morpheme-level matchers for focus, aspect and markers; Taglish acceptance list; spelling tolerance rules | 5–7 days | 5 |
| 9 | **Concept bundle and content:** load the 202-row bundle and author proving content A1–B1 first (about 136 concepts), then B2–C2 | 15–25 days of authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Tagalog persona with *po* and kin-title rules, ElevenLabs voice choice (native Filipino voice, Taglish-capable), scenario characters | 2–3 days | 6, 7 |
| 11 | **Pronunciation card:** lexicon with stress and glottal stop; forced-alignment scorer on Omnilingual; reference audio | 6–10 days | 5 |
| 12 | **Heritage placement check** (productive and receptive bands) | 3–4 days | 8, 9 |
| 13 | **Marketing:** per-language accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 14 | **Launch audit:** a native review of a sample from every content type; check sensitivity rules | 2–3 days | all |

**Rough total:** about 55–90 working days of engineering, authoring and review, run in
parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, languages and accuracy buckets (Filipino in "High Accuracy"; Scribe v3 Live multilingual mode): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models and languages (Filipino in v4, v3, Multilingual v2, Flash v2.5, Turbo v2.5): https://elevenlabs.io/docs/models |
| S3 | Deepgram models and languages (Tagalog `tl` in Nova-3 multilingual and monolingual lists; not Nova-2): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Google Cloud Speech-to-Text supported languages (`fil-PH` on chirp, chirp_2, chirp_3): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages |
| S5 | Azure Speech language support (`fil-PH` real-time, batch, fast transcription; TTS Blessica and Angelo plus DragonHD; pronunciation assessment's 33 locales, without fil-PH): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR: per-language CER table (`fil_Latn`, 72.1 h, CER 1.6) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids (`fil_Latn`, `tgl_Latn`, `ceb_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `tgl`, `ceb`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only) |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector ("Filipino Tagalog"; 30 or more voices tagged `fil`; read-only, no credits) |
| S10 | MMS-TTS Tagalog (`facebook/mms-tts-tgl`, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-tgl |
| S11 | Google Cloud Translation languages (Filipino `fil` or `tl`; Translation LLM lists Filipino and Tagalog): https://docs.cloud.google.com/translate/docs/languages |
| S12 | FLEURS `fil_ph` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/fil_ph |
| S13 | FineWeb-2 card (Filipino `fil_Latn` row; ODC-By 1.0): https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 |
| S14 | Common Voice language stats (`tl`: 0 hours, not contributable, 901/2,000 sentences): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | Hugging Face cards: `ljvmiranda921/tlunified-ner` (GPL-3.0), `ljvmiranda921/tl_calamancy_md` (MIT) |
| S16 | YouTube channel pages for every channel in §3.1 (subscriber and video counts read by script), and YouTube search pages used to find the handles |
| S17 | News sites read by script for title and headlines: Balitambayan, Pilipino Star Ngayon, Bombo Radyo, RMN, Pinoy Weekly, DZRH; others' HTTP status as noted |
| S18 | Filipino orthography (KWF rules, secondary): https://en.wikipedia.org/wiki/Filipino_orthography; KWF library record for the *Manwal sa Masinop na Pagsulat*: https://library.kwf.gov.ph/bib/1571 |
| — | Repository: `docs/language-opportunity-research.md` (Tagalog row; S6, S10, S28), `docs/launch-languages.md` (§1.1, §1.2, §2.3–2.5), `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/curriculum/tl.md` |

**Method.** Downloads (FLEURS TSVs, the Omnilingual CSV and id list, the FineWeb-2 card,
YouTube and news pages) went into a session scratch folder. They were treated as untrusted
data and parsed only, with `python3 -I`. Nothing in the repository changed except this file
and `docs/curriculum/tl.md`. No ASR or TTS was run and no credits were spent.
