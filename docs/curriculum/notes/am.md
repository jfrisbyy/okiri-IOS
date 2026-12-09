# Amharic (am): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B), 9 December 2026. Written by Claude to the
standard in `docs/curriculum/notes/README.md`. **AI only:** no native speaker or Amharic
linguist has reviewed the map or these notes, and none is assumed or promised. Two independent
AI reviewer passes follow in `docs/curriculum/reviews/am.md` (resolver's file, not yet written).

**Variety taught (from the map):** Standard Amharic as spoken in Addis Ababa, the Amharic of
EBC, Fana, BBC, VOA and DW Amharic and of Addis-made films and YouTube, written in fidel (the
Ge'ez abugida). Homophone letters are accepted silently in both spellings; spoken forms (ይሄ
beside ይህ) are taught as real usage; the Ethiopian clock and calendar are taught at A1 beside
the international ones; English mixing is a recognised register, never required. Gojjam, Gondar,
Wollo and rural northern Shewa speech and Ge'ez liturgical forms are recognition only
[V-doc: `docs/curriculum/am.md`, "Dialect, orthography and the variety decision"].

**What was verified today (9 December 2026):**
- the WAXAL dataset card (`google/WaxalNLP`), its licence front matter and its ASR provider
  table, which gives Amharic (Digital Umuganda) as `CC-BY-SA-4.0` [V];
- the WAXAL `amh` ASR transcripts, all 25 labelled parquet files (train, validation, test),
  read column by column with HTTP range requests (audio not downloaded) and counted: 44,354
  utterances, 618 speakers, 1,186,929 Ethiopic word tokens [V computed];
- the FineWeb-2 dataset card (licence `odc-by`, "subject to CommonCrawl's Terms of Use") [V],
  the ODC-By 1.0 licence text (§4.2 and §4.3 read) [V], and the Common Crawl terms-of-use page
  (opened, introduction read) [V];
- the FineWeb-2 `amh_Ethi` test split (3,973 documents), downloaded and counted again with a spam
  filter (3,754 documents kept, 1,518,621 Ethiopic word tokens) [V computed];
- the wordfreq README (its language table has no Amharic) [V]; the FrequencyWords README
  ("CC-by-sa-4.0 for content", MIT for code) [V], with no `am` file at `content/2018/am/` (HTTP
  404) [V];
- **not verified:** the Leipzig Corpora Collection (the Amharic download page returned an
  anti-bot challenge, not circumvented) and the HornMorpho licence file (GitHub refused the
  request from this session; the GPL-3.0 reading is [V-doc: `docs/languages/am.md` S17]).

Everything else about Amharic grammar and sound is [I] (Leslau 1995 and 2000, Appleyard 1995,
from memory) or [V-doc] from the map and `docs/languages/am.md`. The map's own tags ([M], [M-att],
[V-att]) are quoted as [V-doc: map]. Amharic forms below are morphemes, affixes, function words
and single citation forms used as labels; there are no example sentences (`can-do.md` §3).

**Resolver pass (9 December 2026, session 8).** Two independent AI reviewers checked the map and
these notes; the resolver applied the accepted fixes (`docs/curriculum/reviews/am.md`). Changes
here: the §2 default mastery paragraph now follows `MasteryRule` (two days, recall, typed or
SceneJudge productive use, the feed path); corrected blocks for `without-sa-m`,
`aspectual-auxiliaries-am`, the conditionals, `negation-al-m`, `polite-you-ersso`,
`possessive-suffixes`, `past-copula-neber`, `ethiopian-time-and-calendar`,
`script-reading-fluency` and others; `hypothetical-conditional-bi` moved to A2 with the map;
observable criteria for the B2–C2 phrasing blocks; §4 rewritten for the licence split and the CC BY
spoken and learner-text check columns (Leyu and BDU licences checked at the source today [V]).
Corrections are [I] (Leslau 1995/2000, Appleyard 1995, from memory) unless tagged. Still AI only.

**Map revision made in this pass:** 9 concepts added, 4 re-described, none re-levelled or
renamed; the map now has **218 concepts** (was 209) and passes `validate.py`
[V computed: `python3 docs/curriculum/validate.py docs/curriculum/am.md`, 9 Dec 2026].
"[V computed: FW2]" below means the written form occurs in the spam-filtered FineWeb-2 sample
counted today; the count proves the spelling exists, not the gloss.

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this pass;
"re-described" marks a description widened in this pass.

### Grammar

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-new`, `existential-alle`, `possession-alle`, `adjectives-before-noun` | Amharic separates the copula ነው (X is Y) from አለ (there is, is located); both at A1. Location is አለ plus a place phrase, inside `existential-alle`. |
| G2 | Nominal marking | `noun-gender-am`, `definite-article-suffix`, `plural-och`, `object-marker-n`, `genitive-ye`, `adjectives-before-noun` | Two genders, a definite suffix, no indefinite article (አንድ), plural -ኦች, the object suffix -ን for definite objects. No noun classes, no classifiers. Ge'ez-type plurals are met in `geez-loan-layer`. |
| G3 | Pronouns | `personal-pronouns-am`, `possessive-suffixes`, `demonstratives-am`, `reflexive-ras`, `object-suffixes-on-verbs`, `polite-you-ersso`, `honorific-third-person` | Subject pronouns are usually dropped (pro-drop is taught in `personal-pronouns-am`); possessives and objects are suffixes. |
| G4 | Verb agreement | `gender-in-verbs-and-address`, `present-future-imperfective`, `simple-past-perfective`, added: `verb-types-and-irregular-verbs-am` | Person, number and gender of the subject on every finite verb; gender of "you" from A1. |
| G5 | Present / non-past | `present-future-imperfective`, `present-progressive-eye` | One imperfective form covers present and future. |
| G6 | Past / perfective | `simple-past-perfective`, `present-perfect-al`, `past-copula-neber` (re-described: past perfect) | The present perfect is the default past of news. |
| G7 | Future, intention | `present-future-imperfective`, `intention-li-new`, `past-copula-neber` (ሆነ: ይሆናል as the future of the copula, re-described by the resolver) | No separate future tense; ነው has no future, so "will be" is ይሆናል (also "probably" in `possibility-yichalal`) [I]. |
| G8 | Aspect | `present-progressive-eye`, `present-perfect-al`, `past-copula-neber`, `frequentative-stems`, added: `aspectual-auxiliaries-am` | Durative (እየ- … ቆየ), experiential (converb + ዐወቀ), inceptive, completive and "not yet" meanings come from auxiliary verbs; they had no home [I]. |
| G9 | Negation | `negation-al-m`, `copula-new` (አይደለም), `existential-alle` (የለም), `imperatives-am` (አት-), `without-sa-m`, added: `indefinite-and-negative-pronouns-am` | Negative pronouns (nobody, nothing) were missing. |
| G10 | Questions | `question-words-am`, `question-intonation`, added: `yes-no-questions-and-tags-am` | The particle ወይ (209 in FW2) and the tag አይደል (44) [V computed: FW2] had no concept. |
| G11 | Imperatives, hortatives | `imperatives-am`, `jussive-lets`, `polite-requests` | Gender, number and politeness in the imperative; the jussive for let me, let's, may he. |
| G12 | Modality | `want-and-can`, `obligation-allebet` (re-described: need with ያስፈልጋል), `possibility-yichalal`, `jussive-lets` (permission), `hedging-and-nuance` | ያስፈልጋል 342 in FW2 [V computed]. |
| G13 | Comparison | `comparison-am` (re-described: equality with እንደ and እኩል) | Equality had no concept. |
| G14 | Quantity | `numbers-time`, `ordinal-numbers-am`, `script-ethiopic-numerals`, added: `indefinite-and-negative-pronouns-am` (all, some, other) | No measure words or classifiers; the plural is often left out after numbers (`plural-och`). |
| G15 | Space, motion | `prepositions-and-postpositions-am`, `directions-vocab`, `travel-transport-vocab` | ወደ (towards), ከ- (from), frame prepositions with ላይ, ውስጥ. |
| G16 | Time | `numbers-time`, `ethiopian-time-and-calendar`, `days-months-seasons`, `when-clauses-si-s`, `temporal-clauses-after-before`, added: `time-duration-frequency-am` | Duration, since, ago, every and always had no concept. |
| G17 | Coordination | `and-ena-na`, `everyday-connectors`, `converb-chains` | The converb does much of the work English gives to "and then". |
| G18 | Adverbial subordination | `when-clauses-si-s`, `because-sile`, `purpose-endi`, `conditional-ke`, `concessive-bihonim`, `temporal-clauses-after-before`, `without-sa-m`, `by-doing-be-me`, `cause-and-consequence` | |
| G19 | Relative clauses | `relative-clauses-ye-yemi`, `relative-as-noun-and-cleft`, `relatives-with-prepositions-am` | Prenominal relatives from A2. |
| G20 | Complements, reported speech, indirect questions | `complement-clauses-ende` (re-described: indirect questions), `reported-speech-ale`, `nominalised-clauses-mehon` | |
| G21 | Conditionals | `hypothetical-conditional-bi` (A2 since the resolver pass: the general ቢ- if), `conditional-ke` (ከ- if/once), `counterfactual-past-am` (ቢ- … ኖሮ, main clause ነበር) | [I] (Leslau 1995/2000), verify. |
| G22 | Voice and valency | `passive-te`, `causative-a-as`, `reciprocal-stems`, `prepositional-suffixes-l-b` (applicative-like -ል-/-ብ-) | Middle and reflexive meanings of ተ- are in `passive-te`. |
| G23 | Mood, evidentials | `jussive-lets`, `purpose-endi` (subjunctive-like እንዲ-), added: `topic-and-discourse-clitics-am` (reportative አሉ), `aspectual-auxiliaries-am` (inferential converb + ኖረ) | No evidential morphology, but two evidential strategies: the inferential/mirative converb + ኖረ ("it turns out", in `aspectual-auxiliaries-am`) and the reportative particle አሉ (in `topic-and-discourse-clitics-am`) [I]. Optative blessings use the jussive (in `occasion-formulas-am`, `religious-everyday-formulas`). |
| G24 | Non-finite forms | `infinitive-me`, `converb-chains`, `verbal-nouns-am`, `by-doing-be-me`, `relative-clauses-ye-yemi` (participle role), added: `aspectual-auxiliaries-am` | Serial-verb-like chains are converb chains; covered. |
| G25 | Information structure | `sov-word-order-am`, `relative-as-noun-and-cleft`, `focus-and-sentence-stress-am`, added: `topic-and-discourse-clitics-am` | Topic and contrast clitics -ስ, -ማ, -ም had no concept. |
| G26 | Word formation | `word-building`, `verbal-nouns-am`, `frequentative-stems` (reduplication), `compound-verbs-ale`, `ideophones-and-expressive-verbs`, added: `derivational-suffixes-am` | -ነት, -ኛ/-ተኛ, -ዊ are frequent (ባህላዊ 201 in FW2) [V computed]. |
| G27 | Discourse particles | `spoken-fillers`, added: `topic-and-discourse-clitics-am` | |
| G28 | Ellipsis, cohesion | `personal-pronouns-am` (dropping), `headline-news-style-am` (ሲሆን chains), `written-cohesion`, `literary-converb-style` | |
| G29 | Honorific morphology | `polite-you-ersso`, `honorific-third-person`, `polite-requests`, `titles-and-address-terms` | Grammaticalised: polite እርስዎ takes 3rd-person-plural verb agreement, the copula ነዎት and the possessive -ዎ; polite እሳቸው takes 3rd-person-plural agreement [I]. |
| G30 | Literary, archaic grammar | `geez-and-archaic-forms-recognition`, `literary-converb-style`, `literary-and-journalistic-register` | Recognition only for Ge'ez. |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by | Notes |
|---|---|---|---|
| P1 | Segments, hard contrasts | `seven-vowels-am`, `ejective-consonants`, `gemination-contrast`, `palatalisation-alternations`, added: `labialised-consonants-am` | Rounded consonants had a script concept but no sound concept. |
| P2 | Stress, length, tone | `gemination-contrast`, `word-stress-and-rhythm-am` | No lexical tone; consonant length is the contrast that matters. |
| P3 | Connected speech | `connected-speech-am`, `ejectives-in-connected-speech`, `fast-speech-am` | |
| P4 | Intonation | `question-intonation`, `focus-and-sentence-stress-am`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping | the 19 `script-` concepts, `alphabet-and-spelling-aloud`, gate `script-reading-fluency` | Fidel hides gemination and the sixth-order vowel. |
| P6 | Regional accents | `regional-accents`, `regional-varieties-recognition-am` | Recognition only. |
| V1 | Shared vocabulary ids | All 103 shared ids of `can-do.md` §2 at default levels [V-doc: map] | |
| V2 | Lemma targets | Map "Vocabulary targets per level": ~1,000 / 2,000 / 3,000 / 5,000 / 7,500+ / 10,000+ | Planning numbers; §4 gives rank bands. |
| V3 | Word formation, collocation | `word-building`, `derivational-suffixes-am` (added), `compound-verbs-ale`, `verb-noun-collocations`, `geez-loan-layer` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `ethiopian-time-and-calendar`, `holidays-and-religious-life-vocab`, `titles-and-address-terms`, `religious-everyday-formulas`, added: `occasion-formulas-am` | Holiday and condolence wishes are used constantly in person and online [I]; they had no concept. |
| R1 | Address and politeness | `greetings-politeness`, `polite-you-ersso`, `titles-and-address-terms`, `honorific-third-person`, `polite-requests`, `occasion-formulas-am` | |
| R2 | Spoken vs written, online | `written-vs-spoken-amharic`, `informal-messages`, `online-comments-and-replies`, `online-tone-and-register`, `formal-register` | |
| R3 | Varieties, code-switching | `amharic-english-mixing`, `code-switching-awareness-am`, `addis-street-slang`, `regional-varieties-recognition-am`, `social-meaning-of-variation` | |
| R4 | Strong language | `strong-language-awareness` | C1, recognition only. Learners meet insults earlier in comedy clips; see §5 question 7. |
| S1 | Script | the `script-` track (19 concepts) with its gate | Non-Latin: script track and reading gate as `non-latin-foundation.md` §2 [V-doc]. |
| S2 | Typing and input | `script-keyboard-input`, `simple-online-posts`, `informal-messages` | Phonetic fidel keyboards; romanised input in chat tasks. |
| S3 | Reading aids and fading | Map policy "Reading aids and when they fade": learner romanisation per character, gemination hint per word, off by default after `script-reading-fluency` [V-doc: map] | The gemination hint never fully fades because the script never shows length. |

### Amharic-specific concepts beyond the checklist

- **Script:** the 19 `script-` concepts, `alphabet-and-spelling-aloud`, `script-homophone-letters`,
  `script-gemination-unwritten`, `script-sixth-order`.
- **Sound:** `ejective-consonants`, `gemination-contrast`, `palatalisation-alternations`,
  `labialised-consonants-am`, `ejectives-in-connected-speech`.
- **Verb system:** `present-future-imperfective`, `simple-past-perfective`, `present-perfect-al`,
  `converb-chains`, `jussive-lets`, `infinitive-me`, `verb-types-and-irregular-verbs-am`,
  `aspectual-auxiliaries-am`, the derived stems (`passive-te`, `causative-a-as`,
  `reciprocal-stems`, `frequentative-stems`), `compound-verbs-ale`, `experiencer-verbs`,
  `prepositional-suffixes-l-b`.
- **Gender and politeness:** `gender-in-verbs-and-address`, `polite-you-ersso`,
  `honorific-third-person`.
- **Existence and saying:** `existential-alle`, `possession-alle`, `obligation-allebet`,
  `reported-speech-ale`, `compound-verbs-ale`: one verb አለ does five jobs.
- **Culture:** `ethiopian-time-and-calendar`, `occasion-formulas-am`,
  `religious-everyday-formulas`, `holidays-and-religious-life-vocab`, `wax-and-gold`,
  `geez-loan-layer`, `ethnic-and-language-sensitivity`.
- **Not in the map, judged not needed:** tone, noun classes, classifiers, a case system beyond
  the object suffix, evidential morphology (the inferential and reportative strategies are covered, see G23), serial verbs as a separate system (converb chains do
  this work) [I]. The negative relative (የማይ-, ያል-) is taught inside
  `relative-clauses-ye-yemi` rather than as its own concept *(judgement)*.

---

## §2 Grammar and usage notes, per concept

Order: level, then category (grammar, vocabulary, pronunciation, phrasing, register), then map
order. 218 blocks, one per concept id. **Default mastery evidence** (resolver pass, following
`ios/Okiri/Services/MasteryRule.swift` [V-doc]), unless a block says otherwise:
- **Every concept:** the engine's estimate at the earn line, correct answers on **at least two
  different days**, and both a **recognition** answer (choose, match, listen-and-choose) and a
  **recall** answer (typed or arranged; dictation counts as recall for sound concepts).
- **Grammar:** also one **productive use**: a typed answer in a fresh context, or a correct use in
  a Talk/Text scene judged by `SceneJudge`. Spoken repeats and "say it" items are practice only;
  they prove nothing.
- **Recognition-only concepts** (the map's list of 11, "Proving content and grading notes" item 1)
  are mastered on recognition alone, on two days.
- **Feed path:** the For You feed books evidence through the same recorder. Recognition comes from
  choose-the-form, listen-and-choose and match cards; recall from typed fill-blank and dictation
  cards; productive use for grammar from a single-turn typed item. Blocks whose productive
  evidence needs several turns (marked **Talk scene**) are routed by the planner to a short Talk
  scene for feed-only learners.
- **"Rated" criteria** at B2–C2 are graded by the frontier model with a second-model cross-check
  against the observable criteria named in the block. Amharic grader quality is unvalidated
  (`docs/languages/am.md` §5; §5 item 13 below), so these criteria are checklists, not impressions.
- **"Mastery is …"** lines in the blocks below name the content of the evidence; the two-day,
  recognition-plus-recall frame above always applies.
Native-language contrast notes are in the map's "Contrast notes per native language"; only the
errors that change the teaching are repeated here. Fidel forms are labels; all glosses are [I].

### A1

#### `sov-word-order-am` · A1 · grammar
- **Form:** subject, object, verb; modifiers (adjectives, possessors, relatives) before the
  noun; the verb or copula last; postposed frames (ላይ, ውስጥ).
- **Meaning and use:** the verb-final frame every later concept fills; subjects are dropped
  whenever the verb shows the person.
- **Typical errors:** en, es, pt-BR, fr, zh-Hans: verb in second position, adjective after the
  noun (es, pt-BR, fr). hi: transfers well (positive).
- **Teach and test:** word-tile ordering with known words from the first lesson; test by
  reordering tiles and by spotting the misplaced verb; mastery is a self-built three-tile clause.

#### `personal-pronouns-am` · A1 · grammar
- **Form:** እኔ, አንተ, አንቺ, እሱ, እሷ, እኛ, እናንተ, እነሱ, polite እርስዎ and እሳቸው [V-doc: map, M-att].
- **Meaning and use:** used for emphasis, contrast and short answers; otherwise dropped because
  the verb carries person. Spoken variants (እሱ/እርሱ, እሷ/እርሷ) are accepted [I].
- **Typical errors:** en, fr: one "you" for man and woman; zh-Hans, en: over-using pronouns where
  Amharic drops them.
- **Teach and test:** picture-addressee cards (man, woman, group, elder); test by choosing the
  pronoun for a pictured addressee; mastery is choosing አንተ/አንቺ/እርስዎ correctly in a free reply.

#### `copula-new` · A1 · grammar
- **Form:** ነኝ, ነህ, ነሽ, ነው, ናት, ነን, ናችሁ, ናቸው, polite ነዎት; negative አይደለም and its
  person forms [V-doc: map].
- **Meaning and use:** identity and description (X is a teacher, X is big); never location or
  existence, which take አለ.
- **Typical errors:** en, es, pt-BR, fr: using ነው for "is in the house" (needs አለ); es and pt-BR
  map ser/estar wrongly onto ነው/አለ. Gender: ነህ to a woman.
- **Teach and test:** contrast card ነው against አለ from the first week; test by gap-fill choosing
  ነው or አለ, then the right person ending; mastery is a correct self-description.

#### `existential-alle` · A1 · grammar
- **Form:** አለ (there is, is located) with person forms (አለሁ, አለህ, አለሽ…), negative የለም
  [V-doc: map].
- **Meaning and use:** existence and location; "how are you" answers use it; distinct from the
  copula.
- **Typical errors:** confusion with ነው (all native languages); missing the irregular negative
  የለም (learners build *አይለም-type forms) [I].
- **Teach and test:** "where is" and "is there" tasks in the shop and the house; test by asking
  for and answering location; mastery is a correct negative existential in a transaction.

#### `possession-alle` · A1 · grammar
- **Form:** አለ with an object suffix (አለኝ, አለህ, አለሽ, አለው, አላት…), negative የለኝም [V-doc: map].
- **Meaning and use:** "have" is "there is to me"; the possessed thing is the grammatical subject,
  so agreement follows it (plural things take plural forms) [I].
- **Typical errors:** en, es, fr, pt-BR: looking for a "have" verb; hi transfers the idea
  (मेरे पास). Agreement with the possessor instead of the thing.
- **Teach and test:** chunk first (አለኝ, የለኝም), then the full paradigm; test with family and
  object cards; mastery is answering "do you have" both ways.

#### `noun-gender-am` · A1 · grammar
- **Form:** masculine and feminine; feminine mostly by natural sex and for some nouns by
  convention (sun, country may be treated as feminine in speech) [I]; marked in the article,
  demonstrative and verb, not usually on the noun.
- **Meaning and use:** drives the definite suffix (-ኡ/-ዋ), this/that and verb agreement.
- **Typical errors:** es, pt-BR, fr: transfer of their own noun genders; en, zh-Hans: ignore
  agreement.
- **Teach and test:** teach through agreement with people and animals first; test by choosing ልጁ
  or ልጅቷ for a pictured boy or girl; mastery is consistent agreement in a short description.

#### `definite-article-suffix` · A1 · grammar
- **Form:** -ኡ / -ው (masculine), -ዋ / -ኢቱ / -ኢቷ (feminine), -ኦቹ (plural); no indefinite
  article, አንድ for "a certain" [V-doc: map].
- **Meaning and use:** marks known or mentioned things; on the first word of the noun phrase
  (often the adjective) [I].
- **Typical errors:** fr, es, pt-BR, en: a separate article before the noun; zh-Hans, hi: leaving
  definiteness unmarked.
- **Teach and test:** contrast cards (house / the house); test by suffix tiles on known nouns;
  mastery is the right suffix in a definite object phrase.

#### `plural-och` · A1 · grammar
- **Form:** -ኦች (-ዎች after a vowel), definite -ኦቹ; plural often omitted after numbers and
  quantity words [V-doc: map].
- **Meaning and use:** regular plural for most nouns; Ge'ez broken plurals (B2) are learnt as
  words.
- **Typical errors:** en, es, fr, pt-BR: adding the plural after a number every time (accepted but
  marked as less natural); spelling the vowel-final allomorph wrongly.
- **Teach and test:** pictures one/many; test by forming the plural and by choosing whether to
  pluralise after a number; mastery is correct plural in a shopping list.

#### `object-marker-n` · A1 · grammar
- **Form:** -ን on definite, possessed and named objects; absent on indefinite objects
  [V-doc: map].
- **Meaning and use:** marks who or what is affected; allows freer order of object and subject.
- **Typical errors:** en, zh-Hans, fr: never marking it; hi: marking indefinite objects by
  analogy with को [I].
- **Teach and test:** pairs of definite and indefinite objects; test by adding or withholding
  -ን; mastery is correct marking in a request for a specific item.

#### `possessive-suffixes` · A1 · grammar
- **Form:** -ኤ (my), -ህ (your m), -ሽ (your f), -ዎ (your, polite), -ኡ (his), -ዋ (her), -አችን
  (our), -አችሁ (your pl), -አቸው (their, and polite his/her); the emphatic የእኔ [V-doc: map, partly
  I].
- **Meaning and use:** my name, my house, his mother; gendered "your" from the first lesson.
- **Typical errors:** en, fr, es: a separate possessive word; wrong gender on "your"; -አችሁ for
  polite "your" instead of -ዎ.
- **Teach and test:** name and family cards; test by suffixing known nouns for pictured owners;
  mastery is a correct "my name is" frame and one gendered "your".

#### `genitive-ye` · A1 · grammar
- **Form:** የ- on the possessor, possessor first (የ + possessor + possessed) [V-doc: map].
- **Meaning and use:** of-phrases, names of places, organisations and programmes (EBC titles).
- **Typical errors:** en, es, fr, pt-BR: possessed-first order; dropping የ- when the possessor is
  a name.
- **Teach and test:** read real signs and channel names first (recognition), then build of-phrases
  with tiles; mastery is a produced of-phrase in a description.

#### `prepositions-and-postpositions-am` · A1 · grammar
- **Form:** prefixed በ-, ለ-, ከ-; separate ወደ, ስለ; frames with ላይ, ውስጥ, አጠገብ, ስር around
  the noun (በ … ላይ, በ … ውስጥ); the comitative ከ- … ጋር (with); also እንደ- (like) as a label
  [V-doc: map; frames and ጋር I].
- **Meaning and use:** location, direction, source, beneficiary, company (with my friend).
- **Typical errors:** all: leaving out the prefix of a frame; en, fr: preposition only before the
  noun; hi: positive transfer for postpositions.
- **Teach and test:** picture-location tasks; test by choosing frame halves; mastery is a typed
  location with a frame and one ከ- … ጋር.

#### `demonstratives-am` · A1 · grammar
- **Form:** ይህ/ይሄ (this m), ይቺ/ይህች (this f), እነዚህ (these), ያ (that m), ያቺ (that f), እነዚያ
  (those) [V-doc: map].
- **Meaning and use:** pointing in shops and markets; spoken ይሄ is everyday, written ይህ is the
  norm in text (FW2: ይህ 4,448, ይሄ 290) [V computed: FW2].
- **Typical errors:** gender mismatch with the noun; learners rejecting ይሄ as a mistake.
- **Teach and test:** pointing tasks with gendered nouns; accept both written and spoken forms;
  mastery is the right gender in a request.

#### `adjectives-before-noun` · A1 · grammar
- **Form:** adjective + noun; the definite suffix goes on the adjective in a definite phrase;
  some adjectives have feminine and reduplicated plural forms (ትልልቅ) [I].
- **Meaning and use:** describing people, things and prices.
- **Typical errors:** es, pt-BR, fr: adjective after the noun; definite suffix put on the noun
  instead of the adjective.
- **Teach and test:** describe-the-picture tasks; test by tile order and suffix placement;
  mastery is a definite adjective phrase.

#### `present-future-imperfective` · A1 · grammar
- **Form:** person prefixes (እ-, ት-, ይ-, እን-) and suffixes, with the auxiliary ending in
  affirmative main clauses: -ኣል with he (ይሄዳል), -ኣለሁ with I (እሄዳለሁ), -ኣለ- before the other
  person endings [V-doc: map; analysis I].
- **Meaning and use:** habits, now, and the future; context or time words separate them.
- **Typical errors:** en, es, fr: looking for a separate future; dropping the -ኣል ending; gender
  errors in "you".
- **Teach and test:** chunk the frequent verbs first (go, come, want), then the paradigm by
  person; test by conjugation tiles and by time-word contexts; mastery is a typed daily-routine
  reply.

#### `simple-past-perfective` · A1 · grammar
- **Form:** stem with person suffixes (-ሁ, -ህ, -ሽ, zero, -ች, -ን, -ችሁ, -ኡ) [I].
- **Meaning and use:** completed events in stories and replies; news prefers the present
  perfect (A2).
- **Typical errors:** confusing the 2sg masculine and 1sg endings by ear; gender in "you".
- **Teach and test:** yesterday tasks; test by choosing endings for pictured persons; mastery is
  narrating two past actions.

#### `gender-in-verbs-and-address` · A1 · grammar
- **Form:** masculine against feminine endings for "you" and "he/she" in verbs, pronouns,
  possessives and imperatives (ነህ/ነሽ, እባክህ/እባክሽ) [V-doc: map].
- **Meaning and use:** every address to one person shows gender; Okiri sets the addressee's gender
  in every item.
- **Typical errors:** en, zh-Hans, es, fr, pt-BR, hi: masculine for everyone; heritage learners
  may be strong here.
- **Teach and test:** paired cards (same task, man and woman addressee); test by switching
  addressee; mastery is correct gender across three different constructions.

#### `negation-al-m` · A1 · grammar
- **Form:** circumfix አል- … -ም (past), አይ- … -ም (present-future, with the -ኣል ending dropped),
  but **አል- … -ም in the present-future 1st singular** (አይ- + እ- → አል-: አልሄድም "I don't go",
  አላውቅም "I don't know"); አት- … in the negative imperative [V-doc: map; 1sg I].
- **Meaning and use:** negating verbs; the copula and existential have their own negatives.
- **Typical errors:** all: forgetting the final -ም; keeping -ኣል in the negative; using አይ- with I
  (አይ- + እ-); confusing አልሄድም (I don't go, sixth order) with አልሄደም (he didn't go, first order);
  confusing the negative -ም with "also" -ም (B1).
- **Teach and test:** affirmative/negative pairs; the 1sg present against 3sg past as a
  minimal-pair item (sixth against first order of the last letter); mastery is a correct typed
  negative in each tense, including the 1sg present.

#### `imperatives-am` · A1 · grammar
- **Form:** to a man, a woman, a group and the polite form (ሂድ, ሂጂ, ሂዱ, ይሂዱ); negative with
  አት- [V-doc: map].
- **Meaning and use:** instructions, directions, invitations (come, sit, eat); polite form to
  strangers.
- **Typical errors:** feminine palatalisation missed (ሂድ → ሂጂ); plain imperative to elders.
- **Teach and test:** four-addressee drill; test by addressee switch; mastery is a polite
  imperative in a role play.

#### `question-words-am` · A1 · grammar
- **Form:** ምን, ማን, የት, መቼ, ለምን, እንዴት, ስንት, የትኛው [V-doc: map].
- **Meaning and use:** usually before the verb, not first in the clause; often with the copula
  (ምንድን ነው) [I].
- **Typical errors:** en, fr, es, pt-BR: question word fronted; ስንት used for "how much money" is
  fine, learners may look for another word.
- **Teach and test:** information-gap tasks; test by placing the question word; mastery is asking
  price, place and time in one exchange.

#### `infinitive-me` · A1 · grammar
- **Form:** መ- + stem (መሄድ, መብላት), with -ት in some verb types [I].
- **Meaning and use:** after want, can, must; as a noun (going, eating); the dictionary
  convention is the 3sg past, not the infinitive.
- **Typical errors:** using a finite verb after "want"; expecting the infinitive as the lemma.
- **Teach and test:** chunk with want and can first; test by forming infinitives of known verbs;
  mastery is using one after ፈለገ.

#### `want-and-can` · A1 · grammar
- **Form:** infinitive + ፈለገ (want), infinitive + ቻለ (can) in their person forms (labels)
  [V-doc: map].
- **Meaning and use:** basic desire and ability; wanting someone else to act uses እንዲ- (A2);
  wanting to become uses መሆን (`past-copula-neber`).
- **Typical errors:** es, fr, pt-BR, en: verb order (modal first); finite verb instead of infinitive.
- **Teach and test:** preference and ability questions; test by order and form; mastery is a typed
  free answer with each.

#### `and-ena-na` · A1 · grammar
- **Form:** እና between words; suffix -ና on the first item; -ም for "also" and in lists [V-doc: map].
- **Meaning and use:** joining nouns and short phrases; clauses are usually joined by converbs
  (A2), not እና [I].
- **Typical errors:** en, es, fr: እና between every clause; missing -ም "also".
- **Teach and test:** list-building tasks; test by joining two items both ways; mastery is a
  two-item list in a shop order.

#### `yes-no-questions-and-tags-am` · A1 · grammar *(added 9 Dec 2026)*
- **Form:** statement order with question melody; the sentence-final particle ወይ; the tag
  አይደል (isn't it); answers አዎ (yes) and አይ / አይደለም (no) [V computed: FW2 ወይ 209, አይደል 44,
  አይደለም 1,477; አዎ I].
- **Meaning and use:** everyday yes/no questions; ወይ adds a checking tone, አይደል seeks agreement
  [I]. Answers to negative questions follow the truth of the statement [I] (verify).
- **Typical errors:** en, fr: inverting order or adding a question word; es, pt-BR: transfer
  melody fine. Over-using ወይ in formal speech [I].
- **Teach and test:** listen-and-mark question or statement (with `question-intonation`), then
  produce a tag; mastery is asking and answering one yes/no question each way.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core people, things, places and time nouns and the function-heavy top of the
  frequency list (ሰው, ነገር, ቤት, ጊዜ [V-doc: map]); about 300 lemmas inside the A1 band.
- **Each entry carries:** fidel, learner romanisation with gemination, gender for nouns, the
  plural if irregular, the homophone variants accepted (ሥ/ስ), audio.
- **Frequency band:** ranks 1–1,000 of the §4 list, function words pinned.
- **Teach and test:** picture and audio recognition, then recall in fidel tiles; mastery is
  recall plus one use in a sentence-building task.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0 to a million, prices in birr and santim, the everyday Ethiopian clock (hour words,
  morning, evening) [V-doc: map].
- **Each entry carries:** fidel and Western digits, both spellings where homophones apply
  (ሦስት/ሶስት), audio at normal speed.
- **Errors:** en, es, fr: forgetting the six-hour offset of the Ethiopian clock; mixing ሰዓት (hour)
  with time of day [I].
- **Teach and test:** listening to prices and times, then typing digits; mastery is a correct
  price and time chosen from audio (recognition) and a price typed from audio (recall), on two
  days.

#### `ethiopian-time-and-calendar` · A1 · vocabulary
- **Scope:** hours counted from about 6 a.m.: 7 a.m. is 1 o'clock (ከጠዋቱ 1 ሰዓት as a label), 12
  noon is 6 o'clock, 6 p.m. is 12 o'clock (add or subtract six hours); 13 months; the Ethiopian
  year about seven to eight years behind the Gregorian; ዓ.ም in dates [V-doc: map, V-att EBC
  titles; hour mapping I].
- **Each entry carries:** both systems side by side; Okiri never marks either as wrong.
- **Errors:** all native languages: converting the wrong way; reading a 7 o'clock bulletin as 7
  a.m.
- **Teach and test:** at A1, reading an Ethiopian clock time (typed as an international time) and
  recognising a ዓ.ም date; mastery is those two on two days. Full date conversion (months,
  Pagume, the September new year) is practised and proved at A2 in
  `invitations-and-arrangements` (resolver pass, review B9).

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings, children, grandparents, uncles and aunts, in-laws; kin terms used
  for address belong to `titles-and-address-terms`.
- **Each entry carries:** gender, possessive forms (my mother), romanisation, audio.
- **Errors:** en: missing maternal/paternal distinctions where Amharic uses descriptive phrases
  (mother's brother) [I].
- **Teach and test:** family-tree cards; mastery is describing one's own family with possessives.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** injera and wot dishes, coffee and the coffee ceremony words, fasting food, drinks,
  ordering words (ቡና, ሻይ, ዳቦ attested in FW2 [V computed]).
- **Each entry carries:** fidel, romanisation, a photo; fasting or non-fasting tag for dishes
  [I].
- **Errors:** literal translations of Western dish names.
- **Teach and test:** menu reading and ordering; mastery is ordering two items politely.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, the compound (ግቢ), kitchen items, everyday objects.
- **Each entry carries:** gender, plural, audio; Addis housing words (condominium) wait for
  `housing-vocab`.
- **Teach and test:** picture labelling and location tasks with `prepositions-and-postpositions-am`;
  mastery is describing where three things are.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours (ነጭ, ጥቁር, ቀይ, አረንጓዴ, ቢጫ, ሰማያዊ) [V computed: all frequent in WAXAL
  picture descriptions].
- **Each entry carries:** feminine and plural forms where they exist [I].
- **Note:** colour words are over-represented in the WAXAL spoken set (§4); their A1 placement is
  by need, not by that skew.
- **Teach and test:** colour-object matching; mastery is a correct colour adjective in a
  definite phrase.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts and the words needed for pain and illness (with `health-vocab` at A2).
- **Each entry carries:** gender, plural, audio.
- **Teach and test:** picture labelling, "where does it hurt" frames by label; mastery is
  naming a body part in a pain report.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday and traditional clothing (ልብስ, the white cotton shawl and dress words)
  [V computed: ልብስ frequent in WAXAL].
- **Each entry carries:** a photo for traditional items; audio.
- **Teach and test:** shopping and describing tasks; mastery is asking for an item with colour
  and size.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** rain, sun, cold, heat, the rainy season (ክረምት) and the dry season, highland cold.
- **Errors:** en, fr: mapping ክረምት to winter by temperature, not rain [I].
- **Teach and test:** weather pictures and forecasts (recognition); mastery is describing today's
  weather.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market (መርካቶ as a name), shop (ሱቅ), church, mosque, school, hospital, bank, bus
  station, neighbourhood names as labels.
- **Each entry carries:** a photo; both spellings for homophone words.
- **Teach and test:** map tasks; mastery is asking where a place is.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight, near, far, up, down, the landmark style of Addis directions.
- **Errors:** expecting street names and numbers; directions are given by landmarks [I].
- **Teach and test:** route listening with a map; mastery is giving a two-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs, many with -ኛ/-ተኛ (worker) or loans (doctor, driver) [I].
- **Each entry carries:** gender forms where used; the suffix is taught later in
  `derivational-suffixes-am`.
- **Teach and test:** introductions; mastery is stating one's own job.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days (ሰኞ … እሁድ/እሑድ), the 13 Ethiopian months (መስከረም … ጳጉሜ), seasons, with
  Gregorian equivalents [V-doc: map].
- **Each entry carries:** both spellings of homophone forms; the Gregorian span.
- **Teach and test:** weekday names need no conversion and come first; calendar matching for the
  months; mastery is typed recall of the weekdays and recognition of the months (date arithmetic
  is not asked here; see `ethiopian-time-and-calendar`).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** big, small, good, beautiful, many, new, old, hot, cold and their opposites
  (ትልቅ, ትንሽ, ጥሩ, ቆንጆ, ብዙ [V-doc: map]).
- **Each entry carries:** feminine and reduplicated plural forms where they exist.
- **Teach and test:** opposites pairs; mastery is two correct descriptions.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the 50 most frequent verbs, in the 3sg masculine past (ሄደ, መጣ, ሆነ) as citation
  form, with infinitive and imperative listed [V-doc: map].
- **Each entry carries:** verb type (A/B/C) once `verb-types-and-irregular-verbs-am` is met,
  irregular forms flagged.
- **Errors:** looking up the infinitive; treating the citation form as "he went" only.
- **Teach and test:** verb flashcards with person tiles; mastery is recall plus one conjugated use.

#### `script-fidel-basics` · A1 · pronunciation
- **Contrast:** the abugida idea: each character is consonant + vowel; rows by consonant, seven
  orders by vowel; left to right, spaces, no capitals [V-doc: map].
- **Scoring:** recognition only (tap the sound); no speech scoring.
- **Teach and test:** one row shown in all orders with audio; mastery is predicting the vowel of
  a new order on a known row.

#### `script-core-rows-set1` · A1 · pronunciation
- **Contrast:** the ten most frequent rows (ነ መ የ ተ ለ በ ረ ወ ሰ አ), 69.5% of letters in web
  text [V-doc: map, M], first and sixth orders first.
- **Scoring:** read-aloud transcript match on real words; recognition items.
- **Teach and test:** real words from card one; mastery is decoding ten unseen words made only of
  these rows.

#### `script-vowel-orders` · A1 · pronunciation
- **Contrast:** the order marks taught by frequency: sixth and first, then fourth, third, seventh,
  second, fifth [V-doc: map, M].
- **Scoring:** recognition (tap the syllable heard); read-aloud on words.
- **Teach and test:** mark-to-vowel matching across rows; mastery is reading all seven orders of
  a known row and one unseen row.

#### `script-sixth-order` · A1 · pronunciation
- **Contrast:** the sixth order writes a bare consonant or consonant + ɨ, and the script does not
  say which; 37.8% of letters [V-doc: map, M].
- **Scoring:** read-aloud on words with and without the vowel; the romanisation aid shows ɨ only
  where it is said.
- **Teach and test:** listen-then-read pairs; mastery is reading frequent suffix letters (ን, ት, ም)
  without adding vowels.

#### `script-core-rows-set2` · A1 · pronunciation
- **Contrast:** rows ደ ገ ከ ቸ ቀ ጠ ሀ ፈ ዘ, bringing coverage to about 94% [V-doc: map, M].
- **Scoring:** as set 1.
- **Teach and test:** mastery is decoding unseen words from sets 1 and 2.

#### `script-derived-rows` · A1 · pronunciation
- **Contrast:** rows formed from another by an added stroke (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, በ/ቨ,
  ከ/ኸ, ጠ/ጨ) [V-doc: map, I, verify against a primer].
- **Scoring:** recognition of pairs; dictation as recall.
- **Teach and test:** pair cards; mastery is telling each pair apart in words.

#### `script-remaining-rows` · A1 · pronunciation
- **Contrast:** the rows under 1% each (ኘ ጀ ሸ ጨ ቨ ፐ ጰ ዠ and the homophone rows), each with one
  frequent word or loan [V-doc: map].
- **Scoring:** recognition.
- **Teach and test:** mastery is reading one word per row.

#### `script-irregular-forms` · A1 · pronunciation
- **Contrast:** orders whose shape breaks the regular mark: the second-order ሩ and ፉ (as in the
  map), plus irregular fourth- and sixth-order shapes to be listed from a school fidel chart
  [V-doc: map, I, verify].
- **Scoring:** recognition; dictation as recall.
- **Teach and test:** learnt one by one from the most frequent; mastery is reading the listed
  forms in words. Now a prerequisite of the gate (resolver pass).

#### `script-homophone-letters` · A1 · pronunciation
- **Contrast:** ሀ ሐ ኀ ኸ (h), ሰ ሠ (s), አ ዐ (glottal stop), ጸ ፀ (s'): same sound, both spellings
  in real text (ሥራ/ስራ, ዓመት/አመት) [V-doc: map, M].
- **Scoring:** never penalised in reading or writing; folded silently by `am-fidel-v1`.
- **Teach and test:** recognition that both spellings are one word; mastery is reading both.

#### `script-labialised-forms` · A1 · pronunciation
- **Contrast:** the eighth "wa" form and the labialised k, g, q, h rows; ቋ ኳ ጓ ቷ are frequent
  [V-doc: map, M].
- **Scoring:** recognition; the sound itself is `labialised-consonants-am` (A2).
- **Teach and test:** mastery is reading frequent words with these letters.

#### `script-ejective-letters` · A1 · pronunciation
- **Contrast:** ቀ ጠ ጨ ጰ ጸ/ፀ against ከ ተ ቸ ፐ ሰ [V-doc: map].
- **Scoring:** recognition of the letter for a heard sound; production is `ejective-consonants`.
- **Teach and test:** minimal-pair letter choice; mastery is choosing the right row for heard words.

#### `script-gemination-unwritten` · A1 · pronunciation
- **Contrast:** length is not written (ገና gäna/gänna; አለ alä/allä) [V-doc: map, V card].
- **Scoring:** recognition with audio; the gemination hint stays available on tap.
- **Teach and test:** listen-and-choose meaning for homographs; mastery is using context and audio
  to pick the reading.

#### `script-confusable-letters` · A1 · pronunciation
- **Contrast:** look-alike sets (a row and its derived row, similar order marks) and sound-alike
  sets (ejective/plain) [V-doc: map].
- **Scoring:** recognition, timed.
- **Teach and test:** spaced minimal-pair drills from the learner's own confusions; mastery is
  90% on a mixed set *(judgement)*.

#### `script-punctuation` · A1 · pronunciation
- **Contrast:** ። ፣ ፤, the old word divider ፡, Latin ? for questions, :: typed for ። in chat
  [V-doc: map, M]. WAXAL transcripts use ። 88,686 times and ? 8,247 times, ፧ twice
  [V computed].
- **Scoring:** all full-stop variants accepted.
- **Teach and test:** recognition; mastery is reading sentence boundaries in a caption.

#### `script-handwriting-strokes` · A1 · pronunciation
- **Contrast:** stroke direction for base letters and regular marks; order checked loosely
  [V-doc: map].
- **Scoring:** tracing tolerance on Okiri's authored medians (no licensed dataset exists
  [V-doc: brief §E.6]).
- **Teach and test:** tracing for the 19 frequent base letters and the 100 most frequent
  characters; mastery is a legible traced set.

#### `script-keyboard-input` · A1 · pronunciation
- **Contrast:** phonetic input: consonant key then vowel key; romanised typing accepted in chat
  [V-doc: map, brief §E.4].
- **Scoring:** typed answers compared after normalisation.
- **Teach and test:** guided setup of the iOS Amharic keyboard; mastery is typing ten known words.

#### `script-reading-fluency` · A1 · pronunciation
- **Contrast:** decoding words, signs, menus and captions at speed without romanisation; the gate
  [V-doc: map].
- **Scoring:** the `gate` card of `non-latin-foundation.md` §2.4 [V-doc]: 10 **known** words read
  with the aids off, 9 of 10 right, within a time budget per script; two passes on different
  days. Only the Ethiopic time budget is a judgement here: proposed 3 seconds per word, tuned on
  learners *(judgement)*.
- **Teach and test:** prerequisites now cover every A1 reading concept, including
  `script-ejective-letters`, `script-remaining-rows`, `script-irregular-forms` and
  `script-punctuation` (resolver pass), so ejective against plain (ጠ/ተ) is proved before the
  gate; the gate's word sample includes ejective and labialised letters.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** the traditional order (ሀ ሁ ሂ …), chanting a row, spelling a name, naming the
  homophone letters by their customary names, writing foreign names in fidel [V-doc: map].
- **Scoring:** transcript match on spelled names.
- **Teach and test:** spell-your-name task; mastery is spelling one foreign name in fidel.

#### `seven-vowels-am` · A1 · pronunciation
- **Contrast:** i, ɨ, u, e, ä, o, a; ä and ɨ are the hard ones (central vowels) [V-doc: map].
- **Scoring:** transcript-only today (weak); vowel scoring needs Okiri's phoneme model.
- **Teach and test:** minimal pairs by order (first against fourth, sixth against third);
  mastery is recognition-based until phoneme scoring exists: heard-pair discrimination (choose)
  and dictation of the vowel order (recall), on two days. Spoken repeats are practice only.

#### `ejective-consonants` · A1 · pronunciation
- **Contrast:** t', ch', k', p', s' against t, ch, k, p, s [V-doc: map].
- **Scoring:** transcript catches only pairs that yield another word (ጠ/ተ pairs); full scoring
  later.
- **Teach and test:** minimal-pair families by row label (ተ/ጠ, ከ/ቀ, ቸ/ጨ); mastery is heard-pair
  discrimination and dictation of the right row, on two days; a transcribed spoken pair is
  practice until phoneme scoring exists.

#### `gemination-contrast` · A1 · pronunciation
- **Contrast:** single against double consonant changes the word (አለ alä/allä) [V-doc: map].
- **Scoring:** no recogniser outputs gemination (§3), so a spoken repeat cannot be scored today.
- **Teach and test:** pairs from the gemination lexicons; mastery is recognition-based until
  phoneme scoring exists: heard-pair discrimination on three pairs and choosing the meaning from
  audio, on two days. Repeats are practice only.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** statement against yes/no question by final melody [V-doc: map, contour (verify)].
- **Scoring:** not scored by transcript; recognition items only until prosody scoring exists.
- **Teach and test:** paired with `yes-no-questions-and-tags-am`; mastery is recognising question
  melody in four of five clips.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings: name (ስሜ frame), origin, job, family, and the questions asked
  back.
- **Frame by label:** possessive suffix + name + copula; origin with ከ- … ነኝ; job with the copula.
  Prerequisites now include `possessive-suffixes` and `prepositions-and-postpositions-am`
  (resolver pass), so the ስሜ and ከ- frames are taught, not only chunked.
- **Register boundary:** polite you to elders and officials; familiar to peers.
- **Teach and test:** role play with gendered addressees; mastery is a four-part typed
  introduction (feed) or the same in a Talk scene.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, sport preferences.
- **Frame by label:** the verb for liking (ወደደ) in the present, its negative; ደስ አለ with an
  object suffix for "please, enjoy" [I] (verify which is more natural for likes).
- **Teach and test:** preference surveys; mastery is two likes and one dislike.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** prices, bargaining politely, paying cash or by phone.
- **Frame by label:** ስንት / ዋጋ question frames, the polite imperative, numbers in birr.
- **Register boundary:** bargaining is expected in markets, not in supermarkets [I].
- **Teach and test:** market role play with audio prices; mastery is completing a purchase.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post or comment on what you did or liked.
- **Frame by label:** past verb + object; fidel or romanised Amharic.
- **Teach and test:** comment-writing task on a feed clip; mastery is one accepted post.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price, place or name from a sign or a person (mediation).
- **Frame by label:** the fact + the clock time read where needed.
- **Teach and test:** read a sign, tell a friend in English or Amharic; mastery is a correct typed
  relay with an Ethiopian clock time read correctly (no date conversion at A1).

#### `greetings-politeness` · A1 · register
- **Situation:** hello, time-of-day greetings by gender and number of the person greeted, how are
  you and its answers, thanks, goodbye (ሰላም, ጤና ይስጥልኝ, እንደምን, ደህና + copula 1sg,
  አመሰግናለሁ [V-doc: map]). The "and you?" reply uses the -ስ clitic, taught here as a chunk
  before `topic-and-discourse-clitics-am` (B1).
- **Register boundary:** ሰላም everywhere; ጤና ይስጥልኝ more formal [I]; greetings are long and
  repeated with elders.
- **Typical errors:** gendered greeting forms misapplied; cutting the exchange short.
- **Teach and test:** greeting sequences by addressee; recall by typed reply to a recorded
  greeting; mastery is a full exchange with an elder (**Talk scene**), after typed recall on two
  days.

#### `polite-you-ersso` · A1 · register
- **Situation:** strangers, elders, officials: እርስዎ with **3rd-person-plural verb agreement**
  (the ይሄዳሉ and ሄዱ types; polite command ይሂዱ), the polite copula ነዎት and the possessive -ዎ
  (እባክዎ) [V-doc: map; agreement I, Leslau 2000].
- **Register boundary:** default with strangers; familiar forms with peers and children.
- **Typical errors:** fr, hi (and en learners taught "you plural = polite"): 2nd-person-plural
  forms (-ኣችሁ, ናችሁ) with እርስዎ, because vous and आप are 2pl in form; en learners forget it.
- **Teach and test:** addressee-switch drills; recognition and typed recall of the polite verb
  and copula; mastery evidence is typed polite forms in two items on two days, then polite forms
  throughout a short role play (**Talk scene**).

#### `titles-and-address-terms` · A1 · register
- **Situation:** አቶ, ወይዘሮ, ወይዘሪት before the first name; kin-style terms for older strangers
  (ጋሼ, እትዬ) [V-doc: map, I].
- **Register boundary:** titles with the first name, never the father's name alone [I].
- **Teach and test:** name-card tasks; mastery is addressing three people correctly.

#### `religious-everyday-formulas` · A1 · register
- **Situation:** thanks-to-God answers in greetings: the Christian እግዚአብሔር ይመስገን, the short
  faith-neutral ተመስገን, and the Muslim Arabic-origin formula (al-hamdu lillah type, written in
  fidel; spelling to verify) [V-doc: map; I].
- **Register boundary:** recognised and used naturally, never required; Okiri never asks the
  learner's faith.
- **Teach and test:** **recognition only** (on the map's list since the resolver pass): recognition
  in greeting audio on two days; no recall or production is asked.

### A2

#### `present-perfect-al` · A2 · grammar
- **Form:** converb + -ኣል / person endings (ሄዷል) [V-doc: map, M-att].
- **Meaning and use:** what has happened and still matters; the default past of news
  (ገልጿል, አስታውቋል, ተናግረዋል) and common in speech.
- **Typical errors:** en, fr, es: using it only for "have done", missing its narrative use in news;
  building it from the past stem instead of the converb.
- **Teach and test:** after `converb-chains`; news-headline recognition first, then production in
  "what has happened" tasks; mastery is a produced perfect for 1sg and 3sg.

#### `converb-chains` · A2 · grammar
- **Form:** the converb (gerund) with person endings (ሄዶ, ሄዳ, ሄጄ…), chained before one finite
  verb [V-doc: map].
- **Meaning and use:** "did X and then Y", manner and sequence; the main way clauses are linked in
  narrative [I].
- **Typical errors:** all: putting a finite verb in every clause with እና; wrong person on the
  converb.
- **Teach and test:** story-sequence pictures; test by turning two clauses into a chain; mastery is
  a three-step chain.

#### `present-progressive-eye` · A2 · grammar
- **Form:** እየ- + imperfective + ነው (and person forms of the copula), as a label [V-doc: map].
- **Meaning and use:** happening now; with ነበር for past progressive.
- **Typical errors:** using it for habits; dropping the copula.
- **Teach and test:** "what is X doing" picture tasks; mastery is contrasting habit and now in
  typed answers.

#### `past-copula-neber` · A2 · grammar *(re-described 9 Dec 2026, twice)*
- **Form:** ነበር / ነበረ as past of ነው and አለ; after the imperfective for past habit and past
  progressive; after the converb for the past perfect (converb + ነበር); **ሆነ** for the copula's
  missing forms: the future ይሆናል (will be), the infinitive መሆን, become (ሆነ, ሆኗል) [V-doc:
  map; perfect and ሆነ I].
- **Meaning and use:** "was", "used to", "was doing", "had done", "will be", "to be", "became";
  ነበር is frequent (FW2 4,123) [V computed].
- **Typical errors:** as copula or existential ነበር inflects for person (ነበርኩ, ነበረች…); as an
  auxiliary after the imperfective or converb it is normally invariant 3sg ነበር [I]: learners
  mix the two uses. Learners also try to put ነው in the future or the infinitive.
- **Teach and test:** then-and-now tasks; "will be" and "want to be" cards with ይሆናል and መሆን;
  mastery is one typed past habit, one past perfect and one ይሆናል "will be".

#### `object-suffixes-on-verbs` · A2 · grammar
- **Form:** object pronouns as verb suffixes (-ኝ, -ህ, -ሽ, -ው, -(ኣ)ት (her, -at), -ን…),
  gender-marked for you, him, her [I].
- **Meaning and use:** "he saw me", "I told her"; definite objects are often doubled by the
  suffix [I].
- **Typical errors:** separate object pronouns (en, fr partly); gender of "you"; suffix order with
  subject endings.
- **Teach and test:** who-did-what-to-whom pictures; mastery is two correct typed object
  suffixes.

#### `prepositional-suffixes-l-b` · A2 · grammar
- **Form:** -ል- (for, to the benefit of) and -ብ- (against, to the loss of) + person on the verb
  [V-doc: map].
- **Meaning and use:** requests (do it for me), complaints (it broke on me), obligation (አለብኝ).
- **Typical errors:** using ለ- + pronoun instead; confusing benefit and loss.
- **Teach and test:** request and complaint frames by label; mastery is one of each.

#### `relative-clauses-ye-yemi` · A2 · grammar
- **Form:** የ- + perfective (past relative), የሚ- + imperfective (non-past relative), before the
  noun, often with the definite suffix; negatives ያል- / የማይ- [V-doc: map; negatives I].
- **Meaning and use:** Amharic's way to say "the one who…" and many English adjectives and
  participles; very frequent (የሚል, የተለያዩ in the top lists) [V computed].
- **Typical errors:** en, es, fr, pt-BR: relative after the noun; zh-Hans: positive transfer.
- **Teach and test:** "the person who…" picture choices; mastery is a produced relative of each
  tense.

#### `when-clauses-si-s` · A2 · grammar
- **Form:** ሲ- / ስ- (by person) on the imperfective [V-doc: map].
- **Meaning and use:** when or while; also in the news linker ሲሆን (B2).
- **Typical errors:** using a separate "when" word; wrong person prefix.
- **Teach and test:** routine descriptions; mastery is one when-clause per person tested.

#### `conditional-ke` · A2 · grammar *(re-described 9 Dec 2026)*
- **Form:** ከ- on the perfective (ከሄደ) [V-doc: map].
- **Meaning and use:** "if/once", for a condition seen as realised or about to be; the narrower
  pattern. The ordinary "if" for real and unreal conditions is ቢ- + imperfective
  (`hypothetical-conditional-bi`, now also A2) [I, Leslau 1995/2000; verify].
- **Typical errors:** using the imperfective after ከ- (en, es, fr); treating ከ- as the only "if"
  and then mis-parsing ቢ- conditionals.
- **Teach and test:** if-then plan cards, contrasted with ቢ-; mastery is a typed ከ- condition.

#### `hypothetical-conditional-bi` · A2 · grammar *(re-levelled B1 → A2 and re-described, 9 Dec 2026)*
- **Form:** ቢ- (with he), ብ- (with I), ብት-, ብን- … on the imperfective (ቢሄድ, ብሄድ types)
  [V-doc: map; ብሄድ zero in both samples; analysis I, verify]; with -ም for "even if".
- **Meaning and use:** the general conditional, for real and hypothetical "if"; the most frequent
  "if" in speech [I]. The past counterfactual (ቢ- … ኖሮ, main clause ነበር) is B2
  (`counterfactual-past-am`).
- **Typical errors:** avoiding ቢ- in everyday real conditions because it was taught as "unreal";
  using ከ- everywhere; es, fr, pt-BR look for a separate mood.
- **Teach and test:** recognise ቢ- in plans and offers, then produce it; mastery is one typed real
  and one typed hypothetical ቢ- condition.

#### `purpose-endi` · A2 · grammar
- **Form:** እንዲ- + imperfective (እንዲሄድ) [V-doc: map].
- **Meaning and use:** purpose, and wanting someone else to do something (want + እንዲ- clause).
- **Typical errors:** es, fr, pt-BR: positive transfer of the subjunctive idea; en: infinitive
  with a different subject.
- **Teach and test:** "I want you to…" tasks; mastery is a correct different-subject want.

#### `obligation-allebet` · A2 · grammar *(re-described 9 Dec 2026)*
- **Form:** infinitive + አለ + -ብ- + person (አለብኝ); need: ያስፈልጋል with an object suffix
  (ያስፈልገኛል type) [V-doc: map; V computed: FW2 ያስፈልጋል 342]. `prepositional-suffixes-l-b` is
  now a prerequisite (resolver pass), so the -ብ- suffix is taught first.
- **Meaning and use:** must, have to; need (a thing or an action).
- **Typical errors:** a separate "must" verb; agreement with the subject instead of the suffix.
- **Teach and test:** duty lists and shopping needs; mastery is one typed must and one need.

#### `intention-li-new` · A2 · grammar
- **Form:** ሊ- + imperfective + ነው (and person forms) [V-doc: map].
- **Meaning and use:** about to, intend to; with ነበር for "was about to".
- **Typical errors:** using it as a plain future.
- **Teach and test:** plans tasks; mastery is a produced intention.

#### `jussive-lets` · A2 · grammar
- **Form:** jussive forms: ል- (let me), እን- (let's), ይ- (let him, may he) [V-doc: map].
- **Meaning and use:** suggestions, permission requests, wishes and blessings.
- **Typical errors:** using the imperfective for "let's"; missing the 1sg ል- prefix.
- **Teach and test:** suggestion and permission frames; mastery is one let's and one let me.

#### `comparison-am` · A2 · grammar *(re-described 9 Dec 2026)*
- **Form:** ከ- (than) + adjective, or ይበልጣል (exceeds); superlative from ከሁሉ; equality with
  እንደ … and እኩል [V-doc: map; V computed: FW2 እኩል 197, እንደ 4,329].
- **Meaning and use:** comparing prices, places, people.
- **Typical errors:** looking for "more"; misplacing ከ- on the wrong noun.
- **Teach and test:** compare-two-items tasks; mastery is one comparative, one superlative and one
  equality.

#### `experiencer-verbs` · A2 · grammar
- **Form:** state verb + object suffix for the experiencer (hunger, thirst, tiredness) [V-doc: map;
  the example forms are (verify), zero in both samples today].
- **Meaning and use:** "I am hungry" as "hunger has taken me"; feelings vocabulary builds on it.
- **Typical errors:** en, fr, es: adjective + copula; hi: positive transfer (मुझे).
- **Teach and test:** chunk the three most frequent states first; mastery is stating two states.

#### `compound-verbs-ale` · A2 · grammar
- **Form:** a fixed word + አለ (say) or አደረገ (do) as one verb (ዝም + አለ, be quiet) [V-doc: map;
  ዝም 122 in FW2, V computed].
- **Meaning and use:** very frequent in speech; ideophones (C1) use the same frame.
- **Typical errors:** reading አለ as "said" or "there is".
- **Teach and test:** learn as lexical chunks; mastery is three compounds used in typed answers.

#### `reflexive-ras` · A2 · grammar
- **Form:** ራስ + possessive suffix (ራሴ, ራሱ, ራሷ…) [V-doc: map].
- **Meaning and use:** reflexive, emphatic "myself", "by myself".
- **Typical errors:** using the passive ተ- stem for every reflexive (both exist).
- **Teach and test:** mastery is one reflexive and one emphatic use.

#### `because-sile` · A2 · grammar
- **Form:** ስለ- + verb (because), ስለዚህ (so), ምክንያቱም (because, clause-initial) [V-doc: map;
  ምክንያቱም 657 in FW2, V computed].
- **Meaning and use:** reasons and results.
- **Typical errors:** only using ምክንያቱም (accepted, less native in some frames [I]).
- **Teach and test:** reason-giving tasks; mastery is both patterns.

#### `indefinite-and-negative-pronouns-am` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** ማንም, ምንም, የትም + negative verb (nobody, nothing, nowhere); ሁሉ, ሁሉም (all,
  everyone), አንዳንድ (some), ሌላ (other), somebody/something with አንድ [V computed: FW2 ማንም 210,
  ምንም 1,597, ሁሉም 1,120, አንዳንድ 1,040, ሌላ 893; የትም I].
- **Meaning and use:** the negative verb is required with ማንም/ምንም; ምንም also means "any" and
  appears in ምንም እንኳን (B1) [I].
- **Typical errors:** en: a positive verb with "nothing"; es, fr, pt-BR: positive transfer of
  double negation.
- **Teach and test:** contrast cards with and without negation; mastery is one negative-pronoun
  answer and one quantifier.

#### `time-duration-frequency-am` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** ለ- + duration, ያህል (about, for), ከ- … ጀምሮ (since), ከ- … በፊት (ago, before),
  በየ- distributive (በየቀኑ, በየዓመቱ), ሁልጊዜ (always), አንዳንድ ጊዜ (sometimes) [V computed: FW2
  ጀምሮ 1,086, ያህል 960, በየቀኑ 179, ሁልጊዜ 199].
- **Meaning and use:** how long, how often, since when; with Ethiopian dates and years.
- **Typical errors:** en, fr: a preposition for "for" instead of ለ-; "since" built with ከ- alone.
- **Teach and test:** routine and biography tasks; mastery is one duration, one since and one
  frequency.

#### `verb-types-and-irregular-verbs-am` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** type A, B (middle consonant doubled in all forms) and C (long a) triradicals; verbs
  with guttural or weak consonants; four-consonant verbs; irregulars (አለ, መጣ, ሄደ in the
  imperative, ሰጠ) [I; type labels after Leslau, verify].
- **Meaning and use:** makes the paradigms predictable; dictionaries list the 3sg past.
- **Typical errors:** applying type A patterns to every verb; regularising መጣ.
- **Teach and test:** principal-parts cards (past, imperfective, jussive, converb, infinitive) for
  the 30 most frequent verbs; mastery is predicting one form of an unseen type-A verb.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** birr, change, discount, mobile money and cards (ብር, ዋጋ, ቅናሽ, ካርድ [V-doc: map]).
- **Each entry carries:** audio of prices at speed; loan spelling variants.
- **Teach and test:** market and phone-payment tasks; mastery is a purchase with change.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** minibus, bus, bajaj, ride-hailing, long-distance bus, airport (አውቶቡስ, ታክሲ, ባጃጅ
  [V-doc: map]).
- **Each entry carries:** photos; the conductor's calls are recognition only.
- **Teach and test:** route and fare tasks; mastery is asking for a route and fare.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, clinic, pharmacy, medicine (ጤና, ሐኪም [V-doc: map]).
- **Each entry carries:** homophone spellings (ሐኪም/ሀኪም).
- **Teach and test:** symptom reports with `experiencer-verbs`; mastery is describing a symptom.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** getting up, work, meals, coffee time, evening (ጠዋት, ማታ, ምሽት [V-doc: map]).
- **Teach and test:** routine narration with converbs; mastery is a five-step day.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** running, football (ኳስ 729 in FW2 [V computed]), music, films, social media.
- **Teach and test:** preference and weekend tasks; mastery is describing a hobby.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character (ቆንጆ, ጎበዝ [V-doc: map]).
- **Each entry carries:** gender forms.
- **Teach and test:** describe-a-person tasks; mastery is three traits, correctly agreed.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** happy, sad, tired, worried, angry; many said with `experiencer-verbs` or ደስ አለ.
- **Teach and test:** emoji-to-word tasks; mastery is two feelings in context.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** highlands, rivers, livestock, wildlife (ዶሮ [V-doc: map]).
- **Teach and test:** picture recognition; mastery is recall of ten items.

#### `ordinal-numbers-am` · A2 · vocabulary
- **Scope:** -ኛ ordinals (አንደኛ, ሁለተኛ [V-doc: map]) for floors, grades, dates.
- **Teach and test:** ranking tasks; mastery is two ordinals in context.

#### `loanword-layers-am` · A2 · vocabulary
- **Scope:** English and Italian loans and their fidel spellings (ቪዲዮ, ሆቴል, ኢንተርኔት, ሞባይል
  [V-doc: map]).
- **Each entry carries:** the source language; variant spellings accepted.
- **Teach and test:** read-the-loan tasks; mastery is reading and typing five loans.

#### `script-ethiopic-numerals` · A2 · pronunciation
- **Contrast:** Ethiopic number signs (፩ ፪ ፲ ፻ ፼), multiplicative-additive: ፻ (100) and ፼
  (10,000) are multiplied by the sign before them, so a year reads as 20 × 100 + 19; no zero
  [V-doc: map; system I].
- **Scoring:** recognition only.
- **Teach and test:** dates and chapter numbers; mastery is reading a year in Ethiopic numerals
  (choose the Western year) on two days.

#### `script-rare-letters` · A2 · pronunciation
- **Contrast:** rows below 0.1% and letters for other Ethiopian languages [V-doc: map].
- **Scoring:** recognition only.
- **Teach and test:** met when they occur; mastery is not required for progress.

#### `palatalisation-alternations` · A2 · pronunciation
- **Contrast:** dental to palatal in feminine and other forms (ሂድ/ሂጂ) [V-doc: map].
- **Scoring:** the transcript catches the wrong form as a grammar error.
- **Teach and test:** masculine/feminine imperative pairs; mastery is correct feminine forms of
  three verbs.

#### `word-stress-and-rhythm-am` · A2 · pronunciation
- **Contrast:** weak stress, gemination-driven rhythm, phrase-final melody [V-doc: map, verify].
- **Scoring:** not scored today.
- **Teach and test:** shadowing; no mastery gate *(judgement)*.

#### `connected-speech-am` · A2 · pronunciation
- **Contrast:** dropped central vowels, merged suffixes, reduced frequent words [V-doc: map].
- **Scoring:** listening recognition.
- **Teach and test:** slow-then-normal clip pairs; mastery is transcribing a short normal-speed
  phrase.

#### `labialised-consonants-am` · A2 · pronunciation *(added 9 Dec 2026)*
- **Contrast:** kʷ, gʷ, k'ʷ, hʷ and consonant + wa against consonant + o/u (ቋንቋ, ጓደኛ, ኳስ,
  ኋላ) [V computed: FW2 276, 93, 729, 174].
- **Scoring:** transcript only where a different word results; otherwise later.
- **Teach and test:** listen-and-choose between rounded and plain; mastery is heard-pair
  discrimination and dictation on two days; spoken repeats are practice until phoneme scoring
  exists.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking ideas: ግን, ወይም, ደግሞ [V-doc: map], then, also.
- **Frame by label:** clause + connector; ደግሞ is very frequent in both samples (FW2 2,576)
  [V computed].
- **Teach and test:** joining tasks; mastery is three connectors in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining politely, fixing a time saying which clock.
- **Frame by label:** jussive let's; polite decline with a reason.
- **Register boundary:** insisting and refusing several times is polite in hospitality [I].
- **Teach and test:** message exchange; mastery is fixing a time with the clock named and one full
  date converted between the Ethiopian and Gregorian calendars (moved here from
  `ethiopian-time-and-calendar`, resolver pass).

#### `online-transactions` · A2 · phrasing
- **Situation:** ordering, paying by phone, messaging a seller.
- **Teach and test:** chat role play; mastery is completing an order.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the main point of a short message or announcement.
- **Frame by label:** converb chain + reporting verb.
- **Teach and test:** listen-and-relay; mastery is a correct main point.

#### `group-task-language` · A2 · phrasing
- **Situation:** suggesting, asking opinions, assigning roles.
- **Frame by label:** jussive, question words, polite you.
- **Teach and test:** group-chat tasks; mastery is one suggestion and one assignment.

#### `polite-requests` · A2 · register
- **Situation:** please by addressee (እባክህ, እባክሽ, እባክዎ) and requests with the for-me suffix
  [V-doc: map].
- **Register boundary:** polite form to strangers; softeners with the jussive.
- **Teach and test:** request role plays; mastery is a polite request with -ል-.

#### `informal-messages` · A2 · register
- **Situation:** chat in fidel or romanised Amharic, casual punctuation (::) and spellings.
- **Register boundary:** never graded down for casual spelling in chat tasks.
- **Teach and test:** reply-to-a-friend tasks; mastery is an accepted chat reply.

#### `honorific-third-person` · A2 · register
- **Situation:** እሳቸው and plural agreement for respected people, heard in news (ተናግረዋል)
  [V-doc: map].
- **Register boundary:** for elders, officials, and polite reference to parents [I].
- **Teach and test:** news recognition, then talking about a teacher; mastery is consistent
  honorific agreement.

#### `amharic-english-mixing` · A2 · register
- **Situation:** urban and diaspora mixing (ኦኬ [V-doc: map]).
- **Register boundary:** accepted in speaking and chat, never required; flagged in formal items
  from B1.
- **Teach and test:** recognition in vlogs (which English insertions natives use); recall is
  typing the Amharic frame around a given English word (the English is never required); mastery
  is both on two days.

#### `occasion-formulas-am` · A2 · register *(added 9 Dec 2026)*
- **Situation:** holiday and new-year wishes (እንኳን አደረሳችሁ / አደረሰን), congratulations
  (እንኳን ደስ አለህ / አለሽ / አላችሁ), get well, condolence [V computed: FW2 እንኳን 1,066,
  አደረሳችሁ 21, ደስ 222; condolence formulas I, verify].
- **Frame by label:** fixed formula + gender and number ending for the addressee.
- **Register boundary:** used across faiths for national and religious holidays; Okiri offers the
  wish for every faith's holidays evenly.
- **Teach and test:** holiday-card and comment tasks; mastery is the right formula with the right
  ending.

### B1

#### `concessive-bihonim` · B1 · grammar
- **Form:** ቢሆንም (however, although), ምንም እንኳን + ቢ- verb (even though) [V-doc: map,
  M-att].
- **Meaning and use:** concession in speech and writing.
- **Typical errors:** omitting ቢ- on the verb after ምንም እንኳን.
- **Teach and test:** contrast tasks; mastery is both patterns.

#### `passive-te` · B1 · grammar
- **Form:** ተ- stem (ተሰበረ), with passive, reflexive and middle readings [V-doc: map].
- **Meaning and use:** frequent in news (ተብሏል 301 in FW2 [V computed]); agentless reports.
- **Typical errors:** adding an agent phrase where Amharic avoids it; confusing ተ- with the
  reciprocal.
- **Teach and test:** news-headline recognition, then active-to-passive with known verbs; mastery
  is one produced passive.

#### `causative-a-as` · B1 · grammar
- **Form:** አ- and አስ- stems (አሳየ, show) [V-doc: map].
- **Meaning and use:** make someone do, cause, let; many causatives are lexicalised.
- **Typical errors:** a separate "make" verb.
- **Teach and test:** pairs (see / show, eat / feed); mastery is two causatives used.

#### `reported-speech-ale` · B1 · grammar
- **Form:** direct quote + አለ (said) with person; ብሎ, ብለዋል, ሲል as reporting forms [V-doc: map;
  V computed: FW2 ብለዋል 1,169, ሲል 787].
- **Meaning and use:** the normal way to report speech; the quote keeps its own persons.
- **Typical errors:** en, fr, es: shifting persons and tenses as in indirect speech.
- **Teach and test:** relay tasks; mastery is reporting two utterances with the right persons.

#### `verbal-nouns-am` · B1 · grammar
- **Form:** patterns for the act, doer, place, instrument from a verb root [V-doc: map, I].
- **Meaning and use:** reading news and forms; recognition first.
- **Typical errors:** guessing patterns from English suffixes.
- **Teach and test:** root-family cards; mastery is recognising five and producing two.

#### `relative-as-noun-and-cleft` · B1 · grammar
- **Form:** relative + definite suffix as a noun (the one who went); cleft with ነው [V-doc: map].
- **Meaning and use:** focus on one part (it was X who…), very frequent in speech [I].
- **Typical errors:** stress-only focus (en).
- **Teach and test:** question-answer pairs with focus; mastery is one cleft produced.

#### `temporal-clauses-after-before` · B1 · grammar
- **Form:** ከ- … በኋላ, ከ- … በፊት, እስከ- … ድረስ around a verb [V-doc: map].
- **Meaning and use:** after, before, until.
- **Typical errors:** missing the prefix half of the frame.
- **Teach and test:** sequencing tasks; mastery is all three frames.

#### `without-sa-m` · B1 · grammar *(re-described 9 Dec 2026)*
- **Form:** ሳ- + the negative imperfective stem (sa- + ይ-/ት-/ል-…: ሳይሄድ, ሳይበላ, ሳይመጣ types),
  **with no final -ም** [V-doc: map, verify; ሳይሄድ 1 in FW2; analysis I, Leslau 1995]. The id
  keeps "-m" for permanence only.
- **Meaning and use:** without doing; before doing (before it gets dark).
- **Typical errors:** adding -ም by analogy with `negation-al-m`; a separate "without" word plus
  infinitive.
- **Teach and test:** contrast with the plain negative; mastery is one typed ሳ- form in each
  meaning.

#### `complement-clauses-ende` · B1 · grammar *(re-described 9 Dec 2026)*
- **Form:** እንደ- + verb after know, hear, say, think; question word + እንደ- verb for indirect
  questions; እንደሆነ for "that it is" and "whether" [V-doc: map; V computed: FW2 እንደሆነ 1,198].
- **Meaning and use:** reported facts, beliefs, indirect questions (I don't know where…).
- **Typical errors:** en, fr: a separate "that" word in the clause-initial slot; keeping a direct
  question form.
- **Teach and test:** know/think tasks and "ask where" tasks; mastery is one complement and one
  indirect question.

#### `reciprocal-stems` · B1 · grammar
- **Form:** ተ- + long a stem (ተ-C-a-C-C pattern) [V-doc: map, I].
- **Meaning and use:** each other (meet, help each other); also እርስ በርስ (FW2 እርስ 214)
  [V computed].
- **Teach and test:** recognition first; mastery is two reciprocals.

#### `possibility-yichalal` · B1 · grammar
- **Form:** ሊ- + ሆነ + ቻለ (may, might), ይሆናል (probably), ይመስለኛል (I think), as labels and single
  words [V-doc: map; ይመስለኛል FW2 126].
- **Meaning and use:** may, might, probably, I think. ይሆናል also has the plain future reading
  "will be" (`past-copula-neber`); context separates them.
- **Typical errors:** using ይችላል only as "can"; reading every ይሆናል as "probably".
- **Teach and test:** guessing tasks; mastery is two degrees of certainty in typed answers.

#### `aspectual-auxiliaries-am` · B1 · grammar *(added and corrected 9 Dec 2026)*
- **Form:** experiential converb + ዐወቀ (the ያውቃል type: has ever done); inferential/mirative
  converb + ኖረ (ኖሯል: it turns out, apparently), recognition first; inceptive infinitive + ጀመረ;
  completive converb + ጨረሰ; durative እየ- + imperfective + ቆየ (also converb + ቆየ, did X for a
  while); ገና + negative (not yet) [V computed: FW2 ቆይቷል 151, ኖሯል 30, ጀመረ 124, ገና 336;
  analysis I, verify].
- **Meaning and use:** duration, experience, inference, phase. The converb + ኖረ inferential is an
  evidential strategy (§1 G23).
- **Typical errors:** reading converb + ኖረ as "have ever"; en: "have been doing" built with the
  progressive; ገና read as "Christmas" (gemination homograph).
- **Teach and test:** experience and progress questions; inferential ኖሯል in listening first;
  mastery is one typed experiential (ያውቃል type), one "not yet" and recognition of the
  inferential.

#### `topic-and-discourse-clitics-am` · B1 · grammar *(added 9 Dec 2026)*
- **Form:** -ም (also, even), -ስ (as for, what about), -ማ (contrastive emphasis), እኮ (but really),
  እንጂ (not X but Y), reportative አሉ [V computed: FW2 እንጂ 987, እኮ 137, አሉ 840 (also the plural
  existential); -ስ, -ማ I].
- **Meaning and use:** topic shift and emphasis without changing word order; አሉ marks hearsay.
  The -ስ "and you?" of the A1 greetings was learnt there as a chunk.
- **Typical errors:** confusing "also" -ም with the negative -ም; reading አሉ only as "there are".
- **Teach and test:** listen for the clitic and choose the nuance (recognition); typed recall of
  the clitic in a gap; mastery adds one typed -ስ question *(judgement)*.

#### `derivational-suffixes-am` · B1 · grammar *(added 9 Dec 2026)*
- **Form:** -ነት (abstract noun), -ኛ / -ተኛ (person, job, language), -ዊ / -ዊት (adjective of kind
  and origin) [V computed: FW2 ነፃነት 355, ሰራተኛ 142, ባህላዊ 201, ኢትዮጵያዊ 229].
- **Meaning and use:** reading news and forms; recognising families of known stems.
- **Typical errors:** applying -ዊ to every noun; gender of -ዊ/-ዊት.
- **Teach and test:** recognition first, then production on known stems; mastery is three new
  words formed correctly.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, school, university, exams, salary (ሥራ/ስራ, ትምህርት [V-doc: map]).
- **Each entry carries:** homophone variants; the Ethiopian school-year months.
- **Teach and test:** CV and timetable tasks; mastery is describing one's work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, apps, Telegram, TikTok, mostly English loans (ስልክ, ቴሌግራም, ፌስቡክ [V-doc: map]).
- **Teach and test:** settings and messaging tasks; mastery is explaining a phone problem.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, condominium, neighbours, utilities, water and power cuts.
- **Teach and test:** rental listing reading; mastery is asking three questions about a flat.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** forms, ID (kebele), banks, offices, appointments.
- **Teach and test:** form-filling tasks; mastery is completing a form.

#### `false-friends` · B1 · vocabulary
- **Scope:** loans whose meaning shifted, keyed by native language; built from Okiri's own glosses.
- **Teach and test:** recognition with explanation; mastery is avoiding two traps in production.

#### `holidays-and-religious-life-vocab` · B1 · vocabulary
- **Scope:** Meskel, Timket, Genna, Fasika, Eid, Ramadan, fasting seasons, the coffee ceremony
  (መስቀል, ጥምቀት, ገና, ፋሲካ, ረመዳን [V-doc: map]); Orthodox, Muslim and Protestant life described
  evenly.
- **Teach and test:** calendar and culture cards; mastery is describing one holiday.

#### `focus-and-sentence-stress-am` · B1 · pronunciation
- **Contrast:** emphasis, list intonation, unfinished sentences [V-doc: map, verify].
- **Scoring:** not scored today.
- **Teach and test:** shadowing and listening; no gate.

#### `ejectives-in-connected-speech` · B1 · pronunciation
- **Contrast:** keeping ejectives and geminates distinct at speed [V-doc: map].
- **Scoring:** recognition and dictation; spoken output is practice until phoneme scoring exists.
- **Teach and test:** song and talk-show clips; mastery is picking the right word in four of five
  clips and dictating two, on two days.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** small words of talk (እኮ, ታዲያ, ማለት, እንዴ, ኧረ [V-doc: map]).
- **Frame by label:** sentence-initial or final filler.
- **Teach and test:** filler-spotting in clips; mastery is natural use of two.

#### `idioms` · B1 · phrasing
- **Situation:** frequent idioms attested in Okiri's captions only (map attestation rule).
- **Teach and test:** meaning-choice items (recognition); recall is typing the missing word of an
  attested idiom; mastery is ten idioms recognised and five recalled, on two days.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** first, then, after that, in the end with converb chains.
- **Teach and test:** picture-story telling; mastery is a five-step story.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** I think, in my view, I agree or not (ይመስለኛል [V-doc: map]).
- **Teach and test:** opinion prompts; mastery is an opinion with a reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** because, so, that is why (ስለዚህ, ምክንያት [V-doc: map]).
- **Teach and test:** cause-effect tasks; mastery is a two-link chain.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** explaining a problem politely with the against-me suffix (ችግር [V-doc: map]).
- **Register boundary:** polite you and softeners with officials.
- **Teach and test:** complaint role play; mastery is a polite complaint.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** hoping, planning, wanting to become.
- **Frame by label:** ሊ- intention, እንዲ- purpose, infinitive መሆን + ፈለገ for wanting to become
  (`past-copula-neber`).
- **Teach and test:** future-self tasks; mastery is three typed plans, one with "become".

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** YouTube, Telegram, TikTok comments in fidel and romanised Amharic.
- **Teach and test:** comment-reply tasks; mastery is an accepted reply.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** main points of a short article or clip.
- **Frame by label:** reporting verbs and converb chains.
- **Teach and test:** typed summary of a 100–150-word text in at most 40 words. Observable
  criteria: names the two or three key points listed by the item author, uses one reporting
  verb with አለ or a converb chain, copies no clause of more than four words from the source.
  Graded by the frontier model with a second-model cross-check; feed path: choose the best
  summary (recognition) plus the typed version.

#### `checking-understanding` · B1 · phrasing
- **Situation:** do you mean, did I understand right, say it again.
- **Teach and test:** clarification role plays; mastery is two strategies used.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between family members or in a shop.
- **Teach and test:** three-party relay; mastery is a correct relay with persons kept.

#### `formal-register` · B1 · register
- **Situation:** official letters, speeches, news: polite pronouns, Ge'ez-derived vocabulary,
  written conventions.
- **Register boundary:** no English mixing; no spoken demonstratives.
- **Teach and test:** register sorting; mastery is a short formal message.

#### `written-vs-spoken-amharic` · B1 · register
- **Situation:** forms that differ between writing and speech (ይህ/ይሄ), news against chat spelling
  [V-doc: map].
- **Register boundary:** both accepted; Okiri marks which is which.
- **Teach and test:** convert spoken to written; mastery is a correct conversion.

### B2

#### `headline-news-style-am` · B2 · grammar
- **Form:** present perfect reporting verbs (ገልጿል, አስታውቋል), honorific plural for officials
  (ተናግረዋል, ብለዋል), the passive (ተብሏል), the linker ሲሆን, nominalised መሆኑን [V-doc: map;
  V computed: FW2 ሲሆን 2,616, መሆኑን 2,192, ብለዋል 1,169].
- **Meaning and use:** the grammar of EBC, Fana, BBC, VOA and DW Amharic bulletins and articles.
- **Typical errors:** reading ሲሆን as "when" only (it also joins clauses as "and, while");
  honorific plural read as real plural.
- **Teach and test:** headline and lead-paragraph decoding; mastery is a correct summary of a news
  item and one written news-style sentence frame filled.

#### `frequentative-stems` · B2 · grammar
- **Form:** reduplicated stems for repeated, scattered or slight action (ሰባበረ type) [V-doc: map,
  verify; zero in FW2 today].
- **Meaning and use:** lively narration.
- **Typical errors:** reading as typos.
- **Teach and test:** **recognition only** (added to the map's list in the resolver pass, FE-21
  exemption needed): pairs of base and frequentative; mastery is recognising five, on two days.

#### `relatives-with-prepositions-am` · B2 · grammar
- **Form:** relative with a resumptive suffix on the verb for place, instrument, beneficiary
  (the house I live in) [V-doc: map].
- **Meaning and use:** written and careful speech.
- **Typical errors:** omitting the resumptive; preposition left stranded (en).
- **Teach and test:** sentence-combining with labels; mastery is two produced.

#### `counterfactual-past-am` · B2 · grammar *(re-described 9 Dec 2026)*
- **Form:** if-clause ቢ- + imperfective + ኖሮ; main clause verb + ነበር [V-doc: map; I, Leslau
  1995/2000, verify].
- **Meaning and use:** regrets, unrealised past.
- **Typical errors:** using ከ- conditions; putting ነበር instead of ኖሮ in the if-clause.
- **Teach and test:** regret prompts; mastery is one typed counterfactual.

#### `nominalised-clauses-mehon` · B2 · grammar
- **Form:** መሆን with possessive and object suffixes (መሆኑን, መሆኑ) [V-doc: map; FW2 መሆኑ 722].
- **Meaning and use:** "the fact that", frequent in news and formal speech.
- **Typical errors:** replacing with እንደ- everywhere (accepted, less formal [I]).
- **Teach and test:** news decoding; mastery is reading five and writing one.

#### `by-doing-be-me` · B2 · grammar
- **Form:** በ- + infinitive (by doing, while doing) [V-doc: map].
- **Meaning and use:** frequent written linker of means.
- **Teach and test:** means-and-result tasks; mastery is one produced.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and online news words (ዜና, ሰበር ዜና [V-doc: map]).
- **Teach and test:** headline reading; mastery is 80% on a news word set.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, regions, elections, rights (መንግስት/መንግሥት, ክልል [V-doc: map]) in neutral
  wording.
- **Each entry carries:** neutral gloss; loaded terms flagged for `ethnic-and-language-sensitivity`.
- **Teach and test:** balanced news pairs; mastery is explaining a news item neutrally.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** prices, inflation, trade, coffee exports, remittances.
- **Teach and test:** economy headlines; mastery is describing a price change.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** drought, rain, climate, health, the dam and rivers.
- **Teach and test:** report reading; mastery is summarising a report.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** music (tizita and other modes as labels), film, theatre, poetry and genres.
- **Teach and test:** review reading; mastery is a short review.

#### `word-building` · B2 · vocabulary
- **Scope:** root-and-pattern families: one root with its verb stems and nouns.
- **Each entry carries:** the root, linked family members.
- **Teach and test:** family-completion tasks; mastery is guessing the meaning of two unseen
  family members.

#### `geez-loan-layer` · B2 · vocabulary
- **Scope:** formal and religious words from Ge'ez and their everyday near-synonyms; Ge'ez-type
  plurals.
- **Teach and test:** register-pair cards; mastery is choosing the formal word in a formal item.

#### `fast-speech-am` · B2 · pronunciation
- **Contrast:** full-speed elisions and contractions, young Addis speech [V-doc: map].
- **Scoring:** listening only.
- **Teach and test:** drama and talk-show clips; mastery is gist at normal speed.

#### `argument-connectors` · B2 · phrasing
- **Situation:** moreover, however, therefore, for example (በተጨማሪ, ይሁን እንጂ, ስለሆነም, ለምሳሌ
  [V-doc: map]).
- **Teach and test:** argument building; mastery is four connectors used.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** although, even if, despite, whereas.
- **Frame by label:** ቢሆንም, ምንም እንኳን + ቢ-.
- **Teach and test:** balanced-argument writing; mastery is two concessions.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting reactions, building on ideas.
- **Teach and test:** group-task roles; mastery is leading one round.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** perhaps, it seems, as far as I know (ምናልባት FW2 223 [V computed]).
- **Teach and test:** hedge-insertion tasks; mastery is three hedges.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats, linking posts, sorting misunderstandings.
- **Teach and test:** group-chat simulation; mastery is resolving one misunderstanding.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing while keeping face, especially with elders.
- **Register boundary:** polite you, softeners, indirectness with elders.
- **Teach and test:** typed reply or **Talk scene** with an elder. Observable criteria: polite
  pronoun and 3rd-plural agreement throughout, one hedge from the taught list (ይመስለኛል, ምናልባት
  type), an acknowledgement before the contrast, no bare imperative. Frontier model with a
  second-model cross-check.

#### `reformulating` · B2 · phrasing
- **Situation:** in other words (ማለት [V-doc: map]).
- **Teach and test:** paraphrase tasks; mastery is two reformulations.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments and significance of a text or talk.
- **Teach and test:** mediation tasks; mastery is a complete relay.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** introducing, developing, concluding.
- **Teach and test:** short essay; mastery is a three-part structure.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb-noun pairs, many with አደረገ and compound verbs.
- **Teach and test:** collocation matching; mastery is ten correct pairs.

#### `professional-writing-register` · B2 · register
- **Situation:** letters, reports, minutes in standard written Amharic.
- **Register boundary:** formal pronouns, no chat spelling, Ethiopic punctuation.
- **Teach and test:** email-to-an-office tasks; mastery is an accepted formal email.

#### `ethnic-and-language-sensitivity` · B2 · register
- **Situation:** ethnic and regional references in news and talk; Amharic framed as one of
  Ethiopia's languages [V-doc: map, brief §6].
- **Register boundary:** recognition only; Okiri never asks a learner's ethnicity.
- **Teach and test:** recognition and explanation items; no production.

#### `code-switching-awareness-am` · B2 · register
- **Situation:** where English fits (youth, diaspora, tech) and where Amharic is expected (news,
  elders, formal).
- **Teach and test:** register judgement items; mastery is 80% correct judgements.

### C1

#### `literary-converb-style` · C1 · grammar
- **Form:** long converb chains and embedded relatives in novels, essays and editorials
  [V-doc: map].
- **Meaning and use:** reading literature and editorials; production in formal writing.
- **Typical errors:** losing track of the subject across a long chain.
- **Teach and test:** parse-the-chain tasks; mastery is a correct paraphrase of a long sentence.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** lectures, reports, research vocabulary, largely Ge'ez-derived.
- **Teach and test:** abstract reading; mastery is 80% on a set.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** frequent proverbs (ተረት, ምሳሌ [V-doc: map]) attested in captions or a cited
  collection.
- **Teach and test:** meaning and use-context items (recognition); recall is typing the missing
  word of an attested proverb; mastery is ten recognised and five recalled, on two days.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms by register and connotation (Ge'ez against everyday words).
- **Teach and test:** choose-the-word items; mastery is 80%.

#### `ideophones-and-expressive-verbs` · C1 · vocabulary
- **Scope:** sound-symbolic words with አለ for manner, speed and sound [V-doc: map].
- **Teach and test:** recognition in lively speech (choose the meaning); recall is typing the
  attested ideophone for a described sound or manner; mastery is ten recognised and four
  recalled, on two days.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** melody for irony, surprise, anger, warmth.
- **Scoring:** recognition only today.
- **Teach and test:** clip-based emotion judgement; no gate.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading and rebutting.
- **Teach and test:** typed rebuttal to a 3–4-sentence position, or a **Talk scene**. Observable
  criteria: restates the opposing point, gives one reason with ምክንያቱም or ስለ-, one
  concession (ቢሆንም type), one conclusion marker; frontier model with a second-model
  cross-check.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** history, religion, songs, films.
- **Teach and test:** explain-the-reference tasks; mastery is two explained.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** using idioms naturally.
- **Teach and test:** conversation with idiom prompts; mastery is three natural uses.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** teasing, irony, understatement.
- **Teach and test:** recognition (choose the intended meaning of an attested clip line);
  recall is typing a short plain paraphrase of the intended meaning; mastery is four of five
  recognised and two recalled, on two days.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group with questions and summaries.
- **Teach and test:** moderation tasks; mastery is one steered discussion.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** timing, voices, teret-style openings as labels.
- **Teach and test:** typed anecdote (or **Talk scene**) of 6–10 clauses. Observable criteria: an
  opening frame, at least three events in order with converb chains or ከዚያ/በኋላ, one reported
  line with አለ, a closing line; frontier model with a second-model cross-check.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several sources.
- **Teach and test:** two-source synthesis; mastery is an accurate combined account.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns and jokes in comedy and social media.
- **Teach and test:** explain-the-joke items; mastery is three explained.

#### `written-cohesion` · C1 · phrasing
- **Situation:** reference, ellipsis and connectors across long texts (ይህም, ሲሆን chains).
- **Teach and test:** cohesion-repair tasks; mastery is a cohesive paragraph.

#### `wax-and-gold` · C1 · phrasing
- **Situation:** ሰምና ወርቅ, a surface and a hidden meaning in poetry, songs and speech
  [V-doc: map].
- **Register boundary:** recognition only; only cited or attested lines.
- **Teach and test:** explain-both-meanings items; no production.

#### `register-switching` · C1 · register
- **Situation:** formal, everyday, mixed and street registers.
- **Teach and test:** rewrite across registers; mastery is two correct rewrites.

#### `online-tone-and-register` · C1 · register
- **Situation:** public comments, private chats, work groups.
- **Teach and test:** tone-adjustment tasks; mastery is three accepted rewrites.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults and taboo words and their weight.
- **Register boundary:** recognition only; never produced in tasks.
- **Teach and test:** weight-rating items; mastery is correct ranking.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** editorials, columns, novels.
- **Teach and test:** style-identification; mastery is 80%.

#### `addis-street-slang` · C1 · register
- **Situation:** arada slang of young Addis speakers (አራዳ [V-doc: map]).
- **Register boundary:** recognition only; attested items only.
- **Teach and test:** meaning-choice items; no production.

### C2

#### `geez-and-archaic-forms-recognition` · C2 · grammar
- **Form:** Ge'ez phrases in services and songs, older literary forms [V-doc: map].
- **Meaning and use:** recognition only; needs the FE-21 recognition-only exemption.
- **Typical errors:** reading Ge'ez words as Amharic.
- **Teach and test:** recognition items; mastery is identifying Ge'ez phrases in four of five.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** fine shades of meaning.
- **Teach and test:** connotation judgements: choose the word with the stated register or shade
  from 3–4 near-synonyms (recognition, 80% on a set of 10); recall is typing the near-synonym
  that fits a given register; on two days.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literature, qene poetry, older texts (ቅኔ [V-doc: map]).
- **Teach and test:** recognition in texts; mastery is reading a literary passage with gloss help.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress, melody and timing for fine distinctions.
- **Scoring:** not scored today.
- **Teach and test:** shadowing; no gate.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** Gojjam, Gondar, Wollo, rural northern Shewa (e.g. Menz; not the urban Shewa
  model), and L2 Amharic [V-doc: map].
- **Scoring:** recognition only.
- **Teach and test:** accent identification; mastery is answering four of five content questions
  on regional clips, on two days.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to scripture, history, songs, films.
- **Teach and test:** explain-the-allusion items; mastery is three explained.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding a group to agreement.
- **Teach and test:** **Talk scene** with two simulated speakers. Observable criteria: summarises
  each position, names the shared point, proposes one compromise with a jussive (let's), checks
  agreement with a question; frontier model with a second-model cross-check.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** a text's slant, register, irony.
- **Teach and test:** analysis tasks; mastery is an accurate analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification and degree.
- **Teach and test:** rewrite-with-precision tasks: given a plain statement and a target degree,
  add the matching qualifier from the taught set (degree words, hedges, ብቻ/እንኳ type); mastery
  is three correct typed rewrites, checked against the item's answer set.

#### `genre-conventions` · C2 · phrasing
- **Situation:** letters, reports, speeches, eulogies, wedding speeches.
- **Teach and test:** genre writing; mastery is one accepted text per genre tested.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming conflict, hostile comments.
- **Teach and test:** typed de-escalation reply to a hostile comment. Observable criteria: no
  insult or sarcasm, acknowledges the poster's point, polite or neutral address, one
  de-escalating move (offer to continue privately, correct a fact neutrally); frontier model with
  a second-model cross-check.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-sentence smoothly.
- **Teach and test:** typed items that interrupt a sentence and ask the learner to restart it
  with ማለቴ or a reformulation marker and a grammatical new frame; **Talk scene** for the spoken
  version. Observable criteria: the repair marker, a complete clause after it, agreement intact.
  Fluency itself is not scored.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what accent, mixing and slang say about a speaker.
- **Teach and test:** speaker-profile items; mastery is 80%.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** parliament, diplomacy, ceremony.
- **Teach and test:** speech recognition and a formal address; mastery is an accepted address.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** between regions, faiths, generations, and Ethiopia and the diaspora.
- **Teach and test:** mediation scenarios; mastery is a balanced mediation.

#### `regional-varieties-recognition-am` · C2 · register
- **Situation:** regional words and forms in songs and regional media (Gojjam, Gondar, Wollo,
  rural northern Shewa) [V-doc: map].
- **Register boundary:** recognition only.
- **Teach and test:** recognition items (choose the standard equivalent of a regional form);
  mastery is four of five, on two days.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [V-doc: map "Pronunciation inventory notes", from Wikipedia (secondary) and I]:
- **Vowels:** seven, one per fidel order: i, ɨ, u, e, ä, o, a (the learner romanisation writes the sixth order ɨ, not ə; map judgement call 3). The central ä and ɨ are the hard
  ones; ɨ is also the epenthetic vowel that breaks clusters and is not shown by the script
  (`seven-vowels-am`, `script-sixth-order`).
- **Consonants:** plain stops and affricates against ejectives (p/p', t/t', ch/ch', k/k', s/s');
  labialised kʷ, gʷ, k'ʷ, hʷ; palatals sh, zh, ch, j, ny; the glottal stop (weak in speech) [I].
- **Length:** contrastive gemination of almost every consonant, unwritten
  (`gemination-contrast`).
- **Stress and tone:** no lexical tone; weak word stress; rhythm shaped by geminates [I] (verify).

**Hard contrasts per native language** [I, keyed to the map's contrast notes]:
- **en:** ejectives (said as plain), gemination, ä/ɨ merged into schwa, the feminine palatal
  endings; heritage learners usually have the sounds by ear but not the letters.
- **es, pt-BR, fr:** ejectives and the central vowels are new; gemination has only a partial
  bridge (es r/rr, Italian-style doubling for some learners); pt-BR palatalised t/d help
  `palatalisation-alternations`.
- **zh-Hans:** aspiration is the native contrast, so ejectives may be heard as aspirated or plain;
  consonant clusters with the epenthetic vowel are hard; no length contrast.
- **hi:** geminates transfer well; ejectives are new; the abugida idea transfers, but the
  sixth-order rule differs from Devanagari's inherent-vowel deletion.

**Connected speech:** central vowels drop, suffixes merge, frequent verbs reduce
(`connected-speech-am`, `fast-speech-am`); ejectives and geminates must survive at speed
(`ejectives-in-connected-speech`).

**Intonation:** yes/no questions by final melody, with or without ወይ (`question-intonation`,
`yes-no-questions-and-tags-am`); focus and lists (`focus-and-sentence-stress-am`); emotion
(`expressive-intonation`). Contours need a source or measured audio (§5).

**Script–sound mapping:** regular row × order for most characters; four sets of homophone rows;
gemination and the sixth-order vowel are not written; irregular order shapes learnt one by one
(script track in the map).

**What ASR and TTS can and cannot do** [V-doc: `docs/languages/am.md` §4 and §7.1]:
- **ASR:** Omnilingual 1B measured at 22.9% WER on 40 FLEURS read utterances after re-joining split
  clitics and folding homophones; vendors (Google Chirp, Azure, AWS, Deepgram, ElevenLabs) list
  `am-ET`/`am` but were not measured. No recogniser is known to output gemination, so a transcript
  cannot score length or ejectives where the word survives.
- **Pronunciation assessment:** none from vendors (Azure has no `am-ET` assessment); Okiri's own
  phoneme model is needed for ejectives, gemination and central vowels.
- **TTS:** Azure (Mekdes, Ameha), Gemini TTS; reading-aid input must carry gemination from the
  lexicons because fidel does not.

**What the pronunciation card must show:** fidel; learner romanisation with doubled geminates and
apostrophe ejectives; a gemination flag when the word is not in the reviewed lexicon ("length not
checked"); the homophone spellings accepted; audio at slow and normal speed; for minimal pairs,
the pair label (ተ/ጠ, single/double). No sentence examples are authored here.

---

## §4 Frequency vocabulary plan

**Decision** *(judgement, measured today; departs from the order in `docs/languages/am.md` §2.1,
see §5 question 1)*: until Okiri's own clip-pool captions reach the brief's ≥ 2M-word target,
the **primary ranking source is FineWeb-2 `amh_Ethi`, spam-filtered and lemmatised**, with
**WAXAL `amh` transcripts as a spoken check column held server-side only**. When the pool target
is met, pool counts become primary and FineWeb-2 drops to the written column.

**Why not the spoken set as primary** (counts [V computed today]; the reading of them is [I,
inferred from counts]):
- WAXAL `amh` (44,354 utterances, 618 speakers, 1,186,929 Ethiopic tokens, 89,581 folded form
  types) **looks like prompted picture-description speech** from its counts, although the card
  calls the set "transcribed natural speech" [V, reviewer B]; the collection protocol in the
  WAXAL paper is still to be checked (§5 item 15). Its top content words are colour words (ነጭ 7,111,
  ቀለም 6,264, አረንጓዴ 5,228) and prompt words (ይታያል "is seen" 3,853, በምስሉ "in the picture"
  2,848). First and second person are nearly absent: እኔ 65 tokens (55 per million) against 766 in
  filtered FineWeb-2 (504 per million); አንቺ 0 against 30.
- Top-1,000 folded form overlap between the two is 436 of 1,000, so the choice changes the A1 band.
- FineWeb-2 after the spam filter has the conversational function words (እንጂ 987, ይመስለኛል 126,
  አይደል 44) the spoken set lacks, alongside news language.

**Primary source: FineWeb-2 `amh_Ethi`**, https://huggingface.co/datasets/HuggingFaceFW/fineweb-2.
- **Licence checked at the source today (9 December 2026):** the dataset card's front matter reads
  `license: odc-by`; its licence section reads: "The dataset is released under the **Open Data
  Commons Attribution License (ODC-By) v1.0** … The use of this dataset is also subject to
  CommonCrawl's Terms of Use" [V]. The ODC-By 1.0 text at
  https://opendatacommons.org/licenses/by/1-0/ was opened: §4.2 requires, when a Derivative
  Database is publicly conveyed, that it be under the licence's terms with "a copy of this
  License or its Uniform Resource Identifier (URI)"; §4.3 says "Creating and Using a Produced Work
  does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You
  must include a notice … that Content was obtained from the Database" [V]. The Common Crawl terms
  page (https://commoncrawl.org/terms-of-use) was opened and its introduction read [V].
- **Why it clears for a commercial app:** attribution only, no NonCommercial term, no
  share-alike. The underlying pages stay their owners' copyright, so Okiri keeps **counts only**,
  never text (as the map already does).
- **What it gives** [V computed, test split only]: 3,973 documents; the spam filter (document
  dropped if it contains the adult or gambling keywords listed in the counting script, or its URL
  matches adult or betting patterns) removed 219 (5.5%), leaving 3,754 documents and 1,518,621
  Ethiopic word tokens, 178,086 folded form types. Form coverage (clitics still attached, so
  lower than lemma coverage will be): top 1,000 = 43.2%, 5,000 = 64.6%, 10,000 = 73.5%. After the
  filter, ቪዲዮ ("video") falls from 4th to 729th. The full `amh_Ethi` set has 239.9M words
  [V-doc: brief S14]; the build uses all of it, not the test split.

**Spoken check columns.** Preferred: the CC BY sets, which carry no share-alike.
- **Leyu Amharic dialect corpora** (https://huggingface.co/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect
  and the Gojjam, Gondar, Wello and Shewa sets): licence `cc-by-4.0` in the Hugging Face API
  metadata, checked today (https://huggingface.co/api/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect,
  9 December 2026) [V]. Mobile-recorded read speech, 8 kHz, Addis Ababa 123.71 h [V-doc: brief
  S12]; provenance to check [V-doc: brief]. Transcripts not yet counted.
- **BDU speech** (https://huggingface.co/datasets/chappM/amharic-bdu-asr): licence `cc-by-4.0`,
  checked today in the API metadata (https://huggingface.co/api/datasets/chappM/amharic-bdu-asr)
  [V]. Read speech, 36,040 utterances [V-doc: brief S12]. Transcripts not yet counted.
- Because both are **read** speech, neither fixes the register problem on its own; they replace
  WAXAL as the default spoken check column because they add no share-alike. Counting them is the
  next step (§5 item 14).

**Learner-text check column for A1–A2 (CC BY, no share-alike)** [V-doc:
`docs/content-sources/by-language/african-creole.md` §1 and §10, measured 8–9 Dec]: African
Storybook Amharic (297 books, the CC BY 4.0 ones only), Global Storybooks Amharic (40 stories, 39
with audio; filter out the 11 BY-NC stories), StoryWeaver Amharic (110). Use: check that the A1–A2
bands contain the words children's and learner text needs. Not yet counted (§5 item 14).

**Not used for ranking:** the VOA Amharic archive (public domain [V-doc: `open-archives.md`],
frozen) is news register, kept for B1+ clips, not for the A1 band.

**WAXAL `amh_asr`** (optional third check column), https://huggingface.co/datasets/google/WaxalNLP.
- **Licence checked at the source today:** the card's front matter lists `cc-by-sa-4.0` and
  `cc-by-4.0`; its ASR provider table reads "Digital Umuganda | Fula, Lingala, Shona, Malagasy,
  Amharic, Oromo, Sidama, Tigrinya, Wolaytta | `CC-BY-SA-4.0`", and the card says "Please check
  the license for the specific languages you are using" [V]. Amharic is therefore **CC BY-SA 4.0**.
- **Use:** server-side only, and only to influence the server-side ordering of what to teach
  (`vocabulary-frequency-plan.md` §1.2 case A); it never feeds a rank column that ships.

**Not chosen as rank sources, checked today:** wordfreq has no Amharic in its language table [V]; FrequencyWords
(content CC BY-SA 4.0 [V]) has no `content/2018/am` list (HTTP 404) [V], and OpenSubtitles has only
3,011 Amharic–English pairs anyway [V-doc: brief S15]; Leipzig Corpora Collection could not be
checked (anti-bot page) and stays unverified; Amharic Wikipedia (CC BY-SA) is encyclopaedic, not
for ranking [V-doc: brief].

**Lemmatiser / segmenter.** **HornMorpho** (hltdi/HornMorpho, v5.3.6, GPL-3.0 per
`docs/languages/am.md` S17 [V-doc]; the licence file could not be opened from this session today):
segmentation, lemma (3sg masculine past for verbs), gemination with `degem=False`. Licence class
**server only** inside `lang-nlp`, never on the device; GPL-3.0 has no network-use clause [I;
lawyer to confirm as for CAMeL]. Its output (a lemma per form) is data Okiri computes, not
HornMorpho code [I]. **Fallback:** Okiri's own clitic splitter (የ-, በ-, ለ-, ከ-, -ና, -ም, -ን,
definite and possessive suffixes) for names, loans and typos; Okiri code, no third-party licence.
Today's counts used Okiri's regex tokeniser (Ethiopic syllables U+1200–U+135A and U+1380–U+1399 as
word characters; Ethiopic punctuation U+1360–U+1368 as separators).

**Normalisation rules** (from `am-fidel-v1`, brief §E.3 [V-doc], applied before counting):
1. NFC; remove ZWJ/ZWNJ and the combining marks U+135D–U+135F.
2. Fold homophone rows by row and order: ሐ ኀ ኸ → ሀ, ሠ → ሰ, ዐ → አ, ፀ → ጸ; first and fourth
   orders of the h and glottal rows folded (ሀ/ሃ, አ/ኣ). Today's count script applies this fold;
   it merged ሥራ/ስራ, ነፃነት/ነጻነት and similar pairs [V computed]. **The fold is for counting
   only:** ኧ in interjections (ኧረ, `spoken-fillers`) is read as a glottal ä, not ha, and the
   ኸ→ሀ fold must not be used to grade reading aloud.
3. Ethiopic punctuation and the word divider ፡ are separators; :: and . are full stops.
4. Spoken/written variants (ይሄ/ይህ) kept as separate forms but linked to one lemma.
5. Latin-script spans tagged English and not counted as Amharic lemmas; English words written in
   fidel (ቪዲዮ, ኢንተርኔት) are loans and counted.
6. Ethiopic numerals and digits excluded from lemma ranks; numbers come from the hand list.
7. Hand lists pinned regardless of rank (brief §2.2): numbers, pronouns with gender and
   politeness, greetings by gender, Ethiopian time words, the 13 months, kin terms, titles, and
   now the occasion formulas.

**Rank bands per level** (cumulative lemma targets from the map's summary table):

| Level | Cumulative target | Rank band (lemmas) | Source of the band |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | FineWeb-2 filtered (the rank); server-side ordering checked against the CC BY spoken (Leyu, BDU) and learner-text columns; hand lists pinned |
| A2 | ~2,000 | 1,001–2,000 | same, checked against the first pool captions |
| B1 | ~3,000 | 2,001–3,000 | FineWeb-2 + pool captions |
| B2 | ~5,000 | 3,001–5,000 | FineWeb-2 (news register is fine here) + pool |
| C1 | ~7,500+ | 5,001–7,500 | FineWeb-2 + pool; Ge'ez and literary words tagged |
| C2 | ~10,000+ | 7,501–10,000+ | same, low confidence |

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2 [V-doc]):
- **FineWeb-2 (ODC-By 1.0):** no share-alike on Produced Works (lessons, glosses, apps). A
  publicly conveyed Derivative Database, such as a bundled rank table, stays under ODC-By: it may
  be conveyed "only under the terms of this License" with the licence or its URI (§4.2(a)), and
  recipients get it on the same terms (§4.4) [V, ODC-By 1.0 as quoted by reviewer B today]. Public
  use of a Produced Work carries the §4.3 notice, worded on the §4.3(a) model: "Contains
  information from FineWeb-2 (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2), which is
  made available under the ODC Attribution License (https://opendatacommons.org/licenses/by/1-0/)."
  The map's rule that ranks stay server-side is preferred; then only the §4.3 notice applies.
- **Common Crawl terms of use** (https://commoncrawl.org/terms-of-use, last updated 7 March 2024):
  reviewer B read §1–3 today and found no non-commercial term, and that crawled content stays its
  originator's responsibility [V, reviewer B]; this supports keeping counts only.
- **Any bundled table is built from FineWeb-2 counts only.** WAXAL (CC BY-SA 4.0) or any other
  BY-SA set may influence only the server-side ordering of what is taught; it never enters a
  shipped rank column, because one file cannot meet both ODC-By §4.2(a)/§4.4 and CC BY-SA
  §3(b). Combining ODC-By and BY-SA data in one derived database is a question for counsel (§5
  item 16).
- **Leyu, BDU, ASb, Global Storybooks, StoryWeaver (CC BY 4.0):** attribution only; credit in
  About → Credits if a derived column is ever used publicly.
- **Pool captions:** Okiri's own counts; no third-party licence on counts [V-doc: brief §2.1].

**If FineWeb-2 were questioned:** Okiri's own pool captions (≥ 2M words) plus the CC BY spoken
sets (Leyu, BDU) would clear on their own; a commissioned transcription of licensed Amharic audio would remove all
third-party terms.

---

## §5 Open questions and owner decisions

1. **Primary source order.** This file and, since the resolver pass, the map's "Vocabulary targets
   per level" make spam-filtered FineWeb-2 the interim primary ranking source;
   `docs/languages/am.md` §2.1 still says web text is "never the ranking source" and puts WAXAL
   first among third-party seeds. The reason is today's measurement (WAXAL's counts look like
   prompted description speech). The owner should confirm, and the brief be updated (not edited by
   session 8).
2. **README index row.** `docs/curriculum/README.md` lists am as 70 | 42 | 33 | 27 | 21 | 16 | 209;
   after today (resolver re-level included) it is 71 | 48 | 35 | 27 | 21 | 16 | 218. Session 8 may not edit that file.
3. **New concepts' forms and readings:** counts are [V computed]; glosses and analyses are [I],
   especially the aspectual auxiliaries (corrected by the resolver: experiential converb + ዐወቀ,
   inferential converb + ኖረ; whether ዋለ/አደረ belong), the clitics -ስ and -ማ, verb type labels
   A/B/C, and condolence formulas. The resolver's corrections (ሳ- without -ም, ቢ- as the general
   if, ቢ- … ኖሮ … ነበር, 1sg አል-, polite 3pl agreement with ነዎት and -ዎ, ሆነ as the suppletive
   copula, the multiplicative numerals) are also [I] and need a page reading of Leslau 1995 or
   2000.
4. **Answering negative yes/no questions:** which answer word confirms a negative statement.
5. **Contours** for questions, focus and lists (`question-intonation`, `focus-and-sentence-stress-am`):
   need a published phonetic source or measured audio.
6. **HornMorpho licence file** to be opened at the source (GitHub refused the request today), and
   the GPL-3.0 server-only reading confirmed by the lawyer.
7. **Strong language timing:** comedy clips expose learners to insults before C1; keep
   `strong-language-awareness` at C1 with clip warnings, or add an earlier awareness note.
8. **Leipzig Corpora Collection** Amharic lists and their licence remain unverified.
9. **Map judgement calls 1–12** remain open; no native speaker is available, so each needs a
   published source or stays [I]. The brief's proposal of a paid one-off linguist review is an
   owner decision, not assumed here.
10. **FE-21 exemption** for the recognition-only grammar concepts
    `geez-and-archaic-forms-recognition` and `frequentative-stems`; `recognitionOnlyIds` must list
    all 11 recognition-only ids when Amharic is wired.
11. **Level placements against a published learner sequence** (review A15): Leslau 2000's lesson
    order, an FSI or DLI Amharic course, or the Ethiopian MoE Amharic-as-second-language syllabus,
    each opened and tagged [V]. Until then the order is *(judgement)*.
12. **Sound concepts gated by script concepts** (review B11): `seven-vowels-am`,
    `ejective-consonants`, `gemination-contrast` and `labialised-consonants-am` depend on their
    script concepts, which delays listening work for heritage learners who cannot read fidel.
    Removing a prerequisite is outside this pass; the owner decides. Meanwhile the planner may
    schedule their listening items as practice before the script concept is proved.
13. **Amharic grader quality** for the B2–C2 "rated" criteria: the brief puts Amharic LLM quality
    at the tier-3 process; validate the frontier-model grader against a small hand-checked set
    (AI-only, two models agreeing) before these criteria count for mastery.
14. **Count the CC BY check columns:** Leyu and BDU transcripts (spoken) and the CC BY ASb, Global
    Storybooks and StoryWeaver Amharic texts (learner); compare their top-1,000 with filtered
    FineWeb-2 as was done for WAXAL.
15. **WAXAL collection protocol:** read the WAXAL paper to confirm or reject the
    prompted-description reading of its `amh` counts.
16. **Counsel:** combining ODC-By and CC BY-SA data in one derived database; whether a bundled rank
    table should exist at all (the map keeps ranks server-side).
17. **Calendar at A1** (review B9): `ethiopian-time-and-calendar` stays a prerequisite of
    `days-months-seasons` (no prerequisite removed in this pass) but its A1 mastery is now light;
    the owner may still drop the prerequisite.

---

## §6 Sources

- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (README fetched 9 December
  2026) [V]; the 25 labelled `data/ASR/amh/*.parquet` files read by HTTP range requests (columns
  `id`, `speaker_id`, `transcription`, `gender` only) and counted the same day [V computed].
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README fetched
  9 December 2026) [V]; `data/amh_Ethi/test/000_00000.parquet` downloaded and counted the same day
  [V computed]. Nothing from either dataset is stored in the repository.
- ODC-By 1.0 licence text: https://opendatacommons.org/licenses/by/1-0/ (opened 9 December 2026) [V].
- Common Crawl terms of use: https://commoncrawl.org/terms-of-use (opened 9 December 2026) [V].
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md (fetched
  9 December 2026) [V].
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
  (fetched 9 December 2026) [V]; `content/2018/am/am_50k.txt` returned HTTP 404 [V].
- Leipzig Corpora Collection, Amharic download page: https://wortschatz.uni-leipzig.de/en/download/Amharic
  (anti-bot page only, 9 December 2026).
- Leyu Amharic Addis Ababa dialect, Hugging Face API metadata:
  https://huggingface.co/api/datasets/leyu-amharic/leyu-amharic-addis-ababa-dialect (`cc-by-4.0`,
  read by the resolver 9 December 2026) [V].
- BDU Amharic ASR, Hugging Face API metadata: https://huggingface.co/api/datasets/chappM/amharic-bdu-asr
  (`cc-by-4.0`, read by the resolver 9 December 2026) [V].
- Re-checked by reviewer B on 9 December 2026 (reported, not re-opened by the resolver): the
  FineWeb-2 README (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md),
  ODC-By 1.0 §4.2–4.4, the Common Crawl terms of use §1–3, and the WAXAL README
  (https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md).
- HornMorpho: https://github.com/hltdi/HornMorpho (not reachable from this session today; licence
  and version from `docs/languages/am.md` S17) [V-doc].
- Okiri documents [V-doc]: `docs/curriculum/am.md` (map, incl. its FineWeb-2 counts, Wikipedia
  reading and gemination dataset cards of 8 December 2026), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/languages/am.md`,
  `docs/content-sources/by-language/african-creole.md` §10, `docs/vocabulary-frequency-plan.md` §1,
  `docs/non-latin-foundation.md`.
- From knowledge, not checked in this session [I]: Leslau, W. (1995). *Reference Grammar of
  Amharic*; Leslau, W. (2000). *Introductory Grammar of Amharic*; Appleyard, D. (1995).
  *Colloquial Amharic*; Kane, T. L. (1990). *Amharic-English Dictionary*.
