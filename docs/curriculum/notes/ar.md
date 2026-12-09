# Arabic (ar): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026, **revised by the resolver
the same day** after two independent AI reviews (`docs/curriculum/reviews/ar.md`). AI only: no
native speaker, Arabic linguist or Arabic teacher has reviewed these notes, and none is assumed
or promised.

**Variety taught** (from the map, `docs/curriculum/ar.md` header): a dual track. **Cairene
Egyptian Arabic** (il-3ammiyya il-masriyya) for listening, speaking and informal writing; **Modern
Standard Arabic** (MSA, il-fuS7a) for reading, news and formal writing, read aloud in pausal form.
Both are written in Arabic script, right to left. Other Egyptian speech (Sa'idi, Alexandrian),
Levantine, Gulf and Maghrebi Arabic, classical and religious Arabic, and MSA case endings in
production are recognition only until the levels the map sets. Track tags: `-egy` ids are
Egyptian, `msa-` ids are MSA, `script-` ids are the script track, the rest are shared ("Both").

**What was verified today (9 December 2026):**
- the map validates after this session's 22 additions (`python3 docs/curriculum/validate.py
  docs/curriculum/ar.md`: 233 concepts, OK) and again after the resolver pass (234 concepts,
  OK) [V computed];
- the licence of **FineWeb-2** (`HuggingFaceFW/fineweb-2`) on its dataset card and API record,
  the `arz_Arab` and `arb_Arab` configurations and their sizes, and the ODC-By 1.0 licence text at
  opendatacommons.org [V], §4;
- the Hugging Face licence tags of MASC (`pain/MASC`), ArzEn-MultiGenre and
  `FineWeb2-Egyptian-Arabic`, and MASC's gating clause [V], §4;
- the licence the Leipzig Corpora Collection declares in its API description, and that the
  Arabic news, Egypt-domain web and Egyptian Wikipedia corpora are downloadable (the usage page
  sits behind an anti-bot challenge and was **not** read) [V], §4;
- the FrequencyWords README and LICENSE and its Arabic file, and the wordfreq README licence
  section [V], §4;
- the licence metadata of `camel-tools` 1.6.0 on PyPI and the CAMeL Tools morphology database
  licences [V], §4;
- token, type, coverage and dialect-marker counts on four samples (FineWeb-2 `arz_Arab` test
  shard, Leipzig `ara_news_2022_10K` and `ara-eg_web_2015_10K`, FrequencyWords `ar_50k`)
  [V computed], §4.2.

**Evidence tags.** [V] read today at a source listed in §6; [V computed] computed today from a
named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **In §2, every linguistic statement not tagged
otherwise is [I]**; Arabic forms come from the map, whose forms are all [I]. No Arabic example
sentences appear in this file: only letters, clitics, suffixes, prefixes, particles, function
words, single citation forms and pattern labels (`can-do.md` §3). Transliteration follows the
map's learner scheme (2 hamza, 3 ع, 7 ح, kh, sh, gh, doubled long vowels; capital S D T Z for
the emphatics where it matters).

**Counts.** The map has **234** concepts (A1 78, A2 51, B1 38, B2 29, C1 22, C2 16) and §2 has
**234** notes blocks, one per id, grouped by level and then by category (grammar, vocabulary,
pronunciation, phrasing, register), in the order of the map's level bullets.

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks a concept added to the map on
9 December 2026 (the map's "Revision (9 Dec 2026, session 8)" note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `nominal-sentences-egy`, `fiih-there-is`, `having-3and-ma3a`, `msa-sentence-types-reading`, `kaana-and-sisters` | Zero copula in the present in both tracks; كان for the past; laysa in MSA |
| G2 | Nominal marking | `noun-gender`, `definite-article-il`, `adjective-agreement`, `idafa-construct`, `plurals-sound-and-broken`, `dual-forms`, `number-noun-agreement`, `nonhuman-plural-agreement`, `msa-case-endings-recognition`, added: `nisba-adjectives`, `collective-and-unit-nouns` | Two genders, three numbers, definiteness by article and idafa; case only in MSA; no classifiers (N/A) |
| G3 | Pronouns, possessives, demonstratives, reflexives, pro-drop | `pronouns-egy`, `possessive-suffixes-egy`, `bitaa3-possession`, `demonstratives-egy`, `msa-pronouns-demonstratives`, `object-suffixes-egy`, added: `msa-suffix-pronouns`, `reflexive-and-reciprocal` | Pro-drop is taught in `pronouns-egy` (the verb carries person, so a pronoun marks emphasis or contrast); fronted and emphatic pronouns in `topic-comment-and-clefts` |
| G4 | Verb agreement and person marking | `present-tense-egy`, `past-tense-egy`, `imperative-egy`, `weak-verbs-egy`, added: `msa-verb-conjugation` | Gender in 2nd and 3rd person singular in both tracks; dual and feminine plural only in MSA |
| G5 | Present / non-past | `present-tense-egy`, `active-participles-egy`, `bare-imperfect-uses` (re-levelled to A1) | bi- imperfect for now and usually; the bare imperfect after modals from A1 |
| G6 | Past / perfective | `past-tense-egy`, `kaan-and-past-habits`, `msa-tense-markers-reading` (lam) | |
| G7 | Future / intention | `future-ha-egy`, `msa-tense-markers-reading` (sa-, sawfa, lan), `active-participles-egy` (raayi7 for going to) | |
| G8 | Aspect | `present-tense-egy` (bi- progressive/habitual), `kaan-and-past-habits` (3ammaal), `active-participles-egy` (perfect-like states), added: `lissa-duration-frequency-egy`, `phase-verbs-egy` | Aspect is morphological (perfect vs imperfect) plus participles and auxiliaries |
| G9 | Negation, negative pronouns, scope | `negation-mish-ma-sh`, `fiih-there-is` (mafiish), `msa-tense-markers-reading`, `msa-negation-system`, added: `negative-indefinites-egy`, `prohibitions-and-lets-egy` | |
| G10 | Questions | `questions-egy`, `question-intonation`, `checking-understanding`, added: `msa-questions-reading` | Wh-in-situ in Egyptian, fronted in MSA; tags mish kida and walla eh in `questions-egy` notes |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperative-egy`, `polite-requests`, `bare-imperfect-uses` (suggestions), added: `prohibitions-and-lets-egy` | |
| G12 | Modality | `wanting-and-can-egy`, `modals-extended-egy`, `bare-imperfect-uses`, `hedging-and-nuance` | |
| G13 | Comparison | `comparatives-and-elatives`, added: `similarity-and-equality` | |
| G14 | Quantity | `numbers-0-to-100`, `number-noun-agreement`, `dual-forms`, `msa-numbers-reading`, added: `quantifiers-egy`, `big-numbers-ordinals-fractions`, `collective-and-unit-nouns` | No measure words (N/A); unit nouns count collectives |
| G15 | Space, motion, direction | `prepositions-with-suffixes`, `directions-vocab`, `places-town-vocab`, `travel-transport-vocab` | Motion verbs (raa7, gih, rigi3, tili3, nizil) taught as frequency vocabulary in `common-verbs` |
| G16 | Time expressions | `numbers-time`, `days-months-seasons`, `time-clauses-lamma`, `daily-routine-vocab`, added: `lissa-duration-frequency-egy` | |
| G17 | Coordination, connectors | `everyday-connectors`, `argument-connectors` | walla (or, in questions) against aw in `everyday-connectors` notes |
| G18 | Adverbial subordination | `time-clauses-lamma`, `cause-and-consequence`, `bare-imperfect-uses` (purpose 3ashaan), `concession-and-opposition`, `msa-conditionals-concessive`, `msa-moods-in-writing` (li-, kay) | |
| G19 | Relative clauses | `relative-illi`, `msa-connectives-reading`, added: `indefinite-relative-clauses` | Resumptive pronoun throughout |
| G20 | Complement clauses, reported speech, indirect questions | `reported-speech-egy`, `msa-connectives-reading` (anna), `inna-and-sisters` | |
| G21 | Conditionals | `real-conditionals-egy`, `hypothetical-conditionals-egy`, `msa-conditionals-concessive` | |
| G22 | Voice and valency | `passive-it-egy`, `verb-forms-ii-to-x` (causative II/IV, reciprocal VI, middle VII, reflexive V/VIII), `msa-passive-and-participles`, added: `reflexive-and-reciprocal` | Valency is carried by the derived forms |
| G23 | Mood | `msa-verb-moods-recognition`, `msa-moods-in-writing`, `modals-extended-egy` (ya reet), `occasion-formulas-egy` (optative formulas, added) | No evidentials (N/A) |
| G24 | Non-finite forms | `bare-imperfect-uses` (no infinitive), `active-participles-egy`, `verbal-nouns-masdar`, `msa-passive-and-participles`, `hal-circumstantial` | No infinitive or converb (N/A); masdar and participles cover the role |
| G25 | Information structure | `msa-sentence-types-reading` (VS against SV), `questions-egy` (in situ), `literary-msa-syntax`, added: `topic-comment-and-clefts` | |
| G26 | Word formation | `roots-and-patterns`, `verb-forms-ii-to-x`, `verbal-nouns-masdar`, `word-building`, `comparatives-and-elatives`, added: `nisba-adjectives`, `collective-and-unit-nouns` | Root-and-pattern morphology; reduplication marginal (N/A as a system) |
| G27 | Discourse particles | `spoken-fillers` (ya3ni, ba2a, maa, tab, khalaas), `everyday-connectors`, `hedging-and-nuance` | |
| G28 | Ellipsis, cohesion, reference | `topic-comment-and-clefts` (spoken ellipsis: bare verb or participle answers, gapping after wi and bass, cross-sentence pronoun pick-up; resumptive reference), `written-cohesion`, `summarising-a-short-text`, `argument-connectors` | Spoken ellipsis added to `topic-comment-and-clefts` by the resolver |
| G29 | Honorific and politeness morphology | N/A as morphology [I]: Arabic politeness is lexical. Covered by `polite-address-egy` (حضرتك), `polite-requests`, added: `names-titles-and-kunya` | |
| G30 | Literary, archaic, formal-written grammar | `classical-arabic-recognition`, `literary-msa-syntax`, `formal-irab-production`, `quranic-echoes-recognition`, `literary-and-journalistic-register` | |

### Pronunciation

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `emphatic-consonants`, `pharyngeals-ain-ha`, `khaa-and-ghayn`, `qaf-jim-and-interdentals`, `learned-words-keep-qaf`, `msa-standard-sounds`, `gemination` | |
| P2 | Stress, length, tone | `vowel-length`, `gemination`, `word-stress-egy`, added: `long-ee-oo-and-diphthongs` | No tone or pitch accent (N/A) |
| P3 | Connected speech | `sun-and-moon-letters`, `connected-speech-egy`, `fast-speech-egy`, `script-dagger-alif-and-wasla` (wasla elision, added), `msa-reading-aloud-pausal` | |
| P4 | Intonation | `question-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | the 19 `script-` concepts (added: `script-dagger-alif-and-wasla`), `alphabet-and-spelling-aloud`, `msa-reading-aloud-pausal`, `msa-news-reading-aloud` | |
| P6 | Regional accents (recognition) | `egyptian-regional-sounds`, `other-dialects-recognition`, `regional-accents` | |

### Vocabulary

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared vocabulary ids (`can-do.md` §2) | All shared vocabulary, phrasing, register and pronunciation ids are present [V computed: set difference against `can-do.md` §2 is only the three example ids `ser-vs-estar`, `noun-class-m-wa`, `tma-markers`] | `numbers-0-to-100` added beside `numbers-time`, plus `big-numbers-ordinals-fractions` |
| V2 | Cumulative lemma target per level | Map, § Vocabulary targets (~900 / 2,000 / 3,500 / 5,500 / 8,000+ / 11,000+); bands per track in §4.5 here | |
| V3 | Word formation and collocation | `roots-and-patterns`, `word-building`, `verb-noun-collocations`, `synonym-precision` | |
| V4 | Culture-bound vocabulary | `family-vocab` (paternal/maternal uncles and aunts), `food-drink-vocab`, `everyday-faith-formulas`, `religious-occasions-register`, `polite-address-egy`, `hospitality-insistence`, added: `occasion-formulas-egy`, `names-titles-and-kunya` | |

### Register

| # | Area | Covered by | Note |
|---|---|---|---|
| R1 | Address and politeness | `greetings-politeness`, `polite-address-egy`, `polite-requests`, `hospitality-insistence`, added: `names-titles-and-kunya` | No grammatical T/V; حضرتك plus titles |
| R2 | Spoken vs written, online writing | `two-arabics-diglossia`, `informal-messages`, `arabizi-chat`, `writing-ammiya-or-fusha`, `online-tone-and-register` | Diglossia makes this the core register axis |
| R3 | Varieties and code-switching | `two-arabics-diglossia`, `spoken-msa-on-tv`, `educated-spoken-arabic`, `register-switching`, `other-dialects-recognition`, `social-meaning-of-variation`, `pan-arab-dialect-mediation`, added: `code-switching-with-english` | |
| R4 | Strong language and taboo | `strong-language-awareness` (C1, recognition only), added: `taboo-and-sensitive-topics` (A2) | |

### Script and orthography

| # | Area | Covered by | Note |
|---|---|---|---|
| S1 | Script track and reading gate | 19 `script-` concepts plus `alphabet-and-spelling-aloud`, including added `script-dagger-alif-and-wasla` (dagger alif, hamzat al-wasl); gate `script-reading-fluency` [V-doc `non-latin-foundation.md` §2.4]; added: `msa-spelling-rules` (B1 grammar, productive MSA spelling) | `msa-spelling-rules` is deliberately **not** a `script-` id, so it stays outside the A1 gate (the engine keys the gate on the prefix [V-doc `non-latin-foundation.md` §2]); re-filed as grammar so it counts and gates the formal-writing chain |
| S2 | Typing and input | `script-keyboard-input`, `arabizi-chat` | |
| S3 | Reading aids and fading | `script-harakat` (full, partial, none), transliteration fade at `script-reading-fluency`, track labels to B1 (map, § Reading aids) | |

### Arabic-specific needs beyond the checklist

Arabic needs these concepts whatever the checklist says; each is in the map:
- **Diglossia as a design axis:** `two-arabics-diglossia`, `egy-msa-word-pairs`,
  `writing-ammiya-or-fusha`, `spoken-msa-on-tv`, `educated-spoken-arabic`, `register-switching`.
- **Root-and-pattern morphology:** `roots-and-patterns`, `verb-forms-ii-to-x`,
  `verbal-nouns-masdar`, `word-building`, `weak-verbs-egy`, `comparatives-and-elatives`
  (af3al), `nisba-adjectives`.
- **Broken plurals, the dual and collective/unit nouns:** `plurals-sound-and-broken`,
  `dual-forms`, `collective-and-unit-nouns`, `nonhuman-plural-agreement`.
- **Construct state (idafa) and Egyptian analytic possession:** `idafa-construct`,
  `bitaa3-possession`.
- **Clitics written as one word:** `definite-article-il`, `sun-and-moon-letters`,
  `prepositions-with-suffixes`, `possessive-suffixes-egy`, `object-suffixes-egy`,
  `indirect-object-li` (the ma…sh circumfix wraps them all).
- **MSA case and mood**, recognition first: `msa-case-endings-recognition`,
  `msa-verb-moods-recognition`, then `msa-moods-in-writing`, `inna-and-sisters`,
  `kaana-and-sisters`, `msa-adverbial-accusatives`, `formal-irab-production`.
- **Egyptian sound correspondences:** `qaf-jim-and-interdentals`, `learned-words-keep-qaf`,
  `long-ee-oo-and-diphthongs`, `script-egyptian-spelling`.
- **Arabizi:** `arabizi-chat`, `online-comments-and-replies`.
- **Unwritten and elided vowels:** `script-dagger-alif-and-wasla` (dagger alif, hamzat al-wasl),
  `script-harakat`, `msa-reading-aloud-pausal`.
- **Faith and occasion formulas used across religions:** `everyday-faith-formulas`,
  `occasion-formulas-egy`, `religious-occasions-register`, `quranic-echoes-recognition`.
- **Not needed** (checked and N/A): tones, classifiers, noun classes, evidentials, serial verbs,
  honorific verb morphology, productive reduplication, ideophones as a class [I].

---

## §2 Grammar and usage notes, per concept

**Mastery profiles** (added by the resolver, 9 December 2026). Okiri's mastery rule is correct
answers on two different days, recognition and recall, and for grammar one productive use, with
the lesson path and the feed path each able to meet it [V-doc `docs/curriculum-map.md` §8]. Every
block's "Teach and test" line ends with its profile. The block's own "mastery =" clause sets the
content and any stricter threshold; the profile says which items count and how the two days and
the feed path work.

| Profile | Used for | Lesson path evidence | Feed path evidence (once feed items carry concept tags) | Default mastery |
|---|---|---|---|---|
| **G** | Grammar (productive) | Recognition item, then on a later day a recall item, plus one productive use (typed, joined tiles or Say it) | Recall quick checks for recall; a Say-it line or scene target whose transcript uses the form correctly (pattern check) for the productive use | ≥ 80% recognition and recall on two different days, plus one correct productive use |
| **R** | Recognition-only concepts (8, map "Proving content" item 1) | Recognition items on clips and print | Tap-check items on tagged clips | ≥ 90% recognition on two different days; no production |
| **V** | Vocabulary | Recognition (picture, listening pick), then recall on a later day | Tap-to-learn and recall quick checks | The block's count recalled on two different days |
| **S** | Script track | Recognition, tracing or tiles, typing after `script-keyboard-input` | Caption-reading tap checks | Two days correct; the gate test for `script-reading-fluency` |
| **P** | Pronunciation (not script) | Hear-and-pick discrimination, then Say it graded on the transcript where the error changes the word | Say-it lines graded the same way | Today: ≥ 90% discrimination on two days plus the transcript check (interim evidence wherever a block says "audio later"); production scoring joins when the pronunciation card scores audio |
| **F** | Phrasing and register, A1–B1 | Frame recognition, recall, and one use in a scene or Say it | Scene prompts and Say-it lines with the frame-match check | Two days correct plus one productive use |
| **O** | Phrasing and register, B2–C2 (open tasks) | A task graded with the open-task rubric below | Recognition and recall only, until a source-plus-free-response feed item exists | Rubric pass on two tasks on different days |

**Open-task rubric (ar), for every "rubric pass".** Four criteria, each scored 0, 1 or 2:
(1) **task and content** (the required points covered, the source used correctly); (2) **register
and track** (the variety the task asks for: Egyptian, MSA or the educated mix, and the right
address terms); (3) **cohesion** (connectors, reference, paragraphing or turn-taking); (4)
**accuracy** (agreement, verb forms, the concept's target forms by label). Pass = 6 of 8 or
more, no criterion at 0. Graded by the LLM judge with the rubric and the track tag; the judge's
per-criterion notes are shown to the learner.

**A1 answer modality before typing** (resolver, 9 December 2026). Until `script-keyboard-input`
is proved, productive evidence for A1 Egyptian concepts comes from Say it (graded on the
transcript) and joined-tile building in Arabic script; typed Arabic recall is required only after
it. Arabizi input stays limited to chat-style tasks and the script track [V-doc
`non-latin-foundation.md` §6.2]. Any A1 block that says "recall in Arabic script" means tiles or
Say it before typing is proved.

### A1

#### `nominal-sentences-egy` · A1 · grammar
- **Form:** subject + predicate with no verb "be" in the present: pronoun or noun + adjective, noun, participle or prepositional phrase. Negated with مش.
- **Meaning and use:** identity, description and location in the present; the most frequent clause type in speech and print.
- **Typical errors:** inserting a "be" word (en, es, pt-BR, fr learners reach for كان or a pronoun as copula); hi learners transfer है.
- **Teach and test:** chunks first (ana + adjective, huwwa + noun), then contrast with كان in the past (A2); mastery = no inserted copula in free production across ten prompts. Mastery profile: G.

#### `pronouns-egy` · A1 · grammar
- **Form:** ana, inta, inti, huwwa, hiyya, i7na, intu, humma; no dual, no feminine plural in Egyptian.
- **Meaning and use:** used for emphasis or contrast, since the verb already shows person (pro-drop); inta/inti marks the addressee's gender.
- **Typical errors:** using inta to a woman (en, zh-Hans, hi learners with no gendered "you"); overusing pronouns before every verb (all).
- **Teach and test:** scene cards with the addressee's gender set; mastery = correct inta/inti in 9 of 10 gender-cued prompts and no redundant subject pronoun in short answers. Mastery profile: G.

#### `noun-gender` · A1 · grammar
- **Form:** masculine unmarked; feminine mostly with ة (-a); a few frequent feminines without it (body pairs, some places, sun, wind) and a few masculines in -a.
- **Meaning and use:** drives agreement of adjectives, verbs, pronouns and demonstratives in both tracks.
- **Typical errors:** es, pt-BR and fr learners assume their own language's gender for the same noun; zh-Hans and en learners skip agreement.
- **Teach and test:** every noun card shows gender; masculine/feminine pairs for jobs (`jobs-vocab`); mastery = correct gender on 20 mixed nouns including five unmarked feminines. Mastery profile: G.

#### `definite-article-il` · A1 · grammar
- **Form:** ال written on the noun; said il- in Egyptian, al- in MSA reading; assimilates before sun letters (`sun-and-moon-letters`). No indefinite article.
- **Meaning and use:** definiteness; also generic reference ("bread in general" takes the article).
- **Typical errors:** omitting it for generics (en, es); adding a word for "a" (fr, pt-BR, es); writing it as a separate word.
- **Teach and test:** tap-to-split cards showing ال joined to the noun; mastery = article present or absent correctly in 15 noun phrases, and the article recognised inside joined print words. Mastery profile: G.

#### `adjective-agreement` · A1 · grammar
- **Form:** adjective after the noun, agreeing in gender, number and definiteness (ال on both or neither).
- **Meaning and use:** the definiteness match separates a noun phrase from a sentence (noun with ال + adjective without ال is a nominal sentence).
- **Typical errors:** adjective before noun (en, zh-Hans, hi); article on the noun only (all); missing feminine ة.
- **Teach and test:** tile items building noun + adjective with and without ال; contrast item phrase vs sentence; mastery = three-way agreement correct in 8 of 10 productions. Mastery profile: G.

#### `possessive-suffixes-egy` · A1 · grammar
- **Form:** -i, -ak, -ik, -u, -ha, -na, -ku, -hum; after a vowel -ya, -k, -ki, -h; ة becomes -it- before a suffix.
- **Meaning and use:** possession on nouns and the base of every other suffix set (prepositions, objects).
- **Typical errors:** forgetting the -it- of ة (all); -ak/-ik mixed by addressee gender; using a separate word for "my".
- **Teach and test:** paradigm tiles on three nouns (one with ة), Say it before typing is proved; listening discrimination -ak/-ik; mastery = correct suffix and ة handling in 10 of 12 items. Mastery profile: G.

#### `idafa-construct` · A1 · grammar
- **Form:** noun + noun; only the last noun can take ال or a suffix; the first noun's ة is pronounced -it (Egyptian) / -at (MSA).
- **Meaning and use:** "X of Y", compound names, addresses, signs (station names, street names); very frequent in MSA print.
- **Typical errors:** putting ال on the first noun (all); inserting a word for "of" (en, es, fr, pt-BR); hi learners reverse the order (Y ka X).
- **Teach and test:** sign-reading items and tile building; mastery = correct definiteness pattern in 10 constructs, including a ة first noun read with -it. Mastery profile: G.

#### `bitaa3-possession` · A1 · grammar
- **Form:** بتاع (m), بتاعة (f), بتوع (pl) after the possessed noun, with possessive suffixes; agrees with the possessed noun.
- **Meaning and use:** the everyday Cairo alternative to suffixes and idafa, preferred with loanwords and long phrases; also "thing, whatsit" in speech. Absent from MSA.
- **Typical errors:** agreement with the owner instead of the thing owned (es, pt-BR, fr transfer from "su/seu/son" logic is fine, but en learners guess); using it in MSA writing.
- **Teach and test:** contrast cards suffix vs bitaa3 on the same noun; mastery = correct form and agreement in 8 of 10 and no bitaa3 in MSA-tagged items. Mastery profile: G.

#### `demonstratives-egy` · A1 · grammar
- **Form:** ده (m), دي (f), دول (pl), placed after a noun with ال, or alone as a pronoun.
- **Meaning and use:** pointing in speech; one set for near and far in Egyptian (MSA's near/far split comes at A2).
- **Typical errors:** placing ده before the noun (all, from MSA or own language); dropping ال on the noun.
- **Teach and test:** picture-pointing items; contrast with MSA order at A2; mastery = postposed demonstrative with ال in 9 of 10. Mastery profile: G.

#### `plurals-sound-and-broken` · A1 · grammar
- **Form:** sound masculine -iin (MSA -uun/-iin), sound feminine -aat, and broken plurals (internal patterns such as fu3uul, af3aal, fu3al).
- **Meaning and use:** broken plurals are learnt per noun; sound plurals mostly for human masculine participles and feminines in ة.
- **Typical errors:** applying -aat or -iin to every noun (all); es and fr learners add -s mentally and skip the plural.
- **Teach and test:** every noun card carries its plural; pattern-family drills later (`roots-and-patterns`); mastery = recall of the plural for 30 high-frequency nouns. Mastery profile: G.

#### `prepositions-with-suffixes` · A1 · grammar
- **Form:** في, على (3alee-), من (minn-), لـ (li-), مع (ma3aa-), عند (3and-) with possessive-type suffixes; stem changes before suffixes.
- **Meaning and use:** location, possession (`having-3and-ma3a`), indirect objects; the clitic لـ and بـ join the next word in writing.
- **Typical errors:** using the free pronoun after the preposition (all); missing the stem change (3ala → 3alee-).
- **Teach and test:** paradigm cards for each preposition; mastery = correct stem + suffix in 10 of 12 items. Mastery profile: G.

#### `present-tense-egy` · A1 · grammar
- **Form:** imperfect prefixes a-, ti-, yi-, ni- (with -i, -u endings) plus bi- (ba- for 1sg); written بـ / ب joined to the verb.
- **Meaning and use:** bi- imperfect for ongoing and habitual action; the bare imperfect is a separate concept (`bare-imperfect-uses`).
- **Typical errors:** dropping bi- (learners who know MSA); confusing ti- for "you (m)" and "she" (all).
- **Teach and test:** person-marking tiles on three verbs; listening "who is doing it"; mastery = correct prefix/ending for all persons on a new regular verb. Mastery profile: G.

#### `past-tense-egy` · A1 · grammar
- **Form:** perfect suffixes -t (1sg, 2m), -ti (2f), -it (3f), -na, -tu, -u; stem from the citation form.
- **Meaning and use:** completed actions; also the base form learners find in dictionaries.
- **Typical errors:** -t for 3f (MSA -at heard as Egyptian -it is fine, but learners confuse -t "I/you" with -it "she"); dropping -u for "they".
- **Teach and test:** paradigm on katab, shirib, raa7 (weak forms later); mastery = person correct on 10 of 12 in production, and 3f vs 1sg discriminated by ear. Mastery profile: G.

#### `future-ha-egy` · A1 · grammar
- **Form:** ha- (also written هـ or ح, heard as 7a-) + imperfect without bi-.
- **Meaning and use:** plans and predictions; MSA sa-/sawfa recognised at A2.
- **Typical errors:** keeping bi- after ha- (all); writing ح and هـ inconsistently (accepted, `script-egyptian-spelling`).
- **Teach and test:** contrast bi- vs ha- on the same verb; mastery = ha- + bare imperfect in 9 of 10 future prompts. Mastery profile: G.

#### `negation-mish-ma-sh` · A1 · grammar
- **Form:** مش before nouns, adjectives, participles, the future and bi- verbs (in some uses); ما…ش as a circumfix around perfect and imperfect verbs, and around some prepositions (ma-3andii-sh).
- **Meaning and use:** the two Egyptian negators; MSA lam/lan/laa/laysa come at A2–B2.
- **Typical errors:** mish with perfect verbs (all); forgetting the final -sh; writing ما and ش apart.
- **Teach and test:** sorting items "which negator"; mastery = correct negator choice in 10 of 12 mixed predicates. Mastery profile: G.

#### `questions-egy` · A1 · grammar
- **Form:** إيه, مين, فين, إمتى, ليه, إزاي, كام, أنهي, usually left in place; yes/no by intonation; tags mish kida and walla eh.
- **Meaning and use:** everyday questions; MSA fronted question words come at A2 (`msa-questions-reading`).
- **Typical errors:** fronting every question word (en, es, fr, pt-BR); using MSA maadhaa in speech.
- **Teach and test:** answer-slot items (where would the answer go); mastery = in-situ question word in 8 of 10 productions and correct word choice. Mastery profile: G.

#### `having-3and-ma3a` · A1 · grammar
- **Form:** 3and- + suffix (owning), ma3aa- + suffix (on you now), li- + suffix (relatives, what is owed); negated ma-…-sh; past with كان.
- **Meaning and use:** Arabic has no verb "have"; the choice of preposition carries meaning.
- **Typical errors:** looking for a verb (all); 3and for "I have the keys on me" (all).
- **Teach and test:** three-way choice items with pictures; mastery = right preposition in 8 of 10, negation included. Mastery profile: G.

#### `fiih-there-is` · A1 · grammar
- **Form:** فيه (there is/are), مفيش (there is not), كان فيه (there was).
- **Meaning and use:** existence and availability (shops, transport); also "is there…?" by intonation.
- **Typical errors:** using a "be" word or 3and (es hay, fr il y a are fine as a frame); mish fiih instead of mafiish.
- **Teach and test:** mafiish taught as a chunk first and explained later by `negation-mish-ma-sh` (prerequisite changed 9 December 2026); availability role plays (kiosk); mastery = correct fiih/mafiish/kaan fiih in 9 of 10. Mastery profile: G.

#### `imperative-egy` · A1 · grammar
- **Form:** imperative stems with -i (f) and -u (pl), often with a prosthetic i-; the frequent irregular imperatives ta3aala, haat, khud, kul and iddi learnt as items; polite wrappers law samaHt, min faDlak.
- **Meaning and use:** instructions, directions, offers (itfaDDal); softened with wrappers for strangers.
- **Typical errors:** bare imperatives to strangers (all); masculine form to a woman.
- **Teach and test:** addressee-gender cued prompts; mastery = correct gender/number form and a wrapper with strangers in 8 of 10. Mastery profile: G.


#### `bare-imperfect-uses` · A1 · grammar
- **Form:** the imperfect stems (a-, ti-, yi-, ni-) without bi- after 3aayiz, mumkin, laazim and the other modals, after 3ashaan (purpose) and 2abl ma, in suggestions (yalla, khalliina) and wishes. Re-levelled from B1 on 9 December 2026.
- **Meaning and use:** the Egyptian substitute for the infinitive and subjunctive; the bi-/bare contrast (habit or now against dependent verb) is core from the first lessons, because the A1 frames in `wanting-and-can-egy` need it.
- **Typical errors:** bi- after modals (all, because the bi- form is learnt first); infinitive-like forms invented (en, es, fr, pt-BR look for an infinitive); hi learners transfer the -naa infinitive frame.
- **Teach and test:** taught with `present-tense-egy` as a contrast pair: bi- or not sorting, then the frame chunks 3aayiz/mumkin/laazim + verb in Say it or tiles; mastery = 9 of 10 correct bi- or bare choices, plus one bare imperfect produced after a modal. Mastery profile: G.

#### `wanting-and-can-egy` · A1 · grammar
- **Form:** عايز / عايزة / عايزين (participle) + noun or bare imperfect; ممكن + bare imperfect or noun; لازم + bare imperfect.
- **Meaning and use:** wanting, asking permission and possibility, obligation; the most useful A1 frames for transactions.
- **Typical errors:** agreement of 3aayiz with the speaker's gender missed (all); bi- after mumkin.
- **Teach and test:** shop role plays; mastery = correct agreement and bare imperfect after the modal in 9 of 10. Mastery profile: G.

#### `nisba-adjectives` · A1 · grammar
- **Form:** -i (m), -iyya (f), plural -iyyiin (Egyptian) / -iyyuun (MSA), sometimes a broken plural; ة of the base dropped.
- **Meaning and use:** nationality and origin (masri), and many everyday adjectives from nouns (taHti, 3arabi); also forms the -iyya abstract nouns at B2 (`word-building`).
- **Typical errors:** missing the feminine -iyya (all); es and pt-BR learners add their own nationality suffix.
- **Teach and test:** introduce-yourself chunks first; then derive from five country names; mastery = correct m/f/pl for ten nisbas. Mastery profile: G.

#### `quantifiers-egy` · A1 · grammar
- **Form:** kull + indefinite singular (every) or + definite (all of), ba3d (some of), shwayya, kitiir, kaam (+ singular noun).
- **Meaning and use:** amounts in shops and daily talk; kitiir and shwayya also as adverbs.
- **Typical errors:** kull + plural for "every" (all); kaam + plural noun (es, fr, pt-BR, en).
- **Teach and test:** picture quantity items; mastery = correct definiteness after kull and singular after kaam in 8 of 10. Mastery profile: G.


#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** about 250 core lemmas for people, objects and daily life, Egyptian form first with the MSA word on tap where it differs; frequency band: Egyptian list ranks 1–500 (§4.5).
- **Each entry carries:** Arabic script with harakat (script track), transliteration (until faded), gender, plural (broken plural spelled out), root, track tag, the other-track equivalent, audio in Cairo speech.
- **Typical errors:** learning only the MSA word from dictionaries (heritage and textbook learners); ignoring the plural.
- **Teach and test:** picture recognition, listening pick, then recall (Say it or joined tiles until `script-keyboard-input` is proved, typed Arabic after); mastery = recall plus correct plural for the first 150. Mastery profile: V.

#### `numbers-0-to-100` · A1 · vocabulary
- **Scope and size:** Egyptian cardinals wa7id to miyya: the teens in -taashar, the tens in -iin, compounds units-first (wa7id w-3ishriin); Arabic-Indic digits alongside; MSA number words recognised in print only. The duals of time units (yomeen, sa3teen) are met as chunks here, and explain why two + noun is usually a dual; the dual itself is taught at A2 (`dual-forms`).
- **Each entry carries:** Egyptian form, digit in both systems, MSA form on tap; for 3–10 the short form used before nouns (talat, arba3) noted.
- **Typical errors:** tens-first order (en, es, fr, pt-BR, zh-Hans; hi is units-first too, so positive transfer); MSA forms in speech.
- **Teach and test:** dictation of prices and phone numbers; mastery = 20 random numbers heard and written, 20 said, units-first order kept. Mastery profile: V.

#### `numbers-time` · A1 · vocabulary
- **Scope and size:** prices in gineeh and 2irsh, clock time with is-saa3a, wi-nuSS, wi-rub3, wi-tilt, illa, dates with month names (`days-months-seasons`); sa3teen and yomeen as chunks for two hours and two days.
- **Each entry carries:** the frame by label, digits in both systems, audio.
- **Typical errors:** "it is" before the time (all); confusing illa (to) and wi (past).
- **Teach and test:** clock and price-tag items; mastery = 10 times and 10 prices understood and produced. Mastery profile: V.

#### `family-vocab` · A1 · vocabulary
- **Scope and size:** about 30 lemmas: parents, siblings, children, spouse, grandparents, and the four uncle/aunt words (3amm/3amma paternal, khaal/khaala maternal), cousins as "son of my 3amm" etc.
- **Each entry carries:** gender, plural, possessed forms (abuuya, akhuuya: the special stems of abb and akh), polite and child forms.
- **Typical errors:** one word for uncle (en, es, fr, pt-BR); hi learners have the paternal/maternal split (positive transfer: chacha/mama).
- **Teach and test:** family-tree items; mastery = paternal vs maternal choice correct in 8 of 10 and possessed forms of abb/akh produced. Mastery profile: V.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope and size:** about 60 lemmas: everyday Egyptian dishes and staples (3eesh, fuul, Ta3miyya, koshari), drinks (shaay, 2ahwa, 3aSiir), and the MSA menu words.
- **Each entry carries:** track tag (menu MSA vs spoken Egyptian), collective/unit status where relevant (`collective-and-unit-nouns`), plural.
- **Typical errors:** MSA khubz for bread in speech; pronouncing ق in 2ahwa as q in Cairo speech.
- **Teach and test:** menu reading (MSA) plus ordering (Egyptian); mastery = 30 items recognised in print and 20 produced in speech. Mastery profile: V.

#### `home-vocab` · A1 · vocabulary
- **Scope and size:** about 40 lemmas: rooms (2oDa, Saala, maTbakh, Hammaam), furniture, appliances (many loans).
- **Each entry carries:** gender, plural, loan origin where relevant.
- **Typical errors:** MSA ghurfa in speech; plural of loans.
- **Teach and test:** picture labelling; mastery = 25 recalled. Mastery profile: V.

#### `colors-vocab` · A1 · vocabulary
- **Scope and size:** basic colours in the af3al / fa3la / fu3l pattern (masculine, feminine, plural), plus loan colours (beej, bambi) that do not inflect.
- **Each entry carries:** all three forms; Egyptian feminine without final hamza (Hamra).
- **Typical errors:** using the masculine for every noun (all); inflecting loan colours.
- **Teach and test:** agreement items with nouns of each gender; mastery = all three forms for eight colours. Mastery profile: V.

#### `body-vocab` · A1 · vocabulary
- **Scope and size:** about 30 lemmas and the frame "my X hurts" (X + suffix + biywga3ni / waja3 by label).
- **Each entry carries:** gender (paired body parts are feminine), dual for pairs, plural.
- **Typical errors:** masculine agreement with feminine paired parts (all).
- **Teach and test:** pharmacy role play; mastery = 20 parts plus the pain frame. Mastery profile: V.

#### `clothing-vocab` · A1 · vocabulary
- **Scope and size:** about 25 lemmas, many loans (bantaloon, 2amiiS with MSA qamiiS on tap, jakitta), sizes.
- **Each entry carries:** loan origin, plural, gender.
- **Typical errors:** fr and en learners use the source-language pronunciation of loans.
- **Teach and test:** shop scene; mastery = 15 recalled with Egyptian pronunciation. Mastery profile: V.

#### `weather-vocab` · A1 · vocabulary
- **Scope and size:** about 15 lemmas: Harr, bard, shams, hawa, maTar, the frames "it is hot" (id-dunya Harr by label).
- **Each entry carries:** whether used as noun or adjective in the frame.
- **Typical errors:** adding a subject "it" (en, fr).
- **Teach and test:** weather-icon items; mastery = 10 recalled in the frame. Mastery profile: V.

#### `places-town-vocab` · A1 · vocabulary
- **Scope and size:** about 40 lemmas: street, square, metro station, pharmacy, mosque, church, market, kiosk, bank, hospital; many appear on MSA signs.
- **Each entry carries:** track (sign form vs spoken form where they differ), plural.
- **Typical errors:** only the sign (MSA) form learnt; mispronouncing ق in place names.
- **Teach and test:** map items and sign reading; mastery = 25 recognised in print and 20 produced. Mastery profile: V.

#### `directions-vocab` · A1 · vocabulary
- **Scope and size:** yimiin, shimaal, 3ala Tuul, 2uddaam, wara, gamb, 2urayyib, b3iid, and the landmark style of Cairo directions.
- **Each entry carries:** whether it takes a suffix (gambi, 2uddaamak).
- **Typical errors:** shimaal heard as "north" (MSA meaning) instead of "left" (Egyptian); hi and en learners expect street names.
- **Teach and test:** route-following listening; mastery = a five-step route followed and given. Mastery profile: V.

#### `jobs-vocab` · A1 · vocabulary
- **Scope and size:** about 30 jobs, each with its feminine (mostly ة) and plural.
- **Each entry carries:** m/f/pl, the title used in address where one exists (`names-titles-and-kunya`).
- **Typical errors:** masculine for women (all).
- **Teach and test:** introduce-yourself items; mastery = m/f/pl for 15 jobs. Mastery profile: V.

#### `days-months-seasons` · A1 · vocabulary
- **Scope and size:** days (il-7add to is-sabt), the European-derived months used in Egypt (yanaayir…), seasons; Levantine month names and Hijri months recognised.
- **Each entry carries:** the day–number link (it-tneen, it-talaat), the Hijri name for Ramadan and the Eids.
- **Typical errors:** expecting the week to start Monday; confusing il-7add (Sunday) with "one".
- **Teach and test:** calendar items; mastery = all days and months recognised and produced. Mastery profile: V.

#### `common-adjectives` · A1 · vocabulary
- **Scope and size:** about 60 adjectives with opposites (kwayyis/wiHish, kibiir/Sughayyar), with m/f/pl forms.
- **Each entry carries:** all forms including broken plurals (kubaar), the elative (`comparatives-and-elatives`).
- **Typical errors:** masculine only (all); MSA jayyid in speech.
- **Teach and test:** opposite pairs, agreement items; mastery = 40 adjectives with correct agreement. Mastery profile: V.

#### `common-verbs` · A1 · vocabulary
- **Scope and size:** the 80 most frequent Egyptian verbs, each learnt as a past/present pair (raa7/yiruu7, 3amal/yi3mil) with its stem vowel.
- **Each entry carries:** both stems, root, verb form (I–X), weak-letter flag, masdar on tap.
- **Typical errors:** guessing the imperfect vowel (all); using MSA citation (3sg perfect) as an infinitive.
- **Teach and test:** pair recall; mastery = both stems for 50 verbs. Mastery profile: V.

#### `signs-and-print-vocab-msa` · A1 · vocabulary
- **Scope and size:** about 80 MSA print words: dukhuul, khuruug, maftuuH, mughlaq, mamnuu3, idfa3, isHab, menu headings, price words; read, not spoken.
- **Each entry carries:** MSA form, Egyptian spoken equivalent, a photo-style context label.
- **Typical errors:** reading them with Egyptian vowels (accepted) or not recognising them without harakat.
- **Teach and test:** sign recognition without harakat after the gate; mastery = 60 of 80 recognised unvowelled. Mastery profile: V.

#### `script-arabic-basics` · A1 · pronunciation
- **Contrast:** abjad vs alphabet: consonants and long vowels written, short vowels optional; joined letters; no capitals.
- **Scoring:** recognition items only (no audio scoring); the concept is proved by later letter concepts.
- **Families:** word-shape cards showing the same root with and without harakat (by label).
- **Teach and test:** one explainer card, then real-word reading in set 1; mastery = learner explains why a word can be read two ways (multiple choice). Mastery profile: S.

#### `script-reading-direction` · A1 · pronunciation
- **Contrast:** right-to-left Arabic, left-to-right digits and Latin inside it.
- **Scoring:** tap-in-reading-order items; no audio.
- **Families:** mixed lines with prices and brand names.
- **Teach and test:** order-tapping items; mastery = 10 mixed lines tapped in the right order. Mastery profile: S.

#### `script-letters-set-1` · A1 · pronunciation
- **Contrast:** ا ل م ن ي و ه ر ب ت in all positions.
- **Scoring:** letter-to-sound and sound-to-letter recognition; transcript scoring of read-aloud words.
- **Families:** real two- and three-letter words from these letters.
- **Teach and test:** `confusable` and `build` cards [V-doc `non-latin-foundation.md` §2]; mastery = two clean recognition proofs per letter. Mastery profile: S.

#### `script-letters-set-2` · A1 · pronunciation
- **Contrast:** ك س ع د ف ق ح ج; first sounds English lacks (ع ح).
- **Scoring:** recognition; ع/ح sounds scored only weakly by transcript.
- **Families:** set-2 letters against set-1 look-alikes.
- **Teach and test:** as set 1; mastery = two recognition proofs per letter. Mastery profile: S.

#### `script-letters-set-3` · A1 · pronunciation
- **Contrast:** ش ص خ ط ز ث ذ ض غ ظ ء; emphatic vs plain partners.
- **Scoring:** recognition; emphatics weakly by transcript.
- **Families:** ص/س, ط/ت, ض/د, ظ/ز pairs.
- **Teach and test:** as set 1; mastery = two recognition proofs per letter. Mastery profile: S.

#### `script-dot-families` · A1 · pronunciation
- **Contrast:** same base shape, different dots (ب ت ث ن ي; ج ح خ; د ذ; ر ز; س ش; ص ض; ط ظ; ع غ; ف ق).
- **Scoring:** tap-to-place dots; pick the letter.
- **Families:** the nine families listed.
- **Teach and test:** `confusable` cards; mastery = 90% across 30 mixed items. Mastery profile: S.

#### `script-positional-forms` · A1 · pronunciation
- **Contrast:** isolated, initial, medial, final shapes; large changes for ه ع غ ك ي.
- **Scoring:** match-the-shape and `build` items.
- **Families:** one letter across four positions in real words.
- **Teach and test:** build words from tiles that re-render joined [V-doc `languages/ar.md` §E.4]; mastery = 90% shape identification. Mastery profile: S.

#### `script-non-joining-letters` · A1 · pronunciation
- **Contrast:** ا د ذ ر ز و (and ة ء) do not join forward; gaps inside a word vs spaces between words.
- **Scoring:** word-boundary tapping.
- **Families:** words with two or three breaks.
- **Teach and test:** count-the-words items; mastery = 10 lines segmented correctly. Mastery profile: S.

#### `script-long-vowels` · A1 · pronunciation
- **Contrast:** ا و ي as aa uu ii and as consonants w y; ى at word end; long aa is usually written with ا, and the dagger-alif words are the exception (`script-dagger-alif-and-wasla`).
- **Scoring:** read-aloud transcript can catch wrong vowel quality only when it changes the word.
- **Families:** short/long pairs (`vowel-length`).
- **Teach and test:** sound-to-spelling items; mastery = long vowels written in dictation of 10 words. Mastery profile: S.

#### `script-harakat` · A1 · pronunciation
- **Contrast:** fatha, kasra, damma, sukun.
- **Scoring:** tap-to-place marks; reading vowelled words aloud.
- **Families:** one consonant skeleton read with different harakat.
- **Teach and test:** full vocalisation in the script track, fading (map § Reading aids); mastery = 90% mark placement on 20 words. Mastery profile: S.

#### `script-shadda-tanwin` · A1 · pronunciation
- **Contrast:** shadda (doubling) and tanwin -an -in -un; tanwin alif in fixed words (shukran, ahlan, jiddan).
- **Scoring:** placement items; shadda audible through `gemination`.
- **Families:** doubled/undoubled verb pairs (darasa/darrasa by label).
- **Teach and test:** placement and reading; mastery = shadda placed in 9 of 10 known words. Mastery profile: S.

#### `script-hamza-seats` · A1 · pronunciation
- **Contrast:** hamza on alif (أ إ), waw (ؤ), ya (ئ), on the line (ء), madda (آ).
- **Scoring:** recognition only at A1; productive seat rules at B1 (`msa-spelling-rules`).
- **Families:** common words with each seat.
- **Teach and test:** read and match; dropped hamza in answers accepted with a note; mastery = recognition of all seats. Mastery profile: S.


#### `script-dagger-alif-and-wasla` · A1 · pronunciation
- **Contrast:** written against said: the dagger alif (unwritten long aa) in a fixed handful of very frequent words (هذا, هذه, ذلك, لكن, الله, هؤلاء as labels), and hamzat al-wasl, whose vowel is said only at the start of an utterance and drops after a preceding word (the article ال; ابن, اسم, اثنان; Forms VII–X, their verbal nouns and many imperatives), against hamzat al-qat' (أ إ), which is always said. Added 9 December 2026 (resolver pass).
- **Scoring:** recognition and read-aloud: a transcript sees a missing long aa only when it makes another word; the wasla elision is not visible in a transcript (audio scoring later). Interim evidence is listening and read-aloud matching.
- **Families:** the dagger-alif words by label; wasla words after a particle (wa-, fi, bi-) against the same words utterance-first; وصل and قطع pairs by label (اسم against أسماء).
- **Typical errors:** reading هذا as hadha with a short a, and لكن as lakin with a short a (all, since the spelling hides the long vowel); saying the article vowel after wa- and fi (all); dropping the hamza of أ (hamzat al-qat') by analogy.
- **Teach and test:** shown with the small alif and the wasla sign in fully vowelled text during the script track, then without; listening pick and read-aloud of short phrases; mastery = 9 of 10 dagger-alif words read with long aa, and wasla vs qat' sorted correctly in 9 of 10. Mastery profile: S.

#### `script-special-shapes` · A1 · pronunciation
- **Contrast:** ة (-a, -it/-at in construct), ى (final alif), the obligatory لا ligature.
- **Scoring:** recognition and reading of construct forms.
- **Families:** ة words alone and in idafa.
- **Teach and test:** reading items; mastery = ة read correctly in isolation and construct in 9 of 10. Mastery profile: S.

#### `script-egyptian-spelling` · A1 · pronunciation
- **Contrast:** same letters, Cairo sounds (ق as 2, ج as g, ث/ذ as t/s, d/z); colloquial spellings without a standard (ده/دا, إيه/ايه).
- **Scoring:** reading Egyptian captions aloud scored against Cairo pronunciation; variant spellings accepted.
- **Families:** caption words with each correspondence.
- **Teach and test:** reveal cards; mastery = 10 Egyptian caption words read with Cairo values. Mastery profile: S.

#### `script-eastern-digits` · A1 · pronunciation
- **Contrast:** ٠–٩ against 0–9; look-alikes ٥ (5) vs 0, ٠ (0) as a dot, ٦ vs 7 shapes.
- **Scoring:** recognition and typing.
- **Families:** prices, plates, phone numbers.
- **Teach and test:** match and dictation; mastery = 20 multi-digit numbers read. Mastery profile: S.

#### `script-handwriting-strokes` · A1 · pronunciation
- **Contrast:** right-to-left strokes, body first, dots and marks last.
- **Scoring:** finger tracing against authored medians [V-doc `languages/ar.md` §E.6].
- **Families:** 28 isolated letters; joins for the 12 most frequent.
- **Teach and test:** tracing; mastery = each traced letter within tolerance twice. Mastery profile: S.

#### `script-keyboard-input` · A1 · pronunciation
- **Contrast:** the iOS Arabic layout; automatic joining; Arabizi in chat tasks.
- **Scoring:** typed answers normalised (map, grading note 3; `languages/ar.md` §E.3).
- **Families:** letters in non-obvious key positions.
- **Teach and test:** short typing items; mastery = 10 words typed correctly. Mastery profile: S.

#### `script-reading-fluency` · A1 · pronunciation
- **Contrast:** decoding without transliteration; the reading gate.
- **Scoring:** timed recognition of signs, menus and captions without the aid layer.
- **Families:** real signage and caption lines (by label).
- **Teach and test:** gate test; mastery = gate passed (transliteration off by default afterwards) [V-doc `non-latin-foundation.md` §2.4]. Mastery profile: S.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names (alif, baa, taa …) and the traditional order (not the teaching order).
- **Scoring:** spelling-aloud transcript checked letter by letter.
- **Families:** foreign names written in Arabic letters (p → ب, v → ف conventions).
- **Teach and test:** spell-your-name items; mastery = own name and two others spelled and written. Mastery profile: S.

#### `emphatic-consonants` · A1 · pronunciation
- **Contrast:** ص ض ط ظ against س د ت ز; vowel backing around emphatics.
- **Scoring:** transcript catches only word-changing errors (صيف/سيف); full scoring needs phoneme audio later.
- **Families:** minimal pairs by consonant pair.
- **Teach and test:** listening discrimination first, then production; mastery = 85% discrimination on pairs. Mastery profile: P.

#### `pharyngeals-ain-ha` · A1 · pronunciation
- **Contrast:** ع vs hamza and ا; ح vs ه and خ.
- **Scoring:** transcript catches word-changing errors; ع dropped is the commonest failure.
- **Families:** pairs with ع/ء and ح/ه.
- **Teach and test:** discrimination, then production in high-frequency words; mastery = 85% discrimination. Mastery profile: P.

#### `khaa-and-ghayn` · A1 · pronunciation
- **Contrast:** خ vs ك, ح; غ vs ر, ق.
- **Scoring:** transcript, weak.
- **Families:** pairs by contrast.
- **Teach and test:** es (j) and fr (r) speakers get positive-transfer hints; mastery = 85% discrimination. Mastery profile: P.

#### `qaf-jim-and-interdentals` · A1 · pronunciation
- **Contrast:** Cairo 2 for ق and g for ج; ث is t in everyday words and s in learned ones, ذ is d (everyday) or z (learned), ظ is D (emphatic d, everyday) or Z (emphatic z, learned); the learned values go with `learned-words-keep-qaf`. MSA values when reading MSA.
- **Scoring:** track-aware: Cairo values expected in Egyptian items, MSA values (Egyptian g accepted) in MSA items.
- **Families:** everyday words with each letter.
- **Teach and test:** reveal cards and listening; mastery = correct value by track in 9 of 10. Mastery profile: P.

#### `vowel-length` · A1 · pronunciation
- **Contrast:** short vs long vowels. In Cairo speech a long vowel occurs only in a stressed syllable: it shortens when a suffix moves the stress away, and before two consonants.
- **Scoring:** transcript catches word-changing length errors only.
- **Families:** short/long pairs (by label).
- **Teach and test:** discrimination then production; mastery = 85% discrimination. Mastery profile: P.

#### `gemination` · A1 · pronunciation
- **Contrast:** single vs doubled consonants (form I vs form II verbs, adjectives).
- **Scoring:** transcript catches verb-form changes.
- **Families:** form I/II pairs.
- **Teach and test:** discrimination; mastery = 85%. Mastery profile: P.

#### `sun-and-moon-letters` · A1 · pronunciation
- **Contrast:** l of the article assimilated before the 14 sun letters (ت ث د ذ ر ز س ش ص ض ط ظ ل ن: t th d dh r z s sh S D T Z l n) and kept before the moon letters; in Cairo speech it also commonly assimilates to ج (g, ig-g-) and optionally to ك and ق, both accepted in Egyptian items.
- **Scoring:** read-aloud transcript cannot see it; audio scoring later.
- **Families:** sun vs moon noun lists.
- **Teach and test:** sort items, then reading aloud; mastery = 90% correct sorting. Mastery profile: P.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** rising yes/no question vs falling statement on the same words; MSA adds hal in print.
- **Scoring:** not scorable from transcript; audio later.
- **Families:** statement/question pairs by label.
- **Teach and test:** listening pick then imitation; mastery = 90% listening discrimination. Mastery profile: P.

#### `long-ee-oo-and-diphthongs` · A1 · pronunciation
- **Contrast:** Egyptian ee and oo where MSA reads ay and aw (same written ي and و after fatha).
- **Scoring:** track-aware: either accepted in its track; transcripts cannot see the difference.
- **Families:** high-frequency words with the correspondence (house, day, why: by label).
- **Teach and test:** reveal card with both readings; mastery = right reading for the track in 8 of 10. Mastery profile: P.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings in Cairo: name, origin (nisba), work, family and where you live; the questions Egyptians ask early (married? children? religion is rarely asked directly).
- **Frame by label:** ana + name; ana min + place / ana + nisba; bi- verb + job; ism + suffix + eh as the return question frame.
- **Register boundary:** Egyptian speech; with elders add حضرتك; MSA self-introduction only in formal writing (B1).
- **Teach and test:** scripted role play, then free intro; mastery = five facts given and two asked with correct gender forms. Mastery profile: F.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, football, films and music talk.
- **Frame by label:** ba7ibb + noun/verb, mish ba7ibb, 3aagibni (agreeing with the thing liked), kamaan (me too), wala ana (me neither, by label); ana la2 means not me / I don't.
- **Register boundary:** Egyptian; MSA uHibbu recognised only.
- **Teach and test:** preference surveys; mastery = 3aagib agreeing with the liked thing in 8 of 10. Mastery profile: F.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** kiosk, shop, market, koshari shop, pharmacy; paying cash or by phone wallet; friendly bargaining in markets.
- **Frame by label:** bikaam; 3aayiz + item; mumkin + item; fakka (change); khaliiha 3alayya-type insistence recognised.
- **Register boundary:** Egyptian; ya ustaaz / ya madaam to sellers; no bargaining in fixed-price shops (taught as culture).
- **Teach and test:** role plays with price dictation; mastery = complete purchase with price understood. Mastery profile: F.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post or comment about what you did or liked.
- **Frame by label:** perfect verb + place; 3aagibni; emoji; Arabizi accepted.
- **Register boundary:** colloquial Egyptian in Arabic script or Arabizi; MSA would sound stiff here.
- **Teach and test:** compose-a-caption items graded on content and track; mastery = two posts with correct past forms. Mastery profile: F.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a price, time, platform, name or the gist of an MSA sign to a companion.
- **Frame by label:** biy2uul + info; maktuub + info (it says); in English or the learner's language where the task asks.
- **Register boundary:** reading MSA, relaying in Egyptian or the learner's language.
- **Teach and test:** sign-to-message items; mastery = 8 of 10 facts relayed correctly. Mastery profile: F.

#### `everyday-faith-formulas` · A1 · phrasing
- **Situation:** formulas Muslims and Christians in Egypt both use daily: in shaa2 allaah (hope, polite maybe), il-7amdu lillaah (thanks, how are you reply), maa shaa2 allaah (admiring without envy), ya rabb.
- **Frame by label:** the formulas as fixed chunks with their social function.
- **Register boundary:** never drilled as jokes, games or wrong-answer distractors (map, grading note 7); learners of any or no faith use them socially.
- **Teach and test:** situation-to-formula matching; mastery = correct formula in 8 of 10 situations. Mastery profile: F.

#### `greetings-politeness` · A1 · register
- **Situation:** greetings with set replies: ahlan / ahlan biik; SabaaH il-kheer / SabaaH in-nuur; is-salaamu 3aleekum / wa-3aleekum is-salaam; thanks and apologies (shukran, 3afwan, aasif, ma3lesh).
- **Frame by label:** call-and-response pairs, learnt as pairs.
- **Register boundary:** salaam greeting widely used; replies must match the greeting; gendered biik/biiki.
- **Teach and test:** reply-to-greeting items; mastery = right reply to 10 greetings. Mastery profile: F.

#### `two-arabics-diglossia` · A1 · register
- **Situation:** why there are two Arabics; which one each card uses (track labels).
- **Frame by label:** Egyptian = speech; MSA = print and news; one script for both.
- **Register boundary:** neither is presented as wrong or lesser (map header, point 5).
- **Teach and test:** sorting items (where would you meet this?); mastery = 9 of 10 contexts sorted. Mastery profile: F.

#### `polite-address-egy` · A1 · register
- **Situation:** strangers, elders, officials, shopkeepers.
- **Frame by label:** حضرتك (polite you, with 2nd-person verbs), ya ustaaz, ya madaam, ya 7agg/7agga, ya basha, ya ganaab, ya fandim recognised.
- **Register boundary:** inta/inti with peers and children; ya basha and ya ganaab are street-friendly or ironic in some settings (noted).
- **Teach and test:** pick-the-address items by addressee age and role; mastery = 8 of 10. Mastery profile: F.

### A2

#### `active-participles-egy` · A2 · grammar
- **Form:** faa3il pattern (and mu- forms for derived verbs) with -a (f) and -iin (pl): raayi7, 3aarif, saakin, waakhid.
- **Meaning and use:** states (knowing, living, wanting), going-to with motion verbs, and recent results (perfect-like).
- **Typical errors:** bi- verb for states (3aarif vs biya3rif); missing agreement.
- **Teach and test:** contrast cards participle vs bi- verb; mastery = 8 of 10 correct choices. Mastery profile: G.

#### `kaan-and-past-habits` · A2 · grammar
- **Form:** كان (inflected) + noun/adjective/prepositional phrase; كان + bi- imperfect (used to, was doing); 3ammaal + imperfect (going on and on).
- **Meaning and use:** past states and past habits; the past of nominal sentences.
- **Typical errors:** perfect for past habits (es, fr, pt-BR map imperfecto/imparfait well if shown); uninflected kaan.
- **Teach and test:** then-and-now items; mastery = kaan + bi- for habits in 8 of 10. Mastery profile: G.

#### `object-suffixes-egy` · A2 · grammar
- **Form:** -ni (me), -ak, -ik, -u/-h, -ha, -na, -ku, -hum on verbs; stress shifts and vowel lengthening before -sh in the negative.
- **Meaning and use:** pronoun objects always attach; free pronouns are not objects.
- **Typical errors:** -i instead of -ni for "me" (all); stress errors in negatives.
- **Teach and test:** tile building; mastery = 9 of 12 correct, including two negatives. Mastery profile: G.

#### `indirect-object-li` · A2 · grammar
- **Form:** -li, -lak, -lik, -lu, -laha, -lina, -luku, -luhum attached to the verb; double objects (direct + li-) on one verb.
- **Meaning and use:** to/for someone: give, say, bring, send.
- **Typical errors:** separate li- word; wrong order with two suffixes.
- **Teach and test:** request items; mastery = 8 of 10 including two double-object forms. Mastery profile: G.

#### `comparatives-and-elatives` · A2 · grammar
- **Form:** af3al (akbar, a7san) with min (than); af3al + indefinite noun or idafa for superlative. Invariant in Egyptian; MSA has the feminine elative fu3laa (kubraa, uulaa) in attributive use, recognised at A2 and produced in formal writing at B2.
- **Meaning and use:** comparison in both tracks.
- **Typical errors:** a word for "more" with the base adjective (en, es, fr, pt-BR); feminine forms of af3al in Egyptian.
- **Teach and test:** compare-two-items cards; mastery = 10 elatives formed and used. Mastery profile: G.

#### `relative-illi` · A2 · grammar
- **Form:** اللي (invariant) after a definite noun; resumptive pronoun in the clause for non-subjects.
- **Meaning and use:** who, which, that; also free relatives (whoever).
- **Typical errors:** missing the resumptive pronoun (en, es, fr, pt-BR); illi after an indefinite noun (`indefinite-relative-clauses`).
- **Teach and test:** combine-two-ideas tiles; mastery = resumptive pronoun present in 8 of 10. Mastery profile: G.

#### `roots-and-patterns` · A2 · grammar
- **Form:** three-consonant roots on patterns (fa3al, fi3aal, maf3al, faa3il …), by label.
- **Meaning and use:** finding families of words and guessing meaning; the dictionary order of MSA dictionaries.
- **Typical errors:** treating weak letters as root consonants or the reverse.
- **Teach and test:** root-family cards; extract-the-root items; mastery = root found in 15 of 20 known words. Mastery profile: G.

#### `weak-verbs-egy` · A2 · grammar
- **Form:** hollow (shaaf/yishuuf), defective (mishi/yimshi), doubled (7abb/yi7ibb), and the frequent irregulars (gih, kal, khad).
- **Meaning and use:** most of the top 50 verbs are weak; stems change with person.
- **Typical errors:** regularising the past stem (target shuft, error *shaaft, by label); wrong imperfect vowel.
- **Teach and test:** paradigm cards for each class; mastery = all persons for five weak verbs. Mastery profile: G.

#### `modals-extended-egy` · A2 · grammar
- **Form:** il-mafruuD (should), yimkin (maybe), ya reet (I wish), Daruuri (necessary), with the bare imperfect.
- **Meaning and use:** advice, possibility, wishes.
- **Typical errors:** bi- after modals; ya reet with the wrong tense for past regrets (B1).
- **Teach and test:** advice items; mastery = 8 of 10. Mastery profile: G.

#### `time-clauses-lamma` · A2 · grammar
- **Form:** لما, قبل ما, بعد ما, أول ما with the perfect (past) or bare imperfect (future/general).
- **Meaning and use:** when, before, after, as soon as.
- **Typical errors:** future ha- inside the time clause (en, fr); missing ma after 2abl/ba3d.
- **Teach and test:** sequence items; mastery = correct verb form in 8 of 10. Mastery profile: G.

#### `real-conditionals-egy` · A2 · grammar
- **Form:** law or iza + perfect in the if-clause; result with ha-, imperative or bi-.
- **Meaning and use:** real and likely conditions; the perfect does not mean past here.
- **Typical errors:** imperfect in the if-clause (all); reading the perfect as past.
- **Teach and test:** if-then tiles; mastery = perfect in the if-clause in 9 of 10. Mastery profile: G.

#### `dual-forms` · A2 · grammar
- **Form:** -een (Egyptian), -aan/-ayn (MSA), with ة becoming -it-/-at-; agreement in plural in Egyptian.
- **Meaning and use:** two of a noun, replacing the number two; frequent with time units.
- **Typical errors:** itneen + plural (all); dual agreement on Egyptian verbs.
- **Teach and test:** count-two items; mastery = 10 duals including ة nouns. Mastery profile: G.

#### `number-noun-agreement` · A2 · grammar
- **Form:** 3–10 + plural (short number forms), 11+ + singular; Egyptian simplifications; the MSA gender polarity recognised at B1.
- **Meaning and use:** counting things and money.
- **Typical errors:** plural after 11+ (all); full number forms before nouns.
- **Teach and test:** price and count items; mastery = 9 of 10. Mastery profile: G.

#### `msa-sentence-types-reading` · A2 · grammar
- **Form:** verb-first (VS) news sentences, nominal sentences (SV), laysa.
- **Meaning and use:** recognising who does what in headlines and notices; at A2 the productive step is rebuilding verb-first order from tiles; free writing from B1.
- **Typical errors:** reading the first noun as subject in VS order; missing the singular verb before a plural subject.
- **Teach and test:** who-did-what items on short headlines, then tile rebuilds of verb-first order (singular verb before a plural subject); mastery = 8 of 10 recognised and 8 of 10 correct rebuilds. Mastery profile: G.

#### `msa-pronouns-demonstratives` · A2 · grammar
- **Form:** anaa, anta, anti, huwa, hiya, naHnu, antum, hum; haadhaa, haadhihi, haa2ulaa2, dhaalika, tilka; demonstrative before the noun.
- **Meaning and use:** print reference; near/far contrast.
- **Typical errors:** Egyptian order (noun + ده) carried into MSA; haadhaa with feminine nouns.
- **Teach and test:** pair cards Egyptian/MSA; productive route: choose and type the MSA demonstrative for a given noun (haadhaa/haadhihi by gender) and rebuild demonstrative + noun order from tiles; mastery = 9 of 10 recognised and 8 of 10 correct productive items. Mastery profile: G.

#### `msa-tense-markers-reading` · A2 · grammar
- **Form:** sa-, sawfa (future), lam (past negative + jussive), lan (future negative), qad (+ perfect: has; + imperfect: may), maa, laa.
- **Meaning and use:** time and negation in print.
- **Typical errors:** reading lam + imperfect as present (all).
- **Teach and test:** time-of-event items, then the productive route: choose the marker for a given time and polarity (sa-, lam, lan, qad) and place it in a tile frame; mastery = 9 of 10 recognised and 8 of 10 correct choices. Mastery profile: G.

#### `collective-and-unit-nouns` · A2 · grammar
- **Form:** collective (masculine, uncountable) and unit noun in ة, with a sound plural -aat for counted units.
- **Meaning and use:** produce, eggs, trees, animals, materials: the general kind vs one or several counted.
- **Typical errors:** plural for the general kind (en, es, fr, pt-BR); counting with the collective.
- **Teach and test:** market items by kilo vs by piece; mastery = collective/unit/plural chosen correctly in 8 of 10. Mastery profile: G.

#### `reflexive-and-reciprocal` · A2 · grammar
- **Form:** nafs- + suffix (myself, yourself; also "the same", "want to"); ba3d (each other) in Egyptian, ba3Duhum ba3Dan in MSA.
- **Meaning and use:** reflexive and reciprocal reference; derived verb forms V, VI, VIII cover many reflexive/reciprocal verbs (B1).
- **Typical errors:** nafs- meaning "same" misread as reflexive; es and fr se transfer to verbs.
- **Teach and test:** contrast items; mastery = 8 of 10. Mastery profile: G.

#### `lissa-duration-frequency-egy` · A2 · grammar
- **Form:** lissa + participle/perfect (still, just), lissa + negation (not yet), khalaaS (already, done), ba2aa- + suffix + time (for how long), min + time (since/ago), kull, marra, daayman, saa3aat, abadan.
- **Meaning and use:** duration, recency and frequency, constant in conversation.
- **Typical errors:** a present-perfect structure transferred (en, es, fr, pt-BR); lissa read only as "still".
- **Teach and test:** timeline items; mastery = 8 of 10. Mastery profile: G.

#### `negative-indefinites-egy` · A2 · grammar
- **Form:** negation + 7add (anyone), 7aaga (anything), wala + noun (not a single), abadan (never), khaaliS (at all); wala … wala (neither … nor).
- **Meaning and use:** nobody, nothing, never; negation is still required on the verb.
- **Typical errors:** dropping the verb negation (en "nobody came" transfer); es/pt-BR/fr negative concord is positive transfer.
- **Teach and test:** answer-in-the-negative items; mastery = 8 of 10. Mastery profile: G.

#### `msa-questions-reading` · A2 · grammar
- **Form:** hal, a-; maadhaa (with verbs), maa (with nouns), man, ayna, mataa, kayfa, kam (+ accusative singular), limaadhaa, ayy.
- **Meaning and use:** questions in print, headlines, forms and news; each paired with its Egyptian word.
- **Typical errors:** maadhaa vs maa confusion; using MSA forms in Egyptian speech items (flagged, not failed).
- **Teach and test:** pair matching and reading items; productive route: build an MSA question from tiles (hal or the question word fronted); mastery = 9 of 10 recognised and 8 of 10 correct tile builds. Mastery profile: G.

#### `prohibitions-and-lets-egy` · A2 · grammar
- **Form:** ma-ti-…-sh (negative imperative), balaash (+ noun or bare imperfect), mamnuu3 (signs); yalla, khalliina (+ bare imperfect); MSA laa + jussive recognised.
- **Meaning and use:** telling someone not to do something, signs, and suggesting doing something together.
- **Typical errors:** mish + imperative (all); bi- after yalla.
- **Teach and test:** sign reading and role play; mastery = 8 of 10. Mastery profile: G.

#### `similarity-and-equality` · A2 · grammar
- **Form:** zayy + noun/suffix, zayy ma + clause, nafs il- + noun, mish zayy; MSA mithl, ka- recognised.
- **Meaning and use:** like, as, the same as, as … as (zayy for equality).
- **Typical errors:** an elative with "as" (en "as big as" transfer).
- **Teach and test:** comparison items; mastery = 8 of 10. Mastery profile: G.

#### `msa-suffix-pronouns` · A2 · grammar
- **Form:** -ii/-nii, -ka, -ki, -hu, -haa, -naa, -kum, -hum, -humaa, -hunna, -kunna (by label); vowel harmony -hi/-him after i.
- **Meaning and use:** reading print, where these suffixes differ from Egyptian (-hu vs -u, -kum vs -ku).
- **Typical errors:** reading ـه as Egyptian -u (accepted aloud in Egyptian items, flagged in MSA items).
- **Teach and test:** pair cards; productive route: choose and type the MSA suffix on a given noun, verb or preposition; mastery = 9 of 10 recognised and 8 of 10 correct typed suffixes. Mastery profile: G.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope and size:** about 50 lemmas: price, change (fakka, baa2i), discount, size, return, receipt, phone wallet, instalments; Egyptian list ranks to ~1,500.
- **Each entry carries:** track, plural, collocations (by label).
- **Typical errors:** MSA words in market speech; English "cash" style loans not recognised.
- **Teach and test:** role plays with receipts; mastery = 35 recalled. Mastery profile: V.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope and size:** about 50 lemmas: metro, microbus, taxi and ride apps, train, ticket, station, stop, platform, fare.
- **Each entry carries:** track (station signs are MSA), plural, loans (uubar, taks).
- **Typical errors:** MSA sign words in speech.
- **Teach and test:** route and ticket items; mastery = 35 recalled. Mastery profile: V.

#### `health-vocab` · A2 · vocabulary
- **Scope and size:** about 50 lemmas: symptoms, pharmacy, doctor, medicine forms, appointments.
- **Each entry carries:** track (prescriptions and leaflets in MSA), gender, plural.
- **Typical errors:** body-part gender (`body-vocab`); MSA symptom words in speech.
- **Teach and test:** pharmacy role play; mastery = 35 recalled. Mastery profile: V.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope and size:** about 50 lemmas: getting up, meals (fiTaar, ghada, 3asha), work, prayer times as daily time markers, evenings out, sleep.
- **Each entry carries:** verb pairs (past/present), time collocations.
- **Typical errors:** ghada placed at noon (Egyptian lunch is mid-afternoon: culture note).
- **Teach and test:** describe-your-day items; mastery = 35 recalled. Mastery profile: V.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope and size:** about 50 lemmas, football first (league, national team, goal, match, fan), films, music, outings, cafés.
- **Each entry carries:** loans (gool, maatsh), plural.
- **Typical errors:** none specific; register of club rivalry kept light.
- **Teach and test:** football clip items; mastery = 35 recalled. Mastery profile: V.

#### `describing-people` · A2 · vocabulary
- **Scope and size:** about 40 adjectives for appearance and character, many in colour/defect pattern.
- **Each entry carries:** m/f/pl, connotation flags (polite alternatives for weight and age).
- **Typical errors:** blunt adjectives where Egyptians soften.
- **Teach and test:** picture description; mastery = 25 recalled with agreement. Mastery profile: V.

#### `feelings-vocab` · A2 · vocabulary
- **Scope and size:** about 40 lemmas: emotions and states, many as participles (za3laan, mabsuuT, ta3baan, 2al2aan).
- **Each entry carries:** m/f/pl, the frame with min or 3ala (by label).
- **Typical errors:** agreement with the speaker's gender missed.
- **Teach and test:** emoji-to-word items; mastery = 25 recalled. Mastery profile: V.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope and size:** about 40 lemmas: the Nile, sea, desert, seasons, common animals (collective/unit where relevant).
- **Each entry carries:** collective/unit status, plural.
- **Typical errors:** counting collectives (`collective-and-unit-nouns`).
- **Teach and test:** picture items; mastery = 25 recalled. Mastery profile: V.

#### `egy-msa-word-pairs` · A2 · vocabulary
- **Scope and size:** the 300 most frequent pairs where the tracks differ (now: dilwa2ti/al-aan; want: 3aayiz/uriidu; how: izzay/kayfa; good: kwayyis/jayyid; where: feen/ayna), linked across the two frequency lists (§4).
- **Each entry carries:** both forms, root relation (same root or unrelated), which counts as two lemmas (map, § Vocabulary targets).
- **Typical errors:** MSA words in Egyptian speech (heritage and textbook learners); Egyptian forms in formal writing.
- **Teach and test:** pair cards in both directions; mastery = 200 pairs recognised both ways. Mastery profile: V.

#### `loanwords-in-egyptian` · A2 · vocabulary
- **Scope and size:** about 100 everyday loans from English, French, Italian and Turkish, with Egyptian sounds and plurals (asanseer, tilifoon, bantaloon).
- **Each entry carries:** source language, Egyptian plural, stress.
- **Typical errors:** source-language pronunciation (en, fr); fr learners guess French meanings that drifted (`false-friends`).
- **Teach and test:** listening recognition; mastery = 60 recognised, 30 produced with Egyptian sounds. Mastery profile: V.

#### `big-numbers-ordinals-fractions` · A2 · vocabulary
- **Scope and size:** miyya, miteen, the hundreds (tultumiyya …), alf, alfeen, talat t-alaaf, malyoon; ordinals awwil to 3aashir; fractions nuSS, rub3, tilt.
- **Each entry carries:** Egyptian form, digit forms, MSA form on tap, the noun form after each (singular after miyya and alf).
- **Typical errors:** tens-first order inside compounds; plural after miyya.
- **Teach and test:** price, floor and date dictation; mastery = 20 large numbers and 10 ordinals. Mastery profile: V.

#### `word-stress-egy` · A2 · pronunciation
- **Contrast:** Cairo stress by syllable weight: a heavy final syllable (CVVC, CVCC) takes it; otherwise a heavy penult; otherwise the penult or antepenult by the Cairene counting rule. It shifts with suffixes and differs from MSA and Levantine in some word shapes (Cairene madrása against MSA/Levantine mádrasa).
- **Scoring:** not visible in transcripts; audio scoring later.
- **Families:** a stem with and without suffixes (by label).
- **Teach and test:** stress-tap items; mastery = 80% stress placement in listening. Mastery profile: P.

#### `connected-speech-egy` · A2 · pronunciation
- **Contrast:** short-vowel elision, article and prepositions joined to the next word, helping vowels in clusters.
- **Scoring:** transcripts tolerate it; listening items test it.
- **Families:** citation form vs phrase form (by label).
- **Teach and test:** slow-to-normal listening ladders; mastery = 80% comprehension at normal speed on learner clips. Mastery profile: P.

#### `msa-reading-aloud-pausal` · A2 · pronunciation
- **Contrast:** reading MSA without case endings at pauses, with the wasla vowel elided across words (`script-dagger-alif-and-wasla`); MSA q, th, dh modelled, Egyptian values accepted at A2.
- **Scoring:** transcript checks words; sounds by later audio scoring.
- **Families:** short notices and headlines.
- **Teach and test:** read-aloud items; mastery = a short notice read with correct pausal endings and wasla elision; Egyptian consonant values accepted until `msa-standard-sounds` (B1). Mastery profile: P.

#### `learned-words-keep-qaf` · A2 · pronunciation
- **Contrast:** Egyptians say q (and s, z for ث ذ) in learned, religious and news words, but 2 in everyday words.
- **Scoring:** track-aware lexicon flag per word.
- **Families:** everyday vs learned words from the same root (by label).
- **Teach and test:** sort items; mastery = 8 of 10. Mastery profile: P.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking simple sentences in speech and short messages.
- **Frame by label:** wi, bass, 3ashaan, ba3deen, 3ala fikra, walla (or, in questions) against aw; MSA wa, laakin, li-anna, thumma, aw, am.
- **Register boundary:** Egyptian set in speech, MSA set in print.
- **Teach and test:** link-two-ideas tiles; mastery = five connectors used correctly. Mastery profile: F.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, suggesting a time, accepting, declining politely.
- **Frame by label:** ta3aala/ta3aali, ma tiigi, yalla, in shaa2 allaah (with its polite-maybe reading), maashi, khalliiha marra tanya.
- **Register boundary:** an invitation is often declined once before acceptance (`hospitality-insistence`).
- **Teach and test:** role play with a decline; mastery = invite, accept and decline each once. Mastery profile: F.

#### `online-transactions` · A2 · phrasing
- **Situation:** delivery and ride apps, phone-wallet payments, app messages in Egyptian with English words.
- **Frame by label:** fixed app phrases (by label), location sharing, order status words.
- **Register boundary:** colloquial plus English; MSA in app terms and conditions.
- **Teach and test:** simulated app chats; mastery = complete an order chat. Mastery profile: F.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** the main point of a short message, announcement or MSA notice, passed on in Egyptian.
- **Frame by label:** biy2uul inn, il-mawDuu3 inn (by label).
- **Register boundary:** MSA in, Egyptian out.
- **Teach and test:** notice-to-voice-note items; mastery = main point relayed in 8 of 10. Mastery profile: F.

#### `group-task-language` · A2 · phrasing
- **Situation:** small-group planning.
- **Frame by label:** ra2y + suffix + eh (asking views), maashi, tamaam, ma3a + suffix (agreeing), khalliina + bare imperfect.
- **Register boundary:** Egyptian; politeness to seniors (`polite-address-egy`).
- **Teach and test:** group simulation; mastery = suggest, ask and agree. Mastery profile: F.

#### `hospitality-insistence` · A2 · phrasing
- **Situation:** itfaDDal, the offer-refuse-insist exchange, accepting or declining food and help.
- **Frame by label:** itfaDDal / itfaDDali; refusal chunks with wallaahi; acceptance after insistence.
- **Register boundary:** a first refusal is polite, not final; guests praise food with set formulas (`occasion-formulas-egy`).
- **Teach and test:** role play with two refusals; mastery = handles the exchange in three scenes. Mastery profile: F.

#### `occasion-formulas-egy` · A2 · phrasing
- **Situation:** everyday moments with a fixed wish and fixed reply: after a meal (bil-hana wish-shifa), shower or haircut (na3iiman), something new (mabruuk), illness (salaamtak / allaah yisallimak), return from travel (Hamdilla 3as-salaama), thanks for food (tislam iidak).
- **Frame by label:** wish/reply pairs, gendered and plural forms.
- **Register boundary:** used across faiths; MSA equivalents only in formal cards.
- **Teach and test:** situation-to-pair matching, then reply production; mastery = correct reply in 8 of 10. Mastery profile: F.

#### `polite-requests` · A2 · register
- **Situation:** asking strangers and service staff.
- **Frame by label:** law samaHt / law samaHti, min faDlak, mumkin + حضرتك, ma3lesh, baraaHa (take your time).
- **Register boundary:** bare imperatives only with peers and family.
- **Teach and test:** request role plays; mastery = softened request in 9 of 10. Mastery profile: F.

#### `informal-messages` · A2 · register
- **Situation:** messages as Egyptians write them: colloquial in Arabic script, free spellings, English words, emoji.
- **Frame by label:** greeting openers, voice-note culture noted.
- **Register boundary:** no MSA in personal chats (would sound cold or jokey).
- **Teach and test:** reply-to-message items graded for track and content; mastery = three natural replies. Mastery profile: F.

#### `arabizi-chat` · A2 · register
- **Situation:** Arabic in Latin letters with digits (2 ء, 3 ع, 5 خ, 7 ح, also 8/9 in some usage) in chats and comments.
- **Frame by label:** digit conventions; English-like spellings of vowels.
- **Register boundary:** chat and comments only; converted to Arabic script for feedback [V-doc `languages/ar.md` §E.2].
- **Teach and test:** read Arabizi items, then accepted input; mastery = 10 Arabizi messages read. Mastery profile: F.

#### `names-titles-and-kunya` · A2 · register
- **Situation:** name structure (given name + father + grandfather or family), kunya (umm X, abu X) used for parents, titles (doktoor, bashmuhandis, ustaaz/ustaaza, 7agg/7agga, abla).
- **Frame by label:** ya + title + first name; kunya by eldest son's name (by label).
- **Register boundary:** titles with professionals and elders; first name alone with peers; Coptic and Muslim naming both present.
- **Teach and test:** pick-the-address items; mastery = 8 of 10. Mastery profile: F.

#### `taboo-and-sensitive-topics` · A2 · register
- **Situation:** topics to avoid early or handle carefully: religion debates, politics, income, a woman's family members by name, criticism of Egypt; praising children or possessions without maa shaa2 allaah (the evil eye); left hand and shoe-sole gestures; alcohol and pork at shared meals.
- **Frame by label:** maa shaa2 allaah as the praise softener.
- **Register boundary:** awareness only, not rules for natives; strong language stays recognition-only at C1 (`strong-language-awareness`).
- **Teach and test:** situation judgement items; mastery = 8 of 10 judgements. Mastery profile: F.

### B1

#### `hypothetical-conditionals-egy` · B1 · grammar
- **Form:** law + (kaan +) perfect or participle in the if-clause; the result takes kaan + ha- imperfect (the most frequent frame, would / would have), kaan + perfect (would have) or kaan + bi- imperfect; all three are accepted, and context decides present or past.
- **Meaning and use:** unreal present and past conditions, regrets with ya reet.
- **Typical errors:** a bare ha- imperfect without kaan in an unreal result; omitting kaan altogether; es, fr, pt-BR learners look for a conditional mood.
- **Teach and test:** what-if items with unreal premises; mastery = 8 of 10 correct frames. Mastery profile: G.

#### `reported-speech-egy` · B1 · grammar
- **Form:** 2aal inn + suffix (innu, inn-aha); 2aal li- + suffix; iza / law for reported yes/no questions; question word kept for wh-questions.
- **Meaning and use:** reporting statements, questions and requests; tense is not back-shifted.
- **Typical errors:** back-shifting tenses (en, es, fr, pt-BR); dropping inn.
- **Teach and test:** pass-the-message items; mastery = 8 of 10. Mastery profile: G.

#### `passive-it-egy` · B1 · grammar
- **Form:** it- (form I passive: itkatab), in- (inkasar), itfa33al/itfaa3il for derived verbs.
- **Meaning and use:** passive and change of state in speech; agent rarely expressed.
- **Typical errors:** a "by" phrase added (en, es, fr); MSA internal passive used in speech.
- **Teach and test:** what-happened-to-it items; mastery = 8 of 10. Mastery profile: G.

#### `verb-forms-ii-to-x` · B1 · grammar
- **Form:** forms II (fa33al), III (faa3il), IV (af3al, mostly MSA), V (itfa33al), VI (itfaa3il), VII (infa3al), VIII (ifta3al), X (istaf3al), in both tracks' shapes.
- **Meaning and use:** causative, reciprocal, reflexive, middle and "seek/consider" meanings; predictive for new words, not exceptionless.
- **Typical errors:** assuming every root has every form; Egyptian and MSA prefix shapes mixed.
- **Teach and test:** root-to-form meaning items; mastery = meaning guessed for 12 of 20 unseen derived verbs. Mastery profile: G.

#### `verbal-nouns-masdar` · B1 · grammar
- **Form:** masdar per form (form I unpredictable; II taf3iil; III mufaa3ala; V tafa33ul; VIII ifti3aal; X istif3aal …).
- **Meaning and use:** verbal nouns in headlines and formal speech ("the signing of"), and after modals in MSA.
- **Typical errors:** not recognising a masdar as an action noun.
- **Teach and test:** headline-to-verb items; mastery = 15 of 20 masdars linked to their verbs. Mastery profile: G.

#### `msa-case-endings-recognition` · B1 · grammar
- **Form:** -u, -a, -i, tanwin -un -an -in, sound plural -uuna/-iina, dual -aani/-ayni, diptotes; recognition only.
- **Meaning and use:** reading fully vowelled text and hearing news; most print omits them.
- **Typical errors:** treating case vowels as part of the word.
- **Teach and test:** identify-the-role items on vowelled text; recognition-only exemption [V-doc map grading note 1]; mastery = 8 of 10 roles identified. Mastery profile: R.

#### `msa-verb-moods-recognition` · B1 · grammar
- **Form:** subjunctive -a / dropped nuun after an, lan, li-, kay; jussive (sukun, dropped nuun, shortened weak verbs) after lam, laa (prohibition), li- (command); recognition only.
- **Meaning and use:** reading print where the mood shows in the spelling of plural and weak forms.
- **Typical errors:** reading lam + jussive as present.
- **Teach and test:** which-particle items; mastery = 8 of 10 recognised. Mastery profile: R.

#### `nonhuman-plural-agreement` · B1 · grammar
- **Form:** MSA non-human plurals take feminine singular agreement; Egyptian often uses plural agreement.
- **Meaning and use:** accepted per track.
- **Typical errors:** plural agreement in MSA writing; marking Egyptian plural agreement wrong.
- **Teach and test:** track-aware agreement items; mastery = 8 of 10 in MSA items. Mastery profile: G.

#### `msa-connectives-reading` · B1 · grammar
- **Form:** alladhii, allatii, alladhiina; anna, inna; li-anna; Hattaa; also an + subjunctive.
- **Meaning and use:** complex print sentences and short formal writing.
- **Typical errors:** confusing anna (that) and an (to).
- **Teach and test:** sentence-joining items with labels; mastery = 8 of 10. Mastery profile: G.

#### `msa-numbers-reading` · B1 · grammar
- **Form:** MSA number words, gender polarity for 3–10, accusative singular after 11–99, genitive after 100 and 1,000; years and percentages.
- **Meaning and use:** reading numbers in news.
- **Typical errors:** expecting the noun to match the number's gender.
- **Teach and test:** read-the-figure items; mastery = 8 of 10. Mastery profile: G.

#### `phase-verbs-egy` · B1 · grammar
- **Form:** ba2a + bi- imperfect (started to, has become), fiDil + imperfect (kept on), ibtada + imperfect, rigi3 + imperfect (did again), 2a3ad + imperfect (stayed doing).
- **Meaning and use:** beginnings, continuation and change; frequent in storytelling.
- **Typical errors:** ba2a read only as "remained" (MSA baqiya); bare/bi- choice.
- **Teach and test:** story-retelling items; mastery = three phase verbs used correctly. Mastery profile: G.

#### `indefinite-relative-clauses` · B1 · grammar
- **Form:** indefinite noun + clause with resumptive pronoun, no illi / alladhii.
- **Meaning and use:** "a man I know", "a place where …" in both tracks.
- **Typical errors:** inserting illi or alladhii (all, from A2 practice).
- **Teach and test:** definite vs indefinite antecedent items; mastery = 8 of 10. Mastery profile: G.

#### `topic-comment-and-clefts` · B1 · grammar
- **Form:** fronted topic + resumptive suffix; pronoun + illi (cleft); stressed independent pronoun; MSA ammaa … fa- recognised.
- **Meaning and use:** contrast and emphasis; very frequent in Egyptian speech. Also spoken ellipsis and reference across sentences: answering with the bare verb or participle, gapping after wi and bass, and picking a referent up with a suffix in the next sentence (G28).
- **Typical errors:** fronting without the resumptive pronoun.
- **Teach and test:** which-is-emphasised items, then production; mastery = 8 of 10. Mastery profile: G.

#### `msa-verb-conjugation` · B1 · grammar
- **Form:** MSA perfect and imperfect including dual (-aa, -aani), feminine plural (-na), indicative -uuna; weak and hamzated verbs; the derived forms' MSA shapes.
- **Meaning and use:** reading print and writing short formal texts (prerequisite of `formal-register`).
- **Typical errors:** Egyptian forms in MSA writing (bi-, ha-, -u for "they" without -na); missing silent alif (`msa-spelling-rules`).
- **Teach and test:** paradigm cards, then cloze in formal notes; mastery = 8 of 10 forms correct in writing. Mastery profile: G.


#### `msa-spelling-rules` · B1 · grammar
- **Form:** productive MSA spelling: hamza seat by the strongest neighbouring vowel (kasra > damma > fatha > sukun), ة against ت (and ة → ت before a suffix), ى against ا at word end, the silent alif after the plural verb ending -uu (ـوا), the tanwin alif (ـًا), and the punctuation ، ؛ ؟. Re-filed from pronunciation to grammar on 9 December 2026, so it counts for level-up and gates `msa-moods-in-writing` and `professional-writing-register`.
- **Meaning and use:** writing MSA that an Arab reader accepts as correct; everyday print and typing drop hamza often, which is tolerated in other items [V-doc `languages/ar.md` §E.3], but formal-writing items compare before normalisation.
- **Typical errors:** Egyptian spelling habits in MSA (ة written ه, ى written ي); missing silent alif after -uu (all); hamza always on alif (all); en, es, fr and pt-BR learners use Latin punctuation (, ; ?) instead of ، ؛ ؟.
- **Teach and test:** spelling-choice tiles per rule, then typed correction of a given word and short typed formal notes; mastery = 85% on choice items on two days and 8 of 10 correct spellings in a typed formal note. Not a `script-` id, so it stays outside the A1 gate. Mastery profile: G.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope and size:** about 80 lemmas: office, university, exams, applications, interviews; MSA forms in documents.
- **Each entry carries:** track, plural, collocations.
- **Typical errors:** English office terms where Egyptians also use English (accepted).
- **Teach and test:** job-ad and conversation items; mastery = 50 recalled. Mastery profile: V.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope and size:** about 60 lemmas, many English loans with Egyptian verbs (sayyiv, 2ablood by label).
- **Each entry carries:** loan origin, verb derived from it, MSA equivalent on tap.
- **Typical errors:** MSA tech terms in speech.
- **Teach and test:** app-scene items; mastery = 40 recalled. Mastery profile: V.

#### `housing-vocab` · B1 · vocabulary
- **Scope and size:** about 50 lemmas: renting, landlord, deposit, the bawwaab, building life, utilities.
- **Each entry carries:** track, plural.
- **Typical errors:** none specific.
- **Teach and test:** flat-hunting role play; mastery = 35 recalled. Mastery profile: V.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope and size:** about 60 lemmas: ID, forms, bank, post, ministry offices; the form words are MSA.
- **Each entry carries:** MSA form-field word and spoken equivalent.
- **Typical errors:** not recognising form fields unvowelled.
- **Teach and test:** fill-a-form items; mastery = a form completed. Mastery profile: V.

#### `false-friends` · B1 · vocabulary
- **Scope and size:** loanwords with Egyptian meanings and Arabic words that look like cognates, keyed by native language (fr and en loans especially; es and pt-BR Arabic-origin words that shifted meaning).
- **Each entry carries:** native language key, the trap meaning.
- **Typical errors:** assuming the source meaning.
- **Teach and test:** trap items per native language; mastery = 8 of 10. Mastery profile: V.

#### `easy-news-vocab-msa` · B1 · vocabulary
- **Scope and size:** about 300 MSA headline words (announce, government, ministry, president, agreement, price, rise), MSA list ranks to ~1,500.
- **Each entry carries:** root, masdar status, Egyptian equivalent.
- **Typical errors:** not linking a masdar to its verb.
- **Teach and test:** headline gist items; mastery = 200 recognised unvowelled. Mastery profile: V.

#### `msa-standard-sounds` · B1 · pronunciation
- **Contrast:** q, th, dh, Z (emphatic dh), j (Egyptian g accepted), MSA stress.
- **Scoring:** track-aware; Egyptian g never marked wrong.
- **Families:** words that differ only by Cairo vs MSA value.
- **Teach and test:** read-aloud of short MSA texts; mastery = MSA values in 8 of 10 target words. Mastery profile: P.

#### `fast-speech-egy` · B1 · pronunciation
- **Contrast:** heavy vowel loss, contractions (ma-3rafsh by label), run-together phrases.
- **Scoring:** listening comprehension only.
- **Families:** citation vs fast form pairs.
- **Teach and test:** clip listening at full speed; mastery = 75% gist on unscripted clips. Mastery profile: P.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** natural talk.
- **Frame by label:** ya3ni, ba2a, ya3am, Tab, khalaaS, maa, 2umaal, aho.
- **Register boundary:** speech and chat only.
- **Teach and test:** clip spotting, then use; mastery = 8 of 10 fillers matched to their function in clips, and three different fillers used in function in Say-it or scene turns on two days (checked against the frame list). Mastery profile: F.

#### `idioms` · B1 · phrasing
- **Situation:** frequent Egyptian idioms attested in Okiri captions (map, grading note 6).
- **Frame by label:** idiom cards with literal and real meaning; no invented idioms.
- **Register boundary:** informal speech; some unsuitable with elders (flagged).
- **Teach and test:** meaning-in-context items; mastery = 20 recognised, 8 used. Mastery profile: F.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened, a film plot.
- **Frame by label:** il-awwil, ba3deen, wi ba3d kida, fi l-aakhir, fag2a.
- **Register boundary:** Egyptian speech; MSA thumma, ba3da dhaalika in writing.
- **Teach and test:** picture-story retelling; mastery = a five-step story with past forms. Mastery profile: F.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and asking for opinions.
- **Frame by label:** ana shaayif inn, fi ra2yi, a3ta2id inn (formal), ra2yak eh.
- **Register boundary:** a3taqid sounds formal in speech.
- **Teach and test:** opinion prompts; mastery = three frames used. Mastery profile: F.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why and what follows.
- **Frame by label:** 3ashaan, 3ashaan kida, bi-sabab, li-anna, fa-.
- **Register boundary:** li-anna formal.
- **Teach and test:** cause-effect tiles; mastery = 8 of 10. Mastery profile: F.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** a problem at a shop, office or with a landlord.
- **Frame by label:** fii + mushkila, mish + participle (not working), law samaHt + request.
- **Register boundary:** firm but polite; titles used.
- **Teach and test:** complaint role plays; mastery = problem, request and follow-up. Mastery profile: F.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** wishes and plans.
- **Frame by label:** nifsi, naawi, ya reet, 3aayiz ba3dein.
- **Register boundary:** in shaa2 allaah naturally added (`everyday-faith-formulas`).
- **Teach and test:** plan-talk prompts; mastery = three frames used. Mastery profile: F.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment sections in Arabic script and Arabizi.
- **Frame by label:** reaction chunks, tagging, replies.
- **Register boundary:** informal; hostile styles recognised only (C1).
- **Teach and test:** reply-to-comment items; mastery = three apt replies. Mastery profile: F.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** the gist of an MSA article, passed on in Egyptian.
- **Frame by label:** il-maqaal biy2uul inn, il-khulaaSa.
- **Register boundary:** MSA in, Egyptian out.
- **Teach and test:** article-to-summary items; mastery = main points in 3 sentences, graded on content. Mastery profile: F.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming and repeating back.
- **Frame by label:** ya3ni + repeated content, 2aSd + suffix, mumkin + bare imperfect of a repeat verb.
- **Register boundary:** حضرتك with strangers.
- **Teach and test:** clarification items; mastery = three checks used. Mastery profile: F.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between an Egyptian speaker and someone else.
- **Frame by label:** biy2uul inn, 3aayiz yi3raf.
- **Register boundary:** Egyptian ↔ learner's language.
- **Teach and test:** three-party simulation; mastery = 8 of 10 points relayed. Mastery profile: F.

#### `formal-register` · B1 · register
- **Situation:** short formal writing in MSA (emails, forms, notices) and polite formal speech in Egyptian with MSA words.
- **Frame by label:** opening and closing formulas (by label), MSA verb forms (`msa-verb-conjugation`).
- **Register boundary:** no Egyptian forms in formal writing; formal speech stays Egyptian-based.
- **Teach and test:** write-a-notice items; mastery = a short formal email with no Egyptian forms. Mastery profile: F.

#### `writing-ammiya-or-fusha` · B1 · register
- **Situation:** choosing colloquial or MSA by genre.
- **Frame by label:** genre-to-variety table.
- **Register boundary:** colloquial in chats, ads, some fiction; MSA in news, forms, books.
- **Teach and test:** sorting and rewriting items; mastery = 9 of 10 genres sorted. Mastery profile: F.

#### `religious-occasions-register` · B1 · register
- **Situation:** Ramadan, the two Eids, Coptic Christmas and Easter, condolences.
- **Frame by label:** greeting/reply pairs (ramaDaan kariim / allaahu akram; kull sana w-inta Tayyib) and condolence formulas.
- **Register boundary:** no faith assumed; used respectfully.
- **Teach and test:** occasion-to-formula items; mastery = 8 of 10. Mastery profile: F.

#### `code-switching-with-english` · B1 · register
- **Situation:** educated Cairo speech at work, in tech and online mixing English words and phrases.
- **Frame by label:** English nouns with Arabic article and suffixes; English discourse markers.
- **Register boundary:** natural with peers and at work; kept out with elders and formal settings; it signals class and education (`social-meaning-of-variation`).
- **Teach and test:** recognition in clips, then judgement items; mastery = 8 of 10 judgements. Mastery profile: F.

### B2

#### `msa-moods-in-writing` · B2 · grammar
- **Form:** subjunctive after an, lan, li-, kay, Hattaa; jussive after lam, laa (prohibition), li- (command), in- (conditional).
- **Meaning and use:** correct formal writing.
- **Typical errors:** indicative -uuna after an/lan; missing shortened weak forms.
- **Teach and test:** cloze in formal texts; mastery = 85%. Mastery profile: G.

#### `msa-passive-and-participles` · B2 · grammar
- **Form:** both passives: the internal passive (kutiba, yuktabu) and participles (faa3il, maf3uul, mu-forms), and tamma + masdar.
- **Meaning and use:** news and reports.
- **Typical errors:** reading the passive as active in unvowelled text.
- **Teach and test:** who-did-it items on news; mastery = 8 of 10. Mastery profile: G.

#### `msa-conditionals-concessive` · B2 · grammar
- **Form:** idhaa (+ perfect), in (+ jussive or perfect), law … la-; raghma anna, wa-in.
- **Meaning and use:** argument and news.
- **Typical errors:** Egyptian law for every condition in writing.
- **Teach and test:** rewrite items; mastery = 8 of 10. Mastery profile: G.

#### `inna-and-sisters` · B2 · grammar
- **Form:** inna, anna, laakinna, ka-anna, layta, la3alla + accusative subject (pronoun suffixes attach).
- **Meaning and use:** emphasis and complement clauses in formal text.
- **Typical errors:** nominative subject after inna in vowelled text.
- **Teach and test:** vowelled cloze; mastery = 8 of 10. Mastery profile: G.

#### `kaana-and-sisters` · B2 · grammar
- **Form:** kaana, laysa, aSbaHa, Zalla, maa zaala, Saara + accusative predicate.
- **Meaning and use:** formal past, change and continuation.
- **Typical errors:** nominative predicate in vowelled text.
- **Teach and test:** vowelled cloze; mastery = 8 of 10. Mastery profile: G.

#### `msa-negation-system` · B2 · grammar
- **Form:** laa (present), lam (past), lan (future), maa (past, formal speech), laysa (nominal), ghayr (non-, other than), illaa (except).
- **Meaning and use:** formal writing and speech.
- **Typical errors:** maa + perfect where lam is expected in writing; ghayr misread.
- **Teach and test:** choose-the-negator items; mastery = 9 of 10. Mastery profile: G.

#### `hal-circumstantial` · B2 · grammar
- **Form:** wa- + pronoun + predicate clauses; accusative participle (Haal).
- **Meaning and use:** while/as clauses in narrative and news.
- **Typical errors:** reading the accusative participle as an adjective.
- **Teach and test:** paraphrase items; mastery = 8 of 10. Mastery profile: G.

#### `msa-adverbial-accusatives` · B2 · grammar
- **Form:** -an adverbs (jiddan, ayDan, ta2kiidan), cognate object (maf3uul muTlaq), purpose accusative, tamyiz.
- **Meaning and use:** news and formal emphasis.
- **Typical errors:** tanwin alif omitted in writing; cognate object read as repetition.
- **Teach and test:** recognise-and-explain items, then writing; mastery = 8 of 10. Mastery profile: G.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope and size:** about 400 MSA news lemmas; MSA list ranks to ~3,000.
- **Each entry carries:** root, masdar and participle family, Egyptian equivalent.
- **Typical errors:** none specific.
- **Teach and test:** news-clip items; mastery = 250 recognised. Mastery profile: V.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope and size:** about 250 lemmas: elections, government, policy, social issues.
- **Each entry carries:** neutral vs loaded synonyms flagged.
- **Typical errors:** loaded terms used neutrally.
- **Teach and test:** article items; mastery = 150 recognised. Mastery profile: V.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope and size:** about 250 lemmas: prices, inflation, the pound, companies, work.
- **Each entry carries:** MSA and the English term Egyptians use.
- **Typical errors:** none specific.
- **Teach and test:** report items; mastery = 150 recognised. Mastery profile: V.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope and size:** about 250 lemmas: climate, water, the Nile, health, technology.
- **Each entry carries:** root family links.
- **Typical errors:** none specific.
- **Teach and test:** explainer items; mastery = 150 recognised. Mastery profile: V.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope and size:** about 200 lemmas: film, music, literature, heritage.
- **Each entry carries:** track (reviews MSA, talk Egyptian).
- **Typical errors:** none specific.
- **Teach and test:** review items; mastery = 120 recognised. Mastery profile: V.

#### `word-building` · B2 · vocabulary
- **Scope and size:** productive patterns: maf3al/maf3ala (place), fa33aal (profession, intensive), -iyya (abstract), mif3aal (instrument), af3al (elative), the diminutive fu3ayyil (Sughayyar, kuwayyis, by label).
- **Each entry carries:** pattern label and examples (single words).
- **Typical errors:** over-generating unattested words.
- **Teach and test:** guess-the-meaning items; mastery = 15 of 20 unseen words guessed. Mastery profile: V.

#### `msa-news-reading-aloud` · B2 · pronunciation
- **Contrast:** broadcaster style: case endings where they matter, pausal forms elsewhere.
- **Scoring:** transcript for words; endings by later audio scoring.
- **Families:** short news items.
- **Teach and test:** read-aloud; mastery = an item read with correct consonants and key endings. Mastery profile: P.

#### `egyptian-regional-sounds` · B2 · pronunciation
- **Contrast:** Sa'idi g for ق and other features; Alexandrian speech; recognition only.
- **Scoring:** listening comprehension; never marked wrong in learner speech.
- **Families:** clip sets by region.
- **Teach and test:** which-region items; mastery = 70% identification. Mastery profile: R.

#### `argument-connectors` · B2 · phrasing
- **Situation:** structured talk and writing.
- **Frame by label:** kamaan, bi-l-iDaafa li, min naa7ya tanya; MSA bi-l-iDaafa ilaa, min jihatin ukhraa, fa-, idh.
- **Register boundary:** Egyptian in speech, MSA in writing.
- **Teach and test:** link-the-argument items; mastery = six connectors used across both tracks. Mastery profile: O.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and contrasting.
- **Frame by label:** ma3a inn, raghma anna, wa-laakin, bi-r-raghm min.
- **Register boundary:** raghma anna formal.
- **Teach and test:** contrast items; mastery = 8 of 10. Mastery profile: O.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting views and moving on.
- **Frame by label:** ra2y + Hadrit- + suffix + eh, khalliina + bare imperfect (moving on), turn-giving chunks by label.
- **Register boundary:** seniority respected.
- **Teach and test:** chairing simulation; mastery = invite, summarise, move on. Mastery profile: O.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** yimkin, ghaaliban, taqriiban, ma3 inn, in shaa2 allaah as hedge.
- **Register boundary:** both tracks.
- **Teach and test:** soften-the-claim items; mastery = 8 of 10. Mastery profile: O.

#### `online-collaboration` · B2 · phrasing
- **Situation:** work group chats in Egyptian with English terms.
- **Frame by label:** task, deadline and status chunks.
- **Register boundary:** colloquial plus English; MSA for formal announcements.
- **Teach and test:** group-chat simulation; mastery = coordinate a task. Mastery profile: O.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with elders and seniors.
- **Frame by label:** respect opener (ma3a + iHtiraam + suffix), bass + ana shaayif, mumkin + bare imperfect (offering another angle).
- **Register boundary:** never blunt with seniors.
- **Teach and test:** disagreement role plays; mastery = two polite disagreements. Mastery profile: O.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame by label:** ya3ni, bi-ma3naa aakhar, aqSid.
- **Register boundary:** aqSid formal.
- **Teach and test:** rephrase items; mastery = 8 of 10. Mastery profile: O.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments from MSA news in Egyptian.
- **Frame by label:** reporting verbs (ashaar, akkad, nafaa by label) mapped to Egyptian 2aal.
- **Register boundary:** MSA in, Egyptian out.
- **Teach and test:** article-to-spoken summary; mastery = all key arguments relayed. Mastery profile: O.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** talks and essays in MSA.
- **Frame by label:** intro, points, conclusion formulas (by label).
- **Register boundary:** MSA.
- **Teach and test:** essay outline and short essay; mastery = rubric pass. Mastery profile: O.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb + noun pairs.
- **Frame by label:** akhad qaraar, 3amal mushkila, MSA ittakhadha qaraaran (labels).
- **Register boundary:** Egyptian and MSA collocations differ.
- **Teach and test:** collocation matching; mastery = 30 pairs. Mastery profile: O.

#### `professional-writing-register` · B2 · register
- **Situation:** office emails and letters in MSA; the colloquial-with-English style of internal chats.
- **Frame by label:** opening and closing formulas; request formulas.
- **Register boundary:** external letters MSA; internal chats mixed.
- **Teach and test:** write an email; mastery = rubric pass. Mastery profile: O.

#### `news-msa-register` · B2 · register
- **Situation:** headline style and broadcast phrases.
- **Frame by label:** VS order, tamma + masdar, set phrases (by label).
- **Register boundary:** recognition and short production.
- **Teach and test:** headline rewrite; mastery = 8 of 10. Mastery profile: O.

#### `spoken-msa-on-tv` · B2 · register
- **Situation:** talk shows, interviews and sermons that move between MSA and Egyptian in one turn.
- **Frame by label:** switch markers (MSA connectors inside Egyptian syntax).
- **Register boundary:** recognition and following.
- **Teach and test:** clip comprehension; mastery = 75% gist on mixed clips. Mastery profile: O.

### C1

#### `formal-irab-production` · C1 · grammar
- **Form:** case and mood endings produced in formal speech and fully vowelled writing.
- **Meaning and use:** speeches and prepared readings; most natives use them selectively.
- **Typical errors:** over-applying endings at pauses; diptote errors.
- **Teach and test:** prepared reading; mastery = 85% correct endings in a scored passage. Mastery profile: G.

#### `literary-msa-syntax` · C1 · grammar
- **Form:** long sentences, fronting for emphasis, inverted order, chains of idafa and Haal.
- **Meaning and use:** essays and fiction.
- **Typical errors:** losing the subject in long VS sentences.
- **Teach and test:** parse-and-paraphrase items; mastery = 8 of 10. Mastery profile: G.

#### `academic-lexicon` · C1 · vocabulary
- **Scope and size:** about 600 academic MSA lemmas; MSA list ranks to ~6,000.
- **Each entry carries:** root family, register.
- **Typical errors:** none specific.
- **Teach and test:** reading items; mastery = 400 recognised. Mastery profile: V.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope and size:** about 100 attested Egyptian proverbs and references to films, songs and football.
- **Each entry carries:** literal and real meaning, source attestation (map, grading note 6).
- **Typical errors:** using proverbs out of place.
- **Teach and test:** meaning-in-context; mastery = 60 recognised, 15 used. Mastery profile: V.

#### `synonym-precision` · C1 · vocabulary
- **Scope and size:** Egyptian, MSA and loan synonym sets by register.
- **Each entry carries:** register label per member.
- **Typical errors:** register mismatch.
- **Teach and test:** pick-the-word items; mastery = 85%. Mastery profile: V.

#### `quranic-echoes-recognition` · C1 · vocabulary
- **Scope and size:** Quranic and classical phrases that run through speech, songs and speeches; recognition only.
- **Each entry carries:** meaning and usual social use; respectful framing.
- **Typical errors:** using them jokingly (never drilled as jokes or distractors).
- **Teach and test:** recognition items; mastery = 30 recognised. Mastery profile: R.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** sarcasm, surprise, teasing and emphasis contours in Egyptian.
- **Scoring:** not transcript-scorable; audio later.
- **Families:** same words, different attitudes (by label).
- **Teach and test:** attitude identification; mastery = 80%. Mastery profile: P.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** talk-show style argument mixing MSA and Egyptian.
- **Frame by label:** argument and rebuttal formulas.
- **Register boundary:** educated speech.
- **Teach and test:** debate simulation; mastery = rubric pass. Mastery profile: O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining film, song, football and festival references.
- **Frame by label:** il-2iSSa inn, min + source (by label).
- **Register boundary:** both tracks.
- **Teach and test:** explain-the-reference items; mastery = 8 of 10. Mastery profile: O.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** attested idioms used naturally.
- **Frame by label:** idiom cards from captions.
- **Register boundary:** informal.
- **Teach and test:** use-in-context; mastery = 15 idioms used. Mastery profile: O.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** Egyptian irony and teasing (2afsha).
- **Frame by label:** ironic praise markers, understatement chunks.
- **Register boundary:** among friends; not with seniors.
- **Teach and test:** literal-or-ironic items; mastery = 80%. Mastery profile: O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** leading a meeting or family discussion.
- **Frame by label:** turn-giving and summarising chunks.
- **Register boundary:** seniority respected.
- **Teach and test:** simulation; mastery = rubric pass. Mastery profile: O.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** stories as Egyptian storytellers and comics tell them.
- **Frame by label:** openers, suspense markers, punchline timing.
- **Register boundary:** Egyptian.
- **Teach and test:** tell-a-story items; mastery = rubric pass. Mastery profile: O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several MSA articles or clips into one account.
- **Frame by label:** attribution formulas.
- **Register boundary:** MSA writing or Egyptian speech by task.
- **Teach and test:** synthesis task; mastery = rubric pass. Mastery profile: O.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, 2afsha battles, nokta.
- **Frame by label:** pun on roots and homophones (labels).
- **Register boundary:** informal.
- **Teach and test:** explain-the-joke items; mastery = 70%. Mastery profile: O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** linking a long MSA text.
- **Frame by label:** reference chains, connectors, paragraph openers.
- **Register boundary:** MSA.
- **Teach and test:** essay; mastery = rubric pass. Mastery profile: O.

#### `register-switching` · C1 · register
- **Situation:** street Egyptian, educated Egyptian and MSA in one conversation.
- **Frame by label:** Badawi's levels (map header).
- **Register boundary:** switching signals topic and stance.
- **Teach and test:** switch-identification and production; mastery = 80%. Mastery profile: O.

#### `online-tone-and-register` · C1 · register
- **Situation:** creator, comment and hostile styles in Arabic script and Arabizi.
- **Frame by label:** tone markers.
- **Register boundary:** hostile styles recognised, not produced.
- **Teach and test:** tone identification; mastery = 80%. Mastery profile: O.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults in films and online; recognition only, never produced.
- **Frame by label:** severity scale (no forms listed here).
- **Register boundary:** never in tasks.
- **Teach and test:** severity judgement items; mastery = 80%. Mastery profile: R.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** editorials, columns, modern fiction.
- **Frame by label:** genre markers.
- **Register boundary:** MSA, with colloquial dialogue in some fiction.
- **Teach and test:** genre identification and reading; mastery = 80%. Mastery profile: O.

#### `educated-spoken-arabic` · C1 · register
- **Situation:** lectures, explainers, professional talk mixing MSA and Egyptian.
- **Frame by label:** MSA vocabulary in Egyptian grammar.
- **Register boundary:** educated settings.
- **Teach and test:** clip comprehension and short talk; mastery = rubric pass. Mastery profile: O.

#### `other-dialects-recognition` · C1 · register
- **Situation:** Levantine and Gulf in films, songs and clips; recognition only.
- **Frame by label:** signposts (demonstratives, negation, future markers, q/g values by label).
- **Register boundary:** never marked wrong in learner speech (map, grading note 5).
- **Teach and test:** which-dialect items; mastery = 75%. Mastery profile: R.

### C2

#### `classical-arabic-recognition` · C2 · grammar
- **Form:** classical prose and poetry structures, religious-text structures; recognition only.
- **Meaning and use:** reading quoted classical lines and older prose with respect.
- **Typical errors:** reading classical structures as MSA errors.
- **Teach and test:** recognition items; recognition-only exemption; mastery = 70%. Mastery profile: R.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope and size:** connotation across Egyptian, MSA and loan layers.
- **Each entry carries:** connotation and register labels.
- **Typical errors:** loaded word choice.
- **Teach and test:** pick-the-nuance items; mastery = 85%. Mastery profile: V.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope and size:** rare and literary MSA words; MSA list ranks 8,000+.
- **Each entry carries:** root and pattern.
- **Typical errors:** none specific.
- **Teach and test:** reading items; mastery = 70% recognition. Mastery profile: V.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress and phrasing that separate meanings.
- **Scoring:** audio scoring later; interim evidence is listening only (pick the meaning a phrasing signals) plus the transcript check that the words are right.
- **Families:** phrasing-ambiguous pairs (by label).
- **Teach and test:** listening and imitation; mastery = 85% on listening items on two days (production joins once audio scoring exists). Mastery profile: P.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** fast regional and pan-Arab speech, including Maghrebi; recognition only.
- **Scoring:** comprehension.
- **Families:** clip sets by region.
- **Teach and test:** comprehension; mastery = 70% gist. Mastery profile: R.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to films, songs, poetry, proverbs; layered wordplay.
- **Frame by label:** allusion cards (attested only).
- **Register boundary:** informal and literary.
- **Teach and test:** explain-the-allusion; mastery = 70%. Mastery profile: O.

#### `building-consensus` · C2 · phrasing
- **Situation:** agreement in a family or office hierarchy.
- **Frame by label:** consensus chunks, deferring to seniors.
- **Register boundary:** seniority.
- **Teach and test:** simulation; mastery = rubric pass. Mastery profile: O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, framing and register choice in Arabic news.
- **Frame by label:** analysis vocabulary.
- **Register boundary:** MSA or educated speech.
- **Teach and test:** analysis task; mastery = rubric pass. Mastery profile: O.

#### `fine-modification` · C2 · phrasing
- **Situation:** fine shades of certainty and politeness.
- **Frame by label:** hedges and intensifiers by strength.
- **Register boundary:** both tracks.
- **Teach and test:** rank-the-strength items; mastery = 85%. Mastery profile: O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** invitations, condolences, speeches, columns.
- **Frame by label:** genre templates (labels).
- **Register boundary:** mostly MSA.
- **Teach and test:** genre writing; mastery = rubric pass. Mastery profile: O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming a heated thread.
- **Frame by label:** de-escalation chunks.
- **Register boundary:** informal, Arabic script or Arabizi.
- **Teach and test:** thread simulation; mastery = rubric pass. Mastery profile: O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-sentence smoothly.
- **Frame by label:** repair markers (ya3ni, ma3lesh, aqSid).
- **Register boundary:** Egyptian speech.
- **Teach and test:** speaking tasks; mastery = rubric pass. Mastery profile: O.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what MSA words, English mixing, Cairo or Sa'idi features and other dialects say about a speaker.
- **Frame by label:** variation-to-meaning table.
- **Register boundary:** no variety ranked as better.
- **Teach and test:** judgement items; mastery = 80%. Mastery profile: O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** official, parliamentary and ceremonial MSA.
- **Frame by label:** ceremonial formulas (labels).
- **Register boundary:** MSA.
- **Teach and test:** reading and short production; mastery = rubric pass. Mastery profile: O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating family, hospitality, faith and directness norms between Egyptians and others.
- **Frame by label:** explanation frames.
- **Register boundary:** respectful.
- **Teach and test:** mediation task; mastery = rubric pass. Mastery profile: O.

#### `pan-arab-dialect-mediation` · C2 · register
- **Situation:** shifting towards educated, MSA-leaning speech so speakers of other dialects follow.
- **Frame by label:** levelling choices (labels).
- **Register boundary:** cross-dialect settings.
- **Teach and test:** simulation with a non-Egyptian partner; mastery = rubric pass. Mastery profile: O.

---

## §3 Pronunciation, tone and phoneme notes

All statements [I] unless tagged.

**Consonants.** MSA has 28 consonant phonemes [I]: labials b f m w; dental/alveolar t d s z n l r;
interdentals th dh and emphatic Z (ظ); the emphatics S T D (ص ط ض) and Z; palatal/post-alveolar
sh, j (ج), y; velars k, and in Cairo g for ج; uvulars q (ق), kh (خ), gh (غ); pharyngeals 7 (ح)
and 3 (ع); glottals 2 (hamza) and h. **Cairo correspondences** (`qaf-jim-and-interdentals`):
ق → 2 in everyday words, ج → g; ث → t in everyday words and s in learned ones, ذ → d (everyday)
or z (learned), ظ → D (emphatic d, everyday) or Z (emphatic z, learned); learned words keep q and
take s, z, Z (`learned-words-keep-qaf`). Egyptian also has marginal v, p, and emphatic r, l, m, b
in some words [I]. **Gemination** is contrastive for every consonant (`gemination`).

**Vowels.** MSA: a i u short and aa ii uu long, diphthongs ay aw. Cairo: the same short and long
three plus long ee and oo where MSA has ay and aw (`long-ee-oo-and-diphthongs`); long vowels
occur only in stressed syllables, so they shorten when a suffix moves the stress away, and
before two consonants; short vowels drop in unstressed open syllables
(`connected-speech-egy`, `fast-speech-egy`). Emphatics, q, kh, gh and r back neighbouring vowels
(a heard nearer [ɑ]); this colouring is the main audible cue for emphasis.

**Length, stress, tone.** No tone or pitch accent. Length is phonemic. Stress is predictable from
syllable weight: a heavy final syllable (CVVC, CVCC) is stressed; otherwise a heavy penult;
otherwise the penult or antepenult by the Cairene counting rule. It differs between Cairene and
MSA/Levantine in some word shapes (Cairene madrása against mádrasa), and moves when suffixes are
added (`word-stress-egy`).

**Hard contrasts by native language** (concept ids in brackets):
- **en:** emphatic vs plain (`emphatic-consonants`), ع vs nothing and ح vs h
  (`pharyngeals-ain-ha`), خ غ (`khaa-and-ghayn`), gemination and length (en has no phonemic
  length of this kind), flapped/trilled r.
- **es:** ع ح emphatics; خ positive transfer from j; Spanish has no phonemic /z/, so learners
  devoice ز; Peninsular θ and the [ð] allophone of d are stepping stones to ث and ذ in MSA
  (positive transfer); tapped and trilled r transfer well; final consonant clusters.
- **zh-Hans:** emphatics, pharyngeals; Mandarin stops contrast aspiration, not voicing, so the
  voicing contrasts d/t and z/s need attention, and Arabic ب is heard as Mandarin unaspirated b
  (perceived as voiceless); consonant clusters and final consonants;
  learners may add tone to stressed syllables (`word-stress-egy`).
- **hi:** nuqta sounds ख़ ग़ क़ ज़ prepare خ غ ق ز (positive transfer); retroflex vs emphatic
  confusion (hi speakers may substitute retroflex ट ड for ط ض) is the main trap.
- **pt-BR:** emphatics, pharyngeals; palatalisation of t d before i (pt-BR tchi/dji) must be
  suppressed; nasal vowels must not spread.
- **fr:** uvular r is close to غ (positive transfer), but learners then use غ for ر; ع ح;
  h is absent in fr, so ه is dropped; gemination.

**Connected speech.** Article assimilation (`sun-and-moon-letters`), short-vowel elision and
epenthetic vowels to break three-consonant clusters in Cairo (`connected-speech-egy`), the
-it- of ة in construct, the negative -sh attaching across suffixes and shifting stress, and
fast-speech contractions (`fast-speech-egy`). In MSA reading, the wasla vowel (article,
ابن, اسم, Forms VII–X) drops after a preceding word (`script-dagger-alif-and-wasla`), and pausal forms drop final short
vowels and tanwin, and ة is read -ah or -a at a pause (`msa-reading-aloud-pausal`).

**Intonation.** Yes/no questions keep statement order and rise (`question-intonation`); wh-
questions fall; Egyptian uses wide pitch range for surprise, teasing and irony
(`expressive-intonation`); list intonation and focus by pitch prominence (`prosody-for-precision`).

**Script–sound mapping.** Consonants map one-to-one in MSA; short vowels are unwritten without
harakat; ا و ي double as long vowels and consonants; ة ى and hamza seats are orthographic
(`script-special-shapes`, `script-hamza-seats`). Egyptian uses the same letters with Cairo values
and no standard spelling (`script-egyptian-spelling`). Reading aloud requires knowing the word:
unvowelled print is under-determined, which is why harakat fade only with mastery.

**What ASR and TTS can and cannot do** [V-doc `docs/languages/ar.md` §4, from its sources S1–S8]:
- ASR: Egyptian is supported by Deepgram (`ar-EG`), Azure (`ar-EG`) and ElevenLabs (`ara`), but
  the known risk is MSA-isation of Egyptian speech in transcripts; Omnilingual `arz_Arab` has only
  5.7 h of training data (CER 9.9) against `arb_Arab` 1,146.2 h (CER 2.4). A transcript can
  catch only word-changing errors (an emphatic or pharyngeal that makes another word, a missing
  shadda that changes the verb form); it cannot see emphasis colouring, length that leaves the
  word intact, stress or intonation.
- TTS: Egyptian voices exist (ElevenLabs library, Azure `ar-EG`); MSA TTS needs vowelled input
  because voices misread unvowelled text.
- Phoneme scoring (later): the scorer described in `languages/ar.md` §4 scores emphatics,
  pharyngeals, خ غ, gemination, vowel length and Cairo ق ج in Egyptian items; stress and
  intonation are feedback only.

**What the pronunciation card must show.** The word in Arabic script with full harakat (while the
learner needs them), the learner transliteration (until faded), the track label, Cairo audio for
Egyptian items and broadcast MSA audio for MSA items, the minimal-pair partner where the item
tests a contrast (by label), a mouth/throat placement note for emphatics and pharyngeals, and
for MSA items the note that Egyptian g for ج is accepted.

---

## §4 Frequency vocabulary plan

### 4.1 Decision

**Which plan governs (resolver, 9 December 2026).** The readiness brief's principle, "real speech
first" [V-doc `languages/ar.md` §2 and §2.1], governs the **Egyptian** list; this section governs
the **MSA** list and the licence reasoning. Per track:

| Track | Primary ranking source | Supplement | Named fallback |
|---|---|---|---|
| **Egyptian (speech)** | **MASC** filtered to Egyptian segments by dialect ID (CC BY 4.0, licence tag read today [V]), then **Okiri pool captions** as the main signal once they reach ~3M Egyptian words [V-doc `languages/ar.md` §2.1 rows 1–2] | FineWeb-2 `arz_Arab`, dialect-ID filtered (§4.2), as a written-Egyptian supplement for chat and social register only | MASC alone, then pool captions alone if MASC's gating terms are refused |
| **MSA (print)** | **FineWeb-2 `arb_Arab`** (ODC-By 1.0, below) | allowlisted news text, counts only [V-doc `languages/ar.md` §2.1 row 7] | the **Hindawi** PD / CC BY 4.0 book corpus (1,745 books) [V-doc `content-sources/by-language/asian.md` §5], or Leipzig's Arabic news corpora once its usage page is confirmed (§4.7) |

The author draft made FineWeb-2 primary for both tracks; that departs from the brief, because
`arz_Arab` is written web text with many MSA markers (§4.2) and news domains among its sources,
so it ranks below speech for the Egyptian list. Owner decision logged in §5.

**MSA primary source, licence verified at the source today: FineWeb-2** (Hugging Face,
`HuggingFaceFW/fineweb-2`), configuration **`arb_Arab`** (Standard Arabic, the MSA print list),
with **`arz_Arab`** (Egyptian Arabic) as the written-Egyptian supplement [V].
- **Licence, quoted from the dataset card (read 9 December 2026):** "The dataset is released
  under the **Open Data Commons Attribution License (ODC-By) v1.0** … The use of this dataset is
  also subject to CommonCrawl's Terms of Use." The API record carries the tag `license:odc-by`;
  the card was last modified 2025-10-27 [V].
- **ODC-By 1.0 text** (opendatacommons.org, read today) [V]: §4.2 "If You Publicly Convey this
  Database, any Derivative Database, or the Database as part of a Collective Database, then You
  must: a. Do so only under the terms of this License; b. Include a copy of this License or its
  Uniform Resource Identifier (URI) …; c. Keep intact any copyright or Database Right notices …";
  §4.3 "Creating and Using a Produced Work does not require the notice in Section 4.2. However,
  if you Publicly Use a Produced Work, You must include a notice … that Content was obtained from
  the Database …", with the example notice "Contains information from DATABASE NAME which is
  made available under the ODC Attribution License." The licence "only governs the rights over
  the Database, and not the contents of the Database individually" [V]. There is no
  NonCommercial term and no share-alike clause comparable to ODbL's [V: none found in the text].
- **Sizes, from the card's table** [V]: `arb_Arab` 32,812,858,120 words, 61,977,525 documents,
  293.59 GB; `arz_Arab` 345,040,810 words, 853,290 documents, 2.92 GB.
- **Common Crawl Terms of Use** (commoncrawl.org/terms-of-use, read today): the crawled content
  remains subject to its owners' rights; the ToU exists "to properly balance the interests of our
  users and the owners of the websites that the Service has crawled" [V]. Okiri uses counts
  (facts) derived from the text, never the text itself, so the content copyrights are not
  reproduced *(judgement; a lawyer should confirm, §5)*.
- **Why primary for MSA:** it is the only Arabic source checked today whose licence wording was
  read at the source in full, that allows commercial use, carries no share-alike on produced
  works, and covers MSA print at scale. For Egyptian it is a supplement only (table above). Its limits: written web text, not speech; the `arz_Arab` split
  is mixed with MSA (§4.2); web boilerplate and template text need filtering.

**Egyptian spoken sources (primary for the Egyptian list):**
1. **Okiri pool captions** (counts only, server-side) [V-doc `languages/ar.md` §2.1, source 2]:
   becomes the main Egyptian ranking signal once the pool reaches about 3M Egyptian words
   [V-doc].
2. **MASC** (`pain/MASC`): licence tag `license:cc-by-4.0` on the API record and `license:
   - cc-by-4.0` in the card's front matter [V]; access is gated with the clause "you also agree
   to not attempt to determine the identity of speakers in the MASC dataset" [V]. 1,000 h from
   700+ YouTube channels [V], multi-dialect, so it is filtered to Egyptian segments by dialect ID
   before counting. Chain-of-title caveat: the audio and subtitles come from YouTube channels;
   the CC BY 4.0 is the compilers' licence for the dataset [I], so Okiri uses it for counts only.
3. **ArzEn-MultiGenre** (`HeshamHaroon/ArzEn-MultiGenre`, tag `license:cc-by-4.0` [V]): song
   lyrics, novels and TV subtitles; register profile and checks only, same chain-of-title caveat.

**Cross-checks (not primary):**
- **Leipzig Corpora Collection:** its API description declares
  `"license":{"name":"CC BY 4.0","url":"http://creativecommons.org/licenses/by/4.0/"}` with terms
  of service at `https://wortschatz-leipzig.de/usage` [V]. `ara_news_2022_10K`,
  `ara_news_2020_10K`, `ara_news_2022_1M`, `ara_wikipedia_2021_10K`, `arz_wikipedia_2021_10K`,
  `arz_wikipedia_2016_10K` and `ara-eg_web_2015_10K` answered HTTP 200 [V]. **Not verified:** the
  usage page returned an anti-bot (Anubis) challenge that I did not get around, and the
  downloaded archives contain no licence file [V computed: file list]. Use: MSA news ranks as a
  check on `arb_Arab`.
- **FrequencyWords** (hermitdave): README "MIT License for code. CC-by-sa-4.0 for content."; the
  LICENSE file is the MIT text [V]. The Arabic file `content/2018/ar/ar_50k.txt` was downloaded
  [V]. It is OpenSubtitles-derived, word forms not lemmas, and its register is **dubbing and
  subtitle MSA**, not Egyptian (§4.2). Share-alike on any shipped derivative. Cross-check only.
- **wordfreq:** README: data "may be redistributed under a Creative Commons
  Attribution-ShareAlike 4.0 license"; "the data is unlikely to be updated again"; Arabic is
  listed [V]. Not used (`vocabulary-frequency-plan.md` §1.1 reasoning [V-doc]).
- **FineWeb2-Egyptian-Arabic** (`Omartificial-Intelligence-Space/…`, tag `license:odc-by` [V]): a
  filtered derivative of the same `arz_Arab` data; usable as a pre-cleaned copy, same licence.
- **Not used for shipped data:** QASR (CC BY-NC 2.0), SADA 2022 (CC BY-NC-SA 4.0), UD Arabic PADT
  (CC BY-NC-SA 3.0), LDC CALLHOME (paid), Buckwalter & Parkinson's *Frequency Dictionary of
  Arabic* (copyright; hand cross-check only) [V-doc `languages/ar.md` §2.1].

### 4.2 What the samples show

[V computed] today with a script that strips harakat and tatweel, folds أ إ آ ٱ to ا, and counts
Arabic-letter tokens (no clitic segmentation, so these are **word forms**, not lemmas); "Egyptian
markers" are 20 frequent Egyptian-only function words (ده, دي, مش, عايز, إيه, بتاع, دلوقتي,
إزاي, فين, كده, لسه, عشان …) and "MSA markers" 15 MSA-only ones (هذا, هذه, الذي, ليس, سوف, لقد,
ماذا, كيف, أين, الآن …), per 10,000 tokens:

| Sample | Tokens | Form types | Top 1,000 forms cover | Top 3,500 cover | Egyptian markers | MSA markers |
|---|---|---|---|---|---|---|
| FineWeb-2 `arz_Arab` test shard (5,736 docs) | 1,975,641 | 189,567 | 44.5% | 60.1% | 133.2 | 90.8 |
| Leipzig `ara_news_2022_10K` | 237,963 | 43,867 | 48.1% | 66.1% | 7.9 | 216.8 |
| Leipzig `ara-eg_web_2015_10K` (Egypt-domain web) | 208,520 | 40,987 | 47.1% | 65.5% | 8.6 | 195.8 |
| FrequencyWords `ar_50k` (counts) | 140,569,571 | 40,510 (capped list) | 65.0% | 78.6% | 4.3 | 617.1 |

What follows:
- **`arz_Arab` is genuinely Egyptian-leaning but mixed:** Egyptian markers are about 15 times the
  news rate, yet MSA markers are still frequent. Segment-level dialect ID (CAMeL Tools,
  `languages/ar.md` §E.1) must split it before counting, or MSA words will inflate the Egyptian
  list.
- **Egypt-domain web is MSA,** no more Egyptian than news: an `.eg` domain filter is not a
  dialect filter.
- **FrequencyWords is subtitle MSA** (top forms include هل, ماذا, لقد, حسناً, the register of
  dubbed films); its marker profile is the opposite of what the Egyptian speaking track needs.
- **Coverage figures are low because these are forms:** clitics (و، ال، ب، ل، ف) make one lemma
  appear as many forms; 44–45% of news tokens begin with a clitic-like prefix [V computed, a
  rough prefix count]. Lemma coverage after segmentation will be much higher; these are floors.

### 4.3 Lemmatiser and segmenter

- **CAMeL Tools** `camel-tools` 1.6.0: PyPI metadata `license: MIT`, classifier "License :: OSI
  Approved :: MIT License" [V]. Clitic segmentation, morphological analysis, lemma, root and
  pattern, disambiguation, dialect ID.
- **Morphology databases:** the CAMeL Tools documentation states "The `calima-msa-r13` database
  is distributed under the GNU General Public License version 2" and the same for
  `calima-egy-r13`; `calima-glf-01` is CC BY 4.0; `calima-msa-s31` "requires a licensed copy of
  SAMA 3.1" [V]. Okiri runs the GPL-2.0 databases **server-side only**; nothing from them ships in
  the app, so GPL distribution terms are not triggered *(judgement; lawyer to confirm,
  `languages/ar.md` §E.1 [V-doc])*. The rank table holds Okiri's own lemma ids, not database
  records.
- **Disambiguation:** CAMeLBERT models (Apache-2.0) [V-doc `languages/ar.md` S12].
- **Not used:** Farasa (research only [I]), Stanza Arabic (UD PADT, CC BY-NC-SA) [V-doc].

### 4.4 Normalisation rules

Before counting, and mirrored in grading (`languages/ar.md` §E.3 [V-doc]):
- Unicode NFC for storage, NFKC for comparison (folds presentation forms); remove tatweel, bidi
  controls (RLM, LRM, ALM), ZWJ/ZWNJ.
- Harakat stripped for counting; the vowelled form is stored per lemma for display.
- Alef forms أ إ آ ٱ → ا for matching; final ى ↔ ي and ة ↔ ه folded for matching only; the
  standard spelling is kept as the display form.
- Persian/Urdu look-alike code points (ی ک ھ) mapped to Arabic.
- Digits: Arabic-Indic, Extended Arabic-Indic and Western equal; numbers excluded from ranks.
- Clitics split (و + ب + ال + noun; verb + object suffixes) and counted as grammar tokens, not
  lemmas.
- Egyptian spelling variants (ده/دا, إيه/ايه, هـ/ح future) mapped to one house form
  (open question, §5).
- Arabizi in Egyptian web text converted to Arabic script or excluded; English spans in Latin
  letters excluded; English loans in Arabic letters kept and tagged as loans.
- Per-segment track tag (Egyptian, MSA, mixed) from dialect ID; mixed segments counted to both
  lists at half weight *(judgement)*.
- Boilerplate (menus, cookie banners, template Wikipedia text) removed by line-frequency
  filtering; documents dominated by Quranic quotation excluded from ranking (they would distort
  everyday ranks) *(judgement)*.

### 4.5 Rank bands per level

Cumulative lemma targets come from the map (§ Vocabulary targets). Split per track *(judgement)*;
shared-root pairs count once (map rule):

| Level | Map target (cumulative) | Egyptian list ranks | MSA list ranks | Hand-pinned lists |
|---|---|---|---|---|
| A1 | ~900 | 1–700 | signs and menus ~200 (`signs-and-print-vocab-msa`) | numbers, pronouns, clitics, greetings, faith and occasion formulas, address terms |
| A2 | ~2,000 | 1–1,500 | 1–500, plus the top 300 `egy-msa-word-pairs` | big numbers, ordinals, loans |
| B1 | ~3,500 | 1–2,500 | 1–1,500 (`easy-news-vocab-msa`) | admin form words |
| B2 | ~5,500 | 1–3,000 | 1–3,000 (B2 news domains) | — |
| C1 | ~8,000+ | 1–4,000 plus attested idioms and proverbs | 1–6,000 (`academic-lexicon`) | proverbs, references |
| C2 | ~11,000+ | open | 6,000–10,000+ (`rare-and-literary-lexicon`) | — |

Below B1 the Egyptian list leads, ranked from MASC-Egyptian and then the pool captions, with
filtered `arz_Arab` as a supplement only; from B2 the MSA list (FineWeb-2 `arb_Arab`) leads. If the
§4.7 confirmations fail for FineWeb-2, the MSA bands are rebuilt from the Hindawi corpus.

### 4.6 Share-alike consequence

- **Primary source (ODC-By 1.0):** no share-alike. A rank table **held server-side** and used to
  order teaching is a Produced Work used by Okiri; nothing must be released. If lesson orderings
  or per-clip band shares are shown publicly, §4.3 asks for a notice such as "Contains information
  from FineWeb-2, which is made available under the ODC Attribution License" in the app's credits
  [V: licence text]. If a **derived rank table is bundled in the app** (publicly conveyed
  Derivative Database), §4.2 requires conveying that file under ODC-By with the licence URI and
  notices kept: this is a licence-carry obligation for the rank file only, not share-alike on the
  app, lessons or glosses *(judgement from the text read today)*. Keep glosses in a separate file
  keyed by lemma (`vocabulary-frequency-plan.md` §1.2 pattern [V-doc]).
- **CC BY 4.0 sources (MASC, ArzEn-MultiGenre, Leipzig if confirmed):** attribution only.
- **FrequencyWords and wordfreq (CC BY-SA 4.0):** share-alike would apply to any shipped
  derivative (`vocabulary-frequency-plan.md` §1.2 [V-doc]); they are cross-checks only and never
  feed a shipped file.

### 4.7 What would fully clear the plan

- A lawyer's confirmation that counts derived from Common Crawl text under ODC-By plus Common
  Crawl's ToU are usable in a commercial app, and that server-side use of the GPL-2.0 CAMeL
  databases does not reach the app.
- Leipzig's usage page read by a person (the anti-bot challenge blocked it) to confirm CC BY 4.0
  for the Arabic corpora.
- If the Common Crawl ToU check fails: the MSA list falls back to the Hindawi PD / CC BY 4.0 book
  corpus (with per-book rights rows) or Leipzig news once confirmed, and `arz_Arab` is dropped as a
  supplement.
- A larger Egyptian **spoken** count: the pool captions at ~3M words, or a licensed conversational
  corpus if the bake-off needs one.

---

## §5 Open questions and owner decisions

1. **Example-form clean-up in the map.** Fourteen clause-like example forms were relabelled by the
   author and eleven more by the resolver (both reviewers found clauses left). Single-word
   paradigm cells (for example a conjugated verb in `present-tense-egy`) and fixed formulas are
   kept as labels *(judgement)*; an owner may prefer those relabelled too.
2. **`docs/curriculum/README.md` index row for ar** still shows 211 concepts; that file is shared
   and was not touched in this task. Its owner should update the row to 234 (A1 78, A2 51, B1 38,
   B2 29, C1 22, C2 16; 194 counted for level-up).
3. **A2 load.** A2 grew from 39 to 51 (35 → 47 counted for level-up). If learners stall,
   candidates to move to B1: `msa-suffix-pronouns`, `msa-questions-reading`,
   `similarity-and-equality` *(judgement)*.
4. **`msa-spelling-rules` category.** Re-filed as grammar by the resolver (reviewer B4), so it
   counts for level-up and gates `msa-moods-in-writing` and `professional-writing-register`. The
   owner may still prefer vocabulary (as zh character sets); the id is unchanged either way.
5. **Egyptian house spelling** for Okiri's own text (ده/دا, إيه/ايه, هـ/ح): still open (map
   judgement call 8).
6. **Licence confirmations** in §4.7 (Common Crawl ToU for derived counts; GPL server-side;
   Leipzig usage page).
7. **Dialect-ID threshold for `arz_Arab`:** what share of MSA per segment still counts as
   Egyptian; to be set from a hand-checked sample *(judgement)*.
8. **Faith and occasion formulas** (`everyday-faith-formulas`, `occasion-formulas-egy`,
   `religious-occasions-register`, `quranic-echoes-recognition`): framing reviewed only by AI
   reviewers; no community review is available for this pass.
9. **`taboo-and-sensitive-topics` content** is a judgement list; reviewers should check it does
   not stereotype.
10. **Frequency plan departure** (§4.1): the Egyptian list is speech-first (MASC, then pool
    captions), as the readiness brief says; FineWeb-2 `arb_Arab` is primary for MSA only. Owner to
    confirm.
11. **Prerequisites removed by the resolver** (`bare-imperfect-uses` ← `modals-extended-egy`,
    `quantifiers-egy` ← `plurals-sound-and-broken`, `fiih-there-is` ← `negation-mish-ma-sh`): the
    standard lists only adding prerequisites; owner to confirm removal is acceptable (the ko and el
    resolvers did the same).
12. **Feed path:** the mastery profiles in §2 say what the feed can prove once feed items carry
    concept tags; today the feed proves no concept (`curriculum-map.md` §2).

---

## §6 Sources

**Read today (9 December 2026):**
- FineWeb-2 dataset card and API record:
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md and
  https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2 (licence section, `arb_Arab` and
  `arz_Arab` rows and configurations) [V]; the `arz_Arab` test shard
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/resolve/main/data/arz_Arab/test/000_00000.parquet
  (downloaded) [V computed].
- ODC-By 1.0: https://opendatacommons.org/licenses/by/1-0/ [V].
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V].
- MASC: https://huggingface.co/api/datasets/pain/MASC and
  https://huggingface.co/datasets/pain/MASC/raw/main/README.md (licence front matter, gating
  clause, summary) [V].
- ArzEn-MultiGenre and FineWeb2-Egyptian-Arabic API records:
  https://huggingface.co/api/datasets/HeshamHaroon/ArzEn-MultiGenre,
  https://huggingface.co/api/datasets/Omartificial-Intelligence-Space/FineWeb2-Egyptian-Arabic
  [V: licence tags].
- Leipzig Wortschatz API description: https://api.wortschatz-leipzig.de/ws/v3/api-docs [V];
  corpus downloads https://downloads.wortschatz-leipzig.de/corpora/ara_news_2022_10K.tar.gz and
  ara-eg_web_2015_10K.tar.gz (downloaded) and HEAD checks on the other names in §4.1 [V];
  https://wortschatz-leipzig.de/usage and https://wortschatz.uni-leipzig.de/en/usage returned an
  anti-bot page (not read).
- FrequencyWords README, LICENSE and Arabic list:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md, /LICENSE,
  /content/2018/ar/ar_50k.txt [V].
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V].
- CAMeL Tools: https://pypi.org/pypi/camel-tools/json [V];
  https://raw.githubusercontent.com/CAMeL-Lab/camel_tools/master/docs/source/api/morphology/database.rst
  [V].

**From other Okiri documents [V-doc]:** `docs/curriculum/ar.md` (map, now 233 concepts),
`docs/languages/ar.md` (§1 dialect, §2 frequency plan, §E engine, §4 speech routing, §9 sources
S1–S17), `docs/non-latin-foundation.md` (§2 script track and reading gate, §5 segmenter, §7
normalisation), `docs/vocabulary-frequency-plan.md` §1, `docs/content-sources/by-language/asian.md`
§5, `docs/curriculum/can-do.md` §1–4, `docs/curriculum/README.md`,
`docs/curriculum/notes/README.md`, `ios/Okiri/Models/ConceptTaxonomy.swift` (concepts load by id;
ids never renamed).

**From knowledge, not checked [I]:** Abdel-Massih, Abdel-Malek & Badawi, *A Reference Grammar of
Egyptian Arabic*; Woidich (2006) *Das Kairenisch-Arabische*; Hinds & Badawi (1986) *A Dictionary
of Egyptian Arabic*; Ryding (2005) *A Reference Grammar of Modern Standard Arabic*; Badawi,
Carter & Gully (2004) *Modern Written Arabic*; Watson (2002) *The Phonology and Morphology of
Arabic*; Badawi (1973) on the levels of Arabic in Egypt; Ferguson (1959) "Diglossia"; Brustad,
Al-Batal & Al-Tonsi, *Al-Kitaab*.

**Method.** Downloads went into a private scratch folder, were treated as untrusted data and
parsed with `python3 -I`; no anti-bot challenge was bypassed. Nothing in the repository changed
except `docs/curriculum/ar.md` and this file.
