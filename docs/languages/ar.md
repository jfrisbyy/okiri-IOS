# Arabic (`ar`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ar.md` (211 concepts, A1–C2, passes `validate.py`),
including the Pre-A1/A1 script track.

**Owner decision, 8 December 2026:** Arabic launches at **full launch level**, with no beta label
and content as immersive as French or Spanish. It is in the last non-Latin group (after Korean and
Russian, Hindi and Greek, Japanese and Chinese), and the default chosen under the owner's delegated
discretion is **Egyptian Arabic for listening and speaking, Modern Standard Arabic (MSA) for
reading and news** (`redesign-pass3-notes.md`, "Non-Latin languages added"). This brief takes
that as given. Shared non-Latin mechanics (script cards, fading reading aids, segmentation
plug-ins, tile and romanised answer formats, per-script grading, right-to-left layout) follow
`docs/non-latin-foundation.md` where that parallel document specifies them; that file was not in
the repository when this brief was written.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Arabic has strong vendors for MSA and good Egyptian voices, and huge media. The work is the
dual track (two varieties in every layer: captions, frequency lists, grading, Kiri), the
right-to-left script with unwritten short vowels, and speech recognition that is measured on MSA
but not on Egyptian.**

**Demand.** Arabic is Duolingo's tenth-largest course from English (6.5M learners)
[V-doc: `language-opportunity-research.md` S1]. US home speakers: 1.31M [V-doc: same, US Census
table]. `language-expansion.md` scores Arabic (MSA) 85, tier 1, with a 2023 LLM/MT ratio of 0.86
[V-doc: row 29].

**Speech capabilities:**
- **Captions:** YouTube captions, then ElevenLabs Scribe, which puts Arabic (`ara`) in its "Good"
  bucket (>10% to ≤20% WER) [V S1]. That figure is not dialect-specific; Egyptian accuracy is
  unmeasured.
- **Live ASR:** Deepgram Nova-3 lists Arabic in its **multilingual** (code-switching) model and
  has monolingual `ar` and **`ar-EG`** [V S3]. Okiri's `config.ts` has no `ar` entry yet, and its
  comment still calls `multi` a 10-language set [V S7]; the list on Deepgram's page is now much
  longer [V S3].
- **TTS:** ElevenLabs v4 family and v3 list Arabic, and Multilingual v2 lists Arabic (Saudi
  Arabia, UAE) [V S2]. The voice library has **40+ professional voices labelled Egyptian accent**,
  male and female [V S8]. Azure has `ar-EG` Salma and Shakir [V S4].
- **Pronunciation assessment:** Azure lists **`ar-EG`** and `ar-SA` [V S4] (benchmark only;
  Okiri's own scorer is the plan).
- **Open ASR:** Omnilingual **`arb_Arab` (MSA): 1,146.2 training hours, CER 2.4**, but
  **`arz_Arab` (Egyptian): 5.7 hours, CER 9.9** [V S5]. MMS covers only `ara` [V S6].
- **Agents:** `ar` is **not** in `agentLanguages` [V S7]; not tested here.

**The real work:**
1. **The dual track everywhere.** Every caption segment, card, frequency count and grading item is
   tagged Egyptian, MSA or both; Kiri speaks Egyptian, the news speaks MSA, and the map links the
   two (`egy-msa-word-pairs`).
2. **The script track and right-to-left content:** letters by frequency and confusability,
   positional forms, harakat as a fading aid, Arabic-Indic digits, and **Okiri-authored stroke
   data** (no open, commercially licensed Arabic stroke-order data was found; §E.6). Arabic
   blocks must render right to left inside a left-to-right interface (§E.5).
3. **Egyptian speech recognition is unproven:** Omnilingual has almost no Egyptian training data,
   and vendors publish Arabic numbers without dialect splits. The bake-off (§4) decides the routes.
4. **Generated Arabic drifts to MSA** in dialogue that should be Egyptian, and to Levantine or Gulf
   forms [I]; generation needs track rules and an automated check.
5. **Sensitive topics:** religion, regional politics and conflict, and gender go on the never-auto
   list (§6).

**What full launch still needs, in order** (§8): native review by Egyptian and MSA reviewers; the
analyser and track tagger; the two frequency lists; script cards, right-to-left content rendering
and the tracing data; the Egyptian bake-off and an Agents test; allowlists; few-shots with track
rules; harakat for TTS and learners; the pronunciation card.

---

## 1. Dialect and orthography

- **Two varieties, each for its job** (map, header):
  - **Egyptian Arabic** (Cairo speech, the variety of Egyptian film and TV) for listening,
    speaking, Kiri, calls, scenes and informal writing [I];
  - **MSA** for reading (signs, menus, forms, news, articles), formal writing and news listening
    [I].
  The two share one script and a large core (gender, agreement, roots and patterns, most
  vocabulary), which the map teaches once and tags `Both`.
- **Why Egyptian for speech:** the most populous Arab country, and the spoken variety most widely
  understood across the Arab world through decades of Egyptian film, series and song [I]; it also
  has the largest spoken media pool for the feed (§3).
- **Orthography:** Arabic script, right to left, Naskh type. MSA in standard spelling, with hamza
  written in Okiri's text. Egyptian in Arabic script with the conventions of Egyptian subtitles and
  social media (ده, دي, مش, عايز, إيه), since colloquial spelling has no official standard [I].
- **Accepted in answers:** dropped hamza (ا for أ or إ), ة/ه and ى/ي at word end, Egyptian
  variant spellings, missing harakat, Western or Arabic-Indic digits, and **Arabizi** (Latin
  letters with 2, 3, 5, 7 for hamza, ع, خ, ح) in chat-style tasks.
- **Recognition only:** Upper Egyptian and Alexandrian speech (B2), Levantine and Gulf (C1),
  Maghrebi (C2), classical Arabic and the language of religious texts (C1–C2), MSA case endings in
  print (B1; produced only in formal speech at C1).
- **Heritage learners and other dialects:** a speaker's own dialect is accepted in free
  conversation; targeted Egyptian items still ask for the Egyptian form (map, grading note 5).
- **Name in the app:** "Arabic", with the variety line "Egyptian (speaking) · Modern Standard
  (reading)" in the picker and on the store page *(judgement; confirm with partners)*. Never a
  flag: Arabic belongs to many countries (`native-language-plan.md` already rules out language
  flags [V-doc]).

---

## 2. Frequency list plan

**Principle: real speech first, and two lists.** An **Egyptian spoken list** and an **MSA print
list**, both server-side, both ranking **lemmas** after clitic segmentation (wa-, bi-, li-, il-,
and pronoun suffixes split off). A link table joins pairs across the lists (dilwa2ti / al-aan) and
shared-root words, so that knowing one raises the familiarity of the other. English spans in
Egyptian speech are tagged and not counted.

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **MASC** (Massive Arabic Speech Corpus) | Real speech crawled from 700+ YouTube channels; multi-regional, multi-genre, multi-dialect | 1,000 h [V S12] | **CC BY 4.0** on the Hugging Face card (`pain/MASC`), with a no-speaker-identification clause [V S12]; homepage on IEEE DataPort answered 200 [V S17] | **First spoken seed** after filtering to Egyptian segments with dialect ID (§E.1) |
| 2 | **Okiri pool captions** (manual Arabic captions, then YouTube automatic captions through Supadata) | What learners actually hear: vlogs, comedy, series, explainers | Target ≥ 3M Egyptian words [I] | Counting only [I] | Primary ranking source for the Egyptian list once large |
| 3 | **MGB-3** (Egyptian broadcast and YouTube speech, QCRI challenge) | Egyptian speech with transcripts | Small (about 16 h of Egyptian, [I]) | No licence tag on the Hugging Face mirror (`ArabicSpeech/MGB-3`) [V S12]; challenge terms to check [I] | Test material, Egyptian bake-off clips |
| 4 | **ArzEn-MultiGenre** (Al-Sabbagh 2023) | Egyptian song lyrics, novels and TV subtitles with human English translations | 25,557 segment pairs [V S12] | **CC BY 4.0** [V S12]; Mendeley DOI 10.17632/6k97jty9xg.3 answered 200 [V S17] | Egyptian register profile, translation few-shots and tests |
| 5 | **QASR** (QCRI Al Jazeera Speech Resource) | Broadcast news speech, multi-dialect, with code-switching | ~2,000 h [V S12] | **CC BY-NC 2.0** [V S12]: research and benchmarking only | MSA broadcast profile for the news bands; never shipped |
| 6 | **FineWeb-2 Egyptian Arabic** (`Omartificial-Intelligence-Space/FineWeb2-Egyptian-Arabic`) | Egyptian web text | 23.7M training rows, 4 GB [V S12] | **ODC-By** [V S12] | Written-Egyptian profile (social and forum style); filtered for bot text |
| 7 | **News text** from the allowlisted outlets (§3.3), plus FineWeb-2 MSA (`arb_Arab`) [I] | MSA print | Large | Counting only for outlets [I]; ODC-By for FineWeb-2 [I] | **MSA print list** ranking source |
| 8 | **Egyptian Wikipedia (`arz`)** | Text | Very large by article count, much of it template-generated [I]; datasets for detecting the generated articles exist (`SaiedAlshahrani/Detect-Egyptian-Wikipedia-Articles`, MIT tag [V S12]) | CC BY-SA [I] | **Not a ranking source**; at most a filtered cross-check |
| 9 | **FLEURS `ar_eg`** | Read sentences | Small | CC BY 4.0 [V S12] | ASR test material |
| 10 | **Common Voice `ar`** | Read MSA | 94 validated h, 1,692 speakers [V S11] | CC0 | Small MSA test sets |
| 11 | **Arabic Speech Corpus** (Halabi) | Fully vowelled read MSA | Small [I] | CC BY 4.0 [V S12] | Harakat and TTS pronunciation tests |
| 12 | Buckwalter & Parkinson, *A Frequency Dictionary of Arabic* (Routledge 2011) | 5,000 words, mostly MSA with dialect material [I] | — | Copyright [I] | Hand cross-check of the MSA list only; nothing copied |

Not used for shipped data: **SADA 2022** (Saudi speech, CC BY-NC-SA 4.0 [V S12]); **UD Arabic
PADT** (CC BY-NC-SA 3.0 [V S17]); **LDC CALLHOME Egyptian Arabic** (LDC97S45, paid licence [V
S17]), worth buying later only if the Egyptian bake-off needs conversational test data.

### 2.2 What to build first

1. **Analyser** (§E.1): CAMeL Tools segmentation and analysis with the Egyptian and MSA databases,
   CAMeLBERT disambiguation, and a dialect-ID pass that tags each caption segment Egyptian, MSA or
   other. **Effort:** 6–8 days [I].
2. **Track and English-span tagger:** per segment (Egyptian, MSA, mixed) and per word (English
   spans, in Arabic or Latin letters). **Effort:** 3–4 days.
3. **Two first lists:** Egyptian from MASC-Egyptian plus pool captions; MSA from allowlisted news
   text; the pair link table from CAMeL lemmas plus an LLM pass reviewed on the top 2,000.
   **Effort:** 4–5 days.
4. **Hand lists pinned:** numbers (Egyptian forms and MSA print forms), pronouns, the article and
   clitics, greetings and their replies, faith formulas, address terms, signs and menu words.

---

## E. Engine requirements (non-Latin script)

Arabic uses the shared non-Latin components with three additions: **right-to-left content**,
**clitic segmentation** (a written word often holds three or four units), and **two varieties**
in one language. Its tracing data has to be authored.

### E.1 Tokeniser, segmenter and lemmatiser

Server-side; segments cached per clip and article version.

- **CAMeL Tools** (`camel-tools` 1.6.0, **MIT** [V S9]), from the CAMeL Lab at NYU Abu Dhabi
  (https://camel.abudhabi.nyu.edu answered 200 [V S17]): normalisation, tokenisation, clitic
  segmentation, morphological analysis, disambiguation, transliteration and dialect identification
  [I for the last two].
- **Morphology databases** [V S10]:
  - `calima-egy-r13` (Egyptian) and `calima-msa-r13` (MSA): **GPL-2.0**. Used **server-side only**
    and never shipped in the app, so GPL distribution terms are not triggered [I; confirm with a
    lawyer].
  - `calima-msa-s31` needs a licensed copy of LDC's SAMA 3.1, so it is not used.
- **Disambiguation models:** CAMeLBERT, including an Egyptian POS model
  (`CAMeL-Lab/bert-base-arabic-camelbert-da-pos-egy`) and the mixed model
  (`bert-base-arabic-camelbert-mix`), both **Apache-2.0** [V S12].
- **Not used:** PyArabic, Mishkal, Qalsadi and Tashaphyne are **GPL** [V S9] (possible for
  server-side use, but not needed); Farasa's Python wrapper has no licence metadata [V S9] and
  Farasa itself is free for research only [I]; Stanza's Arabic model rests on UD PADT, which is
  **CC BY-NC-SA** [V S17].
- **What a tap returns:** the written word split into clitics (wa + bi + il + beet), lemma, root
  and pattern, gender and number, the gloss, the track (Egyptian, MSA, both), the other track's
  equivalent, the vowelled form and the transliteration.

### E.2 Reading aids: harakat, transliteration and Arabizi

- **Harakat (vowelling):**
  - MSA: **CATT** (Abjad AI, **Apache-2.0** [V S10]) as the automatic diacritiser, cross-checked
    against CAMeL Tools' disambiguated analyses; **Shakkelha** (MIT [V S10]) as a second opinion.
  - Egyptian: automatic diacritisers are trained on MSA and classical text [I], so Egyptian lesson
    text is vowelled by an LLM pass and native review, and caption harakat are limited to words
    whose vowelling the analyser is sure of.
  - The same vowelled text feeds **TTS** (§4), because voices misread unvowelled MSA [I].
- **Transliteration:** an **Okiri learner scheme** close to Egyptian Arabizi (2, 3, 7, kh, sh, gh,
  doubled long vowels), generated in-house from vowelled text; **ALA-LC** in settings for MSA;
  CAMeL Tools' Buckwalter and HSB schemes internally [I].
- **Arabizi to Arabic script** (learner input in chat tasks): an LLM conversion with several
  candidates, ranked against the Egyptian lexicon; candidates compared in Arabic script.
- **Fade rules:** map, § Reading aids.

### E.3 Normalisation for grading

- **Unicode:** NFC for storage; **NFKC for comparison**, which folds Arabic presentation forms
  (U+FB50–U+FDFF, U+FE70–U+FEFF) to base letters [I].
- **Remove** tatweel (U+0640), the bidi controls RLM, LRM and ALM (U+061C) and ZWJ and ZWNJ.
- **Harakat** stripped before comparison unless the item teaches them (then compared separately
  so the feedback names the mark).
- **Letter variants**, accepted with a note:
  - alef forms أ إ آ ٱ → ا;
  - final ى ↔ ي and ة ↔ ه;
  - ؤ and ئ against و and ي on informal answers.
- **Look-alike code points** from Persian and Urdu keyboards → Arabic (ی U+06CC → ي, ک U+06A9 →
  ك, ھ U+06BE → ه).
- **Digits:** Arabic-Indic (U+0660–0669), Extended Arabic-Indic (U+06F0–06F9) and Western digits
  are equal.
- **Punctuation:** ، ؟ ؛ equal to , ? ;.
- **Egyptian spelling variants** from a reviewed table (ده/دا, إيه/ايه, the future prefix
  هـ/ح, لأ/لا).
- **Arabizi** converted (§E.2) and compared in Arabic script, several candidates allowed.
- **Track check:** an MSA form in an Egyptian item (or the reverse) is flagged with the
  equivalent, not failed (map, grading note 2).
- **Gender agreement** compared at the morpheme level, so the feedback names the noun or person the
  ending agrees with.

### E.4 Input and answer formats

- **Tiles** at A1–A2 for clitics, word order and agreement endings. Tiles that join into one
  written word (و + ال + بيت) must re-render as a joined word when placed together, never as
  isolated glyphs side by side [I].
- **Typed answers** through the iOS Arabic keyboard [I]; harakat optional; Arabizi accepted in chat
  tasks and during the script track.
- **Tap to place** for harakat and dots (script and vowelling items).
- **Speaking** through the speech stack; **tracing** for the script track.

### E.5 Layout, direction and fonts

**RTL is needed at the content level.** The learner's interface stays in their own language and
direction (all six launch native languages are left to right); every **Arabic block** renders
right to left inside it *(judgement)*. `native-language-plan.md` §2.5 already plans RTL for a
future Arabic interface [V-doc]; this is the reverse case.
- **Arabic text blocks** (captions, cards, reader, chat bubbles, answer fields): right-to-left
  base direction, trailing alignment, right-to-left text input. In SwiftUI this means a
  per-block layout direction and alignment, not the root environment [I].
- **Mixed text:** Arabic words inside English explanations, and English words or numbers inside
  Arabic, are wrapped in bidi isolates (FSI/PDI, U+2068/U+2069) so punctuation and numbers land on
  the right side [I].
- **Captions and word highlighting:** highlight whole words (or clitic groups) with a background,
  never by recolouring part of a joined word, which can break joining in some renderers [I]. Tap
  targets come from the segmenter, not from spaces.
- **Gestures and progress** (swipe direction, progress bars, the feed) keep the interface's
  direction; only content flips.
- **Never** apply letter spacing (tracking) or case transforms to Arabic: tracking breaks joining
  [V-doc: `native-language-plan.md` §2.6].
- **Size and height:** Arabic looks small at the same point size; scale up about 5–10% and allow
  extra line height for harakat [V-doc: same]. Full harakat need more room than plain text; test
  captions at large Dynamic Type sizes with harakat on.

**Fonts:**
- **iOS system:** SF Arabic and Geeza Pro [I].
- **Bundled for learner text with harakat:** **Noto Naskh Arabic** (OFL [V S13]) for consistent
  vowel-mark placement in the script track and reader.
- **Marketing and web site:** Noto Sans Arabic, Noto Kufi Arabic, Cairo, IBM Plex Sans Arabic,
  Tajawal and Amiri (all OFL in the Google Fonts repository [V S13]); Amiri for classical-text
  recognition items at C2.
- Check harakat collisions with shadda + vowel stacks in the chosen font at every size.

### E.6 Finger-tracing data

- **No open Arabic stroke-order dataset with a commercial licence was found** [V S10]. GitHub
  searches for Arabic stroke order and letter tracing returned only small apps without licences.
- The CJK datasets (KanjiVG, CC BY-SA; Make Me a Hanzi, Arphic/LGPL) do not cover Arabic; their
  median-stroke format is the model.
- **Plan: author Okiri's own medians** in the Hanzi Writer data format (`hanzi-writer`, MIT,
  shared with Korean and Hindi [V-doc: `docs/languages/hi.md` S10; registry answered 200 today
  V S17]), drawn over **Noto Naskh Arabic** outlines (OFL). Check with a lawyer whether medians
  traced over OFL outlines must themselves be OFL [I].
  - **Coverage:** the 28 letters in isolated form; initial, medial and final forms of the 12 most
    frequent letters; the joins in about 40 short real words; hamza on its seats; ة, ى and لا; the
    digits ٠–٩.
  - **Order:** body first, right to left, dots and hamza last, from Egyptian primary-school primers
    and Naskh handwriting guides [I].
  - **Effort:** about 6–8 days plus review.
- Tracing accepts reasonable variation in stroke order; it checks direction, dots-last and the
  number and position of dots.

### E.7 Feed cards

**Feed cards that apply:** the standard set plus:
- **script cards:** letter by frequency set, shape by position, dot family, sound pair (ص/س,
  ع/ء), harakat reveal, digits on a real price tag;
- **"Two Arabics" card:** the same idea in Egyptian and in MSA, from a real clip and a real
  headline;
- **Arabizi card:** reading a real-style message;
- **root family card:** one root, its patterns and meanings (k-t-b);
- **tracing card.**
Every Arabic card carries its track label until B1.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S16]; rounded. Every
channel is tagged Egyptian, MSA or other-dialect in the allowlist.

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S16] | Track | Level | Notes |
|---|---|---|---|---|---|
| Learner | ArabicPod101 (`@ArabicPod101`), Learn Egyptian Arabic with MIMO (`@EgyptianArabicMimo`), SpeakEgyptianArabic (`@SpeakEgyptianArabic`) | 780K, 15.3K, 11.5K | Mixed / Egyptian | A1–B1 | English-medium; clip the Arabic parts |
| Learner (street) | Easy Arabic (`@EasyArabicVideos`) | 43K | Egyptian [I] | A2–B1 | Street interviews with captions, an ideal real-speech source [I] |
| Learner (MSA) | Al Jazeera Learning Arabic (`@AlJazeeraLearningArabic`), Talk Arabic Today (`@talkarabictoday`) | 40.7K, 59.1K | MSA | A2–B1 | MSA reading and news practice |
| Children | Spacetoon (`@SpacetoonYouTube`), Adam & Mishmish (`@AdamWaMishmish`), Atfal wa Mawaheb (`@atfalwamwaheb`) | 13.3M, 1.16M, 911K | MSA-dubbed cartoons; songs [I] | A1–A2 | Very clear speech; check each channel's variety |
| News (pan-Arab, MSA) | Al Jazeera (`@aljazeera`), Al Arabiya (`@AlArabiya`), BBC News Arabic (`@bbcnewsarabic`), Sky News Arabia (`@SkyNewsArabia`), France 24 Arabic (`@France24_ar`), DW Arabic (`@dwarabic`), Asharq News (`@AsharqNews`) | 23.9M, 19.4M, 13.2M, 7.44M, 4.58M, 2.38M, 1.72M | MSA | B1–C1 | Each outlet has a state or political owner and a stance [I]; BBC Arabic and DW Arabic first for neutral rewrites, others balanced |
| News and talk (Egypt) | Youm7 (`@youm7`), Sada Elbalad (`@baladtv`), CBC Egypt (`@CBCEgypt`), eXtra news (`@eXtranews`), Masrawy (`@masrawyofficial`) | 5.75M, 5.24M, 5.03M, 1.99M, 1.19M | Egyptian talk + MSA news | B1–C1 | Talk shows move between MSA and Egyptian (`spoken-msa-on-tv`) |
| Radio | Egyptian Radio (`@EgyRadio`), EL-RADIO 9090 (`@elradio9090`) | 494K, 902K | Egyptian / MSA | B1–C1 | Broadcast and talk radio |
| Explainers | Da7ee7 (`@Da7ee7`), Daqaeq net (`@daqaeqnet`), Takhayaal (`@Takhayaal`) | 2.53M, 1.01M, 466K | Egyptian (Da7ee7) [I] | B1–C1 | Fast, funny, educated Egyptian; science and history; check politics per episode |
| Comedy and satire | El Duplex (`@ElDuplex`), Ahmed Amin (`@AhmedAminzz`), Joe Show (`@JoeShowAlaraby`) | 1.6M, 241K, 4.78M | Egyptian | B2–C1 | Joe Show is political satire: never auto-published (§6) |
| Cooking | cbc Sofra (`@cbcsofra`), Nadia elsayed (`@Nadiaelsayed`) | 3.73M, 6.6M | Egyptian [I] | A2–B1 | Slow, visual, everyday vocabulary |
| Drama and entertainment | CBCDrama (`@cbcdrama`), Shark Tank Egypt (`@SharkTankEgypt`) | 6M, 752K | Egyptian | B1–C1 | Series clips from official channels only |
| Podcasts | Podcast El Masyada (`@PodcastElMasyada`), هبد في هبد (`@sameer_sobhi`), Thmanyah Podcasts (`@thmanyahPodcasts`) | 224K, 393K, 5.39M | Egyptian; Thmanyah is Saudi (Gulf/MSA) [I] | B2–C1 | Thmanyah for C1 recognition of Gulf speech |
| Talk (Gulf host) | #ABtalks (`@ABtalks`) | 3.78M | Emirati / mixed [I] | C1 | Other-dialect recognition |

### 3.2 Radio and TV

- **Maspero** (National Media Authority, https://www.maspero.eg, HTTP 200 [V S17]): Egyptian state
  radio and TV [I]. The old ertu.org address returned 522 [V S17].
- **Nogoum FM** (https://www.nogoumfm.net, 200) and **9090 FM** (https://9090.fm, 200): Cairo
  commercial talk and music radio [I].
- Film and series clips only from official channels (studios, broadcasters, labels) [I].

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP 200 today [V S17]: **BBC News Arabic** https://www.bbc.com/arabic, **Al Jazeera**
https://www.aljazeera.net, **Sky News Arabia** https://www.skynewsarabia.com, **DW Arabic**
https://www.dw.com/ar/, **CNN Arabic** https://arabic.cnn.com, **Independent Arabia**
https://www.independentarabia.com, **Asharq Al-Awsat** https://www.aawsat.com; Egyptian:
**Youm7** https://www.youm7.com, **Masrawy** https://www.masrawy.com, **Al-Shorouk**
https://www.shorouknews.com, **El Watan News** https://www.elwatannews.com.
Refused the script (403): France 24 Arabic, Al Arabiya, Al-Ahram, Al-Masry Al-Youm, Mada Masr,
Al-Quds Al-Arabi, Enab Baladi [V S17]; RT Arabic answered 200 but is Russian state media and is
left off the default allowlist *(judgement)*.
- **Stance:** every pan-Arab outlet has a state, owner or political stance, and coverage of regional
  conflicts differs sharply between them [I]. First choice for neutral rewrites: BBC Arabic and DW
  Arabic; political and conflict stories are never auto-published (§6).
- **Easy news:** Al Jazeera Learning Arabic publishes MSA learner material (YouTube above) [V S16];
  otherwise Okiri's graded rewrites fill A2–B1.

### 3.4 Music scene and artists

Egyptian pop and its stars dominate the Arab charts [I]. Found today [V S16]: Amr Diab
(`@AmrDiab`, 7.56M), Mohamed Ramadan (`@MohamedRamadan`, 16.4M), Wegz (`@Wegz`, 4.01M), Marwan
Pablo (`@marwanpablo`, 1.76M), Mohamed Mounir (`@MounirOfficial`, 924K). Classic Egyptian song
(Umm Kulthum, Abdel Halim Hafez) has no single official channel in the search [V S16]; use labels'
official uploads only. **Mahraganat** and Egyptian rap (B2–C1, slang) are huge with young
listeners [I]; lyrics need a content filter. Official uploads only; two-line lyric limit.

### 3.5 Podcasts

Egyptian conversation podcasts (above), BBC Arabic audio, and Thmanyah for Gulf speech at C1 [I].
Political podcasts are never auto-published.

### 3.6 Marketing fit

- **Audiences** [I]: heritage learners (the largest group); partners and families in mixed
  marriages; learners of Islam and of Arabic for faith who also want everyday speech; travellers to
  Egypt; students; professionals working in the Gulf and North Africa; fans of Egyptian film and
  music.
- **Competition:** Duolingo and others teach Arabic, mostly MSA [I]; Okiri's edge is real Egyptian
  clips, honest diglossia ("what they say against what they write"), and live talk.
- `social-viral` hooks: Egyptian against MSA for the same line, inshallah and its five meanings,
  bitaa3, Arabizi numbers, why ق disappears in Cairo. Affectionate, never mocking accents or faith.

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual Arabic captions, then automatic captions [I for Egyptian quality]. 2. **ElevenLabs Scribe v3** (`ara`, "Good" bucket). 3. **Deepgram Nova-3** `ar-EG` (Egyptian) or `ar` (MSA news). 4. **Azure** `ar-EG` (fast transcription). 5. **Own:** Omnilingual `arb_Arab` for MSA; for Egyptian, a fine-tune on MASC-Egyptian, MGB-3 and pool captions. Then an **LLM correction pass** that fixes MSA-isation of Egyptian speech, tags segment track and English spans, and writes Egyptian spelling conventions | [V S1], [V S3], [V S4], [V S5], [V S12] |
| **Dialect ID** (segment tagging) | CAMeL Tools dialect identification [I]; ADI20 (`ArabicSpeech/ADI20`) as an audio dialect-ID test set [V S12, existence; licence untagged] | [I] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `arb_Arab` (1,146.2 h, CER 2.4) and `arz_Arab` (5.7 h, CER 9.9), Apache-2.0; **MMS** `ara` only (ASR, TTS, LID; MMS models CC BY-NC, benchmark) | [V S5], [V S6], [V S12] |
| **Live / learner ASR** | **Proposed `ar: "liveTagged"`** in `speak.routing.recognisers`: Deepgram Nova-3 multilingual lists Arabic [V S3]. The bake-off must show that Egyptian comes back as Egyptian (not rewritten into MSA) and that English words are tagged per word. **Fallback `liveTarget`** with Nova-3 `ar-EG` monolingual [V S3]; then `chunked` through the speech worker | [V S3], [V S7] |
| **ElevenLabs Agents** | Not in `agentLanguages` [V S7]; test by creating a test agent (not done here, to avoid changing the account); chunked journal path until then | [V S7] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo or Flash for live). Egyptian library voices found today: **male** Sattar (warm Egyptian explainer, everyday Masri), Mawardy (young, natural; labelled Algerian accent but described as Egyptian, check), Khaled, Mahmoud Soliman, Masri (Cairene), Hazem, Fekry, Fares (Egyptian with English business terms); **female** Asmaa (natural and engaging), Seham, Walaa Sarhan (storyteller), Fardous Nashaat (mature). **MSA:** Mohsen (Egyptian narrator who reads MSA), Mazen Lawand, Asmaa (MSA female) [V S8, read-only, no credits]. 2. **Azure** `ar-EG` Salma and Shakir, HD and custom voice available for `ar-EG`. 3. **MMS-TTS** `ara` (CC BY-NC; benchmark). **All MSA TTS input is vowelled first** (§E.2) | [V S2], [V S8], [V S4], [V S12] |
| **Pronunciation feedback** | **Own scorer on Omnilingual** (owner decision for the round-1 languages, applied here): MSA items on `arb_Arab`; Egyptian items on the Egyptian fine-tune once it beats `arz_Arab`. Scored: emphatic against plain, ع and ح against hamza and ه, خ and غ, gemination, vowel length in minimal pairs, Cairo ق and ج in Egyptian items. Feedback only: stress and intonation. Egyptian g for ج is never marked wrong in MSA items. Azure `ar-EG` pronunciation assessment as a benchmark | Owner decision [V-doc: `redesign-pass3-notes.md`, round 1]; [V S4]; approach [I] |
| **Translation** | LLM first; Google Translate and Microsoft Translator as cross-checks for MSA [I]; ArzEn-MultiGenre as the Egyptian translation test set [V S12] | [I] |

**Bake-off before launch:** 40 real Egyptian clips (street interviews, a vlog, comedy, a series
scene, a talk show mixing MSA, a mahraganat line, a Sa'idi speaker), 20 MSA news clips, 40 FLEURS
`ar_eg` sentences, 50 learner lines with English words. Systems: YT captions, Scribe v3, Deepgram
Nova-3 (`multi`, `ar-EG`, `ar`), Azure `ar-EG`, Omnilingual. Score WER and CER after normalisation
(§E.3), and separately: **Egyptian kept as Egyptian** (not MSA-ised), English-span tagging, and
dialect-ID accuracy.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", with no label** (`launch-languages.md` §2.4). The
2023 LLM/MT ratio for Arabic (MSA) was 0.86 [V-doc: `language-expansion.md`, row 29], below the
tier-1 rule, and Egyptian generation is weaker than MSA [I].

**Known failure modes** [I], checked by automated audits:
- **MSA leaking into Egyptian dialogue** (sawfa, laysa, haadha in a Cairo scene): a track check that
  flags MSA function words in Egyptian items;
- **Levantine or Gulf leaking into Egyptian** (shu, hallaq, wayed): a dialect-ID check on every
  generated line;
- **gender and number agreement errors**, especially with the learner's and addressee's gender;
- **wrong or missing harakat** in vowelled lesson text: CATT cross-check and review;
- **Arabizi or Latin output** when Arabic script was asked for, and right-to-left punctuation
  errors;
- **religious content handled carelessly**, invented Quranic quotations, or stereotypes about
  Muslims, Christians or Arabs: never-generate rules and a check;
- **political framing** of regional conflicts.

**Kiri's Arabic persona** *(judgement)*: speaks warm Cairo Egyptian with the learner; uses hadritak
with strangers in scenes and inta/inti with the learner after the first meeting, as the learner
prefers; switches to MSA only to read or explain print; uses inshallah and alhamdulillah as
Egyptians do but never preaches; accepts the learner's own dialect without correcting it in free
talk; explains when it switches track.

**Translation:** Google Translate and Microsoft Translator support Arabic, mostly MSA [I];
cross-checks only. Egyptian-to-English quality is tested on ArzEn-MultiGenre.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Religion.** Egypt is majority Muslim with a large Coptic Christian community. Okiri:
  - shows the festivals and greetings of both (Ramadan and the two Eids, Coptic Christmas on
    7 January and Easter);
  - never uses the Quran or other religious text in games, jokes, distractors or casual drills;
    classical and Quranic language appears only as respectful recognition at C1–C2;
  - assumes no faith in the learner; never auto-publishes religious content.
- **Politics and conflict:** Egyptian domestic politics, Israel and Palestine, Sudan, Libya, Syria,
  Yemen, Gulf politics and Western Sahara are never auto-published; no maps with disputed borders
  in marketing; balanced outlets.
- **Dialect respect:** Egyptian is taught as the speech default, never as "the real Arabic";
  other dialects are presented with equal respect, and learners from other Arab countries are
  welcomed (§1).
- **Gender:** gendered address is grammar, not ideology; the learner chooses how Kiri addresses
  them; no jokes about women's roles; careful framing of harassment and safety topics.
- **Food and drink:** pork and alcohol avoided in scenes by default *(judgement)*; Ramadan fasting
  shown respectfully (no food-tasting tasks framed around a fasting character).
- **Hospitality and insisting** are taught as politeness (`hospitality-insistence`), never as a
  stereotype.
- **Accents:** Sa'idi and rural speech are a frequent target of jokes in Egyptian media [I]; Okiri
  presents them affectionately and never mocks them.
- **Music:** mahraganat lyrics can be explicit, and the genre's public performance has been
  restricted by Egypt's musicians' syndicate at times [I]; content filter and per-track review.
- **Marketing calendar:** Ramadan changes viewing and posting times; plan campaigns around it.

**Community partners:** Arabic teachers at university programmes in Egypt and abroad, and Egyptian
heritage-school teachers, as potential paid reviewers [I]; the **CAMeL Lab** (NYU Abu Dhabi) as the
natural tools and data partner; **QCRI** (MGB, QASR) for broadcast speech data on commercial terms
[I]; Egyptian creators from §3.1 for marketing collaborations. At least one Muslim and one Coptic
Christian reviewer for the faith-related concepts (map, judgement call 10).

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Egyptian ASR unmeasured; Omnilingual has 5.7 h of Egyptian** | Captions and live speech rewrite Egyptian as MSA; scoring unfair | Bake-off with an "Egyptian kept" score; Egyptian fine-tune on MASC-Egyptian, MGB-3 and pool captions |
| **Two varieties in every layer** | Wrong track in captions, taps, lists or grading confuses learners | Segment and word track tagging; track-aware grading; labels until B1 |
| **Generated Egyptian drifts to MSA, Levantine or Gulf** | Content unlike real Cairo speech | Track and dialect-ID checks; native few-shots; ArzEn-MultiGenre examples |
| **RTL content inside LTR interface** | Broken captions, misplaced numbers, broken joining in highlights | Per-block direction, bidi isolates, whole-word highlights; snapshot tests at large sizes |
| **No open Arabic stroke data** | Tracing needs own authoring | 6–8 days authoring plus review |
| **Unvowelled MSA misread by TTS and learners** | Wrong audio, wrong reading | Diacritise before TTS; harakat fade by mastery |
| **Data licences** (GPL databases, NC corpora, untagged MGB-3) | Legal exposure for shipped models | GPL tools server-side only; NC data for benchmarking only; check MGB-3 and OFL-derived medians |
| **Religion and regional politics** | Trust and legal risk | Never-auto list, balanced outlets, faith reviewers |
| **Agents untested** | Calls may not run on Agents | Test now; chunked path fallback |
| **Example forms unverified** | Errors in core content | Native verification first (Egyptian and MSA reviewers) |

**Full launch needs, none of which exist yet:** native review; analyser, dialect-ID and track
tagger; the two frequency lists and pair links; script cards, RTL content rendering, tracing data
and the gate; diacritisation for learner text and TTS; Agents test and bake-off; the allowlists and
never-auto rules; few-shots with track rules; the pronunciation card; content for 211 concepts;
store listing and the Arabic social accounts.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Native review** of the map: an Egyptian reviewer and an MSA teacher (owner decision: paid reviewers or automated checks plus learner reports) | 4–6 days reviewer time | — |
| 2 | **Add `ar` as a target** in the language config (device `TargetLanguageConfig`, server `CONFIG.languages`), with the track field on concepts | 1 day | — |
| 3 | **RTL content rendering:** per-block direction, bidi isolates, caption highlighting, RTL input fields, joined tiles; snapshot tests | 4–6 days | 2 |
| 4 | **Analyser and normaliser** (CAMeL Tools, Egyptian and MSA databases, CAMeLBERT, §E.3 normaliser) | 6–8 days | 2 |
| 5 | **Dialect-ID, track and English-span tagger** | 3–4 days | 4 |
| 6 | **Diacritisation** (CATT + analyser check) for MSA; LLM vowelling with review for Egyptian lesson text | 3–4 days | 4 |
| 7 | **Script track:** cards, positional-form and dot-family builders, harakat fade, digit cards, gate, per-word transliteration fade, learner transliteration | 7–9 days (shared non-Latin layer reused) | 3, 6 |
| 8 | **Arabic tracing data** (own medians) and review | 6–8 days | 7 |
| 9 | **Agents test** for `ar` | 0.5 day | 2 |
| 10 | **Allowlists** from §3, reviewed and track-tagged | 2 days | 1 |
| 11 | **Caption pipeline:** YT through Supadata, Scribe fallback, LLM correction with track tagging | 2–3 days | 4, 5 |
| 12 | **Frequency lists** (Egyptian and MSA) and pair links | 5–6 days | 4, 5, 11 |
| 13 | **Bake-off;** set `ar` in `speak.routing.recognisers` (`liveTagged` or `liveTarget`) | 3–4 days | 11 |
| 14 | **Egyptian ASR fine-tune** (only if the bake-off shows no vendor keeps Egyptian as Egyptian) | 8–12 days | 13 |
| 15 | **LLM setup:** few-shots per level and track, track and dialect checks, agreement and harakat audits | 4–5 days | 1, 12 |
| 16 | **Grader rules:** variants, harakat, digits, Arabizi, track-aware feedback, gender feedback | 3–4 days | 4 |
| 17 | **Concept bundle and content:** load 211 rows; author A1–B1 first (145 concepts), then B2–C2 | 20–28 days authoring plus review | 1, 15, 16 |
| 18 | **Kiri and Agents:** persona, Egyptian voices, MSA voice for news, scenarios | 2–3 days | 9, 13, 15 |
| 19 | **Pronunciation card:** Omnilingual scoring (MSA, then Egyptian), reference audio | 5–7 days | 13 |
| 20 | **Marketing:** Arabic accounts, first items through `social-checks` with the never-auto rules, store listing | 3–5 days | 10, 18 |
| 21 | **Launch audit:** native sample review across both tracks | 2–3 days | all |

**Rough total:** about 95–130 working days across parallel tracks, or 87–118 without the Egyptian
fine-tune (step 14) [I]. The tracing engine and script-card layer are shared with Korean, Hindi
and the other non-Latin languages; the English-span tagger reuses the pattern from `tl` and `hi`;
the RTL content work is shared with any future Arabic-interface work in
`native-language-plan.md`.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text supported languages and accuracy buckets (Arabic `ara` in "Good (>10% to ≤20% WER)"): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Arabic `ar` in the Eleven v4 family list and the Eleven v3 list; Multilingual v2 lists "Arabic (Saudi Arabia, UAE)"): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 multilingual list includes Arabic; Nova-3 monolingual `ar`, `ar-AE`, `ar-SA`, `ar-QA`, `ar-KW`, `ar-SY`, `ar-LB`, `ar-PS`, `ar-JO`, `ar-EG`, `ar-SD`, `ar-TD`, `ar-MA`, `ar-DZ`, `ar-TN`, `ar-IQ`, `ar-IR`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support: `ar-EG` speech to text (real time, fast transcription, LLM speech), TTS `ar-EG-SalmaNeural` and `ar-EG-ShakirNeural`, HD and custom voice for `ar-EG`, personal voice `ar-EG`, pronunciation assessment `ar-EG` and `ar-SA`: https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Omnilingual ASR per-language results (`arb_Arab` 1,146.2 h, CER 2.4; `arz_Arab` 5.7 h, CER 9.9; also `apc_Arab` 6.2 h, 11.5; `ary_Arab` 8.0 h, 4.2): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S6 | MMS coverage table (`ara`: ASR, TTS, LID; no `arz` row): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S7 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): no `ar` in `recognisers`; `ar` not in `agentLanguages`; the comment describes `multi` as a 10-language set |
| S8 | ElevenLabs voice library through the ElevenLabs connector (language `ar`, professional voices, search "Egyptian": 40 voices on the first page, more available; accent `ar-modern-standard`, sorted by use; read-only, no credits) |
| S9 | PyPI metadata: `camel-tools` 1.6.0 (MIT), `stanza` 1.15.1 (Apache-2.0), `pyarabic` 0.6.15, `mishkal` 0.4.1, `qalsadi` 0.5.1, `tashaphyne` 0.3.6 (all GPL), `farasapy` 0.1.1 (no licence field), `arabic-reshaper` 3.1.0 (MIT): https://pypi.org/pypi/<name>/json |
| S10 | CAMeL Tools morphology database docs (calima-msa-r13 and calima-egy-r13 under GPL-2.0; calima-glf-01 CC BY 4.0; calima-msa-s31 requires LDC SAMA 3.1): https://raw.githubusercontent.com/CAMeL-Lab/camel_tools/master/docs/source/api/morphology/database.rst ; CATT licence (Apache-2.0): https://raw.githubusercontent.com/abjadai/catt/main/LICENSE ; Shakkelha licence (MIT): https://raw.githubusercontent.com/AliOsm/shakkelha/master/LICENSE ; GitHub repository search for Arabic stroke order and letter tracing (no licensed dataset): https://api.github.com/search/repositories |
| S11 | Common Voice language stats (`ar`: 94 validated hours, 159 recorded, 1,692 speakers; `apc` listed with 0 hours): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S12 | Hugging Face dataset and model cards and API licence tags: `pain/MASC` (cc-by-4.0; 1,000 h, 700+ YouTube channels), `QCRI/QASR` (cc-by-nc-2.0; ~2,000 h Al Jazeera), `ArabicSpeech/MGB-3` (no tag), `ArabicSpeech/ADI20` (no tag), `HeshamHaroon/ArzEn-MultiGenre` (cc-by-4.0; 25,557 pairs), `Omartificial-Intelligence-Space/FineWeb2-Egyptian-Arabic` (odc-by; 23.7M rows), `SaiedAlshahrani/Detect-Egyptian-Wikipedia-Articles` (mit tag), `google/fleurs` (cc-by-4.0, `ar_eg` config), `halabi2016/arabic_speech_corpus` (cc-by-4.0), `MohamedRashad/SADA22` (cc-by-nc-sa-4.0), `CAMeL-Lab/bert-base-arabic-camelbert-mix` and `CAMeL-Lab/bert-base-arabic-camelbert-da-pos-egy` (apache-2.0), `facebook/mms-tts-ara` (cc-by-nc-4.0): https://huggingface.co/api/datasets/<name>, https://huggingface.co/api/models/<name> |
| S13 | Google Fonts repository licence files (OFL) for Noto Naskh Arabic, Noto Sans Arabic, Noto Kufi Arabic, Amiri, Cairo, IBM Plex Sans Arabic, Tajawal: https://raw.githubusercontent.com/google/fonts/main/ofl/<family>/OFL.txt (all HTTP 200) |
| S16 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S17 | Sites fetched by script for HTTP status: bbc.com/arabic, aljazeera.net, skynewsarabia.com, dw.com/ar, arabic.cnn.com, independentarabia.com, aawsat.com, youm7.com, masrawy.com, shorouknews.com, elwatannews.com, arabic.rt.com, maspero.eg, nogoumfm.net, 9090.fm, camel.abudhabi.nyu.edu, lisaanmasry.org, ieee-dataport.org (MASC page), data.mendeley.com (ArzEn-MultiGenre), catalog.ldc.upenn.edu/LDC97S45, universaldependencies.org (UD Arabic PADT page, CC BY-NC-SA 3.0), registry.npmjs.org/hanzi-writer (all 200); france24.com/ar, alarabiya.net, ahram.org.eg, almasryalyoum.com, madamasr.com, alquds.co.uk, enabbaladi.net (403); ertu.org (522) |
| — | Repository: `docs/language-opportunity-research.md`, `docs/language-expansion.md` (row 29), `docs/launch-languages.md` §2, `docs/native-language-plan.md` §2.5–2.6, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/ar.md`, `docs/languages/hi.md` (format and the tracing plan) |

**Method.** Web pages and API listings were downloaded into a private scratch folder, treated as
untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were spent; the
ElevenLabs voice library was only listed. Nothing in the repository changed except this file and
`docs/curriculum/ar.md`.
