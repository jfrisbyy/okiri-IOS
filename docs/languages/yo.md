# Yoruba (`yo`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/yo.md` (203 concepts, A1–C2, passes `validate.py`).

**Why this brief exists.** Yoruba is one of five languages "under measured review (not yet on
the list)" (`docs/redesign-pass3-notes.md`), with Amharic, Tigrinya, Hausa and Oromo. The owner
kept it off the list earlier because recognition was weak (Omnilingual 48.6% WER on FLEURS,
`docs/omnilingual-vs-mms.md`) and LLM and MT quality on tone-marked text looked poor. The owner
now asks how well Okiri could serve it **at full launch level** (no beta label, content as
immersive as French or Spanish) and what is available online to close each gap. Owner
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
- **[V, secondary]** read today through a secondary summary or a search result, not the primary.
- **[M]** measured here (counts and re-scoring run in a scratch folder; method in §9).
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**The key question: can tone-marked Yoruba be generated and checked reliably?**
**Generated: not by an LLM alone. Checked: mostly, with tools that exist, but not completely
without a human expert.**
- **Generation.** On a 2026 Yoruba diacritic-restoration benchmark, Gemini 3.1 Pro left 44.8%
  and GPT-5.2 62.6% of diacritics wrong (DER), no better than a 2021 mT5 model (43.4%) [V S30].
  The same study found LLMs invent marked forms that are not words. A second 2026 study found
  that many off-the-shelf LLMs beat the specialised restorers, but that small models hallucinate
  [V S31]. Okiri's own writer model on 40 FLORES-200 devtest
  sentences [M round 4]: chrF++ **35.5** against NLLB-600M's 24.2 (paired +11.3, +8.2 to +15.1).
  On the 30 properly tone-marked references, **88.8% of aligned words carry exactly the
  reference's tone marks and under-dots** (under-dots alone 96.5%), and stripping its marks drops
  the score to 16.5. That is much better than the YAD benchmark suggests, but about 1 aligned word
  in 9 still differs from the reference (part of it reference noise), far above the proposed 2%
  gate. The tone pipeline below is still needed, and only the gold set can give the true rate.
- **Checking.** Three automatic checks can run on every generated sentence (§5):
  1. **attestation against a tone-marked lexicon** built from commercially usable, fully marked
     text: Common Voice's 5,410 CC0 sentences, OpenSLR 86, FLEURS, WAXAL and BibleTTS transcripts
     [V; M];
  2. **an independent diacritic restorer** (Yo-ByT5, Apache-2.0 code, DER 10.1% on its benchmark
     [V S32]; or Spitch's commercial diacritics API [V S24]) run on the stripped sentence and
     compared mark by mark;
  3. **a second LLM family** as a tie-breaker.

  These catch non-words, malformed sequences and most wrong marks. They cannot prove the choice
  between two real words that differ only in tone (*ti* perfect against *tí* relative). **That
  residual error rate is unknown** until a human expert marks a gold set.
- **So:** full launch needs one **paid professional linguist engagement** (owner decision, §7.3)
  to build the gold set, audit the lexicon, write the few-shots and rate the TTS. With that
  engagement Okiri can measure the residual rate and decide whether it is acceptable. Without
  it, Okiri would ship tone-marked text whose error rate nobody knows.

**Recognition is better than the 48.6% headline.** Re-scoring the existing 40-utterance FLEURS
outputs with tone marks folded drops Omnilingual 1B from 51.4% to **33.3% WER** (CER 16.1% →
9.0%); folding underdots too gives 28.3% [M, §4]. About a third of the word errors are tone
marks. Part of that is reference noise: **17.4% of FLEURS Yoruba reference sentences carry no
tone mark at all**, and 70 sequences are malformed [M]. Commercial ASR exists:
- Google `chirp`, `chirp_2` and `chirp_3` list `yo-NG` [V S5];
- Azure lists `yo-NG` for LLM Speech, though not for fast transcription [V S4];
- Deepgram Nova-3 monolingual lists `yo` [V S3];
- ElevenLabs Scribe puts Yoruba in "Moderate" (>25% to ≤50% WER) [V S2];
- AssemblyAI, Gladia, Intron (Sahara v2.5, with Yoruba–Pidgin mixing) and Spitch sell Yoruba
  speech recognition [V S24].

Vendor numbers: not measured (round 4 had no API keys). Open models on the same 40 FLEURS
utterances, with the round-4 scorer [M round 4]: Omnilingual 1B **48.6% WER / 15.1% CER**
(43.1–54.7), MMS-1b-all 53.8 / 17.8 (non-commercial). Tone marks survive: 57.5% of output vowels
are marked (reference 59.1%), and 77.7% of aligned words match the reference's full diacritics
(94.4% its under-dots). The round-4 scorer reads about 3 points lower than this brief's own
(51.4%), so the tone-folded figure above is best read as "about a third lower", not an exact 33.3.

**Speech data is now large, but licences are mixed:**
- **Commercially usable:**
  - CC0: Common Voice, 9.4 h recorded and 6.6 h validated [V S9];
  - CC BY-SA, so share-alike applies: OpenSLR 86, WAXAL `yor_tts` and BibleTTS [V S10];
  - African Voices from Data Science Nigeria, about 309 h, on custom terms that allow commercial
    products with attribution [V S11].
- **Not usable without a waiver:** NaijaVoices, about 500 h, is CC BY-NC-SA, with a commercial
  waiver for members [V, secondary S11].
- Omnilingual trained on **828.1 h** of `yor_Latn` and reports CER 9.0 [V S8].

**Voice is the thinnest leg:**
- **ElevenLabs:** Eleven v3 lists Yoruba but **Eleven v4 does not** [V S1]. No library voice is
  labelled as a Yoruba-language voice: the 8 voices matching "Yoruba" are Nigerian-accented
  English voices [V S1].
- **No Yoruba voice** from Azure, Google Cloud TTS or Gemini TTS [V S4, S5, S6].
- **Spitch** sells Yoruba TTS [V S24].
- **Open models:** MMS-TTS is NC; the LyngualLabs VoxCPM2 model is CC BY-NC [V S12].
- **Own voice:** possible from the CC BY-SA sets, with a designed voice and never a clone.

**Content and demand are strong:**
- **Speakers:** about 48M first-language and 2M second-language speakers [V, secondary S27].
- **Diaspora:** 166,000 US home speakers [V-doc]. No Duolingo course [V-doc].
- **YouTube:** Yoruba film channels reach 1.3–2.7M subscribers. Comedy stars (Taaooma 1.28M,
  Mr Macaroni 1.09M) and Afrobeats artists who sing in Yoruba (Asake 2.25M, Olamide 1.46M) are
  large [V S25].
- **News:** BBC News Yorùbá publishes fully tone-marked news text every day [V S26].
- **Captions:** YouTube has **no automatic captions for Yoruba** [V S20], so every clip without
  uploaded captions needs Okiri's own transcript.

**What is hard, in order:**
1. **Tone marks in generated text**, as above.
2. **Captions:** own transcription for every clip, on recognition that is weak until fine-tuned.
3. **Voice:** one vendor model (Eleven v3), one regional vendor (Spitch), or an own voice.
   Every option needs a tone-accuracy check (§4).
4. **Pronunciation:** no vendor scorer. The own scorer detects wrong tone marks only moderately
   well (AUC 0.81 on simulated errors [V-doc]).
5. **Text corpora are mostly unmarked or machine-translated.** 83.8% of FineWeb-2 Yoruba
   documents are essentially unmarked, and about 19% of its words come from named
   machine-translated tech and lifestyle sites [M, §2].
6. **Politics and religion:** the 2027 elections, Yoruba Nation separatism and
   farmer–herder violence are in the news; Christian, Muslim and traditional religion all need
   even treatment (§6).

**Verdict in one line** (§7.4): **full launch is feasible with work.** It needs about **95–135
working days**, **one paid linguist engagement** and **one data-licence decision** for the ASR
fine-tune (owner decisions). It is not feasible now, and not feasible without the linguist.

---

## 1. Dialect and orthography

- **Variety taught: Standard Yoruba**, largely based on the Ọ̀yọ́ and Ibadan dialects
  [V, secondary S27]. It is the Yoruba of BBC News Yorùbá, Nigerian broadcast news, schoolbooks
  and Yoruba-language Nollywood [I].
  - **Accepted and labelled:** Lagos urban speech; Ìjẹ̀bú, Ẹ̀kìtì and Ọ̀ṣun-area accents and
    words (recognised from B1); Yoruba–English mixing as a register.
  - **Recognition only (C2):** Yoruba of Benin and Togo, with its own alphabet (ɛ, ɔ, sh, kp)
    [V, secondary S27].
  - **Not taught:** Lucumí (Santería liturgy), and the related Yoruboid languages.
- **Orthography:** the Nigerian standard from the 1966 Orthography Committee [V, secondary S27].
  - **Letters:** 25, without c, q, v, x and z, with ẹ, ọ, ṣ and gb; p is pronounced kp
    [V, secondary].
  - **Tones:** acute for high, grave for low, mid unmarked (a macron on syllabic nasals where
    needed); contours as circumflex and caron, or as two marks on a doubled vowel
    [V, secondary].
  - **Nasal vowels** are written with *n*; **long vowels** are doubled; **elision** is written
    as spoken (*nílé* from *ní ilé*) [V, secondary].
- **How Yoruba is really written.**
  - **Edited news is fully marked.** BBC News Yorùbá's home page today is fully tone-marked
    apart from a few headlines and names [V S26].
  - **Most web text is not.** 83.8% of FineWeb-2 Yoruba documents have under one tone mark per
    ten words; only 7.6% are fully marked, and 36% of those come from jw.org [M].
  - **Common Voice (CC0) and OpenSLR 86 are fully marked:** 1.35 and 1.07 tone marks per word.
    FLEURS has 1.00, with 17.4% of sentences unmarked [M].
  - **YouTube titles** are mostly unmarked capitals [V-doc: earlier YouTube sample].
- **Unicode.** Tone-marked ẹ and ọ have no precomposed code points.
  - After NFC, FLEURS still holds 32 distinct combining sequences, plus 70 malformed ones (a
    duplicated tone mark, or a tone mark on a consonant) [M].
  - The underdot is U+0323 throughout FLEURS; no U+0329 forms were found [M].
  - The ÌròyìnSpeech authors report Unicode normalisation failures in more than 60% of the lines
    in their source text [V S13].
  - **Okiri stores NFC with U+0323** and cleans malformed sequences on ingest.
- **Okiri's policy** (the full rules are in the map, "How tones are taught"):
  - Okiri's own text is always fully tone-marked.
  - Learners read unmarked text as a B1 skill.
  - **Grading:** missing marks are accepted with a note in chat-style answers; wrong marks are
    errors on tested words; full marks are required in spelling items.
- **Naming.** "Yoruba" in English UI and the store; "Yorùbá" in the language's own UI.
- **Code-switching.** Urban Yoruba mixes English, and comedy mixes Nigerian Pidgin [I]. YECS
  shows the scale: a 120-hour Yoruba–English code-switching corpus with word-level language IDs
  [V S10].
  - English and Pidgin spans are kept and tagged in captions.
  - They are not counted as Yoruba vocabulary.
  - They are accepted in grading and never required.

---

## 2. Frequency list plan

**Principle: real speech first, tone-marked lemmas only**, as `lingala-frequency.md` did for
Lingala. Counts are only meaningful on marked text, because unmarked forms merge different
words. In FLEURS, 84.7% of tokens have a bare form that appears with more than one marking [M].

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool transcripts** from the §3 channels (uploaded captions where they exist, else the ASR route of §4) **after diacritic restoration** | Real speech: films, comedy, talk, news, vlogs | Target ≥ 1.5–2M words [I] | Counting only, never redistributed [I] | **Primary ranking source**, once restoration is checked (§5) |
| 2 | **BBC News Yorùbá** text | Fully marked news Yoruba | Daily; ~600 fully marked documents in FineWeb-2 alone [M] | BBC copyright: counting and lexicon attestation only, never shown or redistributed [I] | Marked news register; lexicon seed |
| 3 | **Common Voice `yo` sentences** | Fully marked written sentences (news-like) | 5,410 sentences, 57,584 words, 1.35 tone marks per word [M] | **CC0** [V S9] | **Commercial lexicon seed**; few-shot style reference |
| 4 | **OpenSLR 86, FLEURS `yo_ng`, WAXAL `yor_tts` and BibleTTS transcripts** | Read sentences | SLR86: 3,023 sentences, 26,821 words [M]; FLEURS: 1,841 sentences, 45,331 words [M] | SLR86, WAXAL, BibleTTS: CC BY-SA; FLEURS: CC BY [V] | Lexicon and spelling-variant table; FLEURS needs cleaning (17.4% unmarked) |
| 5 | **ÌròyìnSpeech text** | 23,000–24,905 curated, hand-checked tone-marked sentences, news and creative writing | As stated [V S13] | Text CC BY 4.0 per the 2023 paper; the 2026 text corpus licence is not stated on the page [V S13] | Best marked text if the licence is confirmed |
| 6 | **Radio** transcribed by the speech worker (Splash FM, Fresh FM, Bond FM, VON Yorùbá; §3.2) | Spoken news and talk | Target 20–50 h [I] | Counting only [I] | Second spoken source |
| 7 | **FineWeb-2 `yor_Latn`** | Web text | Kept file: 79,999 documents, 52.4M words; a further 415 MB of filtered-out text [M] | ODC-By plus Common Crawl terms [V-doc] | **Not for ranking.** 83.8% of documents unmarked; ~19% of words from named machine-translated sites [M]. Use only its fully marked, non-religious part (3,721 documents) |
| 8 | **MADLAD-400 `yo`** | Web text | 52,067 clean documents [V S14] | ODC-By [I] | Checks only, after spam filtering |
| 9 | **Yorùbá Wikipedia** | Encyclopaedic text | 41,393 articles [V-doc: `african-languages.md`] | CC BY-SA | Not for ranking (formal, partly unmarked) |
| — | **Excluded:** Yoruba Text C3 (CC BY-NC [V S14]); MENYO-20k (non-commercial: TED and JW sources [V S14]); JW300 (withdrawn) | — | — | Non-commercial | Evaluation only, if at all |

**A first marked list already exists** [M]. It was counted from the 3,721 fully marked,
non-religious FineWeb-2 documents plus Common Voice: 1.27M tokens and 62,704 types.
- **The top 20:** *tí, àwọn, ní, ó, ti, ni, tó, ń, àti, láti, náà, fún, sí, pé, ṣe, wọ́n, kò,
  wọn, fi, kí*.
- **How it was used:** it sets the A1–A2 order of the concept map. It is a news-heavy written
  list, so it is not the final ranking.

### 2.2 What to build first

1. **Unicode and spelling normaliser:** NFC, U+0323, removal of duplicated marks, the o̩/e̩/s̩
   variants, and apostrophe elision. Effort: about 2 days [I].
2. **Contraction splitter:** *nílé* → *ní ilé*, *ló* → *ni ó* and the pronoun-plus-negation
   forms, from a hand table plus the lexicon. Effort: 2–3 days [I].
3. **Tone-marked lexicon:** forms attested in the commercial sources (rows 3–4), with
   frequency and source. Wiktionary adds 4,877 distinct words (CC BY-SA) [V S15]. Each entry is
   flagged when its only attestation is a single source. Effort: 3–4 days [I].
4. **Diacritic restorer** for transcripts and unmarked text. Options:
   - fine-tune Yo-ByT5 (Apache-2.0 code [V S32]) on the commercial marked text only;
   - or use Spitch's diacritics API (§7.1).

   Score both on a held-out marked set, then on the linguist's gold set. Effort: 4–6 days [I].
5. **English and Pidgin span tagger:** lexicon check plus the LLM span detector. Effort: 2–3
   days [I].
6. **First spoken list:** FLEURS and SLR86 transcripts plus the first 300–500 pool videos,
   restored and checked. Then add radio and re-rank.
7. **Hand lists, pinned:** the preverbal markers (*ń, ti, máa, yóò, á, kò, kì í, má*), *ni,
   ló, tí, tó, pé, kí*, pronouns and their contracted forms, numbers, and greeting formulas.

### 2.3 Engine notes (Latin script with stacked diacritics)

- **Tokeniser:** treat U+0300–U+036F as part of the word. A plain `\w` split breaks *wọ́n*
  into *wọ* and *n* [M: the first pass of the frequency count did exactly this].
- **Search and tap-to-learn:**
  - Match on the marked form first, then on the bare form with a "did you mean" list of marked
    candidates.
  - A tap on a contraction shows both parts.
- **Grading normalisation:** as in the map's grading notes (missing marks accepted with a note,
  wrong marks graded on tested words, contractions folded).
- **Input:** iOS has a Yoruba keyboard [V S19]. Add a long-press tone picker for learners on
  other keyboards, and accept unmarked typing in chat.
- **Fonts and rendering:** test stacked marks (ọ́, ẹ̀, ń, ǹ) in SF Pro, in Okiri's caption font
  and on video overlays. Noto Sans (OFL) is the fallback [I]. Captions must never split a base
  letter from its marks.
- **Display:** Okiri always shows tone marks. Feed captions from creators keep the creator's
  marking (often none), labelled "as written". Okiri's own caption track is restored and marked.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read today from YouTube search results [V S25]. Language mix and level
are judgements [I]. **YouTube has no automatic captions for Yoruba** [V S20]. Earlier
sampling found 0 CC-badged videos across 5 Yoruba queries [V-doc: `african-languages.md`], so
captions are Okiri's own (§4). Every channel needs a rights check, and a sign-off under the §7.3
arrangement, before it enters the allowlist.

### 3.1 YouTube by category

| Category | Channel (URL) | Subscribers [V] | Notes [I] |
|---|---|---|---|
| **Film and drama** | APATATV+ (https://www.youtube.com/@APATATVplus) | 2.65M | Yoruba films; B2–C1; check occult and violence themes |
| | Yorubaplus (https://www.youtube.com/@Yorubaplus) | 1.59M | Yoruba films |
| | IBAKATV (https://www.youtube.com/@ibakatv1) | 1.47M | Yoruba films |
| | Yorubahood (https://www.youtube.com/@yorubahoodTV) | 1.35M | Yoruba films |
| | OAFP TV, Odunlade Adekola (https://www.youtube.com/@OAFPTV) | 702K | Actor-producer channel |
| | Femi Adebayo TV (https://www.youtube.com/@FemiAdebayosalami) | 235K | Actor-producer channel |
| | OlumoTV (https://www.youtube.com/@OlumoTV1) | 214K | Yoruba films |
| | Lateef Adedimeji Tv (https://www.youtube.com/@LateefadedimejiTv) | 126K | Actor channel |
| **Comedy** | TAAOOMA (https://www.youtube.com/@thetaaooma) | 1.28M | Skits; Yoruba, English and Pidgin mixed; B2+ |
| | MR MACARONI (https://www.youtube.com/@MrMacaroni) | 1.09M | Skits; mostly English and Pidgin with Yoruba; check mix |
| | OFFICER WOOS (https://www.youtube.com/@OFFICERWOOS) | 875K | Skits |
| | Woli Agba (https://www.youtube.com/@Woliagba) | 795K | Yoruba-heavy church-family comedy; B1–C1 |
| | Lasisi Elenu (https://www.youtube.com/@LasisiElenu) | 511K | Skits |
| **News** | Yoruba Broadcasting Network, YBN (https://www.youtube.com/@YORUBABROADCASTINGNETWORK) | 62.9K | Yoruba news reviews; **some content leans to Yoruba Nation politics**: balance review |
| | IROYIN TV YORUBA (https://www.youtube.com/@iroyintvyoruba) | 23.7K | Gossip-heavy; low priority |
| | DriveTv Yoruba (https://www.youtube.com/@DriveTvYoruba) | 16.7K | News and interviews |
| | Alaroye onlinetv (https://www.youtube.com/@Alaroyeonlinetv) | 98.9K | Video arm of the Alàròyé brand; confirm it is official (the alaroye.org domain now serves a gambling site [V S26]) |
| | TVC News Nigeria (https://www.youtube.com/@tvcnewsnigeria) | 1.54M | Mostly English; Yoruba bulletins to check |
| | Galaxy TV (https://www.youtube.com/@GalaxyTVnet) | 208K | Ibadan broadcaster; Yoruba programmes to check |
| | BBC News Yorùbá | — | **No official YouTube channel found**; the results named "BBC Yoruba" are not the BBC's (142 and 256 subscribers) [V S25]. Video lives on bbc.com/yoruba |
| **Music** | ASAKE (https://www.youtube.com/@ASAKEMUSIC) | 2.25M | Yoruba-heavy Afrobeats; BBC Yorùbá reports Asake was Nigeria's most-streamed artist of 2026 on Spotify [V S26] |
| | Olamide (https://www.youtube.com/@OlamideBaddosneh) | 1.46M | Yoruba rap and Afrobeats |
| | Seyi Vibez (https://www.youtube.com/@Seyivibez-xg9og) | 588K | Street-pop in Yoruba |
| | Tope Alabi (https://www.youtube.com/@TopeAlabiOfficial) | 356K | Yoruba gospel; clear lyrics |
| | K1 De Ultimate (https://www.youtube.com/@K1deultimatedigital) | 99.3K | Fuji |
| | Yinka Ayefele (https://www.youtube.com/@Yinka_Ayefele) | 75.2K | Gospel highlife |
| | King Dr. Saheed Osupa (https://www.youtube.com/@kingsaheedosupatv) | 42.2K | Fuji |
| | King Sunny Ade (Topic channels, up to 30.3K) | 30.3K | Jùjú classics; use Topic channels |
| **Kids** | Yoruba for Kidz (https://www.youtube.com/@YorubaforKidzTV) | 23.2K | A1 songs and cartoons |
| | Kàwé Ṣeré (https://www.youtube.com/@kawesere) | 311 | Small; tone-marked channel name; possible partner |
| **Learning** | Blessing Kayode (https://www.youtube.com/@DiamanteBox) | 78.4K | Learner-directed; check level |
| | I Speak Yoruba Too (https://www.youtube.com/@ispeakyorubatoo) | 10K | Heritage-oriented |
| | Learn Yoruba online (https://www.youtube.com/@learnyorubaonline) | 8.07K | Learner-directed |
| | Learn Yoruba In One Day (https://www.youtube.com/@LearnYorubaInOneDay) | 7.36K | Learner-directed |
| | Learn Yoruba with Olabisi (https://www.youtube.com/@LearnYorubaWithOlabisi) | 3.43K | Possible creator partner |
| **Vlogs, food, culture** | Yoruba Gidi TV (https://www.youtube.com/@yorubagiditv) | 142K | Culture vlogs; check mix |
| | Sisi Jemimah's Recipes (https://www.youtube.com/@SisiJemimahsRecipes) | 880K | Nigerian cooking; likely English; check |
| | Yoruba Pikin (https://www.youtube.com/@YorubaPikin) | 22.4K | Culture and food |
| **Sport** | — | — | No Yoruba football channel above 100 subscribers found; use radio sport and `social-news` with English sources |

### 3.2 Radio and TV

| Station | Where [V] | Notes [I] |
|---|---|---|
| **Splash FM 105.5** (Ibadan) | https://www.youtube.com/@Splashfmibadan (26.3K) | Yoruba talk and news |
| **Fresh FM 105.9** (Ibadan) | https://www.youtube.com/@Fresh1059fmIbadan (2.68K) | Yoruba talk radio |
| **Bond FM 92.9** (Lagos), *Kókó Inú Ìwé Ìròyìn* | https://www.youtube.com/@kokoinuiweiroyinbond92.9fm5 (127) | Newspaper review in Yoruba |
| **Amuludun 99.1 FM** (Ibadan) | https://www.youtube.com/@amuludun99.1fmibadan8 (421) | Yoruba-language station |
| **Voice of Nigeria, Yorùbá service** | https://von.gov.ng/yoruba/ (responds [V S26]) | State broadcaster; label as state media |
| **Radio Nigeria Ibadan** | radionigeriaibadan.gov.ng (fully marked Yoruba pages in FineWeb-2 [M]) | State broadcaster |
| **TV** | Galaxy TV, TVC, NTA and state broadcasters (BCOS, OGBC, LTV) [I] | Yoruba bulletins; check streams and terms |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Language today [V] | Notes |
|---|---|---|---|
| **BBC News Yorùbá** | https://www.bbc.com/yoruba | Yoruba, fully tone-marked headlines | The reference for marked news text; A2–B2 rewrites |
| **Global Voices ní Yorùbá** | https://yo.globalvoices.org | Yoruba | Translated citizen media; check CC BY terms [I] |
| **VON Yorùbá** | https://von.gov.ng/yoruba/ | Responds; headline in English on the page read [V] | State media |
| **Ìròyìn Òwúrọ̀** | iroyinowuro.com.ng (in FineWeb-2 with 540 fully marked documents [M]) | Not opened today | Check |
| **Ọ̀ọ̀duà Rere** | ooduarere.com (171 + 127 fully marked documents in FineWeb-2 [M]) | Not opened today | **Yoruba-nationalist editorial line** [I]: balance rule |
| Excluded | alaroye.org (now serves an Indonesian gambling site [V S26]) | — | Re-check the Alàròyé brand's current site |

**Balance:** include BBC Yorùbá, the state broadcasters (labelled) and independent outlets, and
apply the separatism rule in §6.

### 3.4 Music scene

- **Genres:** jùjú (King Sunny Adé, Ebenezer Obey), fuji (Wasiu Ayinde K1, Saheed Osupa), àpàlà,
  gospel (Tope Alabi, Yinka Ayefele), Yoruba rap and Afrobeats (Olamide, Asake, Seyi Vibez, and
  many hits by other artists with Yoruba lines) [I; channels V].
- **For the feed:** official artist channels and Topic channels only; at most the two lyric lines
  that `social-song` allows; music videos tagged for occult or explicit content.
- **Tone and song:** melody overrides speech tone in many songs [I]. Lyric cards show the
  spoken tone marks and say so.

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| Biola Adebayo Ent. | https://www.youtube.com/@abiolaadebayo1 (271K [V]) | Talk show; check language mix |
| DriveTV | https://www.youtube.com/@DriveTvproductions (114K [V]) | Talk; Yoruba arm above |
| Pánsá Pánsá Podcast | https://www.youtube.com/@PansaPansaPodcast-i9v (44 [V]) | Small, Yoruba-titled |
| Spotify and Apple charts | — | Not checked [I] |

### 3.6 Marketing fit

- **`social-song`:** Asake, Olamide, Seyi Vibez lines; fuji classics. "What did Asake just say?"
  is the strongest hook for diaspora teens [I].
- **`social-understand` and `social-viral`:** Taaooma, Woli Agba and Yoruba film scenes.
- **`social-news`:** BBC Yorùbá stories, which are already tone-marked.
- **`social-story`:** Wole Soyinka, Fela, Tunde Kelani (BBC Yorùbá interviewed him today
  [V S26]), Moremi, Ọ̀yọ́ history. Use **real photos with credits, never AI likenesses** (owner
  rule).
- **`social-phrase`:** greetings for elders, *ẹ kú* formulas, names and their meanings, untoned
  chat versus toned meaning.
- **Pitch:** "For Yoruba kids in London and Houston who want to talk to grandma, and for
  everyone who wants to know what Asake is singing" [I].

---

## 4. Speech routing

`config.ts` has **no recogniser entry for `yo`**. `yo` **is** in `agentLanguages`, with the note
that its recognition must be measured before relying on it, and it is in `originalsLanguages`
[V S29].

**Re-scored existing outputs [M]** (40 FLEURS `yo_ng` test utterances, the per-utterance
hypotheses already in `ios/tools/language-readiness/omnilingual/results/raw/`). The scorer is
my own edit distance after NFC, lower-casing and punctuation removal. Its raw numbers sit about
3 points above the jiwer figures in `omnilingual-vs-mms.md` (Omni 1B 48.6%) because apostrophes
and punctuation are handled differently.

| Model | Raw WER / CER | Tone marks folded | Tone marks and underdots folded |
|---|---|---|---|
| Omnilingual CTC 1B | 51.4 / 16.1 | **33.3 / 9.0** | 28.3 / 7.1 |
| MMS-1b-all (NC) | 56.7 / 18.8 | 36.2 / 9.8 | 29.0 / 7.2 |
| Omnilingual CTC 300M | 59.5 / 17.6 | 39.7 / 9.9 | 34.7 / 8.0 |

On the 35 references that carry tone marks, Omni 1B scores 47.1% raw and 31.5% tone-folded
[M]. **Reading:** a third of the word errors are tone marks. The rest are base-letter errors,
names and numbers. A restorer after recognition, plus a fine-tune on clean marked data, attacks
both [I].

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. Uploaded captions (rare). 2. **Bake-off winner** among Google `chirp_3`/`chirp_2` `yo-NG`, Azure LLM Speech `yo-NG`, Deepgram Nova-3 `yo`, Scribe v3, Intron Sahara, Spitch, **Omnilingual** `yor_Latn` and an **own fine-tune**. 3. **Diacritic restoration** and the spelling normaliser. 4. LLM correction with the channel glossary and English and Pidgin span tagging. Vendor numbers: not measured (no API key); open models on FLEURS: Omnilingual 48.6% WER, MMS 53.8% [M round 4] | [V S2–S5, S24]; [M] above |
| **Open or own ASR** | **Omnilingual** `yor_Latn`: 828.1 training hours, published CER 9.0, Apache-2.0, the base for an own model. Community fine-tunes for benchmarking only (§7.1). Real-clip WER: not measured; round 4 used read FLEURS speech only (Omnilingual 48.6% WER, 15.1% CER, tone marks kept [M round 4]). Real clips will be worse [I] | [V S8, S12] |
| **Live / learner ASR** | Proposed **`liveTarget` on Deepgram Nova-3 `yo`** if it passes 50 learner attempts; else Google Chirp streaming [I: check streaming support for `yo-NG`]; else **`chunked`** on the own model. Not `liveTagged` (`yo` is not in Deepgram `multi`). LLM span detection after the session, as in every tier | [V S3, S5] |
| **ElevenLabs Agents** | `yo` accepted [V S29]; Yoruba recognition inside Agents is unmeasured. Test 30 calls; keep the speech-worker transcript as the record | [V S29] |
| **TTS** | Candidates: 1. **ElevenLabs Eleven v3** (lists Yoruba; v4, Multilingual v2 and Flash do not) with a **designed voice**; the 8 library voices matching "Yoruba" are Nigerian-accented English voices. 2. **Spitch** TTS (Yoruba; terms and price not public). 3. **Own voice** trained on CC BY-SA single-speaker data (WAXAL `yor_tts`, BibleTTS, OpenSLR 86), with share-alike as an owner decision. **No Yoruba voice** in Azure, Google Cloud TTS or Gemini TTS. **Every candidate gets a tone test** (below). Availability checked today [M round 4]: ElevenLabs v3 yes, v4 no; no Yoruba in Azure, Chirp 3 HD or the Gemini API TTS table (this contradicts `african-languages.md`, which marks Gemini "yes"); Spitch probable [I]. No audio generated; tone accuracy unmeasured | [V S1, S4–S6, S10, S24] |
| **TTS tone test** | Synthesize 200 fully marked Common Voice sentences, then: (a) recognise them with Omnilingual and score tone-mark accuracy on the output against the input; (b) the paid linguist rates 50 of them for tone and naturalness (§7.3). A voice ships only if (b) averages ≥ 4/5 [I] | Method [I] |
| **Pronunciation feedback** | **No vendor scorer** (Azure's assessment list has no `yo-NG` [V S4]). Okiri's GOP scorer on Omnilingual: letter AUC 0.96, vowel 0.97, **tone mark 0.81**, native false alarms 10.8% on 30 FLEURS sentences [V-doc: `omnilingual-vs-mms.md` §5]. At launch: letters, ẹ/ọ and kp/gb scored; **tone given as a hint, never a fail**; pitch contour played from reference audio | [V-doc]; approach [I] |
| **Translation** | LLM first. Google Translate (`yo`) [V S7] and Spitch translation [V S24] as cross-checks. NLLB-200 chrF++ English→Yoruba 25.5, Yoruba→English 46.3 [V-doc: `african-languages.md`]. Partly low because references are tone-marked and outputs often are not [I]. Round-4 numbers [M]: Okiri's writer chrF++ 35.5, NLLB-600M 24.2 on 40 devtest sentences; Okiri's output is tone-marked about as densely as the well-marked references (68.7% of vowels against 68.4%) | [V S7, S24; V-doc] |

**Bake-off before launch.**
- **Test material:**
  - 40 FLEURS sentences by the existing hash rule, scored **raw, tone-folded and
    restorer-corrected**;
  - 40 real clips: film, comedy, news, radio, music speech and a regional accent;
  - 50 learner lines with English words.
- **Reference transcripts:** marked by the paid linguist, so the WER measures recognition
  rather than reference noise (FLEURS is 17.4% unmarked [M]).

---

## 5. LLM quality tier and translation

**Measured quality [M round 4]:** on 40 FLORES-200 `yor_Latn` devtest sentences (sacrebleu 2.6
chrF++), Okiri's writer model scored **35.5** (95% CI 31.6–39.5) and
NLLB-200-distilled-600M 24.2 (21.2–27.1); paired difference **+11.3** (+8.2, +15.1). The published
NLLB-54.5B full-devtest score is 25.5 [V-doc]. Tone marks, on the 30 references whose vowels are
at least 45% marked (6 of the 40 FLORES references carry almost none):

| | Okiri writer | NLLB-600M | Reference |
|---|---|---|---|
| Vowels tone-marked | 68.7% | 61.2% | 68.4% |
| Aligned words with identical tone marks and under-dots | **88.8%** | 85.1% | – |
| Aligned words with identical under-dots | 96.5% | 95.0% | – |

With its tone marks stripped, Okiri's score falls from 35.5 to 16.5. So the writer marks tone
densely and mostly correctly, but about 11% of aligned words still differ from the reference;
an unknown share of those are reference errors. Google Translate was not measured; FLORES may be
in the writer's training data; Belebele was not run.

**Signals read today:**
- **IrokoBench**, in-language Yoruba, GPT-4o (published January 2025) [V S22]:

  | Task | Yoruba | English |
  |---|---|---|
  | AfriXNLI | 64.5 | 89.2 |
  | AfriMMLU | 61.2 | 87.4 |
  | AfriMGSM | 62.0 | 84.0 |

  This is understanding, not generation, and it predates the current frontier models.
- **Diacritics:**
  - **Applied Sciences 2026** (Ayoola and Olukanmi), on the YAD test set [V S30]:

    | System | DER | WDER |
    |---|---|---|
    | mT5 Yoruba restorer | 43.4% | 18.3% |
    | Gemini 3.1 Pro | 44.8% | 20.9% |
    | GPT-5.2 | 62.6% | 40.5% |

    The authors report invented marked forms and dropped marks on function words.
  - **Toyin et al., LREC 2026:** many off-the-shelf LLMs beat the specialised restorers; small
    models hallucinate; LoRA fine-tuning helps [V S31].
  - **Yo-ByT5 (October 2026):** DER 10.1% and CER 3.5% on YAD [V S32]. Its scoring differs from
    the Applied Sciences paper's, so the numbers are not comparable across papers [I].
- **Artificial Analysis' Yoruba leaderboard** lists Gemini 3.1 Pro Preview, Gemini 3 Pro, Gemini
  3 Flash, two Claude models as the top five [V, secondary S22]. It is a
  composite index whose method was not read.
- **2023:** ChatGPT-3.5 reached 13.7 chrF English→Yoruba [V-doc: `african-languages.md`].
- **Nigerian models:**
  - **N-ATLaS** (NCAIR and Awarri, Llama-3 8B, September 2025) is gated. Its licence is free up
    to 1,000 end users, with a separate licence above that [V, secondary S23]. Its own card
    calls Yoruba its weakest language [V, secondary].
  - **oribai-14b-hausa-yoruba** (Apache-2.0, community) [V S12].
  - Both are for checks and perplexity, not as the writer.

**Recommendation (after the round-4 measurement, which ties or beats open MT; Google Translate
was not measured, so "close to the best MT system" is unconfirmed):** the **tier-3 process without the label**, as for
`so`, `tw` and `kea`, with a **tone pipeline** in place of a human review queue (the owner has
ruled out a panel):
1. **Write:** a frontier model writes with linguist-written, fully marked few-shots, and is told
   to mark every syllable.
2. **Normalise:** NFC, U+0323, malformed sequences cleaned.
3. **Attest:** every token must be in the tone-marked lexicon (§2.2). Unattested tokens trigger
   a rewrite, then a drop.
4. **Cross-check marks:** strip the marks and restore them with the independent restorer. Any
   word where the restorer and the writer disagree goes to a **second LLM family**. The majority
   wins; a three-way disagreement drops the sentence.
5. **Grammar-word check:** a rule pass on the tone-carrying function words (*ti*/*tí*,
   *ni*/*ní*, *ó*/*o*, *wọ́n*/*wọn*). Each is checked against its position (*tí* after a noun,
   *ti* before a verb, *ní* before a noun or as have).
6. **Round trip:** back-translation to the learner's language by a second model, compared for
   meaning.
7. **Calibration:** the whole pipeline is scored on the linguist's 500-sentence gold set (§7.3)
   before launch, and on a fresh 100-sentence sample each quarter. **Launch gate** *(judgement)*:
   ≤ 2% of words with a wrong or missing mark in shared content after the pipeline. If the gate
   fails, shared content (packs, news rewrites) gets paid post-editing, an owner decision (§7.3).

**Per-learner rewrites** recombine only checked sentences and known lemmas, as
`launch-languages.md` §2.4 requires for tiers 2–3.

**Known failure modes to audit** [I]:
- missing marks on function words;
- *ti*/*tí* confusion;
- invented marked forms;
- English calques and over-literal translations;
- underdot errors (e/ẹ, o/ọ, s/ṣ);
- unmarked mid-tone syllables wrongly given a mark;
- Pidgin leaking into "Yoruba";
- religious framing (Christian by default).

**Kiri's Yoruba persona** *(judgement)*:
- *ẹ* to the learner until invited otherwise;
- greets first, by time of day;
- uses the learner's name, never their oríkì unless the learner offers it;
- mixes English only as a Lagos speaker would;
- never asks religion or ethnicity;
- never jokes about tribes.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I unless stated]:
- **Respect and age.** Seniority shapes greetings, pronouns (*ẹ*, *wọ́n*) and who speaks first.
  Kiri and scenarios model it; Okiri explains kneeling and prostrating greetings and never
  requires them.
- **Religion.** Christianity, Islam and traditional Òrìṣà and Ifá practice all live in Yoruba
  life, often in one family.
  - Present them evenly. Christianity must not be the default.
  - No jokes about any of them; no occult framing of traditional religion.
  - Ifá verses are not used as teaching examples beyond C2 recognition.
- **Politics.** The 2027 elections dominate BBC Yorùbá's headlines today [V S26].
  - **Never auto-publish:** election, party and security stories; Yoruba Nation and Oduduwa
    Republic separatism; farmer–herder violence; kidnapping; police abuse.
  - **Label:** state media (VON, Radio Nigeria) and nationalist outlets (§3.3).
- **Ethnicity.** No jokes or framing that sets Yoruba against Igbo, Hausa or Fulani. BBC
  Yorùbá's story today about a Fulani girl reciting Yoruba oríkì is the right tone [V S26].
- **Oríkì and lineage.** Family oríkì can carry lineage references and taboos. Okiri teaches
  the genre and never generates a family's oríkì.
- **Film content.** Yoruba films often feature ritual, juju and violence. Tag them, keep them out
  of kids' feeds, and offer a filter.
- **Names.** Yoruba names carry meanings and often religious elements (Olúwa-, Ògún-, Ifá-,
  Àbí-) [I]. Treat them as a positive, not as exotic trivia.
- **Real people.** No AI likeness of any real person: artists, the Ooni, politicians or
  creators. `social-story` uses real, credited photos only.
- **Diaspora.** Heritage learners in the UK and US often feel judged for poor tones. Kiri never
  mocks them and celebrates what they understand.
- **Lucumí and Candomblé.** Respect them as religious heritage in the Americas; never present
  them as "bad Yoruba".

**Community partners and sources** (responding today where marked [V]; fit [I]):
- **Universities:**
  - University of Ibadan (Department of Linguistics and African Languages), Obafemi Awolowo
    University and the University of Lagos: sources of a **paid linguist** (§7.3) [I];
  - SOAS, and the US universities that teach Yoruba (Wisconsin–Madison, Florida, Indiana), for
    placement design [I].
- **Data and NLP groups:**
  - **Masakhane** (https://www.masakhane.io) [V-doc];
  - **Niger-Volta Language Technologies Institute**: the Yorùbá text and restoration repos
    [V S14];
  - **Data Science Nigeria / African Voices** (https://www.africanvoices.io [V S11]);
  - **NCAIR / NITDA** (N-ATLaS [V, secondary S23]);
  - **LyngualLabs** (YECS, TTS research [V S10, S12]);
  - **CLEAR Global** (NaijaVoices ASR models [V S12]);
  - **Media Trust** (WAXAL's Yoruba provider [V S10]);
  - **NaijaVoices** (commercial membership [V, secondary S11]).
- **Language and culture:**
  - **YorubaName.com** (https://www.yorubaname.com, responds [V]) and **Kọ́lá Túbọ̀sún**
    (ÌròyìnSpeech [V S13]), for names, the marked text and a possible paid engagement;
  - **Yorùbá Wikipedia** community.
- **Vendors who could also be partners:** Spitch, Intron [V S24].
- **Mozilla Common Voice:** sponsor a Yoruba recording drive. The language has 142 speakers and
  9.4 h recorded [V S9], and the result is CC0.
- **Creators:** learner channels (§3.1) as launch partners; Woli Agba-style family comedy for
  marketing.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Wrong tone marks in generated text** [V S30, S31] | Learners learn wrong words; heritage families notice at once | Tone pipeline (§5) and the linguist's gold set and launch gate (§7.3). Paid post-editing if the gate fails |
| **Weak caption ASR; no YouTube auto-captions** [V S20; M] | Every clip needs Okiri's transcript; wrong captions | Bake-off, restorer, own Omnilingual fine-tune (§7.1). Prefer channels that upload captions |
| **Noisy references and corpora** (FLEURS 17.4% unmarked; web 83.8% unmarked; ~19% machine-translated) [M] | Misleading WER; polluted lexicon and frequency list | Linguist-marked test references; lexicon from clean sources only; spam filter |
| **Thin TTS** (v3 only at ElevenLabs; no Azure, Google or Gemini voice) [V] | One-voice cast; tone errors in model audio | Designed voices on v3; Spitch; own voice on CC BY-SA data; tone test |
| **No pronunciation vendor**; tone detection AUC 0.81 [V-doc] | Less exact feedback on tone | Tone as a hint; letters and ẹ/ọ/kp/gb scored |
| **Licence traps:** NaijaVoices NC-SA; MENYO and C3 NC; NC base models; mT5 restorer trained on NC data; N-ATLaS above 1,000 users; African Voices custom terms [V] | A shipped model contaminated by NC data | Licence register per model. Train only on CC0, CC BY, CC BY-SA (if approved) and African Voices (after a legal read) |
| **Share-alike** (WAXAL, BibleTTS, OpenSLR 86) | Copyleft on derived voices and models | Owner decision, as in `african-languages.md` §5.2 |
| **Politics, separatism, religion** [V S26; I] | Trust and safety | Never-auto list; outlet balance; even religious treatment |
| **Film content** (occult, violence) [I] | Unsuitable feed items | Tags and filters; kids' feed exclusion |
| **Example forms unverified** | Errors in core content | Linguist pass on the map's forms (§7.3) |

### 7.1 Gap-closing resources

What is available online to close each gap, read today. "Commercial OK?" is the licence's
answer for shipping a product or a model trained on it; share-alike and unclear provenance are
flagged.

**Speech data (ASR and TTS training and tests)**

| Item | URL | What it is | Licence (commercial OK?) | Size / quality | Gap it closes |
|---|---|---|---|---|---|
| Common Voice `yo` | https://commonvoice.mozilla.org | Crowd-read speech; fully marked sentences | **CC0 (yes)** [V S9] | 9.4 h recorded, 6.6 h validated, 142 speakers; 5,410 sentences [V; M] | ASR fine-tune; **lexicon seed**; sponsor a drive |
| OpenSLR 86 | https://www.openslr.org/86/ | Crowdsourced high-quality Yoruba speech (Google) | CC BY-SA 4.0 (yes, **share-alike**) [V S10] | 3,583 utterances, female and male zips 462 MB + 445 MB; 3,023 unique, fully marked sentences [V; M] | ASR; TTS candidate; lexicon |
| WAXAL `yor_tts` | https://huggingface.co/datasets/google/WaxalNLP | TTS recordings (Media Trust) | CC BY-SA 4.0 (yes, **share-alike**) [V S10] | About 2.6 GB of parquet across two configs; the card says single-speaker but the schema has speaker ids (check) [V; M]; **no Yoruba ASR config** | Own voice; ASR |
| BibleTTS Yoruba | https://www.openslr.org/129/ | Single-speaker studio Bible readings, 48 kHz | CC BY-SA 4.0 (yes, **share-alike**) [V S10] | 6.3 GB archive [V] | Own voice (religious register; check prosody) |
| FLEURS `yo_ng` | https://huggingface.co/datasets/google/fleurs | Read Wikipedia-style sentences | CC BY 4.0 (yes) [V-doc] | 3,548 rows, 1,841 unique sentences; 17.4% of references unmarked [M] | Benchmark, after re-marking |
| African Voices (Data Science Nigeria) | https://www.africanvoices.io | Transcribed multi-speaker speech, with domain and demographic metadata | **Custom terms: commercial products allowed with attribution; non-transferable** [V S11] | Yoruba about 309 h, spontaneous (per LyngualLabs [V S12]); 147,686 train rows in the HF mirror [V] | **Largest commercially usable ASR set**, after a legal read |
| NaijaVoices | https://huggingface.co/datasets/naijavoices/naijavoices-dataset | Read and spontaneous Igbo, Hausa, Yoruba | **CC BY-NC-SA (no)**; commercial waiver via membership tiers [V, secondary S11] | About 500 h Yoruba of 1,500–1,800 h [V, secondary] | ASR, if a waiver is bought (owner decision) |
| YECS (LyngualLabs) | https://lynguallabs.org/yecs | Yoruba–English code-switching speech, word-level language IDs, emotions | **Not stated** (Mozilla Data Collective) [V S10] | 120 h, 140 speakers [V] | Code-switching ASR and span tagging, if licensed |
| ÌròyìnSpeech | https://arxiv.org/abs/2307.16071 ; https://arxiv.org/abs/2610.05366 | News and creative-writing sentences read aloud; hand-checked tone marks | Text CC BY 4.0 (2023 paper); audio via ELRA, terms not read [V S13] | About 42 h, 80 speakers; 24,905 sentences [V] | **Best marked text**; ASR and TTS, if the audio licence allows |
| Lagos-NWU corpus | https://repo.sadilar.org/handle/20.500.12185/431 | Read speech | CC BY 2.5 South Africa (yes) [V, secondary S10] | 2.75 h, 33 speakers [V, secondary] | Small test set |
| Dialectra Yoruba v1 | https://huggingface.co/datasets/Dialectra/dialectra-yoruba-speech-corpus-v1 | Multi-speaker | CC BY 4.0 [V, secondary] | 310 samples, about 40 min [V, secondary] | Tiny test set |
| `michsethowusu/yoruba-speech-text-parallel` | https://huggingface.co/datasets/michsethowusu/yoruba-speech-text-parallel | 1.65M aligned pairs | CC BY 4.0 label, but **sources undisclosed** [V S14] | As stated [V] | **Do not use** until provenance is known |

**Speech models**

| Item | URL | What it is | Licence | Quality evidence | Gap |
|---|---|---|---|---|---|
| Omnilingual ASR | https://github.com/facebookresearch/omnilingual-asr | Meta's open ASR | Apache-2.0 (yes) [V-doc] | `yor_Latn` 828.1 h, CER 9.0 [V S8]; our re-score 33.3% tone-folded WER [M] | Base for the own model; alignment; GOP |
| CLEAR-Global w2v-BERT NaijaVoices 500h | https://huggingface.co/CLEAR-Global/w2v-bert-2.0-yoruba_naijavoices_500h | w2v-BERT 2.0 fine-tune | MIT label, but **trained on NC-SA data** [V S12] | WER 28.7%, CER 17.7% on its own evaluation [V] | Benchmark only |
| Africanvoice Whisper large-v3 | https://huggingface.co/Africanvoice/african_voices_yoruba_large | Whisper fine-tune on African Voices | Apache-2.0 label; data under African Voices terms [V S12] | WER 30.0% self-reported [V] | Candidate after a legal read |
| NCAIR1/Yoruba-ASR | https://huggingface.co/NCAIR1/Yoruba-ASR | Whisper-small fine-tune (N-ATLaS family) | "other": gated; free up to 1,000 users per press [V, secondary S23] | Not read | Benchmark |
| LyngualLabs whisper-small-yoruba; community Whisper and XLSR fine-tunes | Hugging Face | Fine-tunes | Apache-2.0 labels; data chains unchecked [V S12] | Unmeasured | Benchmark only |
| LyngualLabs YorubaEnglish-CodeSwitching-TTS | https://huggingface.co/LyngualLabs/YorubaEnglish-CodeSwitching-TTS | VoxCPM2 fine-tune on about 1,039 h, voice cloning | **CC BY-NC 4.0 (no)** [V S12] | ~1 epoch, experimental [V] | Reference only; **never clone a real voice** |
| yora-tts-v2 | https://huggingface.co/Doctorgp1/yora-tts-v2 | TTS on BibleTTS Yoruba | CC BY-SA 4.0, gated [V, secondary] | Not read | Own-voice reference |
| MMS-1b-all, MMS-TTS `yor` | https://huggingface.co/facebook/mms-tts-yor | Meta MMS | **CC BY-NC 4.0 (no)** [V S12] | MMS ASR 53.8% WER [V-doc] | Pre-commercial reference only |

**Commercial and regional vendors**

| Vendor | Yoruba offer | Pricing (public?) | Evidence |
|---|---|---|---|
| Google Cloud STT | `yo-NG` on `chirp`, `chirp_2` (asia-southeast1, europe-west4) and `chirp_3` (eu) | About $0.016/min [V-doc, I] | [V S5] |
| Google Translate | `yo` | Per character [I] | [V S7] |
| Google Cloud TTS, Gemini TTS | **No Yoruba** (Gemini lists Hausa and Igbo) | — | [V S5, S6] |
| Azure Speech | `yo-NG` for **Azure LLM Speech** transcription only, not fast transcription; **no TTS, no pronunciation assessment** | STT $1.00/audio hour [V-doc: `docs/languages/am.md`] | [V S4] |
| AWS Transcribe | **No Yoruba** | — | [V S7b] |
| Deepgram | Nova-3 monolingual `yo`; not in `multi` | Not read | [V S3] |
| ElevenLabs | Scribe v3 ("Moderate", 25–50% WER); TTS **Eleven v3 and v3 Conversational** only; Agents accept `yo`; no native Yoruba library voice | Scribe $0.20/audio hour [V-doc] | [V S1, S2, S29] |
| AssemblyAI, Gladia | Yoruba STT product pages | Not read | [V S24] |
| Intron (Sahara v2.5) | Yoruba, with Yoruba–Pidgin mixing; used for court records | Not public | [V S24] |
| Spitch (Nigeria) | Yoruba STT, TTS, translation and a **diacritics API** | Usage-based; figures not rendered on the page read | [V S24] |
| Lelapa AI | No Yoruba product found; InkubaLM covers Yoruba but is **CC BY-NC** | — | [V S24, S12] |
| GhanaNLP (Khaya) | No Yoruba found on the pages read | — | [V S24] |
| Lesan AI | Ethiopian languages only [I] | — | — |

**Text, tools, fonts, keyboards**

| Item | URL | What | Licence | Size / quality | Gap |
|---|---|---|---|---|---|
| Common Voice sentences | (above) | 5,410 fully marked sentences | CC0 | 57,584 words [M] | **Lexicon, few-shot style** |
| FineWeb-2 `yor_Latn` | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 | Web text | ODC-By [V-doc] | 52.4M words; 7.6% fully marked; ~19% MT spam [M] | Marked subset only |
| MADLAD-400 `yo` | https://huggingface.co/datasets/allenai/MADLAD-400 | Web text | ODC-By [I] | 52,067 clean documents [V S14] | Checks |
| Yoruba Text C3; MENYO-20k | HF / GitHub | Marked text; parallel corpus | **NC (no)** [V S14] | MENYO 20,100 pairs [V] | Evaluation only |
| OPUS en–yo | https://opus.nlpl.eu | Parallel corpora | Per corpus | Not tabulated [I] | MT checks |
| Wiktionary (kaikki) | https://kaikki.org/dictionary/Yoruba/ | Dictionary | CC BY-SA [I] | 4,877 distinct words [V S15] | Glosses, lexicon |
| Abraham (1958), CMS dictionary (1913) | — | Dictionaries | Copyright; 1913 likely public domain, older spelling [I] | — | Linguist reference |
| YorubaName.com | https://www.yorubaname.com | Names dictionary with meanings | Not read | — | `yoruba-names-and-meanings` |
| IwajuAI English-Yoruba Dictionary | https://huggingface.co/datasets/IwajuAI/English-Yoruba-Dictionary | Word list | Apache-2.0 label; provenance unchecked [V S14] | 1K–10K rows [V] | Check only |
| **Yo-ByT5** | https://github.com/lazy-monster/yo-byt5 | Diacritic restorer (ByT5-small) | **Apache-2.0 (code)** [V S32]; training data not described | DER 10.1%, CER 3.5% on YAD [V] | **Tone restorer and checker** (retrain on clean data) |
| Davlan/mT5_base_yoruba_adr | https://huggingface.co/Davlan/mT5_base_yoruba_adr | Restorer | No licence on the card; **trained on JW300 and MENYO (NC)** [V S12] | DER 43.4% in the Applied Sciences study [V S30] | Benchmark only |
| Niger-Volta yoruba-adr | https://github.com/Niger-Volta-LTI/yoruba-adr | 2018 seq2seq restorer | MIT [V S14] | Weak (DER 94.4% in the same study) [V S30] | — |
| Spitch diacritics API | https://spitch.app | Commercial restorer | Commercial | Unmeasured | **Third checker** |
| YAD benchmark | https://github.com/ajesujoba/YAD | Restoration test set from MENYO | Not stated; derived from NC data [V S14] | 3,330 test lines [V S30] | Evaluation only |
| `yotext` (PyPI) | https://pypi.org/project/yotext/ | Strips tones and underdots separately | Not read | — | Normaliser utility |
| iOS Yoruba keyboard | Apple feature availability | System keyboard | System | Listed [V S19] | Input |
| Gboard, Keyman Yoruba | — | Keyboards | Not read [I] | — | Input fallback |
| Noto Sans | https://fonts.google.com/noto | Latin with combining marks | OFL 1.1 [I] | Stacking to test | Rendering fallback |

**LLM support signals**

| Item | URL | Finding |
|---|---|---|
| IrokoBench | https://arxiv.org/abs/2406.03368 | GPT-4o Yoruba: AfriXNLI 64.5, AfriMMLU 61.2, AfriMGSM 62.0 (English 89.2, 87.4, 84.0) [V S22] |
| AfroBench | https://mcgill-nlp.github.io/AfroBench | Closed models lead; Yoruba figure not extracted [V-doc] |
| Belebele, FLORES-200 `yor_Latn` | — | Round-4 measurement [M]: FLORES chrF++ 35.5 against 24.2 (NLLB-600M); 88.8% of aligned words with exact tone marks on well-marked references; Belebele not run |
| Diacritization studies | §5 | LLMs 44.8–62.6% DER on YAD; fine-tuned restorers 10–43% [V S30–S32] |
| Artificial Analysis (Yoruba) | https://artificialanalysis.ai/models/multilingual/yoruba | Top five: Gemini 3.1 Pro Preview, Gemini 3 Pro, Gemini 3 Flash, a Claude model, a Claude model [V, secondary] |
| Community LLMs | Hugging Face | N-ATLaS (gated; 1,000-user threshold), oribai-14b-hausa-yoruba (Apache-2.0), InkubaLM (NC) [V S12, S23] |

### 7.2 Gap table

| Gap | Best available fix | Cost / effort [I] | Residual risk |
|---|---|---|---|
| **Tone marks in generated text** | Tone pipeline (§5): lexicon attestation, retrained Yo-ByT5 cross-check, Spitch API as a third opinion, second LLM, rule pass on function words; launch gate on the linguist's gold set | 8–12 days engineering + linguist gold set | Homograph errors the checks cannot see; before any pipeline about 11% of aligned words differ from FLORES reference marks [M round 4]; **true rate unknown until the gold set** |
| **Caption ASR** | Bake-off (Chirp 3, Azure LLM Speech, Deepgram `yo`, Scribe, Intron, Spitch, Omnilingual); then fine-tune Omnilingual on CC0, CC BY and (if approved) CC BY-SA sets plus African Voices (after a legal read) and reviewed captions; restorer after recognition | Bake-off 3–4 days; fine-tune 8–12 days + GPU (a few hundred dollars [I]); NaijaVoices waiver price unknown | Real-clip WER unknown; spontaneous speech harder |
| **Live / learner ASR** | Deepgram Nova-3 `yo` as `liveTarget`; else `chunked` | 1–2 days to test | Learner speech unmeasured |
| **TTS** | Eleven v3 designed voices; Spitch; own voice on WAXAL/BibleTTS/SLR86; tone test with Omnilingual and linguist rating | 3–5 days; own voice +8–12 days | Tone accuracy unknown; one vendor model; share-alike |
| **Pronunciation scoring** | Omnilingual GOP; tone as a hint | 5–8 days | Tone AUC 0.81 only |
| **Frequency list** | Restored pool transcripts and radio; CV, SLR86, ÌròyìnSpeech text for the lexicon | 5–7 days | Restoration errors in counts |
| **Lexicon and glosses** | Lexicon from clean marked sources plus Wiktionary; LLM glosses checked | 3–4 days + linguist audit of the top 3,000 | Rare words thin |
| **Unicode, input, rendering** | Normaliser, tone picker, font tests | 3–4 days | Low |
| **Content supply** | Allowlists from §3; official uploads only; own captions | 2–3 days | Captions cost; political balance |
| **Example forms in the map** | [V-att] checks done for many (map); linguist pass for the rest | Linguist time | Greeting formulas unattested in the corpora used |

### 7.3 What cannot be closed without a human expert, and the cheapest compliant option

The owner has ruled out a native or volunteer **reviewer panel**. Four things cannot be signed
off from sources and models alone:
1. **The residual tone-error rate of generated Yoruba.** Every automatic check compares models
   or corpora with each other. None can say which of two real words was meant. A gold set marked
   by an expert is the only measure.
2. **Clean test references** for ASR and the TTS tone test. FLEURS is 17.4% unmarked, so it
   cannot serve as a gold standard [M].
3. **The few-shots and the map's unattested forms**, starting with the greeting and *ẹ kú*
   formulas, which the corpora used here do not contain.
4. **A tone and naturalness rating of the chosen TTS voice.**

**Cheapest compliant option (owner decision):** a **one-off paid engagement of one professional
Yoruba linguist or certified Yoruba teacher**, contracted for a fixed scope. Sources: the
University of Ibadan's or OAU's linguistics departments, a professional translation agency, or
an established Yoruba language-technology contributor (§6).
- **Scope:**
  - a **500-sentence gold set**: Okiri-generated sentences corrected and fully marked, plus the
    80 bake-off references;
  - an audit of the top 3,000 lexicon entries;
  - 20–30 few-shot passages;
  - the map's example forms;
  - 50 TTS ratings;
  - 200 rated learner pronunciation attempts.
- **Time:** about **10–14 working days** of their time [I].
- **This is a contractor deliverable, not a standing panel.** After launch, a **quarterly
  100-sentence recalibration** keeps the gate honest. This is a small paid repeat, which the
  owner may approve or replace with learner reports alone.

**A second decision follows from the measurement.** If the pipeline misses the ≤ 2% gate on the
gold set, shared content needs **paid post-editing**: about 2,000–4,000 words a week at launch
volume [I], from a translation agency. If the owner rejects that, Yoruba shared content must
shrink to what passes the gate. That means more original creator video with restored captions
and fewer generated packs.

### 7.4 Verdict

**Full launch is feasible with work, not feasible now.**
- **Not feasible now:**
  - No route produces captions of known quality on real clips.
  - Tone-marked generation is measured only against FLORES references (88.8% of aligned words
    exact on the well-marked ones [M round 4]); whether the pipeline reaches the 2% gate is
    unknown until the gold set exists.
  - No Yoruba voice has passed a tone check.
- **Feasible with work X:** about **95–135 working days** (§8), covering:
  - the tone pipeline and the diacritic restorer;
  - the bake-off and an own Omnilingual fine-tune;
  - TTS selection with the tone test, or an own voice;
  - the lexicon and frequency list, normaliser and input;
  - the scorer and the allowlists;
  - round 4 shows the writer is usable as a base (chrF++ 35.5, +11.3 over NLLB-600M, tone marks
    kept), but not good enough to skip the tone pipeline.
- **Not feasible without Y:**
  1. **one paid linguist engagement** (§7.3), the only way to measure the tone error rate;
  2. **one data-licence decision** for the ASR fine-tune: share-alike sets, African Voices' terms
     after a legal read, or a NaijaVoices commercial waiver.

  If the tone gate fails, add paid post-editing of shared content, or accept a narrower content
  mix.
- **Compared with the earlier verdict:**
  - the ASR objection is weaker than it looked: tone-folded WER is 33%, with 828 training hours
    in a commercially usable base model;
  - the LLM objection is real but smaller than the YAD benchmark suggested, and checkable;
  - voice is the leg with the fewest options.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Owner decisions:** paid linguist (§7.3); share-alike data; African Voices legal read or NaijaVoices waiver; launch | — | — |
| 2 | **Add `yo` as a target** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script with combining marks, tone policy, span handling | 1–2 days | — |
| 3 | **Normaliser, contraction splitter, tokeniser fix**, grading fixtures | 4–5 days | 2 |
| 4 | **Tone-marked lexicon** from CV, SLR86, FLEURS (cleaned), WAXAL, BibleTTS, ÌròyìnSpeech (if licensed) and Wiktionary | 3–4 days | 3 |
| 5 | **Diacritic restorer:** retrain Yo-ByT5 on clean data; compare with the Spitch API | 4–6 days | 4 |
| 6 | **Linguist engagement:** gold set, lexicon audit, few-shots, example forms, TTS and pronunciation ratings | 10–14 days of their time, in parallel | 1, 4 |
| 7 | **Tone pipeline** (§5) and the launch-gate measurement | 6–8 days | 5, 6 |
| 8 | **ASR bake-off** (FLEURS re-marked, 40 clips, 50 learner lines; raw, tone-folded, restored) | 3–4 days | 3, 6 |
| 9 | **Own ASR fine-tune** on Omnilingual 1B | 8–12 days + GPU | 1, 8 |
| 10 | **Caption pipeline** (winner, restorer, LLM correction, English and Pidgin span tagging) | 3–4 days | 5, 8 |
| 11 | **Live route** (Deepgram `yo` test or `chunked`) in `config.ts`; Agents test calls | 2 days | 8 |
| 12 | **TTS:** Eleven v3 designed voices, Spitch, tone test; own voice if none passes | 3–5 days (+8–12 for own voice) | 6 |
| 13 | **Frequency list** (restored pool, radio) | 5–7 days | 10 |
| 14 | **Allowlists**, never-auto rules, film content tags | 2–3 days | 1 |
| 15 | **LLM setup:** tier-3 process, few-shots, function-word rules, round trip | 3–4 days | 6, 7 |
| 16 | **Input and rendering:** tone picker, font and caption tests | 2–3 days | 3 |
| 17 | **Pronunciation card** on Omnilingual (letters, ẹ/ọ, kp/gb scored; tone hints) | 5–8 days | 6, 9 |
| 18 | **Concept bundle and content:** 203 rows; A1–B1 first (132 concepts), then B2–C2 | 18–26 days authoring | 7, 15 |
| 19 | **Kiri and voices** (designed voices only) | 2 days | 11, 12 |
| 20 | **Heritage placement check** | 3 days | 18 |
| 21 | **Marketing:** accounts, first items through `social-checks`, store listing | 3–5 days | 12, 14 |
| 22 | **Launch audit:** gate re-measured; sensitivity rules checked | 2 days | all |

**Rough total:** about **95–135 working days** across parallel tracks [I]. That is more than
Somali (70–110) because of the tone pipeline and the restorer, and about the same as Amharic.
The restorer, normaliser and code-switching tagger would be shared with Igbo (also tonal with
underdots) if it launches later [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs models and languages (Yoruba in Eleven v3 and v3 Conversational; not in the v4 list): https://elevenlabs.io/docs/models ; voice library searched through the ElevenLabs connector (text search "Yoruba": 8 voices, all labelled English with a Nigerian accent; read-only, no credits) |
| S2 | ElevenLabs speech-to-text accuracy buckets (Yoruba `yor` in "Moderate", >25% to ≤50% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S3 | Deepgram models and languages (Nova-3 monolingual `yo`; not in `multi`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support (`yo-NG` for Azure LLM Speech, not fast transcription; no Yoruba TTS or pronunciation assessment): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Google Cloud Speech-to-Text supported languages (`yo-NG` on `chirp`, `chirp_2`, `chirp_3`): https://docs.cloud.google.com/speech-to-text/docs/speech-to-text-supported-languages ; Cloud TTS voice list (no Yoruba): https://docs.cloud.google.com/text-to-speech/docs/list-voices-and-types |
| S6 | Gemini TTS languages (Hausa and Igbo listed; no Yoruba): https://cloud.google.com/text-to-speech/docs/gemini-tts ; https://ai.google.dev/gemini-api/docs/speech-generation |
| S7 | Google Cloud Translation languages (`yo`): https://docs.cloud.google.com/translate/docs/languages ; S7b AWS Transcribe supported languages (no Yoruba): https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html |
| S8 | Omnilingual ASR per-language table (`yor_Latn`, 828.1 h, CER 9.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S9 | Common Voice language stats (`yo`: 9.4 h recorded, 6.6 h validated, 142 speakers, contributable): https://commonvoice.mozilla.org/api/v1/stats/languages ; sentence file: https://raw.githubusercontent.com/common-voice/common-voice/main/server/data/yo/sentence-collector.txt |
| S10 | WAXAL card and file tree (`yor_tts` only; Media Trust CC-BY-SA-4.0): https://huggingface.co/datasets/google/WaxalNLP ; OpenSLR 86: https://www.openslr.org/86/ ; BibleTTS (OpenSLR 129): https://www.openslr.org/129/ ; YECS: https://lynguallabs.org/yecs ; Lagos-NWU (search result summarising the SADiLaR record): https://repo.sadilar.org/handle/20.500.12185/431 |
| S11 | African Voices platform and terms of use (commercial products allowed with attribution): https://www.africanvoices.io , https://africanvoices.io/terms-of-use ; HF mirror metadata `Africanvoice/yoruba_african_voices` (gated); NaijaVoices card (licence and membership waiver, via search summary): https://huggingface.co/datasets/naijavoices/naijavoices-dataset |
| S12 | Hugging Face model cards and API: `CLEAR-Global/w2v-bert-2.0-yoruba_naijavoices_500h`, `Africanvoice/african_voices_yoruba_large`, `NCAIR1/Yoruba-ASR` (gated), `LyngualLabs/YorubaEnglish-CodeSwitching-TTS`, `Doctorgp1/yora-tts-v2`, `facebook/mms-tts-yor`, `Davlan/mT5_base_yoruba_adr`, `lelapa/InkubaLM-0.4B` (CC BY-NC), `mradermacher/oribai-14b-hausa-yoruba-v1-GGUF`, and model search results for "yoruba" |
| S13 | ÌròyìnSpeech: https://arxiv.org/abs/2307.16071 ; ÌròyìnSpeech Text Corpus (2026): https://arxiv.org/abs/2610.05366 |
| S14 | Hugging Face dataset search "yoruba"/"yor" (licences per card: `ajesujoba/yoruba_text_c3` CC BY-NC-4.0, `michsethowusu/yoruba-speech-text-parallel`, `IwajuAI/English-Yoruba-Dictionary`); MENYO-20k README (non-commercial): https://github.com/uds-lsv/menyo-20k_MT ; Niger-Volta `yoruba-adr` (MIT) and `yoruba-text` READMEs on GitHub; YAD README; MADLAD-400 README (`yo` 52,067 documents): https://huggingface.co/datasets/allenai/MADLAD-400 |
| S15 | kaikki.org Wiktionary extract, Yoruba (4,877 distinct words): https://kaikki.org/dictionary/Yoruba/index.html |
| S19 | Apple iOS feature availability (Yoruba keyboard): https://www.apple.com/ios/feature-availability/ |
| S20 | YouTube Help, automatic captions language list (no Yoruba): https://support.google.com/youtube/answer/6373554 |
| S22 | IrokoBench v2 (GPT-4o Yoruba scores, Tables 3, 5, 6): https://arxiv.org/html/2406.03368v2 ; Artificial Analysis Yoruba page (via search result): https://artificialanalysis.ai/models/multilingual/yoruba |
| S23 | N-ATLaS launch and licence threshold (TechCabal, via search summary): https://techcabal.com/2025/09/25/nigerian-government-awarri-launch-n-atlas/ ; https://huggingface.co/NCAIR1/N-ATLaS (gated) |
| S24 | Vendor pages: Spitch (https://spitch.app ; pricing page title "Usage-based pricing for speech, transcription, translation, and diacritics APIs", https://developers.spitch.app/pricing ; Yoruba STT and TTS per the Cencori partnership report, https://www.connectingafrica.com/ai/cencori-spitch-build-speech-ai-models-for-african-languages); Intron (https://www.intron.io); AssemblyAI (https://www.assemblyai.com/languages/yoruba); Gladia (https://www.gladia.io/product/languages/yoruba); Lelapa AI (https://lelapa.ai); GhanaNLP (https://ghananlp.org) |
| S25 | YouTube channel search results for every channel in §3.1 and §3.2 (subscriber counts read by script) |
| S26 | News and site pages read by script: BBC News Yorùbá (headlines), Global Voices ní Yorùbá, VON Yorùbá, alaroye.org (now a gambling site), YorubaName.com |
| S27 | Wikipedia, *Yoruba language* (https://en.wikipedia.org/wiki/Yoruba_language) and *Yoruba alphabet* (https://en.wikipedia.org/wiki/Yoruba_alphabet), secondary sources for speakers, dialects, the standard, orthography and tones |
| S29 | Okiri `backend/supabase/functions/_shared/config.ts` (`speak.routing.agentLanguages` includes `yo`; no `recognisers` entry; `originalsLanguages` includes `yo`), read only |
| S30 | Ayoola, J. I. and Olukanmi, P. O. (2026), "Automatic Diacritization Models for a High-Population Low-Resource African Language (Yorùbá)", *Applied Sciences* 16(12): 6195: https://www.mdpi.com/2076-3417/16/12/6195 |
| S31 | Toyin, H. O., Magdy, S. M. and Aldarmaki, H. (2026), "Are LLMs Good Text Diacritizers? An Arabic and Yoruba Case Study", LREC 2026: https://aclanthology.org/2026.lrec-1.40/ |
| S32 | Yo-ByT5 (arXiv 2610.01634): https://arxiv.org/abs/2610.01634 ; code and Apache-2.0 licence: https://github.com/lazy-monster/yo-byt5 |
| — | Repository: `docs/african-languages.md`, `docs/omnilingual-vs-mms.md` (§0, §3, §5, §7), `docs/language-opportunity-research.md` (Yoruba row, S6, S7), `docs/language-expansion.md`, `docs/launch-languages.md` (§2.2, §2.4, §4.3), `docs/non-latin-foundation.md`, `docs/languages/README.md`, `so.md`, `hi.md`, `am.md`, `docs/curriculum/yo.md`; earlier YouTube sample `ios/tools/language-readiness/results/african/youtube/yoruba.json`; per-utterance ASR outputs `ios/tools/language-readiness/omnilingual/results/raw/{omni1b,mms,omni300m}_yo_ng.json` |

**Method.** Downloads went into a session scratch folder, were treated as untrusted data and
were parsed only with `python3 -I`:
- the Common Voice sentence file, FLEURS TSVs and OpenSLR 86 line indexes;
- one FineWeb-2 parquet file, deleted after counting;
- the Omnilingual CSV, vendor pages, YouTube search pages and news pages.

**No audio and no model weights were downloaded.** The ASR re-scoring used only the
hypotheses already committed in the repository. The [M] counts:
- **Tone-marking density:** tone marks (U+0300, U+0301 after NFD) per whitespace word.
  "Essentially unmarked" means fewer than 0.1 per word; "fully marked" means at least 0.8.
- **Machine-translated share:** a named list of Spanish tech and lifestyle domains, so it is a
  lower bound.
- **Frequency list:** NFC, lower-cased, tokenised with combining marks kept inside words;
  jw.org, Biblica and Bible URLs excluded.

Nothing in the repository changed except this file and `docs/curriculum/yo.md`.
