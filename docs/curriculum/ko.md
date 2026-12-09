# Korean (ko): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Korean needs: the script,
particles, verb endings, the speech levels and honorifics, and the sound changes between
spelling and speech. It is not a translation of the French map. Claude drafted it from
reference grammars, the National Institute of the Korean Language (NIKL) materials named
below and general knowledge. No native speaker or Korean-language teacher has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P, V, R, S) and Korean's own grammar; the full
check and per-concept notes are in `docs/curriculum/notes/ko.md`. AI only: no native speaker
reviewed this. No id was renamed or removed. **31 concepts added** (219 → 250):
- A1 grammar: `personal-pronouns-ko`, `polite-yo-on-fragments`.
- A2 grammar: `conjecture-and-intent-gess`, `indefinites-and-negative-polarity`,
  `equality-mankeum-cheoreom`, `counters-ordinals-and-quantifiers`,
  `directional-compound-verbs`, `duration-dongan-eunji`, `alternatives-geona-ina`,
  `know-how-eul-jul-alda`, `adverbs-ge-and-hi`, `preference-eullaeyo`, `plural-deul`.
- A2 vocabulary: `holidays-and-customs-vocab`.
- B1 grammar: `resultative-a-itda`, `reflexive-jagi-jasin`, `completive-a-beorida`,
  `past-perfect-asseot`, `preparatory-a-nota-duda`, `purpose-dorok-and-ge`, `transfer-daga`,
  `embedded-question-neunji`, `belief-neun-jul-alda`, `soft-questions-nayo-eunga`,
  `humble-object-honorifics`.
- B1 vocabulary: `mimetic-words`.
- B2 grammar: `counterfactual-and-hypothetical`, `worry-eulkka-bwa`,
  `aspectual-auxiliaries-b2`, `scrambling-afterthought-and-clefts`,
  `ellipsis-and-zero-reference`.
- **Re-described:** `permission-and-prohibition` now also covers not having to
  (안 -아/어도 되다). **Re-levelled:** none. All new rows are [I] and *(judgement)* for level.

**Resolver pass (9 Dec 2026, session 8).** Two independent AI reviews and the resolution are in
`docs/curriculum/reviews/ko.md`. AI only: no native speaker checked any of it. No id was renamed
or removed. **13 concepts added** (250 → 263):
- A2 grammar: `reason-gi-ttaemune`, `just-need-to-eumyeon-doeda`.
- B1 grammar: `purpose-gi-wihae`, `resolve-aya-getda`, `tendency-eun-pyeonida`.
- B2 grammar: `near-miss-and-pretence`, `worth-eul-manhada`, `while-at-it-neun-gime`,
  `additive-and-contrastive-neun-de-daga-banmyeon`, `assumption-eul-tenikka`.
- C1 grammar: `inevitability-gi-maryeonida`, `extreme-degree-eul-jigyeongida`.
- C2 grammar: `written-concessives-eundeul-geonman`.
- **Re-levelled C1 → B2:** `nuanced-connectives-c1` (the id keeps its old suffix) and
  `exclamatory-and-rhetorical-endings`: standard intermediate material (ISC 3–4 [I]).
- **Re-described:** `reported-speech` (full quotative paradigm), `palatalisation-and-n-insertion`
  (morpheme-boundary condition), `tensification` and `sino-korean-roots` (사이시옷, 두음법칙),
  `script-basic-consonants` (ㅍ is not ㅂ plus a stroke), `literary-grammar-recognition`
  (하오체, 하게체, 해라체 imperative), `hapnida-set-phrases` (어서 오십시오),
  `seoul-colloquial-sound-shifts`, `speech-levels-overview`, `personal-pronouns-ko`.
- **Prerequisites:** `hapnida-style` no longer waits for `nasalisation-assimilation`, and
  `irony-and-understatement` no longer waits for `expressive-intonation` (counted concepts must
  not wait on pronunciation concepts that cannot be proved yet); added `plain-written-style` to
  `reported-speech`, `object-particle-eul-reul` and `polite-haeyo-present` to
  `likes-and-dislikes`, `suggestions-eulkkayo-eupsida` to `worry-eulkka-bwa`, and
  `reason-gi-ttaemune` to `cause-and-consequence`.
- **Example-forms clean-up:** every cell that held a clause with its own arguments or a
  question-and-answer pair now holds endings, particles or single citation forms.
- **Source labels:** seven B1 rows are now "ISC level 2 [I]; placed at B1 to limit A2 size".
- `cando.c2.grammar` added to `fine-modification` and `self-repair-and-restructuring`.

**Migration to the shared standard (9 Dec 2026, session 8).** The language now follows
`docs/languages/STANDARD.md`: this map gained the `## Completeness checklist` (coverage block)
before the implementation list; the teaching notes were rewritten to the standard entry format
(`notes/ko.md`); the pronunciation notes moved to `phonology/ko.md` and the frequency plan to
`frequency/ko.md` (with FrequencyWords as the primary and the NIKL list as the companion, judgement
call 22); the reviews were rewritten to the standard tables (`reviews/ko.md`). No concept was
added, renamed, removed or re-levelled. The former open items became owner decisions: judgement
calls 11–23.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label; Korean is in the first non-Latin group, with Russian
(`redesign-pass3-notes.md`, "Non-Latin languages added"). The speech stack and the engine
work Korean needs are in `docs/languages/ko.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources;
  "[V, secondary]" means checked through a secondary summary, not the primary text.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Korean example form in this file is [I]** and needs verification. Forms are labels
  only: endings, particles, morphemes, single inflected or periphrastic citation forms (갈
  거예요, 할 수 있어요), numeral-plus-counter labels (세 명) and fixed formulae (안녕하세요). In
  line with `can-do.md` §3 no cell holds a clause with its own arguments or a question-and-answer
  pair; the resolver replaced the ones that did on 9 December 2026.

---

## Dialect, orthography and the speech-level decision

**Variety taught: Standard Korean as spoken in Seoul** (표준어, defined by the 1988 standard
language rules as the educated modern speech of Seoul [I]). This is the speech of national
TV news, most dramas and variety shows and most YouTube creators [I]. Okiri teaches the
spoken Seoul forms natives actually produce where they differ from the written standard:
- the ㅐ/ㅔ merger (spelled apart, said alike) (`korean-vowel-contrasts`);
- dropped particles in casual speech (`particle-dropping-in-speech`);
- the spoken contractions 뭐, 이거, 거, 근데, 그럼, -대요, -래요 (`reported-speech`);
- -아/어야 돼요 alongside -아/어야 해요 for must, the 돼요 form more casual and more frequent in
  speech (`obligation-aya-hada`).

**Accepted for recognition, not taught for production:**
- **Regional dialects** (Gyeongsang, Jeolla, Chungcheong; Jeju for subtitled clips only):
  recognition from C1 (`regional-dialect-recognition`, `regional-accents`). In listening they
  appear in feed clips from B2 without penalty.
- **The northern standard** (문화어): recognition only at C2 (`northern-standard-recognition`),
  framed as a variety with its own norms, never as an error or a joke.
- **Literary and older grammar** (historical dramas, classic fiction): recognition only
  (`literary-grammar-recognition`).

**Orthography.** Hangul in the 1988 orthography (한글 맞춤법) as maintained by NIKL, with the
NIKL standard dictionary (stdict.korean.go.kr; reachable on 8 December [V: reachable only]; its
status as the spelling reference is [I]) as the spelling reference.
- **Spacing** (띄어쓰기) follows the rules, but the grader never fails an answer for spacing;
  spacing errors are shown as spelling notes, because natives make them constantly [I].
- **Loanwords** follow the loanword orthography (외래어 표기법) in Okiri's own text; common
  non-standard spellings natives use (for example in shop signs) are accepted in answers.
- **Chinese characters (Hanja)** are not taught; the few single characters in news headlines
  are recognised at C1 (`hanja-in-headlines-recognition`). Sino-Korean *roots* are taught in
  Hangul from B1 (`sino-korean-roots`).
- **Romanisation:** the Revised Romanization of Korean (2000) is the only romanisation shown,
  and only in the script track (§ Script track) [I].

**Speech levels are taught explicitly** (owner default, `redesign-pass3-notes.md`):
1. **A1:** the learner produces the polite **haeyo** style (해요체) by default, uses **hapnida**
   (합니다체) phrases as fixed chunks, and meets the whole system as a map
   (`speech-levels-overview`).
2. **A2:** honorific -(으)시- and honorific words; the hapnida style as grammar; **banmal**
   (반말) recognised in dramas and songs (`banmal-recognition`).
3. **B1:** banmal produced, with the social rule that you wait to be invited
   (`banmal-production`); the plain written style read (`plain-written-style`).
4. **B2–C2:** workplace honorifics, news style, switching levels for effect
   (`register-switching`) and the social meaning of each choice.

Every generated sentence carries a speech-level tag, so the grader, Kiri and the feed know
which level a line is in (`docs/languages/ko.md` §E).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).
**Heritage learners** (Korean Americans and other diaspora) often understand banmal family
speech well but lack hapnida, honorifics outside the family, reading and spelling. They should
place in through a level check rather than start at A1, with the script track offered as a
fast refresher (judgement call 7).

**Reference descriptions.** There is no CEFR reference description for Korean that I know of
[I]. The ordering rests on:
- **ISC:** NIKL, *International Standard Curriculum for Korean* (국제 통용 한국어 표준
  교육과정), developed from the 2010-2011 model study through four research stages, a 2016 revision and a 2017
  application study, with six levels grouped as beginner (1–2), intermediate (3–4) and advanced
  (5–6) plus an open-ended "6+" level with no stated targets (an earlier seven-level design was
  converted to six to match TOPIK) [V NIKL 새국어생활 2018 no. 2 (Kim Jungseop), korean.go.kr/nkview/nklife/2018_2/28_0202.pdf, read 2026-12-09]. The article states no CEFR equivalence per level. Its
  inventories were **not** read in this pass; every "ISC level n" in the Source column is my
  placement from knowledge of the curriculum and of TOPIK-aligned textbooks [I]. I map ISC
  level 1 to A1, 2 to A2, 3 to B1, 4 to B2 and 5–6 to C1–C2 *(judgement)*.
- **NIKL 2003 learner vocabulary list** (한국어 학습용 어휘 목록): 5,965 words in three grades
  (A 982, B 2,111, C 2,872), ranked by the 2002 *Survey of the frequency of modern Korean*,
  free to reuse with attribution under the Korea Open Government Licence type 1 [V NIKL list page, korean.go.kr/front_eng/down/down_02V.do?etc_seq=70, read 2026-12-09; KOGL type 1: commercial use and derivatives allowed with attribution, kogl.or.kr/info/licenseType1.do, read 2026-12-09].
- **Sohn 1999:** Sohn, H.-M., *The Korean Language*, Cambridge University Press [I].
- **Yeon & Brown:** Yeon, J. & Brown, L., *Korean: A Comprehensive Grammar*, Routledge [I].
- **Standard pronunciation rules** (표준 발음법, part 2 of the 1988 standard language rules) and
  the **Hangeul orthography** (한글 맞춤법, 1988) [I].
- **Jun 1993/2005:** Jun, S.-A., on the intonational phonology of Seoul Korean [I].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`); the script track's gate
is separate (see the A1 section).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 27 | 37 | 29 | 22 | 2 | 2 | 119 |
| Vocabulary | 16 | 10 | 7 | 6 | 6 | 2 | 47 |
| Pronunciation | 17 | 5 | 2 | 1 | 1 | 2 | 28 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 3 | 3 | 3 | 5 | 4 | 22 |
| **All concepts** | 69 | 60 | 52 | 42 | 23 | 17 | 263 |
| **Counted for level-up** (excluding pronunciation, D8) | 52 | 55 | 50 | 41 | 22 | 15 | 235 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads Hangul without romanisation; introduces self, orders, asks prices and talks about plans in haeyo, with help | Uses honorifics for others, the main connectives and the sound changes; understands banmal in dramas | Independent on familiar topics; reported speech, -는데 and the spoken endings; speaks banmal with friends | Follows news and dramas, argues in hapnida and haeyo, handles workplace honorifics | Fluent: variety-show humour, comment culture, register switching, dialects recognised | Understands virtually everything, including dialects and literary Korean; mediates across hierarchy and cultures |
| **Receptive vocabulary target, cumulative words (planning numbers)** | ~1,000 | ~2,000 | ~3,500 | ~6,000 | ~9,000+ | ~12,000+ |
| **Feed media the learner can follow** | Kids' songs and cartoons (Pinkfong, Pororo), learner channels, food and travel clips with strong visuals, all with Hangul captions | Slow vlogs, cooking, simple interviews, K-pop lyrics with the two-line limit | Variety shows with captions, easy news, dramas with Korean subtitles, podcasts for learners | TV news, dramas, talk shows, most YouTube creators | Fast comedy sketches, live streams, rap, regional film dialogue | Anything: debates, historical dramas, literature readings, wordplay-heavy comedy |

**Total:** 263 concepts (219 before the session 8 revision, 250 after the author pass, 263
after the resolver pass). A1 (69) is the largest level because it carries the script track: 12
`script-` concepts plus `alphabet-and-spelling-aloud`. Without the script track A1 has 56
concepts, in line with es (55) and de (55). A2 (60) is the largest level without a script track:
ISC level 2 carries most of the core endings and particles *(judgement; see judgement call 2)*.

**Why the vocabulary targets differ from French above A2.** Korean counts below are of
dictionary words (stems), and a large share of B2+ vocabulary is Sino-Korean that is learnt
faster once roots are known (`sino-korean-roots`). The figures are planning numbers, not
research findings; see § Vocabulary targets.

Korean is agglutinative: a single spoken word (어절) combines a stem with particles or a chain
of endings. Tap-to-learn and the frequency list therefore work on morphemes from a Korean
analyser, never on space-separated words (`docs/languages/ko.md` §E).

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** the convenience store, a café, the subway and transit card, a delivery
app; prices in won (with 만 as the ten-thousand unit); addressing staff with 저기요 and older
people with kinship terms.

**The script track** is the first part of A1: twelve `script-` concepts plus
`alphabet-and-spelling-aloud`, described under § Script track below. It is sound first:
every letter is heard before it is seen, and every word in the track is a real high-frequency
word.

- Grammar (27): `sov-verb-final`, `copula-ieyo-yeyo`, `topic-particle-eun-neun`, `subject-particle-i-ga`, `object-particle-eul-reul`, `particle-dropping-in-speech`, `predicate-stem-and-dictionary-form`, `polite-haeyo-present`, `past-tense-ass-eoss`, `future-eul-geoyeyo`, `negation-an-mot`, `existence-itda-eopda`, `location-particle-e`, `action-place-eseo`, `particles-do-man`, `particles-hago-rang-wa`, `possessive-ui-and-je`, `demonstratives-i-geu-jeo`, `question-words-ko`, `want-to-go-sipda`, `can-eul-su-itda`, `please-juseyo-and-seyo`, `connective-go-and`, `counters-and-native-numbers`, `adjectives-before-nouns`, `personal-pronouns-ko`, `polite-yo-on-fragments`.
- Vocabulary (16): `everyday-vocab`, `two-number-systems`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (17): `script-hangul-blocks`, `script-basic-vowels`, `script-basic-consonants`, `script-tense-consonants`, `script-compound-vowels`, `script-batchim-basics`, `script-linking-resyllabification`, `script-confusable-letters`, `script-sound-change-preview`, `script-handwriting-strokes`, `script-keyboard-input`, `script-reading-fluency`, `alphabet-and-spelling-aloud`, `three-way-stop-contrast`, `korean-vowel-contrasts`, `liquid-l-and-flap`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `speech-levels-overview`, `hapnida-set-phrases`, `address-terms-and-titles`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `sov-verb-final` | grammar | The verb or adjective comes last; other phrases come before it in a flexible order marked by particles; subjects and objects are often left out when clear | — (order label: S–O–V) | — | Yeon & Brown ch. 1 [I]; ISC level 1 [I] |
| `copula-ieyo-yeyo` | grammar | The polite copula after a noun (이에요 after a consonant, 예요 after a vowel), its negative 아니에요, and 입니다 in fixed formal phrases | 학생이에요, 의사예요 [I] | `sov-verb-final` | ISC level 1 [I]; Yeon & Brown [I] |
| `topic-particle-eun-neun` | grammar | Marks what the sentence is about and sets up a contrast; 은 after a consonant, 는 after a vowel; the A1 use is introducing yourself and changing topic | 저는 [I] | `sov-verb-final` | ISC level 1 [I] |
| `subject-particle-i-ga` | grammar | Marks the subject, especially new information and the subject of 있다, 없다 and adjectives; the irregular forms 제가, 내가, 누가 | 제가, 뭐가 [I] | `topic-particle-eun-neun` | ISC level 1 [I]; Sohn 1999 [I] |
| `object-particle-eul-reul` | grammar | Marks the direct object; often dropped in casual speech | 커피를 [I] | `sov-verb-final` | ISC level 1 [I] |
| `particle-dropping-in-speech` | grammar | Natives drop subject and object particles constantly in casual speech; learners hear it from day one and may do it in casual tasks; the grader never marks it wrong there | — | `subject-particle-i-ga`, `object-particle-eul-reul` | Spoken-corpus frequency (judgement) [I] |
| `predicate-stem-and-dictionary-form` | grammar | Every verb and adjective has a stem plus an ending; the dictionary form ends in -다; Korean adjectives conjugate like verbs, with no separate be | 먹다 → 먹-, 좋다 → 좋- [I] | `sov-verb-final` | Yeon & Brown [I] |
| `polite-haeyo-present` | grammar | The everyday polite ending -아요, -어요 or 해요 chosen by the stem's last vowel, with the vowel contractions natives always make | 가요, 먹어요, 마셔요, 해요 [I] | `predicate-stem-and-dictionary-form` | ISC level 1 [I]; Yeon & Brown [I] |
| `past-tense-ass-eoss` | grammar | The past marker chosen by vowel harmony, with the same contractions as the present; enough to post what you did | 갔어요, 먹었어요, 했어요 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `future-eul-geoyeyo` | grammar | The everyday way to talk about plans and the future, said with a tense sound after the ㄹ | 갈 거예요 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `negation-an-mot` | grammar | 안 before the verb for not, 못 for cannot; with 하다 verbs it goes before 하다 | 안 가요, 못 해요, 공부 안 해요 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `existence-itda-eopda` | grammar | 있다 and 없다 for existence, location and possession, the commonest verbs in A1 exchanges | 있어요, 없어요 [I] | `subject-particle-i-ga`, `polite-haeyo-present` | ISC level 1 [I] |
| `location-particle-e` | grammar | 에 for where something is, where you are going and when something happens | 집에, 세 시에 [I] | `existence-itda-eopda` | ISC level 1 [I] |
| `action-place-eseo` | grammar | 에서 for the place of an action and for from a place; the 에 against 에서 choice | 카페에서 [I] | `location-particle-e` | ISC level 1 [I] |
| `particles-do-man` | grammar | 도 replaces the subject or object particle for also; 만 for only | 저도, 이것만 [I] | `topic-particle-eun-neun` | ISC level 1 [I] |
| `particles-hago-rang-wa` | grammar | Joining nouns and saying with whom: 하고 and (이)랑 in speech, 와/과 in writing and news (recognised at A1) | 엄마하고, 친구랑 [I] | `sov-verb-final` | ISC level 1 [I] |
| `possessive-ui-and-je` | grammar | The possessive 의 (said 에 and often dropped in speech), and the short forms 제 (my, polite) and 내 (my, casual) | 의, 제, 내 [I] | `sov-verb-final` | ISC level 1 [I] |
| `demonstratives-i-geu-jeo` | grammar | The three-way 이, 그, 저 before nouns, with 것 in the spoken forms 이거, 그거, 저거, and the place words 여기, 거기, 저기 | 이거, 저기 [I] | `sov-verb-final` | ISC level 1 [I] |
| `question-words-ko` | grammar | 뭐 (spoken for 무엇), 누구, 어디, 언제, 왜, 어떻게, 몇, 얼마, staying in place rather than moving to the front | 어디, 얼마 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `want-to-go-sipda` | grammar | Saying what you want to do; -고 싶어 하다 for what someone else wants | 먹고 싶어요 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `can-eul-su-itda` | grammar | Ability and possibility with a fixed frame; 못 is the shorter everyday alternative | 할 수 있어요 [I] | `existence-itda-eopda` | ISC level 1-2 [I] |
| `please-juseyo-and-seyo` | grammar | 주세요 after a noun to ask for something, and the polite command -(으)세요 learnt as a chunk for please do; honorific -시- as a system waits for A2 | 주세요, 앉으세요 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `connective-go-and` | grammar | Joining two clauses with -고 for and or and then | -고, 먹고 [I] | `polite-haeyo-present` | ISC level 1 [I] |
| `counters-and-native-numbers` | grammar | Native numbers with counters for things, people, age, hours and cups (개, 명, 살, 시, 잔, 병), with the shortened forms 한, 두, 세, 네, 스무 | 두 잔, 세 명 [I] | `two-number-systems` | ISC level 1 [I] |
| `adjectives-before-nouns` | grammar | An adjective before a noun takes -(으)ㄴ (있다 and 없다 words take -는); full relative clauses with verbs wait for A2 | 좋은, 맛있는 [I] | `predicate-stem-and-dictionary-form` | ISC level 1-2 [I] |
| `personal-pronouns-ko` | grammar | The humble 저 and 저희 against plain 나 and 우리, the forms 제가 and 내가 before 가, 우리 for my with family, home and country, and why you and he or she are mostly replaced by names and titles; 저 forms produced at A1, 나 forms recognised until banmal is produced at B1 | 저, 나, 우리, 저희 [I] | `sov-verb-final` | ISC level 1 [I]; Sohn 1999 [I] |
| `polite-yo-on-fragments` | grammar | The polite particle 요 added to a noun, adverb or particle phrase in short answers and follow-up questions, which keeps a fragment polite | -요 [I] | `polite-haeyo-present` | Yeon & Brown [I]; spoken frequency (judgement) |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, from the spoken frequency list | — | — | CEFR; frequency list (§ Vocabulary targets) |
| `two-number-systems` | vocabulary | Native Korean numbers (to 99) for counting things, age and hours; Sino-Korean numbers for money, dates, minutes, phone numbers and floors | 하나, 둘 / 일, 이 [I] | — | ISC level 1 [I] |
| `numbers-time` | vocabulary | Prices in won with 만 as the ten-thousand unit, dates, and telling the time with native hours and Sino-Korean minutes | 만 원, 세 시, 삼십 분 [I] | `two-number-systems` | ISC level 1 [I] |
| `family-vocab` | vocabulary | Family words, which differ by the speaker's gender for older siblings, and the honorific forms for others' families met at A2 | 엄마, 아빠, 언니, 오빠, 누나, 형 [I] | — | ISC level 1 [I] |
| `food-drink-vocab` | vocabulary | Common dishes, drinks and meals, and restaurant words | 밥, 김치, 물 [I] | — | ISC level 1 [I] |
| `home-vocab` | vocabulary | Rooms, furniture and everyday objects, including floor heating and shoes-off customs | 방, 집 [I] | — | ISC level 1 [I] |
| `colors-vocab` | vocabulary | Colour words as adjectives and as nouns with 색 | 빨간색 [I] | `adjectives-before-nouns` | ISC level 1 [I] |
| `body-vocab` | vocabulary | Body parts, and saying where something hurts | 머리, 배 [I] | — | ISC level 1 [I] |
| `clothing-vocab` | vocabulary | Clothes and the different verbs for putting on by body part (입다, 신다, 쓰다) | 입다, 신다 [I] | — | ISC level 1 [I] |
| `weather-vocab` | vocabulary | Weather, seasons and temperature words | 덥다, 춥다 [I] | — | ISC level 1 [I] |
| `places-town-vocab` | vocabulary | Shops, the convenience store, the subway, the bus stop, the hospital and their signs | 편의점, 지하철역 [I] | — | ISC level 1 [I] |
| `directions-vocab` | vocabulary | Left, right, front, behind, next to and straight on with position nouns and 에 | 앞, 옆, 오른쪽 [I] | `places-town-vocab`, `location-particle-e` | ISC level 1 [I] |
| `jobs-vocab` | vocabulary | Common jobs, and the habit of addressing people by job title | 회사원, 선생님 [I] | — | ISC level 1 [I] |
| `days-months-seasons` | vocabulary | Days of the week, months as Sino-Korean numbers plus 월 (with the irregular 유월 and 시월), and year-month-day order | 월요일, 유월 [I] | `numbers-time` | ISC level 1 [I] |
| `common-adjectives` | vocabulary | Frequent descriptive verbs and their opposites | 좋다, 많다, 크다 [I] | `polite-haeyo-present` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, including the 하다 family that turns nouns into verbs | 가다, 하다, 공부하다 [I] | `polite-haeyo-present` | CEFR; frequency list |
| `script-hangul-blocks` | pronunciation | Hangul is an alphabet of 24 basic letters written in syllable blocks: an initial consonant, a vowel and sometimes a final; a block reads left to right, then top to bottom; a silent ieung fills an empty initial slot | 한 = ㅎ + ㅏ + ㄴ [I] | — | Hangeul orthography (한글 맞춤법) [I]; Sohn 1999 [I] |
| `script-basic-vowels` | pronunciation | The six simple vowels and their y-glide partners; tall vowels sit to the right of the initial, flat vowels sit under it; taught sound first, with the stroke that marks the y-glide | ㅏ ㅓ ㅗ ㅜ ㅡ ㅣ; ㅑ ㅕ ㅛ ㅠ [I] | `script-hangul-blocks` | Hangeul orthography [I] |
| `script-basic-consonants` | pronunciation | The basic consonants taught by shape family and frequency (ㄱ ㄴ ㅇ ㄹ ㅅ ㄷ ㅈ ㅁ ㅂ ㅎ first, then ㅋ ㅌ ㅍ ㅊ); ㅋ, ㅌ and ㅊ add a stroke to ㄱ, ㄷ and ㅈ for aspiration, and ㅍ is a related shape learnt on its own; ㅇ is silent as an initial and ng as a final | ㄱ→ㅋ, ㄷ→ㅌ, ㅈ→ㅊ; ㅂ/ㅍ [I] | `script-hangul-blocks` | Hangeul orthography [I]; letter frequency (judgement) |
| `script-tense-consonants` | pronunciation | The doubled letters for the tense series, read as one tense sound, not two; recognised in blocks next to their plain and aspirated partners | ㄲ ㄸ ㅃ ㅆ ㅉ [I] | `script-basic-consonants` | Hangeul orthography [I] |
| `script-compound-vowels` | pronunciation | The eleven compound vowels: ㅐ and ㅔ (said alike in Seoul speech), ㅒ ㅖ, the w-vowels and ㅢ, whose sound depends on position; ㅙ ㅚ ㅞ said alike | ㅐ ㅔ ㅘ ㅝ ㅟ ㅢ [I] | `script-basic-vowels` | Standard pronunciation rules (표준 발음법) [I] |
| `script-batchim-basics` | pronunciation | A final consonant is written under or after the vowel, and every final is said as one of seven sounds, so several letters sound alike at the end of a syllable | 옷, 낮, 꽃 all end in [t̚] [I] | `script-basic-consonants` | Standard pronunciation rules ch. 4 [I] |
| `script-linking-resyllabification` | pronunciation | When a syllable ending in a consonant is followed by one starting with silent ㅇ, the final is said at the start of the next syllable; the first rule of reading aloud | 한국어 [한구거] [I] | `script-batchim-basics` | Standard pronunciation rules ch. 5 [I] |
| `script-confusable-letters` | pronunciation | Minimal-pair reading and listening for the confusable sets: ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, the plain, aspirated and tense triplets, ㅇ/ㅎ and ㄹ/ㄷ in handwriting | 달/탈/딸 [I] | `script-basic-vowels`, `script-tense-consonants`, `script-compound-vowels` | Confusability sets (judgement) |
| `script-sound-change-preview` | pronunciation | The few sound changes a beginner meets in every sentence, previewed for recognition: the nasalised polite ending and h weakening; the full rules come at A2 | 합니다 [함니다] [I] | `script-linking-resyllabification` | Standard pronunciation rules ch. 6 [I] |
| `script-handwriting-strokes` | pronunciation | Strokes go top to bottom and left to right; ㅇ is one stroke from the top; letters shrink to fit a square block; practised by finger tracing over the letter and then the block | 가 vs 강 proportions [I] | `script-basic-vowels`, `script-basic-consonants` | Stroke order references (brief §E) [I] |
| `script-keyboard-input` | pronunciation | The standard two-set keyboard: consonants on the left, vowels on the right, Shift for doubled letters; the phone assembles blocks automatically; the ten-key layout recognised | ㅎ+ㅏ+ㄴ → 한 [I] | `script-basic-vowels`, `script-basic-consonants` | iOS Korean keyboards [I] |
| `script-reading-fluency` | pronunciation | Decoding whole words, signs, menus and captions at speed with no romanisation; the checkpoint where reading aids switch off by default | — | `script-linking-resyllabification`, `script-confusable-letters`, `script-sound-change-preview` | Okiri script gate (judgement) |
| `alphabet-and-spelling-aloud` | pronunciation | The names of the consonant letters, spelling a name block by block, and writing foreign names in Hangul as natives do | 기역, 니은, 디귿 [I] | `script-basic-consonants`, `script-basic-vowels` | Hangeul orthography ch. 1 [I]; loanword orthography [I] |
| `three-way-stop-contrast` | pronunciation | The three-way contrast in stops and affricates; in Seoul speech pitch on the following vowel helps separate plain from aspirated and tense; scored at the pronunciation card | 불/풀/뿔 [I] | `script-tense-consonants` | Sohn 1999 ch. 7 [I] |
| `korean-vowel-contrasts` | pronunciation | ㅓ against ㅗ, ㅡ against ㅜ, and the ㅐ and ㅔ merger in Seoul speech (spelled apart, said alike) | 어/오, 으/우 [I] | `script-basic-vowels`, `script-compound-vowels` | Sohn 1999 ch. 7 [I] |
| `liquid-l-and-flap` | pronunciation | One letter, two sounds: a flap between vowels and at the start of a syllable, a clear l at the end of a syllable and when doubled | 다리 vs 달 [I] | `script-batchim-basics` | Standard pronunciation rules [I] |
| `question-intonation` | pronunciation | In the polite haeyo style a statement and a yes/no question have the same form; a final rise makes the question, a fall the statement | 가요? / 가요. [I] | `polite-haeyo-present` | Sohn 1999 [I] |
| `introducing-yourself` | phrasing | Name, nationality, job and age (asked early in Korea to set speech levels), with the set phrases for nice to meet you | — | `copula-ieyo-yeyo`, `topic-particle-eun-neun`, `greetings-politeness` | CEFR (shared id); ISC level 1 [I] |
| `likes-and-dislikes` | phrasing | 좋아하다 with an object against 좋다 with a subject, and 싫어하다 | — | `subject-particle-i-ga`, `object-particle-eul-reul`, `polite-haeyo-present` | CEFR (shared id) |
| `everyday-transactions` | phrasing | Ordering, buying at a convenience store, asking the price, paying by card and the cashier's set questions | — | `numbers-time`, `please-juseyo-and-seyo`, `question-words-ko` | CEFR (shared id) |
| `simple-online-posts` | phrasing | A short post about what you did or liked, a reaction to a post, and a sign-up form with family name first | — | `past-tense-ass-eoss`, `likes-and-dislikes` | CEFR (shared id) |
| `relaying-simple-information` | phrasing | Passing on a time, price, place or name from a sign, a message or another person | — | `numbers-time`, `existence-itda-eopda` | CEFR (shared id) |
| `greetings-politeness` | register | Greetings for any time of day, thanks, apologies and leave-taking that differ for the one leaving and the one staying, and bowing | 안녕하세요, 감사합니다, 어서 오세요 [I] | — | ISC level 1 [I] |
| `speech-levels-overview` | register | Korean grammar changes with the listener: haeyo for most adults, hapnida for formal and public speech, banmal for close friends and children; the learner speaks haeyo by default and hears all three (the older middle levels are recognised at C2) | 가요 / 갑니다 / 가 [I] | `polite-haeyo-present` | Sohn 1999 ch. 9 [I]; Yeon & Brown [I] |
| `hapnida-set-phrases` | register | The formal hapnida phrases everyone uses as chunks before the style is learnt: thanks, apologies, and the shop welcome 어서 오십시오 (recognised; the everyday welcome 어서 오세요 is haeyo-style and sits in greetings) | 감사합니다, 죄송합니다, 어서 오십시오 [I] | `greetings-politeness` | ISC level 1 [I] |
| `address-terms-and-titles` | register | Addressing people by name plus 씨, by title (선생님, 사장님) or by kinship term (언니, 오빠, 이모); 너 and 당신 avoided with adults | 씨, 선생님 [I] | `greetings-politeness` | Sohn 1999 [I]; ISC level 1 [I] |

**Placement.**
- **Script track first, then the rest of A1 interleaved.** Hangul can be read in a few hours of
  practice [I]; Okiri teaches the letters through the feed's script cards in the first days and
  unlocks the rest of A1 as the letters are proved *(judgement)*.
- **The script gate** *(judgement)*: script concepts are filed as pronunciation, so D8 keeps
  them out of the level-up count, but A1 cannot be completed until `script-reading-fluency`
  is proved. This is an engine rule, not a new category (judgement call 1).
- **haeyo only for production.** The present, past and future are all at A1 in the haeyo style,
  because "what I did" and "what I'll do" are A1 can-dos and the ISC places them at level 1 [I].
- **Honorifics deferred:** -(으)세요 is taught as a chunk for please (`please-juseyo-and-seyo`);
  -(으)시- as a system is A2 (`honorific-si`) *(judgement)*.
- `particle-dropping-in-speech` is A1 because natives drop particles in almost every casual
  sentence the feed plays [I]. It is taught for listening and accepted in production.
- `counters-and-native-numbers` needs `two-number-systems` from vocabulary; the two number
  systems are the classic A1 hurdle [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (37): `honorific-si`, `honorific-vocabulary`, `hapnida-style`, `long-negation-ji-anta`, `irregular-b-and-d`, `irregular-eu-reu-and-l`, `progressive-go-itda`, `reason-sequence-aseo`, `but-jiman`, `if-eumyeon`, `purpose-eureo`, `try-and-experience-a-boda`, `doing-for-a-juda`, `obligation-aya-hada`, `permission-and-prohibition`, `suggestions-eulkkayo-eupsida`, `sentence-endings-neyo-jiyo`, `promise-eulgeyo`, `relative-clauses-neun-eun-eul`, `nominalisers-gi-geot`, `comparison-boda-deo`, `time-clauses-ttae-jeon-hu`, `particles-buteo-kkaji-ege-euro`, `experience-eun-jeogi-itda`, `conjecture-and-intent-gess`, `indefinites-and-negative-polarity`, `equality-mankeum-cheoreom`, `counters-ordinals-and-quantifiers`, `directional-compound-verbs`, `duration-dongan-eunji`, `alternatives-geona-ina`, `know-how-eul-jul-alda`, `adverbs-ge-and-hi`, `preference-eullaeyo`, `plural-deul`, `reason-gi-ttaemune`, `just-need-to-eumyeon-doeda`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `loanwords-and-konglish`, `holidays-and-customs-vocab`.
- Pronunciation (5): `script-double-batchim`, `nasalisation-assimilation`, `tensification`, `h-aspiration-and-weakening`, `phrase-intonation-ko`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (3): `polite-requests`, `informal-messages`, `banmal-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `honorific-si` | grammar | Raising the subject: -(으)세요 and -(으)셨어요 for what an older or respected person does or is | 가세요, 가셨어요 [I] | `polite-haeyo-present`, `past-tense-ass-eoss` | ISC level 2 [I]; Sohn 1999 ch. 9 [I] |
| `honorific-vocabulary` | grammar | Special honorific verbs and nouns, and the honorific particles; heard daily in service and family talk | 드시다, 계시다, 주무시다, 연세, 댁 [I] | `honorific-si` | ISC level 2 [I] |
| `hapnida-style` | grammar | Statements -(스)ㅂ니다, questions -(스)ㅂ니까, and their past; produced in presentations, announcements and service roles, heard in news | 갑니다, 먹었습니까 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `long-negation-ji-anta` | grammar | The longer negative, more common in writing and formal speech; -지 마세요 for don't | 가지 않아요, 하지 마세요 [I] | `negation-an-mot` | ISC level 2 [I] |
| `irregular-b-and-d` | grammar | ㅂ becomes 우 and ㄷ becomes ㄹ before a vowel in many common words | 덥다 → 더워요, 듣다 → 들어요 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `irregular-eu-reu-and-l` | grammar | ㅡ drops before 아/어, 르 doubles its ㄹ, and ㄹ stems lose ㄹ before ㄴ, ㅂ and ㅅ | 바빠요, 몰라요, 사세요 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `progressive-go-itda` | grammar | An action in progress, and a state that results from putting on clothes | 먹고 있어요 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `reason-sequence-aseo` | grammar | Reason (never with commands or suggestions) and sequence of linked actions; the set 미안해서, 반가워서 | -아서/-어서, 미안해서 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `but-jiman` | grammar | Contrast between two clauses, and the spoken alternatives 근데 and 그런데 | 비싸지만 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `if-eumyeon` | grammar | Conditions and habitual when | -(으)면, 오면 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `purpose-eureo` | grammar | Purpose with a verb of going or coming | -(으)러, 먹으러 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `try-and-experience-a-boda` | grammar | Trying something, and the past form for having tried | 먹어 보세요 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `doing-for-a-juda` | grammar | Doing a favour, and the polite request -아/어 주세요 | 도와주세요 [I] | `please-juseyo-and-seyo` | ISC level 2 [I] |
| `obligation-aya-hada` | grammar | Obligation, with 되다 the more common spoken form | 가야 돼요 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `permission-and-prohibition` | grammar | Permission -아/어도 되다, prohibition -(으)면 안 되다, and not having to with 안 -아/어도 되다 | 앉아도 돼요? [I] | `if-eumyeon` | ISC level 2 [I] |
| `suggestions-eulkkayo-eupsida` | grammar | -(으)ㄹ까요 for shall we or shall I, -아/어요 as let's, and -(으)ㅂ시다 recognised as formal and blunt to elders | 갈까요, 갑시다 [I] | `polite-haeyo-present` | ISC level 2 [I] |
| `sentence-endings-neyo-jiyo` | grammar | Two of the most frequent spoken endings: -네요 for noticing or reacting, -죠 for seeking agreement or confirming | 맛있네요, 그렇죠? [I] | `polite-haeyo-present` | ISC level 2 [I]; spoken frequency (judgement) |
| `promise-eulgeyo` | grammar | Promising or announcing what you will do for the listener, against the plain future | -(으)ㄹ게요, 할게요 [I] | `future-eul-geoyeyo` | ISC level 2 [I] |
| `relative-clauses-neun-eun-eul` | grammar | Verbs before nouns: -는 for now, -(으)ㄴ for past, -(으)ㄹ for future or unrealised | 보는, 본, 볼 [I] | `adjectives-before-nouns`, `past-tense-ass-eoss` | ISC level 2 [I] |
| `nominalisers-gi-geot` | grammar | -는 것 and its spoken 거 for doing something, and -기 in fixed frames like hobbies and difficulty | -는 거, -기, 요리하기 [I] | `relative-clauses-neun-eun-eul` | ISC level 2 [I] |
| `comparison-boda-deo` | grammar | 보다 (더) for comparisons and 제일 or 가장 for the most | 보다, 더, 제일 [I] | `subject-particle-i-ga` | ISC level 2 [I] |
| `time-clauses-ttae-jeon-hu` | grammar | -(으)ㄹ 때, -기 전에, -(으)ㄴ 후에 or 다음에 for ordering events | -(으)ㄹ 때, -기 전에, -(으)ㄴ 후에 [I] | `relative-clauses-neun-eun-eul` | ISC level 2 [I] |
| `particles-buteo-kkaji-ege-euro` | grammar | 부터 and 까지, 에게 and spoken 한테, and (으)로 for means, direction and choice | 친구한테, 버스로 [I] | `location-particle-e` | ISC level 2 [I] |
| `experience-eun-jeogi-itda` | grammar | Past experience | -(으)ㄴ 적이 있다 [I] | `relative-clauses-neun-eun-eul`, `existence-itda-eopda` | ISC level 2 [I] |
| `conjecture-and-intent-gess` | grammar | The pre-final ending -겠- for the speaker's intention, for a guess from what is seen or heard, and in the fixed polite phrases of service talk and the formal style | -겠- [I] | `future-eul-geoyeyo` | ISC level 2 [I]; Sohn 1999 [I] |
| `indefinites-and-negative-polarity` | grammar | Question words used as indefinites (something, someone, somewhere), 아무도 and 아무것도 with a negative, 밖에 with a negative for only, and the negative-only adverbs 전혀, 별로 and 절대 | 아무도, 밖에, 전혀 [I] | `negation-an-mot`, `question-words-ko` | ISC level 2 [I] |
| `equality-mankeum-cheoreom` | grammar | Equality and likeness with the particles 만큼, 처럼 and 같이, and the predicates 같다 and 비슷하다 | 만큼, 처럼 [I] | `comparison-boda-deo` | ISC level 2 [I] |
| `counters-ordinals-and-quantifiers` | grammar | The next counters (마리, 권, 장, 대, 번, 층, 벌, 켤레), Sino-Korean counters for money, minutes and floors, ordinals with 째 and 번째, and the quantifiers 다, 모두, 여러, 몇 with their positions | 마리, 권, 번째 [I] | `counters-and-native-numbers` | ISC level 2 [I] |
| `directional-compound-verbs` | grammar | Motion verbs built on 가다 and 오다 (in, out, up, down, back) and the choice of 가다 or 오다 by where the speaker is | 들어가다, 나오다, 돌아오다 [I] | `particles-buteo-kkaji-ege-euro` | ISC level 2 [I] |
| `duration-dongan-eunji` | grammar | Duration with 동안 and -는 동안, time since with -(으)ㄴ 지 plus 되다, 만에 for after a gap, and frequency with 번 and 마다 | 동안, -(으)ㄴ 지, 마다 [I] | `time-clauses-ttae-jeon-hu` | ISC level 2 [I] |
| `alternatives-geona-ina` | grammar | Alternatives between clauses with -거나 and between nouns with (이)나 and 아니면, and (이)나 for about or as many as | -거나, (이)나 [I] | `connective-go-and` | ISC level 2 [I] |
| `know-how-eul-jul-alda` | grammar | Learned skills such as cooking, driving or a language, against -(으)ㄹ 수 있다 for possibility | -(으)ㄹ 줄 알다 [I] | `can-eul-su-itda` | ISC level 2 [I] |
| `adverbs-ge-and-hi` | grammar | Adverbs from descriptive verbs with -게, the lexical adverbs in -이 and -히, and frequent irregular adverbs learnt as words | -게, -히 [I] | `adjectives-before-nouns` | ISC level 2 [I] |
| `preference-eullaeyo` | grammar | Asking and saying what someone feels like doing, offers and choices among equals, and why it sounds too direct to a senior | -(으)ㄹ래요 [I] | `future-eul-geoyeyo` | ISC level 2 [I]; spoken frequency (judgement) |
| `plural-deul` | grammar | Nouns are number-neutral; -들 marks plurality mainly for people and when it matters, and attaches to other words in speech; overusing it sounds foreign | -들 [I] | `sov-verb-final` | Sohn 1999 [I] |
| `shopping-money-vocab` | vocabulary | Prices, discounts, card and transfer payment, sizes and refunds | — | — | CEFR (shared id); ISC level 2 [I] |
| `travel-transport-vocab` | vocabulary | Subway lines and transfers, buses, taxis, the transit card and directions by exit number | — | — | CEFR (shared id); ISC level 2 [I] |
| `health-vocab` | vocabulary | Symptoms, the pharmacy and the clinic; where it hurts with 아프다 | — | — | CEFR (shared id); ISC level 2 [I] |
| `daily-routine-vocab` | vocabulary | Getting up, commuting, meals, work and sleep | — | — | CEFR (shared id); ISC level 2 [I] |
| `leisure-sports-vocab` | vocabulary | Hobbies, baseball and football, hiking, karaoke rooms and PC rooms | — | — | CEFR (shared id); ISC level 2 [I] |
| `describing-people` | vocabulary | Appearance and character, with -게 생기다 recognised | — | — | CEFR (shared id); ISC level 2 [I] |
| `feelings-vocab` | vocabulary | Emotion adjectives and the -아/어하다 form for other people's feelings | — | — | CEFR (shared id); ISC level 2 [I] |
| `nature-and-animals-vocab` | vocabulary | Mountains, sea, seasons and common animals | — | — | CEFR (shared id); ISC level 2 [I] |
| `loanwords-and-konglish` | vocabulary | English loanwords respelled in Hangul and Korean-made English words, with how their sounds change | 아메리카노, 핸드폰 [I] | `script-reading-fluency` | Loanword orthography (외래어 표기법) [I] |
| `holidays-and-customs-vocab` | vocabulary | The lunar holidays 설날 and 추석 with their foods and rituals, birthdays and the first birthday 돌, and the words for lunar and solar dates | 설날, 추석, 세배, 돌 [I] | `days-months-seasons` | ISC level 2 [I] |
| `script-double-batchim` | pronunciation | Two-letter finals in frequent words: which letter is said before a consonant, and both before a vowel | 없어요, 읽다, 많다, 앉다 [I] | `script-batchim-basics`, `script-linking-resyllabification` | Standard pronunciation rules ch. 4 [I] |
| `nasalisation-assimilation` | pronunciation | A stop before a nasal becomes a nasal: the rule behind the formal ending and many common words | 합니다 [함니다], 국물 [궁물] [I] | `script-sound-change-preview` | Standard pronunciation rules ch. 5 [I] |
| `tensification` | pronunciation | A plain consonant becomes tense after a stop final, after the ㄹ of the future and relative endings, and in compounds, where the spelling often shows it with 사이시옷 | 학교 [학꾜], 갈 거예요 [갈 꺼예요] [I] | `script-tense-consonants`, `script-batchim-basics` | Standard pronunciation rules ch. 6 [I] |
| `h-aspiration-and-weakening` | pronunciation | ㅎ next to a plain stop makes it aspirated; ㅎ between voiced sounds weakens or disappears in normal speech | 좋다 [조타], 좋아요 [조아요] [I] | `script-batchim-basics` | Standard pronunciation rules ch. 5 [I] |
| `phrase-intonation-ko` | pronunciation | No lexical stress: Seoul speech groups words into short phrases with a rising pitch pattern; a final ending carries the sentence melody | — | `question-intonation` | Jun 1993/2005 on Seoul Korean intonation [I] |
| `everyday-connectors` | phrasing | 그리고, 그래서, 그런데 (spoken 근데), 그러면 (spoken 그럼) at the start of a sentence | — | `reason-sequence-aseo`, `but-jiman` | CEFR (shared id) |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting a time, accepting and the indirect way of saying no | — | `suggestions-eulkkayo-eupsida`, `time-clauses-ttae-jeon-hu` | CEFR (shared id) |
| `online-transactions` | phrasing | Delivery apps, online orders, booking forms and identity verification steps | — | `shopping-money-vocab` | CEFR (shared id) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short message, notice or announcement | — | `everyday-connectors` | CEFR (shared id) |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a small group | — | `suggestions-eulkkayo-eupsida` | CEFR (shared id) |
| `polite-requests` | register | Softening requests with -아/어 주시겠어요, 혹시 and 좀 | 혹시, 좀 [I] | `doing-for-a-juda`, `honorific-si` | CEFR (shared id); ISC level 2 [I] |
| `informal-messages` | register | Messenger style: ㅋㅋ and ㅎㅎ, consonant-only abbreviations, 넹 and 네넹, and polite haeyo even in quick texts to non-friends | ㅋㅋ, ㅇㅇ, ㄱㅅ [I] | `polite-haeyo-present` | CEFR (shared id); real chat (judgement) |
| `banmal-recognition` | register | The casual style heard in dramas, variety shows and songs: -아/어, -야 after nouns, -니? and -자, and 너, 나, 내가; understood, not yet produced | 가, 뭐야?, 가자 [I] | `speech-levels-overview` | Sohn 1999 ch. 9 [I] |
| `reason-gi-ttaemune` | grammar | Reason with a noun (N 때문에) or a clause (-기 때문에), its neutral-to-formal feel against -아서, and the constraint that it does not end in a command or suggestion | N 때문에, -기 때문에 [I] | `nominalisers-gi-geot` | ISC level 2 [I] |
| `just-need-to-eumyeon-doeda` | grammar | Saying what is enough or what to do (you just have to), asking how to do something with 어떻게 하면 되다, and the contrast with -아/어야 하다 | -(으)면 되다 [I] | `if-eumyeon` | ISC level 2 [I] |

**Placement.** The connectives (-아서, -지만, -(으)면, -고), honorifics and the main
irregular stems are ISC level 2 material [I]. Banmal is recognised at A2 rather than later
because the feed is full of it (dramas, songs, variety shows) *(judgement)*. The sound changes
(`nasalisation-assimilation`, `tensification`, `h-aspiration-and-weakening`) come at A2 once the
learner reads fluently; they explain why captions and audio differ. The session 8 additions
(-겠-, -(으)ㄹ래요, 아무 and 밖에, 만큼 and 처럼, counters and ordinals, motion compounds, 동안 and
-(으)ㄴ 지, -거나, -(으)ㄹ 줄 알다, -게 adverbs, -들) are ISC level 2 material [I] that A2 can-dos
need (plans, offers, how long, how often, comparing) *(judgement)*. The resolver added
N 때문에 / -기 때문에 and -(으)면 되다 (ISC level 2 [I]); -기 위해(서) went to B1 to hold A2 at 60
*(judgement)*.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. Setting adaptation: housing with key money (전세) and monthly rent (월세), the foreign residence card, job hunting.

- Grammar (29): `topic-vs-subject-contrast`, `reported-speech`, `background-neunde`, `reason-eunikka`, `conjecture-geot-gatda`, `intention-euryeogo`, `while-eumyeonseo`, `even-if-ado`, `decide-and-become-ge-doeda`, `change-of-state-ajida`, `spoken-endings-geodeun-janayo`, `ending-gunyo-and-ne`, `passive-verbs-common`, `irregular-s-and-h`, `retrospective-deon-recognition`, `resultative-a-itda`, `reflexive-jagi-jasin`, `completive-a-beorida`, `past-perfect-asseot`, `preparatory-a-nota-duda`, `purpose-dorok-and-ge`, `transfer-daga`, `embedded-question-neunji`, `belief-neun-jul-alda`, `soft-questions-nayo-eunga`, `humble-object-honorifics`, `purpose-gi-wihae`, `resolve-aya-getda`, `tendency-eun-pyeonida`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `sino-korean-roots`, `mimetic-words`.
- Pronunciation (2): `palatalisation-and-n-insertion`, `liquidisation-and-rare-changes`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `banmal-production`, `plain-written-style`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `topic-vs-subject-contrast` | grammar | New against known information, contrast, the subject inside a subordinate clause, and question words with 이/가 | 은/는 vs 이/가 [I] | `subject-particle-i-ga`, `topic-particle-eun-neun` | Sohn 1999 [I]; ISC level 3 [I] |
| `reported-speech` | grammar | Quoting statements (-다고 after adjectives and the past, -ㄴ/는다고 after action verbs in the present, -(이)라고 after nouns), questions (-(으)냐고), suggestions (-자고) and commands (-(으)라고, with 달라고 and 주라고), built on the plain style; and the spoken contractions -대요, -ㄴ/는대요, -(이)래요, -냬요, -재요 and -래요 that natives use far more than the full forms | -ㄴ/는다고, -(이)라고, 간대요, 오래요 [I] | `hapnida-style`, `plain-written-style` | ISC level 3 [I]; spoken frequency (judgement) |
| `background-neunde` | grammar | One of the most frequent spoken endings: giving background, contrasting, and ending a sentence softly with -는데요 | -는데요, 가는데요 [I] | `relative-clauses-neun-eun-eul` | ISC level 3 [I]; spoken frequency (judgement) |
| `reason-eunikka` | grammar | Reason that can go with commands and suggestions, and its feel against -아서 | -(으)니까 [I] | `reason-sequence-aseo` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `conjecture-geot-gatda` | grammar | Guessing, and softening your own opinion, as natives do constantly | -(으)ㄹ 것 같다 [I] | `relative-clauses-neun-eun-eul` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `intention-euryeogo` | grammar | Intention and purpose | 가려고 해요 [I] | `polite-haeyo-present` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `while-eumyeonseo` | grammar | Two actions at once by the same person | -(으)면서, 들으면서 [I] | `polite-haeyo-present` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `even-if-ado` | grammar | Concession | -아/어도 [I] | `permission-and-prohibition` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `decide-and-become-ge-doeda` | grammar | Deciding and how things came about | 가게 됐어요 [I] | `nominalisers-gi-geot` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `change-of-state-ajida` | grammar | Change of state with adjectives | 추워졌어요 [I] | `polite-haeyo-present` | ISC level 2 [I]; placed at B1 to limit A2 size *(judgement)* |
| `spoken-endings-geodeun-janayo` | grammar | Explaining with -거든요 and appealing to shared knowledge with -잖아요; frequent in every conversation | 바쁘거든요, 알잖아요 [I] | `sentence-endings-neyo-jiyo` | ISC level 3 [I]; spoken frequency (judgement) |
| `ending-gunyo-and-ne` | grammar | Reactions of realisation in polite and casual speech | 그렇구나 [I] | `sentence-endings-neyo-jiyo` | ISC level 3 [I] |
| `passive-verbs-common` | grammar | The frequent lexical passives learnt as words: seen, heard, opened, closed, sold | 보이다, 들리다, 열리다 [I] | `polite-haeyo-present` | ISC level 3 [I] |
| `irregular-s-and-h` | grammar | ㅅ dropping before a vowel, and the colour and demonstrative ㅎ adjectives | 나아요, 그래요, 빨개요 [I] | `irregular-b-and-d` | ISC level 3 [I] |
| `retrospective-deon-recognition` | grammar | Recognising -더라고요 (I noticed that) and -던 (that used to); produced at B2 | 맛있더라고요 [I] | `relative-clauses-neun-eun-eul` | ISC level 3-4 [I] |
| `resultative-a-itda` | grammar | A state left by a completed change with intransitive and passive verbs (sitting, open, written on), against the ongoing -고 있다 | -아/어 있다 [I] | `progressive-go-itda` | ISC level 2-3 [I] |
| `reflexive-jagi-jasin` | grammar | Reflexive 자기 and 자신, 스스로 for by oneself, 서로 for each other, and 자기 as a term of address between couples | 자기, 자신, 서로 [I] | `personal-pronouns-ko` | Sohn 1999 [I] |
| `completive-a-beorida` | grammar | Completion with relief or regret, and the spoken contractions heard in dramas | -아/어 버리다, -고 말다 [I] | `past-tense-ass-eoss` | ISC level 3 [I] |
| `past-perfect-asseot` | grammar | The double past for a state that held before and no longer does, or an event felt as long past | -았/었었- [I] | `past-tense-ass-eoss` | ISC level 3 [I] |
| `preparatory-a-nota-duda` | grammar | Doing something and leaving it done for later, and the spoken contraction of 놓다 | -아/어 놓다, -아/어 두다 [I] | `doing-for-a-juda` | ISC level 3 [I] |
| `purpose-dorok-and-ge` | grammar | Purpose and result with -도록 and -게, -도록 하다 in instructions and notices, and the contrast with -(으)러 and -(으)려고 | -도록, -게 [I] | `purpose-eureo`, `adverbs-ge-and-hi` | ISC level 3 [I] |
| `transfer-daga` | grammar | One action interrupted by or turning into another, -았/었다가 for doing and then undoing, and mishaps that happened while doing something | -다가, -았/었다가 [I] | `connective-go-and` | ISC level 3 [I] |
| `embedded-question-neunji` | grammar | Indirect questions with -(으)ㄴ지, -는지 and -(으)ㄹ지 before 알다, 모르다 and 궁금하다, and the polite question frame with 알다 | -는지, -(으)ㄹ지 [I] | `question-words-ko`, `relative-clauses-neun-eun-eul` | ISC level 3 [I] |
| `belief-neun-jul-alda` | grammar | -(으)ㄴ/는/(으)ㄹ 줄 알았다 for a belief that turned out wrong and 줄 몰랐다 for surprise, kept apart from the skill sense learnt at A2 | -는 줄 알다 [I] | `know-how-eul-jul-alda`, `relative-clauses-neun-eun-eul` | ISC level 3 [I] |
| `soft-questions-nayo-eunga` | grammar | Gentler question endings used in service, broadcasting and to strangers, and -(으)ㄹ까 (하다) for wondering aloud and tentative plans | -나요, -(으)ㄴ가요 [I] | `sentence-endings-neyo-jiyo` | ISC level 3 [I] |
| `humble-object-honorifics` | grammar | Lowering the speaker toward a respected person who receives the action: giving, asking, meeting and accompanying, with 께 and the humble 저희 | 드리다, 뵙다, 모시다 [I] | `honorific-vocabulary` | ISC level 3 [I]; Sohn 1999 ch. 9 [I] |
| `work-and-study-vocab` | vocabulary | Company ranks, school stages, the exam calendar and job hunting | — | — | CEFR (shared id); ISC level 3 [I] |
| `technology-internet-vocab` | vocabulary | Apps, messengers, streaming and online services | — | — | CEFR (shared id); ISC level 3 [I] |
| `housing-vocab` | vocabulary | The key-money and monthly-rent systems, studio flats and apartment complexes | — | — | CEFR (shared id); ISC level 3 [I] |
| `everyday-admin-vocab` | vocabulary | Banks, the foreign residence card, phone contracts and the health insurance office | — | — | CEFR (shared id); ISC level 3 [I] |
| `false-friends` | vocabulary | Loanwords whose meaning shifted, keyed by native language (for English speakers, words such as 원룸, 아르바이트, 파이팅) | 원룸, 아르바이트 [I] | `loanwords-and-konglish` | CEFR (shared id) |
| `sino-korean-roots` | vocabulary | About half the dictionary is Sino-Korean; recognising frequent roots (학, 생, 국, 인, 대) speeds vocabulary growth, including the initial-sound rule (두음법칙) that gives one root two spellings (녀/여, 력/역); no Chinese characters required | 학생, 학교, 대학 [I] | `everyday-vocab` | Sohn 1999 ch. 5 [I] |
| `mimetic-words` | vocabulary | Onomatopoeia and mimetic words, mostly reduplicated, with vowel contrasts for size and feel, used with 하다 and 거리다 in captions, comics and children's media | 의성어, 의태어 [I] | `everyday-vocab` | Sohn 1999 ch. 5 [I] |
| `palatalisation-and-n-insertion` | pronunciation | A final ㄷ or ㅌ before a grammatical ending or particle beginning with 이 (and ㄷ before 히) becomes ㅈ or ㅊ, but not inside a single morpheme; an n sound is inserted in some compounds, often where 사이시옷 is written | 같이 [가치], 꽃잎 [꼰닙] [I] | `nasalisation-assimilation` | Standard pronunciation rules ch. 5, 7 [I] |
| `liquidisation-and-rare-changes` | pronunciation | ㄴ next to ㄹ becomes ㄹ, and the rarer changes of Sino-Korean words | 신라 [실라], 설날 [설랄] [I] | `nasalisation-assimilation`, `liquid-l-and-flap` | Standard pronunciation rules ch. 5 [I] |
| `spoken-fillers` | phrasing | 어, 그, 저기, 뭐랄까, 약간 and 막: the fillers and hedges of real speech | — | `background-neunde` | CEFR (shared id) |
| `idioms` | phrasing | Frequent idioms with body parts and food, attested in Okiri captions | — | `everyday-vocab` | CEFR (shared id) |
| `sequencing-a-story` | phrasing | Ordering events with 처음에, 그다음에, 결국 and past forms | — | `time-clauses-ttae-jeon-hu`, `retrospective-deon-recognition` | CEFR (shared id) |
| `expressing-opinion` | phrasing | Opinions softened with 것 같다 and -는 것 같아요, as natives do | — | `conjecture-geot-gatda` | CEFR (shared id) |
| `cause-and-consequence` | phrasing | Linking causes and results with -아서, -(으)니까, 때문에 and 덕분에 | — | `reason-eunikka`, `reason-gi-ttaemune` | CEFR (shared id) |
| `complaints-and-problems` | phrasing | Explaining a problem politely with -는데요 and asking for a fix | — | `background-neunde`, `polite-requests` | CEFR (shared id) |
| `hopes-plans-ambitions` | phrasing | Wishes and plans with -(으)면 좋겠다, -려고 하다 and -고 싶다 | — | `intention-euryeogo` | CEFR (shared id) |
| `online-comments-and-replies` | phrasing | Commenting and replying in Korean comment culture, with its polite and casual norms | — | `informal-messages` | CEFR (shared id) |
| `summarising-a-short-text` | phrasing | Passing on the gist of an article or message | — | `reported-speech` | CEFR (shared id) |
| `checking-understanding` | phrasing | Repeating back with -다고요? and asking for repetition | — | `reported-speech` | CEFR (shared id) |
| `informal-go-between` | phrasing | Relaying between a Korean speaker and someone else informally | — | `reported-speech` | CEFR (shared id) |
| `formal-register` | register | When to use hapnida and honorifics: interviews, presentations, emails to a professor or a company | — | `hapnida-style`, `honorific-vocabulary` | CEFR (shared id); ISC level 3 [I] |
| `banmal-production` | register | Producing the casual style with friends and younger people, after being invited to drop formality; the risk of using it uninvited | 말(을) 놓다, 그래 [I] | `banmal-recognition` | Sohn 1999 ch. 9 [I] |
| `plain-written-style` | register | The plain style of diaries, books, essays and headlines (-ㄴ다, -는다, -다), read at B1 and written at B2 | 간다, 먹는다 [I] | `hapnida-style` | ISC level 3 [I] |
| `purpose-gi-wihae` | grammar | Purpose with -기 위해(서) and N을/를 위해(서), the most frequent purpose connective in writing and formal speech, against -(으)러 (going and coming only) and -(으)려고 | -기 위해(서), N을/를 위해 [I] | `nominalisers-gi-geot`, `purpose-eureo` | ISC level 2–3 [I]; B1 to limit A2 size *(judgement)* |
| `resolve-aya-getda` | grammar | A decision taken on the spot that something must be done, first person only, against the general obligation -아/어야 하다 | -아/어야겠다 [I] | `obligation-aya-hada`, `conjecture-and-intent-gess` | ISC level 3 [I] |
| `tendency-eun-pyeonida` | grammar | Describing yourself and others by tendency rather than absolute statement, a common softener in self-description and opinion | -(으)ㄴ/는 편이다 [I] | `relative-clauses-neun-eun-eul` | ISC level 3 [I] |

**Placement.** B1 is the spoken-Korean level: -는데, -거든요, -잖아요, -대요/-래요 and
-것 같다 are the backbone of real conversation and are placed here rather than later
*(judgement)*. Banmal production waits until B1 because using it wrongly causes offence;
learners who are invited to use banmal earlier can be given the concept early. The session 8
additions (-아/어 있다, -아/어 버리다, -았/었었-, -아/어 놓다, -도록, -다가, -는지, -는 줄 알다,
-나요, humble verbs, reflexives, mimetic words) are ISC level 3 staples of conversation and
narrative [I]; `resultative-a-itda` sits at B1 rather than A2 to keep A2's size down
*(judgement)*. Seven B1 rows (-(으)니까, -(으)려고, -(으)면서, -아/어도, -기로 하다 / -게 되다,
-아/어지다, -는 것 같다) are ISC level 2 material in the common sequences [I] and sit at B1 only
to limit A2 size (judgement call 3). The resolver added -기 위해(서), -아/어야겠다 and
-(으)ㄴ/는 편이다.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (22): `passive-suffixes`, `causative-suffixes`, `retrospective-deon-production`, `concession-deorado-eundedo`, `degree-and-extent`, `seems-na-boda-na-yo`, `regret-eul-geol`, `as-soon-as-jamaja`, `written-connectives`, `nominal-ending-eum`, `counterfactual-and-hypothetical`, `worry-eulkka-bwa`, `aspectual-auxiliaries-b2`, `scrambling-afterthought-and-clefts`, `ellipsis-and-zero-reference`, `nuanced-connectives-c1`, `exclamatory-and-rhetorical-endings`, `near-miss-and-pretence`, `worth-eul-manhada`, `while-at-it-neun-gime`, `additive-and-contrastive-neun-de-daga-banmyeon`, `assumption-eul-tenikka`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (1): `seoul-colloquial-sound-shifts`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `news-broadcast-style`, `workplace-honorifics`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `passive-suffixes` | grammar | The -이/히/리/기- passives as a system, and -아/어지다 passives | 잡히다, 만들어지다 [I] | `passive-verbs-common` | ISC level 4 [I] |
| `causative-suffixes` | grammar | Causative suffixes and -게 하다 | 먹이다, 웃기다, 가게 하다 [I] | `passive-suffixes` | ISC level 4 [I] |
| `retrospective-deon-production` | grammar | Reporting what you saw or felt and things that used to be | — | `retrospective-deon-recognition` | ISC level 4 [I] |
| `concession-deorado-eundedo` | grammar | Stronger concession for arguments | — | `even-if-ado` | ISC level 4 [I] |
| `degree-and-extent` | grammar | Degree and the more … the more | — | `relative-clauses-neun-eun-eul` | ISC level 4 [I] |
| `seems-na-boda-na-yo` | grammar | Inferring from evidence | — | `conjecture-geot-gatda` | ISC level 4 [I] |
| `regret-eul-geol` | grammar | Regret and should-have | -(으)ㄹ걸, 올걸 [I] | `if-eumyeon` | ISC level 4 [I] |
| `as-soon-as-jamaja` | grammar | Immediate sequence | — | `time-clauses-ttae-jeon-hu` | ISC level 4 [I] |
| `written-connectives` | grammar | -(으)며, -(으)나, -고자, -(으)므로 and -(으)ㄴ바 recognised and used in written argument | — | `plain-written-style` | ISC level 4 [I] |
| `nominal-ending-eum` | grammar | The -음 nominaliser in notices, minutes, memos and casual summaries online | — | `nominalisers-gi-geot` | ISC level 4 [I] |
| `counterfactual-and-hypothetical` | grammar | -았/었으면 and -았/었더라면 for unreal conditions, -(으)ㄹ 텐데 for expectation and regret, and -거든 as a condition before a command, recognised | -았/었더라면, -(으)ㄹ 텐데 [I] | `if-eumyeon`, `regret-eul-geol` | ISC level 4 [I] |
| `worry-eulkka-bwa` | grammar | Acting out of worry that something might happen, and the frame with 걱정이다 | -(으)ㄹ까 봐 [I] | `soft-questions-nayo-eunga`, `suggestions-eulkkayo-eupsida` | ISC level 4 [I] |
| `aspectual-auxiliaries-b2` | grammar | Gradual change going on or continuing up to now with -아/어 가다 and -아/어 오다, the habitual past with -곤 하다, and -아/어 대다 for doing repeatedly, recognised | -아/어 오다, -곤 하다 [I] | `directional-compound-verbs`, `progressive-go-itda` | ISC level 4 [I] |
| `scrambling-afterthought-and-clefts` | grammar | Moving phrases forward for emphasis, afterthought phrases after the verb in speech, and the -는 것은 … 이다 cleft for focus in writing | -는 것은 [I] | `topic-vs-subject-contrast` | Sohn 1999 [I] |
| `ellipsis-and-zero-reference` | grammar | Tracking dropped subjects and objects across a text or conversation, using honorific and speech-level clues to recover who is meant, and knowing when a name or title must come back | — | `particle-dropping-in-speech`, `scrambling-afterthought-and-clefts` | Sohn 1999 [I]; discourse (judgement) |
| `news-and-media-vocab` | vocabulary | News vocabulary, much of it Sino-Korean | — | `sino-korean-roots` | CEFR (shared id); ISC level 4 [I] |
| `society-politics-vocab` | vocabulary | Parties, elections, the National Assembly, social issues | — | `sino-korean-roots` | CEFR (shared id); ISC level 4 [I] |
| `business-and-economy-vocab` | vocabulary | Companies, the economy, prices, real estate | — | `sino-korean-roots` | CEFR (shared id); ISC level 4 [I] |
| `science-environment-vocab` | vocabulary | Climate, energy, health and technology terms | — | `sino-korean-roots` | CEFR (shared id); ISC level 4 [I] |
| `arts-culture-vocab` | vocabulary | Film, drama, music industry and literature words | — | `sino-korean-roots` | CEFR (shared id); ISC level 4 [I] |
| `word-building` | vocabulary | Sino-Korean compounding and the productive suffixes -적, -화, -성, -님, -들 | — | `sino-korean-roots` | CEFR (shared id) |
| `seoul-colloquial-sound-shifts` | pronunciation | 오 becoming 우 in endings and particles, shortened forms and fast-speech reductions in Seoul speech; recognition in listening, production waits for audio scoring | 하고 → 하구, 나도 → 나두 [I] | `phrase-intonation-ko` | Spoken Seoul observation [I] |
| `argument-connectors` | phrasing | Structuring an argument with 우선, 게다가, 반면에, 따라서 | — | `written-connectives` | CEFR (shared id) |
| `concession-and-opposition` | phrasing | Conceding and opposing in discussion | — | `concession-deorado-eundedo` | CEFR (shared id) |
| `facilitating-a-discussion` | phrasing | Inviting views and moving a discussion along | — | `formal-register` | CEFR (shared id) |
| `hedging-and-nuance` | phrasing | Layers of softening natives expect | — | `conjecture-geot-gatda`, `seems-na-boda-na-yo` | CEFR (shared id) |
| `online-collaboration` | phrasing | Group chats at work and online project talk | — | `online-comments-and-replies` | CEFR (shared id) |
| `polite-disagreement` | phrasing | Disagreeing with seniors without causing loss of face | — | `hedging-and-nuance` | CEFR (shared id) |
| `reformulating` | phrasing | Saying it another way with 그러니까 and 다시 말해서 | — | `reported-speech` | CEFR (shared id) |
| `relaying-detailed-arguments` | phrasing | Passing on detailed arguments from a text or talk | — | `reported-speech`, `written-connectives` | CEFR (shared id) |
| `structuring-an-argument` | phrasing | Essay and talk structure | — | `argument-connectors` | CEFR (shared id) |
| `verb-noun-collocations` | phrasing | Fixed noun-verb pairs | — | `word-building` | CEFR (shared id) |
| `professional-writing-register` | register | Work emails, reports and the business honorific conventions | — | `formal-register`, `written-connectives` | CEFR (shared id) |
| `news-broadcast-style` | register | The hapnida style and written syntax of TV news, and the clipped style of headlines | — | `hapnida-style`, `news-and-media-vocab` | ISC level 4 [I] |
| `workplace-honorifics` | register | Titles with 님, speaking about a superior to a superior, and the softer modern office norms | 팀장님 [I] | `honorific-vocabulary` | Sohn 1999 [I] |
| `nuanced-connectives-c1` | grammar | -느라고, -길래, -더니, -다가는 and -는 바람에 for excuses, discovered reasons, observed change, warnings and unexpected causes (re-levelled from C1 to B2 on 9 Dec 2026; the id is kept) | — | `written-connectives` | ISC level 3–4 [I]; re-levelled C1 → B2 (resolver, 9 Dec 2026) |
| `exclamatory-and-rhetorical-endings` | grammar | -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다 for disbelief, impossibility, approximation and limitation (re-levelled from C1 to B2 on 9 Dec 2026) | — | `spoken-endings-geodeun-janayo` | ISC level 3–4 [I]; re-levelled C1 → B2 (resolver, 9 Dec 2026) |
| `near-miss-and-pretence` | grammar | A near miss in the past with -(으)ㄹ 뻔했다, and pretending with -(으)ㄴ/는 척하다 (and 체하다, recognised) in stories and complaints | -(으)ㄹ 뻔하다, -는 척하다 [I] | `relative-clauses-neun-eun-eul`, `past-tense-ass-eoss` | ISC level 3–4 [I] |
| `worth-eul-manhada` | grammar | Recommending and evaluating (worth seeing, bearable, edible enough) in reviews and advice | -(으)ㄹ 만하다 [I] | `relative-clauses-neun-eun-eul` | ISC level 3–4 [I] |
| `while-at-it-neun-gime` | grammar | Doing something extra because the occasion is there, with -(으)ㄴ/는 김에, frequent in everyday plans and offers | -는 김에 [I] | `relative-clauses-neun-eun-eul` | ISC level 4 [I] |
| `additive-and-contrastive-neun-de-daga-banmyeon` | grammar | Adding a further point with -(으)ㄴ/는 데다(가) and setting two facts against each other with -(으)ㄴ/는 반면(에), in comparisons, reviews and arguments | -는 데다가, -는 반면에 [I] | `background-neunde` | ISC level 4 [I] |
| `assumption-eul-tenikka` | grammar | A reason based on an expectation (it will surely be so, so…) and the speaker's offer (I will, so you…), with -(으)ㄹ 텐데 kept in `counterfactual-and-hypothetical` | -(으)ㄹ 테니까 [I] | `reason-eunikka`, `conjecture-geot-gatda` | ISC level 4 [I] |

**Placement.** Passives and causatives as systems, written connectives and the news style
are ISC level 4 material [I]. The written plain style is read at B1 and produced here.
Session 8 added unreal conditions, -(으)ㄹ까 봐, the aspect auxiliaries, word order for focus and
zero reference across sentences; the -거든 conditional and -아/어 대다 parts are recognition
only *(judgement)*. The resolver re-levelled `nuanced-connectives-c1` (-느라고, -길래, -더니,
-다가는, -는 바람에) and `exclamatory-and-rhetorical-endings` (-다니, -(으)ㄹ 리가 없다, -는 셈이다,
-(으)ㄹ 뿐이다) from C1 to B2, as ISC 3–4 material [I], and added -(으)ㄹ 뻔하다 / -는 척하다,
-(으)ㄹ 만하다, -는 김에, -는 데다가 / -는 반면에 and -(으)ㄹ 테니까.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (2): `inevitability-gi-maryeonida`, `extreme-degree-eul-jigyeongida`.
- Vocabulary (6): `sajaseongeo-idioms`, `neologisms-and-abbreviations`, `hanja-in-headlines-recognition`, `academic-lexicon`, `proverbs-and-references`, `synonym-precision`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `regional-dialect-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `sajaseongeo-idioms` | vocabulary | Sino-Korean four-character idioms in news and speeches | — | `sino-korean-roots` | ISC level 5 [I] |
| `neologisms-and-abbreviations` | vocabulary | Clipped words and internet coinages that change fast; recognition only, attested in captions | — | `informal-messages` | Captions (judgement) |
| `hanja-in-headlines-recognition` | vocabulary | The single Chinese characters newspapers use in headlines for countries and parties; recognition only | 美, 中, 與野 [I] | `news-broadcast-style` | Newspaper usage [I] |
| `academic-lexicon` | vocabulary | Shared C1 id, Korean content: the Sino-Korean academic vocabulary of essays and lectures | — | `word-building` | CEFR (shared id) |
| `proverbs-and-references` | vocabulary | Shared C1 id, Korean content: 속담 and references to well-known films and dramas | — | `idioms` | CEFR (shared id) |
| `synonym-precision` | vocabulary | Shared C1 id, Korean content: native against Sino-Korean synonyms and their register | — | `word-building` | CEFR (shared id) |
| `expressive-intonation` | pronunciation | Intonation for surprise, sarcasm, whining (aegyo) and emphasis | — | `phrase-intonation-ko` | CEFR (shared id) |
| `debate-and-persuasion` | phrasing | Arguing a case in a panel or comment thread, with the indirect openings Korean debate expects | — | `structuring-an-argument` | CEFR (shared id) |
| `explaining-cultural-references` | phrasing | Explaining references to dramas, memes, history and holidays to outsiders | — | `proverbs-and-references` | CEFR (shared id) |
| `idiomatic-fluency` | phrasing | Using idioms and set phrases naturally in conversation, attested ones only | — | `idioms` | CEFR (shared id) |
| `irony-and-understatement` | phrasing | Recognising sarcasm and understatement, often carried by intonation and endings | — | `exclamatory-and-rhetorical-endings`, `ending-gunyo-and-ne` | CEFR (shared id) |
| `steering-a-discussion` | phrasing | Leading a meeting or group chat while respecting seniority | — | `facilitating-a-discussion` | CEFR (shared id) |
| `storytelling-and-anecdote` | phrasing | Telling anecdotes the way variety-show guests do, with recalled-past endings | — | `retrospective-deon-production` | CEFR (shared id) |
| `synthesis-of-sources` | phrasing | Combining several articles or clips into one account | — | `relaying-detailed-arguments` | CEFR (shared id) |
| `wordplay-and-humour` | phrasing | Puns on Sino-Korean homophones, captions in variety shows and online jokes | — | `neologisms-and-abbreviations` | CEFR (shared id) |
| `written-cohesion` | phrasing | Linking a long text with written connectives and the plain style | — | `written-connectives` | CEFR (shared id) |
| `register-switching` | register | Moving between banmal, haeyo and hapnida in one conversation, as natives do for effect | — | `banmal-production`, `formal-register` | CEFR (shared id) |
| `online-tone-and-register` | register | Community and comment styles, the noun-ending -음 style, and aggressive online styles recognised | — | `informal-messages` | CEFR (shared id) |
| `strong-language-awareness` | register | Recognising swearing and insults in film and online, never produced in tasks; recognition only | — | `banmal-production` | CEFR (shared id) |
| `literary-and-journalistic-register` | register | Editorials, columns and modern fiction | — | `plain-written-style` | CEFR (shared id) |
| `regional-dialect-recognition` | register | Recognising Gyeongsang (Busan, Daegu) and Jeolla speech in film and variety shows, with their pitch and endings; recognition only | — | `banmal-recognition` | Dialect descriptions [I] |
| `inevitability-gi-maryeonida` | grammar | General truths and what naturally happens, in essays, advice and commentary, with -기 마련이다 and -는 법이다 | -기 마련이다, -는 법이다 [I] | `nominalisers-gi-geot`, `written-connectives` | ISC level 5 [I] |
| `extreme-degree-eul-jigyeongida` | grammar | Extreme degree with -(으)ㄹ 지경이다 (to the brink of), near-total action with -다시피 하다 (practically live there), and -다시피 as you know | -(으)ㄹ 지경이다, -다시피 [I] | `degree-and-extent` | ISC level 5 [I] |

**Placement.** Dialect recognition, comment culture and neologisms belong here because the
feed's fastest media use them. `neologisms-and-abbreviations`, `strong-language-awareness`,
`regional-dialect-recognition` and `hanja-in-headlines-recognition` are recognition only.
C1 grammar is now -기 마련이다 / -는 법이다 and -(으)ㄹ 지경이다 / -다시피 하다 (ISC level 5 [I]),
after the two former C1 grammar concepts moved to B2.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (2): `literary-grammar-recognition`, `written-concessives-eundeul-geonman`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `northern-standard-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `literary-grammar-recognition` | grammar | Older and literary endings in historical drama, classic fiction and poetry, and the two middle speech levels heard there and from older speakers: 하오체 (-오, -소) and 하게체 (-네, -게), with the 해라체 imperative -아라/-어라 and -거라; recognition only | — | `literary-and-journalistic-register` | Sohn 1999 [I] |
| `connotation-and-nuance` | vocabulary | Shared C2 id: connotation of native, Sino-Korean and loan synonyms | — | `synonym-precision` | CEFR (shared id) |
| `rare-and-literary-lexicon` | vocabulary | Shared C2 id: rare and literary words | — | `academic-lexicon` | CEFR (shared id) |
| `prosody-for-precision` | pronunciation | Using phrasing and pitch to separate meanings in long sentences | — | `expressive-intonation` | CEFR (shared id) |
| `regional-accents` | pronunciation | Following fast regional speech, including Jeju speech in subtitled clips; recognition only | — | `regional-dialect-recognition` | CEFR (shared id) |
| `allusion-and-wordplay` | phrasing | Allusions to classics, proverbs and current memes, and layered wordplay | — | `wordplay-and-humour` | CEFR (shared id) |
| `building-consensus` | phrasing | Building agreement in a hierarchical group without anyone losing face | — | `steering-a-discussion` | CEFR (shared id) |
| `explaining-how-a-text-works` | phrasing | Explaining slant, framing and register in Korean news and essays | — | `synthesis-of-sources` | CEFR (shared id) |
| `fine-modification` | phrasing | Fine shades of certainty and attitude through endings and hedges | — | `hedging-and-nuance` | CEFR (shared id) |
| `genre-conventions` | phrasing | Conventions of cover letters, condolence messages, speeches and columns | — | `written-cohesion` | CEFR (shared id) |
| `managing-online-friction` | phrasing | Calming a heated comment thread or group chat | — | `online-tone-and-register` | CEFR (shared id) |
| `self-repair-and-restructuring` | phrasing | Restructuring a sentence mid-way when the verb-final order traps you | — | `idiomatic-fluency` | CEFR (shared id) |
| `social-meaning-of-variation` | register | What dialect, speech level and loanword choices say about age, region and stance | — | `register-switching`, `regional-dialect-recognition` | CEFR (shared id) |
| `institutional-and-diplomatic-register` | register | Official statements, ceremonies and diplomatic Korean | — | `professional-writing-register` | CEFR (shared id) |
| `cross-cultural-mediation` | register | Mediating between Korean and other cultures on hierarchy, age and directness | — | `explaining-cultural-references` | CEFR (shared id) |
| `northern-standard-recognition` | register | Recognising the vocabulary, spelling and loanword differences of the northern standard (문화어) heard in news and defector interviews; recognition only | — | `social-meaning-of-variation` | Comparative descriptions [I] |
| `written-concessives-eundeul-geonman` | grammar | The concessive and additive endings of essays, editorials and literary prose, understood in reading and used in formal writing tasks | -(으)ㄴ들, -건만, -거니와, -(으)ㄹ망정 [I] | `concession-deorado-eundedo`, `literary-and-journalistic-register` | ISC level 6 [I]; Sohn 1999 [I] |

**Placement.** `literary-grammar-recognition`, `regional-accents` and
`northern-standard-recognition` are recognition only. `literary-grammar-recognition` is
grammar and needs the recognition-only exemption (§ Proving content and grading). It now also
covers recognition of the middle speech levels 하오체 and 하게체 (Sohn describes six levels;
Okiri produces three). `written-concessives-eundeul-geonman` is productive: understood in reading
and used in formal writing tasks.

---

## Script track (Pre-A1 / A1)

`validate.py` accepts only A1–C2, so the script track lives inside A1 with `script-` ids
(task rule; `validate.py` unchanged).

### Order and grouping

Letters are grouped by **frequency and confusability**, and every group is taught sound first
with real words *(judgement)*:

| Step | Concept | Letters and content | Why this order |
|---|---|---|---|
| 1 | `script-hangul-blocks` | The block idea with 아, 이, 우 (silent ㅇ) | One idea unlocks the rest |
| 2 | `script-basic-vowels` | ㅏ ㅓ ㅗ ㅜ ㅡ ㅣ, then ㅑ ㅕ ㅛ ㅠ | Six vowels cover most syllables [I] |
| 3 | `script-basic-consonants` | ㄱ ㄴ ㅇ ㄹ ㅅ ㄷ ㅈ ㅁ ㅂ ㅎ, then ㅋ ㅌ ㅍ ㅊ | Frequency first [I]; ㅋ ㅌ ㅊ taught as "plain plus a stroke", ㅍ as a related shape learnt on its own |
| 4 | `script-tense-consonants` | ㄲ ㄸ ㅃ ㅆ ㅉ | Doubled shapes are easy; the sounds are hard (`three-way-stop-contrast`) |
| 5 | `script-batchim-basics` | Finals and the seven final sounds | Needed for 한국, 있어요, 없어요 |
| 6 | `script-linking-resyllabification` | Final moves to the next vowel | The first reading-aloud rule |
| 7 | `script-compound-vowels` | ㅐ ㅔ, ㅘ ㅝ ㅟ ㅢ, ㅙ ㅚ ㅞ, ㅒ ㅖ | ㅐ/ㅔ and ㅙ/ㅚ/ㅞ are spelling distinctions only in Seoul speech |
| 8 | `script-confusable-letters` | Minimal pairs across the sets | Confusability drills after all letters are known |
| 9 | `script-sound-change-preview` | 합니다 [함니다] and ㅎ weakening | The two changes heard in every A1 clip |
| 10 | `script-handwriting-strokes`, `script-keyboard-input` | Tracing and typing | Writing comes after reading |
| 11 | `script-reading-fluency` | The gate | Reading aids switch off |

Two-letter finals (`script-double-batchim`) wait for A2; only 있어요 and 없어요 are learnt as
words at A1.

### Reading aids and when they fade

The default is **Hangul with audio, and romanisation only inside the script track**
*(judgement)*. Romanisation is a crutch that slows Hangul reading, and Hangul is learnable fast
[I].
1. **Script track lessons:** Revised Romanization shown under new letters for their first
   three exposures; each letter's romanisation hides once that letter is proved in two
   recognition items *(judgement)*.
2. **Feed captions during the script track:** Hangul captions with a per-word romanisation layer
   **only** for words whose letters are not yet proved; tap-to-read always plays audio and can
   show romanisation on request.
3. **After `script-reading-fluency`:** no romanisation by default anywhere. Tap-to-read still
   offers audio, the Revised Romanization and a **pronunciation spelling** (how the word is said,
   in Hangul, as dictionaries print it: 같이 [가치]), which matters more than romanisation from
   A2 on.
4. **If mastery slips** (the learner misreads letters in later items), the per-letter layer
   comes back for that letter only.

### Finger tracing against recognition only

| Item | Practice | Why |
|---|---|---|
| The 24 basic letters | **Tracing**, then free writing | Every syllable uses them |
| The 5 doubled consonants | Tracing (one round) | Shapes are doubles of known letters |
| The 11 compound vowels | Tracing (one round) | Built from known parts |
| Syllable blocks: the 100 most frequent syllables in the frequency list | **Tracing** for proportions | Block layout is the real handwriting skill |
| Two-letter finals | Recognition only | Rare; typing is how learners produce them |
| Full words and sentences | Typing (`script-keyboard-input`), not tracing | Phones are how learners write Korean |

Stroke data, licences and the tracing engine are in `docs/languages/ko.md` §E.

---

## Vocabulary targets per level

**Method** (as `curriculum-map.md` §9 and `vocabulary-frequency-plan.md`): the thematic
concepts are the spine; vocabulary growth comes from a **spoken frequency list** fed through
tap-to-learn, reviews and micro-drills, most frequent first, with ranks kept server-side. The
corpora and licences are in `docs/languages/ko.md` §2 and the frequency plan, with its licence-checked
primary source, is `docs/curriculum/frequency/ko.md`.

| Level | Receptive target (cumulative words) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family, food, both number systems, counters, town, transport, the respect words |
| A2 | ~2,000 | Shopping and delivery, travel, health, routine, leisure, feelings, honorific vocabulary, loanwords |
| B1 | ~3,500 | Work and school, technology, housing and admin, Sino-Korean roots |
| B2 | ~6,000 | News, politics, economy, science, arts; word building |
| C1 | ~9,000+ | Academic Sino-Korean, four-character idioms, slang and neologisms for recognition |
| C2 | ~12,000+ | Literary and rare words, connotation |

**These are planning numbers, not research findings** [I]. Two checks are available:
- the NIKL 2003 learner list puts 982 words in grade A and 3,093 in grades A–B (982 + 2,111) [V NIKL list page, korean.go.kr/front_eng/down/down_02V.do?etc_seq=70, read 2026-12-09], close to
  the A1 and B1 targets here;
- TOPIK-aligned graded word lists, if found under a usable licence, would replace these.

**Counting.** Counts are of dictionary words (stems with -다 for verbs and adjectives), with
particles and endings counted as grammar, not vocabulary *(judgement)*. Native and
Sino-Korean numbers are pinned as hand lists.

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Seven monophthongs in Seoul speech in practice: /i e a o u ʌ ɯ/, with ㅐ and ㅔ
merged and ㅚ and ㅟ usually said as diphthongs [I]. Contrasts that learners merge: ㅓ/ㅗ and
ㅡ/ㅜ (`korean-vowel-contrasts`).

**Consonants** [I]:
- **Stops and affricates in three series** (plain, aspirated, tense): ㄱ ㅋ ㄲ, ㄷ ㅌ ㄸ, ㅂ ㅍ ㅃ,
  ㅈ ㅊ ㅉ; plain stops voice between voiced sounds. In younger Seoul speech the plain and
  aspirated series differ mainly in the pitch of the following vowel (`three-way-stop-contrast`).
- **Fricatives:** ㅅ ㅆ and ㅎ; ㅅ before ㅣ is palatal.
- **Nasals** ㄴ ㅁ ㅇ (ng), with ㅇ silent as an initial.
- **One liquid** ㄹ: a flap initially and between vowels, [l] finally and doubled
  (`liquid-l-and-flap`).
- **Finals** are unreleased and reduce to seven sounds (`script-batchim-basics`).

**Sound changes between spelling and speech** are a large part of Korean pronunciation and of
listening: linking, nasalisation, tensification, aspiration, palatalisation, n-insertion and
liquidisation (A1 preview, A2–B1 concepts). The tap-to-read **pronunciation spelling** shows
them word by word.

**Prosody.** No lexical stress or tone in Seoul Korean. Speech is grouped into short accentual
phrases with a characteristic rising pattern, and the sentence-final ending carries the
melody (`phrase-intonation-ko`, `question-intonation`). Gyeongsang dialects use pitch accent
(C1–C2 recognition).

**What a transcript can and cannot score.** The speaking engine sees a recogniser's
transcript, not phones [I]:
- *Can be inferred, weakly:* a wrong series where it yields another word (불/풀/뿔); wrong vowel
  where it yields another word (어/오); wrong ending choice; missing linking where the
  recogniser outputs a different word. Only when decoding is not biased towards the expected
  answer.
- *Cannot be scored from a transcript:* ㅐ/ㅔ (merged), sound changes (the transcript is in
  spelling), aspiration and tenseness when the word is still recognised, pitch and phrasing.
- These need the pronunciation card's audio scoring (MMS or Omnilingual, owner decision), with
  Azure pronunciation assessment `ko-KR` available as a benchmark (`docs/languages/ko.md` §4).
  Reference audio is Seoul standard.

The full pronunciation and phoneme notes (inventory tables with sources, sound and spelling,
prosody, connected speech, varieties, one entry per pronunciation concept, speech technology) are
in `docs/curriculum/phonology/ko.md`.

---

## Contrast notes per native language

Notes on concepts, keyed by id, not new concepts. All are [I].

### English (en), including Korean-American heritage learners

- `sov-verb-final`, `relative-clauses-neun-eun-eul`: verb-final order and relative clauses
  before the noun reverse English order.
- `topic-particle-eun-neun`, `subject-particle-i-ga`, `topic-vs-subject-contrast`: no
  equivalent; the most persistent error at every level.
- `speech-levels-overview`, `honorific-si`, `address-terms-and-titles`: English "you" and one
  verb form for everyone; English speakers overuse 당신 and 너.
- `predicate-stem-and-dictionary-form`: adjectives conjugate; English speakers add a copula.
- `three-way-stop-contrast`: English has two series; plain stops are heard as aspirated or
  voiced. `korean-vowel-contrasts`: ㅓ and ㅡ do not exist in English.
- `script-*`: the main reading hurdle is block layout, not letter shapes.
- `loanwords-and-konglish`, `false-friends`: many English loans with shifted meaning or sound.
- **Heritage learners:** strong listening in banmal; gaps in hapnida, honorifics outside family
  and spelling of sound changes.

### Spanish (es)

- `korean-vowel-contrasts`: five Spanish vowels against seven Korean; ㅓ, ㅡ and ㅐ/ㅔ are new.
- `three-way-stop-contrast`: Spanish has a voicing contrast and no aspiration; all three series
  are new categories.
- `sov-verb-final`, `particle-dropping-in-speech`: Spanish also drops subjects (positive
  transfer for pronoun dropping), but word order and particles are new.
- `speech-levels-overview`: tú and usted map partly onto banmal and haeyo, but Korean marks
  respect in verb endings and words, not pronouns.
- `liquid-l-and-flap`: the Spanish tap transfers to intervocalic ㄹ.

### Chinese, Simplified (zh-Hans)

- `sino-korean-roots`, `word-building`, `sajaseongeo-idioms`: strong positive transfer; many
  Sino-Korean words are cognate, with regular sound correspondences.
- `three-way-stop-contrast`: Mandarin contrasts aspiration (helps with aspirated against plain)
  but has no tense series.
- `script-batchim-basics`, `liquid-l-and-flap`: Mandarin allows only nasal finals; Korean
  stop and ㄹ finals are new.
- `predicate-stem-and-dictionary-form`, all ending concepts: Mandarin has no inflection; the
  ending system is the main load.
- `sov-verb-final`, `relative-clauses-neun-eun-eul`: Mandarin relatives also precede the noun
  (positive transfer); Mandarin is verb-medial.
- `hanja-in-headlines-recognition`: readable at once.

### Hindi (hi)

- `sov-verb-final`, `particles-buteo-kkaji-ege-euro`: both languages are verb-final with
  postpositions (strong positive transfer).
- `three-way-stop-contrast`: Hindi has aspiration and voicing contrasts; the Korean tense series
  matches neither (often heard as unaspirated voiceless).
- `honorific-si`, `address-terms-and-titles`: Hindi's three-level address and जी map partly onto
  Korean respect, but Korean marks respect on the verb.
- `topic-particle-eun-neun`: Hindi has no topic marker.
- `liquid-l-and-flap`: Hindi distinguishes r and l; Korean has one liquid.

### Portuguese, Brazil (pt-BR)

- `korean-vowel-contrasts`: nasal vowels and vowel reduction do not transfer; ㅓ and ㅡ are new.
- `script-batchim-basics`: Brazilian speakers add epenthetic vowels after final consonants
  (also in loanwords: `loanwords-and-konglish`).
- `three-way-stop-contrast`: no aspiration in Portuguese.
- `speech-levels-overview`: você/o senhor map partly onto haeyo and honorifics.

### French (fr)

- `korean-vowel-contrasts`: French /ø œ/ do not help with ㅓ; French speakers may round ㅡ.
- `three-way-stop-contrast`: French has no aspiration.
- `phrase-intonation-ko`: both languages lack lexical stress; French phrase-final rises
  partly resemble Korean phrasing (some positive transfer).
- `speech-levels-overview`: tu/vous maps onto banmal against haeyo only partly.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** Proved by listening and multiple choice, never by typed or
   spoken production:
   - `neologisms-and-abbreviations`, `hanja-in-headlines-recognition`,
     `strong-language-awareness`, `regional-dialect-recognition`, `regional-accents`,
     `northern-standard-recognition`, `literary-grammar-recognition`.

   One of them is grammar (`literary-grammar-recognition`) and needs the same
   recognition-only exemption from the "one productive use" rule as `ln.md` §12 (granted for
   round 1 by the pass-3 notes; confirm for Korean).
   `banmal-recognition` and `retrospective-deon-recognition` are recognition at their level and
   become productive through `banmal-production` (B1) and `retrospective-deon-production`
   (B2).
2. **Speech-level grading.**
   - **Accept** haeyo everywhere it is polite enough; hapnida where haeyo is expected.
   - **Flag, don't fail:** hapnida commands to elders, missing -시- for an elder subject (A2+).
   - **Fail** only banmal to a stranger or an elder in a task that sets the relationship, with
     the social reason shown.
3. **Particles.** A dropped particle is accepted in casual tasks and flagged in formal writing;
   a wrong particle (이/가 for 을/를) is an error.
4. **Spelling tolerance.** Spacing never fails an answer; ㅐ/ㅔ, sound-change spellings
   (같이 written 가치), a missing or extra 사이시옷 and 두음법칙 slips are spelling notes, not grammar
   errors; chat spellings are accepted only
   in `informal-messages` tasks.
5. **Attestation for slang and idiom.** As `ln.md` §12: slang, idioms and neologisms come only
   from expressions attested in Okiri's captions or a cited source.

---

## Judgement calls to verify

1. **The script gate.** Script concepts are filed as pronunciation (outside level-up, D8), with
   an engine rule that A1 cannot complete before `script-reading-fluency`. The alternative is a
   new `script` category in `GapCategory`, which would change the validator and the app.
2. **A1 size (69, 13 in the script track) and A2 size (60).** If learners stall, move `can-eul-su-itda`,
   `adjectives-before-nouns` and `counters-and-native-numbers` to A2. If A2 stalls, move
   `alternatives-geona-ina`, `plural-deul`, `directional-compound-verbs` and
   `just-need-to-eumyeon-doeda` to B1.
3. **ISC placements** tagged [I], starting with: the past and future at A1; banmal
   recognition at A2 and production at B1; -는데 and -거든요 at B1; passives at B1/B2; the seven
   B1 rows labelled "ISC level 2; placed at B1" (-(으)니까, -(으)려고, -(으)면서, -아/어도,
   -기로 하다 / -게 되다, -아/어지다, -는 것 같다), the high-frequency ones of which could move to A2
   if A2 is split; the re-levelling of -느라고, -길래, -더니, -는 바람에, -다니 and -(으)ㄹ 리가 없다
   to B2; and -기 위해(서) at B1. The NIKL ISC grammar inventory, if it can be opened, settles
   these.
4. **The ISC-to-CEFR mapping** (level 1 = A1 … 5–6 = C1–C2) is mine; TOPIK and the ISC do
   not claim CEFR equivalence [I].
5. **Romanisation fade rule** (hide per letter after two correct recognitions) and the
   pronunciation-spelling layer from A2: test with learners.
6. **Vocabulary targets** (~3,500 at B1, ~6,000 at B2) are planning numbers.
7. **Heritage placement:** a heritage level check rather than A1; receptive level may run two
   bands above productive.
8. **Northern standard at C2:** respectful framing; check with a reviewer whether it belongs in
   the map at all or only in the feed.
9. **Konglish false friends** are keyed by English; other native languages need their own lists.
10. **What the transcript can score** assumes the recogniser is not biased towards the
    expected answer (`speaking-engine-design.md`).

Items 11–23 were added in the migration to `docs/languages/STANDARD.md` (9 December 2026): each is
a row with status `owner` in the disagreement log of `docs/curriculum/reviews/ko.md` (log number in
brackets).

11. **-기 위해(서) at B1 and the relabelled B1 rows** (D3, D4): re-level to A2 if the NIKL ISC
    grammar inventory or learner data says so; only a re-level note is needed.
12. **Removing unprovable prerequisites** (D6): `hapnida-style` no longer waits for
    `nasalisation-assimilation`, `irony-and-understatement` no longer waits for
    `expressive-intonation`; confirm this is acceptable under the "add only" rule.
13. **Per-concept mastery thresholds** beyond the profile defaults of `notes/ko.md` (D8).
14. **`cando.b2.phonology`** is cited only by the recognition concept `seoul-colloquial-sound-shifts`
    until the pronunciation card scores audio, unless recognition evidence is accepted (D9).
15. **Native-language error notes** for the B1–B2 grammar entries that still list generic errors
    (D12): settle at authoring time, ideally from learner-error data.
16. **Recognition-only list for the engine** (D14): `banmal-recognition`,
    `neologisms-and-abbreviations`, `hanja-in-headlines-recognition`, `strong-language-awareness`,
    `regional-dialect-recognition`, `regional-accents` and `northern-standard-recognition` must be
    on the engine's list beside `retrospective-deon-recognition` and `literary-grammar-recognition`.
17. **ISC placements** (D15): open the NIKL ISC grammar inventory (or a TOPIK-aligned list under a
    readable licence) and re-tag the Source column [V].
18. **Stale counts** (D16): `docs/curriculum/README.md` and `docs/languages/ko.md` still give 219
    concepts; the map has 263 (69/60/52/42/23/17), 235 counted for level-up.
19. **Leipzig download licence** (D17): internal cross-check only until `wortschatz-leipzig.de/usage`
    is read or the contact confirms CC BY 4.0 (`frequency/ko.md`).
20. **Feed evidence** (D18): the feed proves no concept today (`curriculum-map.md` item 3); B2–C2
    open tasks are lesson-only until a source-plus-free-response item exists.
21. **International age** (D19): 만 나이 as the legal standard since 2023 is [I]; check before the
    age items ship.
22. **Frequency primary** (D22): the interim primary (NIKL list, KOGL type 1) is not in the
    standard's allowed licence set, so FrequencyWords (CC BY-SA 4.0) became the primary and the
    NIKL list the companion; the owner may add KOGL type 1 (attribution only) to the allowed set.
23. **No native review** (D20): every Korean form in the map and notes is [I]; the two AI reviews
    are the only check, and none is promised.

---

## Sources

**Checked in this session (8 December 2026):**
- **NIKL, 한국어 학습용 어휘 목록** (learner vocabulary list, May 2003): 5,965 words, grades
  A/B/C (982, 2,111, 2,872), ranks from the 2002 frequency survey, Korea Open Government
  Licence type 1: https://www.korean.go.kr/front_eng/down/down_02V.do?etc_seq=70 (via search;
  re-read by the resolver and again by the evidence pass on 9 December 2026, KOGL type 1 statement present [V NIKL list page, korean.go.kr, read 2026-12-09]).
- **NIKL, 국제 통용 한국어 표준 교육과정** (International Standard Curriculum for Korean):
  development stages 2010–2017 and level grouping, through the NIKL newsletter
  https://www.korean.go.kr/nkview/nklife/2018_2/28_0202.pdf, full text read in the evidence pass on 9 December 2026 (levels 1-2 / 3-4 / 5-6 plus 6+; stages 2010-2017) [V NIKL 새국어생활 2018, korean.go.kr, read 2026-12-09].
- **NIKL Standard Korean Dictionary** https://stdict.korean.go.kr and NIKL
  https://www.korean.go.kr (HTTP 200 today).

**From knowledge, not checked [I]:** Sohn, H.-M. (1999) *The Korean Language*, CUP; Yeon, J.
& Brown, L. *Korean: A Comprehensive Grammar*, Routledge; the 1988 Hangeul orthography and
standard language rules (standard pronunciation rules); the loanword orthography; the Revised
Romanization of Korean (2000); Jun, S.-A. on Seoul Korean intonation; TOPIK level
descriptions.

**Repository documents:** `docs/curriculum/can-do.md`, `docs/curriculum-map.md`,
`docs/launch-languages.md`, `docs/redesign-pass3-notes.md` (non-Latin decisions),
`docs/curriculum/es.md` and `de.md` (format), `docs/curriculum/tl.md` (example-form column),
`docs/languages/ko.md` (engine, speech and sources).

---

## Completeness checklist

Coverage against the universal domains of `docs/languages/STANDARD.md` §3.3, read by the
acceptance suite (check C2). Built in the migration of 9 December 2026 from the interim
completeness check (the former `notes/ko.md` §1, items G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) and
this map. All 103 shared ids of `can-do.md` §2 are in the map, so no `shared:` row is needed.
Every domain has at least one concept, so no concept was added in the migration. One domain starts
after its latest level, with a `late:` reason (`g-reflexive-middle`). Concepts named in no domain
row and not shared are listed in `specific` rows (Korean-specific needs: connective endings,
sentence-final endings, honorific axes, bound-noun patterns, zero reference, the Sino-Korean
layer). Domain judgements that say "no …" (articles, gender, mood, future perfect, sequence of
tenses) are [I].

```coverage
g-nominal-classification | counters-and-native-numbers | No grammatical gender, noun class or animacy agreement [I]; the only classification of nouns is by the counter (classifier) they take with numerals
g-determiners-definiteness | demonstratives-i-geu-jeo, topic-particle-eun-neun, subject-particle-i-ga | No articles [I]; definiteness and specificity come from context, the demonstratives 이/그/저 and the topic against subject particles
g-number | counters-and-native-numbers, two-number-systems, plural-deul | Plural is optional (-들, A2); numerals take counters
g-personal-reference | personal-pronouns-ko, sov-verb-final, possessive-ui-and-je, address-terms-and-titles | Pro-drop everywhere; humble 저 against plain 나; "you" avoided and replaced by titles and kinship terms
g-present-nonpast | polite-haeyo-present, predicate-stem-and-dictionary-form, hapnida-style, plain-written-style | One non-past form per speech level
g-core-irregular-verbs | polite-haeyo-present, existence-itda-eopda, irregular-b-and-d, irregular-eu-reu-and-l, irregular-s-and-h | 하다 → 해요 and 있다/없다 at A1; the stem-irregular classes (ㅂ, ㄷ, ㅡ, 르, ㄹ, ㅅ, ㅎ) at A2–B1
g-copula-existential | copula-ieyo-yeyo, existence-itda-eopda | Copula for noun predicates (identity and classification); adjectives are predicates; 있다/없다 for location and existence
g-possession | possessive-ui-and-je, existence-itda-eopda | Have = 있다/없다 with the possessor as topic
g-negation-basic | negation-an-mot, long-negation-ji-anta, copula-ieyo-yeyo | Short 안/못, long -지 않다/-지 못하다, and 아니에요 for the copula
g-questions-basic | question-words-ko, question-intonation | Same ending for statement and question in haeyo; question words in situ
g-modification-basic | adjectives-before-nouns, predicate-stem-and-dictionary-form | Adjectives are descriptive verbs; attributive -(으)ㄴ before the noun, no agreement
g-space-basic | location-particle-e, action-place-eseo, directions-vocab, particles-buteo-kkaji-ege-euro | Postpositional particles plus position nouns (앞, 뒤, 위 …)
g-modality-basic | want-to-go-sipda, can-eul-su-itda | -고 싶다 and -(으)ㄹ 수 있다/없다 at A1
g-future-near | future-eul-geoyeyo | -(으)ㄹ 거예요 for plans and the near future
g-past-core | past-tense-ass-eoss | One past marker -았/었- (taught at A1)
g-past-aspect | progressive-go-itda, past-perfect-asseot, completive-a-beorida, retrospective-deon-recognition, retrospective-deon-production | Aspect is carried by auxiliary constructions, the discontinuous past -았/었었- and retrospective -더-, not by a second past tense
g-future-simple | conjecture-and-intent-gess, promise-eulgeyo | No separate future tense beyond -(으)ㄹ 거예요; -겠- (intention, conjecture) and the promissive -(으)ㄹ게요
g-object-reference | object-particle-eul-reul, particles-buteo-kkaji-ege-euro, humble-object-honorifics | No object pronouns or agreement; objects are marked by 을/를 and dropped when clear; object honorifics by verb choice
g-reflexive-middle | reflexive-jagi-jasin, change-of-state-ajida, passive-verbs-common | late: Korean has no reflexive verb morphology; the reflexive pronouns 자기/자신 and the -아/어지다 middle need the B1 connective and clause grammar, so they start at B1 *(judgement)*
g-imperative | please-juseyo-and-seyo, hapnida-style, banmal-production | -(으)세요 at A1, -(으)십시오 at A2, banmal -아/어 at B1
g-comparison | comparison-boda-deo, equality-mankeum-cheoreom, degree-and-extent | 보다 + 더, 제일/가장; 만큼, 처럼
g-adverbs | adverbs-ge-and-hi | Adverbs from adjectives with -게 and -히/-이
g-time-relations | time-clauses-ttae-jeon-hu, duration-dongan-eunji, progressive-go-itda, experience-eun-jeogi-itda, as-soon-as-jamaja | Since/for/ago with -(으)ㄴ 지, 동안; in progress with -고 있다
g-deixis | demonstratives-i-geu-jeo | Three-way 이/그/저
g-quantity | counters-ordinals-and-quantifiers, counters-and-native-numbers | Counters, ordinals and quantifiers
g-relative-basic | relative-clauses-neun-eun-eul, adjectives-before-nouns | Prenominal modifier clauses, no relative pronoun
g-necessity-obligation | obligation-aya-hada, just-need-to-eumyeon-doeda, permission-and-prohibition | -아/어야 하다/되다, -(으)면 되다, not having to with 안 -아/어도 되다
g-word-order-clauses | sov-verb-final, relative-clauses-neun-eun-eul, scrambling-afterthought-and-clefts | Strictly verb-final in main and subordinate clauses; modifiers precede heads; argument order free, marked by particles
g-case-system | topic-particle-eun-neun, subject-particle-i-ga, object-particle-eul-reul, location-particle-e, action-place-eseo, possessive-ui-and-je, particles-buteo-kkaji-ege-euro, particle-dropping-in-speech | Case is marked by postpositional particles from A1, with allomorphs after consonant and vowel
g-conditional-hypothesis | if-eumyeon, counterfactual-and-hypothetical | -(으)면 for real conditions (A2); unreal ones at B2
g-mood-intro | conjecture-and-intent-gess, conjecture-geot-gatda, sentence-endings-neyo-jiyo, ending-gunyo-and-ne | No subjunctive [I]; modal and evidential-like endings (-겠-, -는 것 같다, -네요, -군요) do the work
g-anteriority-past | past-perfect-asseot | -았/었었- marks a discontinuous or remote past, not sequence; sequence is carried by connectives
g-pronoun-system-extended | demonstratives-i-geu-jeo, question-words-ko, indefinites-and-negative-polarity, reflexive-jagi-jasin, possessive-ui-and-je | Demonstrative pronouns 이거/그거/저거, interrogatives that double as indefinites, possessive 제/내
g-relative-extended | relative-clauses-neun-eun-eul, retrospective-deon-recognition, retrospective-deon-production | No relative pronouns or prepositions; the full system is the tense–aspect choice of the modifier ending (-는, -(으)ㄴ, -(으)ㄹ, -던)
g-nonfinite-basic | nominalisers-gi-geot, connective-go-and, reason-sequence-aseo, try-and-experience-a-boda, doing-for-a-juda | Verb + verb patterns are connective (converb) endings plus auxiliaries, and the nominalisers -기 and -는 것
g-reported-speech-basic | reported-speech | The quotative -다고/-ㄴ/는다고/-(이)라고 and the contracted -대요/-래요
g-negation-extended | long-negation-ji-anta, indefinites-and-negative-polarity | Negative polarity items (아무도, 전혀, 밖에) with 안/못/없다
g-passive | passive-verbs-common, passive-suffixes, change-of-state-ajida | Lexical passives with -이/히/리/기- and -아/어지다
g-counterfactual-past | counterfactual-and-hypothetical, regret-eul-geol | -았/었더라면, -았/었을 텐데, -(으)ㄹ걸
g-mood-full | seems-na-boda-na-yo, retrospective-deon-production, spoken-endings-geodeun-janayo, exclamatory-and-rhetorical-endings, assumption-eul-tenikka | No mood category [I]; the evidential and epistemic ending system is completed at B2
g-reported-speech-full | reported-speech, embedded-question-neunji, belief-neun-jul-alda | Reported questions, commands and proposals (-(으)냐고, -(으)라고, -자고); embedded questions with -는지
g-future-anteriority | time-clauses-ttae-jeon-hu, conjecture-and-intent-gess, counterfactual-and-hypothetical | No future-perfect tense [I]; anteriority in the future is expressed with -(으)ㄴ 후에 / -기 전에 clauses and conjectural -겠- or -았/었을 텐데
g-causative | causative-suffixes | Lexical causatives with -이/히/리/기/우/구/추- and -게 하다
g-information-structure | topic-vs-subject-contrast, scrambling-afterthought-and-clefts, particles-do-man | Topic and focus by particles (은/는 vs 이/가), scrambling, afterthoughts and -는 것은 … 이다 clefts
g-nonfinite-advanced | nominal-ending-eum, aspectual-auxiliaries-b2, transfer-daga, purpose-dorok-and-ge | Nominal -음, auxiliary chains and the transferentive -다가; participles are the modifier forms of g-relative-basic
g-indefinites | indefinites-and-negative-polarity | Question words as indefinites (뭐, 누구, 어디), 아무
g-literary-forms | plain-written-style, written-connectives, literary-grammar-recognition | The plain written style from B1; older and literary endings (하오체, 하게체) recognised at C2
g-sequence-of-tenses | background-neunde, nuanced-connectives-c1, past-perfect-asseot | No sequence-of-tenses rule [I]: tense in a non-final clause is relative to the main clause, with past -았/었- inside connectives (-았/었는데, -았/었더니) where the event is anterior
g-formal-syntax | written-connectives, nominal-ending-eum, written-concessives-eundeul-geonman | Written connectives (-(으)며, -고자), nominal endings and the written concessives
g-aspectual-periphrases | try-and-experience-a-boda, progressive-go-itda, resultative-a-itda, completive-a-beorida, preparatory-a-nota-duda, aspectual-auxiliaries-b2 | Aspect and phase are carried by auxiliary verbs from A2
g-nominal-style | nominal-ending-eum, news-broadcast-style, word-building | Headline and report style with nominal endings and Sino-Korean compounds
p-segmental-inventory | three-way-stop-contrast, korean-vowel-contrasts, liquid-l-and-flap | Three stop series, ㅓ/ㅗ and ㅡ/ㅜ, one liquid
p-sound-spelling | script-batchim-basics, script-linking-resyllabification, script-sound-change-preview, script-double-batchim, nasalisation-assimilation, tensification, h-aspiration-and-weakening, palatalisation-and-n-insertion, liquidisation-and-rare-changes | Morphophonemic spelling: the stem keeps its shape and sound changes apply on top
p-alphabet-script | script-hangul-blocks, script-basic-vowels, script-basic-consonants, script-tense-consonants, script-compound-vowels, script-confusable-letters, script-handwriting-strokes, script-keyboard-input, script-reading-fluency, alphabet-and-spelling-aloud | Hangul script track inside A1, with the reading gate on script-reading-fluency
p-prosody-word | phrase-intonation-ko | No lexical stress or tone in Seoul Korean [I]; the accentual phrase is the unit; vowel length not taught
p-intonation | question-intonation, phrase-intonation-ko, expressive-intonation | Boundary tones on endings carry sentence type
p-connected-speech | script-linking-resyllabification, nasalisation-assimilation, tensification, seoul-colloquial-sound-shifts | Linking and the sound-change rules, then Seoul colloquial reductions
p-varieties | regional-accents, regional-dialect-recognition, northern-standard-recognition | Recognition only
r-address-system | speech-levels-overview, address-terms-and-titles, hapnida-set-phrases, honorific-si, banmal-recognition, banmal-production | Speech levels and honorifics; titles and kinship terms instead of "you"
r-spoken-vs-written | plain-written-style, particle-dropping-in-speech, spoken-endings-geodeun-janayo | Spoken endings and particle dropping against the plain written style
r-register-levels | speech-levels-overview, hapnida-style, register-switching | The speech-level scale and switching it
r-informal-and-youth | banmal-production, neologisms-and-abbreviations | Banmal among friends; youth and internet coinages recognised
v-variety-and-borrowing | loanwords-and-konglish, neologisms-and-abbreviations, northern-standard-recognition | Loanwords and Konglish from A2; northern vocabulary at C2
v-confusable-verbs | clothing-vocab, directional-compound-verbs | The wearing verbs by body part (입다, 신다, 쓰다, 끼다) and bring/take as 가져가다/가져오다
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab | Admin and institutional words, mostly Sino-Korean
specific | particles-hago-rang-wa, alternatives-geona-ina, but-jiman, purpose-eureo, reason-gi-ttaemune, reason-eunikka, intention-euryeogo, while-eumyeonseo, even-if-ado, purpose-gi-wihae, concession-deorado-eundedo, while-at-it-neun-gime, additive-and-contrastive-neun-de-daga-banmyeon | Clause linking by connective endings and noun-joining particles: coordination and adverbial subordination (cause, purpose, concession, simultaneity), which no universal domain names
specific | polite-yo-on-fragments, soft-questions-nayo-eunga, suggestions-eulkkayo-eupsida, preference-eullaeyo, worry-eulkka-bwa | Sentence-final endings and the politeness particle -요 on fragments
specific | honorific-vocabulary, workplace-honorifics | The subject and object honorific axes beyond address: honorific words and workplace honorifics
specific | know-how-eul-jul-alda, decide-and-become-ge-doeda, resolve-aya-getda, tendency-eun-pyeonida, near-miss-and-pretence, worth-eul-manhada, inevitability-gi-maryeonida, extreme-degree-eul-jigyeongida | Periphrastic modal and evaluative patterns built on bound nouns (줄, 편, 뻔, 만, 법, 지경) and auxiliaries
specific | ellipsis-and-zero-reference | Zero anaphora and ellipsis across sentences (pro-drop at discourse level)
specific | sino-korean-roots, sajaseongeo-idioms, hanja-in-headlines-recognition, mimetic-words, holidays-and-customs-vocab | The Sino-Korean layer and Hanja, ideophones, and culture-bound vocabulary
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Korean bundle loaded by language code; they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (69 concepts)

```concepts
script-hangul-blocks | How Hangul works: letters in syllable blocks | pronunciation | A1 | - | cando.a1.reading, cando.a1.writing, cando.a1.phonology | Hangul is an alphabet of 24 basic letters written in syllable blocks: an initial consonant, a vowel and sometimes a final; a block reads left to right, then top to bottom; a silent ieung fills an empty initial slot
script-basic-vowels | The ten basic vowel letters | pronunciation | A1 | script-hangul-blocks | cando.a1.reading, cando.a1.phonology | The six simple vowels and their y-glide partners; tall vowels sit to the right of the initial, flat vowels sit under it; taught sound first, with the stroke that marks the y-glide
script-basic-consonants | The fourteen basic consonant letters | pronunciation | A1 | script-hangul-blocks | cando.a1.reading, cando.a1.phonology | The basic consonants taught by shape family and frequency (ㄱ ㄴ ㅇ ㄹ ㅅ ㄷ ㅈ ㅁ ㅂ ㅎ first, then ㅋ ㅌ ㅍ ㅊ); ㅋ, ㅌ and ㅊ add a stroke to ㄱ, ㄷ and ㅈ for aspiration, and ㅍ is a related shape learnt on its own; ㅇ is silent as an initial and ng as a final
script-tense-consonants | The five doubled consonants | pronunciation | A1 | script-basic-consonants | cando.a1.reading, cando.a1.phonology | The doubled letters for the tense series, read as one tense sound, not two; recognised in blocks next to their plain and aspirated partners
script-compound-vowels | Compound vowel letters | pronunciation | A1 | script-basic-vowels | cando.a1.reading, cando.a1.phonology | The eleven compound vowels: ㅐ and ㅔ (said alike in Seoul speech), ㅒ ㅖ, the w-vowels and ㅢ, whose sound depends on position; ㅙ ㅚ ㅞ said alike
script-batchim-basics | Final consonants (batchim) and the seven final sounds | pronunciation | A1 | script-basic-consonants | cando.a1.reading, cando.a1.phonology | A final consonant is written under or after the vowel, and every final is said as one of seven sounds, so several letters sound alike at the end of a syllable
script-linking-resyllabification | Linking a final into the next syllable | pronunciation | A1 | script-batchim-basics | cando.a1.reading, cando.a1.listening, cando.a1.phonology | When a syllable ending in a consonant is followed by one starting with silent ㅇ, the final is said at the start of the next syllable; the first rule of reading aloud
script-confusable-letters | Letters that look or sound alike | pronunciation | A1 | script-basic-vowels, script-tense-consonants, script-compound-vowels | cando.a1.reading, cando.a1.listening, cando.a1.phonology | Minimal-pair reading and listening for the confusable sets: ㅓ/ㅗ, ㅜ/ㅡ, ㅐ/ㅔ, the plain, aspirated and tense triplets, ㅇ/ㅎ and ㄹ/ㄷ in handwriting
script-sound-change-preview | Spelling is not always sound: the first changes | pronunciation | A1 | script-linking-resyllabification | cando.a1.reading, cando.a1.listening, cando.a1.phonology | The few sound changes a beginner meets in every sentence, previewed for recognition: the nasalised polite ending and h weakening; the full rules come at A2
script-handwriting-strokes | Stroke basics and block proportions | pronunciation | A1 | script-basic-vowels, script-basic-consonants | cando.a1.writing | Strokes go top to bottom and left to right; ㅇ is one stroke from the top; letters shrink to fit a square block; practised by finger tracing over the letter and then the block
script-keyboard-input | Typing Hangul | pronunciation | A1 | script-basic-vowels, script-basic-consonants | cando.a1.writing, cando.a1.online | The standard two-set keyboard: consonants on the left, vowels on the right, Shift for doubled letters; the phone assembles blocks automatically; the ten-key layout recognised
script-reading-fluency | Reading without romanisation | pronunciation | A1 | script-linking-resyllabification, script-confusable-letters, script-sound-change-preview | cando.a1.reading, cando.a1.mediation | Decoding whole words, signs, menus and captions at speed with no romanisation; the checkpoint where reading aids switch off by default
alphabet-and-spelling-aloud | Letter names and spelling aloud | pronunciation | A1 | script-basic-consonants, script-basic-vowels | cando.a1.phonology, cando.a1.writing | The names of the consonant letters, spelling a name block by block, and writing foreign names in Hangul as natives do
three-way-stop-contrast | Plain, aspirated and tense consonants | pronunciation | A1 | script-tense-consonants | cando.a1.phonology, cando.a1.listening | The three-way contrast in stops and affricates; in Seoul speech pitch on the following vowel helps separate plain from aspirated and tense; scored at the pronunciation card
korean-vowel-contrasts | The vowels English speakers merge | pronunciation | A1 | script-basic-vowels, script-compound-vowels | cando.a1.phonology | ㅓ against ㅗ, ㅡ against ㅜ, and the ㅐ and ㅔ merger in Seoul speech (spelled apart, said alike)
liquid-l-and-flap | The liquid ㄹ: flap and l | pronunciation | A1 | script-batchim-basics | cando.a1.phonology | One letter, two sounds: a flap between vowels and at the start of a syllable, a clear l at the end of a syllable and when doubled
question-intonation | Rising intonation for questions | pronunciation | A1 | polite-haeyo-present | cando.a1.phonology, cando.a1.interaction | In the polite haeyo style a statement and a yes/no question have the same form; a final rise makes the question, a fall the statement
sov-verb-final | Verb-final order | grammar | A1 | - | cando.a1.grammar | The verb or adjective comes last; other phrases come before it in a flexible order marked by particles; subjects and objects are often left out when clear
copula-ieyo-yeyo | Being something: 이에요 and 예요 | grammar | A1 | sov-verb-final | cando.a1.grammar, cando.a1.speaking | The polite copula after a noun (이에요 after a consonant, 예요 after a vowel), its negative 아니에요, and 입니다 in fixed formal phrases
topic-particle-eun-neun | Topic particle 은/는 | grammar | A1 | sov-verb-final | cando.a1.grammar, cando.a1.speaking | Marks what the sentence is about and sets up a contrast; 은 after a consonant, 는 after a vowel; the A1 use is introducing yourself and changing topic
subject-particle-i-ga | Subject particle 이/가 | grammar | A1 | topic-particle-eun-neun | cando.a1.grammar | Marks the subject, especially new information and the subject of 있다, 없다 and adjectives; the irregular forms 제가, 내가, 누가
object-particle-eul-reul | Object particle 을/를 | grammar | A1 | sov-verb-final | cando.a1.grammar | Marks the direct object; often dropped in casual speech
particle-dropping-in-speech | Leaving particles out in speech | grammar | A1 | subject-particle-i-ga, object-particle-eul-reul | cando.a1.grammar, cando.a1.listening | Natives drop subject and object particles constantly in casual speech; learners hear it from day one and may do it in casual tasks; the grader never marks it wrong there
predicate-stem-and-dictionary-form | Verb and adjective stems | grammar | A1 | sov-verb-final | cando.a1.grammar | Every verb and adjective has a stem plus an ending; the dictionary form ends in -다; Korean adjectives conjugate like verbs, with no separate be
polite-haeyo-present | The polite haeyo style: present | grammar | A1 | predicate-stem-and-dictionary-form | cando.a1.grammar, cando.a1.speaking | The everyday polite ending -아요, -어요 or 해요 chosen by the stem's last vowel, with the vowel contractions natives always make
past-tense-ass-eoss | Past tense -았/었- | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.speaking, cando.a1.online | The past marker chosen by vowel harmony, with the same contractions as the present; enough to post what you did
future-eul-geoyeyo | Plans: -(으)ㄹ 거예요 | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.speaking | The everyday way to talk about plans and the future, said with a tense sound after the ㄹ
negation-an-mot | Short negation: 안 and 못 | grammar | A1 | polite-haeyo-present | cando.a1.grammar | 안 before the verb for not, 못 for cannot; with 하다 verbs it goes before 하다
existence-itda-eopda | There is, there isn't, have: 있다 and 없다 | grammar | A1 | subject-particle-i-ga, polite-haeyo-present | cando.a1.grammar, cando.a1.mediation | 있다 and 없다 for existence, location and possession, the commonest verbs in A1 exchanges
location-particle-e | Place, time and destination: 에 | grammar | A1 | existence-itda-eopda | cando.a1.grammar | 에 for where something is, where you are going and when something happens
action-place-eseo | Where an action happens: 에서 | grammar | A1 | location-particle-e | cando.a1.grammar | 에서 for the place of an action and for from a place; the 에 against 에서 choice
particles-do-man | Also and only: 도 and 만 | grammar | A1 | topic-particle-eun-neun | cando.a1.grammar | 도 replaces the subject or object particle for also; 만 for only
particles-hago-rang-wa | And, with: 하고, (이)랑, 와/과 | grammar | A1 | sov-verb-final | cando.a1.grammar | Joining nouns and saying with whom: 하고 and (이)랑 in speech, 와/과 in writing and news (recognised at A1)
possessive-ui-and-je | Possession: 의, 제 and 내 | grammar | A1 | sov-verb-final | cando.a1.grammar | The possessive 의 (said 에 and often dropped in speech), and the short forms 제 (my, polite) and 내 (my, casual)
demonstratives-i-geu-jeo | This, that, that over there | grammar | A1 | sov-verb-final | cando.a1.grammar | The three-way 이, 그, 저 before nouns, with 것 in the spoken forms 이거, 그거, 저거, and the place words 여기, 거기, 저기
question-words-ko | Question words | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.interaction | 뭐 (spoken for 무엇), 누구, 어디, 언제, 왜, 어떻게, 몇, 얼마, staying in place rather than moving to the front
want-to-go-sipda | Wanting to: -고 싶다 | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.speaking | Saying what you want to do; -고 싶어 하다 for what someone else wants
can-eul-su-itda | Can and cannot: -(으)ㄹ 수 있다/없다 | grammar | A1 | existence-itda-eopda | cando.a1.grammar | Ability and possibility with a fixed frame; 못 is the shorter everyday alternative
please-juseyo-and-seyo | Please: 주세요 and -(으)세요 | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.interaction | 주세요 after a noun to ask for something, and the polite command -(으)세요 learnt as a chunk for please do; honorific -시- as a system waits for A2
connective-go-and | And then: -고 | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.writing | Joining two clauses with -고 for and or and then
counters-and-native-numbers | Counters | grammar | A1 | two-number-systems | cando.a1.grammar, cando.a1.mediation | Native numbers with counters for things, people, age, hours and cups (개, 명, 살, 시, 잔, 병), with the shortened forms 한, 두, 세, 네, 스무
adjectives-before-nouns | Describing a noun: -(으)ㄴ | grammar | A1 | predicate-stem-and-dictionary-form | cando.a1.grammar, cando.a1.writing | An adjective before a noun takes -(으)ㄴ (있다 and 없다 words take -는); full relative clauses with verbs wait for A2
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life, from the spoken frequency list
two-number-systems | Two number systems | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Native Korean numbers (to 99) for counting things, age and hours; Sino-Korean numbers for money, dates, minutes, phone numbers and floors
numbers-time | Numbers, prices and time | vocabulary | A1 | two-number-systems | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Prices in won with 만 as the ten-thousand unit, dates, and telling the time with native hours and Sino-Korean minutes
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Family words, which differ by the speaker's gender for older siblings, and the honorific forms for others' families met at A2
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Common dishes, drinks and meals, and restaurant words
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects, including floor heating and shoes-off customs
colors-vocab | Colours | vocabulary | A1 | adjectives-before-nouns | cando.a1.vocabulary | Colour words as adjectives and as nouns with 색
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, and saying where something hurts
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Clothes and the different verbs for putting on by body part (입다, 신다, 쓰다)
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Weather, seasons and temperature words
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Shops, the convenience store, the subway, the bus stop, the hospital and their signs
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, location-particle-e | cando.a1.vocabulary | Left, right, front, behind, next to and straight on with position nouns and 에
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, and the habit of addressing people by job title
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days of the week, months as Sino-Korean numbers plus 월 (with the irregular 유월 and 시월), and year-month-day order
common-adjectives | Common adjectives | vocabulary | A1 | polite-haeyo-present | cando.a1.vocabulary | Frequent descriptive verbs and their opposites
common-verbs | Common verbs | vocabulary | A1 | polite-haeyo-present | cando.a1.vocabulary | The most frequent verbs, including the 하다 family that turns nouns into verbs
introducing-yourself | Introducing yourself | phrasing | A1 | copula-ieyo-yeyo, topic-particle-eun-neun, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, nationality, job and age (asked early in Korea to set speech levels), with the set phrases for nice to meet you
likes-and-dislikes | Likes and dislikes | phrasing | A1 | subject-particle-i-ga, object-particle-eul-reul, polite-haeyo-present | cando.a1.speaking, cando.a1.online | 좋아하다 with an object against 좋다 with a subject, and 싫어하다
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, please-juseyo-and-seyo, question-words-ko | cando.a1.interaction, cando.a1.listening | Ordering, buying at a convenience store, asking the price, paying by card and the cashier's set questions
simple-online-posts | Simple online posts | phrasing | A1 | past-tense-ass-eoss, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post about what you did or liked, a reaction to a post, and a sign-up form with family name first
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, existence-itda-eopda | cando.a1.mediation | Passing on a time, price, place or name from a sign, a message or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Greetings for any time of day, thanks, apologies and leave-taking that differ for the one leaving and the one staying, and bowing
speech-levels-overview | Speech levels: the map | register | A1 | polite-haeyo-present | cando.a1.interaction, cando.a1.listening | Korean grammar changes with the listener: haeyo for most adults, hapnida for formal and public speech, banmal for close friends and children; the learner speaks haeyo by default and hears all three (the older middle levels are recognised at C2)
hapnida-set-phrases | Fixed formal phrases | register | A1 | greetings-politeness | cando.a1.speaking, cando.a1.listening | The formal hapnida phrases everyone uses as chunks before the style is learnt: thanks, apologies, and the shop welcome 어서 오십시오 (recognised; the everyday welcome 어서 오세요 is haeyo-style and sits in greetings)
address-terms-and-titles | Names, titles and avoiding you | register | A1 | greetings-politeness | cando.a1.interaction | Addressing people by name plus 씨, by title (선생님, 사장님) or by kinship term (언니, 오빠, 이모); 너 and 당신 avoided with adults
personal-pronouns-ko | Personal pronouns: 저, 나, 우리, 저희 | grammar | A1 | sov-verb-final | cando.a1.grammar, cando.a1.speaking | The humble 저 and 저희 against plain 나 and 우리, the forms 제가 and 내가 before 가, 우리 for my with family, home and country, and why you and he or she are mostly replaced by names and titles; 저 forms produced at A1, 나 forms recognised until banmal is produced at B1
polite-yo-on-fragments | Polite 요 on short answers | grammar | A1 | polite-haeyo-present | cando.a1.grammar, cando.a1.interaction | The polite particle 요 added to a noun, adverb or particle phrase in short answers and follow-up questions, which keeps a fragment polite
```

### A2 (60 concepts)

```concepts
script-double-batchim | Two-letter finals | pronunciation | A2 | script-batchim-basics, script-linking-resyllabification | cando.a2.reading, cando.a2.phonology | Two-letter finals in frequent words: which letter is said before a consonant, and both before a vowel
nasalisation-assimilation | Nasalisation | pronunciation | A2 | script-sound-change-preview | cando.a2.phonology, cando.a2.listening | A stop before a nasal becomes a nasal: the rule behind the formal ending and many common words
tensification | Tensification | pronunciation | A2 | script-tense-consonants, script-batchim-basics | cando.a2.phonology, cando.a2.listening | A plain consonant becomes tense after a stop final, after the ㄹ of the future and relative endings, and in compounds, where the spelling often shows it with 사이시옷
h-aspiration-and-weakening | ㅎ: aspiration and weakening | pronunciation | A2 | script-batchim-basics | cando.a2.phonology, cando.a2.listening | ㅎ next to a plain stop makes it aspirated; ㅎ between voiced sounds weakens or disappears in normal speech
phrase-intonation-ko | Phrasing and rhythm | pronunciation | A2 | question-intonation | cando.a2.phonology | No lexical stress: Seoul speech groups words into short phrases with a rising pitch pattern; a final ending carries the sentence melody
honorific-si | The honorific -(으)시- | grammar | A2 | polite-haeyo-present, past-tense-ass-eoss | cando.a2.grammar, cando.a2.speaking | Raising the subject: -(으)세요 and -(으)셨어요 for what an older or respected person does or is
honorific-vocabulary | Honorific words and 께서, 께 | grammar | A2 | honorific-si | cando.a2.grammar, cando.a2.vocabulary | Special honorific verbs and nouns, and the honorific particles; heard daily in service and family talk
hapnida-style | The formal hapnida style | grammar | A2 | polite-haeyo-present | cando.a2.grammar, cando.a2.listening | Statements -(스)ㅂ니다, questions -(스)ㅂ니까, and their past; produced in presentations, announcements and service roles, heard in news
long-negation-ji-anta | Long negation -지 않다 and -지 못하다 | grammar | A2 | negation-an-mot | cando.a2.grammar, cando.a2.writing | The longer negative, more common in writing and formal speech; -지 마세요 for don't
irregular-b-and-d | ㅂ and ㄷ irregular predicates | grammar | A2 | polite-haeyo-present | cando.a2.grammar | ㅂ becomes 우 and ㄷ becomes ㄹ before a vowel in many common words
irregular-eu-reu-and-l | ㅡ, 르 and ㄹ stems | grammar | A2 | polite-haeyo-present | cando.a2.grammar | ㅡ drops before 아/어, 르 doubles its ㄹ, and ㄹ stems lose ㄹ before ㄴ, ㅂ and ㅅ
progressive-go-itda | Ongoing actions: -고 있다 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | An action in progress, and a state that results from putting on clothes
reason-sequence-aseo | Because and then: -아서/어서 | grammar | A2 | polite-haeyo-present | cando.a2.grammar, cando.a2.writing | Reason (never with commands or suggestions) and sequence of linked actions; the set 미안해서, 반가워서
but-jiman | But: -지만 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | Contrast between two clauses, and the spoken alternatives 근데 and 그런데
if-eumyeon | If and when: -(으)면 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | Conditions and habitual when
purpose-eureo | Going to do: -(으)러 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | Purpose with a verb of going or coming
try-and-experience-a-boda | Trying: -아/어 보다 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | Trying something, and the past form for having tried
doing-for-a-juda | Doing for someone: -아/어 주다 | grammar | A2 | please-juseyo-and-seyo | cando.a2.grammar, cando.a2.interaction | Doing a favour, and the polite request -아/어 주세요
obligation-aya-hada | Must: -아/어야 하다/되다 | grammar | A2 | polite-haeyo-present | cando.a2.grammar | Obligation, with 되다 the more common spoken form
permission-and-prohibition | Allowed and not allowed | grammar | A2 | if-eumyeon | cando.a2.grammar, cando.a2.interaction | Permission -아/어도 되다, prohibition -(으)면 안 되다, and not having to with 안 -아/어도 되다
suggestions-eulkkayo-eupsida | Shall we and let's | grammar | A2 | polite-haeyo-present | cando.a2.grammar, cando.a2.interaction | -(으)ㄹ까요 for shall we or shall I, -아/어요 as let's, and -(으)ㅂ시다 recognised as formal and blunt to elders
sentence-endings-neyo-jiyo | Spoken endings -네요 and -지요/죠 | grammar | A2 | polite-haeyo-present | cando.a2.grammar, cando.a2.listening | Two of the most frequent spoken endings: -네요 for noticing or reacting, -죠 for seeking agreement or confirming
promise-eulgeyo | I'll do it: -(으)ㄹ게요 | grammar | A2 | future-eul-geoyeyo | cando.a2.grammar, cando.a2.interaction | Promising or announcing what you will do for the listener, against the plain future
relative-clauses-neun-eun-eul | Relative clauses | grammar | A2 | adjectives-before-nouns, past-tense-ass-eoss | cando.a2.grammar, cando.a2.reading | Verbs before nouns: -는 for now, -(으)ㄴ for past, -(으)ㄹ for future or unrealised
nominalisers-gi-geot | Turning verbs into nouns: -기 and -는 것 | grammar | A2 | relative-clauses-neun-eun-eul | cando.a2.grammar | -는 것 and its spoken 거 for doing something, and -기 in fixed frames like hobbies and difficulty
comparison-boda-deo | Comparing | grammar | A2 | subject-particle-i-ga | cando.a2.grammar | 보다 (더) for comparisons and 제일 or 가장 for the most
time-clauses-ttae-jeon-hu | When, before, after | grammar | A2 | relative-clauses-neun-eun-eul | cando.a2.grammar, cando.a2.speaking | -(으)ㄹ 때, -기 전에, -(으)ㄴ 후에 or 다음에 for ordering events
particles-buteo-kkaji-ege-euro | From, until, to someone, by means of | grammar | A2 | location-particle-e | cando.a2.grammar | 부터 and 까지, 에게 and spoken 한테, and (으)로 for means, direction and choice
experience-eun-jeogi-itda | Have you ever: -(으)ㄴ 적이 있다 | grammar | A2 | relative-clauses-neun-eun-eul, existence-itda-eopda | cando.a2.grammar, cando.a2.speaking | Past experience
shopping-money-vocab | Shopping and money | vocabulary | A2 | - | cando.a2.vocabulary | Prices, discounts, card and transfer payment, sizes and refunds
travel-transport-vocab | Travel and transport | vocabulary | A2 | - | cando.a2.vocabulary | Subway lines and transfers, buses, taxis, the transit card and directions by exit number
health-vocab | Health | vocabulary | A2 | - | cando.a2.vocabulary | Symptoms, the pharmacy and the clinic; where it hurts with 아프다
daily-routine-vocab | Daily routine | vocabulary | A2 | - | cando.a2.vocabulary | Getting up, commuting, meals, work and sleep
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | - | cando.a2.vocabulary | Hobbies, baseball and football, hiking, karaoke rooms and PC rooms
describing-people | Describing people | vocabulary | A2 | - | cando.a2.vocabulary | Appearance and character, with -게 생기다 recognised
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Emotion adjectives and the -아/어하다 form for other people's feelings
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Mountains, sea, seasons and common animals
loanwords-and-konglish | Loanwords and Konglish | vocabulary | A2 | script-reading-fluency | cando.a2.vocabulary, cando.a2.reading | English loanwords respelled in Hangul and Korean-made English words, with how their sounds change
everyday-connectors | Everyday connectors | phrasing | A2 | reason-sequence-aseo, but-jiman | cando.a2.speaking, cando.a2.writing | 그리고, 그래서, 그런데 (spoken 근데), 그러면 (spoken 그럼) at the start of a sentence
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | suggestions-eulkkayo-eupsida, time-clauses-ttae-jeon-hu | cando.a2.interaction | Inviting, suggesting a time, accepting and the indirect way of saying no
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Delivery apps, online orders, booking forms and identity verification steps
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short message, notice or announcement
group-task-language | Language for group tasks | phrasing | A2 | suggestions-eulkkayo-eupsida | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting and agreeing in a small group
polite-requests | Polite requests | register | A2 | doing-for-a-juda, honorific-si | cando.a2.interaction | Softening requests with -아/어 주시겠어요, 혹시 and 좀
informal-messages | Informal messages | register | A2 | polite-haeyo-present | cando.a2.online, cando.a2.writing | Messenger style: ㅋㅋ and ㅎㅎ, consonant-only abbreviations, 넹 and 네넹, and polite haeyo even in quick texts to non-friends
banmal-recognition | Recognising banmal | register | A2 | speech-levels-overview | cando.a2.listening | The casual style heard in dramas, variety shows and songs: -아/어, -야 after nouns, -니? and -자, and 너, 나, 내가; understood, not yet produced
conjecture-and-intent-gess | -겠-: intention, guess and set phrases | grammar | A2 | future-eul-geoyeyo | cando.a2.grammar, cando.a2.listening | The pre-final ending -겠- for the speaker's intention, for a guess from what is seen or heard, and in the fixed polite phrases of service talk and the formal style
indefinites-and-negative-polarity | Nobody, nothing, only: 아무, 밖에, 전혀 | grammar | A2 | negation-an-mot, question-words-ko | cando.a2.grammar | Question words used as indefinites (something, someone, somewhere), 아무도 and 아무것도 with a negative, 밖에 with a negative for only, and the negative-only adverbs 전혀, 별로 and 절대
equality-mankeum-cheoreom | As much as, like: 만큼, 처럼, 같이 | grammar | A2 | comparison-boda-deo | cando.a2.grammar | Equality and likeness with the particles 만큼, 처럼 and 같이, and the predicates 같다 and 비슷하다
counters-ordinals-and-quantifiers | More counters, ordinals and quantifiers | grammar | A2 | counters-and-native-numbers | cando.a2.grammar, cando.a2.vocabulary | The next counters (마리, 권, 장, 대, 번, 층, 벌, 켤레), Sino-Korean counters for money, minutes and floors, ordinals with 째 and 번째, and the quantifiers 다, 모두, 여러, 몇 with their positions
directional-compound-verbs | Coming and going: compound motion verbs | grammar | A2 | particles-buteo-kkaji-ege-euro | cando.a2.grammar, cando.a2.speaking | Motion verbs built on 가다 and 오다 (in, out, up, down, back) and the choice of 가다 or 오다 by where the speaker is
duration-dongan-eunji | How long and how often | grammar | A2 | time-clauses-ttae-jeon-hu | cando.a2.grammar, cando.a2.speaking | Duration with 동안 and -는 동안, time since with -(으)ㄴ 지 plus 되다, 만에 for after a gap, and frequency with 번 and 마다
alternatives-geona-ina | Or: -거나 and (이)나 | grammar | A2 | connective-go-and | cando.a2.grammar | Alternatives between clauses with -거나 and between nouns with (이)나 and 아니면, and (이)나 for about or as many as
know-how-eul-jul-alda | Knowing how: -(으)ㄹ 줄 알다/모르다 | grammar | A2 | can-eul-su-itda | cando.a2.grammar, cando.a2.speaking | Learned skills such as cooking, driving or a language, against -(으)ㄹ 수 있다 for possibility
adverbs-ge-and-hi | Making adverbs: -게, -이, -히 | grammar | A2 | adjectives-before-nouns | cando.a2.grammar, cando.a2.writing | Adverbs from descriptive verbs with -게, the lexical adverbs in -이 and -히, and frequent irregular adverbs learnt as words
preference-eullaeyo | Feel like, would you: -(으)ㄹ래요 | grammar | A2 | future-eul-geoyeyo | cando.a2.grammar, cando.a2.interaction | Asking and saying what someone feels like doing, offers and choices among equals, and why it sounds too direct to a senior
plural-deul | The optional plural -들 | grammar | A2 | sov-verb-final | cando.a2.grammar | Nouns are number-neutral; -들 marks plurality mainly for people and when it matters, and attaches to other words in speech; overusing it sounds foreign
holidays-and-customs-vocab | Holidays and customs | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary, cando.a2.reading | The lunar holidays 설날 and 추석 with their foods and rituals, birthdays and the first birthday 돌, and the words for lunar and solar dates
reason-gi-ttaemune | Because of: N 때문에, -기 때문에 | grammar | A2 | nominalisers-gi-geot | cando.a2.grammar, cando.a2.speaking | Reason with a noun (N 때문에) or a clause (-기 때문에), its neutral-to-formal feel against -아서, and the constraint that it does not end in a command or suggestion
just-need-to-eumyeon-doeda | All you need is: -(으)면 되다 | grammar | A2 | if-eumyeon | cando.a2.grammar, cando.a2.interaction | Saying what is enough or what to do (you just have to), asking how to do something with 어떻게 하면 되다, and the contrast with -아/어야 하다
```

### B1 (52 concepts)

```concepts
palatalisation-and-n-insertion | Palatalisation and n-insertion | pronunciation | B1 | nasalisation-assimilation | cando.b1.phonology, cando.b1.listening | A final ㄷ or ㅌ before a grammatical ending or particle beginning with 이 (and ㄷ before 히) becomes ㅈ or ㅊ, but not inside a single morpheme; an n sound is inserted in some compounds, often where 사이시옷 is written
liquidisation-and-rare-changes | Liquidisation and the remaining sound changes | pronunciation | B1 | nasalisation-assimilation, liquid-l-and-flap | cando.b1.phonology | ㄴ next to ㄹ becomes ㄹ, and the rarer changes of Sino-Korean words
topic-vs-subject-contrast | Topic or subject: the real distinction | grammar | B1 | subject-particle-i-ga, topic-particle-eun-neun | cando.b1.grammar, cando.b1.reading | New against known information, contrast, the subject inside a subordinate clause, and question words with 이/가
reported-speech | Reported speech | grammar | B1 | hapnida-style, plain-written-style | cando.b1.grammar, cando.b1.mediation | Quoting statements (-다고 after adjectives and the past, -ㄴ/는다고 after action verbs in the present, -(이)라고 after nouns), questions (-(으)냐고), suggestions (-자고) and commands (-(으)라고, with 달라고 and 주라고), built on the plain style; and the spoken contractions -대요, -ㄴ/는대요, -(이)래요, -냬요, -재요 and -래요 that natives use far more than the full forms
background-neunde | Background and softening: -는데 | grammar | B1 | relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.speaking | One of the most frequent spoken endings: giving background, contrasting, and ending a sentence softly with -는데요
reason-eunikka | Because: -(으)니까 | grammar | B1 | reason-sequence-aseo | cando.b1.grammar | Reason that can go with commands and suggestions, and its feel against -아서
conjecture-geot-gatda | It seems: -(으)ㄴ/는/(으)ㄹ 것 같다 | grammar | B1 | relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.speaking | Guessing, and softening your own opinion, as natives do constantly
intention-euryeogo | Intending: -(으)려고 (하다) | grammar | B1 | polite-haeyo-present | cando.b1.grammar | Intention and purpose
while-eumyeonseo | While: -(으)면서 | grammar | B1 | polite-haeyo-present | cando.b1.grammar | Two actions at once by the same person
even-if-ado | Even if: -아/어도 | grammar | B1 | permission-and-prohibition | cando.b1.grammar | Concession
decide-and-become-ge-doeda | Decided and ended up: -기로 하다, -게 되다 | grammar | B1 | nominalisers-gi-geot | cando.b1.grammar, cando.b1.speaking | Deciding and how things came about
change-of-state-ajida | Becoming: -아/어지다 | grammar | B1 | polite-haeyo-present | cando.b1.grammar | Change of state with adjectives
spoken-endings-geodeun-janayo | -거든요 and -잖아요 | grammar | B1 | sentence-endings-neyo-jiyo | cando.b1.grammar, cando.b1.interaction | Explaining with -거든요 and appealing to shared knowledge with -잖아요; frequent in every conversation
ending-gunyo-and-ne | Realising: -군요, -구나, -네 | grammar | B1 | sentence-endings-neyo-jiyo | cando.b1.grammar, cando.b1.listening | Reactions of realisation in polite and casual speech
passive-verbs-common | Common passive verbs | grammar | B1 | polite-haeyo-present | cando.b1.grammar, cando.b1.reading | The frequent lexical passives learnt as words: seen, heard, opened, closed, sold
irregular-s-and-h | ㅅ and ㅎ irregular predicates | grammar | B1 | irregular-b-and-d | cando.b1.grammar | ㅅ dropping before a vowel, and the colour and demonstrative ㅎ adjectives
retrospective-deon-recognition | Recalled past: -던 and -더라고요 | grammar | B1 | relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.listening | Recognising -더라고요 (I noticed that) and -던 (that used to); produced at B2
work-and-study-vocab | Work and study | vocabulary | B1 | - | cando.b1.vocabulary | Company ranks, school stages, the exam calendar and job hunting
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary | Apps, messengers, streaming and online services
housing-vocab | Housing | vocabulary | B1 | - | cando.b1.vocabulary | The key-money and monthly-rent systems, studio flats and apartment complexes
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Banks, the foreign residence card, phone contracts and the health insurance office
false-friends | False friends and Konglish traps | vocabulary | B1 | loanwords-and-konglish | cando.b1.vocabulary | Loanwords whose meaning shifted, keyed by native language (for English speakers, words such as 원룸, 아르바이트, 파이팅)
sino-korean-roots | Sino-Korean roots | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | About half the dictionary is Sino-Korean; recognising frequent roots (학, 생, 국, 인, 대) speeds vocabulary growth, including the initial-sound rule (두음법칙) that gives one root two spellings (녀/여, 력/역); no Chinese characters required
spoken-fillers | Spoken fillers | phrasing | B1 | background-neunde | cando.b1.listening, cando.b1.speaking | 어, 그, 저기, 뭐랄까, 약간 and 막: the fillers and hedges of real speech
idioms | Everyday idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent idioms with body parts and food, attested in Okiri captions
sequencing-a-story | Telling a story in order | phrasing | B1 | time-clauses-ttae-jeon-hu, retrospective-deon-recognition | cando.b1.speaking, cando.b1.writing | Ordering events with 처음에, 그다음에, 결국 and past forms
expressing-opinion | Giving an opinion | phrasing | B1 | conjecture-geot-gatda | cando.b1.speaking, cando.b1.interaction | Opinions softened with 것 같다 and -는 것 같아요, as natives do
cause-and-consequence | Cause and consequence | phrasing | B1 | reason-eunikka, reason-gi-ttaemune | cando.b1.speaking, cando.b1.writing | Linking causes and results with -아서, -(으)니까, 때문에 and 덕분에
complaints-and-problems | Complaints and problems | phrasing | B1 | background-neunde, polite-requests | cando.b1.interaction | Explaining a problem politely with -는데요 and asking for a fix
hopes-plans-ambitions | Hopes and plans | phrasing | B1 | intention-euryeogo | cando.b1.speaking | Wishes and plans with -(으)면 좋겠다, -려고 하다 and -고 싶다
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying in Korean comment culture, with its polite and casual norms
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech | cando.b1.mediation, cando.b1.reading | Passing on the gist of an article or message
checking-understanding | Checking understanding | phrasing | B1 | reported-speech | cando.b1.interaction, cando.b1.mediation | Repeating back with -다고요? and asking for repetition
informal-go-between | Informal go-between | phrasing | B1 | reported-speech | cando.b1.mediation | Relaying between a Korean speaker and someone else informally
formal-register | Formal register | register | B1 | hapnida-style, honorific-vocabulary | cando.b1.speaking, cando.b1.writing | When to use hapnida and honorifics: interviews, presentations, emails to a professor or a company
banmal-production | Speaking banmal | register | B1 | banmal-recognition | cando.b1.interaction, cando.b1.speaking | Producing the casual style with friends and younger people, after being invited to drop formality; the risk of using it uninvited
plain-written-style | The plain written style -ㄴ다 | register | B1 | hapnida-style | cando.b1.reading, cando.b1.writing | The plain style of diaries, books, essays and headlines (-ㄴ다, -는다, -다), read at B1 and written at B2
resultative-a-itda | Resulting states: -아/어 있다 | grammar | B1 | progressive-go-itda | cando.b1.grammar, cando.b1.reading | A state left by a completed change with intransitive and passive verbs (sitting, open, written on), against the ongoing -고 있다
reflexive-jagi-jasin | Self and each other: 자기, 자신, 서로 | grammar | B1 | personal-pronouns-ko | cando.b1.grammar, cando.b1.reading | Reflexive 자기 and 자신, 스스로 for by oneself, 서로 for each other, and 자기 as a term of address between couples
completive-a-beorida | Finishing off: -아/어 버리다, -고 말다 | grammar | B1 | past-tense-ass-eoss | cando.b1.grammar, cando.b1.speaking | Completion with relief or regret, and the spoken contractions heard in dramas
past-perfect-asseot | Past cut off from now: -았/었었- | grammar | B1 | past-tense-ass-eoss | cando.b1.grammar | The double past for a state that held before and no longer does, or an event felt as long past
preparatory-a-nota-duda | Doing in advance: -아/어 놓다, -아/어 두다 | grammar | B1 | doing-for-a-juda | cando.b1.grammar, cando.b1.speaking | Doing something and leaving it done for later, and the spoken contraction of 놓다
purpose-dorok-and-ge | So that: -도록, -게 | grammar | B1 | purpose-eureo, adverbs-ge-and-hi | cando.b1.grammar, cando.b1.writing | Purpose and result with -도록 and -게, -도록 하다 in instructions and notices, and the contrast with -(으)러 and -(으)려고
transfer-daga | Switching midway: -다가 | grammar | B1 | connective-go-and | cando.b1.grammar, cando.b1.speaking | One action interrupted by or turning into another, -았/었다가 for doing and then undoing, and mishaps that happened while doing something
embedded-question-neunji | Whether and indirect questions: -는지 | grammar | B1 | question-words-ko, relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.mediation | Indirect questions with -(으)ㄴ지, -는지 and -(으)ㄹ지 before 알다, 모르다 and 궁금하다, and the polite question frame with 알다
belief-neun-jul-alda | Thought that, didn't know that: -는 줄 알다 | grammar | B1 | know-how-eul-jul-alda, relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.listening | -(으)ㄴ/는/(으)ㄹ 줄 알았다 for a belief that turned out wrong and 줄 몰랐다 for surprise, kept apart from the skill sense learnt at A2
soft-questions-nayo-eunga | Soft questions: -나요, -(으)ㄴ가요, -(으)ㄹ까 | grammar | B1 | sentence-endings-neyo-jiyo | cando.b1.grammar, cando.b1.interaction | Gentler question endings used in service, broadcasting and to strangers, and -(으)ㄹ까 (하다) for wondering aloud and tentative plans
humble-object-honorifics | Humble verbs: 드리다, 여쭙다, 뵙다, 모시다 | grammar | B1 | honorific-vocabulary | cando.b1.grammar, cando.b1.interaction | Lowering the speaker toward a respected person who receives the action: giving, asking, meeting and accompanying, with 께 and the humble 저희
mimetic-words | Sound and shape words (의성어, 의태어) | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Onomatopoeia and mimetic words, mostly reduplicated, with vowel contrasts for size and feel, used with 하다 and 거리다 in captions, comics and children's media
purpose-gi-wihae | In order to: -기 위해(서) | grammar | B1 | nominalisers-gi-geot, purpose-eureo | cando.b1.grammar, cando.b1.writing | Purpose with -기 위해(서) and N을/를 위해(서), the most frequent purpose connective in writing and formal speech, against -(으)러 (going and coming only) and -(으)려고
resolve-aya-getda | I should, I'd better: -아/어야겠다 | grammar | B1 | obligation-aya-hada, conjecture-and-intent-gess | cando.b1.grammar, cando.b1.speaking | A decision taken on the spot that something must be done, first person only, against the general obligation -아/어야 하다
tendency-eun-pyeonida | Tend to be: -(으)ㄴ/는 편이다 | grammar | B1 | relative-clauses-neun-eun-eul | cando.b1.grammar, cando.b1.speaking | Describing yourself and others by tendency rather than absolute statement, a common softener in self-description and opinion
```

### B2 (42 concepts)

```concepts
seoul-colloquial-sound-shifts | Colloquial Seoul sound shifts | pronunciation | B2 | phrase-intonation-ko | cando.b2.phonology, cando.b2.listening | 오 becoming 우 in endings and particles, shortened forms and fast-speech reductions in Seoul speech; recognition in listening, production waits for audio scoring
passive-suffixes | Passive suffixes | grammar | B2 | passive-verbs-common | cando.b2.grammar, cando.b2.reading | The -이/히/리/기- passives as a system, and -아/어지다 passives
causative-suffixes | Causatives | grammar | B2 | passive-suffixes | cando.b2.grammar | Causative suffixes and -게 하다
retrospective-deon-production | Using -더라고요 and -던 | grammar | B2 | retrospective-deon-recognition | cando.b2.grammar, cando.b2.speaking | Reporting what you saw or felt and things that used to be
concession-deorado-eundedo | Even though: -더라도, -는데도 | grammar | B2 | even-if-ado | cando.b2.grammar, cando.b2.writing | Stronger concession for arguments
degree-and-extent | To the point of: -(으)ㄹ 정도로, -(으)ㄹ수록 | grammar | B2 | relative-clauses-neun-eun-eul | cando.b2.grammar | Degree and the more … the more
seems-na-boda-na-yo | Inference: -나 보다, -는 모양이다 | grammar | B2 | conjecture-geot-gatda | cando.b2.grammar, cando.b2.listening | Inferring from evidence
regret-eul-geol | Regret: -(으)ㄹ걸 (그랬다) | grammar | B2 | if-eumyeon | cando.b2.grammar, cando.b2.speaking | Regret and should-have
as-soon-as-jamaja | As soon as and the moment: -자마자, -는 대로 | grammar | B2 | time-clauses-ttae-jeon-hu | cando.b2.grammar | Immediate sequence
written-connectives | Written connectives | grammar | B2 | plain-written-style | cando.b2.grammar, cando.b2.reading, cando.b2.writing | -(으)며, -(으)나, -고자, -(으)므로 and -(으)ㄴ바 recognised and used in written argument
nominal-ending-eum | Notices and summaries: -(으)ㅁ | grammar | B2 | nominalisers-gi-geot | cando.b2.grammar, cando.b2.reading | The -음 nominaliser in notices, minutes, memos and casual summaries online
news-and-media-vocab | News and media | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary, cando.b2.reading | News vocabulary, much of it Sino-Korean
society-politics-vocab | Society and politics | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary, cando.b2.reading | Parties, elections, the National Assembly, social issues
business-and-economy-vocab | Business and economy | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary, cando.b2.reading | Companies, the economy, prices, real estate
science-environment-vocab | Science and environment | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary, cando.b2.reading | Climate, energy, health and technology terms
arts-culture-vocab | Arts and culture | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary, cando.b2.reading | Film, drama, music industry and literature words
word-building | Word building | vocabulary | B2 | sino-korean-roots | cando.b2.vocabulary | Sino-Korean compounding and the productive suffixes -적, -화, -성, -님, -들
argument-connectors | Argument connectors | phrasing | B2 | written-connectives | cando.b2.writing, cando.b2.speaking | Structuring an argument with 우선, 게다가, 반면에, 따라서
concession-and-opposition | Concession and opposition | phrasing | B2 | concession-deorado-eundedo | cando.b2.speaking, cando.b2.writing | Conceding and opposing in discussion
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | formal-register | cando.b2.mediation, cando.b2.interaction | Inviting views and moving a discussion along
hedging-and-nuance | Hedging and nuance | phrasing | B2 | conjecture-geot-gatda, seems-na-boda-na-yo | cando.b2.speaking | Layers of softening natives expect
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Group chats at work and online project talk
polite-disagreement | Disagreeing politely | phrasing | B2 | hedging-and-nuance | cando.b2.interaction | Disagreeing with seniors without causing loss of face
reformulating | Reformulating | phrasing | B2 | reported-speech | cando.b2.speaking, cando.b2.mediation | Saying it another way with 그러니까 and 다시 말해서
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | reported-speech, written-connectives | cando.b2.mediation | Passing on detailed arguments from a text or talk
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing | Essay and talk structure
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | word-building | cando.b2.vocabulary | Fixed noun-verb pairs
professional-writing-register | Professional writing | register | B2 | formal-register, written-connectives | cando.b2.writing | Work emails, reports and the business honorific conventions
news-broadcast-style | News style | register | B2 | hapnida-style, news-and-media-vocab | cando.b2.listening, cando.b2.reading | The hapnida style and written syntax of TV news, and the clipped style of headlines
workplace-honorifics | Workplace honorifics | register | B2 | honorific-vocabulary | cando.b2.interaction | Titles with 님, speaking about a superior to a superior, and the softer modern office norms
counterfactual-and-hypothetical | If only and had I known: unreal conditions | grammar | B2 | if-eumyeon, regret-eul-geol | cando.b2.grammar, cando.b2.speaking | -았/었으면 and -았/었더라면 for unreal conditions, -(으)ㄹ 텐데 for expectation and regret, and -거든 as a condition before a command, recognised
worry-eulkka-bwa | In case: -(으)ㄹ까 봐 | grammar | B2 | soft-questions-nayo-eunga, suggestions-eulkkayo-eupsida | cando.b2.grammar, cando.b2.listening | Acting out of worry that something might happen, and the frame with 걱정이다
aspectual-auxiliaries-b2 | Aspect auxiliaries: -아/어 가다/오다, -곤 하다 | grammar | B2 | directional-compound-verbs, progressive-go-itda | cando.b2.grammar, cando.b2.writing | Gradual change going on or continuing up to now with -아/어 가다 and -아/어 오다, the habitual past with -곤 하다, and -아/어 대다 for doing repeatedly, recognised
scrambling-afterthought-and-clefts | Word order for focus | grammar | B2 | topic-vs-subject-contrast | cando.b2.grammar, cando.b2.listening | Moving phrases forward for emphasis, afterthought phrases after the verb in speech, and the -는 것은 … 이다 cleft for focus in writing
ellipsis-and-zero-reference | Leaving things out across sentences | grammar | B2 | particle-dropping-in-speech, scrambling-afterthought-and-clefts | cando.b2.grammar, cando.b2.reading | Tracking dropped subjects and objects across a text or conversation, using honorific and speech-level clues to recover who is meant, and knowing when a name or title must come back
nuanced-connectives-c1 | Nuanced connectives | grammar | B2 | written-connectives | cando.b2.grammar, cando.b2.speaking | -느라고, -길래, -더니, -다가는 and -는 바람에 for excuses, discovered reasons, observed change, warnings and unexpected causes (re-levelled from C1 to B2 on 9 Dec 2026; the id is kept)
exclamatory-and-rhetorical-endings | Exclamatory and rhetorical endings | grammar | B2 | spoken-endings-geodeun-janayo | cando.b2.grammar, cando.b2.listening | -다니, -(으)ㄹ 리가 없다, -는 셈이다, -(으)ㄹ 뿐이다 for disbelief, impossibility, approximation and limitation (re-levelled from C1 to B2 on 9 Dec 2026)
near-miss-and-pretence | Nearly and pretending: -(으)ㄹ 뻔하다, -는 척하다 | grammar | B2 | relative-clauses-neun-eun-eul, past-tense-ass-eoss | cando.b2.grammar, cando.b2.speaking | A near miss in the past with -(으)ㄹ 뻔했다, and pretending with -(으)ㄴ/는 척하다 (and 체하다, recognised) in stories and complaints
worth-eul-manhada | Worth doing: -(으)ㄹ 만하다 | grammar | B2 | relative-clauses-neun-eun-eul | cando.b2.grammar, cando.b2.speaking | Recommending and evaluating (worth seeing, bearable, edible enough) in reviews and advice
while-at-it-neun-gime | While you are at it: -는 김에 | grammar | B2 | relative-clauses-neun-eun-eul | cando.b2.grammar | Doing something extra because the occasion is there, with -(으)ㄴ/는 김에, frequent in everyday plans and offers
additive-and-contrastive-neun-de-daga-banmyeon | On top of that and whereas: -는 데다가, -는 반면에 | grammar | B2 | background-neunde | cando.b2.grammar, cando.b2.writing | Adding a further point with -(으)ㄴ/는 데다(가) and setting two facts against each other with -(으)ㄴ/는 반면(에), in comparisons, reviews and arguments
assumption-eul-tenikka | Since it will: -(으)ㄹ 테니까 | grammar | B2 | reason-eunikka, conjecture-geot-gatda | cando.b2.grammar, cando.b2.interaction | A reason based on an expectation (it will surely be so, so…) and the speaker's offer (I will, so you…), with -(으)ㄹ 텐데 kept in `counterfactual-and-hypothetical`
```

### C1 (23 concepts)

```concepts
expressive-intonation | Expressive intonation | pronunciation | C1 | phrase-intonation-ko | cando.c1.phonology | Intonation for surprise, sarcasm, whining (aegyo) and emphasis
sajaseongeo-idioms | Four-character idioms | vocabulary | C1 | sino-korean-roots | cando.c1.vocabulary, cando.c1.reading | Sino-Korean four-character idioms in news and speeches
neologisms-and-abbreviations | Neologisms and abbreviations | vocabulary | C1 | informal-messages | cando.c1.vocabulary, cando.c1.online | Clipped words and internet coinages that change fast; recognition only, attested in captions
hanja-in-headlines-recognition | Chinese characters in headlines | vocabulary | C1 | news-broadcast-style | cando.c1.reading | The single Chinese characters newspapers use in headlines for countries and parties; recognition only
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Shared C1 id, Korean content: the Sino-Korean academic vocabulary of essays and lectures
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Shared C1 id, Korean content: 속담 and references to well-known films and dramas
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Shared C1 id, Korean content: native against Sino-Korean synonyms and their register
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing a case in a panel or comment thread, with the indirect openings Korean debate expects
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining references to dramas, memes, history and holidays to outsiders
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction | Using idioms and set phrases naturally in conversation, attested ones only
irony-and-understatement | Irony and understatement | phrasing | C1 | exclamatory-and-rhetorical-endings, ending-gunyo-and-ne | cando.c1.listening | Recognising sarcasm and understatement, often carried by intonation and endings
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Leading a meeting or group chat while respecting seniority
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | retrospective-deon-production | cando.c1.speaking | Telling anecdotes the way variety-show guests do, with recalled-past endings
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several articles or clips into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | neologisms-and-abbreviations | cando.c1.listening, cando.c1.online | Puns on Sino-Korean homophones, captions in variety shows and online jokes
written-cohesion | Written cohesion | phrasing | C1 | written-connectives | cando.c1.writing | Linking a long text with written connectives and the plain style
register-switching | Register switching | register | C1 | banmal-production, formal-register | cando.c1.speaking, cando.c1.interaction | Moving between banmal, haeyo and hapnida in one conversation, as natives do for effect
online-tone-and-register | Online tone and register | register | C1 | informal-messages | cando.c1.online | Community and comment styles, the noun-ending -음 style, and aggressive online styles recognised
strong-language-awareness | Strong language awareness | register | C1 | banmal-production | cando.c1.listening | Recognising swearing and insults in film and online, never produced in tasks; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | plain-written-style | cando.c1.reading | Editorials, columns and modern fiction
regional-dialect-recognition | Regional dialects | register | C1 | banmal-recognition | cando.c1.listening | Recognising Gyeongsang (Busan, Daegu) and Jeolla speech in film and variety shows, with their pitch and endings; recognition only
inevitability-gi-maryeonida | Bound to be: -기 마련이다, -는 법이다 | grammar | C1 | nominalisers-gi-geot, written-connectives | cando.c1.grammar, cando.c1.writing | General truths and what naturally happens, in essays, advice and commentary, with -기 마련이다 and -는 법이다
extreme-degree-eul-jigyeongida | To the point of: -(으)ㄹ 지경이다, -다시피 하다 | grammar | C1 | degree-and-extent | cando.c1.grammar, cando.c1.speaking | Extreme degree with -(으)ㄹ 지경이다 (to the brink of), near-total action with -다시피 하다 (practically live there), and -다시피 as you know
```

### C2 (17 concepts)

```concepts
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using phrasing and pitch to separate meanings in long sentences
regional-accents | Regional accents | pronunciation | C2 | regional-dialect-recognition | cando.c2.phonology, cando.c2.listening | Following fast regional speech, including Jeju speech in subtitled clips; recognition only
literary-grammar-recognition | Literary and older grammar | grammar | C2 | literary-and-journalistic-register | cando.c2.grammar, cando.c2.reading | Older and literary endings in historical drama, classic fiction and poetry, and the two middle speech levels heard there and from older speakers: 하오체 (-오, -소) and 하게체 (-네, -게), with the 해라체 imperative -아라/-어라 and -거라; recognition only
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Shared C2 id: connotation of native, Sino-Korean and loan synonyms
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Shared C2 id: rare and literary words
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening, cando.c2.reading | Allusions to classics, proverbs and current memes, and layered wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Building agreement in a hierarchical group without anyone losing face
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, framing and register in Korean news and essays
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.writing, cando.c2.grammar | Fine shades of certainty and attitude through endings and hedges
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of cover letters, condolence messages, speeches and columns
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming a heated comment thread or group chat
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction, cando.c2.speaking, cando.c2.grammar | Restructuring a sentence mid-way when the verb-final order traps you
social-meaning-of-variation | The social meaning of variation | register | C2 | register-switching, regional-dialect-recognition | cando.c2.mediation | What dialect, speech level and loanword choices say about age, region and stance
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.speaking | Official statements, ceremonies and diplomatic Korean
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.interaction | Mediating between Korean and other cultures on hierarchy, age and directness
northern-standard-recognition | The northern standard | register | C2 | social-meaning-of-variation | cando.c2.listening, cando.c2.reading | Recognising the vocabulary, spelling and loanword differences of the northern standard (문화어) heard in news and defector interviews; recognition only
written-concessives-eundeul-geonman | Written concessives: -(으)ㄴ들, -건만, -거니와, -(으)ㄹ망정 | grammar | C2 | concession-deorado-eundedo, literary-and-journalistic-register | cando.c2.grammar, cando.c2.reading, cando.c2.writing | The concessive and additive endings of essays, editorials and literary prose, understood in reading and used in formal writing tasks
```
