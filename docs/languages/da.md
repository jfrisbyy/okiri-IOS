# Danish (`da`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/da.md`, `notes/da.md`, `phonology/da.md`, `frequency/da.md` and `reviews/da.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/da.md` (208 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Danish launches at **full launch level**, with no beta label
and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch
languages"). This brief takes that as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Danish is easy on vendors and hard on listening.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Danish in its
  "Excellent" bucket (≤ 5% WER) [V S1]; Deepgram Nova-3 `da` [V S3].
- **Live ASR:** Deepgram Nova-3 lists Danish in both its monolingual and its multilingual set
  [V S3]; Scribe v3 Live multilingual mode [V-doc: `launch-languages.md` §2.5].
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 [V S2], with many native
  library voices labelled Copenhagen, standard, Zealandic and Jutlandic [V S9]; Azure
  `da-DK-ChristelNeural` and `da-DK-JeppeNeural` [V S5].
- **Agents:** ElevenLabs Agents accept `da` [V-doc: `config.ts` `agentLanguages`].
- **Pronunciation assessment:** Azure lists `da-DK` [V S5], but the owner chose MMS-based
  scoring for every language; Azure is a benchmark at most.
- **Open ASR:** Omnilingual `dan_Latn`, 286.8 training hours, CER 5.0 [V S6]; MMS adapter `dan`
  [V S7]; the Danish Røst models from the CoRal project [V, secondary S10].

**The real work is listening.** Danish speech reduces heavily: whole syllables vanish, endings
merge and the soft d, vocalised r and stød separate spelling from sound [I]. Learners who read
well often cannot follow speech. The map therefore teaches the spoken forms of the most frequent
words from A1 and keeps A1–A2 feed clips subtitled.

**What full launch still needs, in order** (§8):
1. Native reviewers (Copenhagen standard, one with Danish-as-a-second-language teaching).
2. A spoken frequency list from Danish Dynaword's CC0 spoken subsets, lemmatised with COR.
3. A `da` entry in `speak.routing.recognisers` after a short bake-off on real clips.
4. Channel and news allowlists (§3).
5. Native-written few-shots and a Danish–Norwegian contamination check for generated text.
6. The pronunciation card on MMS or Omnilingual, with stød and intonation feedback-only.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Danish (*rigsdansk*), the modern Copenhagen-based standard of DR
  and TV 2 news [I]. Taught in its real spoken form, not a spelling pronunciation.
- **Accepted:** regionally coloured standard speech (Jutland, Funen, Bornholm), including little
  or no stød. **Recognition only:** the formal *De*, dialects and the urban multiethnolect (C1),
  Norwegian and Swedish (C1).
- **Orthography:** Dansk Sprognævn's *Retskrivningsordbogen* (RO), 5th edition, November 2024
  [V, secondary S11]. Since 2004 the comma before a subordinate clause is optional; the
  recommendation to omit it was withdrawn with the 2024 edition [V, secondary S11]. Both comma
  styles are accepted.
- **Alphabet:** 29 letters with *æ*, *ø* and *å*; *aa* survives in names and pre-1948 texts [I].
- **Typed answers** (§2.3): *ae*, *oe* and *aa* accepted for *æ*, *ø* and *å* with a gentle note
  *(judgement)*; plain *a* or *o* for them is wrong.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks lemmas.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Danish Dynaword `spont`** (Aarhus University conversation samples) | Spontaneous conversation | 1.56M tokens | CC0 | **Primary ranking source**, up-weighted [V S12] |
| 2 | **Danish Dynaword `opensubtitles`** | Scripted film and TV dialogue | 271.6M tokens | CC0 per the card | Main volume source; confirm the CC0 label (§7) [V S12] |
| 3 | **Okiri pool captions** (manual Danish captions first, then YouTube automatic captions through Supadata) | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | Re-rank once the pool is large enough |
| 4 | **Danish Dynaword `ft`** (Folketinget debates) and **`danske-taler`**, **`naat`** (speeches) | Formal speech | 114.1M, 8.7M, 0.29M tokens | CC0 | Formal spoken register; down-weighted [V S12] |
| 5 | **Danish Dynaword written subsets:** `tv2r` news (CC BY-SA 4.0), `nordjyllandnews` (CC0), `wikipedia` (CC BY-SA 4.0), books | Written register | 21.7M, 37.9M, 173M tokens | Per subset | Reading-difficulty profile; never the ranking source [V S12] |
| 6 | **COR**, *Det Centrale Ordregister* (Dansk Sprognævn and DSL) | Lemma ids, parts of speech, inflection | Whole vocabulary of RO [I] | Basic layer COR1 CC0; semantic extension CC BY-NC-ND | Lemmatiser lexicon and the key for every list; do not use the NC-ND layer [V, secondary S13] |
| 7 | **Common Voice `da`** | Read speech with transcripts | 13 validated hours, 302 speakers | CC0 | ASR test material, not ranking [V S14] |
| 8 | **CoRal** (Alexandra Institute) | Conversational and read-aloud speech | Not measured | OpenRAIL-D for v2: commercial use allowed but **speech synthesis and biometric identification forbidden** [V, secondary S10] | ASR evaluation only; never for voices or speaker identification |

### 2.2 What to build first

1. **Lemmatiser:** COR1 full-form lookup, with spaCy or Stanza as a fallback for unknown forms
   (§2.3). Particle verbs counted as their own lemmas; compounds split with a splitter before
   ranking, then frequent compounds added back (`curriculum/da.md` §3). **Effort:** 3–4 days [I].
2. **First list** from `spont` and OpenSubtitles, then add the pool captions and re-rank.
   **Effort:** 2–3 days [I].
3. **Spoken-form table:** for the top 200 lemmas, the reduced spoken forms the A1 concept
   `high-frequency-spoken-forms` teaches, checked by a native reviewer against `spont`.
   **Effort:** 2 days of reviewer time [I].
4. **Hand lists pinned** so a noisy corpus cannot drop them: numbers (with the score-based tens),
   pronouns, particles (`jo`, `da`, `nu`, `vel`, `nok`, `lige`, `bare`), greetings and thanks.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** COR1 (CC0) [V, secondary]; Stanza Danish models (Apache-2.0) and
  the UD Danish DDT treebank (CC BY-SA 4.0) [I]; spaCy `da_core_news_*` (check the model licence)
  [I]. Compound splitter needed, as for German.
- **Normalisation for grading:** Unicode NFC; *æ*, *ø*, *å* with *ae*, *oe*, *aa* tolerated in
  typed input with a note; RO variant spellings accepted; both comma systems accepted; capital
  *I* (plural you) not folded to lower case.
- **Input:** an *æ ø å* key row in answer fields for learners without a Danish keyboard; tiles at
  A1 for word order (V2 and *ikke* placement).
- **Danish–Norwegian contamination check:** flag generated or typed words found in Norsk Ordbank
  but not in COR (and the reverse for `nb`), since the two languages share most vocabulary and
  LLMs mix them [I].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S15]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S15] | Level | Notes |
|---|---|---|---|---|
| Learner | DanishClass101 (`@DanishClass101`) | 90K (search), 780K (channel page) | A1–A2 | Explanations mostly in English; counts differ by page |
| Learner | Danish Mastery (`@Danishmastery`) | 47.6K | A1–B1 | Grammar in English |
| Learner, input | Simple Danish Podcast (`@SimpleDanishPodcast`) | 6.38K | A2–B1 | Slow Danish |
| Learner, input | Danish Conversations (`@DanishConversations`) | 6.02K | A2–B1 | Real-Danish dialogues |
| Learner, input | Danish Practice (`@Danish.Practice`) | 7.22K | A2–B1 | Street-style practice |
| Learner | Learn Danish with Henrik (`@LearnDanishwithHenrik`), Danish Shadowing (`@DanishShadowing`) | 3.63K, 2.52K | A1–A2 | Small; check activity |
| Children | DR Ramasjang (`@DRRamasjang`), DR Minisjang (`@DRMinisjang`) | 13.7K, 66.7K | A1–A2 | Public-broadcaster children's TV |
| Children's news | Ultra Nyt (`@DRUltraNyt`) | 71K | A2–B1 | DR news for children aged 7–12 [V S16] |
| Youth and culture | DR P3 (`@DRP3`), P3 Essensen (`@p3essensen`) | 115K, 148K | B1–C1 | Music, interviews, explainers |
| Broadcast | DRTV (`@drtv_dr`) | 105K | B1–C1 | DR programme clips |
| Broadcast | TV 2 ECHO (`@TV2ECHO`), TV 2 Kosmopol (`@tv2kosmopol`), TV2 Nord (`@TV2Nordvideo`) | 57K, 59.2K, 48.1K | B1–C1 | TV 2 youth and regional (Nord gives North Jutland voices) |
| Comedy | Natholdet (`@Natholdet`) | 71.7K | B2–C1 | TV 2 late-night show |
| Creator | Rasmus Brohave (`@RasmusBrohave`) | 293K | B1–C1 | Popular Danish YouTuber |
| Sport | DBU (`@DBUTV`) | 58K | B1–B2 | Danish football association |
| Entertainment | Danmark har talent (`@DanmarkHarTalent`) | 116K | B1–B2 | Talent show clips |

**Gaps:** I did not find TV 2 Danmark's main news channel or an official DR News channel by
search [V S15]; several look-alike "DR Nyheder" channels are unofficial and must not be
allowlisted. Check handles on the broadcasters' own sites.

### 3.2 Radio and TV

- **DR** (public broadcaster): DR1, DR2, DR Ramasjang; radio P1 (talk), P3 (youth, music), P4
  (regional); DR LYD for radio and podcasts at https://www.dr.dk/lyd [V S17, site reachable].
- **TV 2** (https://www.tv2.dk [V S17]), with regional stations (TV2 Nord, TV 2 Kosmopol and
  others) [I].
- Series that learners seek out [I]: *Borgen*, *Forbrydelsen*, *Matador*, *Klovn*, *Rita*. Use
  official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S17] unless noted:
- **DR Nyheder** https://www.dr.dk/nyheder: public, neutral, the first choice.
- **TV 2 Nyheder** https://nyheder.tv2.dk.
- **Politiken** https://politiken.dk, **Berlingske** https://www.berlingske.dk,
  **Jyllands-Posten** https://jyllands-posten.dk: quality press, partly paywalled.
- **B.T.** https://www.bt.dk and **Ekstra Bladet** https://ekstrabladet.dk: tabloids; B2+ and
  careful topic filtering.
- **Information** https://www.information.dk returned 402 (paywall) [V S17].
- **Easy news:** DR Ultra Nyt https://www.dr.dk/ultra [V S17] for A2–B1. An easy-read adult news
  site (*Ligetil*) did not respond [V S17]; check.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
this list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

**Most internationally known Danish pop is sung in English** (for example MØ and Lukas Graham)
[I], so the music card needs Danish-language artists specifically [I]: Kim Larsen and Gasolin',
TV-2, Shu-bi-dua, Rasmus Seebach, Medina, Tobias Rahim, Gilli, Benjamin Hav, Andreas Odbjerg,
Hej Matematik, Ukendt Kunstner. Rap (Gilli, Benjamin Hav) carries multiethnolect features: C1
material, tagged. Embed official uploads only; two-line lyric limit (`social-song`).

### 3.5 Podcasts

- DR LYD's podcast catalogue (news, history, true crime) [V S17 for the site; titles I].
- Simple Danish Podcast [V S15] for A2–B1.
- B.T. (`@BTSocial`, 31.8K) and other publisher podcasts on YouTube [V S15].

### 3.6 Marketing fit

- About 0.91M Duolingo learners of Danish from English [V-doc: `language-expansion.md`].
- Newcomers preparing for Prøve i Dansk 1–3 and Studieprøven (A2/B1 to C1 [V S18]) are a
  clear, motivated audience; frame Okiri as practice, never as test preparation it cannot
  guarantee.
- Nordic-noir and *Borgen* fans; people moving to Copenhagen for work.
- `social-viral` hooks: the score-based numbers, the soft d, "what Danes actually say" versus
  spelling. Keep them affectionate, never mocking (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe v3** (Danish "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `da`. 4. **Own:** Røst v3 Whisper (CoRal), reported 11.6% CER conversational against 27.5% for Whisper large-v3, licence to confirm | Scribe [V S1]. Deepgram [V S3]. Røst [V, secondary S10]. YT automatic captions for Danish [V-doc: `language-expansion.md` row 22] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `dan_Latn` (286.8 h, CER 5.0, Apache-2.0). **MMS-1b-all** adapter `dan` (CC BY-NC, pre-commercial). **Whisper** v2 FLEURS WER 13.8 | [V S6], [V S7], [V-doc: `language-expansion.md`] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which now lists Danish [V S3]; if it returns per-word language tags for `da`, set `da: "liveTagged"`; (b) **Deepgram Nova-3 `da`** monolingual as `liveTarget`; (c) **Scribe v3 Live** multilingual mode. Plus LLM span detection after the session, as every tier | [V S3]; test per-word tags [I] |
| **ElevenLabs Agents** | `da` accepted | [V-doc: `config.ts`] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live). Library voices with accent labels `da-copenhagen` (Isabella, Brian, Frederik, Jonathan and others), `da-standard` (Susan, Børge, Mads), `da-zealandic` and `da-jutlandic` (Leif, Mathias): standard voices for teaching, regional ones for C1 listening. 2. **Azure** Christel and Jeppe. 3. No MMS-TTS voice for Danish | [V S2], [V S9, read-only search, no credits], [V S5], [V S7: `mms-tts-dan` not available] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement for MMS. Scored: vowel quality, soft d, stress, inserted vowels. Feedback only: stød, intonation, unit accent. Azure pronunciation assessment lists `da-DK` and can serve as a benchmark | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch:** 40 real clips (vlogs, DR and TV 2 segments, one regional
station), 40 Common Voice `da` sentences and 50 learner lines; systems: YT captions, Scribe v3,
Deepgram Nova-3 (`da` and `multi`), Omnilingual, MMS, Røst. Score WER and CER, and WER on the top
200 function words separately, because reduced function words are where Danish ASR fails [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). `language-expansion.md`
scores Danish 3 on LLM and MT quality (2023 LLM/MT ratio 0.99) [V-doc].

**Known failure modes** [I], checked by the automated audits:
- **Norwegian or Swedish forms leaking into Danish** (shared vocabulary, close spelling): the
  COR lexicon check in §2.3;
- written-register Danish where speech would use the spoken pattern (*ingen* for *ikke nogen*,
  *denne* for *den her*): a register rule in the generation prompt, per level;
- English calques in idioms; stiff formal address (*De*) in Kiri's lines.

Kiri's Danish persona: *du* always, first names, light dry humour, no *De*. A native reviewer
samples generated content during the launch window as a quality step, not a beta label.

**Translation:** Google Translate and DeepL both support Danish [I]; use them as cross-checks.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Humour and irony.** Danish humour is dry and ironic; Okiri's Danish voice can be light, but
  marketing must never mock the language's sound (the "potato in the mouth" jokes are a known
  irritant for some Danes). Affectionate, accurate, never sneering.
- **Hygge and Janteloven.** Both are real cultural ideas, but overused in foreign media; present
  them as concepts Danes themselves discuss, not as national character.
- **Greenland and the Faroe Islands.** Part of the Kingdom of Denmark with their own languages
  and self-government; never present Greenlandic or Faroese people as Danish by default, and
  treat colonial history and current politics with care. Never auto-publish.
- **Immigration and integration** dominate Danish political news; never auto-publish such items
  (`social-checks` never-auto list); balanced outlets only.
- **The multiethnolect** of younger urban speakers: describe it as a variety, avoid the
  pejorative popular labels, and do not use it for comedy.
- **Regions:** Jutlandic and Bornholm speech are not "wrong"; regional voices appear in C1
  content with respect.
- **The royal family** and the flag: neutral treatment.

**Community partners:** Danish-as-a-second-language teachers (language centres such as
Studieskolen [V S18 site exists]) as reviewers; Dansk Sprognævn and DSL as data sources (COR),
not endorsers; DR's Ultra Nyt team for permission questions on clips.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Danish listening wall** [I] | Drop-off at A1–A2 when real clips are fast and reduced | Spoken forms from A1; subtitled clips only at A1–A2; slow learner channels first; speech-rate thresholds set from Danish clips |
| **Function-word ASR errors** in fast speech | Wrong captions and wrong taps | Bake-off scores function words separately; Scribe first; LLM correction pass |
| **Danish–Norwegian contamination** in generated text [I] | Content that natives notice at once | COR / Norsk Ordbank lexicon check; native few-shots |
| **Music card thin** because major Danish artists sing in English [I] | Fewer music items | Curated Danish-language artist list (§3.4) |
| **Licences:** CoRal forbids TTS and biometrics; OpenSubtitles CC0 label needs confirming; COR.SEM is NC-ND | Legal exposure | Use CoRal for ASR evaluation only; confirm the Dynaword OpenSubtitles label; use COR1 only |
| **Stød and intonation not scorable** | Pronunciation card less exact | Feedback-only by design (map §4); owner accepted less exact feedback |
| **Sensitive news** (immigration, Greenland) | Trust risk | Never-auto list; balanced outlets |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers; the spoken frequency list and
spoken-form table; bake-off results and the `da` recogniser entry; the allowlists; few-shots and
the contamination check; the pronunciation card; authored content for 208 concepts; store listing,
marketing copy and the Danish social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit two native reviewers** (Copenhagen standard; one DSL teacher). Verify the map's forms and judgement calls 1–5 | 3–5 days reviewer time | — |
| 2 | **Add `da` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, *æ ø å* key row, typed-answer tolerance rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag level band and region | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction | 1–2 days (shared infrastructure) | 2 |
| 5 | **Lemmatiser and frequency list** (COR1, Dynaword spoken subsets, pool), spoken-form table | 6–8 days | 3, 4 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.da` | 2–3 days | 4 |
| 7 | **LLM setup:** few-shots, register rules, contamination check | 2–3 days | 1, 5 |
| 8 | **Grader rules:** variant spellings, both comma systems, *ae/oe/aa* tolerance, word-order matchers for V2 and *ikke* | 3–4 days | 5 |
| 9 | **Concept bundle and content:** load 208 rows; author A1–B1 first (133 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Danish persona, voice choice (a `da-copenhagen` or `da-standard` library voice), scenarios | 2 days | 6, 7 |
| 11 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio; stød as feedback | 4–6 days | 5 |
| 12 | **Marketing:** Danish accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 13 | **Launch audit:** native review of a sample from every content type | 2 days | all |

**Rough total:** about 45–65 working days across parallel tracks [I]. Much of steps 4, 6 and 11
is shared with Norwegian and Swedish.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Danish `dan` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Danish in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Danish `da`, `da-DK` in Nova-3 monolingual; `da` in Nova-3 multilingual; Nova-2): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: TTS voices `da-DK-ChristelNeural`, `da-DK-JeppeNeural`; pronunciation-assessment tab lists `da-DK` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`dan_Latn` 286.8 h, CER 5.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `dan`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Danish ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-dan` returned 401 |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `da` in `agentLanguages`, not in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `da`, professional voices; read-only, no credits) |
| S10 | CoRal and Røst: https://huggingface.co/CoRal-project/roest-v3-whisper-1.5b ; https://huggingface.co/datasets/CoRal-project/coral-v2 (OpenRAIL-D; speech synthesis and biometric identification not allowed), via search summaries |
| S11 | Comma rules and RO 2024 (secondary): https://lex.dk/komma ; Dansk Sprognævn https://dsn.dk |
| S12 | Danish Dynaword dataset card, per-source licence table: https://huggingface.co/datasets/danish-foundation-models/danish-dynaword |
| S13 | COR licences (secondary): https://ordregister.dk ; COR.SEM data management plan https://cst.ku.dk/projekter/centralt-ordregister-for-dansk/COR.SEM-datamanagementplan_final.pdf |
| S14 | Common Voice language stats (`da`: 13 validated hours, 302 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S16 | DR Ultra Nyt background (secondary): https://dds.dk/artikel/ned-i-ojenhojde-og-uden-en-loftet-pegefinger |
| S17 | News and broadcaster sites fetched by script for HTTP status and title: dr.dk, dr.dk/nyheder, dr.dk/lyd, dr.dk/ultra, tv2.dk, nyheder.tv2.dk, politiken.dk, berlingske.dk, jyllands-posten.dk, bt.dk, ekstrabladet.dk, information.dk (402), ligetil.dk (no response) |
| S18 | Ministry of Immigration and Integration, approved tests and CEFR levels: https://www.nyidanmark.dk/en-GB/Words-and-concepts/US/Diverse-US/Tests-equivalent-to-or-higher-than-the-Danish-language-test-1 ; Studieskolen levels https://www.studieskolen.dk/en/Dansk/om-kurserne/niveauer |
| — | Repository: `docs/language-expansion.md` (Danish row), `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md` §1, `docs/redesign-pass3-notes.md`, `docs/curriculum/da.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/da.md`.
