# Japanese (`ja`): launch readiness brief

**Status:** for owner review, 8 December 2026. Documents only; nothing here changes code.
The concept map is `docs/curriculum/ja.md` (239 concepts, A1–C2, a 16-concept script track
inside A1 plus per-level kanji sets, passes `validate.py`).

**Owner decisions, 8 December 2026** (`redesign-pass3-notes.md`, "Non-Latin languages added"):
- Japanese launches at **full launch level**, with no beta label, as immersive as French or
  Spanish;
- standard Tokyo Japanese, with **politeness levels taught explicitly**;
- Japanese and Chinese are the third pair of non-Latin languages to build, after Korean and
  Russian, then Hindi and Greek;
- the shared non-Latin layer applies: a script track as feed cards and practice (sound first,
  mnemonics, finger tracing), reading aids that fade (here furigana and romaji) with
  tap-to-read always available, segmentation and lemmatisation plug-ins, tile and romanised
  answer formats, per-script grading.

This brief takes those decisions as given and lists what full launch still needs. It has the
ten sections of every brief (`docs/languages/README.md`) plus **section E, Engine
requirements**, which every non-Latin brief adds after §2. Where `docs/non-latin-foundation.md`
(being written in parallel) specifies a shared mechanism, that document wins on shared
mechanics.

**Evidence tags.**
- **[V]** read today (8 December 2026), with the source in §9.
- **[V computed]** computed today from a named open dataset.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[I]** my knowledge or judgement, to be checked.

---

## 0. Summary

**Japanese is a high-demand, well-resourced language whose hard part is the writing system:
three scripts, about 2,000 kanji with several readings each, and no spaces. The speech stack
mostly exists off the shelf; the work is the reading engine (segmenter, readings, furigana,
kanji sets), politeness-aware grading and content.**

**Demand:** Japanese is the third most-learnt language on Duolingo from English (17.7M
learners) and has 48.3M learners across all source languages [V-doc:
`language-opportunity-research.md`].

**Speech and text:**
- **Captions:** YouTube automatic captions [V-doc: `language-expansion.md` row 10];
  ElevenLabs Scribe puts Japanese (`jpn`) in its "Excellent" bucket (≤ 5% WER) [V S1]. Much
  Japanese TV and YouTube burns its captions into the picture (telop), which is not a
  transcript (§4).
- **Live ASR:** already configured: `speak.routing.recognisers.ja = "liveTagged"` [V S8].
  Deepgram Nova-3 `multi` has Japanese in its 10-language code-switching set with English,
  Spanish, French, German, Hindi, Russian, Portuguese, Italian and Dutch [V S3].
- **TTS:** Japanese is in ElevenLabs' model lists, including Multilingual v2 (29 languages)
  [V S2]; Azure has Nanami, Keita, Aoi, Daichi, Mayu, Naoki and the HD voices Nanami and
  Masaru [V S4].
- **Pronunciation:** **Azure pronunciation assessment lists `ja-JP`** [V S4], one of 33
  locales, so a vendor scorer exists from day one.
- **Open ASR:** Omnilingual reports CER 19.2 on 934.8 training hours for `jpn_Jpan` [V S5],
  weak for a language this large; character error rates are inflated by kanji and kana
  spelling choices [I]. Japanese-specific open models are strong: kotoba-whisper v2.0 and
  ReazonSpeech k2 v2 are Apache-2.0 [V S19]. MMS has a `jpn` adapter with a 2,264-symbol kana
  and kanji vocabulary [V computed, S6] (CC BY-NC, pre-commercial only).
- **Open speech data:** Common Voice `ja` has 773 recorded and 391 validated hours from 8,035
  speakers [V S7]; FLEURS is CC BY 4.0 [V S19]; ReazonSpeech has 35,000+ hours of TV speech,
  usable only under Article 30-4 of Japan's Copyright Act [V S19].
- **Agents:** `ja` is **not** in `config.ts` `agentLanguages` [V S8]; test it before calls go
  live.
- **NLP:** the core tools are permissive: fugashi (MIT and BSD-3-Clause), UniDic (BSD option of
  a triple licence, commercial use free), SudachiPy and SudachiDict (Apache-2.0), cutlet (MIT)
  [V S9, S10]. **Avoid pykakasi** (GPL-3.0-or-later) [V S9]. JMdict and KANJIDIC2 are
  CC BY-SA 4.0 with commercial use allowed [V S11].
- **Tracing data:** KanjiVG (CC BY-SA 3.0) covers hiragana, katakana and kanji with Japanese
  stroke order [V S12].

**Four things make Japanese harder than its resources suggest:**
1. **Readings.** The same kanji reads differently by word (今日, 一日, 生), and names are
   unpredictable. Furigana, TTS input and grading all depend on correct readings; a wrong
   reading teaches a wrong word (§E.2).
2. **No spaces.** Tap-to-learn, frequency counts and grading need a segmenter, and segmenters
   disagree on word boundaries (§E.1).
3. **Kanji load.** About 650 kanji by B1 and 1,000 by B2 (`curriculum/ja.md`, kanji plan);
   drop-off risk if kanji gate progress, so furigana carry every word until it is proved.
4. **Politeness.** A correct sentence at the wrong politeness level is a social error;
   generation, grading and Kiri must track the level of every line (§5).

**What full launch still needs, in order** (§8):
1. Native reviewers (one teacher of Japanese as a foreign language; one Tokyo speaker under
   30 for current casual speech).
2. The reading engine: segmenter, reading table with a heteronym and name review list,
   furigana fade wired to mastery (§E).
3. The script track and kanji sets: tracing data from KanjiVG, feed cards, fade rules (§E.6,
   §E.7).
4. A spoken frequency list from real speech (§2), with lemma merging of kana and kanji
   spellings.
5. An ElevenLabs Agents test for `ja`; the Azure scorer integration and the TTS reading
   round-trip check (§4).
6. The reviewed channel and news allowlist (rights are strict for Japanese TV and anime,
   §3); content for 239 concepts.

---

## 1. Dialect and orthography

- **Variety taught:** Standard Japanese (共通語) in its Tokyo pronunciation and pitch accent,
  in real spoken use [I] (`curriculum/ja.md`, header).
- **Frequency first:** the spoken forms natives use are taught and accepted: -てる, -ちゃう,
  -なきゃ, って, じゃないです, the shortened potential (見れる), dropped particles. Classical
  forms, headline grammar and exaggerated fiction speech are recognition only.
- **Politeness levels** explicit: です/ます produced from A1; plain forms from A2; casual
  speech produced from B1; keigo recognised at B1 and produced at B2 (`curriculum/ja.md`).
- **Other varieties:** Kansai speech recognised from B2, other dialects from C1, never
  marked wrong in listening and never presented as jokes. Ryukyuan languages (Okinawa and
  the Amami islands) and Ainu are separate languages, not dialects of Japanese [I]; they are
  mentioned in culture content with that framing, not taught.
- **Orthography:**
  - kanji: the Jōyō table of 2010 (2,136 characters) as the production ceiling [V S22];
    taught by frequency, word first, with furigana fading per word;
  - kana: modern kana usage (1986) [I]; okurigana rules (1973) [I]; loanword guidance
    (1991) [I]; common variant spellings accepted;
  - words natives usually write in kana (こと, できる, auxiliary ください) are written in kana in
    Okiri's own text [I];
  - **romanisation:** modified Hepburn, inside the script track and on tap only.
- **Script and direction:** hiragana, katakana and kanji mixed, no spaces, horizontal left to
  right in the app; vertical right-to-left columns read from A2 in images of manga, books and
  signs. No right-to-left layout is needed.
- **Recognition only:** handwriting and brush styles, vertical text, old character forms
  (旧字体) in names and signs, classical Japanese.

---

## 2. Frequency list plan

**Principle: real speech first**, as `lingala-frequency.md` did. The list is server-side, never
shown to learners, and ranks **lemmas**, with spelling variants merged (分かる, わかる and 解る
are one lemma) using SudachiDict's normalised form, and readings from UniDic (§E.1).

**A finding from today that shapes the plan.** Most of the large Japanese frequency resources
are written or restricted: the BCCWJ list is free for research and education only [V S18];
the Corpus of Spontaneous Japanese (CSJ) is a paid licence [V S18]; ReazonSpeech's 35,000
hours of TV speech may be used only for Article 30-4 purposes (information analysis and
machine learning) [V S19]. **Okiri's own caption pool and verbatim transcripts must be the
primary spoken source.**

### 2.1 Sources, in build order

| # | Source | What it gives | Size | Licence | Use |
|---|---|---|---|---|---|
| 1 | **Okiri pool captions** (manual captions first, then YouTube automatic captions through Supadata) | What learners hear in the feed | Target ≥ 5M characters [I] | Counting only, never redistributed [I] | **Primary ranking source** |
| 2 | **Scribe verbatim transcripts** of vlogs, street interviews, variety shows and podcasts (§3) | Spontaneous speech with spoken forms kept (-てる, じゃん, なんか) | Target 30–50 h [I] | Counting only [I] | **Primary source for spoken forms, fillers and aizuchi** |
| 3 | **CSJ** (NINJAL) | Spontaneous speech, transcribed and analysed | ~650 h [I] | Paid licence; free online search version [V S18] | Buy a licence or ask NINJAL for lemma counts; spoken check |
| 4 | **BCCWJ frequency list** (NINJAL) | Written Japanese, short and long word units | ~100M words [I] | Free for research and education [V S18]; commercial use to ask | Written comparison if NINJAL agrees |
| 5 | **wordfreq `ja`** | Blended frequencies (subtitles, Wikipedia, web, social media), tokenised with MeCab | 5 sources [V S9] | Code Apache-2.0, data CC BY-SA 4.0 [V S9] | Cross-check of the top 10,000; frozen data [I] |
| 6 | **Tatoeba** Japanese sentences | Short conversational sentences | 249,021 sentences [V computed, S17] | CC BY 2.0 FR [I] | Kana and kanji order (done today); example checks |
| 7 | **scriptin/kanji-frequency** | Kanji frequency in news, Wikipedia and Aozora Bunko | 1.1M, 59.3M and 67.8M kanji tokens [V computed, S16] | CC BY 4.0 [V S16] | **Kanji plan** (`curriculum/ja.md`) |
| 8 | **Common Voice `ja`** | Read sentences | 773 h recorded, 391 h validated, 8,035 speakers [V S7] | CC0 [I] | Pronunciation and ASR test set |
| 9 | **FLEURS `ja_jp`** | Read sentences | not counted | CC BY 4.0 [V S19] | ASR bake-off set |
| 10 | **JMdict** | Dictionary with frequency-priority tags | ~200,000 entries [I] | CC BY-SA 4.0 [V S11] | Glosses for tap-to-learn; priority tags as a check |

### 2.2 What to build first

1. **Segmenter and lemmatiser** (§E.1): SudachiPy with SudachiDict for lemmas and normalised
   forms, fugashi with UniDic for readings and accent types. **Effort:** 3 days.
2. **Spoken-form normaliser:** a reviewed table mapping contractions to full forms (-てる to
   -ている, -ちゃう to -てしまう, -なきゃ to -なければ, って to と or は), applied before
   lemmatising; the spoken form is kept for display. **Effort:** 2 days plus native review of
   200 forms [I].
3. **Reading table and review list** (§E.2): heteronyms (今日, 明日, 一日, 上手, 方, 何, 生)
   and names, with a reviewed reading per word in context.
4. **Kanji sets per level** from the combined ranking (`curriculum/ja.md`, kanji plan).
5. **First list** from pool captions plus 30 h of Scribe transcripts; CSJ counts if licensed.
6. **Hand lists pinned to the top:** particles, です and ます, こそあど, numbers and counters,
   greetings and set phrases, aizuchi and fillers (はい, うん, ええ, そう, なるほど, えーと, あの).

---

## E. Engine requirements (non-Latin script)

Japanese is the template for the "mixed scripts, no spaces, multiple readings" case. It
uses the shared non-Latin components (as Russian in `docs/languages/ru.md` §E and Korean in
`docs/languages/ko.md` §E); Chinese shares the segmentation and tracing pieces with different
data.

### E.1 Tokeniser, segmenter and lemmatiser

Server-side; segments are cached per clip and article version.

| Tool or data | What it does | Licence | Use |
|---|---|---|---|
| **SudachiPy** 0.7.0 + **SudachiDict** (core or full, release 20261015) | Segmentation in three granularities (A short, B middle, C long), dictionary form and **normalised form** (spelling variants merged) | Apache-2.0, both [V S9, S20] | **Primary lemmatiser** for frequency counting and tap-to-learn lemmas |
| **fugashi** 1.5.2 (MeCab wrapper) + **UniDic** (`unidic` full, UniDic 3.x [I]; `unidic-lite` with UniDic 2.1.2 for small installs [V S9]) | Short-unit segmentation with readings (kana), pronunciation forms and accent types | fugashi MIT and BSD-3-Clause [V S9]; UniDic GPL 2.0, LGPL 2.1 or modified BSD, commercial use free [V S10]; packaging MIT or WTFPL [V S9] | **Readings and pitch-accent data** for furigana, TTS input and the pronunciation card |
| **Spoken UniDic** (現代話し言葉UniDic) | UniDic trained for spoken language | Same triple licence, version 2.2.x and later [V S10] | Transcripts of speech (§2) |
| **Janome** 0.5.2 | Pure-Python analyser | Apache-2.0 [V S9] | Fallback where native builds are a problem |
| **GiNZA** 5.3.1 (spaCy) | Parsing and named entities | MIT [V S9]; check the licences of the bundled model data [I] | Names in captions; optional |
| **kuromoji** 0.1.2 (JavaScript) | Analyser for web pages | Apache-2.0 [V S15] | Marketing site and web views only |
| **On device (iOS):** `NLTokenizer` with Japanese, and `CFStringTokenizer`'s Latin transcription | Word boundaries and a romaji transcription on the phone | Apple SDK [I] | Offline fallback for taps; server segments win when present |

**Segmentation policy** *(judgement)*:
- **Lemma for counting and vocabulary:** Sudachi's normalised dictionary form (mode B), so
  食べました counts as 食べる and わかる counts with 分かる.
- **What a tap returns:** the display chunk (a content word plus its attached endings, as a
  native reads it: 食べました), split into the lemma (食べる), the endings as grammar links
  (ました → `masu-past-and-negative`), the reading, the gloss from JMdict, the politeness level
  of the ending, and the accent line on request.
- **Particles** are separate tappable tokens linked to their concepts.
- **Disagreements** between Sudachi and UniDic boundaries are resolved to the Sudachi lemma;
  the reading comes from UniDic for the same span, aligned by character offsets.

### E.2 Reading aids: furigana, romaji and pitch

**Furigana** are the main Japanese reading aid (`curriculum/ja.md`, script track):
- **Source of readings:** UniDic readings through fugashi, **per word in context**; Sudachi
  readings as a second opinion. Where they disagree, or the word is on the heteronym list
  (今日 きょう or こんにち, 一日 いちにち or ついたち, 上手 じょうず or うわて, 方 かた or ほう, 何 なに or
  なん, 生 and its many readings), the reading is held for review and the furigana are taken
  from the clip's own manual captions if they carry them, otherwise shown only after review
  *(judgement)*.
- **Names** (people, places, shops) are the least predictable readings [I]: furigana for
  names come only from the source (captions, the outlet's own ruby, a reviewed list) and are
  otherwise omitted, never guessed.
- **Accuracy target:** ≥ 99.5% correct readings on a 2,000-word native-checked sample of
  caption text before launch [I].
- **Rendering:** ruby text on iOS through Core Text ruby annotations [I]; captions keep
  furigana in a separate line height so the caption block does not jump when furigana fade.
- **Fade rule:** per word, tied to mastery (three correct readings on two days); out-of-level
  kanji always carry furigana (`curriculum/ja.md`, script track).

**Romaji** (inside the script track and on tap only):
- **cutlet** 0.5.2 (MIT): modified Hepburn, with Kunrei and Nihon-shiki available and a
  built-in exception list for place names [V S9, S21]. It uses fugashi and UniDic internally,
  so romaji follow the same reviewed readings [V S21].
- **Not used:** pykakasi (GPL-3.0-or-later) [V S9]; kuroshiro (MIT, JavaScript) [V S15] is
  acceptable for the marketing site only.
- **Kana conversions:** jaconv 0.5.0 (MIT) for kana and width conversions [V S9];
  WanaKana (MIT; npm 5.3.1, Python 1.0.1) for romaji-to-kana conversion in input fields
  [V S9, S15].

**Pitch accent** (pronunciation card only, never in captions):
- the accent type from UniDic and the phrase-level accent from **pyopenjtalk** 0.4.1 (MIT)
  [V S9], drawn as a high-low line over the kana;
- accent data is a prediction; the card shows it as a guide and scores it only as feedback
  (D8).

### E.3 Normalisation for grading

Applied to both the expected answer and the learner's answer before comparison [I]:
1. **Unicode NFKC** for widths: full-width Latin letters and digits and half-width katakana
   folded to their normal forms; spaces removed (Japanese has none, learners add them).
2. **Kana and kanji equivalence:** both sides are converted to a reading with the analyser.
   - An answer in kana where the expected answer has kanji is **accepted** outside kanji
     tasks.
   - A **wrong kanji with the right reading** (a homophone such as 会う for 合う) is a spelling
     note, not a grammar error, outside kanji tasks.
   - In kanji tasks the kanji themselves are graded.
3. **Variants accepted:** okurigana variants (行う and 行なう), loanword variants (コンピューター
   and コンピュータ, ヴァ and バ), old or variant character forms (髙 and 高), the iteration mark
   (人々 and 人人).
4. **Hiragana and katakana** are folded for meaning comparisons except in script tasks.
5. **Not folded (real errors, each linked to its concept):** small against full-size kana
   (きや for きゃ), missing っ or long vowel (きて for きって, おばさん for おばあさん), dakuten
   errors, わ, え and お written for the particles は, へ and を.
6. **Chinese forms** typed by Chinese-speaking learners (图 for 図, 说 for 説) are flagged with
   the Japanese form shown, never silently accepted; the mapping comes from Unihan variant
   data (Unicode licence) [I].
7. **Politeness:** a correct answer at the wrong level is flagged with the social reason and
   failed only when the task sets the relationship (`curriculum/ja.md`, grading notes).
8. **Spoken forms:** -てる, -ちゃう, ら-dropped potentials and って accepted in casual tasks,
   flagged in formal writing.
9. **Morpheme-level feedback:** the analyser parses the learner's form; the grader names the
   concept of the first wrong feature (particle, verb group, te-form sound change, politeness
   ending).
10. **Romaji answers** (the learner typed with the Japanese keyboard off) are converted to kana
    and graded for content, but earn no script credit.
11. **Punctuation:** 。 and ．, 、 and ，, and the various quotation brackets are equal.

### E.4 Input and answer formats

- **Kana tiles** in the script track (build a word from its kana; place the small ゃ or っ).
- **Particle tiles** from A1: the particle choice is the commonest error, so particles get
  their own tile format (choose は, が, を, に or で for each slot).
- **Conjugation tiles** (stem plus ending) for masu, te-form and plain forms at A1–A2.
- **Reading tiles:** choose the reading of a kanji word; **kanji tiles:** choose the kanji for
  a reading (homophone practice) from A1's kanji set on.
- **Politeness tiles:** choose the plain, polite or keigo version for a stated listener.
- **Romaji input** with live conversion to kana in the answer field during the script track
  only; the kana are always shown back.
- **System keyboard:** iOS ships Japanese romaji and kana (12-key flick) keyboards [I]. Answer
  fields must wait for the IME to commit (no marked text) before grading, so a half-converted
  answer is never scored [I]. When no Japanese keyboard is installed, the field offers a
  one-tap guide and an in-app kana key row meanwhile.
- **Handwriting:** the tracing canvas (§E.6) for kana and A1–A2 kanji; free handwriting is not
  graded by OCR but by stroke matching against the reference strokes.
- **Free typing** from A2; speech answers through the live recogniser.

### E.5 Layout, direction and fonts

- **Direction:** left to right; **no RTL needs.** Vertical text appears only in images (manga
  pages, signs, book pages) and in an optional vertical reading card from A2
  (`script-vertical-text`); Core Text supports vertical glyph forms if the card is built
  natively [I].
- **Han unification:** Japanese and Chinese share code points but not always glyph shapes
  (直, 骨, 角, 写 differ) [I]. Every Japanese text run must carry the `ja` language tag so iOS
  picks Japanese glyphs, **especially for learners whose device language is Chinese**, whose
  system would otherwise draw Chinese shapes. The animCJK README makes the same point for
  stroke data [V S13].
- **Fonts:** the iOS system Japanese font (Hiragino) covers kana and the Jōyō kanji [I]. Noto
  Sans JP and Noto Serif JP (SIL Open Font License) are safe fallbacks and marketing fonts [I].
  Every display, caption and marketing font must cover kana, the Jōyō kanji and ruby
  placement; test on device.
- **Teaching shapes:** printed fonts differ from handwriting (さ and き are often joined in
  fonts and written with a break by hand) [I], so tracing shows KanjiVG's handwriting-style
  strokes, never a font outline.
- **Line breaking:** Japanese line-breaking rules (no line may start with 。、 or a small kana)
  are applied by Core Text [I]; captions break by phrase, never inside a word, with about
  16 characters per line as a starting maximum [I].
- **Ruby:** furigana need extra line height; Dynamic Type at the largest sizes must be tested
  with two-line captions plus ruby [I].

### E.6 Finger-tracing data

| Data | Coverage | Licence | Use |
|---|---|---|---|
| **KanjiVG** | Kanji, hiragana and katakana as SVG stroke paths in Japanese school stroke order, with stroke types (あ has three stroke paths) [V S12] | **CC BY-SA 3.0** [V S12] | **Primary tracing data** for kana and kanji |
| **animCJK** `svgsJa` and `svgsJaKana` | 7,368 Japanese characters and 187 kana, with animation data [V S13] | SVGs under the Arphic Public License; kana SVGs optionally LGPL [V S13] | Cross-check of stroke order and a second source for rare kanji |
| **hanzi-writer-data-jp** 0.0.2 | Hanzi Writer data for Japanese, derived from Make Me a Hanzi and animCJK, marked experimental [V S15] | Separate data licence (Arphic and LGPL lineage) [V S15, S14] | Not for launch; reference only |
| **Hanzi Writer** 3.7.3 | Stroke animation and the stroke matcher | MIT [V S15] | The shared tracing engine (as `docs/languages/ko.md` §E.6) |
| **Make Me a Hanzi** | Chinese characters | Dictionary LGPL 3.0+, graphics Arphic Public License [V S14] | **Not for Japanese**: Chinese stroke order and glyphs differ for some characters [V S13] |

**Plan** *(judgement)*:
- Convert KanjiVG stroke paths for the 92 basic kana, the dakuten forms and the ~300 traced
  kanji of A1–A2 into the shared engine's median format; KanjiVG paths are already
  centre-lines, so they serve as medians directly [I]. All kanji have data for tracing on tap.
- **Share-alike:** the converted files are a derived work of KanjiVG and ship under
  CC BY-SA 3.0 with attribution in the app's Sources screen; the app code and lessons are not
  affected, as `vocabulary-frequency-plan.md` §1.2 reasons for Lexique [I, lawyer to confirm].
- **Feedback:** stroke order, direction and rough shape are scored; the three stroke endings
  (stop, hook, sweep) are shown, not scored.
- **Effort:** 2 days to convert and audit the kana and 300 kanji; 1 day of teacher review of
  the kana and a sample of kanji.

### E.7 Feed cards

**Feed cards that apply:** the standard set (word taps, phrase cards, pronunciation card, music,
news, discover) plus:
- **Script cards:** a kana card (sound first, then shape, then a real word), a confusable-pair
  card (ぬ/め, シ/ツ), a tracing card, a katakana "guess the English" card (コンビニ, スマホ), and
  a reading-speed card at the script gate.
- **Kanji cards:** a kanji story card (components, meaning and the A-level words that use it,
  with a mnemonic), a "read it without furigana" moment when a word's furigana fade, and a
  homophone card (会う and 合う).
- **Politeness card:** the same sentence in plain, polite and keigo, with who you would say each
  to.
- **Pitch card:** a minimal pair (箸 and 橋) with the accent line, from A2.
- **Onomatopoeia card** (ドキドキ, ペラペラ) and a **counter card** (一本, 二本, 三本).
- **Vertical text card** (A2+): a page from an official manga sample or a sign, read column by
  column; official samples only (§3).

---

## 3. Content sources for the feed and marketing

Channel pages were opened today and the channel name read from the page [V S20]; subscriber
counts were not read. Level and suitability are my judgement [I]. **Every channel needs a
native reviewer's sign-off and a rights check before it enters the allowlist.** Japanese TV,
music and anime rights are strictly enforced [I]: only rights holders' official uploads are
used, never re-uploads, fan subtitles or clips cut from broadcasts.

### 3.1 YouTube by category

| Category | Channel (URL) | Notes [I] |
|---|---|---|
| **Learning (real speech)** | 日本語の森 Nihongo no Mori (https://www.youtube.com/@nihongonomori2013) | Grammar and JLPT; A2–B2 |
| | Onomappu (https://www.youtube.com/@Onomappu), That Japanese Man Yuta (https://www.youtube.com/@ThatJapaneseManYuta), Japanese Ammo with Misa (https://www.youtube.com/@JapaneseAmmowithMisa) | Spoken Japanese explained; A2–B1 |
| | 三本塾 Sambon Juku (https://www.youtube.com/@sambonjuku) | Street interviews and casual speech; B1–B2 |
| | JapanesePod101 (https://www.youtube.com/@JapanesePod101) | Competitor; A1 |
| **Learner podcasts on YouTube** | Teppei (Nihongo con Teppei, https://www.youtube.com/@nihongoconteppei), YUYUの日本語Podcast (https://www.youtube.com/@yuyunihongopodcast), EASY JAPANESE PODCAST (https://www.youtube.com/@EASYJAPANESE) | Comprehensible input; A2–B1 |
| **Children's songs** | Super Simple 日本語 (https://www.youtube.com/@supersimplejapanese), BabyBus Japanese (https://www.youtube.com/@BabyBusJP) | Clear speech; A1–A2 listening; check ads and rights |
| **Creators and variety** | HikakinTV (https://www.youtube.com/@HikakinTV), 東海オンエア Tokai OnAir (https://www.youtube.com/@TokaiOnAir), はじめしゃちょー (https://www.youtube.com/@hajimesyacho) | Very popular; fast casual speech; B1–C1 |
| **Interviews** | 街録ch (https://www.youtube.com/@gairokuch) | Life-story street interviews; B2–C1; some episodes deal with crime, abuse or addiction, so select episodes |
| **Cooking** | 料理研究家リュウジのバズレシピ (https://www.youtube.com/@ryuji825), Kimagure Cook (https://www.youtube.com/@kimagurecook) | Strong visuals; A2–B1 |
| **News** | ANNnewsCH (https://www.youtube.com/@ANNnewsCH), TBS NEWS DIG (https://www.youtube.com/@tbsnewsdig), 日テレNEWS (https://www.youtube.com/@ntv_news), FNNプライムオンライン (https://www.youtube.com/@FNNnewsCH), テレ東BIZ (https://www.youtube.com/@tvtokyobiz), NHK (https://www.youtube.com/@NHK) | Network news channels; B2; politics never auto-posted |
| **Music** | THE FIRST TAKE (https://www.youtube.com/@The_FirstTake), OFFICIAL HIGE DANDISM (https://www.youtube.com/@officialhigedandism), Ado (https://www.youtube.com/@Ado1024), Kenshi Yonezu 米津玄師 (https://www.youtube.com/@KenshiYonezu), Creepy Nuts (https://www.youtube.com/@creepynuts_official) | Artist and label channels [V names]; see §3.4 |

**Not to use or not confirmed:** @gairoku is a different channel (外録チャンネル), not 街録ch;
@aimyon36, @shimajiro, @anpanmanchannel and @SEKAI_NO_OWARI returned unrelated channels; @yoasobi
and @KingGnu returned channels whose official status I could not confirm from the page name.
Comprehensible Japanese, the official Shimajiro, Anpanman, Yoshimoto, YOASOBI, Aimyon and Mrs.
GREEN APPLE channels were not found by the handles tried [V S20]. A name match alone is not
enough.

### 3.2 Radio and TV

| Station | Where | Notes [I] |
|---|---|---|
| **NHK** (public broadcaster) | https://www.nhk.or.jp/radio/ [V responds] | NHK Radio 1 news and talk; standard Tokyo speech; NHK's own terms for reuse |
| **NHK World-Japan** | https://www.nhk.or.jp/nhkworld/ [V responds] | International service; its Japanese lessons are learner material |
| **Commercial TV networks** (Nippon TV, TV Asahi, TBS, Fuji TV, TV Tokyo) | Through their YouTube news channels (§3.1) | Broadcast clips only from the networks' own uploads |
| **radiko** | https://radiko.jp/ [V responds] | Radio streaming platform; mostly limited to listeners in Japan [I]; discovery only |
| **TBS Radio, J-WAVE** | https://www.tbsradio.jp/ [V responds]; J-WAVE (site refused the script today) | Talk and music radio; podcasts of selected shows [I] |

### 3.3 News outlets (for `social-news` and the News feed type)

| Outlet | URL | Notes [I] |
|---|---|---|
| **NHK NEWS WEB EASY** | https://www3.nhk.or.jp/news/easy/ [V responds] | Easy-Japanese news with furigana on every kanji [I]; the model for Okiri's own A2–B1 rewrites; link out, never copy |
| **NHK NEWS WEB** | https://www3.nhk.or.jp/news/ [V responds] | Public broadcaster |
| **Asahi Shimbun, Yomiuri Shimbun, Nikkei** | https://www.asahi.com/, https://www.yomiuri.co.jp/, https://www.nikkei.com/ [V respond] | National dailies across the political spectrum [I]; Nikkei for business |
| **Mainichi Shimbun** | https://mainichi.jp/ (refused the script today, 403) | National daily |
| **Kyodo News, Jiji Press** | https://www.kyodo.co.jp/, https://www.jiji.com/ [V respond] | News agencies; short factual items |

Newspaper text is copyright; Okiri retells stories in its own words at the learner's level and
links to the source, as for every language.

### 3.4 Music scene and artists

**Scene** [I unless a channel was read in §3.1]:
- **Current J-pop and rock:** Official HIGE DANdism [V channel], Kenshi Yonezu [V channel],
  Ado [V channel], YOASOBI, Mrs. GREEN APPLE, Aimyon, King Gnu.
- **Hip-hop:** Creepy Nuts [V channel]; others need the content filter.
- **THE FIRST TAKE** [V channel]: one-take studio performances with clear vocals, good for
  `social-song` if licences allow.
- **Anime songs** are a major motivation for learners [I]; use only the artists' or labels'
  official uploads.
- **Classics with shared weight:** Kyu Sakamoto, Hibari Misora, Southern All Stars, Utada
  Hikaru [I].
- Lyrics are copyright; the two-line caption limit applies.

### 3.5 Podcasts

Learner podcasts read today as YouTube channels: Nihongo con Teppei, YUYUの日本語Podcast, EASY
JAPANESE PODCAST [V S20]. Candidates for B1–C1 [I]: TBS Radio programme podcasts; NHK
radio programmes; conversational and tech podcasts chosen by a native reviewer.

### 3.6 Marketing fit

- **`social-viral`:** English viral clips rendered into natural spoken Japanese, with the
  textbook version beside it and the politeness level named.
- **`social-phrase`:** "how people actually say it": すみません for thanks, ちょっと… as no,
  -てる, the many ways to say I (私, 僕, 俺).
- **`social-song`:** J-pop and official anime songs within licences.
- **`social-news`:** non-political topics by default (science, sport, culture, weather,
  seasons); politics and history never auto-posted.
- **Script hook:** "read hiragana in a week" and kanji stories are strong formats [I].

---

## 4. Speech routing

| Capability | Route (in order) | Evidence |
|---|---|---|
| **Caption ASR** | 1. **YT** manual captions, then automatic. 2. **ElevenLabs Scribe** ("Excellent", ≤ 5% WER; no word spacing for Japanese), verbatim mode for spoken forms. 3. Azure fast or batch transcription `ja-JP`. 4. Open models for the bake-off and fallback: **kotoba-whisper v2.0** and **ReazonSpeech k2 v2** (both Apache-2.0); **anime-whisper** (MIT) for anime-style speech. 5. LLM correction pass for names and kanji choice | YT [V-doc]. Scribe [V S1]. Azure [V S4]. Open models [V S19] |
| **Burned-in captions (telop)** | Variety shows and many YouTube creators put edited, emphatic text on screen instead of caption tracks [I]. Telop text is not a transcript: it is never used as the caption track, only, optionally, as a hint for names and kanji choice in the LLM pass | [I] |
| **Open or own ASR** (bake-off, alignment) | **Omnilingual** `jpn_Jpan` (934.8 training hours, CER 19.2; Apache-2.0): weak here. **MMS-1b-all** `jpn` (CC BY-NC, pre-commercial only). Whisper v2 FLEURS WER 5.3 | Omni [V S5]. MMS [V S6]. Whisper [V-doc] |
| **Live / learner ASR** | **Already `liveTagged`** in `speak.routing.recognisers` [V S8]: Deepgram Nova-3 `multi`, whose code-switching set includes Japanese [V S3]. Per-word tags speed live bridges for en, es, fr, hi and pt learners; zh-Hans learners run as `liveTarget` with LLM span detection (`launch-languages.md` §2.5) | [V S3, S8] |
| **Code-switching** | A loanword said in Japanese sound shape (コンピューター) is Japanese and never flagged; an English-pronounced span is a switch. Learners' English bridges are tagged by Deepgram. Chinese-speaking learners may say a kanji word with its Chinese reading: the LLM span detector labels it "other language" with the Japanese reading offered | [I] |
| **ElevenLabs Agents** (calls and scenarios) | **Not in `agentLanguages`** [V S8]. Test by creating a `ja` agent, as for the other languages. Kiri speaks です/ます to the learner by default and offers casual style when the learner asks; scenario characters use the level their role requires (keigo for shop staff); no exaggerated gendered speech | [V S8]; [I] |
| **TTS** | 1. **ElevenLabs** (Japanese in its model lists, including Multilingual v2); choose native Japanese library voices, tested on pitch accent and readings. 2. **Azure** `ja-JP` Nanami, Keita, Aoi, Daichi, Mayu, Naoki and the HD voices Nanami and Masaru. **Feed reviewed readings to TTS:** for heteronyms and names, send kana (or the vendor's alias or phoneme mechanism) so audio and furigana agree. **Round-trip check:** transcribe each generated clip with Scribe and compare the kana reading with the intended one; mismatches go to review | ElevenLabs [V S2]. Azure [V S4]. Round trip [I] |
| **Pronunciation feedback** | **At launch: Azure pronunciation assessment `ja-JP`** [V S4] as the scorer, because Omnilingual's Japanese is weak (CER 19.2) [V S5]. **Owner's own scorer later:** a Japanese CTC model fine-tuned on Common Voice `ja` (CC0) and FLEURS (CC BY 4.0), aligned at the mora level; ReazonSpeech for training only if counsel confirms Article 30-4 covers it [I]. Scored: long vowels, っ, ん, mora timing, r. Feedback only: pitch accent (F0 contour against the predicted accent line), devoicing | Azure [V S4]; Omni [V S5]; owner decision D8 [V-doc] |
| **Translation** | LLM first; DeepL and Google Translate as cross-checks; JMdict glosses for word taps (CC BY-SA 4.0, attribution in the app's Sources screen as EDRDG requires) | [I]; EDRDG terms [V S11] |

**Bake-off (LX-2), before launch.** 40 real clips from §3 (variety, vlogs, interviews, news,
official anime clips), 40 FLEURS `ja_jp` test sentences, 50 learner attempts from each native
group; systems YT, Scribe, Deepgram `multi` and `ja`, Azure, kotoba-whisper, ReazonSpeech k2,
Omnilingual, MMS. **Scoring:** raw CER, **kana-normalised CER** (both sides converted to
readings by the analyser, so 分かる and わかる are not errors), lemma accuracy after
segmentation, and a spoken-form error rate that counts -てる and -ている as distinct.

---

## 5. LLM quality tier and translation

**Recommendation: tier 2, "frontier writer"** (`launch-languages.md` §2.4), with a re-test.
The tier rule puts a language in tier 1 when the best 2023 LLM was within 5% of the best MT
system on FLORES; for Japanese it was at 0.91 [V-doc: `language-expansion.md` row 10], so the
rule says tier 2. Current models are likely closer [I]; **re-measure in LX-2** and move to
tier 1 if the gap is under 5% and the native rating passes. Tier 2 is not a label: the
language still launches at full level.

**Typical failures to audit for** [I]:
- **politeness drift:** a dialogue sliding between plain and です/ます, or keigo errors
  (doubled keigo, humble forms used for the listener);
- **overuse of あなた and 私は,** and translationese word order;
- kanji for words natives write in kana (事, 出来る, 下さい as an auxiliary), and rare kanji
  above the learner's level;
- wrong counters and number readings;
- **stereotyped gendered speech** (〜わよ, 〜だぜ) in characters;
- textbook dialogue where natives would use contractions, ellipsis and aizuchi;
- **readings:** generated text must never carry LLM-written furigana; readings come from the
  analyser and the review list (§E.2);
- **cultural framing:** history and territorial topics (§6) never auto-generated for
  sharing.

**What tier 2 needs here:** native-written few-shots per content type and per politeness
level; a politeness tag on every generated line, checked by a classifier (ending analysis
through the analyser); a kanji-level check (every kanji in learner text is inside the
learner's set or gets furigana); a second model family cross-checking shared content before it
is cached; a native reviewer pass on a sample in the launch window.

**To measure in LX-2:** a FLORES-200 spot check both ways (`jpn_Jpan`) and a 50-item native
rating of generated spoken dialogue (target ≥ 4 of 5), split by politeness level.

---

## 6. Cultural sensitivity and community partners

**Editorial notes** *(judgement; proposal)*:
- **Japan is not a theme park.** No samurai, ninja, geisha or "weird Japan" framing, no
  mocking of Japanese English ("Engrish") and no exoticising of manners. Etiquette content is
  presented as norms with reasons, not as strangeness.
- **History and territory.** The Second World War, Yasukuni, the "comfort women" issue and
  territorial disputes with China, South Korea and Russia are sensitive for Japanese, Chinese
  and Korean learners alike [I]. Never auto-post them; news on them is shown only from
  reviewed sources and never rewritten by the LLM for sharing.
- **Minorities.** Japan includes Ainu and Ryukyuan peoples, Zainichi Koreans and many
  residents of foreign origin [I]; avoid presenting Japan as ethnically uniform. Burakumin
  discrimination is a topic to keep out of generated content [I].
- **Disasters.** Earthquakes, tsunamis and the 11 March 2011 disaster are part of daily life
  and memory [I]; no disaster content for entertainment, and care around anniversaries.
- **Gender and speech.** First-person words and sentence endings are presented as choices with
  social meaning, not as rules by sex (`first-person-and-speech-styles`); LGBTQ+ learners and
  speakers are addressed respectfully.
- **Anime and manga** are a major reason people learn Japanese [I], but character speech is
  not everyday Japanese; content marks it as fiction style when it differs.

**Other sensitivity notes** [I]:
- **Holidays and seasons:** New Year (shōgatsu) is the main family holiday; Golden Week, Obon
  and the cherry-blossom and autumn-leaf seasons are good content moments.
- **Religion:** Shinto and Buddhist practices are part of everyday customs for many people who
  do not call themselves religious; present them respectfully, without mysticism.
- **Strong language** is mostly a matter of register and pronouns (お前, てめえ); the content
  filter and `strong-language-awareness` (C1) handle it.
- **Rights culture:** Japanese rights holders enforce strictly [I]; Okiri uses only official
  uploads (§3).

**Community partners worth approaching** [I]:
- **The Japan Foundation** (JF Standard, Minna no Can-do, Marugoto) for curriculum alignment.
- **NINJAL** for CSJ and BCCWJ commercial terms and spoken UniDic.
- **EDRDG** (JMdict) and **KanjiVG**: attribution as required, and contributions back.
- **University Japanese programmes** and teachers of Japanese as a foreign language in the
  US, Brazil, India and Europe.
- **Creators:** Nihongo no Mori, Onomappu, Sambon Juku and Nihongo con Teppei as launch
  partners.
- **Heritage communities:** Japanese-American organisations and the Nikkei communities of
  Brazil and Peru, for heritage testers.

---

## 7. Risks, and what full launch needs that does not exist yet

| Risk | Impact | Mitigation |
|---|---|---|
| **Wrong readings** in furigana, TTS or grading | Learners learn wrong words | Analyser readings plus a heteronym and name review list, round-trip TTS check, accuracy target (§E.2, §4) |
| **Kanji load and script drop-off** [I] | Beginners quit before reading | Kana in the first weeks, kanji never a gate, furigana fading per word, tracing only for A1–A2 kanji |
| **Segmenter disagreements** | Inconsistent taps and counts | One lemma policy (Sudachi normalised form), readings aligned by offsets (§E.1) |
| **Frequency resources are restricted** [V S18, S19] | Spoken ranks rely on Okiri's own data | Pool captions and Scribe transcripts first; ask NINJAL for CSJ counts |
| **Weak open ASR in Omnilingual** [V S5] | The owner's own scorer is not ready for Japanese at launch | Azure pronunciation assessment `ja-JP` at launch; own Japanese model later |
| **Politeness errors** in generated content [I] | Socially wrong models | Politeness tags, classifier check, native few-shots, tier 2 |
| **Content rights** (TV, music, anime) [I] | Takedowns, store complaints | Official uploads only; rights check per channel |
| **Licence traps** | Copyleft or non-commercial terms on shipped files | Avoid pykakasi (GPL) and MMS (CC BY-NC); BCCWJ and CSJ only with agreement; KanjiVG-derived files ship under CC BY-SA with attribution |
| **Agents not tested for `ja`** [V S8] | Calls and scenarios unavailable at launch | Create a test agent; Okiri's own turn-based loop as fallback |
| **Han unification** [I] | Chinese glyphs shown to Japanese learners on Chinese-language devices | `ja` language tag on every Japanese text run (§E.5) |
| **Example forms unverified** (every form in the map is [I]) | Errors in core content | Native verification before authoring |

**Full launch needs, and none of these exist yet:**
1. Native reviewers.
2. The reading engine: segmenter, reading table, heteronym and name review list, furigana
   fade and ruby rendering (§E.1–E.2).
3. Script-track tracing data from KanjiVG, kanji sets, fade rules and feed cards (§E.6–E.7).
4. The spoken-form normaliser and the spoken frequency list.
5. Agents test for `ja`; Azure scorer integration; the TTS reading round trip.
6. A curated, reviewed, rights-checked channel, news and podcast allowlist (§3).
7. Content authoring for 239 concepts with verified forms; store listing and social accounts.

---

## 8. Build checklist (in order, with effort)

Effort is in engineer or reviewer days, a rough planning figure [I]. Shared non-Latin pieces
(tracing engine, fade engine, tile UI) are counted once across languages and only their
Japanese data and Japanese-specific parts here.

| # | Step | Effort | Depends on |
|---|---|---|---|
| 1 | **Recruit native reviewers**; verify the map's forms and judgement calls 1–6 | 5–6 days of reviewer time, plus recruiting | — |
| 2 | **Add `ja` to the language config** (device and server): scripts, keyboard guide, IME commit handling, `ja` language tag, fonts, grading flags | 2 days | — |
| 3 | **Segmenter and lemmatiser** (Sudachi plus UniDic, offset alignment) and the spoken-form normaliser | 4–5 days plus 1 day review | 2 |
| 4 | **Reading engine:** readings per word, heteronym and name review list, furigana fade per word wired to mastery, ruby rendering in captions | 6–8 days plus 2 days review | 3 |
| 5 | **Script track:** 16 concepts' feed cards, kana tracing data from KanjiVG, romaji fade | 4–5 days (Japanese data and cards; the shared engine is separate) | 1, 2 |
| 6 | **Kanji sets and kanji cards:** level sets from the combined ranking, 300 traced kanji converted, kanji story cards | 5–6 days | 3, 5 |
| 7 | **Channel, news and podcast allowlist** with rights checks | 3–4 days | 1 |
| 8 | **Caption pipeline:** YT through Supadata, Scribe verbatim fallback, telop policy | 1–2 days | 2 |
| 9 | **First frequency list** (pool plus Scribe transcripts; CSJ counts if licensed) | 3 days | 3, 8 |
| 10 | **LX-2 bake-off** (captions with kana-normalised CER, live ASR, Azure scorer, FLORES) | 3–4 days | 8 |
| 11 | **Agents test** for `ja`; Kiri's Japanese persona with politeness defaults | 1–2 days | 10 |
| 12 | **TTS reading round trip** and voice choice | 2 days | 4, 10 |
| 13 | **Grader:** normalisation (§E.3), particle and conjugation matchers, politeness classifier, kanji-level check | 6–8 days | 3, 4 |
| 14 | **Concept bundle and content:** load the 239-row bundle; author A1–B1 first (169 concepts), then B2–C2 | 20–28 days of authoring plus review | 1, 13 |
| 15 | **Pronunciation card:** Azure `ja-JP` integration, mora and long-vowel scoring, pitch line from UniDic and pyopenjtalk | 3–5 days | 10 |
| 16 | **Marketing:** per-language accounts, first `social-*` items through `social-checks`, store listing | 3–4 days | 7, 11 |
| 17 | **Launch audit:** native review of a sample of every content type; sensitivity rules | 2–3 days | all |

**Rough total:** about 75–100 working days, in parallel tracks [I]. The reading engine (steps
3–4) is the critical path: furigana, TTS input, grading and the frequency list all depend on
it.

---

## 9. Sources (read 8 December 2026)

| Key | Source |
|---|---|
| S1 | ElevenLabs speech-to-text accuracy buckets (Japanese `jpn` in "Excellent", ≤ 5% WER; no word spacing for Japanese): https://elevenlabs.io/docs/capabilities/speech-to-text |
| S2 | ElevenLabs models (Japanese in the model language lists; Multilingual v2's 29 languages include Japanese): https://elevenlabs.io/docs/overview/models |
| S3 | Deepgram models and languages (Nova-3 `multi` and Flux `multi` sets include `ja`; monolingual `ja`): https://developers.deepgram.com/docs/models-languages-overview |
| S4 | Azure Speech language support (`ja-JP` speech to text; voices Nanami, Keita, Aoi, Daichi, Mayu, Naoki, HD Nanami and Masaru; `ja-JP` among the 33 pronunciation-assessment locales): https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support |
| S5 | Omnilingual ASR per-language results (`jpn_Jpan`, 934.8 h, CER 19.2): https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/per_language_results_table_7B_llm_asr.csv ; licence Apache-2.0 [V-doc: `docs/languages/cs.md` S6] |
| S6 | MMS-1b-all (adapter `jpn`, vocabulary of 2,264 kana and kanji symbols computed from `vocabs/jpn.txt`): https://huggingface.co/api/models/facebook/mms-1b-all ; `facebook/mms-tts-jpn` returned HTTP 401 (no public Japanese MMS-TTS model found) |
| S7 | Common Voice language stats (`ja`: 773 h recorded, 391 h validated, 8,035 speakers): https://commonvoice.mozilla.org/api/v1/stats/languages |
| S8 | Okiri `backend/supabase/functions/_shared/config.ts`, `speak.routing` (read only): `recognisers.ja = "liveTagged"`; `agentLanguages` has no `ja` |
| S9 | PyPI metadata: fugashi 1.5.2 (MIT AND BSD-3-Clause), unidic-lite 1.0.8 (MIT), unidic 1.1.0 (MIT), SudachiPy 0.7.0 (Apache-2.0), SudachiDict-core and -full 20261015 (Apache-2.0), pykakasi 2.3.0 (GPL-3.0-or-later), cutlet 0.5.2 (MIT), pyopenjtalk 0.4.1 (MIT), jaconv 0.5.0 (MIT), Janome 0.5.2 (Apache-2.0), ginza 5.3.1 (MIT), mecab-python3 1.0.12 (BSD), wanakana 1.0.1 (MIT), wordfreq 3.1.1 (Apache-2.0; its README: data CC BY-SA 4.0, Japanese from five sources, MeCab tokenisation): https://pypi.org/pypi/<name>/json ; unidic-lite and unidic-py READMEs (UniDic under BSD; code MIT or WTFPL): https://github.com/polm/unidic-lite , https://github.com/polm/unidic-py |
| S10 | UniDic commercial use (modern written UniDic 2.x+ and spoken UniDic 2.2.x+ under GPL 2.0, LGPL 2.1 or modified BSD; commercial use free): https://clrd.ninjal.ac.jp/unidic/commerce_use.html |
| S11 | EDRDG licence (JMdict, KANJIDIC2 and related files under CC BY-SA 4.0; no restriction on commercial use; attribution in an About or Sources menu): https://www.edrdg.org/edrdg/licence.html |
| S12 | KanjiVG COPYING and README (Creative Commons Attribution-ShareAlike 3.0, copyright Ulrich Apel); kana files `kanji/03042.svg` (あ, three stroke paths) and `kanji/030a2.svg` (ア) present: https://github.com/kanjivg/kanjivg |
| S13 | animCJK README (svgsJa 7,368 characters, svgsJaKana 187; Arphic Public License for SVGs, kana optionally LGPL; glyphs differ between Japanese and Chinese): https://github.com/parsimonhi/animCJK |
| S14 | Make Me a Hanzi COPYING (dictionary LGPL 3.0+, graphics Arphic Public License): https://raw.githubusercontent.com/skishore/makemeahanzi/master/COPYING |
| S15 | npm registry: hanzi-writer 3.7.3 (MIT), hanzi-writer-data-jp 0.0.2 (experimental; derived from Make Me a Hanzi and animCJK; separate licence), wanakana 5.3.1 (MIT), kuroshiro 1.2.1 (MIT), kuromoji 0.1.2 (Apache-2.0), kanjivg-js 1.1.5 (MIT): https://registry.npmjs.org/<name> |
| S16 | scriptin/kanji-frequency (CC BY 4.0; Aozora Bunko, Wikipedia, Wikinews; coverage computed today): https://scriptin.github.io/kanji-frequency/ , https://github.com/scriptin/kanji-frequency |
| S17 | Tatoeba Japanese sentences (249,021; kana and kanji frequencies computed today): https://downloads.tatoeba.org/exports/per_language/jpn/jpn_sentences.tsv.bz2 |
| S18 | NINJAL: BCCWJ frequency list (free for research and education): https://clrd.ninjal.ac.jp/bccwj/freq-list.html ; CSJ (paid licence, free online version): https://clrd.ninjal.ac.jp/csj/ |
| S19 | Hugging Face: ReazonSpeech dataset card (35,000+ hours of Japanese TV speech; use only for Article 30-4 of the Japanese Copyright Act): https://huggingface.co/datasets/reazon-research/reazonspeech ; reazonspeech-k2-v2 (Apache-2.0), kotoba-whisper-v2.0 (Apache-2.0), anime-whisper (MIT), FLEURS (CC BY 4.0): https://huggingface.co/api/models/<name> |
| S20 | YouTube channel pages for every channel in §3.1 (name read from the page by script); SudachiDict README (Apache-2.0): https://github.com/WorksApplications/SudachiDict |
| S21 | cutlet README (modified Hepburn, Kunrei, Nihon-shiki; exception list; uses fugashi): https://github.com/polm/cutlet |
| S22 | Agency for Cultural Affairs, Jōyō kanji table (Cabinet notice no. 2, 30 November 2010): https://www.bunka.go.jp/kokugo_nihongo/sisaku/joho/joho/kijun/naikaku/kanji/ ; JF Standard: https://www.jfstandard.jpf.go.jp/ ; news and broadcaster sites in §3.2–3.3 (HTTP 200 except mainichi.jp and j-wave.co.jp, which refused the script) |
| — | Repository: `docs/language-expansion.md` (Japanese row 10), `docs/language-opportunity-research.md`, `docs/launch-languages.md` §2, `docs/lingala-frequency.md`, `docs/vocabulary-frequency-plan.md`, `docs/redesign-pass3-notes.md`, `docs/speaking-engine-design.md`, `docs/curriculum/ja.md`, `docs/languages/ru.md` and `ko.md` (structure) |

**Method.** Downloads (the Omnilingual CSV, the MMS file lists, Common Voice stats, the Azure,
ElevenLabs and Deepgram pages, licence files, PyPI and npm metadata, the kanji-frequency data,
the Tatoeba export, YouTube and news pages) were parsed only, as untrusted data. Nothing in the
repository changed except this file and `docs/curriculum/ja.md`. No ASR or TTS was run and no
credits were spent.
