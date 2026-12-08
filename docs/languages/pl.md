# Polish (`pl`): launch readiness brief

**Status:** for owner review, 8 December 2026 (mapping round 3). Documents only; nothing here
changes code. The concept map is `docs/curriculum/pl.md` (216 concepts, A1–C2, passes
`validate.py`).

**Owner decision, 8 December 2026:** Polish launches at **full launch level**
(`redesign-pass3-notes.md`, "The full launch list"):
- no beta label;
- content as immersive as French or Spanish;
- frequency first: case forms come through high-frequency chunks (*nie mam czasu*, *w domu*,
  *jestem studentem*, *panie Tomaszu*) before tables, and the spoken forms natives use (*dzięki*,
  *spoko*, *no*, final *ę* said as *e*) are taught from A1.

This brief takes those decisions as given and lists what full launch still needs.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V computed]** computed today from a file named in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Polish is a Tier 1 language on every vendor capability, with the best open licensing of the
Slavic launch languages, and two engineering problems: case and gender morphology everywhere,
and no live code-switching recogniser.**

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `launch-languages.md` §1.1] and ElevenLabs
  Scribe, which puts Polish (`pol`) in its "Excellent" bucket (≤ 5% WER) [V S1]. Whisper large-v2
  FLEURS WER 5.4 [V-doc: `launch-languages.md` §1.1].
- **Live ASR:** Deepgram Nova-3 has a monolingual Polish model (`pl`) [V S3]. **Polish is not in
  Deepgram's per-word code-switching `multi` set**, which is English, Spanish, French, German,
  Hindi, Russian, Portuguese, Japanese, Italian and Dutch [V S3]. `launch-languages.md` §2.2 lists
  "DG multi [V]" for Polish; that row needs correcting. Polish routes as `liveTarget`.
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Polish [V S2];
  Azure has `pl-PL-AgnieszkaNeural`, `pl-PL-MarekNeural` and `pl-PL-ZofiaNeural` [V S5].
- **Agents:** ElevenLabs Agents accept `pl` [V S8: `config.ts` `agentLanguages`].
- **Open ASR:** Omnilingual reports 667.0 training hours and CER 1.9 for `pol_Latn` (Meta's 7B
  LLM-ASR table) [V S6]; Okiri's base model is `omniASR_CTC_1B_v2` (Apache-2.0), whose CERs ran
  1.5–3 times Meta's published figures on Okiri's other test sets [V-doc:
  `omnilingual-vs-mms.md` §0, §3]. MMS has a `pol` adapter [V S7].
- **Pronunciation benchmark:** **Azure pronunciation assessment lists pl-PL** among its 33
  locales [V S5], so Okiri's own Omnilingual-based scorer can be calibrated against a commercial
  scorer, which Czech and Hungarian cannot do.
- **Open speech data:** Common Voice `pl` has 193 recorded and 178 validated hours from 3,485
  speakers [V S12]; the Spokes conversational corpora (about 1,024 h) are CC BY-NC-ND in their
  open release [V S11].

**The licensing is good:** Morfeusz 2 and its SGJP inflection data, the best Polish
morphological analyser and generator, are two-clause BSD [V S15]; the manually annotated 1M-word
NKJP subcorpus is CC BY [V S10]. The traps are the default neural models: spaCy's Polish models
are GPL-3.0 and the UD Polish-PDB treebank is CC BY-NC-SA 4.0 [V S16, S17].

**What full launch still needs, in order** (§8):
1. Native reviewers (one a teacher of Polish as a foreign language; one from outside Warsaw,
   ideally Silesia or Lesser Poland).
2. A `pl` entry in `speak.routing.recognisers` (today the journal and Say it have no route for
   Polish [V S8]) after the bake-off.
3. The analyser pipeline (Morfeusz 2 plus a disambiguating tagger), diacritics restoration and
   gender-aware grading.
4. A spoken frequency list (pool captions and radio transcripts first; spoken-corpus counts if
   licensed).
5. Native-written few-shots and a morphology audit for generated Polish.
6. The reviewed channel and news allowlist, balanced across Poland's polarised media; content for
   216 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Polish (*polszczyzna ogólna*) as it is spoken, with the general
  pronunciation of national media (`curriculum/pl.md`, "Variety, orthography and the
  frequency-first rules"). Polish has no second everyday grammar beside the standard [I]; casual
  speech differs in particles, colloquial words, reductions and a few spoken constructions, which
  are taught from A1.
- **Accepted everywhere:** final *ę* said as *e*; *gdzie* for *where to*; both stress patterns of
  *-liśmy* forms; the Kraków and Poznań voicing across word boundaries; regional words (*na
  polu*, *na dworze*) [I].
- **Recognition only:** moved person endings (*gdzieś był*), the *-wszy* participle, the
  pluperfect and older literary forms, swearing, dialects.
- **Regional languages:** Kashubian is a regional language in Polish law [I]; Silesian's status
  is debated [I]. Both are presented with respect at C1 and are not Polish-feed content below
  C1. Okiri never calls Silesian or Kashubian "dialects of Polish" in its own voice; it reports
  the debate.
- **Orthography:** the Council for the Polish Language (RJP) norm and the PWN dictionaries. **New
  spelling rules took effect on 1 January 2026** [V S19]: capitals for inhabitants of towns and
  villages (*Warszawianin*) and for brand and model names; *nie* always joined to inflected
  participles and to adjectives and adverbs in every degree (*nielepiej*); *pół-* joined; *-by*
  written apart after conjunctions; several rules on capitals and hyphens; one planned change
  withdrawn on 27 October 2025 [V S19]. Okiri writes to the 2026 rules and accepts the earlier
  spellings for these points *(judgement)*. A new spelling dictionary is expected at the end of
  2026 [V S19, via search result].
- **Diacritics** (*ą ć ę ł ń ó ś ź ż*) are graded in formal tasks; informal chat answers typed
  without them are restored and accepted with a note when unambiguous *(judgement)*.
- **Name of the language and country:** "Polish", "Poland"; Poland is in Central Europe, and
  Okiri does not describe it as "Eastern Europe" [I].

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **lemmas** (Morfeusz 2 analysis plus disambiguation, §2.3).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual Polish captions first, then YouTube automatic captions through Supadata) | What learners actually hear in the feed | Target ≥ 2M running words [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Scribe transcripts of talk radio, podcasts and street interviews** (§3.2, §3.5) | Spontaneous talk | Target 20–50 h [I] | Counting only [I] | Second ranking source |
| 3 | **Spokes and SpokesBiz** (PELCRA, University of Łódź; CLARIN-PL) | Casual conversation, transcribed | SpokesBiz over 650 h; the Spokes collection about 1,024 h, 8.5M words [V S11, via search results] | Open release on Hugging Face **CC BY-NC-ND 4.0** [V S11] | **Best spoken check.** Ask PELCRA for frequency counts under commercial terms; meanwhile for internal comparison only, pre-commercial |
| 4 | **NKJP 1M** (manually annotated subcorpus of the National Corpus of Polish) | Lemmatised, tagged text across genres, including some spoken data [I] | 1M words; NKJP as a whole about 1.5 billion words [V S10] | **CC BY** [V S10] | Clean lemma counts usable commercially; tagger training data |
| 5 | **KWJP lists** (IPI PAN, balanced Corpus of Contemporary Polish) | Lemma and word-form lists for fiction, factual and news texts, with dispersion measures [V S10b] | not stated | Licence not stated on the page [V S10b] | Written comparison; ask for terms |
| 6 | **FrequencyWords 2018 `pl`** (OpenSubtitles) | Subtitle word forms | 237.3M tokens, 1,491,400 types [V computed S13] | **CC BY-SA 4.0** content, MIT code [V S13] | Word-form check; used in the map for A1 evidence [V computed] |
| 7 | **SUBTLEX-PL** (Mandera et al., 2015) | Subtitle word and lemma frequencies, contextual diversity [V S14, via search result] | not checked | "Freely available for research purposes" [V S14, via search result] | Check only, unless commercial terms are granted |
| 8 | **Common Voice `pl`** | Read sentences | 193 h recorded, 178 h validated, 3,485 speakers [V S12] | CC0 [I] | Pronunciation and ASR test set |
| 9 | **FLEURS `pl_pl`** | Read sentences | not checked today | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |

**Caveat on subtitles.** Most Polish film subtitles are translations of English-language films
[I]; their ranks overstate some words (*kurwa* at 304, *okej* at 769) and understate others. They
never decide a placement alone *(judgement)*.

### 2.2 What to build first

1. **Analyser pipeline** (§2.3): Morfeusz 2 for analysis and generation, a disambiguating tagger
   for context, and an LLM fallback with a confidence flag. **Effort:** 3–5 days [I].
2. **Aspect-pair and gender table** so counts and tap-to-learn link *robić* and *zrobić*, and
   *nauczyciel* and *nauczycielka* (`curriculum/pl.md`, vocabulary targets). **Effort:** 2 days
   plus review [I].
3. **Diacritics restoration** for typed answers and chat-style text: a dictionary and n-gram
   model (or LLM) that restores *ą ć ę ł ń ó ś ź ż*, with ambiguous cases flagged rather than
   guessed (*pisze* and *piszę*, *zona* and *żona*, *laska* and *łaska*) [I]. **Effort:** 2–3
   days [I].
4. **First list** from pool captions plus 20 h of radio; compare with NKJP 1M and the subtitle
   list; then Spokes counts if licensed.
5. **Hand lists pinned to the top:** pronouns with their short forms, *być*, *mieć*, *pan*,
   *pani*, *proszę*, *dzięki*, *no*, *dobra*, *przecież*, *chyba*, *właśnie*, greetings, numbers.

### 2.3 Engine notes (Latin script; no script track)

Polish needs no script track, but it needs morphology, gender-aware grading and diacritics
handling.

**Lemmatiser, generator and tagger** [licences V S15–S18 unless marked]:

| Tool or data | What it does | Licence | Commercial use |
|---|---|---|---|
| **Morfeusz 2** with SGJP inflection data (IPI PAN) | Morphological analysis and generation for every inflected form | **Two-clause BSD**, program and inflection data [V S15] | **Yes**, with attribution; the page says a separate commercial licence is not needed [V S15] |
| **Morfologik** (stemming library and Polish dictionary) | Dictionary-based lemmatisation, used by LanguageTool | Library BSD-style [V S18]; dictionary terms not read [I] | Library yes; check the dictionary |
| **Concraft-pl** | Disambiguating tagger on Morfeusz output | Code BSD-style [V S18]; models trained on NKJP 1M [I] | Likely yes; confirm model licence |
| **KRNNT** | Neural tagger | **LGPL-3.0** [V S18] | Server-side use is fine; check model terms |
| **spaCy `pl_core_news_*`** | Pipeline | **GPL-3.0**; its sources (UD Polish-PDB, NKJP) are listed as GPL-3.0 in the model metadata [V S17] | Server-side only, never in the app; prefer the tools above |
| **UD Polish-PDB** | Treebank | **CC BY-NC-SA 4.0** [V S16] | No for a commercial model |
| **UD Polish-LFG** | Treebank (includes 7.3% spoken sentences) | **GPL-3.0** [V S16] | Copyleft; server-side only |
| **UD Polish-PUD**, **UD Polish-MPDT** | Treebanks | **CC BY-SA 4.0** [V S16] | Yes, with attribution and share-alike; small |
| **Stanza** Polish | Neural pipeline | Code Apache-2.0 [I]; default model trained on PDB [I] | Retrain on PUD, MPDT and NKJP 1M for commercial use |
| **Hunspell `pl_PL`** / LanguageTool | Spelling and grammar checks | Open licences, terms not read [I] | Server-side checks of generated text |

**Recommendation** *(judgement)*: Morfeusz 2 with SGJP as the analyser and generator (generation
also drives the grader's "did you mean" forms and the case tiles), Concraft-pl or a tagger
trained on NKJP 1M for disambiguation, and an LLM fallback for unknown forms. Nothing GPL or NC
ships in the app; GPL tools run server-side only if used at all.

**Normalisation for grading** (the `AnswerGrader` plug-in) [I unless marked]:
- **Unicode NFC.** All letters with diacritics are precomposed in NFC; *ó*, *ż*, *ź* typed with
  combining marks (some keyboards and OCR) are composed before comparison.
- **Diacritics:** graded in formal tasks; in informal tasks restored and accepted with a note when
  the restoration is unambiguous, otherwise counted as a spelling error *(judgement)*.
- **Spelling pairs** *ó*/*u*, *rz*/*ż*, *ch*/*h*: graded as spelling, with feedback naming
  `spelling-o-u-rz-z-ch-h`, never as a meaning error.
- **2026 rules:** both the 2026 and the earlier spellings accepted for the changed points (*nie*
  with participles and comparatives, capitals for inhabitants and brands, *pół-*) [V S19 for the
  rules; acceptance *(judgement)*].
- **Gender-aware matching:** first- and second-person past and conditional forms (*byłem*,
  *byłam*, *zrobiłbyś*, *zrobiłabyś*) are checked against the learner's chosen form and the
  addressee's gender; where the addressee's gender is unknown, both are accepted *(judgement)*.
- **Morpheme-level comparison:** the grader names the concept of the first wrong ending (case,
  gender or virile agreement, aspect, genitive of negation).
- **Spoken forms:** *gdzie* for *dokąd*, *jak* for *jeśli*, *czemu*, relative *co*: accepted in
  informal tasks, flagged with a note in formal ones.

**Input and answer formats:** a diacritics key row (*ą ć ę ł ń ó ś ź ż*) in answer fields (the
iOS Polish keyboard's long-press is enough for many learners [I]); stem-plus-ending tiles for case
forms at A1; aspect-choice tiles at A2; *się*-placement tiles at A1–A2; free typing from A2.

**Fonts:** Latin Extended-A coverage (*ą*, *ę*, *ł*, *ń*, *ś*, *ź*, *ż*, *ć*) in every display
and caption font, including the ogonek under *ą* and *ę* at small caption sizes [I].

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name (and description where quoted) read from
the page by script [V S20]; subscriber counts did not read reliably and are omitted. Language mix
and level are my judgement [I]. **Every channel needs a native reviewer's sign-off before it
enters the allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **News** | TVP Info (https://www.youtube.com/@TVPInfo) | Public broadcaster's news channel [V name, description]; B2–C1 |
| | TVN24 (https://www.youtube.com/@tvn24) | Commercial news channel [V name, description]; B2–C1 |
| | Kanał Zero (https://www.youtube.com/@KanalZeroPL) | YouTube-first talk and news channel, website zero.pl [V description]; B2–C1; strongly opinionated hosts, needs a balance review |
| **Sport** | Kanał Sportowy (https://www.youtube.com/@kanal_sportowy) | Sports talk [V name, description with kanalsportowy.pl]; B2; football vocabulary |
| **Learning** | Easy Polish (https://www.youtube.com/@EasyPolish) | Street interviews; "Aga, Justyna, and the Easy Polish team from Katowice", teaching Polish for over 10 years [V description]; real speech with subtitles; A2–B1; best early real-speech source and a launch-partner candidate |
| | Polish with Dorota (https://www.youtube.com/@PolishwithDorota), Polish with Anna (https://www.youtube.com/@polishwithanna) | Teacher channels [V names; Dorota's description read]; A1–B1 |
| | Learn Polish with PolishPod101.com (https://www.youtube.com/@PolishPod101) | Competitor [V name]; A1–A2 |
| **About the language (for natives)** | Mówiąc Inaczej (https://www.youtube.com/@MowiacInaczej) | "A channel about the Polish language: spoken, written and sung" [V description, translated]; C1; strong source for `social-phrase` and norm questions |
| **Children** | TVP ABC (https://www.youtube.com/@TVPABC) | Public broadcaster's children's programmes, described as free of violence [V description]; A2 listening |
| **Science and explainers** | Nauka. To Lubię (https://www.youtube.com/@NaukaToLubie) | Physicist Tomasz Rożek popularising science [V description]; B1–B2 |
| **Comedy** | Rafał Pacześ (https://www.youtube.com/@RafalPaczes) | "The only official channel" of the stand-up comedian [V description]; C1; strong language filter |
| | AbstrachujeTV (https://www.youtube.com/@AbstrachujeTV), Archiwum Darwina / Grupa Filmowa Darwin (https://www.youtube.com/@GrupaFilmowaDarwin), Kabaret Moralnego Niepokoju (https://www.youtube.com/@KabaretMoralnegoNiepokoju) | Sketch comedy and cabaret [V names]; confirm the cabaret channel is official; B2–C1 |
| **Food and vlogs** | Książulo (https://www.youtube.com/@Ksiazulo) | Food review vlogs [V name]; B2; fast colloquial speech |
| **Radio** | Polskie Radio (https://www.youtube.com/@polskieradiopl), RMF FM (https://www.youtube.com/@RMFFM) | Broadcasters' video [V names, descriptions]; B1–C1 |
| **Music** | Taco Hemingway (https://www.youtube.com/@TacoHemingwayOfficial), MATA (https://www.youtube.com/@MATA), sanah (https://www.youtube.com/@sanahmusic) | Names read from the pages [V]; confirm each is the artist's official channel; see §3.4 |

**Not found by handle today:** Polsat News, Quebonafide, Friz, Radio 357, Radio Nowy Świat,
Krzysztof Gonciarz, Uwaga! Naukowy Bełkot, Polish with John, Real Polish. Look them up by hand.
`@DawidPodsiadloOfficial` returned a channel titled "Dawid podsiadlo official", which may not be
the artist's own; `@tvp_info`, `@HistoriaBezCenzury`, `@RealPolish` and `@polskieradio`
returned unrelated or small channels. A name match alone is not enough.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **TVP** (TVP1, TVP2, TVP Info, TVP ABC, TVP VOD) | https://www.tvp.info, https://abc.tvp.pl, https://vod.tvp.pl [V respond] | Public TV; TVP ABC is the children's channel (A2 listening). Its governance changed in 2023–24 and remains politically contested [I] |
| **TVN, TVN24** | https://tvn24.pl [V responds] | Commercial; series and news |
| **Polsat, Polsat News** | https://www.polsatnews.pl [V responds] | Commercial; series, reality and news |
| **Polskie Radio** (Jedynka, Dwójka, Trójka, Czwórka) | https://www.polskieradio.pl [V responds] | Public radio |
| **RMF FM**, **Radio ZET** | https://www.rmf.fm, https://www.radiozet.pl [V respond] | The largest commercial stations [I] |
| **Radio 357**, **Radio Nowy Świat** | https://radio357.pl, https://nowyswiat.online [V respond] | Listener-funded stations founded by former Trójka journalists [I]; talk and music, strong for B2–C1 listening |
| **TOK FM** | https://www.tokfm.pl [V responds] | Talk and news radio |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **PAP** (Polish Press Agency) | https://www.pap.pl [V responds] | National agency; the most neutral wire source |
| **TVN24**, **Polsat News**, **TVP Info** | https://tvn24.pl, https://www.polsatnews.pl, https://www.tvp.info [V respond] | Broadcasters' news sites |
| **Onet**, **Wirtualna Polska** | https://www.onet.pl, https://www.wp.pl [V respond] | The largest portals |
| **Gazeta Wyborcza**, **Rzeczpospolita**, **Dziennik Gazeta Prawna** | https://wyborcza.pl, https://www.rp.pl, https://www.gazetaprawna.pl [V respond] | National dailies across the spectrum; several paywalled |
| **OKO.press** | https://oko.press [V responds] | Investigative and fact-checking |
| **money.pl**, **Sport.pl**, **Przegląd Sportowy** | https://www.money.pl, https://sport.pl, https://www.przegladsportowy.pl [V respond] | Business and sport |
| **Notes from Poland** | https://www.notesfrompoland.com [V responds] | English-language; marketing context and fact checks only |

**Balance rule** *(judgement)*: Polish media are strongly polarised [I]. The allowlist mixes
outlets across the spectrum, `social-news` stories are checked against PAP or two outlets of
different leanings, and political stories never auto-post. No easy-Polish news service
comparable to Finland's *selkouutiset* was found [I]; Okiri's own A2–B1 rewrites fill the gap.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Pop and singer-songwriters:** Dawid Podsiadło, sanah [V channel], Daria Zawiałow, Kortez,
  Ralph Kaminski, Margaret.
- **Rap:** Taco Hemingway [V channel], Mata [V channel], Quebonafide, Sobel, Białas; lyrics need
  the content filter.
- **Classics:** Czesław Niemen, Maryla Rodowicz, Republika, Lady Pank, Perfect, Kult, Krzysztof
  Krawczyk; *disco polo* as a popular genre, presented without mockery.
- Lyrics are good material for case chunks and diminutives; *sanah*'s and Podsiadło's lyrics are
  often clear enough for B1 [I].
- Christmas carols (*kolędy*) and the Christmas Eve film tradition are shared cultural
  references for `proverbs-and-references` [I].

### 3.5 Podcasts

Checked today: Real Polish (https://realpolish.pl, responds [V]; a learner podcast in Polish
[I]). Candidates [I]: the Easy Polish podcast; talk and news podcasts from Radio 357, Radio Nowy
Świat and TOK FM; *Mówiąc Inaczej* audio; conversational and comedy podcasts chosen by a native
reviewer (target B1–C1).

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into real spoken Polish (*spoko*, *serio*,
  *no weź*), with the textbook form beside it.
- **`social-news`:** Okiri's own simple rewrites, balanced (§3.3).
- **`social-song`:** current pop and rap, a case chunk or diminutive per clip.
- **`social-phrase`:** "how Poles actually say it" (*dzięki* versus *dziękuję*, *spoko*), the
  vocative (*panie Tomaszu*), diminutives (*chwileczkę*, *kawka*), the sibilant series and the
  tongue-twister *W Szczebrzeszynie chrząszcz brzmi w trzcinie* [I].
- **The hook:** Polish is famous for being hard; Okiri shows that the first hundred chunks carry
  the cases for you [I].

Duolingo's Polish course has about 2.2M learners from English [V-doc: `launch-languages.md`
§1.1]; Polish Wikipedia has 1,717,046 articles [V-doc: same].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then YouTube automatic captions. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER). 3. Azure fast or batch transcription `pl-PL`. 4. LLM correction pass for names and spoken forms | YT [V-doc]. Scribe [V S1]. Azure STT [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual ASR** `omniASR_CTC_1B_v2` (Apache-2.0), the speech worker's base model; Meta reports `pol_Latn` 667.0 training hours and CER 1.9 for its 7B LLM-ASR model, so expect the 1B CTC to be worse. **MMS-1b-all** adapter `pol` (CC BY-NC, pre-commercial comparison only). Whisper v2 FLEURS WER 5.4 | Omnilingual [V S6; V-doc `omnilingual-vs-mms.md`]. MMS [V S7]. Whisper [V-doc] |
| **Live / learner ASR** | **Not yet in `config.ts` `speak.routing.recognisers`** (no `pl` entry), so the journal and Say it are "unavailable" for Polish today [V S8]. **Recommendation:** `pl: "liveTarget"` on **Deepgram Nova-3 `pl`** (monolingual [V S3]), with LLM span detection for the learner's own-language spans (`launch-languages.md` §2.5, route 3). `liveTagged` is not available: Polish is not in the Nova-3 `multi` set [V S3]. Azure real-time `pl-PL` as the second candidate | Deepgram [V S3]. Azure [V S5]. Routing rules [V S8] |
| **Code-switching** | Polish–English mixing is common in tech, work and youth speech [I]; Polish–Ukrainian contact is growing [I]. Route 3 (LLM spans on the target transcript) by default; Scribe v3 Live multilingual as a second candidate in the bake-off. Ukrainian or Russian spans are labelled "other language", not errors | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | `pl` accepted. Kiri's prompt asks for natural spoken Polish with *ty* to the learner in coaching calls and the learner's own gender in every address; scenario characters use *pan* or *pani* with strangers | [V S8] |
| **TTS** | 1. **ElevenLabs v4** (also v4 Turbo, v3, Multilingual v2, Flash v2.5); choose a native Polish library voice and test it on the sibilant series, nasal vowels and vocatives [I]. 2. **Azure** `pl-PL-AgnieszkaNeural`, `pl-PL-MarekNeural`, `pl-PL-ZofiaNeural`. 3. MMS-TTS `pol` (CC BY-NC) for pre-commercial reference audio only, if the model exists (not checked today) | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [I] |
| **Pronunciation feedback** | **Owner decision: Okiri's own scorer** at the Practice level, outside level-up, running GOP-style forced alignment on Omnilingual (`pronunciation-lab`'s scorer runs unchanged on its posteriors [V-doc: `omnilingual-vs-mms.md` §0]). Polish spelling is close to phonemic [I]. Scored: the three sibilant series, *y*/*i*, penultimate stress, nasal vowels before fricatives. Feedback only: *ą*/*ę* before stops and at word end, *r*, intonation, regional voicing. **Benchmark:** Azure pronunciation assessment `pl-PL` [V S5] on the same 200 learner attempts, to calibrate thresholds (and as a paid fallback if the owner wants one) | Owner decision [V-doc: `redesign-pass3-notes.md`]. Azure list [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.**
- **Test material:** 40 real clips from §3 (street interviews, vlogs, talk radio, stand-up,
  news), 40 FLEURS `pl_pl` test sentences by the existing hash rule, 20 Spokes excerpts if
  licensed for evaluation, 50 learner attempts across native languages.
- **Systems:** YT auto-captions, Scribe, Deepgram Nova-3 `pl`, Azure, Omnilingual CTC 1B, MMS
  `pol` (pre-commercial comparison).
- **Scoring:** WER and CER, plus **lemma-level accuracy** and **ending accuracy** (a wrong case
  ending fails a word in WER but matters differently for captions than for grading), and
  diacritics error rate.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard", with a morphology audit** (`launch-languages.md` §2.4).
The best 2023 LLM was at 0.96 of the best MT system on FLORES for Polish [V-doc:
`language-expansion.md` row 8], inside the tier-1 rule.

**Typical failures to audit for** [I]:
- **gender:** Kiri or a character switching gender in the past tense mid-dialogue; addressing a
  learner with the wrong gender (*zrobiłeś* to a woman);
- the plural for groups with men (*oni były*, *dwa studenci* for *dwóch studentów*);
- numerals and case (*pięć osoba*, the genitive after five and up);
- the genitive of negation (*nie mam czas*);
- aspect (imperfective where one completed action is meant);
- register: textbook dialogue without particles, or *pan* and *ty* mixed for one addressee;
  English calques in word order and idiom;
- capitalised *Pan* and *Ty* in dialogue, which belong to letters [I];
- spelling to the pre-2026 rules where the 2026 rules apply.

**What tier 1 needs here:**
- native-written few-shots for each content type (vlog-style dialogue, chat, news rewrite,
  Kiri), labelled by register and speaker gender;
- an automated morphology audit: every generated sentence run through Morfeusz 2 and the tagger
  (§2.3), checking agreement (gender, virile, number-case) and flagging unknown forms before
  caching;
- a gender-consistency check per speaker in dialogues and per addressee in Kiri's turns;
- a native reviewer pass on a sample of shared content during the launch window (a quality step,
  not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`pol_Latn`) and a 50-item native
rating of generated dialogue for naturalness (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **The Second World War and the Holocaust.** The camps built by Nazi Germany in occupied Poland
  are never called "Polish camps"; Okiri writes "German Nazi camps in occupied Poland". Polish
  suffering under both German and Soviet occupation, and the Holocaust of Polish Jews, are both
  part of the history and are presented with care; never auto-posted.
- **Recent history:** the communist period, Solidarity and 1989, and the Smolensk air disaster of
  2010 are emotionally and politically charged; never auto-posted.
- **Politics** is strongly polarised, including views of the public broadcaster; never auto-post,
  balance outlets (§3.3).
- **Religion:** the Catholic Church has a large cultural role; present it with respect and
  without taking sides on the debates around it (abortion, LGBT rights), which stay off automatic
  posting.
- **Communities:** a large Ukrainian community, especially since 2022, and Belarusian, Jewish,
  Roma, German, Lithuanian, Silesian and Kashubian communities; present them as part of Polish
  society.
- **Regional identities:** Silesians and Kashubians have their own identities and languages;
  Górale (highlanders) their own culture. Never treat their speech as incorrect Polish.
- **Neighbours:** relations with Germany, Russia, Ukraine and Lithuania carry historical weight;
  avoid jokes about borders and history.
- **The diaspora (Polonia)** in the UK, the US, Germany and elsewhere includes many heritage
  learners; never mock heritage Polish or anglicisms.
- **"Eastern Europe".** Many Poles place their country in Central Europe; use "Central Europe".
- **Stereotypes to avoid:** drinking, theft and "Polish plumber" jokes, old American "Polish
  jokes", the language as "impossible" in a way that mocks its speakers.
- **Feminine job titles** are a live debate; present every choice as valid
  (`feminine-titles-and-forms`).
- **Strong language** is very frequent in casual video and film [V computed: one common swear
  word ranks 304 in the subtitle list]; the content filter and `strong-language-awareness` (C1)
  handle it.
- **Name days, Wigilia and All Saints' Day** are central customs; useful and warm content, never
  trivialised [I].

**Community partners worth approaching** [I]:
- **Institutions:** the Council for the Polish Language (RJP); PWN (*Poradnia językowa*); the
  State Commission for the Certification of Proficiency in Polish as a Foreign Language
  (certyfikatpolski.pl); NAWA (Polish National Agency for Academic Exchange); the Jagiellonian
  University's Centre for Polish Language and Culture and the University of Łódź's school of
  Polish for foreigners.
- **Data and NLP:** IPI PAN (Morfeusz, NKJP, KWJP terms); PELCRA at the University of Łódź
  (Spokes and SpokesBiz counts and terms); CLARIN-PL; Mozilla Common Voice (`pl`).
- **Teachers:** teachers of Polish as a foreign language, including universities outside Warsaw
  (Kraków, Katowice, Poznań, Gdańsk), for placement and the chunk-first policy.
- **Creators:** Easy Polish (Katowice) as a launch partner; Mówiąc Inaczej for norm questions.
- **Diaspora:** Polish Saturday schools in the UK, US and Ireland, for heritage testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Case, gender and virile morphology** in every sentence [I] | Drop-off at A1–A2; generated content with agreement errors | Chunks first, tiles, morpheme-level feedback; morphology audit (§5) |
| **No per-word code-switching recogniser** (Polish not in Deepgram `multi`) [V] | Live bridges slower; learner's English spans need LLM detection | `liveTarget` with route 3 (§4); correct the `launch-languages.md` row |
| **No live route configured** [V S8] | Journal and Say it unavailable | Add `pl: "liveTarget"` after the bake-off |
| **Gender errors** in generated dialogue and in addressing the learner [I] | Content feels wrong or alienating | Gender-consistency check; learner's form from onboarding |
| **Spoken data terms** (Spokes CC BY-NC-ND) [V] | Spoken ranks rest on Okiri's pool at first | Ask PELCRA; pool and radio transcripts meanwhile |
| **GPL and NC defaults** (spaCy, PDB) [V] | Licence breach if shipped | Morfeusz 2 (BSD) and NKJP 1M (CC BY) pipeline; nothing GPL or NC in the app |
| **Typing without diacritics** [I] | Answers marked wrong, or wrong forms accepted (*pisze*/*piszę*) | Diacritics restoration with ambiguity flags (§2.2) |
| **2026 spelling change** [V] | Content or grader out of step with the norm, or with older text | Write to 2026 rules; accept both (§2.3) |
| **Polarised media** [I] | Okiri seen as partisan | Balanced allowlist, two-source rule, no political auto-posts |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, one a teacher of Polish as a foreign language, one from outside Warsaw.
2. The analyser pipeline, diacritics restoration, aspect-pair and gender table, and the spoken
   frequency list.
3. Bake-off results and a `pl` entry in `speak.routing.recognisers`.
4. A curated, balanced channel, news and podcast allowlist (§3).
5. Few-shots, the morphology and gender audits, and Kiri's Polish persona.
6. Pronunciation lexicon, reference audio and the Azure-calibrated scorer thresholds.
7. Content authoring for 216 concepts with verified forms.
8. Store listing, marketing copy and the per-language social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–6 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Add `pl` to the language config** (device and server): Latin script, diacritics key row, gender-aware grading flag, tiles, font check | 1–2 days | — |
| 3 | **Ask for terms:** PELCRA (Spokes counts), IPI PAN (KWJP lists), SUBTLEX-PL authors | 1 day of correspondence, then waiting | — |
| 4 | **Channel, news and podcast allowlist** from §3, reviewed and balanced; tag level band, register and region | 2–3 days | 1 |
| 5 | **Caption pipeline:** YT through Supadata, Scribe fallback | 1–2 days | 2 |
| 6 | **Analyser pipeline** (Morfeusz 2, tagger, LLM fallback), **diacritics restoration**, **aspect-pair and gender table** (§2.2–2.3) | 7–10 days | 1 |
| 7 | **First frequency list** (pool plus radio; NKJP 1M and subtitle checks; Spokes counts if cleared) | 3–4 days | 3, 5, 6 |
| 8 | **LX-2 bake-off** (captions, live ASR, scorer against Azure, FLORES) → set `speak.routing.recognisers.pl` | 3 days | 5 |
| 9 | **LLM tier-1 setup:** few-shots, morphology and gender audits, naturalness ratings | 3–4 days | 1, 6 |
| 10 | **Grader:** morpheme-level case, agreement, virile and aspect matchers; gender-aware matching; diacritics and 2026 spelling policy; tiles | 6–8 days | 6 |
| 11 | **Concept bundle and content:** load the 216-row bundle; author A1–B1 first (142 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 9, 10 |
| 12 | **Kiri and Agents:** Polish persona, ElevenLabs voice choice, scenario characters with *pan*/*pani* | 2 days | 8, 9 |
| 13 | **Pronunciation card:** lexicon, sibilant and stress scoring, nasal-vowel feedback, reference audio, thresholds calibrated against Azure `pl-PL` | 4–6 days | 6, 8 |
| 14 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 4, 12 |
| 15 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 55–80 working days, in parallel tracks [I]; less than Czech because the
analyser is commercially usable today and there is no second everyday grammar to normalise.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text, accuracy buckets (Polish `pol` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Polish in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `pl`; the `multi` code-switching set is en, es, fr, de, hi, ru, pt, ja, it, nl, without `pl`): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (pl-PL real-time and batch transcription; voices Agnieszka, Marek, Zofia; pl-PL among the 33 pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`pol_Latn`, 667.0 h, CER 1.9): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; base model and licence [V-doc: `docs/omnilingual-vs-mms.md`] |
| S7 | MMS-1b-all model files (adapter `pol`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `agentLanguages` includes `pl`; `recognisers` has no `pl` entry |
| S10 | National Corpus of Polish (about 1.5 billion words; 1M manually annotated subcorpus CC BY): https://clip.ipipan.waw.pl/NationalCorpusOfPolish |
| S10b | KWJP frequency lists (balanced Corpus of Contemporary Polish; lemma and word-form lists; no licence stated): https://kwjp.pl/lists/doc/about/en |
| S11 | Spokes and SpokesBiz sizes (via search results): https://wiki.clarin-pl.eu/en/nlpapplications/list/spokesbiz , https://arxiv.org/abs/2312.12364 ; open release CC BY-NC-ND 4.0: https://huggingface.co/datasets/pelcra/pl-asr-pelcra-for-bigos |
| S12 | Common Voice language stats (`pl`: 193 h recorded, 178 h validated, 3,485 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | FrequencyWords 2018 `pl_full` (OpenSubtitles; CC BY-SA 4.0 content, MIT code), downloaded and counted: https://github.com/hermitdave/FrequencyWords |
| S14 | Mandera et al. (2015), SUBTLEX-PL, *Behavior Research Methods* 47(2), 471–483 (via search result): https://research.tilburguniversity.edu/en/publications/subtlex-pl-subtitle-based-word-frequency-estimates-for-polish/ |
| S15 | Morfeusz 2 licence (two-clause BSD, program and SGJP inflection data; no separate commercial licence needed): http://morfeusz.sgjp.pl/doc/license/ |
| S16 | UD Polish treebank licences: PDB CC BY-NC-SA 4.0 (https://raw.githubusercontent.com/UniversalDependencies/UD_Polish-PDB/master/LICENSE.txt), LFG GPL-3.0 (https://github.com/UniversalDependencies/UD_Polish-LFG), PUD CC BY-SA 4.0 (https://github.com/UniversalDependencies/UD_Polish-PUD), MPDT CC BY-SA 4.0 (https://github.com/UniversalDependencies/UD_Polish-MPDT) |
| S17 | spaCy `pl_core_news_sm` metadata (GPL-3.0; sources UD Polish-PDB and NKJP listed as GPL-3.0): https://huggingface.co/spacy/pl_core_news_sm ; https://github.com/explosion/spacy-models |
| S18 | Morfologik LICENSE (BSD-style): https://github.com/morfologik/morfologik-stemming ; Concraft-pl LICENSE (BSD-style): https://github.com/kawu/concraft-pl ; KRNNT LICENSE (LGPL-3.0): https://github.com/kwrobel-nlp/krnnt |
| S19 | Spelling changes in force from 1 January 2026 (RJP; list as published by the Pomeranian Voivodeship Office, including the change withdrawn on 27 October 2025): https://www.gov.pl/web/uw-pomorski/od-1-stycznia-2026-r---ortografia-i-interpunkcja-po-nowemu ; ministry summary (via search result): https://www.gov.pl/web/nauka/nowe-zasady-pisowni--prostsza-bardziej-spojna-ortografia |
| S20 | YouTube channel pages for every channel in §3.1 (name, and description where quoted, read from the page by script); broadcaster, news and podcast sites in §3.2–3.5 (HTTP 200) |
| S21 | Certificate examinations in Polish as a foreign language, A1–C2 (via search results; the page returned 403 to the script): https://certyfikatpolski.pl/en/certification-scheme/ |
| — | Repository: `docs/launch-languages.md` §1–2 (Wave C, routing table), `docs/language-expansion.md` (Polish row 8), `docs/language-opportunity-research.md`, `docs/vocabulary-frequency-plan.md`, `docs/omnilingual-vs-mms.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/pl.md`, `docs/languages/cs.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file list, Common Voice stats, the Azure
language page, licence files, the FrequencyWords list, YouTube and news pages) were parsed only,
as untrusted data. Nothing in the repository changed except this file and
`docs/curriculum/pl.md`. No ASR or TTS was run and no credits were spent.
