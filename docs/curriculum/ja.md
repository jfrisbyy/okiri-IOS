# Japanese (ja): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Japanese needs: three
scripts, particles, verb forms, politeness levels, mora timing and pitch accent. It is not a
translation of the French map. Claude drafted it from reference grammars, the Japan Foundation
and NINJAL materials named below, frequencies computed today and general knowledge. No native
speaker or Japanese-language teacher has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the item-by-item
check and a teaching-notes block for every concept are in `docs/curriculum/notes/ja.md`.
AI only: no native speaker reviewed this revision. No id was renamed or removed and nothing
was re-levelled. 239 to 259 concepts.
- **Added (20):** A1 `tsu-fu-and-palatal-consonants` (P1); A2 `te-miru-try` (G8),
  `indefinites-ka-mo` (G9 negative pronouns), `dake-shika-bakari` (G9 scope, G14),
  `hou-ga-ii-advice` (G12), `noun-lists-ya-ka-toka` (G17), `plural-suffixes-tachi` (G2
  number), `o-go-beautifying-prefix` (G29), `annual-events-and-religion-vocab` (V4); B1
  `te-iku-te-kuru` (G8, G15), `compound-verbs` (G8, G22 reciprocal, G26),
  `jibun-reflexive` (G3), `imperative-and-prohibitive-forms` (G11),
  `te-hoshii-and-tagaru` (G12, G4), `counterfactual-and-regret` (G21),
  `wa-ga-contrast-and-focus` (G25; the "returns at B1" promised by `subject-particle-ga`);
  B2 `renyou-chuushi-written-linking` (G24, G30), `ko-so-a-in-discourse` (G28),
  `mimetics-extended` (G26, ideophones); C1 `script-historical-orthography` (S1, G30).
- **Re-described:** `comparison-yori-hou` (adds equality and not as … as, G13);
  `word-building` (adds -さ, -み, -っぽい, -らしい, G26); `te-mo-even-if` (an invented
  clause in the description replaced by a label).
- **Example forms:** about 30 example cells in the level tables that were invented clauses
  or sentences are replaced by labels (endings, particles and patterns), per `can-do.md` §3.

**Resolver revision (9 Dec 2026, session 8).** Applies the accepted findings of two independent
AI reviews; every finding and decision is in `docs/curriculum/reviews/ja.md`. AI only: no
native speaker checked it. No id was renamed or removed. 259 to 267 concepts.
- **Re-levelled B2 to B1** (review A1; JLPT N4–N3 and DBJG Basic material [I]):
  `koto-ni-naru-suru`, `aspect-tokoro`, `uchi-ni-while`, and `zu-ni-and-written-negatives`
  (now the spoken -ないで and -ずに; the written ず、 and ぬ move to
  `renyou-chuushi-written-linking` at B2). Each row says "Re-levelled from B2".
- **Added (8):** A1 `voicing-contrast-ja` (P1); A2 `counters-extended` (G14: 冊, 台, 匹/頭/羽,
  着, 足, 件, 〜目/〜番目, 〜ずつ); B1 `you-to-suru-attempt` (G8), `okage-sei-cause` (G18),
  `additive-dake-de-naku` (G17); B2 `certainty-ni-chigainai` (G12),
  `partial-negation-towa-kagiranai` (G9), `risk-kanenai-osore` (G12).
- **Re-described:** `te-form` (-てから), `time-clauses-toki-mae-ato` (間, 間に),
  `counters-and-numbers` (ぐらい/くらい, ごろ), `object-particle-o` (route and departure を),
  `moraic-n` (all five realisations), `keigo-forms`, `business-keigo` and
  `o-go-beautifying-prefix` (the five classes of the 2007 guidelines),
  `renyou-chuushi-written-linking` (-く、, ず、, ぬ), `te-oku-te-aru` (まま), `te-iku-te-kuru`
  (一方だ), `ba-hodo-and-degree` (わりに), `advanced-formal-patterns` (N1-type inventory);
  source of `script-historical-orthography` corrected to the 1946 and 1949 notices.
- **Prerequisites added** (review B7): `sov-predicate-final` needs `script-hiragana-group-1` and
  `script-particle-spellings`; `greetings-politeness` needs `script-hiragana-group-1`;
  `kanji-set-a1` needs `script-furigana-reading`.
- **Can-do:** `cando.c2.grammar` added to `fine-modification`, `self-repair-and-restructuring`
  and `institutional-and-diplomatic-register` (review B6).
- **Example cells:** about 20 remaining composed clauses replaced by labels; fixed service
  phrases and formulae kept and marked "cited whole".

**Migration to the shared standard (9 Dec 2026, session 8).** The language now has the five
files of `docs/languages/STANDARD.md` §2: this map (with the new `## Completeness checklist`
before the implementation list), `notes/ja.md` (one entry per concept in the standard fields),
`phonology/ja.md` (from the interim notes §3 and the pronunciation entries), `frequency/ja.md`
(from the interim notes §4, licence re-read today) and `reviews/ja.md` (the standard tables). No
id was renamed, removed or re-levelled, and no concept was added: every universal domain already
had a concept or a true `n/a`. The former open items are judgement calls 13–24. AI only: no
native speaker checked the migration.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label. Japanese is in the third non-Latin group, with Chinese
(`redesign-pass3-notes.md`, "Non-Latin languages added"). The speech stack and the engine
work Japanese needs are in `docs/languages/ja.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources;
  "[V, secondary]" means checked through a secondary summary, not the primary text.
- **[V computed]** computed today from a named open dataset (Sources).
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Japanese example form in this file is [I]** unless tagged otherwise, and needs
  verification. Forms are kept minimal: single words, endings, particles and two- to
  four-word chunks. In line with `can-do.md` §3 there are no invented dialogues; particles and
  endings appear as labels.

---

## Dialect, orthography and the politeness decision

**Variety taught: Standard Japanese as spoken in Tokyo** (the common language, 共通語, whose
pronunciation and accent follow educated Tokyo speech) [I]. It is the Japanese of national
news, most dramas, anime and YouTube creators [I]. Okiri teaches the spoken forms natives
actually produce where they differ from the textbook:
- the contractions -てる, -ちゃう, -なきゃ, じゃ and the quoting って (`spoken-contractions`);
- the shortened potential (見れる next to 見られる), accepted in speech and casual writing
  (`potential-form`);
- じゃないです and じゃありません as the spoken negative of です, with ではありません kept for
  formal writing (`copula-desu`);
- dropped particles and subjects in casual speech (`omission-and-particle-dropping`);
- devoiced vowels (`vowel-devoicing`) and the sentence-final particles natives use in nearly
  every sentence (`sentence-final-ne-yo`, `casual-sentence-particles`).

**Concepts natives don't produce are recognition only:**
- **Classical forms** in proverbs, poetry, lyrics and ceremonies
  (`classical-japanese-recognition`, C2).
- **Headline and caption grammar** (`headline-grammar-recognition`, B2): read, never written
  by learners.
- **Regional speech:** Kansai speech from B2 (`kansai-ben-recognition`), other dialects from
  C1 (`regional-dialect-recognition`, `regional-accents`). Shown as varieties with their own
  norms, never as jokes.
- **Exaggerated fiction styles** (anime and manga character speech, 〜だぜ, 〜ですわ):
  recognised under `first-person-and-speech-styles`, never modelled.
- **Strong language and net slang** (`strong-language-awareness`, `net-slang-recognition`).

**Orthography** [I unless tagged]:
- **Kanji:** the Jōyō kanji table (Cabinet notice no. 2 of 30 November 2010) [V], 2,136
  characters [V Jōyō kanji table PDF (本表: 字種2136字), bunka.go.jp, read 2026-12-09; was V, secondary: animCJK README], is the ceiling for kanji the learner is asked to
  produce. Kanji are taught by frequency, word first (§ Kanji frequency plan). Words natives
  usually write in kana (こと, できる, ください as an auxiliary) are written in kana in Okiri's
  own text.
- **Kana:** modern kana usage (現代仮名遣い, 1986), with the particles は, へ and を
  (`script-particle-spellings`).
- **Okurigana** follow the 1973 rules; common variants are accepted in answers.
- **Loanwords** follow the 1991 guidance on writing loanwords in katakana; common variant
  spellings (コンピューター and コンピュータ) are both accepted.
- **Furigana** (kana readings beside kanji) are Okiri's main reading aid; they fade per word
  with mastery (§ Script track).
- **Romanisation:** modified Hepburn, shown only inside the script track and on tap
  (§ Script track). Romaji is never shown over kanji.
- **Direction:** horizontal, left to right, everywhere in the app. Vertical text (columns
  top to bottom, right to left) is read from A2 in manga, novels and signs
  (`script-vertical-text`).

**Politeness levels are taught explicitly** (owner default, `redesign-pass3-notes.md`):
1. **A1:** the learner produces the polite **です/ます style** (丁寧語) by default, meets the
   whole system as a map (`politeness-levels-overview`) and uses fixed phrases as chunks
   (`set-phrases-aisatsu`).
2. **A2:** **plain forms** as grammar (`plain-forms`), needed inside sentences; the
   **casual style heard** in dramas, anime and with friends (`plain-style-recognition`); the
   in-group and out-group logic (`uchi-soto`).
3. **B1:** casual speech produced with friends once invited (`casual-speech-production`);
   **keigo** recognised in shops, announcements and work, and produced in fixed service
   phrases (`keigo-forms`); indirect refusals (`indirectness-and-refusals`).
4. **B2:** keigo produced at work and in business email (`business-keigo`).
5. **C1–C2:** switching levels for effect (`register-switching`) and the social meaning of
   each choice (`social-meaning-of-variation`).

Every generated sentence carries a **politeness tag** (plain, polite, respectful, humble), so
the grader, Kiri and the feed know which level a line is in (`docs/languages/ja.md` §5).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).
**Heritage learners** (Japanese Americans, Nikkei Brazilians and Peruvians, and other
diaspora) often understand casual family speech but lack keigo, reading and kanji. They should
place in through a level check rather than start at A1, with the script track offered as a
fast refresher (judgement call 8).

**Reference descriptions.** Japanese has CEFR-based reference descriptions, unlike Korean:
- **JFS:** the Japan Foundation, *JF Standard for Japanese-Language Education* (2010),
  built on the CEFR, with the "Minna no Can-do" can-do database and the *Marugoto* coursebooks
  (A1–B1) [V: the JF Standard site was read today and names the CEFR as its basis]. Its
  inventories were **not** read in this pass; every "JFS level" in the Source column is my
  placement from knowledge of JF Standard and *Marugoto* [I].
- **Reference Framework:** the Agency for Cultural Affairs' *Reference Framework for
  Japanese Language Education* (日本語教育の参照枠, 2021), a CEFR-based framework for Japan
  [I: the PDF URL tried today returned 404].
- **JLPT** levels N5–N1 as a rough check only: the JLPT has published no official vocabulary
  or kanji lists since the 2010 revision [I]. Whether the JLPT organisers now publish CEFR
  reference levels for JLPT results could not be checked: jlpt.jp served only a maintenance
  page on 9 December 2026 [V: failure only] [I, uncertain]. No placement here relies on a
  JLPT-to-CEFR mapping.
- **DBJG:** Makino and Tsutsui, *A Dictionary of Basic / Intermediate / Advanced Japanese
  Grammar* (The Japan Times); I map Basic to A1–B1, Intermediate to B1–B2 and Advanced to
  C1 *(judgement)* [I].
- **Martin 1975:** Martin, S. E., *A Reference Grammar of Japanese*, Yale [I].
- **Vance 2008:** Vance, T. J., *The Sounds of Japanese*, Cambridge University Press [I].
- **NHK accent dictionary:** *NHK日本語発音アクセント新辞典* (2016) for Tokyo pitch accent
  [I].
- **Agency for Cultural Affairs keigo guidelines** (敬語の指針, 2007), with its five-way
  classification of keigo [I].
- **Frequencies computed today** from open data: kanji frequency in news, Wikipedia and
  literature (scriptin/kanji-frequency, CC BY 4.0 [V]) and kana and kanji frequency in
  Tatoeba's Japanese sentences [V computed].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`); the script track's gate
is separate (see the A1 section).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 34 | 32 | 11 | 2 | 1 | 104 |
| Vocabulary | 17 | 12 | 7 | 8 | 6 | 3 | 53 |
| Pronunciation | 27 | 5 | 2 | 1 | 2 | 2 | 39 |
| Phrasing | 5 | 6 | 11 | 10 | 9 | 7 | 48 |
| Register | 4 | 4 | 4 | 3 | 5 | 3 | 23 |
| **All concepts** | 77 | 61 | 56 | 33 | 24 | 16 | 267 |
| **Counted for level-up** (excluding pronunciation, D8) | 50 | 56 | 54 | 32 | 22 | 14 | 228 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads kana without romaji and about 100 kanji with furigana; introduces self, orders, asks prices and says what they did, in です/ます | Uses the te-form and plain forms, explains and gives reasons; understands casual speech | Independent on familiar topics; favours, passives, hearsay; speaks casually with friends; recognises keigo | Follows news and dramas, argues in written style, uses keigo at work | Fluent: variety-show humour, implication, register switching, dialects recognised | Understands virtually everything, including dialects and classical set phrases; mediates across hierarchy and cultures |
| **Kanji recognised, cumulative** (§ Kanji frequency plan) | ~100 | ~300 | ~650 | ~1,000 | ~1,600 | 2,136 Jōyō + common others |
| **Receptive vocabulary target, cumulative words (planning numbers)** | ~1,000 | ~2,000 | ~3,500 | ~6,000 | ~10,000 | ~15,000+ |
| **Feed media the learner can follow** | Children's songs and shows, learner channels, food and travel clips with strong visuals, all with Japanese captions and furigana | Slow vlogs, cooking, easy interviews, NHK's easy-Japanese news, song lyrics within the two-line limit | Variety shows with captions, YouTube creators, dramas and anime with Japanese subtitles, learner podcasts | TV news, dramas, talk shows, most creators | Fast comedy (manzai), live streams, rap, regional film dialogue | Anything: debates, period dramas, literature readings, wordplay-heavy comedy |

**Total:** 267 concepts (239 before session 8, 259 after the author pass, 267 after the
resolver pass). A1 (77) is the largest level because it carries the script track: 16 A1
`script-` concepts plus `alphabet-and-spelling-aloud`. Without the script track A1 has 60
concepts, close to es (55) and de (55).

**Why the vocabulary targets are higher than French above B1.** Japanese has three lexical
layers (native, Sino-Japanese and loanwords) with frequent synonyms across them, and much B2+
vocabulary is Sino-Japanese compounds that are learnt faster once kanji are known
(`kango-compounds`). The figures are planning numbers (§ Vocabulary targets).

Japanese writes no spaces between words. Tap-to-learn, the frequency list and grading
therefore work on words from a Japanese analyser, never on characters or spaces
(`docs/languages/ja.md` §E).

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** the convenience store, a café, the station and IC transit card, a
delivery app; prices in yen (with 万 as the ten-thousand unit); addressing staff with すみません
and people by family name plus さん.

**The script track** is the first part of A1: 16 `script-` concepts plus
`alphabet-and-spelling-aloud`, described under § Script track below. It is sound first:
every letter is heard before it is seen, and every word in the track is a real
high-frequency word.

- Grammar (24): `sov-predicate-final`, `copula-desu`, `topic-particle-wa`, `subject-particle-ga`, `object-particle-o`, `particles-ni-e`, `particle-de`, `particle-no`, `particles-to-mo`, `particles-kara-made`, `question-particle-ka`, `question-words-ja`, `ko-so-a-do`, `masu-form-present`, `masu-past-and-negative`, `i-adjectives`, `na-adjectives`, `adjectives-before-nouns-ja`, `existence-aru-iru`, `tai-want-to`, `kudasai-requests`, `counters-and-numbers`, `sentence-final-ne-yo`, `omission-and-particle-dropping`.
- Vocabulary (17): `everyday-vocab`, `native-and-sino-numbers`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`, `kanji-set-a1`.
- Pronunciation (27): `script-writing-system`, `script-hiragana-group-1`, `script-hiragana-group-2`, `script-dakuten-handakuten`, `script-small-kana-yoon`, `script-sokuon-and-long-vowels`, `script-particle-spellings`, `script-hiragana-confusables`, `script-katakana-core`, `script-katakana-rest-and-extended`, `script-katakana-confusables`, `script-kanji-basics`, `script-stroke-order-basics`, `script-furigana-reading`, `script-japanese-input`, `script-kana-reading-fluency`, `alphabet-and-spelling-aloud`, `japanese-five-vowels`, `mora-timing`, `vowel-length-contrast`, `geminate-consonants`, `japanese-r-flap`, `vowel-devoicing`, `pitch-accent-awareness`, `question-intonation`, `tsu-fu-and-palatal-consonants`, `voicing-contrast-ja`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `politeness-levels-overview`, `names-and-san`, `set-phrases-aisatsu`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `sov-predicate-final` | grammar | The verb, adjective or noun plus copula comes last; the phrases before it are marked by particles and can move; subjects and objects the listener already knows are left out | N は N を V-ます (particle and predicate order, as labels) [I] | `script-hiragana-group-1`, `script-particle-spellings` | JFS A1 [I]; Martin 1975 [I] |
| `copula-desu` | grammar | Noun plus です for is; じゃないです and じゃありません in speech, ではありません in formal writing, for is not; でした for was; the copula disappears in casual speech | N です, N じゃないです, N でした [I] | `sov-predicate-final` | JFS A1 [I]; DBJG Basic [I] |
| `topic-particle-wa` | grammar | Marks what the sentence is about, introduces yourself and changes or contrasts the topic; written は and said wa | 私は [I] | `sov-predicate-final` | JFS A1 [I]; DBJG Basic [I] |
| `subject-particle-ga` | grammar | Marks the subject for new information, question words as subjects and the subject of ある, いる, 好き and 分かる; the wa and ga choice starts here and returns at B1 | 誰が, 猫が [I] | `topic-particle-wa` | JFS A1 [I]; DBJG Basic [I] |
| `object-particle-o` | grammar | Marks the direct object; written を and said o; often dropped in casual speech; を also marks the route of motion (N を歩く, N を渡る) and the place left (N を出る, N を降りる), contrasted with から; route and departure recognised at A1 and produced from A2 in travel tasks | N を; N を出る, N を降りる (labels) [I] | `sov-predicate-final` | JFS A1 [I] |
| `particles-ni-e` | grammar | に for where you go, where something is and clock times and dates; へ (said e) for direction; words like 今日 and 明日 take no particle | 駅に, 三時に [I] | `sov-predicate-final` | JFS A1 [I]; DBJG Basic [I] |
| `particle-de` | grammar | で for where an action happens and for by means of; the ni against de choice | 家で, バスで [I] | `particles-ni-e` | JFS A1 [I] |
| `particle-no` | grammar | の between nouns for possession, origin and description, and の standing in for a noun already known | 私の本, 日本の車 [I] | `sov-predicate-final` | JFS A1 [I] |
| `particles-to-mo` | grammar | と joins a complete list of nouns and means with; も replaces は, が or を for also and too | 友達と, 私も [I] | `topic-particle-wa` | JFS A1 [I] |
| `particles-kara-made` | grammar | From and until for times and places, as in opening hours and journeys | N から N まで (labels) [I] | `particles-ni-e` | JFS A1 [I] |
| `question-particle-ka` | grammar | か at the end of a polite sentence makes a question, with no change of word order; in casual speech a rise alone does it | 〜ですか, 〜ますか [I] | `copula-desu` | JFS A1 [I] |
| `question-words-ja` | grammar | 何 (なに and なん), 誰, どこ, いつ, どう, どうして and the spoken なんで, いくら and いくつ, placed where the answer would go | 何, いくら, どこ [I] | `question-particle-ka` | JFS A1 [I] |
| `ko-so-a-do` | grammar | The three-way demonstrative series (near me, near you, away from both) for things, places and directions, with the question form | これ, ここ, あそこ [I] | `sov-predicate-final` | JFS A1 [I]; DBJG Basic [I] |
| `masu-form-present` | grammar | The polite non-past -ます for habits, plans and the future, learnt per verb before the verb groups are taught at A2 | 行きます, 食べます [I] | `sov-predicate-final` | JFS A1 [I] |
| `masu-past-and-negative` | grammar | -ました, -ません and -ませんでした; enough to say and post what you did | 行きました, 行きません [I] | `masu-form-present` | JFS A1 [I] |
| `i-adjectives` | grammar | Adjectives ending in -い conjugate themselves: -くない for not and -かった for past, with です added for politeness; いい becomes よくない | 高い, 高くない, 高かった [I] | `copula-desu` | JFS A1 [I]; DBJG Basic [I] |
| `na-adjectives` | grammar | Adjectives that take な before a noun and conjugate through the copula; 好き and 嫌い are among them | 静か, 好き (+ です, + な) [I] | `copula-desu` | JFS A1 [I] |
| `adjectives-before-nouns-ja` | grammar | An i-adjective goes straight before the noun, a na-adjective takes な and a noun takes の | 高い本, 静かな部屋 [I] | `i-adjectives`, ` na-adjectives` | JFS A1 [I] |
| `existence-aru-iru` | grammar | ある for things and いる for people and animals, with location marked by に; possession with ある | N がいます, N があります [I] | `subject-particle-ga`, ` masu-form-present` | JFS A1 [I] |
| `tai-want-to` | grammar | The masu stem plus -たい for what you want to do, -たいです in polite speech; ほしい for wanting a thing | -たい, -たいです, ほしい [I] | `masu-form-present` | JFS A1 [I] |
| `kudasai-requests` | grammar | Noun plus をください to ask for something, and a few fixed -てください chunks (wait a moment, please say it again) before the te-form is taught | N をください; ちょっと待ってください (fixed service phrase, cited whole) [I] | `object-particle-o` | JFS A1 [I] |
| `counters-and-numbers` | grammar | Counters for things, people, flat things, long things, cups, floors and age, with the sound changes of the most frequent ones; the number goes after the noun and particle; ぐらい or くらい for about an amount and ごろ for about a point in time | 一つ, 一人, 二人, 一本; 〜ぐらい, 〜ごろ [I] | `native-and-sino-numbers` | JFS A1 [I] |
| `sentence-final-ne-yo` | grammar | ね asks for or assumes agreement, よ gives information the listener lacks; heard in almost every spoken sentence | 〜ね, 〜よ, 〜よね [I] | `copula-desu` | JFS A1 [I]; spoken-corpus frequency (judgement) |
| `omission-and-particle-dropping` | grammar | Natives leave out known subjects and objects, and drop は, が and を in casual speech; learners hear it from day one and the grader accepts it in casual tasks | dropped は, が, を; dropped subject (labels) [I] | `topic-particle-wa`, ` object-particle-o` | Spoken-corpus frequency (judgement) [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, from the spoken frequency list | — | — | CEFR; frequency list (§ Vocabulary targets) |
| `native-and-sino-numbers` | vocabulary | Sino-Japanese numbers (いち, に, さん) for money, time, dates and most counters; native numbers (ひとつ, ふたつ) to ten for things; four and seven have two readings each | いち/ひとつ, よん/し [I] | — | JFS A1 [I] |
| `numbers-time` | vocabulary | Prices in yen with 万 as the ten-thousand unit, telling the time (分 read ふん or ぷん), and the year, month and day order | 千円, 一万円, 三時半 [I] | `native-and-sino-numbers` | JFS A1 [I] |
| `family-vocab` | vocabulary | Two sets of family words: plain ones for your own family when talking to outsiders (母, 父) and polite ones for other families and for addressing your own (お母さん) | 母/お母さん [I] | — | JFS A1 [I] |
| `food-drink-vocab` | vocabulary | Common dishes, drinks and meals, convenience-store food and restaurant words | ご飯, お茶, 水 [I] | — | JFS A1 [I] |
| `home-vocab` | vocabulary | Rooms, furniture and everyday objects, the entrance where shoes come off, and Western-style and tatami rooms | 部屋, 玄関 [I] | — | JFS A1 [I] |
| `colors-vocab` | vocabulary | Colour words: the few that are i-adjectives (赤い, 青い) and the many that are nouns used with の | 赤い, 緑の [I] | `adjectives-before-nouns-ja` | JFS A1 [I] |
| `body-vocab` | vocabulary | Body parts, and saying where it hurts | 頭, お腹 [I] | — | JFS A1 [I] |
| `clothing-vocab` | vocabulary | Clothes and the different verbs for wearing by body part (着る, はく, かぶる) | 着る, はく [I] | — | JFS A1 [I] |
| `weather-vocab` | vocabulary | Weather, temperature and the four seasons, including the rainy season | 暑い, 雨 [I] | — | JFS A1 [I] |
| `places-town-vocab` | vocabulary | The convenience store, the station and its exits, shops, the hospital and their signs | 駅, コンビニ [I] | — | JFS A1 [I] |
| `directions-vocab` | vocabulary | Right, left, front, behind, next to and straight on, with position nouns joined by の and に | 右, 前, 隣 [I] | `places-town-vocab`, ` particles-ni-e` | JFS A1 [I] |
| `jobs-vocab` | vocabulary | Common jobs, and the habit of addressing people by role (先生, 店員さん) | 会社員, 先生 [I] | — | JFS A1 [I] |
| `days-months-seasons` | vocabulary | Days of the week, months as numbers plus 月 (with 四月 and 九月 read しがつ and くがつ), and the irregular day readings (一日, 二日, 二十日) | 月曜日, ついたち [I] | `numbers-time` | JFS A1 [I] |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | 大きい, 小さい [I] | `i-adjectives` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, including the する family that turns nouns into verbs | 行く, する, 勉強する [I] | `masu-form-present` | CEFR; frequency list |
| `kanji-set-a1` | vocabulary | About 100 kanji chosen by frequency in speech and news plus the numbers and weekdays, recognised in their A1 words with furigana fading per word; about 80 of them traced | 日, 人, 行, 見 [V computed: each in the top 50 of both rankings] | `script-kanji-basics`, `script-furigana-reading` | § Kanji frequency plan [V computed] |
| `script-writing-system` | pronunciation | Three scripts in one sentence: hiragana for grammar and native words, katakana for loanwords and emphasis, kanji for most content words; no spaces between words; horizontal left to right on screens, vertical right to left in books and manga | hiragana は, を; katakana コーヒー; kanji 私 (labels) [I] | — | Writing-system descriptions [I] |
| `script-hiragana-group-1` | pronunciation | い は の た に な て し を る か と す ま こ う れ ん ら く: the most frequent letters in running text, which spell the particles and the です and ます endings; taught sound first, one mora per letter | です, ます, の [I] | `script-writing-system` | Kana frequency [V computed, Tatoeba] |
| `script-hiragana-group-2` | pronunciation | も よ あ り そ き さ け ち つ お え せ わ め ろ や み ね ほ へ む ひ ふ ゆ ぬ, completing the 46 basic letters; the kana table is shown as a map once every letter is known | あめ, さかな [I] | `script-hiragana-group-1` | Kana frequency [V computed, Tatoeba] |
| `script-dakuten-handakuten` | pronunciation | Two dots voice a consonant (か to が, さ to ざ, た to だ, は to ば) and the small circle turns the は row into ぱ; じ and ぢ, ず and づ sound alike | が, だ, ぱ [I] | `script-hiragana-group-1` | Gendai kanazukai (1986) [I] |
| `script-small-kana-yoon` | pronunciation | A small ゃ, ゅ or ょ after an i-row letter makes one mora (きゃ, しゅ, ちょ); size matters, since full-size きや is two morae | きょう, しゃしん [I] | `script-hiragana-group-2` | Gendai kanazukai (1986) [I] |
| `script-sokuon-and-long-vowels` | pronunciation | Small っ marks a held consonant worth one beat; long vowels are spelled with a vowel letter (おかあさん, おとうさん, せんせい with a long e); both change meaning | きって, おばあさん [I] | `script-hiragana-group-2`, ` mora-timing` | Gendai kanazukai (1986) [I] |
| `script-particle-spellings` | pronunciation | The particles are spelled は, へ and を but said wa, e and o; everywhere else the letters keep their usual sounds | こんにちは [I] | `script-hiragana-group-1` | Gendai kanazukai (1986) [I] |
| `script-hiragana-confusables` | pronunciation | Minimal-pair reading for the look-alike sets さ/ち/き, ぬ/め, ね/れ/わ, る/ろ, は/ほ, い/り, こ/に/た and う/つ, and small against full-size や ゆ よ つ | ぬ/め, る/ろ [I] | `script-hiragana-group-2`, ` script-dakuten-handakuten` | Confusability sets (judgement) |
| `script-katakana-core` | pronunciation | The katakana of the most frequent loanwords first (ア イ ク コ シ ス タ テ ト ニ フ マ ラ リ ル レ ロ ン), with the long-vowel bar and small ッ, always read in real words | コーヒー, テレビ [I] | `script-hiragana-group-2` | Kana frequency [V computed, Tatoeba, name bias removed] |
| `script-katakana-rest-and-extended` | pronunciation | The remaining katakana, the combinations used only for foreign sounds (ティ, ファ, ウィ, ヴ), and katakana for emphasis and sound words | パーティー, ファン [I] | `script-katakana-core`, ` script-small-kana-yoon` | Gairaigo no hyōki (1991) [I] |
| `script-katakana-confusables` | pronunciation | シ/ツ and ソ/ン (decided by stroke direction), ク/ケ/タ, ワ/ウ/フ, ス/ヌ, チ/テ, ユ/コ, ア/マ and ノ/メ, and the katakana-hiragana pairs カ/か, リ/り and ヘ/へ | シ/ツ, ソ/ン [I] | `script-katakana-rest-and-extended` | Confusability sets (judgement) |
| `script-kanji-basics` | pronunciation | A kanji carries a meaning and one or more readings: on readings (from Chinese, mostly in compounds) and kun readings (native words, often with kana endings, okurigana); recurring components hint at meaning | 日 (ひ, にち), 山 [I] | `script-writing-system` | Jōyō kanji table (2010) [V]; Okurigana rules (1973) [I] |
| `script-stroke-order-basics` | pronunciation | The school stroke-order rules (top to bottom, left to right, horizontal before a crossing vertical, centre before sides), the three stroke endings (stop, hook, sweep) and stroke counts, practised by finger tracing | 十, 口, 人 [I] | `script-kanji-basics`, ` script-hiragana-group-1` | KanjiVG stroke data [V]; MEXT stroke-order guide (1958) [I] |
| `script-furigana-reading` | pronunciation | Small kana beside a kanji word show its reading in that word; the same kanji reads differently in different words, so furigana belongs to the word, not the character | 今日 (きょう) [I] | `script-kanji-basics`, ` script-hiragana-group-2` | Okiri reading-aid policy (judgement) |
| `script-japanese-input` | pronunciation | Romaji input that becomes kana as you type, the 12-key flick keyboard, and choosing the right kanji from the conversion candidates; nn for ん and a doubled consonant for っ | konnnichiha → こんにちは [I] | `script-hiragana-group-2` | iOS Japanese keyboards [I] |
| `script-kana-reading-fluency` | pronunciation | Reading whole words, signs, menus and captions in kana at speed with no romaji; the checkpoint where romaji switches off by default | — | `script-hiragana-confusables`, ` script-katakana-confusables`, ` script-small-kana-yoon`, ` script-sokuon-and-long-vowels`, ` script-particle-spellings` | Okiri script gate (judgement) |
| `alphabet-and-spelling-aloud` | pronunciation | The gojūon order used in dictionaries and lists, writing your own name in katakana as natives would, and the furigana line on forms | スミス, アンナ [I] | `script-katakana-core` | Gendai kanazukai [I]; Gairaigo no hyōki [I] |
| `japanese-five-vowels` | pronunciation | Five pure vowels with no glides; う is said with unrounded lips; unstressed vowels are never reduced to a schwa | あ い う え お [I] | — | Vance 2008 [I] |
| `mora-timing` | pronunciation | Speech is timed in morae: each kana, the second half of a long vowel, small っ and ん each take one beat; this rhythm carries more meaning than any single sound | に・ほ・ん (3), と・う・きょ・う (4) [I] | `japanese-five-vowels` | Vance 2008 [I] |
| `vowel-length-contrast` | pronunciation | Long and short vowels make different words; English speakers shorten long vowels and lengthen stressed short ones | おばさん/おばあさん [I] | `mora-timing` | Vance 2008 [I] |
| `geminate-consonants` | pronunciation | A held consonant (small っ) takes a full beat and changes the word | きて/きって [I] | `mora-timing` | Vance 2008 [I] |
| `japanese-r-flap` | pronunciation | One liquid, a light flap somewhere between English r, l and d; any of them is understood, the flap is the target | りんご [I] | `japanese-five-vowels` | Vance 2008 [I] |
| `vowel-devoicing` | pronunciation | In Tokyo speech i and u go voiceless between voiceless consonants and at the end of です and ます, so natives say something close to des and mas | です, すき [I] | `japanese-five-vowels` | Vance 2008 [I] |
| `pitch-accent-awareness` | pronunciation | Tokyo Japanese marks words with high and low pitch, not stress; a few word pairs differ only by pitch; heard and recognised at A1, practised from A2 | はし (箸/橋) [I] | `mora-timing` | NHK accent dictionary (2016) [I] |
| `question-intonation` | pronunciation | A polite question with か may rise or stay level; a casual question without か rises at the end, and that rise is the only question marker | 行く? [I] | `question-particle-ka` | Vance 2008 [I] |
| `introducing-yourself` | phrasing | Name (family name first when introducing yourself in Japanese settings), country, job and studies, with はじめまして and よろしくお願いします to open and close | — | `copula-desu`, ` topic-particle-wa`, ` greetings-politeness` | CEFR (shared id); JFS A1 [I] |
| `likes-and-dislikes` | phrasing | 好き and 嫌い with が, 大好き, and 苦手 as the softer way to say you dislike something | — | `na-adjectives`, ` subject-particle-ga` | CEFR (shared id) |
| `everyday-transactions` | phrasing | Ordering, buying at a convenience store, asking the price and paying, and recognising the cashier's set questions about bags, heating and points cards | — | `numbers-time`, ` kudasai-requests`, ` question-words-ja` | CEFR (shared id) |
| `simple-online-posts` | phrasing | A short post about what you did or liked, a reaction to a post, and a sign-up form with family name first and a furigana field | — | `masu-past-and-negative`, ` likes-and-dislikes` | CEFR (shared id) |
| `relaying-simple-information` | phrasing | Passing on a time, price, place or name taken from a sign, a message or another person | — | `numbers-time`, ` existence-aru-iru` | CEFR (shared id) |
| `greetings-politeness` | register | Greetings by time of day, すみません for excuse me, sorry and thanks, ありがとうございます, apologies, leave-taking and bowing | おはようございます, すみません [I] | `script-hiragana-group-1` | JFS A1 [I] |
| `politeness-levels-overview` | register | Verb endings change with the listener: the polite です and ます style for strangers, staff, teachers and anyone older (the learner's default), the plain style with friends and family, and respectful or humble keigo from staff and announcements; the learner produces です and ます and hears all three | 行きます / 行く / いらっしゃいます [I] | `masu-form-present`, ` copula-desu` | DBJG Basic [I]; Martin 1975 [I] |
| `names-and-san` | register | Family name plus さん for most adults, 先生 for teachers and doctors, くん and ちゃん recognised; あなた avoided with people you know, because the name or title replaces you | 田中さん, 先生 [I] | `greetings-politeness` | JFS A1 [I] |
| `set-phrases-aisatsu` | register | Fixed phrases used as chunks: よろしくお願いします, お疲れ様です, いただきます, ごちそうさまでした, いってきます and ただいま, and the shop greeting いらっしゃいませ (heard, not answered) | いただきます, お疲れ様です [I] | `greetings-politeness` | JFS A1 [I] |
| `tsu-fu-and-palatal-consonants` | pronunciation | つ is ts before u, ふ is blown with both lips and no teeth, し and ち are palatal, and ひ is palatal before i; the syllables learners most often replace with sounds from their own language | つ, ふ, し, ち, ひ [I] | `japanese-five-vowels`, `script-hiragana-group-1` | Vance 2008 [I] |
| `voicing-contrast-ja` | pronunciation | Voiced against voiceless consonants (か/が, た/だ, ぱ/ば, さ/ざ): word-initial voiceless stops are only lightly aspirated and voiced stops are fully voiced; the word-initial affricated ざ row and the nasal [ŋ] for が of older Tokyo speech are recognised, not required | か/が, た/だ, ぱ/ば (family voiceless/voiced) [I] | `japanese-five-vowels` | Vance 2008 [I] |

**Placement.**
- **Script track first, then the rest of A1 interleaved** *(judgement)*. Kana can be read
  after one to two weeks of short daily practice [I]; Okiri teaches hiragana through the feed's
  script cards in the first days and unlocks the rest of A1 as letters are proved, with
  katakana following. Kanji start inside A1 (`script-kanji-basics`, `kanji-set-a1`) but are
  never a gate: furigana carry every kanji word until it is proved. Grammar starts after the
  first hiragana group and the particle spellings (`sov-predicate-final` depends on them);
  until a word's kana are proved, lesson text shows a romaji line under it, as feed captions
  do (§ Reading aids, romaji rule 2).
- **The script gate** *(judgement)*: script concepts are filed as pronunciation, so D8 keeps
  them out of the level-up count, but A1 cannot be completed until `script-kana-reading-fluency`
  is proved. This is an engine rule, not a new category (judgement call 1). `kanji-set-a1` is
  vocabulary and counts for level-up normally.
- **です/ます only for production at A1.** Present, past and negative are all at A1 in the
  polite style, because "what I did" is an A1 can-do and JF Standard's A1 works in the polite
  style [I]. The verb groups and the te-form wait for A2; a few -てください chunks are learnt as
  wholes (`kudasai-requests`).
- `omission-and-particle-dropping` is A1 because natives drop subjects and casual particles
  in almost every sentence the feed plays [I]. It is taught for listening and accepted in
  casual production.
- `counters-and-numbers` needs `native-and-sino-numbers`; numbers with counters and their
  sound changes are the classic A1 hurdle [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (34): `verb-groups-dictionary-form`, `te-form`, `te-requests-permission`, `te-iru`, `plain-forms`, `spoken-contractions`, `potential-form`, `obligation-nakereba`, `kara-node-reason`, `kedo-ga-but`, `conditionals-tara-to`, `volitional-and-invitations`, `giving-receiving-objects`, `noun-modifying-clauses`, `nominaliser-no-koto`, `experience-ta-koto-ga-aru`, `comparison-yori-hou`, `time-clauses-toki-mae-ato`, `n-desu-explanatory`, `to-omou-thinking`, `quotation-to-iu-tte`, `tari-tari-lists`, `sugiru-yasui-nikui`, `deshou-probability`, `purpose-ni-iku`, `adverbs-and-naru`, `te-miru-try`, `indefinites-ka-mo`, `dake-shika-bakari`, `hou-ga-ii-advice`, `noun-lists-ya-ka-toka`, `plural-suffixes-tachi`, `o-go-beautifying-prefix`, `counters-extended`.
- Vocabulary (12): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `loanwords-and-wasei-eigo`, `onomatopoeia-everyday`, `kanji-set-a2`, `annual-events-and-religion-vocab`.
- Pronunciation (5): `pitch-accent-tokyo`, `moraic-n`, `phrase-intonation-ja`, `compound-sound-changes`, `script-vertical-text`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `aizuchi-backchannel`.
- Register (4): `polite-requests`, `informal-messages`, `plain-style-recognition`, `uchi-soto`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `verb-groups-dictionary-form` | grammar | Ichidan (-る) verbs, godan (-う) verbs and the irregular する and 来る; deriving the dictionary form from the masu form; the group decides every later form | 食べる, 飲む, する [I] | `masu-form-present` | JFS A2 [I]; DBJG Basic [I] |
| `te-form` | grammar | Formation by group with the godan sound changes (って, んで, いて, いで, して) and 行って as the exception; joining actions in sequence, and -てから for after doing (one action strictly before the next) | -て, -で, -てから; 行って (exception) [I] | `verb-groups-dictionary-form` | JFS A2 [I]; DBJG Basic [I] |
| `te-requests-permission` | grammar | -てください, -てもいいですか, -てはいけません (spoken -ちゃだめ recognised) and -ないでください | -てもいいですか, -てはいけません, -ないでください [I] | `te-form` | JFS A2 [I] |
| `te-iru` | grammar | An action in progress, a habit, and a resulting state (結婚している, 知っている); said -てる in almost all speech | 食べてる, 知ってる [I] | `te-form` | JFS A2 [I]; DBJG Basic [I] |
| `plain-forms` | grammar | The plain non-past, negative, past and past negative of verbs, adjectives and the copula だ; needed inside sentences and for casual speech | 行かない, 行った, 行かなかった [I] | `verb-groups-dictionary-form`, ` te-form` | JFS A2 [I]; DBJG Basic [I] |
| `spoken-contractions` | grammar | The contractions natives use constantly: -てる, -ちゃう and -じゃう, -なきゃ and -なくちゃ, じゃ for では, って for と and for は; taught for listening and produced in casual tasks | 食べちゃった, 行かなきゃ [I] | `te-iru`, ` plain-forms` | Spoken-corpus frequency (judgement) [I] |
| `potential-form` | grammar | -える for godan verbs, -られる for ichidan verbs and the shortened -れる natives use (見れる), できる for する and for skills; the shortened form is accepted in speech and casual writing | 飲める, 見られる/見れる [I] | `verb-groups-dictionary-form` | JFS A2 [I]; Agency for Cultural Affairs opinion surveys on ら-dropping [I] |
| `obligation-nakereba` | grammar | -なければなりません in writing and formal speech, -なきゃ and -ないと in speech, and -なくてもいい for need not | 行かなきゃ, 行かないと [I] | `plain-forms` | JFS A2 [I] |
| `kara-node-reason` | grammar | から for reasons in speech, ので as the softer and more polite choice, and the sentence-final から | 〜から, 〜ので (labels) [I] | `plain-forms` | JFS A2 [I] |
| `kedo-ga-but` | grammar | けど in speech, が in polite and written style, and the trailing けど that softens a request or a refusal | 〜けど, 〜が (labels) [I] | `plain-forms` | JFS A2 [I] |
| `conditionals-tara-to` | grammar | -たら for if and when (the most frequent conditional in speech) and と for automatic results and directions | -たら, -と [I] | `plain-forms` | JFS A2 [I]; DBJG Basic [I] |
| `volitional-and-invitations` | grammar | -ませんか to invite, -ましょう to suggest or agree, and the plain volitional (行こう) with friends | 行きませんか, 行こう [I] | `masu-form-present`, ` plain-forms` | JFS A2 [I] |
| `giving-receiving-objects` | grammar | Three verbs chosen by direction: あげる away from the speaker, くれる toward the speaker's side, もらう for receiving; who counts as the speaker's side decides | くれました, もらいました [I] | `particles-ni-e`, ` masu-form-present` | JFS A2 [I]; DBJG Basic [I] |
| `noun-modifying-clauses` | grammar | A plain-form clause goes before the noun it describes, with no relative pronoun; が may become の inside it | V-た + N, V-る + N (labels) [I] | `plain-forms`, ` adjectives-before-nouns-ja` | JFS A2 [I] |
| `nominaliser-no-koto` | grammar | の and こと turn a clause into a noun: likes and skills (〜のが好き), hobbies (〜ことです) | V-のが好き, V-ことです (labels) [I] | `plain-forms` | JFS A2 [I] |
| `experience-ta-koto-ga-aru` | grammar | Talking about past experiences | -たことがある [I] | `nominaliser-no-koto` | JFS A2 [I] |
| `comparison-yori-hou` | grammar | A は B より, B のほうが, どちら and 一番 for comparisons of two and of many; 同じ, 同じぐらい and ほど with a negative for equality and not as … as | A は B より, B のほうが, 一番 [I] | `i-adjectives` | JFS A2 [I] |
| `time-clauses-toki-mae-ato` | grammar | とき, 前に and 後で with the verb forms each one takes, and 間 and 間に for throughout a period and at some point during it | V-る前に, V-た後で, 〜とき, 〜間に (labels) [I] | `plain-forms` | JFS A2 [I] |
| `n-desu-explanatory` | grammar | The explanatory んです and the spoken の? for asking for and giving reasons and background; very frequent in speech and easy to overuse | 〜んです, 〜の? [I] | `plain-forms` | JFS A2 [I]; DBJG Basic [I] |
| `to-omou-thinking` | grammar | Opinions and plans with と思います and と思っています; softening a statement | 〜と思います, 〜と思っています [I] | `plain-forms` | JFS A2 [I] |
| `quotation-to-iu-tte` | grammar | Direct and indirect quotation with と言う, the spoken って, and という for called | 〜と言う, 〜って, 〜という [I] | `plain-forms` | JFS A2 [I] |
| `tari-tari-lists` | grammar | Listing example actions, as in what you do at weekends | V-たり V-たりする (label) [I] | `plain-forms` | JFS A2 [I] |
| `sugiru-yasui-nikui` | grammar | The masu stem plus すぎる, やすい and にくい | 食べすぎた, 読みやすい [I] | `masu-form-present`, ` i-adjectives` | JFS A2 [I] |
| `deshou-probability` | grammar | Probability and seeking agreement with でしょう, the spoken でしょ and the plain だろう | 〜でしょう, 〜でしょ, 〜だろう [I] | `plain-forms` | JFS A2 [I] |
| `purpose-ni-iku` | grammar | The masu stem plus に行く or に来る for going somewhere to do something | V-stem に行く, V-stem に来る (labels) [I] | `particles-ni-e`, ` masu-form-present` | JFS A2 [I] |
| `adverbs-and-naru` | grammar | Adverbs from adjectives (-く and -に) and なる for becoming | 早く, 静かに; A-くなる, Na-になる (labels) [I] | `i-adjectives`, ` na-adjectives` | JFS A2 [I] |
| `shopping-money-vocab` | vocabulary | Prices, sizes, payment by card, IC card and QR code, tax-included prices and receipts | 税込, お会計 [I] | `numbers-time` | CEFR (shared id) |
| `travel-transport-vocab` | vocabulary | Trains, lines, transfers, express and local services, IC cards, platforms and exits | 乗り換え, 各駅停車 [I] | `places-town-vocab` | CEFR (shared id) |
| `health-vocab` | vocabulary | Symptoms, the clinic and the pharmacy, and the insurance card | 熱, 薬 [I] | `body-vocab` | CEFR (shared id) |
| `daily-routine-vocab` | vocabulary | Routine verbs and times, commuting and household chores | 起きる, 通勤 [I] | `common-verbs` | CEFR (shared id) |
| `leisure-sports-vocab` | vocabulary | Hobbies, sports, karaoke, games, anime and going out | 趣味, 野球 [I] | `common-verbs` | CEFR (shared id) |
| `describing-people` | vocabulary | Appearance and character, with the body-part patterns (背が高い, 髪が長い) | 背が高い [I] | `common-adjectives` | CEFR (shared id) |
| `feelings-vocab` | vocabulary | Emotions and states (嬉しい, 寂しい, 疲れた) and the rule that others' feelings take がる or そう | 嬉しい, 疲れた [I] | `common-adjectives` | CEFR (shared id) |
| `nature-and-animals-vocab` | vocabulary | Landscape, seasons in nature (cherry blossom, autumn leaves) and animals | 桜, 紅葉 [I] | `weather-vocab` | CEFR (shared id) |
| `loanwords-and-wasei-eigo` | vocabulary | Katakana loanwords with Japanese sound shapes and meanings, shortened forms (スマホ, パソコン, コンビニ) and Japan-made English (サラリーマン) | スマホ, コンビニ [I] | `script-katakana-rest-and-extended` | Gairaigo no hyōki (1991) [I] |
| `onomatopoeia-everyday` | vocabulary | The frequent sound-symbolic words of daily speech for sounds, manner and feelings (ドキドキ, ペラペラ, ゆっくり), often with する | ドキドキする, ペラペラ [I] | `everyday-vocab` | Onomatopoeia dictionaries [I] |
| `kanji-set-a2` | vocabulary | About 200 more kanji, to about 300, chosen word first from the A2 frequency band; recognised with furigana fading per word, the most frequent 200 traced | 駅, 電, 食 [I] | `kanji-set-a1` | § Kanji frequency plan [V computed] |
| `pitch-accent-tokyo` | pronunciation | The four word patterns (flat, head-high, middle-high, tail-high), the rule that the first two morae differ in pitch, and the accent line Okiri shows on tap; practised, scored only as feedback | あめ (雨/飴) [I] | `pitch-accent-awareness` | NHK accent dictionary (2016) [I]; Vance 2008 [I] |
| `moraic-n` | pronunciation | ん takes a full beat and changes sound with what follows: [m] before p, b and m; [n] before t, d, n, r and z; [ŋ] before k and g; a nasalised vowel or glide before vowels, s, h, y and w; and uvular [ɴ] at the end of an utterance, where learners substitute an alveolar n | さんぽ, せんえん [I] | `mora-timing` | Vance 2008 [I] |
| `phrase-intonation-ja` | pronunciation | Pitch rises at the start of each phrase and steps down through the sentence; sentence-final particles carry the speaker's attitude | — | `pitch-accent-tokyo` | Vance 2008 [I] |
| `compound-sound-changes` | pronunciation | Rendaku (the second part of a compound voices: 本棚, 人々) and the counter sound changes (いっぽん, さんぼん, ろっぽん) | 人々, さんぼん [I] | `counters-and-numbers`, ` script-dakuten-handakuten` | Vance 2008 [I] |
| `script-vertical-text` | pronunciation | Columns read top to bottom and right to left in manga, novels, newspapers and signs; the long-vowel bar turns vertical and numbers appear in kanji | — | `script-kana-reading-fluency` | Typesetting conventions (JIS X 4051) [I] |
| `everyday-connectors` | phrasing | それから, でも, だから, それで and じゃあ to join sentences in speech and short messages | — | `kedo-ga-but`, ` kara-node-reason` | CEFR (shared id) |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with ちょっと, and fixing a time and place | — | `volitional-and-invitations` | CEFR (shared id) |
| `online-transactions` | phrasing | Booking, delivery slots, online forms with a furigana field and the order of address lines | — | `numbers-time`, ` te-requests-permission` | CEFR (shared id) |
| `relaying-the-main-point` | phrasing | Passing on the gist of a short message or announcement with って and そうです | — | `quotation-to-iu-tte` | CEFR (shared id) |
| `group-task-language` | phrasing | Making suggestions, asking what others think and agreeing on a simple shared task | — | `volitional-and-invitations`, ` to-omou-thinking` | CEFR (shared id) |
| `aizuchi-backchannel` | phrasing | The listener's constant short responses (はい, ええ, うん, そうですね, へえ, なるほど) that show you are following; silence can sound like not listening | そうですね, なるほど [I] | `sentence-final-ne-yo` | Conversation-analysis descriptions [I] |
| `polite-requests` | register | -てもらえますか and -てくれませんか, with -ていただけますか recognised as the more polite step | — | `te-requests-permission` | CEFR (shared id) |
| `informal-messages` | register | LINE-style messages: stickers, 笑 and w, emoji and kaomoji, and keeping です and ます in quick messages to people who are not friends | 笑, w [I] | `plain-forms` | CEFR (shared id) |
| `plain-style-recognition` | register | The plain style of dramas, anime, variety shows and friends' chat: dropped particles and copula, a rising question, うん and ううん; understood at A2 and used with friends once invited | 行く?, うん [I] | `politeness-levels-overview`, ` plain-forms` | DBJG Basic [I] |
| `uchi-soto` | register | Speech changes with whether someone is inside your group (family, company) or outside it: humbler words for your side and more respectful ones for theirs | 母/お母さん, うちの会社 [I] | `family-vocab`, ` giving-receiving-objects` | Sociolinguistic descriptions [I] |
| `te-miru-try` | grammar | -てみる for doing something to see what it is like, and -てみたい for wanting to try it | -てみる, -てみたい [I] | `te-form` | JFS A2 [I]; DBJG Basic [I] |
| `indefinites-ka-mo` | grammar | A question word plus か for some (何か, 誰か, どこか), plus も with a negative verb for none (何も, 誰も, どこにも), and plus でも for any (何でも, いつでも) | 何か, 誰も, いつでも [I] | `question-words-ja`, `particles-to-mo` | JFS A2 [I]; DBJG Basic [I] |
| `dake-shika-bakari` | grammar | だけ for a neutral only, しか with a negative verb for only with a sense of not enough, and ばかり for nothing but; しか never takes a positive verb | だけ, しか〜ない, ばかり [I] | `particles-to-mo`, `plain-forms` | JFS A2 [I]; DBJG Basic [I] |
| `hou-ga-ii-advice` | grammar | -たほうがいい for you had better and -ないほうがいい for better not; the past form before ほう is the usual advice | -たほうがいい, -ないほうがいい [I] | `plain-forms`, `comparison-yori-hou` | JFS A2 [I]; DBJG Basic [I] |
| `noun-lists-ya-ka-toka` | grammar | や and など for an open list of examples (と lists everything), か for or between nouns, and the spoken とか for examples and hedging | や〜など, か, とか [I] | `particles-to-mo` | JFS A2 [I] |
| `plural-suffixes-tachi` | grammar | Nouns do not mark plural; -たち for groups of people, the blunter -ら, the respectful -方, and repetition with the mark 々 in a few words (人々, 日々) | -たち, -ら, -方, 々 [I] | `everyday-vocab`, `names-and-san` | DBJG Basic [I]; Martin 1975 [I] |
| `o-go-beautifying-prefix` | grammar | お before most native words and ご before most Sino-Japanese words: beautifying 美化語 on everyday things (お茶, ご飯), respect 尊敬語 on the other person's things and actions (お名前, ご住所 on forms), words rarely said without it, words that never take it, and its place as the base of keigo | お茶, ご飯 (美化語); お名前, ご住所 (尊敬語) [I] | `politeness-levels-overview` | Agency for Cultural Affairs keigo guidelines 2007 (美化語 and 尊敬語) [I] |
| `annual-events-and-religion-vocab` | vocabulary | New Year, Obon, cherry-blossom viewing, Golden Week, Shichi-Go-San and Japan's own Christmas and Valentine's customs, and shrine and temple words (神社, お寺, お参り, お守り) | 正月, お盆, 神社 [I] | `days-months-seasons` | JFS A2 topics [I] (judgement) |
| `counters-extended` | grammar | Counters beyond the A1 set: 冊 for books, 台 for machines and vehicles, 匹, 頭 and 羽 for small animals, large animals and birds, 着 for clothes, 足 for pairs of shoes and socks, 件 for cases and messages, with their sound changes; 〜目 and 〜番目 for order; 〜ずつ for each or so many at a time | 一冊, 一匹/三匹, 〜番目, 〜ずつ [I] | `counters-and-numbers`, `compound-sound-changes` | JFS A2 [I]; DBJG Basic [I] |

**Placement.** The te-form, plain forms and the main connectives (から, けど, たら) are
JF Standard A2 material [I], and the plain forms come here because Japanese needs them inside
sentences (relative clauses, と思う, quoting), not only for casual talk *(judgement)*.
`spoken-contractions` and `n-desu-explanatory` are A2 rather than later because the feed is
full of them *(judgement)*. Casual speech is heard at A2 (`plain-style-recognition`) and
produced at B1. Pitch accent is practised from A2 but only ever scored as feedback.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. Setting adaptation: renting with deposits and
key money, the ward office, residence registration and the personal seal, part-time work.

- Grammar (32): `conditionals-ba-nara`, `passive-form`, `causative-form`, `te-giving-receiving`, `te-shimau`, `transitive-intransitive-pairs`, `te-oku-te-aru`, `you-ni-naru-suru`, `evidentials-sou-rashii-mitai`, `hazu-tsumori-beki`, `noni-despite`, `nagara-while`, `shi-listing-reasons`, `te-mo-even-if`, `tame-ni-purpose-cause`, `embedded-questions`, `casual-sentence-particles`, `keigo-forms`, `te-iku-te-kuru`, `compound-verbs`, `jibun-reflexive`, `imperative-and-prohibitive-forms`, `te-hoshii-and-tagaru`, `counterfactual-and-regret`, `wa-ga-contrast-and-focus`, `koto-ni-naru-suru`, `aspect-tokoro`, `zu-ni-and-written-negatives`, `uchi-ni-while`, `you-to-suru-attempt`, `okage-sei-cause`, `additive-dake-de-naku`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `kango-compounds`, `kanji-set-b1`.
- Pronunciation (2): `fast-speech-reductions`, `pitch-in-compounds-and-phrases`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (4): `formal-register`, `casual-speech-production`, `first-person-and-speech-styles`, `indirectness-and-refusals`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `conditionals-ba-nara` | grammar | -ば for general conditions and advice (〜ばいい) and なら for given that and topic-based suggestions | 行けば, 行くなら [I] | `conditionals-tara-to` | JFS B1 [I]; DBJG Basic [I] |
| `passive-form` | grammar | The direct passive and the adversative passive (something happened to you, unwanted), common in speech and news | -(ら)れる; adversative N に V-(ら)れる [I] | `verb-groups-dictionary-form` | JFS B1 [I]; DBJG Basic [I] |
| `causative-form` | grammar | -させる for making or letting someone do something, and -させてください for please let me | -させる, -させてください (labels) [I] | `verb-groups-dictionary-form` | JFS B1 [I] |
| `te-giving-receiving` | grammar | Favours done by and for others; the direction carries gratitude, and leaving it out can sound cold | -てくれる, -てあげる, -てもらう [I] | `giving-receiving-objects`, ` te-form` | JFS B1 [I]; DBJG Basic [I] |
| `te-shimau` | grammar | Doing something completely, and doing something regrettable; nearly always ちゃう or じゃう in speech | 忘れちゃった [I] | `te-form`, ` spoken-contractions` | JFS B1 [I] |
| `transitive-intransitive-pairs` | grammar | Pairs like 開ける and 開く, 始める and 始まる: someone did it against it happened; Japanese prefers the intransitive for events | 開く/開ける, 始まる/始める [I] | `object-particle-o`, ` subject-particle-ga` | JFS B1 [I] |
| `te-oku-te-aru` | grammar | -ておく for doing in advance (spoken -とく) and -てある for a state someone left on purpose; まま (V-た まま, N の まま) for leaving things as they are | -ておく, -とく, -てある, V-た まま (labels) [I] | `te-form`, ` transitive-intransitive-pairs` | JFS B1 [I] |
| `you-ni-naru-suru` | grammar | Coming to be able to, making a point of doing, and so that | -ようになる, -ようにする [I] | `potential-form`, ` adverbs-and-naru` | JFS B1 [I] |
| `evidentials-sou-rashii-mitai` | grammar | そう for how something looks and, with a different form, for hearsay; らしい; the spoken みたい and the written ようだ | 美味しそう; N らしい, 〜みたい (labels) [I] | `plain-forms` | JFS B1 [I] |
| `hazu-tsumori-beki` | grammar | つもり for intentions, はず for expectations and べき for a strong should | V-る つもり, V-る はず, V-る べき (labels) [I] | `plain-forms` | JFS B1 [I] |
| `noni-despite` | grammar | のに for an unexpected outcome with feeling, and the sentence-final のに of regret or complaint | 〜のに [I] | `kedo-ga-but` | JFS B1 [I] |
| `nagara-while` | grammar | Two actions at once by one person | 歩きながら [I] | `masu-form-present` | JFS B1 [I] |
| `shi-listing-reasons` | grammar | し for giving several reasons, often leaving the conclusion unsaid | A-いし A-いし (label) [I] | `plain-forms` | JFS B1 [I] |
| `te-mo-even-if` | grammar | -ても for even if and no matter, and with a question word for whatever, whoever and wherever | -ても, question word + -ても [I] | `te-form` | JFS B1 [I] |
| `tame-ni-purpose-cause` | grammar | ために for purpose with a controllable verb and for cause in writing and news | N のために, V-る ために (labels) [I] | `plain-forms` | JFS B1 [I] |
| `embedded-questions` | grammar | A question inside a sentence with か and かどうか | 〜か, 〜かどうか [I] | `question-particle-ka`, ` plain-forms` | JFS B1 [I] |
| `casual-sentence-particles` | grammar | よね, かな, っけ, じゃん, the spoken の? and the わ heard in real speech, and how each shades certainty and feeling | 〜かな, 〜っけ, 〜じゃん (labels) [I] | `sentence-final-ne-yo`, ` plain-style-recognition` | Spoken-corpus frequency (judgement) [I] |
| `keigo-forms` | grammar | The five classes of the 2007 keigo guidelines: respectful 尊敬語 (お〜になる, いらっしゃる, 召し上がる), humble 謙譲語I that lowers the speaker toward the person the action reaches (お〜する, 伺う, 拝見する, いただく), courteous 謙譲語II or 丁重語 that is polite toward the listener only (参る, 申す, おる), polite 丁寧語 (です, ます, ございます) and beautifying 美化語 (お茶, ご飯); recognised in shops, announcements and work, produced in fixed service phrases; full production at B2 | お〜になる, お〜する, 伺う/参る; 少々お待ちください (fixed service phrase, cited whole) [I] | `politeness-levels-overview`, ` uchi-soto` | JFS B1 [I]; Agency for Cultural Affairs keigo guidelines (2007) [I] |
| `work-and-study-vocab` | vocabulary | School, university and the workplace, part-time jobs and job hunting | 就職, アルバイト [I] | `jobs-vocab` | CEFR (shared id) |
| `technology-internet-vocab` | vocabulary | Phones, apps, social media and online services, mostly loanwords | アプリ, 投稿 [I] | `loanwords-and-wasei-eigo` | CEFR (shared id) |
| `housing-vocab` | vocabulary | Renting: deposits and key money, floor plans written as 1K or 2LDK, and moving | 敷金, 礼金 [I] | `home-vocab` | CEFR (shared id) |
| `everyday-admin-vocab` | vocabulary | The ward office, residence registration, the personal seal and forms in their usual order | 区役所, 印鑑 [I] | `places-town-vocab` | CEFR (shared id) |
| `false-friends` | vocabulary | Loanwords that shifted meaning (マンション, クレーム) and, for Chinese speakers, shared kanji words with different meanings; contents keyed by native language | マンション, 手紙 [I] | `loanwords-and-wasei-eigo` | CEFR (shared id) |
| `kango-compounds` | vocabulary | Two-kanji compounds read with on readings, the building blocks of formal and news vocabulary, and guessing meaning from known kanji | 電車, 勉強, 経済 [I] | `kanji-set-a2` | Lexical-strata descriptions [I] |
| `kanji-set-b1` | vocabulary | About 350 more kanji, to about 650, chosen word first; recognised and typed through the keyboard's conversion, traced on request | 経, 済, 政 [I] | `kanji-set-a2`, ` kango-compounds` | § Kanji frequency plan [V computed] |
| `fast-speech-reductions` | pronunciation | How fast casual Tokyo speech merges and shortens sounds beyond the contractions (すみません heard as すいません, ありがとうございます shortened) | すいません [I] | `vowel-devoicing`, ` spoken-contractions` | Vance 2008 [I] |
| `pitch-in-compounds-and-phrases` | pronunciation | How a compound or a noun plus particle takes one accent, and how accent separates meaning in phrases | — | `pitch-accent-tokyo`, ` compound-sound-changes` | NHK accent dictionary (2016) [I] |
| `spoken-fillers` | phrasing | えーと, あの, その, なんか and まあ for holding the floor | えーと, なんか [I] | `aizuchi-backchannel` | CEFR (shared id) |
| `idioms` | phrasing | Common idioms built on body parts and nature (気になる, 顔が広い) | 気になる [I] | `everyday-vocab` | CEFR (shared id) |
| `sequencing-a-story` | phrasing | Telling what happened in order with まず, それから, そのあと and 最後に | — | `te-form`, ` time-clauses-toki-mae-ato` | CEFR (shared id) |
| `expressing-opinion` | phrasing | Giving and asking for opinions with と思う, the softeners かな and かもしれない, and reasons | — | `to-omou-thinking` | CEFR (shared id) |
| `cause-and-consequence` | phrasing | Linking causes and results with から, ので, ため and その結果 | — | `kara-node-reason`, ` tame-ni-purpose-cause` | CEFR (shared id) |
| `complaints-and-problems` | phrasing | Explaining a problem indirectly (〜んですが…) and asking for it to be fixed | — | `n-desu-explanatory`, ` noni-despite` | CEFR (shared id) |
| `hopes-plans-ambitions` | phrasing | Plans with つもり and 予定, hopes with たい and といい | — | `hazu-tsumori-beki`, ` tai-want-to` | CEFR (shared id) |
| `online-comments-and-replies` | phrasing | Commenting on posts and videos and replying politely or casually as the thread requires | — | `informal-messages` | CEFR (shared id) |
| `summarising-a-short-text` | phrasing | Passing on the main points of a short article or announcement | — | `quotation-to-iu-tte` | CEFR (shared id) |
| `checking-understanding` | phrasing | Repeating back with ということですか and asking again politely | — | `embedded-questions` | CEFR (shared id) |
| `informal-go-between` | phrasing | Relaying between two people what each one said and meant | — | `quotation-to-iu-tte` | CEFR (shared id) |
| `formal-register` | register | The formal polite style in speech and writing: ではありません, わたくし, formal vocabulary and emails to teachers and offices | — | `politeness-levels-overview` | CEFR (shared id) |
| `casual-speech-production` | register | Using the plain style with friends and peers once the relationship invites it, and switching back to です and ます to show respect or distance | — | `plain-style-recognition`, ` casual-sentence-particles` | Sociolinguistic descriptions [I] |
| `first-person-and-speech-styles` | register | First-person words and sentence endings signal formality, age and gender style: 私 for everyone in polite speech, 僕, 俺 and あたし in casual speech, chosen by the learner; the exaggerated styles of anime and fiction are recognised, not modelled | 私, 僕, 俺 [I] | `plain-style-recognition` | Sociolinguistic descriptions [I] |
| `indirectness-and-refusals` | register | Refusing and disagreeing without a direct no (ちょっと…, a trailing けど, 考えておきます) and reading what is left unsaid | ちょっと… [I] | `invitations-and-arrangements` | Pragmatics descriptions [I] |
| `te-iku-te-kuru` | grammar | -ていく and -てくる for movement away from or toward the speaker, for going to do something and coming back, and for change that will go on or has built up until now; the written 一方だ for a trend that keeps going one way | -ていく, -てくる [I] | `te-form`, `purpose-ni-iku` | JFS B1 [I]; DBJG Basic [I] |
| `compound-verbs` | grammar | The masu stem plus a second verb: 始める, 終わる, 続ける and 出す for the stage of an action, 合う for each other, 込む for into, 切る for completely and 直す for doing again | -始める, -合う, -直す [I] | `masu-form-present`, `te-iru` | DBJG Intermediate [I] |
| `jibun-reflexive` | grammar | 自分 for oneself and one's own, referring back to the subject even across a clause, and 自分で for by oneself; its use for I or you in some regions and groups is recognised | 自分, 自分で [I] | `particle-no`, `noun-modifying-clauses` | DBJG Basic [I]; Martin 1975 [I] |
| `imperative-and-prohibitive-forms` | grammar | The plain imperative (-え, -ろ) and the prohibitive な of sports, signs, songs, anime and quoted speech, and -なさい from parents, teachers and exam instructions; understood and quoted, while learners' own requests use -て and -てください | -ろ, -な, -なさい [I] | `plain-forms`, `te-requests-permission` | JFS B1 [I]; DBJG Basic [I] |
| `te-hoshii-and-tagaru` | grammar | -てほしい and -てもらいたい for wanting someone else to do something, and -たがる and ほしがる for a third person's wishes, because -たい reports only your own | -てほしい, -たがる [I] | `tai-want-to`, `te-giving-receiving` | JFS B1 [I]; DBJG Basic [I] |
| `counterfactual-and-regret` | grammar | -ばよかった and -たらよかった for should have, -なければよかった for wish I had not, and the counterfactual -たら or -ば with a final のに for what would have happened | -ばよかった, -たら〜のに [I] | `conditionals-ba-nara`, `noni-despite` | DBJG Basic and Intermediate [I] |
| `wa-ga-contrast-and-focus` | grammar | Contrastive は (including は inside a negative), exhaustive が for it is X that, the の-は-X-だ cleft, が rather than は inside subordinate clauses, and spoken afterthoughts placed after the predicate | 〜のは〜だ, は (contrast), が (exhaustive) [I] | `subject-particle-ga`, `nominaliser-no-koto` | DBJG Basic [I]; Martin 1975 [I] |
| `koto-ni-naru-suru` | grammar | ことにする for one's own decision and ことになる for an outcome decided by others or circumstances; ことにしている and ことになっている for habits and rules. Re-levelled from B2 (9 Dec 2026) | 〜ことにする, 〜ことになる [I] | `nominaliser-no-koto` | JFS B1 [I]; DBJG Basic [I] |
| `aspect-tokoro` | grammar | ところ with three verb forms for the stage of an action (about to, in the middle of, just did), and -たばかり for recently done. Re-levelled from B2 (9 Dec 2026) | V-る ところ, V-ている ところ, V-た ところ, -たばかり (labels) [I] | `te-iru`, ` plain-forms` | JFS B1 [I]; DBJG Basic [I] |
| `zu-ni-and-written-negatives` | grammar | -ないで and -ずに (する becomes せずに) for without doing or instead of doing: -ないで in everyday speech, -ずに in careful speech and writing; the written ず、 and ぬ are in renyou-chuushi-written-linking (B2). Re-levelled from B2 (9 Dec 2026) | -ないで, -ずに, せずに [I] | `plain-forms` | JFS B1 [I]; DBJG Basic [I] |
| `uchi-ni-while` | grammar | うちに for while a state lasts and before it changes (-ているうちに, -ないうちに). Re-levelled from B2 (9 Dec 2026) | -ているうちに, -ないうちに, A-い うちに (labels) [I] | `noun-modifying-clauses` | JFS B1 [I]; DBJG Basic [I] |
| `you-to-suru-attempt` | grammar | The volitional plus とする for trying to do something (often without success) and for being about to do it, -ようとしない for refusing to, and the contrast with -てみる (actually doing it to see) | -ようとする, -ようとしない (labels) [I] | `volitional-and-invitations`, `te-miru-try` | JFS B1 [I]; DBJG Basic [I] |
| `okage-sei-cause` | grammar | おかげで for a cause the speaker is grateful for and せいで for a cause the speaker blames, after N の or a plain clause; the neutral から and ので carry no such judgement; おかげさまで as a fixed reply | N のおかげで, N のせいで; おかげさまで (fixed reply) [I] | `kara-node-reason`, `particle-no` | JFS B1 [I]; DBJG Intermediate [I] |
| `additive-dake-de-naku` | grammar | だけでなく and the spoken だけじゃなく, with も on the second item, for not only … but also; ばかりでなく and the written ばかりか recognised | N だけでなく N も, ばかりか (labels) [I] | `dake-shika-bakari`, `particles-to-mo` | JFS B1 [I] (judgement on level) |

**Placement.** The passive, causative and the favour verbs are standard intermediate
material [I]. `koto-ni-naru-suru`, `aspect-tokoro`, `uchi-ni-while` and
`zu-ni-and-written-negatives` were re-levelled from B2 on 9 December 2026: they are JLPT N4–N3
patterns with DBJG Basic entries [I], and B1 narrating and planning can-dos need "decided to"
and "just did" *(judgement)*. `keigo-forms` sits at B1 for recognition because learners meet it in every shop
and announcement *(judgement)*; full production waits for `business-keigo` (B2).
`first-person-and-speech-styles` treats gendered speech as choices with social meaning,
never as rules a learner must follow by sex *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (11): `causative-passive`, `explanatory-wake-mono`, `written-plain-style-dearu`, `compound-particles`, `ba-hodo-and-degree`, `headline-grammar-recognition`, `renyou-chuushi-written-linking`, `ko-so-a-in-discourse`, `certainty-ni-chigainai`, `partial-negation-towa-kagiranai`, `risk-kanenai-osore`.
- Vocabulary (8): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `kanji-set-b2`, `mimetics-extended`.
- Pronunciation (1): `reading-aloud-rhythm`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `business-keigo`, `kansai-ben-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `causative-passive` | grammar | Being made to do something, with the short spoken form for godan verbs (待たされた) | 待たされた [I] | `causative-form`, ` passive-form` | JFS B2 [I]; DBJG Intermediate [I] |
| `explanatory-wake-mono` | grammar | わけ (that is why, it does not mean), もの and the spoken もん for reasons and general truths, and ことだ for advice | わけではない [I] | `n-desu-explanatory` | DBJG Intermediate [I] |
| `written-plain-style-dearu` | grammar | The である style of essays, reports and articles, and the plain だ style in writing | 〜である [I] | `plain-forms`, ` formal-register` | DBJG Intermediate [I] |
| `compound-particles` | grammar | について, に対して, によって, として, にとって and による: the connectors of news, reports and discussion | N について, N に対して (labels) [I] | `particles-ni-e`, ` quotation-to-iu-tte` | DBJG Intermediate [I] |
| `ba-hodo-and-degree` | grammar | ば〜ほど for proportional change, ほど and くらい for degree, and わりに for more or less than expected | V-ば V-る ほど, 〜ほど, 〜わりに (labels) [I] | `conditionals-ba-nara` | DBJG Intermediate [I] |
| `headline-grammar-recognition` | grammar | News headlines and on-screen captions drop particles and verbs and end on nouns or a bare verb stem; recognition only | sentence-final 〜へ, noun-final headline, 、 for は (labels) [I] | `compound-particles` | News-style descriptions [I] |
| `news-and-media-vocab` | vocabulary | News vocabulary, mostly Sino-Japanese compounds | 報道, 首相 [I] | `kanji-set-b1` | CEFR (shared id) |
| `society-politics-vocab` | vocabulary | Government, elections, the ageing society and social issues | 選挙, 少子化 [I] | `kanji-set-b1` | CEFR (shared id) |
| `business-and-economy-vocab` | vocabulary | Companies, prices, the yen and work culture | 円安, 景気 [I] | `kanji-set-b1` | CEFR (shared id) |
| `science-environment-vocab` | vocabulary | Science, technology, climate and disaster preparedness (earthquakes, typhoons) | 地震, 温暖化 [I] | `kanji-set-b1` | CEFR (shared id) |
| `arts-culture-vocab` | vocabulary | Film, music, anime and manga industry words, literature and traditional arts | 作品, 監督 [I] | `kanji-set-b1` | CEFR (shared id) |
| `word-building` | vocabulary | Prefixes and suffixes on Sino-Japanese words (不, 無, 未, 非, 化, 的, 性, 感), the noun-forming -さ and -み on adjectives, and the suffixes -っぽい and -らしい | 不可能, 国際化 [I] | `kango-compounds` | CEFR (shared id) |
| `kanji-set-b2` | vocabulary | About 350 more kanji, to about 1,000, from the news and B2 frequency bands; recognised and typed, with furigana only for words above the learner's level | 響, 影 [I] | `kanji-set-b1` | § Kanji frequency plan [V computed] |
| `reading-aloud-rhythm` | pronunciation | Reading a text aloud with natural phrasing, pitch and pauses, as in a presentation | — | `pitch-in-compounds-and-phrases`, ` phrase-intonation-ja` | Vance 2008 [I] |
| `argument-connectors` | phrasing | しかし, 一方, つまり, さらに and そのため for building an argument | — | `compound-particles` | CEFR (shared id) |
| `concession-and-opposition` | phrasing | とはいえ, にもかかわらず and ものの for conceding and opposing | — | `noni-despite` | CEFR (shared id) |
| `facilitating-a-discussion` | phrasing | Inviting others' views and moving a discussion on, with the indirectness of Japanese meetings | — | `checking-understanding` | CEFR (shared id) |
| `hedging-and-nuance` | phrasing | かもしれない, と思われる, 〜気がする and other hedges natives use constantly | — | `evidentials-sou-rashii-mitai` | CEFR (shared id) |
| `online-collaboration` | phrasing | Working on a shared task in chat: proposing, confirming and assigning | — | `online-comments-and-replies` | CEFR (shared id) |
| `polite-disagreement` | phrasing | Disagreeing with そうですね…, でも and 確かに〜けど while keeping harmony | — | `indirectness-and-refusals` | CEFR (shared id) |
| `reformulating` | phrasing | Saying it another way with つまり and 言い換えると | — | `checking-understanding` | CEFR (shared id) |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments of a talk or article in your field | — | `summarising-a-short-text` | CEFR (shared id) |
| `structuring-an-argument` | phrasing | Introduction, points and conclusion in a short essay or opinion piece | — | `argument-connectors` | CEFR (shared id) |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (電話をかける, 影響を与える) | 影響を与える [I] | `kango-compounds` | CEFR (shared id) |
| `professional-writing-register` | register | Reports and formal emails, with their opening and closing formulas | — | `formal-register` | CEFR (shared id) |
| `business-keigo` | register | Producing respectful and humble forms at work, on the phone and in business email (お世話になっております), choosing 謙譲語I (伺う) or 謙譲語II (参る) by whom the action reaches, humble forms for one's own company and boss toward clients, and avoiding doubled keigo | お世話になっております (fixed formula, cited whole); 伺う/参る [I] | `keigo-forms`, ` formal-register` | Agency for Cultural Affairs keigo guidelines (2007) [I] |
| `kansai-ben-recognition` | register | The Osaka and Kyoto speech of comedy and variety shows (へん, や, ほんま, おおきに) and its different pitch; recognition only, and never presented as a funny accent | あかん, ほんま [I] | `casual-speech-production` | Dialect descriptions [I] |
| `renyou-chuushi-written-linking` | grammar | In writing and formal speech the masu stem, the i-adjective -く, であり and the negative ず join clauses where speech uses the te-form; the old negative ぬ in set phrases is recognised; read in news, reports and speeches and used in the learner's own essays | 連用中止形: -stem、, A-く、, であり、, -ず、; ぬ (labels) [I] | `written-plain-style-dearu`, `te-form` | DBJG Intermediate [I] |
| `ko-so-a-in-discourse` | grammar | そ points back to something just said or known to one side, あ to something both speakers share from memory, こ to what the speaker is about to say or holds close; the あの against その choice for a shared topic | その, あの, この (in text) [I] | `ko-so-a-do` | DBJG Basic and Intermediate [I] (文脈指示) |
| `mimetics-extended` | vocabulary | The wider system of sound, manner and feeling words in manga, food, weather, pain and emotion; the shapes ABAB, AっBり and ABり; which ones take する, と or に | ABAB, AっBり (shape labels) [I] | `onomatopoeia-everyday` | Martin 1975 [I] (judgement) |
| `certainty-ni-chigainai` | grammar | に違いない (written に相違ない) for the speaker's firm conclusion, はずがない and わけがない for it cannot be, and the scale from かもしれない and だろう through はずだ to に違いない | 〜に違いない, 〜はずがない, 〜わけがない (labels) [I] | `hazu-tsumori-beki`, `deshou-probability`, `explanatory-wake-mono` | DBJG Intermediate [I] |
| `partial-negation-towa-kagiranai` | grammar | とは限らない for not necessarily, often with 必ずしも, alongside わけではない and というわけではない (in `explanatory-wake-mono`) for it is not that; partial against full negation | 必ずしも〜とは限らない, 〜わけではない (labels) [I] | `explanatory-wake-mono`, `quotation-to-iu-tte` | DBJG Intermediate [I] |
| `risk-kanenai-osore` | grammar | The masu stem plus かねない for something bad that could happen, おそれがある as the standard risk phrase of news, weather warnings and official notices, and 可能性がある; recognised in news first, then used in the learner's own writing | -かねない, 〜おそれがある, 〜可能性がある (labels) [I] | `written-plain-style-dearu`, `hazu-tsumori-beki` | DBJG Advanced [I]; news-style descriptions [I] |

**Placement.** `headline-grammar-recognition` and `kansai-ben-recognition` are recognition
only. The evaluative and risk patterns (`certainty-ni-chigainai`,
`partial-negation-towa-kagiranai`, `risk-kanenai-osore`) were added on 9 December 2026
because B2 news and argument can-dos need them [I]. `headline-grammar-recognition` is grammar and needs the recognition-only exemption
(§ Proving content and grading).

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (2): `advanced-formal-patterns`, `ellipsis-and-implicature`.
- Vocabulary (6): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `yojijukugo`, `net-slang-recognition`, `kanji-set-c1`.
- Pronunciation (2): `expressive-intonation`, `script-historical-orthography`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `regional-dialect-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `advanced-formal-patterns` | grammar | The written N1-type patterns of argument, commentary and official text: に際して, を踏まえ(て), をもって, にかかわらず, ものの, ざるを得ない, にほかならない, に相違ない and とはいえ; read in editorials and notices, and used in the learner's own essays | 〜に際して, 〜を踏まえ, 〜ざるを得ない, 〜にほかならない [I] | `written-plain-style-dearu` | DBJG Advanced [I] |
| `ellipsis-and-implicature` | grammar | Sentences left unfinished on purpose (〜ので…, 〜けど…, 〜し…) and how listeners fill in the rest | — | `indirectness-and-refusals`, ` explanatory-wake-mono` | Pragmatics descriptions [I] |
| `academic-lexicon` | vocabulary | Academic Sino-Japanese vocabulary | — | `word-building` | CEFR (shared id) |
| `proverbs-and-references` | vocabulary | Proverbs (ことわざ) and set expressions in everyday use | 猿も木から落ちる [I] | `idioms` | CEFR (shared id) |
| `synonym-precision` | vocabulary | Choosing between native, Sino-Japanese and loanword synonyms (決める, 決定する) by register | 決める/決定する [I] | `word-building` | CEFR (shared id) |
| `yojijukugo` | vocabulary | The four-kanji idioms common in speeches, news and commentary | 一石二鳥 [I] | `kango-compounds` | Idiom dictionaries [I] |
| `net-slang-recognition` | vocabulary | Online slang and new words attested in Okiri's captions or a cited source; recognition only | 草 [I] | `informal-messages` | Attested in captions (rule) |
| `kanji-set-c1` | vocabulary | About 600 more kanji, to about 1,600, from the news, Wikipedia and literature ranks | — | `kanji-set-b2` | § Kanji frequency plan [V computed] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, hesitation and emphasis | — | `reading-aloud-rhythm` | CEFR (shared id) |
| `debate-and-persuasion` | phrasing | Persuading in a discussion while keeping the face of everyone present | — | `structuring-an-argument` | CEFR (shared id) |
| `explaining-cultural-references` | phrasing | Explaining references to seasons, festivals, history and popular culture | — | `proverbs-and-references` | CEFR (shared id) |
| `idiomatic-fluency` | phrasing | Fluent, idiomatic talk with natural fillers, aizuchi and ellipsis | — | `idioms`, ` casual-speech-production` | CEFR (shared id) |
| `irony-and-understatement` | phrasing | Understatement and irony, including the polite surface over a negative message | — | `ellipsis-and-implicature` | CEFR (shared id) |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | — | `facilitating-a-discussion` | CEFR (shared id) |
| `storytelling-and-anecdote` | phrasing | Telling a story with timing and the narrative tense shifts of spoken Japanese | — | `sequencing-a-story` | CEFR (shared id) |
| `synthesis-of-sources` | phrasing | Combining several sources into one account | — | `relaying-detailed-arguments` | CEFR (shared id) |
| `wordplay-and-humour` | phrasing | Puns (dajare), the straight-man and funny-man routine of manzai, and variety-show humour | — | `idioms` | CEFR (shared id) |
| `written-cohesion` | phrasing | Cohesion in long texts: reference, ellipsis and connectors | — | `structuring-an-argument` | CEFR (shared id) |
| `register-switching` | register | Moving between plain, polite and keigo in one conversation, as natives do for effect | — | `casual-speech-production`, ` business-keigo` | CEFR (shared id) |
| `online-tone-and-register` | register | Forum, comment and reply styles, including anonymous-board styles recognised | — | `informal-messages` | CEFR (shared id) |
| `strong-language-awareness` | register | Japanese rudeness lives mostly in register and pronouns (お前, てめえ) more than swear words; recognition only, never produced in tasks | — | `casual-speech-production` | CEFR (shared id) |
| `literary-and-journalistic-register` | register | Editorials, columns and modern fiction | — | `written-plain-style-dearu` | CEFR (shared id) |
| `regional-dialect-recognition` | register | Recognising Hakata, Hiroshima, Tōhoku and Okinawan Japanese speech in film and television; recognition only | — | `kansai-ben-recognition` | Dialect descriptions [I] |
| `script-historical-orthography` | pronunciation | Recognising historical kana usage (ゐ, ゑ, and spellings such as けふ for きょう) and old character forms (國 for 国) in pre-1946 texts on Aozora Bunko, shop signs, brand names and ceremonies; recognition only | ゐ, ゑ, 國 [I] | `script-vertical-text`, `kanji-set-b2` | 現代かなづかい (1946 Cabinet notice), revised as 現代仮名遣い (1986); 当用漢字字体表 (1949) for character forms [I] |

**Placement.** Dialect recognition, comment culture and net slang belong here because the
feed's fastest media use them. `net-slang-recognition`, `strong-language-awareness` and
`regional-dialect-recognition` are recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (1): `classical-japanese-recognition`.
- Vocabulary (3): `connotation-and-nuance`, `rare-and-literary-lexicon`, `kanji-set-c2`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `classical-japanese-recognition` | grammar | Classical forms (なり, けり, べし, the negative ず) in proverbs, poetry, song lyrics and ceremonies; recognition only | — | `literary-and-journalistic-register` | Classical grammar references [I] |
| `connotation-and-nuance` | vocabulary | Connotation of native, Sino-Japanese and loanword synonyms | — | `synonym-precision` | CEFR (shared id) |
| `rare-and-literary-lexicon` | vocabulary | Rare and literary words | — | `academic-lexicon` | CEFR (shared id) |
| `kanji-set-c2` | vocabulary | The rest of the 2,136 Jōyō kanji, plus frequent non-Jōyō kanji in names and media recognised with furigana | — | `kanji-set-c1` | Jōyō kanji table (2010) [V] |
| `prosody-for-precision` | pronunciation | Using pitch and phrasing to separate meanings in long sentences | — | `expressive-intonation` | CEFR (shared id) |
| `regional-accents` | pronunciation | Following fast regional speech and accents without subtitles; recognition only | — | `regional-dialect-recognition` | CEFR (shared id) |
| `allusion-and-wordplay` | phrasing | Allusions to classics, proverbs and current memes, and layered wordplay | — | `wordplay-and-humour` | CEFR (shared id) |
| `building-consensus` | phrasing | Building agreement in a group through groundwork and consultation (nemawashi) so that no one loses face | — | `steering-a-discussion` | CEFR (shared id) |
| `explaining-how-a-text-works` | phrasing | Explaining slant, framing and register in Japanese news and essays | — | `synthesis-of-sources` | CEFR (shared id) |
| `fine-modification` | phrasing | Fine shades of certainty and attitude through endings and hedges | — | `hedging-and-nuance` | CEFR (shared id) |
| `genre-conventions` | phrasing | Conventions of seasonal letter openings, condolence messages, speeches and columns | — | `written-cohesion` | CEFR (shared id) |
| `managing-online-friction` | phrasing | Calming a heated comment thread or group chat | — | `online-tone-and-register` | CEFR (shared id) |
| `self-repair-and-restructuring` | phrasing | Restructuring a sentence mid-way when the predicate-final order traps you | — | `idiomatic-fluency` | CEFR (shared id) |
| `social-meaning-of-variation` | register | What dialect, politeness level and first-person choices say about age, region, gender style and stance | — | `register-switching`, ` regional-dialect-recognition` | CEFR (shared id) |
| `institutional-and-diplomatic-register` | register | Official statements, ceremonies and diplomatic Japanese | — | `professional-writing-register` | CEFR (shared id) |
| `cross-cultural-mediation` | register | Mediating between Japanese and other cultures on hierarchy, directness and silence | — | `explaining-cultural-references` | CEFR (shared id) |

**Placement.** `classical-japanese-recognition` and `regional-accents` are recognition only.
`classical-japanese-recognition` is grammar and needs the recognition-only exemption.

---

## Script track (Pre-A1 / A1)

`validate.py` accepts only A1–C2, so the script track lives inside A1 with `script-` ids
(task rule; `validate.py` unchanged). Kanji beyond the basics are in the per-level
`kanji-set-*` concepts (§ Kanji frequency plan).

### Order and grouping

Kana are grouped by **frequency first, then confusability**. The frequency order was computed
today from 249,021 Japanese sentences in Tatoeba [V computed, S6]: in those sentences
hiragana is 63.3% of the Japanese characters, kanji 28.6% and katakana 7.4%; the 20 most
frequent hiragana cover 73.1% of hiragana tokens and the top 30 cover 88.3% [V computed].
Tatoeba is written by volunteers, not transcribed speech, so the order is refined from Okiri's
caption pool once it exists (`docs/languages/ja.md` §2).

| Step | Concept | Content | Why this order |
|---|---|---|---|
| 1 | `script-writing-system` | Three scripts in one sentence, no spaces, direction | One idea unlocks the rest |
| 2 | `script-hiragana-group-1` | い は の た に な て し を る か と す ま こ う れ ん ら く | The 20 most frequent hiragana [V computed]; they spell the particles and です, ます |
| 3 | `script-particle-spellings`, `script-dakuten-handakuten` | は, へ, を as particles; voicing marks | Needed for が, で, だ in the first sentences |
| 4 | `script-hiragana-group-2` | も よ あ り そ き さ け ち つ お え せ わ め ろ や み ね ほ へ む ひ ふ ゆ ぬ | Completes the 46 in frequency order [V computed] |
| 5 | `script-small-kana-yoon`, `script-sokuon-and-long-vowels` | きゃ, small っ, long vowels | Needed for きょう, ちょっと, おかあさん |
| 6 | `script-hiragana-confusables` | さ/ち/き, ぬ/め, ね/れ/わ, る/ろ, は/ほ, い/り | Contrast drills once both members are known |
| 7 | `script-katakana-core` | ア イ ク コ シ ス タ テ ト ニ フ マ ラ リ ル レ ロ ン, ー, ッ | The letters of the commonest loanwords [V computed, with the name bias removed: see below] |
| 8 | `script-katakana-rest-and-extended`, `script-katakana-confusables` | All katakana, ティ, ファ; シ/ツ, ソ/ン | Rarer letters; shapes decided by stroke direction |
| 9 | `script-kanji-basics`, `script-stroke-order-basics`, `script-furigana-reading` | What a kanji is, strokes, furigana | Kanji start with furigana support, never as a gate |
| 10 | `script-japanese-input` | Romaji and flick input, conversion | Writing comes after reading |
| 11 | `script-kana-reading-fluency` | The gate | Romaji switches off |

**Inside a group, confusable pairs are split across lessons** *(judgement)*: the more
frequent member comes first and the second member's lesson contrasts it with the first
(る before ろ, は before ほ, い before り, う before つ).

**Katakana order.** Tatoeba's katakana counts are skewed by the name トム ("Tom"), which
appears in thousands of its sentences, so ム ranks fourth [V computed]. The katakana core is
therefore my selection of the letters in the most frequent loanwords (コーヒー, テレビ, スマホ,
コンビニ, カード) *(judgement)*, to be replaced by loanword counts from the caption pool.

**Kanji inside A1.** `script-kanji-basics` teaches what a kanji is with about 30 pictographic
and number kanji; `kanji-set-a1` (vocabulary) adds the rest of the first ~100 by frequency.

### Reading aids and when they fade

The default is **Japanese script with audio, romaji only inside the script track, and
furigana that fade per word** *(judgement)*. Romaji is a crutch that slows kana reading;
furigana are what natives themselves use for unfamiliar kanji.

**Romaji** (modified Hepburn):
1. **Script track lessons:** romaji under a new kana for its first three exposures; each
   letter's romaji hides once that letter is proved in two recognition items *(judgement)*.
2. **Feed captions during the script track:** kana and kanji captions with a romaji line
   **only** for words whose kana are not yet proved; never over kanji.
3. **After `script-kana-reading-fluency`:** no romaji by default anywhere; tap-to-read still
   offers audio and romaji on request.

**Furigana** (kana readings beside kanji, rendered as ruby):
1. **Per word, not per character:** the reading belongs to the word (今日 is きょう, not
   いま + ひ), so the fade state is kept per word *(judgement)*.
2. **Default "unknown words only":** a kanji word shows furigana until the learner has read
   it correctly three times on two different days (a reading item, a tap-free caption
   comprehension check or a spoken answer the recogniser accepts) *(judgement)*.
3. **Above the learner's kanji set:** furigana are always shown for kanji outside the learner's
   current `kanji-set-*`, as NHK's easy-Japanese news does for all kanji [I].
4. **Learner setting:** all furigana, unknown words only (default), or none.
5. **If mastery slips** (the learner misreads the word, or taps it twice in a week), its
   furigana come back for that word only.
6. **A1 text policy:** Okiri's own A1 text writes words in kanji only when their kanji are in
   `kanji-set-a1`; other words are written in kana, as children's books do *(judgement)*.

**Pitch accent marks** are not reading aids in captions; the accent line is shown on tap and
at the pronunciation card (`pitch-accent-tokyo`).

### Finger tracing against recognition only

| Item | Practice | Why |
|---|---|---|
| The 46 basic hiragana | **Tracing**, then free writing | Every sentence uses them |
| The 46 basic katakana | **Tracing** (one round), then recognition | Fewer, simpler strokes; stroke direction decides シ/ツ and ソ/ン |
| Voicing marks and small kana | Tracing (one round) | Position and size are the skill |
| A1 kanji (~80 of the ~100) | **Tracing**, with stroke order and stroke-ending feedback | Stroke order is how kanji are remembered and looked up [I] |
| A2 kanji (the most frequent ~200 of the next ~200) | Tracing, optional after the first round | Builds the stroke habits for components |
| B1 onwards | **Recognition, plus typing** through the keyboard's conversion; tracing on tap for any kanji | Natives produce kanji mostly by typing [I] |
| The ~40 most frequent components (radicals) | Recognition cards | Components make later kanji guessable |
| Vertical text, handwritten and brush styles | Recognition only | Read in manga, signs and calligraphy, never written by learners |

Stroke data, licences and the tracing engine are in `docs/languages/ja.md` §E.6. Stroke order
follows Japanese school conventions, which differ from Chinese for some characters, so
Chinese stroke data must not be reused for Japanese (`docs/languages/ja.md` §E.6).

---

## Kanji frequency plan

**Method** *(judgement)*: kanji are learnt **word first**. A kanji enters a level when a word
that uses it enters that level's frequency band, ranked by a combined score from Okiri's
caption pool (primary, once built), Tatoeba (conversational), news and Wikipedia. The numbers
and the weekday kanji are pinned to A1. The Jōyō list (2,136) is the ceiling for production;
non-Jōyō kanji in names and media are recognised with furigana.

**Coverage computed today** [V computed]: the share of kanji tokens covered by the top-N
kanji of each corpus's own ranking (an upper bound for any fixed list; kana are excluded):

| Level | Kanji, cumulative | Traced | Wikinews (news) | Wikipedia | Aozora Bunko (literature) | Tatoeba (sentences) |
|---|---|---|---|---|---|---|
| A1 | ~100 | ~80 | 45.1% | 38.0% | 37.0% | 47.8% |
| A2 | ~300 | ~280 | 71.4% | 64.0% | 59.6% | 71.6% |
| B1 | ~650 | on tap | 88.6% | 83.2% | 77.2% | 88.1% |
| B2 | ~1,000 | on tap | 95.4% | 91.9% | 86.3% | 95.1% |
| C1 | ~1,600 | on tap | 99.1% | 97.4% | 93.9% | 99.1% |
| C2 | 2,136 (all Jōyō) + common others | on tap | 99.8% | 99.0% | 97.0% | 99.7% (top 2,000) |

Sources: scriptin/kanji-frequency (CC BY 4.0) data for Wikinews (1,117,683 kanji tokens),
Japanese Wikipedia (59,301,009) and Aozora Bunko (67,805,014) [V]; Tatoeba Japanese sentences
[V computed, S6].

**How to read it.** With ~650 kanji a B1 learner knows the kanji of nearly nine in ten kanji
tokens in news, but kanji are only about 29% of the characters in running text [V computed,
Tatoeba], and a known kanji does not mean a known word. Furigana for out-of-level words carry
the gap. The level sizes match the commonly quoted JLPT figures (about 100, 300, 650, 1,000 and
2,000 for N5 to N1) [I], which are unofficial.

**The first kanji by rank** [V computed]: in Tatoeba the top 30 are
彼私女人日行見一言事時何分出本大間生今気話手思子自語中学会家来; in Wikinews they are
日年月新聞本人大会事時出国行発中報同社者上選後地東市手通売合. The A1 set takes the
kanji that rank high in both and are needed by A1 words: numbers, 日 月 年 時 分 人 大 小 中 上
下 本 学 生 先 行 来 見 食 飲 話 聞 読 書 言 気 私 何 今 前 後 名 円 駅 電 車 店 外 友 国 語,
and the like *(judgement)*.

**Numbers and some A1 words are pinned, not ranked** [V computed]. Running text writes most
numbers in digits, so the kanji numerals rank low (三 is 232nd in Wikinews and 399th in
Tatoeba; 千 is 321st and 816th). Words learners need in A1 shops and stations rank low in
news or literature too (飲 is 618th in Wikinews, 円 is 488th in Tatoeba, 駅 is 238th and 297th).
These are pinned to A1 because the A1 words that use them are on price tags, menus and signs
*(judgement)*.

---

## Vocabulary targets per level

**Method** (as `curriculum-map.md` §9 and `vocabulary-frequency-plan.md`): the thematic
concepts are the spine; vocabulary growth comes from a **spoken frequency list** fed through
tap-to-learn, reviews and micro-drills, most frequent first, with ranks kept server-side. The
corpora and licences are in `docs/languages/ja.md` §2; the licence-checked plan, source and
band edges are `docs/curriculum/frequency/ja.md`.

| Level | Receptive target (cumulative words) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family (two sets), food, numbers and counters, town, transport, set phrases |
| A2 | ~2,000 | Shopping, travel, health, routine, leisure, feelings, loanwords, onomatopoeia |
| B1 | ~3,500 | Work and study, technology, housing and admin, Sino-Japanese compounds |
| B2 | ~6,000 | News, politics, economy, science, arts; word building |
| C1 | ~10,000 | Academic vocabulary, four-character idioms, proverbs, net slang for recognition |
| C2 | ~15,000+ | Literary and rare words, connotation |

**These are planning numbers, not research findings** [I]. The pre-2010 JLPT published
level sizes of about 800, 1,500, 6,000 and 10,000 words for its four levels [I], a rough
check on A1, A2–B1, B2 and C1.

**Counting.** Counts are of dictionary words (lemmas from the analyser, with spelling
variants such as 分かる and わかる merged), with particles and endings counted as grammar,
not vocabulary *(judgement)*. Numbers and counters are pinned as hand lists.

---

## Pronunciation inventory notes (for the pronunciation card)

A short summary; the full notes (IPA inventory with its source, sound and spelling, prosody,
connected speech, varieties, one entry per pronunciation concept, speech technology) are
`docs/curriculum/phonology/ja.md`.

**Vowels.** Five short vowels /a i u e o/, each with a long counterpart; う is unrounded
[I]. Vowel length is phonemic (`vowel-length-contrast`).

**Consonants** [I]:
- **Stops** p t k and b d g; g is often nasal in older Tokyo speech, rarely in younger
  speech (both accepted).
- **Fricatives and affricates:** s z, sh (before i), h with its allophones (ひ palatal, ふ
  bilabial), ts and ch.
- **One liquid** r, a flap (`japanese-r-flap`).
- **Moraic consonants:** the held consonant っ (`geminate-consonants`) and the moraic ん,
  whose sound depends on what follows (`moraic-n`).
- **Devoicing** of i and u between voiceless consonants (`vowel-devoicing`).

**Rhythm and pitch.** Japanese is mora-timed (`mora-timing`): every mora takes about the same
time, and long vowels, っ and ん each count. Tokyo Japanese has **pitch accent**, not stress:
each word has a fixed pattern of high and low pitch, and the first two morae differ in pitch
(`pitch-accent-tokyo`). Phrase intonation steps down through the sentence
(`phrase-intonation-ja`). Kansai speech has a different accent system (B2 recognition).

**What a transcript can and cannot score.** The speaking engine sees a recogniser's
transcript, not phones [I]:
- *Can be inferred, weakly:* a missing or extra long vowel or っ where it yields another word
  (おばさん/おばあさん, きて/きって); a wrong particle; a wrong verb form or politeness level.
  Only when decoding is not biased towards the expected answer, and only after both
  transcript and target are converted to kana (kanji spelling choices are not errors).
- *Cannot be scored from a transcript:* pitch accent (homophones are written alike in kana),
  devoicing, r quality, vowel quality and mora timing when the word is still recognised.
- These need the pronunciation card's audio scoring, with Azure pronunciation assessment
  `ja-JP` available as a vendor scorer and benchmark (`docs/languages/ja.md` §4). Reference
  audio is Tokyo standard.

---

## Contrast notes per native language

Notes on concepts, keyed by id, not new concepts. All are [I].

### English (en), including Japanese-American heritage learners

- `sov-predicate-final`, `noun-modifying-clauses`: predicate-final order and relative clauses
  before the noun reverse English order.
- `topic-particle-wa`, `subject-particle-ga`: no English equivalent; the most persistent
  particle error at every level.
- `politeness-levels-overview`, `names-and-san`: English "you" and one verb form for
  everyone; English speakers overuse あなた and 私は.
- `vowel-length-contrast`, `geminate-consonants`, `mora-timing`: English stress timing
  shortens long vowels and ignores held consonants; the main intelligibility problem.
- `japanese-r-flap`: English r (retroflex or bunched) is the wrong model. The North American
  tap for t and d between vowels (butter, ladder) is very close to the Japanese flap and is the
  hook to teach; speakers of accents without that tap (most British English) meet the flap as
  new.
- `pitch-accent-awareness`: English stress is heard as pitch; learners stress syllables
  instead of moving pitch.
- `loanwords-and-wasei-eigo`, `false-friends`: many English loans with shifted meaning or
  sound; English speakers expect English meanings.
- **Heritage learners:** strong listening in casual family speech; gaps in keigo, kanji and
  written style.

### Spanish (es)

- `japanese-five-vowels`: Spanish has the same five-vowel system (strong positive transfer),
  apart from the unrounded う.
- `japanese-r-flap`: the Spanish tap transfers directly.
- `vowel-length-contrast`, `geminate-consonants`: Spanish has neither; both are new.
- `omission-and-particle-dropping`: Spanish also drops subjects (positive transfer for
  leaving out pronouns); particles and word order are new.
- `politeness-levels-overview`: tú and usted map partly onto plain and polite style, but
  Japanese marks respect in verb endings and vocabulary, not pronouns.

### Chinese, Simplified (zh-Hans)

- `script-kanji-basics`, every `kanji-set-*`, `kango-compounds`: very strong positive
  transfer for meaning; many Sino-Japanese words are cognate.
- **Character forms:** Japanese shinjitai differ from simplified Chinese for many characters
  (図/图, 説/说, 様/样, 気/气); a Chinese form typed in an answer is flagged, not silently
  accepted (`docs/languages/ja.md` §E.3).
- `false-friends`: shared kanji words with different meanings (手紙 is a letter, 勉強 is
  study).
- **Readings:** Chinese readings help with on readings only loosely; kun readings and
  okurigana are new (`script-kanji-basics`, `script-furigana-reading`).
- `script-stroke-order-basics`: some characters have a different stroke order in Japan.
- `masu-form-present`, `plain-forms`, every inflection concept: Mandarin has no inflection;
  the conjugation system is the main load.
- `vowel-length-contrast`, `geminate-consonants`: new; `pitch-accent-tokyo` is not tone
  (one pattern per word, not per syllable), and tone habits can transfer wrongly.

### Hindi (hi)

- `sov-predicate-final`, `particles-ni-e`, `particle-de`: both languages are verb-final with
  postpositions (strong positive transfer).
- `politeness-levels-overview`, `keigo-forms`: Hindi's three-level address and जी map partly
  onto Japanese respect, but Japanese marks respect on the verb and in vocabulary.
- `topic-particle-wa`: Hindi has no topic marker.
- `vowel-length-contrast`: Hindi contrasts vowel length (positive transfer).
- `japanese-r-flap`: Hindi distinguishes r and l; Japanese has one liquid.
- `geminate-consonants`: Hindi has geminates (positive transfer).

### Portuguese, Brazil (pt-BR)

- `japanese-five-vowels`: nasal vowels and vowel reduction do not transfer.
- `mora-timing`, `moraic-n`: Brazilian Portuguese reduces unstressed vowels and nasalises
  before n; mora timing is new.
- `loanwords-and-wasei-eigo`: a few early loans come from Portuguese (パン, ボタン, タバコ)
  [I], a memorable hook.
- `politeness-levels-overview`: você and o senhor map partly onto polite style and keigo.
- **Nikkei heritage learners in Brazil** follow the heritage placement (judgement call 8).

### French (fr)

- `japanese-five-vowels`: French speakers round う; front rounded vowels do not help.
- `pitch-accent-awareness`: French has no lexical stress, so pitch accent is new but stress
  habits do not interfere (some positive transfer).
- `vowel-length-contrast`, `geminate-consonants`: new.
- `politeness-levels-overview`: tu and vous map onto plain and polite style only partly.
- `loanwords-and-wasei-eigo`: a few loans come from French (アンケート, アトリエ) [I].

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** Proved by listening and multiple choice, never by typed or
   spoken production:
   - `headline-grammar-recognition`, `kansai-ben-recognition`, `net-slang-recognition`,
     `strong-language-awareness`, `regional-dialect-recognition`, `regional-accents`,
     `script-historical-orthography` (added 9 Dec 2026),
     `classical-japanese-recognition`.
   - `script-historical-orthography` is a C1 reading concept, not script-track material. The
     engine identifies script concepts by the `script-` prefix (`docs/non-latin-foundation.md`
     §2.1), so it must be excluded from script cards and the A1 gate (open item for the
     foundation owner; reviews/ja.md B1).

   Two of them are grammar (`headline-grammar-recognition`, `classical-japanese-recognition`)
   and need the same recognition-only exemption from the "one productive use" rule as `ln.md`
   §12 (granted for round 1 by the pass-3 notes; confirm for Japanese).
   `plain-style-recognition` and `keigo-forms` are recognition first at their level and become
   productive through `casual-speech-production` (B1) and `business-keigo` (B2).
2. **Politeness grading.**
   - **Accept** です/ます everywhere it is polite enough; keigo where です/ます is expected.
   - **Flag, don't fail:** plain style in a task with no stated relationship; a keigo slip in
     a B1 service phrase; doubled keigo.
   - **Fail** only plain style to a stranger, customer or superior in a task that sets the
     relationship, with the social reason shown.
3. **Particles.** A dropped particle is accepted in casual tasks and flagged in formal
   writing; a wrong particle (に for で) is an error linked to its concept.
4. **Script tolerance.** An answer in kana where kanji are expected is accepted outside kanji
   tasks; a wrong kanji with the right reading is a spelling note, not a grammar error; spaces
   are ignored; variant okurigana and loanword spellings are accepted
   (`docs/languages/ja.md` §E.3).
5. **Spoken forms.** -てる, -ちゃう, ら-dropped potentials and って are accepted in casual
   tasks and flagged in formal writing.
6. **Attestation for slang and idiom.** As `ln.md` §12: slang, idioms and neologisms come only
   from expressions attested in Okiri's captions or a cited source.
7. **Kanji sets.** A `kanji-set-*` concept is proved by reading items over its kanji in real
   words (choose the reading, choose the word for a reading, read a caption without
   furigana), never by writing every kanji by hand.

---

## Judgement calls to verify

1. **The script gate.** Script concepts are filed as pronunciation (outside level-up, D8),
   with an engine rule that A1 cannot complete before `script-kana-reading-fluency`. The
   alternative is a new `script` category in `GapCategory`, which would change the validator
   and the app.
2. **A1 size (77, 17 in the script track).** If learners stall, move
   `counters-and-numbers`, `adjectives-before-nouns-ja` and `kanji-set-a1` (in part) to A2.
3. **Kanji per level** (~100, 300, 650, 1,000, 1,600, 2,136) and the share traced. The
   coverage figures are computed, the level sizes are planning numbers.
4. **Furigana fade rule** (three correct readings on two days, per word) and the A1 text
   policy (kana for words whose kanji are above the set): test with learners.
5. **JF Standard placements** tagged [I], starting with: the past tense and -たい at A1; the
   te-form and plain forms at A2; keigo recognition at B1 and production at B2; casual speech
   produced at B1.
6. **The DBJG-to-CEFR mapping** (Basic A1–B1, Intermediate B1–B2, Advanced C1) is mine.
7. **ら-dropped potentials accepted** in speech and casual writing: check with native
   reviewers how they should be flagged in formal writing tasks.
8. **Heritage placement:** a heritage level check rather than A1 (Japanese Americans, Nikkei
   in Brazil and Peru); receptive level may run two bands above productive.
9. **Kana order from Tatoeba** (written sentences) until the caption pool gives a spoken
   order; the katakana core is my selection because Tatoeba is skewed by トム.
10. **Gendered speech framing** in `first-person-and-speech-styles`: check with a reviewer
    that the framing (choices, not rules) reads as respectful to Japanese speakers and to
    learners of every gender.
11. **What the transcript can score** assumes the recogniser is not biased towards the
    expected answer and that comparison is in kana (`speaking-engine-design.md`).
12. **Vocabulary targets** (~3,500 at B1, ~6,000 at B2, ~10,000 at C1) are planning numbers.

13. **`script-historical-orthography` and the engine's `script-` prefix rule** (review B1,
    log D2). The id is kept; the `docs/non-latin-foundation.md` owner limits the prefix rule to
    A1–A2 ids or lists this id as an exception, or the owner allows a rename before content
    exists. Until then the engine would give it script cards. The foundation's ja row should read
    19 (18 `script-` ids plus `alphabet-and-spelling-aloud`).
14. **Level of `additive-dake-de-naku`** (B1, not B2; log D3): settle with the JF Standard or
    *Marugoto* B1 grammar inventory, which no pass opened.
15. **Bespoke mastery thresholds per concept** (review B4, log D6): every notes entry is scorable
    through its evidence profile; whether the owner wants a bespoke threshold for every concept
    at authoring time.
16. **wordfreq as the interim, server-side-only frequency bootstrap** (review B5, log D7),
    against `vocabulary-frequency-plan.md` §1.3 item 6 ("Do not use wordfreq"); no
    wordfreq-derived table ships in the app (`docs/curriculum/frequency/ja.md`).
17. **JLPT and CEFR** (review A14, log D8): read the JLPT CEFR reference page once jlpt.jp is
    back, then cite it [V] as a cross-check or remove the hedge.
18. **A2 and B1 load** (log D9): A2 has 61 concepts and B1 56; settle with learner pacing data
    (candidates to move in notes, Open questions item 2).
19. **Feed cannot prove five long-writing concepts** (review B2, log D11): `written-cohesion`,
    `structuring-an-argument`, `professional-writing-register`, `synthesis-of-sources`,
    `genre-conventions`, and the email half of `business-keigo`; the owner accepts lesson-only
    proof or a feed writing task is built.
20. **Index counts** (log D12): `docs/curriculum/README.md` still says 239 concepts for ja; it
    should read 267 (77/61/56/33/24/16), 228 counted for level-up. Outside this session's files.
21. **Recognition-only exemption** for `headline-grammar-recognition` and
    `classical-japanese-recognition` (grading note 1; log D13).
22. **Sources not checked** (log D14): the Leipzig Japanese licence (blocked for automated
    clients), BCCWJ commercial use (ask NINJAL), and pitch-accent data (UniDic and pyopenjtalk
    predictions only).
23. **No native review** (log D16): every Japanese form is [I]; the keigo classes, counter sound
    changes, the four re-levelled placements and the eight resolver additions most need a
    reference check before content is authored. The gendered-speech framing is call 10 (log D15).
24. **Migration choices nobody reviewed** (log D18): the coverage block's domain choices (for
    example `g-future-simple` n/a, `g-reflexive-middle` late, case realised by particles), the
    phonology file's IPA tables and minimal pairs, and the frequency file's version pin were made
    at the migration and seen by neither AI reviewer. **Resolved 9 Dec 2026:** checked by a third
    independent AI pass (reviewer C, `reviews/ja.md`, "Post-migration check (reviewer C)"); its
    fixes are applied there and it raised no new owner item. Still AI only (call 23).
---

## Sources

**Checked or computed in this session (8 December 2026):**
- **S1 Jōyō kanji table** (常用漢字表, Cabinet notice no. 2, 30 November 2010), Agency for
  Cultural Affairs: https://www.bunka.go.jp/kokugo_nihongo/sisaku/joho/joho/kijun/naikaku/kanji/
  (read today; the count of 2,136 was from the animCJK README, secondary; the 本表 front matter "字種 2136 字" was read in https://www.bunka.go.jp/kokugo_nihongo/sisaku/joho/joho/kijun/naikaku/pdf/joyokanjihyo_20101130.pdf on 2026-12-09 [V]).
- **S2 JF Standard for Japanese-Language Education**, the Japan Foundation:
  https://www.jfstandard.jpf.go.jp/ (read today: CEFR as its basis, the "Minna no Can-do"
  site, role-play tests up to B2).
- **S3 scriptin/kanji-frequency** (Dmitry Shpika), CC BY 4.0, data from Aozora Bunko,
  Japanese Wikipedia and Wikinews: https://scriptin.github.io/kanji-frequency/ and
  https://github.com/scriptin/kanji-frequency (data cloned and coverage computed today).
- **S4 KanjiVG** (Ulrich Apel), CC BY-SA 3.0, includes hiragana and katakana:
  https://github.com/kanjivg/kanjivg (licence and kana files read today).
- **S5 animCJK** svgsJa (7,368 characters) and svgsJaKana (187), Arphic Public License or LGPL:
  https://github.com/parsimonhi/animCJK (README read today).
- **S6 Tatoeba** Japanese sentence export (249,021 sentences; kana and kanji frequencies
  computed today): https://downloads.tatoeba.org/exports/per_language/jpn/jpn_sentences.tsv.bz2
- **S7 NINJAL BCCWJ frequency list** (free for research and education) and **CSJ** (paid
  licence): https://clrd.ninjal.ac.jp/bccwj/freq-list.html, https://clrd.ninjal.ac.jp/csj/
- **S8 UniDic** commercial-use page (modern written UniDic 2.x+ and spoken UniDic 2.2.x+ under
  GPL 2.0, LGPL 2.1 or modified BSD): https://clrd.ninjal.ac.jp/unidic/commerce_use.html

**From knowledge, not checked [I]:** Makino and Tsutsui, *A Dictionary of Basic,
Intermediate and Advanced Japanese Grammar*; Martin (1975) *A Reference Grammar of Japanese*;
Vance (2008) *The Sounds of Japanese*; the NHK accent dictionary (2016); the Agency for
Cultural Affairs keigo guidelines (2007) and *Reference Framework for Japanese Language
Education* (2021); modern kana usage (1986), okurigana rules (1973) and the loanword
guidance (1991); JLPT level descriptions and the pre-2010 test specifications; *Marugoto*.

**Repository documents:** `docs/curriculum/can-do.md`, `docs/curriculum-map.md`,
`docs/launch-languages.md`, `docs/redesign-pass3-notes.md` (non-Latin decisions),
`docs/curriculum/es.md` and `de.md` (format), `docs/curriculum/ko.md` (script-track format),
`docs/languages/ja.md` (engine, speech and sources).

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, added at the migration to the shared
standard (9 December 2026, session 8). One row per universal domain of STANDARD §3.3 (the
concepts that realise it, or `n/a` with the reason; `late:` where the first concept sits above
the domain's latest level), no `shared:` rows (all 103 shared ids of `can-do.md` §2 are in the
map [V computed: acceptance suite, 9 Dec 2026]) and `specific` rows for the Japanese concepts
that no domain or shared id covers, so every one of the 267 concepts is accounted for. The
domain choices are the migration agent's *(judgement)*; the Japanese-language claims in the
notes are [I]. Neither AI reviewer saw this block (`reviews/ja.md`, post-review changes;
judgement call 24, since checked by reviewer C: `reviews/ja.md`, post-migration check).

```coverage
g-nominal-classification | counters-and-numbers | No grammatical gender or noun class [I]; nouns are classified only by the counter (classifier) a numeral takes, taught from A1
g-determiners-definiteness | topic-particle-wa, subject-particle-ga, ko-so-a-do | No articles [I]; known against new information is carried by は and が, and pointing by the ko-so-a-do series
g-number | counters-and-numbers, plural-suffixes-tachi | Nouns are not marked for number [I]; numerals go through counters (A1); the optional -たち/-ら and 々 come at A2
g-personal-reference | names-and-san, omission-and-particle-dropping, first-person-and-speech-styles, jibun-reflexive | Pronouns are avoided: name or title + さん for "you", known persons omitted (A1); the first-person set and 自分 later [I]
g-present-nonpast | masu-form-present, verb-groups-dictionary-form, plain-forms | One non-past for present, habit and future; polite -ます at A1, the dictionary form and plain style at A2
g-core-irregular-verbs | masu-form-present, common-verbs, existence-aru-iru, verb-groups-dictionary-form | The two fully irregular verbs are する and 来る; a few others have one irregular form (行く: 行って; ある: plain negative ない) [I]; met as -ます chunks at A1 (with ある/いる), the verb groups at A2
g-copula-existential | copula-desu, existence-aru-iru | です/だ for identity and description; ある/いる for existence and location
g-possession | particle-no, existence-aru-iru | の for possession; "have" is N が ある/いる [I]
g-negation-basic | masu-past-and-negative, copula-desu | Negation is a verb or copula ending (-ません, じゃないです); short answers in the same forms
g-questions-basic | question-particle-ka, question-words-ja | か with no change of order; question words stay where the answer goes
g-modification-basic | i-adjectives, na-adjectives, adjectives-before-nouns-ja | Two adjective classes; no agreement; attributive before the noun
g-space-basic | particles-ni-e, particle-de, particles-kara-made | Postpositional particles; location nouns (上, 中, 前) in directions-vocab
g-modality-basic | tai-want-to, potential-form, obligation-nakereba | -たい at A1; ability (potential) and must (-なければ) at A2
g-future-near | masu-form-present, volitional-and-invitations, hazu-tsumori-beki | The non-past covers plans (A1); the volitional (A2) and つもり (B1) add intention
g-past-core | masu-past-and-negative, plain-forms | -ました at A1, plain -た at A2
g-past-aspect | te-iru, te-shimau, aspect-tokoro | No imperfective past tense [I]; -ていた (state or ongoing in the past) and completion through -てしまう and ところ
g-future-simple | n/a | No future tense distinct from the non-past [I]; plans and intention are in g-future-near (masu-form-present, volitional-and-invitations, hazu-tsumori-beki)
g-object-reference | object-particle-o, omission-and-particle-dropping | No object agreement and no separate object forms of pronouns [I]; personal pronouns are avoided, objects are marked by を and omitted when known
g-reflexive-middle | jibun-reflexive, transitive-intransitive-pairs | late: no reflexive verb form [I]; 自分 and the transitive/intransitive pairs (the Japanese middle) are N4-level material placed at B1 (DBJG Basic [I])
g-imperative | kudasai-requests, te-requests-permission, imperative-and-prohibitive-forms | Requests by -てください first (A1–A2); the plain imperative and な prohibitive at B1
g-comparison | comparison-yori-hou | より, のほうが, いちばん, 同じぐらい and ほど with a negative
g-adverbs | adverbs-and-naru | -く and -に adverbs from the two adjective classes, with なる
g-time-relations | time-clauses-toki-mae-ato, te-form, te-iru, aspect-tokoro | 前 and 後, -てから (A2); in progress with -ている; just did with -たところ (B1)
g-deixis | ko-so-a-do | The three-way ko-so-a-do series
g-quantity | counters-and-numbers, counters-extended, dake-shika-bakari | Counters and quantifier position; だけ, しか…ない, ばかり
g-relative-basic | noun-modifying-clauses | Prenominal clauses with no relative pronoun
g-necessity-obligation | obligation-nakereba, hou-ga-ii-advice, hazu-tsumori-beki | -なければならない, -たほうがいい, べき
g-word-order-clauses | sov-predicate-final, noun-modifying-clauses, wa-ga-contrast-and-focus | Verb-final in every clause, modifiers before the head, topic-comment with は
g-case-system | subject-particle-ga, object-particle-o, particles-ni-e, particle-de, particle-no, particles-kara-made | Case is marked by postposed particles, not by inflection [I]; all core particles are A1
g-conditional-hypothesis | conditionals-tara-to, conditionals-ba-nara | -たら and と at A2; -ば and なら at B1
g-mood-intro | volitional-and-invitations, deshou-probability, evidentials-sou-rashii-mitai | No subjunctive [I]; irrealis and attitude are marked by the volitional and by modal and evidential auxiliaries
g-anteriority-past | time-clauses-toki-mae-ato, te-iru | No pluperfect [I]; relative tense in subordinate clauses (V-た + 後で, V-た とき) and -ていた do the work
g-pronoun-system-extended | ko-so-a-do, question-words-ja, particle-no, indefinites-ka-mo | これ/それ/あれ as pronouns, question words, の as a pronoun, 何か/誰も indefinites
g-relative-extended | noun-modifying-clauses, nominaliser-no-koto | One prenominal clause type for every role, no relative pronouns [I]; nominalised clauses with の and こと
g-nonfinite-basic | te-form, nominaliser-no-koto, purpose-ni-iku, nagara-while | The te-form converb, nominalisation, V-stem に行く, -ながら
g-reported-speech-basic | quotation-to-iu-tte, to-omou-thinking | と言う and って; と思う
g-negation-extended | indefinites-ka-mo, dake-shika-bakari, zu-ni-and-written-negatives, partial-negation-towa-kagiranai | Negative polarity (誰も…ない, しか…ない), -ないで/-ずに, partial negation
g-passive | passive-form, causative-passive | Direct and indirect (adversative) passive at B1, causative-passive at B2
g-counterfactual-past | counterfactual-and-regret | -ばよかった and unreal past conditionals
g-mood-full | evidentials-sou-rashii-mitai, explanatory-wake-mono, certainty-ni-chigainai, risk-kanenai-osore | No subjunctive [I]; the full set of modal and evidential auxiliaries
g-reported-speech-full | embedded-questions, quotation-to-iu-tte, evidentials-sou-rashii-mitai | Embedded questions with か; no tense backshift [I]; hearsay そうだ
g-future-anteriority | conditionals-tara-to, time-clauses-toki-mae-ato | No future perfect [I]; V-たら and V-た + 後 (relative past in a future frame) do the work
g-causative | causative-form, causative-passive | -させる (B1), -させられる (B2)
g-information-structure | wa-ga-contrast-and-focus, topic-particle-wa, ko-so-a-in-discourse | Contrastive は, exhaustive が, the のは…だ cleft, afterthought order
g-nonfinite-advanced | renyou-chuushi-written-linking, compound-verbs, zu-ni-and-written-negatives | The suspended stem form, compound verbs, -ずに
g-indefinites | indefinites-ka-mo | Question word + か/も/でも
g-literary-forms | written-plain-style-dearu, renyou-chuushi-written-linking, classical-japanese-recognition, script-historical-orthography | である style (B2), written ず and ぬ (B2), classical forms and old spellings (C1–C2, recognition only)
g-sequence-of-tenses | time-clauses-toki-mae-ato, quotation-to-iu-tte | No tense agreement [I]; subordinate tense is relative to the main clause, and quotations keep their own tense
g-formal-syntax | advanced-formal-patterns, written-plain-style-dearu, compound-particles | Formal compound particles (に対して, によって) and the N1-type written patterns
g-aspectual-periphrases | te-iru, te-miru-try, te-shimau, te-oku-te-aru, te-iku-te-kuru, compound-verbs | Aspect is carried by te-form auxiliaries and compound verbs from A2
g-nominal-style | kango-compounds, headline-grammar-recognition, advanced-formal-patterns | Sino-Japanese nominal compounds and condensed headline style
p-segmental-inventory | japanese-five-vowels, japanese-r-flap, tsu-fu-and-palatal-consonants, voicing-contrast-ja, geminate-consonants, vowel-devoicing, moraic-n | Five pure vowels, the flap, the allophones つ ふ し ち ひ, voicing, っ and ん
p-sound-spelling | script-dakuten-handakuten, script-small-kana-yoon, script-sokuon-and-long-vowels, script-particle-spellings, script-furigana-reading, script-kana-reading-fluency | Kana to mora with the listed exceptions; kanji readings by word through furigana
p-alphabet-script | script-writing-system, script-hiragana-group-1, script-hiragana-group-2, script-hiragana-confusables, script-katakana-core, script-katakana-rest-and-extended, script-katakana-confusables, script-kanji-basics, script-stroke-order-basics, script-japanese-input, alphabet-and-spelling-aloud, script-vertical-text | The script track; spelling aloud is done in kana (gojūon order)
p-prosody-word | mora-timing, vowel-length-contrast, pitch-accent-awareness, pitch-accent-tokyo, pitch-in-compounds-and-phrases | Mora timing and length (A1); Tokyo pitch accent, not stress or tone
p-intonation | question-intonation, phrase-intonation-ja, expressive-intonation, prosody-for-precision | Question rise, downstep, final-particle tunes, expressive contours
p-connected-speech | compound-sound-changes, fast-speech-reductions, reading-aloud-rhythm | Rendaku and counter changes, reductions; the grammar-side contractions are spoken-contractions
p-varieties | kansai-ben-recognition, regional-dialect-recognition, regional-accents | Kansai from B2, other dialects from C1, accents at C2 (recognition only)
r-address-system | greetings-politeness, politeness-levels-overview, names-and-san, set-phrases-aisatsu | Politeness levels and name + さん from A1; keigo in r-register-levels
r-spoken-vs-written | plain-style-recognition, informal-messages, written-plain-style-dearu, formal-register | Casual speech heard (A2), messages, である style
r-register-levels | politeness-levels-overview, uchi-soto, casual-speech-production, keigo-forms, business-keigo, register-switching | The scale from casual through です/ます to keigo
r-informal-and-youth | net-slang-recognition, strong-language-awareness, online-tone-and-register, casual-sentence-particles | Net slang and rudeness recognised; casual particles
v-variety-and-borrowing | loanwords-and-wasei-eigo, regional-dialect-recognition | Loanwords and wasei-eigo from A2; regional words at C1
v-confusable-verbs | giving-receiving-objects, transitive-intransitive-pairs, false-friends, synonym-precision | あげる/くれる/もらう, transitive/intransitive pairs, loanword false friends, synonyms across the three lexical layers
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, business-and-economy-vocab, institutional-and-diplomatic-register | Admin words (B1), news and business words (B2), institutional register (C2)
specific | particles-to-mo, noun-lists-ya-ka-toka, tari-tari-lists, shi-listing-reasons, additive-dake-de-naku | Coordination and listing (interim G17): と and も, や/か/とか, -たり-たり, -し, だけでなく
specific | kara-node-reason, kedo-ga-but, noni-despite, te-mo-even-if, tame-ni-purpose-cause, okage-sei-cause, uchi-ni-while, ba-hodo-and-degree, you-ni-naru-suru | Adverbial subordination (interim G18): reason, contrast, concession, purpose, evaluative cause, while, degree, change of state
specific | sentence-final-ne-yo, n-desu-explanatory, aizuchi-backchannel, spoken-contractions, ellipsis-and-implicature | Listener talk (interim G27, G28): final ね and よ, explanatory のだ/んです, backchannel, spoken contractions, ellipsis
specific | experience-ta-koto-ga-aru, sugiru-yasui-nikui, you-to-suru-attempt, koto-ni-naru-suru, te-hoshii-and-tagaru, te-giving-receiving | Verb patterns with no universal domain: experience, excess and ease, attempt, decisions, wanting others to act, benefactive giving and receiving
specific | o-go-beautifying-prefix, indirectness-and-refusals | Politeness as grammar and indirect refusal (interim G29, R1)
specific | native-and-sino-numbers, onomatopoeia-everyday, mimetics-extended, yojijukugo, annual-events-and-religion-vocab | Two number series, ideophones, four-character compounds, culture-bound vocabulary (interim V3, V4, G26)
specific | kanji-set-a1, kanji-set-a2, kanji-set-b1, kanji-set-b2, kanji-set-c1, kanji-set-c2 | The kanji reading sets per level (§ Kanji frequency plan)
```

### Interim completeness check (moved from the notes)

The item-by-item check against the interim checklist (`docs/curriculum/notes/README.md` §5), as
the author wrote it and the resolver updated it on 9 December 2026, kept here unchanged except
for section references.


Checklist from the interim `notes/README.md` §5. "Added" means added to the map on 9 December 2026.

**Grammar (G)**

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-desu`, `existence-aru-iru`, `i-adjectives`, `na-adjectives`, `particles-ni-e` | Zero copula in casual speech is in `copula-desu` and `plain-style-recognition` |
| G2 | Nominal marking | `topic-particle-wa`, `subject-particle-ga`, `object-particle-o`, `particles-ni-e`, `particle-de`, `particle-no`, `counters-and-numbers`; **added: `plural-suffixes-tachi`** | No gender, articles or case inflection; case is particles; number is optional (-たち); classifiers are counters |
| G3 | Pronouns, pro-drop | `ko-so-a-do`, `particle-no` (possessive), `names-and-san` (avoiding あなた), `first-person-and-speech-styles`, `omission-and-particle-dropping`; **added: `jibun-reflexive`** | Personal pronouns are avoided more than in any launch language [I]; the name or title replaces "you" |
| G4 | Verb agreement and person | N/A for agreement: verbs do not inflect for person or number [I]. Person is signalled by politeness, giving-receiving direction and the first-person-only -たい and feeling adjectives: `giving-receiving-objects`, `te-giving-receiving`, `feelings-vocab`; **added: `te-hoshii-and-tagaru`** | |
| G5 | Present / non-past | `masu-form-present`, `plain-forms`, `verb-groups-dictionary-form` | |
| G6 | Past / perfective | `masu-past-and-negative`, `plain-forms` | |
| G7 | Future / intention | `masu-form-present` (non-past for future), `volitional-and-invitations`, `hazu-tsumori-beki`, `to-omou-thinking` | |
| G8 | Aspect | `te-iru`, `te-shimau`, `te-oku-te-aru`, `aspect-tokoro`; **added: `te-miru-try`, `te-iku-te-kuru`, `compound-verbs`**; **resolver added: `you-to-suru-attempt`**; `aspect-tokoro` re-levelled to B1 | |
| G9 | Negation, negative pronouns, scope | `masu-past-and-negative`, `plain-forms`, `zu-ni-and-written-negatives`; **added: `indefinites-ka-mo`, `dake-shika-bakari`**; contrastive は under negation in **added `wa-ga-contrast-and-focus`**; **resolver added: `partial-negation-towa-kagiranai`** (partial negation) | |
| G10 | Questions | `question-particle-ka`, `question-words-ja`, `embedded-questions`, `question-intonation`; tag-like ね and でしょう in `sentence-final-ne-yo`, `deshou-probability` | |
| G11 | Imperatives, requests, prohibitions, hortatives | `kudasai-requests`, `te-requests-permission`, `volitional-and-invitations`, `polite-requests`; **added: `imperative-and-prohibitive-forms`** | |
| G12 | Modality | `potential-form`, `obligation-nakereba`, `te-requests-permission` (permission), `tai-want-to`, `hazu-tsumori-beki`, `deshou-probability`, `evidentials-sou-rashii-mitai`; **added: `hou-ga-ii-advice`, `te-hoshii-and-tagaru`**; **resolver added: `certainty-ni-chigainai`, `risk-kanenai-osore`** | かもしれない is in `expressing-opinion` and `hedging-and-nuance` |
| G13 | Comparison, superlative, equality | `comparison-yori-hou` (**re-described**: adds 同じぐらい and ほど with a negative), `ba-hodo-and-degree` | |
| G14 | Quantity | `native-and-sino-numbers`, `numbers-time`, `counters-and-numbers`, `compound-sound-changes`; **added: `dake-shika-bakari`**; **resolver added: `counters-extended`** (冊, 台, 匹/頭/羽, 着, 足, 件, 〜目/〜番目, 〜ずつ); ぐらい/くらい in `counters-and-numbers` | Quantifier position (number after the noun and particle) is in `counters-and-numbers` |
| G15 | Space, motion, direction | `particles-ni-e`, `particle-de`, `particles-kara-made`, `directions-vocab`, `purpose-ni-iku`; **added: `te-iku-te-kuru`**; route and departure を in `object-particle-o` (re-described by the resolver) | |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-toki-mae-ato`, `te-form` (sequence), `nagara-while`, `uchi-ni-while`, `counters-and-numbers` (〜回, 〜時間); -てから in `te-form`, 間/間に in `time-clauses-toki-mae-ato`, ごろ in `counters-and-numbers` (resolver); `uchi-ni-while` re-levelled to B1 | |
| G17 | Coordination | `particles-to-mo`, `te-form`, `kedo-ga-but`, `everyday-connectors`, `shi-listing-reasons`, `tari-tari-lists`; **added: `noun-lists-ya-ka-toka`**; **resolver added: `additive-dake-de-naku`** | |
| G18 | Adverbial subordination | `kara-node-reason`, `time-clauses-toki-mae-ato`, `tame-ni-purpose-cause`, `you-ni-naru-suru`, `noni-despite`, `te-mo-even-if`, `conditionals-tara-to`, `cause-and-consequence`; **resolver added: `okage-sei-cause`** (evaluative cause); わりに in `ba-hodo-and-degree` | |
| G19 | Relative clauses | `noun-modifying-clauses` | No relative pronoun; prenominal clause |
| G20 | Complement clauses, reported speech, indirect questions | `nominaliser-no-koto`, `quotation-to-iu-tte`, `to-omou-thinking`, `embedded-questions`, `koto-ni-naru-suru`; `koto-ni-naru-suru` re-levelled to B1 | |
| G21 | Conditionals | `conditionals-tara-to`, `conditionals-ba-nara`, `ba-hodo-and-degree`; **added: `counterfactual-and-regret`** | |
| G22 | Voice and valency | `passive-form`, `causative-form`, `causative-passive`, `transitive-intransitive-pairs`, `te-giving-receiving` (benefactive); reciprocal -合う in **added `compound-verbs`** | No applicative; the benefactive auxiliaries do that work [I] |
| G23 | Mood, evidentials | `evidentials-sou-rashii-mitai`, `deshou-probability`, `explanatory-wake-mono`, `n-desu-explanatory` | No subjunctive; evidentiality is grammaticalised as auxiliaries [I] |
| G24 | Non-finite forms | `te-form`, `masu-form-present` (stem), `nagara-while`, `zu-ni-and-written-negatives`, `nominaliser-no-koto`, `purpose-ni-iku`; **added: `renyou-chuushi-written-linking`**; `zu-ni-and-written-negatives` re-levelled to B1 (spoken -ないで/-ずに) | The te-form is the converb; serial verbs N/A, compound verbs cover verb-verb sequences |
| G25 | Information structure | `sov-predicate-final`, `topic-particle-wa`, `subject-particle-ga`, `omission-and-particle-dropping`; **added: `wa-ga-contrast-and-focus`** | Clefts (〜のは〜だ) and afterthought order are in the added concept |
| G26 | Word formation | `kango-compounds`, `word-building` (**re-described**), `compound-sound-changes`, `onomatopoeia-everyday`, `loanwords-and-wasei-eigo`, `yojijukugo`, `common-verbs` (する verbs); **added: `compound-verbs`, `mimetics-extended`** | Reduplication: 々 in `plural-suffixes-tachi`, mimetic doubling in `mimetics-extended` |
| G27 | Discourse and sentence-final particles | `sentence-final-ne-yo`, `casual-sentence-particles`, `aizuchi-backchannel`, `spoken-fillers`, `first-person-and-speech-styles` (ぞ, ぜ, わ recognised) | |
| G28 | Ellipsis, cohesion, reference | `omission-and-particle-dropping`, `ellipsis-and-implicature`, `written-cohesion`; **added: `ko-so-a-in-discourse`** | |
| G29 | Honorific morphology | `politeness-levels-overview`, `keigo-forms`, `business-keigo`, `uchi-soto`, `names-and-san`, `formal-register`; **added: `o-go-beautifying-prefix`** | |
| G30 | Literary, archaic, formal-written (recognition) | `written-plain-style-dearu`, `zu-ni-and-written-negatives`, `advanced-formal-patterns`, `headline-grammar-recognition`, `classical-japanese-recognition`; **added: `renyou-chuushi-written-linking`, `script-historical-orthography`**; written ず、 and ぬ now in `renyou-chuushi-written-linking`; N1-type inventory in `advanced-formal-patterns` (resolver) | |

**Pronunciation (P), vocabulary (V), register (R), script (S)**

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `japanese-five-vowels`, `japanese-r-flap`, `geminate-consonants`, `moraic-n`, `vowel-devoicing`; **added: `tsu-fu-and-palatal-consonants`**; **resolver added: `voicing-contrast-ja`** (か/が, た/だ, ぱ/ば; affricated ざ and nasal が recognised) | Small against full-size kana (きゃ/きや) is in `script-small-kana-yoon` |
| P2 | Length, pitch accent | `mora-timing`, `vowel-length-contrast`, `pitch-accent-awareness`, `pitch-accent-tokyo`, `pitch-in-compounds-and-phrases` | Pitch accent, not stress or tone |
| P3 | Connected speech | `compound-sound-changes` (rendaku, counter changes), `fast-speech-reductions`, `spoken-contractions`, `vowel-devoicing` | |
| P4 | Intonation | `question-intonation`, `phrase-intonation-ja`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | the 16 A1 `script-` concepts, `script-vertical-text`, `reading-aloud-rhythm` | `script-historical-orthography` (C1) is reading material, not part of the A1 track, although its id has the `script-` prefix (judgement call 13) |
| P6 | Regional accents (recognition) | `kansai-ben-recognition`, `regional-dialect-recognition`, `regional-accents` | |
| V1 | Shared vocabulary ids of `can-do.md` §2 | All 39 shared vocabulary ids (and all 103 shared ids of every category) are present at their default levels [V computed: compared against the map today] | No shared id left out |
| V2 | Cumulative lemma target per level | Map § Vocabulary targets: ~1,000 / 2,000 / 3,500 / 6,000 / 10,000 / 15,000+; rank bands in `docs/curriculum/frequency/ja.md` | Planning numbers |
| V3 | Word formation and collocation | `kango-compounds`, `word-building`, `verb-noun-collocations`, `yojijukugo`, `compound-sound-changes`; added `compound-verbs`, `mimetics-extended` | |
| V4 | Culture-bound vocabulary | `family-vocab` (two sets), `set-phrases-aisatsu`, `names-and-san`, `housing-vocab`, `everyday-admin-vocab`; **added: `annual-events-and-religion-vocab`** | |
| R1 | Address and politeness | `greetings-politeness`, `politeness-levels-overview`, `names-and-san`, `uchi-soto`, `keigo-forms`, `business-keigo`, `polite-requests` | |
| R2 | Spoken vs written, online | `informal-messages`, `online-comments-and-replies`, `online-tone-and-register`, `written-plain-style-dearu`, `headline-grammar-recognition`, `professional-writing-register` | |
| R3 | Varieties, code-switching | `kansai-ben-recognition`, `regional-dialect-recognition`, `social-meaning-of-variation`, `loanwords-and-wasei-eigo`, `first-person-and-speech-styles` | English code-mixing is mostly through loanwords [I] |
| R4 | Strong language and taboo | `strong-language-awareness`, `net-slang-recognition`; rudeness recognition from B1 in `first-person-and-speech-styles` (お前, てめえ) and `imperative-and-prohibitive-forms` (plain imperative addressed to the learner) (resolver) | Rudeness is mostly register and pronouns [I] |
| S1 | Script track | 16 A1 `script-` concepts, `alphabet-and-spelling-aloud`, `script-vertical-text`, the `kanji-set-*` series; **added: `script-historical-orthography`** | Reading gate: `script-kana-reading-fluency`; `script-historical-orthography` is C1 recognition reading; the engine must not treat it as script-track material (judgement call 13) |
| S2 | Typing and input | `script-japanese-input` | Romaji, flick and kanji conversion |
| S3 | Reading aids and fading | `script-furigana-reading`; fade rules in the map's § Script track and `docs/non-latin-foundation.md` §4 [V-doc] | Romaji off after the gate; furigana per word |

**Japanese-specific concepts beyond the checklist**

- **Politeness as grammar:** `politeness-levels-overview`, `plain-forms`, `plain-style-recognition`,
  `casual-speech-production`, `keigo-forms`, `business-keigo`, `o-go-beautifying-prefix`,
  `uchi-soto`, `register-switching`.
- **Giving and receiving:** `giving-receiving-objects`, `te-giving-receiving`, `te-hoshii-and-tagaru`.
- **Topic and subject:** `topic-particle-wa`, `subject-particle-ga`, `wa-ga-contrast-and-focus`.
- **Counters (classifiers):** `counters-and-numbers`, `native-and-sino-numbers`,
  `compound-sound-changes`.
- **Sound symbolism (ideophones):** `onomatopoeia-everyday`, `mimetics-extended`.
- **Pitch accent and mora timing:** `mora-timing`, `pitch-accent-awareness`, `pitch-accent-tokyo`,
  `pitch-in-compounds-and-phrases`.
- **Transitivity pairs:** `transitive-intransitive-pairs`, `te-oku-te-aru`.
- **Listener talk:** `aizuchi-backchannel`, `sentence-final-ne-yo`, `casual-sentence-particles`,
  `ellipsis-and-implicature`, `indirectness-and-refusals`.
- **Three lexical layers and kanji:** `kango-compounds`, `loanwords-and-wasei-eigo`,
  `synonym-precision`, `yojijukugo`, `kanji-set-a1` to `kanji-set-c2`.
- **Not applicable to Japanese:** noun classes, grammatical gender, tones, articles,
  serial verbs, person agreement, subjunctive [I].

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Japanese bundle loaded by language code; they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (77 concepts)

```concepts
sov-predicate-final | Word order: the predicate comes last | grammar | A1 | script-hiragana-group-1, script-particle-spellings | cando.a1.grammar, cando.a1.speaking | The verb, adjective or noun plus copula comes last; the phrases before it are marked by particles and can move; subjects and objects the listener already knows are left out
copula-desu | The polite copula desu | grammar | A1 | sov-predicate-final | cando.a1.grammar, cando.a1.speaking | Noun plus です for is; じゃないです and じゃありません in speech, ではありません in formal writing, for is not; でした for was; the copula disappears in casual speech
topic-particle-wa | The topic particle wa | grammar | A1 | sov-predicate-final | cando.a1.grammar, cando.a1.speaking | Marks what the sentence is about, introduces yourself and changes or contrasts the topic; written は and said wa
subject-particle-ga | The subject particle ga | grammar | A1 | topic-particle-wa | cando.a1.grammar | Marks the subject for new information, question words as subjects and the subject of ある, いる, 好き and 分かる; the wa and ga choice starts here and returns at B1
object-particle-o | The object particle o | grammar | A1 | sov-predicate-final | cando.a1.grammar | Marks the direct object; written を and said o; often dropped in casual speech; を also marks the route of motion (N を歩く, N を渡る) and the place left (N を出る, N を降りる), contrasted with から; route and departure recognised at A1 and produced from A2 in travel tasks
particles-ni-e | Ni and e: destination, location and time | grammar | A1 | sov-predicate-final | cando.a1.grammar | に for where you go, where something is and clock times and dates; へ (said e) for direction; words like 今日 and 明日 take no particle
particle-de | De: place of action and means | grammar | A1 | particles-ni-e | cando.a1.grammar | で for where an action happens and for by means of; the ni against de choice
particle-no | No: linking nouns | grammar | A1 | sov-predicate-final | cando.a1.grammar | の between nouns for possession, origin and description, and の standing in for a noun already known
particles-to-mo | To and mo: and, with, also | grammar | A1 | topic-particle-wa | cando.a1.grammar | と joins a complete list of nouns and means with; も replaces は, が or を for also and too
particles-kara-made | Kara and made: from and until | grammar | A1 | particles-ni-e | cando.a1.grammar | From and until for times and places, as in opening hours and journeys
question-particle-ka | Questions with ka | grammar | A1 | copula-desu | cando.a1.grammar, cando.a1.interaction | か at the end of a polite sentence makes a question, with no change of word order; in casual speech a rise alone does it
question-words-ja | Question words | grammar | A1 | question-particle-ka | cando.a1.grammar, cando.a1.interaction | 何 (なに and なん), 誰, どこ, いつ, どう, どうして and the spoken なんで, いくら and いくつ, placed where the answer would go
ko-so-a-do | Kore, sore, are, dore | grammar | A1 | sov-predicate-final | cando.a1.grammar, cando.a1.interaction | The three-way demonstrative series (near me, near you, away from both) for things, places and directions, with the question form
masu-form-present | Polite verbs: the masu form | grammar | A1 | sov-predicate-final | cando.a1.grammar, cando.a1.speaking | The polite non-past -ます for habits, plans and the future, learnt per verb before the verb groups are taught at A2
masu-past-and-negative | Polite past and negative | grammar | A1 | masu-form-present | cando.a1.grammar, cando.a1.speaking | -ました, -ません and -ませんでした; enough to say and post what you did
i-adjectives | I-adjectives | grammar | A1 | copula-desu | cando.a1.grammar | Adjectives ending in -い conjugate themselves: -くない for not and -かった for past, with です added for politeness; いい becomes よくない
na-adjectives | Na-adjectives | grammar | A1 | copula-desu | cando.a1.grammar | Adjectives that take な before a noun and conjugate through the copula; 好き and 嫌い are among them
adjectives-before-nouns-ja | Adjectives and nouns before nouns | grammar | A1 | i-adjectives,  na-adjectives | cando.a1.grammar | An i-adjective goes straight before the noun, a na-adjective takes な and a noun takes の
existence-aru-iru | Aru and iru: there is, I have | grammar | A1 | subject-particle-ga,  masu-form-present | cando.a1.grammar, cando.a1.interaction | ある for things and いる for people and animals, with location marked by に; possession with ある
tai-want-to | Wanting to do: -tai | grammar | A1 | masu-form-present | cando.a1.grammar, cando.a1.speaking | The masu stem plus -たい for what you want to do, -たいです in polite speech; ほしい for wanting a thing
kudasai-requests | Asking with kudasai | grammar | A1 | object-particle-o | cando.a1.grammar, cando.a1.interaction | Noun plus をください to ask for something, and a few fixed -てください chunks (wait a moment, please say it again) before the te-form is taught
counters-and-numbers | Counters | grammar | A1 | native-and-sino-numbers | cando.a1.grammar, cando.a1.vocabulary | Counters for things, people, flat things, long things, cups, floors and age, with the sound changes of the most frequent ones; the number goes after the noun and particle; ぐらい or くらい for about an amount and ごろ for about a point in time
sentence-final-ne-yo | Ne and yo at the end of a sentence | grammar | A1 | copula-desu | cando.a1.grammar, cando.a1.interaction | ね asks for or assumes agreement, よ gives information the listener lacks; heard in almost every spoken sentence
omission-and-particle-dropping | Leaving things out | grammar | A1 | topic-particle-wa,  object-particle-o | cando.a1.grammar, cando.a1.listening | Natives leave out known subjects and objects, and drop は, が and を in casual speech; learners hear it from day one and the grader accepts it in casual tasks
everyday-vocab | Core everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Core high-frequency words for people, objects and daily life, from the spoken frequency list
native-and-sino-numbers | Two sets of numbers | vocabulary | A1 | - | cando.a1.vocabulary | Sino-Japanese numbers (いち, に, さん) for money, time, dates and most counters; native numbers (ひとつ, ふたつ) to ten for things; four and seven have two readings each
numbers-time | Numbers, prices and time | vocabulary | A1 | native-and-sino-numbers | cando.a1.vocabulary, cando.a1.listening | Prices in yen with 万 as the ten-thousand unit, telling the time (分 read ふん or ぷん), and the year, month and day order
family-vocab | Family words | vocabulary | A1 | - | cando.a1.vocabulary | Two sets of family words: plain ones for your own family when talking to outsiders (母, 父) and polite ones for other families and for addressing your own (お母さん)
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Common dishes, drinks and meals, convenience-store food and restaurant words
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects, the entrance where shoes come off, and Western-style and tatami rooms
colors-vocab | Colours | vocabulary | A1 | adjectives-before-nouns-ja | cando.a1.vocabulary | Colour words: the few that are i-adjectives (赤い, 青い) and the many that are nouns used with の
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, and saying where it hurts
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Clothes and the different verbs for wearing by body part (着る, はく, かぶる)
weather-vocab | Weather and seasons | vocabulary | A1 | - | cando.a1.vocabulary | Weather, temperature and the four seasons, including the rainy season
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | The convenience store, the station and its exits, shops, the hospital and their signs
directions-vocab | Directions and position | vocabulary | A1 | places-town-vocab,  particles-ni-e | cando.a1.vocabulary, cando.a1.interaction | Right, left, front, behind, next to and straight on, with position nouns joined by の and に
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, and the habit of addressing people by role (先生, 店員さん)
days-months-seasons | Days, months and dates | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days of the week, months as numbers plus 月 (with 四月 and 九月 read しがつ and くがつ), and the irregular day readings (一日, 二日, 二十日)
common-adjectives | Common adjectives | vocabulary | A1 | i-adjectives | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | masu-form-present | cando.a1.vocabulary | The most frequent verbs, including the する family that turns nouns into verbs
kanji-set-a1 | The first 100 kanji | vocabulary | A1 | script-kanji-basics, script-furigana-reading | cando.a1.reading, cando.a1.vocabulary | About 100 kanji chosen by frequency in speech and news plus the numbers and weekdays, recognised in their A1 words with furigana fading per word; about 80 of them traced
script-writing-system | How Japanese is written | pronunciation | A1 | - | cando.a1.reading, cando.a1.writing | Three scripts in one sentence: hiragana for grammar and native words, katakana for loanwords and emphasis, kanji for most content words; no spaces between words; horizontal left to right on screens, vertical right to left in books and manga
script-hiragana-group-1 | The 20 most frequent hiragana | pronunciation | A1 | script-writing-system | cando.a1.reading, cando.a1.phonology | い は の た に な て し を る か と す ま こ う れ ん ら く: the most frequent letters in running text, which spell the particles and the です and ます endings; taught sound first, one mora per letter
script-hiragana-group-2 | The other 26 hiragana | pronunciation | A1 | script-hiragana-group-1 | cando.a1.reading, cando.a1.phonology | も よ あ り そ き さ け ち つ お え せ わ め ろ や み ね ほ へ む ひ ふ ゆ ぬ, completing the 46 basic letters; the kana table is shown as a map once every letter is known
script-dakuten-handakuten | Voicing marks | pronunciation | A1 | script-hiragana-group-1 | cando.a1.reading, cando.a1.phonology | Two dots voice a consonant (か to が, さ to ざ, た to だ, は to ば) and the small circle turns the は row into ぱ; じ and ぢ, ず and づ sound alike
script-small-kana-yoon | Combined sounds with small ya, yu, yo | pronunciation | A1 | script-hiragana-group-2 | cando.a1.reading, cando.a1.phonology | A small ゃ, ゅ or ょ after an i-row letter makes one mora (きゃ, しゅ, ちょ); size matters, since full-size きや is two morae
script-sokuon-and-long-vowels | Small tsu and long vowels in kana | pronunciation | A1 | script-hiragana-group-2,  mora-timing | cando.a1.reading, cando.a1.phonology | Small っ marks a held consonant worth one beat; long vowels are spelled with a vowel letter (おかあさん, おとうさん, せんせい with a long e); both change meaning
script-particle-spellings | Wa, e and o spelled ha, he and wo | pronunciation | A1 | script-hiragana-group-1 | cando.a1.reading | The particles are spelled は, へ and を but said wa, e and o; everywhere else the letters keep their usual sounds
script-hiragana-confusables | Hiragana that look alike | pronunciation | A1 | script-hiragana-group-2,  script-dakuten-handakuten | cando.a1.reading | Minimal-pair reading for the look-alike sets さ/ち/き, ぬ/め, ね/れ/わ, る/ろ, は/ほ, い/り, こ/に/た and う/つ, and small against full-size や ゆ よ つ
script-katakana-core | Katakana for common loanwords | pronunciation | A1 | script-hiragana-group-2 | cando.a1.reading, cando.a1.phonology | The katakana of the most frequent loanwords first (ア イ ク コ シ ス タ テ ト ニ フ マ ラ リ ル レ ロ ン), with the long-vowel bar and small ッ, always read in real words
script-katakana-rest-and-extended | All katakana and the extended combinations | pronunciation | A1 | script-katakana-core,  script-small-kana-yoon | cando.a1.reading | The remaining katakana, the combinations used only for foreign sounds (ティ, ファ, ウィ, ヴ), and katakana for emphasis and sound words
script-katakana-confusables | Katakana that look alike | pronunciation | A1 | script-katakana-rest-and-extended | cando.a1.reading | シ/ツ and ソ/ン (decided by stroke direction), ク/ケ/タ, ワ/ウ/フ, ス/ヌ, チ/テ, ユ/コ, ア/マ and ノ/メ, and the katakana-hiragana pairs カ/か, リ/り and ヘ/へ
script-kanji-basics | What a kanji is | pronunciation | A1 | script-writing-system | cando.a1.reading | A kanji carries a meaning and one or more readings: on readings (from Chinese, mostly in compounds) and kun readings (native words, often with kana endings, okurigana); recurring components hint at meaning
script-stroke-order-basics | Strokes and stroke order | pronunciation | A1 | script-kanji-basics,  script-hiragana-group-1 | cando.a1.writing | The school stroke-order rules (top to bottom, left to right, horizontal before a crossing vertical, centre before sides), the three stroke endings (stop, hook, sweep) and stroke counts, practised by finger tracing
script-furigana-reading | Reading with furigana | pronunciation | A1 | script-kanji-basics,  script-hiragana-group-2 | cando.a1.reading | Small kana beside a kanji word show its reading in that word; the same kanji reads differently in different words, so furigana belongs to the word, not the character
script-japanese-input | Typing Japanese | pronunciation | A1 | script-hiragana-group-2 | cando.a1.writing, cando.a1.online | Romaji input that becomes kana as you type, the 12-key flick keyboard, and choosing the right kanji from the conversion candidates; nn for ん and a doubled consonant for っ
script-kana-reading-fluency | Reading kana without romaji | pronunciation | A1 | script-hiragana-confusables,  script-katakana-confusables,  script-small-kana-yoon,  script-sokuon-and-long-vowels,  script-particle-spellings | cando.a1.reading, cando.a1.mediation | Reading whole words, signs, menus and captions in kana at speed with no romaji; the checkpoint where romaji switches off by default
alphabet-and-spelling-aloud | The kana table and spelling your name | pronunciation | A1 | script-katakana-core | cando.a1.writing, cando.a1.phonology | The gojūon order used in dictionaries and lists, writing your own name in katakana as natives would, and the furigana line on forms
japanese-five-vowels | Five short vowels | pronunciation | A1 | - | cando.a1.phonology | Five pure vowels with no glides; う is said with unrounded lips; unstressed vowels are never reduced to a schwa
mora-timing | Mora timing: one beat per kana | pronunciation | A1 | japanese-five-vowels | cando.a1.phonology, cando.a1.listening | Speech is timed in morae: each kana, the second half of a long vowel, small っ and ん each take one beat; this rhythm carries more meaning than any single sound
vowel-length-contrast | Short and long vowels | pronunciation | A1 | mora-timing | cando.a1.phonology | Long and short vowels make different words; English speakers shorten long vowels and lengthen stressed short ones
geminate-consonants | Double consonants | pronunciation | A1 | mora-timing | cando.a1.phonology | A held consonant (small っ) takes a full beat and changes the word
japanese-r-flap | The Japanese r | pronunciation | A1 | japanese-five-vowels | cando.a1.phonology | One liquid, a light flap somewhere between English r, l and d; any of them is understood, the flap is the target
vowel-devoicing | Whispered vowels | pronunciation | A1 | japanese-five-vowels | cando.a1.phonology, cando.a1.listening | In Tokyo speech i and u go voiceless between voiceless consonants and at the end of です and ます, so natives say something close to des and mas
pitch-accent-awareness | Pitch accent: high and low | pronunciation | A1 | mora-timing | cando.a1.phonology, cando.a1.listening | Tokyo Japanese marks words with high and low pitch, not stress; a few word pairs differ only by pitch; heard and recognised at A1, practised from A2
question-intonation | Rising intonation for questions | pronunciation | A1 | question-particle-ka | cando.a1.phonology, cando.a1.interaction | A polite question with か may rise or stay level; a casual question without か rises at the end, and that rise is the only question marker
introducing-yourself | Introducing yourself | phrasing | A1 | copula-desu,  topic-particle-wa,  greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name (family name first when introducing yourself in Japanese settings), country, job and studies, with はじめまして and よろしくお願いします to open and close
likes-and-dislikes | Likes and dislikes | phrasing | A1 | na-adjectives,  subject-particle-ga | cando.a1.speaking, cando.a1.interaction | 好き and 嫌い with が, 大好き, and 苦手 as the softer way to say you dislike something
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time,  kudasai-requests,  question-words-ja | cando.a1.interaction, cando.a1.listening | Ordering, buying at a convenience store, asking the price and paying, and recognising the cashier's set questions about bags, heating and points cards
simple-online-posts | Simple online posts | phrasing | A1 | masu-past-and-negative,  likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post about what you did or liked, a reaction to a post, and a sign-up form with family name first and a furigana field
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time,  existence-aru-iru | cando.a1.mediation | Passing on a time, price, place or name taken from a sign, a message or another person
greetings-politeness | Greetings and politeness | register | A1 | script-hiragana-group-1 | cando.a1.interaction, cando.a1.speaking | Greetings by time of day, すみません for excuse me, sorry and thanks, ありがとうございます, apologies, leave-taking and bowing
politeness-levels-overview | Politeness levels: the map | register | A1 | masu-form-present,  copula-desu | cando.a1.interaction, cando.a1.grammar | Verb endings change with the listener: the polite です and ます style for strangers, staff, teachers and anyone older (the learner's default), the plain style with friends and family, and respectful or humble keigo from staff and announcements; the learner produces です and ます and hears all three
names-and-san | Names, -san and avoiding you | register | A1 | greetings-politeness | cando.a1.interaction | Family name plus さん for most adults, 先生 for teachers and doctors, くん and ちゃん recognised; あなた avoided with people you know, because the name or title replaces you
set-phrases-aisatsu | Set phrases of daily life | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | Fixed phrases used as chunks: よろしくお願いします, お疲れ様です, いただきます, ごちそうさまでした, いってきます and ただいま, and the shop greeting いらっしゃいませ (heard, not answered)
tsu-fu-and-palatal-consonants | The consonants of tsu, fu, shi, chi and hi | pronunciation | A1 | japanese-five-vowels, script-hiragana-group-1 | cando.a1.phonology | つ is ts before u, ふ is blown with both lips and no teeth, し and ち are palatal, and ひ is palatal before i; the syllables learners most often replace with sounds from their own language
voicing-contrast-ja | Voiced and voiceless consonants | pronunciation | A1 | japanese-five-vowels | cando.a1.phonology | Voiced against voiceless consonants (か/が, た/だ, ぱ/ば, さ/ざ): word-initial voiceless stops are only lightly aspirated and voiced stops are fully voiced; the word-initial affricated ざ row and the nasal [ŋ] for が of older Tokyo speech are recognised, not required
```

### A2 (61 concepts)

```concepts
verb-groups-dictionary-form | Verb groups and the dictionary form | grammar | A2 | masu-form-present | cando.a2.grammar | Ichidan (-る) verbs, godan (-う) verbs and the irregular する and 来る; deriving the dictionary form from the masu form; the group decides every later form
te-form | The te-form | grammar | A2 | verb-groups-dictionary-form | cando.a2.grammar, cando.a2.speaking | Formation by group with the godan sound changes (って, んで, いて, いで, して) and 行って as the exception; joining actions in sequence, and -てから for after doing (one action strictly before the next)
te-requests-permission | Requests, permission and prohibition with -te | grammar | A2 | te-form | cando.a2.grammar, cando.a2.interaction | -てください, -てもいいですか, -てはいけません (spoken -ちゃだめ recognised) and -ないでください
te-iru | Te-iru: in progress and resulting state | grammar | A2 | te-form | cando.a2.grammar, cando.a2.speaking | An action in progress, a habit, and a resulting state (結婚している, 知っている); said -てる in almost all speech
plain-forms | Plain forms: non-past, negative, past | grammar | A2 | verb-groups-dictionary-form,  te-form | cando.a2.grammar | The plain non-past, negative, past and past negative of verbs, adjectives and the copula だ; needed inside sentences and for casual speech
spoken-contractions | Spoken contractions | grammar | A2 | te-iru,  plain-forms | cando.a2.grammar, cando.a2.listening | The contractions natives use constantly: -てる, -ちゃう and -じゃう, -なきゃ and -なくちゃ, じゃ for では, って for と and for は; taught for listening and produced in casual tasks
potential-form | Can: the potential form | grammar | A2 | verb-groups-dictionary-form | cando.a2.grammar | -える for godan verbs, -られる for ichidan verbs and the shortened -れる natives use (見れる), できる for する and for skills; the shortened form is accepted in speech and casual writing
obligation-nakereba | Must and need not | grammar | A2 | plain-forms | cando.a2.grammar | -なければなりません in writing and formal speech, -なきゃ and -ないと in speech, and -なくてもいい for need not
kara-node-reason | Reasons: kara and node | grammar | A2 | plain-forms | cando.a2.grammar | から for reasons in speech, ので as the softer and more polite choice, and the sentence-final から
kedo-ga-but | But: kedo and ga | grammar | A2 | plain-forms | cando.a2.grammar | けど in speech, が in polite and written style, and the trailing けど that softens a request or a refusal
conditionals-tara-to | If and when: -tara and to | grammar | A2 | plain-forms | cando.a2.grammar | -たら for if and when (the most frequent conditional in speech) and と for automatic results and directions
volitional-and-invitations | Let's: invitations and the volitional | grammar | A2 | masu-form-present,  plain-forms | cando.a2.grammar, cando.a2.interaction | -ませんか to invite, -ましょう to suggest or agree, and the plain volitional (行こう) with friends
giving-receiving-objects | Giving and receiving: ageru, kureru, morau | grammar | A2 | particles-ni-e,  masu-form-present | cando.a2.grammar | Three verbs chosen by direction: あげる away from the speaker, くれる toward the speaker's side, もらう for receiving; who counts as the speaker's side decides
noun-modifying-clauses | Relative clauses | grammar | A2 | plain-forms,  adjectives-before-nouns-ja | cando.a2.grammar | A plain-form clause goes before the noun it describes, with no relative pronoun; が may become の inside it
nominaliser-no-koto | Turning clauses into nouns: no and koto | grammar | A2 | plain-forms | cando.a2.grammar | の and こと turn a clause into a noun: likes and skills (〜のが好き), hobbies (〜ことです)
experience-ta-koto-ga-aru | Have you ever: -ta koto ga aru | grammar | A2 | nominaliser-no-koto | cando.a2.grammar, cando.a2.speaking | Talking about past experiences
comparison-yori-hou | Comparing: yori, hou ga and ichiban | grammar | A2 | i-adjectives | cando.a2.grammar | A は B より, B のほうが, どちら and 一番 for comparisons of two and of many; 同じ, 同じぐらい and ほど with a negative for equality and not as … as
time-clauses-toki-mae-ato | When, before and after | grammar | A2 | plain-forms | cando.a2.grammar | とき, 前に and 後で with the verb forms each one takes, and 間 and 間に for throughout a period and at some point during it
n-desu-explanatory | Explaining with n desu | grammar | A2 | plain-forms | cando.a2.grammar, cando.a2.interaction | The explanatory んです and the spoken の? for asking for and giving reasons and background; very frequent in speech and easy to overuse
to-omou-thinking | I think: to omou | grammar | A2 | plain-forms | cando.a2.grammar, cando.a2.speaking | Opinions and plans with と思います and と思っています; softening a statement
quotation-to-iu-tte | Saying and quoting: to iu and tte | grammar | A2 | plain-forms | cando.a2.grammar, cando.a2.mediation | Direct and indirect quotation with と言う, the spoken って, and という for called
tari-tari-lists | Listing actions: -tari -tari | grammar | A2 | plain-forms | cando.a2.grammar | Listing example actions, as in what you do at weekends
sugiru-yasui-nikui | Too much, easy to, hard to | grammar | A2 | masu-form-present,  i-adjectives | cando.a2.grammar | The masu stem plus すぎる, やすい and にくい
deshou-probability | Probably: deshou and darou | grammar | A2 | plain-forms | cando.a2.grammar | Probability and seeking agreement with でしょう, the spoken でしょ and the plain だろう
purpose-ni-iku | Going to do: ni iku | grammar | A2 | particles-ni-e,  masu-form-present | cando.a2.grammar | The masu stem plus に行く or に来る for going somewhere to do something
adverbs-and-naru | Adverbs and becoming | grammar | A2 | i-adjectives,  na-adjectives | cando.a2.grammar | Adverbs from adjectives (-く and -に) and なる for becoming
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Prices, sizes, payment by card, IC card and QR code, tax-included prices and receipts
travel-transport-vocab | Travel and transport | vocabulary | A2 | places-town-vocab | cando.a2.vocabulary | Trains, lines, transfers, express and local services, IC cards, platforms and exits
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, the clinic and the pharmacy, and the insurance card
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Routine verbs and times, commuting and household chores
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Hobbies, sports, karaoke, games, anime and going out
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character, with the body-part patterns (背が高い, 髪が長い)
feelings-vocab | Feelings | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Emotions and states (嬉しい, 寂しい, 疲れた) and the rule that others' feelings take がる or そう
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | weather-vocab | cando.a2.vocabulary | Landscape, seasons in nature (cherry blossom, autumn leaves) and animals
loanwords-and-wasei-eigo | Loanwords and Japan-made English | vocabulary | A2 | script-katakana-rest-and-extended | cando.a2.vocabulary, cando.a2.reading | Katakana loanwords with Japanese sound shapes and meanings, shortened forms (スマホ, パソコン, コンビニ) and Japan-made English (サラリーマン)
onomatopoeia-everyday | Sound and manner words | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.listening | The frequent sound-symbolic words of daily speech for sounds, manner and feelings (ドキドキ, ペラペラ, ゆっくり), often with する
kanji-set-a2 | Kanji to about 300 | vocabulary | A2 | kanji-set-a1 | cando.a2.reading, cando.a2.vocabulary | About 200 more kanji, to about 300, chosen word first from the A2 frequency band; recognised with furigana fading per word, the most frequent 200 traced
pitch-accent-tokyo | Tokyo pitch accent in words | pronunciation | A2 | pitch-accent-awareness | cando.a2.phonology | The four word patterns (flat, head-high, middle-high, tail-high), the rule that the first two morae differ in pitch, and the accent line Okiri shows on tap; practised, scored only as feedback
moraic-n | The moraic n | pronunciation | A2 | mora-timing | cando.a2.phonology | ん takes a full beat and changes sound with what follows: [m] before p, b and m; [n] before t, d, n, r and z; [ŋ] before k and g; a nasalised vowel or glide before vowels, s, h, y and w; and uvular [ɴ] at the end of an utterance, where learners substitute an alveolar n
phrase-intonation-ja | Phrase intonation | pronunciation | A2 | pitch-accent-tokyo | cando.a2.phonology, cando.a2.listening | Pitch rises at the start of each phrase and steps down through the sentence; sentence-final particles carry the speaker's attitude
compound-sound-changes | Sound changes in compounds | pronunciation | A2 | counters-and-numbers,  script-dakuten-handakuten | cando.a2.phonology, cando.a2.reading | Rendaku (the second part of a compound voices: 本棚, 人々) and the counter sound changes (いっぽん, さんぼん, ろっぽん)
script-vertical-text | Reading vertical text | pronunciation | A2 | script-kana-reading-fluency | cando.a2.reading | Columns read top to bottom and right to left in manga, novels, newspapers and signs; the long-vowel bar turns vertical and numbers appear in kanji
everyday-connectors | Everyday connectors | phrasing | A2 | kedo-ga-but,  kara-node-reason | cando.a2.speaking, cando.a2.writing | それから, でも, だから, それで and じゃあ to join sentences in speech and short messages
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | volitional-and-invitations | cando.a2.interaction, cando.a2.online | Inviting, accepting, declining with ちょっと, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | numbers-time,  te-requests-permission | cando.a2.online | Booking, delivery slots, online forms with a furigana field and the order of address lines
relaying-the-main-point | Relaying the main point | phrasing | A2 | quotation-to-iu-tte | cando.a2.mediation | Passing on the gist of a short message or announcement with って and そうです
group-task-language | Group task language | phrasing | A2 | volitional-and-invitations,  to-omou-thinking | cando.a2.mediation, cando.a2.online | Making suggestions, asking what others think and agreeing on a simple shared task
aizuchi-backchannel | Backchannelling (aizuchi) | phrasing | A2 | sentence-final-ne-yo | cando.a2.interaction, cando.a2.listening | The listener's constant short responses (はい, ええ, うん, そうですね, へえ, なるほど) that show you are following; silence can sound like not listening
polite-requests | Polite requests | register | A2 | te-requests-permission | cando.a2.interaction | -てもらえますか and -てくれませんか, with -ていただけますか recognised as the more polite step
informal-messages | Informal messages | register | A2 | plain-forms | cando.a2.online, cando.a2.writing | LINE-style messages: stickers, 笑 and w, emoji and kaomoji, and keeping です and ます in quick messages to people who are not friends
plain-style-recognition | Casual speech, heard | register | A2 | politeness-levels-overview,  plain-forms | cando.a2.listening | The plain style of dramas, anime, variety shows and friends' chat: dropped particles and copula, a rising question, うん and ううん; understood at A2 and used with friends once invited
uchi-soto | In-group and out-group | register | A2 | family-vocab,  giving-receiving-objects | cando.a2.interaction | Speech changes with whether someone is inside your group (family, company) or outside it: humbler words for your side and more respectful ones for theirs
te-miru-try | Trying something: -te miru | grammar | A2 | te-form | cando.a2.grammar, cando.a2.speaking | -てみる for doing something to see what it is like, and -てみたい for wanting to try it
indefinites-ka-mo | Someone, no one, anyone: question word plus ka, mo or demo | grammar | A2 | question-words-ja, particles-to-mo | cando.a2.grammar, cando.a2.interaction | A question word plus か for some (何か, 誰か, どこか), plus も with a negative verb for none (何も, 誰も, どこにも), and plus でも for any (何でも, いつでも)
dake-shika-bakari | Only and nothing but: dake, shika and bakari | grammar | A2 | particles-to-mo, plain-forms | cando.a2.grammar | だけ for a neutral only, しか with a negative verb for only with a sense of not enough, and ばかり for nothing but; しか never takes a positive verb
hou-ga-ii-advice | Advice: hou ga ii | grammar | A2 | plain-forms, comparison-yori-hou | cando.a2.grammar, cando.a2.speaking | -たほうがいい for you had better and -ないほうがいい for better not; the past form before ほう is the usual advice
noun-lists-ya-ka-toka | Open lists and alternatives: ya, ka and toka | grammar | A2 | particles-to-mo | cando.a2.grammar | や and など for an open list of examples (と lists everything), か for or between nouns, and the spoken とか for examples and hedging
plural-suffixes-tachi | Plural and group markers | grammar | A2 | everyday-vocab, names-and-san | cando.a2.grammar | Nouns do not mark plural; -たち for groups of people, the blunter -ら, the respectful -方, and repetition with the mark 々 in a few words (人々, 日々)
o-go-beautifying-prefix | The polite prefixes o- and go- | grammar | A2 | politeness-levels-overview | cando.a2.grammar, cando.a2.interaction | お before most native words and ご before most Sino-Japanese words: beautifying 美化語 on everyday things (お茶, ご飯), respect 尊敬語 on the other person's things and actions (お名前, ご住所 on forms), words rarely said without it, words that never take it, and its place as the base of keigo
annual-events-and-religion-vocab | Annual events, shrines and temples | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary, cando.a2.reading | New Year, Obon, cherry-blossom viewing, Golden Week, Shichi-Go-San and Japan's own Christmas and Valentine's customs, and shrine and temple words (神社, お寺, お参り, お守り)
counters-extended | More counters, order and distribution | grammar | A2 | counters-and-numbers, compound-sound-changes | cando.a2.grammar, cando.a2.vocabulary | Counters beyond the A1 set: 冊 for books, 台 for machines and vehicles, 匹, 頭 and 羽 for small animals, large animals and birds, 着 for clothes, 足 for pairs of shoes and socks, 件 for cases and messages, with their sound changes; 〜目 and 〜番目 for order; 〜ずつ for each or so many at a time
```

### B1 (56 concepts)

```concepts
conditionals-ba-nara | If: -ba and nara | grammar | B1 | conditionals-tara-to | cando.b1.grammar | -ば for general conditions and advice (〜ばいい) and なら for given that and topic-based suggestions
passive-form | The passive | grammar | B1 | verb-groups-dictionary-form | cando.b1.grammar | The direct passive and the adversative passive (something happened to you, unwanted), common in speech and news
causative-form | Making and letting: the causative | grammar | B1 | verb-groups-dictionary-form | cando.b1.grammar | -させる for making or letting someone do something, and -させてください for please let me
te-giving-receiving | Favours: te-ageru, te-kureru, te-morau | grammar | B1 | giving-receiving-objects,  te-form | cando.b1.grammar, cando.b1.interaction | Favours done by and for others; the direction carries gratitude, and leaving it out can sound cold
te-shimau | Completion and regret: te-shimau | grammar | B1 | te-form,  spoken-contractions | cando.b1.grammar | Doing something completely, and doing something regrettable; nearly always ちゃう or じゃう in speech
transitive-intransitive-pairs | Transitive and intransitive pairs | grammar | B1 | object-particle-o,  subject-particle-ga | cando.b1.grammar | Pairs like 開ける and 開く, 始める and 始まる: someone did it against it happened; Japanese prefers the intransitive for events
te-oku-te-aru | Preparing and resulting states: te-oku, te-aru | grammar | B1 | te-form,  transitive-intransitive-pairs | cando.b1.grammar | -ておく for doing in advance (spoken -とく) and -てある for a state someone left on purpose; まま (V-た まま, N の まま) for leaving things as they are
you-ni-naru-suru | Change and effort: you ni naru, you ni suru | grammar | B1 | potential-form,  adverbs-and-naru | cando.b1.grammar | Coming to be able to, making a point of doing, and so that
evidentials-sou-rashii-mitai | Looks like, I hear: sou, rashii, mitai, you | grammar | B1 | plain-forms | cando.b1.grammar, cando.b1.listening | そう for how something looks and, with a different form, for hearsay; らしい; the spoken みたい and the written ようだ
hazu-tsumori-beki | Intend, expect, should | grammar | B1 | plain-forms | cando.b1.grammar | つもり for intentions, はず for expectations and べき for a strong should
noni-despite | Even though: noni | grammar | B1 | kedo-ga-but | cando.b1.grammar | のに for an unexpected outcome with feeling, and the sentence-final のに of regret or complaint
nagara-while | While: nagara | grammar | B1 | masu-form-present | cando.b1.grammar | Two actions at once by one person
shi-listing-reasons | Listing reasons: shi | grammar | B1 | plain-forms | cando.b1.grammar | し for giving several reasons, often leaving the conclusion unsaid
te-mo-even-if | Even if: te-mo | grammar | B1 | te-form | cando.b1.grammar | -ても for even if and no matter, and with a question word for whatever, whoever and wherever
tame-ni-purpose-cause | For and because of: tame ni | grammar | B1 | plain-forms | cando.b1.grammar | ために for purpose with a controllable verb and for cause in writing and news
embedded-questions | Embedded questions | grammar | B1 | question-particle-ka,  plain-forms | cando.b1.grammar | A question inside a sentence with か and かどうか
casual-sentence-particles | Casual sentence endings | grammar | B1 | sentence-final-ne-yo,  plain-style-recognition | cando.b1.grammar, cando.b1.listening | よね, かな, っけ, じゃん, the spoken の? and the わ heard in real speech, and how each shades certainty and feeling
keigo-forms | Respectful and humble forms | grammar | B1 | politeness-levels-overview,  uchi-soto | cando.b1.grammar, cando.b1.listening | The five classes of the 2007 keigo guidelines: respectful 尊敬語 (お〜になる, いらっしゃる, 召し上がる), humble 謙譲語I that lowers the speaker toward the person the action reaches (お〜する, 伺う, 拝見する, いただく), courteous 謙譲語II or 丁重語 that is polite toward the listener only (参る, 申す, おる), polite 丁寧語 (です, ます, ございます) and beautifying 美化語 (お茶, ご飯); recognised in shops, announcements and work, produced in fixed service phrases; full production at B2
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | School, university and the workplace, part-time jobs and job hunting
technology-internet-vocab | Technology and the internet | vocabulary | B1 | loanwords-and-wasei-eigo | cando.b1.vocabulary | Phones, apps, social media and online services, mostly loanwords
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting: deposits and key money, floor plans written as 1K or 2LDK, and moving
everyday-admin-vocab | Everyday admin | vocabulary | B1 | places-town-vocab | cando.b1.vocabulary, cando.b1.reading | The ward office, residence registration, the personal seal and forms in their usual order
false-friends | False friends | vocabulary | B1 | loanwords-and-wasei-eigo | cando.b1.vocabulary | Loanwords that shifted meaning (マンション, クレーム) and, for Chinese speakers, shared kanji words with different meanings; contents keyed by native language
kango-compounds | Sino-Japanese compounds | vocabulary | B1 | kanji-set-a2 | cando.b1.vocabulary, cando.b1.reading | Two-kanji compounds read with on readings, the building blocks of formal and news vocabulary, and guessing meaning from known kanji
kanji-set-b1 | Kanji to about 650 | vocabulary | B1 | kanji-set-a2,  kango-compounds | cando.b1.reading, cando.b1.vocabulary | About 350 more kanji, to about 650, chosen word first; recognised and typed through the keyboard's conversion, traced on request
fast-speech-reductions | Fast-speech reductions | pronunciation | B1 | vowel-devoicing,  spoken-contractions | cando.b1.phonology, cando.b1.listening | How fast casual Tokyo speech merges and shortens sounds beyond the contractions (すみません heard as すいません, ありがとうございます shortened)
pitch-in-compounds-and-phrases | Pitch in compounds and phrases | pronunciation | B1 | pitch-accent-tokyo,  compound-sound-changes | cando.b1.phonology | How a compound or a noun plus particle takes one accent, and how accent separates meaning in phrases
spoken-fillers | Spoken fillers | phrasing | B1 | aizuchi-backchannel | cando.b1.speaking, cando.b1.interaction | えーと, あの, その, なんか and まあ for holding the floor
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | Common idioms built on body parts and nature (気になる, 顔が広い)
sequencing-a-story | Sequencing a story | phrasing | B1 | te-form,  time-clauses-toki-mae-ato | cando.b1.speaking | Telling what happened in order with まず, それから, そのあと and 最後に
expressing-opinion | Expressing an opinion | phrasing | B1 | to-omou-thinking | cando.b1.speaking, cando.b1.interaction | Giving and asking for opinions with と思う, the softeners かな and かもしれない, and reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | kara-node-reason,  tame-ni-purpose-cause | cando.b1.speaking, cando.b1.writing | Linking causes and results with から, ので, ため and その結果
complaints-and-problems | Complaints and problems | phrasing | B1 | n-desu-explanatory,  noni-despite | cando.b1.interaction | Explaining a problem indirectly (〜んですが…) and asking for it to be fixed
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | hazu-tsumori-beki,  tai-want-to | cando.b1.speaking, cando.b1.writing | Plans with つもり and 予定, hopes with たい and といい
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting on posts and videos and replying politely or casually as the thread requires
summarising-a-short-text | Summarising a short text | phrasing | B1 | quotation-to-iu-tte | cando.b1.mediation, cando.b1.reading | Passing on the main points of a short article or announcement
checking-understanding | Checking understanding | phrasing | B1 | embedded-questions | cando.b1.interaction, cando.b1.mediation | Repeating back with ということですか and asking again politely
informal-go-between | Informal go-between | phrasing | B1 | quotation-to-iu-tte | cando.b1.mediation | Relaying between two people what each one said and meant
formal-register | Formal register | register | B1 | politeness-levels-overview | cando.b1.writing, cando.b1.speaking | The formal polite style in speech and writing: ではありません, わたくし, formal vocabulary and emails to teachers and offices
casual-speech-production | Speaking casually with friends | register | B1 | plain-style-recognition,  casual-sentence-particles | cando.b1.interaction | Using the plain style with friends and peers once the relationship invites it, and switching back to です and ます to show respect or distance
first-person-and-speech-styles | I: watashi, boku, ore, atashi | register | B1 | plain-style-recognition | cando.b1.speaking, cando.b1.listening | First-person words and sentence endings signal formality, age and gender style: 私 for everyone in polite speech, 僕, 俺 and あたし in casual speech, chosen by the learner; the exaggerated styles of anime and fiction are recognised, not modelled
indirectness-and-refusals | Saying no indirectly | register | B1 | invitations-and-arrangements | cando.b1.interaction | Refusing and disagreeing without a direct no (ちょっと…, a trailing けど, 考えておきます) and reading what is left unsaid
te-iku-te-kuru | Direction and change over time: -te iku and -te kuru | grammar | B1 | te-form, purpose-ni-iku | cando.b1.grammar, cando.b1.speaking | -ていく and -てくる for movement away from or toward the speaker, for going to do something and coming back, and for change that will go on or has built up until now; the written 一方だ for a trend that keeps going one way
compound-verbs | Compound verbs | grammar | B1 | masu-form-present, te-iru | cando.b1.grammar, cando.b1.vocabulary | The masu stem plus a second verb: 始める, 終わる, 続ける and 出す for the stage of an action, 合う for each other, 込む for into, 切る for completely and 直す for doing again
jibun-reflexive | Oneself: jibun | grammar | B1 | particle-no, noun-modifying-clauses | cando.b1.grammar | 自分 for oneself and one's own, referring back to the subject even across a clause, and 自分で for by oneself; its use for I or you in some regions and groups is recognised
imperative-and-prohibitive-forms | Commands and prohibitions | grammar | B1 | plain-forms, te-requests-permission | cando.b1.grammar, cando.b1.listening | The plain imperative (-え, -ろ) and the prohibitive な of sports, signs, songs, anime and quoted speech, and -なさい from parents, teachers and exam instructions; understood and quoted, while learners' own requests use -て and -てください
te-hoshii-and-tagaru | Wanting others to act, and others' wishes | grammar | B1 | tai-want-to, te-giving-receiving | cando.b1.grammar | -てほしい and -てもらいたい for wanting someone else to do something, and -たがる and ほしがる for a third person's wishes, because -たい reports only your own
counterfactual-and-regret | Counterfactuals and regret | grammar | B1 | conditionals-ba-nara, noni-despite | cando.b1.grammar, cando.b1.speaking | -ばよかった and -たらよかった for should have, -なければよかった for wish I had not, and the counterfactual -たら or -ば with a final のに for what would have happened
wa-ga-contrast-and-focus | Wa and ga in depth; focus and clefts | grammar | B1 | subject-particle-ga, nominaliser-no-koto | cando.b1.grammar, cando.b1.writing | Contrastive は (including は inside a negative), exhaustive が for it is X that, the の-は-X-だ cleft, が rather than は inside subordinate clauses, and spoken afterthoughts placed after the predicate
koto-ni-naru-suru | Decisions: koto ni naru, koto ni suru | grammar | B1 | nominaliser-no-koto | cando.b1.grammar | ことにする for one's own decision and ことになる for an outcome decided by others or circumstances; ことにしている and ことになっている for habits and rules. Re-levelled from B2 (9 Dec 2026)
aspect-tokoro | About to, in the middle of, just did: tokoro | grammar | B1 | te-iru,  plain-forms | cando.b1.grammar | ところ with three verb forms for the stage of an action (about to, in the middle of, just did), and -たばかり for recently done. Re-levelled from B2 (9 Dec 2026)
zu-ni-and-written-negatives | Without doing: zu ni, naide, zu | grammar | B1 | plain-forms | cando.b1.grammar | -ないで and -ずに (する becomes せずに) for without doing or instead of doing: -ないで in everyday speech, -ずに in careful speech and writing; the written ず、 and ぬ are in renyou-chuushi-written-linking (B2). Re-levelled from B2 (9 Dec 2026)
uchi-ni-while | While still: uchi ni | grammar | B1 | noun-modifying-clauses | cando.b1.grammar | うちに for while a state lasts and before it changes (-ているうちに, -ないうちに). Re-levelled from B2 (9 Dec 2026)
you-to-suru-attempt | Trying to and about to: -you to suru | grammar | B1 | volitional-and-invitations, te-miru-try | cando.b1.grammar | The volitional plus とする for trying to do something (often without success) and for being about to do it, -ようとしない for refusing to, and the contrast with -てみる (actually doing it to see)
okage-sei-cause | Thanks to and because of: okage, sei | grammar | B1 | kara-node-reason, particle-no | cando.b1.grammar, cando.b1.speaking | おかげで for a cause the speaker is grateful for and せいで for a cause the speaker blames, after N の or a plain clause; the neutral から and ので carry no such judgement; おかげさまで as a fixed reply
additive-dake-de-naku | Not only … but also: dake de naku | grammar | B1 | dake-shika-bakari, particles-to-mo | cando.b1.grammar, cando.b1.writing | だけでなく and the spoken だけじゃなく, with も on the second item, for not only … but also; ばかりでなく and the written ばかりか recognised
```

### B2 (33 concepts)

```concepts
causative-passive | Made to do: the causative passive | grammar | B2 | causative-form,  passive-form | cando.b2.grammar | Being made to do something, with the short spoken form for godan verbs (待たされた)
explanatory-wake-mono | Explaining with wake, mono and koto | grammar | B2 | n-desu-explanatory | cando.b2.grammar | わけ (that is why, it does not mean), もの and the spoken もん for reasons and general truths, and ことだ for advice
written-plain-style-dearu | The written style: de aru | grammar | B2 | plain-forms,  formal-register | cando.b2.grammar, cando.b2.writing | The である style of essays, reports and articles, and the plain だ style in writing
compound-particles | Compound particles | grammar | B2 | particles-ni-e,  quotation-to-iu-tte | cando.b2.grammar, cando.b2.reading | について, に対して, によって, として, にとって and による: the connectors of news, reports and discussion
ba-hodo-and-degree | The more, the more: ba hodo | grammar | B2 | conditionals-ba-nara | cando.b2.grammar | ば〜ほど for proportional change, ほど and くらい for degree, and わりに for more or less than expected
headline-grammar-recognition | Headline and caption grammar | grammar | B2 | compound-particles | cando.b2.reading | News headlines and on-screen captions drop particles and verbs and end on nouns or a bare verb stem; recognition only
news-and-media-vocab | News and media | vocabulary | B2 | kanji-set-b1 | cando.b2.vocabulary, cando.b2.listening | News vocabulary, mostly Sino-Japanese compounds
society-politics-vocab | Society and politics | vocabulary | B2 | kanji-set-b1 | cando.b2.vocabulary | Government, elections, the ageing society and social issues
business-and-economy-vocab | Business and the economy | vocabulary | B2 | kanji-set-b1 | cando.b2.vocabulary | Companies, prices, the yen and work culture
science-environment-vocab | Science and environment | vocabulary | B2 | kanji-set-b1 | cando.b2.vocabulary | Science, technology, climate and disaster preparedness (earthquakes, typhoons)
arts-culture-vocab | Arts and culture | vocabulary | B2 | kanji-set-b1 | cando.b2.vocabulary | Film, music, anime and manga industry words, literature and traditional arts
word-building | Word building | vocabulary | B2 | kango-compounds | cando.b2.vocabulary | Prefixes and suffixes on Sino-Japanese words (不, 無, 未, 非, 化, 的, 性, 感), the noun-forming -さ and -み on adjectives, and the suffixes -っぽい and -らしい
kanji-set-b2 | Kanji to about 1,000 | vocabulary | B2 | kanji-set-b1 | cando.b2.reading, cando.b2.vocabulary | About 350 more kanji, to about 1,000, from the news and B2 frequency bands; recognised and typed, with furigana only for words above the learner's level
reading-aloud-rhythm | Reading aloud: rhythm, pitch and pauses | pronunciation | B2 | pitch-in-compounds-and-phrases,  phrase-intonation-ja | cando.b2.phonology | Reading a text aloud with natural phrasing, pitch and pauses, as in a presentation
argument-connectors | Argument connectors | phrasing | B2 | compound-particles | cando.b2.speaking, cando.b2.writing | しかし, 一方, つまり, さらに and そのため for building an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | noni-despite | cando.b2.speaking, cando.b2.writing | とはいえ, にもかかわらず and ものの for conceding and opposing
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting others' views and moving a discussion on, with the indirectness of Japanese meetings
hedging-and-nuance | Hedging and nuance | phrasing | B2 | evidentials-sou-rashii-mitai | cando.b2.speaking | かもしれない, と思われる, 〜気がする and other hedges natives use constantly
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working on a shared task in chat: proposing, confirming and assigning
polite-disagreement | Polite disagreement | phrasing | B2 | indirectness-and-refusals | cando.b2.interaction | Disagreeing with そうですね…, でも and 確かに〜けど while keeping harmony
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction | Saying it another way with つまり and 言い換えると
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on the arguments of a talk or article in your field
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing | Introduction, points and conclusion in a short essay or opinion piece
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | kango-compounds | cando.b2.vocabulary | Fixed verb-noun pairs (電話をかける, 影響を与える)
professional-writing-register | Professional writing register | register | B2 | formal-register | cando.b2.writing | Reports and formal emails, with their opening and closing formulas
business-keigo | Keigo at work | register | B2 | keigo-forms,  formal-register | cando.b2.speaking, cando.b2.writing | Producing respectful and humble forms at work, on the phone and in business email (お世話になっております), choosing 謙譲語I (伺う) or 謙譲語II (参る) by whom the action reaches, humble forms for one's own company and boss toward clients, and avoiding doubled keigo
kansai-ben-recognition | Kansai speech | register | B2 | casual-speech-production | cando.b2.listening | The Osaka and Kyoto speech of comedy and variety shows (へん, や, ほんま, おおきに) and its different pitch; recognition only, and never presented as a funny accent
renyou-chuushi-written-linking | Written clause linking with the bare stem | grammar | B2 | written-plain-style-dearu, te-form | cando.b2.grammar, cando.b2.reading | In writing and formal speech the masu stem, the i-adjective -く, であり and the negative ず join clauses where speech uses the te-form; the old negative ぬ in set phrases is recognised; read in news, reports and speeches and used in the learner's own essays
ko-so-a-in-discourse | Ko, so and a in discourse | grammar | B2 | ko-so-a-do | cando.b2.grammar, cando.b2.reading | そ points back to something just said or known to one side, あ to something both speakers share from memory, こ to what the speaker is about to say or holds close; the あの against その choice for a shared topic
mimetics-extended | Mimetic words beyond the everyday | vocabulary | B2 | onomatopoeia-everyday | cando.b2.vocabulary, cando.b2.listening | The wider system of sound, manner and feeling words in manga, food, weather, pain and emotion; the shapes ABAB, AっBり and ABり; which ones take する, と or に
certainty-ni-chigainai | Certainty and impossibility: ni chigai nai, hazu ga nai | grammar | B2 | hazu-tsumori-beki, deshou-probability, explanatory-wake-mono | cando.b2.grammar | に違いない (written に相違ない) for the speaker's firm conclusion, はずがない and わけがない for it cannot be, and the scale from かもしれない and だろう through はずだ to に違いない
partial-negation-towa-kagiranai | Not necessarily: to wa kagiranai | grammar | B2 | explanatory-wake-mono, quotation-to-iu-tte | cando.b2.grammar, cando.b2.writing | とは限らない for not necessarily, often with 必ずしも, alongside わけではない and というわけではない (in explanatory-wake-mono) for it is not that; partial against full negation
risk-kanenai-osore | Risk: kanenai, osore ga aru | grammar | B2 | written-plain-style-dearu, hazu-tsumori-beki | cando.b2.grammar, cando.b2.listening | The masu stem plus かねない for something bad that could happen, おそれがある as the standard risk phrase of news, weather warnings and official notices, and 可能性がある; recognised in news first, then used in the learner's own writing
```

### C1 (24 concepts)

```concepts
advanced-formal-patterns | Advanced formal patterns | grammar | C1 | written-plain-style-dearu | cando.c1.grammar, cando.c1.reading | The written N1-type patterns of argument, commentary and official text: に際して, を踏まえ(て), をもって, にかかわらず, ものの, ざるを得ない, にほかならない, に相違ない and とはいえ; read in editorials and notices, and used in the learner's own essays
ellipsis-and-implicature | Unfinished sentences and implication | grammar | C1 | indirectness-and-refusals,  explanatory-wake-mono | cando.c1.grammar, cando.c1.listening | Sentences left unfinished on purpose (〜ので…, 〜けど…, 〜し…) and how listeners fill in the rest
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary | Academic Sino-Japanese vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs (ことわざ) and set expressions in everyday use
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between native, Sino-Japanese and loanword synonyms (決める, 決定する) by register
yojijukugo | Four-character idioms | vocabulary | C1 | kango-compounds | cando.c1.vocabulary, cando.c1.reading | The four-kanji idioms common in speeches, news and commentary
net-slang-recognition | Internet slang and new words | vocabulary | C1 | informal-messages | cando.c1.vocabulary, cando.c1.online | Online slang and new words attested in Okiri's captions or a cited source; recognition only
kanji-set-c1 | Kanji to about 1,600 | vocabulary | C1 | kanji-set-b2 | cando.c1.reading, cando.c1.vocabulary | About 600 more kanji, to about 1,600, from the news, Wikipedia and literature ranks
expressive-intonation | Expressive intonation | pronunciation | C1 | reading-aloud-rhythm | cando.c1.phonology | Intonation for surprise, irony, hesitation and emphasis
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking | Persuading in a discussion while keeping the face of everyone present
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining references to seasons, festivals, history and popular culture
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms,  casual-speech-production | cando.c1.interaction | Fluent, idiomatic talk with natural fillers, aizuchi and ellipsis
irony-and-understatement | Irony and understatement | phrasing | C1 | ellipsis-and-implicature | cando.c1.listening | Understatement and irony, including the polite surface over a negative message
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story with timing and the narrative tense shifts of spoken Japanese
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining several sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms | cando.c1.listening | Puns (dajare), the straight-man and funny-man routine of manzai, and variety-show humour
written-cohesion | Written cohesion | phrasing | C1 | structuring-an-argument | cando.c1.writing | Cohesion in long texts: reference, ellipsis and connectors
register-switching | Register switching | register | C1 | casual-speech-production,  business-keigo | cando.c1.interaction | Moving between plain, polite and keigo in one conversation, as natives do for effect
online-tone-and-register | Online tone and register | register | C1 | informal-messages | cando.c1.online | Forum, comment and reply styles, including anonymous-board styles recognised
strong-language-awareness | Strong language awareness | register | C1 | casual-speech-production | cando.c1.listening | Japanese rudeness lives mostly in register and pronouns (お前, てめえ) more than swear words; recognition only, never produced in tasks
literary-and-journalistic-register | Literary and journalistic register | register | C1 | written-plain-style-dearu | cando.c1.reading | Editorials, columns and modern fiction
regional-dialect-recognition | Regional dialects | register | C1 | kansai-ben-recognition | cando.c1.listening | Recognising Hakata, Hiroshima, Tōhoku and Okinawan Japanese speech in film and television; recognition only
script-historical-orthography | Historical kana and old kanji forms | pronunciation | C1 | script-vertical-text, kanji-set-b2 | cando.c1.reading | Recognising historical kana usage (ゐ, ゑ, and spellings such as けふ for きょう) and old character forms (國 for 国) in pre-1946 texts on Aozora Bunko, shop signs, brand names and ceremonies; recognition only
```

### C2 (16 concepts)

```concepts
classical-japanese-recognition | Classical Japanese forms | grammar | C2 | literary-and-journalistic-register | cando.c2.grammar, cando.c2.reading | Classical forms (なり, けり, べし, the negative ず) in proverbs, poetry, song lyrics and ceremonies; recognition only
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotation of native, Sino-Japanese and loanword synonyms
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare and literary words
kanji-set-c2 | All Jōyō kanji and common others | vocabulary | C2 | kanji-set-c1 | cando.c2.reading, cando.c2.vocabulary | The rest of the 2,136 Jōyō kanji, plus frequent non-Jōyō kanji in names and media recognised with furigana
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using pitch and phrasing to separate meanings in long sentences
regional-accents | Regional accents | pronunciation | C2 | regional-dialect-recognition | cando.c2.phonology, cando.c2.listening | Following fast regional speech and accents without subtitles; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening, cando.c2.reading | Allusions to classics, proverbs and current memes, and layered wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Building agreement in a group through groundwork and consultation (nemawashi) so that no one loses face
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, framing and register in Japanese news and essays
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.writing, cando.c2.grammar | Fine shades of certainty and attitude through endings and hedges
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of seasonal letter openings, condolence messages, speeches and columns
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming a heated comment thread or group chat
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction, cando.c2.speaking, cando.c2.grammar | Restructuring a sentence mid-way when the predicate-final order traps you
social-meaning-of-variation | The social meaning of variation | register | C2 | register-switching,  regional-dialect-recognition | cando.c2.mediation | What dialect, politeness level and first-person choices say about age, region, gender style and stance
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.speaking, cando.c2.grammar | Official statements, ceremonies and diplomatic Japanese
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.interaction | Mediating between Japanese and other cultures on hierarchy, directness and silence
```

