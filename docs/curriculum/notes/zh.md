# Chinese, Mandarin (zh): teaching notes, completeness check and frequency plan

**Status:** author draft, then resolver pass after two independent AI reviews, session 8
(languages B) of the 24-hour push, 9 December 2026. The findings and decisions are in
`docs/curriculum/reviews/zh.md`; the resolver's changes are marked "(review A*n*)" or
"(review B*n*)" where they are made.
Format: `docs/curriculum/notes/README.md` (the interim session 8 format; migration to
`docs/languages/STANDARD.md` is a later step, as that README says). AI only: written by Claude,
to be checked by two independent AI reviewers in `docs/curriculum/reviews/zh.md`. No native
speaker or Chinese-language teacher has reviewed it, and none is assumed or promised.

**Variety taught** (from the map, `docs/curriculum/zh.md`): Standard Mandarin (普通话) as
spoken in mainland China, with the spoken forms natives use from A1 (这个 said zhèige, 没
before verbs, topic-first order, A-not-A questions, spoken 得 děi and 要是). Simplified
characters taught, traditional accepted in every answer, recognised from B1 and read fluently
at C1. Hanyu Pinyin with tone marks as a reading aid that fades per character. Taiwan,
Singapore and southern Mandarin recognised from B1; regional Mandarin and other Chinese
languages recognised at C1; classical Chinese recognised at C2.

**What was verified today (9 December 2026):**
- The map validates after this session's revision: 257 concepts after the review resolution
  (251 after the author pass), "OK" from `validate.py` [V computed, `docs/curriculum/zh.md`].
- The HSK 3.0 grammar list (`hsk30-grammar.csv`, 624 rows) and word list (`hsk30.csv`, 11,092
  rows) in the MIT-licensed `hsk30` dataset, downloaded today; the HSK levels cited for the 19
  added concepts were looked up in them [V].
- The wordfreq README (licence section, the Chinese source row, the SUBTLEX permission, the
  "Oversimplified Chinese" note, the sunset note and the CSV question) and LICENSE.txt, read at
  the source; wordfreq 3.1.1 and jieba 0.42.1 installed and the Chinese list measured
  [V, V computed] (§4).
- FrequencyWords README and LICENSE read, and its `zh_cn_50k.txt` (OpenSubtitles 2018)
  downloaded and measured [V, V computed].
- jieba LICENSE (MIT), spacy-pkuseg LICENSE (MIT), the CC-CEDICT page on mdbg.net (CC BY-SA
  4.0), the UD_Chinese-GSDSimp README metadata (CC BY-SA 4.0) and the OpenSLR SLR121
  WenetSpeech page (CC BY 4.0) read at the source [V] (§4, §6).
- The Leipzig Corpora Collection Chinese download page served an Anubis anti-bot challenge, so
  Leipzig's licence is **not** verified today [V: the failure itself].
- Everything else about Chinese grammar and sound is [I] (the writer's knowledge) or [V-doc]
  (taken from a named Okiri document), and tagged so.

**The no-invented-sentences rule.** This file contains no Chinese sentences. Forms appear as
labels: particles (了, 吗), morphemes, single words in citation form (喜欢), set formulas that
natives use as fixed units (不客气), pinyin syllables and tone labels, and patterns with
placeholders (A 比 B + Adj; S 把 O V-complement). The same rule was applied to the map today:
53 example cells that were clauses or sentences were replaced by labels (map header, "Revision
(9 Dec 2026, session 8)").

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" means added to the map today. HSK levels are from
the HSK 3.0 grammar list read today [V] unless marked otherwise.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `shi-identity`, `adjective-predicates-hen` (adjectives as predicates, no 是), `you-have-and-there-is`, `zai-location`; **added: `existential-sentences`** | Zero copula before adjectives is the core A1 point; place-first existential sentences (place + V着 + N) were missing |
| G2 | Nominal marking | `measure-words-basic`, `measure-words-extended`, `er-vs-liang`, `pronouns-and-men` (们), `demonstratives-zhe-na`, `possessive-de`; **added: `bare-nouns-and-definiteness`, `quantifiers-and-approximation`** | No gender, case or articles [I]; classifiers are the measure words; number is optional (们 for people only); definiteness is word position, 这/那 and 一个 |
| G3 | Pronouns, pro-drop | `pronouns-and-men`, `demonstratives-zhe-na`, `possessive-de`, `topic-chains-and-ellipsis`, `topic-comment-fronting`; **added: `ziji-and-reciprocal-pronouns`** | Reflexive 自己 was missing; pro-drop is taught through topic chains (B2) and recognised from A1 |
| G4 | Verb agreement, person | N/A: Mandarin verbs never inflect for person, number or tense [I]; stated in `word-order-time-place-verb` | |
| G5 | Present / non-past | `word-order-time-place-verb` (unmarked verb), `progressive-zai-ne`, `frequency-adverbs` (added) | No tense; time words and aspect do the work |
| G6 | Past / perfective | `le-completed-action`, `le-change-of-state`, `guo-experience`, `shi-de-emphasis`, `aspect-in-narrative`, `a-not-a-questions` (V没V); **added at review: `already-and-just-yijing-gang`** | 了 is aspect, not tense; habitual past takes none; 已经…了 is the main "already" frame (review A1) |
| G7 | Future / intention | `want-xiang-yao`, `imminent-yao-le`, `hopes-plans-ambitions`; **added: `future-hui-and-jiang`** | 会 for prediction was only implicit in `can-hui-neng-keyi` (skill sense) |
| G8 | Aspect | `le-completed-action`, `le-change-of-state`, `guo-experience`, `progressive-zai-ne`, `zhe-durative`, `resultative-complements-basic`, `complex-directional-complements` (起来, 下去), `aspect-in-narrative`, `verb-reduplication` (delimitative); **added: `frequency-adverbs`** (habitual); **added at review: `already-and-just-yijing-gang`** (perfect-like 已经, recent past 刚) | Completive aspect is the resultative complements |
| G9 | Negation, negative pronouns, scope | `negation-bu-mei`, `modal-obligation` (别, 不用), `question-words-indefinite` (谁也不), `lian-dou-even` (一…也不), `potential-complements`; **added: `negation-scope`, `youdian-vs-yidian`** (一点儿也不) | 不都/都不 and 不太 were not a concept |
| G10 | Questions | `ma-questions`, `question-words-in-place`, `a-not-a-questions`, `ne-and-haishi-questions`, `question-words-extended`, `ba-suggestions-and-guesses` (tag-like 吧), `rhetorical-questions`, `checking-understanding` (是不是 tags) | Questions are marked by particles and question words, so there is no `question-intonation` concept; the echo rise is in `sentence-intonation-and-tones` |
| G11 | Imperatives, requests, prohibitions, hortatives | `ba-suggestions-and-guesses` (hortative 吧), `modal-obligation` (别, 不要), `verb-reduplication`, `ba-in-requests`, `polite-requests` | Bare verb imperatives need no form; softening is the hard part |
| G12 | Modality | `want-xiang-yao` (re-described at review: 不要 + N), `can-hui-neng-keyi`, `modal-obligation` (re-described at review: 该, 该…了, 不必), `potential-complements-chunks`, `potential-complements`, `hedging-and-nuance` (softening only); **added: `future-hui-and-jiang`** (likelihood); **added at review: `possibility-and-willingness`** (可能, 也许, 愿意, 敢, 需要) | Possibility was only at B2 and willingness and daring nowhere (review A3) |
| G13 | Comparison, superlative, equality | `bi-comparison` (**re-described**: 更, 还, 最, the amount after the adjective, and at review the two 得 orders), `adjective-predicates-hen` (最 at A1, review), `yue-yue`; **added: `youdian-vs-yidian`**; **added at review: `adjective-reduplication-and-degree`** (挺…的, 多么…啊) | |
| G14 | Quantity | `numbers-time`, `measure-words-basic`, `measure-words-extended`, `er-vs-liang`, `big-numbers-wan-yi`, `duration-and-frequency`; **added: `quantifiers-and-approximation`, `percent-fractions-multiples`** | |
| G15 | Space, motion, direction | `zai-location`, `directions-vocab`, `directional-complements-simple`, `complex-directional-complements`, `serial-verbs-basic`; **added: `localizers-shang-li`** (re-levelled A2 → A1 at review, B1), **`coverbs-cong-dao-li-wang`**; **added at review: `coverbs-duiyu-guanyu-anzhao`** (按照, 根据, 对…来说) | Localizers (N + 上/里) are needed by every A1 在-phrase with a common noun |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `duration-and-frequency`, `jiu-and-cai-time`, `sequence-xian-ranhou`, `you-zai-hai-again`; **added: `time-clauses-de-shihou`, `frequency-adverbs`**; **added at review: `already-and-just-yijing-gang`** (已经, 刚, 刚才), `coverbs-duiyu-guanyu-anzhao` (自从) | |
| G17 | Coordination | `he-gen-ye-dou`, `haishi-vs-huozhe`, `everyday-connectors`, `not-only-but-also`; **added at review: `yibian-and-paired-coordination`** (一边…一边, 又…又, 一会儿…一会儿; A2), **`bushi-ershi-and-ji-you`** (不是…而是, 不是…就是, 既…又; B1) | 和 joins nouns, never clauses: the core error. The HSK paired frames were missing (review A2) |
| G18 | Adverbial subordination | `because-although`, `if-then-dehua`, `conditions-zhiyao-zhiyou`, `concessive-and-unconditional`, `cause-and-consequence`; **added: `time-clauses-de-shihou`, `purpose-weile`** (re-described at review: 为 + cause); **added at review: `coverbs-duiyu-guanyu-anzhao`** (自从 clauses) | Purpose (为了) was missing |
| G19 | Relative clauses | `de-relative-clauses`, `complex-modifier-order`, `written-function-words` (所 recognised) | Prenominal, no relative pronoun |
| G20 | Complement clauses, reported speech, indirect questions | **added: `complement-clauses-and-reported-speech`**; `checking-understanding`, `relaying-detailed-arguments` | Was not covered as grammar |
| G21 | Conditionals | `if-then-dehua`, `conditions-zhiyao-zhiyou`, `concessive-and-unconditional`; **added: `counterfactual-conditionals`** | No verb form marks counterfactuals; 要不是 and 早知道 do |
| G22 | Voice and valency | `bei-passive`, `advanced-ba-bei`, `ba-construction`, `causative-rang-jiao-qing`, `causative-shi-ling`, `gei-and-double-objects`; reciprocal 互相 in **added `ziji-and-reciprocal-pronouns`** | Notional passive (no marker) in `bei-passive`; no applicative [I] |
| G23 | Mood, evidentials | N/A as morphology: no subjunctive or evidential inflection [I]. Hearsay 听说 and 据说 in the added `complement-clauses-and-reported-speech` and `news-and-formal-constructions` (据…报道); epistemic stance in `hedging-and-nuance` and the added `attitude-adverbs` | |
| G24 | Non-finite forms, serial verbs | `serial-verbs-basic`, `causative-rang-jiao-qing` (pivot), `zhe-durative` (V1着 V2), `verb-copying`, `de-relative-clauses` (的 nominalisation) | No infinitives or participles [I]; serial verbs are the key concept |
| G25 | Information structure | `topic-comment-fronting`, `shi-de-emphasis` (cleft), `lian-dou-even`, `topic-chains-and-ellipsis`, `emphatic-patterns`, `ba-construction` (object fronting); **added: `existential-sentences`, `bare-nouns-and-definiteness`** | |
| G26 | Word formation | `compound-word-logic`, `word-building`, `verb-reduplication`, `four-character-patterns`, `separable-verbs`, `loanwords-and-letter-words`, `chengyu-everyday`, `chengyu-common`; **added at review: `adjective-reduplication-and-degree`** (AA, AABB at A2), `quantifiers-and-approximation` (MW reduplication 个个, 天天) | Reduplication of verbs and adjectives at A2 (HSK level 2 [V], review A9); ABB and productive four-character frames at B2 |
| G27 | Discourse and sentence-final particles | `sentence-final-particles`, `ba-suggestions-and-guesses`, `ne-and-haishi-questions`, `spoken-fillers`, `informal-messages`; **added: `attitude-adverbs`** | Stance adverbs (居然, 果然, 难怪) carry much of what particles do in other languages |
| G28 | Ellipsis, cohesion, reference | `topic-chains-and-ellipsis`, `written-cohesion`, `complex-multi-clause-sentences`; **added: `bare-nouns-and-definiteness`** | |
| G29 | Honorific and politeness morphology | Not grammaticalised beyond 您 and a few honorific words (贵, 令, 府上) [I]: `pronouns-and-men` (您), `formal-register` (贵姓), `address-terms-zh`, `polite-requests`, `institutional-and-diplomatic-register` | |
| G30 | Literary, archaic, formal-written (recognition) | `written-function-words`, `news-and-formal-constructions`, `classical-fragments-in-modern-text`, `classical-chinese-recognition`, `literary-and-journalistic-register` | |

### Pronunciation (P), vocabulary (V), register (R), script (S)

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `script-pinyin-initials`, `script-pinyin-finals`, `sibilant-series-zh-z-j`, `aspiration-contrast-zh`, `mandarin-vowels-u-umlaut-e`, `nasal-finals-n-ng` | |
| P2 | Tone | `four-tones`, `neutral-tone`, `tone-pairs`, `neutral-tone-in-words`, `script-tone-marks` | Lexical tone; stress is secondary (`prosody-and-stress-zh`) |
| P3 | Connected speech, sandhi | `third-tone-sandhi`, `yi-bu-tone-changes`, `connected-speech-reductions`, `erhua-recognition` | |
| P4 | Intonation | `sentence-intonation-and-tones`, `prosody-and-stress-zh`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | `script-how-chinese-writing-works`, `script-pinyin-spelling-rules`, `script-polyphonic-characters`, `script-phonetic-series`, `script-reading-fluency` | Characters do not spell sound; the sound component is a partial hint only |
| P6 | Regional accents (recognition) | `taiwan-and-southern-accent-recognition` (B1), `regional-mandarin-recognition` (C1), `regional-accents` (C2) | |
| V1 | Shared vocabulary ids (`can-do.md` §2) | All shared vocabulary, phrasing and register ids are present at their default level [V computed: map compared with `can-do.md` §2 today]; `question-intonation` left out (questions are not marked by intonation, see G10) | |
| V2 | Cumulative lemma (word) target per level | Map § Vocabulary targets (600 / 1,500 / 3,000 / 5,500 / 8,500 / 11,000+ words) and § Character-frequency plan (300 / 700 / 1,200 / 1,900 / 2,800 / 3,500+ characters); rank bands in §4.5 | |
| V3 | Word formation and collocation | `compound-word-logic`, `word-building`, `separable-verbs`, `verb-noun-collocations`, `chengyu-everyday`, `chengyu-common`, `four-character-patterns` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `kinship-terms-for-strangers`, `address-terms-zh`, `food-drink-vocab`; **added: `kinship-system`, `festivals-and-zodiac-vocab`** | The map promised a B1 kinship system that did not exist |
| R1 | Address and politeness | `pronouns-and-men` (您), `address-terms-zh`, `kinship-terms-for-strangers`, `thanks-and-modest-replies`, `polite-requests`, `formal-register`, `face-and-indirect-refusal` | |
| R2 | Spoken against written, online writing | `informal-messages`, `online-comments-and-replies`, `spoken-vs-written-register`, `written-function-words`, `online-tone-and-register`, `de-de-de-in-writing` | |
| R3 | Varieties and code-switching | `taiwan-and-southern-accent-recognition` (re-described at review: English words in Mandarin speech, Cantonese and Hokkien switches recognised), `traditional-characters-recognition`, `taiwan-and-traditional-text-reading`, `regional-mandarin-recognition`, `loanwords-and-letter-words` (English letter words), `social-meaning-of-variation` (re-described at review: what code-switching signals) | Code-switching was only nominally covered (review B12) |
| R4 | Strong language and taboo | `strong-language-awareness` (C1); **added: `taboo-and-superstition-awareness`** (B1) | Taboo awareness was only at C1 |
| S1 | Script track | 17 A1 `script-` concepts and the gate `script-reading-fluency`; `script-polyphonic-characters`, `script-phonetic-series` (A2); character sets `script-first-characters`, `script-hanzi-core-100`, `script-hanzi-core-300`, `hanzi-set-a2` … `hanzi-set-c2` | Characters never "finish": a set per level |
| S2 | Typing and input | `script-pinyin-typing` (pinyin IME, nine-key and handwriting recognised), `script-handwriting-tracing` | |
| S3 | Reading aids and their fading | Map § Reading aids (pinyin ruby faded per character, per reading for polyphones; back on slip); `script-reading-fluency` is the gate; zhuyin recognised in `taiwan-and-traditional-text-reading` | |

### Chinese-specific concepts beyond the checklist

The checklist is cross-linguistic; Mandarin needs these as separate concepts, all present in
the map:
- **Tones and sandhi:** `four-tones`, `neutral-tone`, `third-tone-sandhi`, `yi-bu-tone-changes`,
  `tone-pairs`, `neutral-tone-in-words`.
- **Classifiers:** `measure-words-basic`, `measure-words-extended` (including verbal measures 次,
  遍, 下), `er-vs-liang`.
- **Verb complements**, the core of Mandarin verb phrases: `resultative-complements-basic`,
  `directional-complements-simple`, `complex-directional-complements`,
  `potential-complements-chunks`, `potential-complements`, `de-complement-manner`,
  `degree-complements`, `verb-copying`.
- **Disposal and pivot constructions:** `ba-in-requests`, `ba-construction`, `advanced-ba-bei`,
  `causative-rang-jiao-qing`.
- **Separable verbs:** `separable-verbs`.
- **Serial verbs and coverbs:** `serial-verbs-basic`, `coverbs-cong-dao-li-wang` (added),
  `gei-and-double-objects`.
- **Reduplication:** `verb-reduplication`, `four-character-patterns`.
- **Adverb-based focus:** `jiu-and-cai-time`, `lian-dou-even`, `you-zai-hai-again`,
  `attitude-adverbs` (added).
- **Four-character expressions:** `chengyu-everyday`, `chengyu-common`, `four-character-patterns`,
  `proverbs-and-references` (歇后语).
- **Two standard scripts:** `traditional-characters-recognition`,
  `taiwan-and-traditional-text-reading`.
- **Face and indirect refusal:** `face-and-indirect-refusal`, `thanks-and-modest-replies`.
- **Not applicable to Mandarin** [I]: noun classes, gender, case, verb agreement, evidential
  morphology, honorific verb morphology, ideophones as a word class (onomatopoeia exists, e.g.
  ABB adjectives and sound words, and is folded into `four-character-patterns` and
  `wordplay-and-humour`).

---
## §2 Grammar and usage notes, per concept

257 blocks, one per concept id, grouped by level then category in map order (implementation
list order within a category). Every form is a label, never a sentence. Native-language codes:
en, es, zh-Hans, hi, pt-BR, fr; zh-Hans natives do not take this course, so typical errors are
given for the other five, plus heritage learners where it matters. All content claims are [I]
unless tagged. Placeholders: S subject, V verb, O object, N noun, Adj adjective, MW measure
word, Num number, QW question word.

**Mastery profiles** (added at review, B3 and B5). The app has one mastery rule
(`ios/Okiri/Services/MasteryRule.swift` [V-doc]): correct answers on at least two different
days, both recognition and recall, plus one productive use for a grammar concept; a concept with
`productive = false` is mastered on recognition alone. Lessons and the For you feed book evidence
through the same recorder. Every block below ends with its profile; the block's own "Mastery:"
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
pronunciation card cannot score pitch yet (§3). F0-scored imitation adds evidence when the
scorer ships; it never replaces the profile P proof, so no prerequisite chain waits on it. The
ten RO ids need `ConceptTaxonomy.recognitionOnlyIds` (§5 item 1); until they are on it, the app
asks them for recall and they cannot be mastered.

### A1

#### `word-order-time-place-verb` · A1 · grammar
- **Form:** S + time + (在) place + V + O; time may also open the sentence; verbs never inflect.
- **Meaning and use:** fixed slot order: when and where come before the verb, not after it. Holds in every register.
- **Typical errors:** en, es, pt-BR, fr: time and place put at the end (SVO + adverbials transfer). hi: verb put last (SOV transfer); time-before-verb transfers positively.
- **Teach and test:** tile ordering from day one with a fixed slot frame; recognition (choose the well-formed order), recall (build from tiles), production (spoken self-description graded for slot order). Mastery: time and place before the verb in 9 of 10 free answers. Profile: G.

#### `shi-identity` · A1 · grammar
- **Form:** N 是 N; 不是; 是 never inflects.
- **Meaning and use:** identity, job, nationality, classification. Not used before adjectives (see `adjective-predicates-hen`), not for location (在).
- **Typical errors:** all groups: 是 inserted before adjectives (是 + 好); 是 used for "be in a place"; 没是 for the negative instead of 不是.
- **Teach and test:** chunk first with names and jobs, then contrast cards 是 / 在 / Adj; recognition of the right link word; production in self-introduction. Mastery: no 是 before adjectives in 10 answers. Profile: G.

#### `adjective-predicates-hen` · A1 · grammar
- **Form:** S + 很 + Adj; 太 + Adj + 了; 真, 非常; 最 + Adj (HSK 3.0 level 1 [V], review B11); 不 + Adj.
- **Meaning and use:** adjectives are verb-like predicates. A bare adjective sounds contrastive, so 很 is a near-empty default; 太…了 is excessive or exclamatory.
- **Typical errors:** en, es, pt-BR, fr, hi: 是 + Adj; 很 read as "very" and dropped where the speaker does not mean very, leaving a contrastive bare adjective.
- **Teach and test:** contrast 是 + N against 很 + Adj on the same card; recall in describing people and things. Mastery: correct link in mixed N/Adj items (8 of 10) and spontaneous 很 in description. Profile: G.

#### `negation-bu-mei` · A1 · grammar
- **Form:** 不 + V/Adj; 没 / 没有 + V; 没有 + N; 不 bú before a fourth tone (`yi-bu-tone-changes`).
- **Meaning and use:** 不 for habits, will, wishes, states and the future; 没 for what did not happen and for not having. In speech 没 alone before verbs is the norm.
- **Typical errors:** all groups: 不 for past events; 没 + V + 了 with completed-action 了 (没(有) + N + 了, "none left", is correct: change-of-state 了, `le-change-of-state`; map grading note 6); 不有 for not having. es, pt-BR, fr: one negator transferred to both functions.
- **Teach and test:** two-column sort (habit/will against did-not-happen), then mixed recognition, then answers to past/habit questions. Mastery: 9 of 10 correct in mixed past/habit items; never 不有. Profile: G.

#### `ma-questions` · A1 · grammar
- **Form:** statement + 吗; answer by repeating the verb or adjective (affirmative or 不/没 + V).
- **Meaning and use:** neutral yes/no question; no word order change. "Yes" and "no" words (是的, 对, 不) exist but repeating the verb is the default.
- **Typical errors:** en, es, fr, pt-BR: rising intonation without 吗 used as the only marker; 吗 added to question-word questions; answering 是 to every question.
- **Teach and test:** paired with `a-not-a-questions` as the two neutral types; recognition (is this a question), production of short answers by verb echo. Mastery: no 吗 with question words; verb-echo answers. Profile: G.

#### `question-words-in-place` · A1 · grammar
- **Form:** 什么, 谁, 哪, 哪儿/哪里, 几 + MW, 多少, 怎么 in the slot of the answer.
- **Meaning and use:** in-situ questions; 几 for small expected numbers, 多少 for open amounts and prices.
- **Typical errors:** en, es, pt-BR, fr: question word moved to the front; 吗 added; 几 used without a measure word.
- **Teach and test:** substitution drill: answer slot ↔ question word; recognition in listening; production in ordering and directions tasks. Mastery: question word in place, no 吗, 几 + MW. Profile: G.

#### `a-not-a-questions` · A1 · grammar
- **Form:** V不V, Adj不Adj, 有没有, 是不是; two-syllable verbs often A不AB (喜不喜欢); for past events V没V (去没去) and V(了)没有.
- **Meaning and use:** neutral question, very frequent in speech; 是不是 also works as a tag. The 没 forms ask about past events; they are standard and very common in northern speech (review A5). Recognised at A1, produced at A2 with `guo-experience` (V过没有) and `le-change-of-state`. The middle 不 is neutral (qù bu qù, `yi-bu-tone-changes`).
- **Typical errors:** all groups: 吗 added to A-not-A; V不V used for a past event where V没V or V了没有 fits; adverbs like 也 or 很 placed before an A-not-A form.
- **Teach and test:** taught as a transform of `ma-questions`; listening recognition first (fast speech blurs the middle 不), then production. Mastery: no A-not-A + 吗; no adverb + A-not-A; V没V and V(了)没有 always accepted where a past question fits (map grading note 8). Profile: G.

#### `ne-and-haishi-questions` · A1 · grammar
- **Form:** N + 呢 (and you, where is); A 还是 B (either-or question).
- **Meaning and use:** 呢 follows up on a topic or asks where something is; 还是 offers alternatives in questions only (statements use 或者, `haishi-vs-huozhe`).
- **Typical errors:** en, es, fr: 或者 in questions; 吗 added to 还是 questions.
- **Teach and test:** dialogue frames (greeting then 你呢); choice questions in ordering. Mastery: 还是 for questions in a mixed set with A2's 或者. Profile: G.

#### `pronouns-and-men` · A1 · grammar
- **Form:** 我, 你, 您, 他, 她, 它, -们; 咱们 recognised.
- **Meaning and use:** 们 only with people (and pets in speech); 您 for elders, strangers in service, customers; 他/她/它 sound the same (tā). 咱们 includes the listener (more northern).
- **Typical errors:** en, fr, es: 们 added after numbers or to non-human nouns; 您们 overused (rare in speech); written 他 for every tā in dictation.
- **Teach and test:** audio-only tasks accept 他/她/它 interchangeably (`docs/languages/zh.md` §E.3 [V-doc]); 您 tied to `address-terms-zh`. Mastery: 您 in service frames; no Num + N + 们. Profile: G.

#### `measure-words-basic` · A1 · grammar
- **Form:** Num/这/那/几 + MW + N; 个 default; 本, 杯, 张, 块, 口, 家, 位, 件.
- **Meaning and use:** obligatory between a number or demonstrative and a noun. 个 is accepted in speech for most count nouns; specific MWs signal fluency.
- **Typical errors:** en, es, pt-BR, fr, hi: MW left out (Num + N); MW used after the noun. Heritage: Cantonese MW choices (只, 部) transferred.
- **Teach and test:** each noun is taught with its MW as one unit (the tap card shows it, `docs/languages/zh.md` §E.1 [V-doc]); tile items with an empty MW slot; 个 accepted with a note where a specific MW is expected. Mastery: no missing MW in 10 counted phrases. Profile: G.

#### `er-vs-liang` · A1 · grammar
- **Form:** 两 + MW; 二 in counting, ordinals (第二), dates (二月), 十二, phone numbers; 1 said yāo in numbers read out.
- **Meaning and use:** two different words for two. 两 for quantities; 二 for the number as a numeral.
- **Typical errors:** all groups: 二个 for two of something; 两月 for February; yī read in phone numbers and room numbers where natives say yāo.
- **Teach and test:** sorting task by context (quantity / numeral); listening to phone numbers with yāo. Mastery: 两 before MWs, 二 elsewhere, in mixed items. Profile: G.

#### `demonstratives-zhe-na` · A1 · grammar
- **Form:** 这 / 那 / 哪 + (Num) + MW + N; 这儿/那儿/哪儿 (north) and 这里/那里/哪里; 这个 often said zhèige, 那个 nèige.
- **Meaning and use:** pointing and selection; 这么 and 那么 come later with `bi-comparison`. Both place-word sets are taught; the spoken zhèi/nèi readings are recognised and accepted.
- **Typical errors:** en, es, fr: MW left out (这 + N with a number); 那 for "then" confused with demonstrative 那.
- **Teach and test:** listening first (zhèige vs zhège both accepted), then production in shop frames. Mastery: 这/那 + MW in ordering tasks. Profile: G.

#### `possessive-de` · A1 · grammar
- **Form:** N/Pron + 的 + N; 的 dropped with kin and close groups (我妈妈, 我们公司); 的 before descriptions of two syllables or more.
- **Meaning and use:** possession and general linking; the bridge to `de-relative-clauses`.
- **Typical errors:** en, es, fr, pt-BR: possessor placed after the noun (transfer of "of" / de); 的 doubled; 的 kept everywhere (sounds stiff with family).
- **Teach and test:** contrast cards with and without 的; recognition in captions. Mastery: possessor before noun every time; 的 drop with kin accepted, not required. Profile: G.

#### `you-have-and-there-is` · A1 · grammar
- **Form:** S + 有 + N; place + 有 + N; 没有 (never 不有).
- **Meaning and use:** having and existence. The place-first frame is the everyday "there is"; the location of a known thing uses 在 (`zai-location`).
- **Typical errors:** all groups: 不有; 有 for location of a known item (the bank 有 where); es, pt-BR, fr: "there is" rendered with 是.
- **Teach and test:** contrast 有 (what is there) against 在 (where it is) on paired cards; picture description. Mastery: 没有 always; correct 有/在 choice in 8 of 10. Profile: G.

#### `zai-location` · A1 · grammar
- **Form:** S + 在 + place (verb); 在 + place + V (coverb).
- **Meaning and use:** where someone or something is; where an action happens, placed before the verb.
- **Typical errors:** en, es, fr, pt-BR: 在-phrase after the verb for the place of an action; 是 for location. hi: correct order transfers.
- **Teach and test:** taught with `word-order-time-place-verb`; tile items. Mastery: 在-phrase before the verb in production; with a common noun the localizer from `localizers-shang-li` (A1, taught next) is required, and A1 items with 在 + a common noun come only after it. Profile: G.

#### `localizers-shang-li` · A1 · grammar
- **Form:** N + 上 / 里 / 下 / 外 / 前 / 后; N + 旁边 / 对面 / 中间; -边 and -面 forms; place names take none.
- **Meaning and use:** a thing-noun becomes a place; required after 在 and with 有 for common nouns. HSK 3.0 level 1 方位名词 [V]; re-levelled A2 → A1 after review B1, because every 在-phrase with a common noun needs it.
- **Typical errors:** all groups: localizer left out (在 + 桌子 type); localizer added to country names; preposition-before transfer (上 placed before the noun).
- **Teach and test:** room and map pictures; tiles. Mastery: localizer present for common nouns and absent for place names in 8 of 10. Profile: G.

#### `le-completed-action` · A1 · grammar
- **Form:** V + 了 + Num/MW + O; sentence-final 了 in a few chunks (Adj + 了, weather verb + 了); negation 没 + V without 了.
- **Meaning and use:** completion of a bounded event. Not a past tense: past habits and past states take no 了.
- **Typical errors:** en, es, pt-BR, fr: 了 on every past verb and on habits; 了 kept with 没; V + 了 + bare object left hanging (needs a number, a modifier or a following clause).
- **Teach and test:** chunk first (counted objects), contrast with habit sentences that refuse 了; the full contrast is A2 (`le-change-of-state`). Mastery: no 了 with 没; counted-object pattern correct; 了 errors flagged, not failed, outside 了 tasks (map grading note 6 [V-doc]). Profile: G.

#### `want-xiang-yao` · A1 · grammar
- **Form:** 想 + V (would like; also miss + N); 要 + N/V (want, will, order); 不想 + V (not want to); 不要 + N and bare 不要 / 不要了 (declining an object); 不要 + V (don't, as a command).
- **Meaning and use:** 想 is softer; 要 is direct and also used for ordering. 不想 + V says you do not want to do something. 不要 + N, 不要 and 不要了 are the normal way to decline an object (a bag at the till), while 不想 + N usually means "not miss". 不要 + V is a prohibition as a command; after 我 it is a blunt refusal, a register point, not an error (review A4).
- **Typical errors:** all groups: 不想 + N to decline an object (heard as "I don't miss it"); 要 in polite requests where 想 is softer; a blunt 我 + 不要 + V where a softer 不想 + V fits (register note, never marked wrong).
- **Teach and test:** ordering frames (要 + item); declining at the till (不要 + N, tested again in `everyday-transactions`); wishes (想 + V). Mastery: the right negative chosen for an object, an activity and a command in mixed items (8 of 10), and one 不要 + N refusal produced in a scene. Profile: G.

#### `can-hui-neng-keyi` · A1 · grammar
- **Form:** 会 + V (learned skill), 能 + V (able in the circumstances), 可以 + V (permitted); 可以吗 as a request tag.
- **Meaning and use:** core senses only at A1; prediction 会 is A2 (`future-hui-and-jiang`). 能 and 可以 overlap in requests.
- **Typical errors:** en, es, pt-BR, fr: one "can" word for all three; 能 for language skills (会说 is the norm). hi: सकना transfer, same issue.
- **Teach and test:** three-picture sort (skill / circumstance / permission); production in classroom and shop frames. Mastery: 会 for languages and skills, 可以 for permission, in mixed items. Profile: G.

#### `serial-verbs-basic` · A1 · grammar
- **Form:** 去/来 + place + V (O); 坐/骑 + vehicle + 去/来; 用 + tool + V.
- **Meaning and use:** two verb phrases in sequence share a subject, the first giving direction, means or purpose. Placed at A1 for frequency though HSK 3.0 lists 连动句 at level 2 [V-doc: map].
- **Typical errors:** en, es, fr, pt-BR: a "to" word inserted (为了 or 去 doubled); means put after the main verb.
- **Teach and test:** tiles with the means slot before the action; production in "how do you get there". Mastery: correct order without a linking word in 8 of 10. Profile: G.

#### `he-gen-ye-dou` · A1 · grammar
- **Form:** A 和 B, A 跟 B (nouns only); 跟 + person (with); S + 也 + V; plural S + 都 + V.
- **Meaning and use:** 和 never joins clauses or verbs; 也 and 都 are adverbs and sit before the verb, never at the end.
- **Typical errors:** en, es, fr, pt-BR, hi: 和 used for "and" between clauses; 也 placed at the end ("too") or before the subject; 都 before the subject.
- **Teach and test:** error-spotting items (和 between clauses); tile placement of 也/都. Mastery: no clause-joining 和 in writing tasks; 也/都 before the verb. Profile: G.

#### `ba-suggestions-and-guesses` · A1 · grammar
- **Form:** V + 吧 (let's, softened command); statement + 吧 (checking a guess).
- **Meaning and use:** softening particle; distinct from the 把 construction despite the shared sound ba (the map id says "ba" for the particle 吧).
- **Typical errors:** all groups: 吧 confused with 吗 in guess questions (both fine but differ in expectation); 吧 overused in requests to superiors.
- **Teach and test:** listening contrast 吗 / 吧 in guesses; production of suggestions. Mastery: correct particle in 8 of 10 guess-vs-question items. Profile: G.

#### `script-first-characters` · A1 · vocabulary
- **Scope:** 一 to 十, 百, 千, 万 and a handful of pictographic characters (人, 口, 大, 小, 中), each met inside a real word or price.
- **Size and band:** about 20 characters; all in the top 300 of the character list (§4.5).
- **Each entry carries:** character, pinyin with tone, stroke count and order data, the word(s) it appears in, traditional form (identical for these).
- **Teach and test:** tracing then free writing as practice (map § Finger tracing [V-doc]), never as proof (review B2); recognition on prices and signs. Mastery: reads prices in characters and digits (recognition) and types or picks the pinyin of each character (recall), on two days. Profile: C.

#### `script-hanzi-core-100` · A1 · vocabulary
- **Scope:** characters 1–100 of Okiri's spoken character list (SUBTLEX-CH as check: about 58% of subtitle character tokens [V-doc: map, measured 8 Dec]).
- **Size and band:** 100 characters, taught in batches of 10–15 grouped by component, confusables kept apart.
- **Each entry carries:** pinyin per reading, the 1–2 carrier words, component breakdown, traditional form, stroke data, HSK 3.0 level.
- **Teach and test:** never alone: each character inside a frequent word; tracing with stroke-order quiz; recognition without pinyin. Mastery: the per-character "proved" rule (three recognitions on two days plus one production [V-doc: map § Reading aids]). Profile: C.

#### `script-hanzi-core-300` · A1 · vocabulary
- **Scope:** characters 101–300 by spoken frequency, reaching about 77% of subtitle tokens [V-doc: map].
- **Size and band:** 200 characters; 176 of the frequency top 300 overlap the HSK 3.0 level-1 set [V-doc: map].
- **Each entry carries:** as `script-hanzi-core-100`; tracing optional, one round.
- **Teach and test:** recognition and pinyin typing are the main practice; reading in captions. Mastery: proved status for 300 characters, the input to `script-reading-fluency`. Profile: C.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** the high-frequency core for people, objects and daily life, taken from the word list (§4) after closed classes (particles, pronouns, numbers, MWs) are pinned to grammar.
- **Size and band:** part of the ~600-word A1 target; word ranks 1–600 (§4.5).
- **Each entry carries:** characters, pinyin, tone, MW for nouns, traditional form, gloss, HSK level, frequency band.
- **Teach and test:** tap-to-learn in captions plus review; recognition then recall in context. Mastery: per-word spaced-review state. Profile: V.

#### `numbers-time` · A1 · vocabulary
- **Scope:** numbers to 99 and 零 (HSK 3.0 level 1 [V]), prices (块/毛 said, 元/角 written), the clock (点, 分, 半, 刻).
- **Size and band:** ~40 items; all top-1,000.
- **Each entry carries:** characters and digits, pinyin with the 一 tone changes as said, spoken/written pair where they differ.
- **Teach and test:** no prerequisite since the review (B2): the number characters come from `script-first-characters` in parallel, and digits prove the concept; listening to prices and times at speed; typing prices; big units before small ones. Mastery: 9 of 10 prices and times understood at natural speed. Profile: V.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings named by age (哥哥, 姐姐, 弟弟, 妹妹), children, spouse; the full system is B1 (`kinship-system`).
- **Size and band:** ~15 words; HSK 3.0 level 1 [V-doc: map].
- **Each entry carries:** the neutral tone on reduplicated second syllables, MW (个, 位 polite).
- **Teach and test:** family-tree card; describing one's family. Mastery: older/younger distinction made unprompted. Profile: V.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** staples, common dishes, drinks, restaurant and delivery words.
- **Size and band:** ~50 words; mostly top 2,000.
- **Each entry carries:** MW (碗, 杯, 份, 个), whether it is a menu (written) or spoken word.
- **Teach and test:** menu reading with pinyin fading; ordering tasks. Mastery: orders a meal with the right MWs. Profile: V.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, appliances, everyday objects.
- **Size and band:** ~35 words.
- **Each entry carries:** MW (张 for tables and beds, 把 for chairs, 台 for machines).
- **Teach and test:** picture labelling, then `you-have-and-there-is` descriptions. Mastery: names and counts objects in a room. Profile: V.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** 红, 黄, 蓝, 绿, 白, 黑 and others, with and without 色; 的 when modifying (红色的).
- **Size and band:** ~12 words.
- **Each entry carries:** form with 色 and without; cultural note on red and white (festive and funeral) for `festivals-and-zodiac-vocab`.
- **Teach and test:** picture matching; description. Mastery: colour as predicate (很红) and as modifier (红色的). Profile: V.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts and 疼 / 不舒服 for pain.
- **Size and band:** ~20 words.
- **Each entry carries:** MW where countable; the neutral tone in 肚子, 鼻子 (-子 suffix).
- **Teach and test:** pointing tasks; saying what hurts with 疼. Mastery: reports a symptom with body part + 疼. Profile: V.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** clothes, 穿 for worn-on-body items, 戴 for hats, glasses, watches, masks.
- **Size and band:** ~20 words.
- **Each entry carries:** MW (件 for tops, 条 for trousers and skirts, 双 for shoes), verb 穿 or 戴.
- **Teach and test:** 穿/戴 sort; shop frames. Mastery: correct verb in 9 of 10. Profile: V.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** 冷, 热, 下雨, 下雪, 刮风, 晴, 阴, temperatures in 度.
- **Size and band:** ~20 words.
- **Each entry carries:** whether it is an adjective or verb-object word (下雨 takes 了 for "it started").
- **Teach and test:** forecast cards (written 晴/阴, spoken equivalents). Mastery: reads an app forecast. Profile: V.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops, supermarket, metro, hospital, bank, toilet and their signs.
- **Size and band:** ~35 words.
- **Each entry carries:** sign form (often written-style: 出口, 入口, 洗手间), spoken form.
- **Teach and test:** sign reading without pinyin from the gate; asking where with 在哪儿. Mastery: reads ten common signs. Profile: V.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** 左, 右, 前, 后, 旁边, 对面, 一直走, 拐; position words after the noun.
- **Size and band:** ~20 words; the N + localizer pattern is the A1 concept `localizers-shang-li` (re-levelled from A2, review B1), taught right after this one.
- **Each entry carries:** short and -边/-面 forms.
- **Teach and test:** map tasks; following spoken directions. Mastery: follows a three-step direction. Profile: V.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs and workplaces.
- **Size and band:** ~25 words.
- **Each entry carries:** MW (位 polite, 个 neutral), title use (王老师, 李医生).
- **Teach and test:** self-introduction; 做什么工作 frame recognised. Mastery: states own job and asks another's. Profile: V.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** 星期/周/礼拜 + number (Sunday 天/日), months as number + 月, dates 号 (spoken) / 日 (written), year–month–day order.
- **Size and band:** ~25 items.
- **Each entry carries:** spoken and written variants; 礼拜 flagged as southern and Taiwan.
- **Teach and test:** calendar reading; date order big to small. Mastery: says and writes any date. Profile: V.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent adjectives and their opposites.
- **Size and band:** ~40 words from word ranks 1–1,000.
- **Each entry carries:** antonym pair, whether it is often doubled (`four-character-patterns` later).
- **Teach and test:** opposite pairs; predicate use with 很. Mastery: describes with 很 + Adj. Profile: V.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs including verb-object words (吃饭, 睡觉, 上班).
- **Size and band:** ~60 verbs from word ranks 1–1,000.
- **Each entry carries:** whether it is a separable verb (flag for B1 `separable-verbs`), typical complements.
- **Teach and test:** picture-verb matching; daily-routine telling. Mastery: correct generic object in verb-object words (no bare 吃 for "eat a meal"). Profile: V.

#### `script-how-chinese-writing-works` · A1 · pronunciation
- **The idea:** one character = one syllable, usually one morpheme; words of one or two characters; no spaces; characters do not spell sound, pinyin is the sound notation; simplified shown, traditional accepted.
- **Scoring:** comprehension check items only (recognition).
- **Errors to expect:** all groups expect an alphabet; heritage learners may expect traditional forms.
- **Teach and test:** one short animated explainer card and four check items. Mastery: passes the check; no further scoring. Profile: S.

#### `script-pinyin-initials` · A1 · pronunciation
- **The contrast:** 21 initials grouped by place (b p m f, d t n l, g k h, j q x, zh ch sh r, z c s); letters q, x, c, z, zh do not sound like English or Romance readings.
- **Scoring:** listen-and-choose (transcript-free); spoken items scored later by the audio scorer.
- **Errors to expect:** en: q read as k, x as ks, c as k; pt-BR: x as [ʃ] (close) and q wrong; fr: j as French j; es: j as [x].
- **Teach and test:** sound first, letter second; minimal-pair families by place (j/zh/z, q/ch/c, x/sh/s). Mastery: 9 of 10 in initial-identification items. Profile: S.

#### `script-pinyin-finals` · A1 · pronunciation
- **The contrast:** simple, compound and nasal finals; the apical -i after z c s / zh ch sh r is not the i of ni; ü and its spelling after j q x.
- **Scoring:** listen-and-choose; reading-aloud later.
- **Unexpected values (review A11):** ian/yan said [jɛn], not "yahn"; e is [ɤ] alone, [ɛ] in ie and üe, [e] in ei, [ə] in en and eng; iu, ui and un are short for iou, uei and uen and keep the hidden vowel; ong and iong have [ʊ] [I].
- **Errors to expect:** all groups: -i in zi read as [i]; yan read as "yahn" and confused with yang; liu and gui read without the hidden vowel; en: ü said as u; fr: u read as [y] everywhere.
- **Teach and test:** finals chart heard in syllables, never recited alone; minimal perception items such as yan/yang and en/eng. Mastery: 9 of 10 in final identification. Profile: S.

#### `script-tone-marks` · A1 · pronunciation
- **The contrast:** ā á ǎ à and unmarked neutral; tone numbers 1–5 accepted when typed.
- **Scoring:** tone picker on heard syllables; typed pinyin graded with tone notes (map grading note 3 [V-doc]).
- **Errors to expect:** marks read as stress accents (es, pt-BR, fr); 2 and 3 confused in perception.
- **Teach and test:** mark-to-contour matching; dictation of tones. Mastery: 85% tone identification on isolated syllables. Profile: S.

#### `script-pinyin-spelling-rules` · A1 · pronunciation
- **The rules:** y- and w- initials, ü written u after j q x y, iu/ui/un short forms, the apostrophe (Xī'ān), tone mark placement (a > o/e > the second of iu/ui).
- **Scoring:** spelling and reading items, recognition and typed.
- **Errors to expect:** liu read as li-u with full u; qu read with [u]; tone mark on the wrong vowel.
- **Teach and test:** rule cards with contrast pairs; typing. Mastery: reads and types 20 syllables with these spellings. Profile: S.

#### `script-basic-strokes` · A1 · pronunciation
- **The content:** horizontal, vertical, left-falling, right-falling, dot, rising, and the turning and hook compounds.
- **Scoring:** tracing matcher (`docs/non-latin-foundation.md` §3 [V-doc]).
- **Errors to expect:** stroke direction reversed (all groups); hooks omitted.
- **Teach and test:** tracing each stroke and its name. Mastery: tracing passes for all basic strokes. Profile: S.

#### `script-stroke-order-rules` · A1 · pronunciation
- **The rules:** top before bottom, left before right, horizontal before vertical, outside before inside, close last, centre before sides; PRC order (Make Me a Hanzi data [V-doc: map]).
- **Scoring:** stroke-order quiz in tracing mode.
- **Errors to expect:** box characters closed too early; heritage learners trained in Taiwan order differ on a few characters (accepted with a note).
- **Teach and test:** rule then three example characters per rule. Mastery: correct order on 10 unseen simple characters. Profile: S.

#### `script-components-and-radicals` · A1 · pronunciation
- **The content:** the ~50 most frequent components with meaning hints (亻, 口, 氵, 扌, 讠, 艹, 忄) and the meaning-part + sound-part principle.
- **Scoring:** component recognition and meaning-hint matching.
- **Errors to expect:** treating every component as meaningful; simplified/traditional component pairs (讠/言) unknown.
- **Teach and test:** component cards linked to the next batch of characters; tracing one round. Mastery: names the meaning hint of 30 components. Profile: S.

#### `script-confusable-characters` · A1 · pronunciation
- **The content:** look-alike sets drilled once both members are known (人/入/八, 大/太/犬, 己/已, 土/士, 日/目/白, 买/卖).
- **Scoring:** fast recognition with distractors.
- **Errors to expect:** all groups; especially in fast caption reading.
- **Teach and test:** side-by-side contrast; tracing on demand after repeated confusion (map [V-doc]). Mastery: 95% in timed recognition. Profile: S.

#### `script-words-without-spaces` · A1 · pronunciation
- **The content:** reading a line as words: two-character words, names, number + MW groups; tap-to-read shows the segmenter's boundaries.
- **Scoring:** word-boundary marking items (recognition).
- **Errors to expect:** reading character by character; splitting names.
- **Teach and test:** boundary taps on captions; chunked reading. Mastery: marks boundaries correctly in 9 of 10 lines of A1 captions. Profile: S.

#### `script-punctuation-and-layout` · A1 · pronunciation
- **The content:** full-width punctuation, 。 hollow full stop, 、 enumeration comma, 《》 title marks, “” quotes; left-to-right rows; vertical text later, recognition only.
- **Scoring:** recognition items.
- **Errors to expect:** 、 read as a comma between clauses; ASCII punctuation typed (accepted, `docs/languages/zh.md` §E.3 [V-doc]).
- **Teach and test:** one card and a matching task. Mastery: passes recognition. Profile: S.

#### `script-pinyin-typing` · A1 · pronunciation
- **The content:** toneless pinyin, choose from candidates; whole-word typing; v for ü; nine-key and handwriting input recognised.
- **Scoring:** typed answers in characters; IME slips (same sound, wrong character) get partial credit (map grading note 5 [V-doc]).
- **Errors to expect:** wrong homophone chosen (在/再, 的/得); typing character by character.
- **Teach and test:** in-app picker with known characters plus distractors, then the system keyboard from A2 [V-doc: `docs/languages/zh.md` §E.4]. Mastery: 90% correct candidate choice on A1 words. Profile: S.

#### `script-handwriting-tracing` · A1 · pronunciation
- **The content:** tracing basic strokes, main components and the first 100 characters; proportions inside the square.
- **Scoring:** Hanzi Writer quiz mode (stroke order and shape) [V-doc: map].
- **Errors to expect:** proportions (口 inside 国 too large); stroke order shortcuts.
- **Teach and test:** runs in parallel from step 7 of the script track. Mastery: tracing passes for the first 100 characters; optional beyond. Profile: S.

#### `script-reading-fluency` · A1 · pronunciation
- **The gate:** reads A1 signs, menus, short messages and captions with pinyin hidden for the 300 A1 characters.
- **Scoring:** the `gate` card of `non-latin-foundation.md` §2.4 [V-doc]: 10 known words drawn from the learner's proved A1 characters, pinyin off; meaning or pinyin choice, plus reading aloud scored by transcript (CER) where enabled.
- **Errors to expect:** confusables under time pressure; polyphones (until A2).
- **Teach and test:** checkpoint task; A1 cannot complete before it (map judgement call 1 [V-doc]). Mastery: two passes on different days, each 9 of 10 right within the zh time budget of 3 seconds per word *(judgement; tune with data)* (review B9); pinyin then hides by default for proved characters. Profile: S.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **The content:** spelling a name in pinyin letters, and the native way of disambiguating a character by its parts or a familiar word (弓长张, 木子李, 口天吴).
- **Scoring:** listening (which character is meant) and production of one's own name.
- **Errors to expect:** learners spell English letter names for pinyin; the parts formula is unknown to all groups.
- **Teach and test:** name-on-a-form tasks; three common surname formulas. Mastery: gives own name in pinyin and recognises the three formulas. Profile: S.

#### `four-tones` · A1 · pronunciation
- **The contrast:** high level, rising, low (dip only alone or phrase-final), high falling; tone changes the word (妈 麻 马 骂 as the classic set).
- **Scoring:** tone picker now; F0-based tone model per syllable later (§3); transcripts cannot score most tone errors.
- **Errors to expect:** en, es, pt-BR, fr, hi: tones flattened under sentence intonation; 2/3 confusion; 4 too short or 1 too low.
- **Teach and test:** perception first (picker), then imitation with pitch trace; tones always in words. Mastery today: 85% perception on syllables in words, and the tone number typed for heard syllables (recall), on two days; F0-scored imitation adds to this when the scorer ships (review B5). Profile: P.

#### `neutral-tone` · A1 · pronunciation
- **The contrast:** short, light syllables with pitch set by the previous tone: particles (了, 吗, 呢, 的, 吧), reduplicated kin terms, many -子 and -们 words.
- **Scoring:** perception items; audio scorer later.
- **Errors to expect:** full tone given to particles (all groups); heritage southern speakers use fewer neutral tones (accepted).
- **Teach and test:** contrast with full-tone syllables. Mastery today: the neutral syllable picked in perception and written without a tone mark (or as 5) in pinyin recall, 85% on two days; reading aloud is scored when the F0 scorer ships (review B5). Profile: P.

#### `third-tone-sandhi` · A1 · pronunciation
- **The rule:** 3 + 3 → 2 + 3; longer runs regroup by phrase; display keeps the written third tone, audio carries the change (map § Reading aids [V-doc]). A neutral syllable that comes from a third tone still raises the first syllable in doubled verbs and some listed words (想想, 等等, 走走, 小姐), while kin-term reduplications stay low (姐姐, 奶奶): kept as a word list, not a rule (review A10) [I].
- **Scoring:** today perception (which syllable rises) and recall by choosing the pinyin as said; imitation scored by the F0 scorer when it ships (§3).
- **Errors to expect:** both syllables dipped (all groups); the rise applied to kin-term reduplications; no rise in 想想-type doubled verbs.
- **Teach and test:** taught with the first greeting; pair drills; the 3 + neutral word list with `verb-reduplication`. Mastery today: the sandhi heard and chosen correctly in 10 common 3+3 words on two days; F0-scored imitation adds to this later, it does not replace it (review B5). Profile: P.

#### `yi-bu-tone-changes` · A1 · pronunciation
- **The rule:** 不 → bú before tone 4; 一 → yí before tone 4, yì before 1/2/3, yī when counting, in ordinals or final. Both are neutral inside A-not-A questions (去不去 qù bu qù), potential complements (听不懂 tīng bu dǒng, 来不及) and V一V (看一看 kàn yi kàn) (review A10). Pinyin display shows all of these as said [V-doc: map § Reading aids item 7].
- **Scoring:** perception, and recall by choosing or typing the pinyin as said; typed citation tones are accepted in non-tone tasks (map grading note 8).
- **Errors to expect:** yī everywhere; 不 always bù; a full tone on the middle 不 of A-not-A forms.
- **Teach and test:** chunks (一个, 不是, 一天, 去不去) then the rule. Mastery: the tone as said chosen correctly in 10 chunks on two days. Profile: P.

#### `sibilant-series-zh-z-j` · A1 · pronunciation
- **The contrast:** dental z c s, retroflex zh ch sh r, alveolo-palatal j q x; j q x only before i and ü.
- **Scoring:** perception minimal-pair families (zhī/zī/jī, shì/sì/xì); audio scorer later; Taiwan/southern zh→z merger accepted.
- **Errors to expect:** en: x and sh merged, q as ch; es, pt-BR, fr: three series collapse into one or two; pt-BR: x and q read as [ʃ]; [ʃ] lies between pinyin x [ɕ] and sh [ʂ], a usable start for both that needs spread lips for x and a curled-back tongue for sh, and is wrong for the affricate q (review A16); hi: retroflex stops transferred.
- **Teach and test:** tongue-position diagrams, perception, then imitation. Mastery: 85% in three-way perception. Profile: P.

#### `aspiration-contrast-zh` · A1 · pronunciation
- **The contrast:** b d g z zh j (unaspirated) against p t k c ch q (aspirated); no voicing contrast.
- **Scoring:** today perception pairs (bā/pā, dà/tà) and choosing the pinyin heard; VOT needs the audio scorer and cannot be read from transcripts.
- **Errors to expect:** en: the b/p contrast maps fairly well (word-initial English b d g are voiceless unaspirated, p t k aspirated), but learners think of it as voicing, may voice b d g between vowels, and must learn it afresh for z/c, zh/ch and j/q (review A8). es, pt-BR, fr: pinyin b d g sound like their own p t k, so they hear pinyin b as p and need a strong puff for pinyin p t k. hi: positive transfer, but voicing is added.
- **Teach and test:** paper-in-front-of-mouth demonstration as video; perception first. Mastery today: 85% in perception and pinyin choice on two days; imitation adds to it when the F0/VOT scorer ships. Profile: P.

#### `mandarin-vowels-u-umlaut-e` · A1 · pronunciation
- **The contrast:** ü (front rounded) vs u; e (back unrounded); apical vowels after z c s / zh ch sh r.
- **Scoring:** perception pairs (lǜ/lù); audio scorer later.
- **Errors to expect:** en, es, pt-BR, hi: ü said u; e said as English e or schwa; fr: positive transfer for ü but u misread.
- **Teach and test:** lip-rounding videos; families. Mastery: 85% perception on ü/u. Profile: P.

#### `nasal-finals-n-ng` · A1 · pronunciation
- **The contrast:** an/ang, en/eng, in/ing; southern in/ing merger recognised, not taught.
- **Scoring:** perception pairs (fàn/fàng); audio scorer later.
- **Errors to expect:** pt-BR, fr: vowel nasalised and the consonant dropped; es: final -n assimilated.
- **Teach and test:** pairs in words. Mastery: 80% perception (the contrast is weak in many natives' speech too). Profile: P.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting: name (family name first), nationality, job, city; nice-to-meet-you formulas.
- **Frames by label:** 叫 + name; 是 + nationality/job; 住在 + place; 认识 + 你/您 + 很高兴 or 很高兴认识 + 你/您 as a set greeting frame (ruled a formula in the review, A15/B10).
- **Register boundary:** 您 and 贵姓 for formal contexts (B1 `formal-register`); casual among peers.
- **Teach and test:** guided self-introduction recorded; recognition of others' introductions. Mastery: name, nationality or job, and city given with the right frames in a typed or spoken introduction (all 4 parts) on two days, and the greeting frame chosen in recognition (review B3). Profile: F.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** saying what one likes; 喜欢 + N/V, 不喜欢, 爱, 好吃/好看/好玩.
- **Frames by label:** 喜欢 + V-O; 好 + V (good to V) compounds.
- **Register boundary:** 爱 is strong in some contexts; 讨厌 strong dislike, use with care.
- **Teach and test:** preference surveys; reactions to feed items. Mastery: states three likes and dislikes with reasons at A2. Profile: F.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** ordering, asking prices, paying by phone (QR), the cashier's set questions (bag, receipt, membership).
- **Frames by label:** 要 + Num MW + N; 多少钱; 不要 + N and 不要了 to decline (bag, receipt; review A4); 扫码 recognised.
- **Register boundary:** service-neutral; 您 from staff.
- **Teach and test:** role-play with a simulated cashier; listening to fast service talk. Mastery: completes a purchase in simulation, including one declined offer, on two days. Profile: F.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post about what one did or liked, a reaction, a simple form with family name first.
- **Frames by label:** V 了 + O chunk; 好 + Adj; reaction emoji and 哈哈.
- **Register boundary:** informal; message style comes at A2 (`informal-messages`).
- **Teach and test:** guided post composer with tiles, then typed with the pinyin IME (`script-pinyin-typing` is a prerequisite since the review, B14). Mastery: a two-line post with one 了 chunk, built from tiles or typed, on two days. Profile: F.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price, place or name from a sign, message or person.
- **Frames by label:** 他说 + content (simple); numbers and times.
- **Register boundary:** neutral.
- **Teach and test:** mediation item: read a sign, tell a partner (typed or spoken). Mastery: correct information passed in 4 of 5. Profile: F.

#### `greetings-politeness` · A1 · register
- **Situation:** hello, goodbye, thanks, apologies; greetings by situation-question (吃了吗 type formulas recognised).
- **Frames by label:** 你好, 您好, 谢谢, 对不起, 不好意思, 再见, 拜拜.
- **Register boundary:** 你好 is less used among friends than learners think; 不好意思 is the everyday light apology.
- **Teach and test:** situational recognition; production in role-play. Mastery: chooses 不好意思 vs 对不起 appropriately in 4 of 5. Profile: F.

#### `address-terms-zh` · A1 · register
- **Situation:** family name + title (王老师), 您 for elders and in service, 师傅 for drivers and tradespeople; full names among peers.
- **Frames by label:** surname + 老师/医生/经理; 师傅.
- **Register boundary:** given name alone is intimate; 同志 dated; 小姐 avoided (A2 note).
- **Teach and test:** picture-to-address matching. Mastery: right address term in 4 of 5. Profile: F.

#### `thanks-and-modest-replies` · A1 · register
- **Situation:** replying to thanks and praise.
- **Frames by label:** 不客气, 没事, 不用谢; 过奖了; 哪里 recognised as dated.
- **Register boundary:** close friends thank each other less (over-thanking reads as distant).
- **Teach and test:** reply choice items. Mastery: deflects praise rather than accepting it in role-play. Profile: F.

### A2

#### `le-change-of-state` · A2 · grammar
- **Form:** sentence-final 了 (new situation); V 了 + duration + 了 (up to now and continuing); 不 + V + 了 (not any more).
- **Meaning and use:** 了2 marks a change relevant now; with 了1 it gives "have been V-ing for". The A1/A2 contrast is the hardest 了 point.
- **Typical errors:** en, es, pt-BR, fr: final 了 read as past; the double-了 duration frame misread as finished; 不…了 not recognised as "no longer".
- **Teach and test:** timeline visuals contrasting 了1, 了2 and both; listening first. Mastery: meaning chosen correctly in 8 of 10 mixed 了 items; production in duration answers. Profile: G.

#### `guo-experience` · A2 · grammar
- **Form:** V + 过; 没 + V + 过; 过 + Num 次.
- **Meaning and use:** life experience (have ever); also completion with 过 as a complement in a few verbs (recognised).
- **Typical errors:** all groups: 了 for experience; 不 + V 过.
- **Teach and test:** "have you ever" surveys with A-not-A (V 过没有). Mastery: 没…过 in negatives every time. Profile: G.

#### `progressive-zai-ne` · A2 · grammar
- **Form:** (正)在 + V (O) (+ 呢); V + 着 + 呢 (state, recognised).
- **Meaning and use:** action in progress; often just 呢 in speech. Not used with stative verbs (知道, 是).
- **Typical errors:** en, es, pt-BR, fr: progressive with stative verbs (transfer of -ing / estar + -ndo); 在 placed after the verb.
- **Teach and test:** picture description "what are they doing"; recognised in A1 captions already. Mastery: no progressive with statives in 10 items. Profile: G.

#### `zhe-durative` · A2 · grammar
- **Form:** V + 着 (lasting state); V1 着 + V2 (manner while doing).
- **Meaning and use:** resultant state (open, sitting, wearing); accompanying manner. Distinct from progressive 在.
- **Typical errors:** all groups: 着 used for ongoing actions in place of 在; 着 with 了 together.
- **Teach and test:** picture pairs (door being opened / door open); existential use comes at B1 (`existential-sentences`). Mastery: 8 of 10 in 在/着 choice. Profile: G.

#### `de-complement-manner` · A2 · grammar
- **Form:** V + 得 + (很) Adj; (V) O + V 得 + Adj or O fronted.
- **Meaning and use:** how well or how an action is (habitually or on an occasion) done; compliments on language skill use it constantly.
- **Typical errors:** all groups: adverb before the verb (manner adverb transfer); V + O + 得 without copying the verb.
- **Teach and test:** compliment and evaluation tasks; verb-copy pattern drilled with `verb-copying` (B1). Mastery: 得 complement in evaluations, verb copied or object fronted. Profile: G.

#### `resultative-complements-basic` · A2 · grammar
- **Form:** V + 完 / 懂 / 好 / 到 / 见 / 错 / 清楚 / 干净; 没 + V-result.
- **Meaning and use:** attained result; separates trying (看) from succeeding (看见, 看懂). Completive aspect in Mandarin.
- **Typical errors:** all groups: result left out (看 for 看见); 不 + V-result for the past.
- **Teach and test:** paired cards try/succeed; listening. Mastery: correct result complement in 8 of 10 cloze items. Profile: G.

#### `directional-complements-simple` · A2 · grammar
- **Form:** V + 来 / 去; V + 上 / 下 / 进 / 出 / 回 / 过 / 起; object of place before 来/去.
- **Meaning and use:** direction relative to the speaker; place object goes between verb and 来/去.
- **Typical errors:** all groups: place object after 来/去; 来/去 chosen by the mover's view, not the speaker's.
- **Teach and test:** animation items (towards/away); tiles. Mastery: correct 来/去 and object position in 8 of 10. Profile: G.

#### `potential-complements-chunks` · A2 · grammar
- **Form:** 听不懂, 看不见, 来不及, 买不到, 找不到, 吃不了 as chunks.
- **Meaning and use:** cannot (because of the result not being reachable); natives use these where English uses "can't"; 不能 + V sounds like not allowed.
- **Typical errors:** all groups: 不能听懂 for 听不懂.
- **Teach and test:** chunk cards with situations; the productive pattern at B1 (`potential-complements`). Mastery: chunk chosen over 不能 in 4 of 5 situations. Profile: G.

#### `bi-comparison` · A2 · grammar
- **Form:** A 比 B + Adj (+ 一点儿 / 多了 / 得多 / Num); 更, 还 before Adj; 最 + Adj; A 没有 B (那么) + Adj; A 跟 B 一样 (+ Adj); with a 得 complement A 比 B + V 得 + Adj or A + V 得比 B + Adj (HSK 3.0 level 3 比较句4 [V], review A13).
- **Meaning and use:** comparison, superlative and equality (re-described today). 很 and 非常 never appear in 比 sentences.
- **Typical errors:** all groups: 很 inside 比 sentences; 不比 used for "less than" (it means "not more than"); amount placed before the adjective.
- **Teach and test:** picture comparisons with numbers; error spotting with 很. Mastery: no 很 in 比 sentences; 没有 for "not as" in production. Profile: G.

#### `shi-de-emphasis` · A2 · grammar
- **Form:** (是) + time / place / means / agent + V + 的 (+ O); 是 often dropped.
- **Meaning and use:** for known past events, focusing on the circumstance; the everyday "when/how did you come" frame.
- **Typical errors:** en, es, fr, pt-BR: 了 used instead; 是…的 for future events.
- **Teach and test:** question–answer frames about arrival and origin. Mastery: 是…的 in answers about circumstances of past events. Profile: G.

#### `verb-reduplication` · A2 · grammar
- **Form:** VV, V一V (one-syllable), ABAB (two-syllable); V 了 V for past.
- **Meaning and use:** a quick try, a casual or softened request; never with progressive or result complements.
- **Typical errors:** AABB used for verbs (that is the adjective pattern, `adjective-reduplication-and-degree`); reduplicated verbs with 在; no rise on the first syllable of 想想-type third-tone verbs (`third-tone-sandhi`).
- **Teach and test:** request softening contrast; feed chunks. Mastery: right pattern by syllable count. Profile: G.

#### `duration-and-frequency` · A2 · grammar
- **Form:** V + (了) + duration / Num 次 / 遍 / 下; pronoun objects before the count, noun objects after.
- **Meaning and use:** how long and how many times, after the verb.
- **Typical errors:** en, es, fr, pt-BR, hi: duration before the verb (transfer of time-adverbial position); 次 placed before the verb.
- **Teach and test:** contrast cards: point in time before the verb, duration after. Mastery: 8 of 10 in placement items. Profile: G.

#### `imminent-yao-le` · A2 · grammar
- **Form:** 要 + V + 了; 快 + V + 了; 快要…了; 就要…了 with a time word.
- **Meaning and use:** about to happen; 快…了 cannot take a specific time word, 就要…了 can.
- **Typical errors:** 了 left out (all groups); 快…了 with a clock time.
- **Teach and test:** announcements and countdowns. Mastery: correct frame with and without a time word. Profile: G.

#### `jiu-and-cai-time` · A2 · grammar
- **Form:** time + 就 + V + 了 (earlier, easier than expected); time + 才 + V (later, harder; no 了).
- **Meaning and use:** the speaker's evaluation of timing; very frequent.
- **Typical errors:** 了 added after 才; 就/才 meaning missed in listening.
- **Teach and test:** paired timelines with expectation marked. Mastery: 8 of 10 in interpretation items; no 才…了. Profile: G.

#### `because-although` · A2 · grammar
- **Form:** 因为…, 所以…; 虽然…, 但是/可是…; 不过 softer but; often only one half kept in speech.
- **Meaning and use:** cause and concession; paired connectors are standard in writing.
- **Typical errors:** es, pt-BR, fr: 但是 dropped after 虽然 in writing (transfer of aunque); 因为 clause placed second without 是因为.
- **Teach and test:** sentence-combining tiles; listening for halves. Mastery: correct pairing in writing tasks. Profile: G.

#### `if-then-dehua` · A2 · grammar
- **Form:** 如果 / 要是 … (的话), (S) 就 …; 的话 alone also marks the condition.
- **Meaning and use:** real conditions; 要是 is spoken, 如果 neutral; 就 goes after the second subject.
- **Typical errors:** 就 placed before the subject; condition placed after the main clause.
- **Teach and test:** planning tasks; tiles. Mastery: condition first, 就 after the subject. Profile: G.

#### `sequence-xian-ranhou` · A2 · grammar
- **Form:** 先 V1, 再 / 然后 V2; V1 以后, V2.
- **Meaning and use:** ordering steps (recipes, directions, plans); 再 here means "then" for future sequence.
- **Typical errors:** 又 used for future "then"; 然后 overused as a filler (natural in speech, see `everyday-connectors`).
- **Teach and test:** recipe and route instructions. Mastery: 先…再 in a three-step instruction. Profile: G.

#### `haishi-vs-huozhe` · A2 · grammar
- **Form:** A 或者 B (statement); A 还是 B (question; also "had better" 还是 recognised).
- **Meaning and use:** or in statements against or in questions.
- **Typical errors:** all groups: one "or" word for both.
- **Teach and test:** sort task. Mastery: 9 of 10. Profile: G.

#### `de-relative-clauses` · A2 · grammar
- **Form:** [clause] + 的 + N; Adj/V + 的 with the noun dropped.
- **Meaning and use:** all relative clauses go before the noun; no relative pronoun.
- **Typical errors:** en, es, pt-BR, fr: clause after the noun; a relative pronoun invented (那个 used as "that"). hi: prenominal participles transfer partly.
- **Teach and test:** build-the-noun-phrase tiles; picture identification by description. Mastery: prenominal order in production. Profile: G.

#### `gei-and-double-objects` · A2 · grammar
- **Form:** 给 + person + thing (verb); 给 + person + V (for/to someone); V + 给 + person.
- **Meaning and use:** giving and benefactive marking; 打电话 takes 给 + person before the verb.
- **Typical errors:** en: person put after the verb with "to" (打电话给 is acceptable in some regions, recognised); thing before person.
- **Teach and test:** gift and phone frames. Mastery: correct order in 8 of 10. Profile: G.

#### `modal-obligation` · A2 · grammar
- **Form:** 应该 / 该, 得 děi (spoken), 要, 必须 + V; 该…了 (it's time to); 不用 (needn't) and written 不必 (recognised); 别 / 不要 (don't).
- **Meaning and use:** obligation and advice; 该…了 is the everyday "time to" frame (HSK 3.0 level 2 该, 应该, 该……了 [V], review A3). The negative of 必须/得 is 不用 or 不必, not 不必须.
- **Typical errors:** all groups: 不必须 or 不得 for "don't have to"; 得 read dé; 该…了 read as a past event.
- **Teach and test:** advice and rules tasks; 该…了 with time cues. Mastery: 不用 (or 不必) as the negative of obligation in 9 of 10, and 该…了 produced once. Profile: G.

#### `topic-comment-fronting` · A2 · grammar
- **Form:** topic, S + V (labels); object fronted as topic; 主谓谓语句 recognised.
- **Meaning and use:** what the sentence is about comes first; constant in speech.
- **Typical errors:** learners avoid it (sounds unnatural but is not wrong); en speakers read the fronted object as subject.
- **Teach and test:** listening comprehension of fronted objects; optional production. Mastery: correct interpretation of 8 of 10 fronted-object captions. Profile: G.

#### `ba-in-requests` · A2 · grammar
- **Form:** 把 + O + V + complement as request chunks (put down, close, give me, turn off).
- **Meaning and use:** disposal on a definite object; productive only at B1 (`ba-construction`).
- **Typical errors:** bare verb after 把 (no complement); 把 with an indefinite object.
- **Teach and test:** request chunks in home and office frames. Mastery: the chunks used in role-play. Profile: G.

#### `sentence-final-particles` · A2 · grammar
- **Form:** 啊 and its sound-linked forms 呀/哪/哇, 嘛, 啦, 哦/噢; produced: 啊, 吧; others recognised.
- **Meaning and use:** liveliness, softening, obviousness (嘛), confirmation (哦). Tone and attitude carriers; the wrong one changes the mood.
- **Typical errors:** overuse of 啊 sounds childish; 嘛 read as 吗 (it is not a question).
- **Teach and test:** listening to attitude contrasts on the same base; recognition. Mastery: attitude identified in 8 of 10. Profile: G.

#### `measure-words-extended` · A2 · grammar
- **Form:** 条, 件, 只, 双, 层, 种; verbal measures 次, 遍, 下.
- **Meaning and use:** shape and kind classes (条 long and thin, 张 flat); 遍 for doing something through from start to end.
- **Typical errors:** 个 used everywhere (accepted with note); 次/遍 confused.
- **Teach and test:** shape-sort tasks; MW shown on every noun tap. Mastery: specific MW in 7 of 10 frequent nouns. Profile: G.

#### `question-words-extended` · A2 · grammar
- **Form:** 为什么, 怎么样, 多久, 什么时候, 怎么 (how / how come), 怎么了, 多 + Adj (多大, 多远).
- **Meaning and use:** 怎么 + V asks how; 怎么 + negative or unexpected asks how come; 怎么了 asks what happened.
- **Typical errors:** 怎么样 used for "how to do"; 多久 vs 什么时候 confused.
- **Teach and test:** interview tasks. Mastery: right question word in 8 of 10. Profile: G.

#### `ziji-and-reciprocal-pronouns` · A2 · grammar
- **Form:** 自己; Pron + 自己 (emphatic); 大家; 别人; 互相 + V.
- **Meaning and use:** reflexive and emphatic self; everyone; others; each other. 自己 can refer back to a distant subject (long-distance binding), recognised at B2 [I]. HSK 3.0 level 2 (自己, 大家, 别人) and level 3 (互相) [V].
- **Typical errors:** en: "myself" rendered as 我 alone; 互相 placed after the verb; 每个人 for 大家 in addresses to a group.
- **Teach and test:** picture items (self vs other); group-chat frames with 大家. Mastery: 自己 and 互相 in production. Profile: G.

#### `future-hui-and-jiang` · A2 · grammar
- **Form:** 会 + V (will probably), 不会 + V; 要 + V and 打算 + V (plans); 将 / 将要 recognised in writing.
- **Meaning and use:** no future tense; time words carry future. 会 is prediction (weather, outcomes), distinct from 会 as learned skill. 将 is HSK 3.0 level 5 (time adverb) [V].
- **Typical errors:** en: 会 used for every "will", including plans (要 is more natural); 将 used in speech (sounds like news).
- **Teach and test:** forecasts and plans sort; recognition of 将 in headlines. Mastery: 会 for prediction and 要/打算 for plan in mixed items. Profile: G.

#### `frequency-adverbs` · A2 · grammar
- **Form:** 常常, 经常, 总是, 老是 (spoken, often complaining), 有时候, 一直, 从来不 + V, 从来没 + V 过.
- **Meaning and use:** habitual aspect and frequency, before the verb; habits take no 了. HSK 3.0 levels 1–3 [V].
- **Typical errors:** adverb placed at the end or before the subject (es, fr, pt-BR); 从来不 vs 从来没 (+ 过) confused; 了 added to habits.
- **Teach and test:** routine surveys; 从来 pair contrast. Mastery: adverb before the verb; correct 从来 pairing. Profile: G.

#### `coverbs-cong-dao-li-wang` · A2 · grammar
- **Form:** 从 + place/time; 到 + place/time; 离 + place + 远/近; 往 / 向 + direction + V; 对 + person.
- **Meaning and use:** prepositions that come from verbs, before the main verb; 离 states distance between two points (not "from" in movement). HSK 3.0 level 1 (从) and 2 (往, 向, 离) [V].
- **Typical errors:** en, es, fr: 从 used for distance; coverb phrase after the verb; 到 omitted in 从…到.
- **Teach and test:** route and commute tasks; the B1 set (对…来说, 关于, 按照, 自从) is `coverbs-duiyu-guanyu-anzhao`. Mastery: 离 for distance, 从 for starting point, in mixed items. Profile: G.

#### `time-clauses-de-shihou` · A2 · grammar
- **Form:** [clause] 的时候; [clause] 以前 / 以后; 一 + V1, 就 + V2.
- **Meaning and use:** when, before, after, as soon as; the time clause always comes first. HSK 3.0 level 2 (以前/以后, 一…就) [V].
- **Typical errors:** en, es, fr, pt-BR: "when" word at the start (transfer: 当 is written and still needs 的时候); 以前 put before the clause.
- **Teach and test:** life-story tiles; listening. Mastery: clause-final 的时候/以前/以后 in production. Profile: G.

#### `quantifiers-and-approximation` · A2 · grammar
- **Form:** 一些, 有的, 每 + MW + (N) + 都, 所有, 几 + MW; Num + 多, Num + 左右, 大概 + Num, 两三 + MW; MW + MW (个个, 天天) for every one.
- **Meaning and use:** some, every, all, a few; approximate numbers. HSK 3.0 level 2–3 概数表示法 and 每, level 3 量词重叠 [V]. 多 after a round number comes before the MW (二十多个); after a single digit with a measurable MW it comes after the MW (一个多月, 三斤多) [I].
- **Typical errors:** 都 missing after 每; 多 on the wrong side of the MW (the round-number and single-digit rules above, review A12); a doubled MW followed by 都 missing; 一些 with a number.
- **Teach and test:** survey and price estimates. Mastery: 每…都 in production; approximations understood in listening. Profile: G.

#### `youdian-vs-yidian` · A2 · grammar
- **Form:** 有(一)点儿 + Adj; Adj + 一点儿; 一点儿也不 + Adj/V.
- **Meaning and use:** 有点儿 before = a bit too (usually negative judgement); 一点儿 after = a bit more (comparing, requesting); 一点儿也不 = not at all (HSK 3.0 level 3 [V]).
- **Typical errors:** all groups: 一点儿 + Adj before the adjective; 有点儿 with positive meanings.
- **Teach and test:** complaint vs request contrast cards. Mastery: 9 of 10 in mixed items. Profile: G.

#### `already-and-just-yijing-gang` · A2 · grammar
- **Form:** 已经 + V/Adj + 了; 刚 / 刚刚 + V (no 了 needed); 刚才 (time word, before or after the subject, also 刚才的 + N); 都…了 (recognised).
- **Meaning and use:** 已经…了 marks something as already the case and is the usual partner of sentence-final 了; 刚 is an adverb for "just" and sits right before the verb; 刚才 is a time noun for "a moment ago" and can open the sentence; 都…了 adds surprise or impatience. HSK 3.0 level 2 (时间副词 刚, 刚刚, 已经; words 已经, 刚, 刚才), 都……了 level 3 [V] (review A1).
- **Typical errors:** all groups: 刚 placed before the subject like 刚才; 已经 without the final 了; 刚才 for an action just finished and still relevant where 刚 fits. en, es, fr, pt-BR: 已经 put at the end ("already" transfer).
- **Teach and test:** after `le-change-of-state` and `jiu-and-cai-time`; timeline cards contrasting 刚 and 刚才; tile placement of 刚. Mastery: 已经…了 produced, and 刚 against 刚才 placed correctly in 8 of 10. Profile: G.

#### `yibian-and-paired-coordination` · A2 · grammar
- **Form:** 一边 + V1, 一边 + V2 (spoken 边 V1 边 V2); 又 + Adj/V + 又 + Adj/V; 一会儿 + V/Adj, 一会儿 + V/Adj.
- **Meaning and use:** two actions by one subject at the same time (the usual A1–A2 frame; V1 着 V2 in `zhe-durative` gives the manner); two qualities at once (又…又, usually both good or both bad [I]); alternating states (一会儿…一会儿). HSK 3.0: 一边…一边 level 1, 又…又 level 2 and 3, 一会儿…一会儿 level 3 [V] (review A2).
- **Typical errors:** 和 used to join the two verbs (`he-gen-ye-dou`); 一边…一边 with two different subjects; 又…又 joining a good and a bad quality.
- **Teach and test:** picture pairs (two actions at once); describing people and food. Mastery: 一边…一边 and 又…又 produced, 一会儿…一会儿 recognised, in 8 of 10 items. Profile: G.

#### `possibility-and-willingness` · A2 · grammar
- **Form:** 可能 + V, or 可能 opening the clause; 也许; 愿意 + V; 敢 + V; 需要 + V/N; negatives 不可能, 不愿意, 不敢, 不需要 (不一定 is B1 `negation-scope`).
- **Meaning and use:** possibility (可能 neutral, 也许 softer), willingness, daring and need: the G12 modals not in `can-hui-neng-keyi` or `modal-obligation`. HSK 3.0 level 2 (可能, 愿意, 也许) and level 3 (敢, 需要) [V] (review A3). Softening a claim with 可能 or 也许 stays B2 (`hedging-and-nuance`).
- **Typical errors:** 会 used for "might" where 可能 is meant (`future-hui-and-jiang`); 不可能 read as "maybe not" (it means "impossible"); 需要 where obligation 得 děi fits.
- **Teach and test:** probability scales; willingness and dare questions in scenes. Mastery: 可能 against 不可能, and 愿意, 敢 and 需要, chosen correctly in 8 of 10, and one produced in a scene. Profile: G.

#### `adjective-reduplication-and-degree` · A2 · grammar
- **Form:** AA (+ 的 or 地: 慢慢, 好好), AABB (+ 的: 干干净净), often with -儿 in northern speech; 挺 + Adj + 的; 多(么) + Adj + 啊.
- **Meaning and use:** doubled adjectives are vivid and never take 很 or 不; AA + 地 before a verb is common in requests (慢慢 + V). 挺…的 is the everyday "quite", softer than 很; 多(么)…啊 is the exclamation frame. HSK 3.0 level 2 (形容词重叠 AA, AABB; 多么, 挺), exclamatives level 1 [V] (review A9). The productive four-character frames stay at B2 (`four-character-patterns`).
- **Typical errors:** 很 + AABB; 不 + AA; doubling adjectives that refuse it; AABB used for verbs (`verb-reduplication`); 挺 without 的 (accepted, sounds clipped).
- **Teach and test:** describing rooms and people; requests with 慢慢. Mastery: no 很 with doubled adjectives in 8 of 10, and 挺…的 produced once. Profile: G.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discounts (打折 counted in tenths: 八折 = 20% off), bargaining at markets, mobile payment, delivery, returns.
- **Size and band:** ~60 words, word ranks to ~1,500.
- **Each entry carries:** spoken/written pair (块/元), MW, app-screen forms.
- **Teach and test:** app-screen reading; bargaining role-play. Mastery: reads a discount label correctly (the 折 trap). Profile: V.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** high-speed rail, metro, ride-hailing, tickets, ID checks, platforms, delays.
- **Size and band:** ~60 words.
- **Each entry carries:** sign form, MW (趟, 班, 辆), verb (坐, 打车, 换乘).
- **Teach and test:** station announcements; ticket screens. Mastery: follows a platform announcement. Profile: V.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, pharmacy, hospital departments, registering (挂号).
- **Size and band:** ~50 words.
- **Each entry carries:** colloquial and medical pairs where they differ.
- **Teach and test:** symptom description; pharmacy role-play. Mastery: describes two symptoms and duration. Profile: V.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** getting up, commuting, meals, work, sleep; verb-object routine verbs.
- **Size and band:** ~50 words.
- **Each entry carries:** separable-verb flag; typical time words.
- **Teach and test:** routine narration with `frequency-adverbs`. Mastery: a five-step routine. Profile: V.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, sports (打/踢 verbs), karaoke, games, films, streaming.
- **Size and band:** ~60 words.
- **Each entry carries:** the verb that goes with each sport or activity (打篮球, 踢足球, 唱K).
- **Teach and test:** verb–activity matching. Mastery: correct verb in 8 of 10. Profile: V.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character adjectives.
- **Size and band:** ~50 words.
- **Each entry carries:** sensitivity flag (weight and looks comments are common small talk in China but can offend learners' own norms; see `taboo-and-superstition-awareness`).
- **Teach and test:** description of pictures and characters. Mastery: four-feature description. Profile: V.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotion words; 觉得 for opinions.
- **Size and band:** ~40 words.
- **Each entry carries:** whether it is an adjective (高兴) or a verb (担心) and its degree adverb options.
- **Teach and test:** reaction tasks to clips. Mastery: names own feelings with degree. Profile: V.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** landscape, plants, common animals; zodiac animals linked to `festivals-and-zodiac-vocab`.
- **Size and band:** ~50 words.
- **Each entry carries:** MW (只, 条, 头, 匹, 棵).
- **Teach and test:** picture labelling. Mastery: animals with correct MW. Profile: V.

#### `hanzi-set-a2` · A2 · vocabulary
- **Scope:** characters 301–700 by spoken frequency, always inside known words; about 90% of subtitle tokens cumulative [V-doc: map].
- **Size and band:** 400 characters.
- **Each entry carries:** as A1 sets; polyphone readings flagged.
- **Teach and test:** recognition and typing; pinyin fades per character. Mastery: proved status for 700 characters. Profile: C.

#### `big-numbers-wan-yi` · A2 · vocabulary
- **Scope:** 万 and 亿 counting; reading large numbers in prices, salaries, populations, view counts (1.2万 on screens).
- **Size and band:** ~10 items.
- **Each entry carries:** digit grouping by four (Chinese) against three (English); 零 for internal zeros (一百零五, 两千零一); 两百 or 二百, and 两 usual before 千 and 万 (review A12) [I].
- **Teach and test:** conversion items between digit strings and spoken forms. Mastery: 9 of 10 conversions. Profile: V.

#### `compound-word-logic` · A2 · vocabulary
- **Scope:** how two known characters make a word; guessing strategy for new words.
- **Size and band:** a skill concept applied to the A2–C2 word stream.
- **Each entry carries:** component-morpheme glosses on tap.
- **Teach and test:** guess-the-meaning items with known parts; warnings for opaque compounds. Mastery: correct guess in 7 of 10 transparent compounds. Profile: V.

#### `loanwords-and-letter-words` · A2 · vocabulary
- **Scope:** sound loans (咖啡, 沙发), and Latin-letter words natives type and say (WiFi, App, K歌, PPT).
- **Size and band:** ~40 items.
- **Each entry carries:** how natives pronounce the letters; whether a Chinese alternative exists.
- **Teach and test:** listening (letter words in Mandarin pronunciation). Mastery: recognises 20 in speech. Profile: V.

#### `festivals-and-zodiac-vocab` · A2 · vocabulary
- **Scope:** lunar calendar, Spring Festival, red envelopes, reunion dinner, Mid-Autumn, Dragon Boat, Qingming, the twelve zodiac animals and birth-year talk. HSK 3.0: 春节 level 2, 红包 level 4, 中秋节 level 5 [V].
- **Size and band:** ~40 words; several rank low in general lists but high in season, so pulled forward thematically (§4.5).
- **Each entry carries:** festival date in the lunar calendar, associated food and customs, greetings formulas.
- **Teach and test:** seasonal feed cards; matching customs to festivals. Mastery: names the main festivals and one custom each. Profile: V.

#### `tone-pairs` · A2 · pronunciation
- **The contrast:** the 20 two-syllable tone combinations practised as units (with 3+3 sandhi).
- **Scoring:** perception (which pair); production by audio tone scorer later; transcripts cannot score it.
- **Errors to expect:** second syllable flattened; 2+3 vs 3+3 confusion; 4+4 with no fall on the first.
- **Teach and test:** pair families with frequent words as anchors. Mastery today: 80% pair perception and the tone numbers typed for heard pairs, on two days; production by the F0 scorer later. Profile: P.

#### `neutral-tone-in-words` · A2 · pronunciation
- **The contrast:** words whose meaning depends on the neutral second syllable (东西 dōngxi thing vs dōngxī east-west) and common neutral-tone words.
- **Scoring:** perception and meaning choice.
- **Errors to expect:** full tones everywhere; heritage southern speakers fewer neutral tones (accepted).
- **Teach and test:** contrast pairs. Mastery: 4 of 5 pairs. Profile: P.

#### `script-polyphonic-characters` · A2 · pronunciation
- **The content:** frequent characters with several readings, taught word by word (了 le/liǎo, 行 xíng/háng, 长 cháng/zhǎng, 还 hái/huán, 得 de/dé/děi).
- **Scoring:** reading-aloud and pinyin-choice items; fade per reading.
- **Errors to expect:** one reading for all words.
- **Teach and test:** never as lists; via words. Pinyin from pypinyin and g2pW, never the LLM [V-doc: `docs/languages/zh.md` §E.2]. Mastery: right reading in 8 of 10 frequent words. Profile: S.

#### `script-phonetic-series` · A2 · pronunciation
- **The content:** families sharing a sound component (青 清 请 情 晴; 马 妈 吗 骂); the hint is often approximate.
- **Scoring:** recognition and guess items.
- **Errors to expect:** overgeneralising the hint (tone and initial often differ).
- **Teach and test:** family cards after the members are known. Mastery: uses series to guess reading in 6 of 10. Profile: S.

#### `erhua-recognition` · A2 · pronunciation
- **The content:** r-colouring of finals; the few standard erhua words taught both ways (哪儿/哪里, 一点儿/一点); heavy Beijing erhua recognised only.
- **Scoring:** recognition only for heavy erhua; production of the standard words optional.
- **Errors to expect:** -r added everywhere after hearing Beijing speech; southern-trained heritage learners never use it (fine).
- **Teach and test:** listening pairs. Mastery: erhua and plain forms matched as the same word in 8 of 10 listening pairs, on two days. Profile: RO (recognition-only, productive = false).

#### `sentence-intonation-and-tones` · A2 · pronunciation
- **The content:** tones keep their shape while sentence pitch rises, falls, speeds or slows; echo questions with a rise and no 吗; emotion via particles and range.
- **Scoring:** perception (question or statement); audio scorer later.
- **Errors to expect:** en, es, pt-BR, fr: final rising intonation overriding a fourth tone.
- **Teach and test:** pitch-trace visuals. Mastery today: statement or echo question labelled correctly in 8 of 10 clip lines on two days; production by the F0 scorer later. Profile: P.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking sentences in speech and short writing.
- **Frames by label:** 然后 (also a filler), 所以, 但是, 可是, 而且, 不过 at sentence start.
- **Register boundary:** 而且 neutral; 并且 more written.
- **Teach and test:** sentence-joining; spoken narration. Mastery: three different connectors in a short message. Profile: F.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, proposing a time, accepting, declining gently.
- **Frames by label:** V 吧; 有空 + 吗; 怎么样; 改天 (see B1 `face-and-indirect-refusal`).
- **Register boundary:** treating (请客) and the courtesy back-and-forth over paying.
- **Teach and test:** chat role-play. Mastery: arranges a time and place. Profile: F.

#### `online-transactions` · A2 · phrasing
- **Situation:** delivery apps, online orders, booking forms, verification codes.
- **Frames by label:** 验证码, 下单, 付款, 收货 (app labels).
- **Register boundary:** app-written style; reading labels.
- **Teach and test:** screenshot tasks. Mastery: completes a simulated order. Profile: F.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the gist of a short message, notice or announcement.
- **Frames by label:** 他说; 通知说; 意思是.
- **Register boundary:** neutral.
- **Teach and test:** read-and-relay items. Mastery: main point correct in 4 of 5. Profile: F.

#### `group-task-language` · A2 · phrasing
- **Situation:** asking opinions, suggesting, agreeing in a small group or group chat.
- **Frames by label:** 觉得 + 呢 follow-up; V 吧; 好的; 行; 可以.
- **Register boundary:** 行 and 可以 are casual agreement; 好的 neutral.
- **Teach and test:** group-chat simulation. Mastery: contributes three moves to a group plan. Profile: F.

#### `polite-requests` · A2 · register
- **Situation:** asking for things politely.
- **Frames by label:** 请, 麻烦你, 能不能 + V, 可以…吗, V + 一下, 吧.
- **Register boundary:** 请 alone can sound stiff in casual talk; 麻烦你 is everyday polite; 您 with strangers older than you.
- **Teach and test:** request softening scale. Mastery: softened requests in service role-play. Profile: F.

#### `informal-messages` · A2 · register
- **Situation:** chat style: 哈哈哈, 嗯嗯, 好的 variants, 收到, 666, 88, voice messages, stickers; a bare 嗯 or 哦 can read as cold.
- **Frames by label:** reduplicated particles for warmth; numbers as words.
- **Register boundary:** never in work emails (`professional-writing-register`); teens' slang recognised only at C1.
- **Teach and test:** reply-tone choice items. Mastery: picks a warm reply over a cold one in 4 of 5. Profile: F.

#### `kinship-terms-for-strangers` · A2 · register
- **Situation:** addressing strangers by age: 阿姨, 叔叔, 大哥, 大姐, 小哥哥, 小姐姐; 老板 for shopkeepers; 美女/帅哥 from vendors.
- **Frames by label:** kinship word as title.
- **Register boundary:** 小姐 avoided (connotation) [I]; 阿姨 to someone who feels young may offend.
- **Teach and test:** picture-based choice items. Mastery: appropriate term in 4 of 5. Profile: F.

### B1

#### `ba-construction` · B1 · grammar
- **Form:** S + 把 + O + V + complement (result, direction, 在/到 + place, 给 + person, 了, reduplication); negation and modals before 把.
- **Meaning and use:** disposal: what is done to a definite object and with what outcome. HSK 3.0 levels 3–4 [V-doc: map].
- **Typical errors:** all groups: bare verb after 把; 没 placed after 把; 把 with perception verbs (看见) or with indefinite objects; overuse where a plain SVO is natural.
- **Teach and test:** "when must I use 把" (V + 在/到 + place with an object) first; transformation and picture-instruction tasks. Mastery: well-formed 把 in instructions, negation placed before 把. Profile: G.

#### `bei-passive` · B1 · grammar
- **Form:** O + 被 / 让 / 叫 (+ agent) + V + complement; notional passive O + V-result with no marker.
- **Meaning and use:** 被 often adverse; most everyday passives are unmarked; 让/叫 need an agent.
- **Typical errors:** en, es, pt-BR, fr: 被 used for every passive (sounds negative or translated); bare verb after 被; 让 without an agent.
- **Teach and test:** contrast unmarked vs 被 on the same event; news recognition. Mastery: unmarked passive where natural, 被 + complement where used. Profile: G.

#### `complex-directional-complements` · B1 · grammar
- **Form:** V + 上来 / 下去 / 出来 / 进去 / 过来 / 回去 / 起来; figurative 想起来, 看起来, 说下去, 停下来, 看出来.
- **Meaning and use:** literal direction; figurative start (起来), continue (下去), remember or detect (出来), come to a stop (下来), seem (看起来).
- **Typical errors:** object position (between V and 来/去 for place objects); figurative meanings taken literally.
- **Teach and test:** figurative meaning cards with clips. Mastery: 8 of 10 figurative uses interpreted. Profile: G.

#### `potential-complements` · B1 · grammar
- **Form:** V + 得 / 不 + complement; V + 得了 / 不了 (liǎo).
- **Meaning and use:** whether the result can be achieved; productive pattern beyond the A2 chunks.
- **Typical errors:** 不能 + V-result; 得 omitted in the affirmative.
- **Teach and test:** situation-to-form items. Mastery: productive use with new verb + complement pairs. Profile: G.

#### `degree-complements` · B1 · grammar
- **Form:** Adj + 极了 / 死了 / 得很 / 得不得了 / 得要命; Adj + 多了.
- **Meaning and use:** strong degree, colloquial; 死了 is hyperbole, not literal.
- **Typical errors:** 很 + Adj + 极了 stacking; 死了 avoided out of literalism (fine) or used in formal writing.
- **Teach and test:** register sort; reaction tasks. Mastery: two degree complements in informal speech. Profile: G.

#### `lian-dou-even` · B1 · grammar
- **Form:** 连 + N + 都 / 也 + V; 一 + MW + (N) + 也不 / 也没.
- **Meaning and use:** even; not a single one; emphatic scalar focus.
- **Typical errors:** 都 or 也 left out; 连 used without a focused element.
- **Teach and test:** emphasis transformation. Mastery: 连…都 in production; 一…也没 in negatives. Profile: G.

#### `question-words-indefinite` · B1 · grammar
- **Form:** QW + 都 / 也 + V (anything, anyone); QW … 就 QW (whatever).
- **Meaning and use:** non-interrogative question words; also 什么 = anything in negatives and questions (recognised).
- **Typical errors:** read as questions; 都/也 omitted.
- **Teach and test:** interpretation of captions; production of preferences. Mastery: correct non-question reading in 8 of 10. Profile: G.

#### `yue-yue` · B1 · grammar
- **Form:** 越来越 + Adj/psych verb; 越 V 越 Adj.
- **Meaning and use:** more and more; the more… the more.
- **Typical errors:** 很 inside the frame; 越来越 with an action verb.
- **Teach and test:** trend descriptions. Mastery: both patterns in production. Profile: G.

#### `chule-yiwai` · B1 · grammar
- **Form:** 除了 + N (以外), 还 / 也 … (besides); 除了 + N (以外), 都 … (except).
- **Meaning and use:** the second-half adverb decides the meaning.
- **Typical errors:** meaning flipped by the adverb missed in listening.
- **Teach and test:** paired interpretation items. Mastery: 9 of 10. Profile: G.

#### `conditions-zhiyao-zhiyou` · B1 · grammar
- **Form:** 只要…, 就…; 只有…, 才….
- **Meaning and use:** sufficient against necessary condition.
- **Typical errors:** 只要 with 才 or 只有 with 就.
- **Teach and test:** rule-statement tasks. Mastery: correct pairing in writing. Profile: G.

#### `not-only-but-also` · B1 · grammar
- **Form:** 不但 / 不仅…, 而且 / 还 / 也…; subject position rule (same subject: after; different: before 不但).
- **Meaning and use:** additive escalation.
- **Typical errors:** 不但 placed before a shared subject.
- **Teach and test:** product reviews. Mastery: correct placement. Profile: G.

#### `rhetorical-questions` · B1 · grammar
- **Form:** 不是…吗; 难道…吗; 怎么能…; 哪儿 + V (rhetorical denial, recognised).
- **Meaning and use:** assert by asking; tone can be sharp.
- **Typical errors:** answered literally; tone misjudged.
- **Teach and test:** attitude identification in dramas. Mastery: 8 of 10 interpreted as assertions. Profile: G.

#### `you-zai-hai-again` · B1 · grammar
- **Form:** 又 + V (了) (again, past or recurring), 再 + V (again, future), 还 + V (still, also, in addition), 还没 + V.
- **Meaning and use:** three "again/still" words chosen by time and attitude; 又 often carries annoyance.
- **Typical errors:** 又 for future, 再 for past (all groups).
- **Teach and test:** timeline sorting. Mastery: 9 of 10. Profile: G.

#### `de-de-de-in-writing` · B1 · grammar
- **Form:** 的 (before nouns), 地 (before verbs, adverbial), 得 (after verbs, complements).
- **Meaning and use:** spelling distinction in careful writing; same sound de. Online usage mixes them; 的 for all is accepted in informal tasks (map grading note 5 [V-doc]).
- **Typical errors:** IME slips; 的 everywhere.
- **Teach and test:** cloze in formal writing tasks only. Mastery: 9 of 10 in formal cloze. Profile: G.

#### `separable-verbs` · B1 · grammar
- **Form:** V-O words split by aspect, counts, modifiers and possessors (睡觉, 见面, 帮忙, 结婚, 洗澡); the other person enters with 跟 or as a possessor, never after the word. HSK 3.0 level 3 离合词 [V-doc: map].
- **Meaning and use:** the most common source of learner-sounding errors at B1.
- **Typical errors:** object after the separable verb (见面 + person); completed-action 了, a duration or a count after the whole word instead of inside it (睡觉 + 了 + duration type). Sentence-final 了 after the whole word (结婚了, 睡觉了) is correct (review A16).
- **Teach and test:** flagged on every tap card; transformation items. Mastery: no object after 见面/结婚 in production. Profile: G.

#### `causative-rang-jiao-qing` · B1 · grammar
- **Form:** S + 让 / 叫 / 请 + person + V (pivot construction).
- **Meaning and use:** make, let, ask (polite 请); 让 is the general causative.
- **Typical errors:** 使 in speech (written, B2); missing pivot noun.
- **Teach and test:** permission and request tasks. Mastery: correct pivot order. Profile: G.

#### `verb-copying` · B1 · grammar
- **Form:** V + O + V + 了 + duration; V + O + V 得 + Adj.
- **Meaning and use:** a verb cannot carry both an object and a duration/manner complement directly, so it is repeated (or the object fronted).
- **Typical errors:** V + O + 得 + Adj (all groups).
- **Teach and test:** transformation. Mastery: copy or front in 8 of 10. Profile: G.

#### `aspect-in-narrative` · B1 · grammar
- **Form:** choice of 了, 过, 着, 在 or zero over a stretch of narration.
- **Meaning and use:** 了 on bounded foreground events, zero on background and habits, 着 for scene states.
- **Typical errors:** 了 on every verb in a past narrative.
- **Teach and test:** story retelling graded for aspect choice; recognition in clips. Mastery: no 了 on habits; 了 on key events. Profile: G.

#### `existential-sentences` · B1 · grammar
- **Form:** place + V 着 + (Num MW) N; place + 是 + N; place + V 了 / 来了 / 走了 + N (appearance, disappearance; recognised).
- **Meaning and use:** describing scenes and what is where, with the place as topic. HSK 3.0 存现句 level 2 and 4 [V]. Placement *(judgement)* (review B11): place + 有 is A1, place + V着 is recognised in A2 captions, and production waits for B1.
- **Typical errors:** place put after the verb; 有 used where a posture verb + 着 is natural (acceptable but flat).
- **Teach and test:** scene description from pictures. Mastery: two existential patterns in a description. Profile: G.

#### `negation-scope` · B1 · grammar
- **Form:** 不都 vs 都不; 不太 + Adj; 不一定; 并不 / 并没有 (contrary to expectation); 不 before or after an adverb or coverb.
- **Meaning and use:** scope by position; 并 adds "actually not, contrary to what you think" (HSK 3.0 level 3 语气副词 并 [V]).
- **Typical errors:** 都不 for "not all" (en transfer of "all … not"); 很不 vs 不很 confused.
- **Teach and test:** picture-truth judgements. Mastery: 9 of 10 scope pairs. Profile: G.

#### `purpose-weile` · B1 · grammar
- **Form:** 为了 + purpose, …; …是为了…; …, 好 + V; 以免 / 免得 (recognised).
- **Meaning and use:** purpose. 为了 + clause opening a sentence states a purpose and is not a "because" for clauses (that is 因为); 为(了) + NP before feeling and dispute verbs (为…担心, 为…吵架) gives the cause, recognised (HSK 3.0 level 2 为1 引出目的、原因 [V], review A14); HSK 3.0 level 3 为了, level 7–9 以免 and 免得 [V].
- **Typical errors:** 为了 + clause for cause; 为了 placed at the end (en transfer of "in order to").
- **Teach and test:** goal-statement tasks. Mastery: correct 为了/因为 choice in 9 of 10. Profile: G.

#### `complement-clauses-and-reported-speech` · B1 · grammar
- **Form:** 觉得 / 知道 / 说 / 听说 / 告诉 / 希望 / 发现 + clause; 不知道 + QW clause; 问 + A-not-A clause; 是否 (written).
- **Meaning and use:** no complementiser, no tense shift; embedded questions keep A-not-A or the question word and drop 吗. Hearsay 听说 is the everyday evidential. HSK 3.0 level 3 主谓短语作宾语 [V].
- **Typical errors:** 吗 inside embedded questions (all groups); a "that" word invented (那, 的); tense shift copied from en, es, fr, pt-BR.
- **Teach and test:** mediation tasks relaying what someone said or asked. Mastery: no 吗 in embedded questions in 9 of 10. Profile: G.

#### `percent-fractions-multiples` · B1 · grammar
- **Form:** 百分之 + Num; Num 分之 Num (denominator first); Num 点 Num; Num + 倍; 半 / 一半; 第 + Num.
- **Meaning and use:** numbers in news, prices, statistics. HSK 3.0 level 4 [V].
- **Typical errors:** numerator first in fractions (all groups); 倍 with decreases (dispreferred).
- **Teach and test:** reading charts and headlines. Mastery: reads 10 statistics correctly. Profile: G.

#### `bare-nouns-and-definiteness` · B1 · grammar
- **Form:** bare N before the verb (known); V + 一 MW N (new); 有 + N + V… (introducing a new subject); 这/那 + MW (pointing back); 们 never with numbers.
- **Meaning and use:** articles' work is done by position, 一个, demonstratives and 有. Pre-verbal indefinite subjects sound odd; natives introduce them with 有.
- **Typical errors:** en, es, pt-BR, fr: 这个 overused as "the"; 一个 + N as subject at sentence start; hi: positive transfer (no articles).
- **Teach and test:** story beginnings (introduce, then refer back); choice items. Mastery: new referents introduced with 有 or after the verb in narration. Profile: G.

#### `bushi-ershi-and-ji-you` · B1 · grammar
- **Form:** 不是 A, 而是 B; 不是 A, 就是 B; 既 + Adj/V + 又/也 + Adj/V.
- **Meaning and use:** 不是…而是 corrects (not A but B), more formal; 不是…就是 says it is always one of the two (often a complaint); 既…又 is the written-leaning both-and beside spoken 又…又 (`yibian-and-paired-coordination`). HSK 3.0 level 3 (不是…就是) and level 4 (不是…而是, 既…又/也) [V] (review A2).
- **Typical errors:** 不是…就是 read as a correction; 但是 after 不是 where 而是 is needed; 既…又 with two different subjects.
- **Teach and test:** contrast items 而是 / 就是; rewriting 又…又 in a formal style. Mastery: 而是 against 就是 chosen correctly in 8 of 10, and one of the frames produced in writing. Profile: G.

#### `coverbs-duiyu-guanyu-anzhao` · B1 · grammar
- **Form:** 对 + person + 来说; 对于 / 关于 + N; 按照 / 根据 + N; 为 / 替 + person + V; 自从 + time or clause (+ 以后 / 以来).
- **Meaning and use:** coverbs before the main verb (关于 also opens a title): 对…来说 for from someone's point of view, 对于 for regarding a topic, 关于 for about (content), 按照 and 根据 for according to, 为 and 替 for doing something on someone's behalf, 自从 for since. HSK 3.0 level 2 (为1), level 3 (对…来说, 自从, 为2, 按照) and level 4 (对于, 关于, 替, 根据) [V] (review A13).
- **Typical errors:** 对于 and 关于 swapped; the coverb phrase put after the verb; 自从 with a future time; 为 read as "because" (`purpose-weile`).
- **Teach and test:** opinion frames and rules texts; tile ordering. Mastery: the right coverb in 8 of 10 mixed items, and two produced in writing. Profile: G.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, offices, overtime (加班), exams, university life, applications.
- **Size and band:** ~80 words; ranks to ~3,000.
- **Each entry carries:** spoken/written pair, MW, collocating verb.
- **Teach and test:** job ads and campus notices. Mastery: describes own study or work in detail. Profile: V.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, apps, mini-programs, live streams, QR codes, platforms.
- **Size and band:** ~70 words; many recent words under-ranked in frozen lists (§4.1), pulled forward.
- **Each entry carries:** letter-word alternatives, verb collocations (刷, 扫, 发).
- **Teach and test:** app-screen tasks. Mastery: explains a tech problem. Profile: V.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, deposits (押一付三 as a set term), agents, landlords, neighbourhoods.
- **Size and band:** ~50 words.
- **Each entry carries:** listing abbreviations (室, 厅, 卫).
- **Teach and test:** reading rental listings. Mastery: decodes a listing. Profile: V.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** banks, visas, residence permits, IDs, forms, registration.
- **Size and band:** ~50 words.
- **Each entry carries:** form-label written style.
- **Teach and test:** form filling. Mastery: completes a form with family name first. Profile: V.

#### `false-friends` · B1 · vocabulary
- **Scope:** keyed by native language: loanwords and calques whose meaning shifted; for learners who know Japanese or Korean, shared characters with different meanings.
- **Size and band:** ~30 items per native language.
- **Each entry carries:** the trap meaning and the real one.
- **Teach and test:** contrast cards. Mastery: avoids the trap in 4 of 5. Profile: V.

#### `hanzi-set-b1` · B1 · vocabulary
- **Scope:** characters 701–1,200; about 96% of subtitle tokens cumulative [V-doc: map].
- **Size and band:** 500 characters.
- **Each entry carries:** as earlier sets.
- **Teach and test:** pinyin for new words only (learner option from B1). Mastery: proved status for 1,200. Profile: C.

#### `chengyu-everyday` · B1 · vocabulary
- **Scope:** the few dozen four-character expressions natives use in conversation, chosen from pool captions (attestation rule, map grading note 7 [V-doc]).
- **Size and band:** ~40 items.
- **Each entry carries:** literal gloss, real meaning, register, story if short.
- **Teach and test:** recognition in clips; production of five. Mastery: understands 30 in context. Profile: V.

#### `traditional-characters-recognition` · B1 · vocabulary
- **Scope:** traditional forms of known characters via regular simplification patterns (言/讠, 門/门, 貝/贝, 車/车) and the irregular ones.
- **Size and band:** the 1,200 known characters' traditional forms; recognition only.
- **Each entry carries:** pair, pattern, one-to-many mapping flags (發/髮 → 发).
- **Teach and test:** matching and reading Taiwan or Hong Kong captions slowly. Mastery: recognises 80% of known characters in traditional form. Profile: RO (recognition-only, productive = false).

#### `kinship-system` · B1 · vocabulary
- **Scope:** grandparents by side (爷爷/奶奶 vs 外公/外婆, northern 姥爷/姥姥), uncles and aunts by side and seniority (伯伯, 叔叔, 舅舅, 姑姑, 阿姨/姨), cousins 堂 (father's brothers' children) and 表 (others), in-laws; HSK levels range from 1 (爷爷) to 7–9 (舅舅, 外公, 姥姥) [V].
- **Size and band:** ~35 terms; ranks vary widely, pulled forward as a set.
- **Each entry carries:** side, seniority, regional variant, use as address term.
- **Teach and test:** family-tree builder. Mastery: names 10 relatives correctly by side. Profile: V.

#### `connected-speech-reductions` · B1 · pronunciation
- **The content:** merged syllables, dropped tones and weakened initials in frequent words (这样 → zhàng type, 我们 → wǒm, 不知道 reduced).
- **Scoring:** recognition only.
- **Errors to expect:** reduced forms not recognised in fast speech.
- **Teach and test:** slow/fast clip pairs. Mastery: understands 8 of 10 reduced forms. Profile: RO (recognition-only, productive = false).

#### `taiwan-and-southern-accent-recognition` · B1 · pronunciation
- **The content:** zh/z, ch/c, sh/s merged, in/ing merged, no erhua, different neutral tones, some lexical differences; recognised, never marked wrong. Code-switching recognised too (review B12): English words inside Mandarin speech (urban professionals, Singapore and Malaysia creators) and switches into Cantonese or Hokkien in feed clips.
- **Scoring:** recognition; learner production with these features accepted.
- **Errors to expect:** learners judge these accents as wrong; misunderstanding 是 said sì.
- **Teach and test:** accent-pair clips. Mastery: identifies the variant and answers the comprehension question in 4 of 5 accent-pair clip items on two days (review B3). Profile: RO (recognition-only, productive = false).

#### `spoken-fillers` · B1 · phrasing
- **Situation:** hesitation and backchannel in conversation.
- **Frames by label:** 那个, 就是, 然后, 对对对, 嗯, 是吧.
- **Register boundary:** 那个 as filler sounds close to a slur in en ears; a note on context [I].
- **Teach and test:** listening; natural-speech imitation. Mastery: uses two fillers naturally. Profile: F.

#### `idioms` · B1 · phrasing
- **Situation:** frequent spoken idiomatic phrases beyond chengyu, attested in the pool.
- **Frames by label:** fixed phrases (没办法, 算了, 无所谓).
- **Register boundary:** casual.
- **Teach and test:** clip-based meaning items. Mastery: understands 20 in context. Profile: F.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story in order.
- **Frames by label:** 一开始, 后来, 结果, 最后, 突然.
- **Register boundary:** neutral.
- **Teach and test:** retell a clip. Mastery: four sequencing markers with correct aspect. Profile: F.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and justifying opinions.
- **Frames by label:** 我觉得, 我认为, 在我看来, 因为.
- **Register boundary:** 我认为 more formal than 我觉得.
- **Teach and test:** opinion prompts. Mastery: opinion + reason. Profile: F.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining causes and results in speech and writing.
- **Frames by label:** 因为, 所以, 由于, 因此, 结果.
- **Register boundary:** 由于 and 因此 written.
- **Teach and test:** explain-why tasks. Mastery: two connectors used by register. Profile: F.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** delivery, landlord or service problems; firm but face-saving.
- **Frames by label:** 有个问题; 麻烦你; 能不能; unmarked or 被 passives for what went wrong.
- **Register boundary:** escalating politely; anger is rarely shown directly.
- **Teach and test:** customer-service role-play. Mastery: problem, request, resolution. Profile: F.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans and wishes.
- **Frames by label:** 打算, 希望, 准备, 梦想, 想.
- **Register boundary:** neutral.
- **Teach and test:** future-self talk. Mastery: three plans with time words. Profile: F.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment and reply style on video platforms, including danmu (bullet comments).
- **Frames by label:** 哈哈哈, 前排, 打卡 (recognised), emoji conventions.
- **Register boundary:** platform-specific; recognition first.
- **Teach and test:** comment-tone items. Mastery: writes an appropriate reply. Profile: F.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** gist of a clear text or clip.
- **Frames by label:** 主要讲, 总的来说.
- **Register boundary:** neutral.
- **Teach and test:** summary tasks scored for main points. Mastery: 3 of 3 main points. Profile: F.

#### `checking-understanding` · B1 · phrasing
- **Situation:** repeating back and checking.
- **Frames by label:** 你的意思是…; 是不是说…; 没听清楚 (V + result chunk); 再 + V + 一遍.
- **Register boundary:** neutral; 请 + 再 + V + 一遍 polite.
- **Teach and test:** clarification role-play. Mastery: two checking frames used in a scene, and the right frame chosen in 8 of 10 recognition items, on two days. Profile: F.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people in everyday situations.
- **Frames by label:** 他说; 她问; reported clauses (`complement-clauses-and-reported-speech`).
- **Register boundary:** neutral.
- **Teach and test:** three-party simulation. Mastery: relays request and answer accurately. Profile: F.

#### `formal-register` · B1 · register
- **Situation:** service and official talk.
- **Frames by label:** 您 throughout, 请问, 贵姓, 贵公司 (fixed honorific phrases).
- **Register boundary:** honorific 贵 only in fixed phrases.
- **Teach and test:** register-switch items. Mastery: formal frames in an official simulation. Profile: F.

#### `face-and-indirect-refusal` · B1 · register
- **Situation:** refusing and disagreeing without a bare no; reading these as refusals; ritual refusals of offers.
- **Frames by label:** 改天吧, 再说吧, 考虑一下 (V + 一下), 不太方便, 恐怕.
- **Register boundary:** bare 不 to a host's offer may sound rude; insisting three times is courtesy.
- **Teach and test:** interpretation items (is this a yes or a no). Mastery: 8 of 10 interpreted correctly. Profile: F.

#### `taboo-and-superstition-awareness` · B1 · register
- **Situation:** number and gift taboos (四 sounding like 死; 送钟 sounding like 送终; umbrellas; splitting a pear), lucky 八 and 六, words avoided at weddings, funerals and New Year; personal questions (age, salary, marriage) that are ordinary small talk and how to deflect them.
- **Frames by label:** homophone pairs as labels; deflection formulas (`face-and-indirect-refusal`).
- **Register boundary:** awareness, not rules natives all follow; framed neutrally, never as exotic.
- **Teach and test:** situation judgement items. Mastery: 4 of 5 gift and number situations judged correctly. Profile: F.

### B2

#### `written-function-words` · B2 · grammar
- **Form:** 之, 其, 于, 以, 而, 则, 与, 及, 所, 为, 乃 recognised; each paired with its spoken equivalent (之 ↔ 的, 与 ↔ 和, 于 ↔ 在).
- **Meaning and use:** classical-flavoured function words of news and formal writing; spread over HSK levels 4–9 [V-doc: map].
- **Typical errors:** reading them with modern spoken meanings (而 as "and" only); using them in speech (sounds pompous).
- **Teach and test:** pairs cards; news reading with glosses. Mastery: 8 of 10 interpreted in headlines. Profile: G.

#### `concessive-and-unconditional` · B2 · grammar
- **Form:** 即使 / 就算 / 哪怕…, 也…; 尽管…, 还是…; 不管 / 无论 + QW or A-not-A …, 都….
- **Meaning and use:** even if; no matter what. 不管 needs an open alternative (QW or A-not-A), not a plain statement.
- **Typical errors:** 不管 + plain statement; 也/都 left out.
- **Teach and test:** argument-building tasks. Mastery: 不管 + QW/A-not-A + 都 in writing. Profile: G.

#### `advanced-ba-bei` · B2 · grammar
- **Form:** 被 + agent + 给 + V + complement; 把 + person + Adj + 死了 / 坏了 (causative 把); 把 with complex complements.
- **Meaning and use:** colloquial emphasis and causative disposal (made someone feel).
- **Typical errors:** over-stacking; 给 misread as giving.
- **Teach and test:** drama-dialogue recognition. Mastery: interpretation of 8 of 10. Profile: G.

#### `causative-shi-ling` · B2 · grammar
- **Form:** 使 / 令 + person + V/Adj; fixed 令人 + Adj (令人感动).
- **Meaning and use:** written and speech-making causatives; 令人 + Adj as fixed adjectives.
- **Typical errors:** 使 in casual speech.
- **Teach and test:** register sort with 让. Mastery: 令人 + Adj in writing. Profile: G.

#### `four-character-patterns` · B2 · grammar
- **Form:** 不A不B, 一A一B, A来A去, 有A有B, ABB adjectives and the rarer reduplications; AA and AABB are taught at A2 (`adjective-reduplication-and-degree`, review A9).
- **Meaning and use:** productive frames natives fill freely; reduplicated adjectives are vivid and take 的, not 很.
- **Typical errors:** 很 + AABB; reduplicating adjectives that refuse it.
- **Teach and test:** frame-filling with known words; recognition. Mastery: three frames used. Profile: G.

#### `topic-chains-and-ellipsis` · B2 · grammar
- **Form:** one topic carried over several clauses with zero subject; pronoun returns at topic shift.
- **Meaning and use:** the default in narrative and speech (pro-drop); HSK 3.0 level 5 省略 [V-doc: map].
- **Typical errors:** every clause restarts with 我 / 他 (en, es, fr, pt-BR); ambiguity when the topic shifts silently.
- **Teach and test:** paragraph rewriting with dropped subjects. Mastery: fewer than one redundant pronoun per three clauses. Profile: G.

#### `emphatic-patterns` · B2 · grammar
- **Form:** 不得不, 非…不可, 再也不, 可 + Adj (emphatic), 就是 + V, double negatives (不是不).
- **Meaning and use:** insisting and stressing.
- **Typical errors:** double negatives read as negative.
- **Teach and test:** interpretation, then production in debate tasks. Mastery: correct reading of double negatives. Profile: G.

#### `complex-modifier-order` · B2 · grammar
- **Form:** possessor > demonstrative > Num + MW > clause 的 > Adj (的) > N; equally correct: clause 的 > demonstrative > Num + MW > (Adj) > N (Chao 1968; Li & Thompson 1981 [I]). Adverbials: time > place > manner > V.
- **Meaning and use:** stacking modifiers. A clause before 那 + MW tends to pick out which one (restrictive); after it, the clause describes the one already picked out (descriptive). Close single-syllable adjectives drop 的.
- **Typical errors:** 的 after every stacked modifier; 的 inserted inside close Adj + N compounds; a single-syllable adjective + 的 placed before a clause modifier. A clause before the demonstrative is not an error (review A6).
- **Teach and test:** tile ordering with long noun phrases; both clause/demonstrative orders accepted (map grading note 8). Mastery: 8 of 10 noun phrases built correctly on two days. Profile: G.

#### `news-and-formal-constructions` · B2 · grammar
- **Form:** 据…报道 / 据说; 对…进行 + V-noun; 为…而…; 随着…; long noun phrases.
- **Meaning and use:** news language and formal reports; dummy verbs (进行, 加以) nominalise action.
- **Typical errors:** 进行 used in speech for everyday actions.
- **Teach and test:** headline and lead-paragraph reading. Mastery: paraphrases a news lead in spoken style. Profile: G.

#### `counterfactual-conditionals` · B2 · grammar
- **Form:** 要不是…, …; 早知道…, 就…; 如果…就好了; 假如 / 假使 (written).
- **Meaning and use:** counterfactual and regret meanings with no verb form; context and 早 / 就 carry them. HSK 3.0: 假如 level 4, 要不是 level 7–9 [V]; 早知道 is everyday speech [I].
- **Typical errors:** en, es, pt-BR, fr: looking for a "would have" form; 会 overused.
- **Teach and test:** regret and alternative-past prompts. Mastery: 早知道 and 如果…就好了 produced; 要不是 understood in 8 of 10 items (recognition at B2, production from C1 *(judgement)*, as HSK puts it at levels 7–9 [V], review B11). Profile: G.

#### `attitude-adverbs` · B2 · grammar
- **Form:** 居然, 竟然 (surprise), 果然 (as expected), 难怪 (no wonder), 毕竟 (after all), 偏偏 (just contrary to wish), 反正 (anyway), 倒是 (concession), 到底 (really, in questions); 差点儿 (almost; HSK 3.0 level 5 [V]) and 差点儿没 + V, which for an unwanted event means the same as 差点儿 + V and for a wanted event means "only just" (recognised, review A13) [I].
- **Meaning and use:** the speaker's stance on the proposition; constant in dramas and talk shows. HSK 3.0 levels 3–9 [V].
- **Typical errors:** 果然 vs 居然 reversed; 到底 used in statements with question meaning; 差点儿没 always read as a negation.
- **Teach and test:** attitude-matching items from clips. Mastery: 8 of 10 stance readings. Profile: G.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** news, media, platforms, reporting verbs.
- **Size and band:** ~100 words; ranks to ~5,500.
- **Each entry carries:** written/spoken pair.
- **Teach and test:** news cards. Mastery: follows a TV news item. Profile: V.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** society, government, law and policy words, taught neutrally (map judgement call 11 [V-doc]).
- **Size and band:** ~100 words.
- **Each entry carries:** neutral gloss; never-auto-publish flags from `docs/languages/zh.md` §6 [V-doc].
- **Teach and test:** reading neutral explainers. Mastery: summarises a policy item neutrally. Profile: V.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, markets, e-commerce, employment, finance.
- **Size and band:** ~100 words.
- **Each entry carries:** abbreviations common in headlines.
- **Teach and test:** business news. Mastery: explains a company story. Profile: V.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** science, health research, climate, environment.
- **Size and band:** ~100 words.
- **Each entry carries:** morpheme breakdown (`word-building`).
- **Teach and test:** explainer clips. Mastery: retells a science explainer. Profile: V.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, music, literature, traditions.
- **Size and band:** ~100 words.
- **Each entry carries:** genre terms and MW (部 for films, 首 for songs).
- **Teach and test:** review reading. Mastery: reviews a film. Profile: V.

#### `word-building` · B2 · vocabulary
- **Scope:** productive morphemes and near-affixes: 超-, 反-, 无-, 非-, -化, -性, -式, -者, -家, -感.
- **Size and band:** ~30 affixes; HSK 3.0 level 6 类前缀/类后缀 [V-doc: map].
- **Each entry carries:** meaning, productivity, register.
- **Teach and test:** derive-and-guess items. Mastery: guesses 7 of 10 derived words. Profile: V.

#### `hanzi-set-b2` · B2 · vocabulary
- **Scope:** characters 1,201–1,900, weighted to news and topic words; about 98.7% of subtitle tokens [V-doc: map].
- **Size and band:** 700 characters.
- **Each entry carries:** as earlier sets.
- **Teach and test:** pinyin off by default from B2. Mastery: proved status for 1,900. Profile: C.

#### `chengyu-common` · B2 · vocabulary
- **Scope:** idioms of news, speeches and comments, with stories where helpful.
- **Size and band:** ~150 items, pool-attested.
- **Each entry carries:** literal gloss, meaning, grammatical role (predicate or modifier), story.
- **Teach and test:** context matching. Mastery: 100 understood in context. Profile: V.

#### `prosody-and-stress-zh` · B2 · pronunciation
- **The content:** word stress patterns (strong–weak in many compounds), contrastive stress for emphasis, rhythm; tones kept.
- **Scoring:** audio scorer later; perception now.
- **Errors to expect:** equal stress on every syllable or tone loss under emphasis.
- **Teach and test:** emphasis-shift perception. Mastery: identifies focus in 8 of 10. Profile: P.

#### `argument-connectors` · B2 · phrasing
- **Situation:** structuring an argument.
- **Frames by label:** 首先, 其次, 另外, 总之, 因此.
- **Register boundary:** written and presentation style.
- **Teach and test:** short essay. Mastery: four connectors used correctly. Profile: O.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frames by label:** 虽然…但是, 然而, 却, 反而.
- **Register boundary:** 然而 written; 却 after the subject.
- **Teach and test:** argument tasks. Mastery: 却 placed after the subject. Profile: O.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting views and moving on.
- **Frames by label:** 怎么看; 接下来; 大家 as address.
- **Register boundary:** meeting style.
- **Teach and test:** group simulation. Mastery: three facilitation moves. Profile: O.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frames by label:** 可能, 好像, 恐怕, 说不定, 一般来说, 也许 as softeners; possibility itself (可能 + V, 也许) is A2 `possibility-and-willingness`.
- **Register boundary:** hedging is expected in polite disagreement.
- **Teach and test:** rewrite strong claims. Mastery: hedged versions natural. Profile: O.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats and shared documents at work or study.
- **Frames by label:** 收到, @ mentions, 我来 + V, 辛苦了.
- **Register boundary:** semi-formal workplace chat.
- **Teach and test:** shared-task simulation. Mastery: coordinates a task. Profile: O.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing and saving face.
- **Frames by label:** 不太 + 同意; 话是这么说, 但是…; 有道理, 不过….
- **Register boundary:** acknowledge first, then disagree.
- **Teach and test:** debate role-play. Mastery: acknowledgement before every disagreement. Profile: O.

#### `reformulating` · B2 · phrasing
- **Situation:** rephrasing.
- **Frames by label:** 也就是说, 换句话说, 我的意思是.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks. Mastery: paraphrase keeps the meaning. Profile: O.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on detailed arguments from a complex text.
- **Frames by label:** 作者认为, 文章提到, reported clauses.
- **Register boundary:** written summary style.
- **Teach and test:** mediation of an article. Mastery: all key arguments relayed. Profile: O.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** a for-and-against case.
- **Frames by label:** 一方面…另一方面, 总的来说.
- **Register boundary:** essay style.
- **Teach and test:** structured essay. Mastery: both sides and a conclusion. Profile: O.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal fixed verb-noun pairs (提高水平, 解决问题, 采取措施).
- **Frames by label:** V + N pairs as units.
- **Register boundary:** formal writing and reports.
- **Teach and test:** collocation matching. Mastery: 8 of 10. Profile: O.

#### `professional-writing-register` · B2 · register
- **Situation:** work emails and messages.
- **Frames by label:** 您好, 收到, 辛苦了, 麻烦您; formal letter closings recognised (此致 敬礼).
- **Register boundary:** chat-style particles avoided.
- **Teach and test:** email-writing tasks. Mastery: appropriate opening and closing. Profile: O.

#### `spoken-vs-written-register` · B2 · register
- **Situation:** choosing between spoken and written words for the same thing (为什么/为何, 现在/目前, 和/与).
- **Frames by label:** word pairs.
- **Register boundary:** written forms in speech sound formal or ironic.
- **Teach and test:** register-conversion items. Mastery: 8 of 10. Profile: O.

### C1

#### `classical-fragments-in-modern-text` · C1 · grammar
- **Form:** 何, 亦, 乃, 之所以, 莫, 勿, 皆, 毋 and set phrases inside modern news, signs and speeches.
- **Meaning and use:** classical residue in formal modern Chinese; HSK 3.0 levels 7–9 [V-doc: map]. Signs use 勿 for prohibition.
- **Typical errors:** modern readings forced onto classical words.
- **Teach and test:** sign and speech recognition with glosses; recognition only. Mastery: 8 of 10 fragments interpreted. Profile: RO (recognition-only, productive = false).

#### `complex-multi-clause-sentences` · C1 · grammar
- **Form:** 之所以…是因为; 与其…不如; 宁可…也; three-level complex sentences.
- **Meaning and use:** advanced pairs for argument and essays.
- **Typical errors:** pairs mismatched; 与其/不如 halves swapped (the preferred option goes after 不如).
- **Teach and test:** essay tasks; sentence-combining. Mastery: correct pairs in writing. Profile: G.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** vocabulary of reports, essays, lectures.
- **Size and band:** ranks ~5,500–8,500.
- **Each entry carries:** written/spoken pair, collocations.
- **Teach and test:** lecture clips and reports. Mastery: summarises a lecture. Profile: V.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** proverbs (俗语), two-part allegorical sayings (歇后语) and their stories and poems.
- **Size and band:** ~100 items, pool-attested.
- **Each entry carries:** first half / second half for 歇后语, the pun if any, the story.
- **Teach and test:** completion items; story cards. Mastery: understands 50 in context. Profile: V.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms told apart by register and collocation (发现/发觉, 改变/改善).
- **Size and band:** ~150 pairs.
- **Each entry carries:** collocation and register contrast.
- **Teach and test:** cloze with near-synonyms. Mastery: 8 of 10. Profile: V.

#### `hanzi-set-c1` · C1 · vocabulary
- **Scope:** characters 1,901–2,800; about 99.7% of subtitle tokens [V-doc: map].
- **Size and band:** 900 characters.
- **Each entry carries:** as earlier sets.
- **Teach and test:** reading-only. Mastery: proved status for 2,800. Profile: C.

#### `internet-slang-recognition` · C1 · vocabulary
- **Scope:** current online slang, abbreviations and memes (内卷, 躺平, yyds), refreshed often; recognition only.
- **Size and band:** rolling list of ~100, pool-attested, aged out after a year without attestation *(judgement)*.
- **Each entry carries:** first-attested date, meaning, tone, whether dated.
- **Teach and test:** comment and danmu recognition. Mastery: understands 30 current items. Profile: RO (recognition-only, productive = false).

#### `expressive-intonation` · C1 · pronunciation
- **The content:** pitch range, speed and pauses for attitude and emphasis with tones kept.
- **Scoring:** audio scorer later; perception now.
- **Errors to expect:** tones lost under emotion.
- **Teach and test:** attitude-matching clips; imitation. Mastery: identifies attitude in 8 of 10. Profile: P.

#### `regional-mandarin-recognition` · C1 · pronunciation
- **The content:** Northeastern, Sichuan, Cantonese-influenced Mandarin; the sound of Cantonese and other Chinese languages in subtitled clips; recognition only.
- **Scoring:** recognition.
- **Errors to expect:** dismissing varieties as "wrong".
- **Teach and test:** clip pairs with captions. Mastery: 4 of 5 comprehension items right on a captioned regional scene, on two days. Profile: RO (recognition-only, productive = false).

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading and rebutting.
- **Frames by label:** 恰恰相反, 问题在于, rhetorical questions.
- **Register boundary:** debate style.
- **Teach and test:** debate simulation. Mastery: two rebuttals. Profile: O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining festivals, allusions, online references.
- **Frames by label:** 从…来; 意思是; 出自.
- **Register boundary:** neutral, respectful.
- **Teach and test:** explain-to-a-friend tasks. Mastery: clear explanation of three references. Profile: O.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural use of idioms and set phrases in speech.
- **Frames by label:** chengyu as predicates and modifiers.
- **Register boundary:** overuse sounds bookish.
- **Teach and test:** speaking tasks scored for natural use. Mastery: two idioms per long answer. Profile: O.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** irony, understatement, teasing; 呵呵 online reads as dismissive.
- **Frames by label:** 还行 (understatement), 真厉害 (ironic intonation).
- **Register boundary:** teasing among friends only.
- **Teach and test:** interpretation of clips. Mastery: 8 of 10. Profile: O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group with open questions and summaries.
- **Frames by label:** 回到…; 总结一下.
- **Register boundary:** meeting style.
- **Teach and test:** group simulation. Mastery: summary and redirect. Profile: O.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** lively stories with timing.
- **Frames by label:** 话说, 结果呢, 没想到.
- **Register boundary:** casual.
- **Teach and test:** anecdote recording. Mastery: story with a punchline understood. Profile: O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several sources.
- **Frames by label:** 综合来看, 据…和….
- **Register boundary:** written.
- **Teach and test:** synthesis writing. Mastery: three sources combined. Profile: O.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** homophone puns, crosstalk (相声), stand-up.
- **Frames by label:** homophone pairs; onomatopoeia.
- **Register boundary:** humour styles differ by region and generation.
- **Teach and test:** pun explanation items. Mastery: explains three puns. Profile: O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** linking long texts with connectors, reference and topic chains.
- **Frames by label:** 此外, 由此可见, zero anaphora.
- **Register boundary:** written.
- **Teach and test:** essay scored for cohesion. Mastery: cohesive 300-character text. Profile: O.

#### `register-switching` · C1 · register
- **Situation:** moving between casual, polite and formal Chinese in one situation.
- **Frames by label:** spoken/written pairs; 您 vs 你.
- **Register boundary:** the switch itself is the skill.
- **Teach and test:** same content rendered in two registers. Mastery: both registers appropriate. Profile: O.

#### `online-tone-and-register` · C1 · register
- **Situation:** tone in comments, group chats, posts; what reads as cold or rude (bare 哦, 呵呵, full stops in casual chat).
- **Frames by label:** particles and stickers as tone carriers.
- **Register boundary:** platform and age dependent.
- **Teach and test:** tone judgement items. Mastery: 8 of 10. Profile: O.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults recognised with their strength; never produced in tasks.
- **Frames by label:** strength scale only; euphemisms and letter abbreviations recognised.
- **Register boundary:** recognition only.
- **Teach and test:** strength-rating items. Mastery: rates 10 items close to the reference. Profile: RO (recognition-only, productive = false).

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** styles of literature, essays and news.
- **Frames by label:** written function words, four-character style.
- **Register boundary:** reading and recognising; production in essays only.
- **Teach and test:** style identification. Mastery: 8 of 10. Profile: O.

#### `taiwan-and-traditional-text-reading` · C1 · register
- **Situation:** fluent reading of traditional texts; cross-strait vocabulary differences (软件/軟體, 视频/影片, 出租车/計程車); zhuyin recognised.
- **Frames by label:** word pairs; zhuyin symbols as labels.
- **Register boundary:** varieties of one language community, framed neutrally.
- **Teach and test:** reading Taiwan and Hong Kong texts. Mastery: reads a traditional article at near simplified speed. Profile: O.

### C2

#### `classical-chinese-recognition` · C2 · grammar
- **Form:** classical function words, word order and famous lines; chengyu sources.
- **Meaning and use:** recognition only, with notes; needs the recognition-only exemption (map grading note 1 [V-doc]).
- **Typical errors:** reading classical text as modern.
- **Teach and test:** annotated texts from public-domain sources (`docs/content-sources/by-language/asian.md` §3 [V-doc]). Mastery: 4 of 5 gloss or meaning questions right on a short annotated text, on two days (review B3). Profile: RO (recognition-only, productive = false).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near-synonyms and loaded words.
- **Size and band:** pairs drawn from C1 synonyms.
- **Each entry carries:** connotation label (positive, negative, ironic).
- **Teach and test:** connotation choice. Mastery: 8 of 10. Profile: V.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary and rare words.
- **Size and band:** ranks above ~8,500.
- **Each entry carries:** source genre.
- **Teach and test:** literary reading. Mastery: reads literary prose with occasional reference. Profile: V.

#### `hanzi-set-c2` · C2 · vocabulary
- **Scope:** characters to 3,500+, including names, places, literature; about 99.9% of tokens [V-doc: map].
- **Size and band:** 700+ characters.
- **Each entry carries:** as earlier sets.
- **Teach and test:** reading-only. Mastery: proved status for 3,500. Profile: C.

#### `prosody-for-precision` · C2 · pronunciation
- **The content:** full control of pitch range, stress and rhythm for fine meaning.
- **Scoring:** audio scorer later.
- **Errors to expect:** none systematic; residual tone slips under fast speech.
- **Teach and test:** shadowing native speeches. Mastery: evaluator judges near-native prosody. Profile: P.

#### `regional-accents` · C2 · pronunciation
- **The content:** strong regional accents at natural speed, recognised.
- **Scoring:** recognition.
- **Errors to expect:** none expected at this level beyond unfamiliarity.
- **Teach and test:** unsubtitled regional clips. Mastery: 4 of 5 gist questions right on unsubtitled regional clips, on two days (review B3). Profile: RO (recognition-only, productive = false).

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to poems and history; homophone wordplay in ads and online.
- **Frames by label:** homophone substitution in set phrases.
- **Register boundary:** ads, headlines, comedy.
- **Teach and test:** explanation tasks. Mastery: explains five allusions. Profile: O.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding a group to agreement.
- **Frames by label:** 同意, 共识, 折中.
- **Register boundary:** meeting style.
- **Teach and test:** negotiation simulation. Mastery: reaches agreement in simulation. Profile: O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, framing, rhetoric in a text.
- **Frames by label:** 作者用…来, 语气.
- **Register boundary:** analytical writing.
- **Teach and test:** text analysis. Mastery: identifies slant. Profile: O.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification of claims.
- **Frames by label:** 在一定程度上, 相对而言.
- **Register boundary:** academic and professional.
- **Teach and test:** rewriting tasks. Mastery: precise qualifications. Profile: O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, formal letters.
- **Frames by label:** genre openings and closings.
- **Register boundary:** genre-specific.
- **Teach and test:** genre writing. Mastery: conventions met. Profile: O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** handling misunderstandings and heated replies online.
- **Frames by label:** de-escalation formulas; self-blame for unclear wording (没说清楚) recognised as a strategy.
- **Register boundary:** platform norms.
- **Teach and test:** reply-composition tasks. Mastery: de-escalating reply judged appropriate. Profile: O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring smoothly around a difficulty.
- **Frames by label:** 应该说, 不对, 我是说.
- **Register boundary:** spoken.
- **Teach and test:** spontaneous speech tasks. Mastery: unobtrusive repairs. Profile: O.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what accents, varieties, script choices and code-switching signal, discussed respectfully.
- **Frames by label:** variety names (普通话, 国语, 华语).
- **Register boundary:** sensitive; neutral framing.
- **Teach and test:** discussion tasks. Mastery: explains the three names for Mandarin neutrally. Profile: O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** official, legal, diplomatic language and set phrases.
- **Frames by label:** set phrases recognised.
- **Register boundary:** recognition and reading; neutral.
- **Teach and test:** reading official statements. Mastery: paraphrases one in plain Chinese. Profile: O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Chinese speakers and others across expectations (face, directness, hospitality).
- **Frames by label:** softening and explaining frames.
- **Register boundary:** respectful, no stereotypes.
- **Teach and test:** mediation simulation. Mastery: both sides' expectations explained. Profile: O.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; the map's § Pronunciation inventory notes and § Contrast notes are the
fuller source [V-doc: `docs/curriculum/zh.md`].

**Inventory.**
- **Syllable structure:** (initial) + final + tone; about 400 toneless syllables and about
  1,300 with tones. No consonant clusters; codas only -n, -ng (and the -r of erhua).
- **Initials (21):** unaspirated/aspirated pairs b/p, d/t, g/k, z/c, zh/ch, j/q; fricatives f,
  s, sh, x, h ([x]); nasals m, n; laterals and approximants l, r. Three sibilant series: dental,
  retroflex, alveolo-palatal (j q x only before i and ü).
- **Vowels and finals:** i, u, ü, a, o, e (back unrounded), the two apical vowels written -i,
  diphthongs and triphthongs, nasal finals -n and -ng.
- **Tones:** 1 high level (55), 2 rising (35), 3 low dipping (214, realised low 21 before other
  tones), 4 high falling (51), neutral (pitch set by the preceding tone). Tone is lexical and
  carries meaning on every syllable.
- **Sandhi:** 3+3 → 2+3; 一 and 不 changes; erhua alters finals; neutral tone on particles and
  many second syllables.

**Hard contrasts per native language** (concepts keyed by id):
- **en:** tones flattened under intonation (`four-tones`, `sentence-intonation-and-tones`);
  aspiration heard as voicing (`aspiration-contrast-zh`): word-initial English b/p map fairly
  well onto pinyin b/p, but learners may voice b d g between vowels and must learn the same
  contrast for z/c, zh/ch and j/q (review A8); q, x, c, zh and ü misread from
  English spelling (`script-pinyin-initials`, `mandarin-vowels-u-umlaut-e`). Heritage learners:
  strong tones and listening, Cantonese tone categories may interfere, characters weak.
- **es:** no lexical pitch; unaspirated p t k transfer positively to b d g; one sibilant series
  against three; j read as [x].
- **hi:** aspiration contrast transfers (positively) but voicing is added; retroflex stops help
  locate zh ch sh but Mandarin retroflexes are sibilants; no tone.
- **pt-BR:** nasal vowels replace -n/-ng codas (`nasal-finals-n-ng`); x read [ʃ], which lies
  between pinyin x [ɕ] and sh [ʂ]: a usable start for both, needing spread lips for x and a
  curled tongue for sh (review A16); no aspiration, so pinyin b d g sound like Portuguese p t k;
  no tone.
- **fr:** ü transfers positively but u is misread as [y]; j, ch, sh, x read the French way; no
  aspiration, so pinyin b d g sound like French p t k; phrase-final rise competes with tone 4.

**Connected speech.** Tone-range compression in unstressed syllables and fast speech; merged
syllables in frequent words (`connected-speech-reductions`); 3rd-tone chains regroup by
phrase; erhua in northern speech; final particles take the sentence's emotional pitch.

**Intonation.** Questions are marked by particles and question words, so a question-intonation
concept is not needed; echo questions rise overall (`sentence-intonation-and-tones`). Focus and
emotion are carried by pitch range and duration, with tones kept (`prosody-and-stress-zh`,
`expressive-intonation`).

**Script–sound mapping.** Characters do not encode sound; the sound component (`script-phonetic-series`)
is a partial hint. Pinyin is the reading aid, faded per character and per reading for
polyphones; pinyin is generated by pypinyin and g2pW, never by the LLM [V-doc:
`docs/languages/zh.md` §E.2]. Reading aloud is scored as character error rate after converting
to simplified [V-doc: §E.3].

**What ASR and TTS can and cannot do.**
- ASR (Mandarin is well supported by the major recognisers [V-doc: `docs/languages/zh.md` §4])
  outputs characters, not tones: it uses context to output the intended word even when the tone
  was wrong, so **a transcript cannot score most tone errors**, aspiration, apical vowels, sandhi
  or erhua (map § Pronunciation inventory notes [V-doc]). A transcript can weakly catch a tone or
  initial error that produces another word the recogniser prefers, only when decoding is not
  biased to the expected answer.
- Tones need an F0-based tone scorer aligned by syllable (AISHELL-3 tone labels are a training
  candidate [V-doc: `docs/languages/zh.md` §2.1]).
- TTS: mainland standard voices are good; Taiwan-accented voices exist separately [V-doc]. TTS
  can mis-read polyphones and 一/不 sandhi; reference audio for drills is checked against the
  pypinyin/g2pW reading.

**What the pronunciation card must show.** Characters with pinyin and tone marks (tone colours
optional, never the only cue); the tone contour as a pitch trace; for drills, the learner's F0
trace over the reference; a sandhi note where the spoken tone differs from the written one;
the initial series and aspiration diagram for problem initials; audio at slow and natural speed;
and the Taiwan variant as "also correct" where the features of
`taiwan-and-southern-accent-recognition` apply.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: wordfreq `zh` (data CC BY-SA 4.0, code Apache-2.0)

- **What it is:** Robyn Speer's wordfreq, version 3.1.1 installed today. Its Chinese list blends
  seven sources: Wikipedia, subtitles, news, books, web, Twitter and a "Miscellaneous" list
  [V: README source table row "Chinese zh [3] 7 Yes │ Yes Yes Yes Yes Yes Yes - Jieba", read
  today]. The subtitles domain is "OPUS OpenSubtitles 2018 and SUBTLEX" [V]. Chinese is
  tokenised with jieba [V: README].
- **Licence, quoted at the source today (9 Dec 2026,
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, section "License"):**
  "`wordfreq` is freely redistributable under the Apache license (see `LICENSE.txt`), and it
  includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike
  4.0 license (<https://creativecommons.org/licenses/by-sa/4.0/>)." LICENSE.txt is the Apache
  License 2.0, "Copyright 2022 Robyn Speer" [V].
- **SUBTLEX-CH inside wordfreq, quoted today:** "I (Robyn Speer) have obtained permission by
  e-mail from Marc Brysbaert to distribute these wordlists in wordfreq, to be used for any
  purpose, not just for academic use, under these conditions: Wordfreq and code derived from it
  must credit the SUBTLEX authors. It must remain clear that SUBTLEX is freely available data."
  [V]. This matters for Chinese: the stand-alone SUBTLEX-CH download states no commercial
  licence (map Sources [V-doc]), and its word frequencies **as included in wordfreq** come with
  this permission. The permission is "to distribute these wordlists in wordfreq", on condition
  that "Wordfreq and code derived from it must credit the SUBTLEX authors"; whether it covers a
  re-ranked table used or shipped outside wordfreq is **an open question for counsel** (§5),
  not a settled any-purpose permission (review B6) *(judgement)*. Okiri still does not use the stand-alone SUBTLEX-CH files
  (including the character list the map measured) as a shipped or ranking source.
- **OpenSubtitles inside wordfreq:** "may be used with attribution to OpenSubtitles" [V].
- **Commercial use:** allowed; CC BY-SA has no NonCommercial term [V-doc:
  `vocabulary-frequency-plan.md` §1.2].
- **Three conditions read today that shape Okiri's use** [V]:
  1. The data is frozen: "the data is unlikely to be updated again" (README, top). Words that
     appeared after about 2021 (much of `internet-slang-recognition` and newer tech words) are
     missing or under-ranked; the caption pool fills the gap.
  2. The README's question "Can I convert wordfreq to a more convenient form for my purposes,
     like a CSV file?" is answered in full: "No. The CSV format does not have any space for
     attribution or license information, and therefore does not follow the CC-By-SA license.
     Even if you tried to include the proper attribution in a header or in another file,
     someone would likely just strip it out." [V, re-read 9 Dec 2026 by the resolver]. The
     author rules out header attribution too. CC BY-SA 4.0 §3(a)(2) allows attribution "in any
     reasonable manner" [I], so this is the author's stated position, not a licence term, but
     Okiri follows it: wordfreq-derived ranks stay server-side (4.6, review B6).
  3. The Chinese "Miscellaneous" source is "a free wordlist that comes with the Jieba word
     segmenter, whose provenance we don't really know". jieba's repository LICENSE is MIT
     ("Copyright (c) 2013 Sun Junyi") [V, read today], so the file is distributed under MIT by
     its authors, but its upstream provenance is unknown: **a residual risk for counsel** (§5).
  Also: Chinese is stored as "Oversimplified Chinese" (every traditional character replaced by
  its simplified equivalent, "*even if* they would not be written that way in context") [V];
  Okiri's normalisation (4.4) is compatible with this.
- **Measured today** [V computed: wordfreq 3.1.1, `get_frequency_dict('zh', wordlist='large')`]:
  334,609 forms; the top 1,000 forms carry 62.2% of the list's token frequency, 2,000 carry
  71.4%, 3,000 carry 76.4%, 5,000 carry 82.0%, 10,000 carry 88.4%. Of the top 5,000, 119 are
  non-Han (digit placeholders such as 00, Latin tokens), 1,078 are one character and 3,586 two
  characters. The list is **written-skewed**: its top 40 include 与, 年, 中国, 被 and 而, and
  character frequencies derived from it give the top 300 characters only 66.2% coverage, against
  77.3% on SUBTLEX-CH [V-doc: map] and 75.7% on the spoken companion below [V computed].
- **Against HSK 3.0** [V computed: `hsk30.csv` matched to wordfreq ranks]: median wordfreq rank
  of the words at HSK level 1 is 1,193; level 2, 1,977; level 3, 1,837; level 4, 4,000; level 5,
  4,463; level 6, 5,632; levels 7–9, 12,429. Only 227 of the 497 distinct HSK level-1 words are
  in wordfreq's top 1,000.
- **Why wordfreq is primary despite the written skew** *(judgement)*: it is the only checked
  segmented Chinese word list whose overall data licence (CC BY-SA 4.0, commercial use allowed)
  is stated, with explicit permissions for SUBTLEX and OpenSubtitles; its other component
  sources (Twitter, Google Books Ngrams, OSCAR, NewsCrawl, the jieba wordlist) are not
  individually licensed in the README (review B8); it is multi-genre (B2+ reading
  needs written frequencies); and the written skew is corrected by blending with the spoken
  companion (4.2) under the same licence. The vocabulary plan's reasons for not using wordfreq
  for French (it has a lemmatised CC BY-SA alternative, Lexique) do not apply: Chinese has no
  inflection to lemmatise and no Lexique equivalent [V-doc: `vocabulary-frequency-plan.md` §1.3].

### 4.2 Spoken companion, fallback and other sources

| Source | Role | Licence checked today | Consequence |
|---|---|---|---|
| **FrequencyWords `zh_cn` 2018** (OpenSubtitles 2018, 50,000 words; the counts in the 50k list sum to 81,775,831 tokens, and every coverage figure is within that truncated list, not the whole corpus [V computed]) | **Spoken companion**, blended with wordfreq for word ranks (weight set in 4.5); **primary for character ranks**; **fallback** for words if counsel rejects wordfreq's Jieba component | README: "MIT License for code. CC-by-sa-4.0 for content." LICENSE: MIT, "Copyright (c) 2016 Hermit Dave" [V, https://github.com/hermitdave/FrequencyWords, read today] | Same licence as wordfreq, so one blended CC BY-SA 4.0 table. Data is word-segmented; 130 of its top 1,000 entries are non-Han (124 Latin-only), mostly English tokens from bilingual subtitles [V computed; recounted by reviewer B], removed in 4.4. Top-1,000 overlap with wordfreq: 511 [V computed] |
| **Okiri caption pool** (+ ASR transcripts) | **Long-term primary** once ≥ 3M characters of native-made captions [V-doc: `docs/languages/zh.md` §2.1] | Counting only, never redistributed [V-doc] | Counts are Okiri's own facts; ranks server-side |
| **WenetSpeech** transcripts (10,000+ h; YouTube and podcasts; drama 43.36%, reading 11.1%, interview 9.38%, news 8.68% …) | Seed for the pool-era spoken ranking; no share-alike | OpenSLR SLR121 page: "License: Creative Commons Attribution 4.0 International License (CC BY 4.0)" [V, https://www.openslr.org/121/, read today]. Download needs a Google form and password from wenet.org.cn; the form's own terms were **not** read today | Attribution only if the form adds no restriction; to be checked before download |
| **HSK 3.0 lists** (`hsk30` dataset) | Level check and pinned lists, not a frequency source | Dataset MIT ("Copyright (c) 2023 Ivan Krasilnikov") [V, LICENSE read today]; the standard itself is a government standard [I] | No share-alike |
| **CC-CEDICT** | Segmenter dictionary and gloss cross-check | "licensed under a Creative Commons Attribution-ShareAlike 4.0 International License" [V, https://www.mdbg.net/chinese/dictionary?page=cc-cedict, read today] | Its own share-alike file, kept separate from the rank table |
| **UD_Chinese-GSDSimp** | Gold segmentation check | README metadata "License: CC BY-SA 4.0" [V, read today] | Internal testing only, nothing shipped |
| **SUBTLEX-CH** (stand-alone download) | Internal check only | No commercial licence stated [V-doc: map Sources] | Never shipped or used as the only ranking; its word data reaches Okiri only through wordfreq's permission |
| **Leipzig Corpora Collection (Chinese)** | Would be a no-share-alike written cross-check | **Not verified:** the download page served an Anubis anti-bot challenge today [V: failure] | Cleared only when a person opens the terms page or Leipzig confirms |

**Why FrequencyWords' content licence is relied on** (review B7). Its upstream, OPUS
OpenSubtitles, has no formal licence (`vocabulary-frequency-plan.md` §1.1 [V-doc]), and the
readiness brief marks OpenSubtitles `zh_cn` "Subtitle rights unclear … down-weighted"
(`docs/languages/zh.md` §2.1, row 10 [V-doc]). Okiri relies on it only as counts (facts about the
subtitles, never the text), released by the list's author under CC BY-SA 4.0, alongside
wordfreq's statement that OpenSubtitles data "may be used with attribution to OpenSubtitles" [V].
That is an interim, server-side ranking source until the pool reaches 3M characters, and the
switch from the brief's plan (pool plus WenetSpeech) is an **owner decision still open** (§5
item 2) *(judgement)*.

### 4.3 Segmenter and lemmatiser, and their licences

- **No lemmatisation in the European sense** [V-doc: `docs/languages/zh.md` §E.1]: the unit is
  the segmented word. Separable verbs split in text link back to the whole verb; reduplicated
  forms link to the base; A-not-A links to the verb; erhua forms link to the base word, except
  the place words and the reviewed list in 4.4.
- **Counting segmenter: jieba 0.42.1** (MIT [V: LICENSE read today; PyPI metadata "License:
  MIT" seen at install]), because wordfreq's Chinese units are jieba's: re-counting pool text
  with the same segmenter keeps the blend consistent *(judgement)*. FrequencyWords units come
  from OPUS tokenisation, not jieba, so before blending units are matched by string; a
  FrequencyWords unit that jieba would split is mapped to jieba's units when all of them are in
  wordfreq, and dropped otherwise (review B13) *(judgement)*.
- **Display and tap segmenter: spacy-pkuseg** (LICENSE: MIT, "Copyright (c) 2020 ExplosionAI
  GmbH, 2018-2019 pkuseg authors" [V, read today]) with the learner dictionary layered on top
  [V-doc: `docs/languages/zh.md` §E.1]. Where jieba and pkuseg disagree on a top-5,000 unit,
  the learner dictionary decides.
- **Learner dictionary:** CC-CEDICT (CC BY-SA 4.0 [V]) plus the HSK 3.0 word list (MIT [V]) plus
  pool-attested phrases, as a separate share-alike data file.
- **Avoid:** THULAC, LTP, zhconv (licences unsuitable [V-doc: `docs/languages/zh.md` §E.1]).

### 4.4 Normalisation

1. Unicode NFKC for full-width Latin and digits and Kangxi radical code points; NFC for
   comparison [V-doc: `docs/languages/zh.md` §E.3].
2. **Script:** everything converted to simplified with OpenCC (traditional → simplified only,
   phrase-level tables) [V-doc: §E.3], matching wordfreq's "Oversimplified Chinese"; FrequencyWords
   `zh_cn` is already simplified.
3. **Variant characters:** after OpenCC's phrase-level conversion, fold only compatibility and
   z-variants. Never fold simplified 著 into 着: 著 is a standard simplified character (著名,
   显著, 著作 zhù), and OpenCC already converts traditional 著 to 着 in context; never fold
   台/臺 blindly either (review A7). `docs/languages/zh.md` §E.3 still lists 着/著 and 台/臺 as
   folded variants; that file's owner is asked to change it (§5).
4. **Removed from the vocabulary ranks and pinned as grammar:** aspect particles 了, 过, 着;
   structural 的, 地, 得; sentence-final particles; measure words (pinned with numbers); pronouns
   and demonstratives.
5. **Merged:** separable verbs and their split forms; reduplications to the base; erhua place
   words with their -里 forms (哪儿 with 哪里, 这儿 with 这里, 那儿 with 那里), never 哪儿 with 哪,
   which means "which" (review A7); other erhua forms to the base, except a reviewed list of
   erhua words whose meaning differs from the base (头儿 "boss", 信儿 "news", 眼儿 "small hole",
   白面儿), which are never merged; A-not-A to the verb.
6. **Excluded:** digit placeholders (00, 0000), Latin-only tokens and English words from
   bilingual subtitles (130 in FrequencyWords' top 1,000 [V computed]), emoji, and proper names;
   transliteration characters (斯, 克, 尔 rank 1,337, 1,464 and 1,437 as words in wordfreq [V
   computed]) are filtered from the **character** ranks when they occur only in names. Latin
   letter words natives use as Chinese words (WiFi, App, PPT, K歌) are kept and tagged
   (`loanwords-and-letter-words`).
7. **Hand-pinned, not ranked:** numbers and measure words, particles, kinship and address
   terms, greetings and set phrases, festival words in season.
8. **Audit before use:** the top 3,000 blended units are reviewed by two AI reviewers for
   segmentation errors (jieba units against pkuseg and the learner dictionary) and for
   written-genre outliers, with HSK level as a tie-breaker *(judgement)*.

### 4.5 Rank bands per level

Blend for **words**: score = 0.6 × Zipf(FrequencyWords `zh_cn`) + 0.4 × Zipf(wordfreq `zh`) up to
B1, then 0.4 / 0.6 from B2, when reading weighs more *(judgement; tune against the pool)*.
**Characters** are ranked from FrequencyWords `zh_cn` (character frequency weighted by word
frequency): its top 300 characters cover 75.7% of character tokens, 700 cover 88.3%, 1,200
cover 94.5%, 1,900 cover 97.8%, 2,800 cover 99.2% [V computed], close to the map's SUBTLEX-CH
figures (77.3 / 89.7 / 95.7 / 98.7 / 99.7% [V-doc: map]), so the map's character targets hold
on a source whose content licence is stated (but see 4.2 on its upstream).

| Level | Word rank band (after 4.4) | Cumulative receptive words (map) | Characters (cumulative, map) |
|---|---|---|---|
| A1 | 1–600 | ~600 | 300 |
| A2 | 601–1,500 | ~1,500 | 700 |
| B1 | 1,501–3,000 | ~3,000 | 1,200 |
| B2 | 3,001–5,500 | ~5,500 | 1,900 |
| C1 | 5,501–8,500 | ~8,500 | 2,800 |
| C2 | 8,501–11,000+ | ~11,000+ | 3,500+ |

The bands are planning numbers [V-doc: map § Vocabulary targets]; thematic concepts pull
lower-ranked words forward with a note (mobile payment, metro, festival and kinship words).
HSK 3.0 levels are a check: a word at HSK level 1–2 outside the A1–A2 band is reviewed, not
moved automatically (the median HSK level-1 word ranks 1,193 in wordfreq and 930 in
FrequencyWords [V computed]).

### 4.6 The share-alike consequence

Following `vocabulary-frequency-plan.md` §1.2 [V-doc]:
- **Server-side rank only** (Supabase `word_frequency`, hidden by RLS; clients get "teach these
  next" or per-clip band shares): nothing is shared, so share-alike is not triggered;
  attribution is still given in the app's Sources screen *(judgement)*.
- **The plan is server-side only** for every rank derived from wordfreq (review B6). If a
  bundled table is ever wanted, it is built from FrequencyWords alone or after counsel has
  answered §5 item 4, ships in a format that carries the licence inside the data (for example a
  JSON file with licence and attribution fields), and follows the next bullet.
- **A derived word- and character-rank table bundled in the app (only on the conditions
  above):** that file, and only that file, is released under CC BY-SA 4.0 with attribution to wordfreq (Robyn Speer) and its
  sources (Wikipedia, OpenSubtitles, the SUBTLEX authors with the statement that SUBTLEX is
  freely available data, the web, news, books, Twitter and the jieba wordlist) and to
  FrequencyWords (Hermit Dave) and OpenSubtitles; a statement that it was modified (re-segmented,
  filtered, blended, re-ranked); a licence link; and the same file published at a public URL
  without DRM. A CSV with a header would not meet the wordfreq author's stated position (4.1,
  condition 2), so no CSV format is used.
- **WenetSpeech counts** (CC BY) may later be combined into the same CC BY-SA table (CC BY
  material may be adapted under CC BY-SA) [I]; pool counts are Okiri's own.
- **CC-CEDICT** glosses and the learner dictionary are their own CC BY-SA file; Okiri's own
  glosses live in a separate file keyed by word, so the share-alike boundary stays around the
  rank table and the dictionary file.
- **Not affected:** app code, lesson content, Okiri-written glosses, the backend, learner data.
- **For counsel** (`vocabulary-frequency-plan.md` §1.5): the same "substantial portion" question
  as French, plus the jieba-wordlist provenance (4.1, condition 3).

---

## §5 Open questions and owner decisions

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
2. **Frequency source change** (review B7). Notes §4 makes wordfreq `zh` blended with
   FrequencyWords `zh_cn` the interim word source and FrequencyWords `zh_cn` the interim
   character source, until the caption pool reaches 3M characters of native-made captions. The
   readiness brief (`docs/languages/zh.md` §2: pool plus WenetSpeech, OpenSubtitles
   down-weighted for unclear rights) and `docs/curriculum/README.md` ("zh from SUBTLEX-CH")
   name other sources. The owner decides; the map's character plan (step 1) now points here.
3. **`docs/curriculum/README.md`** lists zh at 232 concepts (70/52/41/30/23/16). It should read
   257 (71/64/51/32/23/16), with 221 counted for level-up. Outside this session's files.
4. **For counsel:** (a) wordfreq's jieba wordlist has unknown upstream provenance (README);
   (b) whether the SUBTLEX permission ("to distribute these wordlists in wordfreq") covers a
   re-ranked table used or shipped outside wordfreq (4.1); (c) whether FrequencyWords' CC BY-SA
   content claim can be relied on given the unlicensed OpenSubtitles upstream (4.2); (d) the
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
   adopt the erhua rule of 4.4 item 5 (哪儿 with 哪里, never with 哪).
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
13. **Mastery thresholds.** The profile defaults in §2 apply wherever a block gives no count;
    per-concept thresholds are to be tuned from learner data. The F0 tone scorer, when it ships,
    adds imitation evidence to profile P (§2).

---

## §6 Sources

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
