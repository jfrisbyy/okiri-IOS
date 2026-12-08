# Language opportunity research: big languages, Jamaican Patwa, and underserved languages with real demand

**Status:** research for owner review, 8 December 2026. Nothing here changes code. It answers four
questions: which languages people learn most, whether Jamaican Patois (Patwa) belongs in Okiri,
which underserved Latin-script languages are the best early adds, and the risks of each.

**It builds on, and does not redo:**
- `launch-languages.md` (7 December 2026): Waves A–C, routing per language, Haitian Creole and
  Swahili measurements, the Duolingo counts from its course API;
- `african-languages.md` (7 December 2026): MMS and Whisper WER on 40 FLEURS utterances for 20 African
  languages, TTS coverage, YouTube sampling, England and Wales census counts for 6 languages;
- `language-expansion.md`: the readiness rubric and the 53-language scores;
- `backend/supabase/functions/_shared/config.ts`, `speak.routing.agentLanguages`: the ElevenLabs Agents
  languages Okiri confirmed on 8 December 2026 by creating test agents.

**Evidence tags.**
- **[V]** read on a primary page today (8 December 2026). The source key in brackets, for example
  **[V S6]**, points to the URL in §7. YouTube numbers are tagged **[V S28, measured]**: they were
  read from YouTube's own search pages today by the script in §8.
- **[V-doc]** a number Okiri measured or verified in an earlier study (the file is named). It was
  not re-read today.
- **[I]** inferred: my judgement, an estimate, or a figure seen only in a search snippet.

---

## 0. Summary

**1. The big languages.** On Duolingo, the top 15 courses from English are Spanish (41.9M learners),
French (22.6M), Japanese (17.7M), German (15.9M), Hindi (13.4M), Korean (11.9M), Italian (10.1M),
Chinese (9.3M), Russian (8.1M), Arabic (6.5M), Portuguese (4.7M), Turkish (4.0M), Dutch (2.7M),
Greek (2.5M) and Polish (2.2M) [V S1]. The global top 10 for October 2024 to September 2025 was
English, Spanish, French, Japanese, German, Korean, Italian, Chinese, Portuguese and Hindi [V S2].
Spanish is number one in the US [V S2].
- **Duolingo, Q3 2026:** 64.9M DAUs (+29% year on year), 153.1M MAUs (+13%), 13.1M paid subscribers
  [V S4].
- **Market:** the online language-learning market was USD 22.1B in 2024, forecast at USD 54.8B in
  2030 (16.6% CAGR). Self-learning apps held 64.2% of revenue [V S5], which implies about
  USD 14B for apps [I].

Every Latin-script language in the top 15 (es, fr, de, it, pt, tr, nl, pl, plus en as a target) is
already in Waves A–C. The other seven (ja, hi, ko, zh, ru, ar, el) are excluded by the script
constraint. **Keep the current waves.**

**2. Jamaican Patwa: yes, as a labelled beta, and it is the strongest marketing language in this study.**
- **Demand.** Ethnologue counts 3.2M native speakers [V S13]. There are 1.23M people of Jamaican
  ancestry in the US [V S12], 249,070 in Canada [V S11], and 142,154 Jamaica-born plus 622,391
  Black Caribbean residents in England and Wales [V S8, S9].
- **Competition.** Duolingo [V S1], Pimsleur [V S21], Mango [V S24], Drops [V S23], uTalk [V S25]
  and Babbel [V S22] all lack it. Only small indie apps exist [I].
- **Content.** YouTube's first page for "learn jamaican patois" has a median of 171,000 views,
  close to "learn spanish" at 194,000 [V S28, measured]. Dancehall videos from 2026 reach
  12–23M views [V S28, measured].
- **Speech.** No vendor lists the language. Meta's MMS has a `jam` adapter (CC-BY-NC) [V S15].
  **Meta's Apache-2.0 Omnilingual ASR covers `jam_Latn`**, with a published CER of 0.7 on
  50.8 training hours [V S16]. That test set is very likely read Bible speech [I], so the figure
  flatters real use.
- **Voices.** ElevenLabs has no Patwa language, but its library has **22 Jamaican-accent English
  voices**, some described as speaking "natural patois" [V S19].
- **Spelling and framing.** The verdict depends on getting the spelling policy right (informal
  spelling shown, JLU spelling accepted) and on respectful framing.

**3. Top underserved early adds, in order.** These have real demand, weak competition, rich content
and feasible speech.

| # | Language | One-line reason |
|---|---|---|
| 1 | **Tagalog / Filipino** | The biggest unserved heritage language in the US (1.72M home speakers [V S6]; 4.44M Filipino Americans [V S10]). **Duolingo teaches no Tagalog course**, only English for Tagalog speakers [V S1]. Every speech vendor covers it, including ElevenLabs Agents [V S17, S18, S20]. |
| 2 | **Jamaican Patwa** (beta) | No serious competitor; heavy cultural pull (dancehall, comedy, UK slang); open ASR exists; the best viral-clip language [V S1, S16, S28]. |
| 3 | **Somali** | 156,200 US and 62,240 England and Wales home speakers (176,000 Somali or Somalilander by ethnicity) [V S6, S7, S8]. No Duolingo course. ElevenLabs TTS and Agents both work [V S17, S20]. |
| 4 | **Twi (Akan)** | 141,000 US speakers; 19,757 E&W speakers plus 112,866 Ghanaians [V S6, S7, S8]. Only Pimsleur teaches it [V S21]. Afrobeats, highlife and Kumawood content. Omnilingual CER 2.5 [V S16]. No vendor voice, so an own voice is needed (CC-BY WAXAL data) [V-doc african]. |
| 5 | **Nigerian Pidgin (Naija)** (new candidate) | 116M L2 speakers [V S29]. Afrobeats and skit culture, and BBC News Pidgin since 2017 [V S29]. No app course found [I]. Omnilingual CER 4.6 [V S16]. Like Patwa, it is English-based, so it is a gentle first step. |
| 6 | **Catalan** | Duolingo teaches it only from Spanish (1.15M learners) [V S1]. Speech is Tier 1 everywhere (Scribe "Excellent", ElevenLabs v4, Agents) [V S17, S18, S20]. A configuration-only add for English and French natives. |
| 7 | **Cape Verdean Creole (Kriolu)** | Funaná and kizomba music pull (first-page median 513,000 views) [V S28, measured]. 27,450 US speakers [V S6]. No app teaches it [V S21, S25]. Scribe lists it [V S18]. MMS gave 16.6% WER [V-doc african], Omnilingual CER 3.6 [V S16]. |
| 8 | **Cebuano (Bisaya)** | 20M L1 speakers [V S26]. Very large vlog scene (median 388,000 views) [V S28, measured]. ElevenLabs v4 has a Cebuano voice [V S17]. Rides on the Tagalog pipeline. |

**Watch list.** **Yoruba** (re-test it: Omnilingual's published CER is 9.0, against our MMS CER of
17.8 [V S16; V-doc african]), **Samoan**, **Māori**, **Malay**, **Igbo** and **Hausa**.

**A finding that cuts across every language.** **Omnilingual ASR** (Meta, Apache-2.0, 1,600+
languages, 1,668 language ids) [V S16] covers almost every candidate here, including `jam`,
`pcm`, `fil`/`tgl`, `aka`, `kea`, `smo`, `mri` and `yor`. Two consequences:
1. It may be the **commercially usable replacement for MMS** (MMS is CC-BY-NC [V S15]), which
   `african-languages.md` §5.1 left open.
2. Its published CERs come from Meta's own test sets. Okiri must re-run them on its fixed samples
   (LX-2) before relying on them.

---

## 1. The biggest languages people learn

### 1.1 Duolingo: learners per course

`num_learners` from Duolingo's public course-list API, read today [V S1]. The field is not defined
publicly; it behaves like cumulative learners, not active ones [I]. The API also has an
"English from English" row (30.3M), which is a course for learners of English, not a demand signal
from English speakers; it is excluded below [I].

| # | From English (US, UK and other English-speaking learners) | Learners | All source languages combined | Learners | Latin script? |
|---|---|---|---|---|---|
| 1 | Spanish | 41,854,192 | English (as a target) | 299,480,456 | yes |
| 2 | French | 22,553,809 | Spanish | 73,884,630 | yes |
| 3 | Japanese | 17,697,714 | French | 50,633,428 | no |
| 4 | German | 15,860,407 | Japanese | 48,349,806 | yes (de) |
| 5 | Hindi | 13,448,162 | German | 37,951,577 | no |
| 6 | Korean | 11,874,400 | Korean | 37,780,827 | no |
| 7 | Italian | 10,079,851 | Italian | 29,513,943 | yes |
| 8 | Chinese (Simplified) | 9,330,971 | Chinese (Simplified) | 25,168,857 | no |
| 9 | Russian | 8,068,776 | Portuguese | 17,197,138 | no |
| 10 | Arabic | 6,520,357 | Hindi | 13,448,162 | no |
| 11 | Portuguese | 4,661,153 | Russian | 11,428,010 | yes |
| 12 | Turkish | 3,989,068 | Cantonese (from Chinese) | 9,264,900 | yes |
| 13 | Dutch | 2,700,153 | Arabic | 6,520,357 | yes |
| 14 | Greek | 2,547,176 | Turkish | 3,989,068 | no |
| 15 | Polish | 2,159,139 | Dutch | 2,700,153 | yes |

The "Latin script?" column refers to the from-English language in that row.

The next ten from English: Swedish 1.90M, Vietnamese 1.81M, Latin 1.79M, Norwegian 1.64M,
**Irish 1.50M**, Hebrew 1.30M, Indonesian 1.27M, High Valyrian 1.10M, Ukrainian 0.95M,
Finnish 0.93M [V S1].

**Long-tail and heritage courses on Duolingo (from English)** [V S1]:

| Language | Learners |
|---|---|
| Zulu | 720,621 |
| Hawaiian | 700,508 |
| Swahili | 658,715 |
| Welsh | 609,819 |
| Scottish Gaelic | 547,086 |
| Haitian Creole | 446,582 |
| Navajo | 281,680 |
| Yiddish | 280,841 |

Catalan (1,148,914) and Guarani (62,614) are taught **only from Spanish** [V S1].

**What the long tail shows** [I]: Hawaiian has about 300 native speakers [V S26] yet drew 700,000
Duolingo learners. A cultural pull and a heritage community are enough for a six-figure learner
base; a large native population is not required. This is the argument for Patwa and the Pacific
languages.

**Duolingo has 44 target languages across 313 courses and 45 source languages** [V S1].
Tagalog and Malay are source languages only, so Duolingo serves English *for* their speakers and
teaches neither to anyone [V S1].

### 1.2 Duolingo's own rankings

- **Global, 2025 report** (1 October 2024 to 30 September 2025, published 1 December 2025)
  [V S2]:
  - top 10: English, Spanish, French, Japanese, German, Korean, Italian, Chinese, Portuguese,
    Hindi;
  - English is number one in 154 countries;
  - Chinese, Korean and Portuguese are the fastest growing.
- **2024 report:** English, Spanish, French, German, Japanese, Italian, Korean, Chinese, Portuguese,
  Hindi [V S3].
- **US:** neither report publishes a US top 10. Both show Spanish as the most-studied language in
  the US, and the 2025 report names Chinese as the second-fastest-growing language there [V S2, S3].
  The best US proxy is the from-English column above (English-speaking learners, mostly US [I]).

### 1.3 Duolingo's scale (latest)

| Metric | Q3 2026 (quarter to 30 September 2026; webcast 3 November 2026) | Source |
|---|---|---|
| DAUs | **64.9M**, +29% year on year (50.5M) | [V S4] |
| MAUs | **153.1M**, +13% year on year (135.3M) | [V S4] |
| Paid subscribers | 13.1M, +14% | [V S4] |
| Revenue | USD 309.0M, +14% | [V S4] |
| FY 2026 guidance | Revenue USD 1,221M, bookings USD 1,296M | [V S4] |
| AI conversation | "Video Call", AI conversation practice, in Super; Duolingo Max is being phased out | [V S4] |

### 1.4 Market size

- **Online language learning** (Grand View Research) [V S5]:
  - USD 22.1B in 2024, forecast USD 54.8B in 2030, 16.6% CAGR for 2025–2030;
  - self-learning apps held 64.2% of 2024 revenue, which implies about USD 14.2B for apps [I];
  - North America held 36.0%.
- **"Language learning apps" alone:** other analysts estimate 2025 at USD 5.9–13.3B
  (Meticulous, Market Research Future, MarketIntelo, Stratistics). These figures come from search
  snippets and were not read [I]. Their scopes differ too much to compare.
- **For scale:** Duolingo's FY 2026 revenue guidance of USD 1.22B [V S4] is about a tenth of the
  apps estimate [I].

### 1.5 The US home-language view (heritage demand)

US Census Bureau, American Community Survey 2017–2021, detailed languages spoken at home by people
aged 5 and over (500+ languages; released June 2025) [V S6]:

| Language | Speakers |
|---|---|
| Spanish and related | 41.16M |
| Chinese | 3.46M |
| **Tagalog (incl. Filipino)** | **1.72M** |
| Vietnamese (reported with other Austro-Asiatic) | 1.53M |
| Arabic | 1.31M |
| French | 1.19M |
| Korean | 1.09M |
| Russian | 0.98M |
| Hindi | 0.88M |
| German | 0.87M |
| Portuguese | 0.87M |
| **Haitian** | **0.87M** |

These are the heritage markets. Tagalog is the third-largest home language in the US and the only
one in this list with **no Duolingo course** [V S1, S6].

---

## 2. Jamaican Patois (Patwa) as a target language

### 2.1 Speakers and diaspora

| Measure | Figure | Tag |
|---|---|---|
| Native speakers | **3.2M** (Ethnologue 18th ed., 2015, cited 2000–2001; dated) | [V S13] |
| ISO 639-3 / Glottolog | `jam` / `jama1262` | [V S13] |
| **US**: people of Jamaican ancestry | **1,234,336** (ACS 2022 1-year, table B04006, as cited by Wikipedia) | [V S12] |
| US: largest states (2020) | New York 284,228; Florida 254,148; New Jersey 61,949; Georgia 60,091; Connecticut 52,815 | [V S12] |
| US: speak "Jamaican Creole English" at home | **72,000** (2017–2021) | [V S6] |
| US: Jamaica-born | about 817,000 (ACS 2023, via a Boston planning report) | [I] |
| **UK** (England and Wales 2021): born in Jamaica | **142,154** | [V S9] |
| UK: Black Caribbean ethnicity | **622,391**, plus 513,042 Mixed White and Black Caribbean | [V S8] |
| UK: main language "English-based Caribbean Creole" | **145** | [V S7] |
| **Canada**: Jamaican ancestry (2021) | **249,070**, over half second or third generation | [V S11] |
| Language influence | Patwa has heavily shaped Multicultural London English; large communities in London, Birmingham, Manchester, Nottingham, Toronto, South Florida, New York, Hartford and Washington DC | [V S13] |

**Read the census language rows as a floor, not a size.** Diaspora Jamaicans overwhelmingly report
"English" as their language (the UK main-language count is 145 against 142,154 Jamaica-born) [V S7,
S9]. The heritage audience is the ancestry population: about 1.2M in the US, about 0.6–1.1M
Caribbean-heritage people in England and Wales, and 0.25M in Canada [V S8, S11, S12]. Many of them
understand some Patwa and speak little [I].

### 2.2 Learner-demand signals

- **Duolingo:** no Patwa course and none announced. It is absent from the 44 target languages
  [V S1]. A search found no Duolingo petition either [I].
- **Big apps:** absent from Pimsleur [V S21], Mango [V S24], Drops [V S23], uTalk's 150+ [V S25],
  Babbel [V S22], Busuu and Mondly [I].
- **Small apps and courses** (from store listings in search results, not opened [I]):
  - "Learn Jamaican" (iOS; ad-supported phrasebook and quiz, mixed reviews);
  - JamrAAk (Android, 5,000+ installs);
  - DuoTing (iOS phrases, unrelated to Duolingo);
  - "Learn Jamaican Patois - Patwa" (Android, January 2026, few installs);
  - Udemy beginner courses; the jamaicanpatwah.com paid guide; Talkpal blog posts.

  None is a serious course.
- **Google Translate** added Jamaican Patois in its 110-language expansion of 27 June 2024
  [V S14]. Machine translation therefore exists for glosses and cross-checks.
- **YouTube learner interest:** first-page view medians [V S28, measured]:

  | Query | Median views | Note |
  |---|---|---|
  | "learn jamaican patois" | **171,224** | top video 9.4M: Xiaomanyc, "White Boy Speaks Jamaican Language, Shocks Jamaicans" |
  | "learn spanish" | 193,592 | |
  | "learn tagalog" | 133,019 | |
  | "learn haitian creole" | 58,716 | |
  | "learn swahili" | 10,100 | |

  Patwa learner channels exist: Jamaican Patwah (394,000 views on Phrases Part 1), Chat Patwah,
  Shan's Patwa Academy, RomonWrites [V S28, measured]. First-page medians are noisy (one query,
  one day, ranking favours viral videos); read them as ranks [I].
- **Google Trends:** not available. The Trends API answered HTTP 429 (rate limited) from this
  session, and further retries were not permitted. See §8.

### 2.3 Orthography

- **Two systems in use** [V S13]:
  - **Cassidy/JLU** (Cassidy and Le Page, standardised by the Jamaican Language Unit at UWI Mona
    from 2002) is phonemic: one letter or digraph per sound, long vowels doubled, nasal vowels
    written with *-hn* (*kyaahn* "can't"). It is used by linguists, the JLU and the 2012 *Di
    Jamiekan Nyuu Testiment*.
  - **Informal, English-based spelling** follows Louise "Miss Lou" Bennett's tradition. It is what
    most Jamaicans write, and what learners meet in lyrics, captions, comments and memes.
- **Examples** [I]:

  | Informal | JLU | Meaning |
  |---|---|---|
  | *Wah gwan* | *Wa gwaan* | what's up |
  | *pickney* | *pikni* | child |
  | *nyam* | *nyam* | eat |
  | *cyaan* | *kyaahn* | can't |
  | *mi deh yah* | *mi de ya* | I'm here |

**What this means for the app** [I]:
1. **Show informal spelling by default**, because that is what the feed's lyrics, captions and
   comments use. Offer **JLU as a pronunciation layer** (a toggle, or the pronunciation card),
   because JLU is phonemic and maps one-to-one to sounds.
2. **The grader accepts both.** It needs a normalisation table (informal ↔ JLU ↔ English
   cognate), the same shape as the Haitian Creole variant-spelling plug-in.
3. **ASR output is JLU-like.** MMS and Omnilingual `jam` were almost certainly trained on the JLU
   Bible audio, so their output needs a JLU → informal conversion before display.
4. **Teach the continuum explicitly.** Patwa runs from deep (basilect) to English-like (mesolect,
   acrolect). The course should teach the everyday mesolect and mark deeper forms, the way Okiri
   plans Sheng for Swahili.
5. **Code-switching is constant.** Patwa and Jamaican English alternate within sentences. The LLM
   span detector (`launch-languages.md` §2.5) must treat English as the native side. The same
   lexifier problem as French ↔ Haitian Creole applies: function words (*mi*, *dem*, *a* as
   progressive, *neva*, *fi*, *weh*) are the signal, not vocabulary.

### 2.4 Content availability

- **Music: very high.**
  - "dancehall 2026" first page: Vybz Kartel and Shenseea, "Panic" (22.7M views); Shenseea, Vybz
    Kartel and Rvssian, "Talk To Me Nuh" (21.7M); Masicka, "Boasty" (12.5M); median 176,000
    [V S28, measured].
  - Reggae's back catalogue (Bob Marley, Chronixx, Protoje, Koffee) [I].
  - Dancehall has a global audience; a "Kenyan street vibes" dancehall mix appears on the same
    page [V S28, measured].
- **Comedy and viral: very high.** "jamaican patois comedy skit": median 265,000; Trabass TV 4.5M;
  Oliver Samuels compilations; *The Big Narstie Show* (UK) with celebrities attempting the accent
  [V S28, measured].
- **News: low in Patwa.** TVJ and the Gleaner publish in Jamaican English. The "tvj news jamaica"
  first page is one channel with a median of 19,572 views [V S28, measured]. Patwa appears in
  talk radio, vox pops, interviews and call-ins, not in headlines [I].
- **Political:** the People's National Party released an audio version of its 2025 election
  manifesto in Patois [V S13].
- **Podcasts and reasoning shows:** thin in search ("patwa reasoning podcast" returned only 5
  results) [V S28, measured].

**Fit with Okiri's feed** [I]: music and comedy carry the feed; "news" cards should be news-talk
clips (interviews, vox pops), plus Okiri's own simple Patwa retellings of Jamaican English news
(the `social-news` skill's `source_language: en` mode).

### 2.5 Cultural sensitivity

**Risks** [I unless stated]:
- **Caricature.** Search results mix respectful teaching with "badman", "Rasta" and accent-mocking
  sketches (for example "Jamaican Badman", "Jamaicans Talk Backwards") [V S28, measured]. The
  ElevenLabs library includes a voice sold as "Authentic Jamaican Gangster ... Rasta ... Yardie"
  [V S19]. Okiri must not use such voices or stock tropes (ganja, guns, "no problem mon", lazy
  island clichés).
- **Status.** Patwa has long been stigmatised as "broken English"; it has no official status, and
  there is an active rights and recognition debate [V S13]. Frame it as **a language** with its own
  grammar, not as slang or an accent. Use its own name, **Patwa** (or Jamaican, *Jamiekan*),
  alongside "Jamaican Patois".
- **Lyrics.** Some dancehall lyrics are violent, explicit ("slackness") or, in older catalogue,
  homophobic. Song cards need the content filter Okiri already applies, and the song selection
  should show breadth (reggae, gospel, conscious dancehall, Afrobeats crossovers).
- **Who speaks for it.** Use Jamaican voices, creators and reviewers, credited. Volunteer heritage
  reviewers, as `launch-languages.md` §4.3 proposes, plus Jamaican creator partnerships for the
  marketing pipeline (the Xiaomanyc-style "foreigner speaks Patwa" format works only when
  Jamaicans are delighted, not mocked).
- **Heritage learners' feelings.** Diaspora teens and adults who "understand but don't speak" are
  the core audience. Kiri's tone must never correct them like foreigners. Offer a
  heritage-learner mode (skip basics, focus on speaking confidence).

### 2.6 Speech technology

| Capability | Status | Tag |
|---|---|---|
| ElevenLabs TTS (v4, v3, v2, Flash) | **Not listed** as a language | [V S17] |
| ElevenLabs voice library | **22 Jamaican-accent English voices** (`accent: en-jamaican`), several described as speaking "natural patois" (for example Uncle Rio, Andre, Annakay, Paulette) | [V S19] |
| ElevenLabs Scribe (STT) | **Not listed** | [V S18] |
| ElevenLabs Agents | Not in Okiri's accepted list. Not tested; the language is not in ElevenLabs' lists, so an agent would run as English with a Jamaican voice | [V S20; I] |
| MMS-1b-all | **`jam` adapter exists** (1,198 adapters; CC-BY-NC) | [V S15] |
| **Omnilingual ASR** (Meta, Apache-2.0) | **`jam_Latn` supported**; published CER **0.7** with 50.8 training hours | [V S16] |
| Google Translate | Supported since June 2024 | [V S14] |
| Deepgram, Azure, Google STT | Not checked today; none was listed in the earlier vendor reads, which focused on sw and ht | [I] |

**Reading the ASR numbers** [I]: a 0.7 CER for a language with 50 training hours almost certainly
reflects a read Bible test set, the domain the training data came from. Real Patwa on YouTube is
fast, code-switched with English, and spelled informally. Before shipping, Okiri should:
1. **Measure on real speech.** Record or collect 40 short real-speech clips (interviews, vox pops)
   with human transcripts in informal spelling. Score MMS `jam`, Omnilingual `jam`, and English
   ASR (Scribe or Deepgram `en`) as a baseline. English ASR may already transcribe mesolectal
   Patwa partly, as English words.
2. **TTS.** Test two or three of the Jamaican-accent ElevenLabs voices reading informal Patwa
   spelling with the English model, rated by Jamaican volunteers. An English-lexified creole read
   by an English model with a Jamaican voice may be acceptable at the mesolectal end and poor in
   deep Patwa (*mi nuh biliiv*, *a fi im*). If it fails, make an own voice from a recorded
   speaker.
3. **Kiri live calls.** Run as English Agents with a Patwa system prompt and a Jamaican voice, plus
   the chunked recogniser for transcripts (as Haitian Creole and Lingala do).

### 2.7 Verdict on Patwa

**Add it as a labelled beta, after Haitian Creole's own-model pipeline (LX-9, LX-10) exists.**
Market it from day one. [I]

- **Demand: 4/5.** A real heritage and cultural audience of about 2M+ ancestry across the US, UK
  and Canada; global music pull; learner videos at Spanish-like view levels; Duolingo's
  Hawaiian-style proof that cultural pull alone produces large course numbers.
- **Opportunity: 5/5.** No competent competitor exists anywhere. "If you want to learn Patwa,
  Okiri is the way" is literally true on day one.
- **Build order:**
  1. listening and understanding first (song, viral and understand cards with JLU and informal
     captions);
  2. Kiri text chat;
  3. speaking and voice calls after the real-speech ASR and TTS tests in §2.6 pass.
- **Conditions:** informal and JLU dual spelling; Jamaican reviewers; the caricature guardrails in
  §2.5.

---

## 3. Underserved Latin-script languages with real demand

### 3.1 How to read the tables

- **L1:** native speakers, from the language's Wikipedia infobox (which cites Ethnologue or a
  census) [V S26]; for the African languages from `african-languages.md` [V-doc african], except
  Somali, re-read today.
- **US:** ACS 2017–2021 home speakers aged 5+ [V S6]. "n/l" means not listed separately.
- **UK:** England and Wales Census 2021 main language [V S7], with ethnicity [V S8] or birthplace
  [V S9] where the main-language count understates the heritage population. Scotland and Northern
  Ireland are not included.
- **Duolingo:** learners from English [V S1]. "absent" means not among the 44 target languages.
- **Other apps** (abbreviations):

  | Code | App | Tag |
  |---|---|---|
  | P | Pimsleur | [V S21] |
  | D | Drops | [V S23] |
  | Mg | Mango | [V S24] |
  | U | uTalk | [V S25] |
  | B | Babbel | [V S22] |
  | Mo | Mondly | [I], site blocked; Wikipedia's list via search |

  "U only" means only uTalk's phrase-level course (uTalk teaches 150+ languages at phrase level
  [V S25]).
- **Content:**
  - high, med or low, from YouTube first-page sampling today [V S28, measured] or in
    `african-languages.md` [V-doc african], plus known media [I];
  - "med (music)" means music-rich but news-poor.
- **Speech:**
  - TTS = ElevenLabs v4 or v3 [V S17];
  - Scribe = ElevenLabs STT bucket [V S18];
  - Agents = accepted in Okiri's test of 8 December 2026 [V S20];
  - MMS WER = Okiri's 40-utterance FLEURS measurement [V-doc african];
  - Omni CER = Meta's published Omnilingual ASR CER [V S16];
  - **Feasibility** [I]: **High** = vendor TTS and ASR (and usually Agents); **Med** = vendor TTS or
    good open ASR, own work on the other leg; **Low** = no TTS and weak or no ASR.
- **D** = demand, **O** = opportunity for Okiri, both 1–5 [I]. Opportunity weighs demand, gaps in
  the big apps, content for the feed, and speech feasibility.

### 3.2 Asia and the Pacific

| Language | L1 | US | UK (E&W) | Duolingo | Other apps | Content | Speech | D | O | Reason |
|---|---|---|---|---|---|---|---|---|---|---|
| **Tagalog / Filipino** | 33M (+54M L2) [V S27] | **1,723,000** [V S6]; 4,436,992 Filipino Americans [V S10] | 60,899; Filipino ethnicity 162,138 [V S7, S8] | **absent** (source language only) [V S1] | P, D, Mg (1 unit), U, Mo | **High**: "pinoy vlog tagalog" median 517,961; "learn tagalog" 133,019 [V S28, measured]; ABS-CBN, GMA, OPM [I] | **High**: TTS v4, v3, v2 (Filipino); Scribe High; Agents ✓; Omni CER 1.6 | 5 | **5** | Biggest unserved heritage market in the US; full vendor stack; Taglish is authentic and Okiri's span detection handles it |
| Cebuano (Bisaya) | 20M [V S26] | 53,970 [V S6] | n/l | absent | U only | **High**: "bisaya vlog" median 388,043 [V S28, measured] | **Med–High**: TTS v4, v3 ✓; Scribe listed, no bucket; Omni 2.0; MMS adapter | 2 | 3 | Huge creator scene and a vendor voice; small diaspora; learners are partners and expats in Visayas and Mindanao [I] |
| Ilocano | 8.7M [V S26] | 92,620 [V S6] | n/l | absent | U only | Med: songs strong (median 1.8M) [V S28, measured] | **Low–Med**: no ElevenLabs; Omni 0.3; MMS adapter | 2 | 2 | Hawaii heritage niche; needs an own voice |
| Hmong (RPA) | 4.5M (2015) [V S26] | 235,700 [V S6] | n/l | absent | none (Mango teaches English *for* Hmong speakers only) [V S24] | Low–med: "hmong movie" 19,736; "hmong news" 3,770 [V S28, measured] | **Low**: no ElevenLabs, no MMS adapter, **not in Omnilingual** [V S15, S16, S17]; tones written as final letters | 3 | 2 | Strong US heritage need, but no speech base at all |
| Vietnamese | 86M [V S27] | about 1.53M [V S6] | 18,518 [V S7] | 1,810,948 | P, Mo, D, Mg, U | High [I] | High: TTS v4; Scribe Excellent; Agents ✓ | 4 | 2 | Already Wave C; served, but by courses widely seen as thin [I] |
| Indonesian | 78M (+177M L2) [V S27] | 75,360 [V S6] | n/l | 1,267,845 | B, P, Mo, D, Mg, U | High: "berita hari ini" median 105,225 [V S28, measured] | High | 3 | 2 | Already Wave C |
| Malay | about 90M (incl. varieties) [V S26] | 14,840 [V S6] | 8,014 [V S7] | **absent** (source only) [V S1] | Mg, U | High: "berita terkini malaysia" median 74,669 [V S28, measured] | High: TTS v4, v3, v2; Scribe Excellent; Agents not tested; Omni 1.4 | 2 | 3 | Configuration add on top of Indonesian; Malaysia and Singapore expats |
| Samoan | 430,000 [V S26] | 56,500 [V S6] | in "Oceanic" 1,722 [V S7] | absent | D, U | **Med–high (music)**: "samoan song" median 672,712 [V S28, measured] | **Low–Med**: no ElevenLabs; Omni 1.5; MMS adapter | 2 | 3 | Strong music and heritage pull (US, NZ); needs an own voice |
| Tongan | 187,000 [V S26] | 25,660 [V S6] | in "Oceanic" | absent | none [V S23, S25] | Med (music): "tongan song" median 362,986 [V S28, measured] | **Low**: no ElevenLabs, **no MMS adapter, not in Omnilingual** [V S15, S16] | 2 | 1 | No speech base |
| Māori | 50,000 fluent; 186,000 with some knowledge (2018) [V S26] | n/l | in "Oceanic" | **absent** | D, U, local NZ apps [I] | Med: "learn te reo maori" median 93,240 [V S28, measured] | **Med–High**: TTS v4, v3; Scribe Good; Omni 6.7 | 3 | 3 | Notable Duolingo gap and strong NZ revival, but Māori data-sovereignty expectations (for example Te Hiku Media's licence) need a partnership first [I] |
| Hawaiian | about 300 native; 22–24k L2 [V S26] | 32,730 [V S6] | n/l | **700,508** | D, Mg, U | Low–med [V S28, measured] | Low: no ElevenLabs; Omni 5.4 on 3.7 h | 3 | 1 | Duolingo, Drops and Mango already serve it; little native content |

### 3.3 Africa

| Language | L1 | US | UK (E&W) | Duolingo | Other apps | Content | Speech | D | O | Reason |
|---|---|---|---|---|---|---|---|---|---|---|
| **Somali** | 23.8M [V S26] | **156,200** [V S6] | **62,240**; ethnicity 150,649 Somali + 25,446 Somalilander; born in Somalia 108,921 [V S7, S8, S9] | absent | U (Mango teaches English *for* Somali speakers only) | Med–high: first-page median 157,000 [V-doc african] | **Med–High**: TTS v4, v3; Azure voices [V-doc]; Scribe Moderate; Agents ✓; MMS 42.4% WER; Omni 6.1 | 4 | **4** | Largest African heritage group in the UK, large in the US (Minnesota, Ohio) [I]; vendor voice and Agents |
| **Twi / Akan** | 8.9M [V S26] | **141,000** (Twi 115,000) [V S6] | 19,757; Ghanaian 112,866; born in Ghana 132,577 [V S7, S8, S9] | absent | P (Twi) | **High**: Kumawood "twi movie" median 148,619 [V S28, measured]; first-page median 34,263 [V-doc african]; highlife, hiplife, Afrobeats [I] | **Med**: no ElevenLabs TTS or Scribe; Omni `aka` 2.5, `twi` 11.9; MMS `aka`; WAXAL CC-BY 4.0 TTS data [V-doc african] | 4 | **4** | Big UK and US heritage base, only Pimsleur, music-rich; speech needs an own voice |
| **Nigerian Pidgin (Naija)** | 4.65M L1, **116M L2** [V S29] | n/l | n/l; Nigerian ethnicity 271,390 [V S8] | absent | none found [I] | **High**: "naija pidgin comedy skit" median 174,222; BBC News Pidgin (2017) [V S28, measured; V S29] | **Med**: no ElevenLabs; Omni 4.6; MMS `pcm` adapter | 3 | **4** | English-based like Patwa; Afrobeats fans and diaspora kids; no competitor; spelling still settling (NLA guide) [V S29] |
| Yoruba (deferred) | 48M [V-doc african] | **166,000** [V S6] | 9,942 [V S7] | absent | D, U | Med [V-doc] | **Med**: TTS v3; Agents ✓; Scribe Moderate; MMS 53.8% WER (CER 17.8); **Omni CER 9.0** | 4 | 3 | Strong demand; re-test with Omnilingual, which may unblock it |
| Igbo | 34M [V-doc] | 104,300 [V S6] | 11,074 [V S7] | absent | D, Mg, U | Low–med (7,425) [V-doc] | **Low–Med**: no ElevenLabs TTS; **Agents rejected** [V S20]; Scribe Moderate; MMS 39%; Omni 9.1 | 4 | 3 | Heritage demand high; speech weakest of the Nigerian three |
| Hausa | 58M (+36M L2) [V S27] | Chadic 12,470 [V S6] | in "other Nigerian" 4,435 [V S7] | absent | U | Med (Kannywood) [I] | **High**: TTS v4, v3; Scribe Good; Agents ✓; MMS 24.7%; Omni 3.5 | 3 | 3 | Huge speaker base; learner demand mainly NGO and business [I] |
| Zulu | 12M [V-doc] | 4,412 [V S6] | n/l | **720,621** | U | Med–high (72,744) [V-doc] | Med: TTS v4; Agents ✓; MMS 33.3%; Omni 17.9 | 3 | 2 | Duolingo present |
| Xhosa | 8M [V-doc] | 671 [V S6] | n/l | absent | U | Med (58,717) [V-doc]; "learn xhosa" median 101,755 [V S28, measured] (click-consonant curiosity) | Low: no ElevenLabs TTS; Scribe Moderate; MMS 38.5%; Omni 4.9 | 2 | 2 | Viral clicks, little diaspora, no voice |
| Shona | 9.6M [V-doc] | 11,930 [V S6] | 10,773; Zimbabwean 43,529; born in Zimbabwe 124,146 [V S7, S8, S9] | absent | U | Low–med (11,431) [V-doc] | Med: TTS v4; Scribe Moderate; MMS 22.5%; Omni 1.9 | 2 | 3 | Real UK diaspora, decent speech |
| Kinyarwanda | 15M [V-doc] | 17,400 [V S6] | in "other African" | absent | U | Med (11,187) [V-doc] | Med: no ElevenLabs; Omni 4.4 on **4,234 h**; MMS adapter | 2 | 2 | Open ASR is excellent; demand small |
| Kirundi | 13M [V S26] | 9,233 [V S6] | n/l | absent | U | Low–med: "amakuru y'uburundi" 17,511 [V S28, measured] | Med: Omni 1.0; MMS adapter | 1 | 2 | Mutually intelligible with Kinyarwanda [V S26]: one course with a variety toggle |
| Malagasy | 25M [V-doc] | 1,883 [V S6] | n/l | absent | U | Low–med [V-doc] | Low–Med: no ElevenLabs; Omni `mlg` 2.3 | 1 | 1 | Little diaspora demand outside France [I] |
| Luganda | 5.6M [V-doc] | 12,150 [V S6] | 2,148 [V S7] | absent | U | Low–med [V-doc] | Med: TTS v4; Scribe Moderate; MMS 38.4%; Omni 4.2 | 2 | 2 | Small |
| Oromo (Qubee, Latin) | 45.5M [V-doc] | 20,000 [V S6] | n/l | absent | U | Med (26,813) [V-doc] | Low: no ElevenLabs; MMS 64.7%; Omni 7.8 | 2 | 2 | Large population, weak speech |
| Wolof | 8.2M [V-doc] | 23,920 [V S6] | n/l | absent | U | Med (28,845) [V-doc] | Med: TTS v4; Agents ✓; Scribe Moderate; MMS 40.1%; Omni 11.1 | 2 | 2 | Senegal travel and music; small diaspora |
| Fula / Pulaar | 37M [V-doc] | 19,450 [V S6] | n/l | absent | none | Low [V-doc] | Med–Low: TTS v4 (Pulaar); MMS 46.4%; Omni `ful` 7.4, `fuc` 32.2 | 2 | 1 | Dialect fragmentation |
| Bambara | 4.2M (+10M L2) [V-doc] | 3,057 [V S6] | n/l | absent | none | Low–med [V-doc] | Low–Med: no ElevenLabs; Omni 1.0 | 1 | 1 | Small |
| Ewe | 5M [V-doc] | 14,450 [V S6] | n/l | absent | none | Low–med [V-doc] | Low–Med: no ElevenLabs; Omni 1.0; WAXAL CC-BY TTS data | 1 | 1 | Small |
| Fon | about 2M [I] | n/l | n/l | absent | none | Low: "learn fon language" median 1,064 [V S28, measured] | Low: no ElevenLabs; Omni 1.4 | 1 | 1 | Small |
| Kikongo | 6M [V-doc] | 179 [V S6] | n/l | absent | none | Low [V-doc] | **None**: no adapter in MMS or Omnilingual under `kng`/`kon`/`kwy` [V S15, S16] | 1 | 1 | No speech base |
| Tshiluba | 15M (disputed) [V-doc] | n/l | n/l | absent | none | Low [V-doc] | Low: Omni `lua` 4.5 on 8.3 h; no MMS adapter | 1 | 1 | Low content |
| **Cape Verdean Creole** | 871,000 (2017) [V S26] | **27,450** [V S6] (many report Portuguese [I]) | n/l | absent | none [V S21, S25] | **Med–high (music)**: "funana cabo verde" median 513,454; "learn kriolu" 4,349 [V S28, measured] | **Med**: no ElevenLabs TTS; **Scribe lists `kea`**; MMS 16.6% WER; Omni 3.6 | 2 | **3** | No competitor; music pull (morna, funaná, kizomba); Massachusetts and Portugal diaspora [I] |

### 3.4 Caribbean, the Americas and Europe

| Language | L1 | US | UK (E&W) | Duolingo | Other apps | Content | Speech | D | O | Reason |
|---|---|---|---|---|---|---|---|---|---|---|
| Haitian Creole (planned) | 13M [V S26] | **868,100** [V S6] | in "other Caribbean Creole" 1,633 [V S7] | **446,582** | P, Mg, U | Med: "konpa 2026" median 278,156 [V S28, measured]; no automatic captions [V-doc launch] | Med: no vendor TTS or Scribe; **Agents rejected** [V S20]; MMS 13.1% [V-doc launch]; Omni 10.6; AWS `ht-HT` [V-doc] | 4 | 4 | Keep as planned. Duolingo's course is the only big competitor |
| **Jamaican Patwa** | 3.2M [V S13] | 72,000 home; **1.23M ancestry** [V S6, S12] | 145 main language; born in Jamaica 142,154; Black Caribbean 622,391 [V S7, S8, S9] | **absent** | none | **High** (music, comedy) | Med: see §2.6 | 4 | **5** | §2.7 |
| Papiamento | about 350,000 [V S26] | 1,422 [V S6] | n/l | absent | U | Low–med: "learn papiamento" 34,589; news 768 [V S28, measured] | Low–Med: no ElevenLabs; Omni 0.5; MMS adapter | 1 | 1 | Two spellings (Papiamentu, Papiamento) [V S26]; small market (Aruba and Curaçao tourism, Dutch learners) |
| Quechua | 7.2M [V S26] | 1,204 [V S6] | in "N/S American" 68 [V S7] | absent | U | Med: "learn quechua" 83,183; news 739 [V S28, measured] | Low–Med: no ElevenLabs; Omni `quz` 0.2, `quy` 2.7 | 2 | 2 | Variety fragmentation (Cusco, Ayacucho, Bolivian) [V S26]; Peru travel interest |
| Guarani | 6.5M [V S26] | 152 [V S6] | n/l | 62,614 (from Spanish only) | none | Low [V S28, measured] | Low–Med: Omni 4.7; MMS `grn` | 1 | 1 | Small outside Paraguay; Jopará mixing [V S26] |
| Nahuatl | 1.7M (2020) [V S26] | 741 (Michoacán; undercount) [V S6] | n/l | absent | none | Med: "learn nahuatl" 29,288; top 3.3M [V S28, measured] | Low–Med: Omni 0.3–0.4 (`nhe`, `nhw`); no ElevenLabs | 2 | 2 | Mexican-American heritage curiosity; **no single orthography** [V S26] |
| K'iche' | 1.1M [V S26] | Mayan total 16,140 [V S6] | n/l | absent | none | Med: "idioma k'iche'" 52,841 [V S28, measured] | Low–Med: Omni 2.2; MMS 3 dialect adapters | 1 | 2 | Small; Guatemalan migrants mostly report Spanish [I] |
| Irish | 71,968 daily users; 1.87M can speak it (Ireland 2022) [V S26] | 16,550 [V S6] | 736 [V S7] | **1,498,991** | P, D, Mg, U | Med: TG4 [I]; "learn irish gaelic" 140,976 [V S28, measured] | Med–Low: TTS v3 only; Scribe Moderate; Omni 17.2 | 4 | 2 | Big demand, already served |
| Welsh | 538,300 (2021 census) [V S26] | 2,003 [V S6] | 7,349 in England [V S7] | **609,819** | D, U; free government course [I] | Low–med: S4C [I] | Med: TTS v4; Scribe Good; Omni 4.0 | 3 | 1 | Heavily served |
| Scottish Gaelic | about 70,000 (2022) [V S26] | n/l | 169 [V S7] | **547,086** | Mg, U | Low–med: BBC Alba [V S28, measured] | Low: no ElevenLabs, **no MMS adapter, not in Omnilingual** [V S15, S16] | 2 | 1 | Served; no speech base |
| **Catalan** | 4.1M L1, 5.1M L2 [V S26] | n/l | n/l | **only from Spanish** (1,148,914) | Mo, D, U | High: 3Cat, music, football [I]; "learn catalan" 127,097 [V S28, measured] | **High**: TTS v4, v3; Scribe **Excellent**; Agents ✓; Omni 1.4 | 3 | **3** | Configuration-only add; Barcelona expats and travellers |
| Basque | 806,000 [V S26] | 1,472 [V S6] | n/l | absent | D, U | Med [V S28, measured] | Low–Med: no ElevenLabs TTS; Omni 0.8 | 1 | 2 | Isolate grammar is a curiosity; small market |

---

## 4. Recommendations

### 4.1 (a) Popular languages to keep for launch

Keep the plan in `launch-languages.md` unchanged. Every Latin-script language in the global and
from-English top 15 is already in it:
- **Wave A:** French (live), Spanish, English, plus Swahili and Lingala;
- **Wave B:** Portuguese, German, Italian, plus Haitian Creole;
- **Wave C:** Dutch, Turkish, Polish, Indonesian, Vietnamese.

Spanish (41.9M) and French (22.6M) are the two largest from-English courses [V S1]; Portuguese is
among the fastest growing [V S2].

**One change: move Tagalog from "Later" into Wave B** [I].
- `launch-languages.md` deferred it because Duolingo has no course to size demand, CEFR material
  is thin, and much video is Taglish. This study answers the first point directly: 1.72M US home
  speakers, the third-largest US home language [V S6].
- The absence of a Duolingo course is the opportunity, not a missing benchmark.
- Okiri writes its own can-do layer, so thin CEFR material matters less.
- Taglish is how Filipino heritage learners actually hear the language. Okiri's LLM span detector
  is built for exactly that.
- Tagalog already scored 87 on the readiness rubric [V-doc expansion].

### 4.2 (b) Top underserved early adds ("if you want to learn X, Okiri is the way")

Ordered by opportunity, then by how little new engineering each needs [I].

1. **Tagalog / Filipino.**
   - **Why it wins:** real demand at scale (1.72M US home speakers, 4.44M Filipino Americans,
     162,138 Filipinos in England and Wales) [V S6, S8, S10]; no Duolingo course [V S1]; the
     whole vendor stack already works (ElevenLabs TTS, Scribe High, Agents ✓, Deepgram multi
     [V-doc launch]); some of YouTube's biggest creator scenes [V S28, measured].
   - **Pitch:** "Learn the Tagalog your Lola speaks, Taglish and all, from real Pinoy vlogs,
     teleserye clips and OPM."
2. **Jamaican Patwa** (beta, after the Haitian Creole own-model pipeline).
   - **Why it wins:** no competitor anywhere; a global music and comedy culture; diaspora of
     about 2M+ across the US, UK and Canada [V S8, S11, S12]; open ASR exists [V S15, S16].
   - **Pitch:** "Understand every dancehall lyric and every yard skit, and talk back."
3. **Somali.**
   - **Why it wins:** a dense heritage diaspora (UK 62,240 home speakers and about 176,000 by
     ethnicity; US 156,200) [V S6, S7, S8]; no Duolingo course; ElevenLabs voice and Agents both
     work [V S17, S20].
   - **Cost:** ASR is the weak leg (MMS 42%; Omni CER 6.1), so speaking feedback starts tolerant.
   - **Pitch:** "For Somali kids in London and Minneapolis who want to talk to their grandparents."
4. **Twi (Akan).**
   - **Why it wins:** a large Ghanaian diaspora (US 141,000 speakers; UK 112,866 Ghanaians)
     [V S6, S8]; only Pimsleur's audio course competes [V S21]; Afrobeats, highlife and Kumawood
     give the feed plenty of material [V S28, measured].
   - **Cost:** speech needs an own TTS voice (WAXAL CC-BY 4.0) [V-doc african] and an ASR test
     (Omni CER 2.5) [V S16].
5. **Nigerian Pidgin (Naija).**
   - **Why it wins:** 116M L2 speakers [V S29]; Afrobeats and skit culture; BBC News Pidgin gives
     real news [V S29]; no competitor found [I]. Like Patwa it is English-lexified, so English
     speakers make fast early progress, which suits the feed's "understand real clips" promise.
   - **Cost:** shares the creole engineering (spelling normalisation, English span detection) with
     Patwa, so build the two together.
6. **Catalan.**
   - **Why it wins:** near-zero engineering (Tier 1 speech everywhere [V S17, S18, S20]); Duolingo
     serves only Spanish speakers [V S1].
   - **Pitch:** "Catalan from Barça, Rosalía and 3Cat" [I], for English and French speakers.
7. **Cape Verdean Creole (Kriolu).**
   - **Why it wins:** no course exists [V S21, S25]; massive music pull [V S28, measured]; Scribe
     lists it and MMS read it at 16.6% WER [V S18; V-doc african].
   - **Cost:** needs an own voice; dialect choice (Santiago vs São Vicente) [V S26].
8. **Cebuano (Bisaya).**
   - **Why it wins:** 20M speakers and one of the largest regional creator scenes [V S26; V S28,
     measured]; ElevenLabs v4 voice [V S17]; reuses the whole Tagalog pipeline.
   - **Audience:** partners, families, and expats in the Visayas and Mindanao [I].

**Also strong, but held back** [I]:
- **Yoruba:** re-measure with Omnilingual (published CER 9.0 against our MMS CER 17.8); if real-clip
  WER falls under about 30%, it moves into this list.
- **Samoan:** music plus US and NZ heritage, but no vendor voice.
- **Māori:** Duolingo gap and NZ revival, but data sovereignty needs an iwi or Te Hiku partnership
  first.
- **Malay:** a cheap Indonesian variant.
- **Igbo:** demand without a voice; Agents rejected it.
- **Hausa:** speech good, learner demand weaker.

**Do not prioritise** [I]:
- Hmong, Tongan, Scottish Gaelic and Kikongo: no speech base at all [V S15, S16].
- Hawaiian, Irish and Welsh: already served by Duolingo and others [V S1].
- Guarani, Papiamento, Fon, Bambara, Malagasy and Basque: small learner markets.

### 4.3 (c) Where the marketing pipeline (viral clips, music, news) shines

| Language | Music | Viral and comedy | News | Best skill [I] |
|---|---|---|---|---|
| **Jamaican Patwa** | ★★★ dancehall and reggae (12–23M-view 2026 videos) [V S28, measured] | ★★★ skits; "foreigner speaks Patwa" (9.4M) [V S28, measured] | ★ (English-language press; Patwa vox pops) | `social-song`, `social-viral`, `social-understand` |
| **Tagalog** | ★★ OPM [I] | ★★★ Pinoy vlogs (median 518,000) [V S28, measured] | ★★ UNTV, GMA, ABS-CBN daily shows [V S28, measured] | `social-viral` (Taglish), `social-news` |
| **Nigerian Pidgin** | ★★★ Afrobeats [I] | ★★★ skits (median 174,000) [V S28, measured] | ★★ BBC News Pidgin [V S29] | `social-understand`, `social-phrase` |
| **Twi** | ★★★ highlife, hiplife, Afrobeats [I] | ★★ Kumawood (median 149,000) [V S28, measured] | ★ | `social-song`, `social-story` |
| **Cape Verdean Creole** | ★★★ morna, funaná, kizomba (median 513,000) [V S28, measured] | ★ | ★ | `social-song` |
| **Somali** | ★ | ★★ | ★★ BBC Somali, VOA [I] | `social-news`, `social-story` |
| **Catalan** | ★★ | ★ | ★★ 3Cat [I] | `social-news`, football `social-story` |
| **Cebuano** | ★ | ★★★ vlogs (median 388,000) [V S28, measured] | ★ | `social-viral` |

**Patwa and Naija are the standout marketing languages** [I]: English speakers half-understand
them, so a 20-second "Can you understand this?" clip is solvable and shareable. Music gives the
pipeline an endless supply, and both have huge non-heritage fan bases.

### 4.4 (d) Risks

**Orthography** [V S13, S26 where stated, otherwise I]:
- **Patwa:** JLU and informal spelling (§2.3).
- **Nigerian Pidgin:** spelling is still settling (the NLA-harmonised guide) [V S29].
- **Papiamento:** two official spellings [V S26].
- **Cape Verdean:** ALUPEC is official but not mandatory, and Portuguese-style spelling is common
  [V S26].
- **Nahuatl:** no single orthography [V S26].
- **Twi:** a unified Akan orthography exists (1978), but Asante, Akuapem and Fante spellings
  persist [V S26].
- **Hmong:** RPA marks tones with final consonant letters [V S26], which needs a custom grader.
- **Mitigation, the same for all:** a grader normalisation table per language, display in the
  spelling the feed uses, and a pronunciation layer in the phonemic one.

**Dialect choice** [I]:
- Tagalog: Manila Tagalog and Filipino; teach Taglish as register.
- Somali: Northern standard; recognise Benadir; Maay is a separate language.
- Twi: Asante first; Akuapem and Fante for recognition.
- Cape Verdean: Santiago (Badiu, the largest) or São Vicente (common in the diaspora) [V S26].
- Patwa: mesolect taught, basilect marked.
- Quechua: Cusco or Ayacucho, and a choice is needed.
- Kirundi and Kinyarwanda: one course with a variety toggle.

**Speech quality** [I]:
- Every MMS and Omnilingual number comes from read or Bible-domain test sets. Okiri's own Lingala
  study already warned that read speech flatters every system [V-doc launch].
- "Accepted by ElevenLabs Agents" is not quality [V S20].
- **Action:** add Omnilingual (Apache-2.0) to the LX-2 bake-off on the fixed samples for sw, ln,
  ht, yo and so, plus new samples for jam, pcm, tl and aka. If it matches MMS, it becomes the
  **commercial** base the MMS licence (CC-BY-NC) blocks [V S15, S16].
- Languages with no vendor TTS (Patwa, Naija, Twi, Cape Verdean, Samoan) need an own voice or a
  tested accent-voice workaround before speaking features ship.

**Cultural sensitivity** [I unless stated]:
- **Patwa:** caricature and stigma (§2.5).
- **Māori:** data sovereignty; do not collect or train on Māori speech without an agreement.
- **Somali:** Somaliland identity; the census lists Somalilander separately [V S8]. Avoid
  presenting Somaliland as "part of Somalia" in news cards and maps.
- **Heritage learners generally:** shame about "not speaking properly" is common, so Kiri must be
  encouraging, never corrective in tone.
- **Music:** dancehall and drill lyrics need content filtering.
- **Diaspora politics in news:** Haiti, Somalia, Nigeria and Cameroon news needs careful
  selection.

**Demand-measurement gaps** [I]:
- Google Trends was unavailable (§8).
- Census language counts understate creole and heritage populations: the Patwa main-language count
  is 145 against 142,154 Jamaica-born [V S7, S9].
- YouTube first-page medians come from one query each, sampled on one day.

---

## 5. What changes against the existing plan

1. **Tagalog moves from "Later" to Wave B** (with Haitian Creole), Cebuano following it (§4.1).
2. **A "creoles of the diaspora" track after Haitian Creole:** Jamaican Patwa and Nigerian Pidgin
   share engineering (English-lexifier span detection, spelling normalisation, English-model
   accent voices to test) and marketing strengths. Cape Verdean Creole joins later.
3. **African heritage adds:** Somali and Twi alongside Zulu, Hausa and Shona in
   `african-languages.md`'s order. Their diaspora and competition numbers are stronger than Zulu's
   (Duolingo already teaches Zulu [V S1]).
4. **Catalan** is a cheap configuration add whenever capacity allows.
5. **LX-2 gains an Omnilingual ASR bake-off.** It may resolve the MMS licence question, and
   possibly Yoruba.

## 6. Owner decisions

1. Move Tagalog into Wave B? (Recommended: yes.)
2. Approve Jamaican Patwa as a labelled beta after LX-10, listening-first, with the spelling and
   sensitivity rules in §2.3 and §2.5? (Recommended: yes.)
3. Add Nigerian Pidgin as a candidate and build it with Patwa? (Recommended: measure first.)
4. Add Somali and Twi to the African order ahead of Zulu? (Recommended: yes for Somali, which has a
   vendor voice; Twi after an own-voice spike.)
5. Approve an Omnilingual ASR bake-off in LX-2. (Recommended: yes; Apache-2.0.)
6. Recruit volunteer heritage reviewers and creator partners for Patwa, Tagalog, Somali and Twi
   before content work starts.

---

## 7. Sources (all read 8 December 2026 unless marked)

| Key | Source |
|---|---|
| S1 | Duolingo course list API (313 courses, `num_learners`): https://www.duolingo.com/api/1/courses/list |
| S2 | Duolingo 2025 Language Report (1 October 2024 to 30 September 2025; published 1 December 2025): https://blog.duolingo.com/2025-duolingo-language-report/ |
| S3 | Duolingo 2024 Language Report: https://blog.duolingo.com/2024-duolingo-language-report/ |
| S4 | Duolingo Q3 2026 shareholder letter (SEC 8-K exhibit): https://www.sec.gov/Archives/edgar/data/0001562088/000162828026069474/q3fy26duolingo9-30x26share.htm |
| S5 | Grand View Research, Online Language Learning Market: https://www.grandviewresearch.com/industry-analysis/online-language-learning-market-report |
| S6 | US Census Bureau, Detailed Languages Spoken at Home and Ability to Speak English, ACS 2017–2021 (released June 2025): https://www.census.gov/data/tables/time-series/demo/language-use/2017-2021-lang-tables.html; file https://www2.census.gov/programs-surveys/demo/tables/language-use/2017/2017-2021-acs-lang-tables-nation.xlsx |
| S7 | ONS Census 2021, TS024 Main language (detailed), England and Wales, via Nomis: https://www.nomisweb.co.uk/api/v01/dataset/NM_2043_1.data.csv?geography=2092957703&measures=20100 |
| S8 | ONS Census 2021, TS022 Ethnic group (detailed), via Nomis: https://www.nomisweb.co.uk/api/v01/dataset/NM_2095_1.data.csv?geography=2092957703&measures=20100 |
| S9 | ONS Census 2021, TS012 Country of birth (detailed), via Nomis: https://www.nomisweb.co.uk/api/v01/dataset/NM_2032_1.data.csv?geography=2092957703&measures=20100 |
| S10 | US Census Bureau, 2020 Census DHC-A detailed Asian groups: https://census.gov/library/stories/2023/09/2020-census-dhc-a-asian-population.html |
| S11 | Statistics Canada, "Jamaica and Canada: Connected by people, travel and trade" (3 February 2023): https://statcan.gc.ca/o1/en/plus/2880-jamaica-and-canada-connected-people-travel-and-trade |
| S12 | Wikipedia, Jamaican Americans (infobox cites ACS 2022 B04006): https://en.wikipedia.org/wiki/Jamaican_Americans |
| S13 | Wikipedia, Jamaican Patois (Ethnologue figure, ISO code, orthography, status, diaspora): https://en.wikipedia.org/wiki/Jamaican_Patois |
| S14 | Google Translate, new languages (27 June 2024): https://support.google.com/translate/answer/15139004?hl=en |
| S15 | MMS-1b-all model listing (1,198 adapters; CC-BY-NC-4.0): https://huggingface.co/api/models/facebook/mms-1b-all |
| S16 | Omnilingual ASR: README (Apache-2.0; 1,600+ languages) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/README.md; language ids https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py; per-language CER (7B LLM-ASR) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S17 | ElevenLabs models and languages (v4, v3, v2, Flash): https://elevenlabs.io/docs/models |
| S18 | ElevenLabs speech-to-text languages and accuracy buckets: https://elevenlabs.io/docs/capabilities/speech-to-text |
| S19 | ElevenLabs voice library, searched through the ElevenLabs connector (`language: en`, `accent: jamaican`: 22 voices; read-only, no credits used) |
| S20 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing.agentLanguages` (Agents tested 8 December 2026: ln, ht, ig rejected) |
| S21 | Pimsleur sitemap (course pages `learn-*`): https://www.pimsleur.com/sitemap.xml |
| S22 | Babbel home page (13 languages for English speakers): https://www.babbel.com/ |
| S23 | Drops home page language grid: https://languagedrops.com/ |
| S24 | Mango Languages course list: https://mangolanguages.com/k12/languages |
| S25 | uTalk full language list: https://utalk.com/news/what-languages-can-you-learn-on-utalk-full-list-and-comparison/ |
| S26 | Wikipedia language articles (infobox speaker counts and cited sources): Tagalog, Cebuano, Ilocano, Hmong, Cape Verdean Creole, Haitian Creole, Papiamento, Samoan, Tongan, Māori, Hawaiian, Quechuan, Guarani, Nahuatl, K'iche', Irish, Welsh, Scottish Gaelic, Catalan, Basque, Malay, Kirundi, Akan, Somali (https://en.wikipedia.org/wiki/<Language>) |
| S27 | Wikipedia, List of languages by total number of speakers ("Most spoken languages, Ethnologue, 2026" table): https://en.wikipedia.org/wiki/List_of_languages_by_total_number_of_speakers |
| S28 | YouTube search result pages, one per query (https://www.youtube.com/results?search_query=...), measured by the script in §8 |
| S29 | Wikipedia, Nigerian Pidgin (Ethnologue 26th ed. figures; BBC News Pidgin 2017; orthography): https://en.wikipedia.org/wiki/Nigerian_Pidgin |
| — | Not read, so [I]: Mondly (site returned 403; list from Wikipedia via search snippet); Busuu (14 languages per reviews); the Jamaica-born US figure (Boston planning report via search); small Patwa apps (store listings via search); other app-market estimates (search snippets) |

---

## 8. Method and gaps

- **Downloads** went into the session scratch folder (`.../scratchpad/opp/`), kept apart from the
  scripts, treated as untrusted and parsed only, with `python -I`. Nothing in the repository
  changed except this file.
- **Duolingo:** the course API JSON was ranked per course and summed per target language. The
  English-from-English row was excluded.
- **US Census:** the national xlsx was parsed with openpyxl. Rows were read directly; Vietnamese is
  published only inside "Other Austro-Asiatic languages including Vietnamese".
- **ONS:** Nomis CSV for England and Wales (`K04000001`), value measure. Scotland and Northern
  Ireland are not included.
- **MMS:** the full `siblings` list of `facebook/mms-1b-all` (the tree endpoint truncates at 1,000
  entries), adapter codes extracted.
- **Omnilingual ASR:** `lang_ids.py` (1,668 ids) and the 7B LLM-ASR per-language CER CSV, matched
  by ISO 639-3 code.
- **YouTube:** `scripts/ytprobe.py`, one search page per query, English UI. For each query: first
  page videos (n), median and maximum views, number of channels. 93 queries in all: "learn X" for
  every candidate, plus native-content queries. Medians are noisy; they are ranks, not volumes.
  Five queries returned an empty page and were re-run with other wording (results in the tables).
- **Gaps:**
  - **Google Trends:** HTTP 429 on the explore API; a cookie-based retry was not permitted in this
    session, so there are no Trends numbers.
  - **Wikipedia API:** HTTP 429 from this session, so infoboxes were read through the page fetcher
    instead.
  - **JLU website** (`jlu.uwimona.edu.jm`) did not resolve from this session; the JLU orthography
    is described from Wikipedia [V S13].
  - **Mondly and Busuu** pages were not readable.
  - **Not done:** no ASR or TTS was run today (no new audio measured); no ElevenLabs Agents were
    created for `jam`, `pcm` or `ceb`; no generation credits were spent.
