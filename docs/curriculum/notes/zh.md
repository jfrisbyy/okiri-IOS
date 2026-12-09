```gate
language: zh
concepts: 257
written_by: session 8 author (Claude) 2026-12-09, resolver after two independent AI reviews 2026-12-09; migrated to STANDARD.md §2.2 by the session 8 migration agent 2026-12-09
```

# Chinese, Mandarin (zh): grammar and usage notes

**Status:** author draft, then resolver pass after two independent AI reviews, session 8
(languages B) of the 24-hour push, 9 December 2026; migrated the same day to the shared standard
(`docs/languages/STANDARD.md` §2.2). One entry per concept id of the map
(`docs/curriculum/zh.md`, 257 concepts), in map order, with the five standard fields. The
review findings and decisions are in `docs/curriculum/reviews/zh.md`; the resolver's changes are
marked "(review A*n*)" or "(review B*n*)" where they are made. AI only: written by Claude and
checked by two independent AI reviewers. No native speaker or Chinese-language teacher has
reviewed it, and none is assumed or promised.

**Where the interim sections went (migration, 9 Dec 2026).** The completeness check (old §1) is
now the map's `## Completeness checklist` (the coverage block, with the old tables kept under
it); the pronunciation, tone and phoneme notes (old §3) are `docs/curriculum/phonology/zh.md`;
the frequency vocabulary plan (old §4) is `docs/curriculum/frequency/zh.md`. The old block
fields map to the standard ones as follows: Form, Scope + Size and band + Each entry carries,
Frames by label, or the pronunciation lead line (The contrast, The rule, The content) → **Form**;
Meaning and use, Situation + Register boundary, or the map description → **Use**; Typical
errors or Errors to expect → **Pitfalls**; Teach and test (plus Scoring for pronunciation) →
**Teach and prove**; **Sources** is new. Fields written new at the migration are listed in Open
questions item 14.

**Variety taught** (from the map): Standard Mandarin (普通话) as spoken in mainland China, with
the spoken forms natives use from A1 (这个 said zhèige, 没 before verbs, topic-first order,
A-not-A questions, spoken 得 děi and 要是). Simplified characters taught, traditional accepted in
every answer, recognised from B1 and read fluently at C1. Hanyu Pinyin with tone marks as a
reading aid that fades per character. Taiwan, Singapore and southern Mandarin recognised from
B1; regional Mandarin and other Chinese languages recognised at C1; classical Chinese recognised
at C2.

**What was verified (9 December 2026):**
- The map validates: 257 concepts, "OK" from `validate.py` [V computed, `docs/curriculum/zh.md`].
- The HSK 3.0 grammar list (`hsk30-grammar.csv`, 573 rows; corrected 9 Dec 2026 from 624, which was the file's physical line count: its multi-line fields give 573 records [V hsk30-grammar.csv, https://github.com/ivankra/hsk30, read 2026-12-09], against 572 points in the standard's own table [V GF 0025-2021 scanned PDF, www.moe.gov.cn/jyb_xwfb/gzdt_gzdt/s5987/202103/W020210329527301787356.pdf, read 2026-12-09]) and word list (`hsk30.csv`, 11,092
  rows) in the MIT-licensed `hsk30` dataset were downloaded by the author and re-downloaded by
  the resolver; the HSK levels cited in entries were looked up in them [V].
- The licences and measurements of the frequency sources are in `docs/curriculum/frequency/zh.md`.
- Everything else about Chinese grammar and sound is [I] (the writer's knowledge) or [V-doc]
  (taken from a named Okiri document), and tagged so in each entry's Sources.

**The no-invented-sentences rule.** This file contains no Chinese sentences. Forms appear as
labels: particles (了, 吗), morphemes, single words in citation form (喜欢), set formulas that
natives use as fixed units (不客气), pinyin syllables and tone labels, and patterns with
placeholders (A 比 B + Adj; S 把 O V-complement). The formula boundary was ruled at review
(Open questions item 9).

## Conventions

257 entries, one per concept id, grouped by level in map order (implementation-list order). Every form is a label, never a sentence. Native-language codes:
en, es, zh-Hans, hi, pt-BR, fr; zh-Hans natives do not take this course, so typical errors are
given for the other five, plus heritage learners where it matters. All content claims are [I]
unless tagged. Placeholders: S subject, V verb, O object, N noun, Adj adjective, MW measure
word, Num number, QW question word.

**Mastery profiles** (added at review, B3 and B5). The app has one mastery rule
(`ios/Okiri/Services/MasteryRule.swift` [V-doc]): correct answers on at least two different
days, both recognition and recall, plus one productive use for a grammar concept; a concept with
`productive = false` is mastered on recognition alone. Lessons and the For you feed book evidence
through the same recorder. Every entry below ends its Teach and prove field with its profile; the entry's own "Mastery:"
sentence sets the content and any stricter count, and where it gives no count the profile
default applies (each item kind right on two days, with the concept estimate at the earn line,
about 85%).

| Profile | Applies to | Recognition item | Recall item | Productive item | Feed-path proof |
|---|---|---|---|---|---|
| **G** | grammar | choose the right form or reading (lesson choice item; feed proving card on a caption line) | tile build or typed fill | a typed answer or correct use in a Talk/Text scene | caption tap-quiz or proving card on a clip line that contains the pattern |
| **V** | vocabulary sets | pick the meaning or the word from audio (lesson; tap-to-learn review card) | type the word with the pinyin IME or build it from tiles | none | tap-to-learn on a clip word, then its review card |
| **C** | character sets | read the character inside a known word with pinyin off | type it with the pinyin IME or pick its pinyin | none | captions with pinyin hidden for proved characters; a slip brings pinyin back (map § Reading aids) |
| **S** | script-track concepts filed as pronunciation | script card recognition (`non-latin-foundation.md` §2.2 [V-doc]) | script card recall (typing, pinyin choice, stroke-order quiz where the block names it) | none | script cards are feed cards; the gate follows §2.4 |
| **P** | pronunciation | perception picker: hear and choose (tone, pair, initial, final) | type the tone number or choose the pinyin as said, sandhi included | none | listening item on a clip line ("which did you hear") |
| **F** | phrasing and register, A1–B1 | choose the fitting frame or register for a situation | complete or build the frame (tiles or typed); a Talk/Text scene use counts | none | proving card on a clip line where the frame is used |
| **O** | phrasing and register, B2–C2 | identify the move or register in a clip or text | a short free response graded by the rubric on the block's criterion | none | lesson-only until a source-plus-free-response feed item exists |
| **RO** | recognition-only (`productive = false`) | listening or reading items | none | none | listening or reading items on clips |

Pronunciation proof today is perception plus typed or chosen pinyin (profile P): the
pronunciation card cannot score pitch yet (`docs/curriculum/phonology/zh.md`). F0-scored imitation adds evidence when the
scorer ships; it never replaces the profile P proof, so no prerequisite chain waits on it. The
ten RO ids need `ConceptTaxonomy.recognitionOnlyIds` (Open questions item 1); until they are on it, the app
asks them for recall and they cannot be mastered.

## A1

71 entries, in implementation-list order.

### `script-how-chinese-writing-works`
*A1 · pronunciation*
- **Form:** one character = one syllable, usually one morpheme; words of one or two characters; no spaces; characters do not spell sound, pinyin is the sound notation; simplified shown, traditional accepted.
- **Use:** The orientation every learner needs before the first character: why there is no alphabet to sound out and why pinyin sits above characters.
- **Pitfalls:** all groups expect an alphabet; heritage learners may expect traditional forms.
- **Teach and prove:** one short animated explainer card and four check items. Mastery: passes the check; no further scoring. Profile: S. Scoring today: comprehension check items only (recognition).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: GF 0025-2021 (HSK 3.0) syllable, character and word lists [V]; Norman 1988 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-pinyin-initials`
*A1 · pronunciation*
- **Form:** 21 initials grouped by place (b p m f, d t n l, g k h, j q x, zh ch sh r, z c s); letters q, x, c, z, zh do not sound like English or Romance readings.
- **Use:** Pinyin is the reading aid on every card and caption until characters are proved, so the initials must be read as Mandarin sounds, not native letter values.
- **Pitfalls:** en: q read as k, x as ks, c as k; pt-BR: x as [ʃ] (close) and q wrong; fr: j as French j; es: j as [x].
- **Teach and prove:** sound first, letter second; minimal-pair families by place (j/zh/z, q/ch/c, x/sh/s). Mastery: 9 of 10 in initial-identification items. Profile: S. Scoring today: listen-and-choose (transcript-free); spoken items scored later by the audio scorer.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Hanyu Pinyin scheme (1958) [I]; HSK3 syllable list, 269 syllables at level 1 [V GF 0025-2021 scanned PDF, www.moe.gov.cn/jyb_xwfb/gzdt_gzdt/s5987/202103/W020210329527301787356.pdf, read 2026-12-09]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-pinyin-finals`
*A1 · pronunciation*
- **Form:** simple, compound and nasal finals; the apical -i after z c s / zh ch sh r is not the i of ni; ü and its spelling after j q x. Unexpected values (review A11): ian/yan said [jɛn], not "yahn"; e is [ɤ] alone, [ɛ] in ie and üe, [e] in ei, [ə] in en and eng; iu, ui and un are short for iou, uei and uen and keep the hidden vowel; ong and iong have [ʊ] [I].
- **Use:** Finals carry most of the vowel quality; misreading them gives wrong words even with the right tone.
- **Pitfalls:** all groups: -i in zi read as [i]; yan read as "yahn" and confused with yang; liu and gui read without the hidden vowel; en: ü said as u; fr: u read as [y] everywhere.
- **Teach and prove:** finals chart heard in syllables, never recited alone; minimal perception items such as yan/yang and en/eng. Mastery: 9 of 10 in final identification. Profile: S. Scoring today: listen-and-choose; reading-aloud later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Hanyu Pinyin scheme [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-tone-marks`
*A1 · pronunciation*
- **Form:** ā á ǎ à and unmarked neutral; tone numbers 1–5 accepted when typed.
- **Use:** Tone marks are on every pinyin aid; reading and typing them is how tone is first proved.
- **Pitfalls:** marks read as stress accents (es, pt-BR, fr); 2 and 3 confused in perception.
- **Teach and prove:** mark-to-contour matching; dictation of tones. Mastery: 85% tone identification on isolated syllables. Profile: S. Scoring today: tone picker on heard syllables; typed pinyin graded with tone notes (map grading note 3 [V-doc]).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Hanyu Pinyin scheme [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-pinyin-spelling-rules`
*A1 · pronunciation*
- **Form:** y- and w- initials, ü written u after j q x y, iu/ui/un short forms, the apostrophe (Xī'ān), tone mark placement (a > o/e > the second of iu/ui).
- **Use:** The spelling rules decide how a heard syllable is written and how a written syllable is read (y-, w-, ü after j q x, short forms).
- **Pitfalls:** liu read as li-u with full u; qu read with [u]; tone mark on the wrong vowel.
- **Teach and prove:** rule cards with contrast pairs; typing. Mastery: reads and types 20 syllables with these spellings. Profile: S. Scoring today: spelling and reading items, recognition and typed.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Basic rules of Hanyu Pinyin orthography (GB/T 16159) [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-basic-strokes`
*A1 · pronunciation*
- **Form:** horizontal, vertical, left-falling, right-falling, dot, rising, and the turning and hook compounds.
- **Use:** Strokes are the parts of every character; naming them lets the tracing matcher and stroke-order quiz give feedback.
- **Pitfalls:** stroke direction reversed (all groups); hooks omitted.
- **Teach and prove:** tracing each stroke and its name. Mastery: tracing passes for all basic strokes. Profile: S. Scoring today: tracing matcher (`docs/non-latin-foundation.md` §3 [V-doc]).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Stroke data (brief §E.6) [V]; standard stroke names [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-stroke-order-rules`
*A1 · pronunciation*
- **Form:** top before bottom, left before right, horizontal before vertical, outside before inside, close last, centre before sides; PRC order (Make Me a Hanzi data [V-doc: map]).
- **Use:** Stroke order makes handwriting input, tracing and dictionary look-up by strokes work; it is practice, not a proof of reading.
- **Pitfalls:** box characters closed too early; heritage learners trained in Taiwan order differ on a few characters (accepted with a note).
- **Teach and prove:** rule then three example characters per rule. Mastery: correct order on 10 unseen simple characters. Profile: S. Scoring today: stroke-order quiz in tracing mode.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Make Me a Hanzi follows PRC stroke order [V]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-components-and-radicals`
*A1 · pronunciation*
- **Form:** the ~50 most frequent components with meaning hints (亻, 口, 氵, 扌, 讠, 艹, 忄) and the meaning-part + sound-part principle.
- **Use:** Components are the memory hooks and the dictionary index; the meaning part narrows a guess, the sound part hints at a reading.
- **Pitfalls:** treating every component as meaningful; simplified/traditional component pairs (讠/言) unknown.
- **Teach and prove:** component cards linked to the next batch of characters; tracing one round. Mastery: names the meaning hint of 30 components. Profile: S. Scoring today: component recognition and meaning-hint matching.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Unihan radical-stroke data [I]; Make Me a Hanzi decompositions [V Make Me a Hanzi README, https://github.com/skishore/makemeahanzi, read 2026-12-09]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-first-characters`
*A1 · vocabulary*
- **Form:** Scope: 一 to 十, 百, 千, 万 and a handful of pictographic characters (人, 口, 大, 小, 中), each met inside a real word or price. Size and band: about 20 characters; all in the top 300 of the character list (`frequency/zh.md`, Targets and bands). Each entry carries: character, pinyin with tone, stroke count and order data, the word(s) it appears in, traditional form (identical for these).
- **Use:** The numbers one to ten, hundred, thousand and ten thousand as they appear on prices and signs, plus a handful of picture-like characters met in real words (map description; can-dos ['cando.a1.reading', 'cando.a1.writing', 'cando.a1.mediation']).
- **Pitfalls:** 二 against 两 when a number is read before a measure word or price; 千/干 and 十/千 confused in fast reading; financial numerals on receipts (壹, 贰) are a separate set, recognised only; heritage learners may know 萬 rather than 万. [I]
- **Teach and prove:** tracing then free writing as practice (map § Finger tracing [V-doc]), never as proof (review B2); recognition on prices and signs. Mastery: reads prices in characters and digits (recognition) and types or picks the pinyin of each character (recall), on two days. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 C-L1 [V]; frequency (§ Character plan) [M]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `script-hanzi-core-100`
*A1 · vocabulary*
- **Form:** Scope: characters 1–100 of Okiri's spoken character list (SUBTLEX-CH as check: about 58% of subtitle character tokens [V-doc: map, measured 8 Dec]). Size and band: 100 characters, taught in batches of 10–15 grouped by component, confusables kept apart. Each entry carries: pinyin per reading, the 1–2 carrier words, component breakdown, traditional form, stroke data, HSK 3.0 level.
- **Use:** The first 100 characters of Okiri's spoken frequency list, each met inside real words from the feed; in SUBTLEX-CH they cover about 58% of the character tokens in subtitles (map description; can-dos ['cando.a1.reading', 'cando.a1.vocabulary']).
- **Pitfalls:** Look-alike pairs met early (人/入, 己/已, 天/夫); polyphones among the first 100 (了, 的, 还, 行, 得) read with one reading only; reading character by character instead of by word; simplified/traditional pairs unknown to learners who start from traditional. [I]
- **Teach and prove:** never alone: each character inside a frequent word; tracing with stroke-order quiz; recognition without pinyin. Mastery: the per-character "proved" rule (three recognitions on two days plus one production [V-doc: map § Reading aids]). Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH character list, measured today [M]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `script-hanzi-core-300`
*A1 · vocabulary*
- **Form:** Scope: characters 101–300 by spoken frequency, reaching about 77% of subtitle tokens [V-doc: map]. Size and band: 200 characters; 176 of the frequency top 300 overlap the HSK 3.0 level-1 set [V-doc: map]. Each entry carries: as `script-hanzi-core-100`; tracing optional, one round.
- **Use:** The next 200 characters by spoken frequency, reaching the 300 of the A1 target; frequency-ordered, the first 300 cover about 77% of subtitle tokens against about 67% for the HSK 3.0 level-1 character set (map description; can-dos ['cando.a1.reading', 'cando.a1.vocabulary']).
- **Pitfalls:** Same-sound characters swapped when typing (在/再, 的/得, 做/作); components over-trusted as meaning hints; a character known only inside one word and not recognised in another; trad/simp pairs with irregular simplification. [I]
- **Teach and prove:** recognition and pinyin typing are the main practice; reading in captions. Mastery: proved status for 300 characters, the input to `script-reading-fluency`. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; HSK3 C-L1 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `script-confusable-characters`
*A1 · pronunciation*
- **Form:** look-alike sets drilled once both members are known (人/入/八, 大/太/犬, 己/已, 土/士, 日/目/白, 买/卖).
- **Use:** Look-alikes cause most fast-reading errors in captions once the first 100 characters are known.
- **Pitfalls:** all groups; especially in fast caption reading.
- **Teach and prove:** side-by-side contrast; tracing on demand after repeated confusion (map [V-doc]). Mastery: 95% in timed recognition. Profile: S. Scoring today: fast recognition with distractors.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Confusability sets (judgement); `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-words-without-spaces`
*A1 · pronunciation*
- **Form:** reading a line as words: two-character words, names, number + MW groups; tap-to-read shows the segmenter's boundaries.
- **Use:** Chinese text has no spaces, so reading means finding word boundaries; tap-to-read depends on it.
- **Pitfalls:** reading character by character; splitting names.
- **Teach and prove:** boundary taps on captions; chunked reading. Mastery: marks boundaries correctly in 9 of 10 lines of A1 captions. Profile: S. Scoring today: word-boundary marking items (recognition).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Okiri segmenter (brief §E.1) [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-punctuation-and-layout`
*A1 · pronunciation*
- **Form:** full-width punctuation, 。 hollow full stop, 、 enumeration comma, 《》 title marks, “” quotes; left-to-right rows; vertical text later, recognition only.
- **Use:** Full-width punctuation and title marks appear in every caption and post.
- **Pitfalls:** 、 read as a comma between clauses; ASCII punctuation typed (accepted, `docs/languages/zh.md` §E.3 [V-doc]).
- **Teach and prove:** one card and a matching task. Mastery: passes recognition. Profile: S. Scoring today: recognition items.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: GB/T 15834 punctuation standard [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-pinyin-typing`
*A1 · pronunciation*
- **Form:** toneless pinyin, choose from candidates; whole-word typing; v for ü; nine-key and handwriting input recognised.
- **Use:** Typing with a pinyin input method is how learners answer typed items and write messages.
- **Pitfalls:** wrong homophone chosen (在/再, 的/得); typing character by character.
- **Teach and prove:** in-app picker with known characters plus distractors, then the system keyboard from A2 [V-doc: `docs/languages/zh.md` §E.4]. Mastery: 90% correct candidate choice on A1 words. Profile: S. Scoring today: typed answers in characters; IME slips (same sound, wrong character) get partial credit (map grading note 5 [V-doc]).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: iOS Pinyin keyboards [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-handwriting-tracing`
*A1 · pronunciation*
- **Form:** tracing basic strokes, main components and the first 100 characters; proportions inside the square.
- **Use:** Tracing is optional practice that helps memory for characters; never a gate for other concepts (review B2).
- **Pitfalls:** proportions (口 inside 国 too large); stroke order shortcuts.
- **Teach and prove:** runs in parallel from step 7 of the script track. Mastery: tracing passes for the first 100 characters; optional beyond. Profile: S. Scoring today: Hanzi Writer quiz mode (stroke order and shape) [V-doc: map].
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Hanzi Writer quiz mode on Make Me a Hanzi data [V]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-reading-fluency`
*A1 · pronunciation*
- **Form:** reads A1 signs, menus, short messages and captions with pinyin hidden for the 300 A1 characters.
- **Use:** The gate between the script track and the rest of A1: reading known characters with pinyin hidden.
- **Pitfalls:** confusables under time pressure; polyphones (until A2).
- **Teach and prove:** checkpoint task; A1 cannot complete before it (map judgement call 1 [V-doc]). Mastery: two passes on different days, each 9 of 10 right within the zh time budget of 3 seconds per word *(judgement; tune with data)* (review B9); pinyin then hides by default for proved characters. Profile: S. Scoring today: the `gate` card of `non-latin-foundation.md` §2.4 [V-doc]: 10 known words drawn from the learner's proved A1 characters, pinyin off; meaning or pinyin choice, plus reading aloud scored by transcript (CER) where enabled.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Okiri script gate (judgement); changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `alphabet-and-spelling-aloud`
*A1 · pronunciation*
- **Form:** spelling a name in pinyin letters, and the native way of disambiguating a character by its parts or a familiar word (弓长张, 木子李, 口天吴).
- **Use:** Natives clarify a character (in names, on the phone) by its parts or a familiar word; learners need this to give and take names.
- **Pitfalls:** learners spell English letter names for pinyin; the parts formula is unknown to all groups.
- **Teach and prove:** name-on-a-form tasks; three common surname formulas. Mastery: gives own name in pinyin and recognises the three formulas. Profile: S. Scoring today: listening (which character is meant) and production of one's own name.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Everyday practice (judgement) [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `four-tones`
*A1 · pronunciation*
- **Form:** high level, rising, low (dip only alone or phrase-final), high falling; tone changes the word (妈 麻 马 骂 as the classic set).
- **Use:** Tone distinguishes words on every syllable; a wrong tone gives another word or none.
- **Pitfalls:** en, es, pt-BR, fr, hi: tones flattened under sentence intonation; 2/3 confusion; 4 too short or 1 too low.
- **Teach and prove:** perception first (picker), then imitation with pitch trace; tones always in words. Mastery today: 85% perception on syllables in words, and the tone number typed for heard syllables (recall), on two days; F0-scored imitation adds to this when the scorer ships (review B5). Profile: P. Scoring today: tone picker now; F0-based tone model per syllable later (`phonology/zh.md`); transcripts cannot score most tone errors.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; Chao 1968 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `neutral-tone`
*A1 · pronunciation*
- **Form:** short, light syllables with pitch set by the previous tone: particles (了, 吗, 呢, 的, 吧), reduplicated kin terms, many -子 and -们 words.
- **Use:** Particles and many second syllables are light; giving them full tones sounds foreign and can change the word.
- **Pitfalls:** full tone given to particles (all groups); heritage southern speakers use fewer neutral tones (accepted).
- **Teach and prove:** contrast with full-tone syllables. Mastery today: the neutral syllable picked in perception and written without a tone mark (or as 5) in pinyin recall, 85% on two days; reading aloud is scored when the F0 scorer ships (review B5). Profile: P. Scoring today: perception items; audio scorer later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `third-tone-sandhi`
*A1 · pronunciation*
- **Form:** 3 + 3 → 2 + 3; longer runs regroup by phrase; display keeps the written third tone, audio carries the change (map § Reading aids [V-doc]). A neutral syllable that comes from a third tone still raises the first syllable in doubled verbs and some listed words (想想, 等等, 走走, 小姐), while kin-term reduplications stay low (姐姐, 奶奶): kept as a word list, not a rule (review A10) [I].
- **Use:** Third tones change before third tones in every phrase; listeners expect the changed tone even though writing keeps the mark.
- **Pitfalls:** both syllables dipped (all groups); the rise applied to kin-term reduplications; no rise in 想想-type doubled verbs.
- **Teach and prove:** taught with the first greeting; pair drills; the 3 + neutral word list with `verb-reduplication`. Mastery today: the sandhi heard and chosen correctly in 10 common 3+3 words on two days; F0-scored imitation adds to this later, it does not replace it (review B5). Profile: P. Scoring today: today perception (which syllable rises) and recall by choosing the pinyin as said; imitation scored by the F0 scorer when it ships (`phonology/zh.md`).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].
  Verified 9 Dec 2026: the 3 + 3 → 2 + 3 rule and its dependence on word boundaries [V Wikipedia "Standard Chinese phonology", https://en.wikipedia.org/wiki/Standard_Chinese_phonology, read 2026-12-09]; the half-low third tone before tones 1, 2, 4 and the neutral tone [V Lee & Zee 2003 JIPA 33(1) 109-112, https://doi.org/10.1017/S0025100303001208, read 2026-12-09]. The neutral-syllable word list stays [I].

### `yi-bu-tone-changes`
*A1 · pronunciation*
- **Form:** 不 → bú before tone 4; 一 → yí before tone 4, yì before 1/2/3, yī when counting, in ordinals or final. Both are neutral inside A-not-A questions (去不去 qù bu qù), potential complements (听不懂 tīng bu dǒng, 来不及) and V一V (看一看 kàn yi kàn) (review A10). Pinyin display shows all of these as said [V-doc: map § Reading aids item 7].
- **Use:** 一 and 不 are among the most frequent syllables and change tone by context, so the written and spoken tones often differ.
- **Pitfalls:** yī everywhere; 不 always bù; a full tone on the middle 不 of A-not-A forms.
- **Teach and prove:** chunks (一个, 不是, 一天, 去不去) then the rule. Mastery: the tone as said chosen correctly in 10 chunks on two days. Profile: P. Scoring today: perception, and recall by choosing or typing the pinyin as said; typed citation tones are accepted in non-tone tasks (map grading note 8).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK word list pinyin marks the 一 and 不 changes [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].
  Verified 9 Dec 2026: 不 → bú before tone 4, 一 → yí before tone 4, yì before tones 1-3, yī final, in ordinals and before digits, neutral 不 in A-not-A and neutral 一 between reduplicated words [V Wikipedia "Standard Chinese phonology", https://en.wikipedia.org/wiki/Standard_Chinese_phonology, read 2026-12-09]. The potential-complement cases (听不懂, 来不及) stay [I].

### `sibilant-series-zh-z-j`
*A1 · pronunciation*
- **Form:** dental z c s, retroflex zh ch sh r, alveolo-palatal j q x; j q x only before i and ü.
- **Use:** Three sibilant series distinguish many frequent words; most learners have one series.
- **Pitfalls:** en: x and sh merged, q as ch; es, pt-BR, fr: three series collapse into one or two; pt-BR: x and q read as [ʃ]; [ʃ] lies between pinyin x [ɕ] and sh [ʂ], a usable start for both that needs spread lips for x and a curled-back tongue for sh, and is wrong for the affricate q (review A16); hi: retroflex stops transferred.
- **Teach and prove:** tongue-position diagrams, perception, then imitation. Mastery: 85% in three-way perception. Profile: P. Scoring today: perception minimal-pair families (zhī/zī/jī, shì/sì/xì); audio scorer later; Taiwan/southern zh→z merger accepted.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `aspiration-contrast-zh`
*A1 · pronunciation*
- **Form:** b d g z zh j (unaspirated) against p t k c ch q (aspirated); no voicing contrast.
- **Use:** Aspiration, not voicing, separates b/p, d/t, g/k, z/c, zh/ch, j/q; native voicing habits blur it.
- **Pitfalls:** en: the b/p contrast maps fairly well (word-initial English b d g are voiceless unaspirated, p t k aspirated), but learners think of it as voicing, may voice b d g between vowels, and must learn it afresh for z/c, zh/ch and j/q (review A8). es, pt-BR, fr: pinyin b d g sound like their own p t k, so they hear pinyin b as p and need a strong puff for pinyin p t k. hi: positive transfer, but voicing is added.
- **Teach and prove:** paper-in-front-of-mouth demonstration as video; perception first. Mastery today: 85% in perception and pinyin choice on two days; imitation adds to it when the F0/VOT scorer ships. Profile: P. Scoring today: today perception pairs (bā/pā, dà/tà) and choosing the pinyin heard; VOT needs the audio scorer and cannot be read from transcripts.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `mandarin-vowels-u-umlaut-e`
*A1 · pronunciation*
- **Form:** ü (front rounded) vs u; e (back unrounded); apical vowels after z c s / zh ch sh r.
- **Use:** ü against u and the back unrounded e separate common words; the apical vowels follow sibilants in very frequent syllables (是, 四).
- **Pitfalls:** en, es, pt-BR, hi: ü said u; e said as English e or schwa; fr: positive transfer for ü but u misread.
- **Teach and prove:** lip-rounding videos; families. Mastery: 85% perception on ü/u. Profile: P. Scoring today: perception pairs (lǜ/lù); audio scorer later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `nasal-finals-n-ng`
*A1 · pronunciation*
- **Form:** an/ang, en/eng, in/ing; southern in/ing merger recognised, not taught.
- **Use:** -n against -ng separates many frequent pairs; a nasal vowel instead of a coda is a common accent marker.
- **Pitfalls:** pt-BR, fr: vowel nasalised and the consonant dropped; es: final -n assimilated.
- **Teach and prove:** pairs in words. Mastery: 80% perception (the contrast is weak in many natives' speech too). Profile: P. Scoring today: perception pairs (fàn/fàng); audio scorer later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `word-order-time-place-verb`
*A1 · grammar*
- **Form:** S + time + (在) place + V + O; time may also open the sentence; verbs never inflect.
- **Use:** fixed slot order: when and where come before the verb, not after it. Holds in every register.
- **Pitfalls:** en, es, pt-BR, fr: time and place put at the end (SVO + adverbials transfer). hi: verb put last (SOV transfer); time-before-verb transfers positively.
- **Teach and prove:** tile ordering from day one with a fixed slot frame; recognition (choose the well-formed order), recall (build from tiles), production (spoken self-description graded for slot order). Mastery: time and place before the verb in 9 of 10 free answers. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 (adverbials of time and place) [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `shi-identity`
*A1 · grammar*
- **Form:** N 是 N; 不是; 是 never inflects.
- **Use:** identity, job, nationality, classification. Not used before adjectives (see `adjective-predicates-hen`), not for location (在).
- **Pitfalls:** all groups: 是 inserted before adjectives (是 + 好); 是 used for "be in a place"; 没是 for the negative instead of 不是.
- **Teach and prove:** chunk first with names and jobs, then contrast cards 是 / 在 / Adj; recognition of the right link word; production in self-introduction. Mastery: no 是 before adjectives in 10 answers. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 是-sentences [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `adjective-predicates-hen`
*A1 · grammar*
- **Form:** S + 很 + Adj; 太 + Adj + 了; 真, 非常; 最 + Adj (HSK 3.0 level 1 [V], review B11); 不 + Adj.
- **Use:** adjectives are verb-like predicates. A bare adjective sounds contrastive, so 很 is a near-empty default; 太…了 is excessive or exclamatory.
- **Pitfalls:** en, es, pt-BR, fr, hi: 是 + Adj; 很 read as "very" and dropped where the speaker does not mean very, leaving a contrastive bare adjective.
- **Teach and prove:** contrast 是 + N against 很 + Adj on the same card; recall in describing people and things. Mastery: correct link in mixed N/Adj items (8 of 10) and spontaneous 很 in description. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 adjective predicates, degree adverbs [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `negation-bu-mei`
*A1 · grammar*
- **Form:** 不 + V/Adj; 没 / 没有 + V; 没有 + N; 不 bú before a fourth tone (`yi-bu-tone-changes`).
- **Use:** 不 for habits, will, wishes, states and the future; 没 for what did not happen and for not having. In speech 没 alone before verbs is the norm.
- **Pitfalls:** all groups: 不 for past events; 没 + V + 了 with completed-action 了 (没(有) + N + 了, "none left", is correct: change-of-state 了, `le-change-of-state`; map grading note 6); 不有 for not having. es, pt-BR, fr: one negator transferred to both functions.
- **Teach and prove:** two-column sort (habit/will against did-not-happen), then mixed recognition, then answers to past/habit questions. Mastery: 9 of 10 correct in mixed past/habit items; never 不有. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 negative adverbs [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `ma-questions`
*A1 · grammar*
- **Form:** statement + 吗; answer by repeating the verb or adjective (affirmative or 不/没 + V).
- **Use:** neutral yes/no question; no word order change. "Yes" and "no" words (是的, 对, 不) exist but repeating the verb is the default.
- **Pitfalls:** en, es, fr, pt-BR: rising intonation without 吗 used as the only marker; 吗 added to question-word questions; answering 是 to every question.
- **Teach and prove:** paired with `a-not-a-questions` as the two neutral types; recognition (is this a question), production of short answers by verb echo. Mastery: no 吗 with question words; verb-echo answers. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `question-words-in-place`
*A1 · grammar*
- **Form:** 什么, 谁, 哪, 哪儿/哪里, 几 + MW, 多少, 怎么 in the slot of the answer.
- **Use:** in-situ questions; 几 for small expected numbers, 多少 for open amounts and prices.
- **Pitfalls:** en, es, pt-BR, fr: question word moved to the front; 吗 added; 几 used without a measure word.
- **Teach and prove:** substitution drill: answer slot ↔ question word; recognition in listening; production in ordering and directions tasks. Mastery: question word in place, no 吗, 几 + MW. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 question pronouns [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `a-not-a-questions`
*A1 · grammar*
- **Form:** V不V, Adj不Adj, 有没有, 是不是; two-syllable verbs often A不AB (喜不喜欢); for past events V没V (去没去) and V(了)没有.
- **Use:** neutral question, very frequent in speech; 是不是 also works as a tag. The 没 forms ask about past events; they are standard and very common in northern speech (review A5). Recognised at A1, produced at A2 with `guo-experience` (V过没有) and `le-change-of-state`. The middle 不 is neutral (qù bu qù, `yi-bu-tone-changes`).
- **Pitfalls:** all groups: 吗 added to A-not-A; V不V used for a past event where V没V or V了没有 fits; adverbs like 也 or 很 placed before an A-not-A form.
- **Teach and prove:** taught as a transform of `ma-questions`; listening recognition first (fast speech blurs the middle 不), then production. Mastery: no A-not-A + 吗; no adverb + A-not-A; V没V and V(了)没有 always accepted where a past question fits (map grading note 8). Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 正反问句 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `ne-and-haishi-questions`
*A1 · grammar*
- **Form:** N + 呢 (and you, where is); A 还是 B (either-or question).
- **Use:** 呢 follows up on a topic or asks where something is; 还是 offers alternatives in questions only (statements use 或者, `haishi-vs-huozhe`).
- **Pitfalls:** en, es, fr: 或者 in questions; 吗 added to 还是 questions.
- **Teach and prove:** dialogue frames (greeting then 你呢); choice questions in ordering. Mastery: 还是 for questions in a mixed set with A2's 或者. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 还是 questions, G-L2 呢 ellipsis [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `pronouns-and-men`
*A1 · grammar*
- **Form:** 我, 你, 您, 他, 她, 它, -们; 咱们 recognised.
- **Use:** 们 only with people (and pets in speech); 您 for elders, strangers in service, customers; 他/她/它 sound the same (tā). 咱们 includes the listener (more northern).
- **Pitfalls:** en, fr, es: 们 added after numbers or to non-human nouns; 您们 overused (rare in speech); written 他 for every tā in dictation.
- **Teach and prove:** audio-only tasks accept 他/她/它 interchangeably (`docs/languages/zh.md` §E.3 [V-doc]); 您 tied to `address-terms-zh`. Mastery: 您 in service frames; no Num + N + 们. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 personal pronouns [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `measure-words-basic`
*A1 · grammar*
- **Form:** Num/这/那/几 + MW + N; 个 default; 本, 杯, 张, 块, 口, 家, 位, 件.
- **Use:** obligatory between a number or demonstrative and a noun. 个 is accepted in speech for most count nouns; specific MWs signal fluency.
- **Pitfalls:** en, es, pt-BR, fr, hi: MW left out (Num + N); MW used after the noun. Heritage: Cantonese MW choices (只, 部) transferred.
- **Teach and prove:** each noun is taught with its MW as one unit (the tap card shows it, `docs/languages/zh.md` §E.1 [V-doc]); tile items with an empty MW slot; 个 accepted with a note where a specific MW is expected. Mastery: no missing MW in 10 counted phrases. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 measure words [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `er-vs-liang`
*A1 · grammar*
- **Form:** 两 + MW; 二 in counting, ordinals (第二), dates (二月), 十二, phone numbers; 1 said yāo in numbers read out.
- **Use:** two different words for two. 两 for quantities; 二 for the number as a numeral.
- **Pitfalls:** all groups: 二个 for two of something; 两月 for February; yī read in phone numbers and room numbers where natives say yāo.
- **Teach and prove:** sorting task by context (quantity / numeral); listening to phone numbers with yāo. Mastery: 两 before MWs, 二 elsewhere, in mixed items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 二/两 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `demonstratives-zhe-na`
*A1 · grammar*
- **Form:** 这 / 那 / 哪 + (Num) + MW + N; 这儿/那儿/哪儿 (north) and 这里/那里/哪里; 这个 often said zhèige, 那个 nèige.
- **Use:** pointing and selection; 这么 and 那么 come later with `bi-comparison`. Both place-word sets are taught; the spoken zhèi/nèi readings are recognised and accepted.
- **Pitfalls:** en, es, fr: MW left out (这 + N with a number); 那 for "then" confused with demonstrative 那.
- **Teach and prove:** listening first (zhèige vs zhège both accepted), then production in shop frames. Mastery: 这/那 + MW in ordering tasks. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 demonstratives [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `possessive-de`
*A1 · grammar*
- **Form:** N/Pron + 的 + N; 的 dropped with kin and close groups (我妈妈, 我们公司); 的 before descriptions of two syllables or more.
- **Use:** possession and general linking; the bridge to `de-relative-clauses`.
- **Pitfalls:** en, es, fr, pt-BR: possessor placed after the noun (transfer of "of" / de); 的 doubled; 的 kept everywhere (sounds stiff with family).
- **Teach and prove:** contrast cards with and without 的; recognition in captions. Mastery: possessor before noun every time; 的 drop with kin accepted, not required. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 的 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `you-have-and-there-is`
*A1 · grammar*
- **Form:** S + 有 + N; place + 有 + N; 没有 (never 不有).
- **Use:** having and existence. The place-first frame is the everyday "there is"; the location of a known thing uses 在 (`zai-location`).
- **Pitfalls:** all groups: 不有; 有 for location of a known item (the bank 有 where); es, pt-BR, fr: "there is" rendered with 是.
- **Teach and prove:** contrast 有 (what is there) against 在 (where it is) on paired cards; picture description. Mastery: 没有 always; correct 有/在 choice in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 有-sentences [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `zai-location`
*A1 · grammar*
- **Form:** S + 在 + place (verb); 在 + place + V (coverb).
- **Use:** where someone or something is; where an action happens, placed before the verb.
- **Pitfalls:** en, es, fr, pt-BR: 在-phrase after the verb for the place of an action; 是 for location. hi: correct order transfers.
- **Teach and prove:** taught with `word-order-time-place-verb`; tile items. Mastery: 在-phrase before the verb in production; with a common noun the localizer from `localizers-shang-li` (A1, taught next) is required, and A1 items with 在 + a common noun come only after it. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 在 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `localizers-shang-li`
*A1 · grammar*
- **Form:** N + 上 / 里 / 下 / 外 / 前 / 后; N + 旁边 / 对面 / 中间; -边 and -面 forms; place names take none.
- **Use:** a thing-noun becomes a place; required after 在 and with 有 for common nouns. HSK 3.0 level 1 方位名词 [V]; re-levelled A2 → A1 after review B1, because every 在-phrase with a common noun needs it.
- **Pitfalls:** all groups: localizer left out (在 + 桌子 type); localizer added to country names; preposition-before transfer (上 placed before the noun).
- **Teach and prove:** room and map pictures; tiles. Mastery: localizer present for common nouns and absent for place names in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 方位名词 [V]; re-levelled A2 → A1 on 9 Dec 2026 (review B1), because 在 + a common noun needs it (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `le-completed-action`
*A1 · grammar*
- **Form:** V + 了 + Num/MW + O; sentence-final 了 in a few chunks (Adj + 了, weather verb + 了); negation 没 + V without 了.
- **Use:** completion of a bounded event. Not a past tense: past habits and past states take no 了.
- **Pitfalls:** en, es, pt-BR, fr: 了 on every past verb and on habits; 了 kept with 没; V + 了 + bare object left hanging (needs a number, a modifier or a following clause).
- **Teach and prove:** chunk first (counted objects), contrast with habit sentences that refuse 了; the full contrast is A2 (`le-change-of-state`). Mastery: no 了 with 没; counted-object pattern correct; 了 errors flagged, not failed, outside 了 tasks (map grading note 6 [V-doc]). Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 了1 and 了2 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `want-xiang-yao`
*A1 · grammar*
- **Form:** 想 + V (would like; also miss + N); 要 + N/V (want, will, order); 不想 + V (not want to); 不要 + N and bare 不要 / 不要了 (declining an object); 不要 + V (don't, as a command).
- **Use:** 想 is softer; 要 is direct and also used for ordering. 不想 + V says you do not want to do something. 不要 + N, 不要 and 不要了 are the normal way to decline an object (a bag at the till), while 不想 + N usually means "not miss". 不要 + V is a prohibition as a command; after 我 it is a blunt refusal, a register point, not an error (review A4).
- **Pitfalls:** all groups: 不想 + N to decline an object (heard as "I don't miss it"); 要 in polite requests where 想 is softer; a blunt 我 + 不要 + V where a softer 不想 + V fits (register note, never marked wrong).
- **Teach and prove:** ordering frames (要 + item); declining at the till (不要 + N, tested again in `everyday-transactions`); wishes (想 + V). Mastery: the right negative chosen for an object, an activity and a command in mixed items (8 of 10), and one 不要 + N refusal produced in a scene. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 想, 要 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `can-hui-neng-keyi`
*A1 · grammar*
- **Form:** 会 + V (learned skill), 能 + V (able in the circumstances), 可以 + V (permitted); 可以吗 as a request tag.
- **Use:** core senses only at A1; prediction 会 is A2 (`future-hui-and-jiang`). 能 and 可以 overlap in requests.
- **Pitfalls:** en, es, pt-BR, fr: one "can" word for all three; 能 for language skills (会说 is the norm). hi: सकना transfer, same issue.
- **Teach and prove:** three-picture sort (skill / circumstance / permission); production in classroom and shop frames. Mastery: 会 for languages and skills, 可以 for permission, in mixed items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 会, 能; G-L2 可以 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `serial-verbs-basic`
*A1 · grammar*
- **Form:** 去/来 + place + V (O); 坐/骑 + vehicle + 去/来; 用 + tool + V.
- **Use:** two verb phrases in sequence share a subject, the first giving direction, means or purpose. Placed at A1 for frequency though HSK 3.0 lists 连动句 at level 2 [V-doc: map].
- **Pitfalls:** en, es, fr, pt-BR: a "to" word inserted (为了 or 去 doubled); means put after the main verb.
- **Teach and prove:** tiles with the means slot before the action; production in "how do you get there". Mastery: correct order without a linking word in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 连动句1 [V]; placed at A1 for frequency (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `he-gen-ye-dou`
*A1 · grammar*
- **Form:** A 和 B, A 跟 B (nouns only); 跟 + person (with); S + 也 + V; plural S + 都 + V.
- **Use:** 和 never joins clauses or verbs; 也 and 都 are adverbs and sit before the verb, never at the end.
- **Pitfalls:** en, es, fr, pt-BR, hi: 和 used for "and" between clauses; 也 placed at the end ("too") or before the subject; 都 before the subject.
- **Teach and prove:** error-spotting items (和 between clauses); tile placement of 也/都. Mastery: no clause-joining 和 in writing tasks; 也/都 before the verb. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `ba-suggestions-and-guesses`
*A1 · grammar*
- **Form:** V + 吧 (let's, softened command); statement + 吧 (checking a guess).
- **Use:** softening particle; distinct from the 把 construction despite the shared sound ba (the map id says "ba" for the particle 吧).
- **Pitfalls:** all groups: 吧 confused with 吗 in guess questions (both fine but differ in expectation); 吧 overused in requests to superiors.
- **Teach and prove:** listening contrast 吗 / 吧 in guesses; production of suggestions. Mastery: correct particle in 8 of 10 guess-vs-question items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 吧1, G-L2 吧 questions [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `everyday-vocab`
*A1 · vocabulary*
- **Form:** Scope: the high-frequency core for people, objects and daily life, taken from the word list (`frequency/zh.md`) after closed classes (particles, pronouns, numbers, MWs) are pinned to grammar. Size and band: part of the ~600-word A1 target; word ranks 1–600 (`frequency/zh.md`, Targets and bands). Each entry carries: characters, pinyin, tone, MW for nouns, traditional form, gloss, HSK level, frequency band.
- **Use:** Core high-frequency words for people, objects and daily life, from the spoken frequency list (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** Tone learned loosely, so 买 mǎi and 卖 mài merge; nouns learned without their measure word; 知道 (a fact) against 认识 (a person or place): en speakers use one verb, es, fr and pt-BR transfer saber/savoir/saber against conocer/connaître/conhecer positively; 东西 'thing' with its neutral second syllable. [I]
- **Teach and prove:** tap-to-learn in captions plus review; recognition then recall in context. Mastery: per-word spaced-review state. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); frequency list (§ Vocabulary targets); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `numbers-time`
*A1 · vocabulary*
- **Form:** Scope: numbers to 99 and 零 (HSK 3.0 level 1 [V]), prices (块/毛 said, 元/角 written), the clock (点, 分, 半, 刻). Size and band: ~40 items; all top-1,000. Each entry carries: characters and digits, pinyin with the 一 tone changes as said, spoken/written pair where they differ.
- **Use:** Numbers to 99 and their characters, 零 for zero, prices said with 块 and 毛 and written with 元, and the clock: big units before small ones (map description; can-dos ['cando.a1.vocabulary', 'cando.a1.listening', 'cando.a1.mediation']).
- **Pitfalls:** 二 used before a measure word (needs 两); internal zero 零 left out; 一 read yāo in phone and room numbers not recognised; clock order (点 before 分) reversed; spoken 块/毛 against written 元/角 not matched; 半 placement (两点半). [I]
- **Teach and prove:** no prerequisite since the review (B2): the number characters come from `script-first-characters` in parallel, and digits prove the concept; listening to prices and times at speed; typing prices; big units before small ones. Mastery: 9 of 10 prices and times understood at natural speed. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 money and time expressions [V]; G-L1 零 [V]; prerequisite `script-first-characters` removed on 9 Dec 2026 (review B2) so that spoken numbers are not gated on stroke tracing (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `family-vocab`
*A1 · vocabulary*
- **Form:** Scope: parents, siblings named by age (哥哥, 姐姐, 弟弟, 妹妹), children, spouse; the full system is B1 (`kinship-system`). Size and band: ~15 words; HSK 3.0 level 1 [V-doc: map]. Each entry carries: the neutral tone on reduplicated second syllables, MW (个, 位 polite).
- **Use:** Close family words, with older and younger siblings named separately; the full kinship system waits for B1 (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** Sibling words chosen without relative age (哥哥 against 弟弟); en, es, fr, pt-BR expect one word per relation and later meet sides and seniority (B1 `kinship-system`); hi distinguishes sides already, a positive transfer; 爱人 'spouse' read as 'lover'. [I]
- **Teach and prove:** family-tree card; describing one's family. Mastery: older/younger distinction made unprompted. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `food-drink-vocab`
*A1 · vocabulary*
- **Form:** Scope: staples, common dishes, drinks, restaurant and delivery words. Size and band: ~50 words; mostly top 2,000. Each entry carries: MW (碗, 杯, 份, 个), whether it is a menu (written) or spoken word.
- **Use:** Common dishes, drinks, staple foods and restaurant words (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** 喝 for soup (喝汤) where en and fr speakers expect 'eat' (es and pt-BR tomar is closer); 饭 is both cooked rice and a meal; measure words 碗, 杯, 瓶, 份 swapped; 吃药 (take medicine) avoided as odd and replaced by a translated 'take' verb, though 吃药 is the everyday form. [I]
- **Teach and prove:** menu reading with pinyin fading; ordering tasks. Mastery: orders a meal with the right MWs. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `home-vocab`
*A1 · vocabulary*
- **Form:** Scope: rooms, furniture, appliances, everyday objects. Size and band: ~35 words. Each entry carries: MW (张 for tables and beds, 把 for chairs, 台 for machines).
- **Use:** Rooms, furniture and everyday objects (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** Measure words 张 (table, bed), 把 (chair, key), 台 (appliance) swapped for 个; 房间, 房子 and 家 confused (room, house, home); localizers left off with these nouns (`localizers-shang-li`). [I]
- **Teach and prove:** picture labelling, then `you-have-and-there-is` descriptions. Mastery: names and counts objects in a room. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `colors-vocab`
*A1 · vocabulary*
- **Form:** Scope: 红, 黄, 蓝, 绿, 白, 黑 and others, with and without 色; 的 when modifying (红色的). Size and band: ~12 words. Each entry carries: form with 色 and without; cultural note on red and white (festive and funeral) for `festivals-and-zodiac-vocab`.
- **Use:** Colour words with 色, and as plain adjectives (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** 的 left out when a colour word is the predicate after 是 (是 + 红色的); 青 spanning green, blue and black in set words; 黄色 can mean 'smutty' in some contexts (recognised only, never taught as the main sense); 红 has positive, festive connotations unlike some other languages' 'red'. [I]
- **Teach and prove:** picture matching; description. Mastery: colour as predicate (很红) and as modifier (红色的). Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L2 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `body-vocab`
*A1 · vocabulary*
- **Form:** Scope: body parts and 疼 / 不舒服 for pain. Size and band: ~20 words. Each entry carries: MW where countable; the neutral tone in 肚子, 鼻子 (-子 suffix).
- **Use:** Body parts and saying where it hurts (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** Order body part + 疼 (头疼) reversed; 疼 (spoken) against 痛 (written and compounds); 不舒服 for feeling unwell missed; 脸 and 面 (face) register confusion. [I]
- **Teach and prove:** pointing tasks; saying what hurts with 疼. Mastery: reports a symptom with body part + 疼. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1/L2 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `clothing-vocab`
*A1 · vocabulary*
- **Form:** Scope: clothes, 穿 for worn-on-body items, 戴 for hats, glasses, watches, masks. Size and band: ~20 words. Each entry carries: MW (件 for tops, 条 for trousers and skirts, 双 for shoes), verb 穿 or 戴.
- **Use:** Clothes and the verb 穿, with 戴 for hats and glasses (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** One 'wear' verb transferred: en wear, es llevar, pt-BR usar, fr porter all map onto both 穿 (clothes, shoes) and 戴 (hats, glasses, watches, masks); measure words 件 (tops) and 条 (trousers, skirts) swapped. [I]
- **Teach and prove:** 穿/戴 sort; shop frames. Mastery: correct verb in 9 of 10. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1/L2 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `weather-vocab`
*A1 · vocabulary*
- **Form:** Scope: 冷, 热, 下雨, 下雪, 刮风, 晴, 阴, temperatures in 度. Size and band: ~20 words. Each entry carries: whether it is an adjective or verb-object word (下雨 takes 了 for "it started").
- **Use:** Weather, seasons and temperature (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** 下雨 and 下雪 are verb-object, with no bare 'rain' verb; 零下 for below zero; temperatures in 度 with the number first; 天气 against 天 (day, sky); 晴 and 阴 used like ordinary adjectives with 很, where 晴天/阴天 and 天晴了 are the usual forms. [I]
- **Teach and prove:** forecast cards (written 晴/阴, spoken equivalents). Mastery: reads an app forecast. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `places-town-vocab`
*A1 · vocabulary*
- **Form:** Scope: shops, supermarket, metro, hospital, bank, toilet and their signs. Size and band: ~35 words. Each entry carries: sign form (often written-style: 出口, 入口, 洗手间), spoken form.
- **Use:** Shops, the supermarket, the metro, the hospital and their signs (map description; can-dos ['cando.a1.vocabulary', 'cando.a1.reading']).
- **Pitfalls:** Most common nouns after 在 need a localizer, while proper place names and place-type nouns (学校, 银行) do not (`localizers-shang-li`); 厕所 against 洗手间 register; 出口 and 入口 confused on signs; 银行 háng (not xíng) as a polyphone. [I]
- **Teach and prove:** sign reading without pinyin from the gate; asking where with 在哪儿. Mastery: reads ten common signs. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1/L2 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `directions-vocab`
*A1 · vocabulary*
- **Form:** Scope: 左, 右, 前, 后, 旁边, 对面, 一直走, 拐; position words after the noun. Size and band: ~20 words; the N + localizer pattern is the A1 concept `localizers-shang-li` (re-levelled from A2, review B1), taught right after this one. Each entry carries: short and -边/-面 forms.
- **Use:** Left, right, front, back, next to and straight on, with the position words after the noun (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** Position word after the noun (N + 上/里/旁边) against en, es, fr, pt-BR prepositions before it; 往 against 向 in giving directions; 前面 and 后面 in time against space. [I]
- **Teach and prove:** map tasks; following spoken directions. Mastery: follows a three-step direction. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 position nouns [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `jobs-vocab`
*A1 · vocabulary*
- **Form:** Scope: common jobs and workplaces. Size and band: ~25 words. Each entry carries: MW (位 polite, 个 neutral), title use (王老师, 李医生).
- **Use:** Common jobs and workplaces (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** en speakers add 一个 in 是 + job by analogy with 'a' (grammatical and common in speech, but bare 是 + job is the neutral form; es, fr and pt-BR use no article here either); 当 and 做 (work as) confused; job titles used as address terms (老师, 医生) not recognised as polite. [I]
- **Teach and prove:** self-introduction; 做什么工作 frame recognised. Mastery: states own job and asks another's. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `days-months-seasons`
*A1 · vocabulary*
- **Form:** Scope: 星期/周/礼拜 + number (Sunday 天/日), months as number + 月, dates 号 (spoken) / 日 (written), year–month–day order. Size and band: ~25 items. Each entry carries: spoken and written variants; 礼拜 flagged as southern and Taiwan.
- **Use:** Weekdays as 星期 or 周 plus a number, months as numbers plus 月, and dates from year down to day (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** 星期天/星期日 with no number; 号 (spoken) against 日 (written) dates; year-month-day order reversed; 上 'last' and 下 'next' read as 'up' and 'down' (上个月, 下个星期); 礼拜 recognised as regional and spoken. [I]
- **Teach and prove:** calendar reading; date order big to small. Mastery: says and writes any date. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 date expressions [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `common-adjectives`
*A1 · vocabulary*
- **Form:** Scope: frequent adjectives and their opposites. Size and band: ~40 words from word ranks 1–1,000. Each entry carries: antonym pair, whether it is often doubled (`four-character-patterns` later).
- **Use:** Frequent adjectives and their opposites (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** 很 read as 'very' and dropped, leaving a contrastive bare adjective (`adjective-predicates-hen`); 的 after an adjective before a noun left out or over-used (好人 needs none); 好 + V compounds (好吃, 好看) parsed as two words. [I]
- **Teach and prove:** opposite pairs; predicate use with 很. Mastery: describes with 很 + Adj. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR; frequency list; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `common-verbs`
*A1 · vocabulary*
- **Form:** Scope: the most frequent verbs including verb-object words (吃饭, 睡觉, 上班). Size and band: ~60 verbs from word ranks 1–1,000. Each entry carries: whether it is a separable verb (flag for B1 `separable-verbs`), typical complements.
- **Use:** The most frequent verbs, including the verb-object words like 吃饭 and 睡觉 (map description; can-dos ['cando.a1.vocabulary']).
- **Pitfalls:** A verb-object word given a second object (吃饭 + another food); 看, 看见 and 见 confused (look, see, meet); 说, 讲 and 告诉 (say, speak, tell) chosen by the native verb; 学 against 学习. [I]
- **Teach and prove:** picture-verb matching; daily-routine telling. Mastery: correct generic object in verb-object words (no bare 吃 for "eat a meal"). Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR; frequency list; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `introducing-yourself`
*A1 · phrasing*
- **Form:** Frames by label: 叫 + name; 是 + nationality/job; 住在 + place; 认识 + 你/您 + 很高兴 or 很高兴认识 + 你/您 as a set greeting frame (ruled a formula in the review, A15/B10).
- **Use:** first meeting: name (family name first), nationality, job, city; nice-to-meet-you formulas. Register boundary: 您 and 贵姓 for formal contexts (B1 `formal-register`); casual among peers.
- **Pitfalls:** Given name said first (Chinese order is family name first); 是 + nationality with an article-like 一个 from en (grammatical, but bare 是 + nationality is the neutral self-introduction); the greeting frame 认识 + 你/您 + 很高兴 reordered; 您 not used with an older person. [I]
- **Teach and prove:** guided self-introduction recorded; recognition of others' introductions. Mastery: name, nationality or job, and city given with the right frames in a typed or spoken introduction (all 4 parts) on two days, and the greeting frame chosen in recognition (review B3). Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `likes-and-dislikes`
*A1 · phrasing*
- **Form:** Frames by label: 喜欢 + V-O; 好 + V (good to V) compounds.
- **Use:** saying what one likes; 喜欢 + N/V, 不喜欢, 爱, 好吃/好看/好玩. Register boundary: 爱 is strong in some contexts; 讨厌 strong dislike, use with care.
- **Pitfalls:** a verb-object word cut to its verb after 喜欢 (喜欢唱 for 喜欢唱歌, 喜欢跳 for 喜欢跳舞); 好吃 and 好看 split into two words. [I]
- **Teach and prove:** preference surveys; reactions to feed items. Mastery: states three likes and dislikes with reasons at A2. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `everyday-transactions`
*A1 · phrasing*
- **Form:** Frames by label: 要 + Num MW + N; 多少钱; 不要 + N and 不要了 to decline (bag, receipt; review A4); 扫码 recognised.
- **Use:** ordering, asking prices, paying by phone (QR), the cashier's set questions (bag, receipt, membership). Register boundary: service-neutral; 您 from staff.
- **Pitfalls:** Measure word missing (要 + Num + N); 不要 avoided as rude when it is the normal way to decline at a till (review A4); 多少钱 against 几块 for small amounts; QR-payment words unknown. [I]
- **Teach and prove:** role-play with a simulated cashier; listening to fast service talk. Mastery: completes a purchase in simulation, including one declined offer, on two days. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `simple-online-posts`
*A1 · phrasing*
- **Form:** Frames by label: V 了 + O chunk; 好 + Adj; reaction emoji and 哈哈.
- **Use:** a short post about what one did or liked, a reaction, a simple form with family name first. Register boundary: informal; message style comes at A2 (`informal-messages`).
- **Pitfalls:** Romance-language punctuation habits; 了 added to every verb; overly formal words in a casual post. [I]
- **Teach and prove:** guided post composer with tiles, then typed with the pinyin IME (`script-pinyin-typing` is a prerequisite since the review, B14). Mastery: a two-line post with one 了 chunk, built from tiles or typed, on two days. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `relaying-simple-information`
*A1 · phrasing*
- **Form:** Frames by label: 他说 + content (simple); numbers and times.
- **Use:** passing on a time, price, place or name from a sign, message or person. Register boundary: neutral.
- **Pitfalls:** Numbers and times relayed in the native order (clock time, date order); 他说 followed by a conjunction translated from the native language. [I]
- **Teach and prove:** mediation item: read a sign, tell a partner (typed or spoken). Mastery: correct information passed in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `greetings-politeness`
*A1 · register*
- **Form:** Frames by label: 你好, 您好, 谢谢, 对不起, 不好意思, 再见, 拜拜.
- **Use:** hello, goodbye, thanks, apologies; greetings by situation-question (吃了吗 type formulas recognised). Register boundary: 你好 is less used among friends than learners think; 不好意思 is the everyday light apology.
- **Pitfalls:** 吃了吗-type greetings answered as real questions; 不好意思 against 对不起 by seriousness; 再见 against 拜拜 register; 你好 over-used among friends. [I]
- **Teach and prove:** situational recognition; production in role-play. Mastery: chooses 不好意思 vs 对不起 appropriately in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 [I]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `address-terms-zh`
*A1 · register*
- **Form:** Frames by label: surname + 老师/医生/经理; 师傅.
- **Use:** family name + title (王老师), 您 for elders and in service, 师傅 for drivers and tradespeople; full names among peers. Register boundary: given name alone is intimate; 同志 dated; 小姐 avoided (A2 note).
- **Pitfalls:** First names used with elders or in service; 先生/小姐 used everywhere (小姐 can be sensitive in some contexts) [I]; 师傅 not known for drivers and tradespeople. [I]
- **Teach and prove:** picture-to-address matching. Mastery: right address term in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Everyday usage (judgement) [I]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `thanks-and-modest-replies`
*A1 · register*
- **Form:** Frames by label: 不客气, 没事, 不用谢; 过奖了; 哪里 recognised as dated.
- **Use:** replying to thanks and praise. Register boundary: close friends thank each other less (over-thanking reads as distant).
- **Pitfalls:** Praise accepted with 谢谢 only, where a modest deflection is expected; 哪里哪里 over-used (sounds dated); 不客气 against 没事 by situation. [I]
- **Teach and prove:** reply choice items. Mastery: deflects praise rather than accepting it in role-play. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Everyday usage (judgement) [I]; situations and frames are the writer's knowledge, not checked against a corpus [I].

## A2

64 entries, in implementation-list order.

### `le-change-of-state`
*A2 · grammar*
- **Form:** sentence-final 了 (new situation); V 了 + duration + 了 (up to now and continuing); 不 + V + 了 (not any more).
- **Use:** 了2 marks a change relevant now; with 了1 it gives "have been V-ing for". The A1/A2 contrast is the hardest 了 point.
- **Pitfalls:** en, es, pt-BR, fr: final 了 read as past; the double-了 duration frame misread as finished; 不…了 not recognised as "no longer".
- **Teach and prove:** timeline visuals contrasting 了1, 了2 and both; listening first. Mastery: meaning chosen correctly in 8 of 10 mixed 了 items; production in duration answers. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 了2 [V]; full contrast at A2 (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `guo-experience`
*A2 · grammar*
- **Form:** V + 过; 没 + V + 过; 过 + Num 次.
- **Use:** life experience (have ever); also completion with 过 as a complement in a few verbs (recognised).
- **Pitfalls:** all groups: 了 for experience; 不 + V 过.
- **Teach and prove:** "have you ever" surveys with A-not-A (V 过没有). Mastery: 没…过 in negatives every time. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 过 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `progressive-zai-ne`
*A2 · grammar*
- **Form:** (正)在 + V (O) (+ 呢); V + 着 + 呢 (state, recognised).
- **Use:** action in progress; often just 呢 in speech. Not used with stative verbs (知道, 是).
- **Pitfalls:** en, es, pt-BR, fr: progressive with stative verbs (transfer of -ing / estar + -ndo); 在 placed after the verb.
- **Teach and prove:** picture description "what are they doing"; recognised in A1 captions already. Mastery: no progressive with statives in 10 items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 进行态 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `zhe-durative`
*A2 · grammar*
- **Form:** V + 着 (lasting state); V1 着 + V2 (manner while doing).
- **Use:** resultant state (open, sitting, wearing); accompanying manner. Distinct from progressive 在.
- **Pitfalls:** all groups: 着 used for ongoing actions in place of 在; 着 with 了 together.
- **Teach and prove:** picture pairs (door being opened / door open); existential use comes at B1 (`existential-sentences`). Mastery: 8 of 10 in 在/着 choice. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 着 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `de-complement-manner`
*A2 · grammar*
- **Form:** V + 得 + (很) Adj; (V) O + V 得 + Adj or O fronted.
- **Use:** how well or how an action is (habitually or on an occasion) done; compliments on language skill use it constantly.
- **Pitfalls:** all groups: adverb before the verb (manner adverb transfer); V + O + 得 without copying the verb.
- **Teach and prove:** compliment and evaluation tasks; verb-copy pattern drilled with `verb-copying` (B1). Mastery: 得 complement in evaluations, verb copied or object fronted. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 状态补语1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `resultative-complements-basic`
*A2 · grammar*
- **Form:** V + 完 / 懂 / 好 / 到 / 见 / 错 / 清楚 / 干净; 没 + V-result.
- **Use:** attained result; separates trying (看) from succeeding (看见, 看懂). Completive aspect in Mandarin.
- **Pitfalls:** all groups: result left out (看 for 看见); 不 + V-result for the past.
- **Teach and prove:** paired cards try/succeed; listening. Mastery: correct result complement in 8 of 10 cloze items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 and G-L3 结果补语 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `directional-complements-simple`
*A2 · grammar*
- **Form:** V + 来 / 去; V + 上 / 下 / 进 / 出 / 回 / 过 / 起; object of place before 来/去.
- **Use:** direction relative to the speaker; place object goes between verb and 来/去.
- **Pitfalls:** all groups: place object after 来/去; 来/去 chosen by the mover's view, not the speaker's.
- **Teach and prove:** animation items (towards/away); tiles. Mastery: correct 来/去 and object position in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 趋向补语1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `potential-complements-chunks`
*A2 · grammar*
- **Form:** 听不懂, 看不见, 来不及, 买不到, 找不到, 吃不了 as chunks.
- **Use:** cannot (because of the result not being reachable); natives use these where English uses "can't"; 不能 + V sounds like not allowed.
- **Pitfalls:** all groups: 不能听懂 for 听不懂.
- **Teach and prove:** chunk cards with situations; the productive pattern at B1 (`potential-complements`). Mastery: chunk chosen over 不能 in 4 of 5 situations. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 可能补语1 [V]; placed at A2 for frequency (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `bi-comparison`
*A2 · grammar*
- **Form:** A 比 B + Adj (+ 一点儿 / 多了 / 得多 / Num); 更, 还 before Adj; 最 + Adj; A 没有 B (那么) + Adj; A 跟 B 一样 (+ Adj); with a 得 complement A 比 B + V 得 + Adj or A + V 得比 B + Adj (HSK 3.0 level 3 比较句4 [V], review A13).
- **Use:** comparison, superlative and equality (re-described today). 很 and 非常 never appear in 比 sentences.
- **Pitfalls:** all groups: 很 inside 比 sentences; 不比 used for "less than" (it means "not more than"); amount placed before the adjective.
- **Teach and prove:** picture comparisons with numbers; error spotting with 很. Mastery: no 很 in 比 sentences; 没有 for "not as" in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 and G-L2 比较句, G-L3 比较句4 (with 得) [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `shi-de-emphasis`
*A2 · grammar*
- **Form:** (是) + time / place / means / agent + V + 的 (+ O); 是 often dropped.
- **Use:** for known past events, focusing on the circumstance; the everyday "when/how did you come" frame.
- **Pitfalls:** en, es, fr, pt-BR: 了 used instead; 是…的 for future events.
- **Teach and prove:** question–answer frames about arrival and origin. Mastery: 是…的 in answers about circumstances of past events. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 是…的句1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `verb-reduplication`
*A2 · grammar*
- **Form:** VV, V一V (one-syllable), ABAB (two-syllable); V 了 V for past.
- **Use:** a quick try, a casual or softened request; never with progressive or result complements.
- **Pitfalls:** AABB used for verbs (that is the adjective pattern, `adjective-reduplication-and-degree`); reduplicated verbs with 在; no rise on the first syllable of 想想-type third-tone verbs (`third-tone-sandhi`).
- **Teach and prove:** request softening contrast; feed chunks. Mastery: right pattern by syllable count. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 动词重叠 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `duration-and-frequency`
*A2 · grammar*
- **Form:** V + (了) + duration / Num 次 / 遍 / 下; pronoun objects before the count, noun objects after.
- **Use:** how long and how many times, after the verb.
- **Pitfalls:** en, es, fr, pt-BR, hi: duration before the verb (transfer of time-adverbial position); 次 placed before the verb.
- **Teach and prove:** contrast cards: point in time before the verb, duration after. Mastery: 8 of 10 in placement items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 and G-L3 数量补语 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `imminent-yao-le`
*A2 · grammar*
- **Form:** 要 + V + 了; 快 + V + 了; 快要…了; 就要…了 with a time word.
- **Use:** about to happen; 快…了 cannot take a specific time word, 就要…了 can.
- **Pitfalls:** 了 left out (all groups); 快…了 with a clock time.
- **Teach and prove:** announcements and countdowns. Mastery: correct frame with and without a time word. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `jiu-and-cai-time`
*A2 · grammar*
- **Form:** time + 就 + V + 了 (earlier, easier than expected); time + 才 + V (later, harder; no 了).
- **Use:** the speaker's evaluation of timing; very frequent.
- **Pitfalls:** 了 added after 才; 就/才 meaning missed in listening.
- **Teach and prove:** paired timelines with expectation marked. Mastery: 8 of 10 in interpretation items; no 才…了. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 就, 才 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `because-although`
*A2 · grammar*
- **Form:** 因为…, 所以…; 虽然…, 但是/可是…; 不过 softer but; often only one half kept in speech.
- **Use:** cause and concession; paired connectors are standard in writing.
- **Pitfalls:** es, pt-BR, fr: 但是 dropped after 虽然 in writing (transfer of aunque); 因为 clause placed second without 是因为.
- **Teach and prove:** sentence-combining tiles; listening for halves. Mastery: correct pairing in writing tasks. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 因果, 转折复句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `if-then-dehua`
*A2 · grammar*
- **Form:** 如果 / 要是 … (的话), (S) 就 …; 的话 alone also marks the condition.
- **Use:** real conditions; 要是 is spoken, 如果 neutral; 就 goes after the second subject.
- **Pitfalls:** 就 placed before the subject; condition placed after the main clause.
- **Teach and prove:** planning tasks; tiles. Mastery: condition first, 就 after the subject. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 假设复句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `sequence-xian-ranhou`
*A2 · grammar*
- **Form:** 先 V1, 再 / 然后 V2; V1 以后, V2.
- **Use:** ordering steps (recipes, directions, plans); 再 here means "then" for future sequence.
- **Pitfalls:** 又 used for future "then"; 然后 overused as a filler (natural in speech, see `everyday-connectors`).
- **Teach and prove:** recipe and route instructions. Mastery: 先…再 in a three-step instruction. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 承接复句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `haishi-vs-huozhe`
*A2 · grammar*
- **Form:** A 或者 B (statement); A 还是 B (question; also "had better" 还是 recognised).
- **Use:** or in statements against or in questions.
- **Pitfalls:** all groups: one "or" word for both.
- **Teach and prove:** sort task. Mastery: 9 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 还是, G-L2 或者 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `de-relative-clauses`
*A2 · grammar*
- **Form:** [clause] + 的 + N; Adj/V + 的 with the noun dropped.
- **Use:** all relative clauses go before the noun; no relative pronoun.
- **Pitfalls:** en, es, pt-BR, fr: clause after the noun; a relative pronoun invented (那个 used as "that"). hi: prenominal participles transfer partly.
- **Teach and prove:** build-the-noun-phrase tiles; picture identification by description. Mastery: prenominal order in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 的字短语, G-L3 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `gei-and-double-objects`
*A2 · grammar*
- **Form:** 给 + person + thing (verb); 给 + person + V (for/to someone); V + 给 + person.
- **Use:** giving and benefactive marking; 打电话 takes 给 + person before the verb.
- **Pitfalls:** en: person put after the verb with "to" (打电话给 is acceptable in some regions, recognised); thing before person.
- **Teach and prove:** gift and phone frames. Mastery: correct order in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 给, 双宾语句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `modal-obligation`
*A2 · grammar*
- **Form:** 应该 / 该, 得 děi (spoken), 要, 必须 + V; 该…了 (it's time to); 不用 (needn't) and written 不必 (recognised); 别 / 不要 (don't).
- **Use:** obligation and advice; 该…了 is the everyday "time to" frame (HSK 3.0 level 2 该, 应该, 该……了 [V], review A3). The negative of 必须/得 is 不用 or 不必, not 不必须.
- **Pitfalls:** all groups: 不必须 or 不得 for "don't have to"; 得 read dé; 该…了 read as a past event.
- **Teach and prove:** advice and rules tasks; 该…了 with time cues. Mastery: 不用 (or 不必) as the negative of obligation in 9 of 10, and 该…了 produced once. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 别, G-L2 该, 应该, 必须, 该……了, G-L4 得 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `topic-comment-fronting`
*A2 · grammar*
- **Form:** topic, S + V (labels); object fronted as topic; 主谓谓语句 recognised.
- **Use:** what the sentence is about comes first; constant in speech.
- **Pitfalls:** learners avoid it (sounds unnatural but is not wrong); en speakers read the fronted object as subject.
- **Teach and prove:** listening comprehension of fronted objects; optional production. Mastery: correct interpretation of 8 of 10 fronted-object captions. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 主谓谓语句 [V]; A2 for frequency (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `ba-in-requests`
*A2 · grammar*
- **Form:** 把 + O + V + complement as request chunks (put down, close, give me, turn off).
- **Use:** disposal on a definite object; productive only at B1 (`ba-construction`).
- **Pitfalls:** bare verb after 把 (no complement); 把 with an indefinite object.
- **Teach and prove:** request chunks in home and office frames. Mastery: the chunks used in role-play. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 把字句1 [V]; chunks at A2 (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `sentence-final-particles`
*A2 · grammar*
- **Form:** 啊 and its sound-linked forms 呀/哪/哇, 嘛, 啦, 哦/噢; produced: 啊, 吧; others recognised.
- **Use:** liveliness, softening, obviousness (嘛), confirmation (哦). Tone and attitude carriers; the wrong one changes the mood.
- **Pitfalls:** overuse of 啊 sounds childish; 嘛 read as 吗 (it is not a question).
- **Teach and prove:** listening to attitude contrasts on the same base; recognition. Mastery: attitude identified in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 啊, G-L6 啦 嘛 [V]; spoken frequency (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `measure-words-extended`
*A2 · grammar*
- **Form:** 条, 件, 只, 双, 层, 种; verbal measures 次, 遍, 下.
- **Use:** shape and kind classes (条 long and thin, 张 flat); 遍 for doing something through from start to end.
- **Pitfalls:** 个 used everywhere (accepted with note); 次/遍 confused.
- **Teach and prove:** shape-sort tasks; MW shown on every noun tap. Mastery: specific MW in 7 of 10 frequent nouns. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 and G-L3 量词 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `question-words-extended`
*A2 · grammar*
- **Form:** 为什么, 怎么样, 多久, 什么时候, 怎么 (how / how come), 怎么了, 多 + Adj (多大, 多远).
- **Use:** 怎么 + V asks how; 怎么 + negative or unexpected asks how come; 怎么了 asks what happened.
- **Pitfalls:** 怎么样 used for "how to do"; 多久 vs 什么时候 confused.
- **Teach and prove:** interview tasks. Mastery: right question word in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `shopping-money-vocab`
*A2 · vocabulary*
- **Form:** Scope: prices, discounts (打折 counted in tenths: 八折 = 20% off), bargaining at markets, mobile payment, delivery, returns. Size and band: ~60 words, word ranks to ~1,500. Each entry carries: spoken/written pair (块/元), MW, app-screen forms.
- **Use:** Prices, bargaining at markets, mobile payment, delivery and returns (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** 打折 counted the other way: 八折 is 20% off, read as 80% off by en, es, fr and pt-BR speakers; 块 against 元 in speech and writing; 便宜 and 贵 tones; mobile payment words (扫码, 付款) unknown from textbooks. [I]
- **Teach and prove:** app-screen reading; bargaining role-play. Mastery: reads a discount label correctly (the 折 trap). Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `travel-transport-vocab`
*A2 · vocabulary*
- **Form:** Scope: high-speed rail, metro, ride-hailing, tickets, ID checks, platforms, delays. Size and band: ~60 words. Each entry carries: sign form, MW (趟, 班, 辆), verb (坐, 打车, 换乘).
- **Use:** High-speed rail, the metro, ride-hailing, buying tickets and ID checks (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** 坐 (bus, train, plane), 骑 (bike) and 开 (drive) swapped; 站 is both a stop and a station; 打车 against 叫车; 高铁 against 火车. [I]
- **Teach and prove:** station announcements; ticket screens. Mastery: follows a platform announcement. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `health-vocab`
*A2 · vocabulary*
- **Form:** Scope: symptoms, pharmacy, hospital departments, registering (挂号). Size and band: ~50 words. Each entry carries: colloquial and medical pairs where they differ.
- **Use:** Symptoms, the pharmacy and the hospital (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** 看病 against 看医生; 挂号 as a step learners do not know exists; 吃药 (eat medicine) avoided as odd; 感冒 used as both verb and noun. [I]
- **Teach and prove:** symptom description; pharmacy role-play. Mastery: describes two symptoms and duration. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `daily-routine-vocab`
*A2 · vocabulary*
- **Form:** Scope: getting up, commuting, meals, work, sleep; verb-object routine verbs. Size and band: ~50 words. Each entry carries: separable-verb flag; typical time words.
- **Use:** Getting up, commuting, meals, work and sleep (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** Separable verbs split wrongly or not at all (起床, 睡觉; `separable-verbs`); 上班 and 下班 read as 'up' and 'down'; time phrase put after the verb (`word-order-time-place-verb`). [I]
- **Teach and prove:** routine narration with `frequency-adverbs`. Mastery: a five-step routine. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `leisure-sports-vocab`
*A2 · vocabulary*
- **Form:** Scope: hobbies, sports (打/踢 verbs), karaoke, games, films, streaming. Size and band: ~60 words. Each entry carries: the verb that goes with each sport or activity (打篮球, 踢足球, 唱K).
- **Use:** Hobbies, sports, karaoke, games and films (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** 打 (ball games played by hand, cards), 踢 (football) and 玩 swapped; 弹 for keyboard and string instruments, 拉 for bowed ones; measure words for films (部) and episodes (集) unknown. [I]
- **Teach and prove:** verb–activity matching. Mastery: correct verb in 8 of 10. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `describing-people`
*A2 · vocabulary*
- **Form:** Scope: appearance and character adjectives. Size and band: ~50 words. Each entry carries: sensitivity flag (weight and looks comments are common small talk in China but can offend learners' own norms; see `taboo-and-superstition-awareness`).
- **Use:** Appearance and character (map description; can-dos ['cando.a2.vocabulary', 'cando.a2.speaking']).
- **Pitfalls:** 高 (tall) and 长 (long) confused; 胖 as blunt in description; 漂亮, 好看, 帅 and 美 chosen without register or gender sense. [I]
- **Teach and prove:** description of pictures and characters. Mastery: four-feature description. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `feelings-vocab`
*A2 · vocabulary*
- **Form:** Scope: emotion words; 觉得 for opinions. Size and band: ~40 words. Each entry carries: whether it is an adjective (高兴) or a verb (担心) and its degree adverb options.
- **Use:** Emotion words and 觉得 for opinions (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** 觉得 (feel, think) against 认为 (more formal); 高兴 against 快乐 (快乐 in set greetings); 很 + psychological verbs (很喜欢) under-used; 生气 given a direct object where 对 + person + 生气 or 生 + person + 的气 is used. [I]
- **Teach and prove:** reaction tasks to clips. Mastery: names own feelings with degree. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `nature-and-animals-vocab`
*A2 · vocabulary*
- **Form:** Scope: landscape, plants, common animals; zodiac animals linked to `festivals-and-zodiac-vocab`. Size and band: ~50 words. Each entry carries: MW (只, 条, 头, 匹, 棵).
- **Use:** Landscape, plants and common animals (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** Measure words 只, 条, 头 and 匹 for animals swapped; 狗 and some animal words as insults recognised; zodiac animal names against everyday names (鼠 against 老鼠). [I]
- **Teach and prove:** picture labelling. Mastery: animals with correct MW. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `hanzi-set-a2`
*A2 · vocabulary*
- **Form:** Scope: characters 301–700 by spoken frequency, always inside known words; about 90% of subtitle tokens cumulative [V-doc: map]. Size and band: 400 characters. Each entry carries: as A1 sets; polyphone readings flagged.
- **Use:** Characters 301 to 700 by spoken frequency, always met inside known words; the first 700 cover about 90% of subtitle tokens (map description; can-dos ['cando.a2.reading', 'cando.a2.vocabulary']).
- **Pitfalls:** Look-alikes inside the set (未/末, 买/卖, 找/我); polyphones read with the first-learned reading; homophone errors when typing; semantic component over-trusted. [I]
- **Teach and prove:** recognition and typing; pinyin fades per character. Mastery: proved status for 700 characters. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; HSK3 C-L2 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `big-numbers-wan-yi`
*A2 · vocabulary*
- **Form:** Scope: 万 and 亿 counting; reading large numbers in prices, salaries, populations, view counts (1.2万 on screens). Size and band: ~10 items. Each entry carries: digit grouping by four (Chinese) against three (English); 零 for internal zeros (一百零五, 两千零一); 两百 or 二百, and 两 usual before 千 and 万 (review A12) [I].
- **Use:** Counting in ten-thousands (万) and hundred-millions (亿), as in prices, salaries, populations and views; 零 for internal zeros, and 两 or 二 before 百, 两 before 千 and 万 (map description; can-dos ['cando.a2.vocabulary', 'cando.a2.mediation']).
- **Pitfalls:** Grouping by four digits: en, es, fr and pt-BR group by three, so 100,000 is said as 'hundred thousand' instead of 十万 (hi groups by lakh and crore, another mismatch); 两万 against 二万; 1.2万 on screens misread; 亿 (10^8) confused with 'billion'. [I]
- **Teach and prove:** conversion items between digit strings and spoken forms. Mastery: 9 of 10 conversions. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 千, 万, 亿; G-L1 零 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `compound-word-logic`
*A2 · vocabulary*
- **Form:** Scope: how two known characters make a word; guessing strategy for new words. Size and band: a skill concept applied to the A2–C2 word stream. Each entry carries: component-morpheme glosses on tap.
- **Use:** Most words combine known characters with readable logic, so a new word is often guessable from its parts (map description; can-dos ['cando.a2.vocabulary', 'cando.a2.reading']).
- **Pitfalls:** Meaning guessed from the parts where the compound is opaque (东西, 马上); morpheme order assumed to follow the native language; a compound split into two words when reading. [I]
- **Teach and prove:** guess-the-meaning items with known parts; warnings for opaque compounds. Mastery: correct guess in 7 of 10 transparent compounds. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Packard 2000 [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `loanwords-and-letter-words`
*A2 · vocabulary*
- **Form:** Scope: sound loans (咖啡, 沙发), and Latin-letter words natives type and say (WiFi, App, K歌, PPT). Size and band: ~40 items. Each entry carries: how natives pronounce the letters; whether a Chinese alternative exists.
- **Use:** Sound loans and the Latin-letter words natives type and say (map description; can-dos ['cando.a2.vocabulary']).
- **Pitfalls:** English pronunciation expected for letter words that natives say with Chinese sounds and tones; sound loans (咖啡) confused with meaning-based words (电脑); a sound loan assumed where Chinese uses a native word. [I]
- **Teach and prove:** listening (letter words in Mandarin pronunciation). Mastery: recognises 20 in speech. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Spoken usage (judgement) [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `tone-pairs`
*A2 · pronunciation*
- **Form:** the 20 two-syllable tone combinations practised as units (with 3+3 sandhi).
- **Use:** Tones are learned in two-syllable words, where most vocabulary sits; pairs carry the sandhi and the reduced third tone.
- **Pitfalls:** second syllable flattened; 2+3 vs 3+3 confusion; 4+4 with no fall on the first.
- **Teach and prove:** pair families with frequent words as anchors. Mastery today: 80% pair perception and the tone numbers typed for heard pairs, on two days; production by the F0 scorer later. Profile: P. Scoring today: perception (which pair); production by audio tone scorer later; transcripts cannot score it.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `neutral-tone-in-words`
*A2 · pronunciation*
- **Form:** words whose meaning depends on the neutral second syllable (东西 dōngxi thing vs dōngxī east-west) and common neutral-tone words.
- **Use:** Some words change meaning with a neutral second syllable; others simply sound wrong without it.
- **Pitfalls:** full tones everywhere; heritage southern speakers fewer neutral tones (accepted).
- **Teach and prove:** contrast pairs. Mastery: 4 of 5 pairs. Profile: P. Scoring today: perception and meaning choice.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-polyphonic-characters`
*A2 · pronunciation*
- **Form:** frequent characters with several readings, taught word by word (了 le/liǎo, 行 xíng/háng, 长 cháng/zhǎng, 还 hái/huán, 得 de/dé/děi).
- **Use:** Frequent characters have several readings chosen by the word; the pinyin aid fades per reading, not per character.
- **Pitfalls:** one reading for all words.
- **Teach and prove:** never as lists; via words. Pinyin from pypinyin and g2pW, never the LLM [V-doc: `docs/languages/zh.md` §E.2]. Mastery: right reading in 8 of 10 frequent words. Profile: S. Scoring today: reading-aloud and pinyin-choice items; fade per reading.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Okiri polyphone list from pypinyin and g2pW (brief §E.2) [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `script-phonetic-series`
*A2 · pronunciation*
- **Form:** families sharing a sound component (青 清 请 情 晴; 马 妈 吗 骂); the hint is often approximate.
- **Use:** Sound components give a partial hint for reading unknown characters from A2 on; the hint is approximate.
- **Pitfalls:** overgeneralising the hint (tone and initial often differ).
- **Teach and prove:** family cards after the members are known. Mastery: uses series to guess reading in 6 of 10. Profile: S. Scoring today: recognition and guess items.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Make Me a Hanzi phonetic hints [V Make Me a Hanzi README, https://github.com/skishore/makemeahanzi, read 2026-12-09]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `erhua-recognition`
*A2 · pronunciation*
- **Form:** r-colouring of finals; the few standard erhua words taught both ways (哪儿/哪里, 一点儿/一点); heavy Beijing erhua recognised only.
- **Use:** Northern speech and many clips use the r-colouring; standard erhua words are taught both ways, heavy erhua is recognised only.
- **Pitfalls:** -r added everywhere after hearing Beijing speech; southern-trained heritage learners never use it (fine).
- **Teach and prove:** listening pairs. Mastery: erhua and plain forms matched as the same word in 8 of 10 listening pairs, on two days. Profile: RO (recognition-only, productive = false). Scoring today: recognition only for heavy erhua; production of the standard words optional.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 suffix -儿 G-L3 [V]; usage (judgement); `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `sentence-intonation-and-tones`
*A2 · pronunciation*
- **Form:** tones keep their shape while sentence pitch rises, falls, speeds or slows; echo questions with a rise and no 吗; emotion via particles and range.
- **Use:** Sentence pitch rides on top of tones; learners must keep tone shapes while showing statements, echo questions and emotion.
- **Pitfalls:** en, es, pt-BR, fr: final rising intonation overriding a fourth tone.
- **Teach and prove:** pitch-trace visuals. Mastery today: statement or echo question labelled correctly in 8 of 10 clip lines on two days; production by the F0 scorer later. Profile: P. Scoring today: perception (question or statement); audio scorer later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Chao 1968 [I]; Xu 1999 on tone and intonation [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `everyday-connectors`
*A2 · phrasing*
- **Form:** Frames by label: 然后 (also a filler), 所以, 但是, 可是, 而且, 不过 at sentence start.
- **Use:** linking sentences in speech and short writing. Register boundary: 而且 neutral; 并且 more written.
- **Pitfalls:** 和 used to join clauses (it joins nouns); 但是/可是 left out after 虽然 (en speakers avoid 'although… but'; Chinese pairs them, `concession-and-opposition`); 然后 over-used as a filler in writing. [I]
- **Teach and prove:** sentence-joining; spoken narration. Mastery: three different connectors in a short message. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `invitations-and-arrangements`
*A2 · phrasing*
- **Form:** Frames by label: V 吧; 有空 + 吗; 怎么样; 改天 (see B1 `face-and-indirect-refusal`).
- **Use:** inviting, proposing a time, accepting, declining gently. Register boundary: treating (请客) and the courtesy back-and-forth over paying.
- **Pitfalls:** A direct no where 改天吧 is expected; 吧 left off suggestions, sounding blunt; time placed after the verb. [I]
- **Teach and prove:** chat role-play. Mastery: arranges a time and place. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `online-transactions`
*A2 · phrasing*
- **Form:** Frames by label: 验证码, 下单, 付款, 收货 (app labels).
- **Use:** delivery apps, online orders, booking forms, verification codes. Register boundary: app-written style; reading labels.
- **Pitfalls:** App labels (下单, 付款, 收货) unknown; verification-code steps misread; formal words where the app uses short forms. [I]
- **Teach and prove:** screenshot tasks. Mastery: completes a simulated order. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `relaying-the-main-point`
*A2 · phrasing*
- **Form:** Frames by label: 他说; 通知说; 意思是.
- **Use:** passing on the gist of a short message, notice or announcement. Register boundary: neutral.
- **Pitfalls:** Too much detail kept; 他说 + quotation marks style from the native language; 意思是 missing when paraphrasing. [I]
- **Teach and prove:** read-and-relay items. Mastery: main point correct in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `group-task-language`
*A2 · phrasing*
- **Form:** Frames by label: 觉得 + 呢 follow-up; V 吧; 好的; 行; 可以.
- **Use:** asking opinions, suggesting, agreeing in a small group or group chat. Register boundary: 行 and 可以 are casual agreement; 好的 neutral.
- **Pitfalls:** Bare disagreement where 我觉得…呢 softens; 行 and 可以 tone (curt if bare); 好的 against 好吧 (reluctant). [I]
- **Teach and prove:** group-chat simulation. Mastery: contributes three moves to a group plan. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `polite-requests`
*A2 · register*
- **Form:** Frames by label: 请, 麻烦你, 能不能 + V, 可以…吗, V + 一下, 吧.
- **Use:** asking for things politely. Register boundary: 请 alone can sound stiff in casual talk; 麻烦你 is everyday polite; 您 with strangers older than you.
- **Pitfalls:** 请 used as the only politeness marker; V + 一下 and 吧 left out, so a request sounds like an order; 麻烦你 not known. [I]
- **Teach and prove:** request softening scale. Mastery: softened requests in service role-play. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `informal-messages`
*A2 · register*
- **Form:** Frames by label: reduplicated particles for warmth; numbers as words.
- **Use:** chat style: 哈哈哈, 嗯嗯, 好的 variants, 收到, 666, 88, voice messages, stickers; a bare 嗯 or 哦 can read as cold. Register boundary: never in work emails (`professional-writing-register`); teens' slang recognised only at C1.
- **Pitfalls:** A bare 嗯 or 哦 reads as cold; full stops in casual chat read as stern; number words (88, 666) unknown. [I]
- **Teach and prove:** reply-tone choice items. Mastery: picks a warm reply over a cold one in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); real chat (judgement); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `kinship-terms-for-strangers`
*A2 · register*
- **Form:** Frames by label: kinship word as title.
- **Use:** addressing strangers by age: 阿姨, 叔叔, 大哥, 大姐, 小哥哥, 小姐姐; 老板 for shopkeepers; 美女/帅哥 from vendors. Register boundary: 小姐 avoided (connotation) [I]; 阿姨 to someone who feels young may offend.
- **Pitfalls:** 阿姨 or 叔叔 chosen against the person's age, or felt as odd by en, es, fr, pt-BR speakers who use no kinship address; 美女/帅哥 from vendors read as flirting. [I]
- **Teach and prove:** picture-based choice items. Mastery: appropriate term in 4 of 5. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Everyday usage (judgement) [I]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `ziji-and-reciprocal-pronouns`
*A2 · grammar*
- **Form:** 自己; Pron + 自己 (emphatic); 大家; 别人; 互相 + V.
- **Use:** reflexive and emphatic self; everyone; others; each other. 自己 can refer back to a distant subject (long-distance binding), recognised at B2 [I]. HSK 3.0 level 2 (自己, 大家, 别人) and level 3 (互相) [V].
- **Pitfalls:** en: "myself" rendered as 我 alone; 互相 placed after the verb; 每个人 for 大家 in addresses to a group.
- **Teach and prove:** picture items (self vs other); group-chat frames with 大家. Mastery: 自己 and 互相 in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 人称代词 (别人, 大家, 自己), G-L3 方式副词 (互相) [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `future-hui-and-jiang`
*A2 · grammar*
- **Form:** 会 + V (will probably), 不会 + V; 要 + V and 打算 + V (plans); 将 / 将要 recognised in writing.
- **Use:** no future tense; time words carry future. 会 is prediction (weather, outcomes), distinct from 会 as learned skill. 将 is HSK 3.0 level 5 (time adverb) [V].
- **Pitfalls:** en: 会 used for every "will", including plans (要 is more natural); 将 used in speech (sounds like news).
- **Teach and prove:** forecasts and plans sort; recognition of 将 in headlines. Mastery: 会 for prediction and 要/打算 for plan in mixed items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 能愿动词 会; G-L5 时间副词 将, 将要 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `frequency-adverbs`
*A2 · grammar*
- **Form:** 常常, 经常, 总是, 老是 (spoken, often complaining), 有时候, 一直, 从来不 + V, 从来没 + V 过.
- **Use:** habitual aspect and frequency, before the verb; habits take no 了. HSK 3.0 levels 1–3 [V].
- **Pitfalls:** adverb placed at the end or before the subject (es, fr, pt-BR); 从来不 vs 从来没 (+ 过) confused; 了 added to habits.
- **Teach and prove:** routine surveys; 从来 pair contrast. Mastery: adverb before the verb; correct 从来 pairing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 常常; G-L2 经常, 老是; G-L3 总是, 从来 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `coverbs-cong-dao-li-wang`
*A2 · grammar*
- **Form:** 从 + place/time; 到 + place/time; 离 + place + 远/近; 往 / 向 + direction + V; 对 + person.
- **Use:** prepositions that come from verbs, before the main verb; 离 states distance between two points (not "from" in movement). HSK 3.0 level 1 (从) and 2 (往, 向, 离) [V].
- **Pitfalls:** en, es, fr: 从 used for distance; coverb phrase after the verb; 到 omitted in 从…到.
- **Teach and prove:** route and commute tasks; the B1 set (对…来说, 关于, 按照, 自从) is `coverbs-duiyu-guanyu-anzhao`. Mastery: 离 for distance, 从 for starting point, in mixed items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 从; G-L2 往, 向, 离 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `time-clauses-de-shihou`
*A2 · grammar*
- **Form:** [clause] 的时候; [clause] 以前 / 以后; 一 + V1, 就 + V2.
- **Use:** when, before, after, as soon as; the time clause always comes first. HSK 3.0 level 2 (以前/以后, 一…就) [V].
- **Pitfalls:** en, es, fr, pt-BR: "when" word at the start (transfer: 当 is written and still needs 的时候); 以前 put before the clause.
- **Teach and prove:** life-story tiles; listening. Mastery: clause-final 的时候/以前/以后 in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 (在)…以前/以后, 一…就 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `quantifiers-and-approximation`
*A2 · grammar*
- **Form:** 一些, 有的, 每 + MW + (N) + 都, 所有, 几 + MW; Num + 多, Num + 左右, 大概 + Num, 两三 + MW; MW + MW (个个, 天天) for every one.
- **Use:** some, every, all, a few; approximate numbers. HSK 3.0 level 2–3 概数表示法 and 每, level 3 量词重叠 [V]. 多 after a round number comes before the MW (二十多个); after a single digit with a measurable MW it comes after the MW (一个多月, 三斤多) [I].
- **Pitfalls:** 都 missing after 每; 多 on the wrong side of the MW (the round-number and single-digit rules above, review A12); a doubled MW followed by 都 missing; 一些 with a number.
- **Teach and prove:** survey and price estimates. Mastery: 每…都 in production; approximations understood in listening. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 概数表示法1, G-L3 概数表示法2, 每, 量词重叠 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `youdian-vs-yidian`
*A2 · grammar*
- **Form:** 有(一)点儿 + Adj; Adj + 一点儿; 一点儿也不 + Adj/V.
- **Use:** 有点儿 before = a bit too (usually negative judgement); 一点儿 after = a bit more (comparing, requesting); 一点儿也不 = not at all (HSK 3.0 level 3 [V]).
- **Pitfalls:** all groups: 一点儿 + Adj before the adjective; 有点儿 with positive meanings.
- **Teach and prove:** complaint vs request contrast cards. Mastery: 9 of 10 in mixed items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 一点儿也不 [V]; contrast (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `already-and-just-yijing-gang`
*A2 · grammar*
- **Form:** 已经 + V/Adj + 了; 刚 / 刚刚 + V (no 了 needed); 刚才 (time word, before or after the subject, also 刚才的 + N); 都…了 (recognised).
- **Use:** 已经…了 marks something as already the case and is the usual partner of sentence-final 了; 刚 is an adverb for "just" and sits right before the verb; 刚才 is a time noun for "a moment ago" and can open the sentence; 都…了 adds surprise or impatience. HSK 3.0 level 2 (时间副词 刚, 刚刚, 已经; words 已经, 刚, 刚才), 都……了 level 3 [V] (review A1).
- **Pitfalls:** all groups: 刚 placed before the subject like 刚才; 已经 without the final 了; 刚才 for an action just finished and still relevant where 刚 fits. en, es, fr, pt-BR: 已经 put at the end ("already" transfer).
- **Teach and prove:** after `le-change-of-state` and `jiu-and-cai-time`; timeline cards contrasting 刚 and 刚才; tile placement of 刚. Mastery: 已经…了 produced, and 刚 against 刚才 placed correctly in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 时间副词 刚, 刚刚, 已经; G-L3 都……了; W-L2 已经, 刚, 刚才 [V]; added 9 Dec 2026 (review A1); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `yibian-and-paired-coordination`
*A2 · grammar*
- **Form:** 一边 + V1, 一边 + V2 (spoken 边 V1 边 V2); 又 + Adj/V + 又 + Adj/V; 一会儿 + V/Adj, 一会儿 + V/Adj.
- **Use:** two actions by one subject at the same time (the usual A1–A2 frame; V1 着 V2 in `zhe-durative` gives the manner); two qualities at once (又…又, usually both good or both bad [I]); alternating states (一会儿…一会儿). HSK 3.0: 一边…一边 level 1, 又…又 level 2 and 3, 一会儿…一会儿 level 3 [V] (review A2).
- **Pitfalls:** 和 used to join the two verbs (`he-gen-ye-dou`); 一边…一边 with two different subjects; 又…又 joining a good and a bad quality.
- **Teach and prove:** picture pairs (two actions at once); describing people and food. Mastery: 一边…一边 and 又…又 produced, 一会儿…一会儿 recognised, in 8 of 10 items. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 并列复句 一边……一边; G-L2 又……又; G-L3 一会儿……一会儿 [V]; added 9 Dec 2026 (review A2); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `possibility-and-willingness`
*A2 · grammar*
- **Form:** 可能 + V, or 可能 opening the clause; 也许; 愿意 + V; 敢 + V; 需要 + V/N; negatives 不可能, 不愿意, 不敢, 不需要 (不一定 is B1 `negation-scope`).
- **Use:** possibility (可能 neutral, 也许 softer), willingness, daring and need: the G12 modals not in `can-hui-neng-keyi` or `modal-obligation`. HSK 3.0 level 2 (可能, 愿意, 也许) and level 3 (敢, 需要) [V] (review A3). Softening a claim with 可能 or 也许 stays B2 (`hedging-and-nuance`).
- **Pitfalls:** 会 used for "might" where 可能 is meant (`future-hui-and-jiang`); 不可能 read as "maybe not" (it means "impossible"); 需要 where obligation 得 děi fits.
- **Teach and prove:** probability scales; willingness and dare questions in scenes. Mastery: 可能 against 不可能, and 愿意, 敢 and 需要, chosen correctly in 8 of 10, and one produced in a scene. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 能愿动词 可能, 愿意, 情态副词 也许; G-L3 敢, 需要 [V]; added 9 Dec 2026 (review A3); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `adjective-reduplication-and-degree`
*A2 · grammar*
- **Form:** AA (+ 的 or 地: 慢慢, 好好), AABB (+ 的: 干干净净), often with -儿 in northern speech; 挺 + Adj + 的; 多(么) + Adj + 啊.
- **Use:** doubled adjectives are vivid and never take 很 or 不; AA + 地 before a verb is common in requests (慢慢 + V). 挺…的 is the everyday "quite", softer than 很; 多(么)…啊 is the exclamation frame. HSK 3.0 level 2 (形容词重叠 AA, AABB; 多么, 挺), exclamatives level 1 [V] (review A9). The productive four-character frames stay at B2 (`four-character-patterns`).
- **Pitfalls:** 很 + AABB; 不 + AA; doubling adjectives that refuse it; AABB used for verbs (`verb-reduplication`); 挺 without 的 (accepted, sounds clipped).
- **Teach and prove:** describing rooms and people; requests with 慢慢. Mastery: no 很 with doubled adjectives in 8 of 10, and 挺…的 produced once. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 感叹句; G-L2 形容词重叠 AA, AABB, 程度副词 多么, 挺 [V]; added 9 Dec 2026 (review A9); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `festivals-and-zodiac-vocab`
*A2 · vocabulary*
- **Form:** Scope: lunar calendar, Spring Festival, red envelopes, reunion dinner, Mid-Autumn, Dragon Boat, Qingming, the twelve zodiac animals and birth-year talk. HSK 3.0: 春节 level 2, 红包 level 4, 中秋节 level 5 [V]. Size and band: ~40 words; several rank low in general lists but high in season, so pulled forward thematically (`frequency/zh.md`, Targets and bands). Each entry carries: festival date in the lunar calendar, associated food and customs, greetings formulas.
- **Use:** The lunar calendar, the main festivals and their customs (red envelopes, reunion dinner, mooncakes, dragon boats), the twelve zodiac animals and birth-year talk (map description; can-dos ['cando.a2.vocabulary', 'cando.a2.reading']).
- **Pitfalls:** Lunar dates mapped onto solar ones; the zodiac year assumed to start on 1 January rather than at Spring Festival; 春节 against 新年 against 元旦; gift and number taboos (`taboo-and-superstition-awareness`). [I]
- **Teach and prove:** seasonal feed cards; matching customs to festivals. Mastery: names the main festivals and one custom each. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L2 春节, W-L4 红包, W-L5 中秋节 [V]; V4 culture-bound (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

## B1

51 entries, in implementation-list order.

### `ba-construction`
*B1 · grammar*
- **Form:** S + 把 + O + V + complement (result, direction, 在/到 + place, 给 + person, 了, reduplication); negation and modals before 把.
- **Use:** disposal: what is done to a definite object and with what outcome. HSK 3.0 levels 3–4 [V-doc: map].
- **Pitfalls:** all groups: bare verb after 把; 没 placed after 把; 把 with perception verbs (看见) or with indefinite objects; overuse where a plain SVO is natural.
- **Teach and prove:** "when must I use 把" (V + 在/到 + place with an object) first; transformation and picture-instruction tasks. Mastery: well-formed 把 in instructions, negation placed before 把. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 and G-L4 把字句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `bei-passive`
*B1 · grammar*
- **Form:** O + 被 / 让 / 叫 (+ agent) + V + complement; notional passive O + V-result with no marker.
- **Use:** 被 often adverse; most everyday passives are unmarked; 让/叫 need an agent.
- **Pitfalls:** en, es, pt-BR, fr: 被 used for every passive (sounds negative or translated); bare verb after 被; 让 without an agent.
- **Teach and prove:** contrast unmarked vs 被 on the same event; news recognition. Mastery: unmarked passive where natural, 被 + complement where used. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 被动句1, G-L5 意念被动句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `complex-directional-complements`
*B1 · grammar*
- **Form:** V + 上来 / 下去 / 出来 / 进去 / 过来 / 回去 / 起来; figurative 想起来, 看起来, 说下去, 停下来, 看出来.
- **Use:** literal direction; figurative start (起来), continue (下去), remember or detect (出来), come to a stop (下来), seem (看起来).
- **Pitfalls:** object position (between V and 来/去 for place objects); figurative meanings taken literally.
- **Teach and prove:** figurative meaning cards with clips. Mastery: 8 of 10 figurative uses interpreted. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 to G-L6 趋向补语 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `potential-complements`
*B1 · grammar*
- **Form:** V + 得 / 不 + complement; V + 得了 / 不了 (liǎo).
- **Use:** whether the result can be achieved; productive pattern beyond the A2 chunks.
- **Pitfalls:** 不能 + V-result; 得 omitted in the affirmative.
- **Teach and prove:** situation-to-form items. Mastery: productive use with new verb + complement pairs. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 可能补语1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `degree-complements`
*B1 · grammar*
- **Form:** Adj + 极了 / 死了 / 得很 / 得不得了 / 得要命; Adj + 多了.
- **Use:** strong degree, colloquial; 死了 is hyperbole, not literal.
- **Pitfalls:** 很 + Adj + 极了 stacking; 死了 avoided out of literalism (fine) or used in formal writing.
- **Teach and prove:** register sort; reaction tasks. Mastery: two degree complements in informal speech. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3, G-L5 and G-L7 程度补语 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `lian-dou-even`
*B1 · grammar*
- **Form:** 连 + N + 都 / 也 + V; 一 + MW + (N) + 也不 / 也没.
- **Use:** even; not a single one; emphatic scalar focus.
- **Pitfalls:** 都 or 也 left out; 连 used without a focused element.
- **Teach and prove:** emphasis transformation. Mastery: 连…都 in production; 一…也没 in negatives. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 and G-L4 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `question-words-indefinite`
*B1 · grammar*
- **Form:** QW + 都 / 也 + V (anything, anyone); QW … 就 QW (whatever).
- **Use:** non-interrogative question words; also 什么 = anything in negatives and questions (recognised).
- **Pitfalls:** read as questions; 都/也 omitted.
- **Teach and prove:** interpretation of captions; production of preferences. Mastery: correct non-question reading in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 疑问代词非疑问用法 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `yue-yue`
*B1 · grammar*
- **Form:** 越来越 + Adj/psych verb; 越 V 越 Adj.
- **Use:** more and more; the more… the more.
- **Pitfalls:** 很 inside the frame; 越来越 with an action verb.
- **Teach and prove:** trend descriptions. Mastery: both patterns in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 越来越, G-L3 越…越 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `chule-yiwai`
*B1 · grammar*
- **Form:** 除了 + N (以外), 还 / 也 … (besides); 除了 + N (以外), 都 … (except).
- **Use:** the second-half adverb decides the meaning.
- **Pitfalls:** meaning flipped by the adverb missed in listening.
- **Teach and prove:** paired interpretation items. Mastery: 9 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `conditions-zhiyao-zhiyou`
*B1 · grammar*
- **Form:** 只要…, 就…; 只有…, 才….
- **Use:** sufficient against necessary condition.
- **Pitfalls:** 只要 with 才 or 只有 with 就.
- **Teach and prove:** rule-statement tasks. Mastery: correct pairing in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 只要, G-L3 只有 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `not-only-but-also`
*B1 · grammar*
- **Form:** 不但 / 不仅…, 而且 / 还 / 也…; subject position rule (same subject: after; different: before 不但).
- **Use:** additive escalation.
- **Pitfalls:** 不但 placed before a shared subject.
- **Teach and prove:** product reviews. Mastery: correct placement. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 and G-L3 递进复句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `rhetorical-questions`
*B1 · grammar*
- **Form:** 不是…吗; 难道…吗; 怎么能…; 哪儿 + V (rhetorical denial, recognised).
- **Use:** assert by asking; tone can be sharp.
- **Pitfalls:** answered literally; tone misjudged.
- **Teach and prove:** attitude identification in dramas. Mastery: 8 of 10 interpreted as assertions. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 难道, G-L4 反问句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `you-zai-hai-again`
*B1 · grammar*
- **Form:** 又 + V (了) (again, past or recurring), 再 + V (again, future), 还 + V (still, also, in addition), 还没 + V.
- **Use:** three "again/still" words chosen by time and attitude; 又 often carries annoyance.
- **Pitfalls:** 又 for future, 再 for past (all groups).
- **Teach and prove:** timeline sorting. Mastery: 9 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 再, G-L2 又, 还 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `de-de-de-in-writing`
*B1 · grammar*
- **Form:** 的 (before nouns), 地 (before verbs, adverbial), 得 (after verbs, complements).
- **Use:** spelling distinction in careful writing; same sound de. Online usage mixes them; 的 for all is accepted in informal tasks (map grading note 5 [V-doc]).
- **Pitfalls:** IME slips; 的 everywhere.
- **Teach and prove:** cloze in formal writing tasks only. Mastery: 9 of 10 in formal cloze. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L1 的 地, G-L2 得 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `separable-verbs`
*B1 · grammar*
- **Form:** V-O words split by aspect, counts, modifiers and possessors (睡觉, 见面, 帮忙, 结婚, 洗澡); the other person enters with 跟 or as a possessor, never after the word. HSK 3.0 level 3 离合词 [V-doc: map].
- **Use:** the most common source of learner-sounding errors at B1.
- **Pitfalls:** object after the separable verb (见面 + person); completed-action 了, a duration or a count after the whole word instead of inside it (睡觉 + 了 + duration type). Sentence-final 了 after the whole word (结婚了, 睡觉了) is correct (review A16).
- **Teach and prove:** flagged on every tap card; transformation items. Mastery: no object after 见面/结婚 in production. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 离合词 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `causative-rang-jiao-qing`
*B1 · grammar*
- **Form:** S + 让 / 叫 / 请 + person + V (pivot construction).
- **Use:** make, let, ask (polite 请); 让 is the general causative.
- **Pitfalls:** 使 in speech (written, B2); missing pivot noun.
- **Teach and prove:** permission and request tasks. Mastery: correct pivot order. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 兼语句1 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `verb-copying`
*B1 · grammar*
- **Form:** V + O + V + 了 + duration; V + O + V 得 + Adj.
- **Use:** a verb cannot carry both an object and a duration/manner complement directly, so it is repeated (or the object fronted).
- **Pitfalls:** V + O + 得 + Adj (all groups).
- **Teach and prove:** transformation. Mastery: copy or front in 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 重动句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `aspect-in-narrative`
*B1 · grammar*
- **Form:** choice of 了, 过, 着, 在 or zero over a stretch of narration.
- **Use:** 了 on bounded foreground events, zero on background and habits, 着 for scene states.
- **Pitfalls:** 了 on every verb in a past narrative.
- **Teach and prove:** story retelling graded for aspect choice; recognition in clips. Mastery: no 了 on habits; 了 on key events. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Li & Thompson 1981 [I] (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `work-and-study-vocab`
*B1 · vocabulary*
- **Form:** Scope: jobs, offices, overtime (加班), exams, university life, applications. Size and band: ~80 words; ranks to ~3,000. Each entry carries: spoken/written pair, MW, collocating verb.
- **Use:** Jobs, offices, overtime, exams and university life (map description; can-dos ['cando.b1.vocabulary']).
- **Pitfalls:** 学, 学习 and 读 (读大学) swapped; 工作 used only as a noun; 考试 against 测验 and 考 as a verb; 加班 and 下班 read literally. [I]
- **Teach and prove:** job ads and campus notices. Mastery: describes own study or work in detail. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `technology-internet-vocab`
*B1 · vocabulary*
- **Form:** Scope: phones, apps, mini-programs, live streams, QR codes, platforms. Size and band: ~70 words; many recent words under-ranked in frozen lists (`frequency/zh.md`, Sources), pulled forward. Each entry carries: letter-word alternatives, verb collocations (刷, 扫, 发).
- **Use:** Phones, apps, mini-programs, live streams, QR codes and online platforms (map description; can-dos ['cando.b1.vocabulary', 'cando.b1.online']).
- **Pitfalls:** Letter words (App, WiFi) against Chinese terms (应用, 无线网); platform-specific words (小程序, 直播) unknown; 上网 as a verb-object word. [I]
- **Teach and prove:** app-screen tasks. Mastery: explains a tech problem. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `housing-vocab`
*B1 · vocabulary*
- **Form:** Scope: renting, deposits (押一付三 as a set term), agents, landlords, neighbourhoods. Size and band: ~50 words. Each entry carries: listing abbreviations (室, 厅, 卫).
- **Use:** Renting, deposits, agents, landlords and neighbourhoods (map description; can-dos ['cando.b1.vocabulary']).
- **Pitfalls:** 押一付三 read literally rather than as 'one month's deposit, three months' rent up front'; 小区 read as 'small district' rather than a residential compound; 房东 against 中介. [I]
- **Teach and prove:** reading rental listings. Mastery: decodes a listing. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `everyday-admin-vocab`
*B1 · vocabulary*
- **Form:** Scope: banks, visas, residence permits, IDs, forms, registration. Size and band: ~50 words. Each entry carries: form-label written style.
- **Use:** Banks, visas, residence permits, IDs and forms (map description; can-dos ['cando.b1.vocabulary']).
- **Pitfalls:** 办 as the general 'process' verb (办签证, 办卡) not recognised; 证 inside compounds (身份证, 居留证); written forms (填表, 签字) against spoken ones. [I]
- **Teach and prove:** form filling. Mastery: completes a form with family name first. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `false-friends`
*B1 · vocabulary*
- **Form:** Scope: keyed by native language: loanwords and calques whose meaning shifted; for learners who know Japanese or Korean, shared characters with different meanings. Size and band: ~30 items per native language. Each entry carries: the trap meaning and the real one.
- **Use:** Keyed by native language: loanwords and calques whose meaning shifted, and for Japanese and Korean speakers, shared characters with different meanings (map description; can-dos ['cando.b1.vocabulary']).
- **Pitfalls:** Learners who know Japanese or Korean carry over shared characters with different meanings (Japanese 手紙 'letter' against Chinese 手纸 'toilet paper' [I]); loanword shifts; en speakers read 'hot' (热) for spicy (辣). [I]
- **Teach and prove:** contrast cards. Mastery: avoids the trap in 4 of 5. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `hanzi-set-b1`
*B1 · vocabulary*
- **Form:** Scope: characters 701–1,200; about 96% of subtitle tokens cumulative [V-doc: map]. Size and band: 500 characters. Each entry carries: as earlier sets.
- **Use:** Characters 701 to 1,200 by spoken frequency; the first 1,200 cover about 96% of subtitle tokens (map description; can-dos ['cando.b1.reading', 'cando.b1.vocabulary']).
- **Pitfalls:** Rarer look-alikes; characters known only in one compound; traditional forms met in Taiwan clips and not recognised (B1 `traditional-characters-recognition`). [I]
- **Teach and prove:** pinyin for new words only (learner option from B1). Mastery: proved status for 1,200. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; HSK3 C-L3/L4 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `chengyu-everyday`
*B1 · vocabulary*
- **Form:** Scope: the few dozen four-character expressions natives use in conversation, chosen from pool captions (attestation rule, map grading note 7 [V-doc]). Size and band: ~40 items. Each entry carries: literal gloss, real meaning, register, story if short.
- **Use:** The few dozen set four-character expressions natives use in ordinary conversation, chosen from the pool captions, never from lists (map description; can-dos ['cando.b1.vocabulary', 'cando.b1.listening']).
- **Pitfalls:** Used in the wrong slot (as a verb where it is a modifier); too bookish for chat; split two-plus-two when reading; literal reading of a figurative idiom. [I]
- **Teach and prove:** recognition in clips; production of five. Mastery: understands 30 in context. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Pool caption attestation (judgement); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `traditional-characters-recognition`
*B1 · vocabulary*
- **Form:** Scope: traditional forms of known characters via regular simplification patterns (言/讠, 門/门, 貝/贝, 車/车) and the irregular ones. Size and band: the 1,200 known characters' traditional forms; recognition only. Each entry carries: pair, pattern, one-to-many mapping flags (發/髮 → 发).
- **Use:** Recognising the traditional forms of known characters through the regular simplification patterns, for Taiwan and Hong Kong captions; recognition only (map description; can-dos ['cando.b1.reading']).
- **Pitfalls:** One simplified character for several traditional ones (发: 發/髮; 后: 後/后; 干: 乾/幹/干), so conversion is not one-to-one; irregular simplifications (书/書, 头/頭) not derivable by rule. [I]
- **Teach and prove:** matching and reading Taiwan or Hong Kong captions slowly. Mastery: recognises 80% of known characters in traditional form. Profile: RO (recognition-only, productive = false).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: OpenCC conversion tables [I]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `connected-speech-reductions`
*B1 · pronunciation*
- **Form:** merged syllables, dropped tones and weakened initials in frequent words (这样 → zhàng type, 我们 → wǒm, 不知道 reduced).
- **Use:** Natural speech in clips merges and reduces frequent words; learners must recognise them, not produce them (recognition only).
- **Pitfalls:** reduced forms not recognised in fast speech.
- **Teach and prove:** slow/fast clip pairs. Mastery: understands 8 of 10 reduced forms. Profile: RO (recognition-only, productive = false). Scoring today: recognition only.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Spoken corpus observation (judgement) [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `taiwan-and-southern-accent-recognition`
*B1 · pronunciation*
- **Form:** zh/z, ch/c, sh/s merged, in/ing merged, no erhua, different neutral tones, some lexical differences; recognised, never marked wrong. Code-switching recognised too (review B12): English words inside Mandarin speech (urban professionals, Singapore and Malaysia creators) and switches into Cantonese or Hokkien in feed clips.
- **Use:** Many clips and speakers use Taiwan or southern Mandarin; the features must be recognised and never marked wrong.
- **Pitfalls:** learners judge these accents as wrong; misunderstanding 是 said sì.
- **Teach and prove:** accent-pair clips. Mastery: identifies the variant and answers the comprehension question in 4 of 5 accent-pair clip items on two days (review B3). Profile: RO (recognition-only, productive = false). Scoring today: recognition; learner production with these features accepted.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; Azure and ElevenLabs list Taiwan Mandarin separately [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `spoken-fillers`
*B1 · phrasing*
- **Form:** Frames by label: 那个, 就是, 然后, 对对对, 嗯, 是吧.
- **Use:** hesitation and backchannel in conversation. Register boundary: 那个 as filler sounds close to a slur in en ears; a note on context [I].
- **Pitfalls:** 那个 heard as 'that' only; fillers transferred from the native language (um, eh, euh); 然后 over-used. [I]
- **Teach and prove:** listening; natural-speech imitation. Mastery: uses two fillers naturally. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `idioms`
*B1 · phrasing*
- **Form:** Frames by label: fixed phrases (没办法, 算了, 无所谓).
- **Use:** frequent spoken idiomatic phrases beyond chengyu, attested in the pool. Register boundary: casual.
- **Pitfalls:** Literal reading of 没办法, 算了 and 无所谓; tone of 算了 (resigned) misjudged; used in writing where speech is the norm. [I]
- **Teach and prove:** clip-based meaning items. Mastery: understands 20 in context. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `sequencing-a-story`
*B1 · phrasing*
- **Form:** Frames by label: 一开始, 后来, 结果, 最后, 突然.
- **Use:** telling a story in order. Register boundary: neutral.
- **Pitfalls:** 后来 against 然后 (later, as opposed to next); 最后 against 终于; 突然 placed after the verb. [I]
- **Teach and prove:** retell a clip. Mastery: four sequencing markers with correct aspect. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `expressing-opinion`
*B1 · phrasing*
- **Form:** Frames by label: 我觉得, 我认为, 在我看来, 因为.
- **Use:** giving and justifying opinions. Register boundary: 我认为 more formal than 我觉得.
- **Pitfalls:** 我认为 too formal in chat; 我觉得 over-used in essays; opinions not softened where Chinese speakers would. [I]
- **Teach and prove:** opinion prompts. Mastery: opinion + reason. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `cause-and-consequence`
*B1 · phrasing*
- **Form:** Frames by label: 因为, 所以, 由于, 因此, 结果.
- **Use:** explaining causes and results in speech and writing. Register boundary: 由于 and 因此 written.
- **Pitfalls:** 由于 and 因此 used in casual talk (written register); 结果 read as neutral 'result' when it often marks an unwanted outcome. [I]
- **Teach and prove:** explain-why tasks. Mastery: two connectors used by register. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `complaints-and-problems`
*B1 · phrasing*
- **Form:** Frames by label: 有个问题; 麻烦你; 能不能; unmarked or 被 passives for what went wrong.
- **Use:** delivery, landlord or service problems; firm but face-saving. Register boundary: escalating politely; anger is rarely shown directly.
- **Pitfalls:** Too direct for the situation (face); 被 put on every passive meaning where a notional passive with no marker is natural (`bei-passive`); 麻烦你 not used to soften. [I]
- **Teach and prove:** customer-service role-play. Mastery: problem, request, resolution. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `hopes-plans-ambitions`
*B1 · phrasing*
- **Form:** Frames by label: 打算, 希望, 准备, 梦想, 想.
- **Use:** plans and wishes. Register boundary: neutral.
- **Pitfalls:** 打算, 准备, 希望 and 想 chosen without their nuance (plan, get ready, hope, want); time placed after the verb. [I]
- **Teach and prove:** future-self talk. Mastery: three plans with time words. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `online-comments-and-replies`
*B1 · phrasing*
- **Form:** Frames by label: 哈哈哈, 前排, 打卡 (recognised), emoji conventions.
- **Use:** comment and reply style on video platforms, including danmu (bullet comments). Register boundary: platform-specific; recognition first.
- **Pitfalls:** Danmu conventions (前排, 打卡) unknown; laughter and emoji conventions misread; tone too formal or too blunt. [I]
- **Teach and prove:** comment-tone items. Mastery: writes an appropriate reply. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `summarising-a-short-text`
*B1 · phrasing*
- **Form:** Frames by label: 主要讲, 总的来说.
- **Use:** gist of a clear text or clip. Register boundary: neutral.
- **Pitfalls:** Lists details instead of the gist; 总的来说 against 总之 register; native discourse markers translated. [I]
- **Teach and prove:** summary tasks scored for main points. Mastery: 3 of 3 main points. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `checking-understanding`
*B1 · phrasing*
- **Form:** Frames by label: 你的意思是…; 是不是说…; 没听清楚 (V + result chunk); 再 + V + 一遍.
- **Use:** repeating back and checking. Register boundary: neutral; 请 + 再 + V + 一遍 polite.
- **Pitfalls:** 是不是 used as an accusation rather than a check; 你的意思是 left unfinished; 没听清楚 replaced by a blunt 'what?'. [I]
- **Teach and prove:** clarification role-play. Mastery: two checking frames used in a scene, and the right frame chosen in 8 of 10 recognition items, on two days. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `informal-go-between`
*B1 · phrasing*
- **Form:** Frames by label: 他说; 她问; reported clauses (`complement-clauses-and-reported-speech`).
- **Use:** relaying between two people in everyday situations. Register boundary: neutral.
- **Pitfalls:** Pronouns not shifted when relaying; reported clause given a conjunction from the native language; tone of the original lost. [I]
- **Teach and prove:** three-party simulation. Mastery: relays request and answer accurately. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `formal-register`
*B1 · register*
- **Form:** Frames by label: 您 throughout, 请问, 贵姓, 贵公司 (fixed honorific phrases).
- **Use:** service and official talk. Register boundary: honorific 贵 only in fixed phrases.
- **Pitfalls:** 你 used in service and official talk; 贵姓 answered with 贵 (one answers with the plain family name); formal phrases mixed with slang. [I]
- **Teach and prove:** register-switch items. Mastery: formal frames in an official simulation. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `face-and-indirect-refusal`
*B1 · register*
- **Form:** Frames by label: 改天吧, 再说吧, 考虑一下 (V + 一下), 不太方便, 恐怕.
- **Use:** refusing and disagreeing without a bare no; reading these as refusals; ritual refusals of offers. Register boundary: bare 不 to a host's offer may sound rude; insisting three times is courtesy.
- **Pitfalls:** A bare 不 as a refusal; 再说吧 and 考虑一下 read as real 'later' or 'yes'; ritual refusals of offers taken at face value. [I]
- **Teach and prove:** interpretation items (is this a yes or a no). Mastery: 8 of 10 interpreted correctly. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Pragmatics of face (judgement) [I]; situations and frames are the writer's knowledge, not checked against a corpus [I].

### `existential-sentences`
*B1 · grammar*
- **Form:** place + V 着 + (Num MW) N; place + 是 + N; place + V 了 / 来了 / 走了 + N (appearance, disappearance; recognised).
- **Use:** describing scenes and what is where, with the place as topic. HSK 3.0 存现句 level 2 and 4 [V]. Placement *(judgement)* (review B11): place + 有 is A1, place + V着 is recognised in A2 captions, and production waits for B1.
- **Pitfalls:** place put after the verb; 有 used where a posture verb + 着 is natural (acceptable but flat).
- **Teach and prove:** scene description from pictures. Mastery: two existential patterns in a description. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 存现句1, G-L4 存现句2 [V]; place + 有 and place + V着 recognised in A2 captions, produced at B1 (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `negation-scope`
*B1 · grammar*
- **Form:** 不都 vs 都不; 不太 + Adj; 不一定; 并不 / 并没有 (contrary to expectation); 不 before or after an adverb or coverb.
- **Use:** scope by position; 并 adds "actually not, contrary to what you think" (HSK 3.0 level 3 语气副词 并 [V]).
- **Pitfalls:** 都不 for "not all" (en transfer of "all … not"); 很不 vs 不很 confused.
- **Teach and prove:** picture-truth judgements. Mastery: 9 of 10 scope pairs. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 语气副词 并 [V]; Li & Thompson 1981 [I]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `purpose-weile`
*B1 · grammar*
- **Form:** 为了 + purpose, …; …是为了…; …, 好 + V; 以免 / 免得 (recognised).
- **Use:** purpose. 为了 + clause opening a sentence states a purpose and is not a "because" for clauses (that is 因为); 为(了) + NP before feeling and dispute verbs (为…担心, 为…吵架) gives the cause, recognised (HSK 3.0 level 2 为1 引出目的、原因 [V], review A14); HSK 3.0 level 3 为了, level 7–9 以免 and 免得 [V].
- **Pitfalls:** 为了 + clause for cause; 为了 placed at the end (en transfer of "in order to").
- **Teach and prove:** goal-statement tasks. Mastery: correct 为了/因为 choice in 9 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 目的复句 为了; G-L7-9 以免, 免得 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `complement-clauses-and-reported-speech`
*B1 · grammar*
- **Form:** 觉得 / 知道 / 说 / 听说 / 告诉 / 希望 / 发现 + clause; 不知道 + QW clause; 问 + A-not-A clause; 是否 (written).
- **Use:** no complementiser, no tense shift; embedded questions keep A-not-A or the question word and drop 吗. Hearsay 听说 is the everyday evidential. HSK 3.0 level 3 主谓短语作宾语 [V].
- **Pitfalls:** 吗 inside embedded questions (all groups); a "that" word invented (那, 的); tense shift copied from en, es, fr, pt-BR.
- **Teach and prove:** mediation tasks relaying what someone said or asked. Mastery: no 吗 in embedded questions in 9 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 主谓短语作宾语 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `percent-fractions-multiples`
*B1 · grammar*
- **Form:** 百分之 + Num; Num 分之 Num (denominator first); Num 点 Num; Num + 倍; 半 / 一半; 第 + Num.
- **Use:** numbers in news, prices, statistics. HSK 3.0 level 4 [V].
- **Pitfalls:** numerator first in fractions (all groups); 倍 with decreases (dispreferred).
- **Teach and prove:** reading charts and headlines. Mastery: reads 10 statistics correctly. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 小数、分数、百分数、倍数的表示法 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `bare-nouns-and-definiteness`
*B1 · grammar*
- **Form:** bare N before the verb (known); V + 一 MW N (new); 有 + N + V… (introducing a new subject); 这/那 + MW (pointing back); 们 never with numbers.
- **Use:** articles' work is done by position, 一个, demonstratives and 有. Pre-verbal indefinite subjects sound odd; natives introduce them with 有.
- **Pitfalls:** en, es, pt-BR, fr: 这个 overused as "the"; 一个 + N as subject at sentence start; hi: positive transfer (no articles).
- **Teach and prove:** story beginnings (introduce, then refer back); choice items. Mastery: new referents introduced with 有 or after the verb in narration. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Li & Thompson 1981 [I]; checklist G2 (judgement); forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `bushi-ershi-and-ji-you`
*B1 · grammar*
- **Form:** 不是 A, 而是 B; 不是 A, 就是 B; 既 + Adj/V + 又/也 + Adj/V.
- **Use:** 不是…而是 corrects (not A but B), more formal; 不是…就是 says it is always one of the two (often a complaint); 既…又 is the written-leaning both-and beside spoken 又…又 (`yibian-and-paired-coordination`). HSK 3.0 level 3 (不是…就是) and level 4 (不是…而是, 既…又/也) [V] (review A2).
- **Pitfalls:** 不是…就是 read as a correction; 但是 after 不是 where 而是 is needed; 既…又 with two different subjects.
- **Teach and prove:** contrast items 而是 / 就是; rewriting 又…又 in a formal style. Mastery: 而是 against 就是 chosen correctly in 8 of 10, and one of the frames produced in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 选择复句 不是……就是; G-L4 不是……而是, 既……又/也 [V]; added 9 Dec 2026 (review A2); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `coverbs-duiyu-guanyu-anzhao`
*B1 · grammar*
- **Form:** 对 + person + 来说; 对于 / 关于 + N; 按照 / 根据 + N; 为 / 替 + person + V; 自从 + time or clause (+ 以后 / 以来).
- **Use:** coverbs before the main verb (关于 also opens a title): 对…来说 for from someone's point of view, 对于 for regarding a topic, 关于 for about (content), 按照 and 根据 for according to, 为 and 替 for doing something on someone's behalf, 自从 for since. HSK 3.0 level 2 (为1), level 3 (对…来说, 自从, 为2, 按照) and level 4 (对于, 关于, 替, 根据) [V] (review A13).
- **Pitfalls:** 对于 and 关于 swapped; the coverb phrase put after the verb; 自从 with a future time; 为 read as "because" (`purpose-weile`).
- **Teach and prove:** opinion frames and rules texts; tile ordering. Mastery: the right coverb in 8 of 10 mixed items, and two produced in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 为1; G-L3 对……来说, 自从, 为2, 按照; G-L4 对于, 关于, 替, 根据 [V]; added 9 Dec 2026 (review A13); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `kinship-system`
*B1 · vocabulary*
- **Form:** Scope: grandparents by side (爷爷/奶奶 vs 外公/外婆, northern 姥爷/姥姥), uncles and aunts by side and seniority (伯伯, 叔叔, 舅舅, 姑姑, 阿姨/姨), cousins 堂 (father's brothers' children) and 表 (others), in-laws; HSK levels range from 1 (爷爷) to 7–9 (舅舅, 外公, 姥姥) [V]. Size and band: ~35 terms; ranks vary widely, pulled forward as a set. Each entry carries: side, seniority, regional variant, use as address term.
- **Use:** Grandparents and uncles and aunts named by father's or mother's side and by seniority, cousins with 堂 and 表, in-laws, and kinship words used as terms of address; northern and southern variants for grandparents (map description; can-dos ['cando.b1.vocabulary', 'cando.b1.speaking']).
- **Pitfalls:** Father's side against mother's side (爷爷 against 外公/姥爷); 堂 against 表 cousins; seniority of uncles (伯伯 older, 叔叔 younger than the father); regional terms (姥姥 north, 外婆 south) [I].
- **Teach and prove:** family-tree builder. Mastery: names 10 relatives correctly by side. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 W-L1 爷爷, W-L4 叔叔, W-L6 姑姑, W-L7-9 舅舅, 外公, 姥姥 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `taboo-and-superstition-awareness`
*B1 · register*
- **Form:** Frames by label: homophone pairs as labels; deflection formulas (`face-and-indirect-refusal`).
- **Use:** number and gift taboos (四 sounding like 死; 送钟 sounding like 送终; umbrellas; splitting a pear), lucky 八 and 六, words avoided at weddings, funerals and New Year; personal questions (age, salary, marriage) that are ordinary small talk and how to deflect them. Register boundary: awareness, not rules natives all follow; framed neutrally, never as exotic.
- **Pitfalls:** 四 and 死, 送钟 and 送终 homophones not known; clocks, umbrellas or pears given as gifts; treated as quaint rather than as real etiquette, or over-generalised to every speaker (stereotyping risk; reviews D13). [I]
- **Teach and prove:** situation judgement items. Mastery: 4 of 5 gift and number situations judged correctly. Profile: F.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Everyday usage (judgement) [I]; checklist R4; situations and frames are the writer's knowledge, not checked against a corpus [I].

## B2

32 entries, in implementation-list order.

### `written-function-words`
*B2 · grammar*
- **Form:** 之, 其, 于, 以, 而, 则, 与, 及, 所, 为, 乃 recognised; each paired with its spoken equivalent (之 ↔ 的, 与 ↔ 和, 于 ↔ 在).
- **Use:** classical-flavoured function words of news and formal writing; spread over HSK levels 4–9 [V-doc: map].
- **Pitfalls:** reading them with modern spoken meanings (而 as "and" only); using them in speech (sounds pompous).
- **Teach and prove:** pairs cards; news reading with glosses. Mastery: 8 of 10 interpreted in headlines. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 to G-L9 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `concessive-and-unconditional`
*B2 · grammar*
- **Form:** 即使 / 就算 / 哪怕…, 也…; 尽管…, 还是…; 不管 / 无论 + QW or A-not-A …, 都….
- **Use:** even if; no matter what. 不管 needs an open alternative (QW or A-not-A), not a plain statement.
- **Pitfalls:** 不管 + plain statement; 也/都 left out.
- **Teach and prove:** argument-building tasks. Mastery: 不管 + QW/A-not-A + 都 in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 and G-L5 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `advanced-ba-bei`
*B2 · grammar*
- **Form:** 被 + agent + 给 + V + complement; 把 + person + Adj + 死了 / 坏了 (causative 把); 把 with complex complements.
- **Use:** colloquial emphasis and causative disposal (made someone feel).
- **Pitfalls:** over-stacking; 给 misread as giving.
- **Teach and prove:** drama-dialogue recognition. Mastery: interpretation of 8 of 10. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L5 and G-L6 把字句, 被动句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `causative-shi-ling`
*B2 · grammar*
- **Form:** 使 / 令 + person + V/Adj; fixed 令人 + Adj (令人感动).
- **Use:** written and speech-making causatives; 令人 + Adj as fixed adjectives.
- **Pitfalls:** 使 in casual speech.
- **Teach and prove:** register sort with 让. Mastery: 令人 + Adj in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L5 兼语句3 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `four-character-patterns`
*B2 · grammar*
- **Form:** 不A不B, 一A一B, A来A去, 有A有B, ABB adjectives and the rarer reduplications; AA and AABB are taught at A2 (`adjective-reduplication-and-degree`, review A9).
- **Use:** productive frames natives fill freely; reduplicated adjectives are vivid and take 的, not 很.
- **Pitfalls:** 很 + AABB; reduplicating adjectives that refuse it.
- **Teach and prove:** frame-filling with known words; recognition. Mastery: three frames used. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L2 to G-L6 四字格 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `topic-chains-and-ellipsis`
*B2 · grammar*
- **Form:** one topic carried over several clauses with zero subject; pronoun returns at topic shift.
- **Use:** the default in narrative and speech (pro-drop); HSK 3.0 level 5 省略 [V-doc: map].
- **Pitfalls:** every clause restarts with 我 / 他 (en, es, fr, pt-BR); ambiguity when the topic shifts silently.
- **Teach and prove:** paragraph rewriting with dropped subjects. Mastery: fewer than one redundant pronoun per three clauses. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L5 省略, 复指 [V]; Li & Thompson 1981 [I]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `emphatic-patterns`
*B2 · grammar*
- **Form:** 不得不, 非…不可, 再也不, 可 + Adj (emphatic), 就是 + V, double negatives (不是不).
- **Use:** insisting and stressing.
- **Pitfalls:** double negatives read as negative.
- **Teach and prove:** interpretation, then production in debate tasks. Mastery: correct reading of double negatives. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 to G-L6 强调 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `complex-modifier-order`
*B2 · grammar*
- **Form:** possessor > demonstrative > Num + MW > clause 的 > Adj (的) > N; equally correct: clause 的 > demonstrative > Num + MW > (Adj) > N (Chao 1968; Li & Thompson 1981 [I]). Adverbials: time > place > manner > V.
- **Use:** stacking modifiers. A clause before 那 + MW tends to pick out which one (restrictive); after it, the clause describes the one already picked out (descriptive). Close single-syllable adjectives drop 的.
- **Pitfalls:** 的 after every stacked modifier; 的 inserted inside close Adj + N compounds; a single-syllable adjective + 的 placed before a clause modifier. A clause before the demonstrative is not an error (review A6).
- **Teach and prove:** tile ordering with long noun phrases; both clause/demonstrative orders accepted (map grading note 8). Mastery: 8 of 10 noun phrases built correctly on two days. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 多项定语, G-L5 多项状语 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `news-and-formal-constructions`
*B2 · grammar*
- **Form:** 据…报道 / 据说; 对…进行 + V-noun; 为…而…; 随着…; long noun phrases.
- **Use:** news language and formal reports; dummy verbs (进行, 加以) nominalise action.
- **Pitfalls:** 进行 used in speech for everyday actions.
- **Teach and prove:** headline and lead-paragraph reading. Mastery: paraphrases a news lead in spoken style. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L5 to G-L9 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `news-and-media-vocab`
*B2 · vocabulary*
- **Form:** Scope: news, media, platforms, reporting verbs. Size and band: ~100 words; ranks to ~5,500. Each entry carries: written/spoken pair.
- **Use:** News, media, platforms and reporting words (map description; can-dos ['cando.b2.vocabulary', 'cando.b2.listening']).
- **Pitfalls:** Written synonyms of spoken words not linked (目前 for 现在); news abbreviations (两会, 人大) unknown; reporting verbs chosen by register. [I]
- **Teach and prove:** news cards. Mastery: follows a TV news item. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `society-politics-vocab`
*B2 · vocabulary*
- **Form:** Scope: society, government, law and policy words, taught neutrally (map judgement call 11 [V-doc]). Size and band: ~100 words. Each entry carries: neutral gloss; never-auto-publish flags from `docs/languages/zh.md` §6 [V-doc].
- **Use:** Society, government, law and policy words, taught neutrally (map description; can-dos ['cando.b2.vocabulary']).
- **Pitfalls:** Loaded or one-sided terms; abbreviations; taught neutrally and never as a stance (map judgement call 11 [V-doc]). [I]
- **Teach and prove:** reading neutral explainers. Mastery: summarises a policy item neutrally. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `business-and-economy-vocab`
*B2 · vocabulary*
- **Form:** Scope: companies, markets, e-commerce, employment, finance. Size and band: ~100 words. Each entry carries: abbreviations common in headlines.
- **Use:** Companies, markets, e-commerce, employment and finance (map description; can-dos ['cando.b2.vocabulary']).
- **Pitfalls:** 公司 against 企业 register; amounts in 万 and 亿 mis-scaled; e-commerce words (电商, 下单) unknown from textbooks. [I]
- **Teach and prove:** business news. Mastery: explains a company story. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `science-environment-vocab`
*B2 · vocabulary*
- **Form:** Scope: science, health research, climate, environment. Size and band: ~100 words. Each entry carries: morpheme breakdown (`word-building`).
- **Use:** Science, health research, climate and environment (map description; can-dos ['cando.b2.vocabulary']).
- **Pitfalls:** No cognates with European roots, so en, es, fr, pt-BR learners cannot guess (环境, 气候); abbreviations (环保); compounds read character by character. [I]
- **Teach and prove:** explainer clips. Mastery: retells a science explainer. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `arts-culture-vocab`
*B2 · vocabulary*
- **Form:** Scope: film, music, literature, traditions. Size and band: ~100 words. Each entry carries: genre terms and MW (部 for films, 首 for songs).
- **Use:** Film, music, literature, festivals and traditions (map description; can-dos ['cando.b2.vocabulary']).
- **Pitfalls:** Titles marked with 《》 not recognised; transliterated foreign names hard to parse; genre words (相声, 京剧) with no equivalent. [I]
- **Teach and prove:** review reading. Mastery: reviews a film. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `word-building`
*B2 · vocabulary*
- **Form:** Scope: productive morphemes and near-affixes: 超-, 反-, 无-, 非-, -化, -性, -式, -者, -家, -感. Size and band: ~30 affixes; HSK 3.0 level 6 类前缀/类后缀 [V-doc: map]. Each entry carries: meaning, productivity, register.
- **Use:** Productive morphemes and the near-prefixes and suffixes of modern Chinese (map description; can-dos ['cando.b2.vocabulary', 'cando.b2.reading']).
- **Pitfalls:** Near-affixes over-generalised (-化 or 非- on any root); 非 against 不 against 无; -家 and -者 for people chosen by analogy. [I]
- **Teach and prove:** derive-and-guess items. Mastery: guesses 7 of 10 derived words. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L6 类前缀, 类后缀 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `hanzi-set-b2`
*B2 · vocabulary*
- **Form:** Scope: characters 1,201–1,900, weighted to news and topic words; about 98.7% of subtitle tokens [V-doc: map]. Size and band: 700 characters. Each entry carries: as earlier sets.
- **Use:** Characters 1,201 to 1,900 by frequency, weighted towards news and topic words; the first 1,900 cover about 98.7% of subtitle tokens (map description; can-dos ['cando.b2.reading', 'cando.b2.vocabulary']).
- **Pitfalls:** Look-alikes in news vocabulary; characters with literary readings; names of places and people read with the common reading. [I]
- **Teach and prove:** pinyin off by default from B2. Mastery: proved status for 1,900. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; HSK3 C-L5/L6 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `chengyu-common`
*B2 · vocabulary*
- **Form:** Scope: idioms of news, speeches and comments, with stories where helpful. Size and band: ~150 items, pool-attested. Each entry carries: literal gloss, meaning, grammatical role (predicate or modifier), story.
- **Use:** The four-character idioms most often met in news, speeches and comments, each with its story where that helps (map description; can-dos ['cando.b2.vocabulary', 'cando.b2.reading']).
- **Pitfalls:** Modern meaning shifted from the story meaning; register (speeches and comments, not chat); wrong collocation; used where a plain word is natural. [I]
- **Teach and prove:** context matching. Mastery: 100 understood in context. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Pool caption attestation (judgement); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `prosody-and-stress-zh`
*B2 · pronunciation*
- **Form:** word stress patterns (strong–weak in many compounds), contrastive stress for emphasis, rhythm; tones kept.
- **Use:** Word stress and contrastive stress shape rhythm and emphasis in B2 speech, with tones kept.
- **Pitfalls:** equal stress on every syllable or tone loss under emphasis.
- **Teach and prove:** emphasis-shift perception. Mastery: identifies focus in 8 of 10. Profile: P. Scoring today: audio scorer later; perception now.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Duanmu 2007 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `argument-connectors`
*B2 · phrasing*
- **Form:** Frames by label: 首先, 其次, 另外, 总之, 因此.
- **Use:** structuring an argument. Register boundary: written and presentation style.
- **Pitfalls:** 首先, 其次, 另外 used in casual talk; connectors from the native language translated word for word. [I]
- **Teach and prove:** short essay. Mastery: four connectors used correctly. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `concession-and-opposition`
*B2 · phrasing*
- **Form:** Frames by label: 虽然…但是, 然而, 却, 反而.
- **Use:** conceding and opposing. Register boundary: 然而 written; 却 after the subject.
- **Pitfalls:** 虽然 without 但是/可是 in the main clause; 却 placed before the subject (it follows it); 反而 against 但是. [I]
- **Teach and prove:** argument tasks. Mastery: 却 placed after the subject. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `facilitating-a-discussion`
*B2 · phrasing*
- **Form:** Frames by label: 怎么看; 接下来; 大家 as address.
- **Use:** inviting views and moving on. Register boundary: meeting style.
- **Pitfalls:** Too direct turn-giving; 大家 as address not used; 接下来 against 然后. [I]
- **Teach and prove:** group simulation. Mastery: three facilitation moves. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `hedging-and-nuance`
*B2 · phrasing*
- **Form:** Frames by label: 可能, 好像, 恐怕, 说不定, 一般来说, 也许 as softeners; possibility itself (可能 + V, 也许) is A2 `possibility-and-willingness`.
- **Use:** softening claims. Register boundary: hedging is expected in polite disagreement.
- **Pitfalls:** Too many hedges or none; 恐怕 read only as 'afraid'; possibility (A2 `possibility-and-willingness`) confused with softening. [I]
- **Teach and prove:** rewrite strong claims. Mastery: hedged versions natural. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `online-collaboration`
*B2 · phrasing*
- **Form:** Frames by label: 收到, @ mentions, 我来 + V, 辛苦了.
- **Use:** group chats and shared documents at work or study. Register boundary: semi-formal workplace chat.
- **Pitfalls:** 收到 and 辛苦了 not known as work-chat formulas; @ mentions used bluntly; replies too long. [I]
- **Teach and prove:** shared-task simulation. Mastery: coordinates a task. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `polite-disagreement`
*B2 · phrasing*
- **Form:** Frames by label: 不太 + 同意; 话是这么说, 但是…; 有道理, 不过….
- **Use:** disagreeing and saving face. Register boundary: acknowledge first, then disagree.
- **Pitfalls:** A bare 不对 to disagree; 有道理, 不过 not used to concede first; 不太 + 同意 left unsoftened. [I]
- **Teach and prove:** debate role-play. Mastery: acknowledgement before every disagreement. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `reformulating`
*B2 · phrasing*
- **Form:** Frames by label: 也就是说, 换句话说, 我的意思是.
- **Use:** rephrasing. Register boundary: neutral.
- **Pitfalls:** 也就是说 and 换句话说 against 我的意思是 by register; restating too literally. [I]
- **Teach and prove:** paraphrase tasks. Mastery: paraphrase keeps the meaning. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `relaying-detailed-arguments`
*B2 · phrasing*
- **Form:** Frames by label: 作者认为, 文章提到, reported clauses.
- **Use:** passing on detailed arguments from a complex text. Register boundary: written summary style.
- **Pitfalls:** Reporting verbs chosen by dictionary gloss (认为, 指出, 提到); the author's stance lost. [I]
- **Teach and prove:** mediation of an article. Mastery: all key arguments relayed. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `structuring-an-argument`
*B2 · phrasing*
- **Form:** Frames by label: 一方面…另一方面, 总的来说.
- **Use:** a for-and-against case. Register boundary: essay style.
- **Pitfalls:** 一方面…另一方面 used for two unrelated points; conclusion markers too formal in speech. [I]
- **Teach and prove:** structured essay. Mastery: both sides and a conclusion. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `verb-noun-collocations`
*B2 · phrasing*
- **Form:** Frames by label: V + N pairs as units.
- **Use:** formal fixed verb-noun pairs (提高水平, 解决问题, 采取措施). Register boundary: formal writing and reports.
- **Pitfalls:** Verb chosen by the native language (提高 against 增加 with 水平, 解决 against 处理); collocations broken by a near-synonym. [I]
- **Teach and prove:** collocation matching. Mastery: 8 of 10. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `professional-writing-register`
*B2 · register*
- **Form:** Frames by label: 您好, 收到, 辛苦了, 麻烦您; formal letter closings recognised (此致 敬礼).
- **Use:** work emails and messages. Register boundary: chat-style particles avoided.
- **Pitfalls:** Casual particles (哈, 呢) in work email; closings and openings missing; 你 where 您 is expected. [I]
- **Teach and prove:** email-writing tasks. Mastery: appropriate opening and closing. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `spoken-vs-written-register`
*B2 · register*
- **Form:** Frames by label: word pairs.
- **Use:** choosing between spoken and written words for the same thing (为什么/为何, 现在/目前, 和/与). Register boundary: written forms in speech sound formal or ironic.
- **Pitfalls:** Spoken words in written work (现在 for 目前, 和 for 与) and written words in speech (为何 in chat). [I]
- **Teach and prove:** register-conversion items. Mastery: 8 of 10. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 onwards [V] (judgement); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `counterfactual-conditionals`
*B2 · grammar*
- **Form:** 要不是…, …; 早知道…, 就…; 如果…就好了; 假如 / 假使 (written).
- **Use:** counterfactual and regret meanings with no verb form; context and 早 / 就 carry them. HSK 3.0: 假如 level 4, 要不是 level 7–9 [V]; 早知道 is everyday speech [I].
- **Pitfalls:** en, es, pt-BR, fr: looking for a "would have" form; 会 overused.
- **Teach and prove:** regret and alternative-past prompts. Mastery: 早知道 and 如果…就好了 produced; 要不是 understood in 8 of 10 items (recognition at B2, production from C1 *(judgement)*, as HSK puts it at levels 7–9 [V], review B11). Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L4 假如; G-L7-9 要不是 [V]; placed at B2 for frequency in speech; 要不是 produced only from C1 (judgement); HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `attitude-adverbs`
*B2 · grammar*
- **Form:** 居然, 竟然 (surprise), 果然 (as expected), 难怪 (no wonder), 毕竟 (after all), 偏偏 (just contrary to wish), 反正 (anyway), 倒是 (concession), 到底 (really, in questions); 差点儿 (almost; HSK 3.0 level 5 [V]) and 差点儿没 + V, which for an unwanted event means the same as 差点儿 + V and for a wanted event means "only just" (recognised, review A13) [I].
- **Use:** the speaker's stance on the proposition; constant in dramas and talk shows. HSK 3.0 levels 3–9 [V].
- **Pitfalls:** 果然 vs 居然 reversed; 到底 used in statements with question meaning; 差点儿没 always read as a negation.
- **Teach and prove:** attitude-matching items from clips. Mastery: 8 of 10 stance readings. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L3 反正, 果然, 到底; G-L4 竟然; G-L5 毕竟, 居然, 倒是, 差（一）点儿; G-L7-9 难怪, 偏偏 [V]; HSK 3.0 levels cited in this entry: `hsk30-grammar.csv` and `hsk30.csv`, https://github.com/ivankra/hsk30 (MIT), read 9 Dec 2026 [V]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

## C1

23 entries, in implementation-list order.

### `classical-fragments-in-modern-text`
*C1 · grammar*
- **Form:** 何, 亦, 乃, 之所以, 莫, 勿, 皆, 毋 and set phrases inside modern news, signs and speeches.
- **Use:** classical residue in formal modern Chinese; HSK 3.0 levels 7–9 [V-doc: map]. Signs use 勿 for prohibition.
- **Pitfalls:** modern readings forced onto classical words.
- **Teach and prove:** sign and speech recognition with glosses; recognition only. Mastery: 8 of 10 fragments interpreted. Profile: RO (recognition-only, productive = false).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L7-9 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `complex-multi-clause-sentences`
*C1 · grammar*
- **Form:** 之所以…是因为; 与其…不如; 宁可…也; three-level complex sentences.
- **Use:** advanced pairs for argument and essays.
- **Pitfalls:** pairs mismatched; 与其/不如 halves swapped (the preferred option goes after 不如).
- **Teach and prove:** essay tasks; sentence-combining. Mastery: correct pairs in writing. Profile: G.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: HSK3 G-L7-9 多重复句 [V]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `academic-lexicon`
*C1 · vocabulary*
- **Form:** Scope: vocabulary of reports, essays, lectures. Size and band: ranks ~5,500–8,500. Each entry carries: written/spoken pair, collocations.
- **Use:** Vocabulary of reports, essays and lectures (map description; can-dos ['cando.c1.vocabulary', 'cando.c1.reading']).
- **Pitfalls:** Spoken words left in essays (和 for 与, 为什么 for 为何); formal verb-noun collocations broken (`verb-noun-collocations`). [I]
- **Teach and prove:** lecture clips and reports. Mastery: summarises a lecture. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `proverbs-and-references`
*C1 · vocabulary*
- **Form:** Scope: proverbs (俗语), two-part allegorical sayings (歇后语) and their stories and poems. Size and band: ~100 items, pool-attested. Each entry carries: first half / second half for 歇后语, the pun if any, the story.
- **Use:** Proverbs, two-part allegorical sayings (歇后语) and the stories and poems they come from (map description; can-dos ['cando.c1.vocabulary', 'cando.c1.listening']).
- **Pitfalls:** The second half of a 歇后语 is often omitted by natives and must be known; literal reading of a proverb; the story behind it unknown. [I]
- **Teach and prove:** completion items; story cards. Mastery: understands 50 in context. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `synonym-precision`
*C1 · vocabulary*
- **Form:** Scope: near-synonyms told apart by register and collocation (发现/发觉, 改变/改善). Size and band: ~150 pairs. Each entry carries: collocation and register contrast.
- **Use:** Near-synonyms told apart by register and collocation (map description; can-dos ['cando.c1.vocabulary']).
- **Pitfalls:** Near-synonyms swapped where collocation decides (发现/发觉, 改变/改善, 提高/增加); register mismatch. [I]
- **Teach and prove:** cloze with near-synonyms. Mastery: 8 of 10. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `hanzi-set-c1`
*C1 · vocabulary*
- **Form:** Scope: characters 1,901–2,800; about 99.7% of subtitle tokens [V-doc: map]. Size and band: 900 characters. Each entry carries: as earlier sets.
- **Use:** Characters 1,901 to 2,800, from news, literature and specialised topics; about 99.7% of subtitle tokens (map description; can-dos ['cando.c1.reading', 'cando.c1.vocabulary']).
- **Pitfalls:** Rare characters with variant readings; characters met in names only; literary meanings of common characters. [I]
- **Teach and prove:** reading-only. Mastery: proved status for 2,800. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; HSK3 C-L7-9 [V]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `internet-slang-recognition`
*C1 · vocabulary*
- **Form:** Scope: current online slang, abbreviations and memes (内卷, 躺平, yyds), refreshed often; recognition only. Size and band: rolling list of ~100, pool-attested, aged out after a year without attestation *(judgement)*. Each entry carries: first-attested date, meaning, tone, whether dated.
- **Use:** Current online slang, abbreviations and memes, attested in the pool and refreshed often; recognition only (map description; can-dos ['cando.c1.vocabulary', 'cando.c1.online']).
- **Pitfalls:** Slang ages fast and a dated term sounds odd; letter abbreviations (yyds) unreadable; produced in formal tasks (never asked for; recognition only). [I]
- **Teach and prove:** comment and danmu recognition. Mastery: understands 30 current items. Profile: RO (recognition-only, productive = false).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Pool caption attestation (judgement); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `expressive-intonation`
*C1 · pronunciation*
- **Form:** pitch range, speed and pauses for attitude and emphasis with tones kept.
- **Use:** Pitch range, speed and pauses carry attitude in C1 speech; misjudging them misreads the speaker.
- **Pitfalls:** tones lost under emotion.
- **Teach and prove:** attitude-matching clips; imitation. Mastery: identifies attitude in 8 of 10. Profile: P. Scoring today: audio scorer later; perception now.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `regional-mandarin-recognition`
*C1 · pronunciation*
- **Form:** Northeastern, Sichuan, Cantonese-influenced Mandarin; the sound of Cantonese and other Chinese languages in subtitled clips; recognition only.
- **Use:** Regional Mandarin and other Chinese languages appear in clips; learners must follow and identify them (recognition only).
- **Pitfalls:** dismissing varieties as "wrong".
- **Teach and prove:** clip pairs with captions. Mastery: 4 of 5 comprehension items right on a captioned regional scene, on two days. Profile: RO (recognition-only, productive = false). Scoring today: recognition.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Azure lists Sichuan and Jilu Mandarin locales [V]; Norman 1988 [I]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `debate-and-persuasion`
*C1 · phrasing*
- **Form:** Frames by label: 恰恰相反, 问题在于, rhetorical questions.
- **Use:** persuading and rebutting. Register boundary: debate style.
- **Pitfalls:** Too blunt a rebuttal; rhetorical questions read as real questions; persuasive set phrases over-used. [I]
- **Teach and prove:** debate simulation. Mastery: two rebuttals. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `explaining-cultural-references`
*C1 · phrasing*
- **Form:** Frames by label: 从…来; 意思是; 出自.
- **Use:** explaining festivals, allusions, online references. Register boundary: neutral, respectful.
- **Pitfalls:** Over-explaining or exoticising; the source of an allusion (出自) wrongly attributed. [I]
- **Teach and prove:** explain-to-a-friend tasks. Mastery: clear explanation of three references. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `idiomatic-fluency`
*C1 · phrasing*
- **Form:** Frames by label: chengyu as predicates and modifiers.
- **Use:** natural use of idioms and set phrases in speech. Register boundary: overuse sounds bookish.
- **Pitfalls:** Chengyu stacked unnaturally; idioms used in the wrong register; literal meaning followed. [I]
- **Teach and prove:** speaking tasks scored for natural use. Mastery: two idioms per long answer. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `irony-and-understatement`
*C1 · phrasing*
- **Form:** Frames by label: 还行 (understatement), 真厉害 (ironic intonation).
- **Use:** irony, understatement, teasing; 呵呵 online reads as dismissive. Register boundary: teasing among friends only.
- **Pitfalls:** 呵呵 online read as laughter (it reads as dismissive); 还行 heard as praise; ironic 真厉害 missed. [I]
- **Teach and prove:** interpretation of clips. Mastery: 8 of 10. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `steering-a-discussion`
*C1 · phrasing*
- **Form:** Frames by label: 回到…; 总结一下.
- **Use:** guiding a group with open questions and summaries. Register boundary: meeting style.
- **Pitfalls:** Steering read as controlling; summaries too long; 回到 + topic not used. [I]
- **Teach and prove:** group simulation. Mastery: summary and redirect. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `storytelling-and-anecdote`
*C1 · phrasing*
- **Form:** Frames by label: 话说, 结果呢, 没想到.
- **Use:** lively stories with timing. Register boundary: casual.
- **Pitfalls:** Timing words (话说, 没想到, 结果呢) unknown; the punchline placed by native habits. [I]
- **Teach and prove:** anecdote recording. Mastery: story with a punchline understood. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `synthesis-of-sources`
*C1 · phrasing*
- **Form:** Frames by label: 综合来看, 据…和….
- **Use:** combining several sources. Register boundary: written.
- **Pitfalls:** Sources listed one by one instead of combined; 据 + source structure broken. [I]
- **Teach and prove:** synthesis writing. Mastery: three sources combined. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `wordplay-and-humour`
*C1 · phrasing*
- **Form:** Frames by label: homophone pairs; onomatopoeia.
- **Use:** homophone puns, crosstalk (相声), stand-up. Register boundary: humour styles differ by region and generation.
- **Pitfalls:** Homophone puns missed; crosstalk timing unknown; humour that depends on stereotypes reproduced. [I]
- **Teach and prove:** pun explanation items. Mastery: explains three puns. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `written-cohesion`
*C1 · phrasing*
- **Form:** Frames by label: 此外, 由此可见, zero anaphora.
- **Use:** linking long texts with connectors, reference and topic chains. Register boundary: written.
- **Pitfalls:** Pronouns repeated where zero anaphora is natural; connectors over-used; 此外 and 另外 by register. [I]
- **Teach and prove:** essay scored for cohesion. Mastery: cohesive 300-character text. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `register-switching`
*C1 · register*
- **Form:** Frames by label: spoken/written pairs; 您 vs 你.
- **Use:** moving between casual, polite and formal Chinese in one situation. Register boundary: the switch itself is the skill.
- **Pitfalls:** One register held across the whole situation; 您 and 你 switched inconsistently. [I]
- **Teach and prove:** same content rendered in two registers. Mastery: both registers appropriate. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `online-tone-and-register`
*C1 · register*
- **Form:** Frames by label: particles and stickers as tone carriers.
- **Use:** tone in comments, group chats, posts; what reads as cold or rude (bare 哦, 呵呵, full stops in casual chat). Register boundary: platform and age dependent.
- **Pitfalls:** Full stops and bare 哦 read as cold; stickers and particles as tone carriers ignored. [I]
- **Teach and prove:** tone judgement items. Mastery: 8 of 10. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `strong-language-awareness`
*C1 · register*
- **Form:** Frames by label: strength scale only; euphemisms and letter abbreviations recognised.
- **Use:** swearing and insults recognised with their strength; never produced in tasks. Register boundary: recognition only.
- **Pitfalls:** Strength misjudged (a strong insult heard as mild); produced in tasks (never asked for; recognition only); letter abbreviations not decoded. [I]
- **Teach and prove:** strength-rating items. Mastery: rates 10 items close to the reference. Profile: RO (recognition-only, productive = false).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `literary-and-journalistic-register`
*C1 · register*
- **Form:** Frames by label: written function words, four-character style.
- **Use:** styles of literature, essays and news. Register boundary: reading and recognising; production in essays only.
- **Pitfalls:** Written function words read as spoken ones; four-character style read as idioms only. [I]
- **Teach and prove:** style identification. Mastery: 8 of 10. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `taiwan-and-traditional-text-reading`
*C1 · register*
- **Form:** Frames by label: word pairs; zhuyin symbols as labels.
- **Use:** fluent reading of traditional texts; cross-strait vocabulary differences (软件/軟體, 视频/影片, 出租车/計程車); zhuyin recognised. Register boundary: varieties of one language community, framed neutrally.
- **Pitfalls:** Cross-strait pairs treated as errors (软件/軟體, 视频/影片); zhuyin unknown; a variety framed as 'wrong' rather than as a standard of its own. [I]
- **Teach and prove:** reading Taiwan and Hong Kong texts. Mastery: reads a traditional article at near simplified speed. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: OpenCC phrase tables [I]; Azure lists zh-TW separately [V]; situations and frames are the writer's knowledge, not checked against a corpus [I].

## C2

16 entries, in implementation-list order.

### `classical-chinese-recognition`
*C2 · grammar*
- **Form:** classical function words, word order and famous lines; chengyu sources.
- **Use:** recognition only, with notes; needs the recognition-only exemption (map grading note 1 [V-doc]).
- **Pitfalls:** reading classical text as modern.
- **Teach and prove:** annotated texts from public-domain sources (`docs/content-sources/by-language/asian.md` §3 [V-doc]). Mastery: 4 of 5 gloss or meaning questions right on a short annotated text, on two days (review B3). Profile: RO (recognition-only, productive = false).
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: Pulleyblank 1995 [I]; changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; forms and usage from the writer's knowledge of the reference grammars (Li & Thompson 1981; Chao 1968; Ross & Ma), not opened in any pass [I].

### `connotation-and-nuance`
*C2 · vocabulary*
- **Form:** Scope: connotations of near-synonyms and loaded words. Size and band: pairs drawn from C1 synonyms. Each entry carries: connotation label (positive, negative, ironic).
- **Use:** Connotations of near-synonyms and loaded words (map description; can-dos ['cando.c2.vocabulary']).
- **Pitfalls:** Derogatory against neutral pairs (后果 against 结果); loaded words in news chosen by dictionary gloss alone. [I]
- **Teach and prove:** connotation choice. Mastery: 8 of 10. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `rare-and-literary-lexicon`
*C2 · vocabulary*
- **Form:** Scope: literary and rare words. Size and band: ranks above ~8,500. Each entry carries: source genre.
- **Use:** Literary and rare words (map description; can-dos ['cando.c2.vocabulary', 'cando.c2.reading']).
- **Pitfalls:** Classical meanings of common characters (走 'run' in classical text); literary words used in speech. [I]
- **Teach and prove:** literary reading. Mastery: reads literary prose with occasional reference. Profile: V.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `hanzi-set-c2`
*C2 · vocabulary*
- **Form:** Scope: characters to 3,500+, including names, places, literature; about 99.9% of tokens [V-doc: map]. Size and band: 700+ characters. Each entry carries: as earlier sets.
- **Use:** Characters to 3,500 and the rarer ones of names, places and literature; about 99.9% of subtitle tokens (map description; can-dos ['cando.c2.reading', 'cando.c2.vocabulary']).
- **Pitfalls:** Rare characters in personal and place names with special readings; variant and archaic forms in literature. [I]
- **Teach and prove:** reading-only. Mastery: proved status for 3,500. Profile: C.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: SUBTLEX-CH, measured today [M]; bands from `docs/curriculum/frequency/zh.md` [V-doc]; word choices and traps are the writer's knowledge [I].

### `prosody-for-precision`
*C2 · pronunciation*
- **Form:** full control of pitch range, stress and rhythm for fine meaning.
- **Use:** At C2 prosody is used for fine meaning (contrast, irony, emphasis) without losing tones.
- **Pitfalls:** none systematic; residual tone slips under fast speech.
- **Teach and prove:** shadowing native speeches. Mastery: evaluator judges near-native prosody. Profile: P. Scoring today: audio scorer later.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `regional-accents`
*C2 · pronunciation*
- **Form:** strong regional accents at natural speed, recognised.
- **Use:** Strong regional accents at natural speed in film and interviews must be followed (recognition only).
- **Pitfalls:** none expected at this level beyond unfamiliarity.
- **Teach and prove:** unsubtitled regional clips. Mastery: 4 of 5 gist questions right on unsubtitled regional clips, on two days (review B3). Profile: RO (recognition-only, productive = false). Scoring today: recognition.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); changed at review: `docs/curriculum/reviews/zh.md` [V-doc]; `docs/curriculum/phonology/zh.md` (inventory and concept entry) [V-doc]; sound claims from Duanmu (2007) and the writer's knowledge, not opened [I].

### `allusion-and-wordplay`
*C2 · phrasing*
- **Form:** Frames by label: homophone substitution in set phrases.
- **Use:** allusions to poems and history; homophone wordplay in ads and online. Register boundary: ads, headlines, comedy.
- **Pitfalls:** Homophone substitutions in set phrases and ads read as typos; allusions missed. [I]
- **Teach and prove:** explanation tasks. Mastery: explains five allusions. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `building-consensus`
*C2 · phrasing*
- **Form:** Frames by label: 同意, 共识, 折中.
- **Use:** guiding a group to agreement. Register boundary: meeting style.
- **Pitfalls:** Pressing for an explicit yes where agreement is signalled indirectly; 折中 not offered. [I]
- **Teach and prove:** negotiation simulation. Mastery: reaches agreement in simulation. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `explaining-how-a-text-works`
*C2 · phrasing*
- **Form:** Frames by label: 作者用…来, 语气.
- **Use:** slant, framing, rhetoric in a text. Register boundary: analytical writing.
- **Pitfalls:** Framing and slant missed; tone words (语气) not linked to stance. [I]
- **Teach and prove:** text analysis. Mastery: identifies slant. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `fine-modification`
*C2 · phrasing*
- **Form:** Frames by label: 在一定程度上, 相对而言.
- **Use:** precise qualification of claims. Register boundary: academic and professional.
- **Pitfalls:** Qualifiers stacked; 相对而言 and 在一定程度上 used in speech where they sound stiff. [I]
- **Teach and prove:** rewriting tasks. Mastery: precise qualifications. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `genre-conventions`
*C2 · phrasing*
- **Form:** Frames by label: genre openings and closings.
- **Use:** reports, reviews, formal letters. Register boundary: genre-specific.
- **Pitfalls:** Openings and closings of the genre missing (letters, reports, reviews); register mixed. [I]
- **Teach and prove:** genre writing. Mastery: conventions met. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `managing-online-friction`
*C2 · phrasing*
- **Form:** Frames by label: de-escalation formulas; self-blame for unclear wording (没说清楚) recognised as a strategy.
- **Use:** handling misunderstandings and heated replies online. Register boundary: platform norms.
- **Pitfalls:** De-escalation done bluntly; self-blame strategy (没说清楚) not recognised as politeness. [I]
- **Teach and prove:** reply-composition tasks. Mastery: de-escalating reply judged appropriate. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `self-repair-and-restructuring`
*C2 · phrasing*
- **Form:** Frames by label: 应该说, 不对, 我是说.
- **Use:** restructuring smoothly around a difficulty. Register boundary: spoken.
- **Pitfalls:** Restarting the whole sentence instead of 应该说 or 我是说; native repair markers transferred. [I]
- **Teach and prove:** spontaneous speech tasks. Mastery: unobtrusive repairs. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `social-meaning-of-variation`
*C2 · register*
- **Form:** Frames by label: variety names (普通话, 国语, 华语).
- **Use:** what accents, varieties, script choices and code-switching signal, discussed respectfully. Register boundary: sensitive; neutral framing.
- **Pitfalls:** Varieties ranked as better or worse; 普通话, 国语 and 华语 used without their contexts; code-switching read as a lack of skill. [I]
- **Teach and prove:** discussion tasks. Mastery: explains the three names for Mandarin neutrally. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `institutional-and-diplomatic-register`
*C2 · register*
- **Form:** Frames by label: set phrases recognised.
- **Use:** official, legal, diplomatic language and set phrases. Register boundary: recognition and reading; neutral.
- **Pitfalls:** Set phrases read literally; formal words used in everyday talk. [I]
- **Teach and prove:** reading official statements. Mastery: paraphrases one in plain Chinese. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

### `cross-cultural-mediation`
*C2 · register*
- **Form:** Frames by label: softening and explaining frames.
- **Use:** mediating between Chinese speakers and others across expectations (face, directness, hospitality). Register boundary: respectful, no stereotypes.
- **Pitfalls:** Explaining face or directness as stereotypes; one culture framed as the norm. [I]
- **Teach and prove:** mediation simulation. Mastery: both sides' expectations explained. Profile: O.
- **Sources:** map row (`docs/curriculum/zh.md` [V-doc]), whose source cell reads: CEFR (shared id); situations and frames are the writer's knowledge, not checked against a corpus [I].

---

## Open questions and owner decisions

Updated by the resolver after the two AI reviews (`docs/curriculum/reviews/zh.md`).

1. **Recognition-only ids (productive = false)** (review B4). These ten zh ids are recognition
   only and need to be added to `ConceptTaxonomy.recognitionOnlyIds` (or the zh bundle's
   equivalent flag); until then the mastery rule asks them for recall and they cannot be
   mastered: `classical-chinese-recognition`, `classical-fragments-in-modern-text`,
   `connected-speech-reductions`, `erhua-recognition`, `internet-slang-recognition`,
   `regional-mandarin-recognition`, `regional-accents`, `strong-language-awareness`,
   `taiwan-and-southern-accent-recognition`, `traditional-characters-recognition`. Two are
   grammar (`classical-chinese-recognition`, `classical-fragments-in-modern-text`) and need the
   recognition-only exemption from the productive-use rule, as `ln.md` §12. The owner confirms
   the list; Swift code was not touched in this session.
2. **Frequency source change** (review B7). The frequency plan (`docs/curriculum/frequency/zh.md`) makes wordfreq `zh` blended with
   FrequencyWords `zh_cn` the interim word source and FrequencyWords `zh_cn` the interim
   character source, until the caption pool reaches 3M characters of native-made captions. The
   readiness brief (`docs/languages/zh.md` §2: pool plus WenetSpeech, OpenSubtitles
   down-weighted for unclear rights) and `docs/curriculum/README.md` ("zh from SUBTLEX-CH")
   name other sources. The owner decides; the map's character plan (step 1) now points here.
3. **`docs/curriculum/README.md`** lists zh at 232 concepts (70/52/41/30/23/16). It should read
   257 (71/64/51/32/23/16), with 221 counted for level-up. Outside this session's files.
4. **For counsel:** (a) wordfreq's jieba wordlist has unknown upstream provenance (README);
   (b) whether the SUBTLEX permission ("to distribute these wordlists in wordfreq") covers a
   re-ranked table used or shipped outside wordfreq (`frequency/zh.md`, Sources); (c) whether FrequencyWords' CC BY-SA
   content claim can be relied on given the unlicensed OpenSubtitles upstream (`frequency/zh.md`, Sources); (d) the
   "substantial portion" question shared with French. If counsel rejects wordfreq, FrequencyWords
   `zh_cn` alone is the fallback; if it rejects both, the pool alone, once large enough.
5. **WenetSpeech download terms**: the Google form at wenet.org.cn was not read; read it
   before downloading, since the form may add conditions on top of CC BY 4.0.
6. **Leipzig's Chinese corpora**: a person should open the terms page (blocked for automated
   clients) to see whether a no-share-alike written list is available.
7. **Blend weights** (0.6/0.4 spoken/written to B1) are a guess; re-tune once the pool has 3M
   characters of native-made captions (map judgement call 4).
8. **Normalisation in `docs/languages/zh.md` §E.3** (review A7): that file folds 着/著 and 台/臺
   as variants. Its owner should drop the blanket fold, rely on OpenCC's phrase conversion, and
   adopt the erhua rule of `frequency/zh.md`, Build, normalisation item 5 (哪儿 with 哪里, never with 哪).
9. **Formula boundary (ruled at review, A15/B10).** Set formulas with no subject and no open
   slot stay as labels (不客气, 改天吧, 再说吧, 不太方便, 有个问题). Clauses with a subject pronoun
   were cut to frames (没听清楚, 考虑一下, 不太 + 同意, 再 + V + 一遍); the greeting is given as
   the frame 认识 + 你/您 + 很高兴.
10. **Level sizes.** A1 is 71 and A2 is 64 after the review. If A2 is too heavy, the first to
    move to B1 are `quantifiers-and-approximation`, `ziji-and-reciprocal-pronouns` and
    `adjective-reduplication-and-degree` *(judgement)*.
11. **Removed prerequisite** (review B2): `numbers-time` no longer depends on
    `script-first-characters`. The standard says "add prerequisites"; removing one is a
    resolver judgement (the same call as `reviews/ko.md` D6), for the owner to confirm.
12. **No native-speaker review** is assumed or promised. Two AI reviewers tested the [I] claims;
    what they could not settle is listed in the review's open items: the regional kinship
    terms, the taboo list (stereotyping risk), the third-tone + neutral word list, the 差点儿没
    reading and the HSK-to-CEFR mapping.
13. **Mastery thresholds.** The profile defaults in Conventions apply wherever a block gives no count;
    per-concept thresholds are to be tuned from learner data. The F0 tone scorer, when it ships,
    adds imitation evidence to profile P (Conventions).

14. **Migration to `docs/languages/STANDARD.md`** (9 Dec 2026, session 8). The interim notes were
    split into this file (five standard fields per entry), `docs/curriculum/phonology/zh.md`
    (old §3 plus the pronunciation entries), `docs/curriculum/frequency/zh.md` (old §4) and the
    map's `## Completeness checklist` (old §1). The **Pitfalls** of the 56 vocabulary and 66
    phrasing and register entries, the **Use** of the 36 pronunciation entries and every
    **Sources** line were written at the migration and were not seen by either reviewer
    (`reviews/zh.md`, Post-review changes; map judgement call 23). They are [I].


---

## Sources

**Read or computed today (9 December 2026):**
- wordfreq README (licence, Chinese row, SUBTLEX permission, OpenSubtitles note, Oversimplified
  Chinese, sunset note, CSV question):
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- wordfreq LICENSE.txt (Apache 2.0):
  https://raw.githubusercontent.com/rspeer/wordfreq/master/LICENSE.txt [V]
- wordfreq 3.1.1 and jieba 0.42.1 from PyPI; Chinese list size, coverage, script and length
  counts, derived character coverage, HSK median ranks [V computed]
- FrequencyWords README and LICENSE; `content/2018/zh_cn/zh_cn_50k.txt` downloaded and measured:
  https://github.com/hermitdave/FrequencyWords [V, V computed]
- jieba LICENSE (MIT): https://raw.githubusercontent.com/fxsjy/jieba/master/LICENSE [V]
- spacy-pkuseg LICENSE (MIT): https://raw.githubusercontent.com/explosion/spacy-pkuseg/master/LICENSE [V]
- CC-CEDICT licence statement: https://www.mdbg.net/chinese/dictionary?page=cc-cedict [V]
- UD_Chinese-GSDSimp README metadata:
  https://raw.githubusercontent.com/UniversalDependencies/UD_Chinese-GSDSimp/master/README.md [V]
- OpenSLR SLR121 WenetSpeech: https://www.openslr.org/121/ [V]
- `hsk30` dataset: `hsk30.csv`, `hsk30-grammar.csv`, LICENSE (MIT):
  https://github.com/ivankra/hsk30 [V, V computed]
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download/Chinese (Anubis
  anti-bot challenge) [V: failure only]
- `python3 docs/curriculum/validate.py docs/curriculum/zh.md`: OK, 251 concepts after the author
  pass, 257 after the review resolution [V computed]
- Resolver, 9 December 2026: wordfreq README re-read (CSV question in full, SUBTLEX permission
  wording); `hsk30-grammar.csv` and `hsk30.csv` re-downloaded for the levels of the six concepts
  added after review [V]
- App code read for the mastery rule and recognition-only flag: `ios/Okiri/Services/MasteryRule.swift`
  (header), `ios/Okiri/Models/ConceptTaxonomy.swift` (`recognitionOnlyIds`),
  `ios/Okiri/Services/ConceptSelector.swift` (`isPrerequisiteBlocked`) [V-doc]

**Okiri documents [V-doc]:** `docs/curriculum/zh.md` (the map: character plan, reading aids,
contrast notes, grading notes, judgement calls); `docs/curriculum/can-do.md` §1–§4;
`docs/curriculum/notes/README.md`; `docs/curriculum/README.md`; `docs/languages/zh.md` §1, §2
(frequency plan), §E (engine), §4 (speech routing), §6 (sensitivity);
`docs/vocabulary-frequency-plan.md` §1; `docs/non-latin-foundation.md` §2–§4;
`docs/content-sources/by-language/asian.md` §3.

**From knowledge, not checked today [I]:** Li & Thompson (1981) *Mandarin Chinese: A Functional
Reference Grammar*; Chao (1968) *A Grammar of Spoken Chinese*; Ross & Ma, *Modern Mandarin
Chinese Grammar*; Duanmu (2007) *The Phonology of Standard Chinese*; Norman (1988) *Chinese*;
Packard (2000) *The Morphology of Chinese*; Pulleyblank (1995) *Outline of Classical Chinese
Grammar*; Xu, Y. (1999) on tone and intonation; Hanyu Pinyin (1958) and GB/T 16159; GB/T 15834.
