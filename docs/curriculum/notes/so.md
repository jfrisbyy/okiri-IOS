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

#### `noun-gender-so` · A1 · grammar
- **Form:** masculine and feminine; the bare noun rarely shows which; gender surfaces in the
  article (*-ka* against *-ta*), demonstratives, possessives and verb agreement (*t-* forms).
- **Meaning and use:** grammatical, with natural sex for people and animals; many gender pairs
  differ only in pitch (`pitch-accent-so`).
- **Typical errors:** en, zh-Hans: ignore gender; es, pt-BR, fr, hi: carry over their own noun's
  gender, which rarely matches; heritage: usually right by ear, wrong in writing.
- **Teach and test:** every noun card shows the article form (*-ka*/*-ta*), never the bare noun
  alone; test by choosing the article for a pictured noun, then a free definite answer.

#### `definite-article-ka-ta` · A1 · grammar
- **Form:** *-ka*/*-ta* with sound-conditioned variants: *-ga*, *-ha*, *-a* (masc.); *-da*,
  *-sha*, *-dha* (fem.), chosen by the noun's last sound.
- **Meaning and use:** definiteness and the carrier of gender; no indefinite article (bare noun
  = a, some). Attested *magaalada* [V-att: BBC Somali, per map].
- **Typical errors:** all: always *-ka*/*-ta* without assimilation; en, fr, es: look for a free
  article word; writing the article as a separate word.
- **Teach and test:** chunk the 20 commonest nouns with article first, then the assimilation
  table by final sound; test with fill-the-suffix and dictation; mastery = right variant on an
  unseen noun of a taught ending.

#### `independent-pronouns-so` · A1 · grammar
- **Form:** *aniga, adiga, isaga, iyada, annaga, innaga, idinka, iyaga* (with short variants
  *ani, adi* in speech).
- **Meaning and use:** standalone answers, emphasis, after *iyo*, before focus markers; not the
  normal subject marker (the clitic is).
- **Typical errors:** en, es, fr: use them where the clitic belongs; zh-Hans: drop the clitic
  because Mandarin repeats the pronoun instead.
- **Teach and test:** contrast "who? – me" answers with ordinary statements; test by choosing
  pronoun or clitic in a gap.

#### `inclusive-exclusive-we-so` · A1 · grammar
- **Form:** *annaga* (we, not you) and *innaga* (we, including you), with clitics *aannu* and
  *aynu*.
- **Meaning and use:** inclusive when the listener is part of the group; the map flags that
  Southern and diaspora speech may blur it (verify).
- **Typical errors:** the contrast is new to en, es, fr, pt-BR and hi speakers; zh-Hans
  speakers may know the northern *zánmen*/*wǒmen* split, a useful parallel.
- **Teach and test:** picture items (speaker and listener inside or outside a circle); accept
  either form in grading until the reviewers settle variation; mastery = correct choice in 4/5.

#### `waa-declarative` · A1 · grammar
- **Form:** *waa* and its fusions with subject clitics: *waan, waad, wuu, way, waannu, waynu,
  waydin*.
- **Meaning and use:** the plain statement marker when nothing is focused; one of three marker
  choices (`information-structure-choice`). Very frequent (*waa* in the top 20 forms of both
  corpora counted today [V computed, §4]).
- **Typical errors:** all: leaving the marker out; heritage: overusing *waa* where focus is
  expected.
- **Teach and test:** teach *waan* + verb as the first frame; test by restoring the missing
  marker and by choosing the fused form for a given subject.

#### `subject-clitics-so` · A1 · grammar
- **Form:** *aan, aad, uu, ay, aannu, aynu, aydin, ay*, fused onto *waa, baa, ma, in*,
  conjunctions and question words.
- **Meaning and use:** the near-obligatory subject marker; the independent pronoun is extra.
- **Typical errors:** es, pt-BR, fr: treat the clitic as optional (pro-drop transfer the wrong
  way); en: write clitic and marker apart.
- **Teach and test:** one slot at a time on a colour-coded "marker + clitic" tile; test fused
  forms by recall; mastery = right fused form in a free sentence frame.

#### `copula-ahay-present` · A1 · grammar
- **Form:** *ahay, tahay, yahay, nahay, tihiin, yihiin*; the copula is usually absent after
  *waa* with a third-person noun predicate.
- **Meaning and use:** identity and description (I am a teacher, she is tall); with adjectives
  it fuses (`adjectival-verbs-yahay`).
- **Typical errors:** en, fr, es: insert the copula everywhere; hi: put it in the wrong slot.
- **Teach and test:** introductions frame (`introducing-yourself`); test person forms by recall
  and the zero-copula case by recognition.

#### `verb-agreement-so` · A1 · grammar
- **Form:** person endings on the tense suffix: *-aa* (I, he), *-taa* (you, she), *-naa* (we),
  *-taan* (you pl.), *-aan* (they), with assimilations (*-daa*, *-saa*).
- **Meaning and use:** agreement in person, number and gender; "you" and "she" share forms.
- **Typical errors:** zh-Hans: no inflection habit; en: drops endings; all: the *t*-assimilation
  after some roots.
- **Teach and test:** paradigm grid on the most frequent verbs first; test by choosing the form
  for a subject; mastery = correct endings on 3 verbs not drilled.

#### `present-general-aa` · A1 · grammar
- **Form:** root + *-aa* + person endings.
- **Meaning and use:** habits, facts, general truths; contrasts with the progressive for now.
- **Typical errors:** en, es: use it for actions in progress; all: wrong vowel length (*-a* for
  *-aa*), which changes the form.
- **Teach and test:** daily-routine frame; minimal contrast with `present-progressive-ayaa` in
  picture items.

#### `present-progressive-ayaa` · A1 · grammar
- **Form:** root + *-ayaa* (with person endings: *-aysaa*, *-aynaa*, *-ayaan*).
- **Meaning and use:** happening now and arranged near future; very frequent in speech and news.
- **Typical errors:** confusing *-ayaa* with the focus marker *ayaa* (same shape, different
  slot); fr, es: overuse for habits.
- **Teach and test:** now-vs-usually picture pairs; test by recognition then recall of the
  ending.

#### `past-simple-ay` · A1 · grammar
- **Form:** root + *-ay* + person endings (*-tay*, *-nay*, *-teen*, *-een*).
- **Meaning and use:** completed events; the tense of posts and reports.
- **Typical errors:** all: hearing *-ay* as *-aa* (diphthong vs long vowel, `diphthongs-so`);
  en: no gender distinction for she in the past.
- **Teach and test:** "what did you do" in a family-chat frame; dictation of *-ay*/*-aa* pairs.

#### `negation-ma-so` · A1 · grammar
- **Form:** *ma* + negative verb forms: present in *-o* (*-to*, *-no*), past in *-in* for all
  persons; negative copula; answer *maya*.
- **Meaning and use:** main-clause negation; the negative past is invariant, a relief for
  learners.
- **Typical errors:** confusing negative *ma* with question *ma* (they differ in pitch and in the
  verb form that follows); keeping *waa* in a negative.
- **Teach and test:** flip affirmative frames to negative; test by choosing the verb form after
  *ma*; mastery = correct negative past and present in free answers.

#### `yes-no-questions-ma` · A1 · grammar
- **Form:** *ma* fused with clitics (*miyaad, muu, may*), the tag *miyaa*, answers *haa*/*maya*.
- **Meaning and use:** the standard yes/no question; intonation alone is not the main device
  (map judgement; the recognition point stays in §3).
- **Typical errors:** en, es, fr, pt-BR: rely on rising intonation and drop *ma*; heritage: use
  the tag only.
- **Teach and test:** question-answer pairs cut from attested captions; test by forming the
  fused question word from a given subject.

#### `focus-baa-ayaa-intro` · A1 · grammar
- **Form:** *baa*, *ayaa* after the focused phrase, as chunks in question-word questions and
  their answers.
- **Meaning and use:** marks the new or asked-about phrase; full choice at A2 and B1.
- **Typical errors:** using *waa* in answers to who/what questions; en: stressing instead.
- **Teach and test:** recognition first (find the focused word), then answer frames; productive
  mastery waits for `focus-baa-ayaa`.

#### `question-words-so` · A1 · grammar
- **Form:** *maxaa, yaa, xagee, halkee, goorma, immisa, meeqa, sidee, kee, tee*.
- **Meaning and use:** they take the focus position and fuse with focus and clitics; *yaa* is
  attested in BBC Somali headlines [V-att, per map].
- **Typical errors:** zh-Hans: leave the word in situ; en: expect inversion; all: the k/t choice
  for which.
- **Teach and test:** chunk the frequent fused forms; test listening for which question was
  asked.

#### `possessive-suffixes-so` · A1 · grammar
- **Form:** *-kayga/-tayda, -kaaga/-taada, -kiisa/-tiisa, -keeda/-teeda, -kayaga/-tayada,
  -keenna/-teenna, -kiinna/-tiinna, -kooda/-tooda*, with assimilation and short kin forms
  (*-ay*, *-aa*).
- **Meaning and use:** possession on the noun; the two "our" follow inclusive/exclusive.
- **Typical errors:** all: wrong k/t choice; heritage: short kin forms on non-kin nouns; en:
  separate word order.
- **Teach and test:** "my" with family and name first; test by suffix choice; the map flags the
  kin forms (verify).

#### `demonstratives-so` · A1 · grammar
- **Form:** *-kan/-tan* (this), *-kaas/-taas* (that), free *kan, tan, kaas, taas*, plural
  *kuwan, kuwaas*.
- **Meaning and use:** pointing in shops and directions; also as pronouns.
- **Typical errors:** k/t choice; writing as a separate word after the noun.
- **Teach and test:** market items (this one, that one); test by suffix choice and by
  recognition in audio.

#### `adjective-after-noun` · A1 · grammar
- **Form:** noun + adjective; a second adjective after *oo*; the article goes on the noun.
- **Meaning and use:** attributive description; predicative use is `adjectival-verbs-yahay`.
- **Typical errors:** en, zh-Hans, hi: adjective first; es, fr: putting the article on both.
- **Teach and test:** describe a picture with one then two adjectives; plural adjectives wait
  for `adjective-plural-reduplication-so`.

#### `numbers-with-nouns` · A1 · grammar
- **Form:** number + counted noun; *laba*, *saddex* and so on are nouns themselves; some
  feminine counted nouns take a genitive-type form (verify).
- **Meaning and use:** prices, ages, quantities.
- **Typical errors:** plural noun after the number (en, es, fr, pt-BR, hi); zh-Hans: look for a
  classifier.
- **Teach and test:** prices and family size; test number + noun recall with audio.

#### `have-leeyahay` · A1 · grammar
- **Form:** *leeyahay, leedahay, leenahay, leedihiin, leeyihiin*; negative forms; *leh* after a
  noun (having, with).
- **Meaning and use:** possession and family; *leh* builds descriptions.
- **Typical errors:** using a regular verb pattern; confusing *leh* with *la* (with).
- **Teach and test:** family-size frame; test paradigm by recall; *leh* by recognition first.

#### `location-joog-and-yaal` · A1 · grammar
- **Form:** *joog* (be at, people), *yaal* (be placed, things), *ku nool* (live in) [V-att:
  Radio Ergo, per map], *xagee* in questions.
- **Meaning and use:** where people and things are; the people/things split is the trap.
- **Typical errors:** en, es, fr, pt-BR: one verb for both; es and pt-BR: transfer *estar*.
- **Teach and test:** picture items (person vs object); test by choosing the verb.

#### `iyo-and-la-with` · A1 · grammar
- **Form:** *iyo* (and, between nouns), *la* before the verb (with someone).
- **Meaning and use:** joining nouns; clause joining waits for `clause-linking-na-oo`.
- **Typical errors:** en, es, fr: using *iyo* between clauses; using *iyo* for with.
- **Teach and test:** family and shopping lists; test *iyo* vs *la* choice.

#### `imperative-so` · A1 · grammar
- **Form:** bare root (one person), *-a*/*-ina* (plural), negative *ha* + *-in*/*-ina*
  (*ha wiiqin* attested [V-att: Hadhwanaag, per map]), irregular *kaalay*/*kaalaya*.
- **Meaning and use:** commands, instructions, signs; softened by `polite-requests`.
- **Typical errors:** using *ma* for prohibition; forgetting the plural ending.
- **Teach and test:** classroom and kitchen instructions; test by forming the prohibition.

#### `existential-waxaa-jira` · A1 · grammar
- **Form:** chunks *waxaa jira* and *baa jira*; the verb *jir*.
- **Meaning and use:** there is, there are, and "exist" in news.
- **Typical errors:** using *waa* + location; en: looking for "there".
- **Teach and test:** taught as a chunk; analysed after `waxaa-cleft`; test by recognition and
  a chunk recall.

#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** the top ~400 content lemmas of the §4 list not covered by a themed id.
- **Each entry carries:** gender with article form, plural, pitch pattern (audio), loan origin
  tag, Benaadir variant if any.
- **Frequency band:** ranks 1–1,000 (§4).
- **Teach and test:** picture and audio recognition, then recall with the article; mastery =
  recall plus correct article on 80% of a review set.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–1,000s, prices in shillings and US dollars, phone numbers, clock times, dates.
- **Each entry carries:** gender of the number noun; the time frame (*saacadda*) [I].
- **Typical errors:** all: the number noun's own gender in agreement; en: reading US dollar
  amounts in English inside a Somali frame (accepted in chat, flagged in formal items).
- **Teach and test:** listening to prices and phone numbers; mastery = 90% accuracy in dictation.

#### `family-vocab` · A1 · vocabulary
- **Scope:** close and extended kin with separate paternal and maternal words (*adeer*, *abti*,
  *eedo*, *habaryar*).
- **Each entry carries:** gender, short possessive kin form, address use.
- **Typical errors:** en, es, fr, pt-BR: one word for uncle and aunt; hi: helped by its own
  split.
- **Teach and test:** family-tree items; mastery = correct side and gender for 8 of 10 kin.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** everyday foods and drinks (*canjeero*, *shaah*, *caano*), meals, a small restaurant.
- **Each entry carries:** gender, countability, loan tag (Italian *baasto*-type loans) [I].
- **Teach and test:** picture recognition, ordering frames (`everyday-transactions`).

#### `home-vocab` · A1 · vocabulary
- **Scope:** house, rooms, furniture, everyday objects (~80 lemmas).
- **Each entry carries:** gender, plural, article form.
- **Teach and test:** picture labelling; recall with demonstratives.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colour words used as adjectives after the noun.
- **Each entry carries:** adjective plural if reduplicating.
- **Typical errors:** placing the colour before the noun (en, zh-Hans).
- **Teach and test:** picture description; mastery = colour after noun with correct article.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts with gender and plurals; feeds `health-vocab`.
- **Each entry carries:** gender, plural (several are irregular) [I].
- **Teach and test:** picture labelling and "my … hurts" chunk recognition.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** heat, rain, wind, dry spells; rain and drought are everyday talk [V-doc: map].
- **Each entry carries:** gender; link to the four seasons in `days-months-seasons`.
- **Teach and test:** weather icons; listening to a forecast clip at A2.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market (*suuq*), mosque, shop, hospital, school, bus station, money-transfer office.
- **Each entry carries:** gender, the sign spelling.
- **Teach and test:** sign reading; where-is items with `location-joog-and-yaal`.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, near, far; place nouns for in front, behind, next to.
- **Each entry carries:** which preverbal preposition it takes.
- **Teach and test:** map tasks; listening to directions.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs with masculine and feminine forms (*macallin*, feminine *macallimad*
  [I]).
- **Each entry carries:** both gender forms and plural.
- **Teach and test:** introductions frame; recall of the feminine form.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** Arabic-origin day names, Gregorian and Islamic months, the four seasons (*gu',
  xagaa, dayr, jiilaal*).
- **Each entry carries:** gender; season order and rain meaning; open question on whether the
  week is taught from Saturday (map call 12).
- **Teach and test:** calendar items; recognition of Islamic months in religious greetings.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** the ~60 most frequent adjectives (big, small, good, new, long, hot).
- **Each entry carries:** plural reduplicated form where it exists; adjectival-verb negative.
- **Teach and test:** opposites pairs; picture description.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the ~120 most frequent verbs as roots (singular command form), with irregulars
  flagged.
- **Each entry carries:** root, past 3rd person, usual preverbal preposition, derivation family.
- **Teach and test:** picture-action recall; mastery = present and past of 20 verbs.

#### `five-vowels-and-length` · A1 · pronunciation
- **Contrast:** *a e i o u* short vs long (*aa ee ii oo uu*); length changes word and ending.
- **Scored how:** transcript-only today (does ASR output match the target spelling's length);
  phoneme-level duration scoring later.
- **Minimal-pair families:** short/long pairs in roots and in endings (*-a*/*-aa*), from
  attested words only.
- **Teach and test:** listen-and-choose length first, then dictation; spelling of length is the
  writing proof.

#### `pharyngeals-c-x` · A1 · pronunciation
- **Contrast:** *c* (voiced pharyngeal) vs zero and vs *'*; *x* (voiceless pharyngeal) vs *h*.
- **Scored how:** transcript-only (c/x/h confusions change the recognised word); later
  phoneme scoring.
- **Minimal-pair families:** *x*/*h* initial pairs; *c*/vowel-initial pairs; names (*Cali*).
- **Teach and test:** throat-position animation and audio; the first item in heritage feedback.

#### `uvular-q-and-kh` · A1 · pronunciation
- **Contrast:** *q* vs *k* (further back, often voiced or fricative between vowels); *kh* in
  Arabic loans vs *x* and *h*.
- **Scored how:** transcript-only; q/k confusion counted as an error.
- **Teach and test:** listen-and-choose; fr speakers' uvular r helps.

#### `retroflex-dh` · A1 · pronunciation
- **Contrast:** *dh* (retroflex) vs *d*; between vowels often *r* in the South (accepted).
- **Scored how:** transcript-only; *dh*/*r* both accepted (`dh-r-variation`).
- **Teach and test:** hi speakers' retroflex helps; en speakers need the tongue-curl cue.

#### `glottal-stop-apostrophe` · A1 · pronunciation
- **Contrast:** presence vs absence of a glottal stop inside and at the end of words, never
  initially [V, secondary, per map]; written with an apostrophe.
- **Scored how:** not scored at launch; the apostrophe is never required in grading. Only 0.54%
  of FineWeb-2 tokens carry an apostrophe [V computed, §4], showing how often it is dropped.
- **Teach and test:** recognition in listening; spelling in formal writing only.

#### `geminate-consonants` · A1 · pronunciation
- **Contrast:** single vs double *b d g l m n r* (held longer).
- **Scored how:** transcript-only.
- **Minimal-pair families:** single/double medial consonants in attested words.
- **Teach and test:** listen-and-choose; dictation; es *rr* helps for *rr* only.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names and values of the 1972 alphabet; *c, x, q, dh, kh, sh*; doubled
  vowels; no *p, v, z* in native words.
- **Scored how:** spelling items scored by text; spelling aloud scored transcript-only.
- **Typical errors:** zh-Hans (pinyin *x, q, c*), hi (Roman-Hindi *dh*, *x*), en (*x* = ks).
- **Teach and test:** name spelling, then dictation; mastery = 90% letter accuracy.

#### `diphthongs-so` · A1 · pronunciation
- **Contrast:** *ay, aw, ey, ow, oy* as one syllable vs the long vowels *aa, ee, oo* (*-ay*
  past ending vs *-aa* present).
- **Scored how:** transcript-only; the ending contrast is what matters.
- **Typical errors:** es, fr: split into two syllables; en: diphthongise long vowels.
- **Teach and test:** listen-and-choose past vs present endings, then dictation.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, a class, a family visit.
- **Frame by label:** *magacaygu waa* + name; *waxaan ahay* + job; *ka* + place (from);
  *ku nool* + place; address terms.
- **Register boundary:** neutral; elders get address terms (`kin-and-address-terms`).
- **Teach and test:** role-play with Kiri; mastery = name, origin, residence and job given
  unprompted.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, activities, music.
- **Frame by label:** *jecel* (like, love) with noun or infinitive; *rab* (want); negative forms.
- **Teach and test:** picture preferences; mastery = like and dislike with one reason.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, shop, bus, taxi, bajaaj.
- **Frame by label:** *immisa* (how much), demonstratives, numbers, a polite opener; bargaining
  as a polite counter-offer.
- **Register boundary:** greet before asking; never a bare demand.
- **Teach and test:** shop role-play; listening to prices; mastery = complete purchase.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** family group chat, short post about what you did.
- **Frame by label:** past *-ay* forms, *jecel*, greetings, a short form with name fields.
- **Teach and test:** write 2–3 lines; graded on frame, not spelling of length (chat item).

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing a name, price, time or place to a parent or grandparent.
- **Frame by label:** numbers, place nouns, *wuxuu yidhi* chunk (recognition).
- **Teach and test:** listen, then relay the one fact; mastery = fact correct in Somali or the
  learner's language as the item specifies.

#### `greetings-politeness` · A1 · register
- **Situation:** every exchange; a greeting comes before any question or request.
- **Frame by label:** *iska warran*, *nabad*, *mahadsanid*, time-of-day greetings, leave-taking.
- **Register boundary:** expected positive reply to how-are-you; thanks to elders more formal.
- **Teach and test:** greeting exchanges cut from captions; mastery = full exchange without
  prompts.

#### `islamic-everyday-formulas` · A1 · register
- **Situation:** salaam greeting and reply, God willing, praise be to God, condolence and
  thanks formulas in ordinary speech.
- **Frame by label:** *inshaa Allaah*, *mashaa Allaah*, *alxamdulillaah* (spelling variants
  accepted).
- **Register boundary:** understood by all learners; use is optional and never required.
- **Teach and test:** recognition in clips; optional production; never scored as obligatory.

#### `kin-and-address-terms` · A1 · register
- **Situation:** addressing strangers, elders, peers.
- **Frame by label:** *walaal* (peer or stranger), *adeer* and *eedo* (older man, woman),
  *hooyo*, *aabbe* (elders).
- **Register boundary:** no polite pronoun; respect is in the term. Kiri never asks a learner's
  lineage.
- **Teach and test:** choose the term for pictured people; mastery = right term in role-play.

#### `northern-standard-awareness` · A1 · register
- **Situation:** meeting Benaadir and Northern speech in the feed.
- **Frame by label:** *yidhi*/*yiri*; dh/r; Maay named as a separate language.
- **Register boundary:** both standard-region forms accepted; Maay never graded.
- **Teach and test:** short explainer and recognition item; no productive test.

### A2

#### `subject-case-ku-tu` · A2 · grammar
- **Form:** subject article *-ku*/*-tu* (with variants *-gu, -hu, -u; -du, -shu, -dhu*) on a
  definite, non-focused subject before the verb; many nouns also change pitch.
- **Meaning and use:** marks the subject when it is not the focus; a focused subject (before
  *baa*/*ayaa*) keeps the plain *-ka*/*-ta* form.
- **Typical errors:** all: *-ka* on every subject; heritage: correct in speech, absent in
  writing; es, fr: confuse it with an object marker.
- **Teach and test:** contrast pairs (focused vs non-focused subject) from captions; test by
  choosing *-ka* or *-ku*; mastery = correct form in a two-clause story.

#### `remote-article-kii-tii` · A2 · grammar
- **Form:** *-kii/-tii* (with the same assimilations as *-ka/-ta*); subject forms *-kii/-tii*
  unchanged in writing (pitch differs) [I]. Attested *maalintii* [V-att: Caasimada, per map].
- **Meaning and use:** already mentioned, absent or past referents; the article of stories and
  news.
- **Typical errors:** en, es, fr: read it as "the" only and miss its pastness.
- **Teach and test:** story retelling; recognition in news; test the near/remote choice.

#### `noun-plurals-so` · A2 · grammar
- **Form:** *-o*, *-yaal*, *-ooyin*, partial reduplication (*buugag*), pitch-only plurals.
- **Meaning and use:** the plural is learnt with each noun; pitch-only plurals are spelled like
  the singular.
- **Typical errors:** all: adding one ending everywhere; en, es: expect -s.
- **Teach and test:** noun cards carry the plural; test by recall with audio.

#### `plural-gender-polarity` · A2 · grammar
- **Form:** many plurals take the opposite gender's article (masc. singular → *-ta*/*-da*
  plural, and the reverse).
- **Meaning and use:** affects articles and demonstratives; verbs take plural agreement.
- **Typical errors:** everyone, including es and fr speakers who know gender.
- **Teach and test:** pairs of singular/plural with article; recall test; mastery = right
  article on 5 plurals not drilled.

#### `genitive-possession-so` · A2 · grammar
- **Form:** possessed noun + article + possessor; some feminine possessors take a genitive
  ending; institution names (*Codka Mareykanka* [V-att: VOA, per map]).
- **Meaning and use:** of-phrases, names of ministries, organisations, places.
- **Typical errors:** en: possessor first; hi: postposition order.
- **Teach and test:** reading signs and outlet names; build two-noun phrases.

#### `preverbal-prepositions` · A2 · grammar
- **Form:** *u, ku, ka, la*, placed before the verb, not the noun.
- **Meaning and use:** to/for, in/on/with, from/about/than, with; each verb has habitual ones.
  *ka*, *ku* and *u* are among the five most frequent forms in both corpora [V computed, §4].
- **Typical errors:** all: putting the preposition next to the noun; en, es, fr: translating
  their own preposition choice.
- **Teach and test:** verb + preposition chunks as vocabulary; test by gap-fill; mastery = right
  preposition with 10 common verbs.

#### `object-clitics-so` · A2 · grammar
- **Form:** *i, ku, na, ina, idin*; none for him, her, them.
- **Meaning and use:** me, you, us objects before the verb.
- **Typical errors:** inventing a third-person clitic; confusing *ku* (you) with *ku* (in).
- **Teach and test:** request chunks (help me, call me); recognition then recall.

#### `preposition-fusion` · A2 · grammar
- **Form:** *ii, kuu, noo, idiin, ugu, uga, ula, kaga, kula, kala* and others.
- **Meaning and use:** prepositions fused with pronouns and each other; learnt as chunks
  (*ii sheeg*).
- **Typical errors:** writing unfused sequences; mis-segmenting in listening.
- **Teach and test:** chunk recognition in audio; produce the four most frequent request chunks.

#### `impersonal-la` · A2 · grammar
- **Form:** *la* (one, someone) and fusions *loo, lagu, laga, lala* (*loo hadlayo* [V-att:
  FLEURS]); *lagu*, *loo*, *laga* are in the top 30 FLEURS forms [V computed, §4].
- **Meaning and use:** Somali's passive equivalent; signs, rules, news.
- **Typical errors:** looking for a passive verb ending; confusing with *la* (with).
- **Teach and test:** sign and headline recognition; transform active to *la* frame.

#### `reflexive-is` · A2 · grammar
- **Form:** *is* (self, each other), *isku* (together, alike).
- **Meaning and use:** reflexive and reciprocal; *isku* also feeds `equality-and-similarity-so`.
- **Typical errors:** using an independent pronoun for self.
- **Teach and test:** picture items (wash oneself vs each other); gap-fill.

#### `past-progressive-ayay` · A2 · grammar
- **Form:** root + *-ayay* (*-aysay*, *-aynay*, *-ayeen*).
- **Meaning and use:** background actions in past stories.
- **Typical errors:** confusing with *-ayaa*; overusing in place of the simple past.
- **Teach and test:** story frames with background and event; choose form.

#### `past-habitual-jiray` · A2 · grammar
- **Form:** infinitive (*-i*, *-n*) + *jiray* forms.
- **Meaning and use:** used to; childhood, how things were.
- **Typical errors:** using the simple past for habits (es, fr have an imperfect and do better).
- **Teach and test:** "when I was a child" frame; recall.

#### `future-doon` · A2 · grammar
- **Form:** infinitive + *doonaa* (*doontaa*, *doonnaa*, *doontaan*, *doonaan*).
- **Meaning and use:** future and predictions; arranged plans often take the progressive.
- **Typical errors:** conjugating the main verb as well; confusing with *doon* (want).
- **Teach and test:** plans frame; contrast with progressive plans.

#### `optative-ha-and-lets` · A2 · grammar
- **Form:** *ha* + *-o* forms (wishes, indirect commands); *aan* + *-no* (let's).
- **Meaning and use:** blessings, wishes, suggestions; links to `occasion-and-condolence-formulas`.
- **Typical errors:** confusing optative *ha* with prohibitive *ha* + *-in*.
- **Teach and test:** suggestion role-play; recognition of blessing formulas.

#### `irregular-verbs-so` · A2 · grammar
- **Form:** prefixing verbs: be (*ahay*, past *ahaa*), say (*yidhi*/*yiri*), come (*yimid*),
  be placed (*yiil*), know (*yiqiin*), with person prefixes (*t-*, *n-*).
- **Meaning and use:** among the most frequent verbs; *yiri* outnumbers *yidhi* in FineWeb-2
  (2,765 vs 1,550) [V computed, §4], so both spellings are frequent.
- **Typical errors:** regularising with suffixes; missing the prefix change.
- **Teach and test:** paradigm chunks; recognition in reported speech.

#### `focus-baa-ayaa` · A2 · grammar
- **Form:** *baa*/*ayaa* after the focus, fused *baan, baad, buu, bay*, *ayaan, ayaad, ayuu*.
- **Meaning and use:** choosing the focused phrase. The map's claim that *ayaa* dominates
  writing is consistent with today's counts: *ayaa* 44,881 vs *baa* 940 in FineWeb-2, 693 vs 11
  in FLEURS [V computed]; the speech side waits for the clip-pool counts.
- **Typical errors:** en: stress instead of marker; focus on the verb (not possible with these).
- **Teach and test:** question-answer pairs; choose what is focused; mastery = right marker
  placement in free answers.

#### `waxaa-cleft` · A2 · grammar
- **Form:** *waxaa*/*waxa* + clitic (*waxaan, waxaad, wuxuu, waxay*); focus after the verb.
- **Meaning and use:** the normal frame for want, name, job (*waxaan rabaa*); *waxay*, *waxa*,
  *wuxuu* are top-60 forms in both corpora [V computed].
- **Typical errors:** using *waa* in these frames; *waxa*/*waxaa* spelled interchangeably
  (accepted).
- **Teach and test:** chunk at A1, analysed here; test by frame completion.

#### `clause-linking-na-oo` · A2 · grammar
- **Form:** *-na* on the first word of the second clause; *oo* between verbs and clauses with
  one subject; *laakiin*, *ama*, *mise*.
- **Meaning and use:** and, but, or between clauses; *mise* in questions.
- **Typical errors:** using *iyo* between clauses; putting *-na* on the verb.
- **Teach and test:** combine two clauses; recognition of *-na* in audio.

#### `adjectival-verbs-yahay` · A2 · grammar
- **Form:** adjective + copula fused (*-yahay*, *-tahay* and so on), with negative forms.
- **Meaning and use:** predicative adjectives (it is big); feeds feelings vocabulary.
- **Typical errors:** separate copula word; wrong negative.
- **Teach and test:** describe states; recall affirmative and negative.

#### `comparatives-ka-ugu` · A2 · grammar
- **Form:** *ka* + adjective (than), *ugu* + adjective (most); *ugu waaweyn* [V-att, per map].
- **Meaning and use:** comparison without a "more" word.
- **Typical errors:** en, es, fr: looking for more/plus/más; misplacing *ka*.
- **Teach and test:** compare two pictures; superlative in a set.

#### `can-want-modals` · A2 · grammar
- **Form:** infinitive + *kar* (can), *rab* and *doon* (want), *jecel* (like).
- **Meaning and use:** ability and desire; *ka soo bixi kara* attested [V-att: FLEURS].
- **Typical errors:** conjugating both verbs; confusing *doon* want with future *doon*.
- **Teach and test:** ability questions; recall the infinitive + *kar* frame.

#### `vocative-ow-ey-so` · A2 · grammar
- **Form:** masculine *-ow*, feminine *-ey*/*-ay* on names and address terms (verify the
  variants); blunt calling words *waryaa*, *naa* (recognition only; 5 and 52 FineWeb-2 tokens
  [V computed], so rare in writing).
- **Meaning and use:** calling someone, songs, emotional speech.
- **Typical errors:** using the bare name only (acceptable but flat); using *waryaa*/*naa* to
  strangers or elders (rude).
- **Teach and test:** recognition in clips; produce the vocative of a kin term; *waryaa*/*naa*
  never produced.

#### `indefinite-and-negative-pronouns-so` · A2 · grammar
- **Form:** *qof, wax, meel, mar, cid*; negative with *-na*/*-ba* under *ma* (*waxba* 770,
  *cidna* 146 FineWeb-2 tokens [V computed]).
- **Meaning and use:** someone, something, nobody, nothing, nowhere, never.
- **Typical errors:** en, fr, es, pt-BR: look for a negative pronoun and omit *ma*.
- **Teach and test:** answer "what did you buy? – nothing"-type items by frame; recall.

#### `quantifiers-so` · A2 · grammar
- **Form:** *dhammaan*, *oo dhan*, *kasta*, *walba*, *qaar*, *badan*, *yar*, *kuwa*.
- **Meaning and use:** all, every, some, many, few; *kasta* (3,213) and *qaar* (2,424) are
  frequent in FineWeb-2 [V computed].
- **Typical errors:** placing *kasta* before the noun; spelling *dhammaan* as *dhaman* (8 vs
  1,578 in FineWeb-2) [V computed].
- **Teach and test:** picture sets; gap-fill.

#### `directional-soo-sii` · A2 · grammar
- **Form:** *soo* (towards), *sii* (away, onwards), with prepositions (*ka soo* [V-att:
  FLEURS], *u soo*, *ku soo*); *soo* is a top-15 form in both corpora [V computed].
- **Meaning and use:** come back, bring, send, return, go on; meaning often lexicalised.
- **Typical errors:** all: dropping *soo* (meaning drifts); confusing *sii* with the verb *sii*
  (give).
- **Teach and test:** verb + *soo* chunks as vocabulary; direction pictures.

#### `equality-and-similarity-so` · A2 · grammar
- **Form:** *sida* (like, as; 167 in FLEURS [V-att and V computed]), *la mid*, *isku mid*,
  *le'eg* (verify).
- **Meaning and use:** equality and similarity alongside *ka*.
- **Typical errors:** using *ka* for equality.
- **Teach and test:** compare pictures (same/different); gap-fill.

#### `time-frequency-duration-so` · A2 · grammar
- **Form:** *mar*, *kasta*, *maalin kasta*, *muddo*, *ka hor* (ago), *ilaa* (until; since use
  verify).
- **Meaning and use:** how often and how long.
- **Typical errors:** en: "ago" before the number; misusing *ilaa*.
- **Teach and test:** routine and history questions; recall.

#### `adjective-plural-reduplication-so` · A2 · grammar
- **Form:** first-syllable reduplication on many short adjectives (*waaweyn* [V-att: BBC
  Somali; 724 FineWeb-2 tokens, V computed]).
- **Meaning and use:** adjective agreement with plural nouns.
- **Typical errors:** reduplicating every adjective; never reduplicating.
- **Teach and test:** adjective cards carry the plural; picture description of groups.

#### `need-and-permission-so` · A2 · grammar
- **Form:** *u baahan* (1,831 FineWeb-2 tokens [V computed]), *ma* + *kar* (may I), *oggol*,
  *bannaan*, *mamnuuc* (sign word; 32 tokens).
- **Meaning and use:** need, permission, allowed/forbidden.
- **Typical errors:** *baahan* without *u*; transferring "may" to the future.
- **Teach and test:** sign reading; ask-permission role-play.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** shops, quantities, change, mobile money, *xawaalad*.
- **Each entry carries:** gender; loan origin; the usual verb + preposition.
- **Teach and test:** paying scenarios; listening to amounts.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** bus, taxi, bajaaj, flights, tickets, fares.
- **Each entry carries:** gender, loan tag (English/Italian), Benaadir variant.
- **Teach and test:** booking and asking for a fare.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, pain, pharmacy, clinic.
- **Each entry carries:** gender; Arabic-origin formal vs everyday word.
- **Teach and test:** symptom description; pharmacy role-play.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** daily activities including the prayer times.
- **Each entry carries:** verb root, usual preposition, prayer-time names as recognition.
- **Teach and test:** describe a day with `present-general-aa`.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football, music, visits, weekend, family events.
- **Each entry carries:** loan tags (football terms often English).
- **Teach and test:** weekend plans; recognition in sports clips.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character.
- **Each entry carries:** adjective plural, adjectival-verb negative.
- **Teach and test:** describe a family member; politeness about appearance (avoid blunt terms).

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotions and states, many as adjectival verbs.
- **Each entry carries:** adjectival-verb paradigm note.
- **Teach and test:** how-do-you-feel items with pictures.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** animals, plants, landscape; livestock at the centre (*geel*, *ari*).
- **Each entry carries:** gender; collective vs single-animal words.
- **Teach and test:** picture recognition; feeds `camel-and-pastoral-vocab`.

#### `clothing-vocab` · A2 · vocabulary
- **Scope:** everyday and Somali garments (*garbasaar*, *guntiino*, *macawis*).
- **Each entry carries:** gender; who wears it (cultural note).
- **Teach and test:** picture recognition; shopping frames. Moved from A1 by the map.

#### `loanword-layers` · A2 · vocabulary
- **Scope:** how loans are adapted and gendered; Arabic, Italian and English layers.
- **Each entry carries:** origin tag; adapted spelling (*p* → *b*, *v* → *f*).
- **Teach and test:** guess-the-origin items; recognition of adapted spellings.

#### `pitch-accent-so` · A2 · pronunciation
- **Contrast:** high pitch on the last or second-last mora by grammatical role: gender pairs,
  singular/plural, subject/object [I]; scholars debate tone vs pitch accent [V, secondary, map].
- **Scored how:** not scored at launch; the card plays the pattern; recognition items only.
- **Minimal-pair families:** masc./fem. pairs, sing./pl. pairs, from attested audio only.
- **Teach and test:** listen-and-choose (which one is the woman?); zh-Hans speakers warned that
  pitch is grammatical, not lexical per syllable.

#### `vowel-harmony-so` · A2 · pronunciation
- **Contrast:** front vs back vowel quality across a word, unwritten. **Recognition only.**
- **Scored how:** never scored.
- **Teach and test:** awareness note and listening examples; no item demands it.

#### `dh-r-variation` · A2 · pronunciation
- **Contrast:** intervocalic *dh* (North) vs *r* (much of the South): *yidhi*/*yiri* (1,550 vs
  2,765), *odhan*/*oran* (224 vs 175) in FineWeb-2 [V computed].
- **Scored how:** both accepted in speech and spelling at every level.
- **Teach and test:** recognition of both; Okiri's text uses *dh* (map policy).

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and messages.
- **Frame by label:** *iyo*, *-na*, *laakiin*, *kadib*, *maxaa yeelay*, *sidaas darteed*.
- **Teach and test:** join sentence pairs; recognition in a short story.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, suggesting, accepting, declining, fixing time and place.
- **Frame by label:** *aan* + *-no*, *ma* questions, *inshaa Allaah* as soft acceptance.
- **Register boundary:** refusals are softened (`indirectness-and-face-so` at B1).
- **Teach and test:** role-play; mastery = arrange a meeting with time and place.

#### `online-transactions` · A2 · phrasing
- **Situation:** mobile money, transfer companies, ticket booking.
- **Frame by label:** confirmation words, numbers, sender/receiver names.
- **Teach and test:** read a confirmation SMS-style text (Okiri-written, not invented dialogue).

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the gist of a notice, voice note or announcement.
- **Frame by label:** *wuxuu yidhi*, *waxay sheegtay*, connectors.
- **Teach and test:** listen and relay the main point.

#### `group-task-language` · A2 · phrasing
- **Situation:** dividing a simple task in a group.
- **Frame by label:** let's (*aan* + *-no*), what do you think (*ka qab* in a *maxaa* question;
  verify), *adigu* + task.
- **Teach and test:** group task simulation with Kiri.

#### `polite-requests` · A2 · register
- **Situation:** asking for things in shops, offices, families.
- **Frame by label:** *fadlan*, *ii* + verb, *ma* question, address terms.
- **Register boundary:** bare imperatives to elders are rude.
- **Teach and test:** request role-play; mastery = polite request with address term.

#### `informal-messages` · A2 · register
- **Situation:** chat and voice notes.
- **Frame by label:** shortened greetings, single for double vowels (*aya* for *ayaa*: 214 vs
  44,881 in FineWeb-2, 10 vs 693 in FLEURS [V computed]), dropped apostrophes, English words.
- **Register boundary:** accepted in chat items; flagged in formal items from B1.
- **Teach and test:** read real-style chat (Okiri-written labels, not invented dialogue); write
  short messages.

#### `occasion-and-condolence-formulas` · A2 · register
- **Situation:** death, Eid, Ramadan, wedding, birth.
- **Frame by label:** *Allaha u naxariisto* and the expected replies; Eid wishes.
- **Register boundary:** condolence formulas are fixed; humour never.
- **Teach and test:** match formula to occasion; produce the condolence formula.

#### `diaspora-english-mixing` · A2 · register
- **Situation:** diaspora vlogs and family talk.
- **Frame by label:** English roots with Somali articles and verb endings.
- **Register boundary:** accepted, never required; not in formal items.
- **Teach and test:** recognition and reassurance for heritage learners; Somali equivalents
  taught alongside.

### B1

#### `relative-clauses-so` · B1 · grammar
- **Form:** head noun with article + clause with no relative pronoun; the verb takes its
  relative (reduced) form; attested *qoysas ku nool* [V-att: Radio Ergo, per map].
- **Meaning and use:** who, which, that; everywhere in news and radio.
- **Typical errors:** en, es, fr, pt-BR: look for a relative word; putting the article on the
  verb.
- **Teach and test:** headline reading; combine two clauses; mastery = correct relative with
  subject and object gaps.

#### `reduced-verb-paradigm` · B1 · grammar
- **Form:** fewer person/gender distinctions when the subject is focused or relativised (e.g.
  third-person feminine merges with masculine in some forms) [I, verify per tense].
- **Meaning and use:** the verb form after *baa*/*ayaa* subjects and in relatives and headlines.
- **Typical errors:** full agreement where reduced is required; heritage learners usually right
  by ear.
- **Teach and test:** contrast pairs; recognition first, then gap-fill.

#### `in-complement-clauses` · B1 · grammar
- **Form:** *in* + clitic (*inaan, inaad, inuu, inay*); *in* is a top-10 form and *inay*,
  *inuu*, *inaad* top-60 in both corpora [V computed].
- **Meaning and use:** that-clauses after say, want, know, think.
- **Typical errors:** dropping *in*; main-clause verb forms inside.
- **Teach and test:** opinion and report frames; gap-fill.

#### `subordinate-verb-forms` · B1 · grammar
- **Form:** subordinate endings in *-o* (present), and the related forms after *in, haddii, si,
  ha*.
- **Meaning and use:** every embedded clause uses them.
- **Typical errors:** main-clause *-aa* inside subordinate clauses.
- **Teach and test:** contrast main vs subordinate; mastery = correct form in 3 clause types.

#### `conditional-haddii` · B1 · grammar
- **Form:** *haddii* + subordinate verb; *haddii kale* (otherwise).
- **Meaning and use:** real conditions.
- **Typical errors:** future in the if-clause (es, fr, en "will").
- **Teach and test:** if-then frames; listening.

#### `conditional-lahaa` · B1 · grammar
- **Form:** infinitive + *lahaa* (would, would have).
- **Meaning and use:** hypotheticals and polite wishes.
- **Typical errors:** conjugating the main verb.
- **Teach and test:** wishes frame; recognition in drama clips.

#### `time-clauses-markii` · B1 · grammar
- **Form:** *markii* (when, past), *marka* (when, whenever; attested [V-att: FLEURS]), *ka hor*,
  *kadib*, *ilaa*.
- **Meaning and use:** sequencing events.
- **Typical errors:** *marka* for one past event; *markii* for habits.
- **Teach and test:** story sequencing; gap-fill.

#### `reported-speech-yidhi` · B1 · grammar
- **Form:** quotation with *yidhi*/*yiri*; indirect with *sheeg* + *in* (*sheegtay in*
  [V-att: Hiiraan]); *sheegay* is a top-30 FineWeb-2 form [V computed]; no back-shift.
- **Meaning and use:** news and gossip; hearsay *la yidhi* chunks.
- **Typical errors:** back-shifting tenses (en, es, fr).
- **Teach and test:** news summary; transform quote to report.

#### `obligation-waa-in` · B1 · grammar
- **Form:** *waa in* + clitic + subordinate verb (*waa inaad*); *waa in la*; *khasab*.
- **Meaning and use:** must, have to.
- **Typical errors:** main-clause verb after *waa in*.
- **Teach and test:** rules and advice; gap-fill.

#### `purpose-si-u` · B1 · grammar
- **Form:** *si* + clitic + *u* + subordinate verb; *si* for manner.
- **Meaning and use:** so that, in order to; *si* is a top-20 form [V computed].
- **Typical errors:** dropping *u*; infinitive transfer from en, es, fr.
- **Teach and test:** reasons for actions; gap-fill.

#### `verb-derivation-classes` · B1 · grammar
- **Form:** plain verbs; causatives (*-i*, *-si*); middle *-o* verbs (*bar* teach / *baro*
  learn); inchoatives from adjectives (*-aw*).
- **Meaning and use:** verb families; middle verbs carry "for oneself".
- **Typical errors:** confusing *bar*/*baro*; treating each verb as unrelated.
- **Teach and test:** family grids; choose teach/learn type pairs.

#### `verbal-nouns-so` · B1 · grammar
- **Form:** infinitive (*-i*, *-n*) and verbal-noun endings (*-id*, *-is*, *-n*) [I].
- **Meaning and use:** subjects and objects; heavy in news.
- **Typical errors:** using a finite verb where a noun is needed.
- **Teach and test:** headline recognition; nominalise frames.

#### `negative-paradigms-full` · B1 · grammar
- **Form:** negatives of progressive, habitual, future, conditional; *aan* in subordinate
  negatives.
- **Meaning and use:** full negation across tenses.
- **Typical errors:** *ma* in subordinate clauses; wrong negative ending.
- **Teach and test:** flip items across tenses; mastery = correct negatives in 4 tenses.

#### `information-structure-choice` · B1 · grammar
- **Form:** *waa* vs *baa*/*ayaa* vs *waxaa* by what is new.
- **Meaning and use:** the choice that makes speech sound Somali.
- **Typical errors:** heritage: *waa* everywhere; en: always *waxaa*.
- **Teach and test:** context-question-answer triples from captions; choose the marker;
  graded at the marker level (map grading note 3).

#### `already-still-yet-so` · B1 · grammar
- **Form:** *weli* (still, yet; 1,253 FineWeb-2 tokens [V computed]), *hore*/*horay*,
  *dhowaan* (393), *hadda*.
- **Meaning and use:** perfect-like meanings without a perfect tense.
- **Typical errors:** en, es, fr, pt-BR: look for a perfect; *weli* with an affirmative for
  "already".
- **Teach and test:** timeline items; recognition then recall.

#### `indirect-questions-so` · B1 · grammar
- **Form:** relative heads (*meesha*, *waxa*, *qofka*, *goorta*) + relative clause; whether with
  *haddii* or *in* (verify).
- **Meaning and use:** I don't know where, ask whether.
- **Typical errors:** keeping the direct question word and marker inside.
- **Teach and test:** transform direct to indirect; recognition in interviews.

#### `discourse-particles-so` · B1 · grammar
- **Form:** *bal* (405 FineWeb-2 tokens), *dee* (41), *saw* (27), *haye*, *haa* [V computed];
  all rare in written text, so the inventory and force come from clip-pool captions.
- **Meaning and use:** soften, urge, seek agreement, back-channel.
- **Typical errors:** overuse; *dee* to elders can sound pushy (verify).
- **Teach and test:** recognition in clips first; one productive use in chat items.

#### `standard-spelling-and-word-division-so` · B1 · grammar
- **Form:** doubled vowels, fused markers as one word (*waan, buu, loo, ugu*), hyphenated
  compounds (*Af-Soomaali*), apostrophe kept.
- **Meaning and use:** the target in formal writing from B1.
- **Typical errors:** single vowels (*aya*), split clitics, dropped apostrophes (all frequent in
  web text [V computed]).
- **Teach and test:** proofread items; formal writing scored on these; chat items exempt.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** workplace, school, university, exams.
- **Each entry carries:** gender; Arabic- vs English-origin variants (diaspora vs Horn).
- **Teach and test:** CV and timetable items.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, apps, internet; Somali coinages next to English loans.
- **Each entry carries:** both forms; which is more frequent (from the §4 list).
- **Teach and test:** recognition of both; production of either accepted.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, rooms, rent, utilities, repairs, neighbours.
- **Each entry carries:** gender, verb + preposition.
- **Teach and test:** rental ad reading (Okiri-written labels).

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** forms, ID, passports, offices, fees; three-part Somali names on forms.
- **Each entry carries:** formal vs everyday term.
- **Teach and test:** fill a form; explain name order.

#### `false-friends` · B1 · vocabulary
- **Scope:** loans whose meaning shifted (English, Arabic, Italian), keyed by native language.
- **Each entry carries:** source-language sense vs Somali sense.
- **Teach and test:** choose the Somali meaning.

#### `camel-and-pastoral-vocab` · B1 · vocabulary
- **Scope:** camels and ages, herds, wells, grazing, moves.
- **Each entry carries:** gender; collective forms; proverb links.
- **Teach and test:** recognition in news on drought and livestock; poetry later.

#### `large-numbers-and-ordinals` · B1 · vocabulary
- **Scope:** thousands, millions, ordinals (*-aad*: *saddexaad* [V-att, per map]),
  percentages, years.
- **Each entry carries:** ordinal form.
- **Teach and test:** news numbers dictation.

#### `connected-speech-so` · B1 · pronunciation
- **Contrast:** clitic fusion (*waan*, *buu*, *loo*), vowel merging across word edges,
  shortening in fast speech.
- **Scored how:** listening only; transcript-only for production.
- **Teach and test:** segmenting items (how many words?); dictation of fused forms.

#### `north-south-accent-recognition` · B1 · pronunciation
- **Contrast:** Northern (Hargeisa, Djibouti) vs Benaadir; Kenyan and Ethiopian Somali.
  **Recognition only.**
- **Scored how:** never penalised.
- **Teach and test:** which-region items from labelled clips.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor, stalling, softening.
- **Frame by label:** inventory from attested captions only (verify); links to
  `discourse-particles-so`.
- **Teach and test:** recognition; one productive use in speaking tasks.

#### `idioms` · B1 · phrasing
- **Situation:** frequent fixed expressions, many pastoral.
- **Frame by label:** attested captions only (map grading note 6).
- **Teach and test:** match idiom to meaning; never invented.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story or plot.
- **Frame by label:** past forms, *-kii/-tii*, *markii*, *kadib*.
- **Teach and test:** retell a clip; mastery = 5-event retelling with connectors.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving a view with reasons.
- **Frame by label:** *qab* + *in* (think that), *aniga ahaan* (verify), *raacsan* (agree;
  verify).
- **Teach and test:** opinion prompts; mastery = view plus reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why and what follows.
- **Frame by label:** *maxaa yeelay*, *sababtoo ah*, *waayo*, *sidaas darteed*.
- **Teach and test:** connect cause and effect pairs.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** explaining a problem, asking for a fix.
- **Frame by label:** polite openers, *dhibaato* (problem), request forms.
- **Register boundary:** indirect, never blunt with elders or officials.
- **Teach and test:** service role-play.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans and hopes.
- **Frame by label:** future *doon*, *waxaan rabaa in*, *inshaa Allaah*.
- **Teach and test:** talk about next year.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** commenting on posts and videos.
- **Frame by label:** chat spelling accepted; reply frames.
- **Teach and test:** write a reply; recognition of tone.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a short news item.
- **Frame by label:** *sheeg* + *in*, connectors.
- **Teach and test:** read then summarise in 2–3 lines.

#### `checking-understanding` · B1 · phrasing
- **Situation:** repeating back, asking do you mean.
- **Frame by label:** *ma* questions, the verb *ula jeed* (mean) inside one (verify).
- **Teach and test:** clarification role-play.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between an elder and an English-speaking relative.
- **Frame by label:** reported speech, address terms.
- **Register boundary:** respect to the elder in both directions.
- **Teach and test:** mediation task.

#### `formal-register` · B1 · register
- **Situation:** news, offices, public speech.
- **Frame by label:** *Mudane*, *Marwo*, Arabic-origin formal words, full forms, *ayaa*.
- **Teach and test:** register-matching items.

#### `indirectness-and-face-so` · B1 · register
- **Situation:** refusing, giving bad news.
- **Frame by label:** softeners, *inshaa Allaah* as non-commitment, address terms.
- **Teach and test:** read indirect answers correctly; produce a soft refusal.

#### `formal-letter-conventions` · B1 · register
- **Situation:** applications, requests, complaints.
- **Frame by label:** openings and closings (*Ujeeddo* subject line; *Mahadsanid*) (verify).
- **Teach and test:** write a short formal email.

### B2

#### `headline-news-style` · B2 · grammar
- **Form:** subject + *oo* + reduced verb (attested headlines [V-att: Caasimada, Hiiraan, per
  map]); heavy *ayaa*; *la* passives; verbal nouns.
- **Meaning and use:** the shape of Somali headlines and bulletins.
- **Typical errors:** reading *oo* as "and"; missing the reduced verb.
- **Teach and test:** headline paraphrase; mastery = 8/10 headlines glossed correctly.

#### `relatives-with-prepositions` · B2 · grammar
- **Form:** relative clauses with the gap kept by a preverbal preposition (*ku*, *ka*, *u*,
  *la*).
- **Meaning and use:** the house I live in, the pen I wrote with.
- **Typical errors:** dropping the preposition.
- **Teach and test:** combine clauses; recognition in news.

#### `concessive-inkastoo` · B2 · grammar
- **Form:** *inkastoo* (567 FineWeb-2 tokens [V computed]), *xitaa haddii*.
- **Meaning and use:** although, even if.
- **Typical errors:** main-clause verb forms after *inkastoo*.
- **Teach and test:** concession frames.

#### `counterfactual-past` · B2 · grammar
- **Form:** *haddii* + *lahaa* in both clauses.
- **Meaning and use:** if only, regrets.
- **Teach and test:** regret prompts; recognition in drama.

#### `stacked-prepositions` · B2 · grammar
- **Form:** two-preposition clusters and fusions with *la* and object clitics.
- **Meaning and use:** long verb complexes in news and talk.
- **Typical errors:** wrong order; unfused sequences.
- **Teach and test:** segmenting items; gap-fill.

#### `modifier-linkers-oo-ee` · B2 · grammar
- **Form:** *oo* and *ee* linking nouns to adjectives, relatives and appositions; both are
  top-10 forms [V computed].
- **Meaning and use:** the choice signals restrictive vs non-restrictive or other nuance (map:
  analysis [I]).
- **Teach and test:** recognition first; choose linker in context.

#### `topic-and-word-order` · B2 · grammar
- **Form:** fronted topics, phrases moved around the verb.
- **Meaning and use:** long-sentence information flow.
- **Teach and test:** reorder items; recognition in speeches.

#### `potential-mood-show` · B2 · grammar
- **Form:** *show* and the potential forms (verify).
- **Meaning and use:** perhaps, might; recognition at B2, production from C1.
- **Teach and test:** recognition only at B2.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and online news (*wararka* [V-att: Hiiraan, per map]).
- **Each entry carries:** formal vs everyday form.
- **Teach and test:** news recognition.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, parliament, federal member states, elections, security, humanitarian
  terms.
- **Each entry carries:** neutral wording for every polity (`docs/languages/so.md` §6).
- **Teach and test:** news gist items.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** trade, remittances, livestock export, prices, jobs.
- **Teach and test:** economic news recognition.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** drought (*abaar*), rainfall, climate, health, agriculture.
- **Teach and test:** reports on drought and health.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** songs, theatre, poetry, film, genre names (*hees*, *gabay*).
- **Teach and test:** cultural programme recognition.

#### `word-building` · B2 · vocabulary
- **Scope:** agent, abstract and place nouns; verb families.
- **Each entry carries:** derivation link.
- **Teach and test:** derive and recognise.

#### `arabic-loan-layer` · B2 · vocabulary
- **Scope:** Arabic-origin religion, law, administration, education words and Somali
  near-synonyms.
- **Each entry carries:** origin, register.
- **Teach and test:** register choice items.

#### `focus-prosody-so` · B2 · pronunciation
- **Contrast:** pitch and stress on the focused phrase; list and unfinished melodies.
- **Scored how:** not scored at launch; recognition.
- **Teach and test:** which-word-is-focused listening items.

#### `pitch-in-connected-speech` · B2 · pronunciation
- **Contrast:** hearing subject, plural and gender pitch at normal speed.
- **Scored how:** recognition only at launch.
- **Teach and test:** listen-and-choose from natural clips.

#### `argument-connectors` · B2 · phrasing
- **Situation:** structured argument.
- **Frame by label:** *sidoo kale*, *balse*, *dhanka kale* (verify), *intaa* … *dheer* as a chunk (verify).
- **Teach and test:** connect argument points.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** although, despite, whereas.
- **Frame by label:** *inkastoo*, *balse*, *halka*.
- **Teach and test:** contrast prompts.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting reactions, building on ideas.
- **Teach and test:** discussion simulation with Kiri.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** tentative claims.
- **Frame by label:** *show*, *u eg* (seem, look like; verify), conditional.
- **Teach and test:** hedge a claim.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group threads, misunderstandings.
- **Teach and test:** reply in a thread.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagree and keep face.
- **Register boundary:** never blunt to elders; address terms soften.
- **Teach and test:** disagreement role-play.

#### `reformulating` · B2 · phrasing
- **Situation:** clearing misunderstanding.
- **Frame by label:** *si kale* (in another way) as a chunk head (verify), restating.
- **Teach and test:** restate a statement.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on detailed arguments.
- **Teach and test:** mediation of a talk.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** introduce, develop, conclude.
- **Teach and test:** short structured talk.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb-noun pairs differing from the learner's language.
- **Frame by label:** from the §4 list's collocation pass (attested only).
- **Teach and test:** choose the verb for a noun.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, minutes, official email.
- **Teach and test:** write a short report; formal spelling scored.

#### `north-south-lexical-differences` · B2 · register
- **Situation:** everyday words differing by region; English and Italian loan layers.
- **Frame by label:** pairs from the clip pool (verify list).
- **Register boundary:** both accepted.
- **Teach and test:** recognition of both forms.

#### `code-switching-awareness-so` · B2 · register
- **Situation:** where mixing fits and where it does not.
- **Teach and test:** judge appropriateness in clips.

#### `clan-and-lineage-awareness` · B2 · register
- **Situation:** lineage references in news and talk. **Recognition only.**
- **Register boundary:** asking clan is sensitive; Kiri never asks; never produced.
- **Teach and test:** recognition and explanation items only.

### C1

#### `reference-tracking-long-text` · C1 · grammar
- **Form:** *-kii/-tii*, demonstratives, clitics instead of repeated nouns.
- **Meaning and use:** clarity over long text.
- **Teach and test:** resolve references in long news; write with pronoun tracking.

#### `literary-word-order` · C1 · grammar
- **Form:** fronting, inversion, freer order in prose, song, oratory.
- **Meaning and use:** literary effect; recognition and limited production.
- **Teach and test:** paraphrase literary lines (from cited texts only).

#### `impersonal-la-formal` · C1 · grammar
- **Form:** *la* passives and verbal nouns in official statements.
- **Teach and test:** convert plain to official style; recognition in reports.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic and specialised standard Somali.
- **Each entry carries:** origin and register.
- **Teach and test:** reading academic text.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *maahmaah* in speech, media and writing, and their allusions; attested sources
  only (map grading note 6).
- **Teach and test:** match proverb to situation; explain.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** Somali, Arabic-origin and English-origin near-synonyms.
- **Teach and test:** choose by register and meaning.

#### `poetry-genres-vocab` · C1 · vocabulary
- **Scope:** *gabay*, *geeraar*, *jiifto*, *buraambur*, *hees* and the talk about poets.
- **Teach and test:** genre recognition in recitals.

#### `youth-and-diaspora-slang` · C1 · vocabulary
- **Scope:** current youth slang in the Horn and the diaspora. **Recognition only.**
- **Teach and test:** recognition from attested captions; never graded as production.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, doubt, emphasis; expressive lengthening.
- **Scored how:** recognition only at launch.
- **Teach and test:** identify attitude in clips.

#### `fast-colloquial-speech-so` · C1 · pronunciation
- **Contrast:** fast overlapping speech in talk shows, comedy, vlogs.
- **Scored how:** listening comprehension only.
- **Teach and test:** gist and detail from fast clips.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading and countering at length.
- **Teach and test:** debate simulation.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining proverbs, poems, customs to outsiders and diaspora relatives.
- **Teach and test:** mediation tasks.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** fluent idiom use in conversation.
- **Teach and test:** idiom use in role-play (attested idioms only).

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** indirect criticism, understatement.
- **Teach and test:** detect irony in clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Teach and test:** moderation simulation.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** *sheeko* conventions and anecdotes; openings and closings of tales from cited
  collections only.
- **Teach and test:** retell a story with conventions.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining long sources.
- **Teach and test:** written synthesis of two news reports.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, double meanings, comic registers; ideophones recognised here.
- **Teach and test:** explain a joke from a clip.

#### `written-cohesion` · C1 · phrasing
- **Situation:** connectors, reference, paragraphing in long text.
- **Teach and test:** write a structured essay; standard spelling scored.

#### `register-switching` · C1 · register
- **Situation:** formal, everyday and mixed Somali.
- **Teach and test:** rewrite in another register.

#### `online-tone-and-register` · C1 · register
- **Situation:** adapting tone online.
- **Teach and test:** rewrite a post for another audience.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults, curses, taboo words and their force. **Recognition only.**
- **Register boundary:** learners are told not to use them; items never quote them as models.
- **Teach and test:** force-rating recognition items from attested captions only.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** novel, short story, editorial, broadcast news.
- **Teach and test:** identify register; summarise.

#### `religious-register-recognition` · C1 · register
- **Situation:** sermons, religious programmes, quoted Arabic. **Recognition only.**
- **Register boundary:** treated with respect; never parodied.
- **Teach and test:** recognition items only.

### C2

#### `alliteration-and-verse-forms` · C2 · grammar
- **Form:** one alliterating sound through a whole poem, metre, poetic licence. **Recognition
  only** (needs the FE-21 recognition-only grammar exemption, map grading note 1).
- **Meaning and use:** classical verse analysis.
- **Teach and test:** identify the alliterating sound and genre in cited public-domain or
  licensed texts.

#### `maay-and-benaadir-recognition` · C2 · grammar
- **Form:** Benaadir grammar and vocabulary; Maay forms as a separate language. **Recognition
  only** (FE-21 exemption).
- **Meaning and use:** understanding Southern speech.
- **Teach and test:** recognition from labelled clips; never graded as error.

#### `fine-aspect-mood-choice` · C2 · grammar
- **Form:** all tenses, moods and focus constructions.
- **Meaning and use:** exact stance and emphasis under pressure.
- **Teach and test:** choose between near-equivalent forms and justify.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation of near-synonyms and loans.
- **Teach and test:** rank by connotation.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary, archaic, pastoral, poetic words; beyond the web-corpus range (§4).
- **Teach and test:** recognition in cited verse.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** pitch, stress and timing for fine meaning.
- **Scored how:** not scored at launch.
- **Teach and test:** listening discrimination.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** Northern, Benaadir, Djibouti, Ethiopian Somali Region, Kenyan Somali, Somali of
  Maay speakers. **Recognition only.**
- **Teach and test:** accent identification from labelled clips.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to proverbs, poems, songs.
- **Teach and test:** explain allusions in clips.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding towards agreement.
- **Teach and test:** mediation simulation.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony of a text.
- **Teach and test:** written analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise degree and qualification.
- **Teach and test:** rewrite with finer qualification.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reviews, reports, speeches, verse forms.
- **Teach and test:** genre identification and short production in prose genres.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming misunderstandings online, including regional and political friction.
- **Register boundary:** neutral across polities (`docs/languages/so.md` §6).
- **Teach and test:** de-escalation simulation.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth restructuring.
- **Teach and test:** speaking tasks with interruption.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what Northern, Southern, mixed, Arabic-heavy and slang speech signal.
- **Teach and test:** discussion and analysis items.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** parliamentary, legal, diplomatic Somali.
- **Teach and test:** recognition and formal summary.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between regions, generations and the diaspora.
- **Teach and test:** mediation tasks.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless tagged; V, secondary = Wikipedia articles read by the map on 8 December]:
- **Consonants:** *b t d dh k g q ' f s sh kh x c h j m n l r w y*; 21 consonant letters with the
  digraphs [V, secondary, per map]. *c* voiced pharyngeal, *x* voiceless pharyngeal, *q* uvular
  (stop or voiced fricative between vowels), *dh* retroflex (often *r* between vowels in the
  South), *kh* velar/uvular fricative in Arabic loans, *'* glottal stop (never word-initial
  [V, secondary]). No native *p, v, z* [V, secondary]; loans adapt *p* → *b*, *v* → *f* [I].
- **Gemination:** double *bb dd gg ll mm nn rr* contrastive.
- **Vowels:** five qualities, each short or long (written double); a front/back harmony
  quality on each vowel, unwritten [V, secondary]; diphthongs *ay, aw, ey, ow, oy*.
- **Pitch:** phonemic and grammatical; analysed as pitch accent or tone [V, secondary]. It
  distinguishes gender pairs, singular/plural and subject/object forms [I]. Not written.
- **Stress:** not taught separately from pitch *(judgement, map)*.

**Hard contrasts per native language** [I]:

| Native | Hard for them | Concept ids |
|---|---|---|
| en | *c*, *x* (vs *h*), *q*, *dh*; vowel length (English reduces final vowels that carry endings); geminates; pitch as grammar | `pharyngeals-c-x`, `uvular-q-and-kh`, `retroflex-dh`, `five-vowels-and-length`, `geminate-consonants`, `pitch-accent-so` |
| es | pharyngeals; length (same five qualities, an advantage); diphthongs as one syllable | `pharyngeals-c-x`, `five-vowels-and-length`, `diphthongs-so` |
| zh-Hans | pinyin letter values (*x, q, c*); voiced *b d g*; geminates; pitch is grammatical, not per syllable | `alphabet-and-spelling-aloud`, `pitch-accent-so`, `geminate-consonants` |
| hi | pharyngeals; Roman-Hindi *dh*/*x* habits; retroflex *dh* is an advantage | `pharyngeals-c-x`, `alphabet-and-spelling-aloud`, `retroflex-dh` |
| pt-BR | vowel reduction and nasal vowels to suppress; pharyngeals; *dh* | `five-vowels-and-length`, `pharyngeals-c-x`, `retroflex-dh` |
| fr | no length contrast; pharyngeals (French uvular r is not *x*); uvular r helps *q* | `five-vowels-and-length`, `pharyngeals-c-x`, `uvular-q-and-kh` |
| heritage | *c*/*x*/*q*/*dh* replaced by English sounds; length in writing; focus markers by ear but not in writing | `pharyngeals-c-x`, `standard-spelling-and-word-division-so` |

**Connected speech** (`connected-speech-so`, `fast-colloquial-speech-so`): marker + clitic
fusion (*waa* + *aan*, *baa* + *uu*, *la* + *u*), preposition fusion (`preposition-fusion`),
vowel merging at word edges, shortened fast forms [I]. Spelling writes many fusions as one
word, which helps segmentation.

**Intonation:** yes/no questions are marked by *ma* and the tag *miyaa*, so the map left out
`question-intonation` (judgement call 6). Intonation-only questions in casual speech are
recognised inside `yes-no-questions-ma` and `expressive-intonation`; if the clip pool shows
them to be frequent, the shared id is added back at A1 (§5 question 4). Focus prosody
(`focus-prosody-so`), emotion (`expressive-intonation`) and fine prosody
(`prosody-for-precision`) are recognition-first.

**Script–sound mapping (1972 alphabet):**

| Letter(s) | Sound [I] | Learner traps |
|---|---|---|
| *c* | voiced pharyngeal | read as k or s; dropped |
| *x* | voiceless pharyngeal | read as ks (en) or h |
| *q* | uvular stop/fricative | read as k or as pinyin q |
| *dh* | retroflex d (r between vowels in the South) | read as English th |
| *kh* | velar/uvular fricative | merged with *x* or *h* |
| *sh* | as English sh | — |
| *'* | glottal stop | ignored; often missing in text (0.54% of FineWeb-2 tokens carry it [V computed]) |
| *aa ee ii oo uu* | long vowels | written single in chat (*aya* for *ayaa*) |
| *g* | always hard | soft g from en, fr, es, pt |
| *j* | as English j | Spanish j |

**ASR and TTS today** [V-doc: `docs/languages/so.md` §4 and the map]: captions and learner
recognition are the weak leg. Routes named there: Omnilingual `som_Latn` (Apache-2.0), MMS `som`
(pre-commercial only); Azure's pronunciation assessment has no Somali locale [V-doc: map, read
8 December]. Consequences:
- pronunciation feedback is **transcript-only** at launch: a *c*/*x*/*h* or *q*/*k* confusion
  that changes the recognised word is an error; length errors show only when the ASR spells
  length (unreliable, since its training text spells length inconsistently [V computed, §4]);
- pitch and harmony are **never scored at launch**; the card plays a Northern standard model
  and a Benaadir alternative for recognition concepts;
- later forced alignment could score pharyngeals, length and gemination; pitch scoring needs a
  pitch-annotated set that does not exist [I].

**What the pronunciation card must show:** the standard spelling with doubled vowels and the
apostrophe; a Northern standard recording; the Benaadir variant where it differs (*dh*/*r*);
the plural and gender partner when pitch separates them (audio, plus an optional high-pitch
mark on the card only, §5 question 5); the one sound to watch for the learner's native
language; never a TTS voice that natives have not rated acceptable.

---

## §4 Frequency vocabulary plan

**Decision.** Primary v0 source: **FineWeb-2 `som_Latn`** (Hugging Face, ODC-By 1.0),
normalised and lemmatised by Okiri's own analyser. Companion column: **FLEURS `so_so`
transcripts** (CC BY 4.0). Long-term primary, as `docs/languages/so.md` §2.1 already plans:
**Okiri's own corrected clip-pool transcripts** plus radio transcripts, counted only. Both v0
sources are licence-clear for a commercial app with attribution, and **neither carries
share-alike** *(judgement on application; licence texts [V])*.

### Licences checked at the source today (9 December 2026)

| Source | URL read | Licence wording (quoted) |
|---|---|---|
| FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | YAML header `license: odc-by`; "The dataset is released under the **Open Data Commons Attribution License (ODC-By) v1.0** [license](https://opendatacommons.org/licenses/by/1-0/). The use of this dataset is also subject to [CommonCrawl's Terms of Use](https://commoncrawl.org/terms-of-use)." [V] |
| ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | §4.3: "Creating and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You must include a notice associated with the Produced Work reasonably calculated to make any Person that uses, views, accesses, interacts with, or is otherwise exposed to the Produced Work aware that Content was obtained from the Database …". §2.4: "this License does not cover any rights (other than Database Rights or in contract) in individual Contents contained in the Database." No share-alike clause [V] |
| Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content. BY USING THE CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN." [V] |
| FLEURS dataset card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | YAML `license: - cc-by-4.0`; "All datasets are licensed under the [Creative Commons license (CC-BY)](https://creativecommons.org/licenses/)." [V] |

Files confirmed today [V, Hugging Face API listing]: `data/som_Latn/test/000_00000.parquet`
(9,993,497 bytes) and `data/som_Latn/train/000_00000.parquet` (998,755,699 bytes; not downloaded
today); `data/so_so/{train,dev,test}.tsv`.

**Candidates checked and not usable for Somali today:**
- **Leipzig Corpora Collection (CC BY):** the API's corpus list (104 corpora) has no Somali
  corpus [V]; the Somali download page returned an anti-bot challenge, not circumvented [V]. A
  Somali Leipzig corpus may exist on the download portal [I]; if a reviewer can open it, it is
  a good second written column (CC BY, no share-alike) but not a speech source.
- **FrequencyWords (OpenSubtitles 2018; content CC BY-SA 4.0, code MIT):** `so/so_50k.txt`
  returned HTTP 404 [V]: no Somali list.
- **wordfreq:** its README's language list has no Somali [V].
- **Universal Dependencies:** no Somali treebank found [V, GitHub search, 0 results], so no
  UD-trained lemmatiser exists.
- **Somali Wikipedia (CC BY-SA):** would carry share-alike to a shipped table and is formal
  encyclopaedic text; kept out of ranking (as `docs/languages/so.md` §2.1 row 5) [V-doc].
- **Common Voice `so`:** 0 validated hours [V-doc: `docs/languages/so.md`, read 8 December].

### Counts made today [V computed]

Tokeniser: lower-case, curly apostrophes folded to `'`, regex `[a-z]+('[a-z]+)*'?` (Okiri's own
script, no third-party licence). FLEURS: raw transcription column, one count per unique
sentence id. FineWeb-2: the whole `som_Latn` test split (no jw.org or `.pdf` URLs were present).

| Corpus | Docs / sentences | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 |
|---|---|---|---|---|---|---|---|---|
| FLEURS `so_so` | 1,996 sentences | 44,738 | 12,352 | 40.7% | 55.9% | 63.7% | 72.0% | 83.6% |
| FineWeb-2 `som_Latn` test | 10,523 docs | 3,233,763 | 172,573 | 39.3% | 54.8% | 62.4% | 70.0% | 79.5% |

These are **word-form** coverages. Somali stacks article, possessive and clitic suffixes, so
forms are many and the curve is flat (top 5,000 forms cover under 80% of web text); lemma
coverage will be much higher, which is why the map insists on counting lemmas.

Head of FineWeb-2 (forms): *oo ka ku ah ay ee iyo in u ayaa uu la soo lagu ugu waxaa si waa
kale aad loo mid waxa aan waxay badan laga inay wax sheegay sida dalka soomaaliya kala tahay
magaalada ama wuxuu yahay leh markii dadka*. The markers, prepositions and clitics dominate,
confirming the pinned hand list (`docs/languages/so.md` §2.2 step 6). News words (*sheegay,
dalka, soomaaliya, magaalada, gobolka, muqdisho, somaliland*) show the web corpus's news skew.

Variant pairs (FineWeb-2): *ayaa/aya* 44,881/214; *yidhi/yiri* 1,550/2,765; *odhan/oran*
224/175; *dhammaan/dhaman* 1,578/8; *waxaa/waxa* 17,642/13,823. Focus-marker split: *ayaa*
44,881 vs *baa* 940 (FLEURS 693 vs 11): written text overwhelmingly uses *ayaa*, so a speech
source is needed before *baa*'s rank can be trusted.

### Lemmatiser, segmenter and normalisation

- **No open Somali lemmatiser or treebank was found** (UD search [V]; spaCy and Stanza have no
  Somali model [I]). The analyser is **Okiri's own rule-based code** (no third-party licence),
  as planned in `docs/languages/so.md` §2.2 step 2, with a lexicon seeded from FineWeb-2
  counts and checked by the two AI reviewers (no native check is available).
- **Normalisation, in order:**
  1. Unicode NFC; lower-case; fold ’ ‘ ` to '; drop URLs, numbers and mid-sentence capitalised
     names not in the lemma table.
  2. Fold spelling variants to one key: *dh*/*r* between vowels (*yidhi*/*yiri*), single vs
     double vowels where the double form is in the lexicon (*aya* → *ayaa*), a missing
     apostrophe, *waxa*/*waxaa*, common loan spellings; keep the variant as a tag.
  3. Split fused clusters into markers: *waan* → *waa* + *aan*; *buu* → *baa* + *uu*; *loo* →
     *la* + *u*; *ugu*, *kaga*, *kula* → their prepositions; *inay* → *in* + *ay*.
  4. Strip noun suffixes with assimilated variants (*-ka/-ga/-ha/-a*, *-ta/-da/-sha/-dha*,
     *-kii/-tii*, *-ku/-tu*, *-kan/-kaas*, possessives) and verb endings (*-aa, -ay, -ayaa,
     -ayay, -o, -in*, person endings), only when the remaining stem is a known lemma (closed
     list, to avoid stripping lexical endings).
  5. Tag English spans (`en`) and Arabic formulas (`ar`) and count them separately.
- **Exclusions from ranking:** Bible and jw.org text (none in the test split today [V
  computed]); machine-translated or mined parallel pages where detected; lyrics (counted only
  for C1 culture items, never stored).

### Rank bands per level (cumulative lemma targets from the map)

| Level | Cumulative target | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Markers, clitics, prepositions and *soo*/*sii* pinned first, then the A1 shared ids |
| A2 | ~2,000 | 1,001–2,000 | Plurals, verb + preposition chunks, `quantifiers-so` words |
| B1 | ~3,000 | 2,001–3,000 | News and admin words; pastoral vocabulary pinned for proverbs |
| B2 | ~5,000 | 3,001–5,000 | Political and economic vocabulary rises; neutral wording checked |
| C1 | ~7,000+ | 5,001–7,000 | Poetry and proverb lexicon from cited sources, not from FineWeb-2 |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and pastoral rarities; web text is too news-heavy here |

Ranking: FineWeb-2 folded lemma counts (the full train split once the analyser exists), with
FLEURS as a second column; the clip-pool and radio counts replace both as primary once about
1.5–2M running words exist (`docs/languages/so.md` §2.1), re-ranked with genre weights. Above B2
the targets are planning numbers.

### Attribution and the share-alike consequence (`vocabulary-frequency-plan.md` §1.2)

- **No share-alike applies.** ODC-By 1.0 and CC BY 4.0 are attribution-only, so bundling a
  derived rank table does not require releasing it under the same licence, unlike Lexique's
  CC BY-SA for French *(judgement on application; licence texts [V])*. Somali Wikipedia and
  FrequencyWords (both BY-SA) are deliberately not used, so no share-alike enters the table.
- **Attribution when shipped.** If the rank table is bundled in the app (case B of the plan),
  that is public use of a Produced Work: add "Contains information from FineWeb-2, made
  available under the ODC Attribution License" with the licence URI, and the FLEURS CC BY 4.0
  credit, in About → Credits and in the table header. Server-only use needs no notice under
  §4.3, though credit is good practice.
- **Contents stay the authors'.** ODC-By §2.4 does not license the web texts, and Common
  Crawl asks users to respect third-party rights: Okiri ships counts only, never FineWeb-2
  sentences, and never uses them as lesson text. Common Crawl's advice to take legal counsel
  before commercial use goes on the lawyer list in `vocabulary-frequency-plan.md` §1.5.

**Verdict:** a licence-clear primary source exists (FineWeb-2 ODC-By, with FLEURS CC BY). It
is written and read-aloud text with a strong news skew, not conversation. What would make the
list strong: the clip-pool and radio transcripts (`docs/languages/so.md` §2.1 rows 1 and 3),
and, if openable, a Leipzig Somali corpus as a CC BY cross-check.

---

## §5 Open questions and owner decisions

1. **Forms of the 13 added concepts** are [I] except where counted today: the vocative
   variants (*-ey*/*-ay*), the *-na*/*-ba* split in negative indefinites, *le'eg*, the since use
   of *ilaa*, the already/still inventory, whether-clauses, and the force of *bal*, *dee*,
   *saw*. No content on them until a reviewer pass checks them against Saeed (1999) or attested
   captions. **No Somali speaker is available, and none is promised.**
2. **Map example cells** were changed from sentences to labels; other [I] forms in the map
   (possessive kin forms, plurals, `numbers-with-nouns` feminine form, `potential-mood-show`)
   stay flagged as in the map's judgement call 2.
3. **`docs/curriculum/README.md`** still lists so with 54/43/37 and 206; it is outside this
   task's files and needs updating by its owner (new counts 55/51/41/31/24/17 = 219).
4. **`question-intonation`** stays out (map call 6); re-add at A1 if clip-pool captions show
   intonation-only yes/no questions are frequent.
5. **Pitch mark on cards (S3):** show an acute on the high-pitched vowel on pronunciation cards
   only, or audio only? Pitch descriptions vary between scholars; the mark would need a
   reviewed source per word.
6. **baa vs ayaa in speech:** written counts today are overwhelmingly *ayaa*; the speech
   frequency must come from the clip pool before `focus-baa-ayaa` content sets defaults.
7. **Osmanya and Wadaad's writing:** culture notes only (map); a C2 recognition concept could
   be added if the owner wants script history in the app.
8. **FE-21 exemption** for the two recognition-only grammar concepts
   (`alliteration-and-verse-forms`, `maay-and-benaadir-recognition`), as the map says.
9. **Legal check:** Common Crawl's advice on commercial use; whether the ODC-By notice in
   Credits suffices for a bundled table.
10. **Leipzig:** a reviewer should try the Somali download page by ordinary means; never bypass
    the bot check.

---

## §6 Sources

Read today (9 December 2026):
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `som_Latn` listings: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/som_Latn/test and …/train [V]; test parquet downloaded and counted [V computed]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md [V]
- FLEURS `so_so` transcripts: https://huggingface.co/datasets/google/fleurs/resolve/main/data/so_so/train.tsv (and dev, test) [V; counted]
- Leipzig Corpora Collection API: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no Somali]; https://wortschatz.uni-leipzig.de/en/download/Somali [V; bot challenge, not read]
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/so/so_50k.txt [V; HTTP 404]
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V; no Somali]
- GitHub search, UniversalDependencies organisation, "UD_Somali": https://api.github.com/search/repositories?q=UD_Somali+org:UniversalDependencies [V; 0 results]

From knowledge, not re-read [I]: Saeed (1999) *Somali*; Saeed (1993) *Somali Reference
Grammar*; Orwin (1995) *Colloquial Somali*; Zorc and Osman (1993) *Somali-English Dictionary*;
Andrzejewski on Somali verse.

Okiri documents used [V-doc]:
- `docs/curriculum/so.md` (the map, incl. its 8 December [V, secondary] and [V-att] readings)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`
- `docs/languages/so.md` (§2 frequency plan, §4 speech routing, §6 sensitivity)
- `docs/content-sources/by-language/african-creole.md` §6 (Somali)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning)
- `docs/curriculum/notes/kea.md` (format of §3–§6)
