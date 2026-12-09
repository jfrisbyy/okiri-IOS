# Afrikaans (`af`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/af.md`, `notes/af.md`, `phonology/af.md`, `frequency/af.md` and `reviews/af.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/af.md` (193 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Afrikaans launches at **full launch level**, with no beta
label and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more
launch languages"). This brief takes that as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Afrikaans is easy to learn and well served for voices, but real-speech recognition is
weaker than for the big languages, and the language's history needs care.**

**Speech vendors:**
- **Captions:** ElevenLabs Scribe puts Afrikaans (`afr`) in its **"Good" bucket (> 10% to
  ≤ 20% WER)**, not "Excellent" [V S1]; Deepgram Nova-3 `af` and `af-ZA` [V S3]; Azure `af-ZA`
  speech-to-text [V S5].
- **Live ASR:** Deepgram Nova-3 lists Afrikaans in both its monolingual set and its
  multilingual code-switching set [V S3], which suits South African speech, where English is
  mixed in often [I].
- **TTS:** ElevenLabs v4, v4 Turbo and v3 [V S2]; **not** Multilingual v2 or Flash v2.5 [V S2].
  Six professional library voices, all labelled `af-standard` [V S9]; Azure `af-ZA-AdriNeural`
  and `af-ZA-WillemNeural` [V S5]. No MMS-TTS model [V S7].
- **Agents:** Afrikaans is **not** in Okiri's `agentLanguages` list [V S8]; untested.
- **Pronunciation assessment:** Azure's pronunciation-assessment list does **not** include
  `af-ZA` [V S5]. MMS-based scoring (the owner's choice for every language) has no vendor
  benchmark here.
- **Open ASR:** Omnilingual `afr_Latn`: 244.7 training hours, CER 4.7 [V S6]; MMS adapter `afr`
  [V S7]; the NCHLT Afrikaans Speech Corpus, about 56 hours of prompted read speech, CC BY 3.0
  [V S10].

**The real work:**
1. **Recognition on real clips.** "Good" is enough for captions with correction, but the bake-off
   must decide the routing, and a fine-tune on NCHLT plus pool audio may be needed.
2. **Dutch contamination** in generated text: LLMs mix Afrikaans and Dutch [I].
3. **Varieties.** Standard Afrikaans is taught; Kaaps and regional Afrikaans are accepted and
   respected (map, header). Only six standard voices exist, so Kaaps is never imitated with TTS.
4. **History.** Afrikaans was shaped by many peoples and is spoken by more coloured than white
   South Africans [V, secondary S11], but it is also associated with apartheid [I]. Content
   must be balanced (§6).

**What full launch still needs, in order** (§8):
1. Native reviewers (standard Afrikaans, plus a Kaaps-speaking reviewer).
2. A spoken frequency list from NCHLT, pool captions and VivA's spoken material.
3. A `af` entry in `speak.routing.recognisers` after a bake-off, and an Agents test.
4. Channel and news allowlists (§3) and the never-auto rules for political items.
5. Native-written few-shots and a Dutch contamination check.
6. The pronunciation card on MMS or Omnilingual.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Afrikaans (*Standaardafrikaans*), in the pronunciation of
  educated speech heard on RSG and kykNET [I], with the spoken patterns natives use (map,
  header).
- **Orthography:** *Afrikaanse Woordelys en Spelreëls* (AWS), 11th edition (2017), Taalkommissie
  of the Suid-Afrikaanse Akademie vir Wetenskap en Kuns; 457 rules against 355 in the previous
  edition [V, secondary S12].
- **Accepted:** the uvular *r* of the Swartland; *want* for *omdat*; *vir* before people;
  established English words in speech; Kaaps and regional features in spoken answers.
  **Recognition only:** Kaaps in depth (C1), old simple-past forms, early texts (map).
- **Kaaps:** a variety, not an error. Its first dictionary, compiled at the University of the
  Western Cape under Prof. Quentin Williams with the Heal the Hood Project, launched in April
  2026 [V, secondary S13].
- **Typed answers** *(judgement)*: missing diacritics (*ê*, *ë*, *ô*, *û*, *î*) get a gentle note,
  not a fail; the apostrophe in *'n* accepted in any of its common forms (§2.3).

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks lemmas, with compounds split and separable verbs rejoined
(map §3).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Afrikaans captions first, then YouTube automatic captions through Supadata, corrected) | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **VivA corpus portal** (Virtuele Instituut vir Afrikaans) | Written and transcribed spoken Afrikaans, lemmatised and tagged | About 300M tokens; lemmatisation about 90% accurate [V, secondary S14] | Query access; terms for derived frequency lists to confirm [I] | Spoken subcorpora for ranking if VivA agrees; written for the difficulty profile |
| 3 | **NCHLT Afrikaans Speech Corpus** (SADiLaR) | Prompted read speech, 3–5 word prompts | ~56 h; test suite of 8 speakers [V S10] | **CC BY 3.0** [V S10] | ASR fine-tuning and tests; not a ranking source (prompted, not conversation) |
| 4 | **NCHLT Afrikaans Auxiliary Speech Corpus** (SADiLaR) | Further recordings | Not checked | Terms to read [V S10 exists] | ASR fine-tuning |
| 5 | **SADiLaR spoken data corpus project** (Afrikaans, Setswana, Sesotho sa Leboa; from 2020), with a focus on under-documented varieties | Spontaneous and community speech | Not checked | To check | Ranking and Kaaps listening material if released [V, secondary S14] |
| 6 | **OpenSubtitles `af`** (OPUS) | Film and TV dialogue | Not checked (OPUS unreachable today) | Subtitle rights unclear | Volume source, down-weighted [I] |
| 7 | **Leipzig Corpora Collection**, Afrikaans news and web | Written register | Not checked (bot check today) | Largely CC BY [I] (verify) | Difficulty profile only |
| 8 | **NCHLT annotated text corpus** and **UD Afrikaans-AfriBooms** | Tagged and parsed text for the lemmatiser | Small | CC BY 2.5 ZA (SADiLaR record) and CC BY-SA 4.0 (UD release) [V, secondary S15] | Lemmatiser and tagger training, not ranking |
| 9 | **FLEURS `af_za`**, **Common Voice `af`** | Read speech | FLEURS small; Common Voice 1 validated hour, 71 speakers [V S16] | CC BY 4.0 [V-doc]; CC0 | ASR tests |

### 2.2 What to build first

1. **Lemmatiser:** Stanza's Afrikaans model (Apache-2.0 code [V S17]; trained on AfriBooms,
   CC BY-SA data) or the NWU CTexT Afrikaans lemmatiser via SADiLaR (licence to check [I]),
   plus a compound splitter, separable-verb rejoining and a diminutive rule (map §3).
   **Effort:** 4–5 days [I].
2. **First list** from pool captions plus VivA's spoken material (if permitted), then re-rank as
   the pool grows. **Effort:** 2–3 days [I].
3. **English-span tagger** for mixed speech, and a **Dutch flag** (words found in a Dutch
   lexicon but not an Afrikaans one). **Effort:** 2 days [I].
4. **Hand lists pinned:** numbers (units before tens), pronouns, *nie*, attitude words (*mos*,
   *sommer*, *darem*, *nogal*), greetings, *oom* and *tannie*.

### 2.3 Engine notes (Latin script; no script track)

Afrikaans uses the Latin alphabet with diacritics, so it needs **no script track, no reading
aids and no finger tracing** *(judgement)*.
- **Tokeniser:** handle the apostrophe forms (*'n*, *daar's*), hyphenated forms, and diacritics;
  normalise the curly and straight apostrophes and the deprecated single character U+0149
  (ŉ) to *'n* [I].
- **Normalisation for grading:** Unicode NFC; missing diacritics tolerated with a note; AWS
  variant spellings accepted; capitalisation after a sentence-initial *'n* (the next word takes
  the capital) [I] (verify against AWS); spoken patterns (*want*, *vir*, *ma-hulle*) accepted.
- **Input:** a diacritics key row (*ê ë ô û î ï á é*) in answer fields; tiles at A1 for V2 and
  for the two *nie*'s.
- **Fonts:** system fonts cover all AWS characters [I].
- **Dutch contamination check:** flag generated or typed words found in a Dutch lexicon but not
  in the Afrikaans lexicon (AWS word list access to check; otherwise the lemmatiser lexicon plus
  WAT lookups) [I].
- **Feed cards that apply:** the standard Latin set; no script cards.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S18]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S18] | Level | Notes |
|---|---|---|---|---|
| Learner | AfrikaansPod101 (`@AfrikaansPod101`) | 73.8K | A1–A2 | Explanations mostly in English |
| Learner | Your Afrikaans Channel (`@YourAfrikaansChannel`), Learn Afrikaans (`@LearnAfrikaans-1`), Let's Learn Afrikaans (`@LetsLearnAfrikaans`), Learn Afrikaans (`@LearnAfrikaansOfficial`) | 9.45K, 6.87K, 6.75K, 3.37K | A1–A2 | Small; check activity and quality |
| Learner, podcast | Afrikaans with Lindie (`@afrikaanswithlindie`) | 4.06K | A2–B1 | Slow Afrikaans |
| Children | Juffrou Linky (`@juffroulinky`), Afrikaans for Kids (`@AfrikaansforKids`), RoboFuse – Afrikaans (`@RoboFuse_Afrikaans`) | 68.7K, 5.38K, 6.38K | A1–A2 | Songs and lessons for children |
| Broadcast | kykNET (`@kyknet`), kykNET Argief (`@kykNETArgief`), Die GROOT Ontbyt (`@diegrootontbyt`) | 235K, 27.5K, 36.8K | B1–C1 | The main Afrikaans TV channel, its archive, and its breakfast show |
| News | SABC Nuus (`@SABCNuus`) | 61.3K | B1–C1 | Public broadcaster's Afrikaans news |
| News | Netwerk24 Video (`@Netwerk24Video`), Maroela Media (`@MaroelaMedia`), Die Burger (`@DieBurgerWeb`) | 48.3K, 26.9K, 9.2K | B1–C1 | Newspaper and news-site video |
| Radio | RSG (`@zarsg`) | 10.7K | B1–C1 | Radio Sonder Grense |
| Music, concerts | Afrikaans is Groot (`@AfrikaansIsGroot`) | 257K | B1–B2 | Concert series clips |
| Comedy | Schalk Bezuidenhout (`@schalkiebez`), The Corné and Twakkie Show (`@CorneTwakkie`) | 12K, 2.95K | B2–C1 | Stand-up and sketch comedy |

**Gaps:** no large Afrikaans vlogger or explainer channel came up by search today [V S18]; ask
reviewers for creators. Sport channels found (rugby) did not show their language; check before
allowlisting.

### 3.2 Radio and TV

- **RSG** (Radio Sonder Grense, SABC's national Afrikaans station): https://www.rsg.co.za
  (reachable [V S19]); talk, news, drama, music.
- **kykNET** (DStv, MultiChoice): the main Afrikaans TV channel family [I]; website timed out to
  the script [V S19].
- **SABC** TV news in Afrikaans (SABC Nuus) [V S18].
- **Namibia:** the NBC's Afrikaans radio service [I] (verify name and site).
- Series and films learners seek out [I]: kykNET dramas and soaps, *Fiela se Kind*, *Kanarie*;
  official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

- **Maroela Media** https://maroelamedia.co.za: free Afrikaans news site; returned 403 to the
  script (bot protection) [V S19].
- **Netwerk24** https://www.netwerk24.com: Media24's paywalled Afrikaans news, home of *Die
  Burger*, *Beeld*, *Volksblad* and *Rapport* [I]; returned 403 to the script [V S19].
- **SABC Nuus** via YouTube [V S18]; **RSG** news bulletins [I].
- **LitNet** https://www.litnet.co.za (200 [V S19]): literature, opinion and culture; B2–C1.
- **Namibia:** *Republikein* [I] (verify).
- **Easy news:** none found [I]; Okiri's own graded rewrites fill A2–B1.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
this list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Afrikaans music is a large, active market [I]. Channels found today [V S18]: Robbie Wessels
(104K), Appel (87.5K), Bok van Blerk (77.8K), Riaan Benadé (65.1K), Spoegwolf (62.3K),
Refentse (35.7K), Karen Zoid (30.7K), YoungstaCPT (154K; Cape Town rap, Kaaps and English,
C1). Classics and others [I]: Koos Kombuis, Laurika Rauch, Jitsvinger (Kaaps hip hop), Early B,
Brasse vannie Kaap. **Curation note:** some songs are tied to Afrikaner-nationalist politics or
controversy [I]; the music card picks songs, not whole catalogues, and a reviewer checks each
pick. Two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Afrikaans with Lindie [V S18] for learners; RSG's programmes as podcasts [I].
- Several South African podcasts that came up by search could not be confirmed as Afrikaans
  [V S18]; check language before allowlisting.

### 3.6 Marketing fit

- **Duolingo does not offer an Afrikaans course** [I] (verify); AfrikaansPod101 is the main
  learner channel.
- **Audiences** [I]: English-speaking South Africans and Namibians who studied Afrikaans at
  school and want to speak it; partners and families; people moving to the Western Cape; the
  diaspora in the UK, Australia and New Zealand and their children; Dutch and Flemish speakers
  (not a served native language, but a likely audience).
- Hook: Afrikaans is often called one of the easiest languages for English speakers (FSI
  category I, as I recall [I]): one article, no person endings, one past tense.
- `social-viral` hooks: the double *nie*, *lekker*, *ja-nee*, *nou-nou* and *net-nou*. Warm,
  never mocking (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions (Afrikaans support [I], verify). 2. **Deepgram Nova-3** `af`. 3. **ElevenLabs Scribe v3** ("Good", > 10–20% WER). 4. **Azure** `af-ZA`. 5. **Own:** Omnilingual or Whisper fine-tuned on NCHLT (CC BY 3.0) plus corrected pool audio. LLM correction pass on every caption | [V S3], [V S1], [V S5], [V S10] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `afr_Latn` (244.7 h, CER 4.7, Apache-2.0). **MMS-1b-all** adapter `afr` (CC BY-NC, pre-commercial) | [V S6], [V S7] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which lists Afrikaans [V S3]; if it returns per-word language tags for `af`, set `af: "liveTagged"` (a good fit for Afrikaans–English mixing); (b) **Nova-3 `af`** as `liveTarget`; (c) **Scribe v3 Live**. LLM span detection after every session | [V S3]; tags to test [I] |
| **ElevenLabs Agents** | **Not in `agentLanguages`** [V S8]. Test now; until then, calls use the chunked journal path | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live; v3 also). Library voices, all `af-standard`: Antoinette, Nicholas Kloppers, Liam, Elsa, Annabel, Frederik. 2. **Azure** Adri and Willem. No MMS-TTS. No Kaaps or regional voice exists, so Kaaps content uses real recordings only *(judgement)* | [V S2], [V S9, read-only search, no credits], [V S5], [V S7: `mms-tts-afr` 401] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual as the commercial replacement. Scored: fricative *g*, *'n* as schwa, vowel length, diphthongs, word stress. Feedback only: *r* (uvular accepted), intonation, aspiration, regional features. No Azure benchmark for `af-ZA` | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate as a cross-check (Afrikaans supported [I]); DeepL coverage to check [I] | [I] |

**Bake-off (LX-2), before launch:** 40 real clips (kykNET and SABC Nuus segments, vlogs, comedy,
one Kaaps clip, one Namibian clip), 40 FLEURS `af_za` sentences, 40 NCHLT test-suite prompts and
50 learner lines; systems: YT captions, Deepgram Nova-3 (`af` and `multi`), Scribe v3, Azure,
Omnilingual, MMS. Score WER and CER overall and per variety, and English-span tagging
separately. If no system is under about 15% WER on the real clips, budget the NCHLT fine-tune
(§8 step 7) [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4) *(judgement)*: Afrikaans is
close to Dutch and well represented in LLM training data [I], and `language-expansion.md` did not
score it. If the launch audit finds more than occasional Dutch contamination, move it to tier 2
(frontier writer).

**Known failure modes** [I], checked by the automated audits:
- **Dutch words, spellings and grammar in Afrikaans** (verb person endings, *het* and *de*
  articles, Dutch spellings): the Dutch flag in §2.3;
- a missing second *nie*;
- written-register Afrikaans where speech would use the spoken pattern;
- English calques in idioms; stiff *u* in Kiri's casual lines.

**Kiri's Afrikaans persona** *(judgement)*: *jy* by default; warm and direct; uses *oom* and
*tannie* only for older scenario characters; standard Afrikaans with spoken patterns; never
imitates Kaaps. A native reviewer samples generated content during the launch window as a
quality step, not a beta label.

**Translation:** Google Translate supports Afrikaans [I]; cross-check only.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes:**
- **Whose language.** Afrikaans grew at the Cape from Dutch in contact with Khoekhoe languages,
  the Malay and Portuguese creole of enslaved people from Asia and Africa, and Bantu languages
  [I]. Some of its earliest written texts were in Arabic script, by Cape Muslims [I]. In the 2022
  census Afrikaans was the home language of about 10.6% of South Africans, third after isiZulu
  and isiXhosa [V, secondary S11]; a secondary source puts coloured speakers at 56% of home
  speakers [V, secondary S11; census basis unclear]. Content shows speakers from every community.
- **Apartheid and 1976.** Afrikaans was the language of the apartheid state for many, and the
  1976 Soweto uprising began as a protest against compulsory Afrikaans teaching [I]. Present the
  history plainly and with balance; never romanticise or demonise the language or its speakers.
- **Political flashpoints** (never auto-published, native review required) [I]: nationalist
  symbols and songs, land reform, farm attacks, university language policy, and claims about
  minorities. Balanced outlets only.
- **Kaaps:** treat it as a variety with its own literature, music and dictionary, never as
  comedy or "bad Afrikaans". A Kaaps-speaking reviewer signs off on Kaaps items.
- **Slurs:** South Africa has racist slurs with a violent history; they are recognition-only at
  C1 with context, never in exercises, never said by Kiri (map, `strong-language-awareness`).
- **Namibia:** Afrikaans is widely spoken there [I]; Namibian speakers and settings appear in
  content, with care around colonial history.
- **Everyday life** (braai, rugby, load-shedding, padstal) is good material; keep jokes warm and
  inclusive.

**Community partners:** the Taalkommissie and WAT as references (sources, not endorsers); VivA
and SADiLaR for data; UWC's Centre for Multilingualism and Diversities Research and the Kaaps
Woordeboek team for Kaaps guidance [V, secondary S13]; university Afrikaans-for-beginners
teachers as reviewers [I].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **ASR on real clips is only "Good"** for Scribe [V S1] | Caption errors, wrong taps | Bake-off; Deepgram and Azure in the mix; NCHLT fine-tune budgeted; LLM correction |
| **Dutch contamination** in generated text [I] | Content natives notice at once | Dutch flag; native few-shots; tier 2 fallback |
| **Few voices, all standard** [V S9] | Less voice variety; no regional voices | Rotate the six voices plus Azure; real clips for varieties |
| **Political and historical sensitivity** | Trust risk in South Africa | Never-auto list; balanced framing; reviewers from more than one community |
| **Kaaps misrepresented** | Offence to the communities it belongs to | Kaaps reviewer; real recordings only; respectful framing in the map |
| **Thin spontaneous-speech corpora** | Frequency list skewed to written or read speech | Pool captions as the main source; VivA and SADiLaR spoken data if permitted |
| **No Azure pronunciation benchmark** for `af-ZA` [V S5] | Harder to validate scoring | Native-rated test set of 100 learner utterances |
| **Agents untested** | Calls may not run on Agents | Test now; chunked path as fallback |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native and Kaaps reviewers; the spoken frequency
list; bake-off results, the `af` recogniser entry and the Agents test; allowlists and political
never-auto rules; few-shots and the Dutch check; the pronunciation card; authored content for
193 concepts; store listing, marketing copy and the Afrikaans social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (standard Afrikaans; one Afrikaans-for-beginners teacher; one Kaaps speaker). Verify the map's forms and judgement calls 1–7 | 3–5 days reviewer time | — |
| 2 | **Add `af` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, diacritics key row, typed-answer tolerance, apostrophe normalisation | 1 day | — |
| 3 | **Agents test** for `af` | 0.5 day | 2 |
| 4 | **Channel and news allowlist** from §3, reviewed; tag level band and variety | 2 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Deepgram or Scribe fallback, LLM correction, English-span tagging | 1–2 days (shared infrastructure) | 2 |
| 6 | **LX-2 bake-off** → set `speak.routing.recognisers.af` | 2–3 days | 5 |
| 7 | **If needed: NCHLT fine-tune** of Omnilingual or Whisper (CC BY 3.0 data), evaluated on real clips | 5–8 days | 6 |
| 8 | **Lemmatiser and frequency list** (Stanza or CTexT, compound splitter, pool, VivA if permitted), Dutch flag | 6–8 days | 4, 5 |
| 9 | **LLM setup:** few-shots, register rules, Dutch and double-*nie* checks | 2–3 days | 1, 8 |
| 10 | **Grader rules:** diacritic tolerance, spoken patterns, word-order matchers for V2, verb-final and the two *nie*'s | 3–4 days | 8 |
| 11 | **Concept bundle and content:** load 193 rows; author A1–B1 first (123 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Afrikaans persona, voice choice (an `af-standard` library voice), scenarios | 2 days | 3, 6, 9 |
| 13 | **Pronunciation card:** MMS scoring with Omnilingual fallback; native-rated test set | 4–6 days | 8 |
| 14 | **Marketing:** Afrikaans accounts, first `social-viral`, `social-news` and `social-song` items through `social-checks` with the political never-auto rules, store listing | 3–5 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample from every content type, including a Kaaps review | 2 days | all |

**Rough total:** about 50–75 working days across parallel tracks, the upper end if the NCHLT
fine-tune is needed [I]. The word-order grader and compound splitter can reuse the German and
Dutch work.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Afrikaans `afr` in "Good (> 10% to ≤ 20% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Afrikaans `af` in v4, v4 Turbo, v3; not in the Multilingual v2 list; Flash v2.5 = v2 languages plus Hungarian, Norwegian, Vietnamese): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Afrikaans `af`, `af-ZA` in Nova-3 monolingual; `af` in the Nova-3 multilingual list): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: `af-ZA` STT; TTS `af-ZA-AdriNeural`, `af-ZA-WillemNeural`; `af-ZA` absent from the pronunciation-assessment tab (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`afr_Latn` 244.7 h, CER 4.7): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S7 | MMS-1b-all model files (adapter `afr`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (`afr`: ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-afr` returned 401 |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `af` in neither `agentLanguages` nor `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `af`, professional voices; read-only, no credits): six voices, all `af-standard` |
| S10 | NCHLT Afrikaans Speech Corpus record (about 56 hours, test suite of 8 speakers, CC BY 3.0): https://repo.sadilar.org/handle/20.500.12185/280 ; auxiliary corpus https://repo.sadilar.org/handle/20.500.12185/522 |
| S11 | Census 2022 home-language figures (secondary): https://businesstech.co.za/news/lifestyle/724160/these-are-the-most-spoken-languages-in-south-africa/ ; https://southafrica-info.com/arts-culture/11-languages-south-africa ; primary release https://www.gov.za/sites/default/files/P03014_Census_2022_Statistical_Release.pdf (not read) |
| S12 | AWS 11th edition (secondary): https://en.wikipedia.org/wiki/Afrikaanse_Woordelys_en_Spelre%C3%ABls ; *Lexikos* review https://lexikos.journals.ac.za/pub/article/view/1419/873 |
| S13 | Kaaps dictionary (secondary): https://www.uwc.ac.za/news-and-announcements/news/kaaps-dictionary-launch-at-uwc ; https://capetowner.co.za/2026-04-24-kaaps-language-gains-formal-recognition-with-the-launch-of-its-first-dictionary/ ; 2021 project launch https://www.litnet.co.za/press-release-the-first-trilingual-dictionary-of-kaaps/ |
| S14 | VivA corpus portal (site reachable): https://viva-afrikaans.org ; corpus size and lemmatisation accuracy from https://ajol.info/index.php/splp/article/view/264094/249285 (via search); SADiLaR spoken data project https://sadilar.org/en/spoken-data-corpus/ |
| S15 | UD Afrikaans-AfriBooms (CC BY-SA 4.0): https://universaldependencies.org/treebanks/af_afribooms ; SADiLaR record (CC BY 2.5 ZA): https://repo.sadilar.org/items/9a11fbbf-f558-4b53-8eb1-34c3cf306bfb/full (via search) |
| S16 | Common Voice language stats (`af`: 1 validated hour, 71 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages ; FLEURS data folders (`data/af_za` present): https://huggingface.co/api/datasets/google/fleurs/tree/main/data |
| S17 | PyPI metadata: `stanza` 1.15.1 (Apache-2.0): https://pypi.org/pypi/stanza/json |
| S18 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S19 | Sites fetched by script for HTTP status: rsg.co.za (200), litnet.co.za (200), viva-afrikaans.org (200), wat.co.za (200), sadilar.org (200); maroelamedia.co.za and netwerk24.com (403); kyknet.dstv.com and sabcnews.com (no response) |
| — | Repository: `docs/launch-languages.md` §2–3, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/af.md`, `docs/curriculum/de.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Leipzig and OPUS could not be reached today. Nothing in the repository changed except this file
and `docs/curriculum/af.md`.
