# Jamaican Patwa (jam): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. Written by Claude (AI) for
the resolver and the two AI reviewers. **No Jamaican speaker or linguist has checked any of
it, and none is assumed or promised**; what an AI cannot settle is listed in §5. The map is
`docs/curriculum/jam.md` (188 concepts after today's revision; it passes `validate.py`).

**Variety taught** (from the map, decision 1): the everyday **urban mesolect** of Kingston-area
speech (*did* past, *a* progressive, *a go* future, *dem* plural, English *-s* accepted). Western
and deeper forms (*wehn*, *en*, *de*) and English-leaning forms are accepted everywhere; deep
forms are taught for recognition. **Spelling** (decision 2): everyday English-based spelling is
the display default; the Cassidy/JLU phonemic spelling is the pronunciation layer; the grader
accepts both through one normalisation table.

**What was verified today (9 Dec 2026):**
- APiCS language 8 (Farquharson 2013) through the CLDF export on GitHub: `parameters.csv`,
  `codes.csv`, `values.csv`, `examples.csv` downloaded and filtered for Jamaican; features 13,
  18, 24, 25, 26, 35, 41, 42, 64, 85–91, 99, 104–107, 124, 126 and examples 8-34, 8-36, 8-37,
  8-40, 8-41, 8-136, 8-138 to 8-140, 8-159, 8-160 read [V].
- FineWeb-2 `jam_Latn` train parquet downloaded and counted with bible.is removed [V computed];
  its dataset card licence section, the ODC-By 1.0 licence text and the Common Crawl terms of
  use read [V].
- Leipzig Corpora Collection: the public corpus list from the API (104 corpora) has no Jamaican
  corpus; the download page is behind an anti-bot check [V for what was seen].
- GitHub search of the UniversalDependencies organisation for "Jamaican": 0 repositories [V].
- English Wikipedia's "Jamaican Patois" article was **not** re-read today (HTTP 429); claims
  from it are [V-doc `docs/curriculum/jam.md`], which read it on 8 December.

**Evidence tags:** [V] read today at a named source (URL in §6); [V computed] computed today
from a named file; [V-doc] from another Okiri document (named); [I] my own knowledge, not
checked; *(judgement)* a placement or policy choice. **No Patwa sentences** appear in this
file: forms are morphemes, function words and single citation forms used as labels. Where a
whole example helps, the APiCS example number is cited (as the map does).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "Added" means added to the map today
(see its "Revision (9 Dec 2026, session 8)" note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `zero-copula-adjectives`, `copula-a-identity`, `locative-de`, `have-gat-and-ave` | Three "be"s plus the expletive-subject existential (AP8 F64, ex 8-98) [V] |
| G2 | Nominal marking | `determiners-di-wan`, `plural-dem`, **added: `associative-plural-dem`**, `no-inflection-jam` | No gender, case, noun class or classifier: N/A. Associative plural uses the plural marker (AP8 F24) [V] |
| G3 | Pronouns | `pronouns-jam`, `possessive-pronoun-before-noun`, `fi-possessive`, `demonstratives-dis-dat`, `reflexive-self`, **added: `indefinite-pronouns-jam`** | No pro-drop in finite clauses [I]; subject forms *ihn*, *dehn* in `connected-speech-jam` |
| G4 | Agreement and person marking | `no-inflection-jam` | No agreement: taught as an absence |
| G5 | Present / non-past | `bare-verb-reading-jam`, `progressive-a`, `habitual-yuusta` | |
| G6 | Past / perfective | `bare-verb-reading-jam`, `anterior-did`, `anterior-en-wehn` (recognition) | |
| G7 | Future / intention | `future-a-go`, `marker-combinations` | |
| G8 | Aspect | `progressive-a`, `habitual-yuusta`, `completive-don`, `marker-combinations`, `full-marker-system`, `aspect-nuance-jam`, `progressive-de` (recognition) | |
| G9 | Negation | `negation-no`, `negation-with-markers`, `negative-concord-jam` | Scope of *no* before markers in `negation-with-markers` |
| G10 | Questions | `questions-jam`, `question-intonation`, `focus-a-cleft`, **added: `tag-questions-jam`** | Polar questions by intonation only in 50% of cases (AP8 F103) [V-doc map] |
| G11 | Imperatives, prohibitions, hortatives | `imperative-mek-wi`, `tag-questions-jam` (softening *nuh*) | |
| G12 | Modality | `modals-waan-kyan`, `haffi-obligation`, `fi-should-and-modal-nuance`, `conditional-wuda` | |
| G13 | Comparison | `comparatives-dan` (**re-described** to name equality) | Particle marking of the standard (AP8 F42) [V] |
| G14 | Quantity | `numbers-time`, `quantifiers-nuff`, `reduplication-jam` (distributive numerals) | No measure words: N/A |
| G15 | Space, motion, direction | `prepositions-ina-pan-wid`, `directions-vocab`, `serial-verbs-jam` | |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-wen`, `sequencing-a-story` | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-wen`, `fi-purpose`, `if-clauses`, `cause-and-consequence`, `concession-and-opposition`, `argument-connectors` | Cause and concession taught through the phrasing ids; the clause grammar has no special marking beyond the connector [I] |
| G19 | Relative clauses | `relative-clauses-weh` | |
| G20 | Complements, reported speech, indirect questions | `complement-se`, `reported-speech-jam` | Indirect questions with *if* and question words inside `reported-speech-jam` |
| G21 | Conditionals | `if-clauses`, `conditional-wuda` | Counterfactual with *did* in the if-clause (verify) |
| G22 | Voice and valency | `passive-and-impersonal`, `causative-mek`, `reflexive-self`, `take-and-give-chains`, **added: `reciprocals-jam`** | Applicative: none exists (AP8 F91) [V]: N/A |
| G23 | Mood, evidentiality | `conditional-wuda`, `causative-mek` (jussive *mek*) | No subjunctive or evidential morphology [I]: N/A beyond these |
| G24 | Non-finite forms, serial verbs | `fi-purpose`, `serial-verbs-jam`, `take-and-give-chains` | No participles or converbs [I] |
| G25 | Information structure | `focus-a-cleft`, `predicate-cleft-jam`, `topic-and-dislocation` | Verb doubling not possible in temporal clauses (AP8 F99) [V] |
| G26 | Word formation | `reduplication-jam`, `word-building` | Reduplication attenuates and changes word class (AP8 F26, ex 8-40, 8-41) [V]; ideophones: no productive class described [I] |
| G27 | Discourse and final particles | `tag-questions-jam` (A2), `spoken-fillers` (B1), `kiss-teeth-and-interjections` (B1), `discourse-particles-jam` (C1) | Vocative *-oi* (AP8 F107, ex 8-160) and focus "also" *tu* (F106, ex 8-159) go in `discourse-particles-jam` [V] |
| G28 | Ellipsis, cohesion, reference | `topic-and-dislocation`, `written-cohesion` | *(judgement)*: no separate grammar id; reference tracking with *im*/*dem* taught in the notes of both |
| G29 | Honorific morphology | N/A: no pronominal politeness distinction (AP8 F18) [V]; politeness is lexical, in `respect-and-address-terms` | |
| G30 | Literary, archaic, formal-written (recognition) | `deep-patwa-recognition`, `literary-and-journalistic-register`, `rare-and-literary-lexicon`, **added: `historical-dialect-texts-recognition`** | |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `vowel-system-jam`, `th-stopping`, `palatal-ky-gy` (**re-described**: w-glide after *b*), `h-variation`, `final-consonants-jam`, `nasal-vowels-jam` | |
| P2 | Stress, length, tone, pitch | `vowel-system-jam` (length), `stress-and-rhythm-jam` | No tone (AP8 F120) [V-doc map]; pitch on *kyan*/*kyaahn* |
| P3 | Connected speech | `connected-speech-jam`, `fast-speech-reductions`, `sung-and-chanted-patwa` | |
| P4 | Intonation | `question-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | `informal-spelling-conventions`, `jlu-spelling-layer`, `alphabet-and-spelling-aloud` | |
| P6 | Regional accents (recognition) | `regional-variety-recognition`, `continuum-pronunciation`, `regional-accents` | |
| V1 | Shared vocabulary ids | All `can-do.md` §2 shared ids present at default levels [V computed: map against §2 table] | |
| V2 | Cumulative lemma target per level | Map summary table: ~1,000 / 2,000 / 3,000 / 4,500 / 6,500 / 9,000 | Planning numbers; rank bands in §4 |
| V3 | Word formation, collocation | `word-building`, `reduplication-jam`, `verb-noun-collocations` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `respect-and-address-terms`, `word-origins-jam`, `rastafari-iyaric`, **added: `faith-and-folk-belief-vocab`** | Religion and folk belief had no concept before today |
| R1 | Address and politeness | `greetings-politeness`, `polite-requests`, `respect-and-address-terms` | No T/V: respect is titles and kin terms |
| R2 | Spoken vs written, online writing | `informal-messages`, `formal-register`, `professional-writing-register`, `online-comments-and-replies`, `online-tone-and-register` | |
| R3 | Varieties and code-switching | `patwa-and-english`, `continuum-shifting`, `code-switching-for-effect`, `register-switching`, `regional-variety-recognition`, `diaspora-patwa-recognition`, `social-meaning-of-variation` | The continuum is the language's core register fact |
| R4 | Strong language and taboo | `strong-language-awareness`, `kiss-teeth-and-interjections`, `labrish-and-tracing` | Placement of strong-language awareness at C1 is an open question (§5) |
| S1 | Orthography | `informal-spelling-conventions`, `jlu-spelling-layer` | Latin script; JLU uses no diacritics, nasal vowels written *-hn* [V-doc map] |
| S2 | Typing and input | N/A as a concept: plain ASCII keyboard for both spellings. The grader's normalisation table absorbs autocorrect damage (English autocorrect "fixes" everyday spellings) *(judgement)* | |
| S3 | Reading aids and fading | `jlu-spelling-layer` (the JLU line under every taught word) | Fading rule proposed in §3 and §5; no new concept |

### Language-specific concepts Patwa needs beyond the checklist

- **Preverbal marker system** (the TMA core): `bare-verb-reading-jam`, `progressive-a`,
  `future-a-go`, `anterior-did`, `completive-don`, `marker-combinations`, `full-marker-system`,
  `aspect-nuance-jam`; deeper markers `anterior-en-wehn`, `progressive-de` (recognition).
- **Three copulas and zero copula:** `zero-copula-adjectives`, `copula-a-identity`, `locative-de`.
- **The many uses of *fi*:** `prepositions-ina-pan-wid`, `fi-possessive`, `fi-purpose`,
  `fi-should-and-modal-nuance`.
- **Serial verbs:** `serial-verbs-jam`, `take-and-give-chains` (AP8 F85, F86) [V].
- **Focus and verb doubling:** `focus-a-cleft`, `predicate-cleft-jam` (AP8 F104, F105) [V].
- **Negative concord as grammar:** `negative-concord-jam`.
- **Reduplication:** `reduplication-jam` (AP8 F26) [V].
- **The creole continuum and code-switching with English:** `patwa-and-english`,
  `continuum-shifting`, `continuum-pronunciation`, `code-switching-for-effect`,
  `register-switching`, `social-meaning-of-variation`, `deep-patwa-recognition`,
  `deep-patwa-production`.
- **Two spellings:** `informal-spelling-conventions`, `jlu-spelling-layer`,
  `historical-dialect-texts-recognition`.
- **Paralinguistic click:** `kiss-teeth-and-interjections` (AP8 F108) [V-doc map].
- **Genres and communities:** `labrish-and-tracing`, `sung-and-chanted-patwa`,
  `dancehall-and-music-lexicon`, `rastafari-iyaric`, `youth-and-street-slang`,
  `diaspora-patwa-recognition`, `language-rights-and-standardisation`.
- **Not applicable to Patwa:** tones, noun classes, classifiers, case, gender agreement,
  honorific morphology, evidentials, applicatives (AP8 F91) [V], a productive ideophone class
  [I], a non-Latin script.

---

## §2 Grammar and usage notes, per concept

Mastery evidence follows the app's general rule (one productive use plus recognition) except
for recognition-only concepts, which are proved by recognition items alone. Native-language
error notes use en, es, zh-Hans, hi, pt-BR, fr; where nothing language-specific is known, the
note says "all".

### A1

#### `no-inflection-jam` · A1 · grammar
- **Form:** no endings: one verb form, one noun form; meaning carried by separate words (*di*, *dem*, *a*, *did*, *a go*).
- **Meaning and use:** the frame for everything else; English *-s*, *-ed*, *-ing* heard in mesolect speech are English-leaning variants, accepted.
- **Typical errors:** es, pt-BR, fr, hi: adding person or tense endings by analogy; en: carrying *-ed*/*-s* across and treating bare forms as "wrong".
- **Teach and test:** taught as a reassurance card first, then proved through the marker concepts; recognition: spot the word that carries time; no standalone production test.

#### `pronouns-jam` · A1 · grammar
- **Form:** *mi, yu, im, shi, wi, unu, dem*; one form for subject, object and possessor; no gender in the basilect *im* (AP8 F13) [V].
- **Meaning and use:** *unu* is plural "you"; *shi* is everyday feminine in town speech; *im* covers "she/it" in deeper speech; no politeness distinction (AP8 F18) [V].
- **Typical errors:** en: *I/me* split, missing *unu*; es, pt-BR, fr: expecting a polite "you"; hi: expecting gendered agreement elsewhere.
- **Teach and test:** chunk with greetings and `introducing-yourself`; recognition of *im* = he/she in clips; productive choice of *unu* for groups is the mastery item.

#### `bare-verb-reading-jam` · A1 · grammar
- **Form:** the unmarked verb; reading depends on verb type (AP8 F51) [V-doc map].
- **Meaning and use:** state verbs (know, like, have) read as present; action verbs read as completed past; context and time words settle it.
- **Typical errors:** en (central): reading an unmarked action verb as present; zh-Hans transfers well (aspect by context).
- **Teach and test:** contrast pairs of state vs action verbs by label; listening items "now or already?"; mastery: correct reading in 4 of 5 clip lines.

#### `possessive-pronoun-before-noun` · A1 · grammar
- **Form:** possessor + noun, no marker (*mi buk*-type; AP8 F37, F38) [V-doc map].
- **Meaning and use:** everyday possession with pronouns and names; emphatic *fi*-forms wait for A2.
- **Typical errors:** en: adding *'s* or *my*; fr, es, pt-BR: possessor after the noun (*de*-constructions).
- **Teach and test:** after `pronouns-jam`; recall: choose the order; production in `introducing-yourself` (family members).

#### `determiners-di-wan` · A1 · grammar
- **Form:** definite *di*, indefinite *wan*; bare noun for generic reference; article *wan* vs numeral *wan* differ slightly in sound (AP8 F29 comment) [V-doc map].
- **Meaning and use:** *di* never inflects; no article before generic plurals.
- **Typical errors:** hi, zh-Hans: omitting articles where *di* is needed; en: writing English *a* for *wan*, which collides with the copula and progressive *a*, so it is flagged, not accepted *(judgement)*.
- **Teach and test:** with `plural-dem`; recognition in captions; production with shop items in `everyday-transactions`.

#### `plural-dem` · A1 · grammar
- **Form:** noun + *dem* (same word as "they"; AP8 F25 identity) [V]; English *-s* accepted (mesolect note) [V-doc map].
- **Meaning and use:** marks definite plurals; generic plurals stay bare; *-s* plus *dem* also occurs.
- **Typical errors:** en: *-s* only (accepted, but the learner must recognise *dem*); zh-Hans: positive transfer (cf. *-men*); fr, es: plural on the article.
- **Teach and test:** contrast *dem* "they" vs plural *dem* by position; listening item: "one or many?"; productive use in describing family.

#### `zero-copula-adjectives` · A1 · grammar
- **Form:** subject + adjective, no linking word (AP8 F74) [V-doc map].
- **Meaning and use:** adjectives behave like state verbs and take markers (*did*, *a*, negation).
- **Typical errors:** en, es, fr, pt-BR, hi: inserting a copula (*is*, *a*); zh-Hans: positive transfer.
- **Teach and test:** taught as one of "three ways to say is" with `copula-a-identity` and `locative-de`; sorting task by predicate type is the key mastery item.

#### `copula-a-identity` · A1 · grammar
- **Form:** *a* before a noun predicate; English-leaning *is* accepted (AP8 F73) [V-doc map].
- **Meaning and use:** names, jobs, "what something is"; the same *a* is also the focus marker (B1), introduced later.
- **Typical errors:** all: using *a* before adjectives; en: using *is* everywhere (accepted, but the sorting test needs *a*).
- **Teach and test:** contrast with `zero-copula-adjectives`; production in `introducing-yourself` and `jobs-vocab`.

#### `locative-de` · A1 · grammar
- **Form:** *de* (everyday *deh*) for location; a place phrase can also stand as predicate (AP8 F75, F76) [V-doc map].
- **Meaning and use:** "where someone or something is"; distinct from `progressive-de` (western, B1), which learners must not confuse.
- **Typical errors:** es, pt-BR: *estar*-style overuse for states; en: *is* before places (accepted variant).
- **Teach and test:** three-copula sorting; route-taxi and "where are you" scenes; mastery: correct predicate type in 4 of 5 productions.

#### `negation-no` · A1 · grammar
- **Form:** *no* before the verb or predicate (everyday *nuh*, *no*) (AP8 F100, F101) [V-doc map].
- **Meaning and use:** single negator for statements; no auxiliary "do"; scope before markers comes at A2.
- **Typical errors:** en: inserting *don't*/*didn't*; fr: two-part negation; hi: verb-final negation order.
- **Teach and test:** first with *waan*, *nuo*, *laik* chunks; recognition of *nuh* vs tag *nuh* later (`tag-questions-jam`); production: negate a like/dislike.

#### `progressive-a` · A1 · grammar
- **Form:** *a* (everyday *a*, *ah*) before the verb (AP8 F46, F47) [V-doc map].
- **Meaning and use:** ongoing action; also habitual and near-future readings by context; western *de* is the recognition variant.
- **Typical errors:** en, es, fr: hearing *a* as an article; all: confusing three *a*s (copula, progressive, focus).
- **Teach and test:** after `bare-verb-reading-jam`; "doing now vs done" contrast; listening discrimination of the three *a*s staged across A1–B1.

#### `future-a-go` · A1 · grammar
- **Form:** *a go*, fused *ago*, *guh* (AP8 ex 8-44, 8-97) [V-doc map].
- **Meaning and use:** plans and predictions; the everyday future.
- **Typical errors:** en: reading *go* as motion; fr, es: future endings.
- **Teach and test:** taught as a chunk; recognition of the fused spellings in captions; production in `invitations-and-arrangements` (A2) and plans.

#### `questions-jam` · A1 · grammar
- **Form:** no inversion, no "do"; question words first: *wa/wah*, *we/weh*, *huu/who*, *wen*, *ou/how*, *wa mek* (why) [I forms]; focus *a* often fronts them (AP8 F104) [V].
- **Meaning and use:** polar questions by intonation only in half the APiCS-coded cases (F103) [V-doc map].
- **Typical errors:** en, fr: inversion or "do"; hi: question word in situ; zh-Hans: final particles where Patwa uses intonation.
- **Teach and test:** with `question-intonation`; recognition of *weh* = where vs relative *weh* (B1); production in transactions.

#### `have-gat-and-ave` · A1 · grammar
- **Form:** *gat*, *ave*; existential with an expletive subject (*yu*, *dem*, sometimes *wi*) + *gat/ave* (AP8 F64, ex 8-98) [V].
- **Meaning and use:** possession and "there is"; the pronoun in the existential carries attitude (AP8 F64 comment) [V-doc map].
- **Typical errors:** en, es, fr: "there is" with a place word (*de*) or a copula; hi: dative possession.
- **Teach and test:** possession first, existential recognition at A1 with production optional until A2 *(judgement)*; judgement call 5 in the map.

#### `modals-waan-kyan` · A1 · grammar
- **Form:** *waan/waahn*, *kyan*, *kyaan/kyaahn*; length, nasality and pitch separate can/can't [V-doc map, WO].
- **Meaning and use:** wants, abilities, permission; first chunks for transactions.
- **Typical errors:** all: missing the can/can't contrast by ear; en: inserting *to* after *waan* (the *fi* frame comes at A2).
- **Teach and test:** minimal-pair listening (labelled *kyan* vs *kyaahn*); production in `everyday-transactions`; pronunciation tie-in to `nasal-vowels-jam`.

#### `imperative-mek-wi` · A1 · grammar
- **Form:** bare verb; *no* + verb for prohibition; *mek wi* for "let's" (AP8 F56) [V-doc map]; softening *nuh* is in `tag-questions-jam`.
- **Meaning and use:** instructions, directions, group suggestions; softened with names and *please*.
- **Typical errors:** en: *don't*; fr, es: imperative endings; all: bare imperatives sound rude without softeners.
- **Teach and test:** follow-the-instruction listening; relay an instruction (mediation can-do); production of *mek wi* in group tasks.

#### `prepositions-ina-pan-wid` · A1 · grammar
- **Form:** *ina/inna*, *pan/pon*, *wid*, *fi*, *a* (to/at), *fram* (FW2 counts *ina* 2,644, *inna* 982, *pan* 932, *pon* 613 without bible.is [V computed]).
- **Meaning and use:** location, accompaniment; *a* as "to/at" is one more *a* to separate by position.
- **Typical errors:** en: *in/on* spellings (accepted English-leaning); es, pt-BR: *en* overuse; hi: postposition order.
- **Teach and test:** picture-location items; variant spellings taught as equal; production in `directions-vocab`.

#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** the head of the frequency list (§4), ranks 1–~500 after function words, about 300 content lemmas *(judgement)*.
- **Entry data:** everyday spelling, JLU form, English gloss, origin flag (English, African, other), variant spellings; no gender/class/tone fields (none exist).
- **Use:** Patwa-only items (*nyam*, *pikni*, *yaad*) are front-loaded even when an English cognate exists (map, vocabulary targets).
- **Teach and test:** recognition first (English natives decode much on sight), then recall; separate receptive and productive mastery because cognate recognition inflates scores.

#### `numbers-time` · A1 · vocabulary
- **Scope:** cardinals, prices in Jamaican dollars, clock time, dates; ordinals with suppletive *fos*, *sekan* and English-derived others (AP8 F35 comment) [V].
- **Entry data:** JLU forms (*wan, tuu, chrii*) for sound; everyday digits in writing.
- **Typical errors:** en: *th* in three (accepted English-leaning; the card shows the Patwa form).
- **Teach and test:** listening dictation of prices; production in `everyday-transactions`; mastery: 4 of 5 prices heard correctly.

#### `family-vocab` · A1 · vocabulary
- **Scope:** about 30 kin terms incl. *pikni/pickney*, grandparents, siblings (*breda*), aunty/uncle as address (AP8 F109 *pikni*) [V-doc map].
- **Entry data:** everyday + JLU spelling, register tag (address term or not), origin flag.
- **Use:** links to `respect-and-address-terms`; heritage learners know many by ear.
- **Teach and test:** family-tree recognition; production in `introducing-yourself`.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** about 50 items: dishes, staples, fruit, drinks, the cook shop; *nyam* "eat" (AP8 F128) [V-doc map].
- **Senses to verify:** "food" for starchy staples, "tea" for any hot drink (map judgement call 6) [I].
- **Entry data:** everyday + JLU, origin flag (several African-origin items), a culture note where the dish needs one.
- **Teach and test:** picture match, menu reading; production in ordering scenes.

#### `home-vocab` · A1 · vocabulary
- **Scope:** about 40 items: rooms, yard, objects; *yaad* for home and for Jamaica (FW2 *yaad* 145× [V computed]; sense [I]).
- **Entry data:** everyday + JLU, English gloss, sense note for *yaad*.
- **Teach and test:** picture match; production in describing where you live.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colour terms, invariable; green and blue distinct (AP8 F116) [V-doc map]; reduplicated colour forms (*yala~yala*, ex 8-40) [V] meet at B1.
- **Entry data:** everyday + JLU.
- **Teach and test:** picture match; production as predicates (no copula: links to `zero-copula-adjectives`).

#### `body-vocab` · A1 · vocabulary
- **Scope:** about 30 parts; *han* covers hand and arm (AP8 F112) [V-doc map]; foot covering leg is [I] (verify).
- **Entry data:** everyday + JLU, sense-range note.
- **Typical errors:** en: narrowing *han*/*fut* to English senses (this feeds `false-friends`).
- **Teach and test:** picture labelling with range check; production "where it hurts" (A2 `health-vocab`).

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** about 25 items incl. school uniform.
- **Entry data:** everyday + JLU; most are English cognates with Patwa sound shapes.
- **Teach and test:** picture match; sound-correspondence spotting.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** sun, heat, breeze, rain, hurricane season; rain "falls" (AP8 F65) [V-doc map].
- **Entry data:** everyday + JLU, construction note for rain.
- **Typical errors:** en, fr, es: dummy-subject "it rains" frames.
- **Teach and test:** after `days-months-seasons`; listening to a weather clip; production of a one-line report.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** about 30 places; "town" for downtown and Kingston [I] (verify).
- **Entry data:** everyday + JLU, local sense note.
- **Teach and test:** map tasks; production in directions.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** go/come, up/down, near/far, left/right, landmarks (AP8 F79, F84) [V-doc map].
- **Entry data:** everyday + JLU, serial-verb pattern note (*go*/*come* after another verb, A2).
- **Teach and test:** route-taxi listening; production giving a simple route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** about 25 jobs incl. informal-economy roles (vendor, taxi man) [I].
- **Entry data:** everyday + JLU; used with *a* copula.
- **Teach and test:** production with `copula-a-identity`; recognition in vox pops.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, dates; rainy and hurricane seasons instead of four seasons [I].
- **Entry data:** everyday + JLU; days and months are English-derived.
- **Teach and test:** dates in listening; writing a date (A1 writing can-do).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** about 60 adjectives; degree words before or after; *likl/lili* (AP8 ex 8-9) [V-doc map].
- **Entry data:** everyday + JLU, comparative form where irregular.
- **Teach and test:** as predicates without copula; production in `describing-people` (A2).

#### `common-verbs` · A1 · vocabulary
- **Scope:** about 60 verbs, one form each: *nyam, tek, gi, nuo, mek, kom*, go, say, tell (FW2 counts) [V-doc map].
- **Entry data:** everyday + JLU, state/action flag (drives `bare-verb-reading-jam`), serial-verb role flag.
- **Teach and test:** the state/action flag is taught with each verb; recall and productive use with markers.

#### `vowel-system-jam` · A1 · pronunciation
- **Contrast:** short *i e a o u* vs long *ii aa uu*; glides *ie uo ai ou*; no schwa (AP8 F121, F123; WO) [V-doc map].
- **Scoring:** transcript-only today (word identity); later forced alignment on the JLU form for length and gross vowel identity (`docs/languages/jam.md` §4) [V-doc].
- **Minimal-pair families:** short/long *a/aa*, *i/ii*, *u/uu*; *ie* (cake-class) and *uo* (boat-class) glides vs English monophthongs.
- **Teach and test:** JLU letters as the sound key; discrimination before production; never scored against English vowels.

#### `th-stopping` · A1 · pronunciation
- **Contrast:** English *th* corresponds to *t* and *d* (AP8 F127, no interdental fricatives) [V-doc map].
- **Scoring:** a produced English *th* is shown as an English-leaning realisation, never an error (map pronunciation notes).
- **Pairs:** the *t*/*d* family for thing/that-class words, by label.
- **Teach and test:** framed as Patwa phonology, not "lazy English" (content rule); recognition first.

#### `palatal-ky-gy` · A1 · pronunciation
- **Contrast:** *ky*, *gy* before some *a* vowels (can't-, girl-, cart-class) [V-doc map W]; w-glide after *b* in the boy-class (FW2 *bwoy* 95×, *bwai* 37× [V computed]; phonetics [I]).
- **Scoring:** later alignment can detect the glide; today transcript-only.
- **Pairs:** *kyan* vs *kyaahn* (with `nasal-vowels-jam`); glide vs no glide as accepted realisations.
- **Teach and test:** listening first; production accepted with or without the glide in English-leaning speech.

#### `h-variation` · A1 · pronunciation
- **Contrast:** *h* is a minor allophone (AP8 F130) [V-doc map]; dropped in central speech, kept in the west, sometimes added (WO) [V-doc map].
- **Scoring:** never marked wrong in either direction.
- **Teach and test:** recognition: the same word with and without *h*; no production target.

#### `final-consonants-jam` · A1 · pronunciation
- **Contrast:** cluster simplification in fast speech (just-, hand-, best-class) [I] alongside complex codas (AP8 F118, F119) [V-doc map].
- **Scoring:** both full and simplified codas accepted.
- **Teach and test:** recognition of simplified forms in captions (*jus*, *han*); grader leniency rule documented.

#### `informal-spelling-conventions` · A1 · pronunciation
- **Contrast:** everyday English-based spelling (Miss Lou tradition): *wah gwaan, nuh, cyaan, deh, pickney* class [I spellings; FW2 shows *nuh* 618, *no* 2,749, *cyaan* 53, *kyaan* 13 without bible.is, V computed].
- **Scoring:** every common variant accepted via the normalisation table (to build: `docs/languages/jam.md` §2) [V-doc].
- **Teach and test:** reading captions from day one; variant-equivalence items ("same word?"); no single "correct" spelling.

#### `jlu-spelling-layer` · A1 · pronunciation
- **Contrast:** one symbol per sound; long vowels doubled; nasal vowels *-hn*; digraphs *ch sh ng zh* (WO) [V-doc map].
- **Scoring:** JLU input accepted, never required.
- **Teach and test:** shown under every taught word as the sound key (the S3 reading aid); fading in §3; recognition item: match JLU to audio.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** English letter names in a Jamaican accent [I].
- **Scoring:** transcript of letters.
- **Teach and test:** spelling a name or street aloud; dictation of a number plate.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise alone marks a polar question (AP8 F103) [V-doc map].
- **Scoring:** coarse final-rise check after alignment; transcript cannot show it.
- **Teach and test:** statement/question discrimination by ear; production paired with `questions-jam`.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, family video call between Jamaica and the diaspora.
- **Frame by label:** name with *a*-copula; origin and residence with *de*; job with *a*; family with *gat*.
- **Register boundary:** peers vs elders (greeting first, titles with elders).
- **Teach and test:** chunk first; productive self-introduction of 4 facts is mastery evidence.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** chat, comments; the "sweet" construction for what pleases (AP8 F67 comment) [V-doc map].
- **Frame by label:** *laik*, *lov*, negation with *no*; the pleaser-as-subject "sweet" frame.
- **Typical errors:** en: subject/object roles in the "sweet" frame.
- **Teach and test:** recognition of the "sweet" frame in clips; production of two likes and one dislike.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** shop, cook shop, market stall, route taxi.
- **Frame by label:** *waan*, *kyan*, price question, numbers.
- **Register boundary:** greeting the vendor first is expected [I].
- **Teach and test:** role-play scene with Kiri; mastery: complete a purchase with price check.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** comment threads, group chat; forms are in English.
- **Frame by label:** greeting, reaction, like/dislike in everyday spelling.
- **Teach and test:** write a two-line post; graded by normalisation, never spelling-penalised.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, time, price or place from an English sign or a person.
- **Frame by label:** imperative and number chunks.
- **Teach and test:** mediation item: English sign in, Patwa relay out.

#### `greetings-politeness` · A1 · register
- **Situation:** time-of-day greetings, greeting elders properly, the peer greeting *wah gwaan* class [I], greeting everyone on arrival [I].
- **Register boundary:** which greeting is peer-only vs respectful (map judgement call 12, verify).
- **Teach and test:** chunk first; scene item choosing greeting by listener age.

#### `patwa-and-english` · A1 · register
- **Situation:** who uses Patwa and English, where; the continuum (AP8 language description) [V-doc map].
- **Use:** framing card: a full language, never "broken English" (`docs/languages/jam.md` §6) [V-doc].
- **Teach and test:** recognition only in practice (sorting real clip lines by where they sit on the continuum); no production test *(judgement)*.

### A2

#### `anterior-did` · A2 · grammar
- **Form:** *did* before the predicate (mesolect; AP8 mesolect note) [V-doc map]; FW2 *did* 1,914 vs *en* 685, *wehn* 68 without bible.is [V computed].
- **Meaning and use:** with states and adjectives: simple past; with action verbs: past-before-past or emphatic completed past.
- **Typical errors:** en: *did* as emphatic English "did"; all: overusing *did* with action verbs where the bare verb is the past.
- **Teach and test:** contrast with `bare-verb-reading-jam`; timeline items; production of a past state.

#### `marker-combinations` · A2 · grammar
- **Form:** *did a* (past progressive), *did a go* (past future); fixed order before the verb [I]; western equivalents in AP8 ex 8-66 [V-doc map].
- **Meaning and use:** "was doing", "was going to".
- **Typical errors:** all: wrong order; fr: compound-tense analogies.
- **Teach and test:** order-building items with marker labels; recognition in stories.

#### `completive-don` · A2 · grammar
- **Form:** *don* before (or after) the verb (AP8 F43) [V-doc map].
- **Meaning and use:** finished, already done; with *did* in combinations at B2.
- **Typical errors:** en: reading *don* as "done" participle with "have"; zh-Hans: positive transfer (cf. *le*).
- **Teach and test:** "finished or not?" listening; production in routine talk.

#### `habitual-yuusta` · A2 · grammar
- **Form:** bare verb or *a* for present habits; *yuusta/useta* for past habits (W *juusta*) [V-doc map].
- **Meaning and use:** routines now and then.
- **Typical errors:** en: *used to* plus *to*-verb shapes; es, pt-BR: imperfect endings.
- **Teach and test:** then-vs-now contrast; production about childhood routines.

#### `negation-with-markers` · A2 · grammar
- **Form:** *neva* (didn't, any past), *nah/naa* (no + *a*), *no* before *did* and *a go* (W, AP8 F50) [V-doc map]; FW2 *neva* 373, *nah* 208, *naa* 211 [V computed].
- **Meaning and use:** *neva* is the everyday past negative, not only "never".
- **Typical errors:** en (central): reading *neva* as "never"; all: *nah* as English slang "no".
- **Teach and test:** explicit misreading drill; recognition before production; map judgement call 4 to verify *nah* uses.

#### `negative-concord-jam` · A2 · grammar
- **Form:** negative indefinites (*notn/nutten*, *nobadi*) keep *no* on the verb (AP8 F102, ex 8-26) [V-doc map]; FW2 *notn* 136, *nutten* 115, *nobadi* 68 [V computed].
- **Meaning and use:** standard grammar, not an error.
- **Typical errors:** en: "correcting" to single negation; fr: positive transfer (*ne… rien*).
- **Teach and test:** framed explicitly as grammar; recognition, then production; mastery: produce one concord sentence frame.

#### `fi-possessive` · A2 · grammar
- **Form:** *fi* + pronoun before the noun; *fi*-pronoun alone for "mine/yours" (AP8 F37, F39) [V-doc map].
- **Meaning and use:** contrastive possession ("my own, not yours").
- **Typical errors:** all: using *fi*-forms everywhere (sounds emphatic).
- **Teach and test:** contrast with `possessive-pronoun-before-noun`; "whose is it?" items.

#### `demonstratives-dis-dat` · A2 · grammar
- **Form:** *dis*, *dat* before the noun; reinforcers *ya* (here), *de* (there) after (AP8 F5, ex 8-49) [V-doc map].
- **Meaning and use:** the demonstrative replaces *di*.
- **Typical errors:** all: *di* + *dis* doubling; en: *th* forms (accepted English-leaning).
- **Teach and test:** pointing items; production in shopping.

#### `reflexive-self` · A2 · grammar
- **Form:** pronoun + *self* (*miself*, *unuself*); intensifier and reflexive identical (AP8 F87, F88, ex 8-136) [V].
- **Meaning and use:** reflexive and emphasis; not reciprocal (`reciprocals-jam`).
- **Typical errors:** es, fr, pt-BR: clitic *se*; en: *myself* spelling (accepted).
- **Teach and test:** recognition of both uses; production of a reflexive action.

#### `comparatives-dan` · A2 · grammar
- **Form:** *-a* on adjectives of up to two syllables (AP8 F41 comment) [V], *more* for longer ones, standard with particle *dan* (F42, ex 8-65) [V]; equality *as*/*same like* (FW2 *same like* 16× [V computed]; use [I]).
- **Meaning and use:** comparing prices, people, places; superlative [I].
- **Typical errors:** en: *than* with *th* (accepted); hi: postposed standard; zh-Hans: *bi*-order.
- **Teach and test:** compare-two-items cards; production in shopping and describing people.

#### `serial-verbs-jam` · A2 · grammar
- **Form:** two verbs, one subject: direction with *go/kom*, *kyari … kom* for "bring", *gi* in second position for recipients (AP8 F84, F86) [V].
- **Meaning and use:** everyday motion and transfer.
- **Typical errors:** en, fr, es: adding *and* or *to*; zh-Hans: positive transfer.
- **Teach and test:** chunk the commonest chains; picture items for direction.

#### `haffi-obligation` · A2 · grammar
- **Form:** *haffi/afi* before the bare verb (W) [V-doc map]; FW2 *haffi* 142, *afi* 89 [V computed].
- **Meaning and use:** strong obligation; "should" with *fi* waits for B1.
- **Typical errors:** en: *have to* with person forms.
- **Teach and test:** rules and duties items; production in arrangements.

#### `fi-purpose` · A2 · grammar
- **Form:** *fi* + verb for purpose and after *waan* and similar verbs (W, AP8 ex 8-5) [V-doc map].
- **Meaning and use:** "to, in order to".
- **Typical errors:** en: *to* (accepted English-leaning but the *fi* frame is taught).
- **Teach and test:** after `prepositions-ina-pan-wid`; production of reasons and wants.

#### `time-clauses-wen` · A2 · grammar
- **Form:** *wen*, *afta*, *bifuo/before*, *til*, *from* (since) [I].
- **Meaning and use:** linking events in time.
- **Typical errors:** all: tense backshift habits from their L1.
- **Teach and test:** sequencing items; feeds `sequencing-a-story`.

#### `quantifiers-nuff` · A2 · grammar
- **Form:** *nof/nuff*, *likl*, some, every, none, any before the noun (AP8 ex 8-35) [V-doc map].
- **Meaning and use:** amounts in daily talk.
- **Typical errors:** en: *nuff* read as "enough" only.
- **Teach and test:** picture amounts; production in shopping.

#### `associative-plural-dem` · A2 · grammar
- **Form:** name + *-dem* (associative = additive plural marker, AP8 F24, ex 8-36) [V]; *an dem* "and the rest" (FW2 188 hits, mixed uses [V computed]; sense [I]).
- **Meaning and use:** "Rose and her group", "X and company"; very frequent in family talk.
- **Typical errors:** en, es, fr: reading name + *dem* as "them"; zh-Hans: positive transfer (cf. associative *-men*) [I].
- **Teach and test:** recognition first (one person or a group?); production with family names.

#### `indefinite-pronouns-jam` · A2 · grammar
- **Form:** *smadi/smaddy* (somebody; AP8 ex 8-159) [V], *sinting* (something), *evribadi*, *eniting* [I]; FW2 *smadi* 142, *smaddy* 85, *sinting* 78 [V computed].
- **Meaning and use:** everyday reference to unknown people and things; negatives via `negative-concord-jam`.
- **Typical errors:** en: decoding *sinting* (not a cognate shape); all: dropping *no* with negative forms.
- **Teach and test:** recognition in clips; production in describing an event.

#### `tag-questions-jam` · A2 · grammar
- **Form:** tag *iihn* (WO [V-doc map]; FW2 47× [V computed]), *no true* [I]; softening or urging *nuh* after an imperative or request [I].
- **Meaning and use:** seeking agreement; softening a command (*nuh* after the verb is not negation).
- **Typical errors:** all: reading post-verbal *nuh* as "not"; en: English *isn't it* (accepted).
- **Teach and test:** contrast pre-verbal *no* (negation) vs post-verbal *nuh* (softener) by position; listening items first.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** about 40 items: shops, markets, change, phone credit, bank apps.
- **Entry data:** everyday + JLU; English-only items tagged `en`.
- **Teach and test:** price dialogues; production in `online-transactions`.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** about 40: route taxis, buses, parishes, town vs country.
- **Entry data:** everyday + JLU, parish names as proper nouns.
- **Teach and test:** route-taxi scene; map items.

#### `health-vocab` · A2 · vocabulary
- **Scope:** about 40: symptoms, clinic, pharmacy, home remedies; body part as subject of "hurt" (AP8 F66) [V-doc map].
- **Entry data:** everyday + JLU, construction note.
- **Teach and test:** "where does it hurt" production with the Patwa frame.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** about 40 activities and chores.
- **Entry data:** state/action flag for verbs.
- **Teach and test:** routine description with habitual markers.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** about 40: athletics, cricket, football, dominoes, music, church and community events.
- **Entry data:** everyday + JLU.
- **Teach and test:** vlog and sports-clip listening.

#### `describing-people` · A2 · vocabulary
- **Scope:** about 40 appearance and character words, incl. attitude and manners terms [I].
- **Entry data:** connotation flag (some are insults; links to `strong-language-awareness` for the strongest).
- **Teach and test:** describe a person in clip; avoid body-shaming items *(judgement)*.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** about 30; *vex* for angry; fear with either experiencer or stimulus as subject (AP8 F68) [V-doc map].
- **Entry data:** construction note per emotion verb.
- **Teach and test:** emotion recognition in clips; production of one's own state.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** about 40: hills, rivers, sea, crops, yard animals; sex word before the animal for male/female (AP8 F117) [V-doc map].
- **Entry data:** everyday + JLU.
- **Teach and test:** picture match; country-life vlog listening.

#### `nasal-vowels-jam` · A2 · pronunciation
- **Contrast:** nasal vowels where final *n* is lost: *kyaahn*, subject forms *ihn*, *dehn* (AP8 F17, F122; WO) [V-doc map].
- **Scoring:** later alignment on JLU; today transcript-only (word choice can/can't).
- **Pairs:** *kyan*/*kyaahn*; *dem*/*dehn* (object vs subject form) by label.
- **Teach and test:** discrimination first; JLU *-hn* as visual cue.

#### `stress-and-rhythm-jam` · A2 · pronunciation
- **Contrast:** full vowels in unstressed syllables; even rhythm; pitch on a few pairs (AP8 F120 comment) [V-doc map].
- **Scoring:** coarse rhythm only after alignment.
- **Teach and test:** shadowing; no tone teaching (zh-Hans learners must not assign tones).

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences: *an*, *bot*, *ar*, *kaaz/bikaaz*, *so*, *den* [I forms].
- **Teach and test:** sentence-joining items; production in short messages.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing time and place.
- **Frame by label:** *a go*, *waan*, *kyan*, *mek wi*.
- **Register boundary:** declining politely to elders.
- **Teach and test:** Kiri scene; mastery: fix a time and place.

#### `online-transactions` · A2 · phrasing
- **Situation:** ordering and paying via messaging; forms in English.
- **Teach and test:** message a vendor in Patwa; English form fields left English.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** English notice or voice note to Patwa summary.
- **Teach and test:** mediation item; graded on content, not spelling.

#### `group-task-language` · A2 · phrasing
- **Situation:** suggestions and asking opinions in a shared task.
- **Frame by label:** *mek wi*, *wa yu tink* class [I].
- **Teach and test:** group-chat simulation.

#### `polite-requests` · A2 · register
- **Situation:** asking politely: *please*, *kyan*, *beg* (as in "beg a favour") [I] (verify).
- **Register boundary:** bare imperatives to elders are rude [I].
- **Teach and test:** request scene with an elder vs a peer.

#### `informal-messages` · A2 · register
- **Situation:** texts and social media: free spelling, abbreviations, English mixing; JLU almost never [V-doc map].
- **Teach and test:** reading real comment spellings; writing a message graded through normalisation.

#### `respect-and-address-terms` · A2 · register
- **Situation:** Miss + first name, Mister, aunty, uncle; peer address terms; no pronoun politeness (AP8 F18) [V].
- **Register boundary:** using a first name alone to an elder is disrespectful [I] (verify).
- **Teach and test:** address-choice items by listener; heritage learners often know these.

### B1

#### `anterior-en-wehn` · B1 · grammar
- **Form:** *en*, *ben*, western *wehn* (AP8 ex 8-11, 8-66, 8-69) [V-doc map]; FW2 *en* 685 (ambiguous with English "and" spellings), *wehn* 68, *ben* 14 [V computed].
- **Meaning and use:** the anterior of deeper and western speech; in songs, stories, rural talk. Recognition only.
- **Typical errors:** all: hearing *en* as "and"; en: *ben* as "been".
- **Teach and test:** recognition only: map to *did*; grader accepts if produced; needs the FE-21 exemption (curriculum README).

#### `progressive-de` · B1 · grammar
- **Form:** *de* before the verb (AP8 ex 8-18; APiCS default lect) [V-doc map].
- **Meaning and use:** western/deeper progressive, same meaning as *a*; collides in form with `locative-de`. Recognition only.
- **Typical errors:** all: reading progressive *de* as "there".
- **Teach and test:** recognition by position (before a verb vs before a place); accepted if produced.

#### `conditional-wuda` · B1 · grammar
- **Form:** *wuda*, *kuda*, *shuda* (AP8 F75 comment *shuda*) [V-doc map]; others [I].
- **Meaning and use:** would, could, should, incl. "would have" readings.
- **Typical errors:** en: adding *have*; fr, es: conditional endings.
- **Teach and test:** hypothetical-plan items; production in `hopes-plans-ambitions`.

#### `if-clauses` · B1 · grammar
- **Form:** *if*, *ef* (FW2 counts, map) with *wuda* in the main clause; *did* in the if-clause for unreal conditions [I] (verify).
- **Meaning and use:** real and unreal conditions.
- **Typical errors:** es, fr, pt-BR: subjunctive or tense-shift transfer.
- **Teach and test:** real vs unreal sorting; production of one of each.

#### `relative-clauses-weh` · B1 · grammar
- **Form:** *we/weh*, *huu/who* for people; preposition stranded at the end (AP8 F92–F94, ex 8-98, 8-141) [V-doc map]; FW2 *weh* 947 [V computed].
- **Meaning and use:** subject and object relatives; *weh* also means "where".
- **Typical errors:** fr, es: pied-piped prepositions; hi: correlative structures.
- **Teach and test:** combine-two-clauses items; recognition of *weh* = where vs relative.

#### `focus-a-cleft` · B1 · grammar
- **Form:** *a* + focused phrase fronted (AP8 F104, cleft with copula before focus, ex 8-156) [V].
- **Meaning and use:** "it's X who/that"; very frequent in questions.
- **Typical errors:** all: missing that this *a* is not progressive or "to".
- **Teach and test:** "which part is stressed?" items; production of a focused answer.

#### `causative-mek` · B1 · grammar
- **Form:** *mek* + bare verb (AP8 ex 8-44) [V-doc map]; *wa mek* = why.
- **Meaning and use:** cause, let, jussive "let him".
- **Typical errors:** en: *make … to*; fr: *faire* order transfers well.
- **Teach and test:** cause/permission items; *wa mek* recognition.

#### `complement-se` · B1 · grammar
- **Form:** *se/seh* after telling, asking; optional after know/think (AP8 F95, F96, F98, ex 8-144) [V-doc map]; FW2 *se* 1,975, *seh* 1,103 [V computed].
- **Meaning and use:** introduces reported content.
- **Typical errors:** en: reading *se* as "say" every time.
- **Teach and test:** recognition by position; production in `expressing-opinion`.

#### `reported-speech-jam` · B1 · grammar
- **Form:** *se* for statements, *if* and question words for questions; no forced backshift [I] (verify).
- **Meaning and use:** relaying talk; mediation can-do.
- **Typical errors:** es, fr, pt-BR, en: backshifting markers.
- **Teach and test:** relay items from audio; graded on content and frame.

#### `passive-and-impersonal` · B1 · grammar
- **Form:** passive without verbal coding (patient as subject with a plain verb, ex 8-140) and *get*-passive (ex 8-139), 50% each in AP8 F90 [V]; impersonal *dem*.
- **Meaning and use:** agent-less events; "they say" with *dem*.
- **Typical errors:** en, fr, es: *be* + participle; all: reading the plain-verb passive as active.
- **Teach and test:** "who did it?" recognition; production of an impersonal report.

#### `reduplication-jam` · B1 · grammar
- **Form:** attenuating and class-changing reduplication (*yala~yala*, *swiit~swiit*; AP8 F26, ex 8-40, 8-41) [V]; plurality *buk-buk* (ex 8-34) [V]; distributive numerals *wan-wan* (F34) [V-doc map].
- **Meaning and use:** "-ish", "spotted with", things that have the quality; one by one.
- **Typical errors:** hi, zh-Hans: intensifying instead of attenuating reading.
- **Teach and test:** meaning-choice items; recognition before production.

#### `fi-should-and-modal-nuance` · B1 · grammar
- **Form:** subject + *fi* (should, supposed to) (W) [V-doc map]; *mos* (must, likelihood; FW2 *mos* 40 [V computed]); *kuda* (possibility) [I].
- **Meaning and use:** obligation and expectation vs probability.
- **Typical errors:** all: confusing purpose *fi* and modal *fi* (position decides).
- **Teach and test:** position-contrast items; hedged claims at B2.

#### `reciprocals-jam` · B1 · grammar
- **Form:** *wan aneda* after the verb, optionally with *dem* before it (AP8 F89, special construction based on "other", ex 8-138) [V]; FW2 *wan aneda* 23× [V computed].
- **Meaning and use:** "each other"; the *-self* forms are reflexive, not reciprocal.
- **Typical errors:** es, fr, pt-BR: reciprocal *se*; en: *each other* (accepted English-leaning).
- **Teach and test:** after `reflexive-self`; contrast reflexive/reciprocal pictures; production with fight, love, help-class verbs.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** about 60: work, school, CSEC exams, hustling, job search.
- **Entry data:** English-only admin terms tagged `en`.
- **Teach and test:** interview and vox-pop listening.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** about 40: phone, data, apps, posting, going viral (mostly English loans in Patwa sound shapes).
- **Teach and test:** comment-thread reading.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** about 40: renting, yard, family land, building a house [I].
- **Teach and test:** problem-solving scene with a landlord.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** about 30: offices, IDs, forms (in English), talked about in Patwa.
- **Teach and test:** mediation: explain an English form in Patwa.

#### `false-friends` · B1 · vocabulary
- **Scope:** English-looking words with Jamaican ranges: *han*, foot, *vex*, tea, "bad" as praise [I senses; *han* AP8 F112 V-doc map]; contents keyed by native language (es/pt-BR/fr learners also meet English false friends).
- **Entry data:** sense-range note and English-sense contrast.
- **Teach and test:** sense-choice items in context; counterweight to cognate over-confidence.

#### `word-origins-jam` · B1 · vocabulary
- **Scope:** African-origin (Akan, Kikongo, Gbe), Senegambian *nyam*, Spanish and older English words (AP8 contributing languages, F109, F110, F128) [V-doc map].
- **Entry data:** origin field with source; no folk etymologies without a source *(judgement)*.
- **Teach and test:** culture cards; recognition only in practice.

#### `faith-and-folk-belief-vocab` · B1 · vocabulary
- **Scope:** about 40: church life and denominations, Revival and Kumina, customs around death (wakes, nine-night [I]), folk-belief words (*duppy/dopi*); FW2 *duppy* 40, *dopi* 14, *kumina* 9, *obeah* 24 [V computed].
- **Sensitivity:** obeah is legally and socially sensitive [I] (verify current law); never played for laughs; Rastafari as faith is cross-referenced to `rastafari-iyaric`.
- **Entry data:** sense, community, sensitivity flag.
- **Teach and test:** recognition and explanation items; production limited to neutral church and custom words *(judgement)*.

#### `connected-speech-jam` · B1 · pronunciation
- **Contrast:** fused and shortened markers and pronouns: *ihn*, *dehn*, *ago*, *nah* (AP8 F17) [V-doc map]; FW2 *ihn* 14, *dehn* 22 (rare in writing) [V computed].
- **Scoring:** transcript shows the fused or full form; both accepted.
- **Teach and test:** slow vs normal-speed pairs; caption-spelling mapping.

#### `continuum-pronunciation` · B1 · pronunciation
- **Contrast:** deep, middle and English-like realisations of the same word (vowels, *th*, *h*).
- **Scoring:** the card scores against the set of realisations and shows which one the learner used (map pronunciation notes).
- **Teach and test:** "which one is more English?" listening; target the middle one.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** fillers and tags of talk (you know, so, then, isn't it; *iihn* WO [V-doc map]).
- **Teach and test:** recognition in call-ins; natural use in speaking tasks (not over-used).

#### `idioms` · B1 · phrasing
- **Situation:** frequent idioms, taught only from real clips with timestamps, never invented (map).
- **Teach and test:** meaning-in-context items; each idiom carries its clip source.

#### `sequencing-a-story` · B1 · phrasing
- **Frame by label:** *did*, *den*, *afta*, *wen*.
- **Teach and test:** retell a clip's events in order.

#### `expressing-opinion` · B1 · phrasing
- **Frame by label:** think/say + *se*.
- **Teach and test:** comment-thread replies; spoken opinion with Kiri.

#### `cause-and-consequence` · B1 · phrasing
- **Frame by label:** because, so, that is why; *wa mek* for why (`causative-mek`).
- **Teach and test:** cause-effect linking items.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** firm but polite complaint (shop, taxi, landlord).
- **Register boundary:** escalation to quarrel style is C1 (`labrish-and-tracing`), not taught for use here.
- **Teach and test:** complaint scene.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Frame by label:** *a go*, *wuda*, *waan*, *hope se*.
- **Teach and test:** talk about plans with Kiri.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** reacting, agreeing, disagreeing and joking in comment threads (everyday spelling).
- **Teach and test:** reply items under real comment examples (attested, not invented).

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** English news item or post retold in Patwa (the `social-news` English-source model) [V-doc `docs/languages/jam.md` §3.3].
- **Teach and test:** mediation item; graded for content and Patwa frame.

#### `checking-understanding` · B1 · phrasing
- **Frame by label:** repeat requests, confirmation tags (`tag-questions-jam`).
- **Teach and test:** clarification scene.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Patwa speaker and an English-only (or other) speaker.
- **Teach and test:** three-party scene with Kiri.

#### `kiss-teeth-and-interjections` · B1 · phrasing
- **Situation:** the kiss-teeth click (AP8 F108) [V-doc map] and common interjections; when they are rude.
- **Register boundary:** kiss-teeth at an elder is highly disrespectful [I] (verify).
- **Teach and test:** recognition and meaning; learners are not drilled to produce the click.

#### `formal-register` · B1 · register
- **Situation:** formal settings switch to Jamaican English; formal Patwa on radio, in the JNT and JLU texts (AP8 description; JNT) [V-doc map].
- **Teach and test:** "which would you use here?" items.

#### `continuum-shifting` · B1 · register
- **Situation:** switching to Jamaican English and back within a conversation; English never a mistake.
- **Teach and test:** spot-the-switch in clips; explain what the switch signals.

#### `regional-variety-recognition` · B1 · register
- **Situation:** western vs central/eastern (de vs a, wehn vs en, h) (AP8 description; WO) [V-doc map].
- **Teach and test:** recognition; western forms accepted in production.

#### `diaspora-patwa-recognition` · B1 · register
- **Situation:** London, Toronto, New York Patwa; Patwa words in MLE and Toronto slang (W) [V-doc map]. Recognition only.
- **Teach and test:** recognition items; heritage and UK learners get "where it comes from" cards.

### B2

#### `predicate-cleft-jam` · B2 · grammar
- **Form:** *a* + verb fronted with a copy left in the clause (AP8 F105, ex 8-157, 8-158) [V]; not possible in temporal clauses (F99) [V].
- **Meaning and use:** emphasis on the action or its degree.
- **Typical errors:** all: deleting the copy; hi, zh-Hans: unfamiliar structure.
- **Teach and test:** recognition first; production of one doubled-verb focus.

#### `full-marker-system` · B2 · grammar
- **Form:** all combinations (past future, past conditional, completive + past) (AP8 F43–F49) [V-doc map]; combinations [I] (verify).
- **Meaning and use:** fine time reference in narratives.
- **Typical errors:** all: order errors.
- **Teach and test:** timeline items; narrative production.

#### `topic-and-dislocation` · B2 · grammar
- **Form:** topic first, picked up by a pronoun (*im*, *dem*, *i*) [I].
- **Meaning and use:** argument and storytelling; also a G28 reference-tracking device.
- **Typical errors:** fr: positive transfer (dislocation); en: resisting the resumptive pronoun.
- **Teach and test:** recognition in call-ins; production in argument.

#### `take-and-give-chains` · B2 · grammar
- **Form:** *tek* + second verb, instrument of the second verb, no resumptive (AP8 F85, ex 8-134) [V]; *gi* in second position, recipient only (F86, ex 8-135) [V]; double-object order (F60, F61, F69) [V-doc map].
- **Meaning and use:** instruments and recipients.
- **Typical errors:** en, es, fr: *with* and *to* prepositions.
- **Teach and test:** picture items; production of an instrument chain.

#### `deep-patwa-recognition` · B2 · grammar
- **Form:** *im* for all third persons, *a* as preposition and copula, deeper vowels and vocabulary (AP8 description, F13) [V-doc map]. Recognition only.
- **Meaning and use:** rural speech, folk song, oral storytelling.
- **Teach and test:** recognition with gloss support; needs the FE-21 exemption.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** about 80 terms heard in call-ins, vox pops and retellings.
- **Teach and test:** call-in listening.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** about 80: elections, parishes, parties, crime, community, the language debate.
- **Sensitivity:** party politics balanced *(judgement)*.
- **Teach and test:** vox pops; summarising.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** about 60: prices, wages, remittances, tourism, the informal economy.
- **Teach and test:** interview listening.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** about 60: hurricanes, drought, sea, farming.
- **Teach and test:** disaster-preparedness clips.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** about 60: reggae, dancehall, mento, ska, dub poetry, theatre, festivals.
- **Teach and test:** culture interviews.

#### `word-building` · B2 · vocabulary
- **Scope:** compounds, reduplication (AP8 F26) [V], English-derived suffixes.
- **Teach and test:** decode-the-compound items.

#### `dancehall-and-music-lexicon` · B2 · vocabulary
- **Scope:** lyric vocabulary through the dancehall content filter (`docs/languages/jam.md` §6) [V-doc]. Recognition only.
- **Teach and test:** song cards; never production drills of slackness or violence terms.

#### `fast-speech-reductions` · B2 · pronunciation
- **Contrast:** what drops at speed (vowels, codas, *h*) and what never drops (markers' presence) [I].
- **Scoring:** listening only.
- **Teach and test:** comedy and call-in clips at full speed with JLU toggle.

#### `argument-connectors` · B2 · phrasing
- **Teach and test:** linking points in a structured spoken argument.

#### `concession-and-opposition` · B2 · phrasing
- **Teach and test:** even so, still, all the same; recognition then production.

#### `facilitating-a-discussion` · B2 · phrasing
- **Teach and test:** inviting others in; group simulation.

#### `hedging-and-nuance` · B2 · phrasing
- **Frame by label:** *mos*, *kuda*, *maybe*, seem (AP8 F63) [V-doc map].
- **Teach and test:** soften a claim.

#### `online-collaboration` · B2 · phrasing
- **Teach and test:** multi-person chat task with disagreement.

#### `polite-disagreement` · B2 · phrasing
- **Teach and test:** disagree with an elder vs a peer; register boundary is the key item.

#### `reformulating` · B2 · phrasing
- **Teach and test:** say it another way, incl. shifting toward English when not understood.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Teach and test:** English op-ed point by point in Patwa.

#### `structuring-an-argument` · B2 · phrasing
- **Teach and test:** opening, developing, closing; spoken and written.

#### `verb-noun-collocations` · B2 · phrasing
- **Scope:** *tek*, *mek*, *gi*, *kyari* + noun pairings, from the corpus (§4).
- **Teach and test:** collocation choice items.

#### `professional-writing-register` · B2 · register
- **Situation:** professional writing in English; Patwa in advertising, signage, public campaigns [V-doc map; I].
- **Teach and test:** "which language for this?" items; reading Patwa ads.

#### `patwa-in-media-and-politics` · B2 · register
- **Situation:** call-ins, ads, campaign speech, the 2025 manifesto audio (W) [V-doc map].
- **Teach and test:** media clips; explain register choices.

#### `code-switching-for-effect` · B2 · register
- **Situation:** switching for emphasis, humour, authority or closeness.
- **Teach and test:** explain why a speaker switched; produce one deliberate switch.

### C1

#### `aspect-nuance-jam` · C1 · grammar
- **Form:** inchoative readings of the progressive, habitual and future uses of *a*, completive nuance (AP8 F47, F52) [V-doc map].
- **Meaning and use:** fine aspect choices in narrative.
- **Teach and test:** paraphrase-choice items.

#### `discourse-particles-jam` · C1 · grammar
- **Form:** stance tags; vocative *-oi* after a name (optional, AP8 F107, ex 8-160) [V]; focus "also" *tu*, non-adjacent following (F106, ex 8-159) [V].
- **Meaning and use:** stance and attitude in talk.
- **Teach and test:** recognition and meaning; natural use in speaking.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** JLU academic and technical Patwa, education debate terms [I].
- **Teach and test:** reading JLU texts; recognition.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** attested proverbs only, with source (DJE, Jekyll 1907 [V-doc content sources]); never invented.
- **Teach and test:** meaning and use-in-context items.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonym sets (Patwa vs English-leaning doublets).
- **Teach and test:** choose-the-best-word items.

#### `rastafari-iyaric` · C1 · vocabulary
- **Scope:** Rastafari vocabulary and I-word formation; community meaning. Recognition only.
- **Sensitivity:** checked with community members before release; never play-acted (`docs/languages/jam.md` §6) [V-doc].
- **Teach and test:** recognition and explanation only.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** pitch and stress for emphasis, irony, emotion.
- **Scoring:** coarse; mostly listening.
- **Teach and test:** "what attitude?" listening items.

#### `sung-and-chanted-patwa` · C1 · pronunciation
- **Contrast:** deejaying and toasting rhythm reshaping words [I].
- **Scoring:** listening only.
- **Teach and test:** song cards with lyric lines (max two per card, per `social-song` practice).

#### `debate-and-persuasion` · C1 · phrasing
- **Teach and test:** extended persuasion with Kiri.

#### `explaining-cultural-references` · C1 · phrasing
- **Teach and test:** explain a Jamaican reference to an outsider without caricature.

#### `idiomatic-fluency` · C1 · phrasing
- **Teach and test:** idioms used naturally in live conversation.

#### `irony-and-understatement` · C1 · phrasing
- **Teach and test:** detect irony in comedy clips.

#### `steering-a-discussion` · C1 · phrasing
- **Teach and test:** guide a group simulation.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** Jamaican storytelling, Anansi framing (Jekyll 1907 PD; `content-sources` §4) [V-doc].
- **Teach and test:** tell a story with traditional framing.

#### `synthesis-of-sources` · C1 · phrasing
- **Teach and test:** combine several English and Patwa sources into one Patwa account.

#### `wordplay-and-humour` · C1 · phrasing
- **Teach and test:** comedy-skit analysis; punning recognition.

#### `written-cohesion` · C1 · phrasing
- **Teach and test:** link a longer written text (incl. pronoun reference: G28).

#### `labrish-and-tracing` · C1 · phrasing
- **Situation:** gossip and the verbal-quarrel genre; escalation and comic performance [I] (verify).
- **Register boundary:** recognition and explanation; learners are not drilled to insult.
- **Teach and test:** recognition items on real clips.

#### `register-switching` · C1 · register
- **Teach and test:** move along the continuum for a given listener.

#### `online-tone-and-register` · C1 · register
- **Teach and test:** read warmth, humour or anger in comments; adjust own tone.

#### `strong-language-awareness` · C1 · register
- **Situation:** strength of Jamaican swear words and slackness; recognised, never taught for use (map).
- **Note:** learners meet these earlier in comedy and music; earlier awareness is an open question (§5).
- **Teach and test:** strength-rating items, age-gated.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** Patwa poetry, fiction, columns (Gleaner columns appear in FW2: 59 documents [V computed]), the JNT.
- **Teach and test:** reading items with JLU toggle.

#### `youth-and-street-slang` · C1 · register
- **Situation:** fast-changing slang; attested forms only. Recognition only.
- **Teach and test:** recognition with date-stamped attestation.

#### `historical-dialect-texts-recognition` · C1 · register
- **Situation:** older printed Patwa (Jekyll 1907, McKay 1912), English-based spellings with apostrophes, older words [V-doc content sources §4.1]. Recognition only.
- **Use:** lets learners read the PD sources of Rhymes & tales items; the app shows a modern everyday and JLU line beside the old print *(judgement)*.
- **Teach and test:** old-to-modern spelling matching; recognition only.

### C2

#### `deep-patwa-production` · C2 · grammar
- **Form:** basilect forms used deliberately (*im* for all persons, *en*/*wehn*, *de*).
- **Meaning and use:** storytelling, closeness, effect; the only level asking for deep production.
- **Teach and test:** controlled production in a storytelling task; judged for consistency (no lect mixing).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** social and emotional weight, incl. Patwa vs English doublets.
- **Teach and test:** connotation-ranking items.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** older and literary words, folk song, Miss Lou (link only, copyrighted) and dub poetry [V-doc content sources].
- **Teach and test:** recognition in literary texts.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** fine pitch and rhythm control.
- **Scoring:** not machine-scorable today; listening and self-assessment.
- **Teach and test:** shadowing of expert speech.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** parish and diaspora accents at full speed.
- **Scoring:** listening only.
- **Teach and test:** identify-the-region items (recognition).

#### `allusion-and-wordplay` · C2 · phrasing
- **Teach and test:** decode lyric and political allusions.

#### `building-consensus` · C2 · phrasing
- **Teach and test:** guide a group to agreement.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Teach and test:** analyse slant, register and irony in a lyric or column.

#### `fine-modification` · C2 · phrasing
- **Teach and test:** precise shading of claims.

#### `genre-conventions` · C2 · phrasing
- **Teach and test:** conventions of song, poem, speech, column.

#### `managing-online-friction` · C2 · phrasing
- **Teach and test:** de-escalate a hostile thread.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Teach and test:** restructure smoothly mid-utterance.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what deep, middle and English-like speech say about the speaker (W) [V-doc map].
- **Teach and test:** explain the social meaning of a speaker's choices.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutional language (mostly English) and Patwa equivalents.
- **Teach and test:** mediation between institutional English and Patwa.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Jamaica, the diaspora and outsiders.
- **Teach and test:** mediation scene.

#### `language-rights-and-standardisation` · C2 · register
- **Situation:** recognition debate, JLU spelling, bilingual education (W, AP8) [V-doc map].
- **Teach and test:** argue several sides; balanced sources.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory.**
- **Vowels:** JLU writes five short vowels *i e a o u*, three long *ii aa uu* and four glides
  *ie uo ai ou* [V-doc map, WO]; APiCS codes four heights and no schwa (F121, F123) [V-doc map].
  Length is contrastive. Nasal vowels are "present in a prominent way" (F122) [V-doc map],
  written *-hn* in JLU only.
- **Consonants:** a broadly English-type set minus the interdental fricatives (F127) [V-doc map];
  [f] and [v] both major allophones (AP8 F124) [V]; [z] a major allophone (F126) [V]; [ʃ] and
  [ʒ] limited (F125) [V-doc map]; [ɲ] in loans such as *nyam* (F128) [V-doc map]; *h* a minor
  allophone (F130) [V-doc map]; palatal glide after *k*/*g* before some *a* vowels [V-doc map, W]
  and a labial glide after *b* (boy-class) [I; spelling attested in FW2, V computed]. Rhoticity
  varies along the continuum [I] (open question).
- **Tone, stress, pitch:** no lexical tone (F120) [V-doc map]; stress-timed vs syllable-timed
  status not established here [I]; pitch plus length plus nasality separate *kyan* "can" and
  *kyaahn* "can't" (F120 comment, after Cassidy 1961) [V-doc map].

**Hard contrasts per native language** (summary; details in the map's contrast notes):
- **en:** vowel length and the glides; hearing *kyan*/*kyaahn*; not "correcting" *th*-stopping
  and *h*; no schwa reduction. Heritage learners usually hear all of this already.
- **es:** short vowels transfer; long vowels, glides and nasal vowels are new; *th*-stopping is
  easy (positive transfer); *h* may be produced as Spanish *j* [I].
- **zh-Hans:** no tones to assign; final consonants and clusters; voicing contrasts *t/d*, *k/g*.
- **hi:** palatal *ky/gy* and stopped *t/d* are easy; dental vs retroflex transfer should not be
  scored [I]; vowel length transfers.
- **pt-BR:** nasal vowels transfer; *r* and *h* heard through Portuguese categories [I].
- **fr:** no schwa in Patwa; *h* present in some speech (French has none); nasal vowels
  transfer partly.

**Connected speech:** marker and pronoun fusion (*ago*, *nah/naa*, subject *ihn*, *dehn*),
cluster simplification, *h* loss; the everyday spelling writes some of this (*guh*, *nah*), JLU
writes the citation forms (`connected-speech-jam`, `fast-speech-reductions`).

**Intonation:** a final rise alone marks many polar questions (F103) [V-doc map]; focus by the
*a*-cleft and verb doubling carries its own prominence [I]; expressive pitch is central in
comedy and quarrels (`expressive-intonation`, `labrish-and-tracing`).

**Script–sound mapping:** everyday spelling is English-based and inconsistent (one sound, many
spellings: *nuh/no*, *deh/de*, *cyaan/kyaan*); JLU is one symbol per sound. Reading aloud from
everyday spelling needs the JLU line as the sound key. **Reading-aid fading** (S3) *(judgement)*:
JLU line on by default under every taught word at A1–A2, on tap at B1–B2, off by default at C1+
with a toggle always available; heritage learners may switch it off at any level.

**ASR and TTS** [V-doc `docs/languages/jam.md` §4]: Omnilingual ASR covers `jam_Latn`
(Apache-2.0; published CER is very likely read-Bible speech); MMS has an ASR adapter and a TTS
voice for `jam` (CC-BY-NC: pre-commercial checks only); ElevenLabs lists no Patwa but has
Jamaican-accent English voices; no real-speech accuracy figure exists. ASR output is JLU-like
and must pass a JLU → everyday converter. What alignment can score: vowel length, nasal vowels,
the *kyan*/*kyaahn* pair, palatal glides, gross vowel identity; what it cannot: fine intonation,
rhythm, regional colour. **Never scored as errors:** English *th*, presence or absence of *h*,
English-leaning vowels.

**What the pronunciation card must show:** everyday spelling (display), JLU line (sound key),
audio from a native-rated voice, the accepted realisation set (deep, middle, English-like) with
the middle one marked as target, the realisation the learner produced, and for the *kyan*/*kyaahn*
type pairs an explicit "listen for length and nasality" cue.

---

## §4 Frequency vocabulary plan

**Long-term primary (no third-party licence):** Okiri's own spoken corpus and clip-pool
corrected captions, as planned in `docs/languages/jam.md` §2 [V-doc]. It does not exist yet.

**Licence-cleared primary for now: FineWeb-2 `jam_Latn`, with bible.is removed.**
- **Source:** HuggingFaceFW/fineweb-2, config `jam_Latn`, file
  `data/jam_Latn/train/000_00000.parquet` (1,717,160 bytes), downloaded 9 December 2026 [V].
- **Licence, read at the source today** [V]: the dataset card says "The dataset is released
  under the **Open Data Commons Attribution License (ODC-By) v1.0** … The use of this dataset is
  also subject to CommonCrawl's Terms of Use." The ODC-By 1.0 text (§3.1): "These rights
  explicitly include commercial use, and do not exclude any field of endeavour." §4.3: "Creating
  and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly
  Use a Produced Work, You must include a notice … that Content was obtained from the Database
  … and that it is available under this License", with the example notice "Contains information
  from DATABASE NAME which is made available under the ODC Attribution License." §2.4: individual
  contents "may be covered by other rights, including copyright … and this License does not
  cover any rights (other than Database Rights or in contract) in individual Contents". Common
  Crawl terms of use (§3): users "agree to respect the copyrights and other applicable rights of
  third parties in and to the material contained therein".
- **What it gives today** [V computed, script below, run 9 Dec 2026]: 1,410 documents and
  709,405 tokens in all; bible.is 530 documents / 260,577 tokens and listen.bible.is 19 / 11,254
  removed; **858 documents, 435,848 tokens, 55,037 types, 36,072 hapaxes** kept. Largest kept
  hosts: Storybooks Jamaica (global-asp.github.io, 113 docs, 83,120 tokens), Gleaner (59 docs,
  64,937), athena.uky.edu (2 docs, 64,181), Patwa Wikipedia (311 + 56 mobile docs), jamaicans.com.
  Form coverage of the kept text: top 100 forms 38.1%, top 500 55.7%, top 1,000 63.6%, top 2,000
  71.5%, top 3,000 75.9%, top 5,000 81.0%.
- **Known defects:** English tokens are heavy (*the*, *and*, *it*, *to*, *of* are in the top 20
  of the kept text), from Gleaner columns, quotations and mixed pages; spelling is split between
  JLU (Wikipedia, Storybooks) and everyday spelling (Gleaner, blogs); two very large documents
  from one host would dominate counts without a per-document cap; written, not spoken, register.
- **Why it is still the primary today:** it is the only Patwa corpus of any size found with a
  licence that is commercial-clear and has **no share-alike** at the database level.

**Fallback and companions.**
- **Storybooks Jamaica** (40 stories, CC BY 4.0 per `docs/languages/jam.md` S14 and
  `content-sources/by-language/african-creole.md` §4.2, which says 29/40 CC BY) [V-doc; the page
  was fetched today but its licence text was not found in the HTML, so not re-verified]. Already
  inside FineWeb-2; usable on its own for an A1 reading list with attribution.
- **Patwa Wikipedia** (CC BY-SA 4.0 [V-doc]): JLU spelling lexicon for the converter; low weight.
- **Not available for jam** (checked today): Leipzig (no Jamaican corpus in the API list [V]);
  Universal Dependencies (no Jamaican treebank [V]); FrequencyWords, wordfreq and OpenSubtitles
  (no Jamaican [I]); FLEURS (no Jamaican [V-doc]); Common Voice (listed, not contributable
  [V-doc]).

**Lemmatiser and segmenter.** No lemmatiser exists or is needed: Patwa has no inflection.
- **Segmenter:** a regular-expression word tokeniser in Python's standard library `re` (PSF
  licence), the one used today: lowercase, tokens are runs of letters plus apostrophe. Fused
  forms (*ago*, *nah*) stay single tokens and are mapped by the table.
- **"Lemmatiser" = the normalisation table** (Okiri's own, to build; `docs/languages/jam.md` §2,
  §7 item 2): every everyday variant and JLU form maps to one key (*nuh/no*, *deh/de*,
  *cyaan/kyaan/kyaahn*, *inna/ina*, *pon/pan*, *smaddy/smadi*, *seh/se*, *yuh/yu*); subject forms
  *ihn/dehn* fold to *im/dem*; English mesolect *-s* and *-in* fold to the Patwa key where the
  stem is a Patwa word *(judgement)*.
- **English tagging:** tokens that are English-only (*the*, *of*, *it*) are tagged `en` and
  kept, since English insertion is real usage, but excluded from the Patwa rank (as Lingala's
  French loans) *(judgement)*. Ambiguous items (*no*, *a*, *in*, *we*) are counted as Patwa.
- **Normalisation rules** *(judgement)*: Unicode NFC; lowercase; strip apostrophes at word edges
  (older and everyday spellings use them); per-document cap of 5,000 tokens so one thesis does
  not dominate; drop all bible hosts; keep a genre/host column.

**Rank bands per level** (cumulative Patwa keys after normalisation, from the map's targets;
planning numbers until the spoken list exists):

| Level | Cumulative keys | Band | Note |
|---|---|---|---|
| A1 | ~1,000 | ranks 1–1,000 | function words of the A1 grammar concepts first; Patwa-only items pulled forward |
| A2 | ~2,000 | 1,001–2,000 | |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~4,500 | 3,001–4,500 | English-loan topical words enter on demand |
| C1 | ~6,500 | 4,501–6,500 | |
| C2 | ~9,000 | 6,501–9,000 | the written corpus is too small to rank reliably here (hapaxes are 66% of types) |

**Share-alike consequence** (applying `docs/vocabulary-frequency-plan.md` §1.2's reasoning):
- **ODC-By 1.0 has no share-alike.** Shipping a derived rank table in the app is allowed with
  the §4.2 licence notice (for a derivative database) or the §4.3 notice (for a produced work),
  e.g. in About → Credits. Commercial use is expressly allowed.
- **But the contents keep their own rights** (§2.4 and Common Crawl §3). Word counts are facts
  (vocabulary-frequency-plan §1.2, inferred there); Okiri never ships FineWeb-2 text itself.
- **Wikipedia pages inside FineWeb-2 are CC BY-SA 4.0.** If a rank table is shipped (case B of
  the plan), build it **without** the jam.wikipedia hosts, or ship it under CC BY-SA 4.0 as a
  separate file, published DRM-free. Server-only ranking (case A) triggers nothing *(judgement,
  following the plan's inference)*.
- **Storybooks content** (CC BY 4.0): attribution only; no share-alike.
- **Okiri's own spoken corpus:** no third-party terms on the counts; the audio stays on
  YouTube and is not redistributed (`docs/languages/jam.md` §2) [V-doc].

**What would make the plan fully cleared:** the spoken corpus (20 h first) with its own counts;
the normalisation table reviewed (by the JLU if a partnership happens; otherwise by two AI
reviewers against attested captions); a lawyer's answer on the plan's §1.5 questions.

**Script used today** (kept in the scratchpad, not in the repo): reads the parquet with
`pyarrow`, removes hosts containing "bible", tokenises with `[a-zàèìòùáéíóúñ']+` on lowercased
text, counts with `collections.Counter`.

---

## §5 Open questions and owner decisions

1. **Index counts.** `docs/curriculum/README.md` (row "jam", 48/33/36/26/23/16 = 182) and
   `docs/languages/jam.md` ("182 concepts") now disagree with the map (188). This session may
   not edit them; the resolver or the index owner should update them.
2. **FE-21 exemption:** `historical-dialect-texts-recognition` is a recognition-only register
   concept (no grammar exemption needed); the three grammar recognition-only ids still need it.
3. **`strong-language-awareness` at C1:** learners meet the strongest Jamaican swear words in
   comedy and music from B1. Should an awareness card be shown at first exposure (feed-driven),
   or the concept be re-levelled to B1? Not changed here *(judgement: owner decision)*.
4. **Reading-aid fading (S3):** the JLU-line schedule in §3 is a proposal; owner to confirm.
5. **Senses to verify** (no native speaker available; second AI reviewer plus dictionary
   sources): food, tea, town, foot, bad (map judgement call 6); *an dem*; softening *nuh*; tag
   *no true*; *wan aneda* with or without *dem* in the mesolect.
6. **Obeah and folk belief** (`faith-and-folk-belief-vocab`): current legal status and how to
   present it; whether nine-night belongs here.
7. **Rhoticity and the *b*-glide:** not verified today (Wikipedia rate-limited); both tagged [I].
8. **Frequency source quality:** the FineWeb-2 list is written and English-mixed; it should
   order only the A1–A2 function words and the top content words until the spoken list exists.
9. **Whether *did* or *en* is the better everyday default** (map judgement call 1) cannot be
   settled by AI review; Patrick (1999) is the source to read if obtainable.
10. **Heritage path** (map judgement call 10): unchanged; still open.

---

## §6 Sources

- APiCS Online, Jamaican (language 8), Farquharson 2013; CLDF export
  https://github.com/cldf-datasets/apics — files fetched today:
  https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/parameters.csv ,
  .../codes.csv , .../values.csv , .../examples.csv [V, 9 Dec 2026]
- FineWeb-2 dataset card https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md
  and `jam_Latn` train file
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/resolve/main/data/jam_Latn/train/000_00000.parquet
  [V, V computed, 9 Dec 2026]
- Open Data Commons Attribution License v1.0 https://opendatacommons.org/licenses/by/1-0/ [V, 9 Dec 2026]
- Common Crawl terms of use https://commoncrawl.org/terms-of-use [V, 9 Dec 2026]
- Leipzig Corpora Collection API corpus list https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora
  (104 corpora, none Jamaican) [V]; download page https://wortschatz.uni-leipzig.de/en/download
  (anti-bot page, not read) [9 Dec 2026]
- GitHub search, UniversalDependencies organisation, "Jamaican"
  https://api.github.com/search/repositories?q=org:UniversalDependencies+Jamaican (0 results) [V, 9 Dec 2026]
- Storybooks Jamaica https://global-asp.github.io/storybooks-jamaica/ (fetched; licence text not
  found in the HTML) [9 Dec 2026]; licence [V-doc `docs/languages/jam.md` S14]
- Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography": [V-doc `docs/curriculum/jam.md`];
  re-read attempted today, HTTP 429
- Okiri documents: `docs/curriculum/jam.md`, `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/languages/jam.md`,
  `docs/content-sources/by-language/african-creole.md` §4, `docs/vocabulary-frequency-plan.md` §1
  [V-doc]
- Patrick, Peter L. *Urban Jamaican Creole: Variation in the Mesolect.* John Benjamins, 1999 [I]
- Cassidy, F. G., and R. B. Le Page. *Dictionary of Jamaican English.* CUP, 1967; 2nd ed. 1980 [I]
