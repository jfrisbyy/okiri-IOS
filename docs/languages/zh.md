# Chinese (Mandarin) (`zh`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/zh.md` (232 concepts, A1–C2, a 17-concept script track
inside A1 plus two script concepts at A2, passes `validate.py`).

**Owner decisions, 8 December 2026** (`redesign-pass3-notes.md`, "Non-Latin languages added"):
- Chinese launches at **full launch level**, with no beta label, as immersive as French or
  Spanish;
- Mandarin with **simplified characters, traditional accepted** (a default chosen under the
  owner's delegated discretion, to verify);
- Chinese is built in the third non-Latin group, with Japanese, after Korean and Russian, then
  Hindi and Greek;
- the shared non-Latin layer applies: a script track as feed cards and practice (sound first,
  mnemonics, finger tracing), reading aids that fade with tap-to-read always available,
  segmentation plug-ins, tile and romanised answer formats, per-script grading.

This brief takes those decisions as given and lists what full launch still needs. It has the
ten sections of every brief (`docs/languages/README.md`) plus **section E, Engine
requirements**, which every non-Latin brief adds after §2. Where `docs/non-latin-foundation.md`
(being written in parallel) specifies the shared mechanics, that document wins.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[M]** measured or computed today from a named file.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Chinese has every speech vendor and a deep open-source text stack. The work is in characters
(segmentation, pinyin, a per-character reading aid, tracing data under a font licence), tone
feedback, and a content and editorial policy for a language whose largest creator platforms are
not on YouTube.**

**Demand.** Chinese is Duolingo's eighth-largest course from English (9.3M learners) and 25.2M
across all source languages [V-doc: `language-opportunity-research.md` S1]; the 2025 report named
it among the fastest-growing [V-doc: same]. US home speakers of Chinese: 3.46M, second only to
Spanish [V-doc: same, ACS 2017–2021].

**Speech and text:**
- **Captions:** YouTube automatic captions exist for Mandarin [V-doc: `language-expansion.md` row
  11]; ElevenLabs Scribe puts Mandarin (`cmn`) in its "High Accuracy" bucket (>5% to ≤10% WER)
  [V S1]. Many Chinese videos carry **burned-in subtitles** instead of caption tracks [I]; an OCR
  route turns them into human-made captions (§4).
- **Live ASR:** Deepgram Nova-3's multilingual code-switching list includes "Chinese (Mandarin,
  Simplified)", and Nova-3 has monolingual `zh`, `zh-CN`, `zh-Hans`, `zh-TW` and `zh-Hant` [V S3].
- **TTS:** the ElevenLabs v4 family and v3 list Mandarin Chinese (`zh`) [V S2]; the voice library
  has many native voices labelled `zh-standard` and `zh-beijing-mandarin`, and many labelled
  `zh-taiwan-mandarin` [V S8]; Azure `zh-CN` has 51 voice names, including HD voices [V S4].
- **Pronunciation benchmark:** Azure pronunciation assessment lists `zh-CN`, `zh-TW` and `zh-HK`
  among its 33 locales [V S4].
- **Open ASR:** Omnilingual `cmn_Hans`: 9,941.5 training hours, CER 11.5 [V S5]. MMS covers `cmn`
  for ASR (simplified script) and language ID, but has **no Mandarin TTS** [V S6].
- **Open speech data:** Common Voice `zh-CN` 240 validated hours from 7,657 speakers [V S11];
  AISHELL-1 and AISHELL-3 (Apache-2.0) and WenetSpeech (10,000+ hours, CC BY 4.0 on OpenSLR)
  [V S13].
- **Okiri config:** `zh` is in neither `agentLanguages` nor `recognisers` [V S7].
- **NLP:** permissive tools exist for every step: segmentation (jieba, spacy-pkuseg: MIT), pinyin
  (pypinyin: MIT; g2pW: Apache-2.0), script conversion (OpenCC: Apache-2.0) [V S9]. The gaps are
  licences on data, not tools: stroke data is under the Arphic Public License, CC-CEDICT is
  share-alike, and SUBTLEX-CH has no commercial licence (§E, §2).

**Four things make Chinese harder than its resources suggest:**
1. **Characters never finish.** The reading aid (pinyin) must fade **per character** from A1 to
   C2, not switch off once (map, § Script track).
2. **Tones** are the core of pronunciation, and a transcript cannot see them: Okiri needs a pitch-
   based tone scorer (§4).
3. **Content:** most mainland creators publish on Bilibili, Douyin and Xiaohongshu, not YouTube
   [I]; Chinese on YouTube skews towards state media, big studios, a few creators with overseas
   distribution and Taiwan, Malaysia and Singapore creators [V S17 for the channels; I for the
   skew]. Accents and scripts in the feed need tags (§3).
4. **Editorial sensitivity:** mainland media are state-run; international Chinese-language
   services are funded by other governments; several topics are never auto-published (§6).

**What full launch still needs, in order** (§8): native review (owner decision pending on paid
reviewers); the segmenter, learner dictionary and pinyin service; the per-character fade and
script-track cards; tracing data with a licence review; a `zh` recogniser entry after a bake-off
and an Agents test; allowlists with accent and script tags; the hard-subtitle OCR route;
few-shots locked to mainland vocabulary and simplified script; the tone scorer.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Mandarin (普通话, Putonghua) as spoken in mainland China, with the
  spoken forms natives use from A1: 这个 said zhèige, 没 before verbs, topic-first sentences,
  A-not-A questions, spoken 得 (děi) and 要是 (map, header) [I].
- **Erhua:** the few standard erhua words (哪儿, 一点儿, 玩儿) taught with their southern
  equivalents; heavy Beijing erhua recognised only.
- **Recognised, never marked wrong:** Taiwan, Singapore and southern mainland Mandarin from B1;
  regional Mandarin (Northeastern, Sichuan) and other Chinese languages (Cantonese, Hokkien,
  Shanghainese) in subtitled clips from C1; classical Chinese at C2.
- **Script:** **simplified characters** (the 2013 Table of General Standard Chinese Characters,
  8,105 characters [I]) taught; **traditional characters accepted** in every answer, recognised
  from B1 and read fluently at C1. A traditional display option is a product decision (map,
  judgement call 6).
- **Romanisation:** Hanyu Pinyin with tone marks, as a fading per-character reading aid; tone
  numbers accepted when typed; zhuyin recognised at C1 only.
- **Reference:** HSK 3.0 (GF 0025-2021) lists, read today through the `hsk30` dataset (MIT) [V
  S14]: 11,092 words, 3,000 characters, 1,200 handwriting characters, 573 grammar rows [M].
- **Name in the app:** "Chinese (Mandarin)" / 中文 (普通话). The store listing says "Mandarin
  Chinese" *(judgement)*.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown, and ranks **segmented words** (§E.1) and, separately, **characters** (for the script track
and the pinyin fade).

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual captions, OCR'd burned-in subtitles, then automatic captions through Supadata) | What learners actually hear: vlogs, variety, dramas, news | Target ≥ 3M characters of native-made captions [I] | Counting only, never redistributed [I] | Primary ranking source once large enough |
| 2 | **WenetSpeech** transcripts | 10,000+ hours of multi-domain Mandarin with transcripts, mostly from online video and podcasts [I] | 10,000+ h [V S13] | CC BY 4.0 on OpenSLR [V S13]; the project's own download form has terms to check [I] | Seed ranking for spoken words; ASR test material |
| 3 | **SUBTLEX-CH** (Cai & Brysbaert 2010) | Character and word frequencies from film and TV subtitles | 46.8M characters, 33.5M words [V S15] | Free for research, cite the paper; **no commercial licence stated** [V S15] | Internal check only; never shipped or used as the only ranking |
| 4 | **HSK 3.0 lists** (`hsk30` dataset) | Words, characters, writing levels and grammar by level | 11,092 / 3,000 / 573 [M] | Dataset MIT [V S14]; the standard itself is a government standard [I] | Level check; pinned lists |
| 5 | **CC-CEDICT** | Learner dictionary: simplified, traditional, pinyin, English glosses | 125,557 entries, release 2026-12-07 [V S16] | CC BY-SA 4.0 [V S16] | Segmenter dictionary and gloss cross-check; share-alike applies to files derived from it (same logic as krdict in `ko.md` §2.1) |
| 6 | **Common Voice `zh-CN`** | Read speech | 240 validated h, 7,657 speakers [V S11] | CC0 [I] | ASR tests |
| 7 | **AISHELL-1, AISHELL-3** | Read speech; AISHELL-3 has pinyin with tone labels [I] | 178 h and 85 h [I] | Apache-2.0 [V S13] | Tone-model training and alignment |
| 8 | **MagicData-RAMC** | Spontaneous conversation | 180 h [V S13] | CC BY-NC-ND 4.0 [V S13] | Evaluation only, never training for shipped models |
| 9 | **FLEURS `cmn_hans_cn`** | Read speech | Small | CC BY 4.0 [V S12] | ASR test |
| 10 | **OpenSubtitles `zh_cn`** (OPUS) | Film and TV dialogue, often translated | Large [I] | Subtitle rights unclear | Volume source, down-weighted [I] |

### 2.2 What to build first

1. **Segmenter with a learner dictionary** (§E.1): segment the pool and WenetSpeech transcripts;
   keep set phrases (不客气, 一点儿) whole; merge split separable verbs; map reduplications to their
   base. **Effort:** 4–6 days [I].
2. **First list** from sources 1 and 2, checked against HSK 3.0 levels and SUBTLEX-CH ranks.
   **Effort:** 2–3 days.
3. **Character list** derived from the word list (character frequency weighted by word
   frequency), with names and transliteration characters filtered (斯 ranks 134 in SUBTLEX-CH
   because subtitles translate Western films [M]). **Effort:** 1 day.
4. **English-span and number tagging:** Latin-letter words in captions (WiFi, App, PPT) are
   tagged; those natives use as Chinese words are counted (`loanwords-and-letter-words`), others are
   spans. Numbers are read through cn2an (§E.2). **Effort:** 1 day.
5. **Hand lists pinned:** numbers and measure words, aspect and structural particles (as grammar),
   kinship and address terms, greetings and set phrases.

**Measured today** [M], to set the character plan (map, § Character-frequency plan): taught by
subtitle frequency, the first 300 characters cover 77.3% of character tokens, 700 cover 89.7%,
1,200 cover 95.7%, 1,900 cover 98.7%, 2,800 cover 99.7%; the 300 HSK 3.0 level-1 characters
cover 66.6% and share only 176 characters with the frequency top 300.

---

## E. Engine requirements (non-Latin script)

Chinese uses the shared non-Latin components (script cards, fading aids, segmentation plug-in,
tiles, per-script grading) with three differences that drive most of the work:
1. **No spaces**: taps, counts and grading run on segmented words;
2. **logographic script with a separate sound notation**: the reading aid is pinyin ruby above
   characters, faded per character, for the whole course;
3. **two standard scripts** (simplified and traditional) that must be graded as equal.

There is no right-to-left text and no case.

### E.1 Tokeniser, segmenter and lemmatiser

Server-side; segments cached per clip and article version.
- **spacy-pkuseg** (`spacy-pkuseg` 1.0.2, MIT [V S9]) with its mixed or web model: first choice
  for accuracy on varied text [I]. The original `pkuseg` repository's LICENSE is MIT [V S19], but
  its PyPI package says "Other/Proprietary" [V S9], so use the spaCy fork.
- **jieba** (0.42.1, MIT [V S9]): fast baseline and fallback; easy custom dictionaries [I].
- **Learner dictionary layered on top:** CC-CEDICT entries (CC BY-SA 4.0 [V S16]), the HSK 3.0
  word list (MIT dataset [V S14]) and pool-attested phrases, so that learner-relevant units stay
  whole. The dictionary file is a separate share-alike data file.
- **HanLP** (2.1.7, Apache-2.0 code [V S9]): candidate for part-of-speech tags and as a
  cross-check; its pretrained models are trained on corpora with their own licences [I], so check
  each model before production use.
- **Avoid shipping:** THULAC (free for research; commercial use needs a licence from its authors
  [V S19]); LTP (no licence field on PyPI and no LICENSE file found at the path checked [V S9];
  historically licensed for research [I]); `zhconv` (GPL-2.0+ [V S9]).
- **No lemmatisation in the European sense.** The "lemma" a tap returns is the word, with these
  rules: aspect particles 了, 过, 着 and structural 的, 地, 得 are grammar tokens linked to their
  concept; separable verbs split by other words (睡了一个好觉) link back to 睡觉; reduplicated forms
  (看看, 干干净净) link to the base; A-not-A (去不去) links to the verb; erhua forms (哪儿) link to
  the base word with a note.
- **Ambiguous segments** in captions (a few per clip) can go to an LLM check, cached; never in
  the tap path itself [I].
- **What a tap returns:** the word; each character with its pinyin in context; the gloss; the
  measure word for nouns; the traditional form; the HSK level; for each character its
  components and a stroke-animation link.

### E.2 Reading aids: pinyin, tones and numbers

- **pypinyin** (0.55.0, MIT [V S9]) with its phrase dictionary for polyphonic characters;
  **g2pW** (0.1.2, Apache-2.0 [V S9]) as the neural polyphone disambiguator, **g2pM** (0.1.2.5,
  Apache-2.0 [V S9]) as a cross-check. Where they disagree on a frequent character, a reviewer
  decides; the top 300 polyphone readings are reviewed before launch.
- **Pinyin is never generated by the LLM** (LLMs mis-tone polyphones and sandhi) [I]; the LLM
  writes characters only, and the pinyin service annotates them.
- **Sandhi in display:** 一 and 不 shown as said (yí ge, bú shì), as the HSK word list's web
  pinyin does [V S14]; third-tone sandhi not rewritten; neutral tones shown unmarked.
- **dragonmapper** (0.3.0, MIT [V S9]) for conversions between accented pinyin, numbered pinyin,
  zhuyin and IPA (grading typed pinyin; zhuyin recognition at C1).
- **cn2an** (0.5.24, MIT [V S9]) to read digits in captions correctly (years digit by digit,
  prices and quantities as numbers) before pinyin is assigned.
- **Fade rules:** map, § Reading aids (per character, by mastery; per reading for polyphones; back
  on slip).
- **Rendering:** pinyin as ruby above characters. On iOS, Core Text ruby annotations
  (`CTRubyAnnotation`) or a custom layout [I]; on the web, `<ruby>`. Ruby adds line height, so
  caption layout reserves it even when the line has no pinyin, to avoid jumping lines [I].

### E.3 Normalisation for grading

- **Unicode:** NFC for comparison; **NFKC** for full-width Latin letters and digits typed by IMEs
  (ＡＰＰ, １２３) and for Kangxi radical code points (⼈ U+2F08 → 人); CJK compatibility
  ideographs map to their unified forms under normalisation [I].
- **Simplified and traditional are equal:** convert the learner's answer to simplified with
  **OpenCC** (1.4.2, Apache-2.0 [V S9]) using phrase-level tables, then compare. Convert
  traditional → simplified only, never the other way: traditional → simplified is mostly
  many-to-one and safe, simplified → traditional is one-to-many (发 → 發/髮, 后 → 後/后, 干 →
  乾/幹/干) [I]. `hanzidentifier` (1.3.0, MIT [V S9]) detects which script an answer uses.
- **Variant characters:** Unihan semantic and z-variants (着/著, 里/裡/裏, 台/臺) folded before
  comparison [I].
- **Punctuation and spaces:** ignored in content answers; full-width and ASCII punctuation
  equal.
- **Typed pinyin:** accented and numbered tones equal; ü typed as v, u: or ü; case, spaces and
  apostrophes ignored; tone errors scored separately as tone notes; toneless pinyin accepted where
  the task does not test tones.
- **IME slips:** a character with the same pinyin as the expected one but a different meaning is a
  "typing slip" with partial credit (在/再, 的/得); 的 for 地 or 得 accepted in informal tasks.
- **Pronoun homophones:** 他/她/它 are accepted for each other in audio-only tasks, because they
  sound the same.
- **ASR scoring:** character error rate (CER), after converting every recogniser's output to
  simplified, because some recognisers output traditional for Taiwan-accented audio [I].

### E.4 Input and answer formats

- **Tiles** at A1–A2: word tiles for word order (time-place-verb, measure words, 把), character
  tiles for building words, and particle tiles (了, 过, 着, 的).
- **In-app pinyin picker** at A1: type toneless pinyin, choose the character from a short
  candidate list built from the learner's known characters plus distractors; it teaches the IME
  habit (`script-pinyin-typing`) with controlled difficulty *(judgement)*.
- **System keyboards** from A2: the iOS Pinyin keyboards (full keyboard and 10-key), Stroke and
  Handwriting input [I]; typed answers are characters.
- **Tone picker:** tap tone 1–4 or neutral for a heard syllable (A1–A2 tone drills).
- **Romanised answers:** pinyin answers only where the task asks (A1 sound tasks).
- **Tracing** for the script track (§E.6); **speaking** through the speech stack.

### E.5 Layout, direction and fonts

**Direction:** left to right, horizontal; **no RTL**. Vertical text appears only as recognition
material (traditional, calligraphy) at C1.

**Line breaking:** CJK text may break between any two characters, but captions keep segmented
words together and follow the usual line-start and line-end rules (no line starts with 。，、！？”
or ends with “《) [I].

**Fonts and Han unification:** the same code point is drawn differently in simplified Chinese,
traditional Chinese and Japanese fonts (骨, 直, 今) [I]. Every Chinese string carries the
`zh-Hans` language tag (or `zh-Hant` for traditional) so iOS picks the right glyphs.
- **App:** PingFang SC, the iOS system font for simplified Chinese [I].
- **Marketing and web:** Noto Sans CJK SC / Source Han Sans (SIL OFL 1.1) [I].
- **Tracing guides:** a Kai (brush-style) font matches handwriting better than a sans; the stroke
  data's shapes come from Arphic Kai fonts [V S10]. LXGW WenKai (OFL) [I] for matching display
  text.
- **Tone colours** (optional) use a palette checked for colour-blind users; tone marks are always
  shown, so colour is never the only cue.

### E.6 Finger-tracing data

- **Make Me a Hanzi** (Shaunak Kishore): stroke-order vector graphics and medians for over 9,000
  of the most common **simplified and traditional** characters, in **PRC stroke order** [V S10].
  - `graphics.txt` (strokes) is derived from Arphic PL KaitiM GB and UKai and licensed under the
    **Arphic Public License**;
  - `dictionary.txt` (decompositions, radicals, etymology hints) is derived from Unihan and
    cjklib and licensed under **LGPL-3.0 or later** [V S10].
- **Hanzi Writer** (npm `hanzi-writer` 3.7.3, **MIT** [V S10]): the animation and stroke-quiz
  engine, already planned as the shared tracing engine (`docs/languages/ko.md` §E.6). Its data
  package `hanzi-writer-data` (2.0.1) is Make Me a Hanzi data, licence "SEE LICENSE IN
  ARPHICPL.TXT" [V S10].
- **AnimCJK** (FM&SH): SVGs for 7,000 common simplified characters including the 3,500
  frequently used and the 3,088 of what it calls "HSK 2025", some traditional characters, and the
  **38 basic strokes**; graphics under the Arphic Public License, other files under LGPL-3.0+ [V
  S10]. Use it for the stroke lessons (`script-basic-strokes`) and as a cross-check.
- **KanjiVG** (CC BY-SA 3.0 [V S10]) is for Japanese and is **not used for Chinese**: Japanese
  stroke orders and glyph shapes differ for many characters, as the Make Me a Hanzi README notes
  for Japan and Taiwan [V S10].
- **Licence work before shipping** [I]: the Arphic Public License is a copyleft licence written for
  fonts. It allows commercial redistribution, and modified data must stay under the same licence.
  Ship the stroke data as a separate data asset with the licence text, keep any corrections Okiri
  makes in public form, and get a short legal opinion that the app's own code is not affected.
- **Audit:** compare the stroke order of the top 300 characters and all components against a
  mainland primary-school primer before use (2 reviewer days).
- **Traditional stroke order** (Taiwan's standard differs for some characters [V S10]) is not
  needed: traditional characters are recognition only.

### E.7 Feed cards

**Feed cards that apply:** the standard set (word taps, phrase cards, pronunciation card, music,
news, discover) plus:
- **character card:** big character, stroke animation, components with meaning and sound hints,
  an honest mnemonic (most characters are not pictures), two words from the feed, and a trace
  button;
- **tone card:** a minimal tone pair from the clip just watched (买/卖), hear-and-pick, then say it;
- **pinyin and typing card:** type what you heard with the pinyin picker;
- **measure-word card**, **了 card** ("why 了 here?"), **polyphone card** (行 xíng/háng);
- **simplified ↔ traditional card** from B1, when a Taiwan or Hong Kong clip shows traditional
  captions;
- **chengyu story card** from B1, with the story behind the four characters;
- **music card** with two lyric lines in characters with pinyin ruby, following `docs/music-card.md`.

---

## 3. Content sources for the feed and marketing

Subscriber counts were read from YouTube's channel search results today [V S17]; rounded. Every
channel is a candidate for the allowlist, to be checked by a reviewer and tagged with **accent**
(mainland, Taiwan, other) and **caption script** (simplified, traditional, burned-in).

**Platform reality.** YouTube is blocked in mainland China [I], so mainland creators publish
first on Bilibili (https://www.bilibili.com, HTTP 200 [V S18]), Douyin and Xiaohongshu [I].
What reaches YouTube is state media, the big video platforms' official channels, creators with
overseas distribution, and many Taiwan, Malaysia and Singapore creators. Ingesting Bilibili or
Douyin is outside the current feed engine and has its own terms (owner decision, §7).

### 3.1 YouTube by category

| Category | Channel | Subscribers [V S17] | Level | Notes |
|---|---|---|---|---|
| Learner | Mandarin Corner (`@MandarinCorner2`), Everyday Chinese (`@EverydayChinese`), ChineseClass101 (`@ChineseClass101`), Yoyo Chinese (`@YoyoChinese`), Grace Mandarin Chinese (`@GraceMandarinChinese`) | 319K, 889K, 710K, 461K, 365K | A1–B1 | Mandarin Corner's interviews are all-Chinese with subtitles |
| Comprehensible input | Lazy Chinese (`@Lazy-Chinese`), Xiaogua Chinese (`@xiaoguachinese`), Chinese Zero to Hero (`@ChineseZeroToHero`), Mandarin Blueprint (`@MandarinBlueprint`) | 95.5K, 38.5K, 190K, 229K | A1–B1 | Check each for English share |
| Learner podcasts on YouTube | Chinese Daily Podcast (`@ChineseDailyPodcast`), Learn Chinese Through Podcast (`@LearnChineseThroughPodcast`) | 278K, 110K | A2–B2 | — |
| Children | BabyBus Chinese (`@BabyBusTC`), Peppa Pig Chinese official (`@PeppaPigChineseOfficial`), Barry Tiger (`@barrytiger_zh`) | 3.83M, 822K, 421K | A1–A2 | BabyBus and Barry Tiger channel names are in traditional characters; check caption script. Peppa Pig also has a Taiwan channel (`@PeppaPigTaiwaneseOfficial`, 184K) |
| Lifestyle, food, craft | 李子柒 Liziqi (`@cnliziqi`), Dianxi Xiaoge (`@dianxixiaoge`), Chef Wang 美食作家王刚 (`@chefwang`), 华农兄弟 (`@huanongxiongdi37`), 一条Yit (`@Yit`) | 34.1M, 12.5M, 2.15M, 305K, 1.24M | A1–B1 | Strong visuals; Chef Wang speaks Sichuan-accented Mandarin (tag it) |
| Comedy and sketches | 办公室小野 Ms Yeah (`@MsYeahOfficialChannel`), Papi酱 (`@papi_jiang`), CCTV春晚 gala sketches (`@CCTVGala`) | 14M, 464K, 1.12M | A2–C1 | Ms Yeah has little speech; gala crosstalk is C1 |
| Explainers | 小Lin说 (`@xiao_lin_shuo`), 回形针PaperClip (`@paperclip6992`), 老高與小茉 (`@laogao`) | 2.85M, 408K, 6.71M | B2–C1 | 老高與小茉 is Japan-based with traditional subtitles and fringe topics; review content |
| Drama, variety (official) | Tencent Video (`@TencentVideo`), iQIYI (`@iQIYIofficial`), Youku (`@youkuofficialchannel`), Hunan TV / Mango TV (`@MangoTV-Official`), Zhejiang TV (`@ZhejiangStv`), Keep Running (`@KeepRunningChina`), Dragon TV (`@SMGDragonTV`) | 9.19M, 6.94M, 3.58M, 5.47M, 2.57M, 2.7M, 1.06M | B1–C1 | Licensed clips; burned-in subtitles common [I] |
| News (mainland state media) | CCTV (`@CCTV`), CCTV中文 (`@CCTVCH`), China News Service (`@cnsvideo`), People's Daily (`@PeoplesDaily`) | 9.12M, 1.56M, 383K, 413K | B1–C1 | State-run; see §6 |
| News (international Chinese-language) | BBC News 中文 (`@bbcnewschinese`), VOA 中文 (`@voachinese`), DW Chinese (`@dwchinese`), Lianhe Zaobao (`@zaobaodotsg`), Phoenix TV (`@phoenixtvglobal`) | 2.6M, 2.3M, 296K, 319K, 1.36M | B1–C1 | Government-funded by their own states (BBC, VOA, DW) or Singapore/Hong Kong commercial; see §6 |

**Not used:** channels that are re-uploads of others' content (many results under famous names had
under 100 subscribers [V S17]); political commentary channels of any side.

### 3.2 Radio and TV

- **CCTV** (https://www.cctv.com and https://news.cctv.com, HTTP 200 [V S18]): national TV.
- **China National Radio** (https://www.cnr.cn, 200 [V S18]): 中国之声 news radio [I].
- **Mango TV** (https://www.mgtv.com, 200 [V S18]): Hunan TV's platform; variety shows.
- **Phoenix** (https://www.ifeng.com, 200 [V S18]): Hong Kong-based.
- Drama and variety clips only from official channels (§3.1), within the feed's clip-length and
  two-line lyric rules [I].

### 3.3 News outlets (for `social-news` and the News feed type)

HTTP status today [V S18]:
- **Mainland state media:** Xinhua https://www.news.cn (200), People's Daily
  https://www.people.com.cn (200), China News Service https://www.chinanews.com.cn (200), CCTV
  News https://news.cctv.com (200).
- **Mainland market-oriented outlets:** Caixin https://www.caixin.com (200); The Paper
  https://www.thepaper.cn (403 to the script; check by hand).
- **International Chinese-language services:** BBC News 中文 https://www.bbc.com/zhongwen/simp
  (200), DW 中文 https://www.dw.com/zh (200), VOA 中文 https://www.voachinese.com (200), RFA
  https://www.rfa.org/mandarin (200), FT中文网 https://www.ftchinese.com (200); NYT 中文
  (https://www.nytimes.com/zh-hans/) returned 403.
- **Singapore:** Lianhe Zaobao https://www.zaobao.com.sg (200), a good neutral source in
  simplified characters [I].
- **Easy news:** no Chinese equivalent of NHK Easy found [I]; Okiri's graded rewrites fill A2–B1.

Per `redesign-pass3-notes.md`, news and discover come from Perplexity search with cited outlets;
this list is the allowlist and trust ranking. For Chinese, the default News topics are science,
technology, culture, sport, health and consumer economy; politics only through the review queue
(§6).

### 3.4 Music scene and artists

Official channels found today [V S17]: Jay Chou 周杰倫 (`@jaychou`, 3.44M), G.E.M. 鄧紫棋
(`@gem0816`, 2.93M), Zhou Shen (`@ZhouShenOfficial`, 218K), Mayday (Topic channel, 237K), Mango TV
Music (`@MangoTV-Music`, 2.71M) and ZJSTV Music (`@ZJSTV-Music`, 2.34M), whose singing shows are
a rich source. Genres: Mandopop (much of it from Taiwan, with traditional subtitles), C-pop
ballads, "guofeng" (国风) songs, Chinese hip-hop (B2–C1, slang) [I]. Tones bend in singing, so
songs are for vocabulary and listening, never for tone teaching [I]. Embed official uploads only;
two-line lyric limit (`social-song`).

### 3.5 Podcasts

- Learner podcasts with YouTube uploads (§3.1) are the A2–B2 source.
- The main mainland podcast app is Xiaoyuzhou 小宇宙 (https://www.xiaoyuzhoufm.com, HTTP 200
  [V S18]); its culture and talk shows are B2–C1 material [I]. Many discuss society and politics;
  never auto-published (§6).

### 3.6 Marketing fit

- **Audiences** [I]: heritage learners (the largest home-language group after Spanish in the US
  [V-doc]); students and professionals for career reasons; C-drama and C-pop fans (growing);
  travellers; partners in mixed families.
- **Competition** [I]: Duolingo, HelloChinese, Du Chinese, Pleco (dictionary), Skritter (writing),
  Mandarin Blueprint and others. Okiri's edge: real clips with word taps and pinyin that fades by
  mastery, tone feedback, and live talk.
- `social-viral` and `social-phrase` hooks: tones (妈麻马骂), "how natives really reply to thanks"
  (没事 not 不客气), 了, measure words, chengyu stories, "why 你好 is said ní hǎo". Affectionate,
  never mocking accents or "Chinglish".

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions. 2. **Burned-in subtitle OCR** (human-made subtitles drawn into the video; Apple Vision or PaddleOCR, aligned to ASR timing). 3. **YT** automatic captions. 4. **ElevenLabs Scribe v3** (Mandarin "High Accuracy", >5–≤10% WER). 5. **Deepgram Nova-3** `zh`. 6. **Azure** `zh-CN`. 7. **Own:** Omnilingual `cmn_Hans`. Output converted to simplified; score CER | [V S1], [V S3], [V S4], [V S5]; YT automatic Mandarin [V-doc: `language-expansion.md` row 11]; burned-in subtitles and OCR [I] |
| **Open ASR** (alignment, scoring) | **Omnilingual** `cmn_Hans` (9,941.5 h, CER 11.5, Apache-2.0); **MMS** `cmn` (ASR, simplified script; CC BY-NC, benchmark only) | [V S5], [V S6] |
| **Live / learner ASR** | Not yet in `speak.routing.recognisers` [V S7]. Candidates: (a) **Deepgram Nova-3 `multi`**, which lists "Chinese (Mandarin, Simplified)" [V S3]; if it returns per-word language tags, set `zh: "liveTagged"` (learners mix English and Chinese); (b) **Nova-3 `zh`** as `liveTarget`; (c) **Scribe Live** [I]. The `config.ts` comment still calls `multi` a 10-language set; Deepgram's list is now much longer [V S3] | [V S3], [V S7]; per-word tags to test [I] |
| **Code-switching** | Learner Chinese with English spans; natives use Latin-letter words (App, WiFi, OK) counted as Chinese when listed in `loanwords-and-letter-words`, else tagged as spans. LLM span pass after every session, as every tier | [I] |
| **ElevenLabs Agents** | Not in `agentLanguages` [V S7]. Not tested; create a test agent before launch; until then the chunked journal path | [V S7] |
| **TTS** | 1. **ElevenLabs v4** (v4 Turbo or Flash for live). Library voices with mainland labels found today: Evan Zhao (warm young male, `zh-standard`), Adrian (clear narration male, `zh-standard`), Jill (warm female, `zh-standard`), Xinghe Jiang (conversational male, `zh-standard`), Danyu Zhao (calm young male, `zh-beijing-mandarin`), Siqi Liu (calm male, `zh-beijing-mandarin`), ShanShan (energetic young female, labelled "Chinese") [V S8, read-only, no credits]. **Filter by accent label:** many top voices are `zh-taiwan-mandarin` or `zh-singapore-mandarin` and are kept for Taiwan-variety recognition items only. 2. **Azure** `zh-CN`: Xiaoxiao, Yunxi, Yunjian, Xiaochen, Yunyang and others, multilingual and HD (Dragon) voices; `zh-CN-sichuan` for regional recognition [V S4]. 3. **MMS-TTS:** none for Mandarin [V S6] | [V S2], [V S8], [V S4], [V S6] |
| **Pronunciation feedback** | **Owner decision: MMS-based scoring at the Practice level**, Omnilingual as the commercial replacement. Chinese needs a **tone scorer** on top: syllable timing from forced alignment (Omnilingual or MMS), pitch (F0) per syllable, and a tone classifier trained on AISHELL-3 and AISHELL-1 (Apache-2.0), scored against the **expected spoken tones** after sandhi (3+3, 一, 不, neutral). Scored: tones in words and tone pairs, aspiration, the three sibilant series, -n/-ng. Feedback only: intonation, erhua. Azure `zh-CN` pronunciation assessment as a benchmark | Owner decision [V-doc: `redesign-pass3-notes.md`]; [V S4]; [V S13]; approach [I] |
| **Translation** | LLM first; Google Translate and DeepL as cross-checks; Baidu and Youdao as extra checks for idioms [I] | [I] |

**Bake-off before launch:** 40 real clips (a mainland vlog, CCTV news, a variety show with
burned-in subtitles, a Sichuan-accented cooking clip, a Taiwan creator, a song), 40 FLEURS
`cmn_hans_cn` sentences and 50 learner lines; systems: YT captions, OCR of burned-in subtitles,
Scribe v3, Deepgram Nova-3 (`zh` and `multi`), Azure, Omnilingual. Score CER after conversion to
simplified, punctuation quality, which script each system outputs, English-span tagging and
per-word language tags.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer", with no label** (`launch-languages.md` §2.4).
Mandarin's 2023 LLM/MT ratio was 0.84 [V-doc: `language-expansion.md` row 11], below the tier-1
rule (within 5% of the best MT system). Current frontier models write fluent Chinese [I]; tier 2
is a writing rule plus audits, not a quality warning.

**Known failure modes** [I], checked by automated audits:
- **mainland and Taiwan vocabulary mixed** in one text (视频/影片, 软件/軟體, 信息/資訊,
  出租车/計程車): a mainland vocabulary lock in the prompt and a word-list audit;
- **traditional characters leaking** into simplified text: a script check with `hanzidentifier`
  on every generated string;
- **translationese**: too many pronouns and 你的, 一个 before every noun, 被 for every English
  passive, 在…中 and 对于 calques;
- **written style in dialogue** (之, 其, 于 in speech) and overly formal 您 between friends;
- **wrong measure words** and **了 errors** (了 on habits, missing sentence-final 了);
- **pinyin errors:** never trusted; pinyin always comes from the pinyin service (§E.2);
- **politically loaded terms:** neutral terminology list and a sensitive-topic check (§6).

**Kiri's Chinese persona** *(judgement)*: standard mainland Mandarin, 你 with the learner (Kiri is
a friendly tutor; 您 appears in scenarios with elders and service roles), simplified characters,
no erhua beyond the standard words, explains tones and 了 when it corrects, stays off politics.

**Translation:** Google Translate, DeepL, Baidu and Youdao all support Chinese [I]; cross-checks
only.

---

## 6. Cultural sensitivity and community partners

**Sensitivity notes** [I]:
- **Never auto-published** (review queue, neutral and sourced treatment only): Taiwan's political
  status and cross-strait relations; Hong Kong politics; Xinjiang and Tibet; the 1989 Tiananmen
  events; the South China Sea; China–US, China–Japan and other diplomatic disputes; COVID-19
  origins; party and leadership politics; human-rights reporting of any outlet.
- **Outlets:** mainland outlets are state-run or state-supervised; BBC, VOA, RFA and DW are funded
  by their own governments; Lianhe Zaobao and Phoenix are commercial with their own lines.
  Okiri names the outlet on every news item and never presents any as the neutral voice;
  political stories are not chosen for the Chinese News feed by default (owner decision).
- **Terminology:** neutral names for places and varieties. Cantonese, Hokkien and the other Chinese
  languages are presented as languages or varieties in their own right, never "broken Mandarin";
  Taiwan Mandarin and traditional characters as varieties of one language community, not errors.
- **Ethnic minorities and regions:** respectful, no exoticising; regional accents (Sichuan,
  Northeast) affectionate, never the joke.
- **Stereotypes out:** no "Chinese is impossible" framing, no mocking of accents or "Chinglish",
  no "weird food" content, no pictograph myths presented as fact (most characters are
  meaning-sound compounds).
- **Names:** family name first; learners may get a Chinese name only through a careful, optional
  feature (names carry meaning and can go badly wrong) [I].
- **Customs:** red envelopes, festivals (Spring Festival, Mid-Autumn, Dragon Boat), numbers (8
  lucky, 4 avoided), gift and toast etiquette, face and indirect refusal (map,
  `face-and-indirect-refusal`), taught as practice, not as exotic rules.
- **Platform and law:** content inside mainland China follows Chinese law and platform rules;
  videos can disappear. The allowlist is re-checked monthly [I].

**Community partners:** university Chinese programmes and Chinese-language teacher associations
(for example the Chinese Language Teachers Association in the US) as potential paid reviewers;
heritage-school networks (weekend Chinese schools) for heritage-learner testing [I]. Okiri should
**not** partner with Confucius Institutes, which many universities have closed amid political
controversy [I]; this keeps the app neutral (owner decision). Reviewers: one from the north
(Beijing) and one from the south or Taiwan, for the accent and erhua policies.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Mainland creators are not on YouTube** | Thin native-made, everyday mainland content; Taiwan accents dominate some categories | Official studio and broadcaster channels, creators with overseas channels, accent tags; owner decision on Bilibili or Douyin ingestion |
| **Political sensitivity** in news, comments and clips | Trust and reputational risk with every audience | Never-auto list, political topics off by default in News, outlet named on every item, native review |
| **Tone feedback accuracy** | Tones scored wrongly, the core pronunciation skill | Pitch-based tone model trained on Apache-2.0 data; benchmark against Azure `zh-CN`; feedback, not grades, until validated |
| **Segmentation errors** | Wrong taps and glosses | spacy-pkuseg plus learner dictionary; jieba cross-check; cache; report button |
| **Polyphone pinyin errors** | Wrong readings taught | pypinyin plus g2pW with g2pM cross-check; reviewer pass on the top 300 polyphones |
| **Stroke data licence** (Arphic Public License) | Copyleft obligations on shipped data | Separate data asset, licence text, public corrections, legal opinion |
| **Share-alike dictionary** (CC-CEDICT) | Derived dictionary files must stay CC BY-SA | Keep the learner dictionary a separate data file; own glosses for core words |
| **Frequency source licences** (SUBTLEX-CH research-only) | Legal exposure if shipped | Rank on Okiri's pool and WenetSpeech; SUBTLEX-CH as an internal check only |
| **Mixed scripts and variety vocabulary** in generated text | Confusing or wrong-variety Chinese | Script check on every string; mainland vocabulary lock |
| **Burned-in subtitles** | No caption track for many clips | OCR route; ASR fallback |
| **Agents untested** | Calls may not run on Agents | Test now; chunked path fallback |
| **Example forms unverified** (every form in the map is [I] unless [M]) | Errors in core content | Native verification first |

**Full launch needs, none of which exist yet:** native review; segmenter, learner dictionary and
spoken frequency list; pinyin service; per-character fade, script cards and the gate; tracing data
with a licence opinion; bake-off results and the `zh` recogniser entry; Agents test; allowlists
with accent and script tags; OCR route; few-shots with script and vocabulary locks; tone scorer;
content for 232 concepts; store listing and the Chinese social accounts.

---

## 8. Build checklist (in order, with effort)

Effort in engineer or reviewer days, rough planning figures [I].

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Native review** of the map's forms and judgement calls, with a northern and a southern or Taiwan reviewer (owner decision: paid reviewers or automated checks plus learner reports) | 4–6 days reviewer time | — |
| 2 | **Add `zh` to the language config** (device `TargetLanguageConfig`, server `CONFIG.languages`): locale tag `zh-Hans`, ruby layout, CJK line breaking, script field (simplified, traditional accepted) | 1–2 days | — |
| 3 | **Segmenter service** (spacy-pkuseg + jieba + learner dictionary from CC-CEDICT and HSK) and the tap payload | 4–6 days | 2 |
| 4 | **Pinyin service** (pypinyin + g2pW, g2pM cross-check, cn2an for numbers, sandhi display rules); reviewer pass on the top 300 polyphones | 3–4 days + 1 reviewer day | 3 |
| 5 | **Script track:** cards, component batches, confusable drills, the gate, and the **per-character pinyin fade** (new compared with ko and ru) | 7–10 days (shared non-Latin layer reused) | 2, 4 |
| 6 | **Tracing data:** Hanzi Writer + hanzi-writer-data, AnimCJK basic strokes; licence opinion; audit the top 300 and the components against a mainland primer | 3–4 days + 2 reviewer days | 5 |
| 7 | **Agents test** for `zh`; record next to `agentLanguages` | 0.5 day | 2 |
| 8 | **Allowlists** from §3, reviewed, with level band, accent and caption-script tags | 2–3 days | 1 |
| 9 | **Caption pipeline:** YT through Supadata, burned-in subtitle OCR, Scribe fallback, simplified conversion, English-span tagging | 4–6 days | 3 |
| 10 | **Frequency lists** (words and characters: pool, WenetSpeech, HSK and SUBTLEX-CH checks) | 4–6 days | 3, 9 |
| 11 | **Bake-off** → set `speak.routing.recognisers.zh` | 2–3 days | 9 |
| 12 | **LLM setup:** few-shots, mainland vocabulary lock, script check, 了 and measure-word audits, pinyin never from the LLM | 3–4 days | 1, 4, 10 |
| 13 | **Grader rules:** OpenCC conversion, NFKC, variants, typed-pinyin normaliser, IME-slip detection, tone notes | 3–4 days | 3, 4 |
| 14 | **Input formats:** in-app pinyin picker, tone picker, word and particle tiles | 3–4 days | 4 |
| 15 | **Concept bundle and content:** load 232 rows; author A1–B1 first (163 concepts), then B2–C2 | 22–30 days authoring plus review | 1, 12, 13 |
| 16 | **Pronunciation card with a tone scorer:** alignment, F0 tracking, tone classifier on AISHELL-3/AISHELL-1, sandhi-aware expected tones, Azure benchmark | 8–12 days | 10, 11 |
| 17 | **Kiri and Agents:** persona, voices filtered by accent label, scenarios | 2 days | 7, 11, 12 |
| 18 | **Marketing:** Chinese accounts, first items through `social-checks` with the never-auto rules, store listing | 3–5 days | 8, 17 |
| 19 | **Launch audit:** native sample review of every content type, both scripts, both accent groups | 2–3 days | all |

**Rough total:** about 85–120 working days across parallel tracks [I]. The script-track engine,
tracing engine and fading rules are shared with the other non-Latin languages and are counted here
only for their Chinese data and the per-character fade. The tone scorer is new and could be reused
for other tone languages later (Vietnamese, Cantonese, Thai) [I].

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text (supported languages include Mandarin Chinese `zho`; accuracy bucket "High Accuracy (>5% to ≤10% WER)" includes Mandarin `cmn` and Cantonese `yue`; Mandarin output has no word spacing): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Mandarin Chinese `zh` in the Eleven v4 family list and the Eleven v3 list; Multilingual v2 lists Chinese): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 multilingual list includes Chinese (Mandarin, Simplified) and Chinese (Cantonese, Traditional); Nova-3 monolingual `zh`, `zh-CN`, `zh-Hans`, `zh-TW`, `zh-Hant`, `zh-HK`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support: `zh-CN`, `zh-CN-sichuan`, `zh-CN-shandong`, `zh-TW`, `zh-HK` STT; 51 `zh-CN` voice names (Xiaoxiao, Yunxi, Yunjian, Xiaochen, Yunyang, XiaoxiaoDialects, Dragon HD voices and others); pronunciation assessment in 33 locales including `zh-CN`, `zh-TW`, `zh-HK`: https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Omnilingual ASR per-language results (`cmn_Hans` 9,941.5 h, CER 11.5; `cmn_Hant` 229.4 h, CER 11.8; `yue_Hant` 34.5 h, CER 17.0): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv |
| S6 | MMS coverage table (`cmn`: ASR with simplified script, no TTS, LID): https://dl.fbaipublicfiles.com/mms/misc/language_coverage_mms.html |
| S7 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `zh` in neither `agentLanguages` nor `recognisers` |
| S8 | ElevenLabs voice library through the ElevenLabs connector (language `zh`, professional voices, sorted by use; read-only, no credits): 40 voices on the first page, more available; accent labels `zh-standard`, `zh-beijing-mandarin`, `zh-taiwan-mandarin`, `zh-singapore-mandarin`, one `zh-hong-kong-cantonese` |
| S9 | PyPI metadata: `jieba` 0.42.1 (MIT), `spacy-pkuseg` 1.0.2 (MIT), `pkuseg` 0.0.25 (Other/Proprietary classifier), `pypinyin` 0.55.0 (MIT), `OpenCC` 1.4.2 (Apache-2.0), `hanlp` 2.1.7 (Apache-2.0), `ltp` 4.2.14 (no licence field), `thulac` 0.2.2 (no licence field), `g2pw` 0.1.2 and `g2pM` 0.1.2.5 (Apache-2.0), `stanza` 1.15.1 (Apache-2.0), `hanzidentifier` 1.3.0 (MIT), `dragonmapper` 0.3.0 (MIT), `chinese-converter` 1.1.1 (MIT), `zhconv` 1.4.3 (GPL-2.0+), `cn2an` 0.5.24 (MIT): https://pypi.org/pypi/<name>/json |
| S10 | Stroke data: Make Me a Hanzi README and COPYING (9,000+ simplified and traditional characters, PRC stroke order; `graphics.txt` Arphic Public License, `dictionary.txt` LGPL-3.0+): https://github.com/skishore/makemeahanzi ; npm `hanzi-writer` 3.7.3 (MIT) and `hanzi-writer-data` 2.0.1 ("SEE LICENSE IN ARPHICPL.TXT"): https://registry.npmjs.org/ and https://github.com/chanind/hanzi-writer-data ; AnimCJK README and licence (svgsZhHans, 38 basic strokes; graphics Arphic PL, other files LGPL-3.0+): https://github.com/parsimonhi/animCJK ; KanjiVG COPYING (CC BY-SA 3.0): https://github.com/KanjiVG/kanjivg |
| S11 | Common Voice language stats (`zh-CN` 240 validated h, 7,657 speakers; `zh-TW` 78 h; `zh-HK` 109 h; `yue` 204 h): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S12 | Hugging Face: FLEURS `data/cmn_hans_cn` and `data/yue_hant_hk` present (CC BY 4.0): https://huggingface.co/api/datasets/google/fleurs/tree/main/data |
| S13 | OpenSLR: AISHELL-1 (SLR33, Apache-2.0) https://www.openslr.org/33/ ; AISHELL-3 (SLR93, Apache-2.0) https://www.openslr.org/93/ ; WenetSpeech (SLR121, 10,000+ h multi-domain, CC BY 4.0) https://www.openslr.org/121/ ; MagicData-RAMC (SLR123, 180 h spontaneous conversation, CC BY-NC-ND 4.0) https://www.openslr.org/123/ |
| S14 | HSK 3.0 (GF 0025-2021) lists through the `hsk30` dataset (MIT; 11,092 words, 3,000 characters with three writing levels, grammar list; web pinyin marks 一 and 不 tone changes): https://github.com/ivankra/hsk30 (raw CSV files downloaded and counted [M]) |
| S15 | SUBTLEX-CH (Cai & Brysbaert 2010, PLoS ONE 5(6): e10729; 46,841,097 characters; character file downloaded and coverage computed [M]): https://www.ugent.be/pp/experimentele-psychologie/en/research/documents/subtlexch |
| S16 | CC-CEDICT on MDBG (CC BY-SA 4.0; 125,557 entries; latest release 2026-12-07): https://www.mdbg.net/chinese/dictionary?page=cc-cedict |
| S17 | YouTube channel search result pages (channel filter), parsed by script for titles, handles and subscriber counts |
| S18 | Sites fetched by script for HTTP status: cctv.com, news.cctv.com, news.cn, people.com.cn, caixin.com, bbc.com/zhongwen/simp, dw.com/zh, voachinese.com, zaobao.com.sg, cnr.cn, mgtv.com, bilibili.com, xiaoyuzhoufm.com, chinesetest.cn, ifeng.com, chinanews.com.cn, rfa.org/mandarin, ftchinese.com, zdic.net, unicode.org Unihan page (all 200); thepaper.cn and nytimes.com/zh-hans (403); moe.gov.cn (503) |
| S19 | THULAC README (free for research; commercial use by licence agreement): https://github.com/thunlp/THULAC-Python ; pkuseg-python LICENSE (MIT): https://github.com/lancopku/pkuseg-python |
| — | Repository: `docs/language-opportunity-research.md`, `docs/language-expansion.md` (row 11), `docs/launch-languages.md` §2, `docs/vocabulary-frequency-plan.md`, `docs/lingala-frequency.md`, `docs/redesign-pass3-notes.md`, `docs/curriculum/zh.md`, `docs/languages/ko.md` and `ru.md` (format) |

**Method.** Web pages, API listings and data files were downloaded into a private scratch folder,
treated as untrusted data and parsed with `python3 -I`. No ASR or TTS was run and no credits were
spent. Nothing in the repository changed except this file and `docs/curriculum/zh.md`.
