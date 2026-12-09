# Swedish (`sv`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/sv.md`, `notes/sv.md`, `phonology/sv.md`, `frequency/sv.md` and `reviews/sv.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/sv.md` (219 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Swedish launches at **full launch level**:
- no beta label;
- content as immersive as French or Spanish.

This brief takes that decision as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the URL in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Swedish is a Tier 1 language: every capability has an off-the-shelf vendor.** The work is
content, curriculum and one real-usage problem: Swedish is said differently from how it is
written.

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 18] and
  ElevenLabs Scribe, which puts Swedish in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Swedish model (`sv`, `sv-SE`) [V S3].
  Deepgram now says Nova-3 `language=multi` covers 55 languages [V S3b], and its models page
  appears to list Swedish in that multilingual set [V S3, read through a summarising fetch];
  `config.ts` still describes `liveTagged` as a 10-language set [V S8]. Whether `multi` tags
  Swedish words per word against the learner's language is untested.
- **TTS:** ElevenLabs v4, v3, Multilingual v2 and Flash v2.5 list Swedish [V S2]; Azure has
  three sv-SE neural voices (Sofie, Mattias, Hillevi) [V S5].
- **Agents:** ElevenLabs Agents accept `sv` [V-doc: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 2.4 on 238.9 training hours for `swe_Latn` [V S6]; MMS
  has a `swe` adapter [V S7].
- **Pronunciation benchmark:** Azure pronunciation assessment lists sv-SE [V S5] (benchmark only;
  the owner chose the free MMS-based scorer).
- **Open speech data:** RixVox (5,493 h of parliament speech, CC BY 4.0) [V S10], NST (CC0)
  [V S11], Common Voice (48 validated hours) [V S12], FLEURS `sv_se` [V S13].

**What full launch still needs, in order** (§8):
1. A native reviewer for the map's example forms and the spoken-forms policy.
2. A **spoken** frequency list (transcripts, not subtitles) with a lemmatiser that folds spoken
   forms (*dom*, *mej*, *nåt*) into their lemmas.
3. An `sv` entry in `speak.routing.recognisers` (today the journal and Say it have no route
   for Swedish [V S8]).
4. The reviewed channel and news allowlist (§3).
5. Content authoring for 219 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Central Standard Swedish (*rikssvenska*), the supraregional standard of
  national broadcasting, based on the Stockholm–Mälardalen region [I].
  - **Accepted in grading and taught for recognition:** Finland Swedish (an official standard
    variety in Finland), and the regional standards of Skåne, Gothenburg, Norrland and Gotland
    (`curriculum/sv.md` B1 and C1).
  - **Recognition only:** broad dialects (C1–C2). Elfdalian is treated as a separate language.
- **Orthography:** *Svenska Akademiens ordlista* (SAOL), 14th edition, online at svenska.se
  [V that the site serves SAOL; edition I], and Språkrådet's *Svenska skrivregler* [I].
- **Spoken forms (the real-usage decision).** The map teaches for speaking, from A1, what
  natives say: *dom* for *de*/*dem*, *mej*/*dej*/*sej*, *nåt*, *nån*, *sen*, *sa*, *å* for
  *och*/*att*. Writing uses the standard; the grader accepts spoken spellings in informal
  tasks and flags them in formal ones from B1. Details: `curriculum/sv.md`, "Variety,
  orthography and the spoken-forms decision".
- **Gender-neutral *hen*:** listed in SAOL [I]; taught at B2 as an accepted form.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did for Lingala. The list is
server-side, never shown to learners, and ranks lemmas. Swedish subtitles and most written
corpora use written forms (*de*, *dem*, *mig*, *något*) where speakers say *dom*, *mej*, *nåt*
[I], so subtitles cannot rank the spoken forms; transcripts must.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Swedish captions first, then YouTube automatic captions through Supadata) from the allowlisted channels in §3 | Real vlogs, talk, news and kids' content | Grows with the pool; target ≥ 2M running words before ranking [I] | Counting only, never redistributed [I] | **Primary ranking source.** Check that automatic captions keep spoken forms rather than normalising them [I] |
| 2 | **Scribe transcripts of radio and podcasts** (SR programmes, §3.2 and §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only; audio rights stay with the broadcaster [I] | Second ranking source, balancing vlogs with talk radio |
| 3 | **RixVox** (`KBLab/rixvox`): Riksdag debates 2003–2023 aligned to transcripts | Formal spoken Swedish | 5,493 h [V S10] | **CC BY 4.0** [V S10]; RixVox-v2 (about 23,000 h) is ODC-BY [V S10] | Formal-register ranks (B2–C1), ASR test set, alignment; not the everyday ranking |
| 4 | **OpenSubtitles sv** (OPUS) | Subtitle dialogue | not measured | OPUS terms; subtitle rights unclear [I] | Check only, written forms |
| 5 | **Kelly list** (Språkbanken Text) | 8,425 CEFR-tagged entries from SweWAC (114M words) | [V S14] | Stated inconsistently: CC BY-SA 3.0 and LGPL 3.0 in the text, CC BY 4.0 in the download table [V S14] | CEFR level hints. Resolve the licence before shipping anything derived |
| 6 | **SVALex** (and its sister SweLLex) | Per-level receptive frequencies from L2 coursebooks | 15,681 entries [V S15] | **CC BY-NC-SA 4.0** [V S15] | Internal check of level placement only, unless a commercial licence is granted |
| 7 | **NST Swedish ASR database** | Read speech, many speakers | not measured | **CC0** [V S11] | ASR and pronunciation test material |
| 8 | **Common Voice `sv-SE`** | Read sentences | 57 h recorded, 48 h validated, 900 speakers [V S12] | CC0 [I] | Pronunciation test set; learner-like read speech |
| 9 | **FLEURS `sv_se`** | Read Wikipedia-style sentences | train, dev and test TSVs present [V S13] | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |

### 2.2 What to build first

1. **Lemmatiser with spoken-form folding.** Candidates: Stanza Swedish (Apache-2.0 [I]), the
   Språkbanken Sparv pipeline with the SALDO morphological lexicon (SALDO CC BY 4.0 [I]), spaCy
   Swedish pipelines (licence to check [I]). Add a hand table that folds spoken forms into
   lemmas (*dom* → *de*/*dem*, *mej* → *jag*, *nåt* → *något*, *sa* → *säga*) and rejoins
   particle verbs (*tycka … om*). **Effort:** about 3–4 days [I].
2. **Compound splitter** (SALDO's compound analysis or a frequency-based splitter [I]): count
   transparent compounds as known when their parts are known (`curriculum/sv.md`, vocabulary
   targets). **Effort:** about 2 days [I].
3. **First list from the first 300–500 pool videos plus 20 h of radio.** Compare with Kelly's
   A1–B1 tags and SVALex's level columns (internal check), as `lingala-frequency.md` §5 does
   with web text.
4. **Hand lists pinned to the top:** pronouns in both forms, discourse particles (*ju*, *väl*,
   *nog*, *då*, *ba*, *liksom*, *typ*, *asså*), numbers, greetings and *tack* routines.

**Grading normalisation** (the `AnswerGrader` plug-in) [I]:
- Unicode NFC; *å*, *ä* and *ö* are separate letters and are **never** folded to *a* and *o*
  (they change the word). The answer keyboard shows an *å ä ö* row.
- Spoken spellings are accepted in informal tasks (above).
- Finland Swedish and southern variants come from a reviewed variant list.

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S16]; subscriber
counts were not read reliably by the script and are omitted. The language mix and level are my
judgement [I]. **Every channel needs a native reviewer's sign-off before it enters the
allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Public broadcasters** | SVT (https://www.youtube.com/@svt) | Programmes and clips; Central Standard Swedish; A2–C1 |
| | Sveriges Radio (https://www.youtube.com/@sverigesradio) | Radio clips and video podcasts |
| | Svenska Yle (https://www.youtube.com/@svenskayle) | Finland Swedish public broadcaster; B1+ recognition |
| | UR (https://www.youtube.com/@UR) | Educational broadcaster; page title read as "ur" [V]; confirm it is the official channel |
| **Kids** | SVT Barn (https://www.youtube.com/@svtbarn) | Children's TV; slow and clear; A1–A2 |
| **Vlogs and entertainment** | therese lindgren (https://www.youtube.com/@thereselindgren) | Long-running vlogger; everyday talk; B1 |
| | IJustWantToBeCool (https://www.youtube.com/@IJustWantToBeCool) | Comedy sketches; fast; C1; content filter needed |
| | Anis Don Demina (https://www.youtube.com/@anisdondemina) | Entertainment and music; youth speech; B2–C1 |
| | Hampus Hedström (https://www.youtube.com/@HampusHedstrom) | Vlogs; B1–B2 |
| | FILIPochFREDRIK (https://www.youtube.com/@Filipochfredrik) | TV-presenter duo; talk and comedy; B2–C1 |
| | Jonna Jinton (https://www.youtube.com/@jonnajinton) | Nature life in northern Sweden; often English, some Swedish; check per video |
| **News** | Expressen (https://www.youtube.com/@expressen) | Tabloid news video; B2 |
| | 8 SIDOR (https://www.youtube.com/@8sidor) | Easy-Swedish news; A2–B1 |
| **Learning** | Lätt Svenska – Simple Swedish (https://www.youtube.com/@lattsvenska) | Learner-directed; possible creator partner |
| | Say It In Swedish (https://www.youtube.com/@SayItInSwedish) | Learner-directed; possible creator partner |
| | Learn Swedish with SwedishPod101.com (https://www.youtube.com/@SwedishPod101) | Competitor; A1 |
| **Music** | Melodifestivalen (https://www.youtube.com/@melodifestivalen) | The national song contest; many Swedish-language entries |
| | Veronica Maggio (https://www.youtube.com/@VeronicaMaggio), Håkan Hellström (https://www.youtube.com/@hakanhellstrom), Laleh (https://www.youtube.com/@laleh), Miriam Bryant (https://www.youtube.com/@MiriamBryant), Hov1 (https://www.youtube.com/@Hov1) | Official artist channels [V names]; see §3.4 |

**Not checked:** handles for TV4, Aftonbladet, Dagens Nyheter and SVT Nyheter returned no
channel page to the script. Look them up by hand. Use official uploads only (embed, never
re-upload).

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **Sveriges Radio** (P1 talk, P3 youth, P4 local, Ekot news) | https://sverigesradio.se (403 to the script; exists per search [V S17]) | Public radio; talk radio is the best source of spontaneous Swedish |
| **Klartext** (Sveriges Radio) | https://www.sverigesradio.se/klartext | Daily news "in simple words" on P1 and P4 every weekday [V S17]; A2–B1 |
| **SVT** (SVT1, SVT2, SVT Play) | https://www.svtplay.se [V responds] | Public TV |
| **Nyheter på lätt svenska** (SVT) | https://www.svtplay.se/nyheter-pa-latt-svenska [V responds] | Weekday TV news in easy Swedish on SVT2 and SVT Play [V S17]; A2–B1 |
| **UR** (Utbildningsradion) | https://www.ur.se [V responds]; urplay.se returned 403 | Educational programmes, including Swedish for newcomers [I] |
| **Svenska Yle** | YouTube above | Finland Swedish TV and radio |
| **TV4**, **Kanal 5** | — | Commercial TV; reality and entertainment [I] |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **8 Sidor** | https://8sidor.se [V responds] | Easy-Swedish newspaper, short sentences; same stories as other papers, politically and religiously independent [V S17]; A2–B1 |
| **SVT Nyheter** | https://www.svt.se/nyheter [V responds] | Public service news |
| **Sveriges Radio Ekot** | https://sverigesradio.se | Public radio news |
| **Dagens Nyheter** | https://www.dn.se [V responds] | Daily; paywall |
| **Svenska Dagbladet** | https://www.svd.se [V responds] | Daily; paywall |
| **Aftonbladet**, **Expressen** | https://www.aftonbladet.se [V responds] | Tabloids; label tone |
| **Svenska Yle**, **Hufvudstadsbladet** | — | Finland Swedish news (B1+ recognition) |

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop and rap in Swedish:** Veronica Maggio, Håkan Hellström, Laleh, Miriam Bryant, Hov1
  [V channels], Molly Sandén, Thomas Stenström, Victor Leksell, Ant Wan, Einár (posthumous
  catalogue; handle with care) [I].
- **Classics everyone knows:** Kent, Lars Winnerbäck, Ted Gärdestad, Cornelis Vreeswijk, Evert
  Taube's *visor* [I].
- **Melodifestivalen** every spring is a shared national event and a strong `social-song` source.
- Much Swedish pop is sung in English (ABBA, Avicii, many current exports) [I]: filter by
  lyric language.

**For the feed:** official videos and live sessions; at most the two lyric lines `social-song`
allows; rap lyrics need the content filter.

### 3.5 Podcasts

| Podcast | Where | Notes [I] |
|---|---|---|
| **Alex & Sigges podcast** | https://www.youtube.com/@AlexochSigge [V name] | Long-running conversational podcast; fast; B2–C1 |
| **Filip & Fredriks podcast** | https://www.youtube.com/@Filipochfredrik [V name] | Talk; B2–C1 |
| **Sommar i P1** (Sveriges Radio) | sverigesradio.se | Personal monologues with music; clear speech; B1–B2; strong for `social-story` |
| **P3 Dokumentär** (Sveriges Radio) | sverigesradio.se | Documentary storytelling; B2; strong for `social-story` |
| **Klartext** | above | Easy news, daily; A2–B1 |

### 3.6 Marketing fit

- **`social-viral`:** comedy sketches and vlog moments, and English viral clips rendered into
  spoken Swedish with *dom*, *typ* and *asså*.
- **`social-news`:** 8 Sidor and Klartext stories (already simple), SVT Nyheter.
- **`social-song`:** Melodifestivalen entries and Swedish-language pop.
- **`social-story`:** Sommar i P1, P3 Dokumentär.
- **`social-phrase`:** *lagom*, *fika*, *mysig*, *tack för senast*, *ju*/*väl*, written *de* vs
  said *dom*.

Duolingo's Swedish course has about 1.90M learners from English [V-doc:
`language-opportunity-research.md`], the largest of the added European languages.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe v3** ("Excellent", ≤ 5% WER). 3. Azure fast transcription `sv-SE`. 4. LLM correction pass for spoken spellings and names | YT [V-doc: `language-expansion.md`]. Scribe bucket [V S1]. Azure STT [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual ASR** `swe_Latn` (238.9 training hours, CER 2.4, 7B LLM-ASR; Apache-2.0). **MMS-1b-all** adapter `swe` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 8.5 | Omnilingual [V S6]. MMS [V S7]. Whisper [V-doc: `language-expansion.md`] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `sv` entry), so the journal and Say it are "unavailable" for Swedish today [V S8]. **Recommendation:** `sv: "liveTarget"` on **Deepgram Nova-3 `sv`** (monolingual model [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). Nova-3 `multi` (55 languages, per-word `language` field [V S3b]) appears to include Swedish [V S3, summarising fetch]; if the bake-off shows reliable per-word tags for Swedish with the six native languages, move `sv` to `liveTagged` | Deepgram [V S3]. Routing rules [V S8] |
| **ElevenLabs Agents** (calls and scenarios) | `sv` accepted | [V-doc: `config.ts` `agentLanguages`, test agents created 8 December 2026] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Multilingual v2, Flash v2.5); choose a native Central Standard Swedish voice from the library [I]. 2. **Azure** `sv-SE-SofieNeural`, `sv-SE-MattiasNeural`, `sv-SE-HilleviNeural`. 3. **MMS-TTS `swe`** (CC BY-NC) for pre-commercial reference audio only | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S9] |
| **Pronunciation feedback** | **Owner decision: the free MMS-based scorer** at the Practice level, outside level-up (`redesign-pass3-notes.md`). For commercial use, the same forced-alignment goodness-of-pronunciation method on Omnilingual (Apache-2.0). Scored: vowel quality (rounded front vowels), quantity, sj vs tj vs *k*, stress, particle stress. **Feedback only:** word accents 1 and 2, intonation (`curriculum/sv.md` § Pronunciation). Azure's sv-SE pronunciation assessment is a benchmark for the bake-off, not a route | Owner decision [V-doc]. Azure list [V S5]. Approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (vlogs, talk radio, news, Finland Swedish), 40 FLEURS
  `sv_se` test sentences by the existing hash rule, 50 learner attempts.
- **Systems:** YT auto-captions, Scribe v3, Deepgram Nova-3 `sv` (and `multi` if it accepts
  Swedish), Azure, Omnilingual, MMS.
- **Scoring:** WER and CER, plus a **spoken-form WER** that counts *dom*/*de* and *mej*/*mig*
  as distinct, to see which systems keep spoken forms.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). The best 2023 LLM was at
0.99 of the best MT system on FLORES for Swedish [V-doc: `language-expansion.md` row 18], and
Swedish is high-resource.

**Typical failures to audit for** [I]:
- **written forms in dialogue:** *de*, *dem*, *mig* and *något* in speech-style text where a
  native would write *dom*, *mej*, *nåt* in a chat, or say them;
- English calques and over-formal register in casual scenes;
- missing discourse particles (*ju*, *väl*, *nog*), which makes dialogue sound translated;
- gender errors on rarer nouns.

**What tier 1 needs here:** native-written few-shot examples of spoken-style dialogue and chat
for each level, and an automated audit that checks the spoken-form policy in dialogue content.

**To measure in LX-2:** a FLORES-200 spot check both ways (`swe_Latn`) and a 50-item native
rating of generated dialogue for naturalness (target ≥ 4 of 5).

**Translation:** LLM, with Google Translate or DeepL as a cross-check [I].

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Sámi.** The Sámi are an Indigenous people of Sweden, Norway, Finland and Russia, with their
  own languages and Sámi Parliament. Never present Sámi culture as Swedish folklore or a
  costume; credit sources; avoid reindeer and *joik* clichés in marketing.
- **National minorities:** Finnish, Meänkieli, Sámi, Romani and Yiddish are official minority
  languages of Sweden [I]. Tornedalian and Sweden Finnish speakers are part of Swedish life.
- **Finland Swedish speakers** are Finns, not Swedes; never joke about their accent.
- **Multiethnolectal Swedish** is a way of speaking with its own social meaning, not broken
  Swedish (`curriculum/sv.md` C1). Never use it as comedy in marketing.
- **News topics** that need a balanced source set and no editorialising: migration and
  integration, gang crime, party politics including the Sweden Democrats, NATO membership,
  Quran-burning protests. Put them on the `social-checks` never-auto list.
- **Stereotypes to avoid:** IKEA, meatballs, blondes, "socialism", suicide statistics, and
  *Jantelagen* as a put-down. *Lagom* and *fika* are fine as language, not as national
  caricature.
- **Alcohol** (Systembolaget) and nudity in sauna or swimming clips: filter for age suitability.

**Community partners worth approaching** [I]:
- **Institutions:** Språkrådet at the Institute for Language and Folklore (Isof); Svenska
  Akademien; the Swedish Institute, which supports Swedish teaching at universities abroad.
- **Teachers:** SFI teachers' networks for placement and the spoken-forms policy; university
  Swedish-as-a-second-language departments.
- **Data:** Språkbanken Text (Kelly and SVALex licences), KBLab at the National Library
  (RixVox), Mozilla Common Voice (`sv-SE`).
- **Creators:** learner-directed channels (Lätt Svenska, Say It In Swedish) as launch partners.
- **Finland Swedish:** Svenska Yle and the Finland Swedish language planning at Kotus for the
  variety list.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Spoken forms missing from content and ranks** | Content sounds like a textbook; learners cannot parse vlogs | Spoken-form policy in the map; ranks from transcripts; LLM audit for dialogue (§5) |
| **Subtitles and some ASR normalise speech to written forms** [I] | Spoken frequencies under-counted; captions differ from audio | Bake-off spoken-form WER (§4); prefer captions that keep spoken forms; LLM correction pass |
| **No live route configured** [V S8] | Journal and Say it unavailable for Swedish | Add `sv: "liveTarget"` after the bake-off (§4) |
| **Word accents not scorable** [I] | Learners get no feedback on the most noticeable accent feature | Feedback-only card with reference audio; revisit after the scorer bake-off |
| **Frequency-list licences** (Kelly inconsistent, SVALex NC) [V] | Cannot ship level tags from them | Use them for internal checks only; rank from Okiri's own counts |
| **Sensitive news topics** | Trust and brand risk | Balanced allowlist; never auto-publish politics; `social-checks` never-auto list |
| **Music in English** | Off-target clips | Lyric-language filter |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. A native reviewer (Central Standard Swedish), ideally an SFI teacher, plus a Finland Swedish
   reviewer for the variant list.
2. The spoken frequency list, lemmatiser with spoken-form folding and compound splitter.
3. Bake-off results and an `sv` entry in `speak.routing.recognisers`.
4. A curated, reviewed channel and news allowlist (§3).
5. Native-written few-shots and Kiri's Swedish persona prompt (*du* to everyone, particles).
6. Pronunciation lexicon with quantity and accent marks, and reference audio.
7. Content authoring for 219 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–4 | 3–4 days of reviewer time, plus recruiting | — |
| 2 | **Add `sv` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, *å ä ö* keyboard row, spoken-form grading rules | 1 day | — |
| 3 | **Channel and news allowlist** from §3, reviewed; tag each source with level band, variety and register | 2 days | 1 |
| 4 | **Caption pipeline:** YT through Supadata, Scribe fallback, spoken-form check | 2 days | 2 |
| 5 | **Lemmatiser, spoken-form table, compound splitter, first frequency list** (pool plus radio), compared with Kelly and SVALex internally | 6–8 days | 3, 4 |
| 6 | **LX-2 bake-off** (captions, live ASR, scorer) → set `speak.routing.recognisers.sv` | 2–3 days | 4 |
| 7 | **LLM tier-1 setup:** native-written few-shots for dialogue and chat; spoken-form audit; FLORES and naturalness ratings | 2–3 days | 1 |
| 8 | **Grader:** word-order matchers (V2, *inte* placement), agreement endings, spoken-spelling and variant acceptance | 4–5 days | 5 |
| 9 | **Concept bundle and content:** load the 219-row bundle; author A1–B1 first (139 concepts), then B2–C2 | 15–22 days of authoring plus review | 1, 7, 8 |
| 10 | **Kiri and Agents:** Swedish persona, ElevenLabs voice choice, scenario characters | 2 days | 6, 7 |
| 11 | **Pronunciation card:** lexicon with quantity and accent; MMS-based scorer (Omnilingual for commercial); reference audio | 4–6 days | 5, 6 |
| 12 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 3, 10 |
| 13 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2 days | all |

**Rough total:** about 45–65 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Swedish `swe` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Swedish in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `sv`, `sv-SE`; a 10-language `multi` row on the page belongs to nova-3-medical; the general Nova-3 multilingual list appears to include `sv`, read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S3b | Deepgram multilingual code-switching (`language=multi`; "Nova-3 multilingual supports 55 languages"; each word carries a `language` field): https://developers.deepgram.com/docs/multilingual-code-switching |
| S5 | Azure Speech language support (sv-SE real-time, batch and fast transcription; voices Sofie, Mattias, Hillevi; pronunciation assessment's 33 locales include sv-SE): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`swe_Latn`, 238.9 h, CER 2.4) https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv; language ids https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py; model licence Apache-2.0: https://huggingface.co/facebook/omniASR-LLM-7B |
| S7 | MMS-1b-all model files (adapter `swe`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only), and `_shared/speak_route.ts` |
| S9 | MMS-TTS Swedish (`facebook/mms-tts-swe`, CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-swe |
| S10 | RixVox (5,493 h, CC BY 4.0): https://huggingface.co/datasets/KBLab/rixvox and https://kb-labb.github.io/posts/2023-03-09-rixvox-a-swedish-speech-corpus; RixVox-v2 (ODC-BY): https://huggingface.co/datasets/KBLab/rixvox-v2 |
| S11 | NST Swedish ASR Database (CC0) in the Norwegian Language Bank catalogue: https://nb.no/sprakbanken/?p=21288 |
| S12 | Common Voice language stats (`sv-SE`: 57 h recorded, 48 h validated, 900 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | FLEURS `sv_se` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/sv_se |
| S14 | Swedish Kelly list: https://sprakbanken.se/en/resources/kelly |
| S15 | SVALex: https://sprakbanken.se/en/resources/svalex |
| S16 | YouTube channel pages for every channel in §3.1 (name read from the page by script) |
| S17 | Klartext (https://www.sverigesradio.se/klartext), 8 Sidor (https://8sidor.se), SVT *Nyheter på lätt svenska* (https://www.svtplay.se/nyheter-pa-latt-svenska), via search results and HTTP checks |
| — | Repository: `docs/language-expansion.md` (Swedish row), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/sv.md` |

**Method.** Downloads (the Omnilingual CSV and id list, the MMS file list, Common Voice stats,
FLEURS listings, YouTube and news pages) were parsed only, as untrusted data. Nothing in the
repository changed except this file and `docs/curriculum/sv.md`. No ASR or TTS was run and no
credits were spent.
