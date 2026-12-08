# Czech (`cs`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/cs.md` (214 concepts, A1–C2, passes `validate.py`).

**Owner decision, 8 December 2026:** Czech launches at **full launch level**
(`redesign-pass3-notes.md`, "The full launch list"):
- no beta label;
- content as immersive as French or Spanish;
- frequency first: Common Czech (*obecná čeština*), which dominates everyday speech in Bohemia,
  is heard from A1 and produced from A2, alongside the written standard.

This brief takes those decisions as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Czech is a Tier 1 language on speech, with a register gap like Finnish and a licensing gap in
its NLP tools.**

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 14] and
  ElevenLabs Scribe, which puts Czech (`ces`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Czech model (`cs`, `cs-CZ`) [V S3]; its models
  page also appears to list `cs` in the Nova-3 multilingual set [V S3, read through a
  summarising fetch; confirm]. Per-word tagging for Czech is untested.
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Czech [V S2];
  Azure has `cs-CZ-VlastaNeural` and `cs-CZ-AntoninNeural` [V S5].
- **Agents:** ElevenLabs Agents accept `cs` [V S8: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports CER 1.9 on 318.3 training hours for `ces_Latn` [V S6]; MMS
  has a `ces` adapter [V S7].
- **Pronunciation benchmark:** **Azure pronunciation assessment does not list cs-CZ** among its
  33 locales [V S5]; the owner's MMS-based scorer is the only route.
- **Open speech data:** Common Voice `cs` has 273 recorded and 76 validated hours from 1,159
  speakers [V S12]; ORTOFON v3, 243 hours of informal conversation with phonetic transcription
  [V S10].

**Common Czech runs through everything:**
- the lemmatiser, grader and tap-to-learn must map *dobrej*, *mlíko*, *vokno* and *s
  kamarádama* to the same lemmas as *dobrý*, *mléko*, *okno* and *s kamarády* [I];
- LLMs tend to write textbook standard Czech in dialogue, or a stilted mix [I];
- much informal Czech online is typed without diacritics [I], which the grader and normaliser
  must handle.

**The licensing gap:** the best Czech morphology (MorphoDiTa's Czech models, MorfFlex CZ, the
Prague Dependency Treebank) is CC BY-NC-SA and needs the authors' written permission for
commercial use [V S15, S16]. The commercial path is in §2.3.

**What full launch still needs, in order** (§8):
1. Native reviewers (one a teacher of Czech as a foreign language; one from Moravia).
2. A commercially usable lemmatiser, a Common Czech normaliser and diacritics restoration.
3. A spoken frequency list from real speech.
4. A `cs` entry in `speak.routing.recognisers` (today the journal and Say it have no route for
   Czech [V S8]).
5. Native-written Common Czech few-shots and a register audit.
6. The reviewed channel and news allowlist; content for 214 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Czech in its real spoken use, with three layers
  (`curriculum/cs.md`, "Variety, orthography and the Common Czech decision"):
  - **spisovná čeština**, the written standard, for writing, news and formal speech;
  - **hovorová čeština**, the colloquial standard of relaxed educated speech;
  - **obecná čeština**, Common Czech, the everyday speech of Bohemia and of most unscripted
    video: *-ej* for *-ý*, *-ý*/*-í* for *-é*, prothetic *v-*, one plural adjective ending,
    instrumental *-ma*.
- **Policy:** Common Czech recognised from A1 and produced in casual speech and chat from A2;
  written standard for writing from A1; the grader accepts both in informal tasks.
- **Moravia and Silesia:** regional standard speech heard without penalty from B2; dialects
  recognised at C1. Never presented as deviations from Prague speech.
- **Orthography:** ÚJČ AV ČR norms, *Pravidla českého pravopisu* and the *Internetová jazyková
  příručka* (prirucka.ujc.cas.cz) [V responds]. Diacritics (*čárka*, *háček*, *kroužek*) are
  graded in formal tasks; informal chat answers typed without them are accepted with a note
  *(judgement)*.
- **Recognition only:** *jenž*, the transgressives, archaic literary forms.
- **Name of the country:** "Czechia" is the official short English name alongside "the Czech
  Republic" [I]; Okiri may use either.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **lemmas**, with Common Czech forms normalised to the standard
lemma first.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **ORTOFON v3** (Czech National Corpus) | Informal spontaneous conversation among people who know each other, with orthographic and phonetic layers | 2.98M tokens, 243 h, 1,121 speakers [V S10] | Access through KonText; data under the CNC licence agreement, whose page returned 503 today [V S10, S11]; a Hugging Face sample is CC BY-NC-SA 4.0 [V, via search result] | **Primary spoken ranking source if counts may be used commercially.** Ask the CNC (cnk@korpus.cz) for frequency counts and terms |
| 2 | **ORAL** (CNC) | Informal spoken Czech, earlier series | not measured | As row 1 | With ORTOFON |
| 3 | **Okiri pool captions** (manual Czech captions first, then YouTube automatic captions through Supadata) | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** until ORTOFON counts are cleared; check whether automatic captions keep Common Czech forms |
| 4 | **Scribe transcripts of radio, podcasts and talk shows** (§3.2, §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only [I] | Second ranking source |
| 5 | **CNC comparative frequency lists** SYN2000–SYN2015, word forms and lemmas | Written Czech | four corpora [V S10b] | **CC BY 4.0** [V S10b] | Written comparison; reading-difficulty profile |
| 6 | **Common Voice `cs`** | Read sentences | 273 h recorded, 76 h validated, 1,159 speakers [V S12] | CC0 [I] | Pronunciation and ASR test set |
| 7 | **OpenSubtitles cs** (OPUS) | Subtitle dialogue | not measured | OPUS terms; subtitle rights unclear [I] | Check only; subtitles are mostly standard Czech |
| 8 | **FLEURS `cs_cz`** | Read sentences | not checked (Hugging Face rate-limited today) | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |
| 9 | Čermák & Křen et al., *A Frequency Dictionary of Czech* (Routledge, 2011) | Top 5,000 words with spoken and written data [I] | print | Copyright | Manual check only |

### 2.2 What to build first

1. **Lemmatiser** (§2.3). **Effort:** 3–5 days, more if a model must be trained on the CC BY-SA
   UD Czech-CAC treebank [I].
2. **Common Czech normaliser** (the critical piece): a rule table for *-ej* → *-ý*, *-ý*/*-í*
   → *-é* where the context requires it, prothetic *v-* (*vokno*, *von*), *-ma* → *-mi* or
   *-y*, unified plural adjective endings, *sem* → *jsem*, dropped *-l* (*řek*, *moh*), *můžu*
   and *jseš*; then the lemmatiser on the normalised form, with an LLM fallback and a confidence
   flag. It feeds counts, tap-to-learn and the grader. **Effort:** 4–6 days plus native review
   of 400 forms [I].
3. **Diacritics restoration** for typed answers and chat-style text: a dictionary and n-gram
   model (or LLM) that restores *čárka* and *háček*, with ambiguous cases (*byt*/*být*,
   *sila*/*síla*) flagged rather than guessed. **Effort:** 2–3 days [I].
4. **Aspect-pair table** so counts and tap-to-learn link *dělat* and *udělat*
   (`curriculum/cs.md`, vocabulary targets). **Effort:** 2 days plus review [I].
5. **First list** from pool captions plus 20 h of radio; then ORTOFON counts if cleared.
6. **Hand lists pinned to the top:** pronouns and their clitic forms, *být*, *mít*, *jo*, *no*,
   *jako*, *prostě*, *vlastně*, *teda*, *hele*, greetings and thanks, numbers.

### 2.3 Engine notes (Latin script; no script track)

Czech needs no script track, but it needs morphology, Common Czech normalisation and diacritics
handling.

**Lemmatiser and tagger** [licences V S15, S16, S18 unless marked]:

| Tool or data | What it does | Licence | Commercial use |
|---|---|---|---|
| **MorphoDiTa** (ÚFAL, Charles University) | Morphological analysis, generation, tagging | Code MPL-2.0 [V]; **Czech models CC BY-NC-SA** [V] | **Needs written permission** from the authors [V] |
| **MorfFlex CZ** dictionary | Full Czech inflection lexicon | CC BY-NC-SA [V, via search result] | As above |
| **UDPipe 2** Czech models | Tagging, lemmas, parsing | Code MPL-2.0 [I]; models trained on PDT-C [V, via search result], licence not confirmed | Check |
| **UD Czech-PDT** treebank | Training data | **CC BY-NC-SA 4.0** [V] | No for a commercial model |
| **UD Czech-FicTree** | Training data | **CC BY-NC-SA 4.0** [V] | No |
| **UD Czech-CAC** | Training data | **CC BY-SA 4.0** [V] | Yes, with attribution and share-alike |
| **Stanza** | Neural pipeline | Code Apache-2.0 [I]; default Czech model trained on PDT [I] | Retrain on CAC for commercial use |
| **Simplemma** | Lightweight lemmatiser | MIT [V] | Yes; lower accuracy [I] |
| **Hunspell `cs_CZ`** | Spelling | GPL family [I] | Server-side only |

**Recommendation** *(judgement)*: ask ÚFAL for a commercial licence of MorphoDiTa with MorfFlex
CZ (the best coverage, and generation for the grader). Meanwhile, and as a fallback, train a
Stanza or UDPipe model on UD Czech-CAC (CC BY-SA 4.0) server-side, with Simplemma for unknown
forms and an LLM fallback. Nothing NC or GPL ships in the app.

**Normalisation for grading** (the `AnswerGrader` plug-in) [I]:
- Unicode NFC; *ů* and *ú*, *ě* and *e*, *i* and *y* are distinct in writing.
- **Formal tasks:** diacritics, length and *i*/*y* graded; Common Czech forms flagged with a note.
- **Informal tasks:** standard and Common Czech both accepted; answers without diacritics
  restored and accepted with a note when the restoration is unambiguous, otherwise counted as a
  length or spelling error *(judgement)*.
- Morpheme-level comparison: the grader names the concept of the first wrong ending (case,
  gender agreement, aspect).

**Input and answer formats:** a diacritics key row (*á č ď é ě í ň ó ř š ť ú ů ý ž*) in answer
fields; stem-plus-ending tiles for case forms at A1; aspect-choice tiles at A2; clitic-placement
tiles at A1–A2; free typing from A2.

**Fonts:** Latin Extended-A coverage (*ů*, *ě*, *ř*, *ď*, *ť*) in every display and caption font
[I].

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S19]; subscriber
counts were not read reliably and are omitted. Language mix and level are my judgement [I].
**Every channel needs a native reviewer's sign-off before it enters the allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Public broadcaster** | Český rozhlas (https://www.youtube.com/@ceskyrozhlas) | Public radio's video; standard and colloquial standard; B1–C1 |
| **News and talk** | DVTV (https://www.youtube.com/@DVTVvideo) | Online interview TV; page describes itself as the first internet TV in Czechia [V description]; B2–C1 |
| | Aktuálně (https://www.youtube.com/@aktualnecz) | News portal's video; B2 |
| | Týdeník Respekt (https://www.youtube.com/@Respekt) | Weekly magazine's video; C1 |
| **Learning** | Easy Czech (https://www.youtube.com/@easyczechvideos) | Street interviews in Prague and elsewhere, per its description [V]; real Common Czech with subtitles; A2–B1; best early real-speech source |
| | Learn Czech with CzechClass101.com (https://www.youtube.com/@CzechClass101) | Competitor; A1 |
| **Vlogs and entertainment** | Jirka Král (https://www.youtube.com/@JirkaKral), Vidrail (https://www.youtube.com/@Vidrail) | Name read from page; confirm these are the well-known Czech creators; fast Common Czech; B2–C1 |
| **Music** | Viktor Sheen (https://www.youtube.com/@viktorsheen), Ben Cristovao (https://www.youtube.com/@BenCristovaoOfficial), Calin (https://www.youtube.com/@calin_official) | Artist channels [V names; confirm Calin is the Czech rapper]; see §3.4 |
| **English-language Prague** | Honest Guide (https://www.youtube.com/@honestguide) | Mostly English; marketing context only, not target-language content |

**Not found by handle today:** Česká televize and ČT24, ČT déčko (children's), Seznam Zprávy,
Stream.cz, Kovy, GoGo, Anna Šulcová, Agraelus, Yzomandias, Pokáč, Mirai, Kryštof. Look them up by
hand; several short handles returned unrelated channels, so a name match alone is not enough. An
expats.cz list of learner channels (Learn Czech with a Praguer, Because Czech is Cool!,
DreamPrague) gives channel ids to check [V S20].

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **Česká televize** (ČT1, ČT2, ČT24, ČT déčko) | https://www.ceskatelevize.cz, https://ct24.ceskatelevize.cz, https://www.ctdecko.cz [V respond] | Public TV; ČT déčko is the children's channel (A2 listening) |
| **Český rozhlas** (Radiožurnál, Wave, Dvojka, Vltava) | https://radiozurnal.rozhlas.cz, https://wave.rozhlas.cz [V respond]; podcasts on mujRozhlas (403 to the script today) | Public radio; Wave is the youth station |
| **Nova, Prima** | — | Commercial TV; series and reality |
| **Evropa 2, Frekvence 1, Impuls** | — | Commercial radio |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **ČT24** | https://ct24.ceskatelevize.cz [V responds] | Public service news |
| **iROZHLAS** | https://www.irozhlas.cz (403 to the script today) | Public radio's news site |
| **Seznam Zprávy** | https://www.seznamzpravy.cz [V responds] | Large online outlet |
| **Deník N** | https://denikn.cz [V responds] | Subscription daily |
| **Novinky.cz**, **iDNES.cz**, **Aktuálně.cz** | https://www.novinky.cz, https://www.idnes.cz, https://www.aktualne.cz [V respond] | Major portals |
| **Respekt** | https://www.respekt.cz [V responds] | Weekly |

**No easy-Czech news service** comparable to Finland's *selkouutiset* was found [I]. Okiri's own
`social-news` rewrites at A2–B1 fill the gap.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Rap and pop:** Viktor Sheen, Ben Cristovao, Calin [V channels]; Yzomandias, Nik Tendo,
  Pokáč, Mirai, Marek Ztracený, Kryštof [I].
- **Classics:** Karel Gott, Lucie, Olympic, Michal David, Jaromír Nohavica [I].
- Lyrics are largely in Common Czech, a good bridge for `common-czech-endings`; rap needs the
  content filter.
- Czech film and TV classics (fairy-tale films at Christmas) are shared cultural references for
  `proverbs-and-references` [I].

### 3.5 Podcasts

None checked today. Candidates [I]: Český rozhlas's daily news podcast *Vinohradská 12*, Deník
N's podcasts, and conversational and comedy podcasts chosen by a native reviewer (target B1–C1
Common Czech); one or two learner podcasts.

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into real Common Czech (*dobrej*, *jo*,
  *v pohodě*), with the textbook form beside it.
- **`social-news`:** Okiri's own simple rewrites.
- **`social-song`:** current rap and pop.
- **`social-phrase`:** "how Czechs actually say it" (*dobré pivo* versus *dobrý pivo*), the
  vocative (*pane doktore*), diminutives (*pivko*, *chvilku*), *ř* tongue-twisters (*Třistatřicettři
  stříbrných stříkaček*).
- **Common Czech is the marketing hook:** textbook Czech is not what learners hear in Prague
  [I].

Duolingo's Czech course has about 0.77M learners from English [V-doc: `language-expansion.md`].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. Azure fast or batch transcription `cs-CZ`. 4. LLM correction pass for names and Common Czech spellings | YT [V-doc]. Scribe [V S1]. Azure STT [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual ASR** `ces_Latn` (318.3 training hours, CER 1.9; Apache-2.0). **MMS-1b-all** adapter `ces` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 13.3. ORTOFON gives a conversational test set if licensed | Omnilingual [V S6]. MMS [V S7]. Whisper [V-doc]. ORTOFON [V S10] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `cs` entry), so the journal and Say it are "unavailable" for Czech today [V S8]. **Recommendation:** `cs: "liveTarget"` on **Deepgram Nova-3 `cs`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). If the bake-off shows reliable per-word tags under Nova-3 `multi`, move `cs` to `liveTagged` | Deepgram [V S3]. Routing rules [V S8] |
| **Code-switching** | Czech-English mixing is common in tech and youth speech [I]; Czech-Slovak mixing occurs in media [I]. Route 3 by default; Scribe v3 Live multilingual as a second candidate. Slovak spans are labelled "other language", not errors | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | `cs` accepted. Kiri's prompt asks for colloquial standard with Common Czech forms in casual coaching calls, *ty* to the learner; scenario characters use *vy* with strangers | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Multilingual v2, Flash v2.5); choose a native Czech library voice tested on Common Czech text, length and *ř* [I]. 2. **Azure** `cs-CZ-VlastaNeural`, `cs-CZ-AntoninNeural`. 3. **MMS-TTS `ces`** (CC BY-NC) for pre-commercial reference audio only, if the model exists (not checked today) | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [I] |
| **Pronunciation feedback** | **Owner decision: the free MMS-based scorer** at the Practice level, outside level-up; commercially on Omnilingual alignment. Czech spelling is close to phonemic and length is scorable by duration ratios [I]. Scored: vowel length, first-syllable stress, syllabic *r*/*l*, *ch*/*h*. Feedback only: *ř*, intonation, regional variants. **No Azure benchmark** (cs-CZ is not in its pronunciation-assessment list) | Owner decision [V-doc: `redesign-pass3-notes.md`]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (street interviews, vlogs, talk radio, news), 40
  FLEURS `cs_cz` test sentences by the existing hash rule, ORTOFON excerpts if licensed, 50
  learner attempts.
- **Systems:** YT auto-captions, Scribe, Deepgram Nova-3 `cs` and `multi`, Azure, Omnilingual,
  MMS.
- **Scoring:** WER and CER, lemma-level accuracy, and a **Common Czech form WER** that counts
  *dobrej*/*dobrý* as distinct, to see which systems keep spoken forms and which normalise
  them.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard", with a register audit** (`launch-languages.md` §2.4). The
best 2023 LLM was at 0.96 of the best MT system on FLORES for Czech [V-doc:
`language-expansion.md` row 14], inside the tier-1 rule.

**Typical failures to audit for** [I]:
- **register:** dialogue in written standard where natives use Common Czech, or Common Czech
  forms in a formal email; inconsistent mixing within one speaker;
- aspect errors (imperfective where a single completed action is meant);
- case and agreement errors with numerals and in rarer paradigms;
- clitic placement;
- missing vocative in direct address; *slečna* used as a neutral title;
- Slovak words or endings leaking into Czech (the two are close and LLMs mix them).

**What tier 1 needs here:**
- native-written few-shots in **both** registers for each content type (vlog-style dialogue,
  chat, news rewrite, Kiri), labelled by register;
- an automated register and morphology audit: dialogue checked against the Common Czech table
  (§2.2), news rewrites checked for the written standard, every form run through the lemmatiser;
- a Czech–Slovak contamination check: flag forms found in a Slovak lexicon but not in the Czech
  one (and the reverse for `sk`);
- a native reviewer pass on a sample of shared content during the launch window (a quality step,
  not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`ces_Latn`) and a 50-item native
rating of generated Common Czech dialogue for naturalness (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Moravia and Silesia** are historical lands with their own identities; some people identify
  as Moravian. Present them with respect, and never treat Prague speech as the only real Czech.
- **Slovakia and Czechoslovakia.** The peaceful split of 1993 and the close relationship are
  shared history; never treat Slovak as a dialect of Czech.
- **Roma.** Roma face discrimination in Czechia; never use stereotypes, and present Romani
  language and culture with respect.
- **History:** the Nazi occupation and the Holocaust, the expulsion of Germans after 1945, the
  communist period, 1968 and the Velvet Revolution of 1989 are sensitive; keep them off
  automatic posting.
- **Politics** is polarised as elsewhere; never auto-post.
- **Communities:** large Ukrainian (many since 2022), Slovak and Vietnamese communities [I];
  present them as part of Czech society.
- **Surnames in -ová.** Women's surnames traditionally take *-ová*; a 2021 change to the law lets
  women choose a form without it [I]. Present both as valid; never mock either choice.
- **"Eastern Europe".** Many Czechs place their country in Central Europe; use "Central Europe".
- **Stereotypes to avoid:** beer and drunkenness, "cold" Czechs, Prague scams as the image of the
  country, *ř* as a joke about the speakers rather than the sound.
- **Strong language** is frequent in casual video (*vole* as a filler among friends); the content
  filter and `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions:** Ústav pro jazyk český AV ČR (norms, the language handbook); Charles
  University's Institute for Language and Preparatory Studies (ÚJOP, Czech as a foreign language
  and the CCE exams); the National Pedagogical Institute (residence exam).
- **Data and NLP:** the Czech National Corpus (ORTOFON counts and terms, cnk@korpus.cz); ÚFAL
  (MorphoDiTa commercial licence); Mozilla Common Voice (`cs`).
- **Teachers:** teachers of Czech as a foreign language, including Moravian universities (Brno,
  Olomouc), for the Common Czech policy and placement.
- **Creators:** Easy Czech as a launch partner; Czech creators who explain slang.
- **Diaspora:** Czech heritage schools and associations abroad, for heritage testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Common Czech through the pipeline** | Tap-to-learn, grading and counts split one word into two; learners marked wrong for natural speech | Normaliser (§2.2); grader accepts both; register graded separately |
| **NC licences on the best Czech NLP** (MorphoDiTa models, PDT) [V] | Best tools unusable commercially | Ask ÚFAL; meanwhile train on UD Czech-CAC (CC BY-SA) |
| **Spoken data terms unclear** (ORTOFON under the CNC agreement) [V] | Spoken ranks rest on Okiri's pool at first | Ask the CNC for counts; pool and radio transcripts meanwhile |
| **Typing without diacritics** [I] | Answers marked wrong, or wrong forms accepted | Diacritics restoration with ambiguity flags (§2.2) |
| **Case and aspect load** for every native group [I] | Drop-off at A1–A2 | Chunks first, tiles, morpheme-level feedback |
| **LLM writes standard Czech in dialogue** [I] | Content sounds like a textbook | Register audit and few-shots (§5) |
| **Czech–Slovak mixing in generated text** [I] | Wrong words in content | Contamination check (§5) |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `cs: "liveTarget"` after the bake-off |
| **No pronunciation benchmark** (Azure lacks cs-CZ) [V] | Scorer quality unknown | Native-rated test set of 200 learner attempts |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one a teacher of Czech as a foreign language, one from Moravia.
2. The lemmatiser, Common Czech normaliser, diacritics restoration and aspect-pair table, and the
   spoken frequency list.
3. Bake-off results and a `cs` entry in `speak.routing.recognisers`.
4. A curated, reviewed channel, news and podcast allowlist (§3).
5. Two-register few-shots, the register audit, the Slovak contamination check, and Kiri's Czech
   persona.
6. Pronunciation lexicon and reference audio in both registers.
7. Content authoring for 214 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms, Common Czech spellings and judgement calls 1–5 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `cs` to the language config** (device and server): Latin script, diacritics key row, two-register grading flag, tiles, font check | 1–2 days | — |
| 3 | **Ask for licences:** ÚFAL (MorphoDiTa and MorfFlex CZ, commercial), the CNC (ORTOFON and ORAL counts) | 1 day of correspondence, then waiting | — |
| 4 | **Channel, news and podcast allowlist** from §3, reviewed; tag level band, register and region | 2–3 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback, Common Czech check | 2 days | 2 |
| 6 | **Lemmatiser, Common Czech normaliser, diacritics restoration, aspect-pair table** (§2.2–2.3) | 10–14 days | 1 |
| 7 | **First frequency list** (pool plus radio, then ORTOFON counts if cleared) | 3–4 days | 3, 5, 6 |
| 8 | **LX-2 bake-off** (captions, live ASR, scorer, FLORES) → set `speak.routing.recognisers.cs` | 3 days | 5 |
| 9 | **LLM tier-1 setup:** two-register few-shots, register and morphology audit, Slovak check, naturalness ratings | 3–4 days | 1, 6 |
| 10 | **Grader:** morpheme-level case, agreement and aspect matchers; register handling; diacritics policy; tiles | 6–8 days | 6 |
| 11 | **Concept bundle and content:** load the 214-row bundle; author A1–B1 first (141 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Czech persona, ElevenLabs voice choice tested on Common Czech, scenario characters | 2 days | 8, 9 |
| 13 | **Pronunciation card:** lexicon, length scoring, *ř* feedback, reference audio in both registers | 4–6 days | 6, 8 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Czech `ces` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Czech in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5, realtime v1): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `cs`, `cs-CZ`; Nova-3 multilingual set appears to include `cs`, read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (cs-CZ real-time and batch transcription; voices Vlasta and Antonín; the 33 pronunciation-assessment locales do not include cs-CZ): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`ces_Latn`, 318.3 h, CER 1.9): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; licence Apache-2.0 [V-doc: `docs/languages/fi.md` S6] |
| S7 | MMS-1b-all model files (adapter `ces`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` includes `cs`; `recognisers` has no `cs` entry |
| S10 | ORTOFON corpus (v1–v3 sizes, recording method, KonText access): https://wiki.korpus.cz/doku.php/en:cnk:ortofon |
| S10b | CNC comparative frequency lists SYN2000–SYN2015, word forms and lemmas, CC BY 4.0: https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy |
| S11 | Licence agreement for CNC data on LINDAT (returned HTTP 503 today): https://lindat.mff.cuni.cz/repository/static/license-cnc-data.html ; ORAL and ORTOFON sample on Hugging Face (CC BY-NC-SA 4.0, via search result): https://huggingface.co/datasets/CZLC/CNC_oral_ortofon |
| S12 | Common Voice language stats (`cs`: 273 h recorded, 76 h validated, 1,159 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S15 | MorphoDiTa: code MPL-2.0 (https://raw.githubusercontent.com/ufal/morphodita/master/LICENSE); Czech models CC BY-NC-SA, commercial use needs the authors' written permission (https://ufal.mff.cuni.cz/node/716 and https://lindat.mff.cuni.cz/services/catalog/view/http:__hdl_handle_net_11234_1-4794, via search results) |
| S16 | UD Czech treebank licences: PDT CC BY-NC-SA 4.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Czech-PDT/master/LICENSE.txt), FicTree CC BY-NC-SA 4.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Czech-FicTree/master/LICENSE.txt), CAC CC BY-SA 4.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Czech-CAC/master/LICENSE.txt) |
| S17 | Ministry of the Interior, Czech language exam for permanent residence (A2 from 1 September 2021): https://mvcr.cz/npo/clanek/czech-language-exam.aspx ; exam portal https://cestina-pro-cizince.cz/trvaly-pobyt/en/ (via search results; portal responds) |
| S18 | Simplemma LICENSE (MIT): https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE |
| S19 | YouTube channel pages for every channel in §3.1 (name, and description where quoted, read from the page by script); news and broadcaster sites in §3.2–3.3 (HTTP 200 unless noted) |
| S20 | expats.cz, "11 fun YouTube channels for learning or practicing Czech": https://expats.cz/czech-news/article/10-great-youtube-channels-for-learning-or-practicing-czech |
| — | Repository: `docs/language-expansion.md` (Czech row 14), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/cs.md`, `docs/languages/fi.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file list, Common Voice stats, the Azure
language page, licence files, YouTube and news pages) were parsed only, as untrusted data.
Hugging Face rate-limited the FLEURS and MMS-TTS checks. Nothing in the repository changed
except this file and `docs/curriculum/cs.md`. No ASR or TTS was run and no credits were spent.
