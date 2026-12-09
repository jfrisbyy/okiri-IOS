# Japanese (ja): grammar and usage notes

```gate
language: ja
concepts: 267
written_by: session 8 author agent, 9 Dec 2026 (interim notes, resolved against reviews A and B the same day); migrated to STANDARD.md §2.2 by the session 8 migration agent, 9 Dec 2026
```

**Status:** one entry per concept of `docs/curriculum/ja.md`, in map order, in the format of
`docs/languages/STANDARD.md` §2.2. Written by the session 8 author agent on 9 December 2026,
resolved the same day against two independent AI reviews (`docs/curriculum/reviews/ja.md`),
then migrated from the interim format (`docs/curriculum/notes/README.md`) to the standard on the
same day. **AI only:** no native speaker of Japanese and no Japanese-language teacher has checked
any of this, and none is promised. Documents only; no code changes.

**What moved in the migration.** The interim §1 completeness check is now the map's
`## Completeness checklist` (the coverage block, with the old tables kept beneath it); the interim
§3 pronunciation, tone and phoneme notes are `docs/curriculum/phonology/ja.md`; the interim §4
frequency plan is `docs/curriculum/frequency/ja.md`. The interim per-concept blocks were
converted field by field, without rewording: **Form** stayed **Form**; *Meaning and use* became
**Use**; *Typical errors* became **Pitfalls**; *Teach and test* and the resolver's *Evidence*
line became **Teach and prove** (the profile letter refers to Conventions below); **Sources** is
new at the migration: the map row's source cell with its evidence tags, plus the tag of the
entry itself. Section references were updated (the old "§2 preamble" is Conventions, the old §5
is Open questions, the old §4 is the frequency file). No concept was added, renamed or removed.

**Variety taught** (from the map, `docs/curriculum/ja.md`): Standard Japanese as spoken in
Tokyo (共通語), polite です/ます style produced first, plain style from A2, keigo recognised at
B1 and produced at B2; Kansai and other regional speech recognised from B2 and C1. Script:
kana, Jōyō kanji (2010) as the production ceiling, furigana fading per word, romaji only
inside the script track.

**Evidence.** [V] read at a named source on 9 December 2026; [V computed] computed that day
from a named file; [V-doc] another Okiri document, named; [I] the writer's knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Japanese form below is [I] unless tagged
otherwise**, and no reference grammar (DBJG, Martin, Vance, the 2007 keigo guidelines) was
opened by the author, the reviewers or the resolver. Native-language codes: en, es, zh-Hans, hi,
pt-BR, fr.

**The no-invented-sentences rule.** This file contains no Japanese sentences. Forms appear as
labels: particles (は, が), endings (-ます, -てる), patterns with placeholders (N が V-ます),
single citation forms (食べる) and kana or kanji as letters. Fixed service phrases quoted whole
in the map are marked "cited whole" there.

## Conventions

**Mastery evidence (added by the resolver, 9 Dec 2026; review B2–B4).** Every entry's **Teach and prove**
field ends with an "Evidence profile" sentence naming one of the profiles below. The mastery rule is the engine's:
recognition and recall on two different days, and for grammar one productive use
(`docs/curriculum-map.md` §8). An entry's own "Mastery:" sentence names the target behaviour and,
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
| **F** phrasing and register, A1–B1 | functional frames | the frame recognised in a situation (day 1); recalled on a later day (choose or type the frame for a new situation); production in a Talk/Text scene or Say-it line where the entry names one, judged by the LLM rubric for frame and register (pass/fail) | micro lesson + recall quick check + a scene target naming the concept |
| **O** open task, B2–C2 | phrasing and register above B1, and long tasks | two tasks on different days scored by a four-criterion LLM rubric (task fulfilment, accuracy, register, cohesion or interaction; 0–4 each; pass ≥ 11/16 with no criterion below 2) | spoken tasks can be proved by a Talk scene with the same rubric; long written tasks cannot be proved on the feed (said in the entry and logged in Open questions, item 12) |
| **R** recognition only | the ids on the map's recognition-only list | listening or reading multiple choice, ≥ 80% over 10 items on two days; no production asked | micro lessons and recognition quick checks prove these fully |

**Rendering rule before the kana gate** (review B7). Grammar starts after
`script-hiragana-group-1` and `script-particle-spellings` (`sov-predicate-final` depends on
them, as does `greetings-politeness` on the first group). Vocabulary concepts have no script
prerequisite, so on the lesson path, as in feed captions (map § Reading aids, romaji rule 2), any
word whose kana are not yet proved carries a romaji line under it until they are; romaji never
appears over kanji, and `kanji-set-a1` waits for `script-furigana-reading`.

## A1

### `sov-predicate-final`
- **Form:** labels N は N を V-ます; the predicate (verb, adjective, or noun + です) is last; particles follow their phrase.
- **Use:** fixed predicate-final order with free order before it; known subjects and objects omitted. Holds in every register.
- **Pitfalls:** en, es, pt-BR, fr, zh-Hans: verb placed second (SVO transfer); particles placed before the noun. hi: positive transfer (SOV with postpositions).
- **Teach and prove:** taught through tiles: reorder phrase blocks around a fixed final predicate; recognition (pick the well-formed order), recall (build from tiles), production (spoken answer graded for predicate position). Mastery: predicate-final in 9 of 10 free answers. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; Martin 1975 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `copula-desu`
- **Form:** N です, N じゃないです / N じゃありません (speech), N ではありません (formal writing), N でした; plain だ comes at A2.
- **Use:** identity and classification; also the polite tail of adjective predicates. です is not "to be" for existence (that is `existence-aru-iru`).
- **Pitfalls:** en, fr, es: です used for existence or there-is statements, or after a に phrase (where いる/ある is needed); note that X は [place] です for where something is, is correct and common, and is taught as the contrast; doubled copula after i-adjectives in the negative (高いじゃない for 高くない).
- **Teach and prove:** chunk first (N です), then negative and past as a paradigm card; recognition of the three negative variants; production in self-introduction; contrast card: X は [place] です against [place] に X があります/います. Mastery: correct negative and past in polite style unprompted. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `topic-particle-wa`
- **Form:** は, written with the kana は, said wa.
- **Use:** marks the topic (what the sentence is about), sets or shifts the frame, introduces oneself; contrast comes at B1 (`wa-ga-contrast-and-focus`).
- **Pitfalls:** all native languages: は used on every first noun, including question words (誰は) and new information; writing わ for the particle.
- **Teach and prove:** paired with `subject-particle-ga` from the first week through set frames (私は…, これは…); recognition of the は/が choice in heard pairs; productive self-introduction. Mastery: no は after question words; は spelled with は. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `subject-particle-ga`
- **Form:** が; with ある, いる, 好き, 分かる, できる, ほしい and after question words (誰が, 何が).
- **Use:** new information and the subject of existence, liking, ability and need; the wa/ga choice returns at B1.
- **Pitfalls:** en, fr: を for the object of 好き and 分かる; は after question words; が dropped where it is required in polite speech.
- **Teach and prove:** taught as part of fixed predicates (N が好き, N がある) before the general rule; minimal-pair recognition with は. Mastery: が with the A1 stative predicates in production. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `object-particle-o`
- **Form:** を, said o; written with を.
- **Use:** direct object of action verbs; also the route of motion (N を歩く, N を渡る) and the place left (N を出る, N を降りる, N を卒業する), recognised at A1 and produced from A2 in travel tasks. Often dropped in casual speech.
- **Pitfalls:** を used with 好き and 分かる; から for the place left with 出る and 降りる (all groups); お written for the particle; hi speakers sometimes mark animate objects with に (transfer of को) [I].
- **Teach and prove:** taught with the first ます verbs; spelling item (を not お) in the script track; recall in short orders. Mastery: を for objects of A1 action verbs, を not used with stative predicates. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `particles-ni-e`
- **Form:** に (goal, location of existence, clock times, dates, days of the week optional), へ said e (direction); no particle after relative time words (今日, 明日, 毎日).
- **Use:** where you go, where something is, when; へ is slightly more written and directional.
- **Pitfalls:** に after 今日 and 明日 (all groups); に for the place of an action (for で); え written for へ.
- **Teach and prove:** contrast cards: time words with and without に; place cards に (exist, go) against で (do). Mastery: 8 of 10 in a mixed に/で/zero item set. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `particle-de`
- **Form:** で for the place of an action and for means (バスで, 日本語で).
- **Use:** the scene of an activity and the instrument or language used.
- **Pitfalls:** で with いる and ある for where things are (for に); に for the place of eating, studying or working; es and pt-BR map both to one preposition (es *en*, pt-BR *em*) and choose at random.
- **Teach and prove:** taught after に as a contrast pair with the verb deciding; picture items (action vs existence). Mastery: correct に/で choice in free production about daily life. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `particle-no`
- **Form:** N の N (possession, origin, attribute); の as a pronoun for a known noun (赤いの).
- **Use:** links nouns; the modifier always comes first.
- **Pitfalls:** en, es, fr, pt-BR: order reversed (book-of-me); の inserted after an i-adjective before a noun (高いの本); zh-Hans maps の to 的 and adds it after adjectives.
- **Teach and prove:** tile ordering; contrast with `adjectives-before-nouns-ja`. Mastery: no の between i-adjective and noun, correct head-final order. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `particles-to-mo`
- **Form:** と (and, with: complete list of nouns), も (also, too) replacing は, が, を, added after other particles (にも, でも).
- **Use:** と joins nouns only, never clauses; も marks inclusion.
- **Pitfalls:** と used to join verbs or sentences (en "and"); はも stacked, and をも produced in speech (it exists only as a literary emphatic) [I]; も placed before the noun.
- **Teach and prove:** contrast with `te-form` at A2 for joining actions; substitution drills (は to も). Mastery: と never between clauses; も replacing は/が/を correctly. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `particles-kara-made`
- **Form:** から (from), まで (until, as far as), with times and places; までに (by a deadline) recognised.
- **Use:** opening hours, journeys, schedules.
- **Pitfalls:** から used for origin of a person where の or 出身 is natural; まで and までに confused (all groups).
- **Teach and prove:** sign and timetable reading items; recall with times. Mastery: reads opening-hour signs and states a time span. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `question-particle-ka`
- **Form:** sentence-final か in polite style; no inversion; casual questions use rising pitch and no か.
- **Use:** yes/no and wh-questions in です/ます style.
- **Pitfalls:** en, fr: inverted word order; a question mark added with か and falling-only pitch misread; casual か used to friends (sounds rough or rhetorical) [I].
- **Teach and prove:** transform statement to question; listening: question or statement by pitch and か. Mastery: polite questions without inversion. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `question-words-ja`
- **Form:** 何 (なに/なん), 誰, どこ, いつ, どう, どうして, なんで (spoken), いくら, いくつ, どれ, どの, どちら.
- **Use:** placed where the answer would go; なん before d-, t-, n- sounds and counters.
- **Pitfalls:** fronting the question word (en, es, fr, pt-BR); なに/なん choice; は after the question word.
- **Teach and prove:** answer-slot drills (the answer replaces the question word in place); なに/なん choice items. Mastery: wh-questions with the word in situ and が after subject question words. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `ko-so-a-do`
- **Form:** これ/それ/あれ/どれ, この/その/あの/どの + N, ここ/そこ/あそこ/どこ, こちら series (polite).
- **Use:** three-way spatial deixis (near speaker, near listener, away from both); こちら series doubles as polite "this person, this way". Discourse use at B2 (`ko-so-a-in-discourse`).
- **Pitfalls:** en, es, fr, pt-BR: two-way system transferred, あれ overused; この without a noun; これ before a noun.
- **Teach and prove:** picture scenes with speaker and listener positions; pronoun vs determiner tile items. Mastery: correct series and form in scene items. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `masu-form-present`
- **Form:** V-ます, learnt per verb as a chunk (行きます, 食べます, します, 来ます); the verb groups come at A2.
- **Use:** polite non-past for habits, plans and the future.
- **Pitfalls:** zh-Hans: missing inflection, dictionary form used where ます is expected; en: present tense assumed to mean now only (progressive is `te-iru`).
- **Teach and prove:** the first productive verb form; recall from picture prompts. Mastery: 30 high-frequency verbs in ます form. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `masu-past-and-negative`
- **Form:** -ました, -ません, -ませんでした.
- **Use:** saying and posting what one did and did not do; the polite paradigm complete at A1.
- **Pitfalls:** -ませんでした mispronounced or cut; past of です after i-adjectives (高いでした) carried over; zh-Hans: time word without verb change.
- **Teach and prove:** four-cell paradigm card; diary-style posting task (`simple-online-posts`). Mastery: all four cells for A1 verbs in production. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `i-adjectives`
- **Form:** -い, -くない, -かった, -くなかった, + です for politeness; いい → よくない, よかった.
- **Use:** adjectives that conjugate themselves.
- **Pitfalls:** 高いでした and 高いじゃないです (all groups); いくない for よくない; きれい and 嫌い treated as i-adjectives.
- **Teach and prove:** paradigm card with いい as the trap; contrast with `na-adjectives`; sort items (きれい, 有名 are na). Mastery: correct past and negative for 20 i-adjectives, いい included. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `na-adjectives`
- **Form:** 静か, 好き, 有名, きれい + です / じゃないです / でした; な before nouns.
- **Use:** adjectives that behave like nouns with the copula.
- **Pitfalls:** i-adjective endings applied (きれくない); な dropped before nouns; 好き treated as a verb taking を.
- **Teach and prove:** taught right after `i-adjectives` with a sorting game; the い-ending traps (きれい, 嫌い) as named exceptions. Mastery: correct class for the A1 adjective list. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `adjectives-before-nouns-ja`
- **Form:** i-adjective + N, na-adjective + な + N, N + の + N.
- **Use:** attributive modification, always before the noun.
- **Pitfalls:** の after i-adjectives (zh-Hans 的 transfer); な dropped; es, fr, pt-BR: adjective after the noun.
- **Teach and prove:** tile builds with three connector choices (zero, な, の). Mastery: 9 of 10 in mixed builds. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `existence-aru-iru`
- **Form:** N が あります (things, plants, events), N が います (people, animals); place に; possession with ある.
- **Use:** there is, is located, have; the animacy split.
- **Pitfalls:** です for existence or there-is (X は [place] です for where a known thing is, is correct: the contrast is taught); ある for people and pets (all groups); に/で confusion for the place.
- **Teach and prove:** picture scenes sorted by animacy; contrast with です. Mastery: correct verb by animacy, に for location. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `tai-want-to`
- **Form:** V-stem + たい, -たいです, -たくない; ほしい for things (N がほしい).
- **Use:** the speaker's own wishes; for others use -たがる (`te-hoshii-and-tagaru`, B1).
- **Pitfalls:** -たい used for a third person's wishes; を/が both accepted after -たい (both are natural, either is accepted) [I]; ほしい used for actions.
- **Teach and prove:** wish lists, travel plans; note that asking a superior "do you want to" with -たい is too direct (B1 note). Mastery: -たい and ほしい chosen correctly in production. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kudasai-requests`
- **Form:** N をください; fixed chunks of -てください learnt whole before the te-form.
- **Use:** ordering and simple requests; in shops natives often use N で or N お願いします [I].
- **Pitfalls:** ください used for actions without the te-form; over-use of ください where お願いします is more natural.
- **Teach and prove:** role-play at a counter (`everyday-transactions`); the te-form is generalised at A2. Mastery: orders with N をください and N お願いします. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `counters-and-numbers`
- **Form:** -つ (things to 10), -人 (ひとり, ふたり), -枚, -本, -杯, -階, -歳, -個, -回, -時間; quantity after N + particle (N を 二つ); approximation with ぐらい/くらい (amount) and ごろ (point in time); more counters, 番目 and ずつ in `counters-extended` (A2).
- **Use:** Japanese classifiers; the counter chooses by shape or type; sound changes (いっぽん, さんぼん, ろっぽん, はっぽん) are frequent.
- **Pitfalls:** number placed before the noun with の everywhere; ひとり/ふたり read as いちにん; sound changes missed; zh-Hans: Chinese measure word meanings transferred (本 differs).
- **Teach and prove:** one counter at a time, with real objects; the sound changes as a separate card (`compound-sound-changes`, A2). Mastery: the 8 A1 counters with 1–10 and their sound changes. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `sentence-final-ne-yo`
- **Form:** ね, よ, よね.
- **Use:** ね seeks or assumes shared feeling; よ informs; very frequent in speech; too many よ sound pushy.
- **Pitfalls:** よ to a superior's statement (sounds like correcting them); missing ね, which sounds cold [I]; en speakers use ね as a filler.
- **Teach and prove:** listening: which particle fits the speaker's knowledge; production in short reactions. Mastery: ね for agreement, よ for new information in dialogues. Evidence profile G (Conventions).
- **Sources:** map row: JFS A1 [I]; spoken-corpus frequency (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `omission-and-particle-dropping`
- **Form:** dropped subject and object; dropped は, が, を in casual speech (labels).
- **Use:** natives omit what context gives; dropping particles is casual only.
- **Pitfalls:** en, fr: 私は repeated in every sentence; learners drop particles in formal writing after hearing casual speech.
- **Teach and prove:** recognition from A1 (who is the subject?); the grader accepts dropping in casual tasks and flags it in formal ones. Mastery: identifies omitted subjects in 8 of 10 short dialogues, and on a later day writes a casual typed reply with natural omission (no repeated 私は) that the grader accepts. Evidence profile G (Conventions).
- **Sources:** map row: Spoken-corpus frequency (judgement) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `everyday-vocab`
- **Form:** the A1 rank band of the lemma list (`docs/curriculum/frequency/ja.md`), with the hand-pinned closed classes (particles, こそあど, numbers, aizuchi) on top.
- **Use:** scope: the most frequent ~1,000 lemmas, of which the thematic A1 sets below are subsets. Size target: ~1,000 receptive, ~500 productive *(judgement)*.
- **Pitfalls:** kanji spelling expected before kana reading is secure; loanwords assumed to keep English meaning.
- **Teach and prove:** every entry carries: lemma (Sudachi normalised form), kana reading, accent type (UniDic, shown on tap), word class (verb group, i/na-adjective, する noun), layer (native, Sino-Japanese, loan), politeness tag where relevant, kanji set. Proved by tap-to-learn review and listening recognition; production for the ~500 core. Mastery: per lemma through `VocabularyModel`; the concept counts as mastered when 80% of the ~500 productive core lemmas have passed recognition and recall on two different days (profile V). Evidence profile V (Conventions).
- **Sources:** map row: CEFR; frequency list (§ Vocabulary targets); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `native-and-sino-numbers`
- **Form:** いち, に, さん … じゅう; ひとつ … とお; よん/し, なな/しち, きゅう/く; 百, 千, 万.
- **Use:** Sino-Japanese numbers for money, time, dates and most counters; native numbers to ten for things. Hand-pinned list, not ranked.
- **Pitfalls:** し and しち used in counting where よん and なな are normal; 万 missed (en, es, fr, pt-BR group by thousands; zh-Hans has positive transfer).
- **Teach and prove:** listening dictation of prices and phone numbers; reading digits aloud. Data per entry: both readings, the contexts each takes. Mastery: numbers to 99,999 by ear and aloud. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `numbers-time`
- **Form:** 円, 万円, 時, 分 (ふん/ぷん), 半, 年 月 日 order.
- **Use:** prices, clock times and dates in Japanese order (year, month, day).
- **Pitfalls:** 四時 read よんじ (it is よじ); 九時 read きゅうじ (it is くじ); 分 sound changes; dates in Western order.
- **Teach and prove:** sign, receipt and timetable reading; dictation. Data per entry: reading with its sound change. Mastery: reads and says any price and time. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `family-vocab`
- **Form:** two sets: 母, 父, 兄, 姉 (own family to outsiders) and お母さん, お父さん, お兄さん (others' family; addressing one's own).
- **Use:** the uchi-soto split in its first form; お兄さん and お姉さん also address strangers.
- **Pitfalls:** お母さん used for one's own mother when talking to outsiders (all groups); 母 used to address one's mother.
- **Teach and prove:** two-column cards; situation items (talking about vs to). Data per entry: set (humble/plain or polite), address use. Mastery: correct set chosen by situation. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `food-drink-vocab`
- **Form:** about 80 lemmas: dishes, drinks, meals, konbini food, お茶, ご飯 with their fixed prefixes.
- **Use:** ordering and talking about food; ご飯 also means meal.
- **Pitfalls:** prefix dropped (茶 alone sounds odd in speech); loanword meanings shifted.
- **Teach and prove:** menu reading with furigana; picture recognition. Data: reading, layer, counter used (杯, 個, 本). Mastery: orders from a real menu photo. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `home-vocab`
- **Form:** ~50 lemmas: rooms, furniture, 玄関, 和室, 洋室, everyday objects.
- **Use:** describing where one lives; shoes off at 玄関.
- **Pitfalls:** loanword spelling; ある/いる for objects.
- **Teach and prove:** room picture labelling; existence sentences built from tiles (no free sentences in content). Data: reading, counter. Mastery: names 30 home items by ear. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `colors-vocab`
- **Form:** 赤い, 青い, 白い, 黒い, 黄色い, 茶色い (i-adjectives) and 緑, 紫, ピンク, グレー (nouns + の).
- **Use:** colour attributes; 青 covers some greens (traffic light) [I].
- **Pitfalls:** 緑い; の dropped after noun colours.
- **Teach and prove:** sorting game by class; picture items. Data: word class. Mastery: correct form before nouns. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `body-vocab`
- **Form:** ~30 lemmas: 頭, 目, 耳, 口, 手, 足, お腹, 背中; pain with N が痛い.
- **Use:** saying where it hurts; 足 covers foot and leg.
- **Pitfalls:** を with 痛い; 足 range misunderstood.
- **Teach and prove:** picture labelling; pharmacy role-play. Mastery: names body parts and pain location. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `clothing-vocab`
- **Form:** clothes nouns and the wearing verbs 着る (upper body), はく (lower body, shoes), かぶる (head), かける (glasses), する (accessories).
- **Use:** dressing and shopping; the verb depends on the body part.
- **Pitfalls:** 着る used for every item (all groups).
- **Teach and prove:** matching garment to verb; -ている state at A2. Data: verb per garment. Mastery: correct wearing verb for 15 items. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `weather-vocab`
- **Form:** 晴れ, 雨, 雪, 曇り, 暑い, 寒い, 暖かい, 涼しい, 梅雨, 台風.
- **Use:** weather small talk is a standard opener [I]; 暑い vs 熱い (weather vs touch).
- **Pitfalls:** 暑い/熱い/厚い kanji confusion; 寒い/冷たい confusion.
- **Teach and prove:** forecast reading with icons; contrast cards. Mastery: describes the day's weather. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `places-town-vocab`
- **Form:** 駅, 出口, コンビニ, 病院, 銀行, 郵便局, 交番, トイレ, signs (入口, 出口, 改札).
- **Use:** navigating a town and reading signs.
- **Pitfalls:** 入口/出口 misread; loanword vs kanji words for the same place.
- **Teach and prove:** sign photos (real signage, not invented text). Data: kanji set, reading. Mastery: reads 20 common signs. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `directions-vocab`
- **Form:** 右, 左, 前, 後ろ, 隣, 横, 上, 下, 中, まっすぐ, 角; N の 前 に.
- **Use:** location by position nouns, not prepositions.
- **Pitfalls:** position noun before the reference noun (en "in front of X" order); 隣 and 横 confused.
- **Teach and prove:** map tasks; tile builds of N の position に. Mastery: follows and gives simple directions. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `jobs-vocab`
- **Form:** 会社員, 学生, 先生, 医者, 店員, エンジニア; address by role (先生, 店員さん).
- **Use:** introductions; 先生 is not used for oneself.
- **Pitfalls:** calling oneself 先生; さん on one's own job.
- **Teach and prove:** self-introduction task; address items. Mastery: states own job, addresses staff by role. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `days-months-seasons`
- **Form:** 月曜日 … 日曜日, 一月 … 十二月 (四月 しがつ, 七月 しちがつ, 九月 くがつ), irregular days (一日 ついたち, 二日, 二十日 はつか), 春 夏 秋 冬.
- **Use:** dates and schedules; the irregular day readings are frequent in speech.
- **Pitfalls:** よんがつ; いちにち for the 1st; reading 二十日 regularly.
- **Teach and prove:** calendar reading; dictation. Data: readings flagged as irregular. Mastery: reads any date aloud. Evidence profile V (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `common-adjectives`
- **Form:** ~60 adjectives with opposites (大きい/小さい, 高い/安い, 高い/低い, 新しい/古い).
- **Use:** description; 高い has two opposites.
- **Pitfalls:** wrong class; 古い used for people (for 年をとった).
- **Teach and prove:** opposite pairs; class sorting. Data: class, opposite, accent type. Mastery: 40 adjectives recognised, 20 produced. Evidence profile V (Conventions).
- **Sources:** map row: CEFR; frequency list; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `common-verbs`
- **Form:** ~80 verbs including する nouns (勉強する, 仕事する).
- **Use:** core actions; する turns Sino-Japanese nouns into verbs.
- **Pitfalls:** する nouns conjugated as nouns; を placement with する nouns (勉強をする and 勉強する both fine).
- **Teach and prove:** learnt in ます form at A1, group tagged for A2. Data: verb group, transitivity pair if any, accent type. Mastery: 40 verbs produced in ます form. Evidence profile V (Conventions).
- **Sources:** map row: CEFR; frequency list; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-a1`
- **Form:** ~100 kanji (numbers, 日 月 年 時 分 人 大 小 中 上 下 本 学 生 先 行 来 見 食 飲 話 聞 読 書 言 …) [V-doc: map § Kanji frequency plan].
- **Use:** recognised in their A1 words with furigana fading per word; ~80 traced.
- **Pitfalls:** reading per character instead of per word (今日); zh-Hans: Chinese forms typed; on/kun confusion.
- **Teach and prove:** word-first reading items (choose the reading, choose the word); tracing for ~80. Mastery: reads the A1 words of the set without furigana on two days. Evidence profile K (Conventions).
- **Sources:** map row: § Kanji frequency plan [V computed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-writing-system`
- **Form:** hiragana, katakana, kanji; no spaces; horizontal on screens, vertical in print.
- **Use:** each script's role (grammar and native words, loans and emphasis, content words).
- **Pitfalls:** expecting spaces; assuming kanji must be learnt before reading anything; zh-Hans: assuming kana are optional.
- **Teach and prove:** one sound-first card sequence; recognition: which script is this token. Scored by recognition only (D8 excludes it from level-up). Mastery: sorts tokens by script. Evidence profile S (Conventions).
- **Sources:** map row: Writing-system descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-hiragana-group-1`
- **Form:** い は の た に な て し を る か と す ま こ う れ ん ら く [V-doc: map, Tatoeba order computed 8 Dec].
- **Use:** the 20 most frequent hiragana; they spell the particles and です/ます.
- **Pitfalls:** reading by romaji rather than sound; る/ろ and は/ほ before the contrast lesson.
- **Teach and prove:** sound first, then shape; tracing; romaji under a letter for its first three exposures. Mastery: each letter proved in two recognition items. Evidence profile S (Conventions).
- **Sources:** map row: Kana frequency [V computed, Tatoeba]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-hiragana-group-2`
- **Form:** the remaining 26 basic hiragana in frequency order.
- **Use:** completes the gojūon; the table is shown as a map afterwards.
- **Pitfalls:** ぬ/め, ね/れ/わ, さ/ち/き confusion.
- **Teach and prove:** as group 1; confusable members split across lessons. Mastery: all 46 recognised at speed. Evidence profile S (Conventions).
- **Sources:** map row: Kana frequency [V computed, Tatoeba]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-dakuten-handakuten`
- **Form:** ゛ (か→が, さ→ざ, た→だ, は→ば), ゜ (は→ぱ); じ/ぢ and ず/づ homophones.
- **Use:** voicing changes meaning; ぢ and づ appear mainly in rendaku and a few words.
- **Pitfalls:** marks omitted in writing; は-row voicing read as h; ぢ/づ chosen for じ/ず in typing.
- **Teach and prove:** `build` cards (kana + mark); minimal-pair listening (か/が). Mastery: reads and types voiced kana. Evidence profile S (Conventions).
- **Sources:** map row: Gendai kanazukai (1986) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-small-kana-yoon`
- **Form:** small ゃ ゅ ょ after i-row kana; one mora (きゃ) against two (きや).
- **Use:** palatalised syllables; size changes the word.
- **Pitfalls:** full-size kana typed; きょ read as two beats.
- **Teach and prove:** size contrast items; beat counting. Never folded in grading [V-doc: languages/ja.md §E.3]. Mastery: reads and types yōon correctly. Evidence profile S (Conventions).
- **Sources:** map row: Gendai kanazukai (1986) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-sokuon-and-long-vowels`
- **Form:** small っ; long vowels spelt with a vowel letter (ああ, いい, うう, えい/ええ, おう/おお); ー in katakana.
- **Use:** both add a mora and change meaning.
- **Pitfalls:** えい read e-i; おう read o-u; っ omitted.
- **Teach and prove:** beat-tapping with spelling; minimal pairs by label (short/long, single/geminate). Mastery: spells long vowels and っ in dictation. Evidence profile S (Conventions).
- **Sources:** map row: Gendai kanazukai (1986) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-particle-spellings`
- **Form:** は (wa), へ (e), を (o) as particles.
- **Use:** historical spellings kept for three particles; こんにちは keeps は.
- **Pitfalls:** わ, え, お written for the particles (never folded in grading).
- **Teach and prove:** dictation of particle phrases. Mastery: correct particle spelling in typed answers. Evidence profile S (Conventions).
- **Sources:** map row: Gendai kanazukai (1986) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-hiragana-confusables`
- **Form:** さ/ち/き, ぬ/め, ね/れ/わ, る/ろ, は/ほ, い/り, こ/に/た, う/つ; small against full size.
- **Use:** contrast drills once both members are known.
- **Pitfalls:** the listed pairs, especially in handwriting fonts.
- **Teach and prove:** `confusable` cards with sound; several fonts. Mastery: 95% on mixed confusable sets. Evidence profile S (Conventions).
- **Sources:** map row: Confusability sets (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-katakana-core`
- **Form:** ア イ ク コ シ ス タ テ ト ニ フ マ ラ リ ル レ ロ ン, ー, ッ.
- **Use:** letters of the commonest loanwords, read in real words.
- **Pitfalls:** loanwords read with English pronunciation; ー ignored.
- **Teach and prove:** loanword reading (menus, signs). Mastery: reads core loanwords. Evidence profile S (Conventions).
- **Sources:** map row: Kana frequency [V computed, Tatoeba, name bias removed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-katakana-rest-and-extended`
- **Form:** remaining katakana; extended combinations ティ, ディ, ファ, フィ, ウィ, ウェ, ヴ; katakana for emphasis and sound words.
- **Use:** foreign sounds and stylistic katakana.
- **Pitfalls:** ヴ and バ variants treated as errors (both accepted); extended combos typed wrong.
- **Teach and prove:** input drills for combinations; recognition in real brand names. Mastery: reads all katakana. Evidence profile S (Conventions).
- **Sources:** map row: Gairaigo no hyōki (1991) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-katakana-confusables`
- **Form:** シ/ツ, ソ/ン, ク/ケ/タ, ワ/ウ/フ, ス/ヌ, チ/テ, ユ/コ, ア/マ, ノ/メ; カ/か, リ/り, ヘ/へ.
- **Use:** shapes decided by stroke direction.
- **Pitfalls:** シ/ツ and ソ/ン in handwriting and fonts.
- **Teach and prove:** tracing with direction feedback; `confusable` cards. Mastery: 95% on mixed sets. Evidence profile S (Conventions).
- **Sources:** map row: Confusability sets (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-kanji-basics`
- **Form:** on and kun readings, okurigana, components (radicals).
- **Use:** a kanji's reading belongs to the word.
- **Pitfalls:** one reading per kanji assumed; zh-Hans: Chinese reading or form transferred.
- **Teach and prove:** ~30 pictographic and number kanji; reading-in-word items. Mastery: explains and applies on/kun in known words. Evidence profile S (Conventions).
- **Sources:** map row: Jōyō kanji table (2010) [V]; Okurigana rules (1973) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-stroke-order-basics`
- **Form:** top to bottom, left to right, horizontal before crossing vertical, centre before sides; stop, hook, sweep endings.
- **Use:** stroke order aids memory and lookup; Japanese order differs from Chinese for some characters [I].
- **Pitfalls:** zh-Hans: Chinese order (e.g. some components) transferred.
- **Teach and prove:** finger tracing with stroke-ending feedback (KanjiVG data) [V-doc: non-latin-foundation §3.3]. Mastery: traces A1 kanji in order. Evidence profile S (Conventions).
- **Sources:** map row: KanjiVG stroke data [V]; MEXT stroke-order guide (1958) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-furigana-reading`
- **Form:** ruby kana over kanji words.
- **Use:** furigana give the word's reading in that context; fade per word.
- **Pitfalls:** reading furigana per character; ignoring kanji once furigana are there.
- **Teach and prove:** reading with furigana, then without for proved words (three correct on two days). Mastery: furigana faded for the A1 words. Evidence profile S (Conventions).
- **Sources:** map row: Okiri reading-aid policy (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-japanese-input`
- **Form:** romaji input (nn for ん, doubled consonant for っ, xtu/ltu for small kana), 12-key flick, conversion candidates.
- **Use:** how natives write on phones.
- **Pitfalls:** ん before vowels typed as n (んあ vs な); wrong conversion candidate (homophone kanji).
- **Teach and prove:** typed-answer items from week one; candidate choice items. Mastery: types kana words without help. Evidence profile S (Conventions).
- **Sources:** map row: iOS Japanese keyboards [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-kana-reading-fluency`
- **Form:** reading gate: whole words, signs and captions in kana at speed.
- **Use:** the checkpoint where romaji turns off by default.
- **Pitfalls:** letter-by-letter decoding; slow katakana.
- **Teach and prove:** timed reading of real kana words; listening-reading match. A1 cannot complete before this gate (engine rule). Mastery: target speed set in `non-latin-foundation.md` §2.4 [V-doc]. Evidence profile S (Conventions).
- **Sources:** map row: Okiri script gate (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `alphabet-and-spelling-aloud`
- **Form:** gojūon order (あ か さ た な は ま や ら わ); one's name in katakana; the furigana line on forms.
- **Use:** dictionary order and forms; spelling aloud is done in kana, not letters.
- **Pitfalls:** name transcribed from spelling rather than sound (consonant clusters, l/r).
- **Teach and prove:** order items; writing one's own name in katakana. Mastery: writes own name and finds a word by gojūon order. Evidence profile S (Conventions).
- **Sources:** map row: Gendai kanazukai [I]; Gairaigo no hyōki [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `japanese-five-vowels`
- **Form:** /a i u e o/, う unrounded.
- **Use:** pure vowels, no reduction, no glides.
- **Pitfalls:** en: diphthongised e and o, reduced unstressed vowels; fr, pt-BR: rounded う, nasalised vowels; es: positive transfer.
- **Teach and prove:** shadowing; scored as transcript only today (vowel quality cannot be scored from a transcript), phoneme scoring later. Mastery: no reduction in recorded words (later scorer). Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `mora-timing`
- **Form:** each kana, the second half of a long vowel, っ and ん = one beat.
- **Use:** rhythm carrying length contrasts.
- **Pitfalls:** en, pt-BR: stress timing compresses unstressed morae; zh-Hans: syllable timing merges ん and long vowels.
- **Teach and prove:** beat counting with taps; minimal-pair families by label (short/long, single/geminate, with/without ん). Transcript scoring catches only lexical changes. Mastery: correct beat counts in listening. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `vowel-length-contrast`
- **Form:** short against long vowel pairs (family label: おばさん/おばあさん type).
- **Use:** phonemic length.
- **Pitfalls:** en, es, fr, pt-BR, zh-Hans shorten long vowels; hi positive transfer.
- **Teach and prove:** AX discrimination, then production; transcript can catch a wrong word when decoding is unbiased [V-doc: map pronunciation notes]. Mastery: 90% discrimination. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `geminate-consonants`
- **Form:** single against geminate (family label: きて/きって type).
- **Use:** a held closure worth one mora.
- **Pitfalls:** omitted gemination (all except hi, which has geminates [I]).
- **Teach and prove:** as length; listening first. Mastery: 90% discrimination. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `japanese-r-flap`
- **Form:** the ら row as a flap.
- **Use:** one liquid; r, l and d all understood.
- **Pitfalls:** en retroflex r (the North American tap in butter and ladder is the teaching hook; British and other non-tapping accents meet the flap as new); zh-Hans, hi l/r; es positive transfer.
- **Teach and prove:** awareness and shadowing; not scored as an error when understood. Mastery: audible flap (later scorer only). Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `vowel-devoicing`
- **Form:** i and u voiceless between voiceless consonants and in final -す of です/ます.
- **Use:** Tokyo norm; not devoicing is not an error, only marked.
- **Pitfalls:** fully voiced す in です (en, es, fr); learners over-delete vowels everywhere.
- **Teach and prove:** listening awareness; shadowing. Not scored. Mastery: recognises devoiced words in speech. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `pitch-accent-awareness`
- **Form:** high and low pitch per mora (label: はし 箸/橋 type pairs).
- **Use:** lexical pitch accent, not stress or tone.
- **Pitfalls:** en, es, pt-BR: stress instead of pitch; zh-Hans: tones per syllable.
- **Teach and prove:** awareness only at A1; accent line on tap. Not scored. Mastery: hears high/low in pair items. Evidence profile P (Conventions).
- **Sources:** map row: NHK accent dictionary (2016) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `question-intonation`
- **Form:** polite か with level or slight rise; casual questions with a final rise and no か.
- **Use:** the rise is the only marker in casual questions.
- **Pitfalls:** falling casual questions heard as statements; English-style wh-question fall carried over.
- **Teach and prove:** statement-or-question listening; shadowing. Mastery: 90% in listening items. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `introducing-yourself`
- **Form:** frame by label: はじめまして → name (family name first in Japanese settings) です → origin, job → よろしくお願いします.
- **Use:** the most ritualised Japanese exchange; bow; 私は often omitted after the first line.
- **Pitfalls:** given name first; repeating 私は; あなたは to the listener.
- **Teach and prove:** role-play with a set frame; spoken task graded for order and politeness. Mastery: complete polite self-introduction. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `likes-and-dislikes`
- **Form:** N が好き, 大好き, 嫌い, 苦手; V-のが好き at A2.
- **Use:** 嫌い is strong; 苦手 is the soft choice natives prefer [I].
- **Pitfalls:** を with 好き; 嫌い used bluntly to a host about food.
- **Teach and prove:** preference tasks; register note on 嫌い. Mastery: uses が and chooses 苦手 in polite contexts. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `everyday-transactions`
- **Form:** N をください, N お願いします, いくらですか; cashier questions recognised (bag, heating, points card, payment).
- **Use:** konbini and café exchanges; staff use keigo, customers reply simply.
- **Pitfalls:** trying to answer keigo with keigo; missing はい/いいえ with 大丈夫です (ambiguous yes/no).
- **Teach and prove:** listening to real cashier phrases (from clips), short spoken replies. Mastery: completes a konbini purchase in role-play. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `simple-online-posts`
- **Form:** -ました, -たいです, likes; hashtags; form fields (姓, 名, フリガナ).
- **Use:** short posts and sign-up forms.
- **Pitfalls:** given name in the family-name field; romaji in フリガナ.
- **Teach and prove:** filling a real-format form; a 2–3 line post. Mastery: correct form fields and a past-tense post. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `relaying-simple-information`
- **Form:** N は N です, times and prices; から/まで.
- **Use:** passing on a time, price or place from a sign or message.
- **Pitfalls:** number readings; wrong particle for times.
- **Teach and prove:** read a sign, tell someone the key fact (mediation item). Mastery: relays three facts accurately. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `greetings-politeness`
- **Form:** おはようございます, こんにちは, こんばんは, すみません, ありがとうございます, ごめんなさい, 失礼します, さようなら (rare in daily use) [I].
- **Use:** greeting by time of day; すみません for excuse me, sorry and thanks; bowing.
- **Pitfalls:** さようなら to colleagues (it can sound final); こんにちは to family; おはよう without ございます to strangers.
- **Teach and prove:** situation-choice items. Mastery: right greeting in 9 of 10 situations. Evidence profile F (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `politeness-levels-overview`
- **Form:** labels plain (行く), polite (行きます), respectful (いらっしゃいます), humble (参ります; strictly 謙譲語II, polite toward the listener only: see `keigo-forms`).
- **Use:** the map of the system; the learner produces polite style at A1.
- **Pitfalls:** en: assuming politeness is optional; es, fr, pt-BR, hi: mapping it only to pronouns.
- **Teach and prove:** recognition of the level of heard lines (politeness tag). Mastery: tags heard lines with their level. Evidence profile F (Conventions).
- **Sources:** map row: DBJG Basic [I]; Martin 1975 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `names-and-san`
- **Form:** family name + さん, 先生, くん, ちゃん; no さん on one's own name.
- **Use:** names and titles replace "you".
- **Pitfalls:** さん on oneself; あなた to known people; given name + さん used too early.
- **Teach and prove:** address-choice items. Mastery: correct address in role-play. Evidence profile F (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `set-phrases-aisatsu`
- **Form:** よろしくお願いします, お疲れ様です, いただきます, ごちそうさまでした, いってきます/いってらっしゃい, ただいま/おかえり, いらっしゃいませ (heard).
- **Use:** ritual phrases with no English equivalent; replies are fixed pairs.
- **Pitfalls:** answering いらっしゃいませ; literal translation of よろしく.
- **Teach and prove:** pair matching (phrase and reply); situation items. Mastery: correct phrase and reply pair. Evidence profile F (Conventions).
- **Sources:** map row: JFS A1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `tsu-fu-and-palatal-consonants`
- **Form:** つ (ts), ふ (bilabial, no teeth), し and ち (palatal), ひ (palatal before i). Added 9 Dec 2026.
- **Use:** allophones that learners replace: つ→す or とぅ, ふ→f or h, し→s.
- **Pitfalls:** es: つ as ch or s; pt-BR: つ as ch or s, and ティ/ディ palatalised to チ/ヂ in loanwords, while ち itself is positive transfer (Brazilian [tʃi] is close to [tɕi]); en: word-initial ts hard, ふ as f; fr: し as si; hi: ふ as ph.
- **Teach and prove:** listening first, then shadowing; transcript catches only word changes (つ→す). Phoneme scoring later. Mastery: つ/す and ふ/ほ discrimination at 90%. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `voicing-contrast-ja`
- **Form:** voiceless/voiced pairs か/が, た/だ, ぱ/ば, さ/ざ (and the dakuten as their spelling); word-initial ざ row often affricated [dz]; が as [ŋ] word-internally in older Tokyo speech. Added 9 Dec 2026 (resolver, review A9).
- **Use:** voicing changes the word (minimal-pair family voiceless/voiced). Japanese word-initial voiceless stops are only lightly aspirated and voiced stops are fully voiced; affricated ざ and nasal が are recognised, never required.
- **Pitfalls:** zh-Hans: hears the contrast as aspiration (Mandarin contrasts aspiration, not voicing), so unaspirated か is heard as が and が is produced voiceless; en: initial voiced stops partly devoiced and voiceless ones strongly aspirated (understood, but heard as foreign); hi: positive transfer (Hindi contrasts voicing); es, fr, pt-BR: positive transfer.
- **Teach and prove:** listening discrimination first (pick か or が in pairs), then shadowing; the transcript catches only voicing errors that change the word; phoneme scoring later (D8). Mastery: voiceless/voiced discrimination at 85% over 20 items on two days. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## A2

### `verb-groups-dictionary-form`
- **Form:** ichidan (-る, stem + る), godan (-う, -く, -ぐ, -す, -つ, -ぬ, -ぶ, -む, -る), irregular する, 来る; masu form to dictionary form.
- **Use:** the group decides every later form; -る verbs can be either group (帰る, 走る, 知る are godan).
- **Pitfalls:** godan -る verbs treated as ichidan (帰ます); 来る readings (くる, きます, こない).
- **Teach and prove:** sorting game with the -iru/-eru trap list; masu ↔ dictionary conversion. Mastery: 95% group identification for the A1–A2 verb list. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-form`
- **Form:** -てから (after doing) on top of the joining -て; -て/-で by group: う つ る → って, む ぶ ぬ → んで, く → いて, ぐ → いで, す → して; 行って exception; ichidan -て.
- **Use:** joins actions in sequence; base of many later forms.
- **Pitfalls:** 行いて; 書って; voiced -で forgotten after む ぶ ぬ ぐ.
- **Teach and prove:** the sound-change table as a song or rhythm card; conversion drills; sequence descriptions. Mastery: 95% correct te-forms on mixed verbs. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-requests-permission`
- **Form:** -てください, -てもいいですか, -てはいけません (spoken -ちゃだめ), -ないでください.
- **Use:** requests, permission and prohibition.
- **Pitfalls:** -てはいけません to a superior about their actions (too strong); -ないでください formed from te-form (食べてないで).
- **Teach and prove:** sign reading (real prohibitions); role-play asking permission. Mastery: 8 of 10 mixed items (ask, permit, forbid) on two days, and -てもいいですか used in a scene. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-iru`
- **Form:** -ている, spoken -てる.
- **Use:** progressive, habitual, resultative state (知っている, 結婚している, 住んでいる).
- **Pitfalls:** en: 知る used for "know" in the present (知ります); resultative read as progressive (死んでいる); 知っていません vs 知りません (negative of 知っている is 知らない).
- **Teach and prove:** verb-type split (action vs change-of-state verbs); picture items. Mastery: 8 of 10 reading items for both verb types, and on a later day -ている/-てる produced for an ongoing action and for a resulting state (結婚している type) in typed or spoken answers. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `plain-forms`
- **Form:** V-る, V-ない, V-た, V-なかった; adjective plain forms; だ, じゃない, だった.
- **Use:** needed inside sentences (before のです, と思う, nouns) and for casual speech.
- **Pitfalls:** ない formation (godan -う → -わない: 買わない); ある → ない (not あらない); だ left before nouns in clauses.
- **Teach and prove:** conversion tables; embedding items (plain inside, polite outside). Mastery: all four cells for mixed verbs. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `spoken-contractions`
- **Form:** -てる, -ちゃう/-じゃう, -なきゃ/-なくちゃ, じゃ, って, -とく, -ん (for の/ら).
- **Use:** what natives say; listening priority; produced in casual tasks.
- **Pitfalls:** contractions used in formal writing; って not recognised as と or は.
- **Teach and prove:** contraction ↔ full-form matching on real clip audio; grader accepts in casual tasks [V-doc: languages/ja.md §E.3]. Mastery: decodes contractions in clips (8 of 10), and uses -てる and -ちゃう in a casual Say-it line or Text scene. Evidence profile G (Conventions).
- **Sources:** map row: Spoken-corpus frequency (judgement) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `potential-form`
- **Form:** godan -える, ichidan -られる and ら-dropped -れる, できる, 来られる/来れる; N ができる.
- **Use:** ability and possibility; object often marked が.
- **Pitfalls:** 行かれる for 行ける; passive and potential confused (-られる).
- **Teach and prove:** conversion; ら-dropped forms accepted in speech and casual writing. Mastery: correct potential for mixed verbs. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; Agency for Cultural Affairs opinion surveys on ら-dropping [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `obligation-nakereba`
- **Form:** -なければなりません/いけません, -なきゃ, -ないと, -なくてもいい.
- **Use:** must and need not; the long form is formal, the short forms spoken.
- **Pitfalls:** -なければ alone misheard; -なくてもいい confused with -てもいい.
- **Teach and prove:** register-matched choice items. Mastery: uses one spoken and one formal form correctly. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kara-node-reason`
- **Form:** plain/polite + から; plain + ので (な before ので after nouns and na-adjectives); final から.
- **Use:** reasons; ので softer, preferred in requests and apologies [I].
- **Pitfalls:** reason after the result (en "because" order); だので for なので.
- **Teach and prove:** order tiles (reason first); register choice. Mastery: reason clause first, ので in polite requests. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kedo-ga-but`
- **Form:** けど (spoken), が (polite and written), trailing けど.
- **Use:** contrast and softening; a trailing けど leaves a request unsaid.
- **Pitfalls:** でも used to join clauses inside one sentence; が read as the subject particle.
- **Teach and prove:** listening for trailing けど as softener. Mastery: correct clause linking. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `conditionals-tara-to`
- **Form:** -たら, plain + と.
- **Use:** -たら for if/when (most frequent), と for automatic results and directions; と cannot take a request or volition in the main clause.
- **Pitfalls:** と with a request in the main clause; -たら formed from dictionary form.
- **Teach and prove:** direction-giving tasks (と); plan tasks (たら). Mastery: 8 of 10 mixed choice items between たら and と, and one direction-giving answer with と in a typed or spoken task. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `volitional-and-invitations`
- **Form:** -ませんか, -ましょう, -ましょうか, plain volitional -おう/-よう.
- **Use:** inviting (ませんか is softer than ましょう), suggesting, offering help.
- **Pitfalls:** -ましょう to invite a superior (sounds presumptuous); volitional formation.
- **Teach and prove:** invitation role-plays (`invitations-and-arrangements`). Mastery: ませんか to invite, ましょう to agree. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `giving-receiving-objects`
- **Form:** あげる, くれる, もらう; humble and respectful variants recognised (さしあげる, くださる, いただく).
- **Use:** direction relative to the speaker's in-group.
- **Pitfalls:** あげる used for giving to me (for くれる); に/から with もらう.
- **Teach and prove:** arrow diagrams; who-gave-whom items. Mastery: 90% correct verb by direction. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `noun-modifying-clauses`
- **Form:** plain clause + N; が → の inside; no relative pronoun.
- **Use:** relative clauses before the noun.
- **Pitfalls:** clause after the noun; polite ます inside (marked); だ before the noun.
- **Teach and prove:** tile builds; reading long noun phrases. Mastery: builds and reads clause + noun. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `nominaliser-no-koto`
- **Form:** V-の, V-こと; 〜のが好き, 〜ことができる, 〜ことです.
- **Use:** turning clauses into nouns; の for perception and feelings, こと for abstract facts and fixed patterns.
- **Pitfalls:** の/こと choice; missing nominaliser after 好き.
- **Teach and prove:** choice items with fixed frames. Mastery: correct nominaliser in the A2 frames. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `experience-ta-koto-ga-aru`
- **Form:** V-た + ことがある.
- **Use:** have done before (experience); not for recent single events.
- **Pitfalls:** dictionary form used (〜することがある means sometimes); used for yesterday.
- **Teach and prove:** experience interviews. Mastery: correct form and use. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `comparison-yori-hou`
- **Form:** A は B より, B のほうが, どちらが, 一番, 同じ, 同じぐらい, B ほど〜ない. Re-described 9 Dec 2026.
- **Use:** comparison of two and many; equality and not as … as.
- **Pitfalls:** より placed before the compared noun; ほど with a positive predicate.
- **Teach and prove:** picture comparisons. Mastery: three comparison types produced. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `time-clauses-toki-mae-ato`
- **Form:** plain + とき, dictionary form + 前に, た-form + 後で; 〜間 (throughout) and 〜間に (at some point during).
- **Use:** the verb form shows sequence (V-る とき against V-た とき, labels).
- **Pitfalls:** 前に with past; 後で with dictionary form; tense inside とき.
- **Teach and prove:** timeline items. Mastery: correct verb form with each connector. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `n-desu-explanatory`
- **Form:** plain + んです/のです; N/na + なんです; spoken の?
- **Use:** explaining, asking for background, showing involvement; overuse sounds pushy.
- **Pitfalls:** なん dropped after nouns; んです in every sentence.
- **Teach and prove:** listening for explanation vs plain statement. Mastery: uses it to explain a situation, not for plain facts. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `to-omou-thinking`
- **Form:** plain + と思います, と思っています; 〜ようと思う.
- **Use:** opinions and plans; softens statements.
- **Pitfalls:** だ dropped after nouns (学生と思う); polite forms inside.
- **Teach and prove:** opinion tasks. Mastery: correct plain form before と. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `quotation-to-iu-tte`
- **Form:** 「…」と言う, plain + と言う, って, N という N.
- **Use:** reporting speech; という for "called".
- **Pitfalls:** quoted politeness kept or dropped wrongly; って not recognised.
- **Teach and prove:** relay tasks (`relaying-the-main-point`). Mastery: reports a message with と言っていました. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `tari-tari-lists`
- **Form:** -たり -たりする.
- **Use:** example actions from a set.
- **Pitfalls:** final する omitted; used for sequence.
- **Teach and prove:** weekend-activity tasks. Mastery: correct form with final する. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `sugiru-yasui-nikui`
- **Form:** stem + すぎる, + やすい, + にくい; adjective stem + すぎる.
- **Use:** too much; easy and hard to do.
- **Pitfalls:** dictionary form used before すぎる; やすい confused with 安い.
- **Teach and prove:** product-review style items. Mastery: 8 of 10 formation items (stem + すぎる/やすい/にくい), and one product-review sentence by label in a typed task. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `deshou-probability`
- **Form:** でしょう, でしょ, だろう.
- **Use:** probability, seeking agreement (rising でしょ).
- **Pitfalls:** でしょう to a superior's opinion (presumptuous); だろう in polite speech.
- **Teach and prove:** forecast and agreement items. Mastery: two uses distinguished in listening (8 of 10), and でしょう used for a forecast or a guess in a typed answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `purpose-ni-iku`
- **Form:** stem + に 行く/来る/帰る; N に行く (for する nouns).
- **Use:** going somewhere to do something.
- **Pitfalls:** dictionary form + に; ために used instead.
- **Teach and prove:** errands tasks. Mastery: correct stem + に. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `adverbs-and-naru`
- **Form:** -く, -に; -くなる, -になる.
- **Use:** adverbs from adjectives; becoming.
- **Pitfalls:** 静かく; よくなる/いくなる.
- **Teach and prove:** change-over-time items. Mastery: correct forms for both classes. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `shopping-money-vocab`
- **Form:** ~60 lemmas: 税込, 税抜, お会計, レシート, 現金, カード, 交通系IC, QR決済, サイズ.
- **Use:** payments and prices in Japan.
- **Pitfalls:** 税込/税抜 confusion; お釣り/お会計.
- **Teach and prove:** receipt and price-tag photos. Data: reading, layer. Mastery: reads a receipt. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `travel-transport-vocab`
- **Form:** ~60 lemmas: 乗り換え, 各駅停車, 快速, 急行, 特急, 改札, 番線, 〜行き.
- **Use:** trains and stations.
- **Pitfalls:** service types confused; 番線 vs 番出口.
- **Teach and prove:** real timetable and sign images. Mastery: plans a route from a board. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `health-vocab`
- **Form:** ~50 lemmas: 熱, 咳, 薬, 病院, 保険証, 処方箋, symptoms with が.
- **Use:** clinic and pharmacy.
- **Pitfalls:** 痛い constructions; kanji for symptoms.
- **Teach and prove:** symptom-description role-play. Mastery: describes three symptoms. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `daily-routine-vocab`
- **Form:** ~60 lemmas: 起きる, 寝る, 通勤, 掃除, 洗濯, ゴミ出し.
- **Use:** routine and chores, including garbage sorting days.
- **Pitfalls:** する verbs with を placement.
- **Teach and prove:** day-description tasks. Mastery: describes a day. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `leisure-sports-vocab`
- **Form:** ~60 lemmas: 趣味, 野球, サッカー, カラオケ, ゲーム, アニメ, 旅行.
- **Use:** hobbies; する and やる with sports and games.
- **Pitfalls:** やる register (casual).
- **Teach and prove:** hobby interviews. Mastery: talks about two hobbies. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `describing-people`
- **Form:** body-part patterns (背が高い, 髪が長い), character words (優しい, 真面目).
- **Use:** appearance and character via N は N が Adj.
- **Pitfalls:** 大きい for tall; character words as i/na misclassified.
- **Teach and prove:** describe-a-person picture items. Mastery: describes appearance with the double-subject pattern. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `feelings-vocab`
- **Form:** 嬉しい, 悲しい, 寂しい, 怖い, 疲れた; -がる, -そう for others.
- **Use:** feeling adjectives speak for the speaker; others need -がる, -そう or -みたい.
- **Pitfalls:** a feeling adjective asserted about a third person without -がる, -そう or -みたい [I]; 疲れる tense (疲れた means I'm tired).
- **Teach and prove:** first vs third person items. Mastery: uses -そう for others' feelings. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `nature-and-animals-vocab`
- **Form:** ~60 lemmas: 桜, 紅葉, 山, 海, 川, animals.
- **Use:** seasons and nature in culture.
- **Pitfalls:** counters for animals (匹, 頭, 羽).
- **Teach and prove:** seasonal photo items. Mastery: names seasonal nature words. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `loanwords-and-wasei-eigo`
- **Form:** clipped loans (スマホ, パソコン, コンビニ), wasei-eigo (サラリーマン), sound shaping (epenthetic vowels).
- **Use:** a large layer; meanings shift.
- **Pitfalls:** en: English pronunciation and meaning; spelling variants marked wrong (both accepted).
- **Teach and prove:** sound-shape decoding (English word → Japanese shape); false-friend flags. Data: source language, variant spellings. Mastery: decodes new loanwords by ear. Evidence profile V (Conventions).
- **Sources:** map row: Gairaigo no hyōki (1991) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `onomatopoeia-everyday`
- **Form:** ~40 frequent mimetics (ドキドキ, ペラペラ, ゆっくり, ちょっと-type adverbs) with する/と.
- **Use:** sound, manner and feeling words in daily speech.
- **Pitfalls:** literal translation; wrong attachment (する vs と).
- **Teach and prove:** picture and sound matching; extended at B2 (`mimetics-extended`). Data: attachment pattern, katakana/hiragana usual spelling. Mastery: 30 recognised, 10 produced. Evidence profile V (Conventions).
- **Sources:** map row: Onomatopoeia dictionaries [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-a2`
- **Form:** ~200 more kanji (to ~300), word first.
- **Use:** recognised in A2 words; ~200 most frequent traced.
- **Pitfalls:** on/kun in compounds; look-alike kanji (待/持, 買/貸).
- **Teach and prove:** word reading items; component cards. Mastery: reads A2 words without furigana. Evidence profile K (Conventions).
- **Sources:** map row: § Kanji frequency plan [V computed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `pitch-accent-tokyo`
- **Form:** flat (平板), head-high (頭高), middle-high (中高), tail-high (尾高); first two morae differ.
- **Use:** practised; scored only as feedback (D8). Accent data from UniDic and pyopenjtalk [V-doc: languages/ja.md §E.2].
- **Pitfalls:** stress-based patterns; tone habits (zh-Hans).
- **Teach and prove:** accent line on tap; shadowing with the line; minimal-pair families by label (雨/飴 type). Transcript cannot score pitch. Mastery: hears the four patterns in pair items. Evidence profile P (Conventions).
- **Sources:** map row: NHK accent dictionary (2016) [I]; Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `moraic-n`
- **Form:** ん as [m] before p, b, m; [n] before t, d, n, r, z; [ŋ] before k, g; a nasalised vowel or glide before vowels, s, h, y, w; at the end of an utterance, traditionally described as uvular [ɴ], though instrumental studies find its place variable (`phonology/ja.md`, Inventory [V, secondary]).
- **Use:** a full mora; ん + vowel vs な row (label: 単位/谷 type).
- **Pitfalls:** ん not given a beat (zh-Hans, pt-BR); final ん said as an alveolar n (all groups); n + vowel linked.
- **Teach and prove:** beat counting; listening. Mastery: correct beat count with ん. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `phrase-intonation-ja`
- **Form:** phrase-initial rise, downstep through the sentence, final particle tunes.
- **Use:** grouping and attitude.
- **Pitfalls:** English sentence stress patterns; flat robotic delivery.
- **Teach and prove:** shadowing with contour display. Not scored. Mastery: shadows with downstep. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `compound-sound-changes`
- **Form:** rendaku (voicing in the second member), counter changes (っぽん, ぼん, ぷん), 々.
- **Use:** frequent and partly unpredictable; learnt per word.
- **Pitfalls:** unvoiced second members; counter changes missed.
- **Teach and prove:** word-based items; reading table data. Mastery: correct readings for the A1–A2 compounds and counters. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-vertical-text`
- **Form:** columns top to bottom, right to left; vertical ー; kanji numerals.
- **Use:** manga, novels, newspapers, signs.
- **Pitfalls:** reading columns left to right; panel order in manga.
- **Teach and prove:** recognition on real vertical layouts (rendered, not invented text). Mastery: reads a short vertical passage in order. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: Typesetting conventions (JIS X 4051) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `everyday-connectors`
- **Form:** それから, でも, だから, それで, じゃあ.
- **Use:** sentence-initial connectors in speech and messages.
- **Pitfalls:** でも at the start of a polite email (しかし or ですが better) [I].
- **Teach and prove:** sequence-building tasks. Mastery: three connectors in a short message. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `invitations-and-arrangements`
- **Form:** -ませんか, -ましょう, ちょっと… (declining), times and places.
- **Use:** inviting and fixing plans; indirect declining.
- **Pitfalls:** direct いいえ to an invitation.
- **Teach and prove:** message exchange tasks. Mastery: invites, accepts and declines indirectly. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `online-transactions`
- **Form:** 予約, 配達日時, フリガナ, 〒 and address order (large to small).
- **Use:** booking and delivery online.
- **Pitfalls:** Western address order.
- **Teach and prove:** filling real-format forms. Mastery: completes a delivery form. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `relaying-the-main-point`
- **Form:** って, そうです (hearsay), と言っていました.
- **Use:** passing on an announcement or message.
- **Pitfalls:** hearsay そうです formed like the looks-like そう.
- **Teach and prove:** listen to an announcement clip, relay the gist. Mastery: relays the main point accurately. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `group-task-language`
- **Form:** -ましょうか, どう思いますか, -たらどうですか, いいですね.
- **Use:** proposing and agreeing in a group.
- **Pitfalls:** imposing with -ましょう.
- **Teach and prove:** group-planning simulations. Mastery: proposes and asks for views. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `aizuchi-backchannel`
- **Form:** はい, ええ, うん, そうですね, へえ, なるほど, そうなんですか.
- **Use:** continuous listener signals; はい means "I'm listening", not always yes.
- **Pitfalls:** silence while listening; なるほど to a superior (can sound evaluating) [I].
- **Teach and prove:** listening-response timing items. Mastery: in a listening role-play, places an aizuchi at 4 of 5 marked pause points (timing and form judged against the key). Evidence profile F (Conventions).
- **Sources:** map row: Conversation-analysis descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `polite-requests`
- **Form:** -てもらえますか, -てくれませんか, -ていただけますか (recognised), -ていただけませんか.
- **Use:** a politeness ladder for requests.
- **Pitfalls:** -てください to a superior for a favour.
- **Teach and prove:** ladder ordering items; role-plays. Mastery: chooses a step suitable for the relationship. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `informal-messages`
- **Form:** stickers, 笑, w, emoji and kaomoji; です/ます kept with non-friends.
- **Use:** LINE-style chat norms.
- **Pitfalls:** plain style to a new acquaintance; w overuse.
- **Teach and prove:** message choice items. Mastery: chooses style by relationship. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `plain-style-recognition`
- **Form:** plain endings, dropped particles and copula, うん/ううん, rising questions.
- **Use:** dramas, anime, friends; recognition at A2.
- **Pitfalls:** imitating anime styles; ううん heard as うん.
- **Teach and prove:** listening items tagged plain. Mastery: understands casual clip lines. Evidence profile F (Conventions).
- **Sources:** map row: DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `uchi-soto`
- **Form:** labels in-group (家族, うちの会社) and out-group; humble for own side.
- **Use:** the logic behind family words, keigo and giving-receiving.
- **Pitfalls:** さん for one's own boss when talking to outsiders (B2 business note).
- **Teach and prove:** situation items. Mastery: correct in-group/out-group choice. Evidence profile F (Conventions).
- **Sources:** map row: Sociolinguistic descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-miru-try`
- **Form:** -てみる, -てみたい, -てみてください. Added 9 Dec 2026.
- **Use:** try doing to see; also softens suggestions.
- **Pitfalls:** confused with -ようとする (attempt, B1) [I].
- **Teach and prove:** suggestion and taste-test tasks. Mastery: -てみる in recommendations. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `indefinites-ka-mo`
- **Form:** 何か, 誰か, どこか, いつか; 何も, 誰も, どこにも + negative; 何でも, 誰でも, いつでも. Added 9 Dec 2026.
- **Use:** some, none, any; particles go between the question word and も (誰にも).
- **Pitfalls:** 何も with a positive verb for "everything"; 誰も placement of に; en "anything" mapped to 何か in negatives.
- **Teach and prove:** contrast cards; listening. Mastery: 8 of 10 mixed choice items (か, も + negative, でも), and 何も/誰も with a negative verb in a typed answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `dake-shika-bakari`
- **Form:** だけ, しか + negative, ばかり; V-てばかり. Added 9 Dec 2026.
- **Use:** neutral only, only (not enough), nothing but.
- **Pitfalls:** しか with a positive verb (all groups); だけ/しか nuance lost.
- **Teach and prove:** paired items (same fact, two attitudes). Mastery: しか always with a negative. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `hou-ga-ii-advice`
- **Form:** V-た + ほうがいい, V-ない + ほうがいい. Added 9 Dec 2026.
- **Use:** advice; strong to a superior, softened with と思います [I].
- **Pitfalls:** dictionary form before ほう in advice; used to superiors bluntly.
- **Teach and prove:** advice tasks (health, travel). Mastery: correct form and softener. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `noun-lists-ya-ka-toka`
- **Form:** や … など, か, とか. Added 9 Dec 2026.
- **Use:** open lists; or; spoken examples and hedging.
- **Pitfalls:** と used for open lists; or translated with または in speech.
- **Teach and prove:** list tasks with a complete and an open set. Mastery: と/や choice. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `plural-suffixes-tachi`
- **Form:** -たち, -ら, -方, 々. Added 9 Dec 2026.
- **Use:** number is optional; -たち means "and those with them" as well as plural.
- **Pitfalls:** -たち on objects; plural forced on every noun (en, es, fr, pt-BR, hi).
- **Teach and prove:** recognition; production for 私たち, 子供たち. Mastery: no plural suffix on things. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Basic [I]; Martin 1975 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `o-go-beautifying-prefix`
- **Form:** お + native word, ご + Sino-Japanese word; exceptions (お電話, お時間). Added 9 Dec 2026.
- **Use:** two uses: 美化語 on everyday things (お茶, ご飯), and 尊敬語 on the other person's things and actions (お名前, ご住所 on forms). The 2007 guidelines file the second use under respect, not 美化語 [I].
- **Pitfalls:** お名前 used for one's own name; お on loanwords; お on one's own things in humble contexts; ご/お choice.
- **Teach and prove:** sort and recognition; forms with ご住所, お名前. Mastery: correct prefix for the A2 list. Evidence profile G (Conventions).
- **Sources:** map row: Agency for Cultural Affairs keigo guidelines 2007 (美化語 and 尊敬語) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `annual-events-and-religion-vocab`
- **Form:** 正月, お盆, 花見, ゴールデンウィーク, 七五三, 神社, お寺, お参り, お守り, 初詣. Added 9 Dec 2026.
- **Use:** the yearly calendar and shrine/temple life; Japanese Christmas and Valentine's customs differ from Western ones.
- **Pitfalls:** shrine (Shinto) and temple (Buddhist) words mixed.
- **Teach and prove:** calendar and photo items; culture cards. Data: season, related customs. Mastery: names five events and their months. Evidence profile V (Conventions).
- **Sources:** map row: JFS A2 topics [I] (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `counters-extended`
- **Form:** 〜冊, 〜台, 〜匹 (いっぴき, さんびき, ろっぴき), 〜頭, 〜羽, 〜着, 〜足 (さんぞく), 〜件; 〜目 and 〜番目 for order; 〜ずつ after a quantity. Added 9 Dec 2026 (resolver, review A2).
- **Use:** the counter is chosen by what is counted (books, machines, small and large animals, birds, clothes, pairs of footwear, cases); 番目 gives order (the second, the third); ずつ gives distribution (two each, a little at a time).
- **Pitfalls:** つ used for everything (understood but childlike above A2); 匹 sound changes missed; 本 for books (zh-Hans transfer); ずつ placed before the number; 目 and 番目 confused with the date reading of 日.
- **Teach and prove:** one counter per real-object card, the sound changes on the shared counter card (`compound-sound-changes`); quantity-order items (third from the left); sharing items with ずつ. Mastery: the eight counters with 1–10 at 80% recall on two days, and 番目 and ずつ used in two typed answers. Evidence profile G (Conventions).
- **Sources:** map row: JFS A2 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## B1

### `conditionals-ba-nara`
- **Form:** -ば (godan -えば, ichidan -れば, i-adj -ければ), なら after plain forms and nouns; 〜ばいい.
- **Use:** general conditions and advice (-ばいい); なら for "given that" and topic-based suggestions.
- **Pitfalls:** -ば with a past main clause for single events; なら/たら order of events (なら allows the main event first).
- **Teach and prove:** four-conditional comparison card (と, ば, たら, なら) with use rules; choice items. Mastery: 80% correct choice across the four. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `passive-form`
- **Form:** godan -あれる, ichidan -られる, される, 来られる; agent with に (によって in writing).
- **Use:** direct passive; adversative passive (suffering passive) with intransitive verbs too.
- **Pitfalls:** en: passive overused for neutral events; agent marked with から everywhere; adversative meaning missed.
- **Teach and prove:** news-headline recognition (real), listening for adversity. Mastery: forms passives and reads adversative meaning. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `causative-form`
- **Form:** -せる/-させる, させる; を/に for the causee; -させてください.
- **Use:** make or let; asking permission humbly.
- **Pitfalls:** を/に for causee; confusion with passive.
- **Teach and prove:** make/let contrast items; workplace permission phrases. Mastery: -させてください used correctly. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-giving-receiving`
- **Form:** -てあげる, -てくれる, -てもらう; humble/honorific variants recognised.
- **Use:** favours; omitting them can sound cold; -てあげる to a superior sounds condescending [I].
- **Pitfalls:** -てあげる to superiors; direction errors; に/から with -てもらう.
- **Teach and prove:** thank-you message tasks; arrow diagrams. Mastery: correct direction in thanks and requests. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-shimau`
- **Form:** -てしまう, -ちゃう/-じゃう.
- **Use:** completion and regret or accident.
- **Pitfalls:** used for neutral completion only; contraction formation (-じゃう after voiced te-forms).
- **Teach and prove:** listening for the regret nuance. Mastery: forms and reads both meanings. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `transitive-intransitive-pairs`
- **Form:** pairs by label: 開ける/開く, 閉める/閉まる, 始める/始まる, 消す/消える, 壊す/壊れる.
- **Use:** agent focus against event focus; Japanese prefers the intransitive for events.
- **Pitfalls:** を with intransitives; transitive used to report one's own accident (sounds intentional).
- **Teach and prove:** pair cards; picture items. Mastery: 15 pairs with correct particles. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-oku-te-aru`
- **Form:** -ておく (-とく), transitive -てある; V-た まま, N の まま (unchanged state).
- **Use:** prepare in advance; a state left by someone.
- **Pitfalls:** -てある with intransitives (for -ている).
- **Teach and prove:** contrast -ている (intransitive) vs -てある (transitive). Mastery: correct in scene descriptions. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `you-ni-naru-suru`
- **Form:** -ようになる, -ようにする, -ように (so that), -ないように.
- **Use:** change in ability or habit, making an effort, purpose with non-volitional verbs.
- **Pitfalls:** ように vs ために choice.
- **Teach and prove:** choice items with volitional and non-volitional verbs. Mastery: 8 of 10 choice items (ようになる, ようにする, ように against ために), and one -ようになった answer about a change in ability. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `evidentials-sou-rashii-mitai`
- **Form:** stem + そう (looks), plain + そうだ (hearsay), らしい, みたい, ようだ.
- **Use:** evidential distinctions: visual, hearsay, inference.
- **Pitfalls:** the two そう formations confused; いい → よさそう, ない → なさそう.
- **Teach and prove:** picture vs report items. Mastery: both そう correctly formed and used. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `hazu-tsumori-beki`
- **Form:** つもり, はず, べき.
- **Use:** intention, expectation, strong should.
- **Pitfalls:** つもり for others' intentions; べき too strong in advice.
- **Teach and prove:** contrast items. Mastery: 8 of 10 contrast items, and つもり and はず each used once in typed answers on different days. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `noni-despite`
- **Form:** plain + のに (な after nouns/na-adj); final のに.
- **Use:** unexpected result with feeling; regret.
- **Pitfalls:** のに used for neutral contrast (for けど); のに for purpose confused.
- **Teach and prove:** feeling-laden contrast items. Mastery: distinguishes のに from けど. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `nagara-while`
- **Form:** stem + ながら.
- **Use:** two actions by one person; main action last.
- **Pitfalls:** different subjects; order of main and side action.
- **Teach and prove:** picture items. Mastery: correct order. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `shi-listing-reasons`
- **Form:** plain + し.
- **Use:** several reasons; conclusion often unsaid.
- **Pitfalls:** used for neutral lists.
- **Teach and prove:** reason-giving tasks. Mastery: two reasons with し. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-mo-even-if`
- **Form:** -ても, -くても, -でも; question word + -ても. Re-described 9 Dec 2026.
- **Use:** even if; no matter what/who/where.
- **Pitfalls:** -たら used for even if.
- **Teach and prove:** concessive items. Mastery: correct with question words. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `tame-ni-purpose-cause`
- **Form:** dictionary form/N の + ために.
- **Use:** purpose with volitional verbs; cause in writing and news.
- **Pitfalls:** with potential or non-volitional verbs (needs ように).
- **Teach and prove:** choice with `you-ni-naru-suru`. Mastery: 8 of 10 choice items with `you-ni-naru-suru` (volitional against non-volitional verbs), and one ために purpose answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `embedded-questions`
- **Form:** plain + か, かどうか.
- **Use:** indirect questions.
- **Pitfalls:** だ before か; かどうか for wh-questions.
- **Teach and prove:** "I don't know" frames with tiles. Mastery: 8 of 10 tile-build items (no だ before か, かどうか for yes/no), and one embedded question in a typed answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `casual-sentence-particles`
- **Form:** よね, かな, っけ, じゃん, の?, わ (heard), な, ぞ, ぜ (recognised).
- **Use:** certainty, wondering, recalling, assertion.
- **Pitfalls:** ぞ/ぜ imitated from anime; わ assigned to one gender only (it varies by region and age) [I].
- **Teach and prove:** listening; production of かな, っけ, よね in casual tasks. Mastery: correct production of three. Evidence profile G (Conventions).
- **Sources:** map row: Spoken-corpus frequency (judgement) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `keigo-forms`
- **Form:** the five classes of the 2007 guidelines: 尊敬語 (お〜になる, いらっしゃる, 召し上がる, おっしゃる, ご覧になる); 謙譲語I (お〜する, 伺う, 拝見する, いただく), which lowers the speaker toward the person the action reaches; 謙譲語II or 丁重語 (参る, 申す, おる), polite toward the listener only; 丁寧語 (です, ます, ございます); 美化語 (お茶, ご飯).
- **Use:** recognised in shops, announcements and work; produced in fixed service phrases.
- **Pitfalls:** humble used for others' actions; doubled keigo; 参る used as if it honoured the person visited (伺う does that; 参る is polite only toward the listener).
- **Teach and prove:** announcement listening; respectful/humble sorting; contrast card 伺う (謙譲語I) against 参る (謙譲語II). Mastery: sorts heard forms by class and by whose action at 8 of 10, and produces four fixed service phrases by label in a shop or phone scene. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; Agency for Cultural Affairs keigo guidelines (2007) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `work-and-study-vocab`
- **Form:** ~120 lemmas: 就職, 就活, アルバイト, 会議, 上司, 部下, 単位, 締め切り.
- **Use:** school, university and the workplace.
- **Pitfalls:** 上司/先輩 confusion.
- **Teach and prove:** reading job ads (real). Mastery: talks about study or work. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `technology-internet-vocab`
- **Form:** ~80 lemmas, mostly loans: アプリ, 投稿, フォロー, 既読, 通知.
- **Use:** phones and social media.
- **Pitfalls:** loan meaning shifts (既読 has no English equivalent).
- **Teach and prove:** UI-label reading. Mastery: reads app interfaces. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `housing-vocab`
- **Form:** 敷金, 礼金, 間取り, 1K, 2LDK, 管理費, 引っ越し.
- **Use:** renting in Japan.
- **Pitfalls:** LDK read as letters in English.
- **Teach and prove:** real listing images. Mastery: reads a listing. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `everyday-admin-vocab`
- **Form:** 区役所, 住民票, 在留カード, 印鑑, 届け出, 記入.
- **Use:** bureaucracy; forms in their order.
- **Pitfalls:** 記入/記載; seal vs signature.
- **Teach and prove:** form-filling. Mastery: completes a registration form. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `false-friends`
- **Form:** per native language: en (マンション, クレーム, スマート), zh-Hans (手紙, 勉強, 大丈夫), pt-BR and es (パン and others as positive hooks).
- **Use:** contents keyed by native language.
- **Pitfalls:** the listed shifts.
- **Teach and prove:** native-language-keyed cards. Mastery: 90% on the learner's own list. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kango-compounds`
- **Form:** two-kanji on-reading compounds.
- **Use:** formal and news vocabulary; meaning guessable from parts.
- **Pitfalls:** kun readings in compounds; homophones (公園/講演).
- **Teach and prove:** guess-from-parts items. Mastery: reads unseen compounds of known kanji. Evidence profile V (Conventions).
- **Sources:** map row: Lexical-strata descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-b1`
- **Form:** ~350 more (to ~650), word first; typed via conversion.
- **Use:** recognition and typing; tracing on request.
- **Pitfalls:** conversion picks the wrong homophone.
- **Teach and prove:** reading and conversion-choice items. Mastery: reads B1 words without furigana. Evidence profile K (Conventions).
- **Sources:** map row: § Kanji frequency plan [V computed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `fast-speech-reductions`
- **Form:** すいません, reduced ありがとうございます, merged vowels and dropped morae.
- **Use:** casual Tokyo speech.
- **Pitfalls:** not recognising reduced forms.
- **Teach and prove:** listening only; not scored. Mastery: decodes reductions in clips. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `pitch-in-compounds-and-phrases`
- **Form:** compound accent rules, noun + particle accent.
- **Use:** one accent per phrase.
- **Pitfalls:** each component keeps its own accent.
- **Teach and prove:** accent line on phrases; shadowing. Not scored. Mastery: hears phrase accent. Evidence profile P (Conventions).
- **Sources:** map row: NHK accent dictionary (2016) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `spoken-fillers`
- **Form:** えーと, あの, その, なんか, まあ.
- **Use:** holding the floor; あの also gets attention.
- **Pitfalls:** en "um" transferred; なんか overused.
- **Teach and prove:** listening; spoken tasks with fillers allowed. Mastery: uses a filler at least twice in a 60-second Say-it or Talk answer without the transcript falling below its comprehension threshold; ASR transcript plus LLM check. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `idioms`
- **Form:** body and nature idioms (気になる, 顔が広い, 気をつける), attested only [V-doc: map grading note 6].
- **Use:** everyday idioms.
- **Pitfalls:** literal reading.
- **Teach and prove:** meaning-match items from captions. Mastery: 20 idioms recognised. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `sequencing-a-story`
- **Form:** まず, それから, そのあと, 最後に; te-form chains.
- **Use:** narrating events.
- **Pitfalls:** tense in te-chains (only the last verb marks tense).
- **Teach and prove:** picture-story retell. Mastery: five-step narration. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `expressing-opinion`
- **Form:** と思う, かな, かもしれない, reasons with から.
- **Use:** soft opinion-giving.
- **Pitfalls:** overly direct assertions.
- **Teach and prove:** opinion tasks. Mastery: opinion with softener and reason. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `cause-and-consequence`
- **Form:** から, ので, ため, その結果.
- **Use:** linking causes and results.
- **Pitfalls:** register choice.
- **Teach and prove:** short explanatory writing. Mastery: correct linkers by register. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `complaints-and-problems`
- **Form:** 〜んですが…, すみませんが, -てもらえませんか.
- **Use:** indirect complaint and fix request.
- **Pitfalls:** direct accusation.
- **Teach and prove:** service-problem role-play. Mastery: indirect complaint with request. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `hopes-plans-ambitions`
- **Form:** つもり, 予定, -たい, 〜といい.
- **Use:** plans and hopes.
- **Pitfalls:** つもり vs 予定 nuance.
- **Teach and prove:** future-plans tasks. Mastery: plan and hope distinguished. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `online-comments-and-replies`
- **Form:** comment formulas; polite or casual by thread.
- **Use:** commenting on posts and videos.
- **Pitfalls:** mismatched register.
- **Teach and prove:** reply-choice items. Mastery: matching register. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `summarising-a-short-text`
- **Form:** によると, 〜そうです, 〜ということです.
- **Use:** main points of an article.
- **Pitfalls:** copying sentences.
- **Teach and prove:** summary tasks on graded real articles. Mastery: three-point summary. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `checking-understanding`
- **Form:** 〜ということですか, もう一度お願いします (formula), N って (asking what N means) (labels).
- **Use:** repair and confirmation.
- **Pitfalls:** silence instead of checking.
- **Teach and prove:** listening with repair turns. Mastery: confirms and asks again. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `informal-go-between`
- **Form:** って, と言っていた, つまり.
- **Use:** relaying between two people.
- **Pitfalls:** politeness level not adapted to each listener.
- **Teach and prove:** three-party mediation tasks. Mastery: relays with level adapted. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `formal-register`
- **Form:** ではありません, わたくし, formal vocabulary, email openers.
- **Use:** emails to teachers and offices.
- **Pitfalls:** casual vocabulary in formal emails.
- **Teach and prove:** email writing with template frames. Mastery: correct formal email. Evidence profile F (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `casual-speech-production`
- **Form:** plain forms, dropped particles, casual particles.
- **Use:** used once the relationship invites it (an explicit offer to drop です/ます, タメ口, is recognised); switching back to です/ます signals distance or respect.
- **Pitfalls:** switching too early; anime styles.
- **Teach and prove:** casual role-plays with set relationships. Mastery: keeps plain style through a 6-turn Text scene with a set friend relationship, and switches back to です/ます when the scene adds a stranger (politeness tags, grader). Evidence profile F (Conventions).
- **Sources:** map row: Sociolinguistic descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `first-person-and-speech-styles`
- **Form:** 私, わたくし, 僕, 俺, あたし, うち; endings ぞ, ぜ, わ, かしら.
- **Use:** choices that signal formality, age and gender style; learners choose; fiction styles recognised.
- **Pitfalls:** 俺 in polite contexts; fiction styles imitated; お前 and てめえ reused from anime (rude outside close friendship or fiction; recognised, never produced: R4, with `strong-language-awareness`).
- **Teach and prove:** recognition; learner sets own casual first person. Mastery: chooses the first person and ending that fit a set relationship in 4 of 5 choice items, keeps 私 in polite production, and rates お前/てめえ lines as rude in 4 of 5 recognition items. Evidence profile F (Conventions).
- **Sources:** map row: Sociolinguistic descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `indirectness-and-refusals`
- **Form:** ちょっと…, trailing けど, 考えておきます, 検討します.
- **Use:** refusal without no; reading unsaid meaning.
- **Pitfalls:** direct いいえ; taking 考えておきます literally.
- **Teach and prove:** interpretation items. Mastery: interprets indirect refusals. Evidence profile F (Conventions).
- **Sources:** map row: Pragmatics descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-iku-te-kuru`
- **Form:** -ていく, -てくる; the written 一方だ (a trend that keeps going). Added 9 Dec 2026.
- **Use:** direction, going and coming back, change over time.
- **Pitfalls:** omitted (en: no direction marking); confused with 行く/来る as main verbs.
- **Teach and prove:** time-line and movement items. Mastery: 8 of 10 choice items for direction and change over time, and -てきた or -ていく used once in a typed or spoken answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `compound-verbs`
- **Form:** stem + 始める, 終わる, 続ける, 出す, 合う, 込む, 切る, 直す. Added 9 Dec 2026.
- **Use:** aspect and manner; lexicalised compounds are learnt as words.
- **Pitfalls:** dictionary form used instead of stem; 始める/出す nuance.
- **Teach and prove:** decomposition items (read the parts); production for 始める, 終わる, 続ける. Mastery: reads 20 compounds (8 of 10 recognition items), and produces -始める, -終わる and -続ける in typed answers on a later day (4 of 5). Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `jibun-reflexive`
- **Form:** 自分, 自分で, 自分の. Added 9 Dec 2026.
- **Use:** reflexive referring to the subject, also long-distance; Kansai and some groups use it for I or you (recognised).
- **Pitfalls:** en "myself" mapped to 私自身 everywhere; 自分 referring to a non-subject.
- **Teach and prove:** reference items (who is 自分?). Mastery: correct reference in 8 of 10 reading items, and 自分で used once in a typed answer. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Basic [I]; Martin 1975 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `imperative-and-prohibitive-forms`
- **Form:** -え/-ろ (くれ, しろ, 来い), dictionary form + な, -なさい. Added 9 Dec 2026.
- **Use:** heard in sports, signs, songs, anime, quoted speech; なさい from parents, teachers, exams. Learners quote but do not command. Addressed to the learner, a plain imperative is rough or rude unless it comes from a parent, coach or close friend; recognised as such (R4).
- **Pitfalls:** using plain imperatives to people; な (prohibitive) mistaken for sentence-final な.
- **Teach and prove:** recognition on real signs and clips; quoting with と言われた (form label). Mastery: understands signs and clip lines (8 of 10), and quotes an imperative inside reported speech (-ろって言われた, label) in one typed answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `te-hoshii-and-tagaru`
- **Form:** -てほしい, -てもらいたい, -たがる, ほしがる. Added 9 Dec 2026.
- **Use:** wanting others to act; reporting others' wishes.
- **Pitfalls:** -たい used for others; -てほしい to a superior (too direct).
- **Teach and prove:** first vs third person items. Mastery: correct person choice. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `counterfactual-and-regret`
- **Form:** -ばよかった, -たらよかった, -なければよかった, -たら/-ば … のに. Added 9 Dec 2026.
- **Use:** should have, wish I hadn't, would have.
- **Pitfalls:** en "should have" mapped to べきだった (too strong).
- **Teach and prove:** regret tasks. Mastery: two regret forms produced. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Basic and Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `wa-ga-contrast-and-focus`
- **Form:** contrastive は, exhaustive が, 〜のは〜だ, が in subordinate clauses. Added 9 Dec 2026.
- **Use:** information structure; the B1 return promised at A1.
- **Pitfalls:** は inside relative clauses; exhaustive が not perceived.
- **Teach and prove:** contrastive reading items; cleft builds. Mastery: 80% correct は/が in mixed items. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Basic [I]; Martin 1975 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `koto-ni-naru-suru`
- **Form:** ことにする, ことになる, ことにしている, ことになっている. Re-levelled from B2 (9 Dec 2026, review A1).
- **Use:** one's decision vs circumstances; rules and habits.
- **Pitfalls:** ことにする for company decisions (sounds as if the speaker decided).
- **Teach and prove:** who-decided items. Mastery: 8 of 10 who-decided items, and ことにした used once in a typed plan answer on a later day. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `aspect-tokoro`
- **Form:** dictionary form + ところ, -ているところ, -たところ; -たばかり. Re-levelled from B2 (9 Dec 2026, review A1).
- **Use:** about to, in the middle of, just did; ばかり for subjectively recent.
- **Pitfalls:** -たところ vs -たばかり.
- **Teach and prove:** timeline items. Mastery: 8 of 10 timeline items for the three stages and -たばかり, and -たところ used once in a typed or spoken answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `zu-ni-and-written-negatives`
- **Form:** -ないで, -ずに, せずに (for する). The written ず、 and ぬ moved to `renyou-chuushi-written-linking` (B2). Re-levelled from B2 (9 Dec 2026, review A1).
- **Use:** without doing, or instead of doing; -ないで in everyday speech, -ずに in careful speech and writing.
- **Pitfalls:** しずに for せずに.
- **Teach and prove:** taught with `te-form` contrasts (-て against -ないで); then -ずに as the careful variant. Mastery: 8 of 10 items (ないで/ずに for without, せずに formed correctly), and -ないで used once in a spoken or typed answer. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `uchi-ni-while`
- **Form:** -ているうちに, -ないうちに, adjective + うちに. Re-levelled from B2 (9 Dec 2026, review A1).
- **Use:** while a state lasts, before it changes.
- **Pitfalls:** confused with 間に.
- **Teach and prove:** choice items. Mastery: 8 of 10 choice items (うちに against 間に and 前に), and one -ないうちに answer in a typed task. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `you-to-suru-attempt`
- **Form:** volitional + とする (-ようとする, -おうとする), -ようとしない, -ようとしたら (just as I was about to). Added 9 Dec 2026 (resolver, review A2).
- **Use:** trying to do something (effort, often failed) and being about to do it; -ようとしない for someone who will not do it. Contrast -てみる: the action is actually done, to see the result.
- **Pitfalls:** -てみる and -ようとする swapped (en "try" covers both); plain form + とする instead of the volitional; first-person -ようとしない (it describes others' refusal).
- **Teach and prove:** contrast card with `te-miru-try`; timeline items (attempted and failed against done to see). Mastery: 4 of 5 choice items between -てみる and -ようとする, and one typed answer with -ようとしたけど (failed attempt, label) on a later day. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Basic [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `okage-sei-cause`
- **Form:** N のおかげで, plain clause + おかげで, N のせいで, plain clause + せいで, sentence-final おかげだ / せいだ; おかげさまで as a fixed reply. Added 9 Dec 2026 (resolver, review A3).
- **Use:** cause with the speaker's evaluation: gratitude (おかげ) or blame (せい); から and ので are neutral. おかげさまで answers "how are you" and congratulations, with no literal cause.
- **Pitfalls:** おかげで for a bad result (sarcastic unless meant); せいで for a neutral cause; the evaluation missed in listening (en and es "because of" is neutral).
- **Teach and prove:** sort causes by the speaker's feeling; transform から sentences by label. Mastery: 4 of 5 choice items between おかげで, せいで and から, and one of each produced in a typed answer on a later day. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I]; DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `additive-dake-de-naku`
- **Form:** N だけでなく N も, spoken N だけじゃなく(て) N も, plain clause + だけでなく; ばかりでなく and ばかりか recognised. Added 9 Dec 2026 (resolver, review A3).
- **Use:** not only … but also; ばかりか adds that the second item is more surprising and is written.
- **Pitfalls:** も on the second item left out; だけ alone read as the whole meaning; ばかりか produced in speech.
- **Teach and prove:** build items with two nouns or clauses; recognition of ばかりか in short articles. Mastery: N だけでなく N も produced in 2 typed answers on different days; ばかりか recognised in 4 of 5 reading items. Evidence profile G (Conventions).
- **Sources:** map row: JFS B1 [I] (judgement on level); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## B2

### `causative-passive`
- **Form:** -させられる; godan short form -される (待たされる).
- **Use:** being made to do something, with a sense of imposition.
- **Pitfalls:** passive of causative mis-ordered (-られさせる); short form not recognised.
- **Teach and prove:** form building from causative; listening to complaints. Mastery: forms and reads both versions. Evidence profile G (Conventions).
- **Sources:** map row: JFS B2 [I]; DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `explanatory-wake-mono`
- **Form:** わけだ, わけではない, わけがない, わけにはいかない; もの/もん; ことだ.
- **Use:** conclusions, partial negation, impossibility, social impossibility; reasons and general truths; advice.
- **Pitfalls:** わけではない vs わけがない confused; もん heard as childish only.
- **Teach and prove:** paraphrase-choice items. Mastery: four わけ patterns distinguished. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `written-plain-style-dearu`
- **Form:** である, であった, ではない; だ-style in writing.
- **Use:** essays, reports, articles; mixing with です/ます is an error in one text.
- **Pitfalls:** mixed styles in one text (all groups).
- **Teach and prove:** style-conversion items; essays graded for consistency. Mastery: consistent style in a 400-character text. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `compound-particles`
- **Form:** について, に対して, によって/による, として, にとって, に関して, をめぐって.
- **Use:** connectors of news and discussion.
- **Pitfalls:** について/に対して; にとって with action verbs.
- **Teach and prove:** news-reading items. Mastery: 8 of 10 choice items, and two of them used in a 200-character written task judged by the grader. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `ba-hodo-and-degree`
- **Form:** -ば -ほど, ほど (degree), くらい, わりに (more or less than expected).
- **Use:** proportional change; degree.
- **Pitfalls:** missing repetition of the verb.
- **Teach and prove:** build items. Mastery: 8 of 10 formation items (verb repeated: V-ば V-る ほど), and わりに recognised in 4 of 5 items. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `headline-grammar-recognition`
- **Form:** labels: noun-final headlines, dropped particles and copula, sentence-final へ, 、 for は, verb stems.
- **Use:** news headlines and on-screen captions; recognition only (exemption needed, map grading note 1).
- **Pitfalls:** headline tense misread (past events in non-past form).
- **Teach and prove:** real headlines matched to their article gist; never produced. Mastery: 80% gist accuracy. Evidence profile R (Conventions). Recognition only; as a grammar concept it needs the recognition-only exemption (Open questions, item 1).
- **Sources:** map row: News-style descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `news-and-media-vocab`
- **Form:** ~250 lemmas, mostly kango: 報道, 首相, 発表, 事件, 容疑者.
- **Use:** news comprehension.
- **Pitfalls:** homophone kango.
- **Teach and prove:** NHK-style real articles with furigana above level. Mastery: follows a news item. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `society-politics-vocab`
- **Form:** ~200 lemmas: 選挙, 政党, 少子化, 高齢化, 格差.
- **Use:** social issues.
- **Pitfalls:** kango segmentation.
- **Teach and prove:** reading real articles. Mastery: explains a social issue with key terms. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `business-and-economy-vocab`
- **Form:** ~200 lemmas: 円安, 景気, 物価, 決算, 取引先.
- **Use:** business news and work.
- **Pitfalls:** 円安/円高 direction.
- **Teach and prove:** reading real business news. Mastery: summarises a business item. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `science-environment-vocab`
- **Form:** ~200 lemmas: 地震, 津波, 温暖化, 避難, 研究.
- **Use:** science and disaster preparedness.
- **Pitfalls:** 避難 vs 非難 homophones.
- **Teach and prove:** disaster-alert reading (real formats). Mastery: understands an alert. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `arts-culture-vocab`
- **Form:** ~200 lemmas: 作品, 監督, 声優, 漫画家, 茶道.
- **Use:** arts and pop culture.
- **Pitfalls:** loan vs kango choice.
- **Teach and prove:** reviews and interviews. Mastery: discusses a work. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `word-building`
- **Form:** 不, 無, 未, 非 + N; N + 化, 的, 性, 感; adjective + さ, み; -っぽい, -らしい. Re-described 9 Dec 2026.
- **Use:** productive derivation; guessing new words.
- **Pitfalls:** 不/無/未/非 choice; 的 overuse.
- **Teach and prove:** decomposition and guess items. Data: affix, base, layer. Mastery: reads unseen derived words. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-b2`
- **Form:** ~350 more (to ~1,000).
- **Use:** news and B2 bands; furigana only above level.
- **Pitfalls:** look-alike kanji, homophones.
- **Teach and prove:** reading items. Mastery: reads B2 words without furigana. Evidence profile K (Conventions).
- **Sources:** map row: § Kanji frequency plan [V computed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `reading-aloud-rhythm`
- **Form:** phrasing, pauses at 、, accent in phrases.
- **Use:** presentations and reading aloud.
- **Pitfalls:** word-by-word pauses.
- **Teach and prove:** recorded reading; scored as feedback only. Mastery: feedback only (D8): the transcript of a 30-second reading matches the text at its comprehension threshold, and pauses fall at 、 and 。 in the pause-timing check; phrasing and pitch are not scored until a prosody scorer exists. Evidence profile P (Conventions).
- **Sources:** map row: Vance 2008 [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `argument-connectors`
- **Form:** しかし, 一方, つまり, さらに, そのため, したがって.
- **Use:** building an argument.
- **Pitfalls:** spoken でも in essays.
- **Teach and prove:** essay writing. Mastery: five connectors in an essay. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `concession-and-opposition`
- **Form:** とはいえ, にもかかわらず, ものの, ながらも.
- **Use:** concession in writing.
- **Pitfalls:** register mismatch.
- **Teach and prove:** writing tasks. Mastery: two concessive forms used. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `facilitating-a-discussion`
- **Form:** the polite question endings -でしょうか and respectful -れますか, a name + さん as the address frame, では次に (labels).
- **Use:** meetings with indirectness.
- **Pitfalls:** direct calling-out.
- **Teach and prove:** meeting simulations. Mastery: invites views politely. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `hedging-and-nuance`
- **Form:** かもしれない, と思われる, 気がする, ような, ちょっと.
- **Use:** constant hedging.
- **Pitfalls:** under-hedging.
- **Teach and prove:** rewrite to soften. Mastery: rewrites 4 of 5 blunt statements with a hedge that the LLM rubric judges appropriate to the stated relationship, on two days. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `online-collaboration`
- **Form:** 確認します, 担当, 了解です, 承知しました.
- **Use:** shared tasks in chat.
- **Pitfalls:** 了解です to superiors (debated; 承知しました safer) [I].
- **Teach and prove:** chat simulations. Mastery: correct confirmations by hierarchy. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `polite-disagreement`
- **Form:** そうですね…, 確かに〜けど, でも.
- **Use:** disagreeing while keeping harmony.
- **Pitfalls:** blunt 違います.
- **Teach and prove:** role-play. Mastery: disagrees with softener. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `reformulating`
- **Form:** つまり, 言い換えると, 要するに.
- **Use:** rephrasing.
- **Pitfalls:** 要するに sounding dismissive.
- **Teach and prove:** paraphrase tasks. Mastery: paraphrases. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `relaying-detailed-arguments`
- **Form:** によると, と述べている, と主張している.
- **Use:** passing on arguments.
- **Pitfalls:** reporting verbs.
- **Teach and prove:** summary tasks. Mastery: relays two arguments. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `structuring-an-argument`
- **Form:** 序論, 本論, 結論; まず, 次に, 最後に.
- **Use:** essay structure.
- **Pitfalls:** conclusion first (en style) is acceptable but less usual [I].
- **Teach and prove:** essays. Mastery: three-part essay. Evidence profile O (Conventions). The feed cannot prove it (the task is a long written text): lesson path only, logged in Open questions, item 12.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `verb-noun-collocations`
- **Form:** fixed pairs by label (電話をかける, 影響を与える, 注意を払う).
- **Use:** collocations.
- **Pitfalls:** wrong verb.
- **Teach and prove:** collocation matching. Mastery: 30 pairs. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `professional-writing-register`
- **Form:** opening and closing formulas, である/です style choice.
- **Use:** reports and formal emails.
- **Pitfalls:** missing formulas.
- **Teach and prove:** template-based writing. Mastery: correct formal email. Evidence profile O (Conventions). The feed cannot prove it (the task is a long written text): lesson path only, logged in Open questions, item 12.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `business-keigo`
- **Form:** お世話になっております, させていただく, 申し訳ございません (formulae, cited whole); 伺う (謙譲語I) against 参る (謙譲語II); uchi-soto for one's boss.
- **Use:** producing keigo at work.
- **Pitfalls:** doubled keigo; 参る where the action reaches the honoured person (伺う); させていただく overuse; さん for own boss to clients.
- **Teach and prove:** email and phone simulations. Mastery: profile O on one business email and one phone scene on different days, with no doubled keigo and the 謙譲語I/II choice correct. Evidence profile O (Conventions). The feed proves the phone part through a Talk scene; the email part is lesson path only (Open questions, item 12).
- **Sources:** map row: Agency for Cultural Affairs keigo guidelines (2007) [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kansai-ben-recognition`
- **Form:** へん, や, ほんま, あかん, おおきに; Kansai accent.
- **Use:** recognition; never presented as a joke accent.
- **Pitfalls:** imitating badly.
- **Teach and prove:** listening to real clips. Mastery: understands common Kansai forms. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: Dialect descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `renyou-chuushi-written-linking`
- **Form:** stem + 、, i-adjective -く、, であり、, -ず、 (連用中止形); the old negative ぬ in set phrases recognised (moved here from `zu-ni-and-written-negatives`). Added 9 Dec 2026.
- **Use:** written clause linking in place of the te-form.
- **Pitfalls:** te-form in formal writing; reading the stem as a noun.
- **Teach and prove:** style-conversion in essays; recognition in news. Mastery: used in a formal written task. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `ko-so-a-in-discourse`
- **Form:** その, あの, この (and それ, あれ, これ) in text and talk. Added 9 Dec 2026.
- **Use:** そ for just-mentioned or one-sided knowledge, あ for shared memory, こ for what follows or what the speaker holds close.
- **Pitfalls:** あの for something only the speaker knows; その for shared memories.
- **Teach and prove:** reference items in dialogues and paragraphs. Mastery: 8 of 10 reference items in dialogues and paragraphs on two days, and その/あの chosen correctly in one typed reply. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Basic and Intermediate [I] (文脈指示); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `mimetics-extended`
- **Form:** shapes ABAB, AっBり, ABり, AーB; ~150 lemmas across sound, manner, state and feeling. Added 9 Dec 2026.
- **Use:** manga, food, weather, pain and emotion descriptions; very frequent in speech and media [I].
- **Pitfalls:** register (some childish, some neutral); attachment errors.
- **Teach and prove:** sound-image matching; clips; doctor's-office pain descriptions. Data: shape, attachment (する/と/に/だ), semantic field. Mastery: 80 recognised, 20 produced. Evidence profile V (Conventions).
- **Sources:** map row: Martin 1975 [I] (judgement); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `certainty-ni-chigainai`
- **Form:** plain + に違いない (written に相違ない), plain + はずがない, plain + わけがない; the scale かもしれない < だろう < はずだ < に違いない. Added 9 Dec 2026 (resolver, review A3).
- **Use:** the speaker's degree of certainty: firm conclusion from evidence (に違いない), and impossibility from reasoning (はずがない) or emotional rejection (わけがない, more spoken).
- **Pitfalls:** はずがない and はずではない confused; に違いない in casual speech (sounds bookish; natives say きっと〜と思う or 絶対〜); わけがない for neutral reasoning.
- **Teach and prove:** ordering items on the certainty scale; rewrite a guess at a stated certainty. Mastery: 8 of 10 scale items, and はずがない and に違いない each used once in a typed answer on a later day. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `partial-negation-towa-kagiranai`
- **Form:** plain + とは限らない, often with 必ずしも; というわけではない and わけではない (also in `explanatory-wake-mono`). Added 9 Dec 2026 (resolver, review A3).
- **Use:** partial negation (not necessarily, not always) against full negation; frequent in argument, news commentary and polite disagreement.
- **Pitfalls:** read as full negation (all groups); 必ずしも with a positive verb; とは限らない attached to a noun without the copula form the frame needs.
- **Teach and prove:** partial against full negation choice items; reformulate a sweeping claim as a partial one. Mastery: 4 of 5 choice items, and one typed reformulation judged by the grader on a later day. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Intermediate [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `risk-kanenai-osore`
- **Form:** masu stem + かねない, plain or N の + おそれがある, 〜可能性がある. Added 9 Dec 2026 (resolver, review A3).
- **Use:** risk of an unwanted outcome: かねない in commentary and careful speech, おそれがある as the fixed phrase of weather warnings, official notices and news; 可能性がある neutral (good or bad).
- **Pitfalls:** かねない read as "cannot" (the かねる/かねない reversal); かねない for good outcomes; おそれがある in casual speech.
- **Teach and prove:** recognition in real warnings and news captions first; then rewrite items (state a risk in written style). Mastery: 8 of 10 news-recognition items, and one typed risk statement with おそれがある or かねない on a later day. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Advanced [I]; news-style descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## C1

### `advanced-formal-patterns`
- **Form:** に際して, を踏まえ(て), をもって, にかかわらず, ものの, ざるを得ない, にほかならない, に相違ない, とはいえ (N1-type inventory, labels).
- **Use:** argument and commentary.
- **Pitfalls:** used in speech.
- **Teach and prove:** reading items, essay use. Mastery: two in writing. Evidence profile G (Conventions).
- **Sources:** map row: DBJG Advanced [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `ellipsis-and-implicature`
- **Form:** unfinished clauses ending in ので, けど, し, が.
- **Use:** listeners fill in the rest.
- **Pitfalls:** completing every sentence.
- **Teach and prove:** inference items on real clips. Mastery: infers the unsaid. Evidence profile G (Conventions).
- **Sources:** map row: Pragmatics descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `academic-lexicon`
- **Form:** ~800 kango lemmas.
- **Use:** academic texts.
- **Pitfalls:** homophones.
- **Teach and prove:** reading items. Mastery: reads academic abstracts. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `proverbs-and-references`
- **Form:** ことわざ as cited forms (e.g. 猿も木から落ちる as a citation, not a model sentence) and set expressions.
- **Use:** everyday proverbs in speech, columns and speeches; often clipped to their first half.
- **Pitfalls:** literal reading; using rare proverbs in casual talk.
- **Teach and prove:** meaning-match and situation items from captions and cited dictionaries; recognition of clipped first halves. Mastery: 30 proverbs recognised, 5 used appropriately. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `synonym-precision`
- **Form:** triplets native/Sino/loan (決める/決定する, 宿/旅館/ホテル).
- **Use:** register choice.
- **Pitfalls:** kango in casual speech.
- **Teach and prove:** choice items. Mastery: correct register choice. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `yojijukugo`
- **Form:** four-kanji idioms (一石二鳥, 一生懸命).
- **Use:** speeches and news.
- **Pitfalls:** reading.
- **Teach and prove:** recognition. Mastery: 40 recognised. Evidence profile V (Conventions).
- **Sources:** map row: Idiom dictionaries [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `net-slang-recognition`
- **Form:** attested net slang only (草, ワロタ, 乙, 〜み used as a noun-former), each with its caption or cited source [V-doc: map grading note 6].
- **Use:** comments, streams and boards; recognition only; dates quickly.
- **Pitfalls:** using it in neutral tasks; 草 read literally.
- **Teach and prove:** recognition in real comment screenshots; never produced. Mastery: understands 20 attested terms. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: Attested in captions (rule); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-c1`
- **Form:** ~600 more (to ~1,600).
- **Use:** literature, Wikipedia.
- **Pitfalls:** rare readings.
- **Teach and prove:** reading. Mastery: reads C1 words. Evidence profile K (Conventions).
- **Sources:** map row: § Kanji frequency plan [V computed]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `expressive-intonation`
- **Form:** surprise, irony, hesitation, emphasis tunes.
- **Use:** expressive speech.
- **Pitfalls:** flat delivery.
- **Teach and prove:** shadowing. Not scored. Mastery: matches contours. Evidence profile P (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `debate-and-persuasion`
- **Form:** argument frames, softened concessions.
- **Use:** persuading while preserving face.
- **Pitfalls:** confrontational style.
- **Teach and prove:** debate simulations. Mastery: persuasive turn with face-saving. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `explaining-cultural-references`
- **Form:** という意味で, 〜に由来する.
- **Use:** explaining references.
- **Pitfalls:** oversimplification.
- **Teach and prove:** explanation tasks. Mastery: explains a reference. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `idiomatic-fluency`
- **Form:** fillers, aizuchi, ellipsis together.
- **Use:** natural talk.
- **Pitfalls:** textbook rigidity.
- **Teach and prove:** free conversation. Mastery: profile O on two Talk scenes on different days (criteria: task, accuracy, register, interaction with fillers, aizuchi and ellipsis), pass ≥ 11/16 with no criterion below 2. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `irony-and-understatement`
- **Form:** polite surface with negative message (labels: さすが, 結構です).
- **Use:** reading irony.
- **Pitfalls:** literal reading.
- **Teach and prove:** inference items. Mastery: identifies irony. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `steering-a-discussion`
- **Form:** summarising and open-question frames.
- **Use:** guiding groups.
- **Pitfalls:** too direct.
- **Teach and prove:** facilitation tasks. Mastery: profile O on one Talk discussion scene where the learner must invite two views and summarise, on two days. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `storytelling-and-anecdote`
- **Form:** narrative non-past for vividness, quoted speech with って and っていう, timing pauses.
- **Use:** spoken storytelling.
- **Pitfalls:** monotone past tense.
- **Teach and prove:** anecdote tasks. Mastery: profile O on two 2-minute spoken anecdotes on different days (criteria: order, tense shifts, timing of the punchline, register). Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `synthesis-of-sources`
- **Form:** によれば, 一方で, 両者.
- **Use:** combining sources.
- **Pitfalls:** listing without synthesis.
- **Teach and prove:** synthesis writing. Mastery: combines two sources. Evidence profile O (Conventions). The feed cannot prove it (the task is a long written text): lesson path only, logged in Open questions, item 12.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `wordplay-and-humour`
- **Form:** dajare (homophone puns), ボケ and ツッコミ roles, なんでやねん-type tsukkomi lines recognised as fixed forms, telop jokes.
- **Use:** manzai and variety humour depend on homophones, pitch and timing.
- **Pitfalls:** missing homophone puns because the kanji differ; zh-Hans: reading the kanji and missing the sound pun.
- **Teach and prove:** clip-based explanation items (what is the pun?); recognition first, a dajare of one's own as an optional task. Mastery: explains two puns and the ボケ/ツッコミ roles in a clip. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `written-cohesion`
- **Form:** reference, ellipsis, connectors in long texts.
- **Use:** cohesive writing.
- **Pitfalls:** repetition of nouns.
- **Teach and prove:** long essays. Mastery: cohesive 800-character text. Evidence profile O (Conventions). The feed cannot prove it (the task is a long written text): lesson path only, logged in Open questions, item 12.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `register-switching`
- **Form:** plain, です/ます and keigo inside one conversation; labels for switch points (aside, emphasis, closing).
- **Use:** natives drop into plain style for asides and feelings and back to です/ます for the main line; teachers and bosses switch to signal warmth or distance.
- **Pitfalls:** unintended switches (all groups); learners who learnt casual speech first (heritage, anime) switch down too often.
- **Teach and prove:** analyse switches in real clips (why here?), then role-plays with a switch point scored by the grader's politeness tags. Mastery: explains three switches and performs one appropriately. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `online-tone-and-register`
- **Form:** forum and anonymous-board styles.
- **Use:** recognised and adapted.
- **Pitfalls:** adopting board slang.
- **Teach and prove:** recognition. Mastery: identifies style. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `strong-language-awareness`
- **Form:** labels お前, てめえ, くそ, ばか, あほ (Kansai), 死ね (recognised as the strongest), and rude verb forms (-やがる).
- **Use:** Japanese rudeness lives mostly in register, pronouns and verb forms rather than swear words; ばか and あほ differ in force between Tokyo and Kansai [I]. Recognition only.
- **Pitfalls:** en and es speakers look for a swear-word list and miss that plain お前 to a stranger is the insult; anime viewers reuse rough forms.
- **Teach and prove:** clip-based tone rating (how rude, to whom), never produced in tasks; content filter blocks production in free tasks. Mastery: ranks offensiveness of heard lines in agreement with the key. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `literary-and-journalistic-register`
- **Form:** editorial and fiction styles.
- **Use:** columns, novels.
- **Pitfalls:** reading speed.
- **Teach and prove:** reading. Mastery: reads a column. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `regional-dialect-recognition`
- **Form:** labels for markers: Hakata (-ばい, -たい, -と?), Hiroshima (-じゃけえ), Tōhoku (-べ, voicing of mid-word consonants), Okinawan Japanese (ウチナーヤマトグチ markers) [I].
- **Use:** film, drama and documentary speech; recognition only, framed as varieties with their own norms, never jokes.
- **Pitfalls:** stereotyping speakers; confusing Okinawan Japanese with the Ryukyuan languages.
- **Teach and prove:** clip listening with region identification and gist items. Mastery: identifies region and gist for four varieties. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: Dialect descriptions [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `script-historical-orthography`
- **Form:** ゐ, ゑ, けふ-type spellings, 國-type old forms. Added 9 Dec 2026.
- **Use:** pre-1946 texts (historical kana usage was replaced by the 1946 現代かなづかい notice and old character forms by the 1946 当用漢字表 and the 1949 当用漢字字体表 [I]), signs, brands; recognition only. Not script-track material despite its `script-` id: excluded from script cards and the A1 gate (Open questions, item 11).
- **Pitfalls:** reading letters literally.
- **Teach and prove:** recognition of real Aozora Bunko texts. Mastery: reads short old-style passages with support. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: 現代かなづかい (1946 Cabinet notice), revised as 現代仮名遣い (1986); 当用漢字字体表 (1949) for character forms [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## C2

### `classical-japanese-recognition`
- **Form:** labels なり, けり, べし, ず, む, ぬ, たり, the attributive and conclusive forms, historical kana in cited texts.
- **Use:** proverbs, haiku and tanka, song lyrics, school songs, ceremonies and set phrases; recognition only (exemption needed, map grading note 1).
- **Pitfalls:** reading classical forms as modern ones (ぬ as negative vs perfective); zh-Hans: reading kanbun-style lines as Chinese.
- **Teach and prove:** gloss-matching on cited public-domain texts (Aozora Bunko, classical anthologies) with a modern paraphrase given; never produced. Mastery: glosses the five commonest endings in cited lines. Evidence profile R (Conventions). Recognition only; as a grammar concept it needs the recognition-only exemption (Open questions, item 1).
- **Sources:** map row: Classical grammar references [I]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `connotation-and-nuance`
- **Form:** synonym sets with connotation.
- **Use:** nuance.
- **Pitfalls:** neutral choices.
- **Teach and prove:** choice items. Mastery: 8 of 10 choice items between synonym pairs by connotation, and a one-line explanation of 2 pairs judged by the LLM rubric. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `rare-and-literary-lexicon`
- **Form:** rare and literary lemmas (rank 10,001+).
- **Use:** literature.
- **Pitfalls:** unknown readings.
- **Teach and prove:** reading. Mastery: reads literary text. Evidence profile V (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `kanji-set-c2`
- **Form:** rest of Jōyō plus common non-Jōyō.
- **Use:** full reading.
- **Pitfalls:** name readings.
- **Teach and prove:** reading. Mastery: reads Jōyō fully. Evidence profile K (Conventions).
- **Sources:** map row: Jōyō kanji table (2010) [V]; this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `prosody-for-precision`
- **Form:** pitch and phrasing for disambiguation.
- **Use:** precise speech.
- **Pitfalls:** ambiguous phrasing.
- **Teach and prove:** shadowing. Not scored. Mastery: disambiguates by prosody. Evidence profile P (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `regional-accents`
- **Form:** fast regional speech.
- **Use:** recognition only.
- **Pitfalls:** misunderstanding.
- **Teach and prove:** clip listening. Mastery: follows regional speech. Evidence profile R (Conventions). Recognition only.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `allusion-and-wordplay`
- **Form:** allusions and layered wordplay.
- **Use:** high-level humour.
- **Pitfalls:** missing allusions.
- **Teach and prove:** explanation tasks. Mastery: explains an allusion. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `building-consensus`
- **Form:** frames by label: preliminary sounding-out (根回し), ご相談なのですが, ご意見を伺う, deferred decisions (持ち帰る, 検討します).
- **Use:** agreement prepared before the meeting so that no one loses face; the meeting confirms.
- **Pitfalls:** en, es, fr, pt-BR: pushing for a vote in the meeting; reading 持ち帰る as a refusal or a delay rather than procedure.
- **Teach and prove:** multi-step simulation (one-to-one sounding, then meeting) graded for sequence and face-saving. Mastery: completes the sequence without a direct confrontation. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `explaining-how-a-text-works`
- **Form:** slant and framing analysis terms.
- **Use:** media literacy.
- **Pitfalls:** content only.
- **Teach and prove:** analysis tasks. Mastery: explains framing. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `fine-modification`
- **Form:** fine hedges and endings.
- **Use:** precise attitude.
- **Pitfalls:** blunt.
- **Teach and prove:** rewrite tasks. Mastery: 4 of 5 rewrite items (shift the certainty or attitude of a statement by endings and hedges) judged by the C2 rubric (profile O), on 2 days. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `genre-conventions`
- **Form:** seasonal openings (時候の挨拶), 拝啓 and 敬具, condolence taboo words (重ね言葉 avoided), speech openings and closings, column structure.
- **Use:** fixed genre rules that natives notice when broken.
- **Pitfalls:** repeated words in condolences; wrong season greeting; 拝啓 without 敬具.
- **Teach and prove:** template completion and error spotting; production in letter tasks. Mastery: a letter with correct seasonal opening and closing pair. Evidence profile O (Conventions). The feed cannot prove it (the task is a long written text): lesson path only, logged in Open questions, item 12.
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `managing-online-friction`
- **Form:** de-escalation frames.
- **Use:** calming threads.
- **Pitfalls:** escalating.
- **Teach and prove:** simulation. Mastery: profile O on two simulated heated threads on different days: the reply keeps face, acknowledges, and moves on (rubric criteria named in the task). Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `self-repair-and-restructuring`
- **Form:** restart frames (いや, というか).
- **Use:** repair.
- **Pitfalls:** abandoning sentences.
- **Teach and prove:** spontaneous speech. Mastery: profile O on two Talk scenes with a planted long-sentence trap: the learner restarts or restructures and the final utterance is grammatical (LLM check on the transcript). Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `social-meaning-of-variation`
- **Form:** dialect, politeness and first-person choices.
- **Use:** social meaning.
- **Pitfalls:** stereotypes.
- **Teach and prove:** analysis tasks. Mastery: explains choices. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `institutional-and-diplomatic-register`
- **Form:** official statements, ceremonies.
- **Use:** institutional Japanese.
- **Pitfalls:** register gaps.
- **Teach and prove:** reading and drafting with templates. Mastery: drafts formal statement. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

### `cross-cultural-mediation`
- **Form:** mediation frames: explaining hierarchy, indirectness, silence and apology norms to each side.
- **Use:** between Japanese and other cultures in work and travel; e.g. why すみません is not an admission of fault, why silence is not refusal.
- **Pitfalls:** one-sided framing; essentialising "Japanese culture".
- **Teach and prove:** three-party mediation tasks with a cultural misunderstanding to resolve. Mastery: both parties' views stated fairly and the misunderstanding resolved. Evidence profile O (Conventions).
- **Sources:** map row: CEFR (shared id); this entry: the author's and resolver's knowledge [I] unless a tag in it says otherwise (session 8, 9 Dec 2026)

## Open questions and owner decisions

Kept from the interim notes, numbered as before (entries cite them by number). At the migration every
item still needing a decision became an `owner` row in the disagreement log of
`docs/curriculum/reviews/ja.md` and a judgement call in the map (calls 13–24).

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
   in the entries, especially the keigo forms, the counter sound changes and the Kansai forms.
9. **Gendered speech framing** in `first-person-and-speech-styles` and `casual-sentence-particles`
   (map judgement call 10). Neither AI reviewer raised a problem with the "choices, not rules"
   framing; it stays open because no Japanese speaker has read it.
10. **Frequency-source deviation (resolver, review B5).** The owner confirms wordfreq as the
    interim server-side bootstrap (`frequency/ja.md`, Sources) against `vocabulary-frequency-plan.md` §1.3 item 6, and
    that no wordfreq-derived table ships in the app (`frequency/ja.md`, Licence obligations).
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

## Sources (notes)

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
