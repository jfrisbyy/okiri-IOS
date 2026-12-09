# Romanian (`ro`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/ro.md`, `notes/ro.md`, `phonology/ro.md`, `frequency/ro.md` and `reviews/ro.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ro.md` (201 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Romanian launches at **full launch level**, with no beta
label and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch
languages"). Standard Romanian is taught; Romanian as used in the Republic of Moldova is accepted.
This brief takes that as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Romanian is well served by vendors and rich in native media.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions (automatic captions exist for Romanian [V-doc:
  `language-expansion.md` row 23]), then ElevenLabs Scribe, which puts Romanian in its
  "Excellent" bucket (≤ 5% WER) [V S1]; Deepgram Nova-3 `ro` [V S3].
- **Live ASR:** Deepgram Nova-3 lists Romanian both as a monolingual model and in its multilingual
  set [V S3]; Scribe v3 Live multilingual mode [V-doc: `launch-languages.md` §2.5].
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 [V S2], with many native
  library voices labelled `ro-standard`, `ro-transylvanian` and `ro-banat` [V S9]; Azure
  `ro-RO-AlinaNeural`, `ro-RO-EmilNeural` and the MAI-Voice-2 voices Andrei and Elena [V S5];
  MMS-TTS `ron` (pre-commercial) [V S7].
- **Agents:** ElevenLabs Agents accept `ro` [V S8].
- **Pronunciation assessment:** Azure's pronunciation-assessment list does **not** include `ro-RO`
  [V S5]. The owner chose MMS-based scoring for every language anyway.
- **Open ASR:** Omnilingual `ron_Latn`, 363.9 training hours, CER 1.7 [V S6]; MMS adapter `ron`
  [V S7]; Apache-2.0 Whisper fine-tunes such as `readerbench/whisper-ro` [V, secondary S10].

**The real work is grammar and variety, not tooling.** Romanian has the article as an ending, a
genitive-dative case, clitic pronouns with doubling and *să* where other Romance languages use an
infinitive [I]. The map front-loads these and teaches the spoken forms first (*o să*, the compound
past, *ăsta*). Moldova is part of the standard, not a dialect add-on: Moldovan voices, media and
words appear from B1 and are accepted in grading from day one.

**What full launch still needs, in order** (§8):
1. Native reviewers: one from Romania, one from the Republic of Moldova, one with experience teaching
   Romanian as a foreign language.
2. A spoken frequency list from pool captions, OpenSubtitles and the CoRoLa oral component.
3. A `ro` entry in `speak.routing.recognisers` after a short bake-off on real clips from both countries.
4. Channel and news allowlists for Romania and Moldova (§3).
5. Native-written few-shots and the diacritic rules in generation and grading.
6. The pronunciation card on MMS or Omnilingual.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Romanian (*limba română literară*), the common standard of national
  TV and radio in Romania and the Republic of Moldova [I], taught in its real spoken form.
- **Moldova accepted.** Romanian as spoken and written in the Republic of Moldova is the same
  standard language. In March 2023 Moldova's Parliament passed a law replacing "Moldovan language"
  with "Romanian language" in its legislation, building on a 2013 Constitutional Court ruling
  [V, secondary S11]. Moldovan pronunciation, everyday words that differ and regional forms are
  accepted in grading and taught for recognition (map: `moldovan-standard-pronunciation`,
  `romania-moldova-lexical-variation`, `regional-morphology-recognition`).
- **Recognition only:** the literary simple past, regional morphology, non-standard forms the norm
  censures, older spellings, Moldovan Cyrillic in pre-1989 texts, and Cyrillic still used in the
  Transnistria region [I].
- **Orthography:** the Romanian Academy norm in DOOM3 (3rd edition, 2021) [I; site reachable S12]:
  *â* inside words and *sunt* (1993 rule), and *ș*, *ț* with a comma below [I].
- **Alphabet:** 31 letters, including *ă*, *â*, *î*, *ș*, *ț*; *k*, *q*, *w*, *y* in loanwords [I].
- **Typed answers** (§2.3): cedilla *ş* and *ţ* are accepted as the comma-below letters; answers
  without diacritics get a gentle prompt, and are accepted only where the missing diacritic does not
  change the word *(judgement)*.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never shown
to learners, and ranks lemmas.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Romanian captions first, then YouTube automatic captions through Supadata, then Scribe) | What learners actually hear, from Romania and Moldova | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** once large enough; tag country per clip |
| 2 | **OpenSubtitles Romanian** (OPUS) | Scripted film and TV dialogue | Large [I] | No formal licence; counts only, server-side, as `vocabulary-frequency-plan.md` §1.1 | Main volume source at the start |
| 3 | **CoRoLa oral component** (Romanian Academy institutes RACAI and IIT) | Broadcast and spoken Romanian | About 152 hours, partly aligned to transcripts [V, secondary S13] | IPR-cleared under protocols with each provider; query through the corpus platform | Spoken check on the ranking; confirm that counting is allowed |
| 4 | **Common Voice `ro`** | Read speech with transcripts | 25 validated hours, 465 speakers [V S14] | CC0 | ASR test material, not ranking |
| 5 | **Echo** (crowd-sourced, scripted, 14 domains) and **RO-N3WS** (broadcast news benchmark, 2026) | Speech for ASR tests | 378 h and over 126 h [V, secondary S10] | Licences to confirm | Bake-off test sets only |
| 6 | **CoRoLa written component**, **Romanian Wikipedia** (551,181 articles [V S15]), **FineWeb-2 `ron_Latn`** | Written register | Large | Per source (Wikipedia CC BY-SA 4.0; FineWeb-2 ODC-By [I]) | Reading-difficulty profile; never the ranking source |

### 2.2 What to build first

1. **Lemmatiser:** Stanza or spaCy Romanian models trained on the UD Romanian treebanks (check model
   and treebank licences [I]), with a full-form lexicon to resolve the enclitic article and case
   endings; dexonline's inflected forms as a candidate lexicon (licence to confirm [I]). Split
   hyphenated clitic clusters before tagging. **Effort:** 3–4 days [I].
2. **First list** from OpenSubtitles, then add the pool captions and re-rank. **Effort:** 2 days [I].
3. **Spoken-form table:** for the top 200 lemmas, the contracted and reduced forms the A1 concept
   `high-frequency-spoken-forms` teaches (*e*, *nu-i*, *n-am*, *îs*), checked by native reviewers from
   both countries. **Effort:** 2 days of reviewer time [I].
4. **Hand lists pinned:** numbers with their gender and the spoken teens, pronouns and clitics,
   particles (*hai*, *gata*, *păi*, *lasă*, *deci*), greetings and thanks.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** hyphen-aware tokenisation (clitic clusters such as *mi-a* and *l-am*
  are separate tokens); Stanza or spaCy Romanian (licences to confirm [I]); the full-form lexicon
  above.
- **Normalisation for grading:** Unicode NFC; map cedilla *ş* (U+015F) and *ţ* (U+0163) to comma-below
  *ș* (U+0219) and *ț* (U+021B) [I]; accept *î* inside words and *sînt* as older spellings with a
  note; the diacritic-missing rule in §1.
- **Input:** an *ă â î ș ț* key row in answer fields; tiles at A1 for clitic order and the article
  ending.
- **Romance contamination check:** flag generated words that are Italian, Spanish or French rather
  than Romanian (a lexicon check against the Romanian list), and Russian loans in Moldovan contexts
  only where a reviewer has approved them [I].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Level | Notes |
|---|---|---|---|---|
| Learner | Learn Romanian with RomanianPod101 (`@RomanianPod101`) | 76.5K | A1–A2 | Explanations mostly in English |
| Learner | Learn Romanian with Nico (`@LearnRomanianwithNico`) | 43.1K | A1–B1 | Grammar and slow Romanian |
| Learner | Romanian Hub (`@RomanianHub`), RomanianAlive (`@RomanianWithGia`), Romanian with Corina (`@RomanianWithCorina`) | 15.5K, 13.8K, 7.93K | A1–B1 | Smaller; check activity |
| Learner | Romanian for migrants (`@Romanianformigrants`) | 8.21K | A1–A2 | Practical Romanian |
| Children | Purcelușa Peppa, official Romanian channel; Bobiță și Buburuză; Kids Planet Română | 108K, 213K, 226K | A1–A2 | Dubbed and Romanian cartoons; clear speech |
| Explainers | Simple History în Română (`@SimpleHistoryRO`) | 2.2K | B1–B2 | Dubbed history explainers |
| Broadcast, Romania | TVR (`@TVRcanaluloficial`), Știrile ProTV (`@StirileProTV`), Digi24 (`@digi24hd56`), Antena 3 CNN (`@Antena3CNN`), Kanal D Romania (`@KanalDRomania`) | 1.53M, 953K, 260K, 686K, 2.63M | B1–C1 | Public and commercial TV; check Digi24's official handle on its site |
| Broadcast, Moldova | Teleradio Moldova (`@TRMMDChannel`), Pro TV Chișinău (`@protvchisinau5284`), TVR Moldova (`@tvrmoldovaoficial`), Europa Liberă Moldova (`@europa-libera-moldova`) | 90.9K, 168K, 36.7K, 139K | B1–C1 | Moldovan voices and topics |
| Investigative | Recorder (`@RecorderNews`) | 266K | B2–C1 | Long-form reporting |
| Comedy and series | Las Fierbinți (`@LasFierbinti`) | 1.23M | B2–C1 | Rural comedy series; regional speech |
| Creators | Mircea Bravo (`@mirceabravo`), Selly (`@Selly`) | 1.32M, 3.95M | B1–C1 | Comedy sketches and youth creator; Selly's audience is young, filter topics |
| Talk and podcasts | Fain & Simplu cu Mihai Morar (`@fainsisimplu`), Acasă la Măruță (`@AcasaLaMaruta`) | 565K, 484K | B2–C1 | Long conversations |
| Radio | Europa FM (`@EuropaFMRomania`), Digi FM (`@digifmradio`) | 227K, 65.7K | B1–B2 | Radio shows and interviews |
| Sport | Gazeta Sporturilor (`@gazetagsp`) | 146K | B1–B2 | Football and sport news |

**Gaps:** a Romanian-language slow-news format for A2–B1 was not found [I]; Okiri's own
`social-news` items fill it. Several channels share names with unofficial copies; confirm handles on
the broadcasters' own sites.

### 3.2 Radio and TV

- **Romania:** TVR (public TV) and Radio România (public radio, with Radio România Actualități at
  https://www.radioromaniaactualitati.ro [V S17]); commercial Pro TV, Antena 1 and Antena 3 CNN,
  Digi24, Kanal D [I].
- **Moldova:** Teleradio-Moldova (Moldova 1 at https://moldova1.md [V S17]), Pro TV Chișinău, TVR
  Moldova; Radio Moldova [I]. Radio Chișinău's site did not respond today [V S17].
- Series and films learners seek out [I]: *Las Fierbinți*, the films of the Romanian New Wave
  (Mungiu, Puiu, Porumboiu), *Moromeții*. Official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S17] unless noted:
- **Romania, broadcast:** Știrile ProTV https://stirileprotv.ro, Digi24 https://www.digi24.ro.
  TVR Info https://www.tvrinfo.ro returned 403 behind a bot check [V S17]; check by hand.
- **Romania, online and press:** HotNews https://www.hotnews.ro, G4Media https://www.g4media.ro,
  Libertatea https://www.libertatea.ro, Adevărul https://adevarul.ro, Mediafax
  https://www.mediafax.ro, PressOne https://pressone.ro, Recorder https://www.recorder.ro.
- **Agencies and public:** Agerpres https://www.agerpres.ro, Radio România Actualități.
- **Europa Liberă** (RFE/RL Romanian service) https://romania.europalibera.org, also covering
  Moldova.
- **Moldova:** Moldova 1 https://moldova1.md; NewsMaker https://newsmaker.md (its home page title is
  in Russian today [V S17]; use its Romanian section only); Ziarul de Gardă https://www.zdg.md
  returned 403 behind a bot check [V S17].
- **Tabloids and partisan outlets:** B2+ only, with careful topic filtering; the trust ranking is set
  by native reviewers.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets; this
list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Romanian-language pop and folk are strong [I]. Artists to curate (channels found today [V S16]):
Andra (2.15M), Carla's Dreams (1.91M, from Moldova), Irina Rimes (929K, from Moldova), The Motans
(613K, from Moldova), Subcarpați (370K, folk-electronic). Classics and folk to add [I]: Maria Tănase,
Phoenix, Holograf, Zdob și Zdub (Moldova), Fuego for older audiences. Many internationally known
Romanian acts sing in English (for example INNA) [I]; the music card needs Romanian lyrics
specifically.

**Manele** are among the most-streamed genres (Sorinel de la Plopeni, 715K [V S16]) and are part of
real Romanian culture, with Roma and Balkan roots [I]. They are also the subject of class and ethnic
prejudice in public debate [I]. Okiri treats them as music like any other: never mocked, never used
as a joke about a community; lyrics are filtered like any lyrics (some are explicit), and they are
C1 material because of fast, slangy language *(judgement)*.

Embed official uploads only; two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Fain & Simplu, Acasă la Măruță and other talk formats on YouTube [V S16].
- Radio România and Europa FM shows as podcasts [I].
- Romanian learner podcasts (RomanianPod101) for A1–A2 [V S16 for the channel].

### 3.6 Marketing fit

- About 0.88M Duolingo learners of Romanian from English [V-doc: `language-expansion.md` row 23].
- The Romanian diaspora (Italy, Spain, Germany, the UK and elsewhere) and their partners and children
  [I]; heritage learners want real speech and Moldovan and Romanian media.
- People moving to Romania or Moldova for work or study; Moldova runs a national Romanian curriculum
  for adult migrants (A1–B2) and state B1 and B2 assessments for adults [V, through search S18].
  Frame Okiri as practice, never as test preparation it cannot guarantee.
- Spanish, Italian, French and Portuguese speakers: "you already know half the words"
  `social-viral` hooks; the article on the end of the word; *o să*; the gendered numbers. Keep them
  affectionate and accurate (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe v3** (Romanian "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `ro`. 4. **Own:** an Apache-2.0 Whisper fine-tune (for example `readerbench/whisper-ro`, author-reported 8.6 WER on Echo and 5.4 on RSC) only if the bake-off justifies it | YT [V-doc: `language-expansion.md`]. Scribe [V S1]. Deepgram [V S3]. Whisper fine-tune [V, secondary S10] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `ron_Latn` (363.9 h, CER 1.7, Apache-2.0). **MMS-1b-all** adapter `ron` (CC BY-NC, pre-commercial). **Whisper** v2 FLEURS WER 14.4 | [V S6], [V S7], [V-doc: `language-expansion.md`] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which lists Romanian [V S3]; if it returns per-word language tags for `ro`, set `ro: "liveTagged"`; (b) **Deepgram Nova-3 `ro`** monolingual as `liveTarget`; (c) **Scribe v3 Live** multilingual mode. Plus LLM span detection after the session, as every tier | [V S3]; test per-word tags [I] |
| **ElevenLabs Agents** | `ro` accepted | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live). Native library voices labelled `ro-standard` (for example Antonio, Robert, Riko, Bibi, Alexa), `ro-transylvanian` (Amalia, Stefan, Paul) and `ro-banat` (Dede): standard voices for teaching, regional ones for C1 listening. 2. **Azure** Alina, Emil, and MAI-Voice-2 Andrei and Elena. 3. **MMS-TTS** `ron` pre-commercial, for pronunciation references only. **Gap:** no library voice is labelled Moldovan; design or record one for Moldovan content | [V S2], [V S9, read-only search, no credits], [V S5], [V S7] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement for MMS. Scored: *ă* and *î*, *ș* and *ț*, hard and soft *c* and *g*, stress, inserted vowels. Feedback only: intonation and regional variants. Azure pronunciation assessment does not cover `ro-RO` | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch:** 40 real clips (20 from Romania, 20 from Moldova: vlogs, news,
talk shows, one regional comedy), 40 Common Voice `ro` sentences and 50 learner lines; systems: YT
captions, Scribe v3, Deepgram Nova-3 (`ro` and `multi`), Omnilingual, MMS, a Whisper fine-tune. Score
WER and CER, diacritic error rate separately (systems that drop *ș* and *ț* look fine on WER after
normalisation but produce unusable captions) [I], and WER on Moldovan clips separately.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). `language-expansion.md` scores
Romanian 3 on LLM and MT quality (2023 LLM/MT ratio 1.00) [V-doc].

**Known failure modes** [I], checked by the automated audits:
- **missing or cedilla diacritics** in generated text: normalise and reject text without *ă*, *â*,
  *î*, *ș*, *ț* where they are required;
- **Italian, Spanish or French words** leaking into Romanian: the lexicon check in §2.3;
- **written-register Romanian in dialogue** (*voi merge*, *acesta*, the gerund) where speech uses *o
  să*, *ăsta* and a clause: a register rule per level in the generation prompt;
- **wrong article or case endings** on rarer nouns, and the colloquial *care* without *pe* in
  formal text;
- English calques in idioms; stiff *dumneavoastră* where *tu* is natural.

Kiri's Romanian persona: *tu* with the learner (as most apps and creators do [I]), warm and lightly
ironic, *dumneavoastră* for in-character scenes with officials, shops and older people. A native
reviewer samples generated content during the launch window as a quality step, not a beta label.

**Translation:** Google Translate and DeepL both support Romanian [I]; use them as cross-checks.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Romania and Moldova.** The relationship, the language name and history (including the Soviet
  period and the Moldovan Cyrillic alphabet) are politically sensitive. Okiri uses "Romanian" for the
  language everywhere, as Moldovan law now does [V, secondary S11], presents Moldovan speech as
  standard Romanian with its own accent and words, never as a corruption, and never auto-publishes
  items on unification, Transnistria or Russia (`social-checks` never-auto list).
- **Roma people.** Never conflate Romanians and Roma, never use slurs or stereotypes, and treat Roma
  culture (including *manele*, §3.4) with respect. Items touching Roma communities are never
  auto-published.
- **Hungarian minority and Transylvania.** Romania has a large Hungarian-speaking minority [I];
  history (Trianon, 1918) and place names are sensitive. Neutral treatment; never auto-publish.
- **Stereotypes abroad** (Dracula, crime, migration): Okiri does not use them in marketing. Romanian
  creators' own humour about them is fine as source material when the creator's intent is clear.
- **Communism and 1989**, the Orthodox Church, politics and corruption scandals: balanced outlets,
  never auto-published.
- **Regional humour.** Jokes about Moldovans, Oltenians or Ardeleni are common in Romanian comedy
  [I]; Okiri does not make them itself and tags such clips C1.

**Community partners:** teachers of Romanian as a foreign language (university preparatory-year
programmes in Romania [I]; the Romanian Language Institute's courses abroad [I]); Moldovan teachers
of the national curriculum for adult migrants [V, through search S18]; RACAI (CoRoLa) as a data
source, not an endorser.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Grammar wall at A2** (case endings and clitics together) [I] | Drop-off after the first month | Spoken chunks first; tiles for clitic order; clips chosen for repeated patterns |
| **Diacritic errors** in captions, generation or learner input | Captions and items that natives notice at once | Diacritic error rate in the bake-off; normalisation (§2.3); generation checks (§5) |
| **Moldova under-represented** | Moldovan users feel the app is "for Romania"; wrong grading of Moldovan forms | Country tag per clip; quota of Moldovan clips at B1+; Moldovan reviewer; no Moldovan TTS voice yet (§4) |
| **Romance contamination** in generated text [I] | Spanish or Italian words in Romanian items | Lexicon check; native few-shots |
| **Sensitive topics** (Moldova, Roma, Hungarian minority, politics) | Trust risk | Never-auto list; respectful wording reviewed by natives |
| **Licences:** OpenSubtitles has no formal licence; CoRoLa counting terms; Echo and RO-N3WS licences unknown; MMS is CC BY-NC | Legal exposure | Counts only, server-side; confirm CoRoLa terms; test-set use only; Omnilingual for commercial release |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers from both countries; the spoken
frequency list and spoken-form table; bake-off results and the `ro` recogniser entry; the allowlists;
few-shots and the diacritic and contamination checks; the pronunciation card; a Moldovan-accented
voice; authored content for 201 concepts; store listing, marketing copy and the Romanian social
accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit three native reviewers** (Romania, Moldova, one RFL teacher). Verify the map's forms and judgement calls 1–6 | 4–6 days reviewer time | — |
| 2 | **Add `ro` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, *ă â î ș ț* key row, diacritic normalisation and typed-answer rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag level band and country | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction with diacritic restoration | 1–2 days (shared infrastructure) | 2 |
| 5 | **Lemmatiser and frequency list** (hyphen-aware tokeniser, lexicon, OpenSubtitles, pool, CoRoLa check), spoken-form table | 6–8 days | 3, 4 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.ro` | 2–3 days | 4 |
| 7 | **LLM setup:** few-shots, register rules per level, diacritic and contamination checks | 2–3 days | 1, 5 |
| 8 | **Grader rules:** diacritics, cedilla letters, older spellings, Moldovan variants, clitic-order matchers | 3–4 days | 5 |
| 9 | **Concept bundle and content:** load 201 rows; author A1–B1 first (134 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Romanian persona, voice choice (a `ro-standard` library voice), a designed or recorded Moldovan voice for Moldovan scenes, scenarios set in both countries | 2–3 days | 6, 7 |
| 11 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio (MMS-TTS `ron` pre-commercial, EL v4 after) | 4–5 days | 5 |
| 12 | **Marketing:** Romanian accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks`, store listing | 3–5 days | 3, 10 |
| 13 | **Launch audit:** native review of a sample from every content type, from both countries | 2 days | all |

**Rough total:** about 47–66 working days across parallel tracks [I]. Steps 4, 6 and 11 share most
of their infrastructure with the other Latin-script launch languages.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Romanian `ron` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Romanian in Eleven v4, v4 Turbo, v3; in the 29 languages of Multilingual v2; Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Romanian `ro` in Nova-3 monolingual and in the Nova-3 multilingual set; Nova-2 `ro`): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: TTS voices `ro-RO-AlinaNeural`, `ro-RO-EmilNeural`, MAI-Voice-2 Andrei and Elena; `ro-RO` speech-to-text; pronunciation-assessment list without `ro-RO` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`ron_Latn` 363.9 h, CER 1.7): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `ron`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Romanian ASR, TTS and LID): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-ron` returned 429 (rate limit), existence from the coverage table only |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `ro` in `agentLanguages`, not in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `ro`, professional voices; read-only, no credits) |
| S10 | Romanian ASR (secondary, through search): `readerbench/whisper-ro` model card (Apache-2.0; Echo and RSC results) https://huggingface.co/readerbench/whisper-ro ; RO-N3WS broadcast news benchmark https://arxiv.org/abs/2603.02368 |
| S11 | Moldova language law (secondary, through search): RFE/RL https://www.rferl.org/a/moldova-parliament-approves-final-reading-romanian-language-bill/32321571.html ; Global Voices https://globalvoices.org/2023/03/27/moldova-refused-to-use-language-constructed-by-soviet-cultural-policy/ |
| S12 | DOOM3 https://doom.lingv.ro and dexonline https://dexonline.ro (reachable; contents not read) |
| S13 | CoRoLa https://corola.racai.ro (reachable); oral component and IPR model (secondary): https://aclanthology.org/L16-1399/ |
| S14 | Common Voice language stats (`ro`: 25 validated hours, 465 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | Romanian Wikipedia site statistics (551,181 articles): https://ro.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | News and broadcaster sites fetched by script for HTTP status and title: digi24.ro, hotnews.ro, g4media.ro, libertatea.ro, adevarul.ro, tvrinfo.ro (403), romania.europalibera.org, recorder.ro, radioromaniaactualitati.ro, zdg.md (403), newsmaker.md, moldova1.md, radiochisinau.md (522), agerpres.ro, mediafax.ro, stirileprotv.ro, pressone.ro, antena3.ro |
| S18 | Moldova, national curriculum of Romanian for adult migrants and refugees (A1–B2), with the Council of Europe: https://rm.coe.int/curriculumul-national-la-limba-romana/48802e12a5 ; state B1 test: https://ance.gov.md/sites/default/files/b1.pdf (through search) |
| — | Repository: `docs/language-expansion.md` (Romanian row 23), `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md` §1, `docs/redesign-pass3-notes.md`, `docs/curriculum/ro.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/ro.md`.
