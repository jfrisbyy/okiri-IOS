# Twi (tw): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B), 9 December 2026. Written by Claude to the
standard in `docs/curriculum/notes/README.md`. **AI only:** no native speaker or Akan linguist
has reviewed the map or these notes, and none is assumed or promised. Two independent AI
reviewer passes follow in `docs/curriculum/reviews/tw.md`, with the resolver's decisions.

**Resolver revision (9 Dec 2026, session 8).** The resolver applied the accepted findings of
both AI reviewers (A1–A16, B1–B14; decisions in `docs/curriculum/reviews/tw.md`). Map: 2
concepts added (`noun-possession-associative` A1, `past-state-na` A2), `grammatical-tone`
re-levelled B1 → A2, several descriptions corrected; **205 concepts**, `validate.py` OK. Notes:
one block per id (205), corrected [V] claims (MasakhaPOS, ranks), D6 mastery convention,
vocabulary size targets, AI-only wording throughout. Every Twi analysis the resolver added is
[I].

**Variety taught (from the map):** Asante Twi as spoken in Kumasi and in Twi media, written in
the 1978 Unified Akan Orthography with the Asante spellings native writers use today (final -ɛ
in *deɛ*, *berɛ*, *-foɔ*; *firi*), no tone marks. Akuapem spellings and forms are always
accepted and taught for recognition at B2; Fante and Bono are recognition only (C1–C2). Twi
with English words is taught as real usage: accepted, never required
[V-doc: `docs/curriculum/tw.md`, "Dialect, orthography and the code-switching decision"].

**What was verified today (9 December 2026):**
- the WAXAL dataset card on Hugging Face (`google/WaxalNLP`, README "Current Version: 2.0.0,
  Last Updated: 03/2026"), including its per-provider licence tables, read at the source [V];
- the Creative Commons Attribution 4.0 legal code, read at the source (grant, §3(a)
  attribution, §2(a)(5)(B) no downstream restrictions, §4 database rights) [V];
- the WAXAL `aka_asr` test split (`data/ASR/aka/aka-test-00000.parquet`, 482 MB), downloaded
  and counted: 1,522 utterances, 33 speakers, 51,815 tokens and 4,711 word-form types after
  normalisation; coverage, look-alike characters, Fante markers and English words [V computed];
- the WAXAL `aka_asr` train split (six parquet shards), downloaded and counted the same way for
  the rank bands in §4.5 [V computed; figures in §4.5];
- the MasakhaPOS README (POS data "CC-BY-4.0-NC", code Apache 2.0) [V]. *Correction by the
  resolver:* the README has no language list, so it cannot show whether Twi is covered; the
  repository does have a Twi split, `data/twi/train.txt` (HTTP 200, 24,242 lines of token/UPOS
  pairs), opened by the resolver on 9 Dec 2026 [V];
- the Common Voice 17.0 Hugging Face record: "Effective October 2025, Mozilla Common Voice
  datasets are now exclusively available through Mozilla Data Collective" [V].

**Evidence tags** as in the standard: [V] opened today (URL in §6); [V computed] counted today
from a named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **[V-att X via map]**: the spelling is attested
per the map's [V-att] tag (WAX = WAXAL `twi_tts` test transcripts, not the `aka_asr` corpus
counted here; AKN = akannews.com; FW2 = FineWeb-2 `twi_Latn`); the gloss is [I]. Source codes
AGY (Agyekum 2006, 2010), OBENG (Obeng 2003), YANK95 (Yankah 1995), OSAM, DOL88, FSI63 and
the others are the map's reference codes; full references in §6 and the map's Sources.
**Every grammar, usage, tone and error claim in §2
and §3 is [I]** unless tagged otherwise: the reference grammars (Christaller, Dolphyne,
Schachter and Fromkin, Osam, Boadi, Saah, Agyekum, Obeng, Yankah, the FSI *Twi Basic Course*)
were not opened in this pass. Twi forms below are morphemes, particles, function words, single
citation forms and fixed greeting formulas, used as labels; **there are no example sentences**
(`can-do.md` §3).

**Map revision made in this pass:** 8 concepts added, 1 re-levelled, 5 re-described, invented
example sentences removed from the map's example cells, none renamed or removed; the map now
has **203 concepts** (was 195) and passes `validate.py`
[V computed: `python3 docs/curriculum/validate.py docs/curriculum/tw.md`, 9 Dec 2026]. After
the resolver pass: **205 concepts** (53/46/38/29/23/16), `validate.py` OK [V computed].

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this pass.

### Grammar

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-ye`, `copula-wo-location-having`, `copula-de-names`, `equative-ne`, `locative-postpositions`, added: `posture-verbs-location` | Twi splits "be" four ways (*yɛ*, *wɔ*, *de*, *ne*) and often locates with a posture verb [I]. *gyina*, *si*, *te* and *hyɛ* are top-30 word forms in the WAXAL Akan test transcripts [V computed]; senses are not disambiguated (*te* is also "hear" and the *te sɛ* of comparison) and the corpus is picture description, which inflates location talk. Existence is *wɔ* with *hɔ*, inside `copula-wo-location-having`. |
| G2 | Nominal marking | `noun-plural-prefixes`, `definite-no-indefinite-bi`, `adjectives-after-noun`, `adjective-plural-agreement`, `counting-people-forms`, added (resolver): `noun-possession-associative` | No grammatical gender, no case, no live noun-class agreement; the old Niger-Congo class prefixes survive only as plural prefix pairs [I]. No classifiers; people have their own counting forms. Definiteness by *no*, specificity by *bi*. |
| G3 | Pronouns, pro-drop | `subject-pronoun-prefixes`, `independent-pronouns`, `object-pronouns`, `possessive-pronouns`, `possessive-dea`, `demonstratives-yi-saa`, `reflexive-ho` (re-described: reciprocal), `indefinite-pronouns-tw` (added), `noun-possession-associative` (added by the resolver: possession between two nouns) | Subject is a verb prefix, so a full pronoun is emphatic; inanimate third-person objects are usually dropped, and *ɛno* (not *ɔno*) stands for a thing [I]. |
| G4 | Verb agreement, person marking | `subject-pronoun-prefixes`, `vowel-harmony-atr` | One prefix per person; no number agreement beyond it. |
| G5 | Present / non-past | `habitual-present`, `progressive-re` | The bare verb is habitual or stative, not "now". |
| G6 | Past / perfective | `past-completive`, `perfect-a`, `past-and-perfect-negation`, added (resolver): `past-state-na` | The past of states and of the progressive is clause-initial *na* [I]. |
| G7 | Future, intention | `future-be`, `future-negative`, `immediate-future-rebe` | |
| G8 | Aspect | `progressive-re`, `perfect-a`, `habitual-present`, `aspect-choice-in-narrative`, `consecutive-clauses`, `posture-verbs-location` (added; stative perfects), `past-state-na` (added by the resolver; past progressive and past habitual) | Twi is aspect-prominent; the map treats it as the core of A1–B2. |
| G9 | Negation | `negation-nasal-prefix`, `past-and-perfect-negation`, `future-negative`, `negation-in-serial-verbs`, added: `indefinite-pronouns-tw` | Negative pronouns (nobody, nothing, never: *obiara*, *hwee*, *da* with a negated verb) had no concept. |
| G10 | Questions | `yes-no-questions`, `question-words-tw`, `question-intonation`, `focus-na` (question word plus *na*), `sentence-final-particles-tw` (added; *anaa* as a tag) | |
| G11 | Imperatives, requests, hortatives | `imperatives-tw`, `optative-subjunctive`, `polite-requests`, `causative-ma` (added) | Let's is *ma yɛn-*; third-person wishes are the optative. |
| G12 | Modality | `modals-tumi-ese-se`, `pe-want-se`, `optative-subjunctive`, `hedging-and-nuance` (*ebia*), `counterfactual-anka` | Permission is *tumi* or a *ma* construction; desire is *pɛ*; need and necessity *hia*, *ɛhia sɛ*; learned ability *nim* (resolver, added to `modals-tumi-ese-se`) [I]. |
| G13 | Comparison | `comparative-sen` (re-described: equality with *te sɛ*) | Equality had no home. |
| G14 | Quantity | `numbers-time`, `big-numbers-and-years` (re-described: ordinals), `counting-people-forms`, `quantifiers-tw` (re-levelled B1 → A2), `indefinite-pronouns-tw` (added) | |
| G15 | Space, motion, direction | `locative-postpositions`, `directions-vocab`, `itive-ventive-prefixes`, `serial-verbs-basic`, added: `posture-verbs-location`, `from-until-fi-kosi` | Source and limit (*fi*/*firi* … *kɔsi*) had no concept. |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `adverbial-clauses`, `everyday-connectors`, added: `frequency-and-duration-tw`, `from-until-fi-kosi` | Frequency and duration had no concept. |
| G17 | Coordination | `conjunctions-tw` (re-described: *nso*), `everyday-connectors` | *nso* is the fifth most frequent word form in the WAXAL Akan test transcripts [V computed]. |
| G18 | Adverbial subordination | `adverbial-clauses`, `conditionals-se-a`, `cause-and-consequence`, `concession-and-opposition`, added: `purpose-clauses-tw` | Purpose was missing. |
| G19 | Relative clauses | `relative-clauses-a-no` | |
| G20 | Complements, reported speech, indirect questions | `complementiser-se`, `reported-speech-se` (includes *bisa sɛ*), `pe-want-se` | Indirect questions are inside `reported-speech-se`; no separate concept needed *(judgement)*. |
| G21 | Conditionals | `conditionals-se-a`, `counterfactual-anka` | |
| G22 | Voice and valency | `impersonal-wo-passive`, `benefactive-ma`, `instrumental-de`, `reflexive-ho` (reciprocal), added: `causative-ma` | No passive morphology; serial verbs add participants. |
| G23 | Mood, evidentials | `optative-subjunctive`, `counterfactual-anka`, `sentence-final-particles-tw` (added; hearsay *wɔse*) | No grammatical evidential system [I]; *wɔse* is a reportative formula. |
| G24 | Non-finite forms, serial verbs | `serial-verbs-basic`, `complex-serial-constructions`, `negation-in-serial-verbs`, `consecutive-clauses`, added: `verbal-nouns-tw` | Twi has no infinitive or participle; verbal nouns and serialisation do their work. |
| G25 | Information structure | `focus-na`, `topic-dee`, `emphasis-particles`, `stylistic-order-and-ellipsis` | Clefts are the *na* focus construction. |
| G26 | Word formation | `word-building`, `verb-reduplication`, `adjective-plural-agreement`, `ideophones-and-intensifiers`, `verbal-nouns-tw` (added), `verb-noun-collocations` | |
| G27 | Discourse and sentence-final particles | `spoken-fillers`, `emphasis-particles`, added: `sentence-final-particles-tw` | |
| G28 | Ellipsis, cohesion, reference | `object-pronouns` (dropped inanimate objects), `written-cohesion`, `stylistic-order-and-ellipsis`, `narrative-consecutive-chains` | |
| G29 | Honorific morphology | N/A as morphology: respect is lexical and pragmatic (`respect-titles-and-elders`, `time-of-day-greetings`, `formal-register`, `indirectness-and-face`, `royal-and-ceremonial-oratory`) | No polite pronoun and no honorific affixes [I]. |
| G30 | Literary, archaic grammar | `biblical-and-literary-forms-recognition`, `akuapem-variant-recognition`, `royal-and-ceremonial-oratory` | Recognition only. |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by | Notes |
|---|---|---|---|
| P1 | Segments, hard contrasts | `open-vowels-e-o`, `digraph-consonants`, `syllabic-nasals`, `vowel-harmony-atr`, `palatalisation-and-labialisation`, `nasalised-vowels` | |
| P2 | Tone | `two-level-tones`, `grammatical-tone`, `downstep-and-sentence-melody`, `prosody-for-precision` | Tone is never written; taught and tested by ear only. |
| P3 | Connected speech | `contractions-in-fast-speech`, `syllabic-nasals` (nasal assimilation), `vowel-harmony-atr` | `vowel-harmony-atr` counts here only for prefix–root harmony across the morpheme boundary; it is not a between-word process. |
| P4 | Intonation | `question-intonation`, `expressive-intonation`, `downstep-and-sentence-melody` | |
| P5 | Script–sound mapping | `alphabet-and-spelling-aloud`, `open-vowels-e-o`, `digraph-consonants` | Spelling hides tone, ATR and some nasality. |
| P6 | Regional accents | `regional-accents`, `fante-and-bono-recognition`, `akuapem-variant-recognition` | Recognition only. |
| V1 | Shared vocabulary ids | All shared ids of `can-do.md` §2 except `false-friends` [V computed: ids compared with the map] | `false-friends` left out: Twi has no lexifier relationship with any of the six native languages (stated in the map). `weather-vocab` and `clothing-vocab` moved to A2 (stated in the map). |
| V2 | Lemma targets | Map "Summary across levels": ~900 / 1,800 / 2,800 / 4,500 / 6,500+ / 9,000+ | Planning numbers; §4.5 gives rank bands and what the corpus can support. |
| V3 | Word formation, collocation | `word-building`, `verb-noun-collocations`, `verbal-nouns-tw`, `verb-reduplication`, `ideophones-and-intensifiers` | Serial-verb combinations are counted as phrase entries (§4.4). |
| V4 | Culture-bound vocabulary | `akan-day-names`, `counting-people-forms`, `abusua-and-kinship`, `life-events-vocab`, `chieftaincy-and-tradition-vocab`, `food-drink-vocab`, `arts-culture-vocab`, `religious-expressions-in-speech`, `proverbs-and-references` | |
| R1 | Address and politeness | `greetings-politeness`, `time-of-day-greetings`, `respect-titles-and-elders`, `polite-requests`, `left-hand-etiquette`, `visiting-and-hospitality`, `formal-register`, `indirectness-and-face` | |
| R2 | Spoken vs written, online | `informal-messages`, `simple-online-posts`, `online-comments-and-replies`, `online-tone-and-register`, `broadcast-twi-register`, `literary-and-journalistic-register`, `professional-writing-register` | |
| R3 | Varieties, code-switching | `twi-english-everyday-mixing`, `code-switching-register`, `register-switching`, `akuapem-variant-recognition`, `fante-and-bono-recognition`, `youth-and-street-slang-recognition`, `social-meaning-of-variation` | |
| R4 | Strong language, taboo | `strong-language-awareness`, `verbal-taboos-and-euphemism`, `left-hand-etiquette` | Recognition only for insults. |
| S1 | Orthography | `alphabet-and-spelling-aloud`, `open-vowels-e-o`, the map's spelling policy (Asante -ɛ forms, Unicode normalisation) | Latin script; no `script-` track needed. |
| S2 | Typing and input | `alphabet-and-spelling-aloud` (typing ɛ and ɔ), `informal-messages` (chat stand-ins *3*, plain e/o) | Typing is inside an existing concept; no separate id *(judgement)*. Grader normalises look-alikes (§3.6). |
| S3 | Reading aids and fading | N/A as a concept: tone is never written; the pitch-line aid lives on the pronunciation card from A1 [V-doc: map, pronunciation inventory notes] | Fading of the pitch line is an owner decision (§5 item 6). |

### Twi-specific concepts beyond the checklist

- **Split copula and location:** `copula-ye`, `copula-wo-location-having`, `copula-de-names`,
  `equative-ne`, `posture-verbs-location`, `locative-postpositions` (body-part place nouns),
  `past-state-na` (past of states).
- **Noun + noun possession:** `noun-possession-associative`.
- **Prefix-built verb word:** `subject-pronoun-prefixes`, `progressive-re`, `future-be`,
  `perfect-a`, `immediate-future-rebe`, `itive-ventive-prefixes`, `negation-nasal-prefix`,
  `optative-subjunctive`, `vowel-harmony-atr`.
- **Serial verbs instead of prepositions:** `serial-verbs-basic`, `benefactive-ma`,
  `instrumental-de`, `from-until-fi-kosi`, `causative-ma`, `complex-serial-constructions`,
  `negation-in-serial-verbs`, `consecutive-clauses`, `narrative-consecutive-chains`.
- **Focus and topic:** `focus-na`, `topic-dee`, `emphasis-particles`.
- **Tone:** `two-level-tones`, `grammatical-tone`, `syllabic-nasals`,
  `downstep-and-sentence-melody`.
- **Reduplication and ideophones:** `verb-reduplication`, `adjective-plural-agreement`,
  `ideophones-and-intensifiers`, `expressive-intonation`.
- **Culture:** `akan-day-names`, `counting-people-forms`, `abusua-and-kinship`,
  `life-events-vocab`, `time-of-day-greetings`, `respect-titles-and-elders`,
  `left-hand-etiquette`, `visiting-and-hospitality`, `condolence-and-congratulation`,
  `religious-expressions-in-speech`, `market-bargaining`, `chieftaincy-and-tradition-vocab`,
  `proverbs-recognition`, `proverbs-in-use`, `royal-and-ceremonial-oratory`.
- **Not in the map, judged not needed:** noun-class agreement, case, grammatical gender,
  classifiers, honorific morphology, evidential morphology [I]. Talking-drum language is a
  note inside `royal-and-ceremonial-oratory`, not a concept.

---

## §2 Grammar and usage notes, per concept

Order: level, then category (grammar, vocabulary, pronunciation, phrasing, register), then map
order. Recognition-only concepts say so. Tone is never tested by typing.

**Mastery evidence (the D6 rule, `docs/curriculum-map.md` §8, applies to every block unless it
says otherwise; resolver, 9 Dec 2026).** Recognition on day 1 and recall on a later day,
without repeating the same item; for grammar, **two independent productive routes** (typed,
Say it, scene). "Teach and test" lines name the item types; this convention says how they
count, on both paths:
- **Lesson path:** micro-lesson items (recognition); typed recall in a fill-blank or tile item
  on a later day (recall); for grammar a typed production item plus either a Say-it line or a
  scene turn (productive).
- **Feed path:** ≥ 3 micro-lesson items (recognition); ≥ 2 concept-tagged recall quick checks
  on a later day (for grammar, choosing or typing the target form, e.g. the right copula among
  *yɛ*, *wɔ*, *de*, *ne*); ≥ 3 Say-it lines accepted on ASR word match; ≥ 1 Talk or Text scene
  whose target is the concept, with a "correct use" check.
- **Tone-only contrasts** (wo-/wɔ- before advanced-root verbs, optative against negative): the
  productive route is choosing or typing the form in a context where only one reading fits;
  ASR word match never decides them.
- **Phrasing and register, B1 and up:** the scene check names the frame (e.g. greet → title →
  mission for `visiting-and-hospitality`); the activity names in the blocks ("calm a thread",
  "steer a discussion") are scene prompts, scored by the AI rubric below.
- **C1–C2 open tasks:** an AI judge scores against a stated rubric (task done; target frame or
  formula used; register right for the addressee; Twi intelligible by ASR word match; no
  invented proverb or idiom). Pass is all five on two separate tasks *(judgement)*; the judge's
  output is logged for review, and no native rating is assumed.
- **Pronunciation:** discrimination and choice items are the evidence; Say-it feedback is
  advisory (map "Proving content" 2 and 7).

**Vocabulary entries (every vocabulary block):** each entry carries the Asante citation form,
the Akuapem variant where one exists, the plural, a pitch line (audio), and an English-loan
flag; verbs add the past form and serial uses. **Size targets** *(judgement; planning numbers,
resolver, 9 Dec 2026)* divide the map's cumulative lemma targets among the vocabulary
concepts; the rest of each band comes from the frequency stream (§4.5, tap-to-learn and
per-lemma review) and counts toward the receptive estimate, not toward level-up.

| Level | Concept: lemma target (band: R = frequency-ranked from WAXAL, P = domain-pinned list) | Concepts | Stream | Cumulative |
|---|---|---|---|---|
| A1 | everyday 300 R; numbers-time 60 R; family 30 P; food-drink 50 P; home 40 R; colors 15 R; body 40 R; places-town 40 P; directions 20 P; jobs 30 P; days-months-seasons 25 P; common-adjectives 40 R; common-verbs 80 R; counting-people 10 P; akan-day-names 14 P | ~794 | ~100 pinned function words and formulas | ~900 |
| A2 | shopping-money 60 P; big-numbers 30 P; travel-transport 60 P; health 60 P; daily-routine 50 R; leisure-sports 60 P; describing-people 50 R; feelings 30 P; nature-animals 80 R; clothing 40 R; weather 30 P | ~550 | ~350 (ranks 901–1,800) | ~1,800 |
| B1 | work-study 150; technology 60; housing 60; everyday-admin 60; ideophones 60; abusua 40; life-events 60 (all P) | ~490 | ~510 | ~2,800 |
| B2 | news-media 200; society-politics 200; business 150; science-environment 150; arts-culture 150; word-building 150; chieftaincy 100 (all P) | ~1,100 | ~600 | ~4,500 |
| C1 | academic 400; proverbs-and-references 150 phrase entries; synonym-precision 200; youth-slang 150 (recognition) (all P) | ~900 | ~1,100 | ~6,500 |
| C2 | connotation-and-nuance 300; rare-and-literary 500 (all P) | ~800 | ~1,700 | ~9,000 | Native-language error notes
use the codes en, es, zh-Hans, hi, pt-BR, fr; "heritage" means Ghanaian-heritage learners, the
core audience [V-doc: map].

### A1

#### `svo-word-order` · A1 · grammar
- **Form:** subject (noun or prefix) + verb + object; adjectives, numbers and determiners follow
  the noun; place nouns follow their ground (`locative-postpositions`).
- **Meaning and use:** the frame for every early clause; order is rigid, so it is the main way
  to tell subject from object (no case).
- **Typical errors:** en, es, fr, pt-BR: put adjectives or determiners before the noun; hi:
  verb-final drift (Hindi is SOV); zh-Hans: little trouble with SVO.
- **Teach and test:** taught through chunks with one slot changed; test by ordering tiles of
  morpheme labels and by listening for who did what. Mastery: correct order in productive items.

#### `subject-pronoun-prefixes` · A1 · grammar
- **Form:** *me-*, *wo-*, *ɔ-*/*o-*, *ɛ-*/*e-*, *yɛ-*/*ye-*, *mo-*, *wɔ-*/*wo-* on the verb; the
  vowel of the prefix follows the root by `vowel-harmony-atr`.
- **Meaning and use:** obligatory person marking; one third-person form for he and she, *ɛ-*
  for inanimate it. Second singular *wo-* and third plural *wɔ-* differ by vowel quality
  (and tone), a listening trap. Before advanced-root verbs, third plural *wɔ-* is written
  *wo-*, the same as second singular; the two then differ by tone only (`grammatical-tone`).
  Grading accepts either reading where context does not decide.
- **Typical errors:** en, fr, es, pt-BR: look for a he/she split; everyone: confuses *wo-* and
  *wɔ-* in listening; writing the prefix as a separate word is accepted (spelling tolerance).
- **Teach and test:** prefix + one high-frequency verb grid; production by choosing the prefix
  for a pictured person. At A1 the *wo-*/*wɔ-* split is tested by meaning (pictured referent),
  not by ear; audio discrimination waits for `vowel-harmony-atr` and `grammatical-tone` (A2).

#### `independent-pronouns` · A1 · grammar
- **Form:** *me*, *wo*, *ɔno*, *yɛn*, *mo*, *wɔn* [V-doc: map]; *ɛno* (it, that one) for a
  thing [I].
- **Meaning and use:** standing alone (one-word answers), after *ne* (and, with), before
  *deɛ* or *na* for contrast and focus; using one before a prefixed verb adds emphasis. *ɔno*
  is for people (often animals); for things *ɛno*, or nothing [I].
- **Typical errors:** en, es: add the free pronoun to every clause, which sounds insistent;
  everyone: uses *ɔno* for things; heritage: fine.
- **Teach and test:** "who? me" answers first, then contrast with *deɛ* at B1; test with
  short answers and with the free-versus-prefix choice.

#### `object-pronouns` · A1 · grammar
- **Form:** *me*, *wo*, *no*, *yɛn*, *mo*, *wɔn* after the verb; *no* for him or her.
- **Meaning and use:** a known inanimate object is normally left out rather than said as *no*
  [I]; *no* the pronoun and *no* the determiner are told apart by position.
- **Typical errors:** en, fr, es: say *no* for "it" every time; fr, es, pt-BR: put the object
  before the verb (clitic habit).
- **Teach and test:** contrast human and thing objects; listening items where the object is
  dropped; production with a pictured person as object.

#### `possessive-pronouns` · A1 · grammar
- **Form:** *me*, *wo*, *ne*, *yɛn*, *mo*, *wɔn* before the noun; contracted *m'*, *w'*, *n'*
  before a vowel (*w'anim*, *n'ani* [V-att WAX via map]).
- **Meaning and use:** possession and kinship; the same set builds place words (*ne so*,
  *ne nkyɛn*) and the reflexive (*ne ho*).
- **Typical errors:** everyone: hears *ne* (his/her) as *ne* (and); en: places the possessor
  after the noun in copied English "of" structures.
- **Teach and test:** family photos and "my/your" items; recognition of contracted forms in
  audio; apostrophe forms ' and ’ both accepted.

#### `noun-possession-associative` · A1 · grammar
- **Form:** possessor noun + possessed noun, no linker; the possessed noun's tone may change
  [I] (added by the resolver, 9 Dec 2026). The same order builds compounds and the place
  words (noun + *so*, *mu*, *anim*).
- **Meaning and use:** "Kofi's house", "the teacher's child"; family, home and names from the
  first lesson.
- **Typical errors:** en: looks for *'s*; es, fr, pt-BR: put the possessed noun first with a
  "de/of" word; hi: looks for a *kā*-type linker; zh-Hans: looks for 的.
- **Teach and test:** whose-is-it pictures; order tiles of two nouns; the tone change is heard,
  not graded. Mastery: correct order in typed recall and in one scene turn.
#### `copula-ye` · A1 · grammar
- **Form:** *yɛ*, negative *nyɛ*; with a prefix (*ɛyɛ*).
- **Meaning and use:** identity and class membership, and qualities with some adjectives;
  impersonal *ɛyɛ* for "it is (good, sweet, how much)".
- **Typical errors:** es, pt-BR: map ser/estar wrongly (location is not *yɛ*); en: uses *yɛ*
  for location and names.
- **Teach and test:** taught as one of four "be" verbs with a picture sort (who, where, name,
  this-is); mastery: right copula in fresh items.

#### `copula-wo-location-having` · A1 · grammar
- **Form:** *wɔ* (be at, have); negative *nni* for both; *wɔ hɔ* for existence.
- **Meaning and use:** location, possession and existence; the negative is suppletive.
- **Typical errors:** everyone: negates with *n-* + *wɔ* instead of *nni*; en: uses a "have"
  verb other than *wɔ*.
- **Teach and test:** positive/negative pairs by audio; picture questions about where and
  who has what. Posture verbs (`posture-verbs-location`) extend it at A2.

#### `copula-de-names` · A1 · grammar
- **Form:** *din* + *de*; the impersonal *wɔfrɛ* frame (they call) as an alternative.
- **Meaning and use:** names only; tied to day names (`akan-day-names`).
- **Typical errors:** en, es, fr: use *yɛ* for names; heritage: knows the chunk, not the
  analysis.
- **Teach and test:** chunk first; then name substitution; production in the
  self-introduction task.

#### `equative-ne` · A1 · grammar
- **Form:** *ne* between two noun phrases [V-att WAX via map: *Ɛno ne sika*].
- **Meaning and use:** identifying (this is X); distinct from *ne* "and, with" and from *ne*
  "his/her" by position and tone.
- **Typical errors:** everyone: confuses the three *ne* forms in listening.
- **Teach and test:** a three-way *ne* sorting task from audio; production in "this is my …"
  photo items.

#### `definite-no-indefinite-bi` · A1 · grammar
- **Form:** *no* after the whole noun phrase; *bi* (a certain, some).
- **Meaning and use:** *no* marks known or mentioned referents; bare nouns are generic or
  new; *bi* marks a specific unknown or "some". Both are among the three most frequent word
  forms in the WAXAL Akan transcripts [V computed, §4.5].
- **Typical errors:** fr, es, pt-BR, en: put the article first; zh-Hans, hi: omit *no* where a
  known referent needs it.
- **Teach and test:** first-mention/second-mention pairs; listening for *no* at the end of a
  noun phrase; production in short descriptions.

#### `demonstratives-yi-saa` · A1 · grammar
- **Form:** *yi*/*eyi* (this) after the noun; *no* after the noun also as "that" when
  pointing; *ɛno* (that one) alone; *saa* (so, such, like that; *saa* … *no*, that very …);
  *ha* (here), *hɔ* (there) [I].
- **Meaning and use:** pointing in shops and directions; *hɔ* is extremely frequent as "there"
  and in *wɔ hɔ*.
- **Typical errors:** en, es, fr: put the demonstrative before the noun; everyone: uses noun
  + *saa* for "that X" (resolver correction: *saa* is not the plain distal).
- **Teach and test:** point-and-name items; *ha*/*hɔ* listening; production in buying tasks.

#### `noun-plural-prefixes` · A1 · grammar
- **Form:** prefix changes (*o-*/*ɔ-* → *a-*, nasal *n-*/*m-*), *-foɔ* for people, many nouns
  unchanged; pairs such as *onipa*/*nnipa* [V-att WAX via map].
- **Meaning and use:** plural is optional after numbers and quantifiers [I]; learners need
  recognition more than production at first.
- **Typical errors:** en, es, fr, pt-BR: look for a suffix; zh-Hans: omits plural marking
  (often acceptable).
- **Teach and test:** learn the plural with each person noun on the card; recognition first;
  production for the 20 commonest people nouns.

#### `adjectives-after-noun` · A1 · grammar
- **Form:** noun + adjective + number + determiner (*no*/*yi*).
- **Meaning and use:** many property concepts are verbs instead (*ɛyɛ dɛ*, *ɔware*) [I];
  colour words come after the noun.
- **Typical errors:** en, zh-Hans, hi: adjective before noun; fr, es: determiner order.
- **Teach and test:** order tiles; describing pictured objects (colour and size are the top
  WAXAL content words [V computed]).

#### `habitual-present` · A1 · grammar
- **Form:** subject prefix + bare verb.
- **Meaning and use:** habits, states, general truths; with stative verbs (*nim*, *pɛ*, *te*)
  it is the natural present.
- **Typical errors:** en, es, fr, pt-BR: use it for "right now" (needs *re-*); hi: fine.
- **Teach and test:** "every day" versus "now" picture pairs; mastery: choosing bare verb
  versus *re-* correctly.

#### `progressive-re` · A1 · grammar
- **Form:** subject + *re-* + verb (*ɛredi* [V-att WAX via map]); before some roots realised
  differently in fast speech [I].
- **Meaning and use:** action in progress; with motion verbs also near future [I].
- **Typical errors:** en: overuses it for states; es, fr: underuses it.
- **Teach and test:** contrast with `habitual-present`; audio identification of *re-*.

#### `future-be` · A1 · grammar
- **Form:** *bɛ-*; *me-* + *bɛ-* → *mɛ-*.
- **Meaning and use:** future and prediction; plans.
- **Typical errors:** everyone: writes or hears *mɛ-* as a different prefix; confuses with the
  ventive *bɛ-* (come and) at A2.
- **Teach and test:** time-word anchors (tomorrow); contraction listening; production in
  plans.

#### `negation-nasal-prefix` · A1 · grammar
- **Form:** homorganic nasal *n-*/*m-* before the root, after the subject prefix.
- **Meaning and use:** alone it negates the habitual and the imperative; with *re-* it negates
  the progressive and the future (`future-negative`), with *a-* the past
  (`past-and-perfect-negation`) [I].
- **Typical errors:** everyone: drops the nasal in speech (it is a short syllabic nasal) and so
  says the positive; en: adds a separate "not" word.
- **Teach and test:** audio minimal pairs positive/negative; production with typed *m*/*n*
  choice (assimilation rule: *m* before labials).

#### `imperatives-tw` · A1 · grammar
- **Form:** bare verb; negative *n-* + verb; *ma yɛn-* for let's, as an unanalysed chunk (its
  analysis is `causative-ma`, B1); plural *mo-* [I].
- **Meaning and use:** commands are softened with *mepa wo kyɛw* to elders
  (`polite-requests`); bare commands to elders are rude.
- **Typical errors:** en: assumes "please" alone is enough; heritage: fine.
- **Teach and test:** positive commands first (bare verb, needs only `habitual-present`), then
  negative commands as a second step once `negation-nasal-prefix` is in; role-play with an
  elder flag.

#### `question-words-tw` · A1 · grammar
- **Form:** *ɛdeɛn*/*dɛn*, *hwan*, *ɛhe*, *daben*, *adɛn nti*, *sɛn*, *ahe*, *bɛn*; often
  fronted with *na*.
- **Meaning and use:** in situ or fronted with *na* (`focus-na`); *ahe* for prices.
- **Typical errors:** es, fr: expect inversion; everyone: mishears *ɛhe* and *ahe*.
- **Teach and test:** question-word-to-picture matching; price questions; production in
  information-gap tasks.

#### `yes-no-questions` · A1 · grammar
- **Form:** statement order with question intonation, optional final *anaa*; answers *aane*,
  *daabi*.
- **Meaning and use:** *anaa*: 8 tokens in 51,815 in the WAXAL Akan test transcripts
  [V computed]; the corpus is monologue picture description with almost no questions, so this
  does not measure question marking. How questions are marked is [I]: statement order, often
  a lengthened final vowel on a low or falling pitch (`question-intonation`).
- **Typical errors:** fr, es: inversion; en, es, fr, pt-BR: a final rise; zh-Hans: looks for a
  吗-type particle and over-uses *anaa*.
- **Teach and test:** statement versus question audio; answer with *aane*/*daabi*.

#### `locative-postpositions` · A1 · grammar
- **Form:** *wɔ* + noun + place noun: *so*, *mu*, *ase*, *akyi*, *anim*, *ho*, *nkyɛn*; in the
  WAXAL Akan test split *so*, *mu*, *ho*, *hɔ*, *akyi*, *anim* and *nkyɛn* rank in the top 40,
  *ase* 78 [V computed; ranks recomputed by the resolver].
- **Meaning and use:** body-part nouns as relational nouns (front = face, back = back).
- **Typical errors:** en, es, fr, pt-BR: put the place word before the noun; hi: easy
  (postpositions).
- **Teach and test:** scene descriptions (the WAXAL task type itself); recognition, then
  production of where-items.

#### `pe-want-se` · A1 · grammar
- **Form:** *pɛ* + noun; *pɛ sɛ* + clause with its own subject prefix.
- **Meaning and use:** wants and likes; the gateway to `complementiser-se`.
- **Typical errors:** en, es, fr: use a bare verb after *pɛ sɛ* without a subject prefix.
- **Teach and test:** "I want X / I want to Y" pairs; mastery: subject prefix inside the *sɛ*
  clause.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** about 300 core lemmas: people, objects, places, time; the top of the spoken list
  (§4.5), with pinned function words.
- **Frequency band:** WAXAL rank 1–500 after filtering, minus picture-task artefacts (§4.4).
- **Entry data:** citation form in Asante spelling, Akuapem variant, plural, tone pattern as a
  pitch line (audio), English-loan flag.
- **Teach and test:** picture cards with audio; recognition then recall; English loans used
  inside Twi (*table*, *car*, *phone* are frequent in WAXAL [V computed]) are accepted but not
  counted as Twi lemmas.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 1–100, *nnɔn* + number for clock time, prices in cedis.
- **Frequency band:** *baako* and *mmienu* are top-30 forms [V computed].
- **Entry data:** Asante and Akuapem forms (*mmienu*/*abien*, both attested in WAXAL [V
  computed]), the people-counting counterpart (`counting-people-forms`).
- **Teach and test:** listening to prices and times; English numbers accepted in answers.

#### `family-vocab` · A1 · vocabulary
- **Scope:** *maame*, *papa*/*agya*, *nua*, *ba*, *nana*, spouse words.
- **Frequency band:** *maame* rank 33 and *papa* rank 72 in the WAXAL Akan test split
  [V computed; corrected by the resolver].
- **Entry data:** note that *nua* covers sibling and cousin (`abusua-and-kinship`).
- **Teach and test:** family-tree items; heritage learners usually know these passively.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** staples (fufu, banku, kenkey, ampesi), *nkwan*, *nsuo*, fruit, drinks.
- **Frequency band:** *nsuo* top 60 [V computed]; dish names are culture-pinned, not
  frequency-ranked.
- **Entry data:** dish names keep their Twi spelling in English too.
- **Teach and test:** chop-bar ordering role-play; picture recognition.

#### `home-vocab` · A1 · vocabulary
- **Scope:** *fie*, *dan*, compound-house words, kitchen, yard, furniture (often English).
- **Entry data:** English loans (*table*, *chair*) flagged and accepted.
- **Teach and test:** room-picture labelling; listening for location of objects.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** *tuntum*, *fitaa*, *kɔkɔɔ* (the three core terms), colours named after things,
  English colour words.
- **Frequency band:** all three core terms are top-30 forms in WAXAL [V computed] (picture
  task bias).
- **Teach and test:** colour sorting; accept English colour words for green, blue and others.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts, especially those that build place words and feelings (*ani*, *anim*,
  *akyi*, *so*, *bo*, *tirim*, *nsa*, *ti*).
- **Entry data:** each entry links to its grammatical uses.
- **Teach and test:** picture labelling, then the place-word extension.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market (*dwam*, *gua*), lorry station, church, school, hospital, chop bar, *Nkran*.
- **Teach and test:** map tasks; listening to where someone is going.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *benkum*, *nifa*, straight ahead, near, far, turn.
- **Teach and test:** follow-the-route audio; production with pictured maps.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** trader, farmer (*akuafoɔ*), teacher, driver, nurse; *-ni* (one) and *-foɔ*
  (people); English job words accepted.
- **Teach and test:** picture matching; self-introduction slot.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** the seven day names; Akan month names for recognition; English months in use;
  rainy and dry seasons.
- **Entry data:** day names link to `akan-day-names`.
- **Teach and test:** calendar listening; production of days only.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** big, small, good, bad, hot, sweet, long, new, old; several are verbs in Twi [I].
- **Entry data:** whether the item is an adjective or a property verb; plural form where it
  exists (`adjective-plural-agreement`).
- **Teach and test:** opposites with pictures; production in descriptions.

#### `common-verbs` · A1 · vocabulary
- **Scope:** *yɛ*, *wɔ*, *kɔ*, *ba*, *di*, *nom*, *hunu*, *pɛ*, *ka*, *te*, *tumi*, *nim*, plus
  posture verbs from WAXAL's top 30 (*gyina*, *si*, *hyɛ*) [V computed].
- **Entry data:** root, past form, ventive/itive combinations, serial uses.
- **Teach and test:** action pictures; aspect prefixes added as they are taught.

#### `counting-people-forms` · A1 · vocabulary
- **Scope:** *baako*, *baanu*, *baasa* … for people.
- **Meaning and use:** ordinary numbers for things, these for people [I].
- **Typical errors:** everyone: uses ordinary numbers for people; zh-Hans: may expect a
  classifier.
- **Teach and test:** "how many children" items; sorting people versus thing counts.

#### `akan-day-names` · A1 · vocabulary
- **Scope:** fourteen names (male and female per weekday) and their variants.
- **Meaning and use:** identity, nicknames, first-meeting questions; culturally loaded, so
  taught with respect (AGY [I]).
- **Teach and test:** "born on which day" matching; production of one's own day name.

#### `open-vowels-e-o` · A1 · pronunciation
- **Contrast:** *e*/*ɛ* and *o*/*ɔ* as letters and sounds; the ATR system means each letter can
  cover two spoken qualities (§3.2).
- **Scoring:** transcript-only today (ASR output compared with the target spelling);
  phoneme-level scoring later.
- **Minimal-pair families:** mid-vowel pairs differing only in openness, by label (*kɔ*
  versus *ko* type) [I].
- **Teach and test:** audio discrimination, then typing ɛ/ɔ.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** the 22-letter Akan alphabet [I] with ɛ and ɔ, letter names, typing ɛ and ɔ.
- **Scoring:** spelling tasks; look-alike characters and chat stand-ins normalised (§3.6).
- **Teach and test:** dictation of names and places; keyboard setup screen for ɛ/ɔ.

#### `two-level-tones` · A1 · pronunciation
- **Contrast:** high versus low on each syllable, including syllabic nasals, and downstep (a
  high stepped down after a low), which the A1 pitch line already draws; lexical minimal pairs
  exist but tone is never written.
- **Scoring:** listening only; spoken tone feedback advisory (no validated scorer).
- **Teach and test:** pitch-line cards; same/different and odd-one-out audio items.

#### `digraph-consonants` · A1 · pronunciation
- **Contrast:** *ky*, *gy*, *hy*, *tw*, *dw*, *kw*, *hw*, *nw*, *ny* as single sounds;
  *tw*/*dw*/*hw* are rounded affricate/fricative sounds close to English ch, j, sh with lip
  rounding [I].
- **Scoring:** transcript-only today.
- **Teach and test:** read-aloud of names (*Kwadwo*, *Adwoa*); listening to *tw* versus *ky*.

#### `syllabic-nasals` · A1 · pronunciation
- **Contrast:** *m*, *n* as tone-bearing syllables (*mmienu*, *nnum*, negation, plurals);
  homorganic with the next consonant.
- **Scoring:** listening; production checked by transcript.
- **Teach and test:** count the syllables; positive/negative pairs.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** yes/no questions are typically marked by a sentence-final low or falling pitch
  with lengthening of the final vowel (sometimes analysed as a low-toned question morpheme),
  not a global or final rise [I; to check against DOL88 and Kügler's Akan intonation work].
- **Typical errors:** en, es, fr, pt-BR: a final rise.
- **Scoring:** listening only.
- **Teach and test:** statement versus question audio; production advisory. The reference
  voice's question audio is checked by the two AI reviewers against the description before any
  question-intonation item ships.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** meeting a relative, a classmate or an elder.
- **Frame by label:** name with *din* + *de*, day name, origin with *firi* and residence with
  *te* or *wɔ* as unanalysed chunks (analysed at A2 in `from-until-fi-kosi` and
  `posture-verbs-location`), job with *yɛ*.
- **Register boundary:** to elders, greet first and use a title; no bare first names.
- **Teach and test:** guided self-introduction; mastery: all four slots correct.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, football.
- **Frame by label:** *pɛ*, *ɛyɛ me dɛ* (chunk; spelling [V-att WAX via map], gloss [I]),
  negative with the nasal.
- **Register boundary:** neutral.
- **Teach and test:** picture preference items; free production.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** buying at a stall, chop bar, trotro fare.
- **Frame by label:** greet, ask the price with *ahe*, accept or say it is too much.
- **Register boundary:** greet before asking; titles for older sellers (*maame*, *auntie*).
- **Teach and test:** simulated stall with prices in cedis.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** greeting and commenting; saying what one did and liked.
- **Frame by label:** greeting formulas, emoji norms; two or three high-frequency past forms
  (root + the past length, e.g. the past of *kɔ*, *di*, *hunu*) as copied chunks for "what I
  did", recognition and copy only, analysed at A2 in `past-completive`; *ɛyɛ me dɛ* for "I
  liked" (resolver, 9 Dec 2026). *Ayekoo* (B1) appears only as a recognised chunk.
- **Register boundary:** chat spellings accepted when reading and writing (`informal-messages`).
- **Teach and test:** write a three-word comment; recognise chat spellings; copy a past chunk
  into a "what I did" comment.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, price, time or place to someone else.
- **Frame by label:** demonstrative + number, *ka* (say).
- **Register boundary:** English relay to non-speakers is fine.
- **Teach and test:** hear a price, tell it to a third person (two-step item).

#### `greetings-politeness` · A1 · register
- **Situation:** every encounter; greeting precedes any request.
- **Frame by label:** the *wo ho te sɛn* formula and answers, *medaase*, *mepa wo kyɛw*,
  *akwaaba*, leave-taking.
- **Register boundary:** greeting elders first and fully; the right hand.
- **Teach and test:** greeting sequences in role-play; mastery: correct order and responses.

#### `time-of-day-greetings` · A1 · register
- **Situation:** morning, afternoon, evening greetings.
- **Frame by label:** *maakye*, *maaha*, *maadwo* answered with *yaa* + a word chosen by the
  greeter's age and sex (*agya*, *ɛna*, *nua*).
- **Register boundary:** the response choice is socially marked; current youth usage is an
  open question (map judgement call 3).
- **Teach and test:** picture of the greeter → choose the response.

#### `respect-titles-and-elders` · A1 · register
- **Situation:** addressing elders and strangers.
- **Frame by label:** *Nana*, *agya*, *maame*, *wofa*, *auntie*, *opanin*, *owura*, *awuraa*.
- **Register boundary:** never a bare first name to an elder; heritage learners know this
  passively and need production practice.
- **Teach and test:** choose the title for a pictured person; role-play.

#### `twi-english-everyday-mixing` · A1 · register
- **Situation:** everyday speech with English nouns, numbers, technology words.
- **Frame by label:** English stems inside Twi frames (prefixes, determiners).
- **Register boundary:** accepted, never required; pure Twi never marked wrong.
- **Teach and test:** recognition of mixed captions; grading accepts both.

### A2

#### `past-completive` · A2 · grammar
- **Form:** lengthened final vowel of the root; in Asante, clause-final *-ɛ*/*-eɛ*
  (*kɔɔ*, *kɔeɛ*, *kaeɛ* [V-att WAX via map]); tone change on the subject prefix [I].
- **Meaning and use:** completed past events; the clause-final form appears when nothing
  follows the verb.
- **Typical errors:** everyone: hears no difference from the habitual; Akuapem-influenced
  input writes the final -e without -ɛ (accepted).
- **Teach and test:** time-anchored pairs (yesterday/every day); listening for vowel length;
  production with both clause-final and non-final forms.

#### `perfect-a` · A2 · grammar
- **Form:** *a-* before the root, third singular *wa-* (*wadi*, *agye din* [V-att WAX via map]).
- **Meaning and use:** completed with present relevance; with stative and posture verbs it
  gives a resulting state (has stood = is standing) (`posture-verbs-location`).
- **Typical errors:** en: maps to English "have" only; es, fr, pt-BR: confuses with the past.
- **Teach and test:** "already/just" contexts; state pictures; production contrasted with the
  past.

#### `past-state-na` · A2 · grammar
- **Form:** clause-initial *na* + a present, stative or progressive clause (*na* + *wɔ*, *na*
  + *re-* verb) [I] (added by the resolver, 9 Dec 2026).
- **Meaning and use:** "was doing", "was at", "had", "used to"; the only productive past for
  stative verbs like *wɔ* and *te*, and constant in narrative.
- **Typical errors:** everyone: reads clause-initial *na* as "and"; en, es, fr: put the past
  suffix on *wɔ*. Three *na* to tell apart: "and" between clauses (`conjunctions-tw`), focus
  after a fronted word (`focus-na`), and past-time *na* at the start of a clause with no
  fronted word.
- **Teach and test:** then-and-now picture pairs; a three-way *na* sorting task from text.
  Mastery: typed recall of *na* + progressive for "was doing" and one scene turn.
#### `past-and-perfect-negation` · A2 · grammar
- **Form:** negative past: subject + *a-* + nasal + root, no past suffix (*ma-n-kɔ* type);
  negative perfect: subject + nasal + root + the completive vowel (Asante *-eɛ* when
  clause-final). The *a-* and the suffix swap places relative to the positive forms (positive
  past = suffix, positive perfect = *a-*) [I] (map judgement call 1; resolver, 9 Dec 2026).
- **Meaning and use:** "didn't" and "haven't".
- **Typical errors:** everyone: negates the positive past form directly (nasal + root + past
  length); puts *a-* on the negative perfect by analogy with the positive perfect; listening
  confusion between the two negatives.
- **Teach and test:** audio-led; recognition before production; graded at prefix level
  (map "Aspect grading").

#### `future-negative` · A2 · grammar
- **Form:** *re-* + nasal + root (not *bɛ-* + nasal) [I].
- **Meaning and use:** "will not" and also "is not doing": the same form is the negative of the
  progressive; context and time words tell them apart [I].
- **Typical errors:** everyone: builds *bɛ-* + negative by analogy; reads every *re-N-* form as
  future and misses present-progressive negatives.
- **Teach and test:** positive/negative future pairs; production in refusals.

#### `immediate-future-rebe` · A2 · grammar
- **Form:** *rebɛ-* (*ɔrebɛkyere* [V-att WAX via map]).
- **Meaning and use:** about to, on the way to doing, intention.
- **Typical errors:** everyone: treats it as plain future.
- **Teach and test:** timeline items; listening for the double prefix.

#### `serial-verbs-basic` · A2 · grammar
- **Form:** verb + verb with one subject; *fa … bra* (bring) type. After a past first verb
  every verb carries the past; after a future (*bɛ-*) or progressive (*re-*) first verb the
  later verbs take the consecutive prefix *a-* [I]; negation by rule (`negation-in-serial-verbs`).
- **Meaning and use:** does the work of prepositions and of many compound English verbs.
- **Typical errors:** en, es, fr, pt-BR, hi: look for a preposition; everyone: puts *bɛ-* on
  every verb, or drops *a-* on the second verb after *bɛ-*/*re-*; zh-Hans: transfers well.
- **Teach and test:** serial chunks as vocabulary items first; then slot substitution;
  mastery: producing *fa* + *bra*/*kɔ* serials in fresh contexts.

#### `benefactive-ma` · A2 · grammar
- **Form:** main verb + object + *ma* + beneficiary.
- **Meaning and use:** doing for someone; polite requests (`polite-requests`).
- **Typical errors:** everyone: puts *ma* first (that is the causative, `causative-ma`).
- **Teach and test:** "do X for Y" pictures; contrast with causative at B1.

#### `instrumental-de` · A2 · grammar
- **Form:** *de* + instrument or moved thing + main verb.
- **Meaning and use:** with, using, and the thing being moved or given.
- **Typical errors:** en: expects "with" after the verb; confuses with copula *de* (names).
- **Teach and test:** tool pictures; sorting *de* uses; production.

#### `comparative-sen` · A2 · grammar
- **Form:** property verb + *sen*/*kyɛn* + standard; superlative *sen biara*; equality with
  *sɛ*/*te sɛ* (re-described 9 Dec 2026).
- **Meaning and use:** comparing prices, sizes, people.
- **Typical errors:** en, es, fr: look for a "more" word; zh-Hans: 比-order transfer.
- **Teach and test:** pairs of pictured items; production in shopping comparisons.

#### `conjunctions-tw` · A2 · grammar
- **Form:** *ne* (nouns), *na* (clauses), *nso* (also; rank 5 in WAXAL Akan test [V computed]),
  *nanso*, *anaa*, *enti*.
- **Meaning and use:** noun and clause coordination are different words.
- **Typical errors:** en, es, fr: join clauses with *ne*.
- **Teach and test:** sorting noun versus clause joins; gap fills.

#### `complementiser-se` · A2 · grammar
- **Form:** *sɛ* after say, know, think, want.
- **Meaning and use:** also starts conditions (*sɛ … a*) and comparisons; context tells.
- **Typical errors:** everyone: omits the subject prefix in the following clause.
- **Teach and test:** say/think frames; production with a full clause.

#### `modals-tumi-ese-se` · A2 · grammar
- **Form:** *tumi* + verb; *nim* + verb (know how to); impersonal *ɛsɛ sɛ* + clause; *ɛnsɛ
  sɛ*; *hia* (need) and *ɛhia sɛ* (it is necessary that) [I] (resolver, 9 Dec 2026).
- **Meaning and use:** ability, possibility, permission (*tumi*); learned skill (*nim*);
  obligation (*ɛsɛ sɛ*); need and necessity (*hia*, *ɛhia sɛ*).
- **Typical errors:** en: uses *tumi* for "must"; es, fr: put the subject before *ɛsɛ*.
- **Teach and test:** rules-and-ability items; production in advice.

#### `impersonal-wo-passive` · A2 · grammar
- **Form:** third plural *wɔ-* + verb with the patient as object.
- **Meaning and use:** the standard passive equivalent; news uses it constantly.
- **Typical errors:** en, es, fr: look for a passive auxiliary; misread *wɔ-* as a real "they".
- **Teach and test:** news-headline recognition; translation-choice items.

#### `itive-ventive-prefixes` · A2 · grammar
- **Form:** *kɔ-* (go and) and *bɛ-* (come and) before the root (*kɔhwɛ*, *akɔto*).
- **Meaning and use:** direction of an errand; *bɛ-* overlaps in form with the future [I].
- **Typical errors:** everyone: reads ventive *bɛ-* as future.
- **Teach and test:** errand pictures; contextual disambiguation items.

#### `possessive-dea` · A2 · grammar
- **Form:** possessor + *dea*/*deɛ*.
- **Meaning and use:** mine, yours, Kofi's; shares a form with topic *deɛ* (`topic-dee`).
- **Typical errors:** everyone: confuses with topic *deɛ* later.
- **Teach and test:** "whose is it" items.

#### `reflexive-ho` · A2 · grammar
- **Form:** possessive + *ho* (myself); reciprocal with plural possessive + *ho*, often repeated
  (re-described 9 Dec 2026).
- **Meaning and use:** reflexive, emphatic self, and the *ho* of the greeting formula.
- **Typical errors:** en: drops the possessive; es, fr: look for a clitic *se*.
- **Teach and test:** washing/dressing pictures; reciprocal picture pairs.

#### `quantifiers-tw` · A2 · grammar
- **Form:** *nyinaa*, *biara*, *pii*, *kakra*, *bi*, after the noun phrase.
- **Meaning and use:** re-levelled B1 → A2 (9 Dec 2026): needed for shopping and description;
  *nyinaa* is top 40 and *bebree* (many) top 20 in WAXAL [V computed].
- **Typical errors:** en, es, fr: put the quantifier first.
- **Teach and test:** quantity pictures; order tiles.

#### `posture-verbs-location` · A2 · grammar
- **Form:** *gyina* (stand), *si* (be placed, stand of things), *te* (sit, live), *da* (lie),
  *hyɛ* (be inside, wear) with aspect prefixes, plus a place noun; reduplicated *sisi*,
  *gyinagyina* for many. Word-form counts: *gyina*, *si*, *te*, *hyɛ* are top-30 word forms
  in the WAXAL Akan test transcripts [V computed]; senses are not disambiguated (*te* also
  "hear" and *te sɛ*; *si* also "build"; *hyɛ* also "wear", "order", "start"), and the corpus
  is picture description, which inflates location talk.
- **Meaning and use:** added 9 Dec 2026. *wɔ* is the neutral form; a posture verb is the more
  specific and often more natural choice for physical position [I].
- **Typical errors:** everyone: uses *wɔ* only, which is correct but less specific.
- **Teach and test:** scene descriptions; choose the posture verb for a pictured object.

#### `indefinite-pronouns-tw` · A2 · grammar
- **Form:** *obi*, *biribi*, *baabi*; *-biara* forms; with negated verb = nobody, nothing,
  nowhere; *hwee*, *da* with negation (added 9 Dec 2026).
- **Meaning and use:** negative concord with the verb: the verb must be negative.
- **Typical errors:** en: double negative feels wrong and is avoided; es, fr, pt-BR: transfer
  well (negative concord).
- **Teach and test:** "nobody came / nothing" items; production with negative verb.

#### `from-until-fi-kosi` · A2 · grammar
- **Form:** *fi*/*firi* + source; *kɔsi* + limit; for place and time (added 9 Dec 2026).
- **Meaning and use:** routes, opening hours, origin; *firi* is the Asante spelling the map
  uses, *fi* Akuapem, both accepted.
- **Typical errors:** everyone: looks for "from/to" prepositions.
- **Teach and test:** timetable and route items.

#### `frequency-and-duration-tw` · A2 · grammar
- **Form:** *da biara*, *ɛtɔ da*, *mprɛ* + number; number + time unit with *kyɛ*/*di*; *nnɛ*,
  *ɛnnɛra*, *ɔkyena* (added 9 Dec 2026).
- **Meaning and use:** routines and plans.
- **Typical errors:** en: puts frequency words at the start mechanically (often fine).
- **Teach and test:** routine diaries; listening for how often.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** cedis, pesewas (*sidi*, *mpɛsewa* [V-att WAX via map]), old-cedi counting in
  thousands, change, discount.
- **Frequency band:** domain pinned; price words from pool transcripts later.
- **Teach and test:** decode old-cedi amounts; buying simulations.

#### `big-numbers-and-years` · A2 · vocabulary
- **Scope:** tens, *ɔha*, *apem*, years; ordinals with *di kan* and *ɛtɔ so* (re-described).
- **Entry data:** Akuapem/Asante number variants; English accepted for long numbers.
- **Teach and test:** listening to years and prices.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** trotro, taxi, lorry station, mate, fare, stop here (*car*, *lorry*, *motor* occur
  as English loans in WAXAL [V computed]).
- **Teach and test:** trotro role-play.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness (*yareɛ*), pain, hospital, pharmacy, body-part complaints.
- **Teach and test:** symptom description with body-part frames.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** waking, bathing, eating, work, school, sleep.
- **Teach and test:** routine sequencing with `frequency-and-duration-tw`.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football (Black Stars, Asante Kotoko), music, church and funeral social life.
- **Teach and test:** match-commentary listening (slow).

#### `describing-people` · A2 · vocabulary
- **Scope:** tall, short, fat, thin, character words; plural adjective forms recognised
  (*atenten*).
- **Teach and test:** describe a pictured person.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** body-part feeling expressions as fixed chunks: *ani agye* (spelling attested as
  *n'ani agye* [V-att WAX via map]); *bo afu* and *werɛ ahow* [I], pending attestation in
  Okiri's captions or a cited source before they ship.
- **Teach and test:** emotion pictures → chunk; perfect aspect in the chunk noticed.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** folktale and farm animals, trees (*nnua* top 100 [V computed]), river, forest.
- **Teach and test:** picture recognition; Ananse story characters.

#### `clothing-vocab` · A2 · vocabulary
- **Scope:** *ataade*, *ntoma* (both top 100 [V computed]), kente, wearing with *hyɛ*.
- **Teach and test:** describe what people wear (the WAXAL picture task genre).

#### `weather-vocab` · A2 · vocabulary
- **Scope:** sun, rain, heat, cold, wind as radio and conversation say them.
- **Teach and test:** weather-report listening.

#### `vowel-harmony-atr` · A2 · pronunciation
- **Contrast:** advanced versus retracted tongue-root vowel sets; prefix vowels agree with the
  root (*o-*/*ɔ-*, *e-*/*ɛ-*).
- **Scoring:** recognition and spelling choice; transcript-only.
- **Teach and test:** pick the prefix vowel for a root by ear.

#### `palatalisation-and-labialisation` · A2 · pronunciation
- **Contrast:** *k*, *g*, *h* before front vowels; rounded *tw*, *dw*, *hw* in Asante.
- **Scoring:** transcript-only.
- **Teach and test:** listening drills with names and common words.

#### `contractions-in-fast-speech` · A2 · pronunciation
- **Contrast:** *mɛ-* from *me-bɛ-*; *m'*, *w'*, *n'*; vowel loss across word boundaries.
- **Scoring:** listening; written contractions accepted with either apostrophe.
- **Teach and test:** full-versus-fast audio pairs.

#### `grammatical-tone` · A2 · pronunciation
- **Contrast:** forms differing only in tone: some aspect and negative forms, the optative
  against the negative, the third plural *wɔ-*/*wo-* against second singular *wo-* before
  advanced-root verbs [I]. Re-levelled B1 → A2 by the resolver (9 Dec 2026): A2
  `past-and-perfect-negation` now depends on it.
- **Scoring:** listening only.
- **Teach and test:** minimal-pair families by label (negative versus optative; habitual
  versus past where length is short; *wo-* you versus *wo-* they).

#### `everyday-connectors` · A2 · phrasing
- **Situation:** short narratives and messages.
- **Frame by label:** *na*, *afei*, *enti*, *nanso*, *ɛfiri sɛ*.
- **Register boundary:** neutral.
- **Teach and test:** join two pictured events.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting to a party, church, funeral, football.
- **Frame by label:** *ma yɛn-* (let's), future *bɛ-*, time and place words.
- **Register boundary:** declining an elder's invitation needs indirectness.
- **Teach and test:** arrange a meeting in role-play.

#### `online-transactions` · A2 · phrasing
- **Situation:** mobile money (MoMo), ordering online.
- **Frame by label:** mixed Twi-English money talk.
- **Register boundary:** English terms are normal here.
- **Teach and test:** read a MoMo-style message; reply.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on an announcement.
- **Frame by label:** *ka sɛ* + clause.
- **Register boundary:** neutral.
- **Teach and test:** listen and relay in one line.

#### `group-task-language` · A2 · phrasing
- **Situation:** planning a family event or a class task.
- **Frame by label:** suggestions with *ma yɛn-*, *ɛsɛ sɛ*, asking opinions.
- **Register boundary:** elders speak first in family settings.
- **Teach and test:** group-planning simulation.

#### `polite-requests` · A2 · register
- **Situation:** asking for help or goods.
- **Frame by label:** *mepa wo kyɛw*, *mesrɛ wo*, benefactive *ma*.
- **Register boundary:** asking through an intermediary for big requests.
- **Teach and test:** request role-play with elder and peer variants.

#### `informal-messages` · A2 · register
- **Situation:** WhatsApp and comments.
- **Frame by label:** chat spellings (*3* for ɛ; plain e/o), English mixing.
- **Register boundary:** read and write either way; Okiri never writes chat spellings itself.
- **Teach and test:** decode chat-spelled messages (*3*-spellings occur in WAXAL transcripts
  too: 88 tokens in train [V computed, recount by reviewer B; counts drift by ±2 with the
  tokeniser]).

#### `left-hand-etiquette` · A2 · register
- **Situation:** giving, receiving, pointing, waving.
- **Frame by label:** the apology formula when the left hand cannot be avoided [I].
- **Register boundary:** strong rule with elders.
- **Teach and test:** culture-scenario choice items.

#### `visiting-and-hospitality` · A2 · register
- **Situation:** arriving at a house.
- **Frame by label:** *agoo*/*amee*, *akwaaba*, water offered, stating the mission after
  greetings.
- **Register boundary:** mission before greetings is rude.
- **Teach and test:** visit role-play sequence.

### B1

#### `relative-clauses-a-no` · B1 · grammar
- **Form:** head noun + *a* + clause + *no*; a resumptive pronoun where the relativised role
  is not subject [I] (*asɛm a ɔkaeɛ no* [V-att WAX via map]).
- **Meaning and use:** also the source of the clause-final *a* in conditions and "when"
  clauses; *no* closes the relative.
- **Typical errors:** en, es, fr: forget the closing *no*; hi: tries a correlative.
- **Teach and test:** bracket-the-relative reading items; combine two clauses.

#### `focus-na` · B1 · grammar
- **Form:** focused constituent + *na* + clause; question words fronted with *na*.
- **Meaning and use:** contrast, correction, answers to wh-questions; very common on radio.
- **Typical errors:** everyone: reads *na* as "and"; en: uses stress only.
- **Teach and test:** question-answer pairs where the answer is focused; correction tasks.

#### `topic-dee` · B1 · grammar
- **Form:** constituent + *deɛ* at the start.
- **Meaning and use:** "as for", contrastive topic; shares form with possessive *deɛ*.
- **Typical errors:** everyone: over-uses it as a filler.
- **Teach and test:** contrast two people's preferences.

#### `conditionals-se-a` · B1 · grammar
- **Form:** *sɛ* + clause + *a*, then the main clause.
- **Meaning and use:** real conditions and "whenever".
- **Typical errors:** everyone: drops the closing *a*.
- **Teach and test:** if-then picture chains.

#### `counterfactual-anka` · B1 · grammar
- **Form:** *anka* in the main clause, often with a *sɛ … a* condition.
- **Meaning and use:** would, would have; also polite wishes [I].
- **Typical errors:** en: tries to mark tense alone; es, fr: look for a conditional ending.
- **Teach and test:** regret and hypothetical scenarios.

#### `reported-speech-se` · B1 · grammar
- **Form:** *ka sɛ*, *bisa sɛ* + clause; pronoun shift; indirect questions inside.
- **Meaning and use:** relaying talk, gossip, news.
- **Typical errors:** everyone: forgets pronoun shift.
- **Teach and test:** relay an elder's words to a relative.

#### `consecutive-clauses` · B1 · grammar
- **Form:** in a series or chain whose first verb is future, progressive or another non-past
  form, the following verbs take the consecutive prefix *a-* (the *bɛ-* … *a-* and *re-* …
  *a-* patterns); after a past first verb each verb carries the past [I]; *na* links story
  clauses (*na ɔyii ne nsa* [V-att WAX via map]). Corrected by the resolver (9 Dec 2026).
- **Meaning and use:** narrative chaining and plans ("will go and eat").
- **Typical errors:** everyone: drops *a-* on the second verb after *bɛ-*/*re-*; puts *bɛ-* on
  every verb; drops the past on later verbs after a past first verb.
- **Teach and test:** retell a four-picture story (past chain) and describe a plan (future
  chain). Mastery: *a-* typed on the second verb of a future chain in recall, and one scene
  turn.

#### `negation-in-serial-verbs` · B1 · grammar
- **Form:** negation on each verb of the series, or on the first only, by construction [I].
- **Meaning and use:** negative serial actions.
- **Typical errors:** everyone: negates only the first verb.
- **Teach and test:** audio recognition; production deferred to mastery probes.

#### `adverbial-clauses` · B1 · grammar
- **Form:** *berɛ a* (when), *ɛfiri sɛ*, *ɛsiane sɛ* (because), *ansa na* (before), … *akyi*
  (after).
- **Meaning and use:** time and cause.
- **Typical errors:** en, fr: look for a single conjunction for "after".
- **Teach and test:** connect events on a timeline.

#### `optative-subjunctive` · B1 · grammar
- **Form:** *n-* form of the verb after a subject (third-person command, wish).
- **Meaning and use:** blessings, "let him", after *ma* in the causative.
- **Typical errors:** everyone: hears it as a negative (same nasal) [I]; tone tells them
  apart.
- **Teach and test:** blessing formulas recognition; contrast with negative by audio.
  Productive evidence does not depend on tone: the learner chooses or types the *n-* form in a
  blessing or "let him" frame where only the optative reading fits (a Text scene or typed
  context). If the owner rejects that, the concept joins the recognition-only exemption
  request (§5).

#### `causative-ma` · B1 · grammar
- **Form:** *ma* + causee + optative verb (added 9 Dec 2026).
- **Meaning and use:** make, let, cause; told apart from benefactive *ma* after a verb.
- **Typical errors:** everyone: confuses the two *ma*; en: uses a bare verb after *ma*.
- **Teach and test:** "make him go / let her eat" pictures; sorting the two *ma*. Productive
  evidence: *ma* + causee + verb typed in a context where only the causative fits (word order
  decides, not tone).

#### `purpose-clauses-tw` · B1 · grammar
- **Form:** *sɛdeɛ* + future/optative; *ama*; ventive/itive prefixes (added 9 Dec 2026).
- **Meaning and use:** in order to, so that; result.
- **Typical errors:** en: uses *sɛ* alone for purpose.
- **Teach and test:** reasons for actions; production in plans.

#### `verbal-nouns-tw` · B1 · grammar
- **Form:** *a-*/*n-* prefix + root, sometimes doubled or suffixed (*adesua* [V-att WAX via
  map]; *adidi* [I]) (added 9 Dec 2026). *adwuma* is not a transparent derivation in current
  use and is listed under `work-and-study-vocab` only (resolver).
- **Meaning and use:** the act or result; fills the infinitive's role.
- **Typical errors:** en, es, fr: look for an infinitive.
- **Teach and test:** match verb to verbal noun; recognition first.

#### `sentence-final-particles-tw` · B1 · grammar
- **Form:** *o*/*oo*, *ɛ*, tag *anaa*; hearsay *wɔse* (added 9 Dec 2026).
- **Meaning and use:** softening, urging, attitude; tone and length carry meaning.
- **Typical errors:** everyone: omits them (sounds curt) or over-uses *oo*.
- **Teach and test:** listening to attitude; recognition before production.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** trade, farming, school words; English office words accepted.
- **Teach and test:** job-interview listening.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** English loans inside Twi grammar (*phone*, *laptop*, *TV* frequent in WAXAL
  [V computed]) and the few Twi terms (*intanɛt* [V-att AKN via map]).
- **Teach and test:** mixed-caption recognition.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** rent, compound house, landlord (*fie wura*), land.
- **Teach and test:** landlord complaint scenario.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** Ghana Card, forms, bank, MoMo, assembly; mostly English.
- **Teach and test:** form-filling with Twi instructions.

#### `ideophones-and-intensifiers` · B1 · vocabulary
- **Scope:** *paa*, *koraa*, *yie*, *dodo*; ideophones tied to one predicate each
  (*dennennen* [V-att WAX via map]).
- **Entry data:** which predicate each ideophone collocates with; tone and lengthening.
- **Teach and test:** match ideophone to verb or adjective; never invent new ideophones.

#### `abusua-and-kinship` · B1 · vocabulary
- **Scope:** *abusua*, *wofa*, *nua* for siblings and cousins, matrilineal reckoning.
- **Teach and test:** family-tree reasoning items.

#### `life-events-vocab` · B1 · vocabulary
- **Scope:** *ayie*, *aware*, naming ceremony; what is said at each.
- **Teach and test:** funeral-announcement listening.

#### `nasalised-vowels` · B1 · pronunciation
- **Contrast:** oral versus nasal vowels, often unwritten.
- **Scoring:** transcript-only; perception items. Production route: Say-it lines with
  word-level intelligibility feedback, advisory; `cando.b1.phonology` is evidenced receptively
  in tw (map "Proving content" 7).
- **Teach and test:** same/different audio.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** conversation and radio.
- **Frame by label:** *ɛhɛ*, *saa?*, *na …*, *wate?*.
- **Register boundary:** informal; fewer with elders.
- **Teach and test:** spot fillers in radio clips.

#### `idioms` · B1 · phrasing
- **Situation:** feelings and character talk.
- **Frame by label:** body-part idioms (*ani*, *bo*, *tirim*, *ano*), attested only.
- **Register boundary:** neutral.
- **Teach and test:** idiom-to-meaning matching from captions.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame by label:** *afei*, *na*, *ɛno akyi*, consecutive clauses.
- **Register boundary:** neutral.
- **Teach and test:** retell a short clip.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussion with peers.
- **Frame by label:** *me deɛ*, *misusu sɛ*, *ɛyɛ me sɛ* + reason.
- **Register boundary:** opinions to elders are softened (`indirectness-and-face`).
- **Teach and test:** opinion with reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons.
- **Frame by label:** *ɛfiri sɛ*, *ɛsiane sɛ*, *enti*, *ɛno nti*.
- **Register boundary:** neutral.
- **Teach and test:** cause-effect pairs.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** trotro mate, seller, landlord.
- **Frame by label:** greet, state the problem, request.
- **Register boundary:** avoid direct blame with elders.
- **Teach and test:** complaint role-play.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans.
- **Frame by label:** future *bɛ-*, *pɛ sɛ*, formula *Sɛ Nyame pɛ a*.
- **Register boundary:** religious add-on is common, not required.
- **Teach and test:** talk about plans.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments under Ghanaian videos.
- **Frame by label:** praise, banter, mixed spelling.
- **Register boundary:** banter is not for elders' posts.
- **Teach and test:** reply to a comment thread.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** short news or radio item.
- **Frame by label:** reported speech, main points.
- **Register boundary:** neutral.
- **Teach and test:** three-point summary in Twi or English.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying.
- **Frame by label:** *wate?*, asking what a word means, asking for repetition (re-described
  9 Dec 2026).
- **Register boundary:** neutral.
- **Teach and test:** clarification role-play.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Twi-speaking elder and an English-speaking relative.
- **Frame by label:** reported speech with respect terms.
- **Register boundary:** keep the elder's titles in the relay.
- **Teach and test:** two-party mediation simulation.

#### `market-bargaining` · B1 · phrasing
- **Situation:** haggling.
- **Frame by label:** ask for reduction, seller routines, closing.
- **Register boundary:** friendly; titles for older sellers.
- **Teach and test:** bargaining simulation.

#### `formal-register` · B1 · register
- **Situation:** elders, chiefs, officials.
- **Frame by label:** fuller forms, titles, less English, indirect requests.
- **Register boundary:** contrast with peer talk.
- **Teach and test:** register-choice items.

#### `code-switching-register` · B1 · register
- **Situation:** Accra and youth speech versus ceremonies.
- **Frame by label:** where English insertion is normal and where plain Twi is expected.
- **Register boundary:** heavy English flagged in formal items, never failed.
- **Teach and test:** appropriateness judgements.

#### `condolence-and-congratulation` · B1 · register
- **Situation:** funerals, achievements, holidays.
- **Frame by label:** *ayekoo* and its answer, *damirifa due*, *afenhyia pa*.
- **Register boundary:** condolence formulas are obligatory at funerals.
- **Teach and test:** match formula to occasion.

#### `religious-expressions-in-speech` · B1 · register
- **Situation:** everyday speech.
- **Frame by label:** *Nyame adom*, *Nyame nhyira wo*, *Awurade* (*awurade*, *onyankopɔn*
  [V-att FW2 via map]).
- **Register boundary:** taught as culture, not devotion; productive use optional.
- **Teach and test:** recognition in clips.

### B2

#### `verb-reduplication` · B2 · grammar
- **Form:** doubled root (*guguu*, *tiatiaa*, *gyinagyina* [V-att WAX via map]; *sisi*,
  *gyinagyina* in WAXAL top 100 [V computed]).
- **Meaning and use:** repeated, distributed or intense action; plural subjects or objects.
- **Typical errors:** everyone: doubles any verb freely; only attested doublings are taught.
- **Teach and test:** single versus many pictures; recognition first.

#### `adjective-plural-agreement` · B2 · grammar
- **Form:** plural adjective forms or doubling (*akɛseɛ*, *atenten*, *nketenkete* [V-att WAX
  via map]).
- **Meaning and use:** optional agreement with plural nouns.
- **Typical errors:** es, fr, pt-BR: over-apply agreement; en: never apply it.
- **Teach and test:** recognition; production for the commonest five adjectives.

#### `complex-serial-constructions` · B2 · grammar
- **Form:** three or more verbs (*de* … *kɔ* … *ma*) for purpose, direction and result.
- **Meaning and use:** natural narration and instructions.
- **Typical errors:** everyone: breaks the series into separate clauses (understandable).
- **Teach and test:** describe a process; order-the-verbs tiles.

#### `emphasis-particles` · B2 · grammar
- **Form:** *ara*, *mpo*, *deɛ*, *koraa*; *saa ara* [V-att WAX via map].
- **Meaning and use:** exactly, even, as for, at all.
- **Typical errors:** everyone: misplaces them.
- **Teach and test:** meaning-shift listening items.

#### `aspect-choice-in-narrative` · B2 · grammar
- **Form:** choosing past, perfect, progressive, consecutive.
- **Meaning and use:** native narration mixes them where English uses one past.
- **Typical errors:** en, es, fr: single past everywhere.
- **Teach and test:** compare learner retelling with native transcript choices.

#### `akuapem-variant-recognition` · B2 · grammar
- **Form:** Akuapem spellings and forms (*abien*/*mmienu*, *fi*/*firi*, final -e without -ɛ);
  *abien* (35) and *fi* (21) occur in the WAXAL Akan test transcripts [V computed].
- **Meaning and use:** church, books, some media. **Recognition only.**
- **Typical errors:** heritage learners with Akuapem families: marked wrong elsewhere; Okiri
  always accepts.
- **Teach and test:** match variant pairs; listening and reading only (exemption request,
  map "Proving content" 1).

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** report, government, police, court; *kaseɛbɔ* [V-att AKN via map].
- **Teach and test:** radio-news listening.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** parties, elections, parliament, *Ɔmampanin* [V-att WAX via map].
- **Teach and test:** news summaries.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** trade, inflation, cocoa, the cedi.
- **Teach and test:** market-report listening.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, galamsey, water pollution, health science.
- **Teach and test:** explainer clips.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** highlife, hiplife, drill, Kumawood, kente, adinkra, festivals.
- **Teach and test:** culture-clip comprehension.

#### `word-building` · B2 · vocabulary
- **Scope:** *-ni*/*-foɔ* agents, abstract nouns, compounds, *-ba* (member of).
- **Entry data:** derivation links in the lexicon.
- **Teach and test:** derive and recognise.

#### `chieftaincy-and-tradition-vocab` · B2 · vocabulary
- **Scope:** *ɔhene*, *ɔhemmaa*, Asantehene, stool, *ɔkyeame*, festivals.
- **Teach and test:** news about chiefs; respect framing.

#### `downstep-and-sentence-melody` · B2 · pronunciation
- **Contrast:** successive highs step down after a low; sentence-level pitch lowering.
- **Scoring:** listening; production advisory (Say-it with an AI-judged prosody note, not
  evidence); `cando.b2.phonology` evidenced receptively (map "Proving content" 7).
- **Teach and test:** pitch-line comparison of phrase pairs.

#### `argument-connectors` · B2 · phrasing
- **Situation:** debate and opinion pieces.
- **Frame by label:** listing, contrast, conclusion connectors.
- **Register boundary:** broadcast versus conversational connectors.
- **Teach and test:** structure a short argument.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** radio panel style.
- **Frame by label:** claim, reason, proverb-backed close (recognition at B2).
- **Register boundary:** formal.
- **Teach and test:** outline then speak.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** *ebia*, *ɛte sɛ*.
- **Register boundary:** expected with elders.
- **Teach and test:** soften a blunt claim.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with an elder or peer.
- **Frame by label:** acknowledge, soften, indirect contrary view.
- **Register boundary:** direct contradiction of elders is avoided.
- **Teach and test:** disagreement role-play.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** although, even if.
- **Frame by label:** *nanso*, *mpo*, *sɛ … mpo a*.
- **Register boundary:** neutral.
- **Teach and test:** concessive joins.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying one's own point.
- **Frame by label:** "what I mean is" frame with *kyerɛ*.
- **Register boundary:** neutral.
- **Teach and test:** restate a point.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** radio discussion to English or the reverse.
- **Frame by label:** reported speech plus connectors.
- **Register boundary:** keep speakers' titles.
- **Teach and test:** mediation item with a radio clip.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** family or group meeting.
- **Frame by label:** inviting views, giving the floor.
- **Register boundary:** seniority order.
- **Teach and test:** chair a short discussion.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats, shared tasks.
- **Frame by label:** mixed Twi-English coordination.
- **Register boundary:** informal.
- **Teach and test:** resolve a chat misunderstanding.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed pairs (*bɔ mmɔden*, *gye din*, *di dwuma*).
- **Frame by label:** verb + noun units stored as phrases.
- **Register boundary:** neutral.
- **Teach and test:** collocation matching; production.

#### `proverbs-recognition` · B2 · phrasing
- **Situation:** proverbs in speech and radio.
- **Frame by label:** introducing formulas; gist; *ɛbɛ*.
- **Register boundary:** **recognition only** at B2.
- **Teach and test:** proverb-to-gist matching; proverbs from Rattray's *Ashanti Proverbs*
  (1916) in modernised spelling after two independent AI reviewer passes, with unresolved
  items logged [V-doc: content-sources african-creole §7].

#### `following-radio-call-ins` · B2 · phrasing
- **Situation:** Twi talk radio.
- **Frame by label:** caller openings, host turns, fillers.
- **Register boundary:** fast, mixed speech.
- **Teach and test:** comprehension of real clips (own ASR captions).

#### `professional-writing-register` · B2 · register
- **Situation:** notices, letters, announcements in Twi.
- **Frame by label:** narrow genre; much formal writing is English.
- **Register boundary:** formal.
- **Teach and test:** write a short notice.

#### `broadcast-twi-register` · B2 · register
- **Situation:** news on radio, TV, akannews.com.
- **Frame by label:** Twi terms where speech uses English.
- **Register boundary:** formal.
- **Teach and test:** match broadcast and everyday terms.

#### `indirectness-and-face` · B2 · register
- **Situation:** refusals, requests, sensitive topics.
- **Frame by label:** intermediaries, proverbs, hedges.
- **Register boundary:** core Akan politeness (OBENG [I]).
- **Teach and test:** choose the appropriate indirect response.

### C1

#### `narrative-consecutive-chains` · C1 · grammar
- **Form:** long consecutive chains; opening and closing formulas of anansesɛm.
- **Meaning and use:** storytelling.
- **Typical errors:** everyone: drops the consecutive *a-* after a future or progressive
  opener; breaks the chain into separate sentences (understandable).
- **Teach and test:** retell an Ananse tale from Rattray (1930) in modernised spelling, after
  two independent AI reviewer passes with unresolved items logged.

#### `biblical-and-literary-forms-recognition` · C1 · grammar
- **Form:** Akuapem-based Bible and literary forms (*Onyankopɔn* [V-att FW2 via map]).
- **Meaning and use:** most written Twi online is religious [V-doc: map, FineWeb-2 82%].
  **Recognition only.**
- **Typical errors:** learners copy Bible register into speech.
- **Teach and test:** reading comprehension only.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** abstract nouns in broadcasting and education; many English.
- **Teach and test:** explainer clips.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** working stock of common proverbs, adinkra meanings, music and film references.
- **Teach and test:** reference recognition in clips.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms; Twi versus English word choice.
- **Teach and test:** choose the precise word.

#### `youth-and-street-slang-recognition` · C1 · vocabulary
- **Scope:** Kumasi/Accra slang, Pidgin words, drill vocabulary. **Recognition only.**
- **Teach and test:** lyric and skit comprehension.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** pitch range, lengthening, ideophone delivery.
- **Scoring:** listening items are the evidence; Say-it delivery gets an advisory AI prosody
  note; `cando.c1.phonology` evidenced receptively (map "Proving content" 7).
- **Teach and test:** imitate storytelling delivery.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** radio debate.
- **Frame by label:** argument + proverb close.
- **Register boundary:** proverb use with seniors needs care.
- **Teach and test:** persuasive turn.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining a proverb, day name, funeral custom.
- **Frame by label:** explanation frames.
- **Register boundary:** respectful.
- **Teach and test:** explain to an outsider.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural idiom use.
- **Frame by label:** attested idioms only.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous use in conversation tasks.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy and teasing.
- **Frame by label:** understatement, teasing formulas.
- **Register boundary:** not with elders.
- **Teach and test:** interpret ironic clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame by label:** summarising, weighing views.
- **Register boundary:** seniority.
- **Teach and test:** steer a discussion.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** anansesɛm and anecdotes.
- **Frame by label:** formulas, audience interjections, songs.
- **Register boundary:** performance genre.
- **Teach and test:** tell a short tale.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** Twi radio plus English print plus social media.
- **Frame by label:** combining accounts.
- **Register boundary:** neutral.
- **Teach and test:** synthesis task.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** Kumawood comedy.
- **Frame by label:** wordplay, tone play.
- **Register boundary:** insults as jokes are recognition only.
- **Teach and test:** explain a joke.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long written text.
- **Frame by label:** connectors, reference.
- **Register boundary:** written.
- **Teach and test:** link a paragraph.

#### `proverbs-in-use` · C1 · phrasing
- **Situation:** advising, closing an argument.
- **Frame by label:** introducing formulas + attested proverb.
- **Register boundary:** who may use which proverb with whom (YANK95, AGY [I]).
- **Teach and test:** choose and use an attested proverb.

#### `register-switching` · C1 · register
- **Situation:** street, everyday, formal, broadcast.
- **Frame by label:** variety and English-insertion choices.
- **Register boundary:** context-dependent.
- **Teach and test:** switch-register tasks.

#### `online-tone-and-register` · C1 · register
- **Situation:** Ghanaian online spaces.
- **Frame by label:** banter versus formal posts.
- **Register boundary:** platform norms.
- **Teach and test:** tone-matching replies.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults in films and music. **Recognition only.**
- **Frame by label:** strength ranking.
- **Register boundary:** never produced in items.
- **Teach and test:** strength rating of heard items.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** news and literature.
- **Frame by label:** written Twi conventions.
- **Register boundary:** formal.
- **Teach and test:** read news text.

#### `fante-and-bono-recognition` · C1 · register
- **Situation:** Fante music and media, Bono speech. **Recognition only.**
- **Frame by label:** Fante markers (*dz*-, *ts*- spellings, *nyimpa*), 18 of 101 WAXAL train
  speakers lean Fante by a marker heuristic [V computed, §4.4].
- **Register boundary:** never penalised in learner input.
- **Teach and test:** identify variety by ear and spelling.

#### `verbal-taboos-and-euphemism` · C1 · register
- **Situation:** death, the body, the chief.
- **Frame by label:** euphemistic formulas (AGY [I]).
- **Register boundary:** strong.
- **Teach and test:** choose the euphemism.

### C2

#### `stylistic-order-and-ellipsis` · C2 · grammar
- **Form:** fronting, repetition, omission in long speech.
- **Meaning and use:** rhetorical style.
- **Typical errors:** over-explicit speech.
- **Teach and test:** compare versions of a speech.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near-synonyms, euphemisms, loans.
- **Teach and test:** nuance judgement items.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** old, literary, ceremonial words.
- **Teach and test:** recognition in texts.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full tone and melody control.
- **Scoring:** no attainable production evidence today; evidenced by listening items
  (choose the reading a melody gives), with advisory Say-it feedback; owner decision in §5
  (map "Proving content" 7).
- **Teach and test:** precision delivery tasks.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** Asante, Akuapem, Akyem, Kwahu, Bono, Fante accents. **Recognition only.**
- **Scoring:** listening.
- **Teach and test:** identify accent.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** half-quoted proverbs, song allusions.
- **Frame by label:** proverb halves.
- **Register boundary:** in-group.
- **Teach and test:** complete or explain an allusion.

#### `building-consensus` · C2 · phrasing
- **Situation:** family meeting.
- **Frame by label:** elder-style consensus moves.
- **Register boundary:** seniority.
- **Teach and test:** consensus simulation.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** news slant, lyrics.
- **Frame by label:** register and irony analysis.
- **Register boundary:** neutral.
- **Teach and test:** analysis task.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise certainty and degree.
- **Frame by label:** hedges and intensifiers.
- **Register boundary:** neutral.
- **Teach and test:** modify claims finely.

#### `genre-conventions` · C2 · phrasing
- **Situation:** obituary poster, funeral announcement, sermon, editorial.
- **Frame by label:** genre structure.
- **Register boundary:** formal.
- **Teach and test:** identify and imitate structure.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame by label:** de-escalation moves.
- **Register boundary:** tactful.
- **Teach and test:** calm a thread.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** mid-sentence restructuring.
- **Frame by label:** repair markers.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous speech probes.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** Asante versus Akuapem, Kumasi versus Accra, mixing versus plain Twi.
- **Frame by label:** sociolinguistic commentary.
- **Register boundary:** sensitive; no ranking of varieties.
- **Teach and test:** discuss variation.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** public statements.
- **Frame by label:** formal Twi.
- **Register boundary:** formal.
- **Teach and test:** draft a statement.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** Ghana, diaspora, outsiders.
- **Frame by label:** explaining norms.
- **Register boundary:** neutral.
- **Teach and test:** mediation simulation.

#### `royal-and-ceremonial-oratory` · C2 · register
- **Situation:** the okyeame's speech, appellations, talking drum. **Recognition only.**
- **Frame by label:** appellations, proverb density.
- **Register boundary:** never produced.
- **Teach and test:** comprehension of ceremony clips.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; sources DOL88 and SCHFR68 as named in the map, not opened in this pass.

### 3.1 Consonants
- Plain stops *p, b, t, d, k, g*; fricatives *f, s, h*; nasals *m, n*; *r* (tap), *w*, *y*.
  Intervocalic *d* is often heard as a tap close to *r* in Asante.
- Digraph series written as two letters but single sounds: palatals *ky, gy, hy, ny*;
  labialised and labio-palatal *tw, dw, hw, kw, gw, nw*. *tw*, *dw*, *hw* are the hardest for
  every native language in scope: they sound like rounded ch, j, sh (`digraph-consonants`,
  `palatalisation-and-labialisation`).
- Syllabic nasals carry their own tone and assimilate in place to the next consonant
  (`syllabic-nasals`); they mark negation, the optative and many plurals, so mishearing them
  flips meaning.
- No *c, j, q, v, x, z* outside loans [V-doc: map].

### 3.2 Vowels
- Seven written vowels *a e ɛ i o ɔ u*; the spoken system has an advanced/retracted
  tongue-root contrast with about nine or ten qualities, so *e* and *o* (and *i*, *u*) each
  cover two sounds; prefix vowels harmonise with the root (`vowel-harmony-atr`).
- Nasal vowels are frequent and mostly unwritten (`nasalised-vowels`).
- Long vowels mark the past (`past-completive`); written as doubled letters.

### 3.3 Tone
- Two level tones, high and low, with downstep (`two-level-tones`,
  `downstep-and-sentence-melody`). Tone distinguishes words and grammatical forms (negative
  versus optative, some aspect forms, second versus third person prefixes)
  (`grammatical-tone`). Tone is never written in Okiri's text.

### 3.4 Connected speech and intonation
- Contractions *mɛ-* (from *me-bɛ-*), *m'*, *w'*, *n'*; vowel elision across word boundaries;
  nasal assimilation across morphemes (`contractions-in-fast-speech`).
- Yes/no questions are typically marked by a sentence-final low or falling pitch with
  lengthening of the final vowel, not a rise [I; check DOL88 and Kügler] (`question-intonation`).
  *anaa* had 8 tokens in 51,815 in WAXAL Akan test [V computed], but that monologue corpus has
  almost no questions, so the count says nothing about question marking.
- Expressive lengthening and ideophone delivery (`expressive-intonation`).

### 3.5 Hard contrasts per native language
| Native | Hardest | Easier |
|---|---|---|
| en | tone; *ɛ/e*, *ɔ/o* as letters; syllabic nasals; *tw/dw/hw* | open vowels exist in English words |
| es | *ɛ/ɔ* (one e, one o); tone; nasal vowels | syllable timing |
| zh-Hans | two level tones underlyingly (falls and rises arise on long vowels and HL/LH sequences) with downstep, no lexical contours like Mandarin's; syllabic nasals before consonants; *tw/dw/hw* | tone as a concept |
| hi | tone; *ɛ/ɔ* spelling; ATR | nasal vowels; postpositions |
| pt-BR | tone | *é/ê*, *ó/ô* map onto *ɛ/e*, *ɔ/o*; nasal vowels |
| fr | tone; *tw/dw/hw* | *ɛ/e*, *ɔ/o*; nasal vowels |
| heritage | production of tone-only grammatical contrasts | perception is usually strong |

### 3.6 Script–sound mapping and normalisation
- Spelling hides tone, ATR quality and most nasality; it shows *ɛ/ɔ*, vowel length and the
  digraphs.
- Look-alike characters must be normalised before any matching or counting. Found today in
  WAXAL Akan transcripts: ℇ U+2107 (11 in test, 67 in train) and Ↄ U+2183 (18 in test, 82 in
  train) for Ɛ and Ɔ, ↄ U+2184 (1 in test), and ’ U+2019 in contractions (80 in test, 651 in
  train) [V computed]; Greek ε, ᴐ and ɜ were measured in FineWeb-2 and akannews.com
  [V-doc: map]. Chat *3* for ɛ: 88 tokens in WAXAL train [V computed; reviewer B's recount,
  86 in the author's; tokeniser-dependent].

### 3.7 What ASR and TTS can do today, and what the card shows
- No commercial Twi TTS in ElevenLabs; Gemini lists Akan; WAXAL `twi_tts` (CC-BY-4.0) can train
  an own voice; no vendor pronunciation scorer; open ASR via Omnilingual `aka_Latn` and MMS
  [V-doc: `docs/languages/tw.md` §0, §4].
- ASR transcripts carry no tone, so speaking items are scored on segments and words only;
  tone feedback is permanently advisory unless the owner commissions a rated test set (§5)
  *(judgement)*.
- **The pronunciation card shows:** the word in Asante spelling, audio (a WAXAL
  `twi_tts`-trained or vendor voice), a pitch line (high/low dots with downstep), the ɛ/ɔ highlight, the Akuapem
  variant, and for prefixed forms the morpheme split. Never accent marks on letters.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: WAXAL Akan ASR transcripts (University of Ghana), CC BY 4.0
- **What:** the `transcription` field of `google/WaxalNLP`, config `aka_asr` (Akan natural
  speech, people describing pictures), 10,107 train and 1,522 test utterances read today
  [V computed].
- **Licence checked at the source today (9 December 2026):** the dataset card
  https://huggingface.co/datasets/google/WaxalNLP (README, "Current Version: 2.0.0", "Last
  Updated: 03/2026") lists, in its ASR table, "University of Ghana | Akan, Ewe, Dagbani,
  Dagaare, Ikposo | `CC-BY-4.0`", and in its curation table "University of Ghana |
  UGSpeechData | `CC BY 4.0`" [V]. It also says: "Please check the license for the specific
  languages you are using, as they may differ between providers." The card's top-level
  metadata lists both `cc-by-sa-4.0` and `cc-by-4.0` for the whole multi-language dataset
  [V]; the per-provider table puts Akan under CC BY 4.0. Treat Akan as CC BY 4.0 and keep the
  card's wording on file (open question 1).
- **Licence wording (CC BY 4.0 legal code, read today at
  https://creativecommons.org/licenses/by/4.0/legalcode.en):** "the Licensor hereby grants You
  a worldwide, royalty-free, non-sublicensable, non-exclusive, irrevocable license to exercise
  the Licensed Rights in the Licensed Material to: reproduce and Share the Licensed Material,
  in whole or in part; and produce, reproduce, and Share Adapted Material." Attribution (§3(a)):
  "If You Share the Licensed Material (including in modified form), You must: retain …
  identification of the creator(s) …; a notice that refers to this Public License; … indicate
  if You modified the Licensed Material …". No share-alike clause; "If You Share Adapted
  Material You produce, the Adapter's License You apply must not prevent recipients of the
  Adapted Material from complying with this Public License." Database right (§4): "if You
  include all or a substantial portion of the database contents in a database in which You
  have Sui Generis Database Rights, then the database … (but not its individual contents) is
  Adapted Material; and You must comply with the conditions in Section 3(a) if You Share all
  or a substantial portion of the contents of the database." [V]
- **Commercial use:** allowed; no NonCommercial term [V].
- **Why it is the primary:** it is natural spoken Akan with English loans as spoken, it is
  licence-clear for a paid app, and the written alternative (FineWeb-2) is 82% Bible and
  Jehovah's Witness text [V-doc: map and `docs/languages/tw.md` §2].

### 4.2 Fallbacks and companions
1. **UGSpeechData** (University of Ghana, Science Data Bank, DOI 10.57760/sciencedb.22298):
   its landing page's metadata gives `"license":"https://creativecommons.org/licenses/by/4.0/"`
   [V, opened today]. The upstream of WAXAL Akan; use for de-duplicated extra transcripts.
2. **WAXAL `twi_tts`** (CC-BY-4.0 per the same card [V]): read, Asante-spelled sentences; a
   spelling reference, not a ranking source (scripted text).
3. **Okiri pool transcripts** (own ASR on allowlisted Kumawood, comedy, radio; an
   AI-reviewer-corrected sample): the long-term primary for B1 and up; counts only, never redistributed
   [V-doc: `docs/languages/tw.md` §2.1].
4. **Common Voice `tw`** (CC0 [V-doc]); its Hugging Face record says datasets moved to Mozilla
   Data Collective from October 2025 [V]; the Collective's terms were not read today, so it is
   **used only after the MDC terms are read**.
6. **African Storybook, Asante Twi** (79 books; CC BY 4.0 per book for most of the
   collection, per-book licence checked before use) [V-doc: `content-sources/by-language/african-creole.md`
   §0]: a licence-clear written comparison source for A1–A2 coverage, never for ranking
   alone (resolver, 9 Dec 2026).
5. **FineWeb-2 `twi_Latn`** (ODC-By 1.0 plus Common Crawl terms [V-doc]): written comparison
   and spelling variants only, never ranking.
- **Excluded:** BibleTTS (CC BY-SA 4.0, Bible register) and Twi Wikipedia (CC BY-SA) from the
  ranking table, so that share-alike never reaches it. **MasakhaPOS** has a Twi split
  (`data/twi/`, opened by the resolver 9 Dec 2026 [V]), but the POS data is CC-BY-4.0-NC [V],
  so it is excluded for a paid app; it may serve only as an internal evaluation set for the
  prefix analyser if the owner accepts the NC risk, or after a commercial permission request
  to Masakhane (§5 item 11).

### 4.3 Lemmatiser and segmenter
- **No open Twi lemmatiser or POS tagger was found that is licence-clear** [I]. MasakhaPOS
  has Twi POS data but under CC-BY-4.0-NC [V, above]. Okiri builds its own rule-based prefix analyser
  (`docs/languages/tw.md` §2.2): Okiri-owned code, no third-party licence. It strips subject
  prefixes, aspect prefixes (*re-*, *bɛ-*/*mɛ-*, *a-*/*wa-*, *rebɛ-*, *kɔ-*), nasal negation
  with assimilation, the past length and Asante *-ɛ*, and noun plural prefixes and *-foɔ* as a
  separate pass; checked on 500 hand-analysed forms by an AI reviewer pair; no native
  checker is assumed (open question 3).
- **Segmenter:** whitespace and punctuation after normalisation; apostrophe contractions split
  into possessive + noun (*w'* → *wo*); serial-verb combinations counted as phrase entries in
  a second pass.

### 4.4 Normalisation and filtering (as run today)
- NFC; look-alikes mapped to canonical ɛ U+025B and ɔ U+0254 (ℇ, Ↄ, ↄ, ε, ᴐ, ɜ); ’ → ';
  lower-case; tokens `[a-zɛɔ0-9']+` [V computed].
- **Fante filter:** a speaker is "Fante-leaning" when Fante marker forms (*dze*, *nyimpa*,
  *tsir*, *dzi*, *hɔn*, *kor*, *ɔmo*, *do*, *nkwadaa* …) exceed 30% of Asante marker forms
  (*wɔn*, *baako*, *nnipa*, *so*, *mmofra*, *deɛ*). Today: 18 of 101 train speakers, leaving
  280,097 of 348,601 tokens; 6 of 33 test speakers [V computed]. The heuristic is crude
  (open question 4).
- **Variants:** Akuapem↔Asante pairs (*abien*/*mmienu*, *fi*/*firi*) merged under the Asante
  headword with the variant kept.
- **English spans:** tagged and counted separately (*table* 316, *car* 194, *laptop* 118,
  *phone* 103 in filtered train [V computed]); they feed the grader's acceptance list, not the
  Twi lemma count.
- **Domain correction:** the corpus is picture description, so colour words, posture verbs,
  clothing and spatial nouns are inflated (filtered top 60 includes *fitaa*, *tuntum*,
  *kɔkɔɔ*, *gyina*, *hyɛ*, *si* [V computed]) and conversational words are missing
  (*medaase*, *aane*, *daabi*: 0 in test [V computed]). Pinned hand lists fill the gap
  (greetings, kin terms, day names, function words) [V-doc: `docs/languages/tw.md` §2.2 item 7].

### 4.5 Rank bands per level
Counts today on the Fante-filtered WAXAL train transcripts (word forms, before prefix
stripping) [V computed]: 280,097 tokens, 11,356 types, 3,757 types with frequency ≥ 3 and
2,541 with frequency ≥ 5. Coverage of running tokens by the top N forms: 100 → 64.7%,
500 → 84.6%, 900 → 89.5%, 1,800 → 93.7%, 2,800 → 95.7%, 4,500 → 97.3%. (Unfiltered: 348,601
tokens, 14,905 types; top 1,000 → 88.2%. Test split alone: 51,815 tokens, top 1,000 → 89.7%.)
Ranks quoted in §2 refer to the **test** split unless a block says otherwise. Type and token
counts depend on the tokeniser and drift by ±2 between runs (reviewer B recounted 4,712 test
types and 348,602 train tokens) [V computed].

| Level | Cumulative lemma target (map) | Ranked from | Reliability |
|---|---|---|---|
| A1 | ~900 | WAXAL ranks 1–900 (after prefix stripping) + pinned hand lists | Good for function words and core nouns; domain-corrected |
| A2 | ~1,800 | WAXAL ranks 901–1,800 + UGSpeechData; Common Voice text only after the MDC terms are read; African Storybook Asante Twi as a written check | Usable: ranks ≤ ~2,500 forms have frequency ≥ 5 |
| B1 | ~2,800 | WAXAL tail + pool transcripts | Weak until pool transcripts reach ~1M tokens |
| B2 | ~4,500 | Pool and radio transcripts | Not rankable from WAXAL; themed lists from concept domains meanwhile *(judgement)* |
| C1 | ~6,500+ | Pool, radio, news text (akannews) | As B2 |
| C2 | ~9,000+ | As C1 plus proverbs as phrase entries | As B2 |

### 4.6 Share-alike consequence
- **None from the primary.** CC BY 4.0 has no share-alike term. If a derived rank table is
  bundled in the app (`vocabulary-frequency-plan.md` §1.2 case B), Okiri must credit the
  University of Ghana and Google Research (WAXAL), name CC BY 4.0 with a link, say the data
  was modified (normalised, filtered, lemmatised, re-ranked), and not apply terms or
  technological measures that stop recipients exercising the licence on that file; publishing
  the same file DRM-free at a public URL is the cheap safeguard the plan already recommends.
  The table may carry any licence that does not prevent recipients from complying with
  CC BY 4.0 (§3(a)(4), the Adapter's License clause quoted above; corrected by the resolver).
- **Attribution line** for any shipped derivative: "Contains data derived from WAXAL v2.0.0
  (Google Research; Akan ASR provided by the University of Ghana),
  https://huggingface.co/datasets/google/WaxalNLP at revision
  5f4d8ca24f2b9d168b2ee545f1febaaff4b40580, licensed CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/). Modified by Okiri: normalised, filtered,
  lemmatised and re-ranked." Cite the card's requested reference (bibtex `waxal2026`,
  arXiv:2602.02734) in the credits [V: card read by reviewer B; revision hash from the
  Hugging Face API, read by the resolver 9 Dec 2026, lastModified 2026-09-01].
- **Server-only use** (case A) requires nothing beyond good-practice attribution.
- **Keep the table free of share-alike inputs:** no BibleTTS, Wikipedia or CC BY-SA WAXAL
  languages in the Twi ranking. If any is added, the bundled table falls under CC BY-SA 4.0
  and §1.2 of the plan applies in full.
- FineWeb-2 used for comparison only adds ODC-By attribution if any of its counts ship.

---

## §5 Open questions and owner decisions

1. **WAXAL licence ambiguity.** The card's metadata lists CC BY-SA 4.0 and CC BY 4.0 for the
   whole dataset; the per-provider table puts Akan under CC BY 4.0. Ask Google Research or the
   University of Ghana for a one-line confirmation, and a lawyer to note it (the plan's §1.5
   list).
2. **Counts in the index.** `docs/curriculum/README.md` still lists tw as 52/39/36/29/23/16
   (195). This session may not touch that file; the index owner should update it to
   53/46/38/29/23/16 (205) after the resolver pass.
3. **Prefix analyser validation** without native speakers: two AI reviewers on 500 forms is the
   stated substitute; disagreements logged, not hidden.
4. **Fante filter quality:** the marker heuristic is crude (some markers, such as *do*, are
   also Asante words) [I]; a small classifier trained on WAXAL `twi_tts` versus Fante TTS text
   would be better.
5. **Recognition-only grammar exemption** for `akuapem-variant-recognition` and
   `biblical-and-literary-forms-recognition` (map "Proving content" 1), same request as ln and
   tl; `optative-subjunctive` and `causative-ma` join it only if the owner rejects the
   tone-free productive route (frame choice in context).
6. **Pitch-line fading:** whether the card's pitch line fades at B1 or stays (S3).
7. **Every [I] form and analysis**, above all the negative past, perfect and future, the
   consecutive forms, posture-verb aspect choice, the causative *ma* + optative, and the
   sentence-final particles. No native speaker will check them; the two AI reviewers should
   test them against the FSI *Twi Basic Course* and Christaller if either can be opened.
8. **Picture-task bias** in the primary list: how hard to down-weight colour and posture words
   before the pool transcripts exist *(judgement)*.
9. **Quantifiers re-levelled to A2**: confirm no A2 content assumes otherwise.
10. **Mozilla Data Collective terms** for Common Voice `tw` were not read; Common Voice stays
    out of the ranking until they are.
11. **MasakhaPOS Twi split** (CC-BY-4.0-NC): owner decision on internal-evaluation use, or a
    commercial permission request to Masakhane.
12. **Phonology can-dos B1–C2** are evidenced receptively in tw (map "Proving content" 7). Owner
    decision: accept, or commission a rated tone test set so a scorer can be validated. With no
    native rater in this project, tone feedback is otherwise permanently advisory.
13. **Resolver additions to verify** against Osam (2004), Dolphyne (1988), Kügler's Akan
    intonation work and the FSI course when an AI reviewer can open them: the consecutive *a-*
    rule, the negative past and perfect shapes, *re-N-* as negative progressive, past-time
    *na*, the associative possessive and its tone change, the question melody, *saa*, *ɛno*.
14. **Per-block mastery frames:** the D6 convention in §2 covers every block; concrete
    per-block frames (which copula, which frame per scene) are written with the content.

---

## §6 Sources

**Opened today (9 December 2026):**
- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (raw README
  https://huggingface.co/datasets/google/WaxalNLP/raw/main/README.md) [V].
- WAXAL Akan ASR data: `data/ASR/aka/aka-test-00000.parquet` and
  `aka-train-00000…00005.parquet` from the same repository, read with `pyarrow` 26.0.1
  (columns `speaker_id`, `transcription`, `language`) [V computed].
- Creative Commons Attribution 4.0 International legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode.en [V].
- UGSpeechData landing page via https://doi.org/10.57760/sciencedb.22298 (Science Data Bank;
  licence metadata CC BY 4.0) [V].
- MasakhaPOS README: https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/README.md
  [V]; Twi split https://raw.githubusercontent.com/masakhane-io/masakhane-pos/main/data/twi/train.txt
  [V, opened by the resolver].
- Hugging Face API record for WAXAL (revision hash, gated=False):
  https://huggingface.co/api/datasets/google/WaxalNLP [V, opened by the resolver].
- Common Voice 17.0 Hugging Face record:
  https://huggingface.co/api/datasets/mozilla-foundation/common_voice_17_0 [V].

**Repository documents [V-doc]:** `docs/curriculum/tw.md` (the map, including its sources and
attested forms from WAX, AKN and FW2); `docs/curriculum/can-do.md`; `docs/curriculum/README.md`;
`docs/curriculum/notes/README.md`; `docs/languages/tw.md`;
`docs/content-sources/by-language/african-creole.md` §7; `docs/vocabulary-frequency-plan.md`
§1; `ios/Okiri/Models/ConceptTaxonomy.swift` (ids permanent, re-levelling allowed).

**From knowledge, not opened [I]:** Christaller (1875, 1881/1933); Dolphyne (1988);
Schachter and Fromkin (1968); Osam (1994, 2004); Boadi (2005); Saah (1994); Agyekum (2006,
2010) (AGY); Obeng (2003) (OBENG); Yankah (1995) (YANK95); Forson (1979); Kügler on Akan
intonation (cited by reviewer A); Redden, Owusu et al., *Twi Basic Course*
(FSI 1963); the 1978 Unified Akan Orthography; Rattray, *Ashanti Proverbs* (1916) and
*Akan-Ashanti Folk-tales* (1930). Full references are in the map's Sources section.
