# Russian (ru): grammar and usage notes

```gate
language: ru
concepts: 246
written_by: session 8 author agent, 9 Dec 2026 (interim notes, resolved against reviews A and B); migrated to STANDARD.md §2.2 by the session 8 migration agent, 9 Dec 2026
```

**Status:** one entry per concept of `docs/curriculum/ru.md`, in map order, in the format of
`docs/languages/STANDARD.md` §2.2. Written by the session 8 author agent on 9 December 2026,
resolved the same day against two independent AI reviews, then migrated from the interim format
(`notes/README.md`) to the standard on the same day. **AI only:** no native speaker has checked
any of this, and none is promised. Documents only; no code changes.

**What moved in the migration.** The interim §1 completeness check is now the map's
`## Completeness checklist` (coverage block); the interim §3 pronunciation notes are
`phonology/ru.md`; the interim §4 frequency plan is `frequency/ru.md`. The interim per-concept
blocks were converted field by field: Form (or Scope, Contrast, Frame by label) became **Form**;
Meaning and use (or Situation and Register boundary, or the map row for vocabulary and
pronunciation, with the scoring line) became **Use**; Typical errors became **Pitfalls**; Teach
and test (with the vocabulary size and band) became **Teach and prove**; **Sources** comes from
the map row's source cell with its evidence tags. The phrasing and register blocks had no
error line, so their **Pitfalls** were written in the migration [I] and were not seen by the
reviewers (`reviews/ru.md`, post-review changes). One concept was added in the migration:
`adverbs-from-adjectives` (A2).

**Variety taught** (from `ru.md`): Standard Russian (the literary norm) as really spoken, with
the Moscow-based orthoepic pronunciation; Russian of other countries and regions accepted and
recognised, never marked as error. Cyrillic, current orthography (Lopatin 2006); learner text
always prints ё (it never fades) and prints stress marks as a fading aid; the grader folds ё to е.

**Evidence.** Every Russian form below is a label (morpheme, ending, particle, function word or
citation form), never a sentence (`can-do.md` §3), and every form is [I] unless tagged.
[V] = read at source on 9 December 2026; [V computed] = computed that day from a named file;
[V-doc] = another Okiri document, named; [I] = the author's knowledge, unverified.

Native-language codes: en, es, zh-Hans (zh), hi, pt-BR (pt), fr. "Mastery evidence" means what
the app logs before the concept counts as mastered (mastery model, D8).

## Conventions that bind every entry

**Default mastery rule (every entry; review B1)** [V-doc: `curriculum-map.md` §8, D6,
MasteryRule]: correct answers on **two different days**, covering **recognition and recall**,
plus, for grammar, phrasing and register concepts that are not recognition only, **one
productive use** (typed, Say-it or scene). An entry's own "Mastery:" line is an **extra
condition on top of this rule**, never a replacement; a percentage in an entry is the extra
threshold. Recognition-only concepts need recognition on two days. Both paths can meet it:
- **Lesson path:** the item types named in the block (tiles, taps, dictation, typed answers).
- **Feed path:** a concept-tagged recall quick check after a clip (the entry's target form by
  label as the answer), a Say-it line built on the entry's frame or form, and, once Talk/Text
  scenes exist, a scene target that requires the frame. Until scenes are built, the feed path
  proves recognition and recall only, and the productive use comes from a typed or Say-it item.

**Script before typing (review B6).** The A1 grammar roots now require
`script-letters-new-frequent`. Until `script-typing-cyrillic` is mastered, every typed item in
an A1 grammar entry is replaced by tiles, audio choice or a Say-it line; "free typing" in a
mastery line applies after that.

**Rubric R (B2–C2 phrasing and register; review B3).** Where an entry says "rubric R", the D7
check is: (1) the frames named by label in the entry's Form or Frame line are present (pattern
match on the lemmatised answer; at least the number the block names, default two); (2) an LLM
check judges the register fit and the function or stance in the Situation line, with pass,
borderline or fail and a reason; (3) no error is flagged in the concept's own target forms.
Proving item: on the lesson path, a source text plus free response (the mediation format of
step 0g); on the feed path, a scene target. Two passes on different days. **Formats not built
yet** (Talk/Text scenes, AI-group discussion, negotiation, spontaneous dialogue) are named where
an entry wants them; until they exist, only the lesson-path free response can prove the concept
(Open questions, item 11).

**Vocabulary concepts (review B7).** Each vocabulary entry gives a **lemma target and a rank
band** (`frequency/ru.md`, Targets and bands). Concept mastery: 80% of the concept's lemmas recalled on two different days
(recognition first, then recall), from the per-lemma spaced-review model; tapped-word recall
checks in the feed count. Topic lemmas outside the band are flagged off-band. Topic-set sums
per level against the new lemmas each level adds: A1 about 860 of ~1,000; A2 about 670 of
~1,000; B1 about 650 of ~1,000; B2 about 1,360 of ~2,000; C1 about 950 of ~3,000; C2 about 800
of ~4,000 *(judgement)*. The rest of each band comes from the grammar and phrasing items and
from the feed's frequency queue, which teaches band items outside any topic concept; from C1
this open queue carries most of the target, by design.

## A1

67 concepts, in map order.

### `script-cyrillic-overview`
- **Form:** 33 letters, upper and lower case; 10 vowel letters, 21 consonant letters, 2 signs (ь, ъ) [I].
- **Use:** sets expectations: an alphabet, mostly one letter per sound, decodable in days; the hard part is stress and reduction, not letters.
- **Pitfalls:** zh learners expect a syllabary or meaning-bearing units; hi learners look for vowel signs attached to consonants.
- **Teach and prove:** one orientation card, sound first, then recognition items of its own (letter or sign? vowel letter or consonant letter? how many letters in this word?) on two different days. Recognition only (map marked; FE-21 exemption requested, see Open questions).
- **Sources:** Lopatin rules [I]; track design [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `script-letters-familiar`
- **Form:** А, О, Е, Т, К, М (upper and lower; lower т and м are small capitals in print).
- **Use:** the first wins: shapes and sounds close to Latin; Е is ye word-initially and after vowels and usually softens a preceding consonant. Exceptions: after ж, ш, ц the consonant stays hard, and in many loanwords (the café, hotel, model, internet type) the consonant before е stays hard, learnt per word and shown on tap.
- **Pitfalls:** reading Е as English e without the softening; softening the consonant in hard-е loans; lower-case т and к hand-written like Latin.
- **Teach and prove:** tap-to-hear, letter tiles to build known loanwords; tracing in print. Mastery: the default rule, plus about 90% recent accuracy on letter-to-sound and sound-to-letter taps (the romanisation fade threshold).
- **Sources:** FrequencyWords `ru_50k` letter frequency [V computed]; [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `script-letters-false-friends`
- **Form:** Н (n), С (s), В (v), Р (r), У (u), Х (kh).
- **Use:** the main confusability set; Latin readers decode these wrongly for weeks.
- **Pitfalls:** en, es, pt, fr read Р as p, Н as h, В as b, С as k; zh readers apply pinyin values to Х (pinyin x) [I].
- **Teach and prove:** contrast pairs (Latin look-alike versus Cyrillic sound), timed recognition, tracing; mastery requires accuracy under time pressure, since slow correct decoding hides the confusion.
- **Sources:** FrequencyWords `ru_50k` [V computed]; [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `script-letters-new-frequent`
- **Form:** И, Л, Д, П, Я, Б, З, Г, Й, in frequency order (FW counts, `ru.md` script track).
- **Use:** the new shapes the learner needs to read most words; И versus Й (short i) and the print variants of Д and Л.
- **Pitfalls:** Я read as Latin R mirrored; Й confused with И; Б with 6 and Ь; З with 3.
- **Teach and prove:** sound first, then shape, then a loanword; letter tiles; tracing. Mastery: group accuracy ≥ 90% (fade rule for romanisation).
- **Sources:** FrequencyWords `ru_50k` [V computed]; reviewed in `reviews/ru.md` [V-doc]

### `script-vowel-letter-pairs`
- **Form:** а/я, у/ю, э/е, о/ё, ы/и: the second of each pair marks a soft consonant before it, or a y-glide word-initially and after a vowel or sign. This concept introduces the shapes and sounds of Ю, Ё, Ы and Э. Exceptions: е after ж, ш, ц is read with a hard consonant; in many loans the consonant before е stays hard (per word, on tap).
- **Use:** the key reading rule; it carries the hard/soft contrast that `hard-and-soft-consonants` sounds out.
- **Pitfalls:** reading я as "ya" after a consonant (instead of soft consonant + a); ignoring the softening altogether (all native languages).
- **Teach and prove:** minimal-pair listening by label (hard versus soft consonant before a, u, o); read-aloud of known loans; scoring is transcript-only today. Mastery: correct pair choice in dictation tiles.
- **Sources:** Avanesov [I]; RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `script-hushing-letters`
- **Form:** Ж, Ш, Щ, Ч, Ц; spelling rule: after ж, ш, ч, щ write и, а, у (not ы, я, ю); after ц, ы in endings [I].
- **Use:** reading the hushers and the spelling rules that later govern endings (`nominative-plural`, `adjective-agreement-nominative`).
- **Pitfalls:** Ш/Щ and Ц/Щ shape confusion (tails); writing ы after ж or ш in endings.
- **Teach and prove:** shape contrast drills, tracing the tails, spelling-rule tiles. Mastery: tile accuracy on the rule plus shape recognition.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `script-signs-and-rare-letters`
- **Form:** ь (soft sign), ъ (hard sign), Ф; Ы and Э in use (introduced in `script-vowel-letter-pairs`). Ь (2.3% of letters) and Ы (2.1%) are more frequent than Б, З or Г [V computed, FW `ru_50k`, today], so "rare" applies only to Ъ, Ф and Э.
- **Use:** ь softens the consonant before it (and marks infinitives in -ть, many feminine nouns); ъ separates prefix from a vowel letter (rare); э in loans and pronouns.
- **Pitfalls:** reading ь as a vowel; Ы read as two letters; Ь/Б confusion.
- **Teach and prove:** contrast pairs with and without ь (by label), reading loans with Ф and Э. Mastery: tile and tap accuracy.
- **Sources:** FrequencyWords `ru_50k` [V computed]; RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `script-yo-and-stress-marks`
- **Form:** ё (always stressed) often printed as е; the acute accent (U+0301) on the stressed vowel in learner text only.
- **Use:** explains why real text differs from learner text; ё appears in about 1.1% of subtitle tokens [V computed, FW]; some е/ё pairs differ in meaning (все/всё).
- **Pitfalls:** thinking stress marks are part of normal spelling and typing them; reading е for ё in authentic text.
- **Teach and prove:** show the same word with and without aids; the fade rule in `ru.md`: stress marks fade per word at mastery, ё never fades in learner text. Grader folds ё → е and strips accents (brief §E.3). Productive item (review B2): type a known word from audio with no stress mark (е or ё both accepted), and read a stress-marked word aloud as a Say-it line. Not recognition only.
- **Sources:** Lopatin [I]; FrequencyWords: 1.1% of subtitle tokens contain ё [V computed]; reviewed in `reviews/ru.md` [V-doc]

### `script-italic-and-handwritten-forms`
- **Form:** italic т (looks like m), и (u), п (n), д (g), and the cursive-like italic г.
- **Use:** signs, menus, captions and book italics use these shapes.
- **Pitfalls:** reading italic т as Latin m (all Latin-script learners).
- **Teach and prove:** paired upright/italic recognition taps; recognition only; mastery: ≥ 90% on italic recognition.
- **Sources:** [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `script-capitals-and-punctuation`
- **Form:** lower case for days, months, nationalities, languages; capital Вы in letters to one person; «» for quotes; a dash between two nouns where English has "is".
- **Use:** writing conventions met from the first forms and messages.
- **Pitfalls:** en, fr, pt, es capitalise nationalities or days (en) by transfer; straight quotes (accepted by grader).
- **Teach and prove:** spot-the-error and typing tasks; mastery is a typing task with no capitalisation errors.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `script-typing-cyrillic`
- **Form:** the standard ЙЦУКЕН layout, a phonetic layout, е for ё, autocorrect.
- **Use:** typing is the production skill; romanised typing is only a bridge for the first two letter groups.
- **Pitfalls:** mixed-keyboard homoglyphs (Latin a, o, c inside Cyrillic words), folded with a note by the grader.
- **Teach and prove:** guided keyboard setup, typed answers from week one. Mastery: typed answers without homoglyph notes over a set window.
- **Sources:** [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `script-loanwords-and-names`
- **Form:** international words, city and country names, brands, menu items read sound-first; about 150 items *(judgement)*. Each entry carries: stress mark, gender, the source word for the learner's language (by native language), and a flag where the consonant before е stays hard.
- **Use:** The situations of the map row: sound-first decoding of international words, city names, brands and menu items: the fastest early wins in reading; each entry carries its stress and a flag where the consonant before е stays hard.
- **Pitfalls:** reading by English spelling; stress copied from English (Russian stress of loans often differs).
- **Teach and prove:** Size and band (review B7): about 150 items; rank band off-band reading set (names and international words; not counted toward the A1 lemma target) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Decode-then-match (audio to word); timed reading; mastery: decoding accuracy on unseen loans.
- **Sources:** [I] (judgement); rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `zero-copula-and-eto`
- **Form:** no present-tense form of быть; это as invariable "this is/these are"; есть only for existence/emphasis; the dash in writing between two nouns.
- **Use:** identity and description in the present; past and future do use быть (был, будет).
- **Pitfalls:** en, es, pt, fr, hi insert a "to be" (often есть); zh positive transfer for adjectives.
- **Teach and prove:** chunk first (это + noun), contrast with the past; tile tasks that tempt an inserted есть. Needs `script-letters-new-frequent`; tiles and Say-it until typing is mastered. Mastery: no inserted copula in productive tasks.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `noun-gender-by-ending`
- **Form:** masculine in a consonant or -й; feminine -а/-я; neuter -о/-е/-ё; -ь nouns either masculine or feminine (learnt per word); male nouns in -а (папа) masculine; the few -мя nouns (имя, время) neuter, learnt as chunks.
- **Use:** gender drives every agreement (adjectives, past tense, pronouns он/она for things).
- **Pitfalls:** es, pt, fr transfer their own gender for cognates; en, zh, hi(for things) ignore gender; -ь nouns guessed.
- **Teach and prove:** every noun card carries gender (colour code); sort-by-gender tasks; mastery is agreement accuracy in later tasks, not sorting alone.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `personal-pronouns`
- **Form:** я, ты, он, она, оно, мы, вы, они; он/она/оно for things by gender.
- **Use:** partial pro-drop: subjects usually stated in the present, often dropped in answers and casual speech [I].
- **Pitfalls:** es, pt drop pronouns where Russian keeps them; en uses "it" (оно) for all things.
- **Teach and prove:** pronoun–verb tiles; replace-the-noun tasks (thing by gender). Mastery: correct он/она for inanimate nouns.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `present-tense-conjugations`
- **Form:** 1st conjugation -ю/-у, -ешь, -ет, -ем, -ете, -ют/-ут; 2nd -ю/-у, -ишь, -ит, -им, -ите, -ят/-ат; infinitive -ть (also -ти, -чь).
- **Use:** one present for simple and progressive meanings.
- **Pitfalls:** stress shifts in the paradigm (stress learnt with the form); en learners look for a progressive; stem confusion between infinitive and present.
- **Teach and prove:** pattern by the ты form; ending tiles; dictation. Mastery: correct endings on frequent verbs in free typing.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `irregular-frequent-verbs`
- **Form:** хотеть (mixed conjugation), мочь (г/ж), есть (eat, irregular), жить (жив-), давать (да-ю), идти, ехать (еду).
- **Use:** these are among the most frequent forms (хочу, могу in the top 75 forms [V computed, FW, map]).
- **Pitfalls:** regularising (all learners); confusing есть "eat" and есть "there is".
- **Teach and prove:** forms as chunks, then paradigm; recall tasks. Mastery: the default rule, plus recall of all six present forms per verb, with the productive use in a typed or Say-it item.
- **Sources:** ZAL [I]; FrequencyWords `ru_50k` [V computed: хочу and могу in the top 75 forms]; reviewed in `reviews/ru.md` [V-doc]

### `want-can-need`
- **Form:** хочу/могу + infinitive; мне надо, мне нужно + infinitive (dative chunks).
- **Use:** the core modal frames; нужно/надо impersonal with the dative person.
- **Pitfalls:** en "I need" → я нужно (nominative subject); confusing мочь (circumstance) with уметь (skill) — taken up in `confusable-verb-sets`.
- **Teach and prove:** chunk first; substitution drills; mastery: dative person used with надо/нужно in production.
- **Sources:** TRKI A1 [I]; chunk-first [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `nravitsya-construction`
- **Form:** dative experiencer + нравится/нравятся agreeing with the thing liked; мне, тебе, ему, ей as chunks; люблю for strong liking and activities.
- **Use:** liking; the thing liked is the grammatical subject.
- **Pitfalls:** en, zh, hi make the person the subject (я нравится); es, pt, fr (gustar, plaire) positive transfer for es; number agreement missed.
- **Teach and prove:** contrast with люблю; agreement tiles (singular/plural thing). Mastery: correct verb number in production.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `possession-u-menya-est`
- **Form:** у + genitive pronoun (меня, тебя, него, неё, нас, вас, них) + есть + nominative thing; есть dropped when the attribute matters.
- **Use:** "have"; there is no everyday verb "have" for possession in speech (иметь is formal) [I].
- **Pitfalls:** using иметь (all); keeping есть everywhere; н- forms after у forgotten.
- **Teach and prove:** chunk first, then с есть/без есть contrast by situation. Mastery: correct frame in production.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `genitive-after-net-and-u`
- **Form:** нет + genitive (-а/-я masc/neut, -ы/-и fem); у + genitive noun.
- **Use:** absence ("there is no", "I don't have") and "at someone's".
- **Pitfalls:** nominative after нет (all); spelling rule (-и after к, г, х, hushers) missed.
- **Teach and prove:** ending tiles; contrast есть/нет pairs. Mastery: ending accuracy on new nouns.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `prepositional-location`
- **Form:** в/на + -е; -и for feminine nouns in -ь; -ии for -ия/-ие nouns; the stressed locative -у́ of some masculine nouns, learnt per noun as chunks.
- **Use:** where; на for open spaces, events, work, street, some institutions (learnt per noun).
- **Pitfalls:** в/на choice by English logic; nominative after the preposition.
- **Teach and prove:** picture-based where tasks; на-nouns as a list. Mastery: correct preposition plus ending on known places.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `accusative-objects`
- **Form:** feminine -у/-ю; inanimate masculine and neuter = nominative; в/на + accusative for direction.
- **Use:** direct objects and "where to"; animate masculine deferred to `accusative-animate`.
- **Pitfalls:** nominative objects for feminine nouns; using prepositional after verbs of motion.
- **Teach and prove:** where versus where-to contrast; ending tiles. Mastery: correct -у/-ю and direction case.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `possessives-moy-tvoy`
- **Form:** мой/моя/моё/мои, твой, наш, ваш agree with the possessed; его, её, их invariable.
- **Use:** possession inside the noun phrase.
- **Pitfalls:** fr, es, pt agreement transfer works; en and zh forget agreement; adding endings to его, её, их, which never change.
- **Teach and prove:** agreement tiles; contrast invariable его/её/их. Mastery: agreement in production.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `adjective-agreement-nominative`
- **Form:** -ый/-ой (stressed)/-ий, -ая/-яя, -ое/-ее, -ые/-ие; -ий after к, г, х, hushers.
- **Use:** attributive and predicative long forms.
- **Pitfalls:** ending of the wrong gender; ы after к/г/х (spelling rule).
- **Teach and prove:** agree-with-noun tiles; spelling-rule reminders. Mastery: agreement and spelling in typing.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `nominative-plural`
- **Form:** -ы/-и (masc, fem), -а/-я (neut), stressed -а on some masculines, irregulars (people, children, friends) as chunks.
- **Use:** plurals for lists, shopping, descriptions.
- **Pitfalls:** -ы after к/г/х/hushers; regular plural on irregular nouns.
- **Teach and prove:** paired singular/plural cards; ending tiles. Mastery: accuracy on new regular nouns.
- **Sources:** ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `demonstratives-etot-tot`
- **Form:** этот/эта/это/эти; тот/та/то/те.
- **Use:** pointing; kept apart from invariable presentational это.
- **Pitfalls:** using invariable это as an adjective before a feminine noun (all).
- **Teach and prove:** contrast "this is X" frame versus "this X" phrase by label. Mastery: agreement in production.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `negation-ne-and-net`
- **Form:** не before the negated word; нет as "no" and "there isn't"; никто не / ничего не as chunks (negative concord).
- **Use:** basic negation and absence.
- **Pitfalls:** en (and zh) learners avoid negative concord, while es, pt and fr have concord (positive transfer); не placed before the verb when another word is negated.
- **Teach and prove:** answer-with-нет tasks; concord chunks. Mastery: correct concord in production.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `questions-and-question-words`
- **Form:** кто, что, где, куда, откуда, когда, как, почему, сколько; yes/no questions keep statement order; tag forms да? and правда? recognised.
- **Use:** asking; in an everyday yes/no question without a particle or tag, intonation alone marks it (`question-intonation`).
- **Pitfalls:** en invert word order or add a question particle; где/куда confusion.
- **Teach and prove:** match question word to answer; audio-only question/statement discrimination. Mastery: correct question word in production.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `past-tense-by-gender`
- **Form:** -л, -ла, -ло, -ли; был, была, было, были; agreement in gender and number, not person.
- **Use:** the past of both aspects; a speaker agrees with their own gender (grader rule, brief §E.3.8). The frequent perfective past forms (said, understood, bought, went) are met as chunks here; aspect is named at A2 (`aspect-pairs-intro`; map judgement call 12).
- **Pitfalls:** person endings carried over from the present; men's form used by women (all).
- **Teach and prove:** gender-by-subject tiles; optional onboarding gender. Mastery: correct gender with я/ты.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `verbs-of-going-basic`
- **Form:** идти (on foot) and ехать (by vehicle) present; пойдём/поехали as chunks.
- **Use:** "go" split by mode of travel.
- **Pitfalls:** идти for a trip by car or to another city (all).
- **Teach and prove:** picture choice (on foot/vehicle); mastery: correct verb by context.
- **Sources:** TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `numbers-with-nouns`
- **Form:** 1 + nominative; 2–4 + genitive singular; 5–20 and others + genitive plural; compounds follow the last digit.
- **Use:** prices, ages, times, quantities as chunks with рубль, год, час, минута.
- **Pitfalls:** nominative plural after numbers (all); 21 treated as plural.
- **Teach and prove:** chunks per noun, then rule; listening for prices. Mastery: correct form with the four chunk nouns for any number.
- **Sources:** RG80 [I]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `imperative-chunks`
- **Form:** дайте, скажите, покажите, извините, подождите (and ты forms) as fixed requests.
- **Use:** service encounters; пожалуйста added for politeness.
- **Pitfalls:** using infinitive or present instead of the imperative.
- **Teach and prove:** chunk recall in role-play; mastery: chunk use in the transaction tasks.
- **Sources:** TRKI A1 [I]; chunk-first [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `conjunctions-i-a-no`
- **Form:** и (and), а (contrast/topic shift: "and/whereas"), но (but).
- **Use:** а contrasts two topics or switches the topic of a question.
- **Pitfalls:** en, es, pt, fr use и where а is needed.
- **Teach and prove:** choose-the-conjunction tasks with contrast pairs. Mastery: а chosen correctly in contrast contexts.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-vocab`
- **Form:** core lemmas for people, things, daily life; part of the ~1,000 receptive A1 target (`ru.md` §3), rank band 1–1,000 (`frequency/ru.md`). Each entry carries: stress (and stress shifts in its paradigm when they occur), gender for nouns, aspect partner for verbs (A2+), and the ё spelling.
- **Use:** The situations of the map row: core words for people, things and daily life, each noun with its gender and each word with its stress.
- **Pitfalls:** stress on the wrong syllable (all); gender guessed from the learner's language (es, pt, fr).
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Frequency order with hand-pinned function words first; recall and listening; mastery: 80% of the set's lemmas recalled on two different days (per-lemma spaced-review evidence; feed tapped-word checks count).
- **Sources:** TRKI A1 lexical minimum [I]; FrequencyWords `ru_50k` [V list exists]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `numbers-time`
- **Form:** 0–1,000,000, prices, phone numbers (said in pairs and triples), the 24-hour clock; the spoken "half past / to the hour" system recognised at A1, produced at A2 *(judgement)*. Each entry carries: stress, and the noun-form rule (`numbers-with-nouns`).
- **Use:** The situations of the map row: numbers, prices in roubles and other currencies, phone numbers, the 24-hour clock and spoken clock times; ordinals for dates at A2.
- **Pitfalls:** -надцать/-дцать confusion in listening; 40 and 90 irregular; phone numbers read digit by digit.
- **Teach and prove:** Size and band (review B7): about 60 lemmas; rank band 1–1,000 (numerals and time words are pinned) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Dictation of prices and times from audio; mastery: the default rule, plus ≥ 90% numeric dictation at natural speed (feed: price and time quick checks after clips).
- **Sources:** TRKI A1 [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `family-vocab`
- **Form:** core family words and the everyday forms for mum, dad, grandma, grandad; marital status (different words for a man and a woman being married) [I]. Each entry carries: gender, stress, the register of the everyday form.
- **Use:** The situations of the map row: family members, the everyday forms of mum, dad, grandma and grandad, marital status and ages.
- **Pitfalls:** one word for "married" for both sexes (all).
- **Teach and prove:** Size and band (review B7): about 40 lemmas; rank band 1–1,000, a few off-band in-law terms flagged (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Family-tree tasks; mastery: recall plus the gender-correct marital form.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `food-drink-vocab`
- **Form:** foods, drinks, meals as on menus and labels, dishes shared across the Russian-speaking world (not one country's). Each entry carries: gender, stress, count/mass status (partitive later), indeclinable loans flagged.
- **Use:** The situations of the map row: foods, drinks and meals as on menus and shop labels, including dishes shared across the Russian-speaking world.
- **Pitfalls:** count nouns used as mass (and back); indeclinable кофе treated as neuter (accepted in speech, flagged gently) [I].
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 1–1,000, menu items off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Menu reading, ordering tasks; mastery: recall in the transaction tasks.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `home-vocab`
- **Form:** rooms, furniture, household objects; flats as the default home. Each entry carries: gender, stress, the в/на choice where a room or place takes на.
- **Use:** The situations of the map row: rooms, furniture and household objects, flats as the usual home.
- **Pitfalls:** в/на choice by English logic.
- **Teach and prove:** Size and band (review B7): about 50 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Picture labelling, where-is tasks; mastery: recall plus correct location case.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `colors-vocab`
- **Form:** basic colours as agreeing adjectives; light blue and dark blue as two basic words [I]. Each entry carries: adjective type (hard/soft: синий is soft), stress.
- **Use:** The situations of the map row: basic colours as agreeing adjectives, and the two blues (light and dark) as separate basic words.
- **Pitfalls:** one word for blue (all); hard endings on soft adjectives.
- **Teach and prove:** Size and band (review B7): about 15 lemmas; rank band 1–1,000 (shades off-band) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Colour–object agreement tiles; mastery: agreement and the two blues.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `body-vocab`
- **Form:** parts of the body; the ache chunk (у меня болит/болят). Each entry carries: gender, irregular plurals (eye, ear, shoulder pairs), stress.
- **Use:** The situations of the map row: parts of the body, with у меня болит as a chunk.
- **Pitfalls:** possessive instead of the у-frame for pain (en, es).
- **Teach and prove:** Size and band (review B7): about 30 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Point-and-name, symptom chunks; mastery: recall plus болит/болят agreement.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `clothing-vocab`
- **Form:** everyday clothes and sizes; plural-only items flagged (trousers, glasses). Each entry carries: gender, plural-only flag, the two verbs of wearing (носить habit, быть в) by label.
- **Use:** The situations of the map row: everyday clothes and sizes when shopping.
- **Pitfalls:** singular for plural-only nouns.
- **Teach and prove:** Size and band (review B7): about 30 lemmas; rank band 1–1,000, partly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Shopping tasks; mastery: recall and number.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `weather-vocab`
- **Form:** weather nouns and the impersonal weather adverbs (cold, warm), temperatures below zero (минус). Each entry carries: stress; weather adjectives versus adverbs.
- **Use:** The situations of the map row: weather words and impersonal weather sentences, temperatures below zero.
- **Pitfalls:** a dummy subject ("it") inserted (en, fr).
- **Teach and prove:** Size and band (review B7): about 20 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Forecast listening, post-writing; mastery: impersonal frame used without a subject.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `places-town-vocab`
- **Form:** shops, services, metro, places as named on signs. Each entry carries: gender, stress, в or на, abbreviations seen on signs.
- **Use:** The situations of the map row: shops, services, the metro and places in town as named on signs, with в or на.
- **Pitfalls:** в/на choice; reading sign abbreviations.
- **Teach and prove:** Size and band (review B7): about 50 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Sign reading, where-is tasks; mastery: recognition on photographed signs plus в/на.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `directions-vocab`
- **Form:** left, right, straight on, across, near, turn; inside imperative instructions. Each entry carries: stress; the adverb/preposition distinction.
- **Use:** The situations of the map row: left, right, straight on, across and near, inside imperative instructions.
- **Pitfalls:** направо/налево versus справа/слева (direction versus position) confused [I].
- **Teach and prove:** Size and band (review B7): about 25 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Map listening tasks; mastery: following spoken directions.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `jobs-vocab`
- **Form:** job titles; masculine titles used for women (врач, директор) and the colloquial feminine forms, by register; работать + instrumental as a chunk. Each entry carries: gender, whether a feminine form exists and its register [I].
- **Use:** The situations of the map row: job titles, the many masculine titles used for women, and работать with кем as a chunk.
- **Pitfalls:** inventing a feminine with -а; nominative after работать.
- **Teach and prove:** Size and band (review B7): about 30 lemmas; rank band 1–1,000, partly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Introduce-yourself tasks; mastery: chunk with instrumental.
- **Sources:** TRKI A1 [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `days-months-seasons`
- **Form:** days, months, seasons, lower case; в + accusative days, в + prepositional months as chunks; seasons as instrumental adverbs (зимой) [I]. Each entry carries: stress (month stress shifts in oblique cases), gender.
- **Use:** The situations of the map row: days, months and seasons, in lower case; в with days and months as chunks.
- **Pitfalls:** capitals (en); в + season noun instead of the adverb.
- **Teach and prove:** Size and band (review B7): about 30 lemmas; rank band pinned (closed sets) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Calendar tasks; mastery: typed dates and days in lower case with chunks.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `common-adjectives`
- **Form:** the most frequent adjectives (rank-driven), long forms. Each entry carries: stress, hard/soft type, antonym pair, short form if frequent (later).
- **Use:** The situations of the map row: frequent adjectives in agreeing long forms.
- **Pitfalls:** soft-type endings wrong; adverb versus adjective (хорошо/хороший).
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 1–1,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Antonym pairs, agreement tiles; mastery: recall plus agreement.
- **Sources:** FrequencyWords `ru_50k` [V list exists]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `common-verbs`
- **Form:** most frequent verbs, imperfective first; conjugation class and stress pattern per verb. Each entry carries: 1st/2nd conjugation, я and ты forms, stress pattern, aspect partner (shown from A2).
- **Use:** The situations of the map row: the most frequent verbs, each with its conjugation and stress, imperfective first.
- **Pitfalls:** wrong conjugation class; stress on wrong syllable in ты form.
- **Teach and prove:** Size and band (review B7): about 120 lemmas; rank band 1–1,000 (aspect partners linked) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Paradigm cards by the ты form; mastery: recall of я, ты, они forms.
- **Sources:** FrequencyWords `ru_50k` [V list exists]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `hard-and-soft-consonants`
- **Form:** velarised (hard) versus palatalised (soft) consonants for most pairs (t/tʲ, l/lʲ, n/nʲ…); ж, ш, ц always hard; ч, щ, й always soft [I]. Named target: the dark, velarised hard л versus soft ль; es, fr, pt and hi learners use a clear l for both.
- **Use:** Most consonants come in velarised (hard) and palatalised (soft) pairs that tell words apart, audibly in the dark hard л versus soft ль; ж, ш, ц always hard, ч, щ, й always soft. Scoring today: transcript-only today (did ASR hear the intended word); phoneme scoring later. Minimal-pair families by label: hard versus soft final consonant (word with and without ь); hard versus soft before а/я; hard л versus soft ль.
- **Pitfalls:** en, es, fr, pt produce no palatalisation or add a full y-glide; hi has no palatalisation contrast.
- **Teach and prove:** listening discrimination first (pairs), then imitation; mastery is listening accuracy (pronunciation excluded from level-up, D8).
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `mobile-word-stress`
- **Form:** stress can fall anywhere and move within a paradigm; stress distinguishes words (homographs).
- **Use:** Stress can fall on any syllable and can move between a word's forms; each word is learnt with its stress, shown by stress marks at first. Scoring today: stress position is judged by ASR word match plus, later, a stress classifier; marks on all A1 learner text.
- **Pitfalls:** en stress by English pattern; fr final stress; es/pt penultimate default.
- **Teach and prove:** tap-to-hear, stress-mark tasks (mark the stressed vowel); mastery: stress-marking accuracy on known words.
- **Sources:** ZAL [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `vowel-reduction`
- **Form:** unstressed о and а merge (akanye), in two degrees: a-like just before the stress, a weak schwa elsewhere; before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa, not и [I].
- **Use:** Unstressed о and а merge (akanye: a-like just before the stress, a weak schwa elsewhere); before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa; spelling does not change, so stress decides the sound. Scoring today: transcript-only; unreduced о is an accent marker, rarely an intelligibility problem.
- **Pitfalls:** es, fr, hi read every о as о (spelling pronunciation); pt positive transfer.
- **Teach and prove:** listen-and-spell (which letter?) tasks, linking to stress; mastery: listening-spelling accuracy.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `the-y-vowel`
- **Form:** ы (close central unrounded) versus и; ы follows hard consonants.
- **Use:** A central unrounded vowel; ы versus и signals a hard versus a soft consonant before it. Scoring today: minimal pairs by label (hard consonant + ы versus soft + и); transcript-only.
- **Pitfalls:** all native languages substitute и or a diphthong.
- **Teach and prove:** discrimination then imitation; mastery: listening discrimination ≥ 90%.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `devoicing-and-assimilation`
- **Form:** final devoicing (b→p, d→t, z→s, v→f, g→k, zh→sh); regressive assimilation in obstruent clusters: voiced obstruents devoice before voiceless ones, and voiceless obstruents voice only before б, г, д, ж, з; в (which itself devoices) and the sonorants м, н, л, р, й never trigger voicing [I].
- **Use:** Voiced obstruents devoice at the end of a word and before voiceless obstruents; voiceless obstruents voice only before the voiced obstruents б, г, д, ж, з, never before в or the sonorants м, н, л, р, й. Scoring today: transcript-only; spelling-pronunciation cases flagged.
- **Pitfalls:** en, fr voice final consonants; spelling-based voicing.
- **Teach and prove:** "spelt X, said Y" listening tasks; mastery: dictation accuracy on devoiced words.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `hushing-sounds`
- **Form:** hard ш, ж (retroflex-like) versus soft long щ; ч soft; ц hard [I].
- **Use:** Hard ш and ж, long soft щ, soft ч and hard ц. Scoring today: transcript-only; ш/щ minimal pairs by label.
- **Pitfalls:** ш/щ merged (all); ц as s plus t in two syllables (zh pinyin c helps).
- **Teach and prove:** discrimination drills; mastery: listening accuracy on ш/щ.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `rolled-r`
- **Form:** tap/trill р and soft рʲ.
- **Use:** Tapped or trilled r, hard and soft; a clear tap is accepted, and an English or French r is feedback, not a fail. Scoring today: a clear tap is accepted; an approximant (en), a uvular (fr) or a velar or glottal fricative (pt-BR strong r) is feedback, not a fail.
- **Pitfalls:** en approximant; fr uvular; pt-BR: the intervocalic tap transfers (positive), but the strong r (velar or glottal fricative) must not be used for р; es positive transfer.
- **Teach and prove:** imitation with slowed audio; not gated.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Form:** letter names (э, ы, ь, ъ names), spelling names and addresses aloud; Latin letters as Russians say them in emails and brands.
- **Use:** Russian letter names, spelling a name or address aloud, and Latin letters said the Russian way in emails and brands. Scoring today: listening-to-typing (spelled dictation).
- **Pitfalls:** using English letter names for Latin letters in Russian speech.
- **Teach and prove:** dictation of spelled names and emails; mastery: dictation accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `question-intonation`
- **Form:** yes/no question (IK-3: sharp rise on the questioned word, then fall) versus statement (IK-1); in a yes/no question without ли, разве or a tag, this rise is the only marker; question-word questions fall (IK-2) [I].
- **Use:** A yes/no question without a particle has the words of a statement, and a sharp rise on the questioned word (IK-3) is its only marker; ли, разве and tags come later; question-word questions fall (IK-2). Scoring today: not scored automatically; listening discrimination scored.
- **Pitfalls:** en, fr, pt final rise instead of a rise on the focus word; zh hearing pitch as tone.
- **Teach and prove:** audio-only: question or statement? then imitation; mastery: discrimination accuracy.
- **Sources:** Bryzgunova [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `introducing-yourself`
- **Form:** Frames by label: the "they call me" name chunk (accusative pronoun + зовут), origin with из + genitive, age with the dative, job with работать + instrumental, languages with говорить по- + adverb.
- **Use:** Situations: first meetings, online profiles, class. Register boundary: вы by default with adults met formally; name plus patronymic recognised.
- **Pitfalls:** en, es, pt, fr learners translate "my name is" word for word instead of the зовут chunk, and put age in the nominative (я + number) instead of the dative; zh and hi learners drop the case ending on the city after из. [I]
- **Teach and prove:** each case frame is a fixed chunk at A1 (prerequisites now include `numbers-with-nouns` and `jobs-vocab`). Typed or Say-it items per frame on the lesson path; a scene with the AI partner once scenes exist. Mastery: each of the five frames produced at least once (typed or Say-it) across two days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; TRKI A1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `likes-and-dislikes`
- **Form:** Frames by label: dative + нравится; люблю + noun or infinitive; не очень as softener.
- **Use:** Situations: small talk, posts, preferences. Register boundary: neutral; strong dislike words saved for later.
- **Pitfalls:** the person put in the nominative with нравится (all, especially en, zh, hi); нравится not made plural for plural things; люблю overused for mild liking (en "love" transfer). [I]
- **Teach and prove:** preference surveys; mastery: correct experiencer frame and agreement.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-transactions`
- **Form:** Frames by label: дайте + accusative; можно + noun/infinitive; сколько стоит/стоят; numbers with nouns.
- **Use:** Situations: shop, café, kiosk, market. Register boundary: вы and пожалуйста; brisk service style is normal, not rude [I].
- **Pitfalls:** a bare imperative without пожалуйста or можно; the nominative after дайте for feminine nouns; the wrong noun form after the number in prices; reading brisk service as rudeness and over-apologising (en). [I]
- **Teach and prove:** listening to prices, ordering items (дайте + accusative now has `accusative-objects` as a prerequisite); a role-play scene once built. Mastery: the default rule, with the productive use being an order with дайте or можно plus a correct number + noun chunk.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `simple-online-posts`
- **Form:** Frames by label: past tense by gender; нравится; dates in digits.
- **Use:** Situations: short posts, reactions, form fields (name, surname, patronymic, date of birth). Register boundary: informal ты online among peers; forms are formal.
- **Pitfalls:** the masculine past used by women (and the reverse) by default; English word order and capitals on days and months; the patronymic field left empty or filled with a middle name (en, es, pt, fr). [I]
- **Teach and prove:** guided post writing graded for the target concepts only; mastery: two posts without target errors.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `relaying-simple-information`
- **Form:** Frames by label: numbers, place with в/на, times.
- **Use:** Situations: passing on a name, number, price, time or place. Register boundary: neutral.
- **Pitfalls:** numbers and times relayed digit by digit; в/на lost when the place is passed on; the case of the place name dropped in the relay. [I]
- **Teach and prove:** read a sign or message, relay in the learner's language or Russian; mastery: accurate relay of all items.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `short-reactions`
- **Form:** Frames by label: да, нет, ну, ладно, давай ("OK"/"bye"), понятно, угу; all in the top 110 forms [V computed, FW, map].
- **Use:** Situations: listening and agreeing in conversation. Register boundary: давай as "bye" is informal; угу is very informal.
- **Pitfalls:** давай read only as "let's" and missed as "OK" or "bye"; угу and ну used with strangers or in formal settings; silence instead of a listening sound, which can read as not following. [I]
- **Teach and prove:** recognition in clips first, then use in chat; mastery: appropriate reaction choice in dialogue tasks.
- **Sources:** FrequencyWords `ru_50k` [V computed: да, нет, ну, ладно, давай in the top 110 forms]; [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `greetings-politeness`
- **Form:** Frames by label: здравствуйте (formal) versus привет (informal); time-of-day greetings; пока and до свидания; спасибо, пожалуйста, извините/простите.
- **Use:** Situations: greeting, leaving, thanking, apologising. Register boundary: the clipped spoken hello recognised from A1 (`everyday-spoken-forms`); no greeting smile expected in service settings [I].
- **Pitfalls:** привет used with strangers and older people; здравствуйте mispronounced in full with every letter; a smile and small talk expected from service staff and their absence read as hostility (en, es, pt) [I].
- **Teach and prove:** situation-choice tasks (who are you greeting?); mastery: correct formality in role-play.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `ty-vs-vy`
- **Form:** Frames by label: ты/вы, verb agreement; polite вы takes plural verbs and plural short adjectives, but long adjectives stay singular [I].
- **Use:** Situations: every address choice. Register boundary: вы for strangers, elders, work; ты for friends, family, children; the switch to ты is offered.
- **Pitfalls:** ты to strangers and older people by transfer from en (no T/V) or pt-BR (você is informal); singular verb agreement with polite вы; a long adjective made plural with polite вы; switching to ты without being offered it. [I]
- **Teach and prove:** situation cards; mastery: no ты/вы mismatch in role-play. Contrast notes: fr, es positive; pt-BR você is not formal.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-spoken-forms`
- **Form:** Frames by label: each reduced form shown with its written form beside it; accepted in chat from A2.
- **Use:** Situations: hearing reduced forms (now, hello, what, thousand, at all) in clips. Register boundary: never in formal writing. Two things are kept apart: the standard pronunciation of что with ш is used by everyone (taught in `spelling-pronunciation-exceptions`); the colloquial чё-type form is marked informal and regionally and socially coloured, recognition only and not accepted in neutral chat [I].
- **Pitfalls:** reduced forms copied into formal writing; the чё-type form used in neutral chat; not recognising the clipped forms in clips because only full forms were drilled. [I]
- **Teach and prove:** recognition only (map marked; FE-21 exemption requested, see Open questions): match reduced audio to the written form on two days. Chat acceptance from A2 belongs to `informal-messages`.
- **Sources:** Avanesov [I]; frequency-first [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

## A2

53 concepts, in map order.

### `aspect-pairs-intro`
- **Form:** imperfective/perfective pairs formed by prefix (по-, с-, на-, про-…), suffix (-ыва-/-ива-, -а-/-и-), or suppletion; learnt as pairs.
- **Use:** imperfective for process, repetition and the general fact; perfective for one completed result.
- **Pitfalls:** en maps simple/progressive onto aspect; es, pt, fr partial transfer from their past tenses but over-apply; zh transfer from completion particles partly helps.
- **Teach and prove:** timelines and "result or process?" choice tasks; aspect-choice tiles. Mastery: ≥ 85% correct aspect choice across contexts, not per verb.
- **Sources:** RG80 [I]; A2 is [I] (judgement), later than the TRKI Elementary standard, which as I know it starts aspect at A1 [I] (judgement call 12); reviewed in `reviews/ru.md` [V-doc]

### `perfective-future`
- **Form:** perfective "present" endings = future; буду/будешь… + imperfective infinitive.
- **Use:** one future result versus process/plans/repeated events.
- **Pitfalls:** буду + perfective infinitive (all); reading perfective present forms as present.
- **Teach and prove:** contrast pairs by label; mastery: no буду + perfective in production.
- **Sources:** RG80 [I]; A2 is [I] (judgement), later than TRKI Elementary [I] (judgement call 12); reviewed in `reviews/ru.md` [V-doc]

### `genitive-uses`
- **Form:** genitive after nouns ("of"), из, от, с, до, после, без, для, у.
- **Use:** possession, origin, limits, absence.
- **Pitfalls:** possessive order copied from en; nominative after prepositions.
- **Teach and prove:** preposition-plus-ending tiles; mastery: accuracy on new nouns.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `genitive-plural`
- **Form:** -ов/-ев (masc), zero ending with inserted vowel (fem and neut), -ей (soft and hushers); after много, мало, несколько, сколько and 5+.
- **Use:** quantities, shopping, counting.
- **Pitfalls:** the zero ending (all); inserted vowel missed.
- **Teach and prove:** frequent nouns as chunks, then patterns; mastery: recall on frequent nouns, pattern recognition on new ones.
- **Sources:** ZAL [I]; TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `dative-case`
- **Form:** -у/-ю (masc/neut), -е/-и (fem), plural -ам/-ям; к + dative (to a person), по + dative.
- **Use:** recipients, experiencers (`nravitsya-construction`), age, going to someone's.
- **Pitfalls:** к + place (instead of в/на); en "to" mapped to в.
- **Teach and prove:** give-to tasks; mastery: correct endings and к for people.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `instrumental-case`
- **Form:** -ом/-ем (masc/neut), -ой/-ей (fem), -ью (ь-fem), plural -ами/-ями.
- **Use:** с "with", roles after работать/быть/стать, transport without a preposition, заниматься.
- **Pitfalls:** с + instrumental for instruments (with a pen) instead of the bare instrumental (all).
- **Teach and prove:** contrast "with a person" versus "with a tool"; mastery: correct case and preposition choice.
- **Sources:** A2 is [I] (judgement); TRKI Elementary already has с + instrumental for "with someone" [I] (judgement call 12); reviewed in `reviews/ru.md` [V-doc]

### `accusative-animate`
- **Form:** animate masculine singular and all animate plurals = genitive form.
- **Use:** objects that are people and animals.
- **Pitfalls:** nominative-like accusative for masculine animate nouns (all).
- **Teach and prove:** animate/inanimate sorting then object tasks; mastery: accuracy on animate masculine objects.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `prepositional-full`
- **Form:** plural -ах/-ях; -ии; о/об/обо + prepositional for "about".
- **Use:** talking about things and people; plural places.
- **Pitfalls:** об before vowels forgotten; -е instead of -и for -ия nouns.
- **Teach and prove:** "about" tasks; mastery: endings on new nouns.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `pronouns-all-cases`
- **Form:** full paradigms of я, ты, он, она, мы, вы, они; н- forms (него, ней, них) after prepositions.
- **Use:** pronoun objects in every case.
- **Pitfalls:** н- missing after prepositions; его/него confusion.
- **Teach and prove:** paradigm tables plus tiles; mastery: correct forms in production.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `adjective-endings-common-cases`
- **Form:** accusative (-ую, -ого animate) and prepositional (-ом, -ой, -ых) of adjectives and possessives.
- **Use:** describing objects and places in the commonest frames.
- **Pitfalls:** -ого pronounced with г (`spelling-pronunciation-exceptions`); nominative adjectives with case-marked nouns.
- **Teach and prove:** noun-phrase tiles; mastery: agreement in these two cases.
- **Sources:** split [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `reflexive-sya-verbs`
- **Form:** -ся after consonants, -сь after vowels; reflexive, reciprocal, and -ся-only verbs.
- **Use:** routine verbs and emotions; verbs that exist only with -ся (бояться, смеяться, улыбаться); pairs where -ся changes the meaning (учить/учиться, встречать/встречаться).
- **Pitfalls:** -ся dropped (changes meaning); -ся added to transitive verbs with an object.
- **Teach and prove:** pairs with and without -ся by label; mastery: correct -ся choice.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `motion-verbs-uni-multi`
- **Form:** идти/ходить, ехать/ездить, бежать/бегать, лететь/летать, нести/носить, вести/водить, везти/возить [I].
- **Use:** one trip in progress (unidirectional) versus habit, round trips, aimless motion (multidirectional); past round trip with ходил/ездил.
- **Pitfalls:** unidirectional for habits; ходил versus пошёл confusion.
- **Teach and prove:** picture timelines; mastery: correct choice across context types.
- **Sources:** A2 is [I] (judgement), later than TRKI Elementary [I] (judgement call 12); reviewed in `reviews/ru.md` [V-doc]

### `po-motion-verbs`
- **Form:** пойти, поехать (perfective of setting off); past пошёл/поехал; future пойду/поеду.
- **Use:** setting off, plans, "let's go".
- **Pitfalls:** confusing "went and came back" (ходил) with "set off" (пошёл).
- **Teach and prove:** "where is X now?" inference tasks; mastery: correct inference and production.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `full-imperative`
- **Form:** from the present stem: -й, -и, -ь; -те for вы; давай/давайте + perfective future or infinitive.
- **Use:** commands, instructions, suggestions. Default aspect rule (review B5): a one-off request takes the perfective; a negated imperative usually takes the imperfective (не + perfective is a warning: "mind you don't"); invitations, impatience and politeness nuances wait for `imperative-politeness-by-aspect` (B2).
- **Pitfalls:** wrong stem; stress shifts; wrong aspect.
- **Teach and prove:** form drills from the они form; aspect-choice tiles for one-off versus negated requests. Mastery: production on new verbs with the default aspect.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `consonant-alternations`
- **Form:** с–ш, з–ж, т–ч, д–ж, ст–щ, б–бл, п–пл, в–вл, м–мл in the я form or throughout; -овать → -у- in the present.
- **Use:** conjugating frequent verbs correctly.
- **Pitfalls:** alternation applied to all forms or none.
- **Teach and prove:** pattern cards; mastery: accuracy on new verbs of each type.
- **Sources:** ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `comparatives`
- **Form:** -ее (-ей colloquial), irregulars (better, worse, bigger, smaller, more, less…), чем, самый.
- **Use:** comparing; the comparative is invariable.
- **Pitfalls:** более + simple comparative together (all); чем omitted.
- **Teach and prove:** compare-two-things tasks; mastery: irregulars recall plus чем.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `short-adjective-chunks`
- **Form:** рад, должен, готов, занят, прав, нужен, согласен with -а, -о, -ы.
- **Use:** predicative states; agreement with the subject (and the speaker's gender for рад, должен, готов, занят, прав, согласен). нужен is different: it agrees with the thing needed, and the person is in the dative (like нравится); contrast with надо/нужно + infinitive.
- **Pitfalls:** long forms used predicatively for these words; masculine for women speakers; нужен made to agree with the person (all).
- **Teach and prove:** agreement tiles by subject; mastery: correct gender/number.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `time-expressions`
- **Form:** в + accusative (days, clock times), в + prepositional (months, years), через and назад, утром/днём/вечером/ночью.
- **Use:** when something happens.
- **Pitfalls:** в + prepositional for days; назад placed before the number.
- **Teach and prove:** calendar and diary tasks; mastery: correct case per time unit.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `dates-and-ordinals`
- **Form:** ordinals as adjectives; date = neuter ordinal + genitive month; years with в + prepositional ordinal.
- **Use:** dates, birthdays, years.
- **Pitfalls:** cardinal for day of month; month in nominative.
- **Teach and prove:** say-the-date tasks; mastery: typed and spoken dates.
- **Sources:** TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `svoy-reflexive-possessive`
- **Form:** свой/своя/своё/свои agreeing like мой.
- **Use:** possessor = subject of the clause; его there means someone else's.
- **Pitfalls:** его used for the subject's own (all; meaning changes).
- **Teach and prove:** picture-based "whose?" contrast; mastery: correct choice in third person.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `basic-subordination`
- **Form:** что, потому что, если, когда, где as subordinators; comma before them.
- **Use:** complex sentences in speech and writing.
- **Pitfalls:** missing comma (writing only); future after если/когда handled by aspect (no tense shift as in en).
- **Teach and prove:** joining tasks; mastery: correct conjunction plus comma in writing.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `impersonal-states`
- **Form:** dative + adverb in -о (cold, hot, boring, fun); можно, нельзя, надо.
- **Use:** feelings and conditions without a subject.
- **Pitfalls:** nominative experiencer (я холодно type) (all); adjective instead of adverb.
- **Teach and prove:** how-do-you-feel tasks; mastery: dative experiencer in production.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `cursive-handwriting-recognition`
- **Form:** cursive letter shapes and joins; т like m, ш with a bar, д with a loop, и/ш/л joins.
- **Use:** handwritten notes, cards, school and office forms.
- **Pitfalls:** misreading и/п/т/ш sequences.
- **Teach and prove:** recognition only; read short handwritten labels (images, no sentences authored); mastery: recognition accuracy.
- **Sources:** [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `indeclinable-and-plural-only-nouns`
- **Form:** indeclinable loans in -о, -е, -и, -у (кофе, метро, такси type); gender: кофе masculine, most inanimate neuter, people and animals by sex; plural-only nouns (деньги, часы, брюки, очки type).
- **Use:** very frequent in cafés, transport and shopping; plural-only nouns need collective numbers or пара for counting (`numerals-in-cases`).
- **Pitfalls:** declining indeclinables (all); singular agreement with plural-only nouns; кофе as neuter is common in speech and is accepted with a note *(judgement)*.
- **Teach and prove:** flag these nouns in vocabulary cards; agreement tiles. Mastery: no endings added and correct agreement.
- **Sources:** RG80 [I]; ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `sebya-sam-drug-druga`
- **Form:** себя (себя, себе, собой; no nominative), сам/сама/само/сами, друг друга with the preposition between (друг с другом pattern).
- **Use:** reflexive objects, emphasis ("by oneself"), reciprocal action.
- **Pitfalls:** en "myself" rendered by -ся or by a personal pronoun; preposition placed before друг.
- **Teach and prove:** contrast -ся verbs with себя frames; mastery: correct choice and preposition placement.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `quantifiers-ves-kazhdyy`
- **Form:** весь, вся, всё, все (adjective and pronoun); каждый, любой, другой; несколько, много, мало + genitive.
- **Use:** totality and distribution; всё "everything" versus все "everyone" (ё decides; authentic text writes е, so context decides).
- **Pitfalls:** все/всё confusion in reading; plural verb after много (colloquially allowed, standard singular) [I].
- **Teach and prove:** reading with ё hidden, then tap-to-reveal; mastery: correct reading and agreement.
- **Sources:** RG80 [I]; TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `location-direction-source`
- **Form:** где / куда / откуда ↔ в + prepositional / в + accusative / из + genitive; на / на / с; у / к / от (people); здесь, сюда, отсюда; там, туда, оттуда; дома, домой.
- **Use:** the organising system for all place talk and motion verbs.
- **Pitfalls:** из with на-nouns (should be с); в with people (should be к); дома/домой confusion (all).
- **Teach and prove:** three-column chart, then mixed tiles; mastery: ≥ 90% on mixed triplet tasks.
- **Sources:** TRKI A2 [I]; RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `spatial-prepositions`
- **Form:** над, под, перед, за, между, рядом с + instrumental (position); под, за + accusative (motion); около, напротив, вокруг, мимо + genitive.
- **Use:** describing position and paths.
- **Pitfalls:** one case for both motion and position with под/за.
- **Teach and prove:** picture tasks with motion versus position; mastery: correct case pairing.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `duration-and-frequency`
- **Form:** bare accusative of duration; за + accusative (time taken, perfective); на + accusative (intended duration); каждый + accusative, раз в + accusative; по + dative plural (regular days); уже, ещё, уже не, ещё не.
- **Use:** how long, how often, how fast; interacts with aspect.
- **Pitfalls:** на versus за versus bare accusative (all); en "for" → для.
- **Teach and prove:** aspect-linked contrast tasks; mastery: correct marker plus aspect.
- **Sources:** RG80 [I]; TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `adverbs-from-adjectives`
- **Form:** adverbs in -о or -е from adjectives (the same shape as the neuter short form: быстро, хорошо, искренне); по- + -ски from adjectives in -ский (по-русски, the language adverbs); the frequent adverbs not built this way (тоже, уже, ещё, очень) learnt as words [I].
- **Use:** how an action is done and to what degree; the adverb, not the long adjective, modifies a verb of doing or speaking (хорошо говорить, говорить по-русски); the same -о form is the predicate of the dative states (`impersonal-states`) [I]. Manner adverbs in -о/-е usually stand before the verb, with the order freer under emphasis; the по-…-ски language adverbs usually follow the verb of speaking [I].
- **Pitfalls:** the long adjective used after a verb (хороший for хорошо; en "good" for "well"); по-русски confused with the adjective русский (all, especially en, es, pt, fr, where one word serves both); stress of the adverb copied from the adjective although it may differ [I].
- **Teach and prove:** derive-the-adverb tiles from known adjectives; choose adjective or adverb in a frame; Say-it line describing how someone speaks a language. Mastery: the default rule, with the productive use being a correct adverb after a verb in a typed or Say-it item.
- **Sources:** RG80 [I]; added in the STANDARD.md migration for domain `g-adverbs` (not seen by the two reviewers; checked by post-migration reviewer C, `ru.md` judgement call 24) [I]; reviewed in `reviews/ru.md` (post-review changes; post-migration check C1) [V-doc]

### `shopping-money-vocab`
- **Form:** shops, packaging and quantities (genitive after them), prices, card payment, receipts; band to 2,000. Each entry carries: gender, stress, quantity frames.
- **Use:** The situations of the map row: shops, quantities, packaging, prices, card payment and receipts.
- **Pitfalls:** nominative after packaging words.
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Shopping-list and receipt reading; mastery: recall plus genitive after quantities.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `travel-transport-vocab`
- **Form:** tickets, metro, trains, buses, taxis, stops, transfers, announcements. Each entry carries: stress, на + transport for "by", motion-verb pairing.
- **Use:** The situations of the map row: tickets, metro, trains, buses and taxis, stops and transfers, and announcements.
- **Pitfalls:** на versus в with transport; announcement listening speed.
- **Teach and prove:** Size and band (review B7): about 90 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Announcement listening, journey planning; mastery: listening accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `health-vocab`
- **Form:** illness, symptoms, doctors, pharmacy. Each entry carries: stress, the у-frame for symptoms, impersonal states.
- **Use:** The situations of the map row: illness, symptoms with у меня болит, doctors, the pharmacy.
- **Pitfalls:** possessive pain frame.
- **Teach and prove:** Size and band (review B7): about 70 lemmas; rank band 1,001–2,000, symptoms partly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Pharmacy role-play; mastery: describing symptoms.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `daily-routine-vocab`
- **Form:** daily routine verbs, many with -ся, with aspect partners. Each entry carries: aspect partner, -ся flag, stress.
- **Use:** The situations of the map row: the day's routine, with its many -ся verbs and aspect pairs.
- **Pitfalls:** -ся dropped; aspect in routines (imperfective for habits).
- **Teach and prove:** Size and band (review B7): about 70 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Describe-your-day tasks; mastery: imperfective for routine.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `leisure-sports-vocab`
- **Form:** hobbies, sport, going out; заниматься + instrumental, играть в + accusative (games), играть на + prepositional (instruments). Each entry carries: government frame per verb.
- **Use:** The situations of the map row: hobbies and sport with заниматься and играть в, going out.
- **Pitfalls:** в/на with играть.
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Hobby talk; mastery: correct frames.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `describing-people`
- **Form:** appearance and character; у + genitive + feature frame; с + instrumental for features. Each entry carries: stress, short form where frequent.
- **Use:** The situations of the map row: appearance and character, у неё plus a feature.
- **Pitfalls:** possessive verb for features.
- **Teach and prove:** Size and band (review B7): about 70 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Picture description; mastery: frames used correctly.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `feelings-vocab`
- **Form:** feelings and moods, dative + adverb frames, -ся verbs of emotion. Each entry carries: frame (dative adverb, -ся verb, short adjective).
- **Use:** The situations of the map row: feelings and moods, many said with the dative and an adverb.
- **Pitfalls:** nominative experiencer.
- **Teach and prove:** Size and band (review B7): about 60 lemmas; rank band 1,001–2,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Emotion reaction tasks; mastery: correct frame.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `nature-and-animals-vocab`
- **Form:** landscape, plants, animals, seasonal weather. Each entry carries: gender, irregular plurals, animacy (affects accusative).
- **Use:** The situations of the map row: landscape, plants, animals and the seasons' weather.
- **Pitfalls:** animacy for animals forgotten.
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 1,001–2,000, partly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Picture and clip vocabulary; mastery: recall.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-diminutives`
- **Form:** frequent diminutives (-ик, -чик, -ок, -очка, -ечка, -ка) heard in shops and families; what they signal (friendliness, softening), not just size. Each entry carries: base noun link, gender (unchanged), stress (often shifts).
- **Use:** The situations of the map row: the small and friendly forms heard all day in shops and families (a minute, tea, a bag), what they signal, and that they are not baby talk.
- **Pitfalls:** reading them as baby talk; producing them in formal contexts.
- **Teach and prove:** Size and band (review B7): about 40 lemmas; rank band 1–2,000 (diminutives of known bases) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Recognition first; mastery: recognition plus appropriate use in informal role-play.
- **Sources:** RG80 word formation [I]; frequency-first [I] (judgement); rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `confusable-verb-sets`
- **Form:** учить (+ accusative/dative), учиться (+ dative, or where), изучать (+ accusative, in depth), заниматься (+ instrumental, do homework/sport); знать, уметь, мочь; говорить/сказать/разговаривать; спрашивать/просить. Each entry carries: government, aspect partner, stress.
- **Use:** The situations of the map row: sets learners confuse, each with its government: учить, учиться, изучать, заниматься (study); знать, уметь, мочь (know, can); говорить, сказать, разговаривать (say, talk); спрашивать and просить (ask).
- **Pitfalls:** en "study", "know", "can", "ask" each collapse two or more Russian verbs; es saber/poder helps with уметь/мочь (positive).
- **Teach and prove:** Size and band (review B7): about 30 lemmas; rank band 1–2,000 (about 12 sets, counted as lemmas) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Contrast sets with situation cues; mastery: ≥ 85% correct choice in mixed tasks.
- **Sources:** TRKI A2 [I]; contrast notes [V-doc: `ru.md` §5]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `consonant-clusters`
- **Form:** long initial and final clusters without epenthetic vowels; silent consonants in a few frequent clusters (-вств-, -стн-, -здн-, -лнц-, -рдц- type); сч, зч, жч read as long щ; -тся/-ться as one long ц; long consonants at prefix joins and in double letters (long in careful speech) [I].
- **Use:** Long initial and final clusters said without inserted vowels; silent letters in a few frequent clusters. Scoring today: transcript-only; an inserted vowel that changes the word fails ASR.
- **Pitfalls:** zh, hi, es, pt insert vowels; en usually fine.
- **Teach and prove:** build-up drills (from the end of the cluster); not gated.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `spelling-pronunciation-exceptions`
- **Form:** г said as в in -ого/-его and сегодня; ч as ш in что and the -чн- list (конечно and a short set of others); -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-; loanwords with a hard consonant before е (flagged per word) [I].
- **Use:** г said as в in -ого/-его and сегодня; что and the -чн- words (конечно and a short list) with ш; -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-, -вств-, -стн-; long consonants at prefix joins and in double letters; loanwords with a hard consonant before е. Scoring today: transcript-only; reading-aloud tasks.
- **Pitfalls:** spelling pronunciation (all).
- **Teach and prove:** "spelt X, said Y" cards; mastery: reading-aloud accuracy on the list.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `intonation-constructions`
- **Form:** IK-1 (statement), IK-2 (question word, emphasis), IK-3 (yes/no), IK-4 ("and what about…?") [I].
- **Use:** Statement fall (IK-1), question-word fall (IK-2), yes/no rise (IK-3) and the "and what about…?" rise (IK-4). Scoring today: not automatic; listening discrimination scored.
- **Pitfalls:** final rise everywhere; IK-2 heard as rude by en speakers.
- **Teach and prove:** discrimination, then imitation with pitch display; not gated.
- **Sources:** Bryzgunova [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-connectors`
- **Form:** Frames by label: и, а, но, потому что, поэтому, тоже, ещё, потом.
- **Use:** Situations: joining simple sentences in speech and messages. Register boundary: neutral; потом versus затем (written).
- **Pitfalls:** и used for every "and", where а marks a contrast or a topic shift (en, es, pt, fr, zh); потом and затем mixed in register; comma before потому что and что forgotten. [I]
- **Teach and prove:** sentence-joining; mastery: connectors used correctly in a short text.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `invitations-and-arrangements`
- **Form:** Frames by label: давай(те) + perfective; time expressions; polite refusal with a reason.
- **Use:** Situations: inviting, accepting, declining, agreeing time and place. Register boundary: ты/вы; declining without a reason can sound abrupt [I].
- **Pitfalls:** declining with a bare нет and no reason; давай with вы-level partners where давайте is needed; the imperfective after давай for a one-off plan. [I]
- **Teach and prove:** chat role-play; mastery: complete arrangement exchange.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `online-transactions`
- **Form:** Frames by label: app interface labels, imperatives in instructions, dates/times.
- **Use:** Situations: booking, delivery, taxis, confirmation messages. Register boundary: interface Russian is formal-neutral.
- **Pitfalls:** interface imperatives misread as rude orders; dates written in the en month-day order; times written with am/pm instead of the 24-hour clock. [I]
- **Teach and prove:** read confirmation screens (images); mastery: correct extraction of details.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `relaying-the-main-point`
- **Form:** Frames by label: что-clauses after verbs of saying and writing.
- **Use:** Situations: passing on a notice or announcement. Register boundary: neutral.
- **Pitfalls:** the original speaker's person and tense copied without adjusting the pronouns; что dropped after verbs of saying (en "he said he…"); the comma before что missed. [I]
- **Teach and prove:** listen/read then relay; mastery: main point correct.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `group-task-language`
- **Form:** Frames by label: давай(те); думать in a ты/вы question; the short forms согласен/согласна.
- **Use:** Situations: dividing a simple task. Register boundary: ты/вы in groups.
- **Pitfalls:** ты and вы mixed within one group; согласен used by a woman (gender of the short form); suggestions phrased as bare imperatives that sound like orders. [I]
- **Teach and prove:** AI-group tasks once built (Open questions, item 11); until then a typed suggestion and a typed agreement frame. Mastery: the default rule, with the productive use being one suggestion and one agreement frame.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `telling-what-you-did`
- **Form:** Frames by label: past tense, aspect per event, motion verbs (ходил/ездил for trips), connectors.
- **Use:** Situations: weekend, trip, work. Register boundary: neutral/informal.
- **Pitfalls:** the imperfective used for every event, so nothing gets finished (en, zh); ходил/ездил confused with пошёл/поехал for round trips; events joined only with и. [I]
- **Teach and prove:** short narrative graded for aspect; mastery: aspect choice ≥ 80% across a narrative.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; TRKI A2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `polite-requests`
- **Form:** Frames by label: можно + infinitive/noun; не могли бы вы + infinitive; imperative + пожалуйста.
- **Use:** Situations: asking favours and services. Register boundary: imperative + пожалуйста is normal politeness, not rude (contrast with en) [I].
- **Pitfalls:** over-softening with long conditional chains where an imperative + пожалуйста is normal; please-less imperatives to strangers; не могли бы вы answered literally as a question of ability. [I]
- **Teach and prove:** situation cards ranked by politeness; mastery: appropriate choice.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `informal-messages`
- **Form:** Frames by label: ты, reduced spoken forms in writing, abbreviations, emoji and the bracket smile ")" convention [I].
- **Use:** Situations: chats with friends. Register boundary: never in formal messages.
- **Pitfalls:** the bracket smile and reduced spellings carried into work messages; ты to a new contact by default; punctuation and full stops that read as cold [I].
- **Teach and prove:** chat tasks; mastery: register-appropriate messages.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `names-and-patronymics`
- **Form:** Frames by label: full name, short form, affectionate form; name + patronymic (-ович/-евич, -овна/-евна) with вы; surnames that change for women (-ов/-ова).
- **Use:** Situations: every form of address. Register boundary: short forms imply ты-level closeness; patronymic for respect at work and with elders.
- **Pitfalls:** a short form of the name used with someone met formally; the patronymic used alone or with the surname by en learners; the feminine surname ending missed for women (-ова, -ина). [I]
- **Teach and prove:** match forms to relationships; mastery: correct address choice.
- **Sources:** RG80 [I]; [I]; reviewed in `reviews/ru.md` [V-doc]

### `addressing-strangers`
- **Form:** Frames by label: извините, будьте добры; address nouns for young woman, young man, man, woman; dated or marked titles (comrade, sir) for recognition; the clipped vocative of first names (Маш-type) among friends.
- **Use:** Situations: getting a stranger's attention in shops, transport, streets. Register boundary: some address nouns sound rude or old-fashioned to some speakers; age and region matter [I]; the safest default is извините + question.
- **Pitfalls:** translating "Miss" or "Sir" with dated or marked titles; address nouns that sound rude or old to the hearer chosen without regard to age; the clipped vocative used with strangers. [I]
- **Teach and prove:** situation-choice tasks; mastery: safe default used, others recognised.
- **Sources:** [I]; [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

## B1

46 concepts, in map order.

### `aspect-in-context`
- **Form:** imperfective infinitive after начать, кончить, продолжать, нравится (activity), and in negated advice (не надо + imperfective); perfective after успеть, забыть (to do once); the negated imperative: не + imperfective imperative for "don't", не + perfective imperative only as a warning ("mind you don't") [I].
- **Use:** aspect forced by the governing word or by negation.
- **Pitfalls:** perfective after начать (all); perfective in negative advice (sounds like "it's impossible").
- **Teach and prove:** governing-word sets; negated-imperative pairs by label. Mastery: the default rule, plus forced-aspect accuracy ≥ 90%.
- **Sources:** RG80 [I]; TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `prefixed-motion-verbs`
- **Form:** при-, у-, в-, вы-, пере-, под-, от-, до-, за-, об- + unidirectional stem (perfective) / multidirectional stem (imperfective); matched prepositions (в-/в, вы-/из, под-/к, от-/от, до-/до).
- **Use:** arriving, leaving, entering, crossing, approaching, dropping in.
- **Pitfalls:** prefix–preposition mismatch; -ходить forms read as round trips.
- **Teach and prove:** animated path diagrams; mastery: prefix plus preposition accuracy.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `full-noun-declension`
- **Form:** six cases × two numbers; -ия/-ие, -мя neuters (имя-type), fleeting vowels, stress shifts.
- **Use:** consolidation of the A1–A2 case chunks.
- **Pitfalls:** fleeting vowel kept; -мя nouns declined like feminines.
- **Teach and prove:** paradigm review with new nouns; mastery: ending accuracy on unseen nouns.
- **Sources:** ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `adjective-declension-full`
- **Form:** hard, soft and mixed tables in all cases; possessives and demonstratives.
- **Use:** agreement in any case.
- **Pitfalls:** soft-type endings; -ого/-ему confusion.
- **Teach and prove:** noun-phrase declension tiles; mastery: accuracy in oblique cases.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `relative-kotoryy`
- **Form:** который: gender/number from the antecedent, case from its own clause; тот, кто; всё, что; где/куда/откуда and чей as relatives.
- **Use:** relative clauses.
- **Pitfalls:** case copied from the antecedent (all); что for people (colloquial only).
- **Teach and prove:** combine-two-sentences tasks with case cues; mastery: case and gender correct.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `conditional-by`
- **Form:** бы + past form, in both clauses of an unreal condition; если бы.
- **Use:** hypothetical and counterfactual (no tense distinction); polite wishes.
- **Pitfalls:** бы used with real conditions; tense distinctions sought (en past/past perfect).
- **Teach and prove:** real versus unreal contrasts; mastery: correct choice.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `chtoby-clauses`
- **Form:** чтобы + infinitive (same subject), чтобы + past form (different subject); after хотеть, просить, сказать (request).
- **Use:** purpose and wishes about others.
- **Pitfalls:** что instead of чтобы; infinitive with a different subject.
- **Teach and prove:** same/different subject contrast; mastery: correct form.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `reported-speech`
- **Form:** tense kept from the original; ли for yes/no; что for statements; чтобы for requests; pronoun shifts.
- **Use:** relaying speech.
- **Pitfalls:** en backshift; если for "whether".
- **Teach and prove:** transform tasks; mastery: no backshift, ли used.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `short-form-adjectives`
- **Form:** short forms (-, -а, -о, -ы), stress shifts; meaning differences (temporary/relative versus inherent).
- **Use:** predicates, especially with too/enough meanings. Recognition of the short past passive on signs and notices (the "closed" type) starts here (map judgement call 13), before `passive-participles` at B2.
- **Pitfalls:** long form predicatively where short is needed; stress.
- **Teach and prove:** contrast pairs by label; mastery: correct form in predicates.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `numerals-in-cases`
- **Form:** numerals declined with nouns in oblique cases; collective двое, трое… for people and plural-only nouns; оба/обе.
- **Use:** "with five friends", "about three hours".
- **Pitfalls:** numeral left in nominative.
- **Teach and prove:** case-plus-number tiles; mastery: accuracy with 2–4 and 5+.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `indefinite-pronouns`
- **Form:** -то (specific, unknown), -нибудь (any, unspecified), кое- (known, withheld).
- **Use:** someone, something, somewhere.
- **Pitfalls:** -то in questions and imperatives where -нибудь fits.
- **Teach and prove:** context-choice tasks; mastery: ≥ 85% correct.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `negative-pronouns`
- **Form:** ни- + не (никто не…); не- (stressed) + infinitive (некого, нечего, негде).
- **Use:** "nobody", "there's nothing to…".
- **Pitfalls:** ни-/не- confusion; preposition placement (ни с кем pattern).
- **Teach and prove:** contrast tasks; mastery: correct form and preposition placement.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `verb-government`
- **Form:** frequent verbs with fixed case/preposition (бояться + genitive, помогать + dative, интересоваться + instrumental, ждать + accusative/genitive, зависеть от).
- **Use:** verbs learnt with their frame; also lexical causatives (заставить, дать, позволить + infinitive).
- **Pitfalls:** en/fr transitivity transfer.
- **Teach and prove:** frame cards; mastery: frame accuracy in production.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `sya-passive`
- **Form:** imperfective -ся verbs without an agent.
- **Use:** notices, processes, instructions.
- **Pitfalls:** perfective -ся as passive (often reflexive instead).
- **Teach and prove:** reading notices; mastery: recognition plus production in impersonal descriptions.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `time-and-concession-clauses`
- **Form:** пока, пока не, как только, после того как, перед тем как, до того как; хотя, несмотря на то что.
- **Use:** time relations and concession.
- **Pitfalls:** пока не read as "while not" (it means "until") [I].
- **Teach and prove:** timeline tasks; mastery: correct choice.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `genitive-of-negation-and-partitive`
- **Form:** genitive objects after negated verbs (variable, fading in speech); partitive genitive (-у/-ю on some nouns) for "some".
- **Use:** written norm versus spoken variation; не было/не будет + genitive for past/future absence.
- **Pitfalls:** nominative after не было; over-applying genitive of negation.
- **Teach and prove:** recognition plus the obligatory cases (не было/не будет); mastery: obligatory cases correct.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `placing-and-position-verbs`
- **Form:** класть/положить (lie flat), ставить/поставить (stand), вешать/повесить (hang) + в/на + accusative; лежать, стоять, висеть + в/на + prepositional.
- **Use:** putting versus being somewhere; orientation decides the verb.
- **Pitfalls:** one verb "put" (all); case mismatch.
- **Teach and prove:** picture tasks; mastery: verb plus case accuracy.
- **Sources:** TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `word-order-information`
- **Form:** topic first, new information last; neutral SVO; inversion for new subjects.
- **Use:** definiteness and focus without articles.
- **Pitfalls:** fixed SVO hides new/given contrast.
- **Teach and prove:** "which answers this question?" tasks; mastery: correct order choice.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `pust-and-optative`
- **Form:** пусть/пускай + 3rd person present or perfective future; хоть бы, если бы, только бы + past form.
- **Use:** third-person commands and permission, wishes; toasts and greetings use пусть frames (recognition).
- **Pitfalls:** infinitive or imperative instead of the пусть frame; en "let" mapped to давай.
- **Teach and prove:** contrast давай (us) versus пусть (them); mastery: correct frame.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `modal-words-certainty`
- **Form:** конечно, наверное, кажется, может быть, должно быть, вряд ли, видимо, по-моему; commas around them.
- **Use:** degree of certainty and source of view.
- **Pitfalls:** может быть used as a verb phrase; commas missing; наверное over-used as "maybe".
- **Teach and prove:** certainty scale tasks; mastery: correct scale placement plus punctuation.
- **Sources:** RG80 [I]; Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `superlative-and-equality`
- **Form:** такой же… как, так же… как; comparative + genitive; на + accusative difference; всё + comparative; как можно + comparative; -ейший/-айший, наи- (recognition).
- **Use:** equality, degree and progression.
- **Pitfalls:** чем plus genitive together; synthetic superlative over-used in speech.
- **Teach and prove:** compare tasks; mastery: correct equality and difference frames.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `correlative-conjunctions`
- **Form:** или… или, либо… либо, ни… ни (+ не on the verb), не только… но и, как… так и, то… то, зато.
- **Use:** paired coordination in speech and writing.
- **Pitfalls:** ни… ни without не on the verb; comma rules.
- **Teach and prove:** join tasks; mastery: correct pair and negation.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `work-and-study-vocab`
- **Form:** jobs, workplaces, applications, schools, universities, exams and grades (the 5-point grade scale) [I]; band 2,001–3,000. Each entry carries: stress, government, aspect partner.
- **Use:** The situations of the map row: jobs, workplaces, applications, schools and universities, exams and grades.
- **Pitfalls:** confusable study verbs (`confusable-verb-sets`).
- **Teach and prove:** Size and band (review B7): about 150 lemmas; rank band 2,001–3,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. CV and school talk; mastery: recall in context.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `technology-internet-vocab`
- **Form:** devices, apps, messengers, online services; English loans with their Russian gender and declension. Each entry carries: gender assigned to the loan, stress (often differs from English), colloquial short forms, and a flag where the consonant before е stays hard.
- **Use:** The situations of the map row: devices, apps, messengers and online services, with the English loans, their Russian gender and a flag where the consonant before е stays hard.
- **Pitfalls:** English stress; not declining declinable loans.
- **Teach and prove:** Size and band (review B7): about 100 lemmas; rank band 2,001–3,000, loans partly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. App-interface reading; mastery: recall plus correct gender.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `housing-vocab`
- **Form:** renting, flats, buildings, utilities, neighbours. Each entry carries: stress, abbreviations in rental ads.
- **Use:** The situations of the map row: renting, flats, buildings, utilities and neighbours.
- **Pitfalls:** room counting conventions [I].
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 2,001–3,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Rental-ad reading (authentic images); mastery: extraction accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-admin-vocab`
- **Form:** documents, registration, banks, forms, official letters. Each entry carries: stress, abbreviations, formal synonyms.
- **Use:** The situations of the map row: documents, registration, banks, forms and official letters.
- **Pitfalls:** formal/neutral synonyms mixed.
- **Teach and prove:** Size and band (review B7): about 80 lemmas; rank band 2,001–3,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Form filling; mastery: correct field completion.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `false-friends`
- **Form:** look-alikes keyed by native language (en, es, pt, fr mostly; loans from French and English). Each entry carries: the native-language look-alike and the real meaning.
- **Use:** The situations of the map row: words that look like words in the learner's language but differ in meaning, keyed by native language.
- **Pitfalls:** meaning by look-alike.
- **Teach and prove:** Size and band (review B7): about 60 lemmas; rank band 1–3,000 (pairs chosen by learner-language risk) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Per-native-language sets; mastery: meaning-choice accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; contrast notes [V-doc: `ru.md` §5]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `prefix-verb-families`
- **Form:** recurring prefix meanings across families (по-, при-, у-, вы-, пере-, за-, раз-, до-, про-). Each entry carries: base verb, prefix meaning, resulting aspect, secondary imperfective.
- **Use:** The situations of the map row: the recurring meanings of verb prefixes across families, to guess new verbs and their aspect partners.
- **Pitfalls:** assuming prefixation never changes meaning.
- **Teach and prove:** Size and band (review B7): about 120 lemmas; rank band 1–3,000 (prefixed verbs of frequent bases) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Guess-the-meaning tasks; mastery: guessing accuracy on unseen verbs.
- **Sources:** RG80 word formation [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `culture-bound-realia`
- **Form:** in-law terms (separate words for each in-law relation) [I]; holidays (New Year as the main family holiday) and customs; dacha, banya; Soviet and post-Soviet realia; religious calendar words; presented across the Russian-speaking world, not one state. Each entry carries: a short cultural gloss written neutrally, region tags where usage differs.
- **Use:** The situations of the map row: the separate word for each in-law (the husband's and the wife's parents and siblings), holidays and their customs, dacha and banya life, everyday realia of the Soviet and post-Soviet period, and religious calendar words, across the Russian-speaking world.
- **Pitfalls:** one word for all in-laws (all); politically loaded realia glossed with a slant.
- **Teach and prove:** Size and band (review B7): about 60 lemmas; rank band 2,001–3,000, mostly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Recognition first, explanation tasks for mediation; mastery: recognition plus a correct gloss. Sensitive-topic review per brief §6.
- **Sources:** RG80 [I]; [I] (judgement); rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `rhythm-and-reduction`
- **Form:** stress-timed rhythm; second-degree reduction far from the stress; clitics leaning on hosts.
- **Use:** Stress-timed rhythm, clitics leaning on the next word, strong reduction far from the stress. Scoring today: not automatic; listening tasks.
- **Pitfalls:** syllable-timed reading (es, fr, hi).
- **Teach and prove:** shadowing with captions; not gated.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `fast-speech-forms`
- **Form:** heavily reduced forms of fast speech (says, now, hello, shortened patronymics).
- **Use:** Recognising the heavily reduced forms of fast speech (says, now, hello, the shortened patronymics); recognition only. Scoring today: recognition only.
- **Pitfalls:** failure to map reduced to full form.
- **Teach and prove:** match reduced audio to the written form; mastery: recognition accuracy.
- **Sources:** Avanesov [I]; [I] (judgement); `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `prepositions-and-clitics-in-speech`
- **Form:** preposition + word as one phonetic word; voicing assimilation across the join (в, с, к), triggered only by a voiced obstruent, never by a sonorant or в; во, со, ко before some clusters; stress shifting onto the preposition (на́-, за́-, по́- in set pairs) or onto не (with был, было, были) [I].
- **Use:** Prepositions and не are said as one word with what follows: voicing assimilation across the join (в, с, к), the extra -о (во, со, ко) before some clusters, and stress moving onto a preposition or не in set pairs. Scoring today: transcript-only; listening segmentation tasks.
- **Pitfalls:** pausing after prepositions; stress kept on the noun in set pairs; не stressed never.
- **Teach and prove:** segmentation listening (where are the word breaks?), imitation; not gated.
- **Sources:** Avanesov [I]; ZAL [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `discourse-particles`
- **Form:** Frames by label: же (insistence, "after all"), ведь (shared knowledge), вот (presenting), ну (hesitation, urging), -то (contrastive topic), ли (question), разве (surprised doubt), неужели (surprised disbelief).
- **Use:** Situations: attitude in spoken turns. Register boundary: mostly spoken; overuse sounds pushy.
- **Pitfalls:** particles left out entirely so speech sounds flat (all), or же and ведь overused so it sounds pushy; -то confused with the indefinite -то of pronouns; разве and неужели used without the surprise they carry. [I]
- **Teach and prove:** recognition in clips with attitude choice; mastery: correct attitude identification, then use in chat.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `spoken-fillers`
- **Form:** Frames by label: ну, это, как бы, типа, так сказать, короче, вообще.
- **Use:** Situations: buying time, softening. Register boundary: типа and как бы are informal, judged by some as sloppy [I].
- **Pitfalls:** English fillers (um, like) kept inside Russian speech; типа and как бы used in formal speaking tasks; fillers overused once learnt. [I]
- **Teach and prove:** recognition plus moderate use; not graded strictly.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `idioms`
- **Form:** Frames by label: high-frequency idioms as units, each with a register tag and literal-versus-actual meaning.
- **Use:** Situations: everyday conversation. Register boundary: some idioms are rude; tagged.
- **Pitfalls:** idioms translated word for word from the learner's language; rude idioms used without knowing their register tag; idioms changed in form (a case ending or word swapped). [I]
- **Teach and prove:** recognition then use; mastery: meaning choice and one correct use per idiom.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `sequencing-a-story`
- **Form:** Frames by label: perfective chain for events, imperfective for background; сначала, потом, затем, наконец.
- **Use:** Situations: telling a story or plot. Register boundary: neutral.
- **Pitfalls:** the imperfective used for a chain of events (en, zh); the perfective used for background; time words without the aspect change they need. [I]
- **Teach and prove:** narrative tasks; mastery: aspect pattern correct across a story.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `expressing-opinion`
- **Form:** Frames by label: по-моему; думать + что; кажется with the dative; потому что.
- **Use:** Situations: opinions with reasons. Register boundary: neutral; directness is normal [I].
- **Pitfalls:** я думаю overused where по-моему is natural; the experiencer of мне кажется put in the nominative (the parenthetical кажется, set off by commas, is correct with any subject); over-hedged opinions where directness is normal [I].
- **Teach and prove:** opinion prompts; mastery: opinion plus reason.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `cause-and-consequence`
- **Form:** Frames by label: потому что, так как, поэтому; из-за (negative cause) versus благодаря (positive cause).
- **Use:** Situations: explaining reasons and results. Register boundary: так как more written.
- **Pitfalls:** из-за used for good causes and благодаря for bad ones; так как and поскольку overused in casual speech, where потому что is the everyday choice; потому что put before the main clause, where Russian prefers так как or поскольку (as a short answer to почему, потому что alone is normal). [I]
- **Teach and prove:** choose из-за/благодаря; mastery: correct choice.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `complaints-and-problems`
- **Form:** Frames by label: problem statement, polite request with бы, asking for a solution.
- **Use:** Situations: service problems. Register boundary: firm but polite; вы.
- **Pitfalls:** complaints made as bare imperatives that sound like orders; ты to staff; the problem stated without a request for a solution. [I]
- **Teach and prove:** complaint role-play; mastery: problem plus request in one turn.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `hopes-plans-ambitions`
- **Form:** Frames by label: собираюсь + infinitive, мечтаю о / + infinitive, хочу, чтобы + past form.
- **Use:** Situations: future plans. Register boundary: neutral.
- **Pitfalls:** хочу, чтобы followed by an infinitive or a present form instead of the past form; мечтаю with the wrong case (о + prepositional missed); собираюсь confused with готовлюсь. [I]
- **Teach and prove:** plan talk; mastery: correct чтобы use.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `online-comments-and-replies`
- **Form:** Frames by label: opinion frames, clarification questions.
- **Use:** Situations: comments and replies. Register boundary: ты by default among peers online; вы to institutions.
- **Pitfalls:** вы to peers in informal comment threads (reads as distant or ironic), ты to institutions; formal clarification questions copied into casual threads. [I]
- **Teach and prove:** reply tasks; mastery: on-topic, register-appropriate replies.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `summarising-a-short-text`
- **Form:** Frames by label: impersonal говорится + о and the prepositional; автор with a verb of saying + что.
- **Use:** Situations: passing on a short clear text. Register boundary: neutral.
- **Pitfalls:** copying sentences from the source instead of relaying; the reporting verb missing, so the summary reads as one's own view; говорится о followed by the accusative. [I]
- **Teach and prove:** summary tasks graded on content; mastery: key points covered.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `checking-understanding`
- **Form:** Frames by label: иметь в виду ("mean"); a ли-question about one's own understanding; повторите with пожалуйста.
- **Use:** Situations: confirming details. Register boundary: ты/вы.
- **Pitfalls:** asking for repetition with a bare что? that sounds abrupt; повторите without пожалуйста; иметь в виду built with the wrong case. [I]
- **Teach and prove:** dialogue tasks; mastery: appropriate check used.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `informal-go-between`
- **Form:** Frames by label: reported speech: verbs of saying + что, verbs of asking + чтобы.
- **Use:** Situations: relaying between two people. Register boundary: ты/вы shift when relaying.
- **Pitfalls:** the ты/вы level of the original kept when relaying to someone else; a request relayed with что instead of чтобы; pronouns not shifted to the new speaker. [I]
- **Teach and prove:** three-party tasks; mastery: correct relay with pronoun shifts.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `formal-register`
- **Form:** Frames by label: name + patronymic; Вы capitalised; set openings (уважаемый/уважаемая) and closings.
- **Use:** Situations: formal emails and letters. Register boundary: formal only.
- **Pitfalls:** openings and closings translated from en (dear, best regards) instead of the Russian formulas; Вы not capitalised in a letter to one person; the patronymic left out in the greeting. [I]
- **Teach and prove:** email writing; mastery: correct opening, address and closing.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; TRKI B1 [I]; reviewed in `reviews/ru.md` [V-doc]

### `spoken-vs-written-russian`
- **Form:** Frames by label: reduced forms, ellipsis, particles, word order in speech; participles and long sentences in writing.
- **Use:** Situations: noticing what differs. Register boundary: descriptive, not prescriptive.
- **Pitfalls:** spoken ellipsis and particles copied into writing; participles and long written sentences used in speech, which sounds stilted; reduced forms treated as errors. [I]
- **Teach and prove:** sort features into spoken/written; mastery: sorting accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

## B2

36 concepts, in map order.

### `active-participles`
- **Form:** present -ущий/-ющий, -ащий/-ящий (imperfective only); past -вший/-ший; declined like adjectives.
- **Use:** compact relative clauses in news and writing; rare in conversation [I].
- **Pitfalls:** forming present participles from perfectives; using them in casual speech.
- **Teach and prove:** recognition first (unpack to который), production at C1; mastery: unpacking accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `passive-participles`
- **Form:** present -емый/-имый; past -нный/-енный/-тый; short forms -н, -на, -но, -ны.
- **Use:** signs, notices, news; short past passive for results (закрыт type).
- **Pitfalls:** single versus double н (writing); long form used predicatively.
- **Teach and prove:** sign and headline reading; mastery: recognition plus short-form production.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `verbal-adverbs`
- **Form:** imperfective -я/-а (simultaneous); perfective -в/-вши/-ши, and -я on some prefixed verbs (the "having come/entered" type) (prior).
- **Use:** written narration and instructions; same-subject rule.
- **Pitfalls:** dangling verbal adverbs (different subject) (all).
- **Teach and prove:** recognition then transform tasks; mastery: same-subject rule respected.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `three-passives`
- **Form:** imperfective -ся; perfective short participle + быть; subjectless 3rd person plural.
- **Use:** which passive fits: process (ся), result (participle), agentless everyday statements (plural).
- **Pitfalls:** en-style passive everywhere; perfective -ся as passive.
- **Teach and prove:** choose-the-natural-version tasks; mastery: ≥ 80% natural choice.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `aspect-nuances`
- **Form:** general-factual imperfective, annulled result (imperfective past for a reversed action), aspect with modal words.
- **Use:** fine distinctions natives use without thinking.
- **Pitfalls:** perfective for "have you ever" questions.
- **Teach and prove:** interpretation tasks (what does this aspect imply?); mastery: interpretation accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `impersonal-infinitive-sentences`
- **Form:** dative + infinitive (deliberation, necessity); не + infinitive (impossibility); impersonal verbs (повезло, не спится type).
- **Use:** modal nuances without modal verbs.
- **Pitfalls:** nominative subject added.
- **Teach and prove:** recognition then controlled production; mastery: correct reading of the modal meaning.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `complex-conjunctions`
- **Form:** в связи с тем что, благодаря тому что, так как, поскольку, в то время как; split comma rule.
- **Use:** written argumentation.
- **Pitfalls:** register mismatch in speech.
- **Teach and prove:** register sorting and joining; mastery: correct conjunction per register.
- **Sources:** TRKI B2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `numerals-full`
- **Form:** full declension of compound numbers; полтора/полторы; approximation by inversion (noun before numeral).
- **Use:** news, statistics; approximation in speech.
- **Pitfalls:** only the last element declined.
- **Teach and prove:** reading numbers aloud in context (news audio); mastery: listening comprehension of numbers.
- **Sources:** ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `verbal-prefix-meanings`
- **Form:** за- (start), раз-/-ся (disperse, intensity), до- (complete), пере- (redo, over-), недо- (under-), при- (approach, attach), вы- (out, thoroughly), with -ся patterns.
- **Use:** inferring new verbs; aspectual versus lexical prefixes.
- **Pitfalls:** treating all prefixes as pure perfectivisers.
- **Teach and prove:** prefix meaning tasks; mastery: inference accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `formal-prepositions`
- **Form:** в течение, вследствие, в целях, согласно (+ dative), по мере, в отличие от; spelling (в течение, -е ending) [I].
- **Use:** news and official writing.
- **Pitfalls:** case after согласно; spelling of fused prepositions.
- **Teach and prove:** reading and controlled writing; mastery: case and spelling.
- **Sources:** TRKI B2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `emphatic-word-order`
- **Form:** fronting and final placement for contrast; with IK-2 accent.
- **Use:** emphasis and correction.
- **Pitfalls:** emphasis by order without matching intonation.
- **Teach and prove:** pair with `contrastive-stress-intonation`; mastery: correct interpretation.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `reporting-in-the-news`
- **Form:** по словам + genitive, как сообщает + source, якобы (doubt), мол/дескать (colloquial reportative).
- **Use:** marking claims as someone else's; якобы signals distance or doubt.
- **Pitfalls:** ignoring якобы's doubt.
- **Teach and prove:** source-and-stance identification in headlines; mastery: stance accuracy.
- **Sources:** TRKI B2 [I]; reviewed in `reviews/ru.md` [V-doc]

### `participle-or-kotoryy`
- **Form:** participle phrase versus который clause.
- **Use:** choice by register and sentence length.
- **Pitfalls:** participles in speech; long participle chains in informal writing.
- **Teach and prove:** register-rewrite tasks; mastery: appropriate choice.
- **Sources:** [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

### `verbal-nouns-nominalisation`
- **Form:** -ние/-ение, -тие, -ка, zero-suffix deverbal nouns; the verb's object and subject → genitive (noun chains).
- **Use:** the core of news, academic and official Russian; unpacking chains into clauses is the reading skill.
- **Pitfalls:** losing who-did-what in genitive chains; wrong government after the noun.
- **Teach and prove:** unpack-the-chain tasks (noun phrase → clause); mastery: unpacking accuracy on headlines.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `news-and-media-vocab`
- **Form:** press, broadcast and online media; band 3,001–5,000. Each entry carries: stress, register, collocations.
- **Use:** The situations of the map row: broadcast, press and online media vocabulary.
- **Pitfalls:** loanword stress.
- **Teach and prove:** Size and band (review B7): about 250 lemmas; rank band 3,001–5,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Headline reading; mastery: recall in context.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `society-politics-vocab`
- **Form:** institutions, elections, law, social questions in neutral wording; editorial policy of the brief §6 applies (no state framing as fact). Each entry carries: neutral gloss, register, region tags where terms differ by country.
- **Use:** The situations of the map row: institutions, elections, law and social questions, in neutral wording.
- **Pitfalls:** loaded synonyms used as neutral.
- **Teach and prove:** Size and band (review B7): about 250 lemmas; rank band 3,001–5,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. News-text reading; mastery: neutral-term choice.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `business-and-economy-vocab`
- **Form:** companies, labour market, finance, trade. Each entry carries: stress, abbreviations, loan status.
- **Use:** The situations of the map row: companies, the labour market, finance and trade.
- **Pitfalls:** anglicism versus native-term register.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 3,001–5,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Business news; mastery: recall.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `science-environment-vocab`
- **Form:** climate, energy, health research, technology. Each entry carries: international-root links, stress.
- **Use:** The situations of the map row: climate, energy, health research and technology in the news.
- **Pitfalls:** stress by international pattern.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 3,001–5,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Popular-science clips; mastery: recall.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `arts-culture-vocab`
- **Form:** literature, film, music, theatre, ballet, reviews. Each entry carries: stress, review-genre collocations.
- **Use:** The situations of the map row: literature, film, music, theatre and ballet, and reviews.
- **Pitfalls:** register of evaluative words.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 3,001–5,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Review reading; mastery: recall.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `word-building`
- **Form:** roots, prefixes and suffixes (agent -тель, -ник; abstract -ость, -ство; adjective -ный, -ский). Each entry carries: root family links.
- **Use:** The situations of the map row: roots, prefixes and suffixes for understanding and forming new words.
- **Pitfalls:** over-generalised suffixes.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 3,001–5,000 (derived members of known families) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Word-family maps; mastery: inference on unseen words.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; RG80 [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `acronyms-and-stump-compounds`
- **Form:** initialisms read as letters or as words; their gender (by head noun or by form) and whether they decline; clipped compounds (гос-, спец-, -ком type). Each entry carries: expansion, reading (letters or word), gender, declension flag.
- **Use:** The situations of the map row: initialisms read as letters or as words, their gender and whether they decline, and compounds built from clipped word beginnings, as used in news, institutions and the workplace.
- **Pitfalls:** reading letter-names wrongly; gender by form instead of head noun.
- **Teach and prove:** Size and band (review B7): about 60 lemmas; rank band 3,001–5,000, mostly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. News reading with tap-to-expand; mastery: expansion and reading accuracy.
- **Sources:** RG80 word formation [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `stress-patterns-in-paradigms`
- **Form:** main mobile stress patterns (fixed stem, fixed ending, shifts in plural, shifts in past feminine) [I, ZAL].
- **Use:** The main mobile stress patterns in nouns, verbs and short adjectives, so new forms are stressed right. Scoring today: stress position in read-aloud tasks; transcript-only today.
- **Pitfalls:** stress kept fixed across the paradigm.
- **Teach and prove:** pattern groups; mastery: stress-marking on unseen forms of known words.
- **Sources:** ZAL [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `contrastive-stress-intonation`
- **Form:** moving the main accent (IK-2) for contrast and correction.
- **Use:** Moving the main stress and pitch for contrast and correction. Scoring today: not automatic.
- **Pitfalls:** contrast by word order alone; en-style final rise.
- **Teach and prove:** "which word is contrasted?" listening; not gated.
- **Sources:** Bryzgunova [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `argument-connectors`
- **Form:** Frames by label: во-первых, во-вторых; кроме того; однако; тем не менее; таким образом; итак.
- **Use:** Situations: argument writing and talks. Register boundary: written-formal; comma after introductory words.
- **Pitfalls:** connectors without the comma after the introductory word; однако and но treated as interchangeable in position; the same connector repeated through a text. [I]
- **Teach and prove:** structured writing; mastery: connectors plus punctuation.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `concession-and-opposition`
- **Form:** Frames by label: хотя, несмотря на, однако, зато, с одной стороны / с другой стороны.
- **Use:** Situations: conceding and contrasting. Register boundary: neutral to formal.
- **Pitfalls:** несмотря на followed by a clause without то что; зато used for plain contrast. Note: хотя…, но in one sentence is accepted in Russian (unlike en "although…, but"), so it is not marked as an error, though careful style often drops the но. [I]
- **Teach and prove:** argue-both-sides tasks; mastery: concession plus counter.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `facilitating-a-discussion`
- **Form:** Frames by label: inviting views (а + question word as a turn opener), building on others, summarising.
- **Use:** Situations: group discussion. Register boundary: вы in mixed groups.
- **Pitfalls:** ты to some and вы to others in one mixed group; turn-taking phrases translated from en; a discussion summarised as one's own view. [I]
- **Teach and prove:** AI-group discussion (not built; Open questions, item 11); mastery: rubric R, with the facilitation moves as the required frames.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `hedging-and-nuance`
- **Form:** Frames by label: бы, modal words (`modal-words-certainty`), particles, вроде, как будто.
- **Use:** Situations: softening claims. Register boundary: вроде colloquial.
- **Pitfalls:** вроде used in formal writing; hedges stacked so the claim disappears; бы placed after the verb it modifies inconsistently. [I]
- **Teach and prove:** soften-this-claim tasks; mastery: appropriate hedges.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `online-collaboration`
- **Form:** Frames by label: linking contributions, handling disagreement.
- **Use:** Situations: online group work. Register boundary: ты/вы norms per platform.
- **Pitfalls:** platform norms on ты/вы ignored; disagreement phrased as personal criticism; English work jargon used where a Russian term is expected. [I]
- **Teach and prove:** shared-document tasks; mastery: coherent contributions.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `polite-disagreement`
- **Form:** Frames by label: не + согласен/согласна; a verb of saying softened with бы; не совсем as a softener.
- **Use:** Situations: disagreeing. Register boundary: direct disagreement among equals is often normal, not rude [I]; softer with superiors.
- **Pitfalls:** en-style over-softening that reads as agreement; не согласен used by a woman; direct disagreement used with superiors in the same form as with equals. [I]
- **Teach and prove:** disagreement role-play (scene, not built; Open questions, item 11); mastery: rubric R, with no rudeness flag from the LLM check.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; [I]; reviewed in `reviews/ru.md` [V-doc]

### `reformulating`
- **Form:** Frames by label: то есть, иначе говоря, вернее, точнее.
- **Use:** Situations: clarifying and correcting oneself. Register boundary: neutral.
- **Pitfalls:** то есть overused as a filler; вернее and точнее confused with a plain "or"; self-corrections that restart the whole sentence. [I]
- **Teach and prove:** reformulation tasks; mastery: appropriate marker.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `relaying-detailed-arguments`
- **Form:** Frames by label: reporting verbs, по словам, attribution frames.
- **Use:** Situations: passing on complex texts. Register boundary: neutral/formal.
- **Pitfalls:** claims relayed without attribution, so they read as the learner's own; по словам followed by the nominative; reporting verbs limited to сказать. [I]
- **Teach and prove:** relay tasks graded on content and attribution; mastery: complete attribution.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `structuring-an-argument`
- **Form:** Frames by label: introduction, development, conclusion connectors.
- **Use:** Situations: essays and talks. Register boundary: formal.
- **Pitfalls:** en paragraph formulas translated word for word; the conclusion opened with the same connector as the introduction; no signposting between points. [I]
- **Teach and prove:** essay outlines; mastery: structure present.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `verb-noun-collocations`
- **Form:** Frames by label: light-verb phrases of formal Russian (принимать решение, оказывать помощь type), fixed verb–noun pairs.
- **Use:** Situations: natural phrasing. Register boundary: light-verb phrases are formal; in speech the simple verb is usual.
- **Pitfalls:** light-verb phrases used in casual speech; the wrong light verb chosen by transfer (en 'make a decision' with делать instead of the set verb); the noun put in the wrong case after the light verb. [I]
- **Teach and prove:** collocation matching; mastery: collocation accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `professional-writing-register`
- **Form:** Frames by label: neutral tone, set formulas, Вы.
- **Use:** Situations: work emails, reports, applications. Register boundary: avoids colloquialisms and over-bureaucratic chains.
- **Pitfalls:** colloquial forms in work emails; over-bureaucratic noun chains in short messages; Вы not capitalised in a letter to one person. [I]
- **Teach and prove:** work email tasks; mastery: register-appropriate texts.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `everyday-colloquial-russian`
- **Form:** Frames by label: everyday slang, softened swearing substitutes, tag words, casual syntax.
- **Use:** Situations: films and conversation. Register boundary: recognition first; strong language filtered below C1.
- **Pitfalls:** colloquial words produced with strangers or in writing; softened swearing substitutes used without knowing what they stand in for; casual syntax read as errors when heard. [I]
- **Teach and prove:** clip comprehension; mastery: recognition accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `imperative-politeness-by-aspect`
- **Form:** Frames by label: imperfective imperative (invitation, encouragement, or impatience) versus perfective (polite one-off request or sharp order), by context [I].
- **Use:** Situations: commands and invitations. Register boundary: intonation and context decide; misuse can sound rude.
- **Pitfalls:** the perfective imperative used for invitations (sounds like a demand); the imperfective imperative used for a one-off request in tense situations, where it can sound impatient; intonation ignored [I].
- **Teach and prove:** interpretation tasks with audio; mastery: interpretation accuracy.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

## C1

27 concepts, in map order.

### `participial-phrases-in-writing`
- **Form:** long participle and verbal-adverb phrases; placement before/after the noun; commas (`punctuation-complex-sentences`).
- **Use:** academic and journalistic prose; productive in writing at C1.
- **Pitfalls:** comma placement; dangling verbal adverbs; over-long chains.
- **Teach and prove:** rewrite-into-written-style tasks; mastery: graded writing with no participle errors.
- **Sources:** RG80 [I]; Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `colloquial-syntax`
- **Form:** ellipsis of motion and speech verbs, nominative topics, split constituents, repetition.
- **Use:** relaxed speech; understood and used appropriately.
- **Pitfalls:** treating it as error; using it in writing.
- **Teach and prove:** clip analysis; mastery: comprehension plus appropriate use in chat.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `punctuation-complex-sentences`
- **Form:** commas around participle phrases (after the noun), verbal-adverb phrases, introductory words, subordinate clauses; dash and colon rules [I, Lopatin].
- **Use:** Russian punctuation is largely syntactic and strictly normed.
- **Pitfalls:** en-style optional commas; missing comma before что/который.
- **Teach and prove:** punctuation-insertion tasks; mastery: ≥ 90% correct commas.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `agreement-edge-cases`
- **Form:** agreement with numerals and quantity words (singular/plural verb), collective nouns, masculine titles for women (verb agreement by sex in the past).
- **Use:** variation with norm preferences.
- **Pitfalls:** forcing one rule where the norm allows two.
- **Teach and prove:** acceptability judgements; mastery: accepts both where the norm does.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `rare-government-and-doublets`
- **Form:** unusual government; variant endings (genitive -а/-у, plural -и/-а, -ов/zero) with register differences.
- **Use:** fine register control.
- **Pitfalls:** treating variants as errors.
- **Teach and prove:** register-choice tasks; mastery: correct register for a variant.
- **Sources:** ZAL [I]; reviewed in `reviews/ru.md` [V-doc]

### `aspect-stylistics`
- **Form:** historic present, vivid imperfective narration, perfective future of habitual action, perfective with как for sudden events.
- **Use:** storytelling and style.
- **Pitfalls:** tense-consistency rules from en.
- **Teach and prove:** narrative analysis and retelling; mastery: stylistic shifts recognised and used.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `academic-lexicon`
- **Form:** general academic vocabulary, many Church Slavonic and international roots; band 5,001–8,000. Each entry carries: register, root family, stress.
- **Use:** The situations of the map row: general academic vocabulary of reports, essays and lectures, many of Church Slavonic and international origin.
- **Pitfalls:** register mixing.
- **Teach and prove:** Size and band (review B7): about 400 lemmas; rank band 5,001–8,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Lecture and essay reading; mastery: recall in context.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `proverbs-and-references`
- **Form:** proverbs and the quotations from films, cartoons and literature that people allude to; shared across the Russian-speaking world. Each entry carries: literal gloss, meaning, source, register.
- **Use:** The situations of the map row: proverbs and the quotations from films, cartoons and literature that people allude to.
- **Pitfalls:** literal reading.
- **Teach and prove:** Size and band (review B7): about 150 lemmas; rank band off-band (fixed expressions, counted as units) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Recognise-and-explain tasks; mastery: correct meaning.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `synonym-precision`
- **Form:** near-synonyms by meaning, register and collocation. Each entry carries: contrast notes, collocates.
- **Use:** The situations of the map row: near-synonyms and their differences in meaning, register and collocation.
- **Pitfalls:** register mismatch.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band 5,001–8,000 (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Best-word choice; mastery: accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `slang-and-youth-lexicon`
- **Form:** current informal words from vlogs, music and chats, with age, region and expected lifespan. Each entry carries: date seen, region tag, register, stability flag; reviewed yearly.
- **Use:** The situations of the map row: current informal words from vlogs, music and chats, with their age, region and how long they are likely to last.
- **Pitfalls:** using dated slang; anglicism slang in formal contexts.
- **Teach and prove:** Size and band (review B7): about 200 lemmas; rank band off-band (subtitles under-count slang; spoken counts from pool transcripts) (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Recognition first; mastery: recognition accuracy.
- **Sources:** [I]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `expressive-intonation`
- **Form:** IK-5 to IK-7 (exclamation, admiration, irony/impatience) [I, Bryzgunova].
- **Use:** Intonation for surprise, irony, impatience and emphasis (IK-5 to IK-7). Scoring today: not automatic; listening interpretation.
- **Pitfalls:** reading irony literally.
- **Teach and prove:** emotion identification in clips; not gated.
- **Sources:** Bryzgunova [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `regional-pronunciation-recognition`
- **Form:** northern okanye, southern fricative г, and the standard as spoken in Belarus, Kazakhstan, Ukraine, the Baltics, Israel and elsewhere [I].
- **Use:** Northern full о, southern fricative г and the standard as spoken in different countries, followed without effort. Scoring today: recognition only; never a production target or error.
- **Pitfalls:** treating regional forms as mistakes.
- **Teach and prove:** listening comprehension across varieties; mastery: comprehension accuracy.
- **Sources:** Avanesov [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `debate-and-persuasion`
- **Form:** Frames by label: anticipating objections, rhetorical questions, concessive frames.
- **Use:** Situations: arguing at length. Register boundary: formal or semi-formal.
- **Pitfalls:** rhetorical questions overused; objections answered with personal remarks; formal frames mixed with colloquial ones. [I]
- **Teach and prove:** debate tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `explaining-cultural-references`
- **Form:** Frames by label: paraphrase, source, context.
- **Use:** Situations: explaining references to outsiders. Register boundary: neutral; avoid one-country framing.
- **Pitfalls:** references explained from one country's view only; literal translations of titles or quotes; the reference over-explained to a Russian-speaking listener. [I]
- **Teach and prove:** mediation tasks; mastery: accurate explanation.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `idiomatic-fluency`
- **Form:** Frames by label: idioms, particles, fixed expressions used without searching.
- **Use:** Situations: natural conversation. Register boundary: per idiom.
- **Pitfalls:** idioms forced into speech to sound fluent; fixed expressions altered in form; particles placed where the learner's language would put them. [I]
- **Teach and prove:** spontaneous dialogue; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `irony-and-understatement`
- **Form:** Frames by label: ironic particles (ну да, ага as labels), intonation (IK-7), understatement.
- **Use:** Situations: humour and deadpan. Register boundary: irony with strangers can misfire.
- **Pitfalls:** irony used with strangers or in writing where it misfires; ну да and ага taken literally as agreement; deadpan understatement read as hostility (not tied to one native language). [I]
- **Teach and prove:** literal-or-ironic tasks with audio; mastery: accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; [I]; reviewed in `reviews/ru.md` [V-doc]

### `steering-a-discussion`
- **Form:** Frames by label: open questions, summarising, weighing viewpoints.
- **Use:** Situations: guiding a group. Register boundary: вы in mixed groups.
- **Pitfalls:** steering phrases that sound like orders; a summary that drops one side; ты/вы level of the group ignored. [I]
- **Teach and prove:** AI-group discussion; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `storytelling-and-anecdote`
- **Form:** Frames by label: historic present, timing, the punchline.
- **Use:** Situations: telling a story or anekdot. Register boundary: anekdot themes can be offensive; content filter.
- **Pitfalls:** the historic present switched in and out at random; the punchline lost to a wrong aspect or word order; anekdot themes that offend the audience. [I]
- **Teach and prove:** retelling tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `synthesis-of-sources`
- **Form:** Frames by label: attribution frames for each claim.
- **Use:** Situations: combining sources. Register boundary: formal.
- **Pitfalls:** claims without attribution; one source paraphrased at length while others are dropped; attribution frames repeated without variety. [I]
- **Teach and prove:** synthesis writing; mastery: all claims attributed.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `wordplay-and-humour`
- **Form:** Frames by label: wordplay on aspect, prefixes, stress homographs.
- **Use:** Situations: puns and comedy. Register boundary: per item.
- **Pitfalls:** puns that depend on the learner's language; stress homographs missed; humour explained instead of delivered. [I]
- **Teach and prove:** explain-the-joke tasks; mastery: explanation accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `written-cohesion`
- **Form:** Frames by label: reference words (данный, этот, последний, вышеупомянутый), connectors, word order.
- **Use:** Situations: long texts. Register boundary: formal writing.
- **Pitfalls:** данный and вышеупомянутый overused outside formal text; pronoun reference that points to the wrong noun because of free word order; connectors repeated. [I]
- **Teach and prove:** cohesion-repair tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `register-switching`
- **Form:** Frames by label: lexical and syntactic markers of each register.
- **Use:** Situations: moving between formal, neutral, colloquial. Register boundary: the skill itself.
- **Pitfalls:** mixing registers inside one turn; colloquial words in formal writing; bookish forms in casual speech. [I]
- **Teach and prove:** rewrite-in-register tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `online-tone-and-register`
- **Form:** Frames by label: ты/вы online, punctuation as tone (the bracket smile, full stops read as cold) [I].
- **Use:** Situations: platform and audience. Register boundary: per platform.
- **Pitfalls:** full stops and no smiles read as cold in casual chats [I]; ты or вы chosen by en habits; formal openings in quick messages. [I]
- **Teach and prove:** tone-matching tasks; mastery: appropriate tone.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `strong-language-awareness`
- **Form:** Frames by label: strength scale; euphemisms; where never acceptable; legal restrictions on mat in media in Russia noted [I].
- **Use:** Situations: recognising mat and other strong words. Register boundary: recognition only; never produced by the app.
- **Pitfalls:** underestimating how strong a word is, because subtitles soften it; using a heard swear word as a mild intensifier; not recognising euphemistic substitutes. [I]
- **Teach and prove:** strength-ranking with masked forms; mastery: recognition accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; [I]; reviewed in `reviews/ru.md` [V-doc]

### `literary-and-journalistic-register`
- **Form:** Frames by label: participial syntax, Church Slavonic lexis, conventions of each genre.
- **Use:** Situations: literary prose and quality journalism. Register boundary: written.
- **Pitfalls:** Church Slavonic lexis used in everyday writing; journalistic clichés copied into essays; participial syntax over-used. [I]
- **Teach and prove:** genre identification; mastery: accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `bureaucratic-style`
- **Form:** Frames by label: noun chains, light-verb phrases, set formulas; explaining them in plain Russian.
- **Use:** Situations: official letters, contracts, notices. Register boundary: official only; parodied in speech.
- **Pitfalls:** noun chains copied into plain explanations; set formulas misread; bureaucratic style used in speech, where it is heard as parody. [I]
- **Teach and prove:** plain-language rewrite tasks; mastery: accurate unpacking.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `mixed-speech-and-code-switching`
- **Form:** Frames by label: recognisable features by label only (lexical borrowing, mixed morphology, anglicism verbs with Russian endings).
- **Use:** Situations: hearing Russian mixed with Ukrainian or Belarusian (surzhyk, trasianka), English-heavy IT and marketing jargon, and heritage speakers' Russian. Register boundary: recognition only; described neutrally, never mocked; politically sensitive (brief §6), so no content implies a hierarchy of speakers.
- **Pitfalls:** mixed varieties treated as errors or mocked; features of surzhyk or trasianka copied into neutral Russian; heritage speakers' Russian judged by textbook norms. [I]
- **Teach and prove:** comprehension of authentic clips with neutral notes; mastery: comprehension accuracy.
- **Sources:** [I]; [I] (judgement); reviewed in `reviews/ru.md` [V-doc]

## C2

17 concepts, in map order.

### `older-and-church-slavonic-forms`
- **Form:** pre-1918 letters (ѣ, і, ѳ, ѵ, final ъ), Church Slavonic forms in fixed expressions, older endings in literature [I].
- **Use:** old books, religious texts, retro branding.
- **Pitfalls:** reading ѣ as a separate sound; misreading final ъ.
- **Teach and prove:** recognition only; mastery: decoding accuracy.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `stylistic-word-order`
- **Form:** marked orders for rhythm and emphasis across long sentences; adjective postposition in style.
- **Use:** literary and rhetorical effect.
- **Pitfalls:** unintended emphasis.
- **Teach and prove:** analysis and rewriting; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** RG80 [I]; reviewed in `reviews/ru.md` [V-doc]

### `orthography-and-norm-variants`
- **Form:** disputed spelling and stress points; ё in careful text; the dictionaries that settle them (Lopatin, orthoepic dictionaries).
- **Use:** editing and careful writing.
- **Pitfalls:** assuming one correct stress where the norm allows variants.
- **Teach and prove:** dictionary look-up tasks; mastery: correct reference use.
- **Sources:** Lopatin [I]; reviewed in `reviews/ru.md` [V-doc]

### `connotation-and-nuance`
- **Form:** connotations of near-synonyms, historically loaded words; band 8,001–12,000+. Each entry carries: connotation note, period and region tags.
- **Use:** The situations of the map row: the connotations of near-synonyms, including historically loaded words.
- **Pitfalls:** neutral reading of loaded words.
- **Teach and prove:** Size and band (review B7): about 300 lemmas; rank band 8,001–12,000+ (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Connotation choice; mastery: accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `rare-and-literary-lexicon`
- **Form:** rare, literary and dated words in literature and essays. Each entry carries: register, period tag.
- **Use:** The situations of the map row: rare, literary and dated words met in literature and essays.
- **Pitfalls:** using dated words as neutral.
- **Teach and prove:** Size and band (review B7): about 500 lemmas; rank band 8,001–12,000+, mostly off-band (`frequency/ru.md`, Targets and bands). Mastery: 80% of the set recalled on two different days. Reading support; mastery: recognition.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; rank band from `frequency/ru.md` (Targets and bands) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `prosody-for-precision`
- **Form:** full control of stress, rhythm, melody for fine distinctions.
- **Use:** Full control of stress, rhythm and melody for fine distinctions. Scoring today: not automatic; rubric on recordings later.
- **Pitfalls:** residual L1 rhythm.
- **Teach and prove:** shadowing and reading aloud; not gated.
- **Sources:** Bryzgunova [I]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `regional-accents`
- **Form:** regional and national varieties at natural speed.
- **Use:** Following regional and national varieties of Russian at natural speed. Scoring today: comprehension only.
- **Pitfalls:** none expected at this level beyond fatigue with unfamiliar varieties.
- **Teach and prove:** varied authentic audio; mastery: comprehension accuracy.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; `phonology/ru.md` (Concept notes) [V-doc]; reviewed in `reviews/ru.md` [V-doc]

### `allusion-and-wordplay`
- **Form:** Frames by label: allusions to literature, film, songs; puns.
- **Use:** Situations: sophisticated wordplay and allusion. Register boundary: audience-dependent.
- **Pitfalls:** allusions missed because the source is unknown; allusions explained at length to a listener who shares them; puns that do not work in Russian stress. [I]
- **Teach and prove:** explain-and-produce tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `building-consensus`
- **Form:** Frames by label: summarising positions, proposing compromise.
- **Use:** Situations: complex discussions. Register boundary: formal or semi-formal.
- **Pitfalls:** compromise proposals that sound like concessions of defeat; positions summarised unevenly; formal and colloquial frames mixed. [I]
- **Teach and prove:** AI-group negotiation; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `explaining-how-a-text-works`
- **Form:** Frames by label: analysis vocabulary, attribution.
- **Use:** Situations: analysing slant and irony. Register boundary: formal.
- **Pitfalls:** the text's view reported as the learner's own; irony read literally; analysis vocabulary used loosely. [I]
- **Teach and prove:** text analysis; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `fine-modification`
- **Form:** Frames by label: particles, degree words, modifiers.
- **Use:** Situations: shading meaning. Register boundary: per item.
- **Pitfalls:** degree words stacked; particles used where they change the meaning; modifiers translated from the learner's language. [I]
- **Teach and prove:** paraphrase-with-nuance tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `genre-conventions`
- **Form:** Frames by label: structure and formulas per genre.
- **Use:** Situations: reports, reviews, essays, complex letters. Register boundary: per genre.
- **Pitfalls:** en genre structure copied; formulas from one genre used in another; register of the genre missed. [I]
- **Teach and prove:** genre writing; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `managing-online-friction`
- **Form:** Frames by label: de-escalation frames, acknowledgement, reframing.
- **Use:** Situations: defusing online conflict. Register boundary: platform norms.
- **Pitfalls:** de-escalation phrases that sound sarcastic; ты/вы switched mid-thread; replies that restate the conflict. [I]
- **Teach and prove:** scenario replies; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `self-repair-and-restructuring`
- **Form:** Frames by label: вернее, точнее, то есть; restarts.
- **Use:** Situations: restructuring mid-utterance. Register boundary: spoken.
- **Pitfalls:** restarting the sentence from scratch instead of repairing; repair words overused; long silences while searching. [I]
- **Teach and prove:** spontaneous speech tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `social-meaning-of-variation`
- **Form:** Frames by label: descriptive notes on variants.
- **Use:** Situations: what regional, social, generational and national variation signals. Register boundary: never ranks speakers; politically sensitive topics (language status in neighbouring states) handled per brief §6.
- **Pitfalls:** ranking varieties or speakers; presenting one country's norm as the only correct one; political framing of language status in neighbouring states (brief §6). [I]
- **Teach and prove:** discussion and mediation tasks; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `institutional-and-diplomatic-register`
- **Form:** Frames by label: formulaic openings, hedged positions, nominal style.
- **Use:** Situations: institutions, diplomacy, formal public speech. Register boundary: formal only.
- **Pitfalls:** colloquial forms in formal public speech; formulas misused; hedged positions read as agreement. [I]
- **Teach and prove:** speech and communiqué analysis; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

### `cross-cultural-mediation`
- **Form:** Frames by label: directness, smiling norms, hospitality, formality differences.
- **Use:** Situations: mediating between Russian-speaking and other communities. Register boundary: no stereotypes; differences framed as tendencies [I].
- **Pitfalls:** stereotypes stated as facts; differences presented as fixed national traits rather than tendencies [I]; one side's norms presented as the standard. [I]
- **Teach and prove:** mediation scenarios; mastery: rubric R (Conventions above): the Form or Frame labels above, register and stance by the LLM check, two passes on different days. ---
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; reviewed in `reviews/ru.md` [V-doc]

## Open questions and owner decisions

None of these is open in the review sense: each is an **owner** row of the disagreement log in
`reviews/ru.md` and a judgement call in the map (`ru.md` §6). The interim numbering is kept so
older references still resolve.

1. **OpenCorpora licence** (behind `pymorphy3-dicts-ru`): not readable at source; confirm before
   shipping any lemma table. Log D11; map call 18.
2. **Leipzig terms:** read the terms page in a browser; if CC BY 4.0 is confirmed, use it as the
   written companion instead of wordfreq (no share-alike). Log D12; map call 18.
3. **`ru_full.txt`:** commit the counting script and rerun the coverage on the full list
   (`frequency/ru.md`, Checks). Log D7; map call 17.
4. **Files outside the language bundle:** `docs/languages/ru.md` §2.1 calls FrequencyWords
   "Repository MIT" (its README says content is CC BY-SA 4.0); the curriculum index
   (`docs/curriculum/README.md`) still says 228 concepts for ru (now 246). Its "13 script-track
   concepts" is not drift: it follows `non-latin-foundation.md` §2.1, which counts the 12
   `script-` concepts plus `alphabet-and-spelling-aloud` (review B10). Log D9; map call 14.
5. **кофе gender:** accept neuter with a note (current notes) or mark it as an error in formal
   tasks. Log D13; map call 19.
6. **Address nouns for strangers** (`addressing-strangers`): which are taught for production
   and which for recognition; politeness varies by age and region and AI review cannot settle
   it. Log D14; map call 20.
7. **Spoken clock system:** recognition at A1, production at A2 (`numbers-time`); confirm or
   re-level. Log D15; map call 21.
8. **Sensitive vocabulary** (`culture-bound-realia`, `society-politics-vocab`,
   `mixed-speech-and-code-switching`, `social-meaning-of-variation`): every gloss passes the
   brief §6 editorial policy before authoring. Log D16; map call 22.
9. **Every TRKI placement and every form** in the map and these notes is [I]; nothing is
   native-checked. Log D10; map calls 1 and 9.
10. **Script concept category** (grammar here, pronunciation in `ko.md`): one convention for all
    non-Latin maps. Log D17; map call 11.
11. **Formats not built** block feed-path mastery for the rubric-R entries (B2–C2) and for the
    scene parts of A1–B1 phrasing: Talk/Text scenes, AI-group discussion, negotiation and
    spontaneous dialogue (`curriculum-map.md` §2, gap 3). Until they exist, those concepts are
    proved only by the lesson-path free response. Log D6; map call 16.
12. **Recognition-only list and the reading gate (files outside the bundle):** the map marks
    `script-cyrillic-overview`, `everyday-spoken-forms` and `older-and-church-slavonic-forms`
    recognition only. The curriculum index, the FE-21 exemption request and
    `ConceptTaxonomy.recognitionOnlyIds` need them added; `non-latin-foundation.md` test A4 must
    exclude `script-cyrillic-overview` as well as `script-italic-and-handwritten-forms`.
    `script-yo-and-stress-marks` has a productive item and stays in the gate (review B2).
    Log D9; map call 14.
13. **FrequencyWords as primary, against brief §2.1** *(judgement)*: the bootstrap primary until
    pool-caption and transcript counts exist, then a cross-check. Log D18; map call 23.
14. **Migration to `docs/languages/STANDARD.md`:** done on 9 December 2026 (this file,
    `phonology/ru.md`, `frequency/ru.md`, the map's coverage block, `reviews/ru.md`). Log D8,
    resolved.
15. **Participle recognition and aspect placement against TRKI** (map calls 12 and 13): both are
    deliberate departures recorded as [I]; check against the published TRKI Elementary and First
    standards. Log D2 and D3.
16. **Per-block feed routes** (review B1): bespoke quick-check and Say-it targets per concept are
    still to be authored; the default rule and generic route bind every entry meanwhile. Log D5;
    map call 15.
17. **`adverbs-from-adjectives`** (added in the migration): checked by the post-migration
    reviewer C (AI) on 9 Dec 2026: level A2 and prerequisite kept; word-order wording corrected
    (the по-…-ски adverbs follow a verb of speaking). Resolved; log D19, `reviews/ru.md` C1. The
    forms stay [I] (no native check).

## Sources

Read today (9 December 2026) [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords Russian list: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ru/ru_50k.txt (downloaded and lemmatised)
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- pymorphy3 on PyPI: https://pypi.org/pypi/pymorphy3/json (version 2.0.6, MIT)
- pymorphy3-dicts-ru on PyPI: https://pypi.org/pypi/pymorphy3-dicts-ru/json (version 2.4.417150.4580142, MIT)
- pymorphy3-dicts README: https://raw.githubusercontent.com/no-plagiarism/pymorphy3-dicts/master/README.rst
- Leipzig Corpora Collection download page (anti-bot challenge): https://wortschatz.uni-leipzig.de/en/download; archive https://downloads.wortschatz-leipzig.de/corpora/rus_news_2022_10K.tar.gz (no licence file inside)
- OpenCorpora downloads page (default server page): https://opencorpora.org/?page=downloads

Computed today [V computed]: lemma counts and coverage, now in `frequency/ru.md`, from the FrequencyWords file
above with pymorphy3 2.0.6.
Resolver, same day [V computed]: letter shares from the same `ru_50k.txt` (re-downloaded),
weighted by form counts, 651,934,644 letters: ь 2.32%, ы 2.08%, б 1.95%, з 1.59%, г 1.52%,
э 0.77%, ю 0.69%, ё 0.25%, ф 0.15%, ъ 0.02% (used for the `script-signs-and-rare-letters` fix).

Okiri documents [V-doc]: `docs/curriculum/ru.md`; `docs/curriculum/can-do.md`;
`docs/curriculum/notes/README.md`; `docs/curriculum/README.md`; `docs/languages/ru.md`
(§2, §E, §6); `docs/content-sources/by-language/slavic-greek-turkish.md` (Russian);
`docs/vocabulary-frequency-plan.md` §1; `docs/non-latin-foundation.md` (§4, §7, §10);
`ios/Okiri/Models/ConceptTaxonomy.swift` (concepts load by stable id; ids never renamed).

Reference works, not opened today [I]: Shvedova (ed.) *Русская грамматика* (1980); Zaliznyak,
*Грамматический словарь русского языка*; Avanesov, *Русское литературное произношение*;
Bryzgunova, *Звуки и интонация русской речи*; Lopatin (ed.) *Правила русской орфографии и
пунктуации* (2006); TRKI lexical minimums (Zlatoust); Lison, Tiedemann & Kouylekov (2018), OpenSubtitles2018 (the source of the 2018 lists).

Migration pass, 9 December 2026 [V]: FrequencyWords README and LICENSE re-read (licence text
unchanged); the CC BY-SA 4.0 legal code (https://creativecommons.org/licenses/by-sa/4.0/legalcode.en);
the JIPA Illustration of Russian, Yanushevskaya & Bunčić (2015), doi:10.1017/S0025100314000395,
read for `phonology/ru.md`. No grammar reference was opened in the migration, so every form
and rule above keeps its [I] tag.
