# Russian (`ru`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ru.md` (228 concepts, A1–C2, a 12-concept script track
inside A1, passes `validate.py`).

**Owner decisions, 8 December 2026** (`redesign-pass3-notes.md`, "Non-Latin languages added"):
- Russian launches at **full launch level**, with no beta label, as immersive as French or
  Spanish;
- standard variety; Korean and Russian are the first two non-Latin languages to build;
- the shared non-Latin layer applies: a script track as feed cards and practice (sound first,
  mnemonics, finger tracing), reading aids that fade with tap-to-read always available,
  segmentation and lemmatisation plug-ins, tile and romanised answer formats, per-script grading.

This brief takes those decisions as given and lists what full launch still needs. It has the
ten sections of every brief (`docs/languages/README.md`) plus **section E, Engine
requirements**, which every non-Latin brief adds after §2.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V computed]** computed today from a named file.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Russian is the best-resourced language of the non-Latin set. The speech and text stack
exists off the shelf; the work is the script layer, stress, editorial policy and content.**

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 5]; ElevenLabs
  Scribe puts Russian (`rus`) in its "Excellent" bucket (≤ 5% WER) [V S1].
- **Live ASR:** already configured: `speak.routing.recognisers.ru = "liveTagged"` [V S8].
  Deepgram Nova-3 has Russian in its 10-language code-switching set with English, Spanish,
  French, German, Hindi, Portuguese, Japanese, Italian and Dutch [V S3], so live bridges work for
  learners whose own language is en, es, fr, hi or pt.
- **TTS:** ElevenLabs v4, v4 Turbo, v3, Multilingual v2 and Flash v2.5 all list Russian [V S2];
  Azure has Svetlana, Dmitry, Dariya and the MAI-Voice-2 voices Lev and Masha [V S5].
- **Pronunciation benchmark:** **Azure pronunciation assessment lists `ru-RU`** [V S5], one of
  33 locales, so the owner's MMS-based scorer can be checked against a commercial scorer.
- **Open ASR:** Omnilingual reports CER 1.5 on 8,367.3 training hours for `rus_Cyrl` [V S6]; MMS
  has a `rus` adapter [V S7]; MMS-TTS `rus` exists (CC BY-NC 4.0) [V S7b].
- **Open speech data:** Common Voice `ru` has 297 recorded and 260 validated hours from 3,806
  speakers [V S12].
- **Agents:** `ru` is **not** in `config.ts` `agentLanguages` [V S8]; that list was built by
  creating test agents, and Russian was apparently not tested. Test it before calls go live.
- **NLP:** the core Russian tools are MIT-licensed (pymorphy3 and its dictionary package,
  natasha, razdel, slovnet, spaCy `ru_core_news_*`) [V S15]. Russian has no licensing gap of the
  Czech kind, provided the CC BY-NC-SA SynTagRus treebank is not used for training [V S16].

**Three things make Russian harder than its resources suggest:**
1. **Stress is unwritten and mobile.** Learner text needs generated stress marks, and a wrong
   mark teaches a wrong word (§E.2).
2. **The script track** (12 concepts, finger tracing, fading aids) is new engine work shared with
   the other non-Latin languages (§E).
3. **Editorial sensitivity.** Russian news and much Russian media are shaped by the war against
   Ukraine since 2022 and by Russian media laws [I]. The feed and marketing need an explicit
   editorial policy (§6), and the owner should decide it before launch.

**What full launch still needs, in order** (§8):
1. Native reviewers (one teacher of Russian as a foreign language; one speaker from outside
   Russia, for example Kazakhstan, the Baltic states or Israel).
2. The editorial policy for news and music (§6), decided by the owner.
3. The script track: tracing data, fade rules, feed cards (§E.6).
4. Stress-mark generation with a homograph review list; ё restoration; the spoken-form
   normaliser.
5. A spoken frequency list from real speech (subtitles normalise spoken forms away, §2).
6. An ElevenLabs Agents test for `ru`; the Azure-versus-MMS scorer comparison.
7. The reviewed channel and news allowlist; content for 228 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Russian (the literary norm) in its real spoken use, with the
  standard Moscow-based pronunciation of the orthoepic dictionaries [I]
  (`curriculum/ru.md`, header).
- **Frequency first:** reduced spoken forms (the clipped "now", hello, "what") are recognised
  from A1 and accepted in chat answers from A2; participles, verbal adverbs and the bureaucratic
  style are taught for reading first (B2–C1).
- **Other countries:** Russian as spoken in Belarus, Kazakhstan, Kyrgyzstan, Ukraine, the
  Baltic states, Israel, the Caucasus and the diaspora is accepted and never marked wrong; it is
  recognised from B2 in the feed and named at C1–C2 (`regional-pronunciation-recognition`,
  `social-meaning-of-variation`).
- **Orthography:** current rules (Lopatin's 2006 academic reference) [I].
  - **ё:** ordinary text writes е for ё; only 1.1% of subtitle word tokens contain ё [V computed,
    S13]. Learner text prints ё; the grader accepts е for ё everywhere.
  - **Stress marks:** never in ordinary text; in Okiri learner text at A1–A2, fading per word
    (`curriculum/ru.md`, script track).
  - **Disputed usage** (for example the preposition used with the name of Ukraine): see §6; the
    grader accepts both forms *(judgement)*.
- **Script:** Cyrillic, left to right. The Russian alphabet has 33 letters [I].
- **Recognition only:** handwriting (cursive), pre-1918 spelling (C2), Church Slavonic forms.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **lemmas** (pymorphy3), with spoken forms normalised to their
standard lemma and ё restored before counting.

**A finding from today that shapes the plan.** In FrequencyWords (OpenSubtitles), the reduced
spoken forms rank far below the full forms: the clipped "now" at 6,935, the clipped hello at
5,290, the clipped "what" at 2,096, while привет is at 99 and хорошо at 41 [V computed, S13].
Subtitle writers normalise speech. **Subtitle lists cannot rank spoken forms;** verbatim
transcripts must.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual captions first, then YouTube automatic captions through Supadata) | What learners hear in the feed | Target ≥ 3M running words [I] | Counting only, never redistributed [I] | **Primary ranking source;** check whether automatic captions keep spoken forms |
| 2 | **Scribe verbatim transcripts** of vlogs, street interviews, podcasts and talk shows (§3) | Spontaneous speech with spoken forms kept | Target 30–50 h [I] | Counting only [I] | **Primary source for spoken forms and particles** |
| 3 | **Russian National Corpus**, spoken subcorpus and frequency tools (ruscorpora.ru) | Spoken and written Russian, lemmatised | Large [I] | Site responds [V S10]; terms for commercial use of counts not read | Ask the RNC for spoken-subcorpus lemma counts and terms |
| 4 | **Lyashevskaya & Sharoff (2009)**, RNC frequency dictionary | Lemma frequencies from the RNC | ~20,000 lemmas [I] | Exists [V S11]; licence not found | Written comparison if licensable |
| 5 | **FrequencyWords `ru`** (OpenSubtitles) | Word forms from subtitles | 50k forms read today [V S13] | Repository MIT; subtitle text rights unclear [I] | Check only; spoken forms under-ranked (above) |
| 6 | **Common Voice `ru`** | Read sentences | 297 h recorded, 260 h validated, 3,806 speakers [V S12] | CC0 [I] | Pronunciation and ASR test set |
| 7 | **FLEURS `ru_ru`** | Read sentences | not counted | CC BY 4.0 [V-doc: `lingala-frequency.md` §1.1] | ASR bake-off set |
| 8 | **Taiga corpus** (social media, blogs) via UD Russian-Taiga | Online informal writing | small treebank [V S16] | Treebank CC BY-SA 4.0 [V S16] | Online-register check |
| 9 | Sharoff, Umanskaya & Wilson, *A Frequency Dictionary of Russian* (Routledge, 2013) | Top 5,000 lemmas [I] | print | Copyright | Manual check only |
| 10 | TRKI lexical minimums (Zlatoust) | 780 / 1,300 / 2,300 units for A1 / A2 / B1 [V S20, secondary] | print | Copyright | Curriculum alignment, manual check only |

### 2.2 What to build first

1. **Tokeniser and lemmatiser:** razdel (MIT) and pymorphy3 with `pymorphy3-dicts-ru` (MIT)
   [V S15]. **Effort:** 2 days.
2. **Spoken-form normaliser:** a reviewed table mapping the frequent reduced forms to their
   standard forms (now, what, hello, thousand, at all, the shortened patronymics), applied before
   lemmatising; spoken form kept for display. **Effort:** 2 days plus native review of 200
   forms [I].
3. **ё restoration** (§E.3) and **stress marking** (§E.2) for learner text.
4. **Aspect-pair table** linking imperfective and perfective partners, from Wiktionary data via
   kaikki.org (CC BY-SA) [I; site responds V S14] plus review. **Effort:** 2–3 days.
5. **First list** from pool captions plus 30 h of Scribe transcripts; RNC counts if cleared.
6. **Hand lists pinned to the top:** pronouns, быть, есть, это, the reactions and particles
   (да, нет, ну, ладно, давай, вот), greetings, numbers.

---

## E. Engine requirements (non-Latin script)

Russian is the template for the "alphabetic, non-Latin, left-to-right" case; Greek
(`docs/languages/el.md` §E) uses the same components with different tables.

### E.1 Tokeniser, segmenter and lemmatiser

| Tool or data | What it does | Licence | Use |
|---|---|---|---|
| **razdel** (natasha project) | Tokens and sentences, rule-based | MIT [V S15] | Tokeniser, server and device |
| **pymorphy3** + **pymorphy3-dicts-ru** | Morphological analysis, lemmas, inflection (generation for the grader) | MIT, both packages [V S15]; the dictionary is built from OpenCorpora data, whose own licence I could not load today (opencorpora.org served a default page) [I: CC BY-SA 3.0, verify] | **Primary lemmatiser and generator** |
| **natasha / slovnet** | NER, morphology, syntax models | MIT [V S15] | Names in captions; optional |
| **spaCy `ru_core_news_sm/lg`** | Pipeline trained on Nerus | MIT [V S15] | Fallback parser |
| **UD Russian-SynTagRus** | Treebank | **CC BY-NC-SA 4.0** [V S16] | **Do not train commercial models on it** |
| **UD Russian-GSD, Russian-Taiga** | Treebanks | CC BY-SA 4.0 [V S16] | Training data if a model is needed |
| **Simplemma** | Lightweight lemmatiser | MIT [V S15] | Unknown-word fallback |

### E.2 Reading aids: stress marks and romanisation

**Stress marks** are the main Russian reading aid (`curriculum/ru.md`, script track):
- **ruaccent** (MIT package; model on Hugging Face under MIT, with a homograph list) [V S15];
  **silero-stress** (MIT per its PyPI classifier) [V S15] as a second opinion.
- **Policy** *(judgement)*: marks are generated server-side, cached per sentence, and
  shown only where both tools agree or a reviewed dictionary entry exists; **homographs** (words
  whose meaning changes with stress) are flagged for review and never auto-marked when the tools
  disagree. Wiktionary stress data (CC BY-SA, via kaikki.org) is the review dictionary [I].
- **Rendering:** the combining acute (U+0301) after the stressed vowel; font support checked in
  §E.5.
- **Accuracy target:** ≥ 99% correct marks on a 1,000-word native-checked sample before launch
  [I].

**Romanisation** (only for the first two letter groups, then on tap until A2):
- A **learner romanisation** close to BGN/PCGN (readable: zh, kh, ts, ch, sh, shch, y, yu, ya),
  with the stress mark kept, generated by **iuliia** (MIT; implements BGN/PCGN, ICAO, GOST and
  other schemas) [V S15] or **cyrtranslit** (MIT) [V S15].
- **ISO 9** (one-to-one, with diacritics) is not used for learners: it is unreadable without
  training [I].
- **transliterate** is GPL/LGPL [V S15]: avoid on device.

### E.3 Normalisation for grading

Applied to both the expected answer and the learner's answer before comparison [I]:
1. Unicode **NFC**; strip combining stress marks (U+0301, U+0300), since learners copy stressed
   text.
2. **ё → е** fold (e accepted for ё everywhere); ё restored for display from the lemmatiser.
3. **Homoglyphs:** Latin a, e, o, p, c, x, y, k, m, t, h, b typed inside a Cyrillic word (mixed
   keyboards) mapped to Cyrillic, with a note shown to the learner; a word entirely in Latin is
   treated as romanised input (below), not as a typo.
4. Case-insensitive, punctuation and dash variants folded; guillemets and straight quotes equal.
5. **Not folded:** ь/ъ, и/й, е/э, ш/щ, hard versus soft endings: these are real errors, each
   linked to its concept.
6. **Morpheme-level feedback:** pymorphy3 parses the learner's form; the grader names the
   concept of the first wrong feature (case, gender agreement, aspect, conjugation).
7. **Spoken forms:** in informal tasks, reduced forms from the normaliser table are accepted with
   a note; in formal tasks, flagged.
8. **The learner's grammatical gender:** past-tense verbs and short adjectives about oneself
   agree with the speaker's gender. Onboarding offers an optional choice; without it, both
   forms are accepted *(judgement)*.

### E.4 Input and answer formats

- **Letter tiles** in the script track (build a known word from its letters); **word tiles** at
  A1; **ending tiles** (stem plus case ending) for case drills at A1–A2; **aspect-choice tiles** at
  A2.
- **Romanised input** with live conversion to Cyrillic (an in-app phonetic layer) during the
  first two letter groups only; the Cyrillic is always shown back.
- **System keyboard:** iOS ships a Russian keyboard [I]; when it is not installed, the answer
  field offers a one-tap guide to add it and, meanwhile, an in-app Cyrillic key row.
- **Free typing** from A2; speech answers through the live recogniser.

### E.5 Layout, direction and fonts

- **Direction:** left to right; no RTL needs.
- **Line length:** Russian words are long; captions need hyphenation-free wrapping that never
  splits a word, and Dynamic Type at the largest sizes must be tested on two-line captions [I].
- **Fonts:** the iOS system font covers Cyrillic [I]. Every display, caption and marketing font
  must cover the full Russian alphabet including ё, and must place the combining acute correctly
  on Cyrillic vowels (both cases); test on device, because some fonts misplace combining marks
  [I]. Noto Sans and Noto Serif (OFL) are safe fallbacks [I]. Italic: check that the italic forms
  used in content are the Russian ones (italic т, и, п, д differ from upright) [I].

### E.6 Finger-tracing data

There is **no standard open stroke-order dataset for Cyrillic** comparable to KanjiVG for
Japanese [I]. Plan *(judgement)*:
- **Author the data in-house:** about 66 glyphs (33 letters, upper and lower case, print forms),
  as SVG centre-line paths with ordered, directed strokes, in the **same schema as KanjiVG** (one
  path per stroke, in order) so one tracing engine serves Cyrillic, Greek, Hangul, Devanagari,
  Arabic and CJK. Okiri owns the data.
- **Stroke order and direction** follow school print-letter conventions, checked by a native
  teacher; where conventions vary, accept either order.
- **Starting skeletons:** the Hershey vector fonts include single-stroke Cyrillic glyphs [V S18
  exists]; their licence is a permissive notice from the original distribution [I, verify]. An
  OFL single-line font is an alternative [I].
- **For reference** (other scripts' tracing data): KanjiVG is CC BY-SA 3.0 [V S18]; Make Me a
  Hanzi's stroke graphics are under the Arphic Public License and its dictionary under LGPL 3.0
  or later [V S18].
- **Effort:** 3 days to author and 1 day of teacher review.
- **What is traced:** the print letters of the first five groups, prioritising the false friends
  and confusable pairs; cursive is recognition only (`curriculum/ru.md`, script track).

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S19]; subscriber
counts were not read. Level and suitability are my judgement [I]. **Every channel needs a native
reviewer's sign-off and must pass the editorial policy (§6) before it enters the allowlist.**

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Learning (real speech)** | Easy Russian (https://www.youtube.com/@EasyRussianVideos) | Street interviews with subtitles; A2–B1; the best early real-speech source |
| | Russian With Max (https://www.youtube.com/@russianwithmax), Russian with Anastasia (https://www.youtube.com/@RussianwithAnastasia), Real Russian Club (https://www.youtube.com/@RealRussianClub), Russian from Russia (https://www.youtube.com/@RussianFromRussia) | Learner-directed; A1–B1 |
| | RussianPod101 (https://www.youtube.com/@RussianPod101) | Competitor; A1 |
| **Children's animation** | Smeshariki (https://www.youtube.com/@smeshariki, page name "TVSmeshariki"), Fixiki (https://www.youtube.com/@fixiki) | Clear speech; A2 listening; check rights and ads |
| **Interviews and documentaries** | вДудь (https://www.youtube.com/@vdud) | Long interviews; B2–C1; politically sensitive guests, select episodes |
| | Redakciya (https://www.youtube.com/@redakciya) | Documentary journalism; B2–C1; sensitive |
| **Popular science and culture** | ПостНаука (https://www.youtube.com/@postnauka) | Lectures by researchers; B2–C1; low political risk |
| **News (international broadcasters)** | BBC News – Русская служба (https://www.youtube.com/@BBCNewsRussian), DW на русском (https://www.youtube.com/@dwrussian), Current Time (https://www.youtube.com/@currenttimetv) | B2; see §6 |
| **News (independent, in exile)** | TV Rain (https://www.youtube.com/@tvrain) | B2–C1; see §6 |
| **Comedy** | Comedy Club (https://www.youtube.com/@comedyclubrussia) | B2–C1; content filter needed |
| **Music** | Zemfira (https://www.youtube.com/@zemfira), KINO OFFICIAL (https://www.youtube.com/@kinoofficial), Little Big (https://www.youtube.com/@LittleBig) | Artist channels [V names]; see §3.4 |

**Not to use:** @radiosvoboda is the **Ukrainian** service of Radio Liberty (page name read today
[V S19]), not Russian content. **Not found by handle today:** Meduza, Novaya Gazeta Europe,
Ekaterina Schulmann, Monetochka, Scriptonite, Arzamas, Masha and the Bear's Russian channel.
Several short handles returned unrelated channels, so a name match alone is not enough.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **Russian federal TV** (Channel One, Russia-1, NTV) | — | State-controlled or state-aligned [I]; **not used for news** (§6); entertainment and films only after review |
| **TV Rain (Dozhd)** | https://tvrain.tv [V responds] | Independent channel broadcasting from abroad [I] |
| **Current Time** | https://www.currenttime.tv [V responds] | RFE/RL and VOA Russian-language TV [I] |
| **Radio Svoboda** | https://www.svoboda.org [V responds] | RFE/RL Russian service |
| **Kazakh, Baltic and Israeli Russian-language media** | — | To find with reviewers; good for national-variety listening |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **BBC News Russian** | https://www.bbc.com/russian [V responds] | Public international broadcaster |
| **DW Russian** | https://www.dw.com/ru [V responds] | Public international broadcaster |
| **Meduza** | https://meduza.io [V responds] | Independent, based in Riga; designated "undesirable" in Russia [I] |
| **Novaya Gazeta Europe** | https://novayagazeta.eu [V responds] | Independent, in exile [I] |
| **RBC, Kommersant, Vedomosti** | https://www.rbc.ru, https://www.kommersant.ru, https://www.vedomosti.ru [V respond] | Business press inside Russia; useful for economy, technology and culture topics |
| **Arzamas** | https://arzamas.academy [V responds] | Humanities and culture; low political risk |

**No easy-Russian news service** comparable to Finland's *selkouutiset* was found [I]; Okiri's
own A2–B1 rewrites fill the gap.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Classics with shared cultural weight:** Kino (Viktor Tsoi) [V channel], Vladimir Vysotsky,
  Alla Pugacheva, Bulat Okudzhava, DDT, Mumiy Troll.
- **Rock and pop:** Zemfira [V channel], Monetochka, Zveri, Splean.
- **Rap:** Scriptonite (from Kazakhstan), Oxxxymiron, Miyagi & Andy Panda; needs the content
  filter.
- **Pop and dance:** Little Big [V channel].
- **Sensitivity:** since 2022 several artists have left Russia, been labelled "foreign agents",
  or publicly supported the war [I]. Song selection is by native reviewers under the editorial
  policy (§6), never by popularity alone.

### 3.5 Podcasts

None checked today. Candidates [I]: Meduza's podcasts; Arzamas audio courses; slow-Russian
learner podcasts; conversational and comedy podcasts chosen by a native reviewer (B1–C1).

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into real spoken Russian, with the textbook
  form beside it.
- **`social-phrase`:** "how people actually say it": the clipped hello, давай as goodbye,
  diminutives in shops, name forms (Maria, Masha, Mashenka).
- **`social-song`:** classics and current pop that pass the editorial policy.
- **`social-news`:** non-political topics by default (science, sport, culture, weather); politics
  never auto-posted.
- **Script hook:** "learn to read Cyrillic in a week" (the false friends) is a strong format [I].

Duolingo's Russian course has about 8.1M learners from English [V-doc:
`language-opportunity-research.md`]; Russian is the 8th most-spoken home language in the US
(0.98M) [V-doc: same file].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER), verbatim mode for spoken forms. 3. Azure fast or batch transcription `ru-RU`. 4. LLM correction pass for names and spoken forms | YT [V-doc]. Scribe [V S1]. Azure [V S5] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual** `rus_Cyrl` (8,367.3 training hours, CER 1.5; Apache-2.0). **MMS-1b-all** `rus` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 5.6 | Omni [V S6]. MMS [V S7]. Whisper [V-doc] |
| **Live / learner ASR** | **Already `liveTagged`** in `speak.routing.recognisers` [V S8]: Deepgram Nova-3 `multi`, whose code-switching set includes Russian [V S3]. Per-word tags speed live bridges for en, es, fr, hi and pt learners; zh-Hans learners run as `liveTarget` with LLM span detection (`launch-languages.md` §2.5) | [V S3, S8] |
| **Code-switching** | Russian-English mixing in tech and youth speech [I]; Russian-Ukrainian and Russian-Kazakh mixing in some media [I]. Spans in Ukrainian, Belarusian or Kazakh are labelled "other language", never errors | `launch-languages.md` §2.5 |
| **ElevenLabs Agents** (calls and scenarios) | **Not in `agentLanguages`** [V S8]. Test by creating a `ru` agent, as for the other languages. Kiri's persona needs a fixed grammatical gender (Russian past tense and adjectives show it). Coach calls use ты by default with an offer to switch; scenario characters use вы with strangers | [V S8]; [I] |
| **TTS** | 1. **ElevenLabs v4** (also v3, Multilingual v2, Flash v2.5); choose native Russian library voices, tested on stress (homographs) and ё. 2. **Azure** `ru-RU-SvetlanaNeural`, `DmitryNeural`, `DariyaNeural`, MAI-Voice-2 Lev and Masha. 3. **MMS-TTS `rus`** (CC BY-NC 4.0) for pre-commercial reference audio only. **Feed stress-marked text to TTS** (both ElevenLabs and Azure read the combining acute or accept stress hints [I], test) so audio and on-screen marks agree | ElevenLabs [V S2]. Azure [V S5]. MMS-TTS [V S7b] |
| **Pronunciation feedback** | **Owner decision: the MMS-based scorer** at the Practice level, outside level-up; commercially on Omnilingual alignment. Scored: stress position, hard versus soft consonants, ы versus и, clusters. Feedback only: reduction, intonation, regional variants. **Benchmark against Azure `ru-RU` pronunciation assessment** on the same 200 learner recordings [V S5 lists the locale] | Owner decision [V-doc]. Azure [V S5] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks | [I] |

**Bake-off (LX-2), before launch.** 40 real clips from §3 (street interviews, vlogs, interviews,
news), 40 FLEURS `ru_ru` test sentences, 50 learner attempts from each native group; systems YT,
Scribe, Deepgram `multi` and `ru`, Azure, Omnilingual, MMS; scoring WER, CER, lemma accuracy and
a **spoken-form WER** that counts reduced and full forms as distinct.

---

## 5. LLM quality tier and translation

**Recommendation: tier 1, "standard"** (`launch-languages.md` §2.4). The best 2023 LLM was at
0.96 of the best MT system on FLORES for Russian [V-doc: `language-expansion.md` row 5].

**Typical failures to audit for** [I]:
- **stress marks** in learner text (generated text must pass §E.2, never written by the LLM
  directly);
- aspect errors, especially in imperatives and after negation;
- case government and numeral agreement;
- **grammatical gender of the speaker:** Kiri or a scenario character switching gender between
  turns; addressing the learner with the wrong gender;
- calques from English (word order, possessives where Russian omits them);
- ты/вы inconsistency within one dialogue;
- textbook register in dialogue where natives use spoken forms;
- **political framing:** generated news rewrites must keep the source's attribution and must not
  add or drop political framing (§6).

**What tier 1 needs here:** native-written few-shots per content type in both registers; an
automated morphology audit (every form through pymorphy3); a gender-consistency check per
speaker; a native reviewer pass on a sample of shared content in the launch window (a quality
step, not a beta label).

**To measure in LX-2:** a FLORES-200 spot check both ways (`rus_Cyrl`) and a 50-item native
rating of generated spoken dialogue (target ≥ 4 of 5).

---

## 6. Cultural sensitivity and community partners

**Editorial policy (owner decision needed before launch)** *(judgement; proposal)*:
- **Russian is not one country's language.** Content and marketing never equate Russian with
  the Russian state. Russian-speaking communities in Ukraine, Belarus, Kazakhstan, the Baltic
  states, Israel, Central Asia, the Caucasus and the diaspora are shown as part of the language.
- **The war against Ukraine (since 2022)** is the most sensitive topic. Never auto-post anything
  touching it; no content that glorifies war or violence; no state-media news segments as feed
  news (state-controlled outlets are not independent sources [I]).
- **News sources:** international public broadcasters (BBC, DW) and independent outlets, plus
  non-political sections of the Russian business press, chosen by topic. Politics is never
  auto-posted, as for every language.
- **Learners inside Russia:** several independent outlets are designated "foreign agents" or
  "undesirable organisations" under Russian law [I]. Whether learners in Russia see those
  outlets in the feed is a legal and safety question for the owner and counsel; a per-storefront
  news allowlist is the technical option [I].
- **Disputed naming:** Okiri's English UI uses "Kyiv" and "Ukraine" [I]. In Russian text, the
  preposition used with Ukraine differs by source and stance; the grader accepts both, and
  Okiri's own content uses the form native reviewers agree on.
- **Ukrainian and Belarusian** are separate languages, never dialects of Russian. Ukrainian
  learners and Ukrainian speakers of Russian deserve particular care in content and marketing.

**Other sensitivity notes** [I]:
- **Stereotypes to avoid:** bears, vodka and drunkenness, "cold" or unsmiling people as a joke,
  hackers, mafia, spies, mail-order brides.
- **Smiling and directness:** Russian norms of public smiling and direct disagreement differ from
  US norms; present them as norms, not as coldness or rudeness (`cross-cultural-mediation`).
- **Holidays:** New Year is the main family holiday; Orthodox Christmas on 7 January; Victory Day
  on 9 May is commemorative and politicised, so keep it off automatic posting.
- **Religion and ethnicity:** Russia and the Russian-speaking world are multi-ethnic and
  multi-faith (Orthodox, Muslim, Jewish, Buddhist and secular); avoid presenting one as the norm.
- **Strong language (mat)** is frequent in some music and stand-up; the content filter and
  `strong-language-awareness` (C1) handle it.

**Community partners worth approaching** [I]:
- **Institutions outside Russia:** university departments of Russian and Slavic studies; teachers
  of Russian as a foreign language in the EU, Israel, Kazakhstan and the US.
- **Data and NLP:** the Russian National Corpus (spoken counts and terms); the natasha project
  (MIT tools); Mozilla Common Voice `ru`.
- **Creators:** Easy Russian as a launch partner; learner channels in §3.1.
- **Heritage communities:** Russian heritage schools and associations abroad, for heritage
  testers (a large group of US and EU learners).

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Editorial and political exposure** [I] | Reputational damage; learners put at risk; app-store complaints | Owner-approved editorial policy (§6); per-storefront allowlists; never auto-post politics |
| **Wrong stress marks** | Learners learn wrong pronunciations | Two-tool agreement, homograph review, accuracy target (§E.2) |
| **Subtitles normalise spoken forms** [V computed] | The frequency list misses the forms learners hear most | Verbatim Scribe transcripts and pool captions as primary sources (§2) |
| **Case and aspect load** for every native group [I] | Drop-off at A1–A2 | Chunks first, ending tiles, morpheme-level feedback |
| **Script-track drop-off** [I] | Beginners quit before reading | Sound-first groups, fast wins with loanwords, tracing, romanisation for the first two groups only |
| **Agents not tested for `ru`** [V S8] | Calls and scenarios unavailable at launch | Create a test agent; Okiri's own turn-based loop as fallback |
| **App Store and payments in Russia** [I] | Russian residents may be unable to subscribe | Owner and counsel decision; the language launches for learners everywhere regardless |
| **OpenCorpora dictionary licence unconfirmed** [I] | Share-alike obligations unclear | Confirm; keep the dictionary server-side if share-alike applies |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers, including one from outside Russia.
2. The owner's editorial policy (§6).
3. Script-track tracing data, fade rules and feed cards (§E).
4. Stress marking, ё restoration, the spoken-form normaliser and the aspect-pair table.
5. The spoken frequency list.
6. Agents test for `ru`; the scorer comparison with Azure.
7. A curated, reviewed channel, news and podcast allowlist (§3).
8. Content authoring for 228 concepts with verified forms; store listing and social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I]. Shared non-Latin pieces
(tracing engine, fade engine, letter-tile UI) are counted once across languages and only their
Russian data here.

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–6 | 4–5 days of reviewer time, plus recruiting | — |
| 2 | **Owner decision on the editorial policy** (§6) | 1 day of drafting with counsel input | — |
| 3 | **Add `ru` to the language config** (device and server): Cyrillic script, keyboard guide, tiles, fonts, grading flags | 1–2 days | — |
| 4 | **Script track:** 12 concepts' feed cards, tracing data (66 glyphs), fade rules wired to mastery | 5–7 days (Russian data and cards; the shared engine is separate) | 1, 3 |
| 5 | **Stress marking and ё restoration** (§E.2), homograph review list | 3–4 days plus 1 day review | 1 |
| 6 | **Lemmatiser, spoken-form normaliser, aspect-pair table** (§2.2) | 5–7 days | 1 |
| 7 | **Channel, news and podcast allowlist** under the editorial policy | 3 days | 1, 2 |
| 8 | **Caption pipeline:** YT through Supadata, Scribe verbatim fallback | 1–2 days | 3 |
| 9 | **First frequency list** (pool plus Scribe transcripts; RNC counts if cleared) | 3 days | 6, 8 |
| 10 | **LX-2 bake-off** (captions, live ASR, scorer versus Azure, FLORES) | 3 days | 8 |
| 11 | **Agents test** for `ru`; Kiri's Russian persona with a fixed grammatical gender | 1–2 days | 10 |
| 12 | **Grader:** normalisation (§E.3), morpheme-level case, agreement and aspect matchers, gender choice | 5–7 days | 6 |
| 13 | **Concept bundle and content:** load the 228-row bundle; author A1–B1 first (151 concepts), then B2–C2 | 18–26 days of authoring plus review | 1, 12 |
| 14 | **Pronunciation card:** stress, softness, ы scoring; reference audio from stress-marked text | 3–5 days | 5, 10 |
| 15 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 7, 11 |
| 16 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 60–85 working days, in parallel tracks [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text accuracy buckets (Russian `rus` in "Excellent", ≤ 5% WER): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Russian in v4, v4 Turbo, v3, Multilingual v2, Flash v2.5, Turbo v2.5): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 monolingual `ru`; code-switching set "English, Spanish, French, German, Hindi, Russian, Portuguese, Japanese, Italian, and Dutch"; read through a summarising fetch): https://developers.deepgram.com/docs/models-languages-overview |
| S5 | Azure Speech language support (ru-RU real-time, fast and batch transcription; voices Svetlana, Dmitry, Dariya, MAI-Voice-2 Lev and Masha; ru-RU among the 33 pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S6 | Omnilingual ASR per-language results (`rus_Cyrl`, 8,367.3 h, CER 1.5): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; licence Apache-2.0 [V-doc: `docs/languages/cs.md` S6] |
| S7 | MMS-1b-all model files (adapter `rus`): https://huggingface.co/api/models/facebook/mms-1b-all |
| S7b | MMS-TTS `rus` (CC BY-NC 4.0): https://huggingface.co/api/models/facebook/mms-tts-rus |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `recognisers.ru = "liveTagged"`; `agentLanguages` has no `ru` |
| S10 | Russian National Corpus: https://ruscorpora.ru (responds); frequency tools https://ruscorpora.ru/en/page/tool-freq/ (search result) |
| S11 | Lyashevskaya & Sharoff (2009) and Sharoff, Umanskaya & Wilson (2013), bibliographic records via search: https://www.routledge.com/A-Frequency-Dictionary-of-Russian-core-vocabulary-for-learners/Sharoff-Umanskaya-Wilson/p/book/9780415521420 |
| S12 | Common Voice language stats (`ru`: 297 h recorded, 260 h validated, 3,806 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S13 | FrequencyWords `ru_50k` (letter frequencies, ё share, ranks of spoken forms, computed today): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ru/ru_50k.txt ; repository MIT: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE |
| S14 | kaikki.org Wiktionary extracts for Russian (responds): https://kaikki.org/dictionary/Russian/ |
| S15 | PyPI metadata and licence files: pymorphy3 (MIT, https://raw.githubusercontent.com/no-plagiarism/pymorphy3/master/LICENSE.txt), pymorphy3-dicts-ru (MIT), natasha (MIT, https://raw.githubusercontent.com/natasha/natasha/master/LICENSE), razdel, slovnet (MIT), Simplemma (MIT), iuliia (MIT classifier), cyrtranslit (MIT), transliterate (GPL 2.0/LGPL 2.1), ruaccent (MIT; model https://huggingface.co/ruaccent/accentuator, licence MIT), silero-stress (MIT classifier); spaCy model metas `ru_core_news_sm/lg` 3.8.0 (MIT, sources Nerus and Navec): https://raw.githubusercontent.com/explosion/spacy-models/master/meta/ru_core_news_sm-3.8.0.json |
| S16 | UD Russian treebank licences: SynTagRus CC BY-NC-SA 4.0, GSD CC BY-SA 4.0, Taiga CC BY-SA 4.0 (LICENSE.txt files at https://raw.githubusercontent.com/UniversalDependencies/UD_Russian-SynTagRus/master/LICENSE.txt and the GSD and Taiga equivalents) |
| S18 | Tracing data: KanjiVG COPYING (Creative Commons Attribution-ShareAlike 3.0): https://raw.githubusercontent.com/kanjivg/kanjivg/master/COPYING ; Make Me a Hanzi COPYING (dictionary LGPL 3.0+, graphics from Arphic PL KaitiM): https://raw.githubusercontent.com/skishore/makemeahanzi/master/COPYING ; Hershey fonts include Cyrillic and Greek (search results: GNU plotutils h-fonts documentation, https://sources.debian.org/data/main/p/plotutils/2.6-3/doc/h-fonts.txt) |
| S19 | YouTube channel pages for every channel in §3.1 (name read from the page by script); news and broadcaster sites in §3.2–3.3 (HTTP 200) |
| S20 | TRKI lexical minimum sizes, via search (secondary sources): https://is.muni.cz/el/ped/jaro2017/RJ2MK_DIS4/___________.pdf?lang=cs ; https://www.plus.ac.at/wp-content/uploads/2021/06/Leksicheskii_minimum_po_russkomu_iazyku_kak_inostrannomu_2_uroven.pdf |
| — | Repository: `docs/language-expansion.md` (Russian row 5), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/ru.md`, `docs/languages/cs.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file lists, Common Voice stats, the Azure
language page, licence files, PyPI metadata, FrequencyWords lists, YouTube and news pages) were
parsed only, as untrusted data. Nothing in the repository changed except this file,
`docs/curriculum/ru.md`, and the Greek pair. No ASR or TTS was run and no credits were spent.
