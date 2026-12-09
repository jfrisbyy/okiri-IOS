# Russian (ru): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B) of the 24-hour push, 9 December 2026, then
resolved the same day against two independent AI reviews (`reviews/ru.md`). AI only: no
native-speaker review has happened or is promised. Documents only; no code changes.

**Variety taught** (from `ru.md`): Standard Russian (the literary norm) as really spoken, with
the Moscow-based orthoepic pronunciation; Russian of other countries and regions accepted and
recognised, never marked as error. Cyrillic, current orthography (Lopatin 2006); learner text
always prints ё (it never fades) and prints stress marks as a fading aid; the grader folds ё to е.

**What was verified today (9 Dec 2026)** [V]:
- FrequencyWords README and LICENSE (content licence, code licence), and the `ru_50k` list
  downloaded and lemmatised (counts in §4) [V, V computed].
- wordfreq README licence section and its sunset statement [V].
- PyPI metadata of `pymorphy3` 2.0.6 and `pymorphy3-dicts-ru` 2.4.417150.4580142 (MIT) and the
  `pymorphy3-dicts` README (says the Russian dictionary is built from opencorpora.org data) [V].
- Leipzig Corpora Collection: download page behind an anti-bot challenge; a Russian corpus
  archive (`rus_news_2022_10K`) downloaded, and it carries **no licence file** [V]; licence
  therefore not verified.
- OpenCorpora: `opencorpora.org` served a default nginx page; data licence not verified [V].

Everything else is [I] (my knowledge) or [V-doc] (another Okiri document, named). Every Russian
form below is a label (morpheme, ending, particle, function word or citation form), never a
sentence (`can-do.md` §3).

**Counts.** The map has **245 concepts** after this pass (228 + 17 added; validator OK). §2
below has **245 blocks**, one per id, in map order (level, then category, then implementation
order).

---

## §1 Completeness check

### 1.1 Checklist items

| # | Item | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `zero-copula-and-eto`, `possession-u-menya-est`, `prepositional-location`, `genitive-after-net-and-u` | Zero copula in the present; есть for existence; нет + genitive for absence |
| G2 | Nominal marking | `noun-gender-by-ending`, `nominative-plural`, `accusative-objects`, `accusative-animate`, `genitive-uses`, `genitive-plural`, `dative-case`, `instrumental-case`, `prepositional-full`, `full-noun-declension`, added: `indeclinable-and-plural-only-nouns` | No articles: definiteness is carried by word order (`word-order-information`) and demonstratives [I]. Animacy covered |
| G3 | Pronouns, pro-drop | `personal-pronouns`, `possessives-moy-tvoy`, `demonstratives-etot-tot`, `svoy-reflexive-possessive`, `pronouns-all-cases`, `indefinite-pronouns`, `negative-pronouns`, added: `sebya-sam-drug-druga` | Partial pro-drop (subject pronouns usually kept, dropped in replies and casual speech) is taught inside `personal-pronouns` |
| G4 | Agreement and person | `present-tense-conjugations`, `past-tense-by-gender`, `adjective-agreement-nominative`, `agreement-edge-cases` | Past agrees in gender and number, not person |
| G5 | Present | `present-tense-conjugations`, `irregular-frequent-verbs`, `consonant-alternations` | |
| G6 | Past | `past-tense-by-gender`, `aspect-pairs-intro` | |
| G7 | Future | `perfective-future`, `hopes-plans-ambitions` | Two futures by aspect |
| G8 | Aspect | `aspect-pairs-intro`, `aspect-in-context`, `aspect-nuances`, `aspect-stylistics`, `imperative-politeness-by-aspect`, `duration-and-frequency` | Habitual and general-factual through the imperfective |
| G9 | Negation | `negation-ne-and-net`, `negative-pronouns`, `genitive-of-negation-and-partitive`, `correlative-conjunctions` (ни… ни) | |
| G10 | Questions | `questions-and-question-words`, `question-intonation`, `intonation-constructions`, `reported-speech` (ли), `discourse-particles` (разве, неужели) | Tag forms taught inside `questions-and-question-words` |
| G11 | Imperatives, hortatives | `imperative-chunks`, `full-imperative` (default aspect rule, A2), `aspect-in-context` (negated imperative, B1), `imperative-politeness-by-aspect` (pragmatic nuance, B2), added: `pust-and-optative` | давай/давайте hortative in `full-imperative` |
| G12 | Modality | `want-can-need`, `short-adjective-chunks` (должен), `impersonal-states` (можно, нельзя), `impersonal-infinitive-sentences`, `confusable-verb-sets` (мочь/уметь), added: `modal-words-certainty` | |
| G13 | Comparison | `comparatives`, added: `superlative-and-equality` | |
| G14 | Quantity | `numbers-with-nouns`, `numbers-time`, `numerals-in-cases`, `numerals-full`, `genitive-plural`, added: `quantifiers-ves-kazhdyy` | No classifiers |
| G15 | Space, motion | `prepositional-location`, `verbs-of-going-basic`, `motion-verbs-uni-multi`, `po-motion-verbs`, `prefixed-motion-verbs`, `placing-and-position-verbs`, added: `location-direction-source`, `spatial-prepositions` | |
| G16 | Time | `time-expressions`, `dates-and-ordinals`, `days-months-seasons`, `time-and-concession-clauses`, added: `duration-and-frequency` | |
| G17 | Coordination | `conjunctions-i-a-no`, `everyday-connectors`, added: `correlative-conjunctions` | |
| G18 | Adverbial clauses | `basic-subordination`, `chtoby-clauses`, `time-and-concession-clauses`, `cause-and-consequence`, `complex-conjunctions` | |
| G19 | Relatives | `relative-kotoryy`, `participle-or-kotoryy` | |
| G20 | Complements, reported speech | `basic-subordination`, `reported-speech`, `reporting-in-the-news` | |
| G21 | Conditionals | `basic-subordination` (если), `conditional-by` | |
| G22 | Voice and valency | `reflexive-sya-verbs`, `sya-passive`, `three-passives`, `passive-participles`, `sebya-sam-drug-druga` (reciprocal) | Causation is lexical (verbs of making and letting with an infinitive), taught in `verb-government` [I] |
| G23 | Mood | `conditional-by`, `chtoby-clauses`, `pust-and-optative`, `reporting-in-the-news` (reportative якобы) | No grammatical evidential; reportative particles only |
| G24 | Non-finite forms | `want-can-need` (infinitive), `active-participles`, `passive-participles`, `verbal-adverbs`, `participial-phrases-in-writing`, added: `verbal-nouns-nominalisation` | |
| G25 | Information structure | `word-order-information`, `emphatic-word-order`, `stylistic-word-order`, `contrastive-stress-intonation` | Focus by order and accent, not morphology |
| G26 | Word formation | `everyday-diminutives`, `prefix-verb-families`, `verbal-prefix-meanings`, `word-building`, `verbal-nouns-nominalisation`, added: `acronyms-and-stump-compounds` | No productive reduplication beyond expressive doubling [I] |
| G27 | Particles | `short-reactions`, `discourse-particles`, `spoken-fillers`, `fine-modification` | |
| G28 | Ellipsis, cohesion | `spoken-vs-written-russian`, `colloquial-syntax`, `written-cohesion` | |
| G29 | Honorifics | `ty-vs-vy`, `names-and-patronymics`, `formal-register`, `polite-requests` | Not morphological beyond вы-agreement; plural agreement with polite вы taught in `ty-vs-vy` |
| G30 | Literary and archaic | `older-and-church-slavonic-forms`, `literary-and-journalistic-register`, `participial-phrases-in-writing` | |
| P1 | Segments | `hard-and-soft-consonants`, `the-y-vowel`, `hushing-sounds`, `rolled-r`, script track | |
| P2 | Stress | `mobile-word-stress`, `vowel-reduction`, `stress-patterns-in-paradigms` | Free, mobile stress; no tone |
| P3 | Connected speech | `devoicing-and-assimilation`, `consonant-clusters`, `rhythm-and-reduction`, `fast-speech-forms`, added: `prepositions-and-clitics-in-speech` | |
| P4 | Intonation | `question-intonation`, `intonation-constructions`, `contrastive-stress-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound | script track, `alphabet-and-spelling-aloud`, `spelling-pronunciation-exceptions` | |
| P6 | Regional accents | `regional-pronunciation-recognition`, `regional-accents` | |
| V1 | Shared vocabulary ids | All 103 shared ids of `can-do.md` §2 used [V computed: validator OK, ids checked against the table] | None left out |
| V2 | Lemma targets | `ru.md` §1 and §3; rank bands in §4 below | |
| V3 | Formation and collocation | `word-building`, `prefix-verb-families`, `verb-noun-collocations`, `confusable-verb-sets` | |
| V4 | Culture-bound | `family-vocab`, `names-and-patronymics`, added: `culture-bound-realia`, `addressing-strangers` | In-law terms, realia, address words |
| R1 | Address | `ty-vs-vy`, `names-and-patronymics`, `polite-requests`, added: `addressing-strangers` | |
| R2 | Spoken vs written, online | `everyday-spoken-forms`, `informal-messages`, `spoken-vs-written-russian`, `online-tone-and-register` | |
| R3 | Varieties, code-switching | `regional-pronunciation-recognition`, `social-meaning-of-variation`, added: `mixed-speech-and-code-switching` | |
| R4 | Strong language | `everyday-colloquial-russian`, `strong-language-awareness` | Mat recognition only |
| S1 | Script track | 12 `script-…` concepts | |
| S2 | Typing | `script-typing-cyrillic` | |
| S3 | Reading aids | `script-yo-and-stress-marks` with the fade table in `ru.md` | |

### 1.2 Russian-specific concepts (beyond the checklist)

- Cases chunk-first at A1: `possession-u-menya-est`, `genitive-after-net-and-u`,
  `numbers-with-nouns`, `want-can-need`, `nravitsya-construction`.
- Aspect as a lexical pair system: `aspect-pairs-intro` → `aspect-stylistics`, and the
  pair table (brief §2.2) as data.
- Motion verbs: `verbs-of-going-basic`, `motion-verbs-uni-multi`, `po-motion-verbs`,
  `prefixed-motion-verbs`.
- Animacy in the accusative: `accusative-animate`.
- Short-form adjectives: `short-adjective-chunks`, `short-form-adjectives`.
- Numeral government: `numbers-with-nouns`, `numerals-in-cases`, `numerals-full`.
- Spelling rules after velars and hushers: `adjective-agreement-nominative`,
  `script-hushing-letters`.
- Placement verbs: `placing-and-position-verbs`.
- The где/куда/откуда triplet: `location-direction-source` (added).
- Politeness carried by aspect: `imperative-politeness-by-aspect`.
- Diminutives as everyday register: `everyday-diminutives`, `names-and-patronymics`.
- The gendered speaker (past and short adjectives about oneself): `past-tense-by-gender`, grader
  rule in brief §E.3.8.

### 1.3 Considered and not added

- **A separate vocative concept:** the colloquial truncated vocative is covered inside
  `addressing-strangers` and `names-and-patronymics` *(judgement)*.
- **Pro-drop as its own concept:** too small; inside `personal-pronouns`.
- **Recognition-only concepts** (map descriptions end "recognition only"): `script-cyrillic-overview`,
  `script-italic-and-handwritten-forms`, `everyday-spoken-forms`, `cursive-handwriting-recognition`,
  `older-and-church-slavonic-forms`, plus the recognition-only pronunciation blocks. The grammar
  and register ones need the FE-21 exemption (`ConceptTaxonomy.recognitionOnlyIds`); see §5.
- **Re-levels:** none. `numbers-time` keeps the half-past and to-the-hour clock system, which
  is hard; the notes split it (digital time A1, spoken clock system recognised A1, produced A2)
  *(judgement)* rather than re-levelling.

---

## §2 Grammar and usage notes, per concept

Native-language codes: en, es, zh-Hans (zh), hi, pt-BR (pt), fr. "Mastery evidence" means
what the app logs before the concept counts as mastered (mastery model, D8).

**Default mastery rule (every block; review B1)** [V-doc: `curriculum-map.md` §8, D6,
MasteryRule]: correct answers on **two different days**, covering **recognition and recall**,
plus, for grammar, phrasing and register concepts that are not recognition only, **one
productive use** (typed, Say-it or scene). A block's own "Mastery:" line is an **extra
condition on top of this rule**, never a replacement; a percentage in a block is the extra
threshold. Recognition-only concepts need recognition on two days. Both paths can meet it:
- **Lesson path:** the item types named in the block (tiles, taps, dictation, typed answers).
- **Feed path:** a concept-tagged recall quick check after a clip (the block's target form by
  label as the answer), a Say-it line built on the block's frame or form, and, once Talk/Text
  scenes exist, a scene target that requires the frame. Until scenes are built, the feed path
  proves recognition and recall only, and the productive use comes from a typed or Say-it item.

**Script before typing (review B6).** The A1 grammar roots now require
`script-letters-new-frequent`. Until `script-typing-cyrillic` is mastered, every typed item in
an A1 grammar block is replaced by tiles, audio choice or a Say-it line; "free typing" in a
mastery line applies after that.

**Rubric R (B2–C2 phrasing and register; review B3).** Where a block says "rubric R", the D7
check is: (1) the frames named by label in the block's Form or Frame line are present (pattern
match on the lemmatised answer; at least the number the block names, default two); (2) an LLM
check judges the register fit and the function or stance in the Situation line, with pass,
borderline or fail and a reason; (3) no error is flagged in the concept's own target forms.
Proving item: on the lesson path, a source text plus free response (the mediation format of
step 0g); on the feed path, a scene target. Two passes on different days. **Formats not built
yet** (Talk/Text scenes, AI-group discussion, negotiation, spontaneous dialogue) are named where
a block wants them; until they exist, only the lesson-path free response can prove the concept
(§5, item 11).

**Vocabulary concepts (review B7).** Each vocabulary block gives a **lemma target and a rank
band** (§4.5). Concept mastery: 80% of the concept's lemmas recalled on two different days
(recognition first, then recall), from the per-lemma spaced-review model; tapped-word recall
checks in the feed count. Topic lemmas outside the band are flagged off-band. Topic-set sums
per level against the new lemmas each level adds: A1 about 860 of ~1,000; A2 about 670 of
~1,000; B1 about 650 of ~1,000; B2 about 1,360 of ~2,000; C1 about 950 of ~3,000; C2 about 800
of ~4,000 *(judgement)*. The rest of each band comes from the grammar and phrasing items and
from the feed's frequency queue, which teaches band items outside any topic concept; from C1
this open queue carries most of the target, by design.

### A1

#### Script track

#### `script-cyrillic-overview` · A1 · grammar
- **Form:** 33 letters, upper and lower case; 10 vowel letters, 21 consonant letters, 2 signs (ь, ъ) [I].
- **Meaning and use:** sets expectations: an alphabet, mostly one letter per sound, decodable in days; the hard part is stress and reduction, not letters.
- **Typical errors:** zh learners expect a syllabary or meaning-bearing units; hi learners look for vowel signs attached to consonants.
- **Teach and test:** one orientation card, sound first, then recognition items of its own (letter or sign? vowel letter or consonant letter? how many letters in this word?) on two different days. Recognition only (map marked; FE-21 exemption requested, §5).

#### `script-letters-familiar` · A1 · grammar
- **Form:** А, О, Е, Т, К, М (upper and lower; lower т and м are small capitals in print).
- **Meaning and use:** the first wins: shapes and sounds close to Latin; Е is ye word-initially and after vowels and usually softens a preceding consonant. Exceptions: after ж, ш, ц the consonant stays hard, and in many loanwords (the café, hotel, model, internet type) the consonant before е stays hard, learnt per word and shown on tap.
- **Typical errors:** reading Е as English e without the softening; softening the consonant in hard-е loans; lower-case т and к hand-written like Latin.
- **Teach and test:** tap-to-hear, letter tiles to build known loanwords; tracing in print. Mastery: the default rule, plus about 90% recent accuracy on letter-to-sound and sound-to-letter taps (the romanisation fade threshold).

#### `script-letters-false-friends` · A1 · grammar
- **Form:** Н (n), С (s), В (v), Р (r), У (u), Х (kh).
- **Meaning and use:** the main confusability set; Latin readers decode these wrongly for weeks.
- **Typical errors:** en, es, pt, fr read Р as p, Н as h, В as b, С as k; zh readers apply pinyin values to Х (pinyin x) [I].
- **Teach and test:** contrast pairs (Latin look-alike versus Cyrillic sound), timed recognition, tracing; mastery requires accuracy under time pressure, since slow correct decoding hides the confusion.

#### `script-letters-new-frequent` · A1 · grammar
- **Form:** И, Л, Д, П, Я, Б, З, Г, Й, in frequency order (FW counts, `ru.md` script track).
- **Meaning and use:** the new shapes the learner needs to read most words; И versus Й (short i) and the print variants of Д and Л.
- **Typical errors:** Я read as Latin R mirrored; Й confused with И; Б with 6 and Ь; З with 3.
- **Teach and test:** sound first, then shape, then a loanword; letter tiles; tracing. Mastery: group accuracy ≥ 90% (fade rule for romanisation).

#### `script-vowel-letter-pairs` · A1 · grammar
- **Form:** а/я, у/ю, э/е, о/ё, ы/и: the second of each pair marks a soft consonant before it, or a y-glide word-initially and after a vowel or sign. This concept introduces the shapes and sounds of Ю, Ё, Ы and Э. Exceptions: е after ж, ш, ц is read with a hard consonant; in many loans the consonant before е stays hard (per word, on tap).
- **Meaning and use:** the key reading rule; it carries the hard/soft contrast that `hard-and-soft-consonants` sounds out.
- **Typical errors:** reading я as "ya" after a consonant (instead of soft consonant + a); ignoring the softening altogether (all native languages).
- **Teach and test:** minimal-pair listening by label (hard versus soft consonant before a, u, o); read-aloud of known loans; scoring is transcript-only today. Mastery: correct pair choice in dictation tiles.

#### `script-hushing-letters` · A1 · grammar
- **Form:** Ж, Ш, Щ, Ч, Ц; spelling rule: after ж, ш, ч, щ write и, а, у (not ы, я, ю); after ц, ы in endings [I].
- **Meaning and use:** reading the hushers and the spelling rules that later govern endings (`nominative-plural`, `adjective-agreement-nominative`).
- **Typical errors:** Ш/Щ and Ц/Щ shape confusion (tails); writing ы after ж or ш in endings.
- **Teach and test:** shape contrast drills, tracing the tails, spelling-rule tiles. Mastery: tile accuracy on the rule plus shape recognition.

#### `script-signs-and-rare-letters` · A1 · grammar
- **Form:** ь (soft sign), ъ (hard sign), Ф; Ы and Э in use (introduced in `script-vowel-letter-pairs`). Ь (2.3% of letters) and Ы (2.1%) are more frequent than Б, З or Г [V computed, FW `ru_50k`, today], so "rare" applies only to Ъ, Ф and Э.
- **Meaning and use:** ь softens the consonant before it (and marks infinitives in -ть, many feminine nouns); ъ separates prefix from a vowel letter (rare); э in loans and pronouns.
- **Typical errors:** reading ь as a vowel; Ы read as two letters; Ь/Б confusion.
- **Teach and test:** contrast pairs with and without ь (by label), reading loans with Ф and Э. Mastery: tile and tap accuracy.

#### `script-yo-and-stress-marks` · A1 · grammar
- **Form:** ё (always stressed) often printed as е; the acute accent (U+0301) on the stressed vowel in learner text only.
- **Meaning and use:** explains why real text differs from learner text; ё appears in about 1.1% of subtitle tokens [V computed, FW]; some е/ё pairs differ in meaning (все/всё).
- **Typical errors:** thinking stress marks are part of normal spelling and typing them; reading е for ё in authentic text.
- **Teach and test:** show the same word with and without aids; the fade rule in `ru.md`: stress marks fade per word at mastery, ё never fades in learner text. Grader folds ё → е and strips accents (brief §E.3). Productive item (review B2): type a known word from audio with no stress mark (е or ё both accepted), and read a stress-marked word aloud as a Say-it line. Not recognition only.

#### `script-italic-and-handwritten-forms` · A1 · grammar
- **Form:** italic т (looks like m), и (u), п (n), д (g), and the cursive-like italic г.
- **Meaning and use:** signs, menus, captions and book italics use these shapes.
- **Typical errors:** reading italic т as Latin m (all Latin-script learners).
- **Teach and test:** paired upright/italic recognition taps; recognition only; mastery: ≥ 90% on italic recognition.

#### `script-capitals-and-punctuation` · A1 · grammar
- **Form:** lower case for days, months, nationalities, languages; capital Вы in letters to one person; «» for quotes; a dash between two nouns where English has "is".
- **Meaning and use:** writing conventions met from the first forms and messages.
- **Typical errors:** en, fr, pt, es capitalise nationalities or days (en) by transfer; straight quotes (accepted by grader).
- **Teach and test:** spot-the-error and typing tasks; mastery is a typing task with no capitalisation errors.

#### `script-typing-cyrillic` · A1 · grammar
- **Form:** the standard ЙЦУКЕН layout, a phonetic layout, е for ё, autocorrect.
- **Meaning and use:** typing is the production skill; romanised typing is only a bridge for the first two letter groups.
- **Typical errors:** mixed-keyboard homoglyphs (Latin a, o, c inside Cyrillic words), folded with a note by the grader.
- **Teach and test:** guided keyboard setup, typed answers from week one. Mastery: typed answers without homoglyph notes over a set window.

#### Grammar

#### `zero-copula-and-eto` · A1 · grammar
- **Form:** no present-tense form of быть; это as invariable "this is/these are"; есть only for existence/emphasis; the dash in writing between two nouns.
- **Meaning and use:** identity and description in the present; past and future do use быть (был, будет).
- **Typical errors:** en, es, pt, fr, hi insert a "to be" (often есть); zh positive transfer for adjectives.
- **Teach and test:** chunk first (это + noun), contrast with the past; tile tasks that tempt an inserted есть. Needs `script-letters-new-frequent`; tiles and Say-it until typing is mastered. Mastery: no inserted copula in productive tasks.

#### `noun-gender-by-ending` · A1 · grammar
- **Form:** masculine in a consonant or -й; feminine -а/-я; neuter -о/-е/-ё; -ь nouns either masculine or feminine (learnt per word); male nouns in -а (папа) masculine; the few -мя nouns (имя, время) neuter, learnt as chunks.
- **Meaning and use:** gender drives every agreement (adjectives, past tense, pronouns он/она for things).
- **Typical errors:** es, pt, fr transfer their own gender for cognates; en, zh, hi(for things) ignore gender; -ь nouns guessed.
- **Teach and test:** every noun card carries gender (colour code); sort-by-gender tasks; mastery is agreement accuracy in later tasks, not sorting alone.

#### `personal-pronouns` · A1 · grammar
- **Form:** я, ты, он, она, оно, мы, вы, они; он/она/оно for things by gender.
- **Meaning and use:** partial pro-drop: subjects usually stated in the present, often dropped in answers and casual speech [I].
- **Typical errors:** es, pt drop pronouns where Russian keeps them; en uses "it" (оно) for all things.
- **Teach and test:** pronoun–verb tiles; replace-the-noun tasks (thing by gender). Mastery: correct он/она for inanimate nouns.

#### `present-tense-conjugations` · A1 · grammar
- **Form:** 1st conjugation -ю/-у, -ешь, -ет, -ем, -ете, -ют/-ут; 2nd -ю/-у, -ишь, -ит, -им, -ите, -ят/-ат; infinitive -ть (also -ти, -чь).
- **Meaning and use:** one present for simple and progressive meanings.
- **Typical errors:** stress shifts in the paradigm (stress learnt with the form); en learners look for a progressive; stem confusion between infinitive and present.
- **Teach and test:** pattern by the ты form; ending tiles; dictation. Mastery: correct endings on frequent verbs in free typing.

#### `irregular-frequent-verbs` · A1 · grammar
- **Form:** хотеть (mixed conjugation), мочь (г/ж), есть (eat, irregular), жить (жив-), давать (да-ю), идти, ехать (еду).
- **Meaning and use:** these are among the most frequent forms (хочу, могу in the top 75 forms [V computed, FW, map]).
- **Typical errors:** regularising (all learners); confusing есть "eat" and есть "there is".
- **Teach and test:** forms as chunks, then paradigm; recall tasks. Mastery: the default rule, plus recall of all six present forms per verb, with the productive use in a typed or Say-it item.

#### `want-can-need` · A1 · grammar
- **Form:** хочу/могу + infinitive; мне надо, мне нужно + infinitive (dative chunks).
- **Meaning and use:** the core modal frames; нужно/надо impersonal with the dative person.
- **Typical errors:** en "I need" → я нужно (nominative subject); confusing мочь (circumstance) with уметь (skill) — taken up in `confusable-verb-sets`.
- **Teach and test:** chunk first; substitution drills; mastery: dative person used with надо/нужно in production.

#### `nravitsya-construction` · A1 · grammar
- **Form:** dative experiencer + нравится/нравятся agreeing with the thing liked; мне, тебе, ему, ей as chunks; люблю for strong liking and activities.
- **Meaning and use:** liking; the thing liked is the grammatical subject.
- **Typical errors:** en, zh, hi make the person the subject (я нравится); es, pt, fr (gustar, plaire) positive transfer for es; number agreement missed.
- **Teach and test:** contrast with люблю; agreement tiles (singular/plural thing). Mastery: correct verb number in production.

#### `possession-u-menya-est` · A1 · grammar
- **Form:** у + genitive pronoun (меня, тебя, него, неё, нас, вас, них) + есть + nominative thing; есть dropped when the attribute matters.
- **Meaning and use:** "have"; there is no everyday verb "have" for possession in speech (иметь is formal) [I].
- **Typical errors:** using иметь (all); keeping есть everywhere; н- forms after у forgotten.
- **Teach and test:** chunk first, then с есть/без есть contrast by situation. Mastery: correct frame in production.

#### `genitive-after-net-and-u` · A1 · grammar
- **Form:** нет + genitive (-а/-я masc/neut, -ы/-и fem); у + genitive noun.
- **Meaning and use:** absence ("there is no", "I don't have") and "at someone's".
- **Typical errors:** nominative after нет (all); spelling rule (-и after к, г, х, hushers) missed.
- **Teach and test:** ending tiles; contrast есть/нет pairs. Mastery: ending accuracy on new nouns.

#### `prepositional-location` · A1 · grammar
- **Form:** в/на + -е; -и for feminine nouns in -ь; -ии for -ия/-ие nouns; the stressed locative -у́ of some masculine nouns, learnt per noun as chunks.
- **Meaning and use:** where; на for open spaces, events, work, street, some institutions (learnt per noun).
- **Typical errors:** в/на choice by English logic; nominative after the preposition.
- **Teach and test:** picture-based where tasks; на-nouns as a list. Mastery: correct preposition plus ending on known places.

#### `accusative-objects` · A1 · grammar
- **Form:** feminine -у/-ю; inanimate masculine and neuter = nominative; в/на + accusative for direction.
- **Meaning and use:** direct objects and "where to"; animate masculine deferred to `accusative-animate`.
- **Typical errors:** nominative objects for feminine nouns; using prepositional after verbs of motion.
- **Teach and test:** where versus where-to contrast; ending tiles. Mastery: correct -у/-ю and direction case.

#### `possessives-moy-tvoy` · A1 · grammar
- **Form:** мой/моя/моё/мои, твой, наш, ваш agree with the possessed; его, её, их invariable.
- **Meaning and use:** possession inside the noun phrase.
- **Typical errors:** fr, es, pt agreement transfer works; en and zh forget agreement; adding endings to его, её, их, which never change.
- **Teach and test:** agreement tiles; contrast invariable его/её/их. Mastery: agreement in production.

#### `adjective-agreement-nominative` · A1 · grammar
- **Form:** -ый/-ой (stressed)/-ий, -ая/-яя, -ое/-ее, -ые/-ие; -ий after к, г, х, hushers.
- **Meaning and use:** attributive and predicative long forms.
- **Typical errors:** ending of the wrong gender; ы after к/г/х (spelling rule).
- **Teach and test:** agree-with-noun tiles; spelling-rule reminders. Mastery: agreement and spelling in typing.

#### `nominative-plural` · A1 · grammar
- **Form:** -ы/-и (masc, fem), -а/-я (neut), stressed -а on some masculines, irregulars (people, children, friends) as chunks.
- **Meaning and use:** plurals for lists, shopping, descriptions.
- **Typical errors:** -ы after к/г/х/hushers; regular plural on irregular nouns.
- **Teach and test:** paired singular/plural cards; ending tiles. Mastery: accuracy on new regular nouns.

#### `demonstratives-etot-tot` · A1 · grammar
- **Form:** этот/эта/это/эти; тот/та/то/те.
- **Meaning and use:** pointing; kept apart from invariable presentational это.
- **Typical errors:** using invariable это as an adjective before a feminine noun (all).
- **Teach and test:** contrast "this is X" frame versus "this X" phrase by label. Mastery: agreement in production.

#### `negation-ne-and-net` · A1 · grammar
- **Form:** не before the negated word; нет as "no" and "there isn't"; никто не / ничего не as chunks (negative concord).
- **Meaning and use:** basic negation and absence.
- **Typical errors:** en (and zh) learners avoid negative concord, while es, pt and fr have concord (positive transfer); не placed before the verb when another word is negated.
- **Teach and test:** answer-with-нет tasks; concord chunks. Mastery: correct concord in production.

#### `questions-and-question-words` · A1 · grammar
- **Form:** кто, что, где, куда, откуда, когда, как, почему, сколько; yes/no questions keep statement order; tag forms да? and правда? recognised.
- **Meaning and use:** asking; in an everyday yes/no question without a particle or tag, intonation alone marks it (`question-intonation`).
- **Typical errors:** en invert word order or add a question particle; где/куда confusion.
- **Teach and test:** match question word to answer; audio-only question/statement discrimination. Mastery: correct question word in production.

#### `past-tense-by-gender` · A1 · grammar
- **Form:** -л, -ла, -ло, -ли; был, была, было, были; agreement in gender and number, not person.
- **Meaning and use:** the past of both aspects; a speaker agrees with their own gender (grader rule, brief §E.3.8). The frequent perfective past forms (said, understood, bought, went) are met as chunks here; aspect is named at A2 (`aspect-pairs-intro`; map judgement call 12).
- **Typical errors:** person endings carried over from the present; men's form used by women (all).
- **Teach and test:** gender-by-subject tiles; optional onboarding gender. Mastery: correct gender with я/ты.

#### `verbs-of-going-basic` · A1 · grammar
- **Form:** идти (on foot) and ехать (by vehicle) present; пойдём/поехали as chunks.
- **Meaning and use:** "go" split by mode of travel.
- **Typical errors:** идти for a trip by car or to another city (all).
- **Teach and test:** picture choice (on foot/vehicle); mastery: correct verb by context.

#### `numbers-with-nouns` · A1 · grammar
- **Form:** 1 + nominative; 2–4 + genitive singular; 5–20 and others + genitive plural; compounds follow the last digit.
- **Meaning and use:** prices, ages, times, quantities as chunks with рубль, год, час, минута.
- **Typical errors:** nominative plural after numbers (all); 21 treated as plural.
- **Teach and test:** chunks per noun, then rule; listening for prices. Mastery: correct form with the four chunk nouns for any number.

#### `imperative-chunks` · A1 · grammar
- **Form:** дайте, скажите, покажите, извините, подождите (and ты forms) as fixed requests.
- **Meaning and use:** service encounters; пожалуйста added for politeness.
- **Typical errors:** using infinitive or present instead of the imperative.
- **Teach and test:** chunk recall in role-play; mastery: chunk use in the transaction tasks.

#### `conjunctions-i-a-no` · A1 · grammar
- **Form:** и (and), а (contrast/topic shift: "and/whereas"), но (but).
- **Meaning and use:** а contrasts two topics or switches the topic of a question.
- **Typical errors:** en, es, pt, fr use и where а is needed.
- **Teach and test:** choose-the-conjunction tasks with contrast pairs. Mastery: а chosen correctly in contrast contexts.

#### Vocabulary

#### `script-loanwords-and-names` · A1 · vocabulary
- **Scope:** international words, city and country names, brands, menu items read sound-first; about 150 items *(judgement)*.
- **Size and band (review B7):** about 150 items; rank band off-band reading set (names and international words; not counted toward the A1 lemma target) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress mark, gender, the source word for the learner's language (by native language), and a flag where the consonant before е stays hard.
- **Typical errors:** reading by English spelling; stress copied from English (Russian stress of loans often differs).
- **Teach and test:** decode-then-match (audio to word); timed reading; mastery: decoding accuracy on unseen loans.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core lemmas for people, things, daily life; part of the ~1,000 receptive A1 target (`ru.md` §3), rank band 1–1,000 (§4).
- **Size and band (review B7):** about 200 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress (and stress shifts in its paradigm when they occur), gender for nouns, aspect partner for verbs (A2+), and the ё spelling.
- **Typical errors:** stress on the wrong syllable (all); gender guessed from the learner's language (es, pt, fr).
- **Teach and test:** frequency order with hand-pinned function words first; recall and listening; mastery: 80% of the set's lemmas recalled on two different days (per-lemma spaced-review evidence; feed tapped-word checks count).

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–1,000,000, prices, phone numbers (said in pairs and triples), the 24-hour clock; the spoken "half past / to the hour" system recognised at A1, produced at A2 *(judgement)*.
- **Size and band (review B7):** about 60 lemmas; rank band 1–1,000 (numerals and time words are pinned) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, and the noun-form rule (`numbers-with-nouns`).
- **Typical errors:** -надцать/-дцать confusion in listening; 40 and 90 irregular; phone numbers read digit by digit.
- **Teach and test:** dictation of prices and times from audio; mastery: the default rule, plus ≥ 90% numeric dictation at natural speed (feed: price and time quick checks after clips).

#### `family-vocab` · A1 · vocabulary
- **Scope:** core family words and the everyday forms for mum, dad, grandma, grandad; marital status (different words for a man and a woman being married) [I].
- **Size and band (review B7):** about 40 lemmas; rank band 1–1,000, a few off-band in-law terms flagged (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, stress, the register of the everyday form.
- **Typical errors:** one word for "married" for both sexes (all).
- **Teach and test:** family-tree tasks; mastery: recall plus the gender-correct marital form.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** foods, drinks, meals as on menus and labels, dishes shared across the Russian-speaking world (not one country's).
- **Size and band (review B7):** about 80 lemmas; rank band 1–1,000, menu items off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, stress, count/mass status (partitive later), indeclinable loans flagged.
- **Typical errors:** count nouns used as mass (and back); indeclinable кофе treated as neuter (accepted in speech, flagged gently) [I].
- **Teach and test:** menu reading, ordering tasks; mastery: recall in the transaction tasks.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, household objects; flats as the default home.
- **Size and band (review B7):** about 50 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, stress, the в/на choice where a room or place takes на.
- **Typical errors:** в/на choice by English logic.
- **Teach and test:** picture labelling, where-is tasks; mastery: recall plus correct location case.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours as agreeing adjectives; light blue and dark blue as two basic words [I].
- **Size and band (review B7):** about 15 lemmas; rank band 1–1,000 (shades off-band) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** adjective type (hard/soft: синий is soft), stress.
- **Typical errors:** one word for blue (all); hard endings on soft adjectives.
- **Teach and test:** colour–object agreement tiles; mastery: agreement and the two blues.

#### `body-vocab` · A1 · vocabulary
- **Scope:** parts of the body; the ache chunk (у меня болит/болят).
- **Size and band (review B7):** about 30 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, irregular plurals (eye, ear, shoulder pairs), stress.
- **Typical errors:** possessive instead of the у-frame for pain (en, es).
- **Teach and test:** point-and-name, symptom chunks; mastery: recall plus болит/болят agreement.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday clothes and sizes; plural-only items flagged (trousers, glasses).
- **Size and band (review B7):** about 30 lemmas; rank band 1–1,000, partly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, plural-only flag, the two verbs of wearing (носить habit, быть в) by label.
- **Typical errors:** singular for plural-only nouns.
- **Teach and test:** shopping tasks; mastery: recall and number.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** weather nouns and the impersonal weather adverbs (cold, warm), temperatures below zero (минус).
- **Size and band (review B7):** about 20 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress; weather adjectives versus adverbs.
- **Typical errors:** a dummy subject ("it") inserted (en, fr).
- **Teach and test:** forecast listening, post-writing; mastery: impersonal frame used without a subject.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops, services, metro, places as named on signs.
- **Size and band (review B7):** about 50 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, stress, в or на, abbreviations seen on signs.
- **Typical errors:** в/на choice; reading sign abbreviations.
- **Teach and test:** sign reading, where-is tasks; mastery: recognition on photographed signs plus в/на.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, across, near, turn; inside imperative instructions.
- **Size and band (review B7):** about 25 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress; the adverb/preposition distinction.
- **Typical errors:** направо/налево versus справа/слева (direction versus position) confused [I].
- **Teach and test:** map listening tasks; mastery: following spoken directions.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** job titles; masculine titles used for women (врач, директор) and the colloquial feminine forms, by register; работать + instrumental as a chunk.
- **Size and band (review B7):** about 30 lemmas; rank band 1–1,000, partly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, whether a feminine form exists and its register [I].
- **Typical errors:** inventing a feminine with -а; nominative after работать.
- **Teach and test:** introduce-yourself tasks; mastery: chunk with instrumental.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, seasons, lower case; в + accusative days, в + prepositional months as chunks; seasons as instrumental adverbs (зимой) [I].
- **Size and band (review B7):** about 30 lemmas; rank band pinned (closed sets) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress (month stress shifts in oblique cases), gender.
- **Typical errors:** capitals (en); в + season noun instead of the adverb.
- **Teach and test:** calendar tasks; mastery: typed dates and days in lower case with chunks.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** the most frequent adjectives (rank-driven), long forms.
- **Size and band (review B7):** about 80 lemmas; rank band 1–1,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, hard/soft type, antonym pair, short form if frequent (later).
- **Typical errors:** soft-type endings wrong; adverb versus adjective (хорошо/хороший).
- **Teach and test:** antonym pairs, agreement tiles; mastery: recall plus agreement.

#### `common-verbs` · A1 · vocabulary
- **Scope:** most frequent verbs, imperfective first; conjugation class and stress pattern per verb.
- **Size and band (review B7):** about 120 lemmas; rank band 1–1,000 (aspect partners linked) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** 1st/2nd conjugation, я and ты forms, stress pattern, aspect partner (shown from A2).
- **Typical errors:** wrong conjugation class; stress on wrong syllable in ты form.
- **Teach and test:** paradigm cards by the ты form; mastery: recall of я, ты, они forms.

#### Pronunciation

#### `hard-and-soft-consonants` · A1 · pronunciation
- **Contrast:** velarised (hard) versus palatalised (soft) consonants for most pairs (t/tʲ, l/lʲ, n/nʲ…); ж, ш, ц always hard; ч, щ, й always soft [I]. Named target: the dark, velarised hard л versus soft ль; es, fr, pt and hi learners use a clear l for both.
- **Scoring:** transcript-only today (did ASR hear the intended word); phoneme scoring later. Minimal-pair families by label: hard versus soft final consonant (word with and without ь); hard versus soft before а/я; hard л versus soft ль.
- **Typical errors:** en, es, fr, pt produce no palatalisation or add a full y-glide; hi has no palatalisation contrast.
- **Teach and test:** listening discrimination first (pairs), then imitation; mastery is listening accuracy (pronunciation excluded from level-up, D8).

#### `mobile-word-stress` · A1 · pronunciation
- **Contrast:** stress can fall anywhere and move within a paradigm; stress distinguishes words (homographs).
- **Scoring:** stress position is judged by ASR word match plus, later, a stress classifier; marks on all A1 learner text.
- **Typical errors:** en stress by English pattern; fr final stress; es/pt penultimate default.
- **Teach and test:** tap-to-hear, stress-mark tasks (mark the stressed vowel); mastery: stress-marking accuracy on known words.

#### `vowel-reduction` · A1 · pronunciation
- **Contrast:** unstressed о and а merge (akanye), in two degrees: a-like just before the stress, a weak schwa elsewhere; before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa, not и [I].
- **Scoring:** transcript-only; unreduced о is an accent marker, rarely an intelligibility problem.
- **Typical errors:** es, fr, hi read every о as о (spelling pronunciation); pt positive transfer.
- **Teach and test:** listen-and-spell (which letter?) tasks, linking to stress; mastery: listening-spelling accuracy.

#### `the-y-vowel` · A1 · pronunciation
- **Contrast:** ы (close central unrounded) versus и; ы follows hard consonants.
- **Scoring:** minimal pairs by label (hard consonant + ы versus soft + и); transcript-only.
- **Typical errors:** all native languages substitute и or a diphthong.
- **Teach and test:** discrimination then imitation; mastery: listening discrimination ≥ 90%.

#### `devoicing-and-assimilation` · A1 · pronunciation
- **Contrast:** final devoicing (b→p, d→t, z→s, v→f, g→k, zh→sh); regressive assimilation in obstruent clusters: voiced obstruents devoice before voiceless ones, and voiceless obstruents voice only before б, г, д, ж, з; в (which itself devoices) and the sonorants м, н, л, р, й never trigger voicing [I].
- **Scoring:** transcript-only; spelling-pronunciation cases flagged.
- **Typical errors:** en, fr voice final consonants; spelling-based voicing.
- **Teach and test:** "spelt X, said Y" listening tasks; mastery: dictation accuracy on devoiced words.

#### `hushing-sounds` · A1 · pronunciation
- **Contrast:** hard ш, ж (retroflex-like) versus soft long щ; ч soft; ц hard [I].
- **Scoring:** transcript-only; ш/щ minimal pairs by label.
- **Typical errors:** ш/щ merged (all); ц as s plus t in two syllables (zh pinyin c helps).
- **Teach and test:** discrimination drills; mastery: listening accuracy on ш/щ.

#### `rolled-r` · A1 · pronunciation
- **Contrast:** tap/trill р and soft рʲ.
- **Scoring:** a clear tap is accepted; an approximant (en), a uvular (fr) or a velar or glottal fricative (pt-BR strong r) is feedback, not a fail.
- **Typical errors:** en approximant; fr uvular; pt-BR: the intervocalic tap transfers (positive), but the strong r (velar or glottal fricative) must not be used for р; es positive transfer.
- **Teach and test:** imitation with slowed audio; not gated.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names (э, ы, ь, ъ names), spelling names and addresses aloud; Latin letters as Russians say them in emails and brands.
- **Scoring:** listening-to-typing (spelled dictation).
- **Typical errors:** using English letter names for Latin letters in Russian speech.
- **Teach and test:** dictation of spelled names and emails; mastery: dictation accuracy.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** yes/no question (IK-3: sharp rise on the questioned word, then fall) versus statement (IK-1); in a yes/no question without ли, разве or a tag, this rise is the only marker; question-word questions fall (IK-2) [I].
- **Scoring:** not scored automatically; listening discrimination scored.
- **Typical errors:** en, fr, pt final rise instead of a rise on the focus word; zh hearing pitch as tone.
- **Teach and test:** audio-only: question or statement? then imitation; mastery: discrimination accuracy.

#### Phrasing

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, online profiles, class.
- **Frame by label:** the "they call me" name chunk (accusative pronoun + зовут), origin with из + genitive, age with the dative, job with работать + instrumental, languages with говорить по- + adverb.
- **Register boundary:** вы by default with adults met formally; name plus patronymic recognised.
- **Teach and test:** each case frame is a fixed chunk at A1 (prerequisites now include `numbers-with-nouns` and `jobs-vocab`). Typed or Say-it items per frame on the lesson path; a scene with the AI partner once scenes exist. Mastery: each of the five frames produced at least once (typed or Say-it) across two days.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk, posts, preferences.
- **Frame by label:** dative + нравится; люблю + noun or infinitive; не очень as softener.
- **Register boundary:** neutral; strong dislike words saved for later.
- **Teach and test:** preference surveys; mastery: correct experiencer frame and agreement.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** shop, café, kiosk, market.
- **Frame by label:** дайте + accusative; можно + noun/infinitive; сколько стоит/стоят; numbers with nouns.
- **Register boundary:** вы and пожалуйста; brisk service style is normal, not rude [I].
- **Teach and test:** listening to prices, ordering items (дайте + accusative now has `accusative-objects` as a prerequisite); a role-play scene once built. Mastery: the default rule, with the productive use being an order with дайте or можно plus a correct number + noun chunk.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, form fields (name, surname, patronymic, date of birth).
- **Frame by label:** past tense by gender; нравится; dates in digits.
- **Register boundary:** informal ты online among peers; forms are formal.
- **Teach and test:** guided post writing graded for the target concepts only; mastery: two posts without target errors.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, number, price, time or place.
- **Frame by label:** numbers, place with в/на, times.
- **Register boundary:** neutral.
- **Teach and test:** read a sign or message, relay in the learner's language or Russian; mastery: accurate relay of all items.

#### `short-reactions` · A1 · phrasing
- **Situation:** listening and agreeing in conversation.
- **Frame by label:** да, нет, ну, ладно, давай ("OK"/"bye"), понятно, угу; all in the top 110 forms [V computed, FW, map].
- **Register boundary:** давай as "bye" is informal; угу is very informal.
- **Teach and test:** recognition in clips first, then use in chat; mastery: appropriate reaction choice in dialogue tasks.

#### Register

#### `greetings-politeness` · A1 · register
- **Situation:** greeting, leaving, thanking, apologising.
- **Frame by label:** здравствуйте (formal) versus привет (informal); time-of-day greetings; пока and до свидания; спасибо, пожалуйста, извините/простите.
- **Register boundary:** the clipped spoken hello recognised from A1 (`everyday-spoken-forms`); no greeting smile expected in service settings [I].
- **Teach and test:** situation-choice tasks (who are you greeting?); mastery: correct formality in role-play.

#### `ty-vs-vy` · A1 · register
- **Situation:** every address choice.
- **Frame by label:** ты/вы, verb agreement; polite вы takes plural verbs and plural short adjectives, but long adjectives stay singular [I].
- **Register boundary:** вы for strangers, elders, work; ты for friends, family, children; the switch to ты is offered.
- **Teach and test:** situation cards; mastery: no ты/вы mismatch in role-play. Contrast notes: fr, es positive; pt-BR você is not formal.

#### `everyday-spoken-forms` · A1 · register
- **Situation:** hearing reduced forms (now, hello, what, thousand, at all) in clips.
- **Frame by label:** each reduced form shown with its written form beside it; accepted in chat from A2.
- **Register boundary:** never in formal writing. Two things are kept apart: the standard pronunciation of что with ш is used by everyone (taught in `spelling-pronunciation-exceptions`); the colloquial чё-type form is marked informal and regionally and socially coloured, recognition only and not accepted in neutral chat [I].
- **Teach and test:** recognition only (map marked; FE-21 exemption requested, §5): match reduced audio to the written form on two days. Chat acceptance from A2 belongs to `informal-messages`.

### A2

#### Grammar

#### `aspect-pairs-intro` · A2 · grammar
- **Form:** imperfective/perfective pairs formed by prefix (по-, с-, на-, про-…), suffix (-ыва-/-ива-, -а-/-и-), or suppletion; learnt as pairs.
- **Meaning and use:** imperfective for process, repetition and the general fact; perfective for one completed result.
- **Typical errors:** en maps simple/progressive onto aspect; es, pt, fr partial transfer from their past tenses but over-apply; zh transfer from completion particles partly helps.
- **Teach and test:** timelines and "result or process?" choice tasks; aspect-choice tiles. Mastery: ≥ 85% correct aspect choice across contexts, not per verb.

#### `perfective-future` · A2 · grammar
- **Form:** perfective "present" endings = future; буду/будешь… + imperfective infinitive.
- **Meaning and use:** one future result versus process/plans/repeated events.
- **Typical errors:** буду + perfective infinitive (all); reading perfective present forms as present.
- **Teach and test:** contrast pairs by label; mastery: no буду + perfective in production.

#### `genitive-uses` · A2 · grammar
- **Form:** genitive after nouns ("of"), из, от, с, до, после, без, для, у.
- **Meaning and use:** possession, origin, limits, absence.
- **Typical errors:** possessive order copied from en; nominative after prepositions.
- **Teach and test:** preposition-plus-ending tiles; mastery: accuracy on new nouns.

#### `genitive-plural` · A2 · grammar
- **Form:** -ов/-ев (masc), zero ending with inserted vowel (fem and neut), -ей (soft and hushers); after много, мало, несколько, сколько and 5+.
- **Meaning and use:** quantities, shopping, counting.
- **Typical errors:** the zero ending (all); inserted vowel missed.
- **Teach and test:** frequent nouns as chunks, then patterns; mastery: recall on frequent nouns, pattern recognition on new ones.

#### `dative-case` · A2 · grammar
- **Form:** -у/-ю (masc/neut), -е/-и (fem), plural -ам/-ям; к + dative (to a person), по + dative.
- **Meaning and use:** recipients, experiencers (`nravitsya-construction`), age, going to someone's.
- **Typical errors:** к + place (instead of в/на); en "to" mapped to в.
- **Teach and test:** give-to tasks; mastery: correct endings and к for people.

#### `instrumental-case` · A2 · grammar
- **Form:** -ом/-ем (masc/neut), -ой/-ей (fem), -ью (ь-fem), plural -ами/-ями.
- **Meaning and use:** с "with", roles after работать/быть/стать, transport without a preposition, заниматься.
- **Typical errors:** с + instrumental for instruments (with a pen) instead of the bare instrumental (all).
- **Teach and test:** contrast "with a person" versus "with a tool"; mastery: correct case and preposition choice.

#### `accusative-animate` · A2 · grammar
- **Form:** animate masculine singular and all animate plurals = genitive form.
- **Meaning and use:** objects that are people and animals.
- **Typical errors:** nominative-like accusative for masculine animate nouns (all).
- **Teach and test:** animate/inanimate sorting then object tasks; mastery: accuracy on animate masculine objects.

#### `prepositional-full` · A2 · grammar
- **Form:** plural -ах/-ях; -ии; о/об/обо + prepositional for "about".
- **Meaning and use:** talking about things and people; plural places.
- **Typical errors:** об before vowels forgotten; -е instead of -и for -ия nouns.
- **Teach and test:** "about" tasks; mastery: endings on new nouns.

#### `pronouns-all-cases` · A2 · grammar
- **Form:** full paradigms of я, ты, он, она, мы, вы, они; н- forms (него, ней, них) after prepositions.
- **Meaning and use:** pronoun objects in every case.
- **Typical errors:** н- missing after prepositions; его/него confusion.
- **Teach and test:** paradigm tables plus tiles; mastery: correct forms in production.

#### `adjective-endings-common-cases` · A2 · grammar
- **Form:** accusative (-ую, -ого animate) and prepositional (-ом, -ой, -ых) of adjectives and possessives.
- **Meaning and use:** describing objects and places in the commonest frames.
- **Typical errors:** -ого pronounced with г (`spelling-pronunciation-exceptions`); nominative adjectives with case-marked nouns.
- **Teach and test:** noun-phrase tiles; mastery: agreement in these two cases.

#### `reflexive-sya-verbs` · A2 · grammar
- **Form:** -ся after consonants, -сь after vowels; reflexive, reciprocal, and -ся-only verbs.
- **Meaning and use:** routine verbs and emotions; verbs that exist only with -ся (бояться, смеяться, улыбаться); pairs where -ся changes the meaning (учить/учиться, встречать/встречаться).
- **Typical errors:** -ся dropped (changes meaning); -ся added to transitive verbs with an object.
- **Teach and test:** pairs with and without -ся by label; mastery: correct -ся choice.

#### `motion-verbs-uni-multi` · A2 · grammar
- **Form:** идти/ходить, ехать/ездить, бежать/бегать, лететь/летать, нести/носить, вести/водить, везти/возить [I].
- **Meaning and use:** one trip in progress (unidirectional) versus habit, round trips, aimless motion (multidirectional); past round trip with ходил/ездил.
- **Typical errors:** unidirectional for habits; ходил versus пошёл confusion.
- **Teach and test:** picture timelines; mastery: correct choice across context types.

#### `po-motion-verbs` · A2 · grammar
- **Form:** пойти, поехать (perfective of setting off); past пошёл/поехал; future пойду/поеду.
- **Meaning and use:** setting off, plans, "let's go".
- **Typical errors:** confusing "went and came back" (ходил) with "set off" (пошёл).
- **Teach and test:** "where is X now?" inference tasks; mastery: correct inference and production.

#### `full-imperative` · A2 · grammar
- **Form:** from the present stem: -й, -и, -ь; -те for вы; давай/давайте + perfective future or infinitive.
- **Meaning and use:** commands, instructions, suggestions.
- **Typical errors:** wrong stem; stress shifts; wrong aspect.
- **Default aspect rule (review B5):** a one-off request takes the perfective; a negated imperative usually takes the imperfective (не + perfective is a warning: "mind you don't"); invitations, impatience and politeness nuances wait for `imperative-politeness-by-aspect` (B2).
- **Teach and test:** form drills from the они form; aspect-choice tiles for one-off versus negated requests. Mastery: production on new verbs with the default aspect.

#### `consonant-alternations` · A2 · grammar
- **Form:** с–ш, з–ж, т–ч, д–ж, ст–щ, б–бл, п–пл, в–вл, м–мл in the я form or throughout; -овать → -у- in the present.
- **Meaning and use:** conjugating frequent verbs correctly.
- **Typical errors:** alternation applied to all forms or none.
- **Teach and test:** pattern cards; mastery: accuracy on new verbs of each type.

#### `comparatives` · A2 · grammar
- **Form:** -ее (-ей colloquial), irregulars (better, worse, bigger, smaller, more, less…), чем, самый.
- **Meaning and use:** comparing; the comparative is invariable.
- **Typical errors:** более + simple comparative together (all); чем omitted.
- **Teach and test:** compare-two-things tasks; mastery: irregulars recall plus чем.

#### `short-adjective-chunks` · A2 · grammar
- **Form:** рад, должен, готов, занят, прав, нужен, согласен with -а, -о, -ы.
- **Meaning and use:** predicative states; agreement with the subject (and the speaker's gender for рад, должен, готов, занят, прав, согласен). нужен is different: it agrees with the thing needed, and the person is in the dative (like нравится); contrast with надо/нужно + infinitive.
- **Typical errors:** long forms used predicatively for these words; masculine for women speakers; нужен made to agree with the person (all).
- **Teach and test:** agreement tiles by subject; mastery: correct gender/number.

#### `time-expressions` · A2 · grammar
- **Form:** в + accusative (days, clock times), в + prepositional (months, years), через and назад, утром/днём/вечером/ночью.
- **Meaning and use:** when something happens.
- **Typical errors:** в + prepositional for days; назад placed before the number.
- **Teach and test:** calendar and diary tasks; mastery: correct case per time unit.

#### `dates-and-ordinals` · A2 · grammar
- **Form:** ordinals as adjectives; date = neuter ordinal + genitive month; years with в + prepositional ordinal.
- **Meaning and use:** dates, birthdays, years.
- **Typical errors:** cardinal for day of month; month in nominative.
- **Teach and test:** say-the-date tasks; mastery: typed and spoken dates.

#### `svoy-reflexive-possessive` · A2 · grammar
- **Form:** свой/своя/своё/свои agreeing like мой.
- **Meaning and use:** possessor = subject of the clause; его there means someone else's.
- **Typical errors:** его used for the subject's own (all; meaning changes).
- **Teach and test:** picture-based "whose?" contrast; mastery: correct choice in third person.

#### `basic-subordination` · A2 · grammar
- **Form:** что, потому что, если, когда, где as subordinators; comma before them.
- **Meaning and use:** complex sentences in speech and writing.
- **Typical errors:** missing comma (writing only); future after если/когда handled by aspect (no tense shift as in en).
- **Teach and test:** joining tasks; mastery: correct conjunction plus comma in writing.

#### `impersonal-states` · A2 · grammar
- **Form:** dative + adverb in -о (cold, hot, boring, fun); можно, нельзя, надо.
- **Meaning and use:** feelings and conditions without a subject.
- **Typical errors:** nominative experiencer (я холодно type) (all); adjective instead of adverb.
- **Teach and test:** how-do-you-feel tasks; mastery: dative experiencer in production.

#### `cursive-handwriting-recognition` · A2 · grammar
- **Form:** cursive letter shapes and joins; т like m, ш with a bar, д with a loop, и/ш/л joins.
- **Meaning and use:** handwritten notes, cards, school and office forms.
- **Typical errors:** misreading и/п/т/ш sequences.
- **Teach and test:** recognition only; read short handwritten labels (images, no sentences authored); mastery: recognition accuracy.

#### `indeclinable-and-plural-only-nouns` · A2 · grammar
- **Form:** indeclinable loans in -о, -е, -и, -у (кофе, метро, такси type); gender: кофе masculine, most inanimate neuter, people and animals by sex; plural-only nouns (деньги, часы, брюки, очки type).
- **Meaning and use:** very frequent in cafés, transport and shopping; plural-only nouns need collective numbers or пара for counting (`numerals-in-cases`).
- **Typical errors:** declining indeclinables (all); singular agreement with plural-only nouns; кофе as neuter is common in speech and is accepted with a note *(judgement)*.
- **Teach and test:** flag these nouns in vocabulary cards; agreement tiles. Mastery: no endings added and correct agreement.

#### `sebya-sam-drug-druga` · A2 · grammar
- **Form:** себя (себя, себе, собой; no nominative), сам/сама/само/сами, друг друга with the preposition between (друг с другом pattern).
- **Meaning and use:** reflexive objects, emphasis ("by oneself"), reciprocal action.
- **Typical errors:** en "myself" rendered by -ся or by a personal pronoun; preposition placed before друг.
- **Teach and test:** contrast -ся verbs with себя frames; mastery: correct choice and preposition placement.

#### `quantifiers-ves-kazhdyy` · A2 · grammar
- **Form:** весь, вся, всё, все (adjective and pronoun); каждый, любой, другой; несколько, много, мало + genitive.
- **Meaning and use:** totality and distribution; всё "everything" versus все "everyone" (ё decides; authentic text writes е, so context decides).
- **Typical errors:** все/всё confusion in reading; plural verb after много (colloquially allowed, standard singular) [I].
- **Teach and test:** reading with ё hidden, then tap-to-reveal; mastery: correct reading and agreement.

#### `location-direction-source` · A2 · grammar
- **Form:** где / куда / откуда ↔ в + prepositional / в + accusative / из + genitive; на / на / с; у / к / от (people); здесь, сюда, отсюда; там, туда, оттуда; дома, домой.
- **Meaning and use:** the organising system for all place talk and motion verbs.
- **Typical errors:** из with на-nouns (should be с); в with people (should be к); дома/домой confusion (all).
- **Teach and test:** three-column chart, then mixed tiles; mastery: ≥ 90% on mixed triplet tasks.

#### `spatial-prepositions` · A2 · grammar
- **Form:** над, под, перед, за, между, рядом с + instrumental (position); под, за + accusative (motion); около, напротив, вокруг, мимо + genitive.
- **Meaning and use:** describing position and paths.
- **Typical errors:** one case for both motion and position with под/за.
- **Teach and test:** picture tasks with motion versus position; mastery: correct case pairing.

#### `duration-and-frequency` · A2 · grammar
- **Form:** bare accusative of duration; за + accusative (time taken, perfective); на + accusative (intended duration); каждый + accusative, раз в + accusative; по + dative plural (regular days); уже, ещё, уже не, ещё не.
- **Meaning and use:** how long, how often, how fast; interacts with aspect.
- **Typical errors:** на versus за versus bare accusative (all); en "for" → для.
- **Teach and test:** aspect-linked contrast tasks; mastery: correct marker plus aspect.

#### Vocabulary

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** shops, packaging and quantities (genitive after them), prices, card payment, receipts; band to 2,000.
- **Size and band (review B7):** about 80 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, stress, quantity frames.
- **Typical errors:** nominative after packaging words.
- **Teach and test:** shopping-list and receipt reading; mastery: recall plus genitive after quantities.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** tickets, metro, trains, buses, taxis, stops, transfers, announcements.
- **Size and band (review B7):** about 90 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, на + transport for "by", motion-verb pairing.
- **Typical errors:** на versus в with transport; announcement listening speed.
- **Teach and test:** announcement listening, journey planning; mastery: listening accuracy.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, symptoms, doctors, pharmacy.
- **Size and band (review B7):** about 70 lemmas; rank band 1,001–2,000, symptoms partly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, the у-frame for symptoms, impersonal states.
- **Typical errors:** possessive pain frame.
- **Teach and test:** pharmacy role-play; mastery: describing symptoms.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** daily routine verbs, many with -ся, with aspect partners.
- **Size and band (review B7):** about 70 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** aspect partner, -ся flag, stress.
- **Typical errors:** -ся dropped; aspect in routines (imperfective for habits).
- **Teach and test:** describe-your-day tasks; mastery: imperfective for routine.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, sport, going out; заниматься + instrumental, играть в + accusative (games), играть на + prepositional (instruments).
- **Size and band (review B7):** about 80 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** government frame per verb.
- **Typical errors:** в/на with играть.
- **Teach and test:** hobby talk; mastery: correct frames.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character; у + genitive + feature frame; с + instrumental for features.
- **Size and band (review B7):** about 70 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, short form where frequent.
- **Typical errors:** possessive verb for features.
- **Teach and test:** picture description; mastery: frames used correctly.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** feelings and moods, dative + adverb frames, -ся verbs of emotion.
- **Size and band (review B7):** about 60 lemmas; rank band 1,001–2,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** frame (dative adverb, -ся verb, short adjective).
- **Typical errors:** nominative experiencer.
- **Teach and test:** emotion reaction tasks; mastery: correct frame.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** landscape, plants, animals, seasonal weather.
- **Size and band (review B7):** about 80 lemmas; rank band 1,001–2,000, partly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender, irregular plurals, animacy (affects accusative).
- **Typical errors:** animacy for animals forgotten.
- **Teach and test:** picture and clip vocabulary; mastery: recall.

#### `everyday-diminutives` · A2 · vocabulary
- **Scope:** frequent diminutives (-ик, -чик, -ок, -очка, -ечка, -ка) heard in shops and families; what they signal (friendliness, softening), not just size.
- **Size and band (review B7):** about 40 lemmas; rank band 1–2,000 (diminutives of known bases) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** base noun link, gender (unchanged), stress (often shifts).
- **Typical errors:** reading them as baby talk; producing them in formal contexts.
- **Teach and test:** recognition first; mastery: recognition plus appropriate use in informal role-play.

#### `confusable-verb-sets` · A2 · vocabulary
- **Scope:** учить (+ accusative/dative), учиться (+ dative, or where), изучать (+ accusative, in depth), заниматься (+ instrumental, do homework/sport); знать, уметь, мочь; говорить/сказать/разговаривать; спрашивать/просить.
- **Size and band (review B7):** about 30 lemmas; rank band 1–2,000 (about 12 sets, counted as lemmas) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** government, aspect partner, stress.
- **Typical errors:** en "study", "know", "can", "ask" each collapse two or more Russian verbs; es saber/poder helps with уметь/мочь (positive).
- **Teach and test:** contrast sets with situation cues; mastery: ≥ 85% correct choice in mixed tasks.

#### Pronunciation

#### `consonant-clusters` · A2 · pronunciation
- **Contrast:** long initial and final clusters without epenthetic vowels; silent consonants in a few frequent clusters (-вств-, -стн-, -здн-, -лнц-, -рдц- type); сч, зч, жч read as long щ; -тся/-ться as one long ц; long consonants at prefix joins and in double letters (long in careful speech) [I].
- **Scoring:** transcript-only; an inserted vowel that changes the word fails ASR.
- **Typical errors:** zh, hi, es, pt insert vowels; en usually fine.
- **Teach and test:** build-up drills (from the end of the cluster); not gated.

#### `spelling-pronunciation-exceptions` · A2 · pronunciation
- **Contrast:** г said as в in -ого/-его and сегодня; ч as ш in что and the -чн- list (конечно and a short set of others); -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-; loanwords with a hard consonant before е (flagged per word) [I].
- **Scoring:** transcript-only; reading-aloud tasks.
- **Typical errors:** spelling pronunciation (all).
- **Teach and test:** "spelt X, said Y" cards; mastery: reading-aloud accuracy on the list.

#### `intonation-constructions` · A2 · pronunciation
- **Contrast:** IK-1 (statement), IK-2 (question word, emphasis), IK-3 (yes/no), IK-4 ("and what about…?") [I].
- **Scoring:** not automatic; listening discrimination scored.
- **Typical errors:** final rise everywhere; IK-2 heard as rude by en speakers.
- **Teach and test:** discrimination, then imitation with pitch display; not gated.

#### Phrasing

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and messages.
- **Frame by label:** и, а, но, потому что, поэтому, тоже, ещё, потом.
- **Register boundary:** neutral; потом versus затем (written).
- **Teach and test:** sentence-joining; mastery: connectors used correctly in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, agreeing time and place.
- **Frame by label:** давай(те) + perfective; time expressions; polite refusal with a reason.
- **Register boundary:** ты/вы; declining without a reason can sound abrupt [I].
- **Teach and test:** chat role-play; mastery: complete arrangement exchange.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, delivery, taxis, confirmation messages.
- **Frame by label:** app interface labels, imperatives in instructions, dates/times.
- **Register boundary:** interface Russian is formal-neutral.
- **Teach and test:** read confirmation screens (images); mastery: correct extraction of details.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or announcement.
- **Frame by label:** что-clauses after verbs of saying and writing.
- **Register boundary:** neutral.
- **Teach and test:** listen/read then relay; mastery: main point correct.

#### `group-task-language` · A2 · phrasing
- **Situation:** dividing a simple task.
- **Frame by label:** давай(те); думать in a ты/вы question; the short forms согласен/согласна.
- **Register boundary:** ты/вы in groups.
- **Teach and test:** AI-group tasks once built (§5 item 11); until then a typed suggestion and a typed agreement frame. Mastery: the default rule, with the productive use being one suggestion and one agreement frame.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** weekend, trip, work.
- **Frame by label:** past tense, aspect per event, motion verbs (ходил/ездил for trips), connectors.
- **Register boundary:** neutral/informal.
- **Teach and test:** short narrative graded for aspect; mastery: aspect choice ≥ 80% across a narrative.

#### Register

#### `polite-requests` · A2 · register
- **Situation:** asking favours and services.
- **Frame by label:** можно + infinitive/noun; не могли бы вы + infinitive; imperative + пожалуйста.
- **Register boundary:** imperative + пожалуйста is normal politeness, not rude (contrast with en) [I].
- **Teach and test:** situation cards ranked by politeness; mastery: appropriate choice.

#### `informal-messages` · A2 · register
- **Situation:** chats with friends.
- **Frame by label:** ты, reduced spoken forms in writing, abbreviations, emoji and the bracket smile ")" convention [I].
- **Register boundary:** never in formal messages.
- **Teach and test:** chat tasks; mastery: register-appropriate messages.

#### `names-and-patronymics` · A2 · register
- **Situation:** every form of address.
- **Frame by label:** full name, short form, affectionate form; name + patronymic (-ович/-евич, -овна/-евна) with вы; surnames that change for women (-ов/-ова).
- **Register boundary:** short forms imply ты-level closeness; patronymic for respect at work and with elders.
- **Teach and test:** match forms to relationships; mastery: correct address choice.

#### `addressing-strangers` · A2 · register
- **Situation:** getting a stranger's attention in shops, transport, streets.
- **Frame by label:** извините, будьте добры; address nouns for young woman, young man, man, woman; dated or marked titles (comrade, sir) for recognition; the clipped vocative of first names (Маш-type) among friends.
- **Register boundary:** some address nouns sound rude or old-fashioned to some speakers; age and region matter [I]; the safest default is извините + question.
- **Teach and test:** situation-choice tasks; mastery: safe default used, others recognised.

### B1

#### Grammar

#### `aspect-in-context` · B1 · grammar
- **Form:** imperfective infinitive after начать, кончить, продолжать, нравится (activity), and in negated advice (не надо + imperfective); perfective after успеть, забыть (to do once); the negated imperative: не + imperfective imperative for "don't", не + perfective imperative only as a warning ("mind you don't") [I].
- **Meaning and use:** aspect forced by the governing word or by negation.
- **Typical errors:** perfective after начать (all); perfective in negative advice (sounds like "it's impossible").
- **Teach and test:** governing-word sets; negated-imperative pairs by label. Mastery: the default rule, plus forced-aspect accuracy ≥ 90%.

#### `prefixed-motion-verbs` · B1 · grammar
- **Form:** при-, у-, в-, вы-, пере-, под-, от-, до-, за-, об- + unidirectional stem (perfective) / multidirectional stem (imperfective); matched prepositions (в-/в, вы-/из, под-/к, от-/от, до-/до).
- **Meaning and use:** arriving, leaving, entering, crossing, approaching, dropping in.
- **Typical errors:** prefix–preposition mismatch; -ходить forms read as round trips.
- **Teach and test:** animated path diagrams; mastery: prefix plus preposition accuracy.

#### `full-noun-declension` · B1 · grammar
- **Form:** six cases × two numbers; -ия/-ие, -мя neuters (имя-type), fleeting vowels, stress shifts.
- **Meaning and use:** consolidation of the A1–A2 case chunks.
- **Typical errors:** fleeting vowel kept; -мя nouns declined like feminines.
- **Teach and test:** paradigm review with new nouns; mastery: ending accuracy on unseen nouns.

#### `adjective-declension-full` · B1 · grammar
- **Form:** hard, soft and mixed tables in all cases; possessives and demonstratives.
- **Meaning and use:** agreement in any case.
- **Typical errors:** soft-type endings; -ого/-ему confusion.
- **Teach and test:** noun-phrase declension tiles; mastery: accuracy in oblique cases.

#### `relative-kotoryy` · B1 · grammar
- **Form:** который: gender/number from the antecedent, case from its own clause; тот, кто; всё, что; где/куда/откуда and чей as relatives.
- **Meaning and use:** relative clauses.
- **Typical errors:** case copied from the antecedent (all); что for people (colloquial only).
- **Teach and test:** combine-two-sentences tasks with case cues; mastery: case and gender correct.

#### `conditional-by` · B1 · grammar
- **Form:** бы + past form, in both clauses of an unreal condition; если бы.
- **Meaning and use:** hypothetical and counterfactual (no tense distinction); polite wishes.
- **Typical errors:** бы used with real conditions; tense distinctions sought (en past/past perfect).
- **Teach and test:** real versus unreal contrasts; mastery: correct choice.

#### `chtoby-clauses` · B1 · grammar
- **Form:** чтобы + infinitive (same subject), чтобы + past form (different subject); after хотеть, просить, сказать (request).
- **Meaning and use:** purpose and wishes about others.
- **Typical errors:** что instead of чтобы; infinitive with a different subject.
- **Teach and test:** same/different subject contrast; mastery: correct form.

#### `reported-speech` · B1 · grammar
- **Form:** tense kept from the original; ли for yes/no; что for statements; чтобы for requests; pronoun shifts.
- **Meaning and use:** relaying speech.
- **Typical errors:** en backshift; если for "whether".
- **Teach and test:** transform tasks; mastery: no backshift, ли used.

#### `short-form-adjectives` · B1 · grammar
- **Form:** short forms (-, -а, -о, -ы), stress shifts; meaning differences (temporary/relative versus inherent).
- **Meaning and use:** predicates, especially with too/enough meanings. Recognition of the short past passive on signs and notices (the "closed" type) starts here (map judgement call 13), before `passive-participles` at B2.
- **Typical errors:** long form predicatively where short is needed; stress.
- **Teach and test:** contrast pairs by label; mastery: correct form in predicates.

#### `numerals-in-cases` · B1 · grammar
- **Form:** numerals declined with nouns in oblique cases; collective двое, трое… for people and plural-only nouns; оба/обе.
- **Meaning and use:** "with five friends", "about three hours".
- **Typical errors:** numeral left in nominative.
- **Teach and test:** case-plus-number tiles; mastery: accuracy with 2–4 and 5+.

#### `indefinite-pronouns` · B1 · grammar
- **Form:** -то (specific, unknown), -нибудь (any, unspecified), кое- (known, withheld).
- **Meaning and use:** someone, something, somewhere.
- **Typical errors:** -то in questions and imperatives where -нибудь fits.
- **Teach and test:** context-choice tasks; mastery: ≥ 85% correct.

#### `negative-pronouns` · B1 · grammar
- **Form:** ни- + не (никто не…); не- (stressed) + infinitive (некого, нечего, негде).
- **Meaning and use:** "nobody", "there's nothing to…".
- **Typical errors:** ни-/не- confusion; preposition placement (ни с кем pattern).
- **Teach and test:** contrast tasks; mastery: correct form and preposition placement.

#### `verb-government` · B1 · grammar
- **Form:** frequent verbs with fixed case/preposition (бояться + genitive, помогать + dative, интересоваться + instrumental, ждать + accusative/genitive, зависеть от).
- **Meaning and use:** verbs learnt with their frame; also lexical causatives (заставить, дать, позволить + infinitive).
- **Typical errors:** en/fr transitivity transfer.
- **Teach and test:** frame cards; mastery: frame accuracy in production.

#### `sya-passive` · B1 · grammar
- **Form:** imperfective -ся verbs without an agent.
- **Meaning and use:** notices, processes, instructions.
- **Typical errors:** perfective -ся as passive (often reflexive instead).
- **Teach and test:** reading notices; mastery: recognition plus production in impersonal descriptions.

#### `time-and-concession-clauses` · B1 · grammar
- **Form:** пока, пока не, как только, после того как, перед тем как, до того как; хотя, несмотря на то что.
- **Meaning and use:** time relations and concession.
- **Typical errors:** пока не read as "while not" (it means "until") [I].
- **Teach and test:** timeline tasks; mastery: correct choice.

#### `genitive-of-negation-and-partitive` · B1 · grammar
- **Form:** genitive objects after negated verbs (variable, fading in speech); partitive genitive (-у/-ю on some nouns) for "some".
- **Meaning and use:** written norm versus spoken variation; не было/не будет + genitive for past/future absence.
- **Typical errors:** nominative after не было; over-applying genitive of negation.
- **Teach and test:** recognition plus the obligatory cases (не было/не будет); mastery: obligatory cases correct.

#### `placing-and-position-verbs` · B1 · grammar
- **Form:** класть/положить (lie flat), ставить/поставить (stand), вешать/повесить (hang) + в/на + accusative; лежать, стоять, висеть + в/на + prepositional.
- **Meaning and use:** putting versus being somewhere; orientation decides the verb.
- **Typical errors:** one verb "put" (all); case mismatch.
- **Teach and test:** picture tasks; mastery: verb plus case accuracy.

#### `word-order-information` · B1 · grammar
- **Form:** topic first, new information last; neutral SVO; inversion for new subjects.
- **Meaning and use:** definiteness and focus without articles.
- **Typical errors:** fixed SVO hides new/given contrast.
- **Teach and test:** "which answers this question?" tasks; mastery: correct order choice.

#### `pust-and-optative` · B1 · grammar
- **Form:** пусть/пускай + 3rd person present or perfective future; хоть бы, если бы, только бы + past form.
- **Meaning and use:** third-person commands and permission, wishes; toasts and greetings use пусть frames (recognition).
- **Typical errors:** infinitive or imperative instead of the пусть frame; en "let" mapped to давай.
- **Teach and test:** contrast давай (us) versus пусть (them); mastery: correct frame.

#### `modal-words-certainty` · B1 · grammar
- **Form:** конечно, наверное, кажется, может быть, должно быть, вряд ли, видимо, по-моему; commas around them.
- **Meaning and use:** degree of certainty and source of view.
- **Typical errors:** может быть used as a verb phrase; commas missing; наверное over-used as "maybe".
- **Teach and test:** certainty scale tasks; mastery: correct scale placement plus punctuation.

#### `superlative-and-equality` · B1 · grammar
- **Form:** такой же… как, так же… как; comparative + genitive; на + accusative difference; всё + comparative; как можно + comparative; -ейший/-айший, наи- (recognition).
- **Meaning and use:** equality, degree and progression.
- **Typical errors:** чем plus genitive together; synthetic superlative over-used in speech.
- **Teach and test:** compare tasks; mastery: correct equality and difference frames.

#### `correlative-conjunctions` · B1 · grammar
- **Form:** или… или, либо… либо, ни… ни (+ не on the verb), не только… но и, как… так и, то… то, зато.
- **Meaning and use:** paired coordination in speech and writing.
- **Typical errors:** ни… ни without не on the verb; comma rules.
- **Teach and test:** join tasks; mastery: correct pair and negation.

#### Vocabulary

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, workplaces, applications, schools, universities, exams and grades (the 5-point grade scale) [I]; band 2,001–3,000.
- **Size and band (review B7):** about 150 lemmas; rank band 2,001–3,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, government, aspect partner.
- **Typical errors:** confusable study verbs (`confusable-verb-sets`).
- **Teach and test:** CV and school talk; mastery: recall in context.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, messengers, online services; English loans with their Russian gender and declension.
- **Size and band (review B7):** about 100 lemmas; rank band 2,001–3,000, loans partly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** gender assigned to the loan, stress (often differs from English), colloquial short forms, and a flag where the consonant before е stays hard.
- **Typical errors:** English stress; not declining declinable loans.
- **Teach and test:** app-interface reading; mastery: recall plus correct gender.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, flats, buildings, utilities, neighbours.
- **Size and band (review B7):** about 80 lemmas; rank band 2,001–3,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, abbreviations in rental ads.
- **Typical errors:** room counting conventions [I].
- **Teach and test:** rental-ad reading (authentic images); mastery: extraction accuracy.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** documents, registration, banks, forms, official letters.
- **Size and band (review B7):** about 80 lemmas; rank band 2,001–3,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, abbreviations, formal synonyms.
- **Typical errors:** formal/neutral synonyms mixed.
- **Teach and test:** form filling; mastery: correct field completion.

#### `false-friends` · B1 · vocabulary
- **Scope:** look-alikes keyed by native language (en, es, pt, fr mostly; loans from French and English).
- **Size and band (review B7):** about 60 lemmas; rank band 1–3,000 (pairs chosen by learner-language risk) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** the native-language look-alike and the real meaning.
- **Typical errors:** meaning by look-alike.
- **Teach and test:** per-native-language sets; mastery: meaning-choice accuracy.

#### `prefix-verb-families` · B1 · vocabulary
- **Scope:** recurring prefix meanings across families (по-, при-, у-, вы-, пере-, за-, раз-, до-, про-).
- **Size and band (review B7):** about 120 lemmas; rank band 1–3,000 (prefixed verbs of frequent bases) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** base verb, prefix meaning, resulting aspect, secondary imperfective.
- **Typical errors:** assuming prefixation never changes meaning.
- **Teach and test:** guess-the-meaning tasks; mastery: guessing accuracy on unseen verbs.

#### `culture-bound-realia` · B1 · vocabulary
- **Scope:** in-law terms (separate words for each in-law relation) [I]; holidays (New Year as the main family holiday) and customs; dacha, banya; Soviet and post-Soviet realia; religious calendar words; presented across the Russian-speaking world, not one state.
- **Size and band (review B7):** about 60 lemmas; rank band 2,001–3,000, mostly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** a short cultural gloss written neutrally, region tags where usage differs.
- **Typical errors:** one word for all in-laws (all); politically loaded realia glossed with a slant.
- **Teach and test:** recognition first, explanation tasks for mediation; mastery: recognition plus a correct gloss. Sensitive-topic review per brief §6.

#### Pronunciation

#### `rhythm-and-reduction` · B1 · pronunciation
- **Contrast:** stress-timed rhythm; second-degree reduction far from the stress; clitics leaning on hosts.
- **Scoring:** not automatic; listening tasks.
- **Typical errors:** syllable-timed reading (es, fr, hi).
- **Teach and test:** shadowing with captions; not gated.

#### `fast-speech-forms` · B1 · pronunciation
- **Contrast:** heavily reduced forms of fast speech (says, now, hello, shortened patronymics).
- **Scoring:** recognition only.
- **Typical errors:** failure to map reduced to full form.
- **Teach and test:** match reduced audio to the written form; mastery: recognition accuracy.

#### `prepositions-and-clitics-in-speech` · B1 · pronunciation
- **Contrast:** preposition + word as one phonetic word; voicing assimilation across the join (в, с, к), triggered only by a voiced obstruent, never by a sonorant or в; во, со, ко before some clusters; stress shifting onto the preposition (на́-, за́-, по́- in set pairs) or onto не (with был, было, были) [I].
- **Scoring:** transcript-only; listening segmentation tasks.
- **Typical errors:** pausing after prepositions; stress kept on the noun in set pairs; не stressed never.
- **Teach and test:** segmentation listening (where are the word breaks?), imitation; not gated.

#### Phrasing

#### `discourse-particles` · B1 · phrasing
- **Situation:** attitude in spoken turns.
- **Frame by label:** же (insistence, "after all"), ведь (shared knowledge), вот (presenting), ну (hesitation, urging), -то (contrastive topic), ли (question), разве (surprised doubt), неужели (surprised disbelief).
- **Register boundary:** mostly spoken; overuse sounds pushy.
- **Teach and test:** recognition in clips with attitude choice; mastery: correct attitude identification, then use in chat.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time, softening.
- **Frame by label:** ну, это, как бы, типа, так сказать, короче, вообще.
- **Register boundary:** типа and как бы are informal, judged by some as sloppy [I].
- **Teach and test:** recognition plus moderate use; not graded strictly.

#### `idioms` · B1 · phrasing
- **Situation:** everyday conversation.
- **Frame by label:** high-frequency idioms as units, each with a register tag and literal-versus-actual meaning.
- **Register boundary:** some idioms are rude; tagged.
- **Teach and test:** recognition then use; mastery: meaning choice and one correct use per idiom.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story or plot.
- **Frame by label:** perfective chain for events, imperfective for background; сначала, потом, затем, наконец.
- **Register boundary:** neutral.
- **Teach and test:** narrative tasks; mastery: aspect pattern correct across a story.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** opinions with reasons.
- **Frame by label:** по-моему; думать + что; кажется with the dative; потому что.
- **Register boundary:** neutral; directness is normal [I].
- **Teach and test:** opinion prompts; mastery: opinion plus reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons and results.
- **Frame by label:** потому что, так как, поэтому; из-за (negative cause) versus благодаря (positive cause).
- **Register boundary:** так как more written.
- **Teach and test:** choose из-за/благодаря; mastery: correct choice.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** service problems.
- **Frame by label:** problem statement, polite request with бы, asking for a solution.
- **Register boundary:** firm but polite; вы.
- **Teach and test:** complaint role-play; mastery: problem plus request in one turn.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans.
- **Frame by label:** собираюсь + infinitive, мечтаю о / + infinitive, хочу, чтобы + past form.
- **Register boundary:** neutral.
- **Teach and test:** plan talk; mastery: correct чтобы use.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments and replies.
- **Frame by label:** opinion frames, clarification questions.
- **Register boundary:** ты by default among peers online; вы to institutions.
- **Teach and test:** reply tasks; mastery: on-topic, register-appropriate replies.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a short clear text.
- **Frame by label:** impersonal говорится + о and the prepositional; автор with a verb of saying + что.
- **Register boundary:** neutral.
- **Teach and test:** summary tasks graded on content; mastery: key points covered.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame by label:** иметь в виду ("mean"); a ли-question about one's own understanding; повторите with пожалуйста.
- **Register boundary:** ты/вы.
- **Teach and test:** dialogue tasks; mastery: appropriate check used.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame by label:** reported speech: verbs of saying + что, verbs of asking + чтобы.
- **Register boundary:** ты/вы shift when relaying.
- **Teach and test:** three-party tasks; mastery: correct relay with pronoun shifts.

#### Register

#### `formal-register` · B1 · register
- **Situation:** formal emails and letters.
- **Frame by label:** name + patronymic; Вы capitalised; set openings (уважаемый/уважаемая) and closings.
- **Register boundary:** formal only.
- **Teach and test:** email writing; mastery: correct opening, address and closing.

#### `spoken-vs-written-russian` · B1 · register
- **Situation:** noticing what differs.
- **Frame by label:** reduced forms, ellipsis, particles, word order in speech; participles and long sentences in writing.
- **Register boundary:** descriptive, not prescriptive.
- **Teach and test:** sort features into spoken/written; mastery: sorting accuracy.

### B2

#### Grammar

#### `active-participles` · B2 · grammar
- **Form:** present -ущий/-ющий, -ащий/-ящий (imperfective only); past -вший/-ший; declined like adjectives.
- **Meaning and use:** compact relative clauses in news and writing; rare in conversation [I].
- **Typical errors:** forming present participles from perfectives; using them in casual speech.
- **Teach and test:** recognition first (unpack to который), production at C1; mastery: unpacking accuracy.

#### `passive-participles` · B2 · grammar
- **Form:** present -емый/-имый; past -нный/-енный/-тый; short forms -н, -на, -но, -ны.
- **Meaning and use:** signs, notices, news; short past passive for results (закрыт type).
- **Typical errors:** single versus double н (writing); long form used predicatively.
- **Teach and test:** sign and headline reading; mastery: recognition plus short-form production.

#### `verbal-adverbs` · B2 · grammar
- **Form:** imperfective -я/-а (simultaneous); perfective -в/-вши/-ши, and -я on some prefixed verbs (the "having come/entered" type) (prior).
- **Meaning and use:** written narration and instructions; same-subject rule.
- **Typical errors:** dangling verbal adverbs (different subject) (all).
- **Teach and test:** recognition then transform tasks; mastery: same-subject rule respected.

#### `three-passives` · B2 · grammar
- **Form:** imperfective -ся; perfective short participle + быть; subjectless 3rd person plural.
- **Meaning and use:** which passive fits: process (ся), result (participle), agentless everyday statements (plural).
- **Typical errors:** en-style passive everywhere; perfective -ся as passive.
- **Teach and test:** choose-the-natural-version tasks; mastery: ≥ 80% natural choice.

#### `aspect-nuances` · B2 · grammar
- **Form:** general-factual imperfective, annulled result (imperfective past for a reversed action), aspect with modal words.
- **Meaning and use:** fine distinctions natives use without thinking.
- **Typical errors:** perfective for "have you ever" questions.
- **Teach and test:** interpretation tasks (what does this aspect imply?); mastery: interpretation accuracy.

#### `impersonal-infinitive-sentences` · B2 · grammar
- **Form:** dative + infinitive (deliberation, necessity); не + infinitive (impossibility); impersonal verbs (повезло, не спится type).
- **Meaning and use:** modal nuances without modal verbs.
- **Typical errors:** nominative subject added.
- **Teach and test:** recognition then controlled production; mastery: correct reading of the modal meaning.

#### `complex-conjunctions` · B2 · grammar
- **Form:** в связи с тем что, благодаря тому что, так как, поскольку, в то время как; split comma rule.
- **Meaning and use:** written argumentation.
- **Typical errors:** register mismatch in speech.
- **Teach and test:** register sorting and joining; mastery: correct conjunction per register.

#### `numerals-full` · B2 · grammar
- **Form:** full declension of compound numbers; полтора/полторы; approximation by inversion (noun before numeral).
- **Meaning and use:** news, statistics; approximation in speech.
- **Typical errors:** only the last element declined.
- **Teach and test:** reading numbers aloud in context (news audio); mastery: listening comprehension of numbers.

#### `verbal-prefix-meanings` · B2 · grammar
- **Form:** за- (start), раз-/-ся (disperse, intensity), до- (complete), пере- (redo, over-), недо- (under-), при- (approach, attach), вы- (out, thoroughly), with -ся patterns.
- **Meaning and use:** inferring new verbs; aspectual versus lexical prefixes.
- **Typical errors:** treating all prefixes as pure perfectivisers.
- **Teach and test:** prefix meaning tasks; mastery: inference accuracy.

#### `formal-prepositions` · B2 · grammar
- **Form:** в течение, вследствие, в целях, согласно (+ dative), по мере, в отличие от; spelling (в течение, -е ending) [I].
- **Meaning and use:** news and official writing.
- **Typical errors:** case after согласно; spelling of fused prepositions.
- **Teach and test:** reading and controlled writing; mastery: case and spelling.

#### `emphatic-word-order` · B2 · grammar
- **Form:** fronting and final placement for contrast; with IK-2 accent.
- **Meaning and use:** emphasis and correction.
- **Typical errors:** emphasis by order without matching intonation.
- **Teach and test:** pair with `contrastive-stress-intonation`; mastery: correct interpretation.

#### `reporting-in-the-news` · B2 · grammar
- **Form:** по словам + genitive, как сообщает + source, якобы (doubt), мол/дескать (colloquial reportative).
- **Meaning and use:** marking claims as someone else's; якобы signals distance or doubt.
- **Typical errors:** ignoring якобы's doubt.
- **Teach and test:** source-and-stance identification in headlines; mastery: stance accuracy.

#### `participle-or-kotoryy` · B2 · grammar
- **Form:** participle phrase versus который clause.
- **Meaning and use:** choice by register and sentence length.
- **Typical errors:** participles in speech; long participle chains in informal writing.
- **Teach and test:** register-rewrite tasks; mastery: appropriate choice.

#### `verbal-nouns-nominalisation` · B2 · grammar
- **Form:** -ние/-ение, -тие, -ка, zero-suffix deverbal nouns; the verb's object and subject → genitive (noun chains).
- **Meaning and use:** the core of news, academic and official Russian; unpacking chains into clauses is the reading skill.
- **Typical errors:** losing who-did-what in genitive chains; wrong government after the noun.
- **Teach and test:** unpack-the-chain tasks (noun phrase → clause); mastery: unpacking accuracy on headlines.

#### Vocabulary

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** press, broadcast and online media; band 3,001–5,000.
- **Size and band (review B7):** about 250 lemmas; rank band 3,001–5,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, register, collocations.
- **Typical errors:** loanword stress.
- **Teach and test:** headline reading; mastery: recall in context.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** institutions, elections, law, social questions in neutral wording; editorial policy of the brief §6 applies (no state framing as fact).
- **Size and band (review B7):** about 250 lemmas; rank band 3,001–5,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** neutral gloss, register, region tags where terms differ by country.
- **Typical errors:** loaded synonyms used as neutral.
- **Teach and test:** news-text reading; mastery: neutral-term choice.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, labour market, finance, trade.
- **Size and band (review B7):** about 200 lemmas; rank band 3,001–5,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, abbreviations, loan status.
- **Typical errors:** anglicism versus native-term register.
- **Teach and test:** business news; mastery: recall.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, energy, health research, technology.
- **Size and band (review B7):** about 200 lemmas; rank band 3,001–5,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** international-root links, stress.
- **Typical errors:** stress by international pattern.
- **Teach and test:** popular-science clips; mastery: recall.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** literature, film, music, theatre, ballet, reviews.
- **Size and band (review B7):** about 200 lemmas; rank band 3,001–5,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** stress, review-genre collocations.
- **Typical errors:** register of evaluative words.
- **Teach and test:** review reading; mastery: recall.

#### `word-building` · B2 · vocabulary
- **Scope:** roots, prefixes and suffixes (agent -тель, -ник; abstract -ость, -ство; adjective -ный, -ский).
- **Size and band (review B7):** about 200 lemmas; rank band 3,001–5,000 (derived members of known families) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** root family links.
- **Typical errors:** over-generalised suffixes.
- **Teach and test:** word-family maps; mastery: inference on unseen words.

#### `acronyms-and-stump-compounds` · B2 · vocabulary
- **Scope:** initialisms read as letters or as words; their gender (by head noun or by form) and whether they decline; clipped compounds (гос-, спец-, -ком type).
- **Size and band (review B7):** about 60 lemmas; rank band 3,001–5,000, mostly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** expansion, reading (letters or word), gender, declension flag.
- **Typical errors:** reading letter-names wrongly; gender by form instead of head noun.
- **Teach and test:** news reading with tap-to-expand; mastery: expansion and reading accuracy.

#### Pronunciation

#### `stress-patterns-in-paradigms` · B2 · pronunciation
- **Contrast:** main mobile stress patterns (fixed stem, fixed ending, shifts in plural, shifts in past feminine) [I, ZAL].
- **Scoring:** stress position in read-aloud tasks; transcript-only today.
- **Typical errors:** stress kept fixed across the paradigm.
- **Teach and test:** pattern groups; mastery: stress-marking on unseen forms of known words.

#### `contrastive-stress-intonation` · B2 · pronunciation
- **Contrast:** moving the main accent (IK-2) for contrast and correction.
- **Scoring:** not automatic.
- **Typical errors:** contrast by word order alone; en-style final rise.
- **Teach and test:** "which word is contrasted?" listening; not gated.

#### Phrasing

#### `argument-connectors` · B2 · phrasing
- **Situation:** argument writing and talks.
- **Frame by label:** во-первых, во-вторых; кроме того; однако; тем не менее; таким образом; итак.
- **Register boundary:** written-formal; comma after introductory words.
- **Teach and test:** structured writing; mastery: connectors plus punctuation.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and contrasting.
- **Frame by label:** хотя, несмотря на, однако, зато, с одной стороны / с другой стороны.
- **Register boundary:** neutral to formal.
- **Teach and test:** argue-both-sides tasks; mastery: concession plus counter.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group discussion.
- **Frame by label:** inviting views (а + question word as a turn opener), building on others, summarising.
- **Register boundary:** вы in mixed groups.
- **Teach and test:** AI-group discussion (not built; §5 item 11); mastery: rubric R, with the facilitation moves as the required frames.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** бы, modal words (`modal-words-certainty`), particles, вроде, как будто.
- **Register boundary:** вроде colloquial.
- **Teach and test:** soften-this-claim tasks; mastery: appropriate hedges.

#### `online-collaboration` · B2 · phrasing
- **Situation:** online group work.
- **Frame by label:** linking contributions, handling disagreement.
- **Register boundary:** ты/вы norms per platform.
- **Teach and test:** shared-document tasks; mastery: coherent contributions.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing.
- **Frame by label:** не + согласен/согласна; a verb of saying softened with бы; не совсем as a softener.
- **Register boundary:** direct disagreement among equals is often normal, not rude [I]; softer with superiors.
- **Teach and test:** disagreement role-play (scene, not built; §5 item 11); mastery: rubric R, with no rudeness flag from the LLM check.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying and correcting oneself.
- **Frame by label:** то есть, иначе говоря, вернее, точнее.
- **Register boundary:** neutral.
- **Teach and test:** reformulation tasks; mastery: appropriate marker.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on complex texts.
- **Frame by label:** reporting verbs, по словам, attribution frames.
- **Register boundary:** neutral/formal.
- **Teach and test:** relay tasks graded on content and attribution; mastery: complete attribution.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame by label:** introduction, development, conclusion connectors.
- **Register boundary:** formal.
- **Teach and test:** essay outlines; mastery: structure present.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** natural phrasing.
- **Frame by label:** light-verb phrases of formal Russian (принимать решение, оказывать помощь type), fixed verb–noun pairs.
- **Register boundary:** light-verb phrases are formal; in speech the simple verb is usual.
- **Teach and test:** collocation matching; mastery: collocation accuracy.

#### Register

#### `professional-writing-register` · B2 · register
- **Situation:** work emails, reports, applications.
- **Frame by label:** neutral tone, set formulas, Вы.
- **Register boundary:** avoids colloquialisms and over-bureaucratic chains.
- **Teach and test:** work email tasks; mastery: register-appropriate texts.

#### `everyday-colloquial-russian` · B2 · register
- **Situation:** films and conversation.
- **Frame by label:** everyday slang, softened swearing substitutes, tag words, casual syntax.
- **Register boundary:** recognition first; strong language filtered below C1.
- **Teach and test:** clip comprehension; mastery: recognition accuracy.

#### `imperative-politeness-by-aspect` · B2 · register
- **Situation:** commands and invitations.
- **Frame by label:** imperfective imperative (invitation, encouragement, or impatience) versus perfective (polite one-off request or sharp order), by context [I].
- **Register boundary:** intonation and context decide; misuse can sound rude.
- **Teach and test:** interpretation tasks with audio; mastery: interpretation accuracy.

### C1

#### Grammar

#### `participial-phrases-in-writing` · C1 · grammar
- **Form:** long participle and verbal-adverb phrases; placement before/after the noun; commas (`punctuation-complex-sentences`).
- **Meaning and use:** academic and journalistic prose; productive in writing at C1.
- **Typical errors:** comma placement; dangling verbal adverbs; over-long chains.
- **Teach and test:** rewrite-into-written-style tasks; mastery: graded writing with no participle errors.

#### `colloquial-syntax` · C1 · grammar
- **Form:** ellipsis of motion and speech verbs, nominative topics, split constituents, repetition.
- **Meaning and use:** relaxed speech; understood and used appropriately.
- **Typical errors:** treating it as error; using it in writing.
- **Teach and test:** clip analysis; mastery: comprehension plus appropriate use in chat.

#### `punctuation-complex-sentences` · C1 · grammar
- **Form:** commas around participle phrases (after the noun), verbal-adverb phrases, introductory words, subordinate clauses; dash and colon rules [I, Lopatin].
- **Meaning and use:** Russian punctuation is largely syntactic and strictly normed.
- **Typical errors:** en-style optional commas; missing comma before что/который.
- **Teach and test:** punctuation-insertion tasks; mastery: ≥ 90% correct commas.

#### `agreement-edge-cases` · C1 · grammar
- **Form:** agreement with numerals and quantity words (singular/plural verb), collective nouns, masculine titles for women (verb agreement by sex in the past).
- **Meaning and use:** variation with norm preferences.
- **Typical errors:** forcing one rule where the norm allows two.
- **Teach and test:** acceptability judgements; mastery: accepts both where the norm does.

#### `rare-government-and-doublets` · C1 · grammar
- **Form:** unusual government; variant endings (genitive -а/-у, plural -и/-а, -ов/zero) with register differences.
- **Meaning and use:** fine register control.
- **Typical errors:** treating variants as errors.
- **Teach and test:** register-choice tasks; mastery: correct register for a variant.

#### `aspect-stylistics` · C1 · grammar
- **Form:** historic present, vivid imperfective narration, perfective future of habitual action, perfective with как for sudden events.
- **Meaning and use:** storytelling and style.
- **Typical errors:** tense-consistency rules from en.
- **Teach and test:** narrative analysis and retelling; mastery: stylistic shifts recognised and used.

#### Vocabulary

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** general academic vocabulary, many Church Slavonic and international roots; band 5,001–8,000.
- **Size and band (review B7):** about 400 lemmas; rank band 5,001–8,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** register, root family, stress.
- **Typical errors:** register mixing.
- **Teach and test:** lecture and essay reading; mastery: recall in context.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** proverbs and the quotations from films, cartoons and literature that people allude to; shared across the Russian-speaking world.
- **Size and band (review B7):** about 150 lemmas; rank band off-band (fixed expressions, counted as units) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** literal gloss, meaning, source, register.
- **Typical errors:** literal reading.
- **Teach and test:** recognise-and-explain tasks; mastery: correct meaning.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms by meaning, register and collocation.
- **Size and band (review B7):** about 200 lemmas; rank band 5,001–8,000 (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** contrast notes, collocates.
- **Typical errors:** register mismatch.
- **Teach and test:** best-word choice; mastery: accuracy.

#### `slang-and-youth-lexicon` · C1 · vocabulary
- **Scope:** current informal words from vlogs, music and chats, with age, region and expected lifespan.
- **Size and band (review B7):** about 200 lemmas; rank band off-band (subtitles under-count slang; spoken counts from pool transcripts) (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** date seen, region tag, register, stability flag; reviewed yearly.
- **Typical errors:** using dated slang; anglicism slang in formal contexts.
- **Teach and test:** recognition first; mastery: recognition accuracy.

#### Pronunciation

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** IK-5 to IK-7 (exclamation, admiration, irony/impatience) [I, Bryzgunova].
- **Scoring:** not automatic; listening interpretation.
- **Typical errors:** reading irony literally.
- **Teach and test:** emotion identification in clips; not gated.

#### `regional-pronunciation-recognition` · C1 · pronunciation
- **Contrast:** northern okanye, southern fricative г, and the standard as spoken in Belarus, Kazakhstan, Ukraine, the Baltics, Israel and elsewhere [I].
- **Scoring:** recognition only; never a production target or error.
- **Typical errors:** treating regional forms as mistakes.
- **Teach and test:** listening comprehension across varieties; mastery: comprehension accuracy.

#### Phrasing

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** arguing at length.
- **Frame by label:** anticipating objections, rhetorical questions, concessive frames.
- **Register boundary:** formal or semi-formal.
- **Teach and test:** debate tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining references to outsiders.
- **Frame by label:** paraphrase, source, context.
- **Register boundary:** neutral; avoid one-country framing.
- **Teach and test:** mediation tasks; mastery: accurate explanation.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural conversation.
- **Frame by label:** idioms, particles, fixed expressions used without searching.
- **Register boundary:** per idiom.
- **Teach and test:** spontaneous dialogue; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** humour and deadpan.
- **Frame by label:** ironic particles (ну да, ага as labels), intonation (IK-7), understatement.
- **Register boundary:** irony with strangers can misfire.
- **Teach and test:** literal-or-ironic tasks with audio; mastery: accuracy.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame by label:** open questions, summarising, weighing viewpoints.
- **Register boundary:** вы in mixed groups.
- **Teach and test:** AI-group discussion; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** telling a story or anekdot.
- **Frame by label:** historic present, timing, the punchline.
- **Register boundary:** anekdot themes can be offensive; content filter.
- **Teach and test:** retelling tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** attribution frames for each claim.
- **Register boundary:** formal.
- **Teach and test:** synthesis writing; mastery: all claims attributed.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns and comedy.
- **Frame by label:** wordplay on aspect, prefixes, stress homographs.
- **Register boundary:** per item.
- **Teach and test:** explain-the-joke tasks; mastery: explanation accuracy.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** reference words (данный, этот, последний, вышеупомянутый), connectors, word order.
- **Register boundary:** formal writing.
- **Teach and test:** cohesion-repair tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### Register

#### `register-switching` · C1 · register
- **Situation:** moving between formal, neutral, colloquial.
- **Frame by label:** lexical and syntactic markers of each register.
- **Register boundary:** the skill itself.
- **Teach and test:** rewrite-in-register tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `online-tone-and-register` · C1 · register
- **Situation:** platform and audience.
- **Frame by label:** ты/вы online, punctuation as tone (the bracket smile, full stops read as cold) [I].
- **Register boundary:** per platform.
- **Teach and test:** tone-matching tasks; mastery: appropriate tone.

#### `strong-language-awareness` · C1 · register
- **Situation:** recognising mat and other strong words.
- **Frame by label:** strength scale; euphemisms; where never acceptable; legal restrictions on mat in media in Russia noted [I].
- **Register boundary:** recognition only; never produced by the app.
- **Teach and test:** strength-ranking with masked forms; mastery: recognition accuracy.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literary prose and quality journalism.
- **Frame by label:** participial syntax, Church Slavonic lexis, conventions of each genre.
- **Register boundary:** written.
- **Teach and test:** genre identification; mastery: accuracy.

#### `bureaucratic-style` · C1 · register
- **Situation:** official letters, contracts, notices.
- **Frame by label:** noun chains, light-verb phrases, set formulas; explaining them in plain Russian.
- **Register boundary:** official only; parodied in speech.
- **Teach and test:** plain-language rewrite tasks; mastery: accurate unpacking.

#### `mixed-speech-and-code-switching` · C1 · register
- **Situation:** hearing Russian mixed with Ukrainian or Belarusian (surzhyk, trasianka), English-heavy IT and marketing jargon, and heritage speakers' Russian.
- **Frame by label:** recognisable features by label only (lexical borrowing, mixed morphology, anglicism verbs with Russian endings).
- **Register boundary:** recognition only; described neutrally, never mocked; politically sensitive (brief §6), so no content implies a hierarchy of speakers.
- **Teach and test:** comprehension of authentic clips with neutral notes; mastery: comprehension accuracy.

### C2

#### Grammar

#### `older-and-church-slavonic-forms` · C2 · grammar
- **Form:** pre-1918 letters (ѣ, і, ѳ, ѵ, final ъ), Church Slavonic forms in fixed expressions, older endings in literature [I].
- **Meaning and use:** old books, religious texts, retro branding.
- **Typical errors:** reading ѣ as a separate sound; misreading final ъ.
- **Teach and test:** recognition only; mastery: decoding accuracy.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders for rhythm and emphasis across long sentences; adjective postposition in style.
- **Meaning and use:** literary and rhetorical effect.
- **Typical errors:** unintended emphasis.
- **Teach and test:** analysis and rewriting; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `orthography-and-norm-variants` · C2 · grammar
- **Form:** disputed spelling and stress points; ё in careful text; the dictionaries that settle them (Lopatin, orthoepic dictionaries).
- **Meaning and use:** editing and careful writing.
- **Typical errors:** assuming one correct stress where the norm allows variants.
- **Teach and test:** dictionary look-up tasks; mastery: correct reference use.

#### Vocabulary

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near-synonyms, historically loaded words; band 8,001–12,000+.
- **Size and band (review B7):** about 300 lemmas; rank band 8,001–12,000+ (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** connotation note, period and region tags.
- **Typical errors:** neutral reading of loaded words.
- **Teach and test:** connotation choice; mastery: accuracy.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary and dated words in literature and essays.
- **Size and band (review B7):** about 500 lemmas; rank band 8,001–12,000+, mostly off-band (§4.5). Mastery: 80% of the set recalled on two different days.
- **Each entry carries:** register, period tag.
- **Typical errors:** using dated words as neutral.
- **Teach and test:** reading support; mastery: recognition.

#### Pronunciation

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full control of stress, rhythm, melody for fine distinctions.
- **Scoring:** not automatic; rubric on recordings later.
- **Typical errors:** residual L1 rhythm.
- **Teach and test:** shadowing and reading aloud; not gated.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional and national varieties at natural speed.
- **Scoring:** comprehension only.
- **Typical errors:** none expected at this level beyond fatigue with unfamiliar varieties.
- **Teach and test:** varied authentic audio; mastery: comprehension accuracy.

#### Phrasing

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** sophisticated wordplay and allusion.
- **Frame by label:** allusions to literature, film, songs; puns.
- **Register boundary:** audience-dependent.
- **Teach and test:** explain-and-produce tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `building-consensus` · C2 · phrasing
- **Situation:** complex discussions.
- **Frame by label:** summarising positions, proposing compromise.
- **Register boundary:** formal or semi-formal.
- **Teach and test:** AI-group negotiation; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant and irony.
- **Frame by label:** analysis vocabulary, attribution.
- **Register boundary:** formal.
- **Teach and test:** text analysis; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `fine-modification` · C2 · phrasing
- **Situation:** shading meaning.
- **Frame by label:** particles, degree words, modifiers.
- **Register boundary:** per item.
- **Teach and test:** paraphrase-with-nuance tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, essays, complex letters.
- **Frame by label:** structure and formulas per genre.
- **Register boundary:** per genre.
- **Teach and test:** genre writing; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** defusing online conflict.
- **Frame by label:** de-escalation frames, acknowledgement, reframing.
- **Register boundary:** platform norms.
- **Teach and test:** scenario replies; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-utterance.
- **Frame by label:** вернее, точнее, то есть; restarts.
- **Register boundary:** spoken.
- **Teach and test:** spontaneous speech tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### Register

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what regional, social, generational and national variation signals.
- **Frame by label:** descriptive notes on variants.
- **Register boundary:** never ranks speakers; politically sensitive topics (language status in neighbouring states) handled per brief §6.
- **Teach and test:** discussion and mediation tasks; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, diplomacy, formal public speech.
- **Frame by label:** formulaic openings, hedged positions, nominal style.
- **Register boundary:** formal only.
- **Teach and test:** speech and communiqué analysis; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Russian-speaking and other communities.
- **Frame by label:** directness, smiling norms, hospitality, formality differences.
- **Register boundary:** no stereotypes; differences framed as tendencies [I].
- **Teach and test:** mediation scenarios; mastery: rubric R (§2 preamble): the Form or Frame labels above, register and stance by the LLM check, two passes on different days.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I; Avanesov tradition]:
- **Vowels:** five stressed vowel phonemes (i, e, a, o, u); ы is treated by the Moscow school
  as an allophone of /i/ after hard consonants and by the St Petersburg school as a phoneme.
  For teaching it is a separate target (`the-y-vowel`) either way; phonetically a close central
  unrounded vowel. No phonemic vowel length; long consonants occur at morpheme boundaries and in
  double letters.
- **Unstressed vowels:** two degrees of reduction. Unstressed о/а merge (akanye: a-like just
  before the stress, a weak schwa elsewhere); before the stress, after soft consonants,
  unstressed е/я move towards и (ikanye); after ж, ш, ц, unstressed е/а move towards ы; in
  unstressed endings я/а are a weak schwa. Spelling does not show this, so **stress
  controls the sound** (`vowel-reduction`).
- **Consonants:** about 34–36 phonemes; most come in **hard/soft (plain/palatalised) pairs**;
  ж, ш, ц always hard; ч, щ (long soft), й always soft; velars soften only before front vowels
  in native words. Hard consonants are velarised, most audibly the dark hard л. Voicing pairs
  with final devoicing and regressive assimilation, triggered only by voiced obstruents (never by
  в or the sonorants).
- **Stress:** free and mobile; no tone, no pitch accent. Stress is lexical and morphological
  (paradigm patterns, `stress-patterns-in-paradigms`) and distinguishes homographs.

**Hard contrasts per native language** (summary; detail in `ru.md` §5):
| Native | Hardest | Positive transfer |
|---|---|---|
| en | hard/soft pairs, ы, vowel reduction placement, rolled r, stress placement | reduction exists in English |
| es | reduction (reads every о as о), ы, ш/щ, clusters | trilled r, five vowels |
| zh-Hans | clusters (vowel insertion), final consonants, voicing, stress heard as tone | pinyin sh and r give a start on ш and ж (partial) |
| hi | palatalisation, ы, clusters at word edges | dental т/д, retroflex-like ш |
| pt-BR | ы, hard/soft beyond t/d, the strong r (velar or glottal fricative) used for р | reduction, palatalised t/d before i, the intervocalic tap |
| fr | stress (fixed final in French), hard/soft, rolled r | ш/ж (French ch, j), tu/vous habits for register |

**Connected speech:** voicing assimilation across word boundaries, prepositions and не as
proclitics (`prepositions-and-clitics-in-speech`), cluster simplification, fast-speech
reductions (`fast-speech-forms`).

**Intonation:** Bryzgunova's seven constructions; IK-1 to IK-4 taught at A1–A2, IK-5 to IK-7
at C1. An everyday yes/no question without ли, разве or a tag is marked only by IK-3 on the focus
word (`question-intonation`).

**Script–sound mapping:** near one-to-one for consonants (with the softening rule carried by
the following vowel letter or ь, except after ж, ш, ц and in hard-е loans); vowels depend on
stress. The frequent exceptions (`spelling-pronunciation-exceptions`) are a short list: г as в
in -ого/-его, ч as ш in что and the -чн- set, -тся/-ться, сч/зч/жч, silent letters, and the
hard-е loans.

**What ASR and TTS can and cannot do** [I unless tagged]:
- ASR: Russian is high-resource; Whisper-class and MMS-class recognisers transcribe it well;
  transcript-only scoring today can judge word identity (stress errors that change the word,
  hard/soft pairs that change the word, inserted vowels) but not reduction quality or
  intonation. Azure pronunciation assessment lists `ru-RU` [V-doc: `ru.md` §4], usable as a
  benchmark for the MMS-based scorer.
- TTS: good quality; the risk is **stress on homographs and rare words** and ё/е confusion when
  input lacks ё. Feed TTS text with ё restored and, for homographs, explicit stress marks
  (brief §E.2) *(judgement)*.
- Not scored, feedback only: intonation construction, rhythm, regional variants (accepted).

**What the pronunciation card must show:** the word with its stress mark and ё; a reduction
hint (unstressed о shown as "sounds like а"); hard/soft notation for the consonant in focus;
the minimal-pair family by label; tap-to-hear normal and slowed audio; for a recognition-only
concept, a "listen only" badge.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source (licence checked today)

**FrequencyWords, Russian, 2018 lists** (Hermit Dave), built from OPUS OpenSubtitles 2018.
- URL: https://github.com/hermitdave/FrequencyWords (README and `LICENSE` read 9 December 2026
  via raw.githubusercontent.com) [V].
- **Licence wording, README** (section "License"): "MIT License for code. CC-by-sa-4.0 for
  content." [V]. The `LICENSE` file is the MIT licence ("Copyright (c) 2016 Hermit Dave"),
  covering the code [V].
- File used today: `content/2018/ru/ru_50k.txt` (50,000 forms). The build should use
  `ru_full.txt` from the same folder (not downloaded today) *(judgement)*.
- Upstream: the README names http://opus.nlpl.eu/OpenSubtitles2018.php as the source [V].
  The subtitle texts themselves carry no formal licence (as `vocabulary-frequency-plan.md`
  §1.1 notes for French [V-doc]); Okiri uses **counts only**, never the text.

**Why it is the primary** *(judgement)*: it is the only Russian list found today whose licence
is stated at the source and allows commercial use (CC BY-SA 4.0 has no NonCommercial term
[V-doc: `vocabulary-frequency-plan.md` §1.2]); it is spoken-like, matching a video feed; and it
mirrors the French choice (Lexique 4, also OpenSubtitles-derived, CC BY-SA). Its weaknesses:
forms not lemmas (fixed by lemmatising, below), and subtitle normalisation hides spoken
reduced forms (`ru.md` §3: the clipped "now" at form rank 6,935 [V computed, map]); the
spoken-form normaliser and Okiri's own transcripts fix the latter.

**Computed today from `ru_50k.txt`** [V computed, lemmatised with pymorphy3 top parse, ё folded
to е, non-Cyrillic tokens excluded]. Token filter: a form counts if it is all Cyrillic letters
(with internal hyphens allowed); the denominator is all 144,780,175 tokens of the file,
including the 0.40% non-Cyrillic ones. Reviewer B's independent rerun (top parse, ё folded,
Cyrillic and hyphen tokens only, denominator not stated) gave 18,635 lemmas and
56.6/75.4/82.3/88.6/91.8/95.3/97.6/99.0% at the same cut-offs; the difference comes from the
token filter and the denominator and changes no band. The counting script was a scratch file
and is not in the repository (§5, item 3):
- 50,000 forms, 144,780,175 tokens; forms containing ё are 1.14% of tokens; non-Cyrillic
  tokens 0.40%.
- 19,072 lemmas after lemmatisation.
- Token coverage by the top N lemmas: 100 → 56.3%; 500 → 75.2%; 1,000 → 82.1%;
  2,000 → 88.4%; 3,000 → 91.6%; 5,000 → 95.1%; 8,000 → 97.5%; 12,000 → 99.0%.
  80% coverage at lemma rank 803, 90% at 2,428, 95% at 4,904.
- **Caveat:** coverage is measured within the top 50,000 forms only, so it overstates true
  coverage (the long tail is cut). The full list will lower these figures.
- The top 30 lemmas are pronouns, быть, мочь, хотеть, знать, the particles and conjunctions
  (да, нет, так, но, а, если) and the prepositions (в, с, на, у, о): the hand-pinned list in
  brief §2.2 is confirmed.
- Lemmatiser artefacts seen: ё-folding merges все and всё into one lemma; top-parse picks one
  analysis for ambiguous forms. Both need the review table below.

### 4.2 Lemmatiser, tokeniser and their licences

- **pymorphy3** 2.0.6, MIT (PyPI metadata read today) [V].
- **pymorphy3-dicts-ru** 2.4.417150.4580142, MIT (PyPI classifier read today) [V]; its build
  README says the Russian dictionary is compiled from opencorpora.org data [V]. The
  **OpenCorpora data licence could not be read today** (the site served a default page) [V];
  it is believed to be CC BY-SA 3.0 [I]. If so, the lemma map derived from it is share-alike
  too, which changes nothing in the boundary below (it is the same rank-and-lemma file).
- **razdel** (MIT) tokeniser [V-doc: brief §E.1].
- Stress for display: ruaccent and silero-stress (MIT) [V-doc: brief §E.2]; not used for
  counting.

### 4.3 Fallback and companions

| Role | Source | Licence (status today) | Use |
|---|---|---|---|
| **Fallback / written companion** | wordfreq `ru` (Robyn Speer) | Data CC BY-SA 4.0, code Apache 2.0: README "includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license" [V]; frozen: "the data is unlikely to be updated again" [V] | Cross-check of ranks against a mixed written/spoken source; server-only, because the author asks that the data not be exported to CSV without attribution [V] |
| Long-term spoken source | Okiri pool captions and Scribe verbatim transcripts (brief §2.1) | Okiri's own counts; storage terms open (`backend-clip-pool.md`) [V-doc] | Re-rank spoken forms and particles |
| Not used until cleared | Leipzig Corpora Collection (Russian news/web) | Said to be CC BY 4.0 [V-doc: `vocabulary-frequency-plan.md` §1.1, via Wiktionary]; **not verified at source**: download page behind an anti-bot challenge, and the `rus_news_2022_10K` archive has no licence file [V] | Would be the best no-share-alike written source once its terms page is read |
| Not used until cleared | Russian National Corpus frequency data; Lyashevskaya & Sharoff (2009) | Terms not read; licence not found [V-doc: brief §2.1] | Ask RNC for terms |
| Manual check only | TRKI lexical minimums (Zlatoust); Sharoff et al. (Routledge 2013) | Copyright | Curriculum alignment, never imported |
| Evaluation only | UD Russian-SynTagRus | CC BY-NC-SA 4.0 [V-doc: brief §E.1] | Never trained on or shipped |

### 4.4 Normalisation before counting

1. Unicode NFC; strip combining stress marks (U+0301, U+0300); lower-case.
2. **ё → е fold** for counting; ё restored for display from the dictionary; е/ё homograph pairs
   (все/всё and similar) flagged for a reviewed split by context *(judgement)*.
3. **Spoken reduced forms** mapped to their standard form by the reviewed normaliser table
   (brief §2.2) before lemmatising; the spoken form is kept for display.
4. **Homoglyphs:** Latin letters inside Cyrillic words folded to Cyrillic; all-Latin tokens and
   digits excluded from the Russian count.
5. **Particles with hyphens** (-то, -нибудь, -ка, кое-) kept attached: indefinite pronouns are
   their own lemmas.
6. **Lemma policy** (`ru.md` §3): aspect partners are two lemmas linked as one learning item;
   -ся verbs separate when the meaning differs; participles and verbal adverbs count under
   their verb; diminutives under their base unless the meaning differs (hand table, since
   pymorphy3 does not link diminutives) [I].
7. **Proper names** (pymorphy3 Name, Surn, Patr, Geox tags) excluded from the teaching ranks but
   kept for the loanwords-and-names reading set.

### 4.5 Rank bands per level (cumulative lemma targets from `ru.md` §1)

| Level | Cumulative receptive target | Rank band taught | Cumulative token coverage at the band's end, 50k sample [V computed] | Cross-check |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 (plus pinned function words and the script-track loans) | 82.1% | TRKI A1 ≤ 780 units [V-doc, secondary] |
| A2 | ~2,000 | 1,001–2,000 | 88.4% | TRKI A2 ≤ 1,300 |
| B1 | ~3,000 | 2,001–3,000 | 91.6% | TRKI B1 ~2,300 |
| B2 | ~5,000 | 3,001–5,000 | 95.1% | TRKI B2 ~5,100 (one source) |
| C1 | ~8,000+ | 5,001–8,000 | 97.5% | TRKI C1 9,000–11,000 (sources disagree) |
| C2 | ~12,000+ | 8,001–12,000+ | 99.0% | — |

Topic vocabulary concepts (`food-drink-vocab` and the like) draw from the band at or below
their level first, then add low-frequency topic words the can-do needs, flagged as off-band.

### 4.6 Share-alike consequence (per `vocabulary-frequency-plan.md` §1.2 [V-doc])

- **Server-only ranks** (Supabase `word_frequency`, clients get "teach these next"): nothing to
  release; attribution kept as good practice. **Caveat (medium confidence,
  `vocabulary-frequency-plan.md` §1.2 [V-doc]):** insubstantial portions can add up. The server
  sends lemma segments with every caption line (`non-latin-foundation.md` §5.3 [V-doc]); if
  those payloads also carry ranks or bands, a client could rebuild a substantial part of the
  table. Send no rank or band per segment, or treat the payload as the bundled case.
- **A rank-and-lemma table bundled in the app:** that file, and only that file, is released
  under **CC BY-SA 4.0**, with credit to FrequencyWords (Hermit Dave) and OpenSubtitles
  (Lison, Tiedemann & Kouylekov 2018, OpenSubtitles2018 [I]), the version, a statement that it was modified (lemmatised,
  normalised, re-ranked), and a link to the licence; the same file published DRM-free at a
  public URL; an About → Credits entry. If OpenCorpora proves to be CC BY-SA, add its credit to
  the same file.
- **Not affected:** lesson content, glosses (kept in a separate file keyed by lemma), app code,
  backend, clip-pool measurements, user data.
- **wordfreq** stays server-side.

---

## §5 Open questions and owner decisions

1. **OpenCorpora licence** (behind pymorphy3-dicts-ru): unread today; confirm before shipping
   any lemma table.
2. **Leipzig terms:** read the terms page in a browser; if CC BY 4.0 is confirmed, use it as the
   written companion instead of wordfreq (no share-alike).
3. **`ru_full.txt`:** rerun §4.1 on the full list; replace the coverage figures.
4. **Brief and index drift (not my files):** `docs/languages/ru.md` §2.1 calls FrequencyWords
   "Repository MIT"; its README says content is CC BY-SA 4.0 (fixed in `ru.md` today). The
   curriculum index (`README.md`) still says 228 concepts for ru (now 245). Its "13
   script-track concepts" is not drift: it follows `non-latin-foundation.md` §2.1, which counts
   the 12 `script-` concepts plus `alphabet-and-spelling-aloud` (review B10). Owner of those
   files to update the count.
5. **кофе gender:** accept neuter with a note (current notes) or mark as error in formal tasks?
6. **Address nouns for strangers** (`addressing-strangers`): which are taught for production
   versus recognition; politeness varies by age and region and AI review cannot settle it.
7. **Spoken clock system:** recognition at A1, production at A2 (notes); confirm or re-level.
8. **Sensitive vocabulary** (`culture-bound-realia`, `society-politics-vocab`,
   `mixed-speech-and-code-switching`): every gloss passes the brief §6 editorial policy;
   wording review by two AI reviewers, logged in `reviews/ru.md`.
9. **Every TRKI placement and every form** in the map and these notes is [I]; the two AI
   reviewers check against references they can open; nothing is native-checked.
10. **Script concept category** (grammar here, pronunciation in `ko.md`): unchanged; one
    convention for all non-Latin maps is still an owner decision (`ru.md` judgement call 11).
11. **Formats not built block feed-path mastery** for the rubric-R blocks (B2–C2) and for the
    scene parts of A1–B1 phrasing: Talk/Text scenes, AI-group discussion, negotiation and
    spontaneous dialogue (`curriculum-map.md` §2, gap 3). Until they exist, those concepts are
    proved only by the lesson-path free response (review B3).
12. **Recognition-only list and the reading gate (not my files):** the map now marks
    `script-cyrillic-overview`, `everyday-spoken-forms` and `older-and-church-slavonic-forms`
    recognition only. The curriculum index (`README.md`, ru line), the FE-21 exemption request
    and `ConceptTaxonomy.recognitionOnlyIds` need them added; `non-latin-foundation.md` test A4
    must exclude `script-cyrillic-overview` as well as `script-italic-and-handwritten-forms`
    (its own §2.4 rule already says "not marked recognition-only"). `script-yo-and-stress-marks`
    now has a productive item and stays in the gate (review B2).
13. **FrequencyWords as primary, against brief §2.1** *(judgement)*: the brief ranks
    FrequencyWords "Check only" and makes pool captions and Scribe transcripts the primary
    sources. These notes use FrequencyWords as the licence-cleared bootstrap primary until pool
    and Scribe counts exist, then demote it to a cross-check (review B10).
14. **Migration to `docs/languages/STANDARD.md`** (gate block, per-entry Sources line with a tag)
    is not done; this file is in the interim `notes/README.md` format (review B13).
15. **Participle recognition and aspect placement against TRKI** (map judgement calls 12 and
    13): both are deliberate departures recorded as [I]; check against the published TRKI
    Elementary and First standards.

---

## §6 Sources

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

Computed today [V computed]: lemma counts and coverage in §4.1, from the FrequencyWords file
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
