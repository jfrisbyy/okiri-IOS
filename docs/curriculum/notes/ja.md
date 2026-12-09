# Japanese (ja): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B) of the 24-hour push, 9 December 2026, with
the resolver pass applied the same day (every change and its reason: `docs/curriculum/reviews/ja.md`).
Format: `docs/curriculum/notes/README.md`, the interim format; `notes/README.md` is now marked
superseded by `docs/languages/STANDARD.md` (session 7), so this file is due for migration. AI only: written by Claude, to be checked by two
independent AI reviewers in `docs/curriculum/reviews/ja.md`. No native speaker or
Japanese-language teacher has reviewed it, and none is assumed.

**Variety taught** (from the map, `docs/curriculum/ja.md`): Standard Japanese as spoken in
Tokyo (共通語), polite です/ます style produced first, plain style from A2, keigo recognised at
B1 and produced at B2; Kansai and other regional speech recognised from B2 and C1. Script:
kana, Jōyō kanji (2010) as the production ceiling, furigana fading per word, romaji only
inside the script track.

**What was verified today (9 December 2026):**
- The map validates after this session's revision: 259 concepts after the author pass and
  267 after the resolver pass, "OK" from `validate.py` both times [V computed,
  `docs/curriculum/ja.md`].
- Resolver, re-checked today at the source: the wordfreq README (licence and CSV sections),
  LICENSE.txt and NOTICE.md; the FrequencyWords 2016 and 2018 Japanese paths (200 and 404);
  wordfreq 3.1.1 coverage recomputed (§4.1); jlpt.jp (maintenance page only) [V].
- The wordfreq README licence section and its Japanese source row, read at the source;
  wordfreq 3.1.1 installed and its Japanese list measured [V, V computed] (§4).
- FrequencyWords README and LICENSE; its Japanese 50k file path returned 404 today [V].
- SudachiDict README licence section, SudachiPy LICENSE file, NINJAL's UniDic
  commercial-use page, the UD_Japanese-GSD LICENSE and Tatoeba's terms of use [V] (§4, §6).
- The Leipzig Corpora Collection pages returned an anti-bot challenge and the download host
  a 403, so Leipzig's licence is **not** verified today [V: the failure itself].
- Everything else about Japanese grammar and sound is [I] (the writer's knowledge) or
  [V-doc] (taken from a named Okiri document), and tagged so.

**The no-invented-sentences rule.** This file contains no Japanese sentences. Forms appear as
labels: particles (は, が), endings (-ます, -てる), patterns with placeholders (N が V-ます),
single citation forms (食べる) and kana or kanji as letters. The same rule was applied to the
map today: about 30 example cells that were invented clauses were replaced by labels
(map header, "Revision (9 Dec 2026, session 8)").

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" means added to the map today.

### Grammar (G)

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

### Pronunciation (P), vocabulary (V), register (R), script (S)

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `japanese-five-vowels`, `japanese-r-flap`, `geminate-consonants`, `moraic-n`, `vowel-devoicing`; **added: `tsu-fu-and-palatal-consonants`**; **resolver added: `voicing-contrast-ja`** (か/が, た/だ, ぱ/ば; affricated ざ and nasal が recognised) | Small against full-size kana (きゃ/きや) is in `script-small-kana-yoon` |
| P2 | Length, pitch accent | `mora-timing`, `vowel-length-contrast`, `pitch-accent-awareness`, `pitch-accent-tokyo`, `pitch-in-compounds-and-phrases` | Pitch accent, not stress or tone |
| P3 | Connected speech | `compound-sound-changes` (rendaku, counter changes), `fast-speech-reductions`, `spoken-contractions`, `vowel-devoicing` | |
| P4 | Intonation | `question-intonation`, `phrase-intonation-ja`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | the 16 A1 `script-` concepts, `script-vertical-text`, `reading-aloud-rhythm` | `script-historical-orthography` (C1) is reading material, not part of the A1 track, although its id has the `script-` prefix (§5) |
| P6 | Regional accents (recognition) | `kansai-ben-recognition`, `regional-dialect-recognition`, `regional-accents` | |
| V1 | Shared vocabulary ids of `can-do.md` §2 | All 39 shared vocabulary ids (and all 103 shared ids of every category) are present at their default levels [V computed: compared against the map today] | No shared id left out |
| V2 | Cumulative lemma target per level | Map § Vocabulary targets: ~1,000 / 2,000 / 3,500 / 6,000 / 10,000 / 15,000+; rank bands in §4 below | Planning numbers |
| V3 | Word formation and collocation | `kango-compounds`, `word-building`, `verb-noun-collocations`, `yojijukugo`, `compound-sound-changes`; added `compound-verbs`, `mimetics-extended` | |
| V4 | Culture-bound vocabulary | `family-vocab` (two sets), `set-phrases-aisatsu`, `names-and-san`, `housing-vocab`, `everyday-admin-vocab`; **added: `annual-events-and-religion-vocab`** | |
| R1 | Address and politeness | `greetings-politeness`, `politeness-levels-overview`, `names-and-san`, `uchi-soto`, `keigo-forms`, `business-keigo`, `polite-requests` | |
| R2 | Spoken vs written, online | `informal-messages`, `online-comments-and-replies`, `online-tone-and-register`, `written-plain-style-dearu`, `headline-grammar-recognition`, `professional-writing-register` | |
| R3 | Varieties, code-switching | `kansai-ben-recognition`, `regional-dialect-recognition`, `social-meaning-of-variation`, `loanwords-and-wasei-eigo`, `first-person-and-speech-styles` | English code-mixing is mostly through loanwords [I] |
| R4 | Strong language and taboo | `strong-language-awareness`, `net-slang-recognition`; rudeness recognition from B1 in `first-person-and-speech-styles` (お前, てめえ) and `imperative-and-prohibitive-forms` (plain imperative addressed to the learner) (resolver) | Rudeness is mostly register and pronouns [I] |
| S1 | Script track | 16 A1 `script-` concepts, `alphabet-and-spelling-aloud`, `script-vertical-text`, the `kanji-set-*` series; **added: `script-historical-orthography`** | Reading gate: `script-kana-reading-fluency`; `script-historical-orthography` is C1 recognition reading; the engine must not treat it as script-track material (§5) |
| S2 | Typing and input | `script-japanese-input` | Romaji, flick and kanji conversion |
| S3 | Reading aids and fading | `script-furigana-reading`; fade rules in the map's § Script track and `docs/non-latin-foundation.md` §4 [V-doc] | Romaji off after the gate; furigana per word |

### Japanese-specific concepts beyond the checklist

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

## §2 Grammar and usage notes, per concept

267 blocks, one per concept id, grouped by level then category in map order. Every form is a
label, never a sentence. Native-language codes: en, es, zh-Hans, hi, pt-BR, fr. All content
claims are [I] unless tagged.

**Mastery evidence (added by the resolver, 9 Dec 2026; review B2–B4).** Every block ends with
an **Evidence** line naming one of the profiles below. The mastery rule is the engine's:
recognition and recall on two different days, and for grammar one productive use
(`docs/curriculum-map.md` §8). A block's own "Mastery:" sentence names the target behaviour and,
where it gives one, its own count and threshold; where it gives none, the profile's defaults
apply. **Default threshold:** 80% over at least 10 items, spread over two days, unless the block
or profile says otherwise *(judgement)*; script and pronunciation discrimination use 85%,
because a confusable pair at 80% is still guessed one time in five.

| Profile | Used for | Lesson path (item type → scorer) | Feed path (`curriculum-map.md` §8) |
|---|---|---|---|
| **S** script | the 16 A1 `script-` concepts and `alphabet-and-spelling-aloud` | hear and pick the kana (recognition), hear and type or trace it (recall), ≥ 85% over 12 items on two days; exact match after NFKC (`docs/non-latin-foundation.md` §2.4) | script cards write evidence for their `script-` id; the feed can prove these fully |
| **G** grammar | every productive grammar concept | day 1 recognition (choice, ≥ 80%); a later day typed recall (blank + accepted variants, exact match after the map's grading notes 3–5); one productive use (typed answer, Say-it or scene), judged by the grader | micro lesson (recognition) + 2 concept-tagged recall quick checks on a later day + 1 of 3 Say-it lines or a Talk/Text scene target with a "correct use" check |
| **V** vocabulary set | thematic vocabulary concepts | per lemma through `VocabularyModel`: recognition (meaning or reading choice) and recall (type the word for a gloss or picture) on two days; the concept is mastered when 80% of its core lemmas pass | tap-to-learn + recall quick checks; Say-it lines optional; the feed can prove these fully |
| **K** kanji set | `kanji-set-a1` … `kanji-set-c2` | map grading note 7: reading items over the set's kanji in real words (choose the reading, choose the word for a reading, read a caption line without furigana), ≥ 85% over a 30-word sample on two days | caption reading without furigana counts under the furigana fade rule (map § Reading aids, rule 2) |
| **P** pronunciation | pronunciation concepts outside the script track | feedback only, outside level-up (D8): discrimination listening ≥ 85% over 20 items on two days; Say-it lines scored by transcript only where the error changes the word; phoneme and prosody scoring later | Say-it lines that isolate the sound |
| **F** phrasing and register, A1–B1 | functional frames | the frame recognised in a situation (day 1); recalled on a later day (choose or type the frame for a new situation); production in a Talk/Text scene or Say-it line where the block names one, judged by the LLM rubric for frame and register (pass/fail) | micro lesson + recall quick check + a scene target naming the concept |
| **O** open task, B2–C2 | phrasing and register above B1, and long tasks | two tasks on different days scored by a four-criterion LLM rubric (task fulfilment, accuracy, register, cohesion or interaction; 0–4 each; pass ≥ 11/16 with no criterion below 2) | spoken tasks can be proved by a Talk scene with the same rubric; long written tasks cannot be proved on the feed (said in the block and logged in §5) |
| **R** recognition only | the ids on the map's recognition-only list | listening or reading multiple choice, ≥ 80% over 10 items on two days; no production asked | micro lessons and recognition quick checks prove these fully |

**Rendering rule before the kana gate** (review B7). Grammar starts after
`script-hiragana-group-1` and `script-particle-spellings` (`sov-predicate-final` depends on
them, as does `greetings-politeness` on the first group). Vocabulary concepts have no script
prerequisite, so on the lesson path, as in feed captions (map § Reading aids, romaji rule 2), any
word whose kana are not yet proved carries a romaji line under it until they are; romaji never
appears over kanji, and `kanji-set-a1` waits for `script-furigana-reading`.

### A1

#### `sov-predicate-final` · A1 · grammar
- **Form:** labels N は N を V-ます; the predicate (verb, adjective, or noun + です) is last; particles follow their phrase.
- **Meaning and use:** fixed predicate-final order with free order before it; known subjects and objects omitted. Holds in every register.
- **Typical errors:** en, es, pt-BR, fr, zh-Hans: verb placed second (SVO transfer); particles placed before the noun. hi: positive transfer (SOV with postpositions).
- **Teach and test:** taught through tiles: reorder phrase blocks around a fixed final predicate; recognition (pick the well-formed order), recall (build from tiles), production (spoken answer graded for predicate position). Mastery: predicate-final in 9 of 10 free answers.
- **Evidence:** profile G (§2 preamble).


#### `copula-desu` · A1 · grammar
- **Form:** N です, N じゃないです / N じゃありません (speech), N ではありません (formal writing), N でした; plain だ comes at A2.
- **Meaning and use:** identity and classification; also the polite tail of adjective predicates. です is not "to be" for existence (that is `existence-aru-iru`).
- **Typical errors:** en, fr, es: です used for existence or there-is statements, or after a に phrase (where いる/ある is needed); note that X は [place] です for where something is, is correct and common, and is taught as the contrast; doubled copula after i-adjectives in the negative (高いじゃない for 高くない).
- **Teach and test:** chunk first (N です), then negative and past as a paradigm card; recognition of the three negative variants; production in self-introduction; contrast card: X は [place] です against [place] に X があります/います. Mastery: correct negative and past in polite style unprompted.
- **Evidence:** profile G (§2 preamble).


#### `topic-particle-wa` · A1 · grammar
- **Form:** は, written with the kana は, said wa.
- **Meaning and use:** marks the topic (what the sentence is about), sets or shifts the frame, introduces oneself; contrast comes at B1 (`wa-ga-contrast-and-focus`).
- **Typical errors:** all native languages: は used on every first noun, including question words (誰は) and new information; writing わ for the particle.
- **Teach and test:** paired with `subject-particle-ga` from the first week through set frames (私は…, これは…); recognition of the は/が choice in heard pairs; productive self-introduction. Mastery: no は after question words; は spelled with は.
- **Evidence:** profile G (§2 preamble).


#### `subject-particle-ga` · A1 · grammar
- **Form:** が; with ある, いる, 好き, 分かる, できる, ほしい and after question words (誰が, 何が).
- **Meaning and use:** new information and the subject of existence, liking, ability and need; the wa/ga choice returns at B1.
- **Typical errors:** en, fr: を for the object of 好き and 分かる; は after question words; が dropped where it is required in polite speech.
- **Teach and test:** taught as part of fixed predicates (N が好き, N がある) before the general rule; minimal-pair recognition with は. Mastery: が with the A1 stative predicates in production.
- **Evidence:** profile G (§2 preamble).


#### `object-particle-o` · A1 · grammar
- **Form:** を, said o; written with を.
- **Meaning and use:** direct object of action verbs; also the route of motion (N を歩く, N を渡る) and the place left (N を出る, N を降りる, N を卒業する), recognised at A1 and produced from A2 in travel tasks. Often dropped in casual speech.
- **Typical errors:** を used with 好き and 分かる; から for the place left with 出る and 降りる (all groups); お written for the particle; hi speakers sometimes mark animate objects with に (transfer of को) [I].
- **Teach and test:** taught with the first ます verbs; spelling item (を not お) in the script track; recall in short orders. Mastery: を for objects of A1 action verbs, を not used with stative predicates.
- **Evidence:** profile G (§2 preamble).


#### `particles-ni-e` · A1 · grammar
- **Form:** に (goal, location of existence, clock times, dates, days of the week optional), へ said e (direction); no particle after relative time words (今日, 明日, 毎日).
- **Meaning and use:** where you go, where something is, when; へ is slightly more written and directional.
- **Typical errors:** に after 今日 and 明日 (all groups); に for the place of an action (for で); え written for へ.
- **Teach and test:** contrast cards: time words with and without に; place cards に (exist, go) against で (do). Mastery: 8 of 10 in a mixed に/で/zero item set.
- **Evidence:** profile G (§2 preamble).


#### `particle-de` · A1 · grammar
- **Form:** で for the place of an action and for means (バスで, 日本語で).
- **Meaning and use:** the scene of an activity and the instrument or language used.
- **Typical errors:** で with いる and ある for where things are (for に); に for the place of eating, studying or working; es and pt-BR map both to *en* and choose at random.
- **Teach and test:** taught after に as a contrast pair with the verb deciding; picture items (action vs existence). Mastery: correct に/で choice in free production about daily life.
- **Evidence:** profile G (§2 preamble).


#### `particle-no` · A1 · grammar
- **Form:** N の N (possession, origin, attribute); の as a pronoun for a known noun (赤いの).
- **Meaning and use:** links nouns; the modifier always comes first.
- **Typical errors:** en, es, fr, pt-BR: order reversed (book-of-me); の inserted after an i-adjective before a noun (高いの本); zh-Hans maps の to 的 and adds it after adjectives.
- **Teach and test:** tile ordering; contrast with `adjectives-before-nouns-ja`. Mastery: no の between i-adjective and noun, correct head-final order.
- **Evidence:** profile G (§2 preamble).


#### `particles-to-mo` · A1 · grammar
- **Form:** と (and, with: complete list of nouns), も (also, too) replacing は, が, を, added after other particles (にも, でも).
- **Meaning and use:** と joins nouns only, never clauses; も marks inclusion.
- **Typical errors:** と used to join verbs or sentences (en "and"); はも and をも stacked; も placed before the noun.
- **Teach and test:** contrast with `te-form` at A2 for joining actions; substitution drills (は to も). Mastery: と never between clauses; も replacing は/が/を correctly.
- **Evidence:** profile G (§2 preamble).


#### `particles-kara-made` · A1 · grammar
- **Form:** から (from), まで (until, as far as), with times and places; までに (by a deadline) recognised.
- **Meaning and use:** opening hours, journeys, schedules.
- **Typical errors:** から used for origin of a person where の or 出身 is natural; まで and までに confused (all groups).
- **Teach and test:** sign and timetable reading items; recall with times. Mastery: reads opening-hour signs and states a time span.
- **Evidence:** profile G (§2 preamble).


#### `question-particle-ka` · A1 · grammar
- **Form:** sentence-final か in polite style; no inversion; casual questions use rising pitch and no か.
- **Meaning and use:** yes/no and wh-questions in です/ます style.
- **Typical errors:** en, fr: inverted word order; a question mark added with か and falling-only pitch misread; casual か used to friends (sounds rough or rhetorical) [I].
- **Teach and test:** transform statement to question; listening: question or statement by pitch and か. Mastery: polite questions without inversion.
- **Evidence:** profile G (§2 preamble).


#### `question-words-ja` · A1 · grammar
- **Form:** 何 (なに/なん), 誰, どこ, いつ, どう, どうして, なんで (spoken), いくら, いくつ, どれ, どの, どちら.
- **Meaning and use:** placed where the answer would go; なん before d-, t-, n- sounds and counters.
- **Typical errors:** fronting the question word (en, es, fr, pt-BR); なに/なん choice; は after the question word.
- **Teach and test:** answer-slot drills (the answer replaces the question word in place); なに/なん choice items. Mastery: wh-questions with the word in situ and が after subject question words.
- **Evidence:** profile G (§2 preamble).


#### `ko-so-a-do` · A1 · grammar
- **Form:** これ/それ/あれ/どれ, この/その/あの/どの + N, ここ/そこ/あそこ/どこ, こちら series (polite).
- **Meaning and use:** three-way spatial deixis (near speaker, near listener, away from both); こちら series doubles as polite "this person, this way". Discourse use at B2 (`ko-so-a-in-discourse`).
- **Typical errors:** en, es, fr, pt-BR: two-way system transferred, あれ overused; この without a noun; これ before a noun.
- **Teach and test:** picture scenes with speaker and listener positions; pronoun vs determiner tile items. Mastery: correct series and form in scene items.
- **Evidence:** profile G (§2 preamble).


#### `masu-form-present` · A1 · grammar
- **Form:** V-ます, learnt per verb as a chunk (行きます, 食べます, します, 来ます); the verb groups come at A2.
- **Meaning and use:** polite non-past for habits, plans and the future.
- **Typical errors:** zh-Hans: missing inflection, dictionary form used where ます is expected; en: present tense assumed to mean now only (progressive is `te-iru`).
- **Teach and test:** the first productive verb form; recall from picture prompts. Mastery: 30 high-frequency verbs in ます form.
- **Evidence:** profile G (§2 preamble).


#### `masu-past-and-negative` · A1 · grammar
- **Form:** -ました, -ません, -ませんでした.
- **Meaning and use:** saying and posting what one did and did not do; the polite paradigm complete at A1.
- **Typical errors:** -ませんでした mispronounced or cut; past of です after i-adjectives (高いでした) carried over; zh-Hans: time word without verb change.
- **Teach and test:** four-cell paradigm card; diary-style posting task (`simple-online-posts`). Mastery: all four cells for A1 verbs in production.
- **Evidence:** profile G (§2 preamble).


#### `i-adjectives` · A1 · grammar
- **Form:** -い, -くない, -かった, -くなかった, + です for politeness; いい → よくない, よかった.
- **Meaning and use:** adjectives that conjugate themselves.
- **Typical errors:** 高いでした and 高いじゃないです (all groups); いくない for よくない; きれい and 嫌い treated as i-adjectives.
- **Teach and test:** paradigm card with いい as the trap; contrast with `na-adjectives`; sort items (きれい, 有名 are na). Mastery: correct past and negative for 20 i-adjectives, いい included.
- **Evidence:** profile G (§2 preamble).


#### `na-adjectives` · A1 · grammar
- **Form:** 静か, 好き, 有名, きれい + です / じゃないです / でした; な before nouns.
- **Meaning and use:** adjectives that behave like nouns with the copula.
- **Typical errors:** i-adjective endings applied (きれくない); な dropped before nouns; 好き treated as a verb taking を.
- **Teach and test:** taught right after `i-adjectives` with a sorting game; the い-ending traps (きれい, 嫌い) as named exceptions. Mastery: correct class for the A1 adjective list.
- **Evidence:** profile G (§2 preamble).


#### `adjectives-before-nouns-ja` · A1 · grammar
- **Form:** i-adjective + N, na-adjective + な + N, N + の + N.
- **Meaning and use:** attributive modification, always before the noun.
- **Typical errors:** の after i-adjectives (zh-Hans 的 transfer); な dropped; es, fr, pt-BR: adjective after the noun.
- **Teach and test:** tile builds with three connector choices (zero, な, の). Mastery: 9 of 10 in mixed builds.
- **Evidence:** profile G (§2 preamble).


#### `existence-aru-iru` · A1 · grammar
- **Form:** N が あります (things, plants, events), N が います (people, animals); place に; possession with ある.
- **Meaning and use:** there is, is located, have; the animacy split.
- **Typical errors:** です for existence or there-is (X は [place] です for where a known thing is, is correct: the contrast is taught); ある for people and pets (all groups); に/で confusion for the place.
- **Teach and test:** picture scenes sorted by animacy; contrast with です. Mastery: correct verb by animacy, に for location.
- **Evidence:** profile G (§2 preamble).


#### `tai-want-to` · A1 · grammar
- **Form:** V-stem + たい, -たいです, -たくない; ほしい for things (N がほしい).
- **Meaning and use:** the speaker's own wishes; for others use -たがる (`te-hoshii-and-tagaru`, B1).
- **Typical errors:** -たい used for a third person's wishes; を/が both accepted after -たい (both are natural, either is accepted) [I]; ほしい used for actions.
- **Teach and test:** wish lists, travel plans; note that asking a superior "do you want to" with -たい is too direct (B1 note). Mastery: -たい and ほしい chosen correctly in production.
- **Evidence:** profile G (§2 preamble).


#### `kudasai-requests` · A1 · grammar
- **Form:** N をください; fixed chunks of -てください learnt whole before the te-form.
- **Meaning and use:** ordering and simple requests; in shops natives often use N で or N お願いします [I].
- **Typical errors:** ください used for actions without the te-form; over-use of ください where お願いします is more natural.
- **Teach and test:** role-play at a counter (`everyday-transactions`); the te-form is generalised at A2. Mastery: orders with N をください and N お願いします.
- **Evidence:** profile G (§2 preamble).


#### `counters-and-numbers` · A1 · grammar
- **Form:** -つ (things to 10), -人 (ひとり, ふたり), -枚, -本, -杯, -階, -歳, -個, -回, -時間; quantity after N + particle (N を 二つ); approximation with ぐらい/くらい (amount) and ごろ (point in time); more counters, 番目 and ずつ in `counters-extended` (A2).
- **Meaning and use:** Japanese classifiers; the counter chooses by shape or type; sound changes (いっぽん, さんぼん, ろっぽん, はっぽん) are frequent.
- **Typical errors:** number placed before the noun with の everywhere; ひとり/ふたり read as いちにん; sound changes missed; zh-Hans: Chinese measure word meanings transferred (本 differs).
- **Teach and test:** one counter at a time, with real objects; the sound changes as a separate card (`compound-sound-changes`, A2). Mastery: the 8 A1 counters with 1–10 and their sound changes.
- **Evidence:** profile G (§2 preamble).


#### `sentence-final-ne-yo` · A1 · grammar
- **Form:** ね, よ, よね.
- **Meaning and use:** ね seeks or assumes shared feeling; よ informs; very frequent in speech; too many よ sound pushy.
- **Typical errors:** よ to a superior's statement (sounds like correcting them); missing ね, which sounds cold [I]; en speakers use ね as a filler.
- **Teach and test:** listening: which particle fits the speaker's knowledge; production in short reactions. Mastery: ね for agreement, よ for new information in dialogues.
- **Evidence:** profile G (§2 preamble).


#### `omission-and-particle-dropping` · A1 · grammar
- **Form:** dropped subject and object; dropped は, が, を in casual speech (labels).
- **Meaning and use:** natives omit what context gives; dropping particles is casual only.
- **Typical errors:** en, fr: 私は repeated in every sentence; learners drop particles in formal writing after hearing casual speech.
- **Teach and test:** recognition from A1 (who is the subject?); the grader accepts dropping in casual tasks and flags it in formal ones. Mastery: identifies omitted subjects in 8 of 10 short dialogues, and on a later day writes a casual typed reply with natural omission (no repeated 私は) that the grader accepts.
- **Evidence:** profile G (§2 preamble).


#### `everyday-vocab` · A1 · vocabulary
- **Form:** the A1 rank band of the lemma list (§4), with the hand-pinned closed classes (particles, こそあど, numbers, aizuchi) on top.
- **Meaning and use:** scope: the most frequent ~1,000 lemmas, of which the thematic A1 sets below are subsets. Size target: ~1,000 receptive, ~500 productive *(judgement)*.
- **Typical errors:** kanji spelling expected before kana reading is secure; loanwords assumed to keep English meaning.
- **Teach and test:** every entry carries: lemma (Sudachi normalised form), kana reading, accent type (UniDic, shown on tap), word class (verb group, i/na-adjective, する noun), layer (native, Sino-Japanese, loan), politeness tag where relevant, kanji set. Proved by tap-to-learn review and listening recognition; production for the ~500 core. Mastery: per lemma through `VocabularyModel`; the concept counts as mastered when 80% of the ~500 productive core lemmas have passed recognition and recall on two different days (profile V).
- **Evidence:** profile V (§2 preamble).


#### `native-and-sino-numbers` · A1 · vocabulary
- **Form:** いち, に, さん … じゅう; ひとつ … とお; よん/し, なな/しち, きゅう/く; 百, 千, 万.
- **Meaning and use:** Sino-Japanese numbers for money, time, dates and most counters; native numbers to ten for things. Hand-pinned list, not ranked.
- **Typical errors:** し and しち used in counting where よん and なな are normal; 万 missed (en, es, fr, pt-BR group by thousands; zh-Hans has positive transfer).
- **Teach and test:** listening dictation of prices and phone numbers; reading digits aloud. Data per entry: both readings, the contexts each takes. Mastery: numbers to 99,999 by ear and aloud.
- **Evidence:** profile V (§2 preamble).


#### `numbers-time` · A1 · vocabulary
- **Form:** 円, 万円, 時, 分 (ふん/ぷん), 半, 年 月 日 order.
- **Meaning and use:** prices, clock times and dates in Japanese order (year, month, day).
- **Typical errors:** 四時 read よんじ (it is よじ); 九時 read きゅうじ (it is くじ); 分 sound changes; dates in Western order.
- **Teach and test:** sign, receipt and timetable reading; dictation. Data per entry: reading with its sound change. Mastery: reads and says any price and time.
- **Evidence:** profile V (§2 preamble).


#### `family-vocab` · A1 · vocabulary
- **Form:** two sets: 母, 父, 兄, 姉 (own family to outsiders) and お母さん, お父さん, お兄さん (others' family; addressing one's own).
- **Meaning and use:** the uchi-soto split in its first form; お兄さん and お姉さん also address strangers.
- **Typical errors:** お母さん used for one's own mother when talking to outsiders (all groups); 母 used to address one's mother.
- **Teach and test:** two-column cards; situation items (talking about vs to). Data per entry: set (humble/plain or polite), address use. Mastery: correct set chosen by situation.
- **Evidence:** profile V (§2 preamble).


#### `food-drink-vocab` · A1 · vocabulary
- **Form:** about 80 lemmas: dishes, drinks, meals, konbini food, お茶, ご飯 with their fixed prefixes.
- **Meaning and use:** ordering and talking about food; ご飯 also means meal.
- **Typical errors:** prefix dropped (茶 alone sounds odd in speech); loanword meanings shifted.
- **Teach and test:** menu reading with furigana; picture recognition. Data: reading, layer, counter used (杯, 個, 本). Mastery: orders from a real menu photo.
- **Evidence:** profile V (§2 preamble).


#### `home-vocab` · A1 · vocabulary
- **Form:** ~50 lemmas: rooms, furniture, 玄関, 和室, 洋室, everyday objects.
- **Meaning and use:** describing where one lives; shoes off at 玄関.
- **Typical errors:** loanword spelling; ある/いる for objects.
- **Teach and test:** room picture labelling; existence sentences built from tiles (no free sentences in content). Data: reading, counter. Mastery: names 30 home items by ear.
- **Evidence:** profile V (§2 preamble).


#### `colors-vocab` · A1 · vocabulary
- **Form:** 赤い, 青い, 白い, 黒い, 黄色い, 茶色い (i-adjectives) and 緑, 紫, ピンク, グレー (nouns + の).
- **Meaning and use:** colour attributes; 青 covers some greens (traffic light) [I].
- **Typical errors:** 緑い; の dropped after noun colours.
- **Teach and test:** sorting game by class; picture items. Data: word class. Mastery: correct form before nouns.
- **Evidence:** profile V (§2 preamble).


#### `body-vocab` · A1 · vocabulary
- **Form:** ~30 lemmas: 頭, 目, 耳, 口, 手, 足, お腹, 背中; pain with N が痛い.
- **Meaning and use:** saying where it hurts; 足 covers foot and leg.
- **Typical errors:** を with 痛い; 足 range misunderstood.
- **Teach and test:** picture labelling; pharmacy role-play. Mastery: names body parts and pain location.
- **Evidence:** profile V (§2 preamble).


#### `clothing-vocab` · A1 · vocabulary
- **Form:** clothes nouns and the wearing verbs 着る (upper body), はく (lower body, shoes), かぶる (head), かける (glasses), する (accessories).
- **Meaning and use:** dressing and shopping; the verb depends on the body part.
- **Typical errors:** 着る used for every item (all groups).
- **Teach and test:** matching garment to verb; -ている state at A2. Data: verb per garment. Mastery: correct wearing verb for 15 items.
- **Evidence:** profile V (§2 preamble).


#### `weather-vocab` · A1 · vocabulary
- **Form:** 晴れ, 雨, 雪, 曇り, 暑い, 寒い, 暖かい, 涼しい, 梅雨, 台風.
- **Meaning and use:** weather small talk is a standard opener [I]; 暑い vs 熱い (weather vs touch).
- **Typical errors:** 暑い/熱い/厚い kanji confusion; 寒い/冷たい confusion.
- **Teach and test:** forecast reading with icons; contrast cards. Mastery: describes the day's weather.
- **Evidence:** profile V (§2 preamble).


#### `places-town-vocab` · A1 · vocabulary
- **Form:** 駅, 出口, コンビニ, 病院, 銀行, 郵便局, 交番, トイレ, signs (入口, 出口, 改札).
- **Meaning and use:** navigating a town and reading signs.
- **Typical errors:** 入口/出口 misread; loanword vs kanji words for the same place.
- **Teach and test:** sign photos (real signage, not invented text). Data: kanji set, reading. Mastery: reads 20 common signs.
- **Evidence:** profile V (§2 preamble).


#### `directions-vocab` · A1 · vocabulary
- **Form:** 右, 左, 前, 後ろ, 隣, 横, 上, 下, 中, まっすぐ, 角; N の 前 に.
- **Meaning and use:** location by position nouns, not prepositions.
- **Typical errors:** position noun before the reference noun (en "in front of X" order); 隣 and 横 confused.
- **Teach and test:** map tasks; tile builds of N の position に. Mastery: follows and gives simple directions.
- **Evidence:** profile V (§2 preamble).


#### `jobs-vocab` · A1 · vocabulary
- **Form:** 会社員, 学生, 先生, 医者, 店員, エンジニア; address by role (先生, 店員さん).
- **Meaning and use:** introductions; 先生 is not used for oneself.
- **Typical errors:** calling oneself 先生; さん on one's own job.
- **Teach and test:** self-introduction task; address items. Mastery: states own job, addresses staff by role.
- **Evidence:** profile V (§2 preamble).


#### `days-months-seasons` · A1 · vocabulary
- **Form:** 月曜日 … 日曜日, 一月 … 十二月 (四月 しがつ, 七月 しちがつ, 九月 くがつ), irregular days (一日 ついたち, 二日, 二十日 はつか), 春 夏 秋 冬.
- **Meaning and use:** dates and schedules; the irregular day readings are frequent in speech.
- **Typical errors:** よんがつ; いちにち for the 1st; reading 二十日 regularly.
- **Teach and test:** calendar reading; dictation. Data: readings flagged as irregular. Mastery: reads any date aloud.
- **Evidence:** profile V (§2 preamble).


#### `common-adjectives` · A1 · vocabulary
- **Form:** ~60 adjectives with opposites (大きい/小さい, 高い/安い, 高い/低い, 新しい/古い).
- **Meaning and use:** description; 高い has two opposites.
- **Typical errors:** wrong class; 古い used for people (for 年をとった).
- **Teach and test:** opposite pairs; class sorting. Data: class, opposite, accent type. Mastery: 40 adjectives recognised, 20 produced.
- **Evidence:** profile V (§2 preamble).


#### `common-verbs` · A1 · vocabulary
- **Form:** ~80 verbs including する nouns (勉強する, 仕事する).
- **Meaning and use:** core actions; する turns Sino-Japanese nouns into verbs.
- **Typical errors:** する nouns conjugated as nouns; を placement with する nouns (勉強をする and 勉強する both fine).
- **Teach and test:** learnt in ます form at A1, group tagged for A2. Data: verb group, transitivity pair if any, accent type. Mastery: 40 verbs produced in ます form.
- **Evidence:** profile V (§2 preamble).


#### `kanji-set-a1` · A1 · vocabulary
- **Form:** ~100 kanji (numbers, 日 月 年 時 分 人 大 小 中 上 下 本 学 生 先 行 来 見 食 飲 話 聞 読 書 言 …) [V-doc: map § Kanji frequency plan].
- **Meaning and use:** recognised in their A1 words with furigana fading per word; ~80 traced.
- **Typical errors:** reading per character instead of per word (今日); zh-Hans: Chinese forms typed; on/kun confusion.
- **Teach and test:** word-first reading items (choose the reading, choose the word); tracing for ~80. Mastery: reads the A1 words of the set without furigana on two days.
- **Evidence:** profile K (§2 preamble).


#### `script-writing-system` · A1 · pronunciation
- **Form:** hiragana, katakana, kanji; no spaces; horizontal on screens, vertical in print.
- **Meaning and use:** each script's role (grammar and native words, loans and emphasis, content words).
- **Typical errors:** expecting spaces; assuming kanji must be learnt before reading anything; zh-Hans: assuming kana are optional.
- **Teach and test:** one sound-first card sequence; recognition: which script is this token. Scored by recognition only (D8 excludes it from level-up). Mastery: sorts tokens by script.
- **Evidence:** profile S (§2 preamble).


#### `script-hiragana-group-1` · A1 · pronunciation
- **Form:** い は の た に な て し を る か と す ま こ う れ ん ら く [V-doc: map, Tatoeba order computed 8 Dec].
- **Meaning and use:** the 20 most frequent hiragana; they spell the particles and です/ます.
- **Typical errors:** reading by romaji rather than sound; る/ろ and は/ほ before the contrast lesson.
- **Teach and test:** sound first, then shape; tracing; romaji under a letter for its first three exposures. Mastery: each letter proved in two recognition items.
- **Evidence:** profile S (§2 preamble).


#### `script-hiragana-group-2` · A1 · pronunciation
- **Form:** the remaining 26 basic hiragana in frequency order.
- **Meaning and use:** completes the gojūon; the table is shown as a map afterwards.
- **Typical errors:** ぬ/め, ね/れ/わ, さ/ち/き confusion.
- **Teach and test:** as group 1; confusable members split across lessons. Mastery: all 46 recognised at speed.
- **Evidence:** profile S (§2 preamble).


#### `script-dakuten-handakuten` · A1 · pronunciation
- **Form:** ゛ (か→が, さ→ざ, た→だ, は→ば), ゜ (は→ぱ); じ/ぢ and ず/づ homophones.
- **Meaning and use:** voicing changes meaning; ぢ and づ appear mainly in rendaku and a few words.
- **Typical errors:** marks omitted in writing; は-row voicing read as h; ぢ/づ chosen for じ/ず in typing.
- **Teach and test:** `build` cards (kana + mark); minimal-pair listening (か/が). Mastery: reads and types voiced kana.
- **Evidence:** profile S (§2 preamble).


#### `script-small-kana-yoon` · A1 · pronunciation
- **Form:** small ゃ ゅ ょ after i-row kana; one mora (きゃ) against two (きや).
- **Meaning and use:** palatalised syllables; size changes the word.
- **Typical errors:** full-size kana typed; きょ read as two beats.
- **Teach and test:** size contrast items; beat counting. Never folded in grading [V-doc: languages/ja.md §E.3]. Mastery: reads and types yōon correctly.
- **Evidence:** profile S (§2 preamble).


#### `script-sokuon-and-long-vowels` · A1 · pronunciation
- **Form:** small っ; long vowels spelt with a vowel letter (ああ, いい, うう, えい/ええ, おう/おお); ー in katakana.
- **Meaning and use:** both add a mora and change meaning.
- **Typical errors:** えい read e-i; おう read o-u; っ omitted.
- **Teach and test:** beat-tapping with spelling; minimal pairs by label (short/long, single/geminate). Mastery: spells long vowels and っ in dictation.
- **Evidence:** profile S (§2 preamble).


#### `script-particle-spellings` · A1 · pronunciation
- **Form:** は (wa), へ (e), を (o) as particles.
- **Meaning and use:** historical spellings kept for three particles; こんにちは keeps は.
- **Typical errors:** わ, え, お written for the particles (never folded in grading).
- **Teach and test:** dictation of particle phrases. Mastery: correct particle spelling in typed answers.
- **Evidence:** profile S (§2 preamble).


#### `script-hiragana-confusables` · A1 · pronunciation
- **Form:** さ/ち/き, ぬ/め, ね/れ/わ, る/ろ, は/ほ, い/り, こ/に/た, う/つ; small against full size.
- **Meaning and use:** contrast drills once both members are known.
- **Typical errors:** the listed pairs, especially in handwriting fonts.
- **Teach and test:** `confusable` cards with sound; several fonts. Mastery: 95% on mixed confusable sets.
- **Evidence:** profile S (§2 preamble).


#### `script-katakana-core` · A1 · pronunciation
- **Form:** ア イ ク コ シ ス タ テ ト ニ フ マ ラ リ ル レ ロ ン, ー, ッ.
- **Meaning and use:** letters of the commonest loanwords, read in real words.
- **Typical errors:** loanwords read with English pronunciation; ー ignored.
- **Teach and test:** loanword reading (menus, signs). Mastery: reads core loanwords.
- **Evidence:** profile S (§2 preamble).


#### `script-katakana-rest-and-extended` · A1 · pronunciation
- **Form:** remaining katakana; extended combinations ティ, ディ, ファ, フィ, ウィ, ウェ, ヴ; katakana for emphasis and sound words.
- **Meaning and use:** foreign sounds and stylistic katakana.
- **Typical errors:** ヴ and バ variants treated as errors (both accepted); extended combos typed wrong.
- **Teach and test:** input drills for combinations; recognition in real brand names. Mastery: reads all katakana.
- **Evidence:** profile S (§2 preamble).


#### `script-katakana-confusables` · A1 · pronunciation
- **Form:** シ/ツ, ソ/ン, ク/ケ/タ, ワ/ウ/フ, ス/ヌ, チ/テ, ユ/コ, ア/マ, ノ/メ; カ/か, リ/り, ヘ/へ.
- **Meaning and use:** shapes decided by stroke direction.
- **Typical errors:** シ/ツ and ソ/ン in handwriting and fonts.
- **Teach and test:** tracing with direction feedback; `confusable` cards. Mastery: 95% on mixed sets.
- **Evidence:** profile S (§2 preamble).


#### `script-kanji-basics` · A1 · pronunciation
- **Form:** on and kun readings, okurigana, components (radicals).
- **Meaning and use:** a kanji's reading belongs to the word.
- **Typical errors:** one reading per kanji assumed; zh-Hans: Chinese reading or form transferred.
- **Teach and test:** ~30 pictographic and number kanji; reading-in-word items. Mastery: explains and applies on/kun in known words.
- **Evidence:** profile S (§2 preamble).


#### `script-stroke-order-basics` · A1 · pronunciation
- **Form:** top to bottom, left to right, horizontal before crossing vertical, centre before sides; stop, hook, sweep endings.
- **Meaning and use:** stroke order aids memory and lookup; Japanese order differs from Chinese for some characters [I].
- **Typical errors:** zh-Hans: Chinese order (e.g. some components) transferred.
- **Teach and test:** finger tracing with stroke-ending feedback (KanjiVG data) [V-doc: non-latin-foundation §3.3]. Mastery: traces A1 kanji in order.
- **Evidence:** profile S (§2 preamble).


#### `script-furigana-reading` · A1 · pronunciation
- **Form:** ruby kana over kanji words.
- **Meaning and use:** furigana give the word's reading in that context; fade per word.
- **Typical errors:** reading furigana per character; ignoring kanji once furigana are there.
- **Teach and test:** reading with furigana, then without for proved words (three correct on two days). Mastery: furigana faded for the A1 words.
- **Evidence:** profile S (§2 preamble).


#### `script-japanese-input` · A1 · pronunciation
- **Form:** romaji input (nn for ん, doubled consonant for っ, xtu/ltu for small kana), 12-key flick, conversion candidates.
- **Meaning and use:** how natives write on phones.
- **Typical errors:** ん before vowels typed as n (んあ vs な); wrong conversion candidate (homophone kanji).
- **Teach and test:** typed-answer items from week one; candidate choice items. Mastery: types kana words without help.
- **Evidence:** profile S (§2 preamble).


#### `script-kana-reading-fluency` · A1 · pronunciation
- **Form:** reading gate: whole words, signs and captions in kana at speed.
- **Meaning and use:** the checkpoint where romaji turns off by default.
- **Typical errors:** letter-by-letter decoding; slow katakana.
- **Teach and test:** timed reading of real kana words; listening-reading match. A1 cannot complete before this gate (engine rule). Mastery: target speed set in `non-latin-foundation.md` §2.4 [V-doc].
- **Evidence:** profile S (§2 preamble).


#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Form:** gojūon order (あ か さ た な は ま や ら わ); one's name in katakana; the furigana line on forms.
- **Meaning and use:** dictionary order and forms; spelling aloud is done in kana, not letters.
- **Typical errors:** name transcribed from spelling rather than sound (consonant clusters, l/r).
- **Teach and test:** order items; writing one's own name in katakana. Mastery: writes own name and finds a word by gojūon order.
- **Evidence:** profile S (§2 preamble).


#### `japanese-five-vowels` · A1 · pronunciation
- **Form:** /a i u e o/, う unrounded.
- **Meaning and use:** pure vowels, no reduction, no glides.
- **Typical errors:** en: diphthongised e and o, reduced unstressed vowels; fr, pt-BR: rounded う, nasalised vowels; es: positive transfer.
- **Teach and test:** shadowing; scored as transcript only today (vowel quality cannot be scored from a transcript), phoneme scoring later. Mastery: no reduction in recorded words (later scorer).
- **Evidence:** profile P (§2 preamble).


#### `mora-timing` · A1 · pronunciation
- **Form:** each kana, the second half of a long vowel, っ and ん = one beat.
- **Meaning and use:** rhythm carrying length contrasts.
- **Typical errors:** en, pt-BR: stress timing compresses unstressed morae; zh-Hans: syllable timing merges ん and long vowels.
- **Teach and test:** beat counting with taps; minimal-pair families by label (short/long, single/geminate, with/without ん). Transcript scoring catches only lexical changes. Mastery: correct beat counts in listening.
- **Evidence:** profile P (§2 preamble).


#### `vowel-length-contrast` · A1 · pronunciation
- **Form:** short against long vowel pairs (family label: おばさん/おばあさん type).
- **Meaning and use:** phonemic length.
- **Typical errors:** en, es, fr, pt-BR, zh-Hans shorten long vowels; hi positive transfer.
- **Teach and test:** AX discrimination, then production; transcript can catch a wrong word when decoding is unbiased [V-doc: map pronunciation notes]. Mastery: 90% discrimination.
- **Evidence:** profile P (§2 preamble).


#### `geminate-consonants` · A1 · pronunciation
- **Form:** single against geminate (family label: きて/きって type).
- **Meaning and use:** a held closure worth one mora.
- **Typical errors:** omitted gemination (all except hi, which has geminates [I]).
- **Teach and test:** as length; listening first. Mastery: 90% discrimination.
- **Evidence:** profile P (§2 preamble).


#### `japanese-r-flap` · A1 · pronunciation
- **Form:** the ら row as a flap.
- **Meaning and use:** one liquid; r, l and d all understood.
- **Typical errors:** en retroflex r (the North American tap in butter and ladder is the teaching hook; British and other non-tapping accents meet the flap as new); zh-Hans, hi l/r; es positive transfer.
- **Teach and test:** awareness and shadowing; not scored as an error when understood. Mastery: audible flap (later scorer only).
- **Evidence:** profile P (§2 preamble).


#### `vowel-devoicing` · A1 · pronunciation
- **Form:** i and u voiceless between voiceless consonants and in final -す of です/ます.
- **Meaning and use:** Tokyo norm; not devoicing is not an error, only marked.
- **Typical errors:** fully voiced す in です (en, es, fr); learners over-delete vowels everywhere.
- **Teach and test:** listening awareness; shadowing. Not scored. Mastery: recognises devoiced words in speech.
- **Evidence:** profile P (§2 preamble).


#### `pitch-accent-awareness` · A1 · pronunciation
- **Form:** high and low pitch per mora (label: はし 箸/橋 type pairs).
- **Meaning and use:** lexical pitch accent, not stress or tone.
- **Typical errors:** en, es, pt-BR: stress instead of pitch; zh-Hans: tones per syllable.
- **Teach and test:** awareness only at A1; accent line on tap. Not scored. Mastery: hears high/low in pair items.
- **Evidence:** profile P (§2 preamble).


#### `question-intonation` · A1 · pronunciation
- **Form:** polite か with level or slight rise; casual questions with a final rise and no か.
- **Meaning and use:** the rise is the only marker in casual questions.
- **Typical errors:** falling casual questions heard as statements; English-style wh-question fall carried over.
- **Teach and test:** statement-or-question listening; shadowing. Mastery: 90% in listening items.
- **Evidence:** profile P (§2 preamble).


#### `tsu-fu-and-palatal-consonants` · A1 · pronunciation
- **Form:** つ (ts), ふ (bilabial, no teeth), し and ち (palatal), ひ (palatal before i). Added 9 Dec 2026.
- **Meaning and use:** allophones that learners replace: つ→す or とぅ, ふ→f or h, し→s.
- **Typical errors:** es: つ as ch or s; pt-BR: つ as ch or s, and ティ/ディ palatalised to チ/ヂ in loanwords, while ち itself is positive transfer (Brazilian [tʃi] is close to [tɕi]); en: word-initial ts hard, ふ as f; fr: し as si; hi: ふ as ph.
- **Teach and test:** listening first, then shadowing; transcript catches only word changes (つ→す). Phoneme scoring later. Mastery: つ/す and ふ/ほ discrimination at 90%.
- **Evidence:** profile P (§2 preamble).


#### `voicing-contrast-ja` · A1 · pronunciation
- **Form:** voiceless/voiced pairs か/が, た/だ, ぱ/ば, さ/ざ (and the dakuten as their spelling); word-initial ざ row often affricated [dz]; が as [ŋ] word-internally in older Tokyo speech. Added 9 Dec 2026 (resolver, review A9).
- **Meaning and use:** voicing changes the word (minimal-pair family voiceless/voiced). Japanese word-initial voiceless stops are only lightly aspirated and voiced stops are fully voiced; affricated ざ and nasal が are recognised, never required.
- **Typical errors:** zh-Hans: hears the contrast as aspiration (Mandarin contrasts aspiration, not voicing), so unaspirated か is heard as が and が is produced voiceless; en: initial voiced stops partly devoiced and voiceless ones strongly aspirated (understood, but heard as foreign); hi: positive transfer (Hindi contrasts voicing); es, fr, pt-BR: positive transfer.
- **Teach and test:** listening discrimination first (pick か or が in pairs), then shadowing; the transcript catches only voicing errors that change the word; phoneme scoring later (D8). Mastery: voiceless/voiced discrimination at 85% over 20 items on two days.
- **Evidence:** profile P (§2 preamble).


#### `introducing-yourself` · A1 · phrasing
- **Form:** frame by label: はじめまして → name (family name first in Japanese settings) です → origin, job → よろしくお願いします.
- **Meaning and use:** the most ritualised Japanese exchange; bow; 私は often omitted after the first line.
- **Typical errors:** given name first; repeating 私は; あなたは to the listener.
- **Teach and test:** role-play with a set frame; spoken task graded for order and politeness. Mastery: complete polite self-introduction.
- **Evidence:** profile F (§2 preamble).


#### `likes-and-dislikes` · A1 · phrasing
- **Form:** N が好き, 大好き, 嫌い, 苦手; V-のが好き at A2.
- **Meaning and use:** 嫌い is strong; 苦手 is the soft choice natives prefer [I].
- **Typical errors:** を with 好き; 嫌い used bluntly to a host about food.
- **Teach and test:** preference tasks; register note on 嫌い. Mastery: uses が and chooses 苦手 in polite contexts.
- **Evidence:** profile F (§2 preamble).


#### `everyday-transactions` · A1 · phrasing
- **Form:** N をください, N お願いします, いくらですか; cashier questions recognised (bag, heating, points card, payment).
- **Meaning and use:** konbini and café exchanges; staff use keigo, customers reply simply.
- **Typical errors:** trying to answer keigo with keigo; missing はい/いいえ with 大丈夫です (ambiguous yes/no).
- **Teach and test:** listening to real cashier phrases (from clips), short spoken replies. Mastery: completes a konbini purchase in role-play.
- **Evidence:** profile F (§2 preamble).


#### `simple-online-posts` · A1 · phrasing
- **Form:** -ました, -たいです, likes; hashtags; form fields (姓, 名, フリガナ).
- **Meaning and use:** short posts and sign-up forms.
- **Typical errors:** given name in the family-name field; romaji in フリガナ.
- **Teach and test:** filling a real-format form; a 2–3 line post. Mastery: correct form fields and a past-tense post.
- **Evidence:** profile F (§2 preamble).


#### `relaying-simple-information` · A1 · phrasing
- **Form:** N は N です, times and prices; から/まで.
- **Meaning and use:** passing on a time, price or place from a sign or message.
- **Typical errors:** number readings; wrong particle for times.
- **Teach and test:** read a sign, tell someone the key fact (mediation item). Mastery: relays three facts accurately.
- **Evidence:** profile F (§2 preamble).


#### `greetings-politeness` · A1 · register
- **Form:** おはようございます, こんにちは, こんばんは, すみません, ありがとうございます, ごめんなさい, 失礼します, さようなら (rare in daily use) [I].
- **Meaning and use:** greeting by time of day; すみません for excuse me, sorry and thanks; bowing.
- **Typical errors:** さようなら to colleagues (it can sound final); こんにちは to family; おはよう without ございます to strangers.
- **Teach and test:** situation-choice items. Mastery: right greeting in 9 of 10 situations.
- **Evidence:** profile F (§2 preamble).


#### `politeness-levels-overview` · A1 · register
- **Form:** labels plain (行く), polite (行きます), respectful (いらっしゃいます), humble (参ります; strictly 謙譲語II, polite toward the listener only: see `keigo-forms`).
- **Meaning and use:** the map of the system; the learner produces polite style at A1.
- **Typical errors:** en: assuming politeness is optional; es, fr, pt-BR, hi: mapping it only to pronouns.
- **Teach and test:** recognition of the level of heard lines (politeness tag). Mastery: tags heard lines with their level.
- **Evidence:** profile F (§2 preamble).


#### `names-and-san` · A1 · register
- **Form:** family name + さん, 先生, くん, ちゃん; no さん on one's own name.
- **Meaning and use:** names and titles replace "you".
- **Typical errors:** さん on oneself; あなた to known people; given name + さん used too early.
- **Teach and test:** address-choice items. Mastery: correct address in role-play.
- **Evidence:** profile F (§2 preamble).


#### `set-phrases-aisatsu` · A1 · register
- **Form:** よろしくお願いします, お疲れ様です, いただきます, ごちそうさまでした, いってきます/いってらっしゃい, ただいま/おかえり, いらっしゃいませ (heard).
- **Meaning and use:** ritual phrases with no English equivalent; replies are fixed pairs.
- **Typical errors:** answering いらっしゃいませ; literal translation of よろしく.
- **Teach and test:** pair matching (phrase and reply); situation items. Mastery: correct phrase and reply pair.
- **Evidence:** profile F (§2 preamble).


### A2

#### `verb-groups-dictionary-form` · A2 · grammar
- **Form:** ichidan (-る, stem + る), godan (-う, -く, -ぐ, -す, -つ, -ぬ, -ぶ, -む, -る), irregular する, 来る; masu form to dictionary form.
- **Meaning and use:** the group decides every later form; -る verbs can be either group (帰る, 走る, 知る are godan).
- **Typical errors:** godan -る verbs treated as ichidan (帰ます); 来る readings (くる, きます, こない).
- **Teach and test:** sorting game with the -iru/-eru trap list; masu ↔ dictionary conversion. Mastery: 95% group identification for the A1–A2 verb list.
- **Evidence:** profile G (§2 preamble).


#### `te-form` · A2 · grammar
- **Form:** -てから (after doing) on top of the joining -て; -て/-で by group: う つ る → って, む ぶ ぬ → んで, く → いて, ぐ → いで, す → して; 行って exception; ichidan -て.
- **Meaning and use:** joins actions in sequence; base of many later forms.
- **Typical errors:** 行いて; 書って; voiced -で forgotten after む ぶ ぬ ぐ.
- **Teach and test:** the sound-change table as a song or rhythm card; conversion drills; sequence descriptions. Mastery: 95% correct te-forms on mixed verbs.
- **Evidence:** profile G (§2 preamble).


#### `te-requests-permission` · A2 · grammar
- **Form:** -てください, -てもいいですか, -てはいけません (spoken -ちゃだめ), -ないでください.
- **Meaning and use:** requests, permission and prohibition.
- **Typical errors:** -てはいけません to a superior about their actions (too strong); -ないでください formed from te-form (食べてないで).
- **Teach and test:** sign reading (real prohibitions); role-play asking permission. Mastery: 8 of 10 mixed items (ask, permit, forbid) on two days, and -てもいいですか used in a scene.
- **Evidence:** profile G (§2 preamble).


#### `te-iru` · A2 · grammar
- **Form:** -ている, spoken -てる.
- **Meaning and use:** progressive, habitual, resultative state (知っている, 結婚している, 住んでいる).
- **Typical errors:** en: 知る used for "know" in the present (知ります); resultative read as progressive (死んでいる); 知っていません vs 知りません (negative of 知っている is 知らない).
- **Teach and test:** verb-type split (action vs change-of-state verbs); picture items. Mastery: 8 of 10 reading items for both verb types, and on a later day -ている/-てる produced for an ongoing action and for a resulting state (結婚している type) in typed or spoken answers.
- **Evidence:** profile G (§2 preamble).


#### `plain-forms` · A2 · grammar
- **Form:** V-る, V-ない, V-た, V-なかった; adjective plain forms; だ, じゃない, だった.
- **Meaning and use:** needed inside sentences (before のです, と思う, nouns) and for casual speech.
- **Typical errors:** ない formation (godan -う → -わない: 買わない); ある → ない (not あらない); だ left before nouns in clauses.
- **Teach and test:** conversion tables; embedding items (plain inside, polite outside). Mastery: all four cells for mixed verbs.
- **Evidence:** profile G (§2 preamble).


#### `spoken-contractions` · A2 · grammar
- **Form:** -てる, -ちゃう/-じゃう, -なきゃ/-なくちゃ, じゃ, って, -とく, -ん (for の/ら).
- **Meaning and use:** what natives say; listening priority; produced in casual tasks.
- **Typical errors:** contractions used in formal writing; って not recognised as と or は.
- **Teach and test:** contraction ↔ full-form matching on real clip audio; grader accepts in casual tasks [V-doc: languages/ja.md §E.3]. Mastery: decodes contractions in clips (8 of 10), and uses -てる and -ちゃう in a casual Say-it line or Text scene.
- **Evidence:** profile G (§2 preamble).


#### `potential-form` · A2 · grammar
- **Form:** godan -える, ichidan -られる and ら-dropped -れる, できる, 来られる/来れる; N ができる.
- **Meaning and use:** ability and possibility; object often marked が.
- **Typical errors:** 行かれる for 行ける; passive and potential confused (-られる).
- **Teach and test:** conversion; ら-dropped forms accepted in speech and casual writing. Mastery: correct potential for mixed verbs.
- **Evidence:** profile G (§2 preamble).


#### `obligation-nakereba` · A2 · grammar
- **Form:** -なければなりません/いけません, -なきゃ, -ないと, -なくてもいい.
- **Meaning and use:** must and need not; the long form is formal, the short forms spoken.
- **Typical errors:** -なければ alone misheard; -なくてもいい confused with -てもいい.
- **Teach and test:** register-matched choice items. Mastery: uses one spoken and one formal form correctly.
- **Evidence:** profile G (§2 preamble).


#### `kara-node-reason` · A2 · grammar
- **Form:** plain/polite + から; plain + ので (な before ので after nouns and na-adjectives); final から.
- **Meaning and use:** reasons; ので softer, preferred in requests and apologies [I].
- **Typical errors:** reason after the result (en "because" order); だので for なので.
- **Teach and test:** order tiles (reason first); register choice. Mastery: reason clause first, ので in polite requests.
- **Evidence:** profile G (§2 preamble).


#### `kedo-ga-but` · A2 · grammar
- **Form:** けど (spoken), が (polite and written), trailing けど.
- **Meaning and use:** contrast and softening; a trailing けど leaves a request unsaid.
- **Typical errors:** でも used to join clauses inside one sentence; が read as the subject particle.
- **Teach and test:** listening for trailing けど as softener. Mastery: correct clause linking.
- **Evidence:** profile G (§2 preamble).


#### `conditionals-tara-to` · A2 · grammar
- **Form:** -たら, plain + と.
- **Meaning and use:** -たら for if/when (most frequent), と for automatic results and directions; と cannot take a request or volition in the main clause.
- **Typical errors:** と with a request in the main clause; -たら formed from dictionary form.
- **Teach and test:** direction-giving tasks (と); plan tasks (たら). Mastery: 8 of 10 mixed choice items between たら and と, and one direction-giving answer with と in a typed or spoken task.
- **Evidence:** profile G (§2 preamble).


#### `volitional-and-invitations` · A2 · grammar
- **Form:** -ませんか, -ましょう, -ましょうか, plain volitional -おう/-よう.
- **Meaning and use:** inviting (ませんか is softer than ましょう), suggesting, offering help.
- **Typical errors:** -ましょう to invite a superior (sounds presumptuous); volitional formation.
- **Teach and test:** invitation role-plays (`invitations-and-arrangements`). Mastery: ませんか to invite, ましょう to agree.
- **Evidence:** profile G (§2 preamble).


#### `giving-receiving-objects` · A2 · grammar
- **Form:** あげる, くれる, もらう; humble and respectful variants recognised (さしあげる, くださる, いただく).
- **Meaning and use:** direction relative to the speaker's in-group.
- **Typical errors:** あげる used for giving to me (for くれる); に/から with もらう.
- **Teach and test:** arrow diagrams; who-gave-whom items. Mastery: 90% correct verb by direction.
- **Evidence:** profile G (§2 preamble).


#### `noun-modifying-clauses` · A2 · grammar
- **Form:** plain clause + N; が → の inside; no relative pronoun.
- **Meaning and use:** relative clauses before the noun.
- **Typical errors:** clause after the noun; polite ます inside (marked); だ before the noun.
- **Teach and test:** tile builds; reading long noun phrases. Mastery: builds and reads clause + noun.
- **Evidence:** profile G (§2 preamble).


#### `nominaliser-no-koto` · A2 · grammar
- **Form:** V-の, V-こと; 〜のが好き, 〜ことができる, 〜ことです.
- **Meaning and use:** turning clauses into nouns; の for perception and feelings, こと for abstract facts and fixed patterns.
- **Typical errors:** の/こと choice; missing nominaliser after 好き.
- **Teach and test:** choice items with fixed frames. Mastery: correct nominaliser in the A2 frames.
- **Evidence:** profile G (§2 preamble).


#### `experience-ta-koto-ga-aru` · A2 · grammar
- **Form:** V-た + ことがある.
- **Meaning and use:** have done before (experience); not for recent single events.
- **Typical errors:** dictionary form used (〜することがある means sometimes); used for yesterday.
- **Teach and test:** experience interviews. Mastery: correct form and use.
- **Evidence:** profile G (§2 preamble).


#### `comparison-yori-hou` · A2 · grammar
- **Form:** A は B より, B のほうが, どちらが, 一番, 同じ, 同じぐらい, B ほど〜ない. Re-described 9 Dec 2026.
- **Meaning and use:** comparison of two and many; equality and not as … as.
- **Typical errors:** より placed before the compared noun; ほど with a positive predicate.
- **Teach and test:** picture comparisons. Mastery: three comparison types produced.
- **Evidence:** profile G (§2 preamble).


#### `time-clauses-toki-mae-ato` · A2 · grammar
- **Form:** plain + とき, dictionary form + 前に, た-form + 後で; 〜間 (throughout) and 〜間に (at some point during).
- **Meaning and use:** the verb form shows sequence (V-る とき against V-た とき, labels).
- **Typical errors:** 前に with past; 後で with dictionary form; tense inside とき.
- **Teach and test:** timeline items. Mastery: correct verb form with each connector.
- **Evidence:** profile G (§2 preamble).


#### `n-desu-explanatory` · A2 · grammar
- **Form:** plain + んです/のです; N/na + なんです; spoken の?
- **Meaning and use:** explaining, asking for background, showing involvement; overuse sounds pushy.
- **Typical errors:** なん dropped after nouns; んです in every sentence.
- **Teach and test:** listening for explanation vs plain statement. Mastery: uses it to explain a situation, not for plain facts.
- **Evidence:** profile G (§2 preamble).


#### `to-omou-thinking` · A2 · grammar
- **Form:** plain + と思います, と思っています; 〜ようと思う.
- **Meaning and use:** opinions and plans; softens statements.
- **Typical errors:** だ dropped after nouns (学生と思う); polite forms inside.
- **Teach and test:** opinion tasks. Mastery: correct plain form before と.
- **Evidence:** profile G (§2 preamble).


#### `quotation-to-iu-tte` · A2 · grammar
- **Form:** 「…」と言う, plain + と言う, って, N という N.
- **Meaning and use:** reporting speech; という for "called".
- **Typical errors:** quoted politeness kept or dropped wrongly; って not recognised.
- **Teach and test:** relay tasks (`relaying-the-main-point`). Mastery: reports a message with と言っていました.
- **Evidence:** profile G (§2 preamble).


#### `tari-tari-lists` · A2 · grammar
- **Form:** -たり -たりする.
- **Meaning and use:** example actions from a set.
- **Typical errors:** final する omitted; used for sequence.
- **Teach and test:** weekend-activity tasks. Mastery: correct form with final する.
- **Evidence:** profile G (§2 preamble).


#### `sugiru-yasui-nikui` · A2 · grammar
- **Form:** stem + すぎる, + やすい, + にくい; adjective stem + すぎる.
- **Meaning and use:** too much; easy and hard to do.
- **Typical errors:** dictionary form used before すぎる; やすい confused with 安い.
- **Teach and test:** product-review style items. Mastery: 8 of 10 formation items (stem + すぎる/やすい/にくい), and one product-review sentence by label in a typed task.
- **Evidence:** profile G (§2 preamble).


#### `deshou-probability` · A2 · grammar
- **Form:** でしょう, でしょ, だろう.
- **Meaning and use:** probability, seeking agreement (rising でしょ).
- **Typical errors:** でしょう to a superior's opinion (presumptuous); だろう in polite speech.
- **Teach and test:** forecast and agreement items. Mastery: two uses distinguished in listening (8 of 10), and でしょう used for a forecast or a guess in a typed answer.
- **Evidence:** profile G (§2 preamble).


#### `purpose-ni-iku` · A2 · grammar
- **Form:** stem + に 行く/来る/帰る; N に行く (for する nouns).
- **Meaning and use:** going somewhere to do something.
- **Typical errors:** dictionary form + に; ために used instead.
- **Teach and test:** errands tasks. Mastery: correct stem + に.
- **Evidence:** profile G (§2 preamble).


#### `adverbs-and-naru` · A2 · grammar
- **Form:** -く, -に; -くなる, -になる.
- **Meaning and use:** adverbs from adjectives; becoming.
- **Typical errors:** 静かく; よくなる/いくなる.
- **Teach and test:** change-over-time items. Mastery: correct forms for both classes.
- **Evidence:** profile G (§2 preamble).


#### `te-miru-try` · A2 · grammar
- **Form:** -てみる, -てみたい, -てみてください. Added 9 Dec 2026.
- **Meaning and use:** try doing to see; also softens suggestions.
- **Typical errors:** confused with -ようとする (attempt, B1) [I].
- **Teach and test:** suggestion and taste-test tasks. Mastery: -てみる in recommendations.
- **Evidence:** profile G (§2 preamble).


#### `indefinites-ka-mo` · A2 · grammar
- **Form:** 何か, 誰か, どこか, いつか; 何も, 誰も, どこにも + negative; 何でも, 誰でも, いつでも. Added 9 Dec 2026.
- **Meaning and use:** some, none, any; particles go between the question word and も (誰にも).
- **Typical errors:** 何も with a positive verb for "everything"; 誰も placement of に; en "anything" mapped to 何か in negatives.
- **Teach and test:** contrast cards; listening. Mastery: 8 of 10 mixed choice items (か, も + negative, でも), and 何も/誰も with a negative verb in a typed answer.
- **Evidence:** profile G (§2 preamble).


#### `dake-shika-bakari` · A2 · grammar
- **Form:** だけ, しか + negative, ばかり; V-てばかり. Added 9 Dec 2026.
- **Meaning and use:** neutral only, only (not enough), nothing but.
- **Typical errors:** しか with a positive verb (all groups); だけ/しか nuance lost.
- **Teach and test:** paired items (same fact, two attitudes). Mastery: しか always with a negative.
- **Evidence:** profile G (§2 preamble).


#### `hou-ga-ii-advice` · A2 · grammar
- **Form:** V-た + ほうがいい, V-ない + ほうがいい. Added 9 Dec 2026.
- **Meaning and use:** advice; strong to a superior, softened with と思います [I].
- **Typical errors:** dictionary form before ほう in advice; used to superiors bluntly.
- **Teach and test:** advice tasks (health, travel). Mastery: correct form and softener.
- **Evidence:** profile G (§2 preamble).


#### `noun-lists-ya-ka-toka` · A2 · grammar
- **Form:** や … など, か, とか. Added 9 Dec 2026.
- **Meaning and use:** open lists; or; spoken examples and hedging.
- **Typical errors:** と used for open lists; or translated with または in speech.
- **Teach and test:** list tasks with a complete and an open set. Mastery: と/や choice.
- **Evidence:** profile G (§2 preamble).


#### `plural-suffixes-tachi` · A2 · grammar
- **Form:** -たち, -ら, -方, 々. Added 9 Dec 2026.
- **Meaning and use:** number is optional; -たち means "and those with them" as well as plural.
- **Typical errors:** -たち on objects; plural forced on every noun (en, es, fr, pt-BR, hi).
- **Teach and test:** recognition; production for 私たち, 子供たち. Mastery: no plural suffix on things.
- **Evidence:** profile G (§2 preamble).


#### `o-go-beautifying-prefix` · A2 · grammar
- **Form:** お + native word, ご + Sino-Japanese word; exceptions (お電話, お時間). Added 9 Dec 2026.
- **Meaning and use:** two uses: 美化語 on everyday things (お茶, ご飯), and 尊敬語 on the other person's things and actions (お名前, ご住所 on forms). The 2007 guidelines file the second use under respect, not 美化語 [I].
- **Typical errors:** お名前 used for one's own name; お on loanwords; お on one's own things in humble contexts; ご/お choice.
- **Teach and test:** sort and recognition; forms with ご住所, お名前. Mastery: correct prefix for the A2 list.
- **Evidence:** profile G (§2 preamble).


#### `counters-extended` · A2 · grammar
- **Form:** 〜冊, 〜台, 〜匹 (いっぴき, さんびき, ろっぴき), 〜頭, 〜羽, 〜着, 〜足 (さんぞく), 〜件; 〜目 and 〜番目 for order; 〜ずつ after a quantity. Added 9 Dec 2026 (resolver, review A2).
- **Meaning and use:** the counter is chosen by what is counted (books, machines, small and large animals, birds, clothes, pairs of footwear, cases); 番目 gives order (the second, the third); ずつ gives distribution (two each, a little at a time).
- **Typical errors:** つ used for everything (understood but childlike above A2); 匹 sound changes missed; 本 for books (zh-Hans transfer); ずつ placed before the number; 目 and 番目 confused with the date reading of 日.
- **Teach and test:** one counter per real-object card, the sound changes on the shared counter card (`compound-sound-changes`); quantity-order items (third from the left); sharing items with ずつ. Mastery: the eight counters with 1–10 at 80% recall on two days, and 番目 and ずつ used in two typed answers.
- **Evidence:** profile G (§2 preamble).


#### `shopping-money-vocab` · A2 · vocabulary
- **Form:** ~60 lemmas: 税込, 税抜, お会計, レシート, 現金, カード, 交通系IC, QR決済, サイズ.
- **Meaning and use:** payments and prices in Japan.
- **Typical errors:** 税込/税抜 confusion; お釣り/お会計.
- **Teach and test:** receipt and price-tag photos. Data: reading, layer. Mastery: reads a receipt.
- **Evidence:** profile V (§2 preamble).


#### `travel-transport-vocab` · A2 · vocabulary
- **Form:** ~60 lemmas: 乗り換え, 各駅停車, 快速, 急行, 特急, 改札, 番線, 〜行き.
- **Meaning and use:** trains and stations.
- **Typical errors:** service types confused; 番線 vs 番出口.
- **Teach and test:** real timetable and sign images. Mastery: plans a route from a board.
- **Evidence:** profile V (§2 preamble).


#### `health-vocab` · A2 · vocabulary
- **Form:** ~50 lemmas: 熱, 咳, 薬, 病院, 保険証, 処方箋, symptoms with が.
- **Meaning and use:** clinic and pharmacy.
- **Typical errors:** 痛い constructions; kanji for symptoms.
- **Teach and test:** symptom-description role-play. Mastery: describes three symptoms.
- **Evidence:** profile V (§2 preamble).


#### `daily-routine-vocab` · A2 · vocabulary
- **Form:** ~60 lemmas: 起きる, 寝る, 通勤, 掃除, 洗濯, ゴミ出し.
- **Meaning and use:** routine and chores, including garbage sorting days.
- **Typical errors:** する verbs with を placement.
- **Teach and test:** day-description tasks. Mastery: describes a day.
- **Evidence:** profile V (§2 preamble).


#### `leisure-sports-vocab` · A2 · vocabulary
- **Form:** ~60 lemmas: 趣味, 野球, サッカー, カラオケ, ゲーム, アニメ, 旅行.
- **Meaning and use:** hobbies; する and やる with sports and games.
- **Typical errors:** やる register (casual).
- **Teach and test:** hobby interviews. Mastery: talks about two hobbies.
- **Evidence:** profile V (§2 preamble).


#### `describing-people` · A2 · vocabulary
- **Form:** body-part patterns (背が高い, 髪が長い), character words (優しい, 真面目).
- **Meaning and use:** appearance and character via N は N が Adj.
- **Typical errors:** 大きい for tall; character words as i/na misclassified.
- **Teach and test:** describe-a-person picture items. Mastery: describes appearance with the double-subject pattern.
- **Evidence:** profile V (§2 preamble).


#### `feelings-vocab` · A2 · vocabulary
- **Form:** 嬉しい, 悲しい, 寂しい, 怖い, 疲れた; -がる, -そう for others.
- **Meaning and use:** feeling adjectives speak for the speaker; others need -がる, -そう or -みたい.
- **Typical errors:** a feeling adjective asserted about a third person without -がる, -そう or -みたい [I]; 疲れる tense (疲れた means I'm tired).
- **Teach and test:** first vs third person items. Mastery: uses -そう for others' feelings.
- **Evidence:** profile V (§2 preamble).


#### `nature-and-animals-vocab` · A2 · vocabulary
- **Form:** ~60 lemmas: 桜, 紅葉, 山, 海, 川, animals.
- **Meaning and use:** seasons and nature in culture.
- **Typical errors:** counters for animals (匹, 頭, 羽).
- **Teach and test:** seasonal photo items. Mastery: names seasonal nature words.
- **Evidence:** profile V (§2 preamble).


#### `loanwords-and-wasei-eigo` · A2 · vocabulary
- **Form:** clipped loans (スマホ, パソコン, コンビニ), wasei-eigo (サラリーマン), sound shaping (epenthetic vowels).
- **Meaning and use:** a large layer; meanings shift.
- **Typical errors:** en: English pronunciation and meaning; spelling variants marked wrong (both accepted).
- **Teach and test:** sound-shape decoding (English word → Japanese shape); false-friend flags. Data: source language, variant spellings. Mastery: decodes new loanwords by ear.
- **Evidence:** profile V (§2 preamble).


#### `onomatopoeia-everyday` · A2 · vocabulary
- **Form:** ~40 frequent mimetics (ドキドキ, ペラペラ, ゆっくり, ちょっと-type adverbs) with する/と.
- **Meaning and use:** sound, manner and feeling words in daily speech.
- **Typical errors:** literal translation; wrong attachment (する vs と).
- **Teach and test:** picture and sound matching; extended at B2 (`mimetics-extended`). Data: attachment pattern, katakana/hiragana usual spelling. Mastery: 30 recognised, 10 produced.
- **Evidence:** profile V (§2 preamble).


#### `kanji-set-a2` · A2 · vocabulary
- **Form:** ~200 more kanji (to ~300), word first.
- **Meaning and use:** recognised in A2 words; ~200 most frequent traced.
- **Typical errors:** on/kun in compounds; look-alike kanji (待/持, 買/貸).
- **Teach and test:** word reading items; component cards. Mastery: reads A2 words without furigana.
- **Evidence:** profile K (§2 preamble).


#### `annual-events-and-religion-vocab` · A2 · vocabulary
- **Form:** 正月, お盆, 花見, ゴールデンウィーク, 七五三, 神社, お寺, お参り, お守り, 初詣. Added 9 Dec 2026.
- **Meaning and use:** the yearly calendar and shrine/temple life; Japanese Christmas and Valentine's customs differ from Western ones.
- **Typical errors:** shrine (Shinto) and temple (Buddhist) words mixed.
- **Teach and test:** calendar and photo items; culture cards. Data: season, related customs. Mastery: names five events and their months.
- **Evidence:** profile V (§2 preamble).


#### `pitch-accent-tokyo` · A2 · pronunciation
- **Form:** flat (平板), head-high (頭高), middle-high (中高), tail-high (尾高); first two morae differ.
- **Meaning and use:** practised; scored only as feedback (D8). Accent data from UniDic and pyopenjtalk [V-doc: languages/ja.md §E.2].
- **Typical errors:** stress-based patterns; tone habits (zh-Hans).
- **Teach and test:** accent line on tap; shadowing with the line; minimal-pair families by label (雨/飴 type). Transcript cannot score pitch. Mastery: hears the four patterns in pair items.
- **Evidence:** profile P (§2 preamble).


#### `moraic-n` · A2 · pronunciation
- **Form:** ん as [m] before p, b, m; [n] before t, d, n, r, z; [ŋ] before k, g; a nasalised vowel or glide before vowels, s, h, y, w; uvular [ɴ] at the end of an utterance (the most frequent position).
- **Meaning and use:** a full mora; ん + vowel vs な row (label: 単位/谷 type).
- **Typical errors:** ん not given a beat (zh-Hans, pt-BR); final ん said as an alveolar n (all groups); n + vowel linked.
- **Teach and test:** beat counting; listening. Mastery: correct beat count with ん.
- **Evidence:** profile P (§2 preamble).


#### `phrase-intonation-ja` · A2 · pronunciation
- **Form:** phrase-initial rise, downstep through the sentence, final particle tunes.
- **Meaning and use:** grouping and attitude.
- **Typical errors:** English sentence stress patterns; flat robotic delivery.
- **Teach and test:** shadowing with contour display. Not scored. Mastery: shadows with downstep.
- **Evidence:** profile P (§2 preamble).


#### `compound-sound-changes` · A2 · pronunciation
- **Form:** rendaku (voicing in the second member), counter changes (っぽん, ぼん, ぷん), 々.
- **Meaning and use:** frequent and partly unpredictable; learnt per word.
- **Typical errors:** unvoiced second members; counter changes missed.
- **Teach and test:** word-based items; reading table data. Mastery: correct readings for the A1–A2 compounds and counters.
- **Evidence:** profile P (§2 preamble).


#### `script-vertical-text` · A2 · pronunciation
- **Form:** columns top to bottom, right to left; vertical ー; kanji numerals.
- **Meaning and use:** manga, novels, newspapers, signs.
- **Typical errors:** reading columns left to right; panel order in manga.
- **Teach and test:** recognition on real vertical layouts (rendered, not invented text). Mastery: reads a short vertical passage in order.
- **Evidence:** profile R (§2 preamble). Recognition only.


#### `everyday-connectors` · A2 · phrasing
- **Form:** それから, でも, だから, それで, じゃあ.
- **Meaning and use:** sentence-initial connectors in speech and messages.
- **Typical errors:** でも at the start of a polite email (しかし or ですが better) [I].
- **Teach and test:** sequence-building tasks. Mastery: three connectors in a short message.
- **Evidence:** profile F (§2 preamble).


#### `invitations-and-arrangements` · A2 · phrasing
- **Form:** -ませんか, -ましょう, ちょっと… (declining), times and places.
- **Meaning and use:** inviting and fixing plans; indirect declining.
- **Typical errors:** direct いいえ to an invitation.
- **Teach and test:** message exchange tasks. Mastery: invites, accepts and declines indirectly.
- **Evidence:** profile F (§2 preamble).


#### `online-transactions` · A2 · phrasing
- **Form:** 予約, 配達日時, フリガナ, 〒 and address order (large to small).
- **Meaning and use:** booking and delivery online.
- **Typical errors:** Western address order.
- **Teach and test:** filling real-format forms. Mastery: completes a delivery form.
- **Evidence:** profile F (§2 preamble).


#### `relaying-the-main-point` · A2 · phrasing
- **Form:** って, そうです (hearsay), と言っていました.
- **Meaning and use:** passing on an announcement or message.
- **Typical errors:** hearsay そうです formed like the looks-like そう.
- **Teach and test:** listen to an announcement clip, relay the gist. Mastery: relays the main point accurately.
- **Evidence:** profile F (§2 preamble).


#### `group-task-language` · A2 · phrasing
- **Form:** -ましょうか, どう思いますか, -たらどうですか, いいですね.
- **Meaning and use:** proposing and agreeing in a group.
- **Typical errors:** imposing with -ましょう.
- **Teach and test:** group-planning simulations. Mastery: proposes and asks for views.
- **Evidence:** profile F (§2 preamble).


#### `aizuchi-backchannel` · A2 · phrasing
- **Form:** はい, ええ, うん, そうですね, へえ, なるほど, そうなんですか.
- **Meaning and use:** continuous listener signals; はい means "I'm listening", not always yes.
- **Typical errors:** silence while listening; なるほど to a superior (can sound evaluating) [I].
- **Teach and test:** listening-response timing items. Mastery: in a listening role-play, places an aizuchi at 4 of 5 marked pause points (timing and form judged against the key).
- **Evidence:** profile F (§2 preamble).


#### `polite-requests` · A2 · register
- **Form:** -てもらえますか, -てくれませんか, -ていただけますか (recognised), -ていただけませんか.
- **Meaning and use:** a politeness ladder for requests.
- **Typical errors:** -てください to a superior for a favour.
- **Teach and test:** ladder ordering items; role-plays. Mastery: chooses a step suitable for the relationship.
- **Evidence:** profile F (§2 preamble).


#### `informal-messages` · A2 · register
- **Form:** stickers, 笑, w, emoji and kaomoji; です/ます kept with non-friends.
- **Meaning and use:** LINE-style chat norms.
- **Typical errors:** plain style to a new acquaintance; w overuse.
- **Teach and test:** message choice items. Mastery: chooses style by relationship.
- **Evidence:** profile F (§2 preamble).


#### `plain-style-recognition` · A2 · register
- **Form:** plain endings, dropped particles and copula, うん/ううん, rising questions.
- **Meaning and use:** dramas, anime, friends; recognition at A2.
- **Typical errors:** imitating anime styles; ううん heard as うん.
- **Teach and test:** listening items tagged plain. Mastery: understands casual clip lines.
- **Evidence:** profile F (§2 preamble).


#### `uchi-soto` · A2 · register
- **Form:** labels in-group (家族, うちの会社) and out-group; humble for own side.
- **Meaning and use:** the logic behind family words, keigo and giving-receiving.
- **Typical errors:** さん for one's own boss when talking to outsiders (B2 business note).
- **Teach and test:** situation items. Mastery: correct in-group/out-group choice.
- **Evidence:** profile F (§2 preamble).


### B1

#### `conditionals-ba-nara` · B1 · grammar
- **Form:** -ば (godan -えば, ichidan -れば, i-adj -ければ), なら after plain forms and nouns; 〜ばいい.
- **Meaning and use:** general conditions and advice (-ばいい); なら for "given that" and topic-based suggestions.
- **Typical errors:** -ば with a past main clause for single events; なら/たら order of events (なら allows the main event first).
- **Teach and test:** four-conditional comparison card (と, ば, たら, なら) with use rules; choice items. Mastery: 80% correct choice across the four.
- **Evidence:** profile G (§2 preamble).


#### `passive-form` · B1 · grammar
- **Form:** godan -あれる, ichidan -られる, される, 来られる; agent with に (によって in writing).
- **Meaning and use:** direct passive; adversative passive (suffering passive) with intransitive verbs too.
- **Typical errors:** en: passive overused for neutral events; agent marked with から everywhere; adversative meaning missed.
- **Teach and test:** news-headline recognition (real), listening for adversity. Mastery: forms passives and reads adversative meaning.
- **Evidence:** profile G (§2 preamble).


#### `causative-form` · B1 · grammar
- **Form:** -せる/-させる, させる; を/に for the causee; -させてください.
- **Meaning and use:** make or let; asking permission humbly.
- **Typical errors:** を/に for causee; confusion with passive.
- **Teach and test:** make/let contrast items; workplace permission phrases. Mastery: -させてください used correctly.
- **Evidence:** profile G (§2 preamble).


#### `te-giving-receiving` · B1 · grammar
- **Form:** -てあげる, -てくれる, -てもらう; humble/honorific variants recognised.
- **Meaning and use:** favours; omitting them can sound cold; -てあげる to a superior sounds condescending [I].
- **Typical errors:** -てあげる to superiors; direction errors; に/から with -てもらう.
- **Teach and test:** thank-you message tasks; arrow diagrams. Mastery: correct direction in thanks and requests.
- **Evidence:** profile G (§2 preamble).


#### `te-shimau` · B1 · grammar
- **Form:** -てしまう, -ちゃう/-じゃう.
- **Meaning and use:** completion and regret or accident.
- **Typical errors:** used for neutral completion only; contraction formation (-じゃう after voiced te-forms).
- **Teach and test:** listening for the regret nuance. Mastery: forms and reads both meanings.
- **Evidence:** profile G (§2 preamble).


#### `transitive-intransitive-pairs` · B1 · grammar
- **Form:** pairs by label: 開ける/開く, 閉める/閉まる, 始める/始まる, 消す/消える, 壊す/壊れる.
- **Meaning and use:** agent focus against event focus; Japanese prefers the intransitive for events.
- **Typical errors:** を with intransitives; transitive used to report one's own accident (sounds intentional).
- **Teach and test:** pair cards; picture items. Mastery: 15 pairs with correct particles.
- **Evidence:** profile G (§2 preamble).


#### `te-oku-te-aru` · B1 · grammar
- **Form:** -ておく (-とく), transitive -てある; V-た まま, N の まま (unchanged state).
- **Meaning and use:** prepare in advance; a state left by someone.
- **Typical errors:** -てある with intransitives (for -ている).
- **Teach and test:** contrast -ている (intransitive) vs -てある (transitive). Mastery: correct in scene descriptions.
- **Evidence:** profile G (§2 preamble).


#### `you-ni-naru-suru` · B1 · grammar
- **Form:** -ようになる, -ようにする, -ように (so that), -ないように.
- **Meaning and use:** change in ability or habit, making an effort, purpose with non-volitional verbs.
- **Typical errors:** ように vs ために choice.
- **Teach and test:** choice items with volitional and non-volitional verbs. Mastery: 8 of 10 choice items (ようになる, ようにする, ように against ために), and one -ようになった answer about a change in ability.
- **Evidence:** profile G (§2 preamble).


#### `evidentials-sou-rashii-mitai` · B1 · grammar
- **Form:** stem + そう (looks), plain + そうだ (hearsay), らしい, みたい, ようだ.
- **Meaning and use:** evidential distinctions: visual, hearsay, inference.
- **Typical errors:** the two そう formations confused; いい → よさそう, ない → なさそう.
- **Teach and test:** picture vs report items. Mastery: both そう correctly formed and used.
- **Evidence:** profile G (§2 preamble).


#### `hazu-tsumori-beki` · B1 · grammar
- **Form:** つもり, はず, べき.
- **Meaning and use:** intention, expectation, strong should.
- **Typical errors:** つもり for others' intentions; べき too strong in advice.
- **Teach and test:** contrast items. Mastery: 8 of 10 contrast items, and つもり and はず each used once in typed answers on different days.
- **Evidence:** profile G (§2 preamble).


#### `noni-despite` · B1 · grammar
- **Form:** plain + のに (な after nouns/na-adj); final のに.
- **Meaning and use:** unexpected result with feeling; regret.
- **Typical errors:** のに used for neutral contrast (for けど); のに for purpose confused.
- **Teach and test:** feeling-laden contrast items. Mastery: distinguishes のに from けど.
- **Evidence:** profile G (§2 preamble).


#### `nagara-while` · B1 · grammar
- **Form:** stem + ながら.
- **Meaning and use:** two actions by one person; main action last.
- **Typical errors:** different subjects; order of main and side action.
- **Teach and test:** picture items. Mastery: correct order.
- **Evidence:** profile G (§2 preamble).


#### `shi-listing-reasons` · B1 · grammar
- **Form:** plain + し.
- **Meaning and use:** several reasons; conclusion often unsaid.
- **Typical errors:** used for neutral lists.
- **Teach and test:** reason-giving tasks. Mastery: two reasons with し.
- **Evidence:** profile G (§2 preamble).


#### `te-mo-even-if` · B1 · grammar
- **Form:** -ても, -くても, -でも; question word + -ても. Re-described 9 Dec 2026.
- **Meaning and use:** even if; no matter what/who/where.
- **Typical errors:** -たら used for even if.
- **Teach and test:** concessive items. Mastery: correct with question words.
- **Evidence:** profile G (§2 preamble).


#### `tame-ni-purpose-cause` · B1 · grammar
- **Form:** dictionary form/N の + ために.
- **Meaning and use:** purpose with volitional verbs; cause in writing and news.
- **Typical errors:** with potential or non-volitional verbs (needs ように).
- **Teach and test:** choice with `you-ni-naru-suru`. Mastery: 8 of 10 choice items with `you-ni-naru-suru` (volitional against non-volitional verbs), and one ために purpose answer.
- **Evidence:** profile G (§2 preamble).


#### `embedded-questions` · B1 · grammar
- **Form:** plain + か, かどうか.
- **Meaning and use:** indirect questions.
- **Typical errors:** だ before か; かどうか for wh-questions.
- **Teach and test:** "I don't know" frames with tiles. Mastery: 8 of 10 tile-build items (no だ before か, かどうか for yes/no), and one embedded question in a typed answer.
- **Evidence:** profile G (§2 preamble).


#### `casual-sentence-particles` · B1 · grammar
- **Form:** よね, かな, っけ, じゃん, の?, わ (heard), な, ぞ, ぜ (recognised).
- **Meaning and use:** certainty, wondering, recalling, assertion.
- **Typical errors:** ぞ/ぜ imitated from anime; わ assigned to one gender only (it varies by region and age) [I].
- **Teach and test:** listening; production of かな, っけ, よね in casual tasks. Mastery: correct production of three.
- **Evidence:** profile G (§2 preamble).


#### `keigo-forms` · B1 · grammar
- **Form:** the five classes of the 2007 guidelines: 尊敬語 (お〜になる, いらっしゃる, 召し上がる, おっしゃる, ご覧になる); 謙譲語I (お〜する, 伺う, 拝見する, いただく), which lowers the speaker toward the person the action reaches; 謙譲語II or 丁重語 (参る, 申す, おる), polite toward the listener only; 丁寧語 (です, ます, ございます); 美化語 (お茶, ご飯).
- **Meaning and use:** recognised in shops, announcements and work; produced in fixed service phrases.
- **Typical errors:** humble used for others' actions; doubled keigo; 参る used as if it honoured the person visited (伺う does that; 参る is polite only toward the listener).
- **Teach and test:** announcement listening; respectful/humble sorting; contrast card 伺う (謙譲語I) against 参る (謙譲語II). Mastery: sorts heard forms by class and by whose action at 8 of 10, and produces four fixed service phrases by label in a shop or phone scene.
- **Evidence:** profile G (§2 preamble).


#### `te-iku-te-kuru` · B1 · grammar
- **Form:** -ていく, -てくる; the written 一方だ (a trend that keeps going). Added 9 Dec 2026.
- **Meaning and use:** direction, going and coming back, change over time.
- **Typical errors:** omitted (en: no direction marking); confused with 行く/来る as main verbs.
- **Teach and test:** time-line and movement items. Mastery: 8 of 10 choice items for direction and change over time, and -てきた or -ていく used once in a typed or spoken answer.
- **Evidence:** profile G (§2 preamble).


#### `compound-verbs` · B1 · grammar
- **Form:** stem + 始める, 終わる, 続ける, 出す, 合う, 込む, 切る, 直す. Added 9 Dec 2026.
- **Meaning and use:** aspect and manner; lexicalised compounds are learnt as words.
- **Typical errors:** dictionary form used instead of stem; 始める/出す nuance.
- **Teach and test:** decomposition items (read the parts); production for 始める, 終わる, 続ける. Mastery: reads 20 compounds (8 of 10 recognition items), and produces -始める, -終わる and -続ける in typed answers on a later day (4 of 5).
- **Evidence:** profile G (§2 preamble).


#### `jibun-reflexive` · B1 · grammar
- **Form:** 自分, 自分で, 自分の. Added 9 Dec 2026.
- **Meaning and use:** reflexive referring to the subject, also long-distance; Kansai and some groups use it for I or you (recognised).
- **Typical errors:** en "myself" mapped to 私自身 everywhere; 自分 referring to a non-subject.
- **Teach and test:** reference items (who is 自分?). Mastery: correct reference in 8 of 10 reading items, and 自分で used once in a typed answer.
- **Evidence:** profile G (§2 preamble).


#### `imperative-and-prohibitive-forms` · B1 · grammar
- **Form:** -え/-ろ (くれ, しろ, 来い), dictionary form + な, -なさい. Added 9 Dec 2026.
- **Meaning and use:** heard in sports, signs, songs, anime, quoted speech; なさい from parents, teachers, exams. Learners quote but do not command. Addressed to the learner, a plain imperative is rough or rude unless it comes from a parent, coach or close friend; recognised as such (R4).
- **Typical errors:** using plain imperatives to people; な (prohibitive) mistaken for sentence-final な.
- **Teach and test:** recognition on real signs and clips; quoting with と言われた (form label). Mastery: understands signs and clip lines (8 of 10), and quotes an imperative inside reported speech (-ろって言われた, label) in one typed answer.
- **Evidence:** profile G (§2 preamble).


#### `te-hoshii-and-tagaru` · B1 · grammar
- **Form:** -てほしい, -てもらいたい, -たがる, ほしがる. Added 9 Dec 2026.
- **Meaning and use:** wanting others to act; reporting others' wishes.
- **Typical errors:** -たい used for others; -てほしい to a superior (too direct).
- **Teach and test:** first vs third person items. Mastery: correct person choice.
- **Evidence:** profile G (§2 preamble).


#### `counterfactual-and-regret` · B1 · grammar
- **Form:** -ばよかった, -たらよかった, -なければよかった, -たら/-ば … のに. Added 9 Dec 2026.
- **Meaning and use:** should have, wish I hadn't, would have.
- **Typical errors:** en "should have" mapped to べきだった (too strong).
- **Teach and test:** regret tasks. Mastery: two regret forms produced.
- **Evidence:** profile G (§2 preamble).


#### `wa-ga-contrast-and-focus` · B1 · grammar
- **Form:** contrastive は, exhaustive が, 〜のは〜だ, が in subordinate clauses. Added 9 Dec 2026.
- **Meaning and use:** information structure; the B1 return promised at A1.
- **Typical errors:** は inside relative clauses; exhaustive が not perceived.
- **Teach and test:** contrastive reading items; cleft builds. Mastery: 80% correct は/が in mixed items.
- **Evidence:** profile G (§2 preamble).


#### `koto-ni-naru-suru` · B1 · grammar
- **Form:** ことにする, ことになる, ことにしている, ことになっている. Re-levelled from B2 (9 Dec 2026, review A1).
- **Meaning and use:** one's decision vs circumstances; rules and habits.
- **Typical errors:** ことにする for company decisions (sounds as if the speaker decided).
- **Teach and test:** who-decided items. Mastery: 8 of 10 who-decided items, and ことにした used once in a typed plan answer on a later day.
- **Evidence:** profile G (§2 preamble).


#### `aspect-tokoro` · B1 · grammar
- **Form:** dictionary form + ところ, -ているところ, -たところ; -たばかり. Re-levelled from B2 (9 Dec 2026, review A1).
- **Meaning and use:** about to, in the middle of, just did; ばかり for subjectively recent.
- **Typical errors:** -たところ vs -たばかり.
- **Teach and test:** timeline items. Mastery: 8 of 10 timeline items for the three stages and -たばかり, and -たところ used once in a typed or spoken answer.
- **Evidence:** profile G (§2 preamble).


#### `zu-ni-and-written-negatives` · B1 · grammar
- **Form:** -ないで, -ずに, せずに (for する). The written ず、 and ぬ moved to `renyou-chuushi-written-linking` (B2). Re-levelled from B2 (9 Dec 2026, review A1).
- **Meaning and use:** without doing, or instead of doing; -ないで in everyday speech, -ずに in careful speech and writing.
- **Typical errors:** しずに for せずに.
- **Teach and test:** taught with `te-form` contrasts (-て against -ないで); then -ずに as the careful variant. Mastery: 8 of 10 items (ないで/ずに for without, せずに formed correctly), and -ないで used once in a spoken or typed answer.
- **Evidence:** profile G (§2 preamble).


#### `uchi-ni-while` · B1 · grammar
- **Form:** -ているうちに, -ないうちに, adjective + うちに. Re-levelled from B2 (9 Dec 2026, review A1).
- **Meaning and use:** while a state lasts, before it changes.
- **Typical errors:** confused with 間に.
- **Teach and test:** choice items. Mastery: 8 of 10 choice items (うちに against 間に and 前に), and one -ないうちに answer in a typed task.
- **Evidence:** profile G (§2 preamble).


#### `you-to-suru-attempt` · B1 · grammar
- **Form:** volitional + とする (-ようとする, -おうとする), -ようとしない, -ようとしたら (just as I was about to). Added 9 Dec 2026 (resolver, review A2).
- **Meaning and use:** trying to do something (effort, often failed) and being about to do it; -ようとしない for someone who will not do it. Contrast -てみる: the action is actually done, to see the result.
- **Typical errors:** -てみる and -ようとする swapped (en "try" covers both); plain form + とする instead of the volitional; first-person -ようとしない (it describes others' refusal).
- **Teach and test:** contrast card with `te-miru-try`; timeline items (attempted and failed against done to see). Mastery: 4 of 5 choice items between -てみる and -ようとする, and one typed answer with -ようとしたけど (failed attempt, label) on a later day.
- **Evidence:** profile G (§2 preamble).


#### `okage-sei-cause` · B1 · grammar
- **Form:** N のおかげで, plain clause + おかげで, N のせいで, plain clause + せいで, sentence-final おかげだ / せいだ; おかげさまで as a fixed reply. Added 9 Dec 2026 (resolver, review A3).
- **Meaning and use:** cause with the speaker's evaluation: gratitude (おかげ) or blame (せい); から and ので are neutral. おかげさまで answers "how are you" and congratulations, with no literal cause.
- **Typical errors:** おかげで for a bad result (sarcastic unless meant); せいで for a neutral cause; the evaluation missed in listening (en and es "because of" is neutral).
- **Teach and test:** sort causes by the speaker's feeling; transform から sentences by label. Mastery: 4 of 5 choice items between おかげで, せいで and から, and one of each produced in a typed answer on a later day.
- **Evidence:** profile G (§2 preamble).


#### `additive-dake-de-naku` · B1 · grammar
- **Form:** N だけでなく N も, spoken N だけじゃなく(て) N も, plain clause + だけでなく; ばかりでなく and ばかりか recognised. Added 9 Dec 2026 (resolver, review A3).
- **Meaning and use:** not only … but also; ばかりか adds that the second item is more surprising and is written.
- **Typical errors:** も on the second item left out; だけ alone read as the whole meaning; ばかりか produced in speech.
- **Teach and test:** build items with two nouns or clauses; recognition of ばかりか in short articles. Mastery: N だけでなく N も produced in 2 typed answers on different days; ばかりか recognised in 4 of 5 reading items.
- **Evidence:** profile G (§2 preamble).


#### `work-and-study-vocab` · B1 · vocabulary
- **Form:** ~120 lemmas: 就職, 就活, アルバイト, 会議, 上司, 部下, 単位, 締め切り.
- **Meaning and use:** school, university and the workplace.
- **Typical errors:** 上司/先輩 confusion.
- **Teach and test:** reading job ads (real). Mastery: talks about study or work.
- **Evidence:** profile V (§2 preamble).


#### `technology-internet-vocab` · B1 · vocabulary
- **Form:** ~80 lemmas, mostly loans: アプリ, 投稿, フォロー, 既読, 通知.
- **Meaning and use:** phones and social media.
- **Typical errors:** loan meaning shifts (既読 has no English equivalent).
- **Teach and test:** UI-label reading. Mastery: reads app interfaces.
- **Evidence:** profile V (§2 preamble).


#### `housing-vocab` · B1 · vocabulary
- **Form:** 敷金, 礼金, 間取り, 1K, 2LDK, 管理費, 引っ越し.
- **Meaning and use:** renting in Japan.
- **Typical errors:** LDK read as letters in English.
- **Teach and test:** real listing images. Mastery: reads a listing.
- **Evidence:** profile V (§2 preamble).


#### `everyday-admin-vocab` · B1 · vocabulary
- **Form:** 区役所, 住民票, 在留カード, 印鑑, 届け出, 記入.
- **Meaning and use:** bureaucracy; forms in their order.
- **Typical errors:** 記入/記載; seal vs signature.
- **Teach and test:** form-filling. Mastery: completes a registration form.
- **Evidence:** profile V (§2 preamble).


#### `false-friends` · B1 · vocabulary
- **Form:** per native language: en (マンション, クレーム, スマート), zh-Hans (手紙, 勉強, 大丈夫), pt-BR and es (パン and others as positive hooks).
- **Meaning and use:** contents keyed by native language.
- **Typical errors:** the listed shifts.
- **Teach and test:** native-language-keyed cards. Mastery: 90% on the learner's own list.
- **Evidence:** profile V (§2 preamble).


#### `kango-compounds` · B1 · vocabulary
- **Form:** two-kanji on-reading compounds.
- **Meaning and use:** formal and news vocabulary; meaning guessable from parts.
- **Typical errors:** kun readings in compounds; homophones (公園/講演).
- **Teach and test:** guess-from-parts items. Mastery: reads unseen compounds of known kanji.
- **Evidence:** profile V (§2 preamble).


#### `kanji-set-b1` · B1 · vocabulary
- **Form:** ~350 more (to ~650), word first; typed via conversion.
- **Meaning and use:** recognition and typing; tracing on request.
- **Typical errors:** conversion picks the wrong homophone.
- **Teach and test:** reading and conversion-choice items. Mastery: reads B1 words without furigana.
- **Evidence:** profile K (§2 preamble).


#### `fast-speech-reductions` · B1 · pronunciation
- **Form:** すいません, reduced ありがとうございます, merged vowels and dropped morae.
- **Meaning and use:** casual Tokyo speech.
- **Typical errors:** not recognising reduced forms.
- **Teach and test:** listening only; not scored. Mastery: decodes reductions in clips.
- **Evidence:** profile P (§2 preamble).


#### `pitch-in-compounds-and-phrases` · B1 · pronunciation
- **Form:** compound accent rules, noun + particle accent.
- **Meaning and use:** one accent per phrase.
- **Typical errors:** each component keeps its own accent.
- **Teach and test:** accent line on phrases; shadowing. Not scored. Mastery: hears phrase accent.
- **Evidence:** profile P (§2 preamble).


#### `spoken-fillers` · B1 · phrasing
- **Form:** えーと, あの, その, なんか, まあ.
- **Meaning and use:** holding the floor; あの also gets attention.
- **Typical errors:** en "um" transferred; なんか overused.
- **Teach and test:** listening; spoken tasks with fillers allowed. Mastery: uses a filler at least twice in a 60-second Say-it or Talk answer without the transcript falling below its comprehension threshold; ASR transcript plus LLM check.
- **Evidence:** profile F (§2 preamble).


#### `idioms` · B1 · phrasing
- **Form:** body and nature idioms (気になる, 顔が広い, 気をつける), attested only [V-doc: map grading note 6].
- **Meaning and use:** everyday idioms.
- **Typical errors:** literal reading.
- **Teach and test:** meaning-match items from captions. Mastery: 20 idioms recognised.
- **Evidence:** profile F (§2 preamble).


#### `sequencing-a-story` · B1 · phrasing
- **Form:** まず, それから, そのあと, 最後に; te-form chains.
- **Meaning and use:** narrating events.
- **Typical errors:** tense in te-chains (only the last verb marks tense).
- **Teach and test:** picture-story retell. Mastery: five-step narration.
- **Evidence:** profile F (§2 preamble).


#### `expressing-opinion` · B1 · phrasing
- **Form:** と思う, かな, かもしれない, reasons with から.
- **Meaning and use:** soft opinion-giving.
- **Typical errors:** overly direct assertions.
- **Teach and test:** opinion tasks. Mastery: opinion with softener and reason.
- **Evidence:** profile F (§2 preamble).


#### `cause-and-consequence` · B1 · phrasing
- **Form:** から, ので, ため, その結果.
- **Meaning and use:** linking causes and results.
- **Typical errors:** register choice.
- **Teach and test:** short explanatory writing. Mastery: correct linkers by register.
- **Evidence:** profile F (§2 preamble).


#### `complaints-and-problems` · B1 · phrasing
- **Form:** 〜んですが…, すみませんが, -てもらえませんか.
- **Meaning and use:** indirect complaint and fix request.
- **Typical errors:** direct accusation.
- **Teach and test:** service-problem role-play. Mastery: indirect complaint with request.
- **Evidence:** profile F (§2 preamble).


#### `hopes-plans-ambitions` · B1 · phrasing
- **Form:** つもり, 予定, -たい, 〜といい.
- **Meaning and use:** plans and hopes.
- **Typical errors:** つもり vs 予定 nuance.
- **Teach and test:** future-plans tasks. Mastery: plan and hope distinguished.
- **Evidence:** profile F (§2 preamble).


#### `online-comments-and-replies` · B1 · phrasing
- **Form:** comment formulas; polite or casual by thread.
- **Meaning and use:** commenting on posts and videos.
- **Typical errors:** mismatched register.
- **Teach and test:** reply-choice items. Mastery: matching register.
- **Evidence:** profile F (§2 preamble).


#### `summarising-a-short-text` · B1 · phrasing
- **Form:** によると, 〜そうです, 〜ということです.
- **Meaning and use:** main points of an article.
- **Typical errors:** copying sentences.
- **Teach and test:** summary tasks on graded real articles. Mastery: three-point summary.
- **Evidence:** profile F (§2 preamble).


#### `checking-understanding` · B1 · phrasing
- **Form:** 〜ということですか, もう一度お願いします (formula), N って (asking what N means) (labels).
- **Meaning and use:** repair and confirmation.
- **Typical errors:** silence instead of checking.
- **Teach and test:** listening with repair turns. Mastery: confirms and asks again.
- **Evidence:** profile F (§2 preamble).


#### `informal-go-between` · B1 · phrasing
- **Form:** って, と言っていた, つまり.
- **Meaning and use:** relaying between two people.
- **Typical errors:** politeness level not adapted to each listener.
- **Teach and test:** three-party mediation tasks. Mastery: relays with level adapted.
- **Evidence:** profile F (§2 preamble).


#### `formal-register` · B1 · register
- **Form:** ではありません, わたくし, formal vocabulary, email openers.
- **Meaning and use:** emails to teachers and offices.
- **Typical errors:** casual vocabulary in formal emails.
- **Teach and test:** email writing with template frames. Mastery: correct formal email.
- **Evidence:** profile F (§2 preamble).


#### `casual-speech-production` · B1 · register
- **Form:** plain forms, dropped particles, casual particles.
- **Meaning and use:** used once the relationship invites it (an explicit offer to drop です/ます, タメ口, is recognised); switching back to です/ます signals distance or respect.
- **Typical errors:** switching too early; anime styles.
- **Teach and test:** casual role-plays with set relationships. Mastery: keeps plain style through a 6-turn Text scene with a set friend relationship, and switches back to です/ます when the scene adds a stranger (politeness tags, grader).
- **Evidence:** profile F (§2 preamble).


#### `first-person-and-speech-styles` · B1 · register
- **Form:** 私, わたくし, 僕, 俺, あたし, うち; endings ぞ, ぜ, わ, かしら.
- **Meaning and use:** choices that signal formality, age and gender style; learners choose; fiction styles recognised.
- **Typical errors:** 俺 in polite contexts; fiction styles imitated; お前 and てめえ reused from anime (rude outside close friendship or fiction; recognised, never produced: R4, with `strong-language-awareness`).
- **Teach and test:** recognition; learner sets own casual first person. Mastery: chooses the first person and ending that fit a set relationship in 4 of 5 choice items, keeps 私 in polite production, and rates お前/てめえ lines as rude in 4 of 5 recognition items.
- **Evidence:** profile F (§2 preamble).


#### `indirectness-and-refusals` · B1 · register
- **Form:** ちょっと…, trailing けど, 考えておきます, 検討します.
- **Meaning and use:** refusal without no; reading unsaid meaning.
- **Typical errors:** direct いいえ; taking 考えておきます literally.
- **Teach and test:** interpretation items. Mastery: interprets indirect refusals.
- **Evidence:** profile F (§2 preamble).


### B2

#### `causative-passive` · B2 · grammar
- **Form:** -させられる; godan short form -される (待たされる).
- **Meaning and use:** being made to do something, with a sense of imposition.
- **Typical errors:** passive of causative mis-ordered (-られさせる); short form not recognised.
- **Teach and test:** form building from causative; listening to complaints. Mastery: forms and reads both versions.
- **Evidence:** profile G (§2 preamble).


#### `explanatory-wake-mono` · B2 · grammar
- **Form:** わけだ, わけではない, わけがない, わけにはいかない; もの/もん; ことだ.
- **Meaning and use:** conclusions, partial negation, impossibility, social impossibility; reasons and general truths; advice.
- **Typical errors:** わけではない vs わけがない confused; もん heard as childish only.
- **Teach and test:** paraphrase-choice items. Mastery: four わけ patterns distinguished.
- **Evidence:** profile G (§2 preamble).


#### `written-plain-style-dearu` · B2 · grammar
- **Form:** である, であった, ではない; だ-style in writing.
- **Meaning and use:** essays, reports, articles; mixing with です/ます is an error in one text.
- **Typical errors:** mixed styles in one text (all groups).
- **Teach and test:** style-conversion items; essays graded for consistency. Mastery: consistent style in a 400-character text.
- **Evidence:** profile G (§2 preamble).


#### `compound-particles` · B2 · grammar
- **Form:** について, に対して, によって/による, として, にとって, に関して, をめぐって.
- **Meaning and use:** connectors of news and discussion.
- **Typical errors:** について/に対して; にとって with action verbs.
- **Teach and test:** news-reading items. Mastery: 8 of 10 choice items, and two of them used in a 200-character written task judged by the grader.
- **Evidence:** profile G (§2 preamble).


#### `ba-hodo-and-degree` · B2 · grammar
- **Form:** -ば -ほど, ほど (degree), くらい, わりに (more or less than expected).
- **Meaning and use:** proportional change; degree.
- **Typical errors:** missing repetition of the verb.
- **Teach and test:** build items. Mastery: 8 of 10 formation items (verb repeated: V-ば V-る ほど), and わりに recognised in 4 of 5 items.
- **Evidence:** profile G (§2 preamble).


#### `headline-grammar-recognition` · B2 · grammar
- **Form:** labels: noun-final headlines, dropped particles and copula, sentence-final へ, 、 for は, verb stems.
- **Meaning and use:** news headlines and on-screen captions; recognition only (exemption needed, map grading note 1).
- **Typical errors:** headline tense misread (past events in non-past form).
- **Teach and test:** real headlines matched to their article gist; never produced. Mastery: 80% gist accuracy.
- **Evidence:** profile R (§2 preamble). Recognition only; as a grammar concept it needs the recognition-only exemption (§5).


#### `renyou-chuushi-written-linking` · B2 · grammar
- **Form:** stem + 、, i-adjective -く、, であり、, -ず、 (連用中止形); the old negative ぬ in set phrases recognised (moved here from `zu-ni-and-written-negatives`). Added 9 Dec 2026.
- **Meaning and use:** written clause linking in place of the te-form.
- **Typical errors:** te-form in formal writing; reading the stem as a noun.
- **Teach and test:** style-conversion in essays; recognition in news. Mastery: used in a formal written task.
- **Evidence:** profile G (§2 preamble).


#### `ko-so-a-in-discourse` · B2 · grammar
- **Form:** その, あの, この (and それ, あれ, これ) in text and talk. Added 9 Dec 2026.
- **Meaning and use:** そ for just-mentioned or one-sided knowledge, あ for shared memory, こ for what follows or what the speaker holds close.
- **Typical errors:** あの for something only the speaker knows; その for shared memories.
- **Teach and test:** reference items in dialogues and paragraphs. Mastery: 8 of 10 reference items in dialogues and paragraphs on two days, and その/あの chosen correctly in one typed reply.
- **Evidence:** profile G (§2 preamble).


#### `certainty-ni-chigainai` · B2 · grammar
- **Form:** plain + に違いない (written に相違ない), plain + はずがない, plain + わけがない; the scale かもしれない < だろう < はずだ < に違いない. Added 9 Dec 2026 (resolver, review A3).
- **Meaning and use:** the speaker's degree of certainty: firm conclusion from evidence (に違いない), and impossibility from reasoning (はずがない) or emotional rejection (わけがない, more spoken).
- **Typical errors:** はずがない and はずではない confused; に違いない in casual speech (sounds bookish; natives say きっと〜と思う or 絶対〜); わけがない for neutral reasoning.
- **Teach and test:** ordering items on the certainty scale; rewrite a guess at a stated certainty. Mastery: 8 of 10 scale items, and はずがない and に違いない each used once in a typed answer on a later day.
- **Evidence:** profile G (§2 preamble).


#### `partial-negation-towa-kagiranai` · B2 · grammar
- **Form:** plain + とは限らない, often with 必ずしも; というわけではない and わけではない (also in `explanatory-wake-mono`). Added 9 Dec 2026 (resolver, review A3).
- **Meaning and use:** partial negation (not necessarily, not always) against full negation; frequent in argument, news commentary and polite disagreement.
- **Typical errors:** read as full negation (all groups); 必ずしも with a positive verb; とは限らない attached to a noun without the copula form the frame needs.
- **Teach and test:** partial against full negation choice items; reformulate a sweeping claim as a partial one. Mastery: 4 of 5 choice items, and one typed reformulation judged by the grader on a later day.
- **Evidence:** profile G (§2 preamble).


#### `risk-kanenai-osore` · B2 · grammar
- **Form:** masu stem + かねない, plain or N の + おそれがある, 〜可能性がある. Added 9 Dec 2026 (resolver, review A3).
- **Meaning and use:** risk of an unwanted outcome: かねない in commentary and careful speech, おそれがある as the fixed phrase of weather warnings, official notices and news; 可能性がある neutral (good or bad).
- **Typical errors:** かねない read as "cannot" (the かねる/かねない reversal); かねない for good outcomes; おそれがある in casual speech.
- **Teach and test:** recognition in real warnings and news captions first; then rewrite items (state a risk in written style). Mastery: 8 of 10 news-recognition items, and one typed risk statement with おそれがある or かねない on a later day.
- **Evidence:** profile G (§2 preamble).


#### `news-and-media-vocab` · B2 · vocabulary
- **Form:** ~250 lemmas, mostly kango: 報道, 首相, 発表, 事件, 容疑者.
- **Meaning and use:** news comprehension.
- **Typical errors:** homophone kango.
- **Teach and test:** NHK-style real articles with furigana above level. Mastery: follows a news item.
- **Evidence:** profile V (§2 preamble).


#### `society-politics-vocab` · B2 · vocabulary
- **Form:** ~200 lemmas: 選挙, 政党, 少子化, 高齢化, 格差.
- **Meaning and use:** social issues.
- **Typical errors:** kango segmentation.
- **Teach and test:** reading real articles. Mastery: explains a social issue with key terms.
- **Evidence:** profile V (§2 preamble).


#### `business-and-economy-vocab` · B2 · vocabulary
- **Form:** ~200 lemmas: 円安, 景気, 物価, 決算, 取引先.
- **Meaning and use:** business news and work.
- **Typical errors:** 円安/円高 direction.
- **Teach and test:** reading real business news. Mastery: summarises a business item.
- **Evidence:** profile V (§2 preamble).


#### `science-environment-vocab` · B2 · vocabulary
- **Form:** ~200 lemmas: 地震, 津波, 温暖化, 避難, 研究.
- **Meaning and use:** science and disaster preparedness.
- **Typical errors:** 避難 vs 非難 homophones.
- **Teach and test:** disaster-alert reading (real formats). Mastery: understands an alert.
- **Evidence:** profile V (§2 preamble).


#### `arts-culture-vocab` · B2 · vocabulary
- **Form:** ~200 lemmas: 作品, 監督, 声優, 漫画家, 茶道.
- **Meaning and use:** arts and pop culture.
- **Typical errors:** loan vs kango choice.
- **Teach and test:** reviews and interviews. Mastery: discusses a work.
- **Evidence:** profile V (§2 preamble).


#### `word-building` · B2 · vocabulary
- **Form:** 不, 無, 未, 非 + N; N + 化, 的, 性, 感; adjective + さ, み; -っぽい, -らしい. Re-described 9 Dec 2026.
- **Meaning and use:** productive derivation; guessing new words.
- **Typical errors:** 不/無/未/非 choice; 的 overuse.
- **Teach and test:** decomposition and guess items. Data: affix, base, layer. Mastery: reads unseen derived words.
- **Evidence:** profile V (§2 preamble).


#### `kanji-set-b2` · B2 · vocabulary
- **Form:** ~350 more (to ~1,000).
- **Meaning and use:** news and B2 bands; furigana only above level.
- **Typical errors:** look-alike kanji, homophones.
- **Teach and test:** reading items. Mastery: reads B2 words without furigana.
- **Evidence:** profile K (§2 preamble).


#### `mimetics-extended` · B2 · vocabulary
- **Form:** shapes ABAB, AっBり, ABり, AーB; ~150 lemmas across sound, manner, state and feeling. Added 9 Dec 2026.
- **Meaning and use:** manga, food, weather, pain and emotion descriptions; very frequent in speech and media [I].
- **Typical errors:** register (some childish, some neutral); attachment errors.
- **Teach and test:** sound-image matching; clips; doctor's-office pain descriptions. Data: shape, attachment (する/と/に/だ), semantic field. Mastery: 80 recognised, 20 produced.
- **Evidence:** profile V (§2 preamble).


#### `reading-aloud-rhythm` · B2 · pronunciation
- **Form:** phrasing, pauses at 、, accent in phrases.
- **Meaning and use:** presentations and reading aloud.
- **Typical errors:** word-by-word pauses.
- **Teach and test:** recorded reading; scored as feedback only. Mastery: feedback only (D8): the transcript of a 30-second reading matches the text at its comprehension threshold, and pauses fall at 、 and 。 in the pause-timing check; phrasing and pitch are not scored until a prosody scorer exists.
- **Evidence:** profile P (§2 preamble).


#### `argument-connectors` · B2 · phrasing
- **Form:** しかし, 一方, つまり, さらに, そのため, したがって.
- **Meaning and use:** building an argument.
- **Typical errors:** spoken でも in essays.
- **Teach and test:** essay writing. Mastery: five connectors in an essay.
- **Evidence:** profile O (§2 preamble).


#### `concession-and-opposition` · B2 · phrasing
- **Form:** とはいえ, にもかかわらず, ものの, ながらも.
- **Meaning and use:** concession in writing.
- **Typical errors:** register mismatch.
- **Teach and test:** writing tasks. Mastery: two concessive forms used.
- **Evidence:** profile O (§2 preamble).


#### `facilitating-a-discussion` · B2 · phrasing
- **Form:** the polite question endings -でしょうか and respectful -れますか, a name + さん as the address frame, では次に (labels).
- **Meaning and use:** meetings with indirectness.
- **Typical errors:** direct calling-out.
- **Teach and test:** meeting simulations. Mastery: invites views politely.
- **Evidence:** profile O (§2 preamble).


#### `hedging-and-nuance` · B2 · phrasing
- **Form:** かもしれない, と思われる, 気がする, ような, ちょっと.
- **Meaning and use:** constant hedging.
- **Typical errors:** under-hedging.
- **Teach and test:** rewrite to soften. Mastery: rewrites 4 of 5 blunt statements with a hedge that the LLM rubric judges appropriate to the stated relationship, on two days.
- **Evidence:** profile O (§2 preamble).


#### `online-collaboration` · B2 · phrasing
- **Form:** 確認します, 担当, 了解です, 承知しました.
- **Meaning and use:** shared tasks in chat.
- **Typical errors:** 了解です to superiors (debated; 承知しました safer) [I].
- **Teach and test:** chat simulations. Mastery: correct confirmations by hierarchy.
- **Evidence:** profile O (§2 preamble).


#### `polite-disagreement` · B2 · phrasing
- **Form:** そうですね…, 確かに〜けど, でも.
- **Meaning and use:** disagreeing while keeping harmony.
- **Typical errors:** blunt 違います.
- **Teach and test:** role-play. Mastery: disagrees with softener.
- **Evidence:** profile O (§2 preamble).


#### `reformulating` · B2 · phrasing
- **Form:** つまり, 言い換えると, 要するに.
- **Meaning and use:** rephrasing.
- **Typical errors:** 要するに sounding dismissive.
- **Teach and test:** paraphrase tasks. Mastery: paraphrases.
- **Evidence:** profile O (§2 preamble).


#### `relaying-detailed-arguments` · B2 · phrasing
- **Form:** によると, と述べている, と主張している.
- **Meaning and use:** passing on arguments.
- **Typical errors:** reporting verbs.
- **Teach and test:** summary tasks. Mastery: relays two arguments.
- **Evidence:** profile O (§2 preamble).


#### `structuring-an-argument` · B2 · phrasing
- **Form:** 序論, 本論, 結論; まず, 次に, 最後に.
- **Meaning and use:** essay structure.
- **Typical errors:** conclusion first (en style) is acceptable but less usual [I].
- **Teach and test:** essays. Mastery: three-part essay.
- **Evidence:** profile O (§2 preamble). The feed cannot prove it (the task is a long written text): lesson path only, logged in §5.


#### `verb-noun-collocations` · B2 · phrasing
- **Form:** fixed pairs by label (電話をかける, 影響を与える, 注意を払う).
- **Meaning and use:** collocations.
- **Typical errors:** wrong verb.
- **Teach and test:** collocation matching. Mastery: 30 pairs.
- **Evidence:** profile O (§2 preamble).


#### `professional-writing-register` · B2 · register
- **Form:** opening and closing formulas, である/です style choice.
- **Meaning and use:** reports and formal emails.
- **Typical errors:** missing formulas.
- **Teach and test:** template-based writing. Mastery: correct formal email.
- **Evidence:** profile O (§2 preamble). The feed cannot prove it (the task is a long written text): lesson path only, logged in §5.


#### `business-keigo` · B2 · register
- **Form:** お世話になっております, させていただく, 申し訳ございません (formulae, cited whole); 伺う (謙譲語I) against 参る (謙譲語II); uchi-soto for one's boss.
- **Meaning and use:** producing keigo at work.
- **Typical errors:** doubled keigo; 参る where the action reaches the honoured person (伺う); させていただく overuse; さん for own boss to clients.
- **Teach and test:** email and phone simulations. Mastery: profile O on one business email and one phone scene on different days, with no doubled keigo and the 謙譲語I/II choice correct.
- **Evidence:** profile O (§2 preamble). The feed proves the phone part through a Talk scene; the email part is lesson path only (§5).


#### `kansai-ben-recognition` · B2 · register
- **Form:** へん, や, ほんま, あかん, おおきに; Kansai accent.
- **Meaning and use:** recognition; never presented as a joke accent.
- **Typical errors:** imitating badly.
- **Teach and test:** listening to real clips. Mastery: understands common Kansai forms.
- **Evidence:** profile R (§2 preamble). Recognition only.


### C1

#### `advanced-formal-patterns` · C1 · grammar
- **Form:** に際して, を踏まえ(て), をもって, にかかわらず, ものの, ざるを得ない, にほかならない, に相違ない, とはいえ (N1-type inventory, labels).
- **Meaning and use:** argument and commentary.
- **Typical errors:** used in speech.
- **Teach and test:** reading items, essay use. Mastery: two in writing.
- **Evidence:** profile G (§2 preamble).


#### `ellipsis-and-implicature` · C1 · grammar
- **Form:** unfinished clauses ending in ので, けど, し, が.
- **Meaning and use:** listeners fill in the rest.
- **Typical errors:** completing every sentence.
- **Teach and test:** inference items on real clips. Mastery: infers the unsaid.
- **Evidence:** profile G (§2 preamble).


#### `academic-lexicon` · C1 · vocabulary
- **Form:** ~800 kango lemmas.
- **Meaning and use:** academic texts.
- **Typical errors:** homophones.
- **Teach and test:** reading items. Mastery: reads academic abstracts.
- **Evidence:** profile V (§2 preamble).


#### `proverbs-and-references` · C1 · vocabulary
- **Form:** ことわざ as cited forms (e.g. 猿も木から落ちる as a citation, not a model sentence) and set expressions.
- **Meaning and use:** everyday proverbs in speech, columns and speeches; often clipped to their first half.
- **Typical errors:** literal reading; using rare proverbs in casual talk.
- **Teach and test:** meaning-match and situation items from captions and cited dictionaries; recognition of clipped first halves. Mastery: 30 proverbs recognised, 5 used appropriately.
- **Evidence:** profile V (§2 preamble).


#### `synonym-precision` · C1 · vocabulary
- **Form:** triplets native/Sino/loan (決める/決定する, 宿/旅館/ホテル).
- **Meaning and use:** register choice.
- **Typical errors:** kango in casual speech.
- **Teach and test:** choice items. Mastery: correct register choice.
- **Evidence:** profile V (§2 preamble).


#### `yojijukugo` · C1 · vocabulary
- **Form:** four-kanji idioms (一石二鳥, 一生懸命).
- **Meaning and use:** speeches and news.
- **Typical errors:** reading.
- **Teach and test:** recognition. Mastery: 40 recognised.
- **Evidence:** profile V (§2 preamble).


#### `net-slang-recognition` · C1 · vocabulary
- **Form:** attested net slang only (草, ワロタ, 乙, 〜み used as a noun-former), each with its caption or cited source [V-doc: map grading note 6].
- **Meaning and use:** comments, streams and boards; recognition only; dates quickly.
- **Typical errors:** using it in neutral tasks; 草 read literally.
- **Teach and test:** recognition in real comment screenshots; never produced. Mastery: understands 20 attested terms.
- **Evidence:** profile R (§2 preamble). Recognition only.


#### `kanji-set-c1` · C1 · vocabulary
- **Form:** ~600 more (to ~1,600).
- **Meaning and use:** literature, Wikipedia.
- **Typical errors:** rare readings.
- **Teach and test:** reading. Mastery: reads C1 words.
- **Evidence:** profile K (§2 preamble).


#### `expressive-intonation` · C1 · pronunciation
- **Form:** surprise, irony, hesitation, emphasis tunes.
- **Meaning and use:** expressive speech.
- **Typical errors:** flat delivery.
- **Teach and test:** shadowing. Not scored. Mastery: matches contours.
- **Evidence:** profile P (§2 preamble).


#### `script-historical-orthography` · C1 · pronunciation
- **Form:** ゐ, ゑ, けふ-type spellings, 國-type old forms. Added 9 Dec 2026.
- **Meaning and use:** pre-1946 texts (historical kana usage was replaced by the 1946 現代かなづかい notice and old character forms by the 1946 当用漢字表 and the 1949 当用漢字字体表 [I]), signs, brands; recognition only. Not script-track material despite its `script-` id: excluded from script cards and the A1 gate (§5).
- **Typical errors:** reading letters literally.
- **Teach and test:** recognition of real Aozora Bunko texts. Mastery: reads short old-style passages with support.
- **Evidence:** profile R (§2 preamble). Recognition only.


#### `debate-and-persuasion` · C1 · phrasing
- **Form:** argument frames, softened concessions.
- **Meaning and use:** persuading while preserving face.
- **Typical errors:** confrontational style.
- **Teach and test:** debate simulations. Mastery: persuasive turn with face-saving.
- **Evidence:** profile O (§2 preamble).


#### `explaining-cultural-references` · C1 · phrasing
- **Form:** という意味で, 〜に由来する.
- **Meaning and use:** explaining references.
- **Typical errors:** oversimplification.
- **Teach and test:** explanation tasks. Mastery: explains a reference.
- **Evidence:** profile O (§2 preamble).


#### `idiomatic-fluency` · C1 · phrasing
- **Form:** fillers, aizuchi, ellipsis together.
- **Meaning and use:** natural talk.
- **Typical errors:** textbook rigidity.
- **Teach and test:** free conversation. Mastery: profile O on two Talk scenes on different days (criteria: task, accuracy, register, interaction with fillers, aizuchi and ellipsis), pass ≥ 11/16 with no criterion below 2.
- **Evidence:** profile O (§2 preamble).


#### `irony-and-understatement` · C1 · phrasing
- **Form:** polite surface with negative message (labels: さすが, 結構です).
- **Meaning and use:** reading irony.
- **Typical errors:** literal reading.
- **Teach and test:** inference items. Mastery: identifies irony.
- **Evidence:** profile O (§2 preamble).


#### `steering-a-discussion` · C1 · phrasing
- **Form:** summarising and open-question frames.
- **Meaning and use:** guiding groups.
- **Typical errors:** too direct.
- **Teach and test:** facilitation tasks. Mastery: profile O on one Talk discussion scene where the learner must invite two views and summarise, on two days.
- **Evidence:** profile O (§2 preamble).


#### `storytelling-and-anecdote` · C1 · phrasing
- **Form:** narrative non-past for vividness, quoted speech with って and っていう, timing pauses.
- **Meaning and use:** spoken storytelling.
- **Typical errors:** monotone past tense.
- **Teach and test:** anecdote tasks. Mastery: profile O on two 2-minute spoken anecdotes on different days (criteria: order, tense shifts, timing of the punchline, register).
- **Evidence:** profile O (§2 preamble).


#### `synthesis-of-sources` · C1 · phrasing
- **Form:** によれば, 一方で, 両者.
- **Meaning and use:** combining sources.
- **Typical errors:** listing without synthesis.
- **Teach and test:** synthesis writing. Mastery: combines two sources.
- **Evidence:** profile O (§2 preamble). The feed cannot prove it (the task is a long written text): lesson path only, logged in §5.


#### `wordplay-and-humour` · C1 · phrasing
- **Form:** dajare (homophone puns), ボケ and ツッコミ roles, なんでやねん-type tsukkomi lines recognised as fixed forms, telop jokes.
- **Meaning and use:** manzai and variety humour depend on homophones, pitch and timing.
- **Typical errors:** missing homophone puns because the kanji differ; zh-Hans: reading the kanji and missing the sound pun.
- **Teach and test:** clip-based explanation items (what is the pun?); recognition first, a dajare of one's own as an optional task. Mastery: explains two puns and the ボケ/ツッコミ roles in a clip.
- **Evidence:** profile O (§2 preamble).


#### `written-cohesion` · C1 · phrasing
- **Form:** reference, ellipsis, connectors in long texts.
- **Meaning and use:** cohesive writing.
- **Typical errors:** repetition of nouns.
- **Teach and test:** long essays. Mastery: cohesive 800-character text.
- **Evidence:** profile O (§2 preamble). The feed cannot prove it (the task is a long written text): lesson path only, logged in §5.


#### `register-switching` · C1 · register
- **Form:** plain, です/ます and keigo inside one conversation; labels for switch points (aside, emphasis, closing).
- **Meaning and use:** natives drop into plain style for asides and feelings and back to です/ます for the main line; teachers and bosses switch to signal warmth or distance.
- **Typical errors:** unintended switches (all groups); learners who learnt casual speech first (heritage, anime) switch down too often.
- **Teach and test:** analyse switches in real clips (why here?), then role-plays with a switch point scored by the grader's politeness tags. Mastery: explains three switches and performs one appropriately.
- **Evidence:** profile O (§2 preamble).


#### `online-tone-and-register` · C1 · register
- **Form:** forum and anonymous-board styles.
- **Meaning and use:** recognised and adapted.
- **Typical errors:** adopting board slang.
- **Teach and test:** recognition. Mastery: identifies style.
- **Evidence:** profile O (§2 preamble).


#### `strong-language-awareness` · C1 · register
- **Form:** labels お前, てめえ, くそ, ばか, あほ (Kansai), 死ね (recognised as the strongest), and rude verb forms (-やがる).
- **Meaning and use:** Japanese rudeness lives mostly in register, pronouns and verb forms rather than swear words; ばか and あほ differ in force between Tokyo and Kansai [I]. Recognition only.
- **Typical errors:** en and es speakers look for a swear-word list and miss that plain お前 to a stranger is the insult; anime viewers reuse rough forms.
- **Teach and test:** clip-based tone rating (how rude, to whom), never produced in tasks; content filter blocks production in free tasks. Mastery: ranks offensiveness of heard lines in agreement with the key.
- **Evidence:** profile R (§2 preamble). Recognition only.


#### `literary-and-journalistic-register` · C1 · register
- **Form:** editorial and fiction styles.
- **Meaning and use:** columns, novels.
- **Typical errors:** reading speed.
- **Teach and test:** reading. Mastery: reads a column.
- **Evidence:** profile O (§2 preamble).


#### `regional-dialect-recognition` · C1 · register
- **Form:** labels for markers: Hakata (-ばい, -たい, -と?), Hiroshima (-じゃけえ), Tōhoku (-べ, voicing of mid-word consonants), Okinawan Japanese (ウチナーヤマトグチ markers) [I].
- **Meaning and use:** film, drama and documentary speech; recognition only, framed as varieties with their own norms, never jokes.
- **Typical errors:** stereotyping speakers; confusing Okinawan Japanese with the Ryukyuan languages.
- **Teach and test:** clip listening with region identification and gist items. Mastery: identifies region and gist for four varieties.
- **Evidence:** profile R (§2 preamble). Recognition only.


### C2

#### `classical-japanese-recognition` · C2 · grammar
- **Form:** labels なり, けり, べし, ず, む, ぬ, たり, the attributive and conclusive forms, historical kana in cited texts.
- **Meaning and use:** proverbs, haiku and tanka, song lyrics, school songs, ceremonies and set phrases; recognition only (exemption needed, map grading note 1).
- **Typical errors:** reading classical forms as modern ones (ぬ as negative vs perfective); zh-Hans: reading kanbun-style lines as Chinese.
- **Teach and test:** gloss-matching on cited public-domain texts (Aozora Bunko, classical anthologies) with a modern paraphrase given; never produced. Mastery: glosses the five commonest endings in cited lines.
- **Evidence:** profile R (§2 preamble). Recognition only; as a grammar concept it needs the recognition-only exemption (§5).


#### `connotation-and-nuance` · C2 · vocabulary
- **Form:** synonym sets with connotation.
- **Meaning and use:** nuance.
- **Typical errors:** neutral choices.
- **Teach and test:** choice items. Mastery: 8 of 10 choice items between synonym pairs by connotation, and a one-line explanation of 2 pairs judged by the LLM rubric.
- **Evidence:** profile V (§2 preamble).


#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Form:** rare and literary lemmas (rank 10,001+).
- **Meaning and use:** literature.
- **Typical errors:** unknown readings.
- **Teach and test:** reading. Mastery: reads literary text.
- **Evidence:** profile V (§2 preamble).


#### `kanji-set-c2` · C2 · vocabulary
- **Form:** rest of Jōyō plus common non-Jōyō.
- **Meaning and use:** full reading.
- **Typical errors:** name readings.
- **Teach and test:** reading. Mastery: reads Jōyō fully.
- **Evidence:** profile K (§2 preamble).


#### `prosody-for-precision` · C2 · pronunciation
- **Form:** pitch and phrasing for disambiguation.
- **Meaning and use:** precise speech.
- **Typical errors:** ambiguous phrasing.
- **Teach and test:** shadowing. Not scored. Mastery: disambiguates by prosody.
- **Evidence:** profile P (§2 preamble).


#### `regional-accents` · C2 · pronunciation
- **Form:** fast regional speech.
- **Meaning and use:** recognition only.
- **Typical errors:** misunderstanding.
- **Teach and test:** clip listening. Mastery: follows regional speech.
- **Evidence:** profile R (§2 preamble). Recognition only.


#### `allusion-and-wordplay` · C2 · phrasing
- **Form:** allusions and layered wordplay.
- **Meaning and use:** high-level humour.
- **Typical errors:** missing allusions.
- **Teach and test:** explanation tasks. Mastery: explains an allusion.
- **Evidence:** profile O (§2 preamble).


#### `building-consensus` · C2 · phrasing
- **Form:** frames by label: preliminary sounding-out (根回し), ご相談なのですが, ご意見を伺う, deferred decisions (持ち帰る, 検討します).
- **Meaning and use:** agreement prepared before the meeting so that no one loses face; the meeting confirms.
- **Typical errors:** en, es, fr, pt-BR: pushing for a vote in the meeting; reading 持ち帰る as a refusal or a delay rather than procedure.
- **Teach and test:** multi-step simulation (one-to-one sounding, then meeting) graded for sequence and face-saving. Mastery: completes the sequence without a direct confrontation.
- **Evidence:** profile O (§2 preamble).


#### `explaining-how-a-text-works` · C2 · phrasing
- **Form:** slant and framing analysis terms.
- **Meaning and use:** media literacy.
- **Typical errors:** content only.
- **Teach and test:** analysis tasks. Mastery: explains framing.
- **Evidence:** profile O (§2 preamble).


#### `fine-modification` · C2 · phrasing
- **Form:** fine hedges and endings.
- **Meaning and use:** precise attitude.
- **Typical errors:** blunt.
- **Teach and test:** rewrite tasks. Mastery: 4 of 5 rewrite items (shift the certainty or attitude of a statement by endings and hedges) judged by the C2 rubric (profile O), on 2 days.
- **Evidence:** profile O (§2 preamble).


#### `genre-conventions` · C2 · phrasing
- **Form:** seasonal openings (時候の挨拶), 拝啓 and 敬具, condolence taboo words (重ね言葉 avoided), speech openings and closings, column structure.
- **Meaning and use:** fixed genre rules that natives notice when broken.
- **Typical errors:** repeated words in condolences; wrong season greeting; 拝啓 without 敬具.
- **Teach and test:** template completion and error spotting; production in letter tasks. Mastery: a letter with correct seasonal opening and closing pair.
- **Evidence:** profile O (§2 preamble). The feed cannot prove it (the task is a long written text): lesson path only, logged in §5.


#### `managing-online-friction` · C2 · phrasing
- **Form:** de-escalation frames.
- **Meaning and use:** calming threads.
- **Typical errors:** escalating.
- **Teach and test:** simulation. Mastery: profile O on two simulated heated threads on different days: the reply keeps face, acknowledges, and moves on (rubric criteria named in the task).
- **Evidence:** profile O (§2 preamble).


#### `self-repair-and-restructuring` · C2 · phrasing
- **Form:** restart frames (いや, というか).
- **Meaning and use:** repair.
- **Typical errors:** abandoning sentences.
- **Teach and test:** spontaneous speech. Mastery: profile O on two Talk scenes with a planted long-sentence trap: the learner restarts or restructures and the final utterance is grammatical (LLM check on the transcript).
- **Evidence:** profile O (§2 preamble).


#### `social-meaning-of-variation` · C2 · register
- **Form:** dialect, politeness and first-person choices.
- **Meaning and use:** social meaning.
- **Typical errors:** stereotypes.
- **Teach and test:** analysis tasks. Mastery: explains choices.
- **Evidence:** profile O (§2 preamble).


#### `institutional-and-diplomatic-register` · C2 · register
- **Form:** official statements, ceremonies.
- **Meaning and use:** institutional Japanese.
- **Typical errors:** register gaps.
- **Teach and test:** reading and drafting with templates. Mastery: drafts formal statement.
- **Evidence:** profile O (§2 preamble).


#### `cross-cultural-mediation` · C2 · register
- **Form:** mediation frames: explaining hierarchy, indirectness, silence and apology norms to each side.
- **Meaning and use:** between Japanese and other cultures in work and travel; e.g. why すみません is not an admission of fault, why silence is not refusal.
- **Typical errors:** one-sided framing; essentialising "Japanese culture".
- **Teach and test:** three-party mediation tasks with a cultural misunderstanding to resolve. Mastery: both parties' views stated fairly and the misunderstanding resolved.
---
- **Evidence:** profile O (§2 preamble).

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless tagged]:
- **Vowels:** /a i u e o/, short and long (length phonemic); う unrounded or weakly rounded,
  centralised in Tokyo speech. No reduction in unstressed position.
- **Consonants:** /p b t d k g/, /s z/, /h/, /m n/, /r/ (flap), /j w/; allophones that matter to
  learners: し [ɕi], ち [tɕi], つ [tsu], ふ [ɸu], ひ [çi], じ/ぢ and ず/づ merged, word-initial
  ざ-row often affricated; /g/ as [ŋ] word-internally in older Tokyo speech, rarer in younger
  speakers (both accepted).
- **Moraic segments:** っ (geminate, one mora), ん (moraic nasal: [m], [n], [ŋ], a nasalised
  vowel or glide, and uvular [ɴ] at the end of an utterance; `moraic-n`), the second half of a
  long vowel (one mora).
- **Prosody:** Tokyo pitch accent: each word has a fixed high/low pattern, the first two morae
  differ in pitch, and the accent nucleus (the fall) is lexical; flat (平板) words have no fall.
  Not stress, not tone. Downstep through the phrase. Kansai has a different system (recognition
  only).
- **Devoicing:** /i u/ between voiceless consonants and in final -す; Tokyo norm, not required.

**Hard contrasts per native language:**
| Native | Hardest contrasts | Positive transfer |
|---|---|---|
| en | long vs short vowels, っ, mora timing, pure vowels (no diphthongs), r flap, つ word-initially, ふ, pitch not stress | — |
| es | vowel length, っ, ん as a mora, つ, ず/す voicing | five vowels, the flap |
| zh-Hans | vowel length, っ, pitch accent heard as tone, voicing (が/か: Mandarin contrasts aspiration, not voicing; `voicing-contrast-ja`) [I], ん as a mora | syllable-sized units, kanji |
| hi | ず/つ, single liquid for r and l, pitch accent | vowel length, geminates, SOV prosody |
| pt-BR | mora timing, nasalised vowels before ん, unstressed final e raised to i, epenthetic i after consonants, ティ/ディ palatalised to チ/ヂ in loanwords, つ | open syllables; ち (Brazilian [tʃi] before i is close to [tɕi]) |
| fr | rounded う, length, っ, ふ, final-syllable stress habit not needed | no lexical stress (pitch accent is new but does not fight stress) |

**Connected speech:** rendaku and counter sound changes (learnt per word), ん assimilation,
vowel devoicing, contractions (-てる, -ちゃう, -なきゃ, じゃ, って), casual reductions
(すいません, ありがとうございます shortened, ん for の and ら), and particle dropping in casual
speech.

**Intonation:** phrase-initial rise and downstep; final rise for casual questions; final
particles carry intonation that changes meaning (ね rising for confirmation, level for
agreement); boundary tones for surprise, doubt and emphasis (C1).

**Script–sound mapping:** kana are close to one-letter-one-mora with these exceptions: は, へ,
を as particles; long vowels spelt えい and おう but said as long え and long お; small kana;
じ/ぢ and ず/づ homophones; katakana ー; kanji readings depend on the word (heteronyms such as
今日, 一日, 上手, 方, 何, 生 need reviewed readings) [V-doc: `docs/languages/ja.md` §E.2].

**What ASR and TTS can and cannot do** [V-doc: `docs/languages/ja.md` §4, which cites its own
sources read 8 December 2026]:
- **Caption ASR:** YouTube captions first, then ElevenLabs Scribe; Japanese output has no word
  spacing, so segmentation is always the analyser's job.
- **Learner ASR:** Deepgram Nova-3 `multi` includes Japanese; a transcript can catch only
  errors that change the word (missing long vowel or っ, wrong particle, wrong verb form or
  politeness level), and only after both sides are converted to kana.
- **Cannot be scored from a transcript:** pitch accent, devoicing, r quality, vowel quality,
  mora timing when the word survives.
- **Pronunciation scorer at launch:** Azure pronunciation assessment `ja-JP`; Okiri's own
  mora-level scorer later. Pitch accent and devoicing are feedback only (D8).
- **TTS:** ElevenLabs and Azure `ja-JP` voices; heteronyms and names sent as kana so audio and
  furigana agree; generated clips round-tripped through ASR to check readings.

**What the pronunciation card must show:** kana with mora boundaries (dots), the accent line
(high/low over each mora, from UniDic and pyopenjtalk, labelled "predicted" until reviewed),
devoiced morae greyed, long vowels and っ as their own beat, the romaji only inside the script
track, audio from a reviewed Tokyo voice, and for minimal-pair items the pair family label
(short/long, single/geminate, with/without ん, accent pattern).

---

## §4 Frequency vocabulary plan

### 4.1 Sources in order, and the interim list: wordfreq `ja` (data CC BY-SA 4.0, code Apache-2.0), server-side only

**Deviation from two Okiri documents, stated (resolver, review B5).** The readiness brief makes
the Okiri caption pool the **primary** ranking source and wordfreq a "Cross-check of the top
10,000" kept server-side [V-doc: `docs/languages/ja.md` §2.1, row 5], and
`vocabulary-frequency-plan.md` §1.3 item 6 says "Do not use wordfreq (sunset, forms only)"
[V-doc]. This file follows the brief: **the caption pool plus Scribe transcripts is the primary
source** once it reaches ≥ 5M characters. Until then wordfreq is used as an **interim bootstrap
ranking, server-side only (case A in 4.6)**, because no cleared Japanese word list without
share-alike and with a spoken component exists today (below), and afterwards it stays as the
brief's cross-check. The plan's "do not use" was written for French, where Lexique is a better
lemmatised list; for Japanese the plan's reasons (sunset, forms only) are handled by the pool
blend and by re-lemmatising (4.4). This is an owner decision (§5 item 10). Nothing derived from
wordfreq is ever shipped in the app.

- **What it is:** Robyn Speer's wordfreq, version 3.1.1 installed today; its Japanese list
  blends five sources: Wikipedia, subtitles (OPUS OpenSubtitles 2018), web, Twitter and Reddit
  [V: README source table row "Japanese ja 5 … Yes Yes - - Yes Yes Yes -", read today].
- **Licence, quoted at the source today (9 Dec 2026,
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md, section "License"):**
  "`wordfreq` is freely redistributable under the Apache license (see `LICENSE.txt`), and it
  includes data files that may be redistributed under a Creative Commons
  Attribution-ShareAlike 4.0 license (<https://creativecommons.org/licenses/by-sa/4.0/>)." The
  same section adds that its OpenSubtitles data "may be used with attribution to OpenSubtitles"
  and lists Wikipedia, ParaCrawl and the Leeds Internet Corpus among its CC-licensed sources [V].
- **Commercial use:** allowed (CC BY-SA has no NonCommercial term) [V-doc:
  `vocabulary-frequency-plan.md` §1.2].
- **Two conditions read today that shape Okiri's use** [V]:
  1. The data is frozen: "the data is unlikely to be updated again" (README, top). Words that
     appeared after about 2021 are missing or under-ranked; Okiri's caption pool fills the gap.
  2. The README answers "Can I convert wordfreq to a more convenient form … like a CSV file?"
     with, in full: "No. The CSV format does not have any space for attribution or license
     information, and therefore does not follow the CC-By-SA license. Even if you tried to
     include the proper attribution in a header or in another file, someone would likely just
     strip it out." [V, re-read by the resolver today]. The author asks that the data not be
     exported to a table at all, with or without a header; Okiri therefore ships no table
     derived from wordfreq (4.6).
  3. **Credit naming** (NOTICE.md, which LICENSE.txt points to for the data): "Robyn Speer must
     be credited as Robyn Speer … Crediting Robyn Speer by a different name than one of the
     above is a serious violation of the license" [V,
     https://raw.githubusercontent.com/rspeer/wordfreq/master/NOTICE.md, read today]. Okiri's
     Sources screen and internal build notes use that name.
- **Size and coverage computed today** [V computed: wordfreq 3.1.1, `get_frequency_dict('ja')`,
  values sorted in descending order, recomputed by the resolver after review B8]: 214,960 forms;
  the frequencies sum to 0.990. The top 1,000 forms carry 72.0% and the top 2,000 carry 78.4%
  of the raw frequency mass (72.7% and 79.2% when divided by the list total of 0.990). The
  author's first figures (70.6% and 77.0%) could not be reproduced and are withdrawn. These are **forms** (MeCab
  short units with particles and endings), not lemmas: the top 40 include の, に, て, は, が, た,
  を, です, ます and inflection fragments such as なっ and まし [V computed]. Lemma coverage will
  be lower per rank once particles and endings are moved to grammar.
- **Why wordfreq and not the others:** the large spoken and written Japanese lists are
  restricted (BCCWJ list free for research and education only; CSJ paid; ReazonSpeech limited to
  Article 30-4 purposes) [V-doc: `docs/languages/ja.md` §2 and map source S7]; FrequencyWords'
  2018 Japanese path returns 404, but its 2016 file
  (https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2016/ja/ja_50k.txt)
  loads, and its top entries are kana fragments (い, の, は, て, た, に, な, を, る) because
  Japanese subtitles have no word spaces [V, read today by the resolver], so its counts are not
  words and it is rejected; Leipzig could not be
  verified (below). wordfreq is the only checked, commercial-use, word-level Japanese list with
  a spoken-like component (subtitles, Twitter, Reddit). *(judgement)*

### 4.2 Fallback and companions

| Source | Role | Licence checked today | Consequence |
|---|---|---|---|
| **Tatoeba Japanese sentences** (249,021 sentences [V-doc: map S6]) counted with Sudachi | **Fallback** ranking with no share-alike; conversational check | Terms of use read today: sentences carry CC BY 2.0 FR or CC0; "We are not generally opposed to using our content for commercial purposes. However, this choice depends primarily on contributors." [V https://tatoeba.org/en/terms_of_use] | Attribution only; per-sentence licences must be respected (CC BY and CC0 sentences only); counts derived by Okiri are facts [I] |
| **UD_Japanese-GSD** treebank | Gold segmentation check for the lemmatiser | "licensed under the Creative Commons License Attribution-ShareAlike 4.0 International" [V LICENSE.txt today] | Internal testing only; nothing shipped |
| **Okiri caption pool + Scribe transcripts** | **Long-term primary** once ≥ 5M characters [V-doc: `docs/languages/ja.md` §2.1] | Counting only, never redistributed [V-doc] | Blended with wordfreq; ranks stay server-side |
| **scriptin/kanji-frequency** | Kanji sets per level | CC BY 4.0 [V-doc: map S3, verified 8 Dec] | Attribution |
| **Leipzig Corpora Collection (Japanese)** | Would be a no-share-alike written cross-check | **Not verified:** the site served an anti-bot challenge and the download host a 403 today | Cleared only when a person opens the terms page or Leipzig confirms by email; Wiktionary's claim of CC BY 4.0 [V-doc: `vocabulary-frequency-plan.md` §1.1] is secondary |
| **BCCWJ frequency list, CSJ** | Comparison only if NINJAL grants commercial use | Research and education only; CSJ paid [V-doc] | Not used until NINJAL agrees in writing |

### 4.3 Segmenter, lemmatiser and their licences

- **SudachiPy + SudachiDict** (mode B, normalised dictionary form) for lemmas. SudachiPy's
  LICENSE file is the Apache License 2.0 [V, read today]; SudachiDict's README says "SudachiDict
  by Works Applications Co., Ltd. is licensed under the Apache License, Version2.0" [V, read
  today, https://raw.githubusercontent.com/WorksApplications/SudachiDict/develop/README.md].
- **fugashi + UniDic** for readings and accent types. NINJAL's commercial-use page, read today:
  "GPL v2.0 / LGPL v2.1 / 修正BSD のトリプルライセンスですので、営利目的での利用は自由に行うことができます"
  ("as a triple licence of GPL 2.0, LGPL 2.1 and modified BSD, it may be used freely for
  profit"), for written UniDic 2.x and later and spoken UniDic 2.2.x and later [V,
  https://clrd.ninjal.ac.jp/unidic/commerce_use.html]. Okiri takes it under modified BSD.
- wordfreq's own Japanese tokenisation is MeCab with ipadic [V: README]; its forms are
  re-analysed with Sudachi before ranking (4.4).

### 4.4 Normalisation

1. Unicode NFKC (half-width katakana and full-width Latin folded) [V-doc: `docs/languages/ja.md` §E.3].
2. Each wordfreq form is analysed with Sudachi; its frequency is credited to the **normalised
   dictionary form** (分かる, わかる and 解る merge; 食べ and 食べる merge).
3. **Removed from the vocabulary ranks and pinned as grammar:** particles, the copula, auxiliary
   verbs and endings (ます, た, ない, れる/られる, そう, らしい), inflection fragments (なっ, まし).
4. **Spoken contractions** (-てる, -ちゃう, -なきゃ, じゃん) map to their full forms for counting;
   the spoken form is kept for display [V-doc: `docs/languages/ja.md` §2.2].
5. **Variants merged:** okurigana variants, loanword long-vowel variants (コンピューター and
   コンピュータ), iteration marks, old character forms; hiragana and katakana spellings of the
   same native word merge when Sudachi gives one normalised form.
6. **Excluded:** digits, Latin-only tokens, emoji, kaomoji, w and 笑 (pinned to
   `informal-messages`), and proper nouns (person and place names), except place names in the
   A1–A2 hand lists.
7. **Hand-pinned to the top, not ranked:** particles, こそあど, numbers and counters, greetings and
   set phrases, aizuchi and fillers [V-doc: `docs/languages/ja.md` §2.2].
8. **Audit before use:** the top 2,000 lemmas are reviewed by two AI reviewers for segmentation
   errors (wordfreq's MeCab units against Sudachi's), with Tatoeba and caption-pool ranks as
   tie-breakers *(judgement)*.

### 4.5 Rank bands per level

Cumulative lemma targets from the map (§ Vocabulary targets); ranks are lemma ranks after 4.4,
hand-pinned closed classes excluded.

| Level | Lemma rank band | Cumulative receptive target | Kanji (cumulative) |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | ~100 |
| A2 | 1,001–2,000 | ~2,000 | ~300 |
| B1 | 2,001–3,500 | ~3,500 | ~650 |
| B2 | 3,501–6,000 | ~6,000 | ~1,000 |
| C1 | 6,001–10,000 | ~10,000 | ~1,600 |
| C2 | 10,001–15,000+ | ~15,000+ | 2,136 Jōyō + common others |

The bands are planning numbers [V-doc: map]; thematic concepts can pull a lower-ranked word
into an earlier level (konbini, station and admin words) with a note.

### 4.6 The share-alike consequence

Following `vocabulary-frequency-plan.md` §1.2 [V-doc], rewritten by the resolver (review B5):
- **wordfreq: server-side rank only (case A).** Ranks live in Supabase `word_frequency`, hidden by
  RLS; clients get "teach these next" or per-clip band shares. Nothing derived from wordfreq is
  shared, so share-alike is not triggered; attribution (Robyn Speer, by that name, per NOTICE.md,
  and the sources the README names) is still given in the app's Sources screen *(judgement)*.
- **No wordfreq-derived table in the app (case B is closed for wordfreq).** The wordfreq README
  asks that its data not be turned into a table at all, because attribution in a header or a
  side file tends to get stripped (4.1). Okiri honours that request even though CC BY-SA alone
  would allow a licensed table.
- **If an in-app lemma table is needed** (offline tap-to-learn, the plan's case B), it is built
  only from Tatoeba counts (CC BY 2.0 FR and CC0 sentences; attribution to Tatoeba and its
  contributors) and caption-pool counts (Okiri's own facts), and carries no wordfreq values. No
  share-alike applies to it [I].
- **Not affected:** app code, lesson content, glosses (JMdict glosses are themselves CC BY-SA and
  live in their own file [V-doc: `docs/languages/ja.md` §4]), the backend and learner data.
- **For counsel** (`vocabulary-frequency-plan.md` §1.5): whether per-clip band shares derived
  from server-side wordfreq ranks add up to a substantial portion; the same question as French.

---

## §5 Open questions and owner decisions

1. **Recognition-only exemption** for `headline-grammar-recognition` and
   `classical-japanese-recognition` (grammar) still needs confirming for Japanese (map grading
   note 1). `imperative-and-prohibitive-forms` stays productive through quoting (a quoted
   imperative in reported speech, resolver criterion), so it needs no exemption.
2. **A2 grew from 52 to 61** with eight grammar additions (one by the resolver). If A2 is too heavy, the candidates to
   move to B1 are `plural-suffixes-tachi`, `noun-lists-ya-ka-toka` and `o-go-beautifying-prefix`
   *(judgement)*.
3. **`docs/curriculum/README.md`** still lists ja at 239 concepts; it is outside this session's
   files and needs updating by whoever owns the index (267 after the resolver pass; level counts
   77/61/56/33/24/16; 228 counted for level-up). `docs/non-latin-foundation.md` §2.1 also lists
   ja as "18, pronunciation (17 at A1, 1 at A2)"; the map now has 18 `script-` ids plus
   `alphabet-and-spelling-aloud` (19 in all), one of them (`script-historical-orthography`) at C1.
4. **wordfreq is frozen** (data to about 2021). When the caption pool reaches its size target,
   decide the blend weights (pool against wordfreq) and whether wordfreq stays as a check only.
5. **Leipzig's Japanese corpora**: a person should open the terms page (blocked for automated
   clients today) to see whether a no-share-alike written list is available.
6. **NINJAL**: ask whether BCCWJ lemma counts may be used commercially; if yes, it becomes the
   written companion.
7. **Pitch accent data** (UniDic, pyopenjtalk) is predicted; no reviewed accent list exists. AI
   review can check consistency against the NHK dictionary only where a licensed copy is
   available [I].
8. **No native-speaker review** is assumed. The AI reviewers should test every [I] form claim
   in §2, especially the keigo forms, the counter sound changes and the Kansai forms.
9. **Gendered speech framing** in `first-person-and-speech-styles` and `casual-sentence-particles`
   (map judgement call 10). Neither AI reviewer raised a problem with the "choices, not rules"
   framing; it stays open because no Japanese speaker has read it.
10. **Frequency-source deviation (resolver, review B5).** The owner confirms wordfreq as the
    interim server-side bootstrap (4.1) against `vocabulary-frequency-plan.md` §1.3 item 6, and
    that no wordfreq-derived table ships in the app (4.6).
11. **`script-historical-orthography` and the engine's prefix rule (review B1).** The id keeps its
    `script-` prefix (ids are never renamed in this pass). The engine identifies script concepts
    by that prefix (`docs/non-latin-foundation.md` §2.1), so the foundation owner must limit the
    rule to A1–A2 ids or list this id as an exception; otherwise it would get script cards.
12. **Feed path gaps (review B2).** The feed cannot prove five concepts whose task is a long
    written text: `written-cohesion`, `structuring-an-argument`, `professional-writing-register`,
    `synthesis-of-sources`, `genre-conventions`; and only the phone half of `business-keigo`. A
    feed-only learner cannot complete B2–C2 until a feed writing task exists or the owner
    accepts lesson-only proof for these.
13. **Recognition-only grammar.** Exemption still needed for `headline-grammar-recognition` and
    `classical-japanese-recognition` (item 1). The seven grammar concepts review B3 found
    recognition-only (`omission-and-particle-dropping`, `keigo-forms`, `compound-verbs`,
    `jibun-reflexive`, `te-iru`, `spoken-contractions`, `deshou-probability`) and
    `imperative-and-prohibitive-forms` now have a productive criterion, so they need no exemption.
14. **JLPT and CEFR.** Whether the JLPT organisers publish CEFR reference levels for JLPT results
    could not be checked (jlpt.jp in maintenance today). If they do, cite them as a cross-check.

---

## §6 Sources

**Read or computed today (9 December 2026):**
- wordfreq README (licence section, Japanese source row, sunset note, CSV question):
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- wordfreq 3.1.1 from PyPI, Japanese list size and coverage [V computed]
- FrequencyWords README and LICENSE (MIT code, CC BY-SA 4.0 content); Japanese 2018 50k path
  returned 404: https://github.com/hermitdave/FrequencyWords [V]
- SudachiPy LICENSE (Apache 2.0):
  https://raw.githubusercontent.com/WorksApplications/SudachiPy/develop/LICENSE [V]
- SudachiDict README, "Licenses" section:
  https://raw.githubusercontent.com/WorksApplications/SudachiDict/develop/README.md [V]
- NINJAL UniDic commercial use: https://clrd.ninjal.ac.jp/unidic/commerce_use.html [V]
- UD_Japanese-GSD LICENSE.txt:
  https://raw.githubusercontent.com/UniversalDependencies/UD_Japanese-GSD/master/LICENSE.txt [V]
- Tatoeba terms of use: https://tatoeba.org/en/terms_of_use [V]
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download/Japanese (anti-bot
  challenge) and https://downloads.wortschatz-leipzig.de/corpora/ (403) [V: failure only]
- `python3 docs/curriculum/validate.py docs/curriculum/ja.md`: OK, 259 concepts (author) and
  267 (resolver) [V computed]
- Resolver, read today: wordfreq LICENSE.txt
  (https://raw.githubusercontent.com/rspeer/wordfreq/master/LICENSE.txt) and NOTICE.md
  (https://raw.githubusercontent.com/rspeer/wordfreq/master/NOTICE.md); the README CSV section
  again; FrequencyWords Japanese 2016 file (200) and 2018 path (404); wordfreq 3.1.1 coverage
  recomputed; https://www.jlpt.jp/e/about/cefr_reference.html and
  https://www.jlpt.jp/about/cefr_reference.html (maintenance page only) [V; V: failure only for
  jlpt.jp]

**Okiri documents [V-doc]:** `docs/curriculum/ja.md` (the map, its sources S1–S8, kanji plan
and contrast notes); `docs/curriculum/can-do.md` §1–§4; `docs/curriculum/notes/README.md`;
`docs/languages/ja.md` §2 (frequency plan), §E (engine), §4 (speech routing);
`docs/vocabulary-frequency-plan.md` §1; `docs/non-latin-foundation.md` §2–§4;
`docs/content-sources/by-language/asian.md` §1 (Aozora Bunko and public-domain terms).

**From knowledge, not checked today [I]:** Makino and Tsutsui, *A Dictionary of Basic /
Intermediate / Advanced Japanese Grammar*; Martin (1975) *A Reference Grammar of Japanese*;
Vance (2008) *The Sounds of Japanese*; NHK accent dictionary (2016); Agency for Cultural Affairs
keigo guidelines (2007); the Japan Foundation's JF Standard and *Marugoto*; modern kana usage
(1986).
