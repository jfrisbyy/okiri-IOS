# Norwegian Bokmål (`nb`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/nb.md`, `notes/nb.md`, `phonology/nb.md`, `frequency/nb.md` and `reviews/nb.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/nb.md` (211 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Norwegian launches at **full launch level**, with no beta
label and content as immersive as French or Spanish (`redesign-pass3-notes.md`, full launch
list). This brief takes that as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

**Language codes.** Okiri's file code is `nb` (Bokmål). Vendors mostly say `no`: ElevenLabs
models and Agents `no`, Deepgram `no`, Scribe `nor`, Whisper `no` (and `nn`), Azure and Google
`nb-NO`, Omnilingual `nob_Latn` (and `nno_Latn`), MMS `nob` (and `nno`), Common Voice `nb-NO`
(and `nn-NO`) [V S1–S7, S14]. `config.ts` lists `no` in `agentLanguages` [V S8]. **The config
and the bundle loader need one alias table, `no` → `nb`,** so no capability silently misses
Norwegian.

---

## 0. Summary

**Norwegian is easy on vendors, easy to read, and varied to hear.**

**Every speech capability has a commercial vendor:**
- **Captions:** YouTube captions, then ElevenLabs Scribe "Excellent" (≤ 5% WER) [V S1];
  Deepgram Nova-3 `no` [V S3]; NB-Whisper, the National Library's open Whisper models, which
  write Bokmål or Nynorsk text from dialect speech (Apache-2.0 on the current cards) [V,
  secondary S10].
- **Live ASR:** Deepgram Nova-3 lists Norwegian in both its monolingual and multilingual sets
  [V S3]; Scribe v3 Live multilingual mode [V-doc].
- **TTS:** ElevenLabs v4, v4 Turbo, v3 and Flash v2.5 (not Multilingual v2) [V S2], with native
  library voices labelled Oslo, standard, Bergen, Trøndersk and Northern [V S9]; Azure
  `nb-NO-PernilleNeural`, `nb-NO-FinnNeural`, `nb-NO-IselinNeural` [V S5].
- **Agents:** ElevenLabs Agents accept Norwegian as `no` [V-doc: `config.ts`].
- **Open ASR:** Omnilingual `nob_Latn`, 290.7 training hours, CER 5.9 [V S6]; MMS adapters `nob`
  and `nno` [V S7].

**The real work is variation.** Norway has no official spoken standard: dialects are used on
national TV, at work and in parliament, and there are two written standards, Bokmål and Nynorsk
[I; Nynorsk shares V S19]. The map teaches Bokmål writing with Eastern speech as the reference,
accepts every official Bokmål form, and brings dialect recognition and Nynorsk reading in at B1.
The pipeline has to tag every clip by dialect area and written standard.

**What full launch still needs, in order** (§8):
1. Native reviewers (one Eastern, one Western or Trøndelag speaker; one adult-education teacher).
2. The `no` → `nb` alias, and a `nb` entry in `speak.routing.recognisers`.
3. A spoken frequency list from NoTa-Oslo and NPSC, lemmatised with Norsk Ordbank.
4. Dialect and written-standard tagging for clips and articles.
5. Channel and news allowlists (§3).
6. Few-shots, a moderate-Bokmål style guide and a Danish contamination check for generated text.

---

## 1. Dialect and orthography

- **Written standard taught:** Bokmål in the official norm of 2005 with later adjustments, as in
  *Norsk Ordbank* and *Bokmålsordboka* (Språkrådet and the University of Bergen) [V S11 for the
  open data and Ordbank licence].
  - **Every official optional form is accepted** in grading: feminine or masculine forms of
    feminine nouns; *-a* or *-et* in the past tense; radical and conservative spelling pairs
    [I; the Ordbank encodes them].
  - **Okiri's own content** uses one moderate, consistent style: feminine forms for the everyday
    feminine nouns of Eastern speech, *-et* past tense *(judgement; native reviewers confirm)*.
- **Spoken reference:** Eastern Norwegian as spoken around Oslo, the closest speech to Bokmål
  [I]. Every dialect is accepted in a learner's speech.
- **Nynorsk:** the main written standard of 11.1% of primary and lower-secondary pupils (2025)
  and about 18% of NRK-TV airtime (2025) [V S19]. **Recognition only:** reading from B1, fluent
  reading at C1. The feed tags Nynorsk text so A1–A2 learners do not meet it unannounced.
- **Recognition only:** the formal *De*; the older units-first counting; riksmål and pre-reform
  spellings (C2); Danish and Swedish (C1).
- **Typed answers** (§2.3): *ae*, *oe* and *aa* accepted for *æ*, *ø* and *å* with a note
  *(judgement)*; a valid Nynorsk form in a Bokmål writing task gets a note, not a fail.

---

## 2. Frequency list plan

**Principle: real speech first.** The list is server-side, never shown to learners, and ranks
Bokmål lemmas; Nynorsk and optional forms are mapped to one Bokmål lemma before counting.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **NoTa-Oslo** (Text Laboratory, University of Oslo) | Conversations and interviews with 166 Oslo-raised speakers (2004–2006), orthographic transcripts | About 957,000 tokens | Transcripts downloadable through Språkbanken; terms to confirm (§7) | **Primary ranking source**: the Eastern spoken reference [V, secondary S12] |
| 2 | **OpenSubtitles** (Norwegian) | Scripted film and TV dialogue | Large [I] | No formal licence; counts only [V-doc: `vocabulary-frequency-plan.md` §1.1] | Volume source |
| 3 | **Okiri pool captions** | What learners actually hear | Target ≥ 2M running words [I] | Counting only [I] | Re-rank once large enough |
| 4 | **NPSC 2.0**, Norwegian Parliamentary Speech Corpus (Språkbanken) | Transcribed Storting debates, many dialects, Bokmål and Nynorsk transcripts | Not measured | **CC0** [V, secondary S13] | Formal spoken register; ASR test material |
| 5 | **NoWaC frequency lists** (Text Laboratory) | Web-corpus Bokmål lemma frequencies | Large [I] | Terms to check | Written profile [V exists S12] |
| 6 | **Norsk Ordbank** (Bokmål 2005 and Nynorsk 2012) | Every lemma with all official inflected and optional forms | Whole standard vocabulary | **CC BY 4.0** [V S11] | Lemmatiser lexicon; the grader's accepted-forms list; maps Nynorsk to Bokmål |
| 7 | **Common Voice `nb-NO`, `nn-NO`** | Read speech | 2.3 h (70 speakers) and 1.7 h (43 speakers) validated | CC0 | Small ASR test set only [V S14] |
| 8 | **NB Tale**, NST and the Norwegian Colossal Corpus (National Library) | Read speech; large text | Not measured | Per resource [I] | Optional checks |

### 2.2 What to build first

1. **Lemmatiser** on Norsk Ordbank full forms (Bokmål and Nynorsk), with Stanza or spaCy as a
   fallback for unknown forms; compound splitter; particle verbs as their own lemmas.
   **Effort:** 3–4 days [I].
2. **First list** from NoTa-Oslo and OpenSubtitles, then NPSC (down-weighted), then pool captions.
   **Effort:** 2–3 days [I].
3. **Spoken-order check:** confirm from NoTa-Oslo the two frequency-first placements in the map
   (possessive after the noun, possession with *til*). **Effort:** 1 day [I].
4. **Dialect spelling table** for chat-style captions (the word for I, and the common pronoun and
   negation spellings of the main dialects) → Bokmål lemma. **Effort:** 2 days with a reviewer [I].
5. **Hand lists pinned:** numbers (both counting orders), pronouns, particles (`jo`, `vel`,
   `nok`, `da`, `altså`, `liksom`, `bare`), greetings and thanks.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** Norsk Ordbank (CC BY 4.0) [V]; Stanza Norwegian Bokmål and
  Nynorsk models (Apache-2.0) and the UD Norwegian treebanks (CC BY-SA 4.0) [I]; spaCy
  `nb_core_news_*` (check the model licence) [I].
- **Normalisation for grading:** Unicode NFC; *ae/oe/aa* tolerated with a note; **all Ordbank
  optional forms accepted**; a Nynorsk form gets a note in writing and is accepted in speech;
  dialect forms accepted in speech, noted in writing.
- **Tagging:** each clip carries a dialect area (East, West, Trøndelag, North, South, or unknown)
  and each text a written standard (Bokmål or Nynorsk). Nynorsk is detected by an Ordbank lexicon
  vote [I]; dialect area from channel metadata, the speaker's region where known, or a reviewer.
- **Input:** an *æ ø å* key row; tiles at A1 for V2, *ikke* placement and the possessive after
  the noun.
- **Danish contamination check:** flag words in COR but not in Norsk Ordbank (Danish spellings
  such as *-hed* for *-het*, soft-consonant spellings) [I].

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S15]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S15] | Level | Notes |
|---|---|---|---|---|
| Learner | NorwegianClass101 (`@NorwegianClass101`) | 126K (search), 590K (channel page) | A1–A2 | Explanations mostly in English |
| Learner, input | Simple Norwegian (`@SimpleNorwegian`) | 103K | A2–B1 | |
| Learner, input | Learn Norwegian Naturally (`@LearnNorwegianNaturally`) | 47.7K | A2–B1 | Native speaker with transcripts and subtitles [V S15 channel description] |
| Learner | Norwegian with Ilys (`@norwegianwithilys`) | 55.3K | A1–B1 | |
| Learner | Learn Norwegian Now! (`@LærNorskNå`) | 13.8K | A1–B1 | Reported as still active [V, secondary S16] |
| Learner | Say Norwegian (`@Say-Norwegian`), Norsk med Aria (`@NorskMedAria`), Norsk For Deg! (`@norskfordeg`) | 10K, 9.77K, 8.24K | A1–B1 | |
| Newcomer news | NRK Ny i Norge (`@nrknyinorge6669`) | 12.9K | A2–B1 | NRK news for newcomers; site https://www.nrk.no/nyinorge/ [V S17] |
| Children | NRK Super (`@nrksuper`) | 106K | A1–A2 | Public-broadcaster children's channel; Supernytt is its children's news [V, secondary S16] |
| Broadcast | NRK (`@nrk`) | 416K | B1–C1 | Official NRK channel |
| Youth and music | NRK P3 (`@nrkp3`) | 959K | B1–C1 | |
| Broadcast | TV 2 (`@tv2no`), TV 2 Nyheter (`@TV2_Nyheter`) | 366K, 3.95K | B1–C1 | TV 2 Norway |
| Comedy and series | TVNorge (`@tvnorge`), Kollektivet (`@KollektivetTV2`), TV 2 Bleep (`@tv2bleep`) | 2.23M, 212K, 57.1K | B2–C1 | |
| Entertainment | VGTV Underholdning (`@VGTV_underholdning`), Spårtsklubben VGTV (`@spaartsklubben`) | 189K, 98.2K | B1–C1 | VG's video channels |
| Sport | TV 2 Sport (`@TV2Sport_no`) | 81.9K | B1–B2 | |
| Creator | Victor Sotberg (`@sotbergvictor`), Vegard Harm (`@vegardharm3480`) | 156K, 33.7K | B1–C1 | Check content and audience |

**Gaps:** look-alike "NRK Nyheter" channels in search are not NRK's; allowlist only handles
linked from NRK's own pages.

### 3.2 Radio and TV

- **NRK** (public broadcaster): NRK1, NRK2, NRK3, NRK Super; radio P1, P2, P3, mP3, P13; NRK
  Radio https://radio.nrk.no [V S17]. NRK subtitles programmes in Bokmål even when speakers use
  dialect [I], which suits learners.
- **TV 2** https://www.tv2.no [V S17] and **TVNorge** (Warner Bros. Discovery) [I].
- **Series learners seek out** [I]: *Skam* (NRK; a global fandom that brought many learners to
  Norwegian), *Lilyhammer*, *Exit*, *Rådebank*, *Heimebane*, *Nytt på nytt*. Official clips only;
  *Skam* fan re-uploads must not be used.
- *Hver gang vi møtes* (TV 2), where artists cover each other's songs in Norwegian, is a strong
  music-card source [I].

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S17]:
- **NRK** https://www.nrk.no: public, neutral, the first choice; publishes in both standards.
- **VG** https://www.vg.no, **Dagbladet** https://www.dagbladet.no: tabloids, B2+ with filtering.
- **Aftenposten** https://www.aftenposten.no: quality press, partly paywalled.
- **TV 2** https://www.tv2.no, **Nettavisen** https://www.nettavisen.no, **E24**
  https://www.e24.no (business), **Klassekampen** https://www.klassekampen.no (left-leaning
  daily; balance it).
- **Framtida** https://framtida.no: news for young people in Nynorsk; B1+ Nynorsk reading.
- **Easy news:** **Klar Tale** https://www.klartale.no, which describes itself as Norway's only
  easy-read news outlet [V S17], and NRK Ny i Norge, both ideal for A2–B1.

### 3.4 Music scene and artists

**Several of Norway's best-known international artists sing in English or make instrumental
music** (for example Kygo, Sigrid and Aurora) [I], so the music card needs Norwegian-language
artists [I]: Karpe, Cezinando, Chris Holsten, Sondre Justad, Stig Brenner, Unge Ferrari, Musti,
Hkeem, Arif, Kaizers Orchestra (Western dialect), Odd Nordstoga (Telemark dialect, Nynorsk),
Åge Aleksandersen (Trøndelag), Halvdan Sivertsen (Northern), Vamp, Ole Paus. Many sing in dialect:
tag each song's dialect so learners meet them from B1. Embed official uploads only; two-line
lyric limit.

### 3.5 Podcasts

- NRK Radio's podcast catalogue (news, history, science, comedy) [V S17 for the site; titles I].
- Learner podcasts on the channels in §3.1 [V S15].
- Danish and Swedish podcasts are useful at C1 for `scandinavian-neighbour-languages` [I].

### 3.6 Marketing fit

- About 1.64M Duolingo learners of Norwegian from English [V-doc: `language-expansion.md`,
  `language-opportunity-research.md`].
- Newcomers preparing for the Norskprøven (A1–C1; B1 oral is the bar for some residence and
  citizenship purposes [I, verify on udi.no]).
- *Skam* fans, Norwegian-American heritage learners, people moving for work in health, energy
  and tech.
- `social-viral` hooks: "everyone speaks a dialect", the sing-song word melodies, the many
  words for weather and walking, *friluftsliv*. Affectionate, never mocking.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic captions. 2. **ElevenLabs Scribe v3** (Norwegian `nor`, "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `no`. 4. **Own:** **NB-Whisper** (National Library, trained to output Bokmål or Nynorsk text from dialect speech; Apache-2.0 on current cards, an older beta card said CC BY 4.0) | [V S1], [V S3], [V, secondary S10]; YT automatic captions for Norwegian [V-doc: `language-expansion.md` row 19] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `nob_Latn` (290.7 h, CER 5.9) and `nno_Latn` (0.5 h, CER 10.6), Apache-2.0. **MMS-1b-all** adapters `nob`, `nno` (CC BY-NC, pre-commercial). **Whisper** v2 FLEURS WER 9.5 | [V S6], [V S7], [V-doc] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which now lists Norwegian [V S3]; if it returns per-word language tags for `no`, set `nb: "liveTagged"`; (b) Deepgram Nova-3 `no` monolingual as `liveTarget`; (c) Scribe v3 Live multilingual mode. Test learner Bokmål and dialect speakers. LLM span detection after the session, as every tier | [V S3]; per-word tags untested [I] |
| **ElevenLabs Agents** | `no` accepted | [V-doc: `config.ts`] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live). Library voices labelled `no-oslo` (Oscar, Kristine, Magnus, Robert, Erik and others) for teaching; `no-bergen` (Karsten), `no-trøndersk` (Vilde, Reidar) and `no-northern` (Johann, Hjalmar) for B1+ dialect recognition. 2. **Azure** Pernille, Finn, Iselin. 3. No MMS-TTS voice | [V S2], [V S9, read-only, no credits], [V S5], [V S7: `mms-tts-nob` not available] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision), outside level-up; Omnilingual as the commercial replacement. Scored: vowel quality and length, sh-sound, stress. Feedback only: tonal accents, retroflexes, r type, every dialect feature. Azure pronunciation assessment lists `nb-NO` and can serve as a benchmark | Owner decision [V-doc]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL (Bokmål) as cross-checks | [I] |

**Bake-off (LX-2), before launch:** 40 real clips across four dialect areas, 40 NPSC sentences,
the Common Voice `nb-NO` test sentences and 50 learner lines; systems: YT captions, Scribe v3,
Deepgram Nova-3 (`no` and `multi`), NB-Whisper, Omnilingual, MMS. Score WER and CER on Bokmål
reference text, and separately per dialect area, since a caption system that writes dialect
spellings (or Nynorsk) will look wrong against a Bokmål reference [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). `language-expansion.md`
scores Norwegian 3 on LLM and MT quality (2023 LLM/MT ratio 1.03) [V-doc].

**Known failure modes** [I], checked by the automated audits:
- **Danish forms leaking into Bokmål** (historical closeness): the Ordbank lexicon check (§2.3);
- **inconsistent optional forms** in one text (*boka* and *boken* side by side): a style check
  against Okiri's moderate-Bokmål guide;
- unprompted Nynorsk forms mixed into Bokmål text;
- written-order possessives and *-s* genitives where speech would use the spoken patterns.

Kiri's Norwegian persona: *du*, first names, Eastern Norwegian voice, relaxed and direct. A
native reviewer samples generated content during the launch window as a quality step, not a beta
label.

**Translation:** Google Translate and DeepL support Norwegian Bokmål [I]; Nynorsk support varies
by vendor [I]. Use them as cross-checks.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Sámi peoples.** The Sámi are Indigenous to Norway; Sámi languages have official status in
  Sámi areas. Never present Norway as monoethnic; treat Sámi culture, place names and history
  (including assimilation policy) with care; no Sámi dress or symbols as decoration.
- **National minorities** (Kvens, Forest Finns, Roma, Romani/Tater people, Jews): neutral,
  accurate references only.
- **22 July 2011.** Never in marketing, never as a hook, never auto-published.
- **The language-form question** (Bokmål and Nynorsk) is passionate; present both standards as
  equally legitimate.
- **Dialects are a source of pride.** Never call a dialect wrong, rural or funny; no dialect
  comedy at the speaker's expense.
- **The multiethnolect** of younger Oslo speakers: describe it as a variety; avoid the popular
  pejorative label in Okiri's own voice.
- **Janteloven** comes from a novel by the Danish-Norwegian author Aksel Sandemose (1933) [I];
  present it as an idea Norwegians discuss, not as national character. The same for *koselig*,
  *dugnad* and *friluftsliv*: real, positive, not clichés.
- **Oil, climate and the wealth fund** are contested topics; balanced sources only.

**Community partners:** adult-education teachers (municipal *voksenopplæring*) as reviewers;
Språkrådet and Språkbanken as data sources (Norsk Ordbank, NPSC), not endorsers; NRK Ny i Norge
and Klar Tale for permission questions on clips and articles.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Dialect variety in real media** | A1–A2 learners lost in a Bergen or Trøndelag clip | Eastern-only feed at A1–A2; dialect tags; dialect recognition from B1 with ElevenLabs regional voices for practice |
| **Nynorsk text surfacing unannounced** | Beginners think they are failing | Written-standard tag; Nynorsk only from B1, labelled |
| **`no` vs `nb` code mismatch** | Norwegian silently missing from a capability | One alias table; a config test that every capability resolves for `nb` |
| **Caption systems writing dialect or Nynorsk** | Tap-to-learn on non-Bokmål forms; wrong vocabulary counts | Ordbank lemma mapping; NB-Whisper (Bokmål output) as a candidate; per-dialect bake-off |
| **Danish contamination and inconsistent optional forms in LLM text** [I] | Content natives notice | Lexicon check; moderate-Bokmål style guide; native few-shots |
| **Tonal accents and retroflexes not scorable** | Pronunciation card less exact | Feedback-only by design; owner accepted |
| **Licences:** NoTa-Oslo download terms; NoWaC lists; OpenSubtitles; NB-Whisper card history | Legal exposure | Confirm before shipping any derived file; NPSC (CC0) and Ordbank (CC BY 4.0) are safe |
| **Music card thin** because major artists sing in English [I] | Fewer music items | Curated Norwegian-language list (§3.4) |
| **Sensitive topics** (22 July, Sámi history, immigration) | Trust risk | Never-auto list; reviewer sign-off |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native reviewers; the alias table and recogniser
entry; the spoken frequency list; dialect and written-standard tagging; allowlists; few-shots,
style guide and contamination check; the pronunciation card; authored content for 211 concepts;
store listing, marketing copy and the Norwegian social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers** (Eastern; Western or Trøndelag; one adult-education teacher). Verify the map's forms and judgement calls 1–4 | 3–5 days reviewer time | — |
| 2 | **Add `nb` to the language config** with the `no` → `nb` alias across vendors; *æ ø å* key row; typed-answer tolerance; config test | 1–2 days | — |
| 3 | **Clip and text tagging:** dialect area and written standard | 2–3 days | 2 |
| 4 | **Channel and news allowlist** from §3, reviewed; level band, dialect and standard tags | 2 days | 1, 3 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback, Ordbank lemma mapping | 1–2 days (shared infrastructure) | 2 |
| 6 | **Lemmatiser and frequency list** (Ordbank, NoTa-Oslo, OpenSubtitles, NPSC, pool), dialect spelling table | 6–8 days | 4, 5 |
| 7 | **LX-2 bake-off** per dialect area → set `speak.routing.recognisers.nb` | 2–3 days | 5 |
| 8 | **LLM setup:** few-shots, moderate-Bokmål style guide, contamination and consistency checks | 2–3 days | 1, 6 |
| 9 | **Grader rules:** every Ordbank optional form; Nynorsk and dialect notes; word-order matchers | 3–4 days | 6 |
| 10 | **Concept bundle and content:** load 211 rows; author A1–B1 first (135 concepts), then B2–C2 | 15–22 days authoring plus review | 1, 8, 9 |
| 11 | **Kiri and Agents:** Norwegian persona, an `no-oslo` library voice, scenarios; regional voices for B1+ listening items | 2 days | 7, 8 |
| 12 | **Pronunciation card:** MMS scoring with Omnilingual fallback; tonal accents feedback-only | 4–6 days | 6 |
| 13 | **Marketing:** Norwegian accounts, first items through `social-checks`, store listing | 3–5 days | 4, 11 |
| 14 | **Launch audit:** native review of a sample from every content type, including one non-Eastern dialect set | 2 days | all |

**Rough total:** about 50–70 working days across parallel tracks [I]. Much of steps 5, 7 and 12
is shared with Danish and Swedish.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Norwegian `nor` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Norwegian `no` in v4, v4 Turbo, v3, Flash v2.5; not in Multilingual v2): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Norwegian `no` in Nova-3 monolingual and multilingual; Nova-2; `nb` not listed): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: TTS `nb-NO-PernilleNeural`, `nb-NO-FinnNeural`, `nb-NO-IselinNeural`; no `nn-NO` voices; pronunciation-assessment tab lists `nb-NO` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`nob_Latn` 290.7 h, CER 5.9; `nno_Latn` 0.5 h, CER 10.6): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapters `nob`, `nno`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Bokmål and Nynorsk ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-nob` returned 401 |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `no` in `agentLanguages`, no Norwegian entry in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector (language `no`, professional voices; read-only, no credits) |
| S10 | NB-Whisper model cards (secondary, via search): https://huggingface.co/NbAiLab/nb-whisper-large ; https://huggingface.co/NbAiLabBeta/nb-whisper-large ; paper https://arxiv.org/html/2402.01917v1 |
| S11 | ordbøkene.no open data (Norsk Ordbank under CC BY 4.0 from Språkbanken; the dictionaries usable for any purpose including commercial): https://ordbokene.no/eng/about/open-data |
| S12 | NoTa-Oslo: https://tekstlab.uio.no/nota/oslo/english.html ; Språkbanken entry https://nb.no/sprakbanken/?p=21198 ; NoWaC frequency lists https://hf.uio.no/iln/english/about/organization/text-laboratory/projects/nowac/nowac-frequency.html (via search) |
| S13 | NPSC 2.0 (CC0): https://nb.no/sprakbanken/?p=21839 ; https://huggingface.co/datasets/NbAiLab/NPSC (via search) |
| S14 | Common Voice language stats (`nb-NO` 2.3 h, 70 speakers; `nn-NO` 1.7 h, 43 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S16 | Secondary: Refold's Norwegian guide https://refold.la/how-to-learn-norwegian ; NRK Supernytt background https://www.journalism.co.uk/how-nrk-supernytt-aims-to-reduce-fear-with-children-s-news-in-norway/ |
| S17 | Sites fetched by script for HTTP status and title: nrk.no, nrk.no/super, nrk.no/nyinorge, radio.nrk.no, vg.no, aftenposten.no, dagbladet.no, tv2.no, e24.no, nettavisen.no, framtida.no, klassekampen.no, klartale.no, ordbokene.no, sprakradet.no |
| S18 | HK-dir, Norskprøven levels and structure: https://prove.hkdir.no/en/language-levels (via search) |
| S19 | Statistics Norway: Nynorsk as main form, 11.1% of primary and lower-secondary pupils (2025), https://www.ssb.no/utdanning/grunnskoler/artikler/kor-mange-har-nynorsk-som-hovudmal-i-noreg ; Nynorsk share of NRK-TV airtime 18% (2025), https://www.ssb.no/utdanning/sprakstatistikk/norsk-bokmal-og-nynorsk/medier-kultur (via search) |
| — | Repository: `docs/language-expansion.md` (Norwegian row), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md` §1, `docs/redesign-pass3-notes.md`, `docs/curriculum/nb.md`, `docs/languages/da.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/nb.md`.
