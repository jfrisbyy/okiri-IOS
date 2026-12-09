# Galician (`gl`): launch readiness brief

> **Update, 9 December 2026 (session 7):** this language passed the curriculum gate of `docs/languages/STANDARD.md`. The current map, notes, phonology, frequency plan and review log are `docs/curriculum/gl.md`, `notes/gl.md`, `phonology/gl.md`, `frequency/gl.md` and `reviews/gl.md`; where this brief disagrees with them (concept counts, the frequency source, comma or variety rules), those files win. Status per check: `docs/languages/acceptance-report.md`.

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/gl.md` (191 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Galician launches at **full launch level**, with no beta label
and content as immersive as French or Spanish (`redesign-pass3-notes.md`, "Nine more launch
languages"). Standard Galician of the RAG norms is taught. This brief takes that as given and lists
what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Galician has good speech technology and a thin native video supply.**

**Speech capabilities:**
- **Captions:** ElevenLabs Scribe puts Galician in its "Excellent" bucket (≤ 5% WER) [V S1];
  Deepgram Nova-3 `gl` [V S3]; Azure speech-to-text `gl-ES` [V S5]. Whether YouTube makes automatic
  captions for Galician is **not verified**; Catalan has none [V-doc: `language-expansion.md`], so
  plan for Scribe as the main caption route [I].
- **Live ASR:** Deepgram Nova-3 lists Galician both as a monolingual model and in its multilingual
  set [V S3]; Scribe v3 Live multilingual mode [V-doc: `launch-languages.md` §2.5].
- **TTS:** ElevenLabs v4, v4 Turbo and v3 list Galician; Multilingual v2 and Flash v2.5 do not
  [V S2]. **No ElevenLabs library voice is labelled Galician** [V S9]. Azure has
  `gl-ES-SabelaNeural` and `gl-ES-RoiNeural` [V S5]. Open voices from Proxecto Nós (Sabela, Celtia,
  Icía) exist with mixed licences [V, secondary S10]. No MMS-TTS voice for Galician [V S7].
- **Agents:** `gl` is **not** in Okiri's ElevenLabs `agentLanguages` list [V S8]; it must be tested.
- **Pronunciation assessment:** Azure's list does not include `gl-ES` [V S5]; MMS-based scoring as
  for every language.
- **Open ASR:** Omnilingual `glg_Latn`, 120.2 training hours, CER 1.4 [V S6]; MMS adapter `glg`
  [V S7]; Proxecto Nós models (w2v-BERT 2.0 and wav2vec2) and an Apache-2.0 Whisper large-v3
  fine-tune [V, secondary S11]; Common Voice `gl` has 336 validated hours [V S14].

**The real work is content volume and the Spanish contact question.** Galician-language YouTube
is small: the public broadcaster's main channel has about 136K subscribers and most Galician
creators have a few thousand [V S16]. The feed must lean on TVG and Radio Galega clips, podcasts,
music and Okiri's own items. Galician is spoken in daily contact with Spanish; the map teaches the
standard form for production, recognises frequent Spanish-origin forms in listening without
judgement, and treats every regional feature (seseo, gheada) as legitimate. Galician learners are
mostly Spanish speakers [I], for whom the challenge is to stop producing Spanish with Galician
spelling.

**What full launch still needs, in order** (§8):
1. Native reviewers (one Celga examiner or Galician teacher, one from each of two dialect areas).
2. A Galician voice: test ElevenLabs v4 with a designed or cloned Galician voice against Azure Sabela
   and Roi and the Nós voices.
3. An ElevenLabs Agents test for `gl`, and a fallback for Kiri if it is rejected.
4. A spoken frequency list from pool captions, CORILGA and the Nós transcriptions.
5. A `gl` entry in `speak.routing.recognisers` after a short bake-off.
6. Channel and news allowlists (§3), and a plan for content volume.

---

## 1. Dialect and orthography

- **Variety taught:** standard Galician as fixed by the Real Academia Galega (RAG) and the Instituto
  da Lingua Galega (ILG), in the spoken form of the public broadcaster's news [I].
- **Orthography:** the RAG/ILG *Normas ortográficas e morfolóxicas do idioma galego*, approved in 1982
  and revised in 1995 and 2003 [V, secondary S12]; the RAG dictionary and the VOLG for words [I].
  Double forms the norms allow are both accepted [I].
- **Accepted in grading and taught for recognition:** seseo, the gheada, the regional plurals and verb
  forms of the eastern, central and western areas, the article before first names in casual speech
  (map: `theta-and-seseo`, `gheada-awareness`, `regional-grammar-variation`, `article-before-names`).
- **Recognition only:** the reintegrationist spellings closer to Portuguese (C1), spellings before
  1982 (C2), the future subjunctive of legal texts (C1).
- **Spanish-origin forms in speech:** frequent ones (for example *bueno*, *vale*) are recognised in
  listening without judgement; production and written tasks teach the standard Galician word; the
  grader never marks them wrong in spoken practice (map: `contact-forms-in-speech`) *(judgement; the
  most sensitive call, see §6)*.
- **Alphabet:** 23 letters in the native alphabet, with *ñ*; *j*, *k*, *w*, *y* only in foreign
  words [I]. Acute accents only (*á é í ó ú*), with diacritic accents for pairs [I].
- **Typed answers** (§2.3): missing accents get a gentle prompt; Portuguese spellings (*nh*, *lh*,
  *ç*) and Spanish *j* in native words are marked as spelling slips with the RAG form shown
  *(judgement)*.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never shown
to learners, and ranks lemmas.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (TVG and G24 clips, Radio Galega podcasts, Galician creators; Scribe transcripts where no captions exist) | What learners actually hear | Target ≥ 1M running words [I]; the pool will be smaller than for most languages | Counting only, never redistributed [I] | **Primary ranking source** once large enough |
| 2 | **CORILGA** (ILG and University of Vigo): spoken Galician, lemmatised and time-aligned | Real conversation, interviews and broadcast speech from the 1960s to today | 60 hours transcribed in 2018, 124+ hours in a later poster [V, secondary S13] | Free web access; reuse terms to confirm | Spoken ranking source; up-weight recent recordings |
| 3 | **Proxecto Nós speech corpora:** Nos_ParlaSpeech-GL (parliament), Nos_TranscriSpeech-GL, Nos_RG-Podcast-GL (Radio Galega podcasts) | Transcribed contemporary speech | Not measured | Per dataset, to confirm [I] | Spoken ranking source and ASR tests [V, secondary S11 for their existence] |
| 4 | **Common Voice `gl`** | Read speech with transcripts | 336 validated hours, 6,904 speakers [V S14] | CC0 | ASR test material and pronunciation references, not ranking |
| 5 | **OpenSubtitles Galician** (OPUS) | Subtitles; small for Galician [I] | Small [I] | No formal licence; counts only | Minor volume source |
| 6 | **CORGA** (Centro Ramón Piñeiro), **Galician Wikipedia** (253,074 articles [V S15]), **FineWeb-2 `glg_Latn`** | Written register | Large | CORGA query-only [I]; Wikipedia CC BY-SA 4.0; FineWeb-2 ODC-By [I] | Reading-difficulty profile; never the ranking source |

### 2.2 What to build first

1. **Lemmatiser:** a Galician tagger and lemmatiser (Proxecto Nós and CiTIUS tools, FreeLing's
   Galician module, or Stanza on the UD Galician treebanks; check licences [I]), with contraction
   splitting (*do*, *coa*, *cho*, *llo*, *polo*) before tagging. **Effort:** 3–4 days [I].
2. **First list** from CORILGA, the Nós transcriptions and the first pool captions. **Effort:**
   3 days [I].
3. **Normative mapping:** for every Spanish-origin form in the spoken counts, the standard Galician
   lemma it maps to, checked by a reviewer against the RAG dictionary, so the production rank goes to
   the Galician word (map §3). **Effort:** 2 days of reviewer time [I].
4. **Hand lists pinned:** numbers (*dous* and *dúas*), pronouns and their contracted forms, particles
   (*pois*, *ben*, *home*, *muller*, *logo*), greetings, the days of the week.

### 2.3 Engine notes (Latin script; no script track)

- **Tokeniser and lemmatiser:** as above; the contraction splitter is essential, since pronoun
  contractions (*cho*, *llo*) and article contractions are frequent [I].
- **Normalisation for grading:** Unicode NFC; accents required in written tasks but forgiven in
  speech transcripts; RAG double forms both accepted; seseo spellings in typed answers marked as
  slips, never in speech.
- **Spanish and Portuguese contamination check:** flag generated words that are Spanish or Portuguese
  rather than Galician (a lexicon check against the VOLG or the RAG dictionary word list [I]); this
  is the main quality risk for Galician text (§5).
- **Input:** an *ñ* and accent row in answer fields; tiles at A1 for pronoun placement.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; treat them as
rounded. Every channel is a candidate for the allowlist, to be reviewed by a native reviewer.
Galician-language channels are small; many Galician creators publish in Spanish, which does not count
for the target-language pool.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Level | Notes |
|---|---|---|---|---|
| Broadcast | Televisión de Galicia (`@TVG`) | 136K | B1–C1 | The public broadcaster; news, series, shows |
| Children | Xabarín (`@Xabarín`) | 5.23K | A1–A2 | The public broadcaster's children's brand [I]; clips and songs |
| Children | Galego para peques (`@galegoparapeques`), OQO Filmes galego (`@OQOFilmesGalego`), Contacontos en galego | 2.65K, 4.58K, 806 | A1–A2 | Stories and songs for children |
| Children's songs | Cancións en galego (`@Canciónsengalego`) | 11.3K | A1–A2 | Check rights and uploader |
| Language | #DígochoEu (`@DigochoEuTVG`) | 2.16K | A2–B1 | TVG short format about Galician words [I] |
| Language | Real Academia Galega (`@RealAcademiaGalega`) | 3.06K | B2–C1 | Talks and language features |
| Learner | galegando (`@aprendegallego`) | 5.12K | A1–B1 | Galician-learning channel; check content and activity |
| Films | Pelis En Galego (`@PelisEnGalego`) | 4.7K | B1–C1 | Check rights before any use |
| News and press | Nós Diario (`@nosdiario`), Praza Pública (`@prazapublica2012`), Galicia Confidencial (`@gconfidencial`) | 919, 834, 1.04K | B1–C1 | Small video output |
| Music | Tanxugueiras (`@Tanxugueiras`), Baiuca (`@Baiuca`), Fillas de Cassandra (`@fillasdecassandra`), Mondra (`@mondra2023`), Grande Amore (`@GrandeAmoreGrandeAmore`) | 125K, 26.8K, 13.2K, 5.29K, 2.37K | A2–C1 | See §3.4 |
| Sport | RC Celta (`@rccelta`) | 670K | B1–B2 | Mostly in Spanish [I]; use only Galician-language items |

**Gaps:** no large Galician-language vlogger or comedy channel was found by search [V S16]
(search returns Spanish-language channels with "Gallego" in the name). Native reviewers should name
creators; TVG comedy and series clips, Radio Galega podcasts and Okiri's own Galician items fill the
rest. Volume per level must be checked before launch (§7).

### 3.2 Radio and TV

- **The public broadcaster:** TVG and Radio Galega. Its web pages now carry the name CSAG and the
  news brand G24: https://www.crtvg.es and https://www.g24.gal both returned G24 pages today
  [V S17]; https://www.radiogalega.gal did not respond [V S17]; check the current audio and podcast
  URLs.
- Programmes learners may know [I]: *Luar*, *Land Rober*, *Mareas vivas*, *Era visto*, the children's
  *Xabarín Club*. Official clips only.

### 3.3 News outlets (for `social-news` and the News feed type)

All returned HTTP 200 today [V S17] unless noted:
- **G24**, the public broadcaster's news: https://www.g24.gal (in Galician).
- **Nós Diario** https://www.nosdiario.gal: daily newspaper in Galician (sermosgaliza.gal now
  redirects to it [V S17]).
- **Praza Pública** https://www.praza.gal: online newspaper in Galician.
- **Galicia Confidencial** https://www.galiciaconfidencial.com: online, mostly in Galician [I].
- **Galicia Ártabra** https://www.galiciaartabradigital.com: regional, in Galician [I].
- **La Voz de Galicia** https://www.lavozdegalicia.es and **Europa Press Galicia** cover Galicia
  mostly in Spanish [I]; usable only for `social-news` with an English or Spanish source, not as
  Galician text. Faro de Vigo returned 406 [V S17].
- **Political balance:** some Galician-language outlets have a recognisable political line [I];
  native reviewers set the trust ranking, and G24 is the neutral first choice.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets; this
list is the outlet allowlist and the trust ranking, not a hand-built catalogue.

### 3.4 Music scene and artists

Galician-language music is lively and the strongest content category [I]. Artists found today
[V S16]: Tanxugueiras (125K; their Benidorm Fest 2022 song made Galician pop widely known in Spain
[I]), Baiuca (electronic folk), Fillas de Cassandra, Mondra, Grande Amore. To add, with native
review [I]: Luar na Lubre, Os Resentidos (Os Resentidos - Topic [V S16]), Guadi Galego, Ses, Xabier
Díaz, Leilía, and *pandeireteiras* groups; Carlos Núñez is mostly instrumental. Galician rap and
urban music for C1. Embed official uploads only; two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Radio Galega programmes as podcasts (the Nós corpus Nos_RG-Podcast-GL is built from them [V,
  secondary S11]) [I].
- Podcasts from Praza, Nós Diario and independent Galician producers [I]; iVoox hosts many Spanish
  and Galician podcasts (https://www.ivoox.com reachable [V S17]).

### 3.6 Marketing fit

- **Small but motivated audience.** No Duolingo course for Galician [I]. Learners are: Spanish
  speakers who live in Galicia or move there (public jobs and teaching posts often require a Celga
  certificate [I]); students; the diaspora in Argentina, Uruguay, Brazil, Switzerland and elsewhere,
  and their descendants [I]; Portuguese speakers curious about the closest neighbour; Camino de
  Santiago pilgrims.
- DeepL added Galician in early 2026, with coverage noting more than two million speakers [V,
  secondary S18].
- `social-viral` hooks: "you speak Spanish, so why is it *vou comer* with no *a*?", the open and
  closed vowels, *morriña*, *retranca*, the many words for rain. Never frame Galician as "a dialect of
  Spanish" or as "Portuguese with Spanish spelling" (§6).
- Okiri's Galician accounts and content may matter more to the language community than the learner
  numbers suggest; partner organisations can help with reach (§6).

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions where uploaders provide them; automatic captions **to test** (none expected). 2. **ElevenLabs Scribe v3** (Galician "Excellent", ≤ 5% WER). 3. **Deepgram Nova-3** `gl`. 4. **Azure** `gl-ES`. 5. **Own:** a Galician Whisper large-v3 fine-tune (Apache-2.0) or the Nós w2v-BERT 2.0 model, if the bake-off justifies it | Scribe [V S1]. Deepgram [V S3]. Azure [V S5]. Own models [V, secondary S11]. YT [I] |
| **Open ASR** (bake-off, alignment, scoring) | **Omnilingual** `glg_Latn` (120.2 h, CER 1.4, Apache-2.0). **MMS-1b-all** adapter `glg` (CC BY-NC, pre-commercial) | [V S6], [V S7] |
| **Live / learner ASR** | **Not yet in `speak.routing.recognisers`** [V S8]. Candidates: (a) **Deepgram Nova-3 `multi`**, which lists Galician [V S3]; test whether it returns per-word tags for `gl` and how it separates Galician from Spanish, the learner's likely native language; (b) **Deepgram Nova-3 `gl`** monolingual as `liveTarget`; (c) **Scribe v3 Live** multilingual mode. Plus LLM span detection after the session. **Galician–Spanish switching is the hard case:** the two languages share most words, so span detection must use function words and morphology, as `launch-languages.md` §2.5 describes for French and Haitian Creole | [V S3]; approach [I] |
| **ElevenLabs Agents** | `gl` **not** in `agentLanguages` [V S8]. Test by creating a test agent, as was done on 8 December. If rejected, Kiri runs on Okiri's own pipeline (LLM plus Deepgram or Scribe plus ElevenLabs v4 TTS) | [V S8]; fallback [I] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo for live) with a **designed or professionally cloned Galician voice**, since no library voice is labelled Galician; a native reviewer must rate the accent, because multilingual voices may sound Spanish [I]. 2. **Azure** `gl-ES-SabelaNeural`, `gl-ES-RoiNeural`. 3. **Proxecto Nós** Sabela (Apache-2.0 per its model card) and Icía; Celtia's licence signals conflict (Apache-2.0 on one card, research-only terms elsewhere), so do not use it until confirmed | [V S2], [V S9], [V S5], [V, secondary S10] |
| **Pronunciation feedback** | **MMS-based scoring at the Practice level** (owner decision, every language), outside level-up; Omnilingual (Apache-2.0) as the commercial replacement for MMS. Scored: *x* against Spanish *j*, the velar nasal, stress. Feedback only: open and closed vowels, intonation, seseo, gheada and every regional variant. Azure pronunciation assessment does not cover `gl-ES` | Owner decision [V-doc: `redesign-pass3-notes.md`]; Azure [V S5]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL (Galician added in 2026) as cross-checks | DeepL [V, secondary S18]; Google [I] |

**Bake-off (LX-2), before launch:** 40 real clips (TVG news, a talk show, Radio Galega podcasts, one
rural interview with gheada and seseo), 40 Common Voice `gl` sentences and 50 learner lines, half from
Spanish speakers; systems: Scribe v3, Deepgram Nova-3 (`gl` and `multi`), Azure, Omnilingual, MMS, a
Galician Whisper fine-tune. Score WER and CER, and a **Spanish-leak rate**: how often a system writes
the Spanish word for a Galician one [I].

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer"** (`launch-languages.md` §2.4) *(judgement)*: all
Galician text is written by a frontier model with native-written few-shots and cross-checked by a
second model family before it is cached and shared. No beta label (tier 3 is not proposed). Reason:
LLMs produce fluent Galician, but they slip into Spanish and Portuguese forms and spellings [I], and
Galician readers notice at once.

**Known failure modes** [I], checked by the automated audits:
- **Spanish forms** (vocabulary, pronoun before the verb, *ir a*, a compound perfect, Spanish
  spelling such as *j* or *ll* where Galician differs): the contamination check in §2.3 and a grammar
  rule list in the prompt;
- **Portuguese forms and spellings** (*nh*, *lh*, *ç*, *-ção*): the same check;
- **mixing the reintegrationist and RAG norms** in one text;
- *te* and *che* confused in generated dialogue;
- stiff formal register where Galician speech is warm (*home*, *muller*, *-iño*).

Kiri's Galician persona: *ti* with the learner, warm and with a little *retranca*, *vostede* for
in-character scenes with officials and older people. A native reviewer samples generated content
during the launch window as a quality step, not a beta label.

**Translation:** Google Translate supports Galician [I]; DeepL added it in 2026 [V, secondary S18].

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Galician is a language, not a dialect of Spanish.** Okiri never says or implies otherwise. It is
  co-official in Galicia with Spanish [I].
- **Language contact and norm.** Many speakers mix Spanish-origin words into Galician, and many
  younger urban speakers are new speakers (*neofalantes*) who learnt Galician at school [I]. Both are
  real Galician speech; Okiri never mocks or "corrects" a native speaker in content, and presents the
  standard form as what it teaches for production, not as a judgement of people.
- **Reintegrationism.** A minority view holds that Galician should use a Portuguese-like spelling
  or be treated as part of a Galician-Portuguese language [I]. Okiri follows the official RAG norm,
  presents the other view neutrally at C1, and never auto-publishes items about the norm debate.
- **Rural speech and the gheada.** Historically stigmatised features [I]; Okiri presents them with
  respect, as part of the language.
- **Politics.** Nationalism, the Xunta and language policy in schools are contested topics; balanced
  outlets only and never auto-published (`social-checks` never-auto list).
- **Emigration and *morriña*.** A central part of Galician history and identity [I]; treat with
  warmth, not cliché.
- **Stereotypes in Spain** (Galicians never giving a straight answer, rain, seafood): fine when
  Galician creators use them about themselves; Okiri does not build marketing on them.

**Community partners:** Galician teachers and Celga examiners as reviewers; the RAG and the ILG (and
Proxecto Nós at the University of Santiago, https://nos.gal [V S17]) as sources and possible
partners, not endorsers; the public broadcaster for clip permissions; Galician cultural centres
abroad for diaspora reach [I].

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Thin Galician-language video supply** [V S16] | Feed less immersive than other languages, especially at A1–A2 | Count available minutes per level before launch; rights talks with the public broadcaster; podcasts and music; Okiri's own Galician items; allow longer repeat cycles |
| **No native Galician TTS voice in the ElevenLabs library** [V S9] | Kiri and items may sound Spanish | Designed or cloned voice rated by natives; Azure and Nós fallbacks |
| **Agents may reject `gl`** [V S8: not in the list] | No Agents-based calls | Test now; own pipeline fallback |
| **Spanish leakage** in captions, generated text and learner speech [I] | Content natives reject; wrong grading | Spanish-leak rate in the bake-off; contamination check; tier 2 generation; reviewers |
| **Galician–Spanish code-switch detection** [I] | Wrong spans in the speaking analysis | Function-word and morphology signals, as for French and Haitian Creole |
| **Small audience** [I] | Lower return on the work | Shared infrastructure with Spanish and Portuguese; target Celga candidates and the diaspora |
| **Sensitive framing** (norm, contact forms, politics) | Trust risk in a small, engaged community | Reviewed wording; never-auto list; neutral C1 concepts |
| **Licences:** Celtia voice; CORILGA and Nós corpus reuse terms; MMS is CC BY-NC | Legal exposure | Confirm before use; Sabela and Azure first; Omnilingual for commercial release |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification first (checklist step 1) |

**Full launch needs, none of which exist yet:** native reviewers; a rated Galician voice; the Agents
test; the spoken frequency list and normative mapping; bake-off results and the `gl` recogniser entry;
allowlists and a content-volume count per level; few-shots and the contamination check; the
pronunciation card; authored content for 191 concepts; store listing, marketing copy and the Galician
social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit three native reviewers** (a Galician teacher or Celga examiner; speakers from two dialect areas). Verify the map's forms and judgement calls 1–6 | 4–6 days reviewer time | — |
| 2 | **Voice and Agents tests:** create a test agent with `gl`; design or clone a Galician ElevenLabs voice; rate it against Azure Sabela and Roi and Nós Sabela | 2 days plus reviewer rating | 1 |
| 3 | **Add `gl` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): Latin script, accent and *ñ* row, typed-answer rules | 1 day | — |
| 4 | **Content-volume count:** minutes of usable Galician video and audio per level band from §3; rights request to the public broadcaster | 3 days | 1 |
| 5 | **Channel and news allowlist** from §3, reviewed; tag level band | 2 days | 1, 4 |
| 6 | **Caption pipeline:** Scribe first (YT where captions exist), LLM correction with the contamination check | 1–2 days (shared infrastructure) | 3 |
| 7 | **Lemmatiser and frequency list** (contraction splitter, CORILGA, Nós transcriptions, pool), normative mapping | 6–8 days | 5, 6 |
| 8 | **LX-2 bake-off** with the Spanish-leak rate → set `speak.routing.recognisers.gl` | 2–3 days | 6 |
| 9 | **LLM setup (tier 2):** few-shots, grammar rule list, contamination check, second-model cross-check | 3–4 days | 1, 7 |
| 10 | **Grader rules:** accents, RAG double forms, seseo and gheada acceptance, pronoun-placement matchers | 3–4 days | 7 |
| 11 | **Concept bundle and content:** load 191 rows; author A1–B1 first (129 concepts), then B2–C2 | 15–20 days authoring plus review | 1, 9, 10 |
| 12 | **Kiri:** Galician persona, voice from step 2, scenarios set in Galicia; Agents or own pipeline | 2–4 days | 2, 8, 9 |
| 13 | **Pronunciation card:** MMS scoring with Omnilingual fallback; reference audio from the chosen voice and Common Voice | 4–5 days | 7 |
| 14 | **Marketing:** Galician accounts, first `social-viral`, `social-song` and `social-news` items through `social-checks`, store listing | 3–5 days | 5, 12 |
| 15 | **Launch audit:** native review of a sample from every content type | 2 days | all |

**Rough total:** about 50–70 working days across parallel tracks [I]. Steps 6, 8 and 13 share most of
their infrastructure with Spanish and the other Latin-script launch languages.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Galician `glg` in "Excellent (≤ 5% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Galician in Eleven v4, v4 Turbo and v3; not in the Multilingual v2 list of 29 languages): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Galician `gl` in Nova-3 monolingual and in the Nova-3 multilingual set): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support: `gl-ES` speech-to-text; TTS `gl-ES-SabelaNeural`, `gl-ES-RoiNeural`; pronunciation-assessment list without `gl-ES` (parsed from the page): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`glg_Latn` 120.2 h, CER 1.4): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; language ids: https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/src/omnilingual_asr/models/wav2vec2_llama/lang_ids.py |
| S7 | MMS-1b-all model files (adapter `glg`): https://huggingface.co/api/models/facebook/mms-1b-all ; MMS coverage table (Galician ASR and LID, no TTS): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html ; `facebook/mms-tts-glg` returned 401 |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `gl` not in `agentLanguages`, not in `recognisers` |
| S9 | ElevenLabs voice library, searched through the ElevenLabs connector with language `gl`: no Galician voices returned (read-only, no credits) |
| S10 | Proxecto Nós TTS models (secondary, through search): https://huggingface.co/proxectonos/Nos_TTS-sabela-vits-phonemes ; https://huggingface.co/proxectonos/Nos_TTS-celtia-vits-graphemes ; https://huggingface.co/proxectonos/Nos_TTS-icia-matcha-phonemes ; HiTZ https://huggingface.co/HiTZ/TTS-gl_iago |
| S11 | Galician ASR models (secondary, through search): https://huggingface.co/proxectonos/w2v-bert-2.0-gl ; https://huggingface.co/proxectonos/Nos_ASR-wav2vec2-xls-r-300m-gl ; https://huggingface.co/zuazo/whisper-large-v3-gl (Apache-2.0) ; https://huggingface.co/BSC-LT/whisper-large-v3-LoS (training data includes Nos_ParlaSpeech-GL, Nos_TranscriSpeech-GL, Nos_RG-Podcast-GL) |
| S12 | RAG/ILG norms (secondary, through search): *Cadernos de Lingua* summary of the 2003 changes https://publicacionsperiodicas.academia.gal/index.php/Cadernos/article/download/74/73 ; RAG https://academia.gal |
| S13 | CORILGA (secondary, through search): https://aclanthology.org/L14-1579/ ; https://czasopisma.uni.lodz.pl/escripta/article/view/4209 ; ILG poster https://ilg.usc.gal/sites/default/files/poster_corilga_a1.pdf |
| S14 | Common Voice language stats (`gl`: 336 validated hours, 6,904 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | Galician Wikipedia site statistics (253,074 articles): https://gl.wikipedia.org/w/api.php?action=query&meta=siteinfo&siprop=statistics |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | Sites fetched by script for HTTP status and title: crtvg.es and g24.gal (G24, CSAG), radiogalega.gal (no response), nosdiario.gal, sermosgaliza.gal (redirects to Nós Diario), praza.gal, galiciaconfidencial.com, galiciaartabradigital.com, lavozdegalicia.es, europapress.es/galicia, farodevigo.es (406), academia.gal, ilg.usc.gal, cirp.gal, nos.gal, ivoox.com |
| S18 | DeepL language list and 2026 additions (secondary, through search): https://support.deepl.com/hc/en-us/articles/360019925219 ; coverage https://www.sociable.co/business/breaking-language-barriers-regional-languages-gain-ground-in-spains-translation-ecosystem/amp/ |
| S19 | Celga levels (through search): Orde do 16 de xullo de 2007, https://www.xunta.gal/dog/Publicados/2007/20070730/Anuncio2AF8E_gl.html |
| — | Repository: `docs/launch-languages.md` §2, `docs/language-expansion.md` (Catalan row, for the caption expectation), `docs/vocabulary-frequency-plan.md` §1, `docs/redesign-pass3-notes.md`, `docs/curriculum/gl.md` |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent.
Nothing in the repository changed except this file and `docs/curriculum/gl.md`.
