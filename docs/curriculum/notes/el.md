# Greek (el): teaching notes and completeness check

**Status:** author draft, session 8 (languages B), 9 December 2026. AI only: no native speaker
has reviewed this file and none is promised; two independent AI reviewers stand in
(`reviews/el.md`, written by the resolver). Format: `notes/README.md` (interim format; to be
migrated to `docs/languages/STANDARD.md`, session 7). **Resolver pass (9 Dec 2026, session 8):**
Reviewer A and B findings applied as logged in `reviews/el.md`; mastery profiles added to §2.

**Variety taught** (from `curriculum/el.md`): Standard Modern Greek as spoken and written in
Greece today, Athenian standard pronunciation, **monotonic** spelling. Everyday spoken forms
recognised from A1; learned (news, official) forms for reading at B2 and writing at C1; regional
and Cypriot speech recognised, never marked wrong; polytonic spelling and Katharevousa
recognition only at C2 (both now flagged "recognition only" in the map rows).

**What was verified today (9 December 2026):**
- The map, after this session's revision, passes `validate.py`: 240 concepts, 220 counted for
  level-up [V computed: `python3 docs/curriculum/validate.py docs/curriculum/el.md`].
- FrequencyWords README and LICENSE read at the source; the 2018 `el_50k.txt` file downloaded
  and counted [V, URLs in §6].
- wordfreq README licence section read at the source; Greek listed among its languages [V].
- Simplemma LICENSE (MIT) and UD Greek-GUD README licence line read [V].
- Leipzig Corpora Collection: Greek news corpora download (e.g. `ell_news_2023_10K`) works and
  the archive was opened; **the licence page could not be read** (bot challenge on
  wortschatz.uni-leipzig.de; the archive carries no licence file) [V, see §4].
- kaikki.org Greek dictionary page responds (81,938 distinct word forms listed); the page shows
  no licence wording [V].
- Resolver pass, same day: FrequencyWords README licence lines re-read ("MIT License for code.
  CC-by-sa-4.0 for content.") [V]; the CGL A1 specification page opened: it lists situations,
  vocabulary, phonetics and sociolinguistic content, including giving one's age, and has no
  grammar inventory [V: https://www.greek-language.gr/certification/node/97.html]. The map still
  passes `validate.py` after the resolver's edits [V computed].

**Evidence tags.** [V] opened today (URL in §6); [V computed] computed today from a named file;
[V-doc] from another Okiri document (named); [I] my knowledge, unchecked. *(judgement)* marks a
placement or policy choice. **Every Greek form in this file is a label (morpheme, ending,
particle, function word or single citation form) and is [I] unless tagged otherwise.** There are
no example sentences, by rule (`can-do.md` §3). Descriptions of Greek grammar follow the
Holton–Mackridge–Philippaki-Warburton grammar and the Triantafyllidis grammar as I know them
[I]; no reference grammar was opened today.

---

## §1 Completeness check

Checked against `notes/README.md` §5. "Added" ids were added to the map in this session
(header note "Revision (9 Dec 2026, session 8)" in `curriculum/el.md`).

### Grammar (G)

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, existence, location | `eimai-and-echo`, `there-is-and-there-are`, `place-adverbs-and-motion` (added) | Greek has an overt copula; no zero copula outside headlines [I] |
| G2 | Nominal marking | `articles-and-gender`, `noun-endings-nominative`, `nominative-accusative`, `plural-forms`, `genitive-case`, `irregular-nouns`, `learned-forms-in-news`; added: `vocative-case` | Three genders, four cases (nominative, accusative, genitive, vocative), definite and indefinite articles. The vocative was missing |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-pro-drop`, `weak-object-pronouns`, `weak-possessive-pronouns`, `indirect-object-pronouns`, `demonstratives`, `possessive-dikos`, `indefinite-negative-pronouns`; added: `strong-pronoun-forms`, `reflexive-eaftos` | Strong versus weak (clitic) pronoun forms and the reflexive were missing |
| G4 | Verb agreement | `present-tense-conjugations`, `middle-verbs-frequent` | Person and number on every finite verb |
| G5 | Present | `present-tense-conjugations`, `middle-passive-present` | One present for simple and progressive |
| G6 | Past | `past-chunks`, `aorist-past`, `imperfect-past`, `passive-aorist-and-future`; added: `irregular-aorists` | The unpredictable perfective stems needed their own concept |
| G7 | Future | `future-tha-basic`, `perfective-future-and-na`, `passive-aorist-and-future` | θα with either stem |
| G8 | Aspect | `two-stems-aspect`, `imperfect-past`, `perfect-tenses`, `aspect-nuances`, `verb-stem-classes` | Aspect is the core of Greek verb learning |
| G9 | Negation | `negation-den`, `mi-negation`, `indefinite-negative-pronouns`, `paired-conjunctions` (added: ούτε…ούτε, ούτε καν) | Negative concord with δεν |
| G10 | Questions | `questions-and-question-words`, `question-intonation`; added: `tag-questions-and-echoes`, `mipos-and-fear-clauses` | Tags and tentative μήπως were missing |
| G11 | Imperatives, prohibitions, hortatives | `imperative-chunks`, `imperative-full`, `mi-negation`, `na-clauses-extended` (ας, να) | |
| G12 | Modality | `na-clauses-no-infinitive`, `epistemic-modality`, `hopes-plans-ambitions`; added: `impersonal-verbs`, `modal-past-and-conditional` | Invariable πρέπει and the should-have/could-have forms were missing |
| G13 | Comparison | `comparatives`; added: `equality-and-absolute-superlative` | Equality and absolute superlative were missing |
| G14 | Quantity | `numbers-gender-agreement`, `numbers-time`, `quantifiers`, `dates-and-ordinals`; added: `large-numbers-and-fractions` | Hundreds and thousands agree in gender |
| G15 | Space, motion | `prepositions-basic`, `directions-vocab`; added: `place-adverbs-and-motion` | Compound place expressions (adverb plus σε/από) were missing |
| G16 | Time | `time-expressions` (re-described: frequency adverbs added), `numbers-time`, `days-months-seasons`, `dates-and-ordinals`, `time-and-concession-clauses` | |
| G17 | Coordination | `conjunctions-basic`, `everyday-connectors`; added: `paired-conjunctions` | |
| G18 | Adverbial subordination | `basic-subordination`, `time-and-concession-clauses`, `connectors-with-na`, `na-clauses-extended` (purpose), `concessive-clauses`, `cause-and-consequence`; added: `result-clauses-oste` | Result clauses were missing |
| G19 | Relative clauses | `relative-pou`, `relative-o-opoios`, `correlatives` | |
| G20 | Complements, reported speech | `basic-subordination`, `reported-speech`; added: `complementiser-choice` | ότι / να / που / μήπως choice is a Greek-specific difficulty |
| G21 | Conditionals | `conditionals`, `conditionals-mixed` | |
| G22 | Voice and valency | `middle-verbs-frequent`, `middle-passive-present`, `passive-aorist-and-future`, `passive-in-news`, `participle-menos`; added: `causative-and-reciprocal` | Causatives are periphrastic (βάζω/κάνω/αφήνω να) |
| G23 | Mood | `na-clauses-no-infinitive`, `na-clauses-extended` (wishes, ας), `mi-negation`, `mipos-and-fear-clauses`, `epistemic-modality` | The να-clause is the subjunctive-like form. **Evidentials: N/A** as grammar; reportative λέει and φαίνεται are lexical, inside `epistemic-modality` [I] |
| G24 | Non-finite forms | `na-clauses-no-infinitive` (no infinitive), `gerund-ontas`, `participle-menos`, `learned-participles`, `verbal-adjectives`, `nominalisation`, `perfect-tenses` (the invariable form) | **Serial verbs: N/A** [I] |
| G25 | Information structure | `clitic-doubling-and-topics`, `colloquial-syntax`, `stylistic-word-order`, `contrastive-focus`; added: `word-order-and-focus` | Neutral VS order and focus fronting were missing below C1 |
| G26 | Word formation | `everyday-diminutives`, `learned-word-families`, `word-building`, `nominalisation`, `verbal-adjectives`; added: `expressive-suffixes-and-repetition` | Reduplication proper is N/A; repeated adverbs are covered by the added concept |
| G27 | Discourse particles | `short-reactions`, `discourse-particles`, `spoken-fillers`, `everyday-spoken-forms` | |
| G28 | Ellipsis, cohesion | `colloquial-syntax`, `written-cohesion`, `relative-o-opoios` | |
| G29 | Honorific morphology | `esy-vs-eseis` (polite plural verb agreement), `polite-requests`, `address-and-name-days`, `vocative-case` | Not grammaticalised beyond the plural of politeness [I] |
| G30 | Literary, archaic grammar | `learned-forms-in-news`, `fixed-learned-phrases`, `katharevousa-texts`, `polytonic-and-older-orthography`, `learned-syntax-in-writing` | Recognition at C2 |

### Pronunciation (P), vocabulary (V), register (R), script (S)

| # | Item | Covered by | Notes |
|---|---|---|---|
| P1 | Segments, hard contrasts | `five-vowels`, `fricatives`, `voiced-stops-from-digraphs`, `palatals-and-consonantal-i`, `tapped-r`, `consonant-clusters` | |
| P2 | Stress | `stress-and-accent`, `stress-shift-in-inflection`, `weak-possessive-pronouns` (enclitic second accent) | Free, written, mobile stress; no length, no tone |
| P3 | Connected speech | `nasal-sandhi-and-linking`, `fast-speech-elision`; added: `s-voicing-and-double-letters` | |
| P4 | Intonation | `question-intonation`, `intonation-patterns`, `contrastive-focus`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping | the 14 `script-` concepts, `alphabet-and-spelling-aloud` | |
| P6 | Regional accents | `regional-pronunciation-recognition`, `regional-accents`, `cypriot-greek-awareness` | |
| V1 | Shared ids | all 103 shared ids of `can-do.md` §2 are in the map [V computed: every shared id found in the implementation list] | none left out |
| V2 | Lemma targets | map §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+ | planning numbers; §4 below |
| V3 | Word formation, collocation | `learned-word-families`, `word-building`, `verb-noun-collocations`, `everyday-diminutives`, `expressive-suffixes-and-repetition` (added) | |
| V4 | Culture-bound vocabulary | `family-vocab` (godparents), `address-and-name-days`; added: `festivals-and-orthodox-calendar-vocab` | The Orthodox calendar and its wishes were missing |
| R1 | Address, politeness | `esy-vs-eseis`, `greetings-politeness`, `polite-requests`, `address-and-name-days`, `vocative-case` | |
| R2 | Spoken vs written, online | `spoken-vs-written-greek`, `informal-messages`, `greeklish-recognition`, `online-tone-and-register` | |
| R3 | Varieties, code-switching | `diglossia-awareness`, `cypriot-greek-awareness`, `regional-pronunciation-recognition`, `social-meaning-of-variation`, `slang-and-youth-lexicon` (English mixing, now in the map row) | |
| R4 | Strong language | `strong-language-awareness` (C1); added: `swearing-recognition-basics` (B1, recognition only) | The most frequent swear filler is in the subtitle top 1,500 forms [V computed: rank 1,500 in `el_50k.txt`], so recognition cannot wait for C1 |
| S1 | Script track | 14 `script-` concepts (A1) | Filed as grammar (see §5) |
| S2 | Typing and input | `script-typing-greek`, `greeklish-recognition` | |
| S3 | Reading aids and fading | **N/A as a concept:** reading aids are engine behaviour (`non-latin-foundation.md` §4 [V-doc]), faded by the script concepts' mastery; the fade rules are in the map's script-track table (romanisation fades, accents never fade, spelling hints fade per ending) | |

### Greek-specific needs beyond the checklist

| Need | Concept ids |
|---|---|
| No infinitive; the να-clause | `na-clauses-no-infinitive`, `na-clauses-extended`, `connectors-with-na`, `complementiser-choice` |
| Two stems per verb (aspect) | `two-stems-aspect`, `verb-stem-classes`, `irregular-aorists`, `aspect-nuances` |
| Clitic pronouns and doubling | `weak-object-pronouns`, `indirect-object-pronouns`, `clitic-doubling-and-topics`, `strong-pronoun-forms` |
| Middle-passive voice and deponents | `middle-verbs-frequent`, `middle-passive-present`, `passive-aorist-and-future` |
| Historical spelling of i, o, e | `script-i-and-o-spellings` |
| Mobile stress | `stress-and-accent`, `stress-shift-in-inflection` |
| Learned/popular layers (diglossia legacy) | `learned-forms-in-news`, `learned-prepositions`, `fixed-learned-phrases`, `diglossia-awareness`, `katharevousa-texts` |
| Liking construction | `m-aresei-construction` |
| Greeklish | `greeklish-recognition`, `script-typing-greek` |
| Name days and the church year | `address-and-name-days`, `festivals-and-orthodox-calendar-vocab` |
| Cypriot variety | `cypriot-greek-awareness`, `regional-accents` |

**Not applicable to Greek** [I]: classifiers, lexical tone, noun classes beyond gender, serial
verbs, grammatical evidentials, honorific verb morphology, ideophone classes (interjections such
as the surprise and annoyance sounds sit in `short-reactions`), morphological reduplication.

---

## §2 Grammar and usage notes, per concept

240 blocks, one per concept id, by level then category in map order. "Mastery" follows the
shared model: recognition, recall and one productive use, except where a block says
recognition only.

### Mastery profiles (added by the resolver, 9 Dec 2026)

Every block ends with "Mastery: profile X". The profile says what counts as mastery evidence on
each path. All profiles sit on the shared rule (`MasteryRule.swift`): the engine's estimate at the
earn line (about 85%), correct answers on **at least two different days**, only graded answers
count (watching never does). Item kinds map to evidence as the engine maps them
(`Tuning.swift`): multiple choice, true/false, match and probe give recognition; arrange gives
recall; a typed fill-in or translation gives recall and a productive use; speaking items give no
proof today [V-doc]. A threshold written in a block ("mastery = …") is the lesson threshold for
that concept and replaces the profile's default count, not its item kinds.

| Profile | Applies to | Lesson evidence | Feed evidence |
|---|---|---|---|
| **G** grammar | grammar concepts not flagged recognition only (86) | ≥ 10 graded items: choose-the-form and match (recognition), arrange or fill-in (recall), and at least one typed fill-in or translation, or a correct use in a Talk/Text scene (productive use); estimate at the earn line, two days | Quick-check taps record recognition; a typed quick check records recall and productive use; tap-to-learn alone records nothing |
| **S** script | the 12 productive A1 `script-` grammar concepts | Hear-and-pick the letter or pair (recognition); hear and type the letter, or type a known word (recall and productive use); ≥ 85% over 12 items, two days. Tracing is practice, not evidence. These concepts form the el reading gate (`non-latin-foundation.md` §2.4) | Letter cards with a hear-and-pick tap record recognition; a type-the-letter quick check records recall |
| **V** vocabulary | vocabulary concepts (45) | ≥ 12 graded items spread over the concept's list: pick the meaning or picture (recognition), type or arrange the word with its article and accent where the block asks (recall); two days | Tap-to-learn quiz cards (recognition) and type-the-word quick checks (recall). Lemmas of the level's frequency band outside the topic concepts are proved through the vocabulary model, §4.5 |
| **P** pronunciation | pronunciation concepts (20); excluded from level-up (D8) | Which-did-you-hear minimal pairs and question/statement judgements (recognition); dictation or choose-the-spelling from audio (recall). Speaking is feedback only until a phoneme or prosody scorer exists (§3) | Hear-and-pick cards (recognition) |
| **F** phrasing and register, A1–B1 | phrasing and register concepts at A1–B1 not flagged recognition only (32) | Pick the right frame for the situation or the right reaction in a clip (recognition); complete or arrange the frame, or a typed reply in a chat scene (recall); register fit judged in scenes; two days | Pick-the-reaction and pick-the-frame taps (recognition); a quick typed reply card (recall) |
| **O** open production, B2–C2 | phrasing and register concepts at B2–C2 not flagged recognition only (36) | Frames proved as in F. The open task named in the block (essay, discussion, mediation, persuasion, post) is **lesson-only** and AI-graded on four criteria, each 0–4: task achievement; coherence and connectors; range and accuracy of the concept's frames; register fit. Pass = total ≥ 11 of 16 with no criterion below 2, on two tasks on different days | Recognition only (spot the frame, judge the register). The feed is not expected to prove production at B2+ |
| **R** recognition only | the 9 concepts flagged "recognition only" in the map | ≥ 85% over ≥ 10 recognition or comprehension items (classify, pick, answer questions on a clip or text), two days; no recall, no production | Comprehension taps on clips count |

The engine applies **R** only once the id is on the recognition-only list (`ConceptTaxonomy`
flag via the index in `curriculum/README.md`); until the index owner adds the new ids, the
engine would ask recall of them (open item, `reviews/el.md`).

### A1

#### `script-greek-overview` · A1 · grammar
- **Form:** 24 letters, upper and lower case, left to right; the final sigma form; one accent mark.
- **Meaning and use:** sets expectations: decoding is regular, spelling is historical.
- **Typical errors:** en, fr learners with maths Greek bring wrong letter names and sounds; zh-Hans learners expect a character-to-word mapping.
- **Teach and test:** one feed card, sound first. Items: hear a sound and pick its letter (recognition); hear a sound and type the letter (recall and productive use, a typed answer). Mastery: profile S (≥ 85% over 12 items, on two days).

#### `script-letters-familiar` · A1 · grammar
- **Form:** α, ε, ι, ο, τ, κ, μ (with capitals): shapes and sounds close to Latin.
- **Meaning and use:** four of the five most frequent letters [V-doc: map, FW letter counts]; gives early reading wins.
- **Typical errors:** reading ο and ω differently; reading ε as a long vowel (en).
- **Teach and test:** letter cards, hear-and-pick, read a known loanword; mastery = two correct recognition items per letter and reading 5 words with them. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `script-letters-false-friends` · A1 · grammar
- **Form:** ν (n), ρ (r), η and υ (i), χ (kh), β (v), ω (o) and their capitals.
- **Meaning and use:** the most important group; all frequent and all misread.
- **Typical errors:** ν read v, ρ read p, η read n or long e, β read b; all six native languages.
- **Teach and test:** `confusable` cards (ν/υ, ρ/p-shape), timed hear-and-pick, tracing; mastery = 90% over 20 mixed items on two days. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `script-letters-new-shapes` · A1 · grammar
- **Form:** σ, π, λ, γ, δ, θ, φ, ξ, ψ, ζ and capitals Σ, Π, Λ, Γ, Δ, Θ, Φ, Ξ, Ψ.
- **Meaning and use:** γ, δ, θ have no single Latin letter; ξ and ψ write two sounds.
- **Typical errors:** δ read d, θ read t (most); γ read g; ξ/ζ confused in handwriting.
- **Teach and test:** frequency order; tracing for every lower-case shape; read-aloud of known words with tap-to-hear check. Mastery: profile S.

#### `script-final-sigma` · A1 · grammar
- **Form:** σ inside a word, ς at the end of a word.
- **Meaning and use:** pure spelling rule; capital Σ has one form.
- **Typical errors:** ς typed inside words when copying; σ at the end on keyboards without the key.
- **Teach and test:** typing and choose-the-form items; graded only in spelling tasks (normalised away elsewhere, brief §E.3 [V-doc]). Mastery: profile S.

#### `script-vowel-digraphs` · A1 · grammar
- **Form:** αι (e), ει and οι (i), ου (u); αυ and ευ (av/ev before voiced sounds and vowels, af/ef before voiceless).
- **Meaning and use:** decoding rule needed for half the words of a clip.
- **Typical errors:** αι read as a diphthong (en, fr, pt-BR); ευ read as one vowel (fr).
- **Teach and test:** reveal card on a real word; read-aloud items; mastery = correct reading of 10 words containing each pair. Mastery: profile S (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `script-i-and-o-spellings` · A1 · grammar
- **Form:** i = ι, η, υ, ει, οι; o = ο, ω; e = ε, αι.
- **Meaning and use:** reading is easy, spelling grows with each ending (feminine -η, verb -ει, plural -οι).
- **Typical errors:** everyone; it is the long-term spelling error source for natives too.
- **Teach and test:** spelling-choice tiles linked to the ending's own concept; never failed in chat tasks. **A1 slice (what this concept proves):** the spellings in the endings taught at A1 only (-ω, -ος, -η, -ει, -οι, and ο/ω in them). Items: pick the spelling (recognition), type the ending of a known word (recall and productive use). Mastery: ≥ 85% over 20 spelling items on two days. Later endings are proved inside their own concepts, not here. Mastery: profile S.

#### `script-consonant-digraphs` · A1 · grammar
- **Form:** μπ (b/mb), ντ (d/nd), γκ and γγ (g/ng), τσ (ts), τζ (dz); γχ (ŋx) and γξ (ŋks) for recognition.
- **Meaning and use:** Greek writes b, d, g with letter pairs; nasal before the stop varies by speaker and word position.
- **Typical errors:** reading μπ as m+p (all); writing b with β (en, es); missing that γ before κ, γ, χ, ξ is [ŋ] (all).
- **Teach and test:** reveal card; loanwords and names as reading items; both nasal and plain readings accepted; γχ and γξ (ŋx, ŋks, the έλεγχος type) for recognition only. Mastery: profile S.

#### `script-accent-mark` · A1 · grammar
- **Form:** the tonos on the stressed vowel of every word of two or more syllables; on the second letter of a vowel pair; before the letter on an initial capital (the Ά, Έ, Ό labels); dropped only in all-capital words; carried by a few monosyllables (ή, the interrogatives πού and πώς) and by an enclitic when it would otherwise be ambiguous.
- **Meaning and use:** shows stress and separates otherwise identical words (the πού/που type, as labels).
- **Typical errors:** placing it on the first letter of a pair; omitting it when typing (all).
- **Teach and test:** tap-the-stressed-syllable, typing; required in spelling tasks, noted in chat (map policy). Mastery: profile S.

#### `script-diaeresis` · A1 · grammar
- **Form:** ϊ, ϋ, with or without the accent (ΐ, ΰ).
- **Meaning and use:** splits a vowel pair into two vowels.
- **Typical errors:** ignoring it and reading the pair as a digraph.
- **Teach and test:** contrast cards of a split and an unsplit pair (labels only); recognition then typing. Mastery: profile S.

#### `script-capitals-and-punctuation` · A1 · grammar
- **Form:** ; as the question mark, · (ano teleia), « » quotes; capitals for days, months and nationality nouns (the Έλληνας type); lower case for seasons, nationality adjectives and language names (the ελληνικός, ελληνικά type).
- **Meaning and use:** reading captions and signs; all-caps signage has no accents.
- **Typical errors:** reading ; as a semicolon; adding accents to all-capital words; en: capitalising nationality adjectives, language names and seasons.
- **Teach and test:** spot-the-question items on captions; recognition only for all-caps accent rule. Mastery: profile S.

#### `script-typing-greek` · A1 · grammar
- **Form:** Greek keyboard layout, dead key for accent and diaeresis, the ς key.
- **Meaning and use:** the production skill from week one; Greeklish only as a bridge.
- **Typical errors:** typing Latin homoglyphs (o, v, p) inside Greek words.
- **Teach and test:** typed answers; homoglyphs normalised with a note (brief §E.3 [V-doc]). Mastery: profile S.

#### `script-handwritten-forms` · A1 · grammar
- **Form:** handwritten ν/υ, ζ/ξ, ρ, θ variants on menus, cards and signs.
- **Meaning and use:** real-world reading; **recognition only**.
- **Typical errors:** ν and υ swapped; ζ and ξ swapped.
- **Teach and test:** image recognition items; excluded from the script gate (README recognition-only list [V-doc]). Mastery: profile R.

#### `articles-and-gender` · A1 · grammar
- **Form:** ο, η, το; οι, τα; ένας, μία/μια, ένα.
- **Meaning and use:** every noun learnt with its article; article also used with names and generic statements.
- **Typical errors:** zh-Hans, hi: dropping articles; es, fr, pt-BR: missing neuter; all: article dropped before names.
- **Teach and test:** noun-plus-article chunks; gender sort; mastery = correct article on 20 new nouns. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `noun-endings-nominative` · A1 · grammar
- **Form:** masculine -ος, -ας, -ης, and the oxytones -ές, -ούς (plurals -έδες, -ούδες: the καφές, παππούς type); feminine -α, -η, and -ού; neuter -ο, -ι, -μα.
- **Meaning and use:** endings predict gender for most nouns.
- **Typical errors:** treating -ος as always masculine (feminine -ος nouns exist, B1).
- **Teach and test:** predict-the-article items; exceptions flagged, not drilled. Mastery: profile G.

#### `nominative-accusative` · A1 · grammar
- **Form:** article τον, την, το; masculine nouns lose final -ς (-ος → -ο, -ας → -α, -ης → -η).
- **Meaning and use:** objects and after prepositions.
- **Typical errors:** en, zh-Hans, es: no case; leaving the nominative after σε.
- **Teach and test:** ending tiles; object versus subject contrast; mastery = 85% on mixed items. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `plural-forms` · A1 · grammar
- **Form:** masculine -οι, -ες; feminine -ες; neuter -α, -ια, -ματα.
- **Meaning and use:** nominative and accusative plurals.
- **Typical errors:** -ες/-οι confusion in masculine; neuter -ματα forgotten.
- **Teach and test:** pairs singular-plural; listening for plural in clips. Mastery: profile G.

#### `personal-pronouns-and-pro-drop` · A1 · grammar
- **Form:** εγώ, εσύ, αυτός/αυτή/αυτό, εμείς, εσείς, αυτοί/αυτές/αυτά.
- **Meaning and use:** subject pronouns only for emphasis or contrast.
- **Typical errors:** en, fr, zh-Hans: overusing subject pronouns (sounds emphatic).
- **Teach and test:** person from the verb ending; "drop the pronoun" rewrite items. Mastery: profile G.

#### `present-tense-conjugations` · A1 · grammar
- **Form:** -ω, -εις, -ει, -ουμε, -ετε, -ουν; stressed types -άω/-ώ and -ώ/-είς; the small vowel-stem class (λέω, τρώω, ακούω as labels: -ς, -ει, -με, -τε, -νε) and πάω.
- **Meaning and use:** one present for simple and progressive; λέω and πάω are among the most frequent verbs in subtitles and are met in week one.
- **Typical errors:** en: searching for a progressive form; all: mixing the two stressed types; regularising λέω/πάω to the -εις pattern.
- **Teach and test:** person tiles; productive use with 15 frequent verbs, λέω, πάω and τρώω among them. Mastery: profile G.

#### `eimai-and-echo` · A1 · grammar
- **Form:** είμαι, είσαι, είναι, είμαστε, είστε/είσαστε, είναι; έχω paradigm.
- **Meaning and use:** being (with nominative); age = είμαι + number + years in the genitive (χρονών, ετών as labels), never έχω; having; pain and illness with έχω.
- **Typical errors:** es, fr, pt-BR: age with έχω (the tengo / j'ai / tenho transfer), a top A1 error; all: accusative after είμαι.
- **Teach and test:** chunk-first; introduction tasks; FW top-55 forms [V-doc: map]. Mastery: profile G.

#### `middle-verbs-frequent` · A1 · grammar
- **Form:** -ομαι, -άμαι, -ιέμαι endings in a few verbs (come, sit, remember, be called, think, be glad).
- **Meaning and use:** learnt as forms before the system (A2).
- **Typical errors:** making active forms of deponents.
- **Teach and test:** chunks only; recognition plus 1st and 2nd person production. Mastery: profile G.

#### `negation-den` · A1 · grammar
- **Form:** δεν (δε) before the verb and its clitics; όχι.
- **Meaning and use:** sentence negation; όχι as "no" and for non-verbal negation.
- **Typical errors:** όχι before verbs (en, fr); δεν after the clitic.
- **Teach and test:** negate-it items; word-order tiles; listening for δε in fast speech. Mastery: profile G.

#### `questions-and-question-words` · A1 · grammar
- **Form:** τι, ποιος (agreeing), πού, πότε, πώς, γιατί, πόσο/πόσος.
- **Meaning and use:** yes/no questions keep statement order; question words go first.
- **Typical errors:** zh-Hans: question word left in place; πού/που and πώς/πως accent mix-ups.
- **Teach and test:** question-word choice from an answer; the accent distinction as spelling items. Mastery: profile G.

#### `na-clauses-no-infinitive` · A1 · grammar
- **Form:** θέλω / μπορώ / πρέπει / μου αρέσει + να + person-marked verb (imperfective at A1).
- **Meaning and use:** where other languages use an infinitive.
- **Typical errors:** all: second verb left in 1st singular or dictionary form; en: "to" → να then base form.
- **Teach and test:** person agreement in both verbs; mastery = 10 correct να-pairs with different persons. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `future-tha-basic` · A1 · grammar
- **Form:** θα + present; a few perfective chunks.
- **Meaning and use:** future and intention at A1.
- **Typical errors:** θα with the past; conjugating θα.
- **Teach and test:** plans tasks; perfective forms as chunks only. Mastery: profile G.

#### `adjective-agreement` · A1 · grammar
- **Form:** -ος, -η/-α, -ο and their case and plural forms.
- **Meaning and use:** adjective agrees with its noun; article repeated in some emphatic orders.
- **Typical errors:** zh-Hans, hi, en: no agreement; es, fr: no neuter.
- **Teach and test:** match-ending items; describe-a-picture production. Mastery: profile G.

#### `weak-possessive-pronouns` · A1 · grammar
- **Form:** μου, σου, του, της, μας, σας, τους after noun phrase; second accent on proparoxytone nouns.
- **Meaning and use:** everyday possession with the definite article.
- **Typical errors:** placing before the noun (en, es, fr); missing the article.
- **Teach and test:** reorder tiles; listening; the added accent as a spelling note. Mastery: profile G.

#### `weak-object-pronouns` · A1 · grammar
- **Form:** με, σε, τον, την, το, μας, σας, τους, τις, τα before the verb.
- **Meaning and use:** among the most frequent words in speech [V-doc: map FW note].
- **Typical errors:** en, zh-Hans, hi: placing after the verb; confusing with articles.
- **Teach and test:** placement after δεν and θα; replace-the-noun items. Mastery: profile G.

#### `prepositions-basic` · A1 · grammar
- **Form:** σε (σε + article → στο, στη, στον), από, με, για; all with accusative.
- **Meaning and use:** location, direction, origin, means, purpose.
- **Typical errors:** separating σε + article; nominative after the preposition.
- **Teach and test:** fill-the-contraction; picture-location items. Mastery: profile G.

#### `past-chunks` · A1 · grammar
- **Form:** ήμουν, είχα and a handful of frequent perfective pasts as chunks.
- **Meaning and use:** posting what one did (`cando.a1.online`) before aspect (A2).
- **Typical errors:** applying present endings to the past.
- **Teach and test:** chunk recognition; one productive post; no rule teaching yet. Mastery: profile G.

#### `there-is-and-there-are` · A1 · grammar
- **Form:** υπάρχει, υπάρχουν; έχει (everyday).
- **Meaning and use:** existence; έχει is the spoken default for availability and weather.
- **Typical errors:** using είναι for existence (es "hay", fr "il y a" transfer partly helps).
- **Teach and test:** picture description; choose υπάρχει/έχει by register. Mastery: profile G.

#### `conjunctions-basic` · A1 · grammar
- **Form:** και, αλλά, ή, γιατί, επειδή.
- **Meaning and use:** join words and give reasons.
- **Typical errors:** γιατί (why/because) confusion in reading.
- **Teach and test:** combine-two-facts items; listening. Mastery: profile G.

#### `numbers-gender-agreement` · A1 · grammar
- **Form:** ένας/μία/ένα; τρεις/τρία; τέσσερις/τέσσερα; the compounds ending in them from 13 up change too (not 11, έντεκα); others invariable.
- **Meaning and use:** counting nouns, prices, ages.
- **Typical errors:** neuter forms for every noun.
- **Teach and test:** number plus noun items; listening to prices. Mastery: profile G.

#### `imperative-chunks` · A1 · grammar
- **Form:** frequent singular and plural commands as fixed units (come, tell, wait, give, look).
- **Meaning and use:** classroom, phone, shop and directions.
- **Typical errors:** using the present as an imperative too often (fine in some cases).
- **Teach and test:** respond-to-command listening; chunk production. Mastery: profile G.

#### `demonstratives` · A1 · grammar
- **Form:** αυτός/-ή/-ό, εκείνος/-η/-ο with the article before the noun.
- **Meaning and use:** pointing; the article is obligatory with the noun.
- **Typical errors:** dropping the article (all).
- **Teach and test:** picture near/far; article-insertion items. Mastery: profile G.

#### `m-aresei-construction` · A1 · grammar
- **Form:** μου/σου… αρέσει (one thing) / αρέσουν (several).
- **Meaning and use:** liked thing is the subject; person in genitive clitic.
- **Typical errors:** en, zh-Hans, hi: "I like" order with a nominative; es, fr gustar/plaire help.
- **Teach and test:** singular/plural verb choice; personal likes production. Mastery: profile G.

#### `vocative-case` · A1 · grammar
- **Form:** masculine -ος → -ε (or -ο in many first names), -ας → -α, -ης → -η; others = nominative; no article.
- **Meaning and use:** calling and addressing people by name, title or kin term; heard in every conversation clip.
- **Typical errors:** using the nominative with -ς when calling someone (all); adding the article.
- **Teach and test:** call-the-person items with names; recognition in clips; mastery = 10 correct vocatives of different types. Added this session *(judgement: A1 because address cannot wait)*. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `place-adverbs-and-motion` · A1 · grammar
- **Form:** μέσα, πάνω, κάτω, πίσω, δίπλα, μπροστά, κοντά, απέναντι + σε or από; πάω/πηγαίνω, έρχομαι, φεύγω, γυρίζω.
- **Meaning and use:** where things are and coming and going; σε for "to", από for "from".
- **Typical errors:** wrong linker (σε vs από) after the adverb; en: "go to" with για.
- **Teach and test:** picture-location and route items; mastery = 8 correct place phrases. Added this session. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `script-loanwords-and-names` · A1 · vocabulary
- **Scope:** international words, place names, brands, menu items, including words of Greek origin.
- **Size and band:** ~150 items, chosen for decodability, not frequency.
- **Each entry carries:** article and gender, accent position, romanisation (fading), source language.
- **Teach and test:** "read this" step of every letter card; mastery = reading 20 new loanwords aloud with tap check. Mastery: profile V (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** people, things, daily life; core of the A1 band.
- **Size and band:** ~400 lemmas from frequency ranks 1–1,000 (§4), function words pinned first.
- **Each entry carries:** article (gender), accent, plural type, for verbs the conjugation type; second stem added at A2.
- **Teach and test:** feed-tap exposure, then recall in spaced review; mastery per lemma by the shared vocabulary rule. Mastery: profile V.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–100, prices in euros and cents, phone numbers, clock and 24-hour time.
- **Size and band:** ~60 items; all in the top 2,000 forms [I].
- **Each entry carries:** gender-varying forms flagged (1, 3, 4), accent.
- **Teach and test:** listening dictation of prices and times; production in transaction tasks. Mastery: profile V.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings, grandparents, children, godparents, in-laws basics.
- **Size and band:** ~30 lemmas, ranks mostly < 3,000.
- **Each entry carries:** article, gender pair (masculine/feminine), vocative where it differs.
- **Teach and test:** family tree items; introducing family production. Mastery: profile V.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** foods, drinks, meals, coffee orders, bakery items.
- **Size and band:** ~80 lemmas; includes diminutive forms heard in cafés (linked to `everyday-diminutives`).
- **Each entry carries:** article, countable/mass, plural.
- **Teach and test:** menu reading; ordering role-play (`everyday-transactions`). Mastery: profile V.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, balcony, household objects.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** article, plural.
- **Teach and test:** picture labelling; describe-your-home. Mastery: profile V.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours; agreeing adjectives and invariable loan colours.
- **Size and band:** ~15 lemmas.
- **Each entry carries:** agreement type (agreeing vs invariable).
- **Teach and test:** agreement items with nouns of three genders. Mastery: profile V.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; pain with the genitive clitic and πονάω.
- **Size and band:** ~35 lemmas.
- **Each entry carries:** article, plural, irregular plurals flagged.
- **Teach and test:** pharmacy role-play; picture labels. Mastery: profile V.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday clothes, sizes, shoes.
- **Size and band:** ~35 lemmas.
- **Each entry carries:** article, plural; loanwords' gender.
- **Teach and test:** shopping tasks; describe an outfit. Mastery: profile V.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** weather nouns, impersonal weather verbs, κάνει with weather nouns (κρύο, ζέστη, καιρός as labels), έχει for sun and wind.
- **Size and band:** ~25 items.
- **Each entry carries:** impersonal or personal use.
- **Teach and test:** forecast listening; short weather post. Mastery: profile V.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops, kiosk, square, port, services as on signs.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** article, σε + article contraction form.
- **Teach and test:** sign reading (all caps without accents); "where is" tasks. Mastery: profile V.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, near, opposite, inside commands.
- **Size and band:** ~25 items.
- **Each entry carries:** whether σε or από follows (linked to `place-adverbs-and-motion`).
- **Teach and test:** map listening tasks; giving directions. Mastery: profile V.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** job titles; common-gender nouns taking ο/η, and paired forms.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** gender behaviour (common gender vs pair), plural.
- **Teach and test:** introductions; article choice for a woman in a common-gender job. Mastery: profile V.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days and months (capitalised) and seasons (lower case, the άνοιξη, καλοκαίρι type); with article in dates. The spelling grader must not require a capital on season words.
- **Size and band:** ~25 items.
- **Each entry carries:** article, genitive month form (A2 dates).
- **Teach and test:** calendar items; listening for days in clips. Mastery: profile V.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent adjectives.
- **Size and band:** ~80 lemmas from ranks < 2,000.
- **Each entry carries:** ending type (-ος/-η/-ο vs -ος/-α/-ο), comparative if irregular.
- **Teach and test:** agreement in describe tasks; opposites. Mastery: profile V.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs.
- **Size and band:** ~100 lemmas from ranks < 1,500.
- **Each entry carries:** conjugation type, accent, middle or active; perfective stem added at A2.
- **Teach and test:** person-ending production; frequency-first order. Mastery: profile V.

#### `five-vowels` · A1 · pronunciation
- **Contrast:** five full vowels, no length, no reduction.
- **Hard for:** en, pt-BR (reduction), fr (nasal and front-rounded habits), hi (length).
- **Scoring:** transcript-only today; vowel quality later with phoneme scoring.
- **Minimal-pair families:** vowel-only pairs within frequent words (by label: ο/α endings, ε/ι endings). Mastery: profile P.

#### `stress-and-accent` · A1 · pronunciation
- **Contrast:** stress on one of the last three syllables, shown in writing, can distinguish words.
- **Hard for:** fr (phrase-final stress), zh-Hans (tone habits), es (fine).
- **Scoring:** stress position is scorable reliably (map §4); feedback per word.
- **Minimal-pair families:** stress-only pairs (penultimate vs final). Mastery: profile P.

#### `fricatives` · A1 · pronunciation
- **Contrast:** θ, δ, γ, χ, plus f, v, s, z.
- **Hard for:** fr, pt-BR, zh-Hans (θ, δ); en (γ, χ); es positive.
- **Scoring:** θ vs t/s and δ vs d/z scorable (map §4).
- **Minimal-pair families:** δ/d, θ/t, γ/g by label. Mastery: profile P.

#### `voiced-stops-from-digraphs` · A1 · pronunciation
- **Contrast:** b, d, g from μπ, ντ, γκ; optional nasal inside words.
- **Hard for:** readers who pronounce the nasal and the stop fully (all).
- **Scoring:** both variants accepted.
- **Minimal-pair families:** none needed; reading-based. Mastery: profile P.

#### `palatals-and-consonantal-i` · A1 · pronunciation
- **Contrast:** κ, γ, χ, λ, ν palatalised before front vowels; unstressed ι + vowel as a glide.
- **Hard for:** all; en reads ι + vowel as two syllables.
- **Scoring:** with care; feedback only at first.
- **Minimal-pair families:** syllable-count pairs (glide vs full vowel) by label. Mastery: profile P.

#### `tapped-r` · A1 · pronunciation
- **Contrast:** tap/trill r.
- **Hard for:** en (approximant r), fr (uvular r); pt-BR: intervocalic tap positive, initial and strong r uvular; es, hi positive.
- **Scoring:** feedback only; not a fail.
- **Minimal-pair families:** r/l by label. Mastery: profile P.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names; Latin letters said the Greek way in emails and brands.
- **Hard for:** maths-Greek learners (wrong names).
- **Scoring:** transcript match of letter names.
- **Teach and test:** spell-your-name task; email dictation listening. Mastery: profile P.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** yes/no question vs statement with identical words: low pitch on the word being questioned, then a rise and fall at the end, with the peak on the last stressed syllable (L* H-L% [I: Arvaniti]); copying only the final rise-fall with a high focus sounds like a statement or exclamation.
- **Hard for:** zh-Hans (tone), en (plain rise).
- **Scoring:** feedback only; recognition items scored (question or statement?).
- **Minimal-pair families:** the same word string as statement and question (audio only, no text). Mastery: profile P.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, class, app chat.
- **Frame by label:** name with με λένε / λέγομαι; origin with είμαι από; age with είμαι + χρονών (never έχω); job; languages.
- **Register boundary:** εσύ among peers, εσείς with older strangers.
- **Teach and test:** role-play and a written profile; mastery = a five-part introduction plus asking back. Mastery: profile F (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** talking about food, music, places.
- **Frame by label:** μου αρέσει / αρέσουν, δεν μου αρέσει, αγαπώ for people.
- **Register boundary:** neutral.
- **Teach and test:** opinion on 5 items; plural agreement checked. Mastery: profile F.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** bakery, kiosk, café, shop.
- **Frame by label:** θα ήθελα / θέλω + noun, πόσο κάνει, ένα + diminutive, παρακαλώ, ευχαριστώ.
- **Register boundary:** polite plural to staff is common but not obligatory with young staff *(judgement)*.
- **Teach and test:** role-play with numbers; mastery = complete purchase with price check. Mastery: profile F (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, form fields.
- **Frame by label:** past chunks, μου άρεσε, hashtags, form labels (όνομα, επώνυμο).
- **Register boundary:** informal; accents may be omitted online by natives (accepted with a note).
- **Teach and test:** write a 2-line post; fill a form. Mastery: profile F.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, time, price or place.
- **Frame by label:** λέει + ότι (chunk), στις + time, στο + place.
- **Register boundary:** neutral.
- **Teach and test:** listen-then-tell mediation items. Mastery: profile F.

#### `short-reactions` · A1 · phrasing
- **Situation:** backchannel in every conversation.
- **Frame by label:** ναι, όχι, εντάξει, έλα, ωραία, ε, αλήθεια, μάλιστα; nonverbal: the upward head tilt or raised eyebrows, often with a tongue click, for no (en, es, hi learners read it as a nod), and the side-to-side head shake, which can mean "what?" rather than no [I].
- **Register boundary:** μάλιστα is polite/formal; έλα informal.
- **Teach and test:** pick-the-reaction in clips, including the gestures (recognition from clips); FW top-90 [V-doc: map]. Mastery: profile F.

#### `greetings-politeness` · A1 · register
- **Situation:** hello, goodbye, time-of-day greetings, thanks, apologies.
- **Frame by label:** γεια σου / γεια σας, καλημέρα, καλησπέρα, καληνύχτα, ευχαριστώ, συγγνώμη, παρακαλώ.
- **Register boundary:** σου vs σας follows `esy-vs-eseis`.
- **Teach and test:** situation-to-greeting matching; production by time of day. Mastery: profile F.

#### `esy-vs-eseis` · A1 · register
- **Situation:** addressing one person politely with the plural.
- **Frame by label:** εσείς and 2nd plural verb; adjectives stay singular and agree with the person's gender *(the polite-plural agreement trap)*.
- **Register boundary:** strangers, older people, work; εσύ for peers, family, most young people.
- **Teach and test:** choose the form for a pictured situation; hi (aap), fr (vous) positive transfer; pt-BR você trap. Mastery: profile F.

#### `everyday-spoken-forms` · A1 · register
- **Situation:** first clips.
- **Frame by label:** ρε, βρε, έλα, μωρέ, contracted forms.
- **Register boundary:** ρε/βρε among friends only; **recognition only** (map row flagged); use is taught and proved from B1 in `discourse-particles`.
- **Teach and test:** recognition taps with a social-limit note; no production items. Mastery: profile R.

### A2

#### `two-stems-aspect` · A2 · grammar
- **Form:** present (imperfective) stem and aorist (perfective) stem per verb, e.g. the -ζω / -σω pattern as labels.
- **Meaning and use:** process, repetition, duration vs one complete event; governs past, future, να and imperative.
- **Typical errors:** en, zh-Hans: choosing by tense not by view; es, fr, pt-BR: transfer works for the past only.
- **Teach and test:** stem-choice tiles in context; verbs taught as stem pairs from now; mastery = 85% correct stem choice over mixed tenses. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `aorist-past` · A2 · grammar
- **Form:** perfective stem + -α, -ες, -ε, -αμε, -ατε, -αν; augment ε- when stress needs a third-last syllable.
- **Meaning and use:** completed past events, the default narrative tense.
- **Typical errors:** augment added in all persons; stress put on the wrong syllable.
- **Teach and test:** conjugation tiles; narrate-a-weekend production. Mastery: profile G.

#### `imperfect-past` · A2 · grammar
- **Form:** present stem + -α…, with stress back-shift; -ούσα type for stressed verbs.
- **Meaning and use:** background, habit, ongoing past action.
- **Typical errors:** en: using aorist for habits; hi: over-using imperfect for completed events.
- **Teach and test:** contrast pairs in stories; choose-the-form items. Mastery: profile G.

#### `perfective-future-and-na` · A2 · grammar
- **Form:** θα / να + perfective stem with present endings.
- **Meaning and use:** single future events and single actions after να.
- **Typical errors:** imperfective everywhere (all); using the aorist endings after θα.
- **Teach and test:** contrast once vs regularly; mastery = 80% correct stem after θα/να. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `mi-negation` · A2 · grammar
- **Form:** μη(ν) after να, in prohibitions (μην + perfective subjunctive form), with ας.
- **Meaning and use:** negating non-indicative clauses.
- **Typical errors:** δεν after να (all).
- **Teach and test:** negate-the-request items; prohibition signs reading. Mastery: profile G.

#### `genitive-case` · A2 · grammar
- **Form:** του, της, των; masculine -ου / -α / -η; feminine -ας / -ης; neuter -ου / -ιού / -ματος; plurals -ων.
- **Meaning and use:** possession, "of", dates, indirect objects (pronouns).
- **Typical errors:** all: stress of -ων forms; replacing with από.
- **Teach and test:** possession items; listening to addresses and street names. Mastery: profile G.

#### `indirect-object-pronouns` · A2 · grammar
- **Form:** μου, σου, του, της, μας, σας, τους before the verb; order genitive before accusative (the μου το type).
- **Meaning and use:** give me, tell her.
- **Typical errors:** reversing the pair; fr reverses the order for the 3rd person (le lui); es has the same order (se lo), positive transfer.
- **Teach and test:** pronoun-pair ordering tiles; dialogue completion. Mastery: profile G.

#### `imperative-full` · A2 · grammar
- **Form:** imperfective and perfective imperatives (-ε, -ετε; -α…), clitics after the verb.
- **Meaning and use:** repeated vs one-off commands.
- **Typical errors:** clitic before the imperative (all, transferred from indicative).
- **Teach and test:** recipe and directions tasks; clitic placement items. Mastery: profile G.

#### `comparatives` · A2 · grammar
- **Form:** πιο + adjective; -τερος; irregular καλύτερος, χειρότερος; από + accusative; superlative ο πιο.
- **Meaning and use:** comparing two and more.
- **Typical errors:** από + nominative; πιο with -τερος together.
- **Teach and test:** compare-two-pictures items. Mastery: profile G.

#### `adverbs-from-adjectives` · A2 · grammar
- **Form:** -α (neuter plural shape); irregular καλά, πολύ.
- **Meaning and use:** manner.
- **Typical errors:** using the adjective for manner (en).
- **Teach and test:** transform items; describe how someone does something. Mastery: profile G.

#### `relative-pou` · A2 · grammar
- **Form:** που (unstressed), resumptive clitic where needed.
- **Meaning and use:** everyday relative for every case and gender.
- **Typical errors:** που/πού accent confusion; missing resumptive with indirect objects.
- **Teach and test:** combine-two-sentences items at label level; recognition in clips. Mastery: profile G.

#### `basic-subordination` · A2 · grammar
- **Form:** ότι, πως, αν, όταν, επειδή.
- **Meaning and use:** that, if, when, because.
- **Typical errors:** πως/πώς confusion; αν with θα in the if-clause (en).
- **Teach and test:** connector choice items. Mastery: profile G.

#### `middle-passive-present` · A2 · grammar
- **Form:** -ομαι, -εσαι, -εται, -όμαστε, -εστε/-όσαστε, -ονται; -άμαι type.
- **Meaning and use:** passive, reflexive, reciprocal, deponent verbs.
- **Typical errors:** active endings on deponents; reflexive with ο εαυτός where middle is normal.
- **Teach and test:** paradigm tiles; daily routine narration. Mastery: profile G.

#### `possessive-dikos` · A2 · grammar
- **Form:** δικός/-ή/-ό + clitic possessive.
- **Meaning and use:** mine, my own, emphasis and standalone.
- **Typical errors:** missing agreement with the possessed item.
- **Teach and test:** whose-is-it items. Mastery: profile G.

#### `time-expressions` · A2 · grammar
- **Form:** πριν, μετά, σε + time, εδώ και, στις + clock time; frequency adverbs πάντα, συνήθως, συχνά, καμιά φορά / μερικές φορές, ποτέ (re-described this session).
- **Meaning and use:** placing events, duration, frequency.
- **Typical errors:** για for "since"; ποτέ without δεν.
- **Teach and test:** timeline items; habits interview. Mastery: profile G.

#### `dates-and-ordinals` · A2 · grammar
- **Form:** ordinals -ος/-η/-ο; date = article + cardinal (an ordinal only for the 1st, πρώτη) + month in the genitive.
- **Meaning and use:** dates, floors, centuries.
- **Typical errors:** month in nominative; en: ordinal days by transfer.
- **Teach and test:** date dictation; reading notices. Mastery: profile G.

#### `quantifiers` · A2 · grammar
- **Form:** κάθε (invariable), όλος + article, κάποιος, κανένας, πολύς, λίγος.
- **Meaning and use:** quantity and distribution.
- **Typical errors:** missing article after όλος; agreement of πολύς (irregular).
- **Teach and test:** picture-quantity items. Mastery: profile G.

#### `final-n-rule` · A2 · grammar
- **Form:** masculine τον (article and pronoun), έναν and αυτόν keep -ν always in current school grammar; την, δεν and μην keep it before vowels and κ, π, τ, ξ, ψ, μπ, ντ, γκ, τσ, τζ. Usage varies (moderate confidence [I]): the grader accepts both spellings of την before other consonants and of τον/έναν, with a note.
- **Meaning and use:** spelling and pronunciation rule.
- **Typical errors:** dropping always or never.
- **Teach and test:** spelling items; graded only in spelling tasks. Mastery: profile G.

#### `strong-pronoun-forms` · A2 · grammar
- **Form:** εμένα, εσένα, αυτόν/αυτήν/αυτό, εμάς, εσάς, αυτούς; after prepositions (για μένα type as label).
- **Meaning and use:** emphasis, contrast, one-word answers, after prepositions, doubled with the clitic.
- **Typical errors:** clitic after a preposition; strong form where the clitic is neutral (sounds contrastive).
- **Teach and test:** answer-with-one-word items; preposition + pronoun; contrast vs neutral listening. Added this session. Mastery: profile G.

#### `impersonal-verbs` · A2 · grammar
- **Form:** πρέπει, χρειάζεται, αξίζει, γίνεται, φαίνεται, πειράζει + να.
- **Meaning and use:** must, need, worth, possible, seem, mind.
- **Typical errors:** conjugating πρέπει for person (all); dropping να.
- **Teach and test:** person carried by the second verb; FW rank of πρέπει 37 [V computed: `el_50k.txt`]. Added this session. Mastery: profile G.

#### `tag-questions-and-echoes` · A2 · grammar
- **Form:** tags έτσι, ε, ναι, δεν (with the verb), σωστά; echo questions repeating a word with rising pitch.
- **Meaning and use:** checking and seeking agreement; very frequent in speech.
- **Typical errors:** en: building full tags with auxiliaries; zh-Hans: adding a sentence-final particle.
- **Teach and test:** listen-and-identify the function; use one tag in dialogue. Added this session *(judgement: A2)*. Mastery: profile G.

#### `large-numbers-and-fractions` · A2 · grammar
- **Form:** διακόσιοι/-ες/-α … εννιακόσιοι; χίλιοι/-ες/-α; δύο/τρεις/τέσσερις… χιλιάδες: the multiplier agrees with the feminine (τρεις, τέσσερις, διακόσιες χιλιάδες) and the counted noun keeps its own case; bare χιλιάδες "thousands of" may take the genitive (recognition); εκατό invariable; εκατομμύριο, δισεκατομμύριο neuter nouns, the counted thing in the genitive or in apposition; μισός; τοις εκατό.
- **Meaning and use:** prices, years, populations, statistics in news.
- **Typical errors:** hundreds not agreeing; χιλιάδες treated as neuter; a genitive after numeral χιλιάδες.
- **Teach and test:** dictation of large numbers; agreement items. Added this session. Mastery: profile G.

#### `irregular-aorists` · A2 · grammar
- **Form:** unpredictable perfective stems of ~25 top verbs (say, come, see, find, go, eat, drink, go in, go out, go up), stem pairs.
- **Meaning and use:** these verbs carry most past-tense tokens in speech [I].
- **Typical errors:** regularising (all).
- **Teach and test:** stem-pair flashcards; past and θα/να forms; mastery = all 25 pairs recalled. FW: είπα rank 137, είδα 259, ήρθα 501 [V computed]. Added this session. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** shops, markets (λαϊκή), quantities (κιλό, μισόκιλο), payment.
- **Size and band:** ~60 lemmas, ranks < 4,000.
- **Each entry carries:** article, measure-word behaviour (quantity + noun without "of").
- **Teach and test:** market role-play; receipts reading. Mastery: profile V.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** bus, metro, ferry, tickets, timetables, announcements.
- **Size and band:** ~70 lemmas.
- **Each entry carries:** article, with-σε/με use.
- **Teach and test:** announcement listening; buying a ferry ticket. Mastery: profile V.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, symptoms, doctor, pharmacy.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** article; learned/popular pairs flagged.
- **Teach and test:** pharmacy role-play. Mastery: profile V.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine verbs, many middle; meal and siesta times.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** voice (active/middle), both stems.
- **Teach and test:** describe-your-day production. Mastery: profile V.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, sport, beach, football, going out.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** article, verb collocation (παίζω, κάνω).
- **Teach and test:** preferences interview. Mastery: profile V.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance, character.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** adjective type and agreement.
- **Teach and test:** describe a person from a clip. Mastery: profile V.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** feelings and moods, middle verbs (χαίρομαι, στενοχωριέμαι type).
- **Size and band:** ~40 lemmas.
- **Each entry carries:** voice, the clause type that follows (που or ότι, B2 link).
- **Teach and test:** emotion matching; how-do-you-feel dialogue. Mastery: profile V.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** sea, mountains, islands, plants, animals.
- **Size and band:** ~60 lemmas.
- **Each entry carries:** article, plural.
- **Teach and test:** picture labels; travel posts. Mastery: profile V.

#### `everyday-diminutives` · A2 · vocabulary
- **Scope:** -άκι, -ούλα, -ίτσα, -ούλης, as labels; mostly neuter in -άκι.
- **Size and band:** ~40 high-frequency diminutives, counted under the base lemma.
- **Each entry carries:** base noun, gender change, whether meaning differs.
- **Teach and test:** form-to-base recognition; ordering with diminutives. Mastery: profile V.

#### `festivals-and-orthodox-calendar-vocab` · A2 · vocabulary
- **Scope:** Easter and Holy Week, Lent and fasting food, Christmas, New Year, village festival, saints' days, wedding and baptism roles (κουμπάρος, νονός as labels), the fixed wishes (the χρόνια πολλά type as a label).
- **Size and band:** ~50 items, culture-bound; ranks vary.
- **Each entry carries:** article, the occasion, the wish used.
- **Teach and test:** match wish to occasion; calendar cards around real dates; religious content presented descriptively, never as belief. Added this session. Mastery: profile V.

#### `nasal-sandhi-and-linking` · A2 · pronunciation
- **Contrast:** final -ν + p, t, k → mb, nd, ng; vowel elision across words.
- **Hard for:** all readers who read word by word.
- **Scoring:** with care; feedback only.
- **Minimal-pair families:** article + stop-initial noun, by label. Mastery: profile P.

#### `consonant-clusters` · A2 · pronunciation
- **Contrast:** initial clusters (κτ, πτ, χτ, στρ, μν by label) without inserted vowels.
- **Hard for:** zh-Hans, hi, pt-BR (epenthesis); es (initial s-clusters).
- **Scoring:** inserted vowels scorable from transcript syllable count.
- **Minimal-pair families:** cluster vs epenthesised syllable. Mastery: profile P.

#### `intonation-patterns` · A2 · pronunciation
- **Contrast:** statement fall, question rise-fall, list continuation, echo questions.
- **Hard for:** all; en rising statements.
- **Scoring:** feedback only.
- **Teach and test:** identify-the-function listening items. Mastery: profile P.

#### `s-voicing-and-double-letters` · A2 · pronunciation
- **Contrast:** σ → z before β, γ, δ, μ, ν, λ, ρ (σμ type); double letters (λλ, μμ, νν as labels) said single in standard speech, long in Cypriot.
- **Hard for:** spelling-led readers of every native language; hi speakers, who keep geminates.
- **Scoring:** feedback only; geminates never penalised (Cypriot variety).
- **Minimal-pair families:** none needed; reading-based. Added this session. Mastery: profile P.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and messages.
- **Frame by label:** και, αλλά, γιατί, επειδή, μετά, μετά από, λοιπόν.
- **Register boundary:** λοιπόν spoken and written.
- **Teach and test:** short narration using four connectors. Mastery: profile F.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** invite, accept, decline, set time and place.
- **Frame by label:** θα ήθελες + να, πάμε, ας, κανονίζουμε, μπορώ (and its negation with δεν) + a γιατί reason.
- **Register boundary:** εσύ among friends; εσείς with colleagues.
- **Teach and test:** message exchange; decline with reason. Mastery: profile F.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, delivery, ferries online.
- **Frame by label:** form labels, confirmation wording, κράτηση as label.
- **Register boundary:** formal system texts.
- **Teach and test:** read confirmations; complete a booking flow. Mastery: profile F.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or message.
- **Frame by label:** λέει ότι, γράφει ότι.
- **Register boundary:** neutral.
- **Teach and test:** mediation items from signs and voice notes. Mastery: profile F.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple group tasks.
- **Frame by label:** asking views with λες, suggesting with να + perfective or ας, assigning tasks with subject pronouns + θα.
- **Register boundary:** informal plural.
- **Teach and test:** plan-a-trip group simulation. Mastery: profile F.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** weekend, trip, work day.
- **Frame by label:** aorist for events, imperfect for background, time connectors.
- **Register boundary:** neutral.
- **Teach and test:** oral and written narrative; aspect choice scored. Mastery: profile F.

#### `polite-requests` · A2 · register
- **Situation:** shops, services, strangers.
- **Frame by label:** θα ήθελα, μπορείτε να, θα μπορούσατε να, παρακαλώ.
- **Register boundary:** polite plural throughout; bare imperative is not rude among friends.
- **Teach and test:** rewrite blunt to polite; role-play. Mastery: profile F.

#### `informal-messages` · A2 · register
- **Situation:** chats with friends.
- **Frame by label:** εσύ, short forms, abbreviations, emoji, often no accents.
- **Register boundary:** never in work email.
- **Teach and test:** reply to a chat; accent omission accepted here. Mastery: profile F.

#### `address-and-name-days` · A2 · register
- **Situation:** addressing people; name-day calls.
- **Frame by label:** κύριε / κυρία + first name (vocative), nicknames, name-day wishes.
- **Register boundary:** κύριε + first name is respectful-familiar; surname is formal.
- **Teach and test:** choose the address form; name-day message; prerequisite `vocative-case` added this session. Mastery: profile F.

### B1

#### `passive-aorist-and-future` · B1 · grammar
- **Form:** -θηκα past; θα / να + -θώ, -θείς… (perfective middle-passive).
- **Meaning and use:** passive and middle events in past and future; also for deponents.
- **Typical errors:** active aorist for middle verbs; stress on -θηκα forms.
- **Teach and test:** paradigm tiles; news-headline recognition; narration. Mastery: profile G.

#### `verb-stem-classes` · B1 · grammar
- **Form:** -ώνω → -ωσ-, -ίζω → -ισ- (some -ιξ-), -εύω → -εψ- (learned -ευσ- for recognition), -άζω → -ασ- (some -αξ-), -άω/-ώ → -ησ- by default, with listed subclasses in -ασ- (the γέλασα type) and -εσ- (the μπόρεσα type); the rest are in `irregular-aorists`.
- **Meaning and use:** predicting perfective stems of new verbs.
- **Typical errors:** over-generalising (the irregulars are separate).
- **Teach and test:** predict-the-stem for unseen regular verbs; mastery = 80% on 20 new verbs. Mastery: profile G (the count stated above is the lesson threshold; the profile's item kinds and two days still apply).

#### `perfect-tenses` · B1 · grammar
- **Form:** έχω / είχα + invariable form in -ει (the old infinitive); θα έχω for the future perfect (recognition; re-described this session).
- **Meaning and use:** experience and result; much less used than English present perfect.
- **Typical errors:** en, es, fr, pt-BR: overusing the perfect where the aorist is normal.
- **Teach and test:** choose aorist vs perfect; recognition of θα έχω. Mastery: profile G.

#### `conditionals` · B1 · grammar
- **Form:** αν + present/perfective + θα; αν + imperfect + θα + imperfect (unreal); past perfect for past unreal.
- **Meaning and use:** real and unreal conditions.
- **Typical errors:** θα inside the αν-clause (en, fr).
- **Teach and test:** complete-the-condition items; advice tasks. Mastery: profile G.

#### `na-clauses-extended` · B1 · grammar
- **Form:** για να (purpose), να (wishes, indirect commands), ας (let's, let him).
- **Meaning and use:** extends the να-system.
- **Typical errors:** για without να for purpose; ας with the wrong stem.
- **Teach and test:** purpose and wish items. Mastery: profile G.

#### `reported-speech` · B1 · grammar
- **Form:** ότι / πως; αν; question words; να for requests; tenses kept.
- **Meaning and use:** reporting statements, questions, requests.
- **Typical errors:** en, fr: backshifting tenses.
- **Teach and test:** report-what-they-said items (label frames). Mastery: profile G.

#### `relative-o-opoios` · B1 · grammar
- **Form:** ο οποίος / η οποία / το οποίο, with prepositions and genitive (του οποίου).
- **Meaning and use:** formal relative, written and after prepositions.
- **Typical errors:** agreement with the antecedent vs case in the clause.
- **Teach and test:** convert που to ο οποίος in written items. Mastery: profile G.

#### `gerund-ontas` · B1 · grammar
- **Form:** -οντας / -ώντας, invariable; clitics after it.
- **Meaning and use:** while / by doing; same subject.
- **Typical errors:** different subject from main clause (en).
- **Teach and test:** combine actions; recognition in narratives. Mastery: profile G.

#### `participle-menos` · B1 · grammar
- **Form:** -μένος/-η/-ο.
- **Meaning and use:** states as adjectives (tired, closed, married).
- **Typical errors:** confusing with the active.
- **Teach and test:** sign reading; describe states. Mastery: profile G.

#### `indefinite-negative-pronouns` · B1 · grammar
- **Form:** κανένας, τίποτα, πουθενά, ποτέ (with δεν); κάποιος, κάτι, κάπου, κάποτε.
- **Meaning and use:** negative concord and indefinites.
- **Typical errors:** en: single negation; κανένας agreement.
- **Teach and test:** answer-in-the-negative items. Mastery: profile G.

#### `irregular-nouns` · B1 · grammar
- **Form:** -άδες / -ηδες plurals, neuter -ος (-ους), -μα (-ματα), feminine -ος.
- **Meaning and use:** frequent irregular types.
- **Typical errors:** regularising plurals.
- **Teach and test:** plural/genitive production for 30 frequent irregulars. Mastery: profile G.

#### `irregular-adjectives` · B1 · grammar
- **Form:** πολύς; -ύς/-ιά/-ύ; -ής/-ής/-ές; two-ending adjectives.
- **Meaning and use:** frequent adjectives outside the -ος pattern.
- **Typical errors:** πολύ vs πολύς mixups.
- **Teach and test:** agreement items. Mastery: profile G.

#### `clitic-doubling-and-topics` · B1 · grammar
- **Form:** fronted object + resumptive clitic; doubled indirect objects.
- **Meaning and use:** topic marking, very frequent in speech.
- **Typical errors:** omitting the clitic (es partly positive; en, zh-Hans).
- **Teach and test:** listening identification; rewrite object-first with clitic. Mastery: profile G.

#### `connectors-with-na` · B1 · grammar
- **Form:** πριν (να), χωρίς να, μέχρι να, αντί να.
- **Meaning and use:** before, without, until, instead of.
- **Typical errors:** μέχρι with indicative for future events.
- **Teach and test:** connector + stem choice. Mastery: profile G.

#### `time-and-concession-clauses` · B1 · grammar
- **Form:** μόλις, ενώ, αφού, καθώς, αν και, παρόλο που.
- **Meaning and use:** as soon as, while/whereas, since/after, as, although.
- **Typical errors:** αφού ambiguity (since vs after).
- **Teach and test:** choose the connector in narratives. Mastery: profile G.

#### `reflexive-eaftos` · B1 · grammar
- **Form:** ο εαυτός μου/σου/του… in the needed case; masculine for all speakers.
- **Meaning and use:** reflexive object where the middle voice is not used; emphasis on the self.
- **Typical errors:** using it where a middle verb is normal (es, fr transfer se); feminine article for female speakers.
- **Teach and test:** middle vs ο εαυτός choice items. FW εαυτό rank 316 [V computed]. Added this session. Mastery: profile G.

#### `paired-conjunctions` · B1 · grammar
- **Form:** και…και, ούτε…ούτε (+ δεν), είτε…είτε, ή…ή, όχι μόνο…αλλά και, ούτε καν.
- **Meaning and use:** both/neither/either, not only, not even.
- **Typical errors:** dropping δεν with ούτε (fr ni…ni transfer helps; en no).
- **Teach and test:** combine-facts items. Added this session. Mastery: profile G.

#### `mipos-and-fear-clauses` · B1 · grammar
- **Form:** μήπως in questions and offers; φοβάμαι + μήπως / μην / να μην.
- **Meaning and use:** tentative, polite questions (by any chance) and worries.
- **Typical errors:** reading μήπως as negation; overuse in direct questions.
- **Teach and test:** soften-this-question items; FW rank 311 [V computed]. Added this session. Mastery: profile G.

#### `modal-past-and-conditional` · B1 · grammar
- **Form:** έπρεπε να, θα έπρεπε να, θα μπορούσε να, θα ήθελα να, with imperfect or past perfect for unreal past.
- **Meaning and use:** advice, regret, polite wishes, missed chances.
- **Typical errors:** en: "should have" with an aorist; all: stem/aspect choice.
- **Teach and test:** advice and regret items. Added this session. Mastery: profile G.

#### `equality-and-absolute-superlative` · B1 · grammar
- **Form:** τόσο…όσο, σαν, όπως, ίδιος με; -ότατος / -έστατος; πάρα πολύ; κατά πολύ.
- **Meaning and use:** equality, very high degree, by far.
- **Typical errors:** σαν + nominative vs accusative; over-forming -ότατος.
- **Teach and test:** comparison of three items. Added this session. Mastery: profile G.

#### `result-clauses-oste` · B1 · grammar
- **Form:** ώστε, ώστε να, τόσο…που, έτσι ώστε.
- **Meaning and use:** result and intended result.
- **Typical errors:** ώστε without να for purpose-like results.
- **Teach and test:** combine cause and result. FW ώστε rank 391 [V computed]. Added this session. Mastery: profile G.

#### `word-order-and-focus` · B1 · grammar
- **Form:** SVO and VS(O) neutral orders; focus fronting with main stress; pseudo-cleft αυτό που … είναι.
- **Meaning and use:** new subjects after the verb, contrastive focus at the front.
- **Typical errors:** en, fr, zh-Hans: rigid SVO; misreading VS as a question.
- **Teach and test:** listening: what is new/contrasted; reorder tiles with stress marks. Added this session. The link to `rhythm-and-sentence-stress` is taught, not a prerequisite (pronunciation cannot be proved, D8). Mastery: profile G.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, workplaces, applications, schools, the national exams (Πανελλήνιες as label).
- **Size and band:** ~100 lemmas, ranks 2,000–4,000.
- **Each entry carries:** article, learned/popular flag.
- **Teach and test:** CV reading; talk about studies. Mastery: profile V.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, online services; English loans.
- **Size and band:** ~80 lemmas.
- **Each entry carries:** loan gender (mostly neuter), invariable flag.
- **Teach and test:** app settings reading. Mastery: profile V.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, flats, apartment building, utilities, neighbours.
- **Size and band:** ~70 lemmas.
- **Each entry carries:** article.
- **Teach and test:** listing ads reading; complaint to landlord. Mastery: profile V.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** tax number (ΑΦΜ as label), documents, banks, forms.
- **Size and band:** ~70 lemmas; many acronyms.
- **Each entry carries:** acronym expansion, register.
- **Teach and test:** form-filling items. Mastery: profile V.

#### `false-friends` · B1 · vocabulary
- **Scope:** international words of Greek origin with different modern meanings, keyed by native language.
- **Size and band:** ~40 per native language.
- **Each entry carries:** the misleading native-language word, the Greek meaning.
- **Teach and test:** meaning-choice items per native language. Mastery: profile V.

#### `learned-word-families` · B1 · vocabulary
- **Scope:** roots, prefixes, suffixes shared with international vocabulary.
- **Size and band:** ~60 morphemes.
- **Each entry carries:** meaning, typical words, stress behaviour.
- **Teach and test:** guess-the-meaning from parts. Mastery: profile V.

#### `expressive-suffixes-and-repetition` · B1 · vocabulary
- **Scope:** augmentatives and pejoratives (-άρα, -αρος, -ούκλα as labels) and repeated adverbs (σιγά σιγά type).
- **Size and band:** ~25 suffix uses and ~15 repeated adverbs; σιγά rank 1,131 [V computed].
- **Each entry carries:** base, attitude (affectionate, mocking, intensifying), register.
- **Teach and test:** attitude identification in clips; recognition first, use in chat later. Added this session. Mastery: profile V.

#### `fast-speech-elision` · B1 · pronunciation
- **Contrast:** dropped vowels and apostrophe forms (σ', θ' as labels) in fast speech.
- **Hard for:** all listeners.
- **Scoring:** listening items scored; production feedback only.
- **Minimal-pair families:** full vs elided form by label. Mastery: profile P.

#### `rhythm-and-sentence-stress` · B1 · pronunciation
- **Contrast:** phrase accent on new information; clitics unstressed.
- **Hard for:** en (stressing pronouns), fr (final stress).
- **Scoring:** feedback only.
- **Teach and test:** shadowing; identify-the-accented-word. Mastery: profile P.

#### `discourse-particles` · B1 · phrasing
- **Situation:** everyday conversation attitude.
- **Frame by label:** λοιπόν, δηλαδή, άντε, μωρέ, ρε, βρε, ε, καλά.
- **Register boundary:** ρε/μωρέ among intimates; δηλαδή neutral.
- **Teach and test:** attitude choice in clips; ρε rank 468 [V computed]. Mastery: profile F.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time.
- **Frame by label:** ε, εμ, ας πούμε, ξέρεις, κάπως.
- **Register boundary:** neutral spoken.
- **Teach and test:** use two fillers in a monologue. Mastery: profile F.

#### `idioms` · B1 · phrasing
- **Situation:** everyday conversation.
- **Frame by label:** ~60 high-frequency idioms taught as units.
- **Register boundary:** each tagged neutral/informal.
- **Teach and test:** meaning from context; use in chat. Mastery: profile F.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** film plot, story.
- **Frame by label:** πρώτα, μετά, ύστερα, στο τέλος; aspect carries the sequence.
- **Register boundary:** neutral.
- **Teach and test:** retell a clip in order. Mastery: profile F.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** opinions with reasons.
- **Frame by label:** νομίζω ότι, πιστεύω ότι, κατά τη γνώμη μου, για μένα.
- **Register boundary:** neutral.
- **Teach and test:** opinion with two reasons. Mastery: profile F.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** reasons and results.
- **Frame by label:** γιατί, επειδή, αφού, οπότε, γι' αυτό.
- **Register boundary:** neutral.
- **Teach and test:** connect cause and effect. Mastery: profile F.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** service problems.
- **Frame by label:** stating the problem with πρόβλημα + με, the verb λειτουργώ under negation, the polite request θα μπορούσατε + να.
- **Register boundary:** polite plural.
- **Teach and test:** complaint role-play. Mastery: profile F.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans.
- **Frame by label:** ελπίζω να/ότι, σκοπεύω να, θα ήθελα να, ονειρεύομαι να.
- **Register boundary:** neutral.
- **Teach and test:** talk about plans. Mastery: profile F.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment threads.
- **Frame by label:** reply openers, clarification requests.
- **Register boundary:** informal; Greeklish recognised.
- **Teach and test:** reply to a comment. Mastery: profile F.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a short clear text.
- **Frame by label:** λέει + ότι with the text as subject; the in-short connector (με λίγα λόγια as a fixed label).
- **Register boundary:** neutral.
- **Teach and test:** summary of a short article. Mastery: profile F.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame by label:** δηλαδή; the verb εννοώ + ότι; a polite repeat request built from μπορείτε + να + the verb for repeat.
- **Register boundary:** both.
- **Teach and test:** clarification dialogues. Mastery: profile F.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame by label:** λέει ότι, ρωτάει αν, θέλει να.
- **Register boundary:** εσύ/εσείς shift when addressing each party.
- **Teach and test:** three-party mediation. Mastery: profile F.

#### `formal-register` · B1 · register
- **Situation:** formal emails and letters.
- **Frame by label:** opening Αξιότιμε/Αγαπητέ κύριε, closing Με εκτίμηση as labels.
- **Register boundary:** never with friends.
- **Teach and test:** write a formal email. Mastery: profile F.

#### `spoken-vs-written-greek` · B1 · register
- **Situation:** speech vs text.
- **Frame by label:** contractions, particles, topic-first in speech; learned words in writing.
- **Register boundary:** described, not ranked.
- **Teach and test:** classify spoken vs written features. Mastery: profile F.

#### `greeklish-recognition` · B1 · register
- **Situation:** comments, chats.
- **Frame by label:** phonetic vs visual Greeklish conventions (number and letter substitutions).
- **Register boundary:** informal online only; Okiri answers typed in Greek.
- **Teach and test:** read Greeklish and rewrite in Greek. Mastery: profile F.

#### `swearing-recognition-basics` · B1 · register
- **Situation:** films and friends' talk.
- **Frame by label:** the most frequent swear filler (FW rank 1,500 [V computed]) and a handful of common insults, named in the app's content safety layer, not here.
- **Register boundary:** filler among close friends vs insult elsewhere; **recognition only**, no production items.
- **Teach and test:** classify as filler or insult in context; feeds `strong-language-awareness` (C1). Added this session. Mastery: profile R.

### B2

#### `learned-forms-in-news` · B2 · grammar
- **Form:** learned endings (-εως, -ούς, -ων genitives), adverbs in -ως, fixed old case forms.
- **Meaning and use:** news, official text; rare in conversation.
- **Typical errors:** producing learned forms in speech (sounds stiff).
- **Teach and test:** reading-first; **recognition only at B2** (map row flagged; grammar, so it needs the FE-21 exemption entry in the index); production is proved at C1 inside `learned-syntax-in-writing` *(judgement)*. Mastery: profile R.

#### `learned-participles` · B2 · grammar
- **Form:** -όμενος / -ούμενος; active -ων/-ουσα/-ον (recognition).
- **Meaning and use:** formal and news language.
- **Typical errors:** confusing with -μένος.
- **Teach and test:** headline and article reading. Mastery: profile G.

#### `nominalisation` · B2 · grammar
- **Form:** -ση, -μός, -μα from verbs; το να + verb.
- **Meaning and use:** noun-heavy formal style.
- **Typical errors:** gender of -ση (feminine) and -μα (neuter).
- **Teach and test:** verb-to-noun transforms. Mastery: profile G.

#### `concessive-clauses` · B2 · grammar
- **Form:** έστω κι αν, ακόμα κι αν, όσο κι αν.
- **Meaning and use:** even if, however much.
- **Typical errors:** mood/stem after each.
- **Teach and test:** argument items. Mastery: profile G.

#### `conditionals-mixed` · B2 · grammar
- **Form:** past perfect forms in unreal past; mixed time; θα + imperfect for supposition.
- **Meaning and use:** hypothetical reasoning.
- **Typical errors:** θα in both clauses.
- **Teach and test:** complete-the-reasoning items. Mastery: profile G.

#### `epistemic-modality` · B2 · grammar
- **Form:** μπορεί να, πρέπει να, θα (supposition), φαίνεται ότι, λέγεται ότι; reportative λέει.
- **Meaning and use:** degree of certainty and hearsay (Greek's evidential strategy, lexical).
- **Typical errors:** πρέπει να read only as obligation.
- **Teach and test:** certainty ranking items. Mastery: profile G.

#### `learned-prepositions` · B2 · grammar
- **Form:** κατά, προς, υπέρ, διά, παρά, λόγω, with genitive or accusative.
- **Meaning and use:** news and official text.
- **Typical errors:** wrong case after each.
- **Teach and test:** reading and case choice. Mastery: profile G.

#### `correlatives` · B2 · grammar
- **Form:** όποιος, ό,τι, όπου, όσο, όπως.
- **Meaning and use:** whoever, whatever, wherever, as much as.
- **Typical errors:** ό,τι vs ότι spelling (comma).
- **Teach and test:** spelling and meaning items. Mastery: profile G.

#### `aspect-nuances` · B2 · grammar
- **Form:** aspect in prohibitions, wishes, polite requests, after modals.
- **Meaning and use:** fine choices (one-off vs general prohibition).
- **Typical errors:** perfective everywhere after modals.
- **Teach and test:** contrast pairs by label. Mastery: profile G.

#### `verbal-adjectives` · B2 · grammar
- **Form:** -τός, -τέος (learned).
- **Meaning and use:** possibility and obligation in fixed use.
- **Typical errors:** none frequent; recognition mostly.
- **Teach and test:** reading. Mastery: profile G.

#### `passive-in-news` · B2 · grammar
- **Form:** agentless passive, impersonal reporting (αναφέρεται ότι type as label).
- **Meaning and use:** news and reports.
- **Typical errors:** looking for an agent phrase.
- **Teach and test:** news reading questions. Mastery: profile G.

#### `complementiser-choice` · B2 · grammar
- **Form:** ότι / πως, να, που, μήπως after verbs.
- **Meaning and use:** facts vs wishes vs emotive facts vs fears; perception verbs with να or που.
- **Typical errors:** ότι after emotion verbs (all); να after verbs of saying.
- **Teach and test:** choose-the-clause items across 30 verbs. Added this session. Mastery: profile G.

#### `causative-and-reciprocal` · B2 · grammar
- **Form:** βάζω / κάνω / αφήνω + object + να; -ίζω / -ώνω causatives; middle reciprocals, ο ένας τον άλλο, αλληλο-.
- **Meaning and use:** make, have, let someone do; each other.
- **Typical errors:** en "make" calque with direct verb; es, fr hacer/faire + infinitive transfer.
- **Teach and test:** transform items. Added this session. Mastery: profile G.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast, press, online media.
- **Size and band:** ~120 lemmas, ranks 3,000–5,000 (news corpora weight).
- **Each entry carries:** learned/popular flag.
- **Teach and test:** news reading. Mastery: profile V.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** institutions, elections, law, social questions in neutral wording.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** acronyms, neutrality note.
- **Teach and test:** reading with neutral summaries. Mastery: profile V.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, labour market, tourism, shipping, finance.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** learned/popular flag.
- **Teach and test:** report reading. Mastery: profile V.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, fires, floods, energy, research.
- **Size and band:** ~100 lemmas.
- **Each entry carries:** international root link.
- **Teach and test:** article reading. Mastery: profile V.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** literature, film, music (incl. rebetiko), theatre, reviews.
- **Size and band:** ~100 lemmas.
- **Each entry carries:** article.
- **Teach and test:** review writing. Mastery: profile V.

#### `word-building` · B2 · vocabulary
- **Scope:** prefixes, suffixes, compounds with the linking -ο-.
- **Size and band:** ~80 patterns.
- **Each entry carries:** meaning, stress effect.
- **Teach and test:** build and parse words. Mastery: profile V.

#### `contrastive-focus` · B2 · pronunciation
- **Contrast:** moved accent for correction and contrast.
- **Hard for:** zh-Hans, fr.
- **Scoring:** feedback only.
- **Teach and test:** correct-the-statement shadowing. Mastery: profile P.

#### `stress-shift-in-inflection` · B2 · pronunciation
- **Contrast:** stress moves in genitives, plurals, imperfect and aorist.
- **Hard for:** all.
- **Scoring:** reliable in typed and spelling items (accent position); spoken stress is not scored until a prosody scorer exists (§3).
- **Minimal-pair families:** base vs genitive plural forms by label. Mastery: profile P.

#### `argument-connectors` · B2 · phrasing
- **Situation:** argumentative text and talk.
- **Frame by label:** επιπλέον, ωστόσο, εξάλλου, συνεπώς, τέλος.
- **Register boundary:** written-neutral.
- **Teach and test:** connect an argument. Mastery: profile O.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame by label:** a concession frame with ότι followed by ωστόσο; the on-the-other-hand connector (από την άλλη as a fixed label).
- **Register boundary:** neutral.
- **Teach and test:** two-sided paragraph. Mastery: profile O.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** keeping talk moving.
- **Frame by label:** opinion invitations with the plural of λέω, offers with θα ήθελε + να, adding with the verb προσθέτω after να.
- **Register boundary:** both.
- **Teach and test:** moderate a simulated discussion. Mastery: profile O.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** μάλλον, ίσως, θα έλεγα, κάπως.
- **Register boundary:** both.
- **Teach and test:** soften strong claims. Mastery: profile O.

#### `online-collaboration` · B2 · phrasing
- **Situation:** online group work.
- **Frame by label:** reply-linking, task assignment frames.
- **Register boundary:** semi-formal.
- **Teach and test:** shared-doc tasks. Mastery: profile O.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing; lively overlap is normal.
- **Frame by label:** partial-agreement opener (ναι + αλλά), the verb συμφωνώ with a softening degree word, conceding with the δίκιο idiom (labels, not lines).
- **Register boundary:** both.
- **Teach and test:** disagreement role-play. Mastery: profile O.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying.
- **Frame by label:** δηλαδή, με άλλα λόγια, εννοώ.
- **Register boundary:** both.
- **Teach and test:** rephrase items. Mastery: profile O.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on complex texts.
- **Frame by label:** reporting verbs (υποστηρίζω, θεωρώ, αναφέρω) + ότι, with the source named.
- **Register boundary:** neutral.
- **Teach and test:** mediation from an article. Mastery: profile O.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essay, presentation.
- **Frame by label:** καταρχάς, στη συνέχεια, συμπερασματικά.
- **Register boundary:** formal.
- **Teach and test:** structured essay. Mastery: profile O.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal and everyday text.
- **Frame by label:** παίρνω απόφαση, κάνω λάθος, δίνω εξετάσεις type pairs as labels.
- **Register boundary:** each tagged.
- **Teach and test:** match verb and noun. Mastery: profile O.

#### `professional-writing-register` · B2 · register
- **Situation:** work emails, reports.
- **Frame by label:** standard openings and closings, neutral tone.
- **Register boundary:** professional.
- **Teach and test:** write a report email. Mastery: profile O.

#### `everyday-colloquial-greek` · B2 · register
- **Situation:** films, conversation.
- **Frame by label:** slang, exclamations, casual syntax.
- **Register boundary:** informal.
- **Teach and test:** classify and paraphrase colloquial lines (clips only). Mastery: profile O.

#### `diglossia-awareness` · B2 · register
- **Situation:** learned vs popular forms side by side.
- **Frame by label:** doublets, history of Katharevousa and Demotic (until 1976).
- **Register boundary:** neutral description, no ranking.
- **Teach and test:** identify which form a text needs. Mastery: profile O.

### C1

#### `learned-syntax-in-writing` · C1 · grammar
- **Form:** participial and nominal style, learned connectors, long sentences.
- **Meaning and use:** academic, legal, journalistic writing.
- **Typical errors:** mixing learned and colloquial forms.
- **Teach and test:** rewrite plain to formal; production at C1. Mastery: profile G.

#### `colloquial-syntax` · C1 · grammar
- **Form:** ellipsis, afterthoughts, topic-comment.
- **Meaning and use:** relaxed speech.
- **Typical errors:** over-formal speech.
- **Teach and test:** identify and use in dialogue. Mastery: profile G.

#### `agreement-and-stress-edge-cases` · C1 · grammar
- **Form:** doublets, variable genitives, mixed-gender agreement, titles.
- **Meaning and use:** fine accuracy.
- **Typical errors:** natives vary too; accept variants.
- **Teach and test:** edge-case items with accepted variants. Mastery: profile G.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** reports, essays, lectures.
- **Size and band:** ~300 lemmas, ranks 5,000–8,000.
- **Each entry carries:** learned/popular flag.
- **Teach and test:** academic reading. Mastery: profile V.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** proverbs, songs, films, literature allusions.
- **Size and band:** ~80 items.
- **Each entry carries:** source, meaning, register.
- **Teach and test:** meaning from context. Mastery: profile V.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms, learned/popular doublets.
- **Size and band:** ~100 sets.
- **Each entry carries:** register, connotation.
- **Teach and test:** choose the best word. Mastery: profile V.

#### `slang-and-youth-lexicon` · C1 · vocabulary
- **Scope:** current informal words, English loans and English mixed into Greek speech and chat (code-switching); **recognition only** (map row flagged).
- **Size and band:** ~100 items, refreshed yearly.
- **Each entry carries:** age group, date seen, shelf-life note.
- **Teach and test:** recognition in clips. Mastery: profile R.

#### `fixed-learned-phrases` · C1 · vocabulary
- **Scope:** older Greek phrases used whole.
- **Size and band:** ~60 items.
- **Each entry carries:** origin, register.
- **Teach and test:** recognise and use appropriately. Mastery: profile V.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, impatience, emphasis.
- **Hard for:** all.
- **Scoring:** feedback only.
- **Teach and test:** identify attitude. Mastery: profile P.

#### `regional-pronunciation-recognition` · C1 · pronunciation
- **Contrast:** northern vowel loss and raising, Cretan and Cypriot palatals.
- **Hard for:** all.
- **Scoring:** listening items only; never penalised.
- **Teach and test:** comprehension of regional clips. Mastery: profile P.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** arguing a case.
- **Frame by label:** anticipating objections, persuasive connectors.
- **Register boundary:** both.
- **Teach and test:** debate simulation. Mastery: profile O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining to outsiders.
- **Frame by label:** paraphrase frames.
- **Register boundary:** neutral.
- **Teach and test:** explain a reference. Mastery: profile O.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural conversation.
- **Frame by label:** idioms, particles, fixed expressions.
- **Register boundary:** matched.
- **Teach and test:** free conversation rating. Mastery: profile O.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** teasing, irony.
- **Frame by label:** ironic καλά, σιγά as labels.
- **Register boundary:** informal.
- **Teach and test:** detect irony in clips. Mastery: profile O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** leading groups.
- **Frame by label:** summarising, inviting.
- **Register boundary:** both.
- **Teach and test:** lead a discussion. Mastery: profile O.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** vivid stories; historic present.
- **Frame by label:** the historic present, the quotative λέει, ξαφνικά.
- **Register boundary:** informal.
- **Teach and test:** tell an anecdote. Mastery: profile O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** σύμφωνα με, όπως αναφέρει.
- **Register boundary:** formal.
- **Teach and test:** synthesis task. Mastery: profile O.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, learned/popular play, comedy styles.
- **Frame by label:** pun types.
- **Register boundary:** informal.
- **Teach and test:** explain a pun. Mastery: profile O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** reference words, connectors, ο οποίος.
- **Register boundary:** formal.
- **Teach and test:** cohesive essay. Mastery: profile O.

#### `register-switching` · C1 · register
- **Situation:** moving across registers.
- **Frame by label:** formal ↔ colloquial markers.
- **Register boundary:** all.
- **Teach and test:** rewrite in two registers. Mastery: profile O.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms and audiences.
- **Frame by label:** εσύ/εσείς online norms.
- **Register boundary:** platform-specific.
- **Teach and test:** adapt a post. Mastery: profile O.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults.
- **Frame by label:** strength scale, context.
- **Register boundary:** **recognition only** (map row flagged); production never prompted.
- **Teach and test:** rate strength; prerequisite `swearing-recognition-basics` added this session. Mastery: profile R.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literary prose, quality journalism.
- **Frame by label:** genre conventions.
- **Register boundary:** formal.
- **Teach and test:** reading analysis. Mastery: profile O.

#### `official-style` · C1 · register
- **Situation:** official letters, contracts.
- **Frame by label:** administrative formulas.
- **Register boundary:** formal.
- **Teach and test:** explain an official letter in plain Greek. Mastery: profile O.

#### `cypriot-greek-awareness` · C1 · register
- **Situation:** Cypriot media.
- **Frame by label:** palatal and geminate sounds, frequent Cypriot words and forms.
- **Register boundary:** a variety in its own right; **recognition only** (map row flagged), never marked wrong.
- **Teach and test:** comprehension of Cypriot clips. Mastery: profile R.

### C2

#### `polytonic-and-older-orthography` · C2 · grammar
- **Form:** breathings, grave and circumflex, iota subscript.
- **Meaning and use:** older books, church texts; **recognition only**.
- **Typical errors:** reading marks as sounds.
- **Teach and test:** reading items; NFC normalisation maps oxia to tonos [V-doc: brief §E.3]. Mastery: profile R.

#### `katharevousa-texts` · C2 · grammar
- **Form:** learned morphology and syntax of the pre-1976 standard.
- **Meaning and use:** older legal, press, literary texts; **recognition only** (map row flagged; grammar, so it needs the FE-21 exemption entry in the index).
- **Typical errors:** misparsing archaic forms.
- **Teach and test:** comprehension questions. Mastery: profile R.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders across long sentences.
- **Meaning and use:** rhythm and emphasis.
- **Typical errors:** unmotivated reordering.
- **Teach and test:** style rewriting. Mastery: profile G.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near-synonyms.
- **Size and band:** open set, ranks 8,000+.
- **Each entry carries:** connotation, register.
- **Teach and test:** choose for effect. Mastery: profile V.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary, dated words.
- **Size and band:** to ~12,000+ lemmas cumulative.
- **Each entry carries:** era, register.
- **Teach and test:** literary reading. Mastery: profile V.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full control of stress and melody.
- **Hard for:** all.
- **Scoring:** feedback only.
- **Teach and test:** performance reading. Mastery: profile P.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional and Cypriot speech at natural speed.
- **Hard for:** all.
- **Scoring:** listening only.
- **Teach and test:** comprehension. Mastery: profile P.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions and sophisticated play.
- **Frame by label:** literary and song allusions.
- **Register boundary:** all.
- **Teach and test:** explain and produce. Mastery: profile O.

#### `building-consensus` · C2 · phrasing
- **Situation:** complex group decisions.
- **Frame by label:** consensus frames.
- **Register boundary:** formal.
- **Teach and test:** mediation simulation. Mastery: profile O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant and irony.
- **Frame by label:** analysis frames.
- **Register boundary:** formal.
- **Teach and test:** text analysis. Mastery: profile O.

#### `fine-modification` · C2 · phrasing
- **Situation:** fine shades of meaning.
- **Frame by label:** particles and degree words.
- **Register boundary:** all.
- **Teach and test:** paraphrase with nuance. Mastery: profile O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, essays, letters.
- **Frame by label:** genre structures.
- **Register boundary:** formal.
- **Teach and test:** genre writing. Mastery: profile O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** online conflict.
- **Frame by label:** de-escalation frames.
- **Register boundary:** platform-specific.
- **Teach and test:** defuse a thread. Mastery: profile O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** fluent repair.
- **Frame by label:** restructuring frames.
- **Register boundary:** all.
- **Teach and test:** monologue rating. Mastery: profile O.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what variation signals.
- **Frame by label:** regional, social, generational markers.
- **Register boundary:** no ranking of speakers.
- **Teach and test:** discuss a clip. Mastery: profile O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, diplomacy.
- **Frame by label:** formal public speech conventions.
- **Register boundary:** formal.
- **Teach and test:** formal statement writing. Mastery: profile O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** Greek-speaking and other communities.
- **Frame by label:** hospitality, directness, time, family.
- **Register boundary:** neutral.
- **Teach and test:** mediation scenario. Mastery: profile O.

---

## §3 Pronunciation, stress and phoneme notes

All descriptions [I] (Arvaniti 1999, 2007 as I know them; not opened today).

**Inventory.**
- **Vowels:** five, /i e a o u/; no length, no reduction, no nasal vowels. Unstressed /i/ (and
  /e/ in some words) before a vowel becomes a glide or palatalises the consonant before it.
- **Consonants:** stops /p t k b d g/ (b, d, g written μπ, ντ, γκ/γγ, often pre-nasalised inside
  words); fricatives /f v θ ð s z x ɣ/ with palatal allophones [ç ʝ] before front vowels;
  affricates /ts dz/ (τσ, τζ); stops with palatal allophones [c ɟ] before front vowels (κ, γκ);
  nasals /m n/ with palatal [ɲ] and velar [ŋ] before velars (γκ, γγ, γχ, γξ); laterals /l/ and palatal [ʎ]; tap or
  trill /r/. No phonemic gemination in Standard Greek (double letters are single sounds);
  Cypriot keeps long consonants.
- **Stress:** one per word, on one of the last three syllables, written with the tonos in
  monotonic spelling; contrastive and **mobile** in inflection (genitives, plurals, imperfect and
  aorist). An enclitic after a word stressed on the third-last syllable adds a second accent.
- **Not in Greek:** lexical tone, pitch accent, vowel length, vowel reduction.

**Hard contrasts per native language** (map §5 has the full notes):
| Native | Hardest | Positive transfer |
|---|---|---|
| en | θ/δ fine; γ, χ, palatals; full unstressed vowels; tap r; ν/ρ letter shapes | θ and ð exist |
| es | spelling-led b/v; initial s-clusters | five vowels, tap r, ð and ɣ between vowels, x (j), θ in Spain, clitics |
| zh-Hans | δ, γ, θ; clusters (epenthesis); stress as pitch not tone; r | aspect idea, x |
| hi | θ, δ; no length; clusters at word start | dental t/d, tap r, x and ɣ in Urdu loans |
| pt-BR | vowel reduction and nasal vowels; θ, δ; palatalised t/d before i | clitics, open syllables |
| fr | stress placement; θ, δ, γ, χ; uvular r | clitics, five vowels largely |

**Connected speech.** Final -ν + voiceless stop gives voiced (pre-nasalised) stops across the
word boundary; vowel elision and crasis in frequent pairs (pronoun or θα + verb starting with a
vowel), written with an apostrophe; σ voices to [z] before voiced consonants; fast speech drops
unstressed /i/ and /u/ in northern varieties.

**Intonation.** Yes/no questions have statement word order and are marked by a low nuclear accent
(L*) on the questioned or focused word followed by a rise-fall edge (H- L%) whose peak falls on
the last stressed syllable; wh-questions start high and fall; statements fall; list
items and continuation rise; contrastive focus moves the nuclear accent, often with fronting
(`word-order-and-focus`).

**Script–sound mapping.** Reading is near-regular once the digraphs are known: the main
one-to-many cases run spelling-to-sound in one direction only (five spellings of /i/, two of
/o/, two of /e/). Exceptions to regular reading are few: the glide versus full-vowel reading of
unstressed ι before a vowel, nasal-or-not in μπ/ντ/γκ, and loanwords.

**What ASR and TTS can and cannot do** [V-doc: map §4 and brief §4]:
- Greek TTS and transcription are available from the big providers (Azure el-GR voices are
  listed); Azure pronunciation assessment does not list el-GR, so there is no commercial phoneme
  scorer; the owner's MMS-based route needs a native-rated test set (Common Voice `el`, CC0 [I]).
- ASR normalises: it will hide stress errors (written accent restored from the lexicon) and most
  δ/d, θ/t errors when the word is still recognised. **Transcript-only scoring therefore
  measures intelligibility, not accuracy** *(judgement)*. Stress can be checked only once a
  phoneme or prosody scorer exists.

**What the pronunciation card must show:** the word in Greek with its accent; the sound target
by label (IPA plus a plain-language hint per native language); the stressed syllable highlighted;
audio at normal and slow speed; for the letter pairs, both accepted variants (pre-nasalised or
not); and a "not scored yet" tag on intonation and regional items.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: FrequencyWords `el` (OpenSubtitles 2018)

- **What:** word-form frequency list for Greek from OPUS OpenSubtitles 2018;
  `content/2018/el/el_50k.txt` (50,000 forms) and `el_full.txt`.
- **Licence, read at the source today (9 December 2026):** the repository README at
  https://github.com/hermitdave/FrequencyWords (raw README fetched) says, under "License":
  **"MIT License for code. CC-by-sa-4.0 for content."** The LICENSE file in the repository root is
  the MIT licence ("Copyright (c) 2016 Hermit Dave"), which covers the code [V].
- **Correction to the map and brief:** `curriculum/el.md` §7 and `docs/languages/el.md` §2.1 call
  the repository "MIT"; for the **lists** that is wrong: the content is **CC BY-SA 4.0** [V]. The
  same reading is already in `vocabulary-frequency-plan.md` §1.1 [V-doc]. Logged in §5 for the
  resolver; the map's §7 line is left for the resolver to fix with the map's other sources.
- **Upstream text rights:** the counts come from OpenSubtitles via OPUS; OPUS asks for citation of
  Lison & Tiedemann (2016) and attribution to opensubtitles.org [V-doc:
  `vocabulary-frequency-plan.md` §1.1; wordfreq README, read today, says OpenSubtitles 2018 data
  "may be used with attribution to OpenSubtitles"] [V]. Okiri uses counts (facts), not text.
- **What it gives (computed today from `el_50k.txt`):** 251,785,885 tokens in the 50k list; the
  top 100 forms cover 51.5% of those tokens, top 1,000 75.2%, 2,000 80.8%, 3,000 84.0%, 5,000
  87.8%, 8,000 91.0%, 12,000 93.5% [V computed]. These are shares **within the 50k list**, of
  word forms, not lemmas, so they overstate lemma coverage at the low end and understate it
  higher up. Ranks quoted in §2 (να 1, δεν 3, θα 5, πρέπει 37, κύριε 104, είπα 137, εμένα 196,
  μήπως 311, εαυτό 316, ώστε 391, ρε 468, ήρθα 501, χιλιάδες 958, σιγά 1,131, the swear filler
  1,500) are from this file [V computed].
- **Why primary** *(judgement)*: it is the only Greek list whose licence I could read at the
  source today and that is cleared for commercial use (CC BY-SA allows commercial use); it is
  spoken-like (subtitles), matching the feed; and it is large. Its weaknesses: forms not lemmas,
  no cleaning (names, English tokens, subtitle artefacts), accents as typed by subtitlers.

### 4.2 Fallback and companions

| Source | Licence status today | Role |
|---|---|---|
| **wordfreq** (Greek supported) | Data **CC BY-SA 4.0**, code Apache 2.0, read in its README today: "includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike 4.0 license" [V]. The README also says it should not be converted to CSV and that the data is no longer updated [V-doc: `vocabulary-frequency-plan.md` §1.1] | **Fallback** and cross-check (multi-genre: subtitles, Wikipedia, web, news) for the written balance; use through the library on the server, never exported as a bare CSV |
| **Leipzig Corpora Collection** `ell_news_*`, `ell_wikipedia_2021`, `ell_newscrawl_2017` | **Not cleared.** Archives download (opened `ell_news_2023_10K`: 219,713 tokens, 36,136 types, built 2024-12-05) [V], but the archive has no licence file and the terms page is behind a bot challenge that I did not get around [V]. Wiktionary lists Leipzig as CC BY [V-doc: `vocabulary-frequency-plan.md` §1.1] | Written-news comparison only after its terms are read by a person in a browser |
| **SUBTLEX-GR** (Dimitropoulou et al. 2010) | Not read (distribution page did not respond on 8 Dec [V-doc: brief §2.1]) | Comparison, if licensable |
| **Okiri pool captions and Scribe transcripts** | Okiri's own counts [V-doc: brief §2.1] | **Long-term primary** once ≥ 2M words exist; replaces FrequencyWords ranks for A1–B1 |
| **Hellenic National Corpus (ILSP)** | Terms not read | Ask ILSP |

### 4.3 Lemmatiser and segmenter

- **Tokeniser:** in-house; splits at spaces and punctuation, keeps the elision apostrophe with the
  shortened word; an elision expander restores full forms for counting [V-doc: brief §E.1,
  `non-latin-foundation.md`].
- **Lemmatiser:** **own lookup table** built from English-Wiktionary Greek inflection tables via
  **kaikki.org** (the Greek dictionary page lists 81,938 distinct word forms today [V]; the page
  itself states no licence; Wiktionary text is CC BY-SA 4.0 (and GFDL) [I]). Server-side only; if
  the table ships, it ships under CC BY-SA with attribution.
- **Fallbacks:** **Simplemma** (LICENSE read today: MIT, "Copyright (c) 2021, Adrien Barbaresi"
  [V]); greek-stemmer (MIT [V-doc: brief §E.1]); LLM with a confidence flag.
- **Training data allowed:** UD Greek-GUD (README today: "License: CC BY-SA 4.0" [V]). **Not
  allowed:** UD Greek-GDT and spaCy `el_core_news_*` (CC BY-NC-SA 3.0 [V-doc: brief §E.1]).
- **Two-stem linking:** perfective stems map to the verb's lemma (one lemma, two stems,
  `two-stems-aspect`); middle-passive forms under the active lemma when meaning is predictable.

### 4.4 Normalisation before counting

1. Unicode NFC; Greek question mark and ano teleia restored to standard characters [V-doc:
   brief §E.3].
2. Lower-case with Greek-aware case folding; **final sigma folded to σ** for counting.
3. Accents: keep for lemma lookup (they distinguish words); where a form arrives accentless (all
   caps, careless typing), restore the accent from the lexicon if unambiguous, otherwise drop the
   token from ranking.
4. Polytonic marks mapped to monotonic (oxia → tonos, breathings and grave removed).
5. Elided forms expanded (σ' → σε and the like) before lemmatising.
6. Latin homoglyphs inside Greek words mapped to Greek; fully Latin tokens (Greeklish, English)
   excluded from the Greek ranking and counted separately.
7. Proper names and subtitle artefacts filtered with the Wiktionary part-of-speech data and a stop
   list.

### 4.5 Rank bands per level (cumulative lemma targets from the map)

| Level | Cumulative lemmas | Band (lemma ranks) | Note |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000, function words pinned first (articles, clitics, να, θα, δεν, μην, είμαι, έχω, reactions) | The A1 vocabulary concepts draw from here |
| A2 | ~2,000 | 1,001–2,000 | Second stems of A1 verbs are added, not counted as new lemmas |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~5,000 | 3,001–5,000, reweighted toward written news (wordfreq) | Learned forms enter here |
| C1 | ~8,000+ | 5,001–8,000+ | |
| C2 | ~12,000+ | 8,001–12,000+ | Literary and rare words from reading |

Targets are planning numbers (map §3); bands are re-cut once the lemmatised list exists.

**Where the rest of each band is taught** (resolver, after Reviewer B, B5). The topic
vocabulary concepts in §2 add up to about 1,050 lemmas at A1 (plus about 150 loanwords), but only
about 540 at A2, 320 at B1 (plus morpheme sets), 560 at B2 and 640 at C1 [V-doc: Reviewer B's sum
of the "Size and band" lines]. The concepts are the taught, themed core, not the whole band. The
remaining lemmas of each band are met in the feed (tap-to-learn on captions, the frequency-ordered
word cards) and proved word by word through the vocabulary model (`VocabularyModel`: graded
recognition and recall per lemma). They count toward the level's lemma target, but they are not
tied to a concept id and do not gate level-up. *(judgement)*

### 4.6 Share-alike consequence

Per `vocabulary-frequency-plan.md` §1.2 [V-doc]: CC BY-SA 4.0 allows commercial use. **Expected
case: B (resolver, after Reviewer B, B6).** The plan's "Delivery" recommends shipping the derived
table in the app and publishing it openly, so the el plan assumes a **bundled el rank table** and
plans its obligations now, not conditionally: the table (and only that file) is released under
CC BY-SA 4.0, credits FrequencyWords (Hermit Dave), OpenSubtitles/OPUS (Lison & Tiedemann 2016)
and Wiktionary (via kaikki.org, for the lemma column), says it was modified, appears in About →
Credits, and is published DRM-free at a public URL as well. Held only **server-side** (Supabase
`word_frequency`), nothing would have to be released; that remains the fallback if the owner
decides not to bundle. The Wiktionary-derived lemma table carries the same obligation when it
ships. Okiri's lesson content, glosses and code stay outside the share-alike boundary as long as they
live in separate files keyed by lemma.

---

## §5 Open questions and owner decisions

1. **FrequencyWords licence wording in the map and brief.** The content is CC BY-SA 4.0 [V
   today, re-read by the resolver]. **Map §7 corrected by the resolver.** `docs/languages/el.md`
   §2.1 row 4 and S13 still say "Repository MIT": open for the brief's owner (not this session's
   file).
1a. **Deviation from brief §2.1 and `vocabulary-frequency-plan.md` §1.3** (logged by the resolver,
   after Reviewer B, B6). The brief makes pool captions and Scribe transcripts primary and
   FrequencyWords "Check only"; the plan's §1.3 item 6 (written for French) says not to use
   wordfreq or raw FrequencyWords. Here FrequencyWords is used **lemmatised and normalised (not
   raw)** as the **interim** primary until the pool counts reach 2M words, then it drops back to a
   check; wordfreq is used only as a library-side cross-check, knowing its data is no longer
   updated. Owner to confirm.
2. **Leipzig terms** need a human browser visit (bot challenge); until then Leipzig is not used.
3. **Script-concept count in the index.** `curriculum/README.md` says "15 script-track concepts"
   for el; the map has 14 `script-` ids plus `alphabet-and-spelling-aloud`, which
   `non-latin-foundation.md` §2.1 counts as 15. Harmless, but the index wording could say so.
4. **Index counts.** `curriculum/README.md` still lists el at 220 concepts (69/39/38/32/25/17);
   the map is now 240 (71/46/47/34/25/17). Not my file to change; flag for the index owner.
5. **Recognition-only list.** After the resolver pass, nine el concepts are flagged "recognition
   only" in the map: `script-handwritten-forms`, `polytonic-and-older-orthography` (already in the
   index), and new: `katharevousa-texts`, `learned-forms-in-news` (grammar, need the FE-21
   exemption), `swearing-recognition-basics`, `strong-language-awareness`,
   `cypriot-greek-awareness`, `everyday-spoken-forms` (register), `slang-and-youth-lexicon`
   (vocabulary). The index owner must add the seven new ids to the el list in
   `curriculum/README.md`; until then the engine asks recall of them.
6. **Script category convention** (grammar here, pronunciation in ko/hi/ja/zh/ar) is still the
   owner's open decision (`non-latin-foundation.md` §12, decision 1).
7. **Placements to check** *(judgement)*: `vocative-case` at A1, `tag-questions-and-echoes` at
   A2, `irregular-aorists` at A2 (could be split across A1 chunks and A2), `word-order-and-focus`
   at B1, `complementiser-choice` at B2. CGL specifications were not opened today; all CGL
   placements remain [I].
8. **Swear-word content.** The app's content-safety layer, not the curriculum, holds the actual
   word list for `swearing-recognition-basics`; the owner decides whether it appears in the
   Kids product at all (recommend: never).
9. **No native review.** Every Greek label here is [I]. The two AI reviewers should check every
   form label against a reference grammar; anything they cannot settle stays open.

---

## §6 Sources

Opened today, 9 December 2026:
- FrequencyWords README (licence section): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md [V]
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE [V]
- FrequencyWords Greek list: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/el/el_50k.txt [V, downloaded and counted]
- wordfreq README (licence section, language table): https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- Leipzig Corpora Collection download of `ell_news_2023_10K` (and 2020, 2022, newscrawl 2017,
  wikipedia 2021 archives): https://downloads.wortschatz-leipzig.de/corpora/ell_news_2023_10K.tar.gz [V];
  terms pages https://wortschatz.uni-leipzig.de/en/usage and
  https://wortschatz.uni-leipzig.de/en/download/Greek returned a bot challenge [V, not read]
- kaikki.org Greek dictionary: https://kaikki.org/dictionary/Greek/index.html and https://kaikki.org/ [V; no licence wording on the pages]
- Simplemma LICENSE: https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE [V]
- UD Greek-GUD README: https://raw.githubusercontent.com/UniversalDependencies/UD_Greek-GUD/master/README.md [V]
- CGL A1 specification (resolver pass): https://www.greek-language.gr/certification/node/97.html and the syllabus publications page https://www.greek-language.gr/certification/node/13.html [V]

Computed today: `validate.py` on `curriculum/el.md`; shared-id coverage (103 of 103); token
shares and ranks from `el_50k.txt` [V computed].

Okiri documents [V-doc]: `docs/curriculum/el.md`; `docs/curriculum/can-do.md`;
`docs/curriculum/README.md`; `docs/curriculum/notes/README.md`; `docs/languages/el.md`;
`docs/content-sources/by-language/slavic-greek-turkish.md` (Greek); `docs/vocabulary-frequency-plan.md`
§1; `docs/non-latin-foundation.md`; `ios/Okiri/Models/ConceptTaxonomy.swift` (concept loading,
recognition-only flag).

From knowledge, not opened [I]: Holton, Mackridge, Philippaki-Warburton & Spyropoulos (2012),
*Greek: A Comprehensive Grammar*, 2nd ed., Routledge; Triantafyllidis, *Νεοελληνική Γραμματική*;
Arvaniti (1999, 2007); Lison & Tiedemann (2016), OpenSubtitles2016, LREC; Centre for the Greek
Language certificate levels.
