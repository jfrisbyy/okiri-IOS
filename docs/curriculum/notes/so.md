# Somali (so): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B), 9 December 2026. Written by Claude to the
standard in `docs/curriculum/notes/README.md`. **AI only:** no native speaker or Somali linguist
has reviewed the map or these notes, and none is assumed or promised. Two independent AI
reviewer passes follow in `docs/curriculum/reviews/so.md` (resolver's file, not yet written).

**Variety taught (from the map):** Standard Somali, the Northern-based standard of national
radio and TV, BBC Somali and VOA Somali, written in the official Latin alphabet of October 1972.
Benaadir (Mogadishu) forms and the dh/r spellings are accepted in grading and labelled; Maay is
a separate language, recognised at C2 only. Diaspora English mixing and the Arabic religious
formulas are taught as real usage, never required [V-doc: `docs/curriculum/so.md`, "Dialect,
orthography and the code-switching decision"].

**What was verified today (9 December 2026):**
- FineWeb-2 dataset card and licence section (ODC-By 1.0 plus Common Crawl terms), the ODC-By
  1.0 licence text and the Common Crawl terms of use, all read at the source [V];
- the FineWeb-2 `som_Latn` file listing (one test parquet of 9,993,497 bytes, one train parquet
  of 998,755,699 bytes) [V]; the test split downloaded and counted (10,523 documents, 3,233,763
  tokens, 172,573 word-form types) [V computed];
- the FLEURS dataset card licence (`cc-by-4.0`) and the `so_so` train, dev and test transcripts,
  downloaded and counted (1,996 unique sentences, 44,738 tokens, 12,352 forms) [V computed];
- three candidates that **do not** serve Somali today: the Leipzig Corpora Collection API lists
  104 corpora, none Somali, and its Somali download page returned an anti-bot challenge that was
  not circumvented [V]; FrequencyWords `content/2018/so/so_50k.txt` returned HTTP 404 [V];
  wordfreq's README lists no Somali [V]; GitHub search for a Universal Dependencies Somali
  treebank returned 0 repositories [V].

Everything else about Somali grammar and sound is [I] (Saeed 1999 and 1993, Orwin 1995, Zorc
and Osman 1993 from memory) or [V-doc] from the map and `docs/languages/so.md`. Corpus counts
below say where a form occurs; they do not verify a gloss or an analysis. Somali forms below
are morphemes, markers, particles, function words and single citation forms used as labels;
there are **no example sentences** (`can-do.md` §3).

**Map revision made in this pass:** 13 concepts added (1 A1 pronunciation, 8 A2 grammar, 4 B1
grammar), 13 example cells re-described from short sentences to labels, none re-levelled,
renamed or deleted; the map now has **219 concepts** (was 206) and passes `validate.py`
[V computed: `python3 docs/curriculum/validate.py docs/curriculum/so.md`, 9 Dec 2026].

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this pass.

### Grammar

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, description, existence, location | `waa-declarative`, `copula-ahay-present`, `adjectival-verbs-yahay`, `existential-waxaa-jira`, `location-joog-and-yaal`, `have-leeyahay` | Zero copula with *waa* and a third-person noun predicate; past *ahaa* sits in `irregular-verbs-so`. |
| G2 | Nominal marking | `noun-gender-so`, `definite-article-ka-ta`, `remote-article-kii-tii`, `subject-case-ku-tu`, `noun-plurals-so`, `plural-gender-polarity`, `genitive-possession-so`, `numbers-with-nouns`, added: `vocative-ow-ey-so` | Two genders, gender polarity in plurals, a nominative/absolutive split shown by article and pitch; no classifiers; definiteness by suffix. The vocative had no home. |
| G3 | Pronouns, pro-drop | `independent-pronouns-so`, `inclusive-exclusive-we-so`, `subject-clitics-so`, `object-clitics-so`, `possessive-suffixes-so`, `demonstratives-so`, `reflexive-is`, added: `indefinite-and-negative-pronouns-so` | Pro-drop in Somali terms: the clitic is near-obligatory, the independent pronoun optional. No third-person object clitic. |
| G4 | Verb agreement | `verb-agreement-so`, `reduced-verb-paradigm` | |
| G5 | Present / non-past | `present-general-aa`, `present-progressive-ayaa` | |
| G6 | Past / perfective | `past-simple-ay`, `past-progressive-ayay`, `past-habitual-jiray` | |
| G7 | Future | `future-doon`, `present-progressive-ayaa` (arranged plans) | |
| G8 | Aspect | `present-progressive-ayaa`, `past-progressive-ayay`, `past-habitual-jiray`, added: `already-still-yet-so` | No perfect: "already, still, not yet" by adverb. Added. |
| G9 | Negation | `negation-ma-so`, `negative-paradigms-full`, `imperative-so` (*ha*), added: `indefinite-and-negative-pronouns-so` | Negative "nobody, nothing" built from general nouns plus *-na*/*-ba* under *ma*. |
| G10 | Questions | `yes-no-questions-ma` (incl. tag *miyaa*), `question-words-so`, `focus-baa-ayaa-intro`, added: `discourse-particles-so` (*saw*) | Shared `question-intonation` left out by the map (judgement call 6); kept out, see §3 and §5. |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperative-so`, `optative-ha-and-lets`, `polite-requests` | |
| G12 | Modality | `can-want-modals`, `obligation-waa-in`, `potential-mood-show`, `conditional-lahaa`, added: `need-and-permission-so` | Need and permission had no concept. |
| G13 | Comparison | `comparatives-ka-ugu`, added: `equality-and-similarity-so` | Equality (*sida*, *la mid*) was missing. |
| G14 | Quantity | `numbers-with-nouns`, `numbers-time`, `large-numbers-and-ordinals`, added: `quantifiers-so` | |
| G15 | Space, motion, direction | `preverbal-prepositions`, `location-joog-and-yaal`, `directions-vocab`, added: `directional-soo-sii` | *soo*/*sii* are among the most frequent words in both corpora counted today (§4) and had no concept. |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-clauses-markii`, added: `time-frequency-duration-so` | |
| G17 | Coordination | `iyo-and-la-with`, `clause-linking-na-oo`, `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-markii`, `purpose-si-u`, `concessive-inkastoo`, `conditional-haddii`, `cause-and-consequence` | Cause and result are phrasing-level chunks; no separate grammar concept needed *(judgement)*. |
| G19 | Relative clauses | `relative-clauses-so`, `reduced-verb-paradigm`, `relatives-with-prepositions`, `modifier-linkers-oo-ee` | |
| G20 | Complements, reported speech, indirect questions | `in-complement-clauses`, `subordinate-verb-forms`, `reported-speech-yidhi`, added: `indirect-questions-so` | |
| G21 | Conditionals | `conditional-haddii`, `conditional-lahaa`, `counterfactual-past` | |
| G22 | Voice and valency | `impersonal-la`, `impersonal-la-formal`, `verb-derivation-classes` (causative, middle), `reflexive-is` (reciprocal), `preverbal-prepositions` (applicative-like role) | No morphological passive; impersonal *la* does the work. |
| G23 | Mood, evidentials | `optative-ha-and-lets`, `potential-mood-show`, `subordinate-verb-forms`, `conditional-lahaa` | No grammatical evidential; hearsay by *la yidhi* chunks, inside `reported-speech-yidhi` notes. |
| G24 | Non-finite forms | `verbal-nouns-so` (infinitive and verbal nouns), `future-doon`, `past-habitual-jiray`, `can-want-modals` (infinitive + auxiliary), `clause-linking-na-oo` (*oo* verb chains) | No participles as a separate class; relative verb forms fill that role. Serial verbs: N/A as a system [I]. |
| G25 | Information structure | `waa-declarative`, `focus-baa-ayaa-intro`, `focus-baa-ayaa`, `waxaa-cleft`, `information-structure-choice`, `topic-and-word-order`, `literary-word-order` | The core of Somali grammar. |
| G26 | Word formation | `word-building`, `verb-derivation-classes`, `verbal-nouns-so`, `noun-plurals-so` (partial reduplication), added: `adjective-plural-reduplication-so` | Ideophones: N/A as a taught concept; recognised inside `wordplay-and-humour` *(judgement)*. |
| G27 | Discourse particles | added: `discourse-particles-so`; `spoken-fillers` | |
| G28 | Ellipsis, cohesion | `reference-tracking-long-text`, `written-cohesion`, `remote-article-kii-tii` | |
| G29 | Honorific morphology | N/A as morphology: respect is lexical and pragmatic (`kin-and-address-terms`, `formal-register`, `vocative-ow-ey-so`) | No T/V pronoun and no honorific plural [I]. |
| G30 | Literary, archaic grammar | `alliteration-and-verse-forms`, `literary-word-order`, `rare-and-literary-lexicon`, `fine-aspect-mood-choice` | Osmanya and Wadaad's writing are culture notes, not concepts (map decision; §5 question 7). |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by | Notes |
|---|---|---|---|
| P1 | Segments, hard contrasts | `five-vowels-and-length`, `pharyngeals-c-x`, `uvular-q-and-kh`, `retroflex-dh`, `glottal-stop-apostrophe`, `geminate-consonants`, added: `diphthongs-so` | Diphthongs carry endings (*-ay*) and had no concept. |
| P2 | Stress, length, tone or pitch accent | `five-vowels-and-length`, `geminate-consonants`, `pitch-accent-so`, `vowel-harmony-so`, `pitch-in-connected-speech` | |
| P3 | Connected speech | `connected-speech-so`, `fast-colloquial-speech-so`, `pitch-in-connected-speech` | |
| P4 | Intonation | `focus-prosody-so`, `expressive-intonation`, `prosody-for-precision` | Question intonation left out by the map (questions use *ma*); noted as a recognition point in `yes-no-questions-ma` and §3. |
| P5 | Script–sound mapping | `alphabet-and-spelling-aloud`, `glottal-stop-apostrophe`, `five-vowels-and-length` | |
| P6 | Regional accents | `dh-r-variation`, `north-south-accent-recognition`, `regional-accents`, `maay-and-benaadir-recognition` | |
| V1 | Shared vocabulary ids | All shared ids of `can-do.md` §2 except `question-intonation` (left out, map judgement call 6); `clothing-vocab` moved to A2 [V computed: id comparison today] | The other ids absent from the map (`noun-class-m-wa`, `ser-vs-estar`, `tma-markers`) are language-specific examples in §2, not shared ids. |
| V2 | Lemma targets | Map "Vocabulary targets per level": ~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+ | Planning numbers; §4 gives rank bands. |
| V3 | Word formation, collocation | `word-building`, `verb-derivation-classes`, `verb-noun-collocations`, `preverbal-prepositions` (verb + preposition pairs) | |
| V4 | Culture-bound vocabulary | `family-vocab`, `kin-and-address-terms`, `camel-and-pastoral-vocab`, `clothing-vocab`, `food-drink-vocab`, `days-months-seasons`, `islamic-everyday-formulas`, `occasion-and-condolence-formulas`, `poetry-genres-vocab`, `everyday-admin-vocab` (three-part names) | |
| R1 | Address and politeness | `greetings-politeness`, `kin-and-address-terms`, `polite-requests`, `indirectness-and-face-so`, `formal-register`, added: `vocative-ow-ey-so` | |
| R2 | Spoken vs written, online | `informal-messages`, `online-comments-and-replies`, `online-tone-and-register`, `headline-news-style`, `formal-letter-conventions`, `literary-and-journalistic-register` | |
| R3 | Varieties, code-switching | `northern-standard-awareness`, `dh-r-variation`, `diaspora-english-mixing`, `code-switching-awareness-so`, `north-south-lexical-differences`, `social-meaning-of-variation` | |
| R4 | Strong language | `strong-language-awareness`, `clan-and-lineage-awareness` (sensitivity) | Recognition only. |
| S1 | Orthography | `alphabet-and-spelling-aloud`, `glottal-stop-apostrophe`, `informal-messages`, added: `standard-spelling-and-word-division-so` | Latin script; no `script-` track. Word division of fused markers had no concept. |
| S2 | Typing and input | Policy, not a concept: Somali needs only ASCII plus the apostrophe; the normaliser folds ’ and ‘ to ' (§4) | N/A as a concept *(judgement)*: nothing to learn beyond `alphabet-and-spelling-aloud`. |
| S3 | Reading aids and fading | Policy: tone/pitch is not written; the pronunciation card may show a pitch mark on the high-pitched vowel (acute, as in grammars) on cards only, never in running text; vowel length is already in the spelling | Fading N/A for running text; the card mark is an open question (§5 question 5). |

### Somali-specific concepts beyond the checklist

- **Sentence markers and focus:** `waa-declarative`, `focus-baa-ayaa-intro`, `focus-baa-ayaa`,
  `waxaa-cleft`, `information-structure-choice`, `reduced-verb-paradigm`, `headline-news-style`.
- **Clitics and the verb complex:** `subject-clitics-so`, `object-clitics-so`,
  `preverbal-prepositions`, `preposition-fusion`, `stacked-prepositions`, `impersonal-la`,
  `directional-soo-sii` (added), `reflexive-is`.
- **Nominal:** `definite-article-ka-ta` (with assimilation), `remote-article-kii-tii`,
  `subject-case-ku-tu`, `plural-gender-polarity`, `adjective-plural-reduplication-so` (added),
  `modifier-linkers-oo-ee`, `vocative-ow-ey-so` (added).
- **Sound:** `pharyngeals-c-x`, `uvular-q-and-kh`, `retroflex-dh`, `pitch-accent-so`,
  `vowel-harmony-so`, `dh-r-variation`.
- **Culture and register:** `islamic-everyday-formulas`, `kin-and-address-terms`,
  `occasion-and-condolence-formulas`, `camel-and-pastoral-vocab`, `clan-and-lineage-awareness`,
  `alliteration-and-verse-forms`, `poetry-genres-vocab`, `diaspora-english-mixing`.
- **Judged not needed as concepts:** noun classes, classifiers, serial-verb constructions,
  evidential morphology, honorific morphology, ideophones as a system, a script track [I].

---

## §2 Grammar and usage notes, per concept

Order: level, then category (grammar, vocabulary, pronunciation, phrasing, register), then map
order, with this pass's additions at the end of their category. Mastery evidence, unless a
block says otherwise: correct recognition in listening and reading items, plus at least one
correct productive use (typed or spoken) in a fresh context. Recognition-only concepts say so.
Native-language codes: en, es, zh-Hans, hi, pt-BR, fr. "Heritage" means Somali-British and
Somali-American learners who understand more than they produce. All forms [I] unless tagged.

### A1

