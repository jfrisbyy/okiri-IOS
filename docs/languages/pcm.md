# Nigerian Pidgin (pcm, Naijá): launch readiness brief

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes code
or config. It turns the owner's decision of 8 December 2026 (Nigerian Pidgin launches at **full
launch level**, no beta label, content as immersive as French or Spanish; live speaking and
pronunciation feedback may be routed differently or be less exact) into a build plan. The concept
map is `docs/curriculum/pcm.md` (182 concepts, A1–C2, passes `validate.py`).

**It builds on, and does not redo:** `language-opportunity-research.md` §3.3 and §4 (demand, the
first speech row, YouTube medians), `launch-languages.md` §2 (routing model, LLM tiers,
code-switching), `lingala-frequency.md` (how a spoken frequency list is built), `docs/languages/jam.md`
(the sibling creole brief; the two share spelling normalisation, English-span detection and the
accent-voice workaround) and `backend/supabase/functions/_shared/config.ts` `speak.routing` (read only).

**Name.** Use **Naija** (also written Naijá; the NLA's name for the language [V S16]) alongside
**Nigerian Pidgin** in store copy, because "Nigerian Pidgin" is what people search for. Speakers call it
"Pidgin" and "Broken" themselves [V S11]; Okiri uses neither as a judgement (§6).

**Evidence tags.** **[V]** read or fetched today, 8 December 2026, at the URL in §9; **[M]** measured
today by me (method stated); **[V-doc]** verified in an earlier Okiri study (file named), not re-read;
**[I]** inferred or from my own knowledge, not checked; *(judgement)* a design choice of mine.

---

## 0. Summary

- **Demand is not in doubt** [V-doc `language-opportunity-research.md` §3.3]: 4.65M first-language and
  116M second-language speakers (Ethnologue 26th ed., via Wikipedia) [V S10]; "naija pidgin comedy skit"
  first-page median 174,222 views [V-doc]; no app course found [V-doc, I]. Big Nigerian comedy channels
  have 1–10M subscribers (Mark Angel Comedy 9.62M) [V S18].
- **What is new today:**
  - **Omnilingual ASR covers `pcm_Latn`** (Apache-2.0; 24.4 training hours; published CER 4.6) [V S1].
    Its public training corpus does **not** include Naija (348 languages; `pcm` absent) [V S2].
  - **MMS has an ASR adapter and a TTS voice for `pcm`** (`adapter.pcm.safetensors`,
    `facebook/mms-tts-pcm`), both CC-BY-NC [V S3, S4].
  - **Open Naija speech data exists, much more than for Patwa:** Common Voice `pcm` is **open** with 16
    recorded and 13 validated hours from 60 speakers [V S12] (CC0 [I]); the *Nigerian Pidgin ASR 1.0* read-speech
    set has 4,277 utterances (CC BY 4.0) [V S13]; three Apache-2.0 open models are fine-tuned for Naija
    (quality unknown) [V S14].
  - **A real spoken corpus exists:** the NaijaSynCor treebank UD_Naija-NSC (9,240 spoken sentences,
    CC BY-SA 4.0, with links to its 88 recordings) [V S15]. Counted today: 101,088 words; top 100 forms
    cover 66.8%, top 1,000 cover 92.5% [M S15]. The concept map's A1 order rests on it.
  - **A strong grammar source exists:** APiCS language 17 (Faraclas 2013): 130 features and 269 examples,
    most of them naturalistic speech [V S17].
  - **ElevenLabs:** no Naija in v4 or v3 [V S5]; Scribe does not list it [V S6]; the voice library has
    **more than 100 Nigerian-accent English voices** (one page of 100, more available), two of them
    described as speaking Pidgin (Eze, Rotimi Awaye) [V S7].
  - **Azure** has Nigerian English: `en-NG` speech-to-text and two neural voices (Abeo, Ezinne) [V S8].
  - **Translation:** not in the Google Cloud Translation API [V S9], not in Google Translate's 2024
    expansion [V S9b], not in NLLB-200 [V S9c], not in FLORES+ or Belebele [V S9d]. Masakhane has
    research sets (MAFAND-MT en–pcm, MasakhaNEWS, AfriSenti) [V S9e].
  - **Real written news in the language:** BBC News Pidgin (since 2017) [V S10], read today [V S19].
- **Routing in one line:** captions by Omnilingual `pcm` on Okiri's speech worker, with English spans
  recovered by an English recogniser and an own fine-tune on CC0/CC BY data as the planned upgrade; Kiri
  calls as Okiri's own chunked loop; TTS from a native-rated ElevenLabs Nigerian voice with a
  pronunciation dictionary; pronunciation feedback by forced alignment against a **set of accepted
  realisations**, with a coarse pitch check on minimal pairs only (§4).
- **What full launch needs that does not exist yet** (§7): a real-speech ASR test set and numbers; the
  spelling normalisation table; the spoken frequency list beyond UD's 100k words; a native-rated voice;
  a skit and lyric content filter; a stereotype guardrail for Kiri; native reviewers; Pidgin-language kids
  and learner content (thin today). Critical path: test set → bake-off → speech worker, about 3 weeks,
  shared with Patwa (§8).

---

## 1. Dialect and orthography

**Variety taught:** mainstream urban Naija, the variety of BBC News Pidgin, Wazobia FM, skits and
Afrobeats interviews *(judgement)*. Wikipedia lists Warri–Sapele, Port Harcourt, Lagos (Yoruba-influenced)
and Onitsha/Eastern (Igbo-influenced) varieties [V S10]; APiCS's default lect is first-language Port
Harcourt speech, with "deep" varieties in Warri and Sapele and English-influenced ones among students
[V S17]. The map teaches *dey, go, don, bin, wey, na, sey, una, con*; it accepts every regional and
English-leaning form, and teaches deep Delta forms for recognition (`docs/curriculum/pcm.md`, decisions).

**Orthography:**
- **Everyday spelling is the display default,** in BBC News Pidgin house style: *dey, wey, wetin, pipo,
  afta, govment, kpai, wahala* [V S19, headlines today]. Spelling is variable across writers [V S10; I].
- **The NLA's Standard Naijá Orthography (SNO) is the pronunciation layer.** 23 single letters plus *ch,
  gb, kp, sh, zh*; *e* and *o* each cover two vowels; only contrastive high tones are marked (*bába* vs
  *baba*); a separate phonological transcription exists for scholars [V S16]. It came out of the 2009
  NLA conference [V, IFRA page per search summary S16]. Naija Wikipedia uses SNO-like spellings (*pipul*,
  *chenj*) [M S20].
- **The grader accepts both,** plus transcript conventions (UD writes *sey*, *dis*, *dat*, *deir*, *dose*)
  [M S15], through one normalisation table *(judgement)*.
- **ASR output needs normalising.** MMS's `pcm` vocabulary is plain Latin letters with no tone marks [V S3];
  its training text is likely Bible-domain [I]. Captions pass a normaliser to BBC style, with SNO kept for
  the toggle.
- **Tone.** APiCS describes two tones used lexically and grammatically [V S17]; others argue for pitch
  accent; most writing marks none [V S10]. Okiri shows SNO's high-tone accent only on taught minimal pairs.

---

## 2. Frequency list plan

**Principle:** real speech first, as for Lingala and Patwa. Naija is luckier than Patwa: a transcribed
spoken corpus already exists.

| # | Source | What it gives | Size today | Licence | Use |
|---|---|---|---|---|---|
| 1 | **UD_Naija-NSC** (NaijaSynCor) https://github.com/UniversalDependencies/UD_Naija-NSC | Transcribed monologues and dialogues from several Nigerian cities, with English translations, POS and syntax, and audio links | 9,240 sentences; 101,088 words in the orthographic tier; 4,709 types; 88 recordings [M S15] | **CC BY-SA 4.0** (text) [V S15]; audio on naijasyncor.huma-num.fr, licence not stated [I] | **First ranking source now.** Server-side counts only; share-alike applies to any shipped derivative (`vocabulary-frequency-plan.md` §1.2) |
| 2 | **Okiri clip pool, corrected captions** | Skits, vlogs, vox pops, interviews in everyday spelling | 0 (to build) | Okiri's own transcripts | **Primary ranking source once ~20 h exist** |
| 3 | **Common Voice `pcm`** https://commonvoice.mozilla.org/pcm | Read sentences with audio | 16 h recorded, 13 h validated, 60 speakers, 987 sentences [V S12] | **CC0** [I standard CV licence] | ASR fine-tune and test; low ranking weight (read prompts) |
| 4 | **Nigerian Pidgin ASR 1.0** https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 | Read sentences (8–14 words) with audio, recorded with LIG-Aikuma | 2,708 / 677 / 892 utterances [V S13] | **CC BY 4.0** [V S13] | ASR fine-tune and read-speech test; not for ranking |
| 5 | **BBC News Pidgin** https://www.bbc.com/pidgin | Edited news text in the de facto written standard | large (daily since 2017) [V S10] | BBC copyright: count only, never ship text [I] | Spelling table; news register column. Also in MasakhaNEWS (AFL-3.0) [V S9e] |
| 6 | **FineWeb-2 `pcm_Latn`** | Web text | 1,209 docs, 621,984 words: pidginbible.com 166 docs / 133,844 words; bbc.com 203; Naija Wikipedia 89; about 51 spam docs (adult and comic sites) of 131,925 words [M S20] | ODC-By 1.0 + Common Crawl terms [V-doc] | Comparison only; **exclude the Bible and spam**, as for ht and ln |
| 7 | **Naija Wikipedia** https://pcm.wikipedia.org | Encyclopedia text, SNO-like spelling | 1,743 articles [V S21] | CC BY-SA | Low weight; SNO lexicon for the normaliser |
| 8 | **YouTube creator-uploaded captions** | Human transcripts | unknown (to count) | Count only | Test-set references (`launch-languages.md` §4.3) |
| 9 | **Lyrics** of feed songs | Music register | — | Copyright: count only | Song-card vocabulary, separate genre column |
| — | **FLEURS** | — | **No Naija** (103 folders; Kabuverdianu is the only creole) [V S22] | — | — |
| — | **Pidgin Bible** | Read Bible | — | Rights holder to check [I] | Excluded from ranking |

**What the spoken head already shows** [M S15]: *dey, I, go, di, you, na, no, for, sey, e, wey, we, am, de,
so, con, be, dat, and, me, dis, to, one, dem, my, do, don, now, make …* Function words are the A1–A2 grammar
concepts; content words skew to life stories (*school, money, work, God*), so conversation must correct it,
as WAXAL's picture-description skew had to be corrected for Lingala.

**Normalisation before counting** *(judgement)*: lowercase; one key per spelling variant (BBC ↔ SNO ↔ UD ↔
English); keep *de* and *dey* apart until checked (UD writes both, 1,229 and 4,064 tokens [M S15], possibly
for different functions [I]); tag English-only tokens `en` and Nigerian-language insertions `yo`/`ig`/`ha`
(like Lingala's French-loan tags) but keep them, because they are real usage.

**What to build first** *(judgement)*:
1. **Spelling normalisation table** from BBC headlines, UD and Naija Wikipedia, then native review: 3–5 days.
   Shared code path with Patwa's table.
2. **v0 list from UD** (already countable) with Common Voice transcripts as a second column: 1 day.
3. **Spoken corpus pass**: 20 h of skits, vox pops, call-ins and vlogs (§3) through the caption route,
   corrected: 1–2 weeks after the ASR route exists. Then re-rank with genre weights (Lingala §8.5).

---

## 3. Content sources for the feed and marketing

Channels were found today through YouTube's channel search, which returned each handle with its
subscriber count [V S18, measured]; handles typed directly were checked for HTTP 200 [V S18]. Subscriber
counts are as shown today. Whether a channel is the artist's official one is [I] unless the handle says so.
**How much of each channel is in Naija rather than English or Yoruba is [I] and must be sampled before
allowlisting.** Feed use is YouTube embedding under Okiri's rules; marketing use needs the rights tier of the
`social-checks` skill.

### 3.1 YouTube by category

| Category | Channels | Notes |
|---|---|---|
| **Comedy and skits** | Mark Angel Comedy https://www.youtube.com/@markangelcomedy (9.62M) ; Brain Jotter https://www.youtube.com/@BrainJotterComedian (2.33M) ; Broda Shaggi https://www.youtube.com/@BrodaShaggi (2.3M) ; Taaooma https://www.youtube.com/@thetaaooma (1.28M) ; Oga Sabinus https://www.youtube.com/@ogasabinus (1.19M) ; Mr Macaroni https://www.youtube.com/@MrMacaroni (1.09M) ; KieKie https://www.youtube.com/@KieKieTV (1.02M) ; Officer Woos https://www.youtube.com/@OFFICERWOOS (875K) ; Lasisi Elenu https://www.youtube.com/@LasisiElenu (511K) ; Bovi https://www.youtube.com/@boviTV (394K) ; Zfancy https://www.youtube.com/@Zfancytv (380K) ; Basketmouth https://www.youtube.com/@Basketmouthcomedy (292K) ; Nasty Blaq https://www.youtube.com/@Nastyblaq ; Josh2Funny https://www.youtube.com/@Josh2funny ; Funny Bros https://www.youtube.com/@Funnybros | **The best viral-clip material** (`social-understand`, `social-viral`). Several mix Yoruba (Broda Shaggi, Lasisi Elenu) [I]; Mark Angel and Sabinus are Pidgin-heavy [I]. Screen for slapping, gender and ethnic stereotypes |
| **Vlogs, street and vox pops** | KraksTV https://www.youtube.com/@KraksHQ (175K) ; Wazobia Max TV https://www.youtube.com/@WazobiaMaxTV | Street interviews are a strong source of everyday Naija [I]. Pidgin-language lifestyle vlogs were **thin in search** [V S18]; a gap to fill with creator outreach |
| **News and talk** | BBC News Pidgin web and video https://www.bbc.com/pidgin (no YouTube channel found by handle or search today [V S18]; a TikTok launch in August 2025 is reported [I, search snippets]) ; Wazobia FM https://www.youtube.com/@WazobiaFM (72K) ; Cool FM https://www.youtube.com/@CoolFMNigeria (83.9K) ; Naija FM 102.7 https://www.youtube.com/@Naija102FM (48.1K) ; Nigeria Info FM https://www.youtube.com/@NigeriaInfoFM (107K) ; Channels TV https://www.youtube.com/@ChannelsTelevision (3.86M) ; TVC News https://www.youtube.com/@tvcnewsnigeria (1.54M) ; Arise News https://www.youtube.com/@AriseNewsChannel (1.27M) | **Naija has real news in the language**, unlike Patwa: BBC News Pidgin publishes daily in Naija [V S19]. Channels, TVC and Arise broadcast in English [I]; use their vox pops. Wazobia FM is a Pidgin-language station [I] |
| **Music** | Burna Boy https://www.youtube.com/@BurnaBoy (7.63M) ; Rema https://www.youtube.com/@heisrema (5.77M) ; Davido https://www.youtube.com/@DavidoOfficial (5.24M) ; Wizkid (StarBoy TV) https://www.youtube.com/@StarBoyTV (3.79M) ; Ayra Starr https://www.youtube.com/@ayrastarrofficial (3.58M) ; Asake https://www.youtube.com/@ASAKEMUSIC (2.25M) ; Tems https://www.youtube.com/@temsbaby (1.82M) ; Olamide https://www.youtube.com/@OlamideBaddosneh (1.46M) ; Shallipopi https://www.youtube.com/@shallipopi (691K) ; Seyi Vibez https://www.youtube.com/@Seyivibez-xg9og (588K) ; Portable https://www.youtube.com/@Portablezazoo (295K) ; Fela Kuti https://www.youtube.com/@felakuti (278K) ; Odumodublvck https://www.youtube.com/@odumodublvck | Song cards (`social-song`). Afrobeats lyrics mix Naija, English and Yoruba [I]; pick lines that are actually Naija. Fela's Afrobeat is the classic Pidgin catalogue [I] |
| **Film** | Maurice Sam TV https://www.youtube.com/@mauricesamtv (2.93M) ; Bimbo Ademoye TV https://www.youtube.com/@bimboademoyetv (1.94M) ; FAAN TV (Funke Akindele) https://www.youtube.com/@FAAN_TV (1.44M) | Nollywood dialogue is often English with Pidgin characters [I]; clip-level selection |
| **Kids** | My Nigerian Folktales https://www.youtube.com/@mynigerianfolktales (113K) ; TGM Cartoon https://www.youtube.com/@TGMCARTOON (166K) ; Bino and Fino https://www.youtube.com/@BinoandFino (196K) ; Pidgin Toons https://www.youtube.com/@PidginToonsNG (7) | **Gap:** Nigerian kids' channels are mostly in English [I]; Pidgin-language children's content barely exists on YouTube [V S18 search]. Commission or partner |
| **Learning** | Sit With Nwanneka https://www.youtube.com/@pidginlovers (11.5K) ; Pidgin English School https://www.youtube.com/@pidginenglishhq (3.99K) ; Breaking Down Nigerian Pidgin https://www.youtube.com/@breakingdownnigerianpidgin1685 (2.23K) ; Naija Pidgin with Emikhe https://www.youtube.com/@NaijaPidginwithEmikhe (742) ; Naija Pidgin Lessons https://www.youtube.com/@NaijaPidginLessons ; Cletus' Nigerian Pidgin Academy https://www.youtube.com/@CletuspidginAcademy | Small channels: **the learning niche is open** [V S18 counts]. A1–A2 feed and partner candidates (§6) |

### 3.2 Radio and TV

| Outlet | URL | Language | Tag |
|---|---|---|---|
| Wazobia FM (Lagos, plus Abuja, Port Harcourt and other cities; YouTube @WazobiaFM, @wazobiafmph, @wazobiafmabuja) | https://www.wazobiafm.com | Pidgin-language station [I] | [V reachable S18; city channels V S18] |
| Wazobia Max TV | https://www.youtube.com/@WazobiaMaxTV | Pidgin TV [I] | [V channel] |
| Cool FM | https://www.coolfm.ng | English with Pidgin segments [I] | [V reachable] |
| Naija FM 102.7 | https://www.youtube.com/@Naija102FM | [I] | [V channel; website did not resolve today] |
| Channels TV, TVC, Arise | §3.1 | English bulletins; Pidgin in vox pops [I] | [V channels] |

A radio transcription pass like Lingala's (`lingala-frequency.md` §8) needs permission for the audio; ask
Wazobia FM first (§6). Wazobia FM pages also appear in FineWeb-2 (10 documents) [M S20].

### 3.3 News outlets

**BBC News Pidgin** https://www.bbc.com/pidgin [V S19] is the reference: daily Naija text and video. Its
headlines are short, concrete and frequency-friendly; ideal for `social-news` in target-language mode, with
the outlet credited and its image rules followed. MasakhaNEWS includes Naija news headlines and texts under
AFL-3.0 [V S9e], useful for evaluation. English-language Nigerian outlets (Channels, TVC, Arise, Punch,
Vanguard, Premium Times [I for the press list]) feed `social-news` with `source_language: en`, retold in Naija.
Smaller Pidgin sites in FineWeb-2: pidginnews.com (42 docs), pidginblog.ng, 9japidgin.com,
pidgin.informationng.com, kpokofm.com [M S20; quality I].

### 3.4 Music scene

Afrobeats (Burna Boy, Wizkid, Davido, Tems, Ayra Starr, Rema), street-pop and Yoruba-heavy rap (Olamide,
Asake, Seyi Vibez, Portable), Benin-City "Afro-Benin" (Shallipopi), drill (Odumodublvck), and Fela Kuti's
Afrobeat [I for the scene description; channels V §3.1]. Naija carries hooks and verses across the scene,
but many songs are mostly English or Yoruba [I]: song cards should pick lines by an automatic Naija-share
check. Street-pop carries drug and sexual references; song cards pass the content filter (§6).

### 3.5 Podcasts

| Podcast | Where | Notes |
|---|---|---|
| The Honest Bunch | https://www.youtube.com/@TheHonestBunch | Nigerian talk podcast; Pidgin-heavy [I] |
| I Said What I Said | https://www.youtube.com/@ISaidWhatISaidPod (77.7K) | Nigerian talk; mixed English and Pidgin [I] |
| Loose Talk | https://www.youtube.com/@loosetalkofficial (2.11M per search) | Nigerian comedy podcast [I: identity and language to confirm] |
| MIC ON Podcast | https://www.youtube.com/@miconpodcast (80.4K) | [I: language to sample] |

Podcasts are B1–C1 material; English share per episode must be measured before allowlisting.

---

## 4. Speech routing

Current config: `speak.routing.recognisers` has no `pcm` entry, and `agentLanguages` does not list it
[V S23, read only]. The proposals below are for the lead; this brief edits no config.

| Capability | Proposed route | Status | Tag |
|---|---|---|---|
| **Caption ASR** (clip pool) | 1. Creator-uploaded captions when present (Supadata, manual only; YouTube automatic captions do not list Naija [I]). 2. **Omnilingual `pcm_Latn`** on the speech worker (7B LLM-ASR, or the Unlimited variant for long clips) [V S1]. 3. **English spans:** Scribe `en` or Deepgram `en` on the same audio, merged by LLM span detection (`launch-languages.md` §2.5 route 2). 4. Normaliser to BBC spelling. 5. LLM correction and per-clip confidence flags. MMS `pcm` as a pre-commercial cross-check. **Upgrade:** an own fine-tune (w2v-BERT or Omnilingual CTC) on Common Voice `pcm` (CC0) + Nigerian Pidgin ASR 1.0 (CC BY) + corrected clip captions | Omnilingual covers `pcm` [V S1]; real-speech accuracy **unmeasured** | [V coverage; I quality] |
| **Live / learner ASR** (Talk, Kiri calls, scenes) | `recognisers.pcm = "chunked"`, as ht, ln and jam: Omnilingual CTC (300M or 1B for latency) on 10–20 s chunks, plus an English recogniser in parallel for English spans, plus LLM span detection. **Worth testing:** Azure `en-NG` streaming [V S8] as the English side, since Nigerian-accented English is what Naija's English spans sound like [I]. Measure on 50 learner attempts (`language-expansion.md` §1.1) | Not built | [I] |
| **ElevenLabs Agents** (Kiri live calls) | `pcm` is not an accepted Agents language [V S23, S5]. **Option A (preferred)** *(judgement)*: Okiri's own chunked loop (above) + LLM + TTS, shared with jam, ht and ln. **Option B, to test:** an English agent with a Naija system prompt and a Nigerian voice. Naija is closer to English on the surface than deep Patwa, so an English recogniser may transcribe mesolectal Naija passably and fail on *dey, don, wetin, am* [I]. Ship A unless B passes the 50-attempt check | Untested | [V not listed; I behaviour] |
| **TTS** | 1. **ElevenLabs Nigerian-accent voice** with the English model (v3 or v4), fed BBC spelling plus a **pronunciation dictionary** (alias rules for *dey, wey, wetin, una, pikin, sabi, abeg, kpai, wahala* …). Rate first the two voices described as speaking Pidgin, **Eze** and **Rotimi Awaye** [V S7], plus 2–3 educator voices (Chinasa, Kubi, Obinna) [V S7]. 2. **Azure `en-NG` neural voices** (Abeo, Ezinne) [V S8] as a second vendor; English text normalisation will misread Naija spelling, so only with the dictionary applied first [I]. 3. **MMS-TTS `pcm`** (CC-BY-NC) for pronunciation references pre-commercially [V S4]. 4. **Own voice** from a consenting, paid Nigerian voice actor if 1–2 fail; open Naija TTS datasets exist on Hugging Face with mixed or missing licences [V S14] and are not relied on | EL lists no Naija [V S5]; MMS-TTS exists [V S4] | mixed |
| **Omnilingual / MMS ids** | Omnilingual `pcm_Latn` (24.4 h, CER 4.6) [V S1]; MMS-1b-all adapter `pcm` (`adapter.pcm.safetensors`, `vocabs/pcm.txt`) [V S3]; MMS-TTS `facebook/mms-tts-pcm` [V S4]; ISO 639-3 `pcm`, Glottolog `nige1257` [V S17] | — | [V] |
| **Pronunciation feedback** | Forced alignment with Omnilingual CTC (or MMS `pcm` pre-commercially) on the SNO form. Score what alignment sees: vowel identity (including open and closed *e*/*o*), *kp*/*gb*, *th* produced where Naija has *t*/*d* (**shown, never an error**), coda deletion (**never an error**). **Pitch:** an F0 check on taught minimal pairs and the question rise only. Score against a set of accepted realisations (Naija, regional, English-like) (`docs/curriculum/pcm.md`, pronunciation notes). Less exact than French, which the owner accepted | Not built | *(judgement)* |
| **Other vendors** | ElevenLabs Scribe: no `pcm` [V S6]. Whisper: no Naija token [I]. Google Speech-to-Text `en-NG`: believed to exist, not verified today (page not parseable) [I]. Commercial Nigerian startups (UNICCON, 9jaLingo) advertise Pidgin ASR/TTS [I, search snippets; nothing verified] | — | [I] |

**The decisive test (build steps 3–4):** 40–60 real clips (skit, vox pop, call-in, interview, BBC Pidgin
video; about 30 minutes) transcribed by Nigerian transcribers in BBC spelling, plus two read-speech controls
that already exist: the Common Voice `pcm` test split and the Nigerian Pidgin ASR 1.0 test split (892
utterances) [V S12, S13], and the UD spoken recordings if their licence allows [I]. Score Omnilingual
300M/1B/7B, MMS `pcm`, the three open Apache-2.0 fine-tunes [V S14], Scribe `en`, Deepgram `en` and Azure
`en-NG`, after normalising both sides. Expectation [I]: Omnilingual ahead on deep and fast speech, English
recognisers competitive on English-leaning speech, the merged route best overall, and an own fine-tune on
~20 h of CC0/CC BY data closing the rest.

**Licences.** Omnilingual is Apache-2.0 [V S1] and commercially usable; MMS is CC-BY-NC [V S3] (pre-commercial
checks only); Common Voice is CC0 [I, the standard Common Voice licence] and Nigerian Pidgin ASR 1.0 is CC BY 4.0 [V S13], so an own commercial
model is legally straightforward, which is not true for Patwa.

---

## 5. LLM quality tier and translation

**Quick assessment (reasoning, not measured)** [I]:
- **In favour:** Naija is English-lexified, so a frontier model's English carries the vocabulary; there is a
  large, consistent written corpus (BBC News Pidgin since 2017, MasakhaNEWS, Naija Wikipedia, social media),
  more than for Patwa. Mainstream urban Naija is likely to read as plausible.
- **Against:**
  - **"Pidgin as broken English" drift:** output that is English with a few tokens swapped (*dey* sprinkled
    into English syntax), missing *am*, *na*, *don*, *con* and the particles;
  - **stereotype drift:** 419 or "Nigerian prince" jokes, tribal caricature, overuse of *wahala*, *abeg*,
    *chai*, *o* as decoration;
  - **variety mixing:** Cameroonian or Ghanaian Pidgin forms, and Patwa forms (*unu*, *pickney*), in one text;
  - **spelling inconsistency** across BBC, SNO and ad-hoc spellings;
  - **no standard benchmark:** no FLORES+, Belebele or NLLB coverage [V S9c, S9d]; MAFAND-MT en–pcm exists but
    is CC-BY-NC (evaluation use to be cleared) [V S9e].
- **Tier:** **2 (frontier writer)**, with additions in place of tier 3's beta label (the owner removed it):
  native-written few-shot examples per register; a **Naija style sheet** in every prompt (variety, spelling
  key, the grammar markers that must appear, banned tropes); a **grammar-presence check** (a text in Naija
  with no *dey/don/na/wey/am/sey* over N words is flagged as English in disguise) *(judgement)*; a trope
  filter; a second-model-family cross-check; and higher review sampling in the first months.
- **Translation:** Google Cloud Translation lacks `pcm` [V S9], Google Translate's 2024 expansion did not add it
  [V S9b], NLLB-200 lacks it [V S9c]. Glosses and round trips use the LLM (second family). An internal check:
  BBC News Pidgin articles often have English BBC counterparts, a natural parallel set for evaluation only [I].

---

## 6. Cultural sensitivity and community partners

**Framing rules** [I unless stated]:
- **A language, not broken English.** Naija has its own grammar (APiCS documents 130 features [V S17]) and is a
  first language for millions [V S10]. It has no official status [V S10], and many Nigerians were punished or
  mocked at school for speaking it [I]. Copy uses Naija or Nigerian Pidgin; never "broken English", "bad
  English" or "slang" for the language.
- **No scam, poverty or "Nigerian prince" tropes.** Not in Okiri's content, voices, Kiri's persona or marketing.
- **No ethnic caricature.** Naija is everyone's language across Yoruba, Igbo, Hausa, Ijaw, Edo, Efik and hundreds
  of other groups; jokes and scenes never rest on ethnic stereotypes. Regional forms are presented as equally
  correct.
- **Religion and politics.** Christianity and Islam are both central; the religious register is taught with
  respect and balance. News cards avoid inflaming topics (ethno-religious violence, Biafra, election disputes)
  or present them with care and two sources, as the `social-checks` gates require. BBC Pidgin's front page today
  includes reporting on deadly attacks in Plateau State [V S19]: such stories are never used for jokes.
- **Skits and lyrics.** Skit comedy can include slapping, gender and class stereotypes; street-pop carries drug and
  sexual references [I]. Clips pass the content filter, with a human check for the first 100 song and skit cards
  *(judgement)*.
- **Not Cameroon, not Ghana.** Cameroonian and Ghanaian Pidgin are related but distinct [V S17, APiCS languages 16
  and 18]; never conflate them or label their clips as Naija.
- **Heritage learners** are a core audience: Kiri treats them as family, never "wrong" for regional or English-like
  forms; a level check, not A1, as the entry.
- **Nigerian voices and credit.** Narration, reviewers and featured creators are Nigerian and credited.

**Partners worth approaching** [I unless stated]:
1. **Naijá Langwej Akedemi / IFRA-Nigeria** (SNO authors Christine Ofulue and David Esizimetor) [V S16]: spelling
   table, SNO layer, review of the map. Highest value.
2. **NaijaSynCor team** (Bernard Caron, LLACAN-CNRS; Kim Gerdes, Sylvain Kahane) [V S15]: the audio licence, more
   of the 500k-word corpus, a research partnership.
3. **Nicholas Faraclas** (APiCS contributor) [V S17]: grammar review.
4. **BBC News Pidgin**: content licensing or a co-branded learning series [I].
5. **Wazobia FM** (and its city stations) [V channels]: permission to transcribe call-in audio; a radio partnership.
6. **Masakhane** community and the Nigerian Pidgin ASR 1.0 authors [V S13, S9e]: data, test sets, evaluation.
7. **Mozilla Common Voice `pcm` community** [V S12]: grow the open hours (987 sentences in the prompt set [V S12]).
8. **Pidgin teachers on YouTube** (Sit With Nwanneka, Pidgin English School, Breaking Down Nigerian Pidgin) [V S18]:
   native review, creator partnerships.
9. **Comedy creators** (Mark Angel, Sabinus, Taaooma, Mr Macaroni) [V S18]: licensed clips for marketing.
10. **Nigerian diaspora student societies** in the UK and US: heritage-learner testing.

---

## 7. Risks, and what "full launch level" needs that does not exist yet

| # | Gap or risk | Why it matters | Mitigation | Tag |
|---|---|---|---|---|
| 1 | **No real-speech ASR numbers** | CER 4.6 is on Meta's own test set; real skits are fast, noisy and code-switched | Test set and bake-off (§4) | [I] |
| 2 | **No spelling normalisation table** | Grader, captions, frequency list and TTS dictionary all depend on it | Build first, NLA review | *(judgement)* |
| 3 | **Frequency list is small** | UD is 101k words, mostly monologue life stories [M S15] | Clip-pool corpus pass (§2) | [M] |
| 4 | **No native-rated voice** | No vendor lists Naija [V S5]; English-model voices may read *dey* as "day" | Pronunciation dictionary + native rating of 3–5 voices; own voice fallback | [V/I] |
| 5 | **Kiri live calls** | Agents reject unlisted languages [V S23] | Own chunked loop, shared with jam/ht/ln | [I] |
| 6 | **LLM "English in disguise" and tropes** | Damages trust with the core audience | Style sheet, grammar-presence check, trope filter, review sampling (§5) | [I] |
| 7 | **No MT API cross-check** | Cloud Translation, NLLB lack `pcm` [V S9, S9c] | Second LLM family; BBC parallel articles for evaluation | [V] |
| 8 | **English share of feed content** | Many "Nigerian" channels are mostly English or Yoruba [I] | Per-clip Naija-share check from captions; allowlist by sampled share | [I] |
| 9 | **Kids and learner content is thin** | A1 feed needs slow, clear material [V S18 counts] | Commission stories; partner with Pidgin teachers; Okiri-made A1 clips | [V/I] |
| 10 | **Skit and lyric content** | Violence, stereotypes, drugs, sex | Content filter + human check | [I] |
| 11 | **Sensitive news** | Plateau attacks, insecurity, elections [V S19] | `social-checks` sensitive-topic gates; no humour on tragedy | [V] |
| 12 | **Heritage tone and placement** | School stigma | Level check, confidence track, family-tone Kiri | *(judgement)* |
| 13 | **Native reviewers** | Cultural risk is high | Volunteer heritage reviewers + NLA + paid creator review of launch content | *(judgement)* |
| 14 | **Rights for marketing clips** | Comedy and music are the best and most protected | Licensed creator partnerships; rights tier | [I] |
| 15 | **Pronunciation feedback less exact** | Tone analysis is contested; no single norm | Set-of-realisations scoring, pitch on minimal pairs only; accepted by the owner | *(judgement)* |
| 16 | **UD share-alike** | CC BY-SA on any shipped derivative | Keep counts server-side (`vocabulary-frequency-plan.md` §1.2) | [V S15] |

---

## 8. Build checklist, in order

Effort is engineering days for one person unless stated; all [I] estimates. Steps marked **(shared)** are the
same work as Patwa's (`docs/languages/jam.md` §8) and should be built once for both.

| # | Step | Depends on | Effort |
|---|---|---|---|
| 1 | Register `pcm` in the language configs (device and server), `recognisers.pcm = "chunked"`, display name "Nigerian Pidgin (Naija)" | — | 0.5 d (lead / backend owner) |
| 2 | **Spelling normalisation table** (BBC ↔ SNO ↔ UD ↔ English) and the normaliser **(shared code)** | — | 3–5 d + native review |
| 3 | **v0 frequency list from UD** + Common Voice transcripts, server-side | 2 | 1 d |
| 4 | **Real-speech test set**: 40–60 clips, about 30 min, transcribed by Nigerian transcribers; CV and ASR-1.0 test splits as read controls | 2 | 3 d + transcription |
| 5 | **ASR bake-off**: Omnilingual 300M/1B/7B, MMS `pcm`, 3 open fine-tunes, Scribe `en`, Deepgram `en`, Azure `en-NG`, merged route **(shared harness)** | 4 | 2 d |
| 6 | **Speech worker**: Omnilingual `pcm` in the chunked and caption pipelines, English-span merge, normaliser, confidence flags **(shared)** | 5 | 3–5 d |
| 7 | **TTS bake-off**: Eze, Rotimi Awaye + 3 educator voices × v3/v4 with the dictionary; Azure en-NG; MMS-TTS reference; native ratings | 2 | 2 d + ratings; own voice 2–3 weeks if needed |
| 8 | **Feed sourcing**: channel allowlist (§3) with Naija-share sampling, query bank, skit/lyric content filter, BBC Pidgin news route | 6 | 5 d |
| 9 | **Spoken corpus pass and re-ranked list**: 20 h, genre columns, `en`/`yo`/`ig`/`ha` tags | 6, 8 | 1–2 weeks |
| 10 | **Concept content**: A1–A2 through the generation pipeline with the Naija style sheet and grammar-presence check; then B1–B2 | 2, 3 | 1–2 weeks per two levels |
| 11 | **Kiri and scenes**: Naija prompt and style sheet, trope filter, chunked call loop, heritage tone | 6, 7 | 5 d |
| 12 | **Own ASR fine-tune** on CV `pcm` + ASR 1.0 + corrected captions, if step 5 shows Omnilingual below the floor | 5, 9 | 1–2 weeks |
| 13 | **Pronunciation card**: alignment on SNO forms, set-of-realisations scoring, pitch check on minimal pairs | 6 | 1–2 weeks |
| 14 | **Heritage placement check** | 10 | 3–5 d |
| 15 | **A1 content commissioning**: slow Naija stories and kids' clips with a partner (§3.1 gap) | §6 partners | ongoing |
| 16 | **Community**: NLA, NaijaSynCor, BBC Pidgin, Wazobia FM and creator outreach; volunteer reviewers | — (start week 1) | ongoing |
| 17 | **Marketing**: per-language account, voice, first ideas ("Can you understand this?" skit clips, BBC Pidgin news cards, Afrobeats lines), licensed creator clips | 7, 16 | ongoing |

**Critical path** *(judgement)*: 2 → 4 → 5 → 6 (about 3 weeks with transcription), shared with Patwa, then feed
and content in parallel. Kiri text chat can start after step 2; listening features after step 6; voice features
after the step 7 ratings.

---

## 9. Sources

All read or fetched on 8 December 2026 unless tagged otherwise.

| Key | Source |
|---|---|
| S1 | Omnilingual ASR README (Apache-2.0) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/README.md ; language ids (contains `pcm_Latn`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py ; per-language CER (`pcm_Latn,24.4,4.6`) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S2 | Omnilingual ASR corpus card tags (348 languages; no `pcm`) https://huggingface.co/api/datasets/facebook/omnilingual-asr-corpus |
| S3 | MMS-1b-all file list (`adapter.pcm.bin`, `adapter.pcm.safetensors`, `vocabs/pcm.txt`; cc-by-nc-4.0) https://huggingface.co/api/models/facebook/mms-1b-all ; vocabulary https://huggingface.co/facebook/mms-1b-all/resolve/main/vocabs/pcm.txt |
| S4 | MMS-TTS Nigerian Pidgin (VITS; cc-by-nc-4.0) https://huggingface.co/api/models/facebook/mms-tts-pcm |
| S5 | ElevenLabs models and languages (v4 lists Hausa; v3 lists Hausa and Yoruba; no Pidgin) https://elevenlabs.io/docs/models |
| S6 | ElevenLabs speech-to-text languages (Hausa Good; Igbo and Yoruba Moderate; no Pidgin) https://elevenlabs.io/docs/capabilities/speech-to-text |
| S7 | ElevenLabs voice library through the ElevenLabs connector: `languages: en`, `accent: nigerian` (100 on the first page, more available); search "pidgin" (Eze, Rotimi Awaye, and an unrelated Hawaiian voice). Read only, no credits |
| S8 | Azure Speech language support: speech-to-text `en-NG`; neural voices `en-NG-AbeoNeural`, `en-NG-EzinneNeural` https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S9 | Google Cloud Translation supported languages (no `pcm`) https://docs.cloud.google.com/translate/docs/languages |
| S9b | Google Translate, 110 new languages (27 June 2024; Jamaican Patois listed, Nigerian Pidgin not) https://support.google.com/translate/answer/15139004?hl=en |
| S9c | NLLB-200 language codes (no `pcm`) https://huggingface.co/facebook/nllb-200-distilled-600M/resolve/main/special_tokens_map.json |
| S9d | FLORES+ dev split (234 files, no `pcm`) https://huggingface.co/datasets/openlanguagedata/flores_plus ; Belebele data (123 files, no `pcm`) https://huggingface.co/datasets/facebook/belebele |
| S9e | Masakhane: MasakhaNEWS (`pcm` config, AFL-3.0) https://huggingface.co/datasets/masakhane/masakhanews ; MAFAND-MT (`pcm`, CC-BY-NC-4.0) https://huggingface.co/datasets/masakhane/mafand ; AfriSenti (`pcm` config) https://huggingface.co/datasets/masakhane/afrisenti |
| S10 | Wikipedia, "Nigerian Pidgin" (Ethnologue 26th ed.: 4.65M L1, 116M L2; dialects; BBC News Pidgin 2017; tone; no official status) https://en.wikipedia.org/wiki/Nigerian_Pidgin [secondary] |
| S11 | APiCS language 17 autoglossonyms "Broken, Pidgin" (see S17) |
| S12 | Common Voice languages API (`pcm`: contributable) https://commonvoice.mozilla.org/api/v1/languages ; statistics (16 h recorded, 13 h validated, 60 speakers, 987 sentences) https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | Nigerian Pidgin ASR 1.0 (CC BY 4.0; 2,708/677/892 utterances; LIG-Aikuma) https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 |
| S14 | Open models (Apache-2.0): https://huggingface.co/asr-nigerian-pidgin/pidgin-wav2vec2-xlsr53 ; https://huggingface.co/KhayaAI/w2v-bert-pcm ; https://huggingface.co/Axiveri/NaijaVox-2.0 . Dataset search https://huggingface.co/api/datasets?search=pidgin (TTS sets with MIT or no licence tag) |
| S15 | UD_Naija-NSC: README and LICENSE (CC BY-SA 4.0) and conllu files https://github.com/UniversalDependencies/UD_Naija-NSC ; [M] `text_orthographic` tiers of train/dev/test counted (9,240 sentences, 101,088 words, 4,709 types, 88 sound URLs); recordings host https://naijasyncor.huma-num.fr/ (reachable) |
| S16 | Ofulue & Esizimetor, *Guide to Standard Naijá Orthography* (NLA), IFRA-Nigeria https://ifra-nigeria.org/research/former-projects/89-guide-to-standard-naija-orthography-an-nla-harmonized-writing-system-for-common-naija-publications ; NLA background https://ifra-nigeria.org/former-research-programs/naijasyncor/naija-languej-akedemi [search summary] |
| S17 | APiCS Online, Nigerian Pidgin (language 17), Faraclas 2013, via CLDF https://github.com/cldf-datasets/apics ; https://apics-online.info/contributions/17 |
| S18 | YouTube channel search pages (https://www.youtube.com/results?search_query=…&sp=EgIQAg%253D%253D) parsed for channel handle and subscriber count, and channel pages fetched by handle (HTTP 200 vs 404), today |
| S19 | BBC News Pidgin home page https://www.bbc.com/pidgin (headlines read today) |
| S20 | FineWeb-2 `pcm_Latn` train parquet (ODC-By 1.0), downloaded and counted [M] https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/tree/main/data/pcm_Latn |
| S21 | Naija Wikipedia site statistics (1,743 articles) https://pcm.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics&format=json |
| S22 | FLEURS data folders (103; `kea_cv` the only creole) https://huggingface.co/api/datasets/google/fleurs/tree/main/data |
| S23 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only) |
| V-doc | `docs/language-opportunity-research.md` §3.3, §4 (its S28, S29); `docs/launch-languages.md` §2–§4; `docs/lingala-frequency.md`; `docs/languages/jam.md` |
