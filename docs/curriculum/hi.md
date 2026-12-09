# Hindi (hi): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Hindi needs: Devanagari,
gender and agreement, the oblique case and postpositions, the ने construction, compound verbs,
the three levels of address, and the Hinglish register. It is not a translation of the French
map. Claude drafted it from reference grammars, the Central Hindi Directorate's spelling
standard and general knowledge. No native speaker or Hindi teacher has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) and against what
Hindi itself needs; the full check and a notes block for every concept are in
`docs/curriculum/notes/hi.md`. AI only: no native speaker reviewed this, and none is promised.
No id was renamed or removed. **25 concepts added** (201 → 226):
- A1 grammar: `copula-past-tha`, `core-postpositions-hi`, `skills-with-aana`.
- A1 pronunciation: `geminate-consonants`. A1 register: `kinship-address-terms`.
- A2 grammar: `differential-object-ko`, `indefinites-koi-kuch`, `inceptive-ne-lagna`,
  `duration-se-and-tak`, `reduplication-and-echo-words`, `tag-and-softener-na`.
- A2 vocabulary: `large-numbers-lakh-crore`, `festivals-and-religion-vocab`.
  A2 pronunciation: `h-coloured-vowels`.
- B1 grammar: `vocative-case-hi`, `reflexive-khud-and-reciprocal`, `manage-to-paana`,
  `permissive-ne-dena`, `equality-jaisa-jitna`, `jab-tak-clauses`, `relative-jis-jin-forms`,
  `infinitive-agreement`, `approximative-sa`.
- B2 grammar: `word-order-and-focus-hi`, `discourse-reference-hi`.
- **Re-described:** `script-devanagari-basics` (adds the danda), `imperatives-three-levels`
  (adds the infinitive used as an instruction, recognised), `everyday-connectors` (adds या and
  न … न). **Re-levelled:** none.
- **Invented-text clean-up:** the "Example forms" column and six descriptions held short
  Hindi sentences (for example a whole question or a first-person statement). They are now
  morphemes, endings, function words or citation forms only (`can-do.md` §3). Every form
  remains [I]. All new rows are [I], and their levels are *(judgement)*.

**Resolver revision (9 Dec 2026, session 8).** Two AI reviewers checked the map and notes;
the resolution is in `docs/curriculum/reviews/hi.md`. No id renamed, removed or re-levelled;
still 226 concepts.
- **Re-described** (map row and implementation line): `script-nasal-marks` (the standard
  dot for nasal vowels with above-headline vowel signs, CHD §3.6.2.5 read today),
  `script-schwa-deletion` (final a kept after some clusters and in monosyllables),
  `oblique-case` (invariant -आ kin and Sanskrit-derived nouns), `script-varga-grid`,
  `script-common-conjuncts` and `script-matras` (letters whose Hindi value differs from the
  grid; breathy sonorants; ृ as a tenth sign), `future-ga` (all endings),
  `copula-hona-present` (scope of the dropped है), `ergative-edge-cases` (three groups),
  `pronouns-hi` (हम for I is regional), `hinglish-everyday-register` (one spoken base with
  Urdu), `indefinites-koi-kuch` and `ne-vaala-agent` (earlier chunk or recognition notes),
  `past-intransitive` and `simple-online-posts` (मैंने + fixed perfectives as A1 chunks; form
  filling), `relaying-simple-information` (inviting others to contribute), `everyday-vocab`
  (और, लेकिन, या), `present-habitual` (frequency words; negative with or without the
  auxiliary), `family-vocab` (oblique-invariant kin terms).
- **Prerequisites added:** `directions-vocab` ← `imperatives-three-levels`,
  `possessive-ka-ke-ki`; `reported-speech-ki` ← `ergative-ne`; `comparison-se-zyada` ←
  `core-postpositions-hi`; `participles-hua-te-hue` ← `past-intransitive`;
  `script-confusable-letters` and `script-nuqta-letters` ← `script-varga-grid`.
- **Recognition-only list** extended to match the notes; a grading rule for negated present
  tenses added; the CHD title corrected to *evam*; four free noun phrases in "Example forms"
  replaced by labels.

**Migration to the shared standard (9 Dec 2026, session 8).** The map now follows
`docs/languages/STANDARD.md` §2.1: the `## Completeness checklist` section below holds the
coverage block (STANDARD §3.4), built from the old notes §1 completeness table and this map.
The notes moved to the standard's five files: `notes/hi.md` (one entry per concept),
`phonology/hi.md`, `frequency/hi.md` and `reviews/hi.md`. **Two concepts added** (226 → 228),
because two universal domains had no concept: A2 grammar `manner-adverbs-hi`
(`g-adverbs`) and B1 vocabulary `confusable-verbs-hi` (`v-confusable-verbs`). Both are [I],
their levels *(judgement)*, and neither reviewer saw them (`reviews/hi.md`, "Post-review
changes (migration)"). No id renamed, removed or re-levelled. The open items of the review are
now owner rows, listed under "Judgement calls to verify" (items 11–23).

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label; Hindi is in the second non-Latin group, with Greek
(`redesign-pass3-notes.md`, "Non-Latin languages added"). Hindi is also one of Okiri's six
native (interface) languages, so Hindi-speaking learners of other languages already exist in
the product. The speech stack and engine work are in `docs/languages/hi.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources;
  "[V, secondary]" means checked through a secondary summary, not the primary text.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Hindi example form in this file is [I]** and needs verification. Forms are kept
  minimal: single words, postpositions, endings, labels and fixed formulae; there are no
  invented example dialogues. Fixed formulae and compound postpositions (सत श्री अकाल, है ना,
  के बारे में, पता नहीं) count as citation forms; free noun phrases were replaced by labels on
  9 Dec 2026.

---

## Dialect, orthography and the Hinglish decision

**Variety taught: Standard Hindi as it is spoken** (the Khari Boli-based standard), in the
educated everyday speech of Delhi and the north Indian cities, which is also the speech of
national TV, Bollywood dialogue and most Hindi YouTube creators [I]. Okiri teaches the forms
natives produce:
- spoken ये and वो for both numbers (`demonstratives-hi`);
- हम used for I in some regions and registers, recognised (`pronouns-hi`);
- the auxiliary है/हैं often dropped after नहीं in negated present tenses (`present-habitual`,
  `negation-nahin-na-mat`; both forms accepted), and the copula only in fixed chunks such as
  पता नहीं (`copula-hona-present`);
- -के for -कर (`conjunctive-kar`), पर for लेकिन (`everyday-connectors`).

**Vocabulary from every layer is normal Hindi.** Everyday Hindi draws on inherited words,
Sanskrit-derived words, Persian and Arabic-derived words and English *(judgement, from the
frequency principle)*. Okiri teaches the word natives actually say (often ज़रूर, शायद,
कोशिश, दिल, किताब) and teaches the formal Sanskrit-derived equivalent where it differs, as a
register choice (`register-doublets`, B1). No layer is presented as foreign or impure.

**Accepted for recognition, not taught for production:**
- **Regional Hindi** (Mumbai speech, Haryanvi, Bihari and eastern Hindi, Hyderabadi) from C1
  (`regional-hindi-recognition`, `regional-accents`); in the feed from B2 without penalty.
- **Urdu** as the sister standard of the same spoken base: understood, not taught in its
  script (`hindi-urdu-continuum`, C2); the poetic Urdu register of songs and shayari from C1
  (`urdu-poetic-register`).
- **Older literary Hindi**, Braj and Awadhi in poetry and devotional songs
  (`literary-hindi-recognition`).

**Orthography: Devanagari in the Central Hindi Directorate standard.** The Directorate
(केंद्रीय हिंदी निदेशालय) publishes *Devanagari lipi evam Hindi vartani ka manakikaran*
(standardisation of the Devanagari script and Hindi spelling), revised edition 2024, free on
chd.education.gov.in [V: title page and §3.6.2 read 9 Dec 2026 by the resolver; the rest not
read in full]. What it means for Okiri [I]:
- **Nasals:** the Directorate allows the anusvara dot for a nasal consonant before a
  consonant (हिंदी, not हिन्दी); Okiri writes the dot and accepts the half-letter spelling.
  Chandrabindu is written where the standard requires it (हाँ), and the dot alone (हां) is
  accepted in answers, because print and chat use it widely. Where a vowel sign rises above
  the headline, the standard itself writes the dot for a nasal vowel (में, हैं, नहीं), "to save
  space" (CHD §3.6.2.5 (ख) [V, read 9 Dec 2026]); a chandrabindu there is flagged as
  non-standard but not failed.
- **Nuqta:** Okiri writes ज़ and फ़ in words where careful speakers say them and accepts answers
  without the dot (`script-nuqta-letters`); ड़ and ढ़ are required, because they are native
  sounds.
- **Variant spellings** (गए/गये, लिए/लिये, हुआ) follow the standard in Okiri's text; the
  common variants are accepted.
- **Digits:** international digits in Okiri's text; Devanagari digits recognised
  (`script-devanagari-numerals`).

**Hinglish: taught as a real register, the way Taglish is in `tl.md`** *(judgement, owner
default "Hindi, with Hinglish recognised")*:
1. **Frequency decides.** Urban spoken Hindi mixes English constantly [I]:
   - numbers above twenty, times and phone numbers are often English;
   - technology, office and education words are English;
   - many verbs are English word + करना (`conjunct-verbs-karna-hona`).
   Where natives normally say a thing in English, Okiri teaches it that way and accepts the
   Hindi word too.
2. **Hindi grammar carries the sentence.** The frame (postpositions, agreement, ने, compound
   verbs) is what Okiri teaches. The learner is never required to insert English, and pure
   Hindi is never marked wrong.
3. **Register is taught explicitly:**
   - A1, `hinglish-everyday-register`: mixing is normal;
   - A2, `english-loans-in-hindi` and `informal-messages` (romanised chat);
   - B1, `hinglish-register-choice`: where it fits and where Hindi is expected;
   - B2, `hinglish-social-varieties` (recognition only);
   - C1, `register-switching`; C2, `social-meaning-of-variation`.
4. **Two scripts for one language online.** Much Hindi on phones is typed in the Latin
   alphabet with free spelling [I]. Okiri teaches reading in Devanagari, accepts romanised
   Hindi in chat-style tasks at every level, converts it for display, and reads romanised
   Hindi comments in `online-comments-and-replies`.
5. **Captions and grading.** Captions keep English spans as spoken, tagged as English spans
   (`launch-languages.md` §2.5); tap-to-learn targets Hindi words, and English spans are not
   counted as Hindi vocabulary.

**Native languages served:** en, es, zh-Hans, pt-BR, fr (the six launch native languages minus
Hindi itself). **Heritage learners are a core audience** (diaspora families in the US, UK,
Canada, the Gulf and elsewhere [I]). Most understand family Hindi, speak some, often cannot
read Devanagari, and lack formal register and the ने construction. They place in through a
level check and take the script track separately (judgement call 6).

**Reference descriptions.** No CEFR reference description for Hindi was found [I]; Indian
school syllabi are for native speakers. The ordering rests on:
- **McGregor:** McGregor, R. S., *Outline of Hindi Grammar*, Oxford University Press [I].
- **Snell & Weightman:** Snell, R. & Weightman, S., *Complete Hindi* (Teach Yourself) [I],
  for the order of a widely used course.
- **Kachru 2006:** Kachru, Y., *Hindi*, John Benjamins [I].
- **Ohala 1983:** Ohala, M., *Aspects of Hindi Phonology*, Motilal Banarsidass, on schwa
  deletion and the sound system [I].
- **Kachru 1978:** Kachru, B., "Toward structuring code-mixing: an Indian perspective",
  *International Journal of the Sociology of Language* 16, on Hindi-English mixing [I].
- **CHD standard:** the Central Hindi Directorate spelling standard above [V, secondary].
- **US university Hindi programmes** and the ACTFL guidelines, for the A1–B1 order [I].
- **Learner-curriculum references to check per band** (named by reviewer A, none opened yet,
  all [I]): the Kendriya Hindi Sansthan (Agra) foreign-learner course levels for A1–B1; the US
  Hindi-Urdu Flagship and STARTALK Hindi curricula for A1–B2. Until one is opened, every
  placement is one AI judgement checked by two AI reviewers. `indefinites-koi-kuch` (A1
  chunks) and `ne-vaala-agent` (about-to recognised from A2) carry recognition notes instead
  of a re-level.
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`); the script track's gate
is separate (see the A1 section).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 23 | 20 | 9 | 1 | 1 | 78 |
| Vocabulary | 16 | 11 | 7 | 6 | 5 | 2 | 47 |
| Pronunciation | 21 | 7 | 2 | 1 | 1 | 2 | 34 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 5 | 2 | 3 | 3 | 5 | 4 | 22 |
| **All concepts** | 71 | 48 | 43 | 29 | 21 | 16 | 228 |
| **Counted for level-up** (excluding pronunciation, D8) | 50 | 41 | 41 | 28 | 20 | 14 | 194 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads Devanagari without romanisation; introduces self, shops, asks prices and talks about plans with आप, with help | Uses the ने past, compound verbs and must/should; mixes English words into Hindi grammar like natives | Independent on familiar topics: conditionals, reported speech, passives; follows talk shows and vlogs | Follows TV news and films, argues, handles formal Hindi and Hinglish register choices | Fluent: comedy, film songs, regional Hindi recognised, register switching | Understands virtually everything, including Urdu-leaning and literary Hindi; mediates across communities |
| **Receptive vocabulary target, cumulative lemmas (planning numbers)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,500+ | ~10,000+ |
| **Feed media the learner can follow** | Kids' rhymes and cartoons, learner channels, cooking with strong visuals, all with Devanagari captions | Slow vlogs, recipes, simple interviews, film songs with the two-line limit | Talk shows, explainers, easy news, web series with Hindi subtitles | TV news, films, podcasts, most creators | Fast stand-up and sketch comedy, rap, regional films | Anything: parliamentary debate, poetry recitals, literary readings, wordplay |

**Total:** 228 concepts (201 before the session 8 revision, 226 after it; two added in the standard migration, 9 Dec 2026). A1 (71) is the largest level
because it carries the script track: 14 `script-` concepts plus `alphabet-and-spelling-aloud`.
Without the script track A1 has 56 concepts. A2 (48) and B1 (43) grew most in the revision:
the indefinites, को on objects, durations, reduplication and the B1 verb constructions
(पाना, -ने देना, जब तक, the oblique relatives) are core course material that the map had
left implicit *(judgement)*.

**Why vocabulary targets above B1 are lower than French.** Much higher-register vocabulary in
everyday Hindi is English inside Hinglish, and English spans are not counted as Hindi lemmas
*(judgement)*, as in `tl.md`. They are planning numbers.

**Counting.** Hindi inflects nouns, adjectives and verbs, writes postpositions as separate
words (but pronouns fuse with some: मुझे, उसको), and builds many verbs from a noun plus करना.
The frequency list ranks lemmas from a Hindi analyser and counts conjunct verbs as units
(`docs/languages/hi.md` §2 and §E).

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** the market and the corner shop, an auto-rickshaw or app cab, the metro,
a chai stall; prices in rupees, paid by UPI or cash; addressing strangers as भैया, दीदी,
अंकल, आंटी with आप.

**The script track** is the first part of A1: fourteen `script-` concepts plus
`alphabet-and-spelling-aloud`, described under § Script track. It is sound first, with real
high-frequency words.

- Grammar (24): `sov-and-postpositions`, `noun-gender-hi`, `plurals-direct`, `oblique-case`, `pronouns-hi`, `copula-hona-present`, `possessive-ka-ke-ki`, `adjective-agreement-hi`, `demonstratives-hi`, `present-habitual`, `present-progressive`, `future-ga`, `past-intransitive`, `negation-nahin-na-mat`, `yes-no-questions-kya`, `question-words-hi`, `dative-subjects-mujhe`, `having-ke-paas`, `imperatives-three-levels`, `ability-sakna`, `infinitive-want-chahna`, `copula-past-tha`, `core-postpositions-hi`, `skills-with-aana`.
- Vocabulary (16): `everyday-vocab`, `numbers-1-to-100`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (21): `script-devanagari-basics`, `script-vowel-letters`, `script-matras`, `script-consonants-core`, `script-varga-grid`, `script-confusable-letters`, `script-schwa-deletion`, `script-nasal-marks`, `script-common-conjuncts`, `script-r-forms`, `script-nuqta-letters`, `script-handwriting-strokes`, `script-keyboard-input`, `script-reading-fluency`, `alphabet-and-spelling-aloud`, `aspiration-and-voicing`, `dental-and-retroflex`, `vowel-length-and-quality`, `nasal-vowels`, `question-intonation`, `geminate-consonants`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (5): `greetings-politeness`, `tu-tum-aap`, `ji-and-respect-markers`, `hinglish-everyday-register`, `kinship-address-terms`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `sov-and-postpositions` | grammar | The verb comes last and relation words follow the noun (postpositions), the reverse of English prepositions | में, पर, को after the noun [I] | — | McGregor [I]; Snell & Weightman [I] |
| `noun-gender-hi` | grammar | Every noun is masculine or feminine; masculine -आ nouns and feminine -ई nouns as the guide, with frequent exceptions | लड़का, लड़की [I] | — | McGregor [I] |
| `plurals-direct` | grammar | Direct-case plurals: -आ to -ए, feminine -एँ and -इयाँ, and nouns that do not change | लड़के, किताबें [I] | `noun-gender-hi` | McGregor [I] |
| `oblique-case` | grammar | A noun before a postposition changes form: masculine -आ to -ए (except kinship and Sanskrit-derived -आ nouns such as पिता, चाचा, which do not change in the singular), plurals to -ओं; taught first with the most frequent nouns | -ए + को, -ओं + में (labels) [I] | `plurals-direct`, `sov-and-postpositions` | McGregor [I]; Snell & Weightman [I] |
| `pronouns-hi` | grammar | मैं, हम (we; also I in some regions and styles, recognised), तू, तुम, आप, यह/ये, वह/वो, and their oblique and object forms (मुझे, तुम्हें, उसे) | मुझे, उसे [I] | `sov-and-postpositions` | McGregor [I] |
| `copula-hona-present` | grammar | The present forms हूँ, है, हो, हैं; in negated present tenses the auxiliary है/हैं is often dropped after नहीं, and the copula itself only in fixed chunks (पता नहीं) | हूँ, है, हो, हैं [I] | `pronouns-hi` | McGregor [I] |
| `possessive-ka-ke-ki` | grammar | The possessive postposition agrees with the thing owned, as do मेरा, तुम्हारा, आपका and their forms | मेरा, मेरी, का/के/की [I] | `noun-gender-hi`, `oblique-case` | McGregor [I] |
| `adjective-agreement-hi` | grammar | Adjectives ending in -आ agree in gender, number and case; other adjectives do not change | अच्छा/अच्छी, सुंदर [I] | `noun-gender-hi` | McGregor [I] |
| `demonstratives-hi` | grammar | यह/ये and वह/वो (the spoken forms ये and वो for both numbers), इस/उस before postpositions, यहाँ and वहाँ | ये, वो, इस, उस [I] | `pronouns-hi` | McGregor [I] |
| `present-habitual` | grammar | Verb stem + -ता/-ती/-ते + होना for what you usually do; the participle agrees with the subject; frequency words हमेशा, अक्सर, कभी-कभी, रोज़; in the negative the auxiliary may be kept or dropped | -ता, -ती, -ते [I] | `copula-hona-present`, `adjective-agreement-hi` | McGregor [I]; Snell & Weightman [I] |
| `present-progressive` | grammar | Stem + रहा/रही/रहे + होना for what is happening now | रहा, रही, रहे [I] | `present-habitual` | McGregor [I] |
| `future-ga` | grammar | The future: subjunctive ending + -गा/-गे/-गी (-ऊँगा, -एगा, -ओगे, -एँगे; feminine -ऊँगी … -एँगी); irregular होगा, लूँगा, दूँगा | -ऊँगा, -ओगे, -एँगी [I] | `present-habitual` | McGregor [I] |
| `past-intransitive` | grammar | The perfective of intransitive verbs agreeing with the subject (गया, आया, हुआ); the ने construction waits for A2, but first-person मैंने with a handful of fixed perfectives is taught as an A1 chunk | गया, गई, आया, आई [I] | `present-habitual` | McGregor [I]; placement (judgement) |
| `negation-nahin-na-mat` | grammar | नहीं for statements, मत for don't, न in the subjunctive and in tags | नहीं, मत, न [I] | `present-habitual` | McGregor [I] |
| `yes-no-questions-kya` | grammar | Statement order with क्या at the start, or no marker at all with a rising tone | क्या [I] | `copula-hona-present` | McGregor [I] |
| `question-words-hi` | grammar | क्या, कौन, कहाँ, कब, क्यों, कैसे, कितना (agreeing) and कौन-सा, placed before the verb rather than at the front | कितना, कितने, कितनी [I] | `yes-no-questions-kya` | McGregor [I] |
| `dative-subjects-mujhe` | grammar | Feelings, liking, knowing and needs take the person with को: पसंद होना, पता होना and चाहिए with मुझे | मुझे, को, चाहिए, पसंद [I] | `pronouns-hi`, `sov-and-postpositions` | McGregor [I]; Snell & Weightman [I] |
| `having-ke-paas` | grammar | Hindi has no verb have: मेरे पास for things, का/के for relatives and body parts, को for illnesses | के पास, मेरे पास [I] | `possessive-ka-ke-ki`, `dative-subjects-mujhe` | McGregor [I] |
| `imperatives-three-levels` | grammar | The command forms that match तू, तुम and आप (जा, जाओ, जाइए), the polite -इएगा recognised, and the infinitive used as a softer or later instruction recognised | बैठिए, आओ [I] | `pronouns-hi` | McGregor [I] |
| `ability-sakna` | grammar | Verb stem + सकना for ability and permission | सकना, सकता, सकती [I] | `present-habitual` | McGregor [I] |
| `infinitive-want-chahna` | grammar | The infinitive with चाहना for wanting to do something | -ना + चाहना [I] | `present-habitual` | McGregor [I] |
| `copula-past-tha` | grammar | The past copula था, थी, थे, थीं agreeing in gender and number, for was, were and there was; it is also the past auxiliary of the later past tenses | था, थी, थे, थीं [I] | `copula-hona-present` | McGregor [I] |
| `core-postpositions-hi` | grammar | The simple postpositions में (in), पर (on, at; spoken पे), से (from, with, by, than), तक (up to, until) and को (to, for, and the object marker), each after the oblique form | में, पर, से, तक, को [I] | `oblique-case` | McGregor [I]; Snell & Weightman [I] |
| `skills-with-aana` | grammar | Knowing how to do something or knowing a language takes the person with को and the verb आना agreeing with the skill, against सकना for being able on one occasion | आना, आता, आती [I] | `dative-subjects-mujhe` | McGregor [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use, and the connectors और, लेकिन and या | — | — | CEFR; frequency list (§ Vocabulary targets) |
| `numbers-1-to-100` | vocabulary | Hindi numbers are irregular to 100 and each must be learnt; in everyday city speech English numbers are common for prices, times and phone numbers, and both are accepted | पच्चीस, उनतालीस [I] | — | McGregor [I] |
| `numbers-time` | vocabulary | Prices in rupees, telling the time with बजे, साढ़े, सवा and पौने, and dates | साढ़े, सवा, पौने, बजे [I] | `numbers-1-to-100` | McGregor [I] |
| `family-vocab` | vocabulary | Family words, which distinguish mother's and father's side and age (चाचा, मामा, दादी, नानी); -आ kin terms do not change in the oblique singular | मामा, चाचा [I] | — | McGregor [I] |
| `food-drink-vocab` | vocabulary | Common foods, drinks and meals, including vegetarian defaults | रोटी, दाल, चाय [I] | — | CEFR (shared id) |
| `home-vocab` | vocabulary | Rooms, furniture and everyday objects | कमरा, घर [I] | — | CEFR (shared id) |
| `colors-vocab` | vocabulary | Colour words and their agreement | लाल, नीला/नीली [I] | `adjective-agreement-hi` | CEFR (shared id) |
| `body-vocab` | vocabulary | Body parts, and saying where it hurts | सिर, पेट [I] | — | CEFR (shared id) |
| `clothing-vocab` | vocabulary | Everyday clothes, Indian and Western | कुर्ता, कमीज़ [I] | — | CEFR (shared id) |
| `weather-vocab` | vocabulary | Heat, rain, cold and the monsoon | गर्मी, बारिश [I] | — | CEFR (shared id) |
| `places-town-vocab` | vocabulary | The market, shop, station, hospital, temple and other public places | बाज़ार, दुकान [I] | — | CEFR (shared id) |
| `directions-vocab` | vocabulary | Left, right, straight, near and far with compound postpositions | बाएँ, सीधे, के पास [I] | `places-town-vocab`, `sov-and-postpositions`, `imperatives-three-levels`, `possessive-ka-ke-ki` | CEFR (shared id) |
| `jobs-vocab` | vocabulary | Common jobs, many said in English | डॉक्टर, टीचर, दुकानदार [I] | — | CEFR (shared id) |
| `days-months-seasons` | vocabulary | Days of the week, the Gregorian months used in daily life, and the Indian seasons | सोमवार [I] | `numbers-time` | CEFR (shared id) |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | बड़ा, छोटा [I] | `adjective-agreement-hi` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, learnt as infinitives | करना, होना, जाना [I] | `present-habitual` | CEFR; frequency list |
| `script-devanagari-basics` | pronunciation | Devanagari is written left to right under a headline (shirorekha); each consonant letter carries an inherent a, vowel signs change it, there are no capital letters, and the danda (।) ends a sentence | क = ka, कि = ki [I] | — | CHD standard [V, secondary]; Snell & Weightman [I] |
| `script-vowel-letters` | pronunciation | The vowel letters used at the start of a syllable, taught in short and long pairs; ऋ recognised only | अ आ इ ई उ ऊ ए ऐ ओ औ [I] | `script-devanagari-basics` | CHD standard [V, secondary] |
| `script-matras` | pronunciation | The vowel signs that attach to a consonant above, below, before or after it; ि is written before the consonant but said after it; ृ (said ri) is a tenth, less frequent sign, taught for recognition | का कि की कु कू के कै को कौ [I] | `script-vowel-letters` | CHD standard [V, secondary]; Snell & Weightman [I] |
| `script-consonants-core` | pronunciation | The most frequent consonants first (क र न म ह स त ल ज प ब य व द ग), then the rest; each learnt with a real word | क र न म ह स [I] | `script-devanagari-basics` | Letter frequency (judgement); CHD standard [V, secondary] |
| `script-varga-grid` | pronunciation | The traditional grid that orders consonants by place of articulation and by voicing and aspiration; it maps most of the sound system onto the letters, but some Hindi values differ from the grid (ष is said like श, ण often like न, ङ and ञ only before a stop of their row) | क ख ग घ ङ / च छ ज झ ञ [I] | `script-consonants-core` | CHD standard [V, secondary] |
| `script-confusable-letters` | pronunciation | Look-alike letters (घ/ध, ब/व, म/भ, प/ष/य, ख read as र+व, ड/ड़) and sound-alike sets (dental against retroflex, aspirated against plain, short against long vowels) in minimal pairs | घ/ध, ख/रव [I] | `script-consonants-core`, `script-matras`, `script-varga-grid` | Confusability sets (judgement) |
| `script-schwa-deletion` | pronunciation | The inherent a is usually not said at the end of a word (it is kept after some final clusters such as -त्र and -क्य, and in monosyllables) and drops in the middle of many words, so spelling shows more syllables than speech | कमल [kamal], समझना [samajhnā] [I] | `script-matras` | Ohala 1983 [I]; McGregor [I] |
| `script-nasal-marks` | pronunciation | The dot (anusvara) for a nasal consonant before a consonant and for a nasal vowel whose vowel sign rises above the headline (में, हैं); the moon-dot (chandrabindu) for other nasal vowels (हाँ); much print also uses the dot where chandrabindu is standard | हिंदी, हाँ / हां [I] | `script-matras` | CHD standard [V, secondary] |
| `script-common-conjuncts` | pronunciation | Consonant clusters written with half forms and joined shapes, and the virama; only the most frequent clusters at A1, including क्ष (said kʃ) and ज्ञ (said gy), and म्ह, न्ह, ल्ह, each read as one breathy sound | क्या, स्त, प्र, त्र, क्ष, ज्ञ [I] | `script-consonants-core`, `script-schwa-deletion` | CHD standard [V, secondary] |
| `script-r-forms` | pronunciation | R before a consonant as a hook on top (reph), r after a consonant as a stroke below (rakar), and the special shapes of रु and रू | धर्म, प्रेम, रुपया [I] | `script-common-conjuncts` | CHD standard [V, secondary] |
| `script-nuqta-letters` | pronunciation | The flaps ड़ and ढ़ (native and frequent), and the dotted letters for sounds from Persian, Arabic and English (क़ ख़ ग़ ज़ फ़), which many speakers and writers do not distinguish | पढ़ना, ज़रूर / जरूर [I] | `script-consonants-core`, `script-varga-grid` | CHD standard [V, secondary] |
| `script-handwriting-strokes` | pronunciation | Stroke order and direction for the letters and matras, with the headline drawn last; practised by finger tracing | — | `script-consonants-core`, `script-matras` | School primers [I] |
| `script-keyboard-input` | pronunciation | Typing Devanagari with a phonetic transliteration keyboard or the Devanagari keyboard; romanised typing accepted where natives use it | — | `script-matras` | iOS Hindi keyboards [I] |
| `script-reading-fluency` | pronunciation | Decoding words, signs, menus and captions at speed without the romanisation layer; the checkpoint where reading aids switch off by default | — | `script-confusable-letters`, `script-schwa-deletion`, `script-common-conjuncts` | Okiri script gate (judgement) |
| `alphabet-and-spelling-aloud` | pronunciation | The traditional alphabet order and letter names, spelling a name syllable by syllable, and writing foreign names in Devanagari | — | `script-varga-grid`, `script-vowel-letters` | CHD standard [V, secondary] |
| `aspiration-and-voicing` | pronunciation | Voiceless and voiced stops, each plain or aspirated, contrast in meaning; aspiration is scored at the pronunciation card | काल/खाल/गाल [I] | `script-varga-grid` | McGregor [I]; Ohala 1983 [I] |
| `dental-and-retroflex` | pronunciation | Tongue-tip dental t, d against curled-back retroflex ṭ, ḍ; English speakers hear both as their own t and d | तोता / टोपी [I] | `script-varga-grid` | McGregor [I] |
| `vowel-length-and-quality` | pronunciation | Short and long vowel pairs differ in quality as well as length; ai and au are monophthongs in standard Hindi | दिन/दीन [I] | `script-vowel-letters` | Ohala 1983 [I] |
| `nasal-vowels` | pronunciation | Nasal vowels that change meaning, in very frequent words | हाँ, मैं, में [I] | `script-nasal-marks` | McGregor [I] |
| `question-intonation` | pronunciation | A yes/no question can keep statement order and rise at the end, with or without क्या at the start | — | `yes-no-questions-kya` | McGregor [I] |
| `geminate-consonants` | pronunciation | Long (geminate) consonants contrast with short ones and are written as a conjunct of the same letter; they are held, not released twice | पता/पत्ता, बचा/बच्चा [I] | `script-common-conjuncts` | Ohala 1983 [I] |
| `introducing-yourself` | phrasing | Name, where you are from, what you do, and the set questions people ask early (family, marriage, where you live) | — | `copula-hona-present`, `greetings-politeness` | CEFR (shared id) |
| `likes-and-dislikes` | phrasing | पसंद होना and अच्छा लगना with मुझे, and agreeing with भी | — | `dative-subjects-mujhe` | CEFR (shared id) |
| `everyday-transactions` | phrasing | Buying at a shop or market, bargaining politely, asking the price, paying by UPI or cash | — | `numbers-time`, `question-words-hi`, `imperatives-three-levels` | CEFR (shared id) |
| `simple-online-posts` | phrasing | A short post or comment about what you did or liked, in Devanagari or the romanised Hindi people actually type, with मैंने + a few fixed perfectives as chunks; filling the name, city and contact fields of a very simple online form | — | `past-intransitive`, `likes-and-dislikes` | CEFR (shared id) |
| `relaying-simple-information` | phrasing | Passing on a time, price, platform or name from a sign, an announcement or another person, and inviting others to add something with short आप + -इए or क्या frames | — | `numbers-time`, `having-ke-paas` | CEFR (shared id) |
| `greetings-politeness` | register | नमस्ते and the greetings people use by community and region, thanks and apologies (often in English), and the joined-hands gesture | नमस्ते, धन्यवाद, शुक्रिया [I] | — | McGregor [I]; cultural notes |
| `tu-tum-aap` | register | आप for strangers, elders and respect; तुम for friends and equals; तू for intimates and children, rude elsewhere; the learner uses आप by default | — | `pronouns-hi`, `greetings-politeness` | McGregor [I] |
| `ji-and-respect-markers` | register | जी after names and titles, हाँ जी and जी हाँ, and plural agreement for one respected person | शर्मा जी, हाँ जी [I] | `tu-tum-aap` | McGregor [I] |
| `hinglish-everyday-register` | register | Everyday urban speech mixes English words into Hindi sentences; the learner may use the English words natives use, and pure Hindi is never wrong; Hindi and Urdu share one spoken base, so everyday Perso-Arabic words are ordinary Hindi | — | `sov-and-postpositions` | Kachru 1978 [I]; spoken-corpus frequency (judgement) |
| `kinship-address-terms` | register | Addressing shopkeepers, drivers and strangers with kin terms (भैया, दीदी, अंकल, आंटी, बेटा for a child) or a title with जी; which fit by age and gender, and why a bare name sounds rude | भैया, दीदी, अंकल, आंटी [I] | `greetings-politeness`, `family-vocab` | Cultural notes [I] |

**Placement.**
- **Script track first, then the rest of A1 interleaved,** as for Korean; Devanagari takes
  longer than Hangul because of matras, conjuncts and schwa deletion [I], so the gate comes
  after a few weeks rather than days *(judgement)*.
- **The script gate** *(judgement)*: script concepts are pronunciation (outside level-up, D8),
  and A1 cannot complete until `script-reading-fluency` is proved.
- **Past of going and coming at A1, ने at A2.** "What I did" is an A1 can-do; the intransitive
  perfective (गया, आया) is simple, the ne construction is not (`past-intransitive`,
  `ergative-ne`) *(judgement)*. Because most "what I did" posts use transitive verbs, first-person
  मैंने with five to eight fixed perfectives is an unanalysed A1 chunk in `past-intransitive` and
  `simple-online-posts`; ने is analysed at A2 (resolver, 9 Dec 2026).
- **मुझे constructions at A1** (`dative-subjects-mujhe`): liking, needing and knowing are all
  dative in Hindi, and they are among the most frequent A1 sentences [I].
- **Numbers to 100 at A1,** with English numbers accepted, because both are real usage.
- **Session 8 additions at A1:** था (`copula-past-tha`) because "what I did" and "where I
  was" need it before the A2 past tenses; the five core postpositions as one concept
  (`core-postpositions-hi`), which `sov-and-postpositions` only introduced as an idea; skills
  with आना, among the most frequent A1 sentences about languages; gemination, because it is
  written with a conjunct from the first lessons; kin terms for strangers, which the setting
  note above already assumed *(judgement)*.

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (23): `ergative-ne`, `past-habitual-and-progressive`, `perfect-tenses`, `compound-verbs-intro`, `conjunct-verbs-karna-hona`, `obligation-hai-padna-chahiye`, `subjunctive-basic`, `conjunctive-kar`, `compound-postpositions`, `comparison-se-zyada`, `relative-jo-vo-basic`, `reflexive-apna`, `lagna-constructions`, `emphatic-particles-hi-bhi-to`, `time-clauses-jab-tab`, `oblique-infinitive-purpose`, `differential-object-ko`, `indefinites-koi-kuch`, `inceptive-ne-lagna`, `duration-se-and-tak`, `reduplication-and-echo-words`, `tag-and-softener-na`, `manner-adverbs-hi`.
- Vocabulary (11): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `english-loans-in-hindi`, `large-numbers-lakh-crore`, `festivals-and-religion-vocab`.
- Pronunciation (7): `script-rare-signs`, `script-devanagari-numerals`, `retroflex-flaps`, `schwa-deletion-in-speech`, `connected-speech-hi`, `phrase-stress-hi`, `h-coloured-vowels`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (2): `polite-requests`, `informal-messages`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `ergative-ne` | grammar | In the perfective, transitive verbs take the subject with ने and the verb agrees with the object, or stays masculine singular when the object has को | ने, मैंने, उसने [I] | `past-intransitive`, `oblique-case` | McGregor [I]; Snell & Weightman [I] |
| `past-habitual-and-progressive` | grammar | -ता था for habits and -रहा था for ongoing past actions | -ता था, -रहा था [I] | `present-progressive` | McGregor [I] |
| `perfect-tenses` | grammar | Perfective + है/था for the present and past perfect, often replaced by the simple past in speech | perfective + है, था [I] | `ergative-ne` | McGregor [I] |
| `compound-verbs-intro` | grammar | A main verb stem plus जाना, लेना, देना, बैठना and others for completion and direction; extremely frequent in speech, so taught for production early | लेना, देना, जाना as second verbs [I] | `ergative-ne` | McGregor [I]; spoken frequency (judgement) |
| `conjunct-verbs-karna-hona` | grammar | Verbs made from a noun or adjective plus करना or होना, including English words, which is how most new verbs enter Hindi | इंतज़ार करना, शुरू होना, use करना [I] | `present-habitual` | McGregor [I]; Kachru 1978 [I] |
| `obligation-hai-padna-chahiye` | grammar | Infinitive + है for plans and duties, + पड़ना for compulsion, + चाहिए for should, all with the person in को | -ना है, -ना पड़ना, -ना चाहिए [I] | `dative-subjects-mujhe` | McGregor [I] |
| `subjunctive-basic` | grammar | Forms like चलें and करूँ for suggestions, permission questions and wishes | -ऊँ, -ए, -एँ [I] | `future-ga` | McGregor [I] |
| `conjunctive-kar` | grammar | Linking a first action to a second; -के is the spoken form | -कर, -के [I] | `present-habitual` | McGregor [I] |
| `compound-postpositions` | grammar | के बाद, से पहले, के लिए, के साथ, के बारे में, की तरह, के बिना and similar | के बाद, से पहले, के लिए [I] | `possessive-ka-ke-ki` | McGregor [I] |
| `comparison-se-zyada` | grammar | से (ज़्यादा) for comparison and सबसे for the most | से, से ज़्यादा, सबसे [I] | `adjective-agreement-hi`, `sov-and-postpositions`, `core-postpositions-hi` | McGregor [I] |
| `relative-jo-vo-basic` | grammar | The correlative pattern जो … वो, and जो after the noun in speech | जो … वो [I] | `demonstratives-hi` | McGregor [I] |
| `reflexive-apna` | grammar | अपना replaces मेरा, तुम्हारा and उसका when the owner is the subject | अपना, अपनी, अपने [I] | `possessive-ka-ke-ki` | McGregor [I] |
| `lagna-constructions` | grammar | लगना with मुझे for I think, भूख लगना and डर लगना for feelings, and लगना for how long something takes | लगना [I] | `dative-subjects-mujhe` | McGregor [I] |
| `emphatic-particles-hi-bhi-to` | grammar | The particles for only and exactly, also and even, and the topic and contrast तो; very frequent and position-sensitive | मैं ही, तुम भी, मैं तो [I] | `sov-and-postpositions` | McGregor [I] |
| `time-clauses-jab-tab` | grammar | Correlative time clauses, and जब with the spoken तो | जब … तब, जब … तो [I] | `relative-jo-vo-basic` | McGregor [I] |
| `oblique-infinitive-purpose` | grammar | The oblique infinitive for purpose and with जाना and आना | -ने + जाना, आना [I] | `compound-postpositions` | McGregor [I] |
| `differential-object-ko` | grammar | Human and definite objects take को, indefinite and inanimate ones usually do not; Hindi has no articles, so को and एक do part of their work | को, एक [I] | `core-postpositions-hi`, `oblique-case` | McGregor [I]; Kachru 2006 [I] |
| `indefinites-koi-kuch` | grammar | The indefinites कोई, कुछ, कहीं and कभी, with नहीं for nobody, nothing, nowhere and never; किसी before postpositions; कोई before a number for about; कुछ and कोई are met earlier as A1 chunks | कोई, कुछ, कहीं, कभी, किसी [I] | `negation-nahin-na-mat`, `question-words-hi` | McGregor [I] |
| `inceptive-ne-lagna` | grammar | The oblique infinitive + लगना for beginning to do something, in every tense, and how it differs from शुरू करना | -ने लगना [I] | `oblique-infinitive-purpose` | McGregor [I] |
| `duration-se-and-tak` | grammar | Duration and time since with से and the present for a state still going on (where English uses have been), तक for until and by, and frequency with बार and हर | से, तक, बार, हर [I] | `core-postpositions-hi`, `present-progressive` | McGregor [I] |
| `reduplication-and-echo-words` | grammar | Reduplication for distribution, repetition and intensity (धीरे-धीरे, अलग-अलग, कौन-कौन) and echo words with व- for and the like; very frequent in speech | धीरे-धीरे, अलग-अलग, कौन-कौन [I] | `common-adjectives`, `question-words-hi` | Abbi 1992 [I]; McGregor [I] |
| `tag-and-softener-na` | grammar | ना or न at the end to seek agreement or after a command to coax, and है ना as a tag; tone decides between friendly and impatient | ना, न, है ना [I] | `negation-nahin-na-mat`, `imperatives-three-levels` | McGregor [I]; spoken frequency (judgement) |
| `manner-adverbs-hi` | grammar | Manner adverbs: a noun or adjective + से (ध्यान से, आराम से, जल्दी से), तरह से, the -ए forms ऐसे, वैसे, कैसे and धीरे, and adverbs placed before the verb; -आ adjectives such as अच्छा also used as adverbs (added 9 Dec 2026, migration) | से, तरह से, ऐसे, धीरे [I] | `core-postpositions-hi`, `adjective-agreement-hi` | McGregor [I]; Snell & Weightman [I] |
| `shopping-money-vocab` | vocabulary | Prices, bargaining, UPI payments, sizes and returns | — | — | CEFR (shared id) |
| `travel-transport-vocab` | vocabulary | Trains, metro, autos and app cabs, platforms and tickets | — | — | CEFR (shared id) |
| `health-vocab` | vocabulary | Symptoms, the chemist and the doctor; illnesses with को | — | — | CEFR (shared id) |
| `daily-routine-vocab` | vocabulary | Getting up, meals, work, travel and sleep | — | — | CEFR (shared id) |
| `leisure-sports-vocab` | vocabulary | Cricket first, films, music, festivals and outings | — | — | CEFR (shared id) |
| `describing-people` | vocabulary | Appearance and character | — | — | CEFR (shared id) |
| `feelings-vocab` | vocabulary | Emotions, often with लगना and होना | — | — | CEFR (shared id) |
| `nature-and-animals-vocab` | vocabulary | Seasons, the monsoon, rivers, mountains and common animals | — | — | CEFR (shared id) |
| `english-loans-in-hindi` | vocabulary | The English words that are simply part of everyday Hindi (station, ticket, phone, office), with their Indian pronunciation, gender and plural | स्टेशन, टिकट [I] | `hinglish-everyday-register` | Kachru 1978 [I] |
| `large-numbers-lakh-crore` | vocabulary | The Indian number system (हज़ार, लाख, करोड़) and its comma grouping in prices and news, the ordinals from पहला, and the fractions आधा, डेढ़, ढाई, सवा, पौना | लाख, करोड़, डेढ़, ढाई [I] | `numbers-1-to-100` | McGregor [I] |
| `festivals-and-religion-vocab` | vocabulary | The words for the main festivals of every community, places of worship, rituals, fasting and festival greetings, taught neutrally without ranking any faith | त्योहार, दिवाली, ईद, पूजा [I] | `days-months-seasons`, `greetings-politeness` | Cultural notes [I]; `docs/languages/hi.md` §6 [V-doc] |
| `script-rare-signs` | pronunciation | The visarga, ऋ, ऑ for English loans, the less frequent conjuncts and stacked forms; recognition only | डॉक्टर, दुःख [I] | `script-r-forms` | CHD standard [V, secondary] |
| `script-devanagari-numerals` | pronunciation | Recognising the Devanagari digits used in some print and official text; everyday writing uses international digits | १ २ ३ [I] | `script-reading-fluency` | CHD standard [V, secondary] |
| `retroflex-flaps` | pronunciation | Retroflex flaps between vowels and at word end, against the stops ड and ढ at word start | पढ़ना, बड़ा [I] | `dental-and-retroflex` | McGregor [I] |
| `schwa-deletion-in-speech` | pronunciation | Where the inherent a drops in compounds, verb forms and longer words, and where formal reading keeps it | समझना, बोलकर [I] | `script-schwa-deletion` | Ohala 1983 [I] |
| `connected-speech-hi` | pronunciation | Reductions in casual speech: है said lightly, वो and ये, merged postpositions, fast negatives | — | `phrase-stress-hi` | Spoken observation [I] |
| `phrase-stress-hi` | pronunciation | Weak word stress that depends on syllable weight, and phrase-final emphasis; no tone | — | `vowel-length-and-quality` | Ohala 1983 [I] |
| `h-coloured-vowels` | pronunciation | In standard spoken Hindi a short a next to h is said as an open e or o (कहना, रहना, पहला, बहुत), and h itself is breathy and often faint; the spelling does not show it | कहना, रहना, बहुत [I] | `vowel-length-and-quality` | Ohala 1983 [I] |
| `everyday-connectors` | phrasing | और, लेकिन (spoken पर), इसलिए, तो, फिर, क्योंकि, या for or, and न … न for neither … nor | — | `conjunctive-kar` | CEFR (shared id) |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting a time, accepting, and the polite indirect no | — | `subjunctive-basic` | CEFR (shared id) |
| `online-transactions` | phrasing | Delivery and shopping apps, UPI, train booking and OTP steps | — | `shopping-money-vocab` | CEFR (shared id) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short message or announcement | — | `everyday-connectors` | CEFR (shared id) |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a small group | — | `subjunctive-basic` | CEFR (shared id) |
| `polite-requests` | register | ज़रा, कृपया (formal), -इएगा and question-form requests | ज़रा, कृपया, -इए [I] | `imperatives-three-levels`, `subjunctive-basic` | CEFR (shared id) |
| `informal-messages` | register | Messaging as people really do it: much of it in romanised Hindi with English, with free spellings, abbreviations and emoji; read and written, with Devanagari shown alongside | romanised spellings of क्या, है, नहीं [I] | `hinglish-everyday-register` | CEFR (shared id); real chat (judgement) |

**Placement.** The ne construction, compound verbs and obligation are the A2 core [I].
Compound verbs come early because natives use them in most perfective sentences
(`compound-verbs-intro`) *(judgement)*. `english-loans-in-hindi` and `informal-messages`
make Hinglish and romanised chat explicit. The session 8 additions at A2 (कोई and कुछ, को on
objects, -ने लगना, से for durations, doubled and echo words, the tag ना, lakh and crore,
festivals, and the h-coloured vowels heard in the commonest verbs) are all needed for A2
can-dos on routine, past experiences and shopping *(judgement)*.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. Setting adaptation: renting a flat, office life, coaching classes and college, bank and ID paperwork.

- Grammar (20): `conditionals-agar-to`, `presumptive-hoga`, `passive-jana`, `participles-hua-te-hue`, `causatives`, `reported-speech-ki`, `compound-verb-choice`, `continuative-and-repetitive`, `ergative-edge-cases`, `indirect-questions-and-ki`, `ne-vaala-agent`, `vocative-case-hi`, `reflexive-khud-and-reciprocal`, `manage-to-paana`, `permissive-ne-dena`, `equality-jaisa-jitna`, `jab-tak-clauses`, `relative-jis-jin-forms`, `infinitive-agreement`, `approximative-sa`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `register-doublets`, `confusable-verbs-hi`.
- Pronunciation (2): `loanword-sounds`, `vowel-reduction-fast-speech`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `hinglish-register-choice`, `respectful-plural-and-honorifics`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `conditionals-agar-to` | grammar | अगर … तो with the future, subjunctive or past for real and likely conditions | अगर … तो [I] | `subjunctive-basic`, `future-ga` | McGregor [I] |
| `presumptive-hoga` | grammar | The future of होना for guesses about now and the past; frequent in speech | होगा, होगी, होंगे [I] | `future-ga` | McGregor [I] |
| `passive-jana` | grammar | Perfective + जाना for the passive, common in notices, news and formal speech; inability passives recognised | perfective + जाना [I] | `ergative-ne` | McGregor [I] |
| `participles-hua-te-hue` | grammar | Adjectival participles with हुआ and adverbial -ते हुए and -ते ही | हुआ, -ते हुए, -ते ही [I] | `relative-jo-vo-basic`, `past-intransitive` | McGregor [I] |
| `causatives` | grammar | Verb pairs and triples for doing and getting done | बनना/बनाना/बनवाना [I] | `present-habitual` | McGregor [I] |
| `reported-speech-ki` | grammar | कहना कि with the original tense kept, and the colloquial direct quotation | कहना कि [I] | `relative-jo-vo-basic`, `ergative-ne` | McGregor [I] |
| `compound-verb-choice` | grammar | What जाना, लेना, देना, डालना, उठना and बैठना add; when the compound is not used (negatives, some questions) | — | `compound-verbs-intro` | McGregor [I] |
| `continuative-and-repetitive` | grammar | Continuation and gradual change | -ते रहना [I] | `present-habitual` | McGregor [I] |
| `ergative-edge-cases` | grammar | The ने exceptions in three groups: never ने (लाना); optional or variable (समझना, बोलना, भूलना); intransitive bodily-action verbs that take ने (छींकना, खाँसना, थूकना; नहाना optional); and spoken variation | — | `ergative-ne` | McGregor [I] |
| `indirect-questions-and-ki` | grammar | पता होना कि, मालूम होना कि and कि after verbs of thinking | — | `reported-speech-ki` | McGregor [I] |
| `ne-vaala-agent` | grammar | The agent and about-to forms: the one who, about to; the about-to use is recognised from A2 in frequent chunks | -ने वाला [I] | `oblique-infinitive-purpose` | McGregor [I] |
| `vocative-case-hi` | grammar | The forms for calling and addressing people (masculine -ए, plural -ओ without the nasal) heard in speeches, songs and calls to children; recognised first, then produced | -ए, -ओ [I] | `oblique-case`, `ji-and-respect-markers` | McGregor [I] |
| `reflexive-khud-and-reciprocal` | grammar | खुद and अपने आप for oneself and by oneself, आपस में and एक-दूसरे for each other, and the emphatic uses of अपना | खुद, अपने आप, आपस में, एक-दूसरे [I] | `reflexive-apna` | McGregor [I] |
| `manage-to-paana` | grammar | Verb stem + पाना for managing or not managing to do something, mostly in the negative, never with ने, against सकना | पाना [I] | `ability-sakna`, `ergative-ne` | McGregor [I] |
| `permissive-ne-dena` | grammar | The oblique infinitive + देना for letting or allowing, with the person allowed in को, against the compound verb with देना | -ने देना [I] | `oblique-infinitive-purpose`, `compound-verbs-intro` | McGregor [I] |
| `equality-jaisa-jitna` | grammar | Likeness and equality with जैसा, the correlatives जैसा … वैसा and जितना … उतना agreeing like adjectives, and बराबर | जैसा, वैसा, जितना, उतना [I] | `comparison-se-zyada`, `relative-jo-vo-basic` | McGregor [I] |
| `jab-tak-clauses` | grammar | जब तक for as long as, and जब तक with नहीं for until, where the नहीं does not make the clause negative; तब तक in the main clause | जब तक, तब तक [I] | `time-clauses-jab-tab`, `duration-se-and-tak` | McGregor [I] |
| `relative-jis-jin-forms` | grammar | The oblique relative forms जिस, जिन, जिसे, जिन्हें, जिसने, जिन्होंने with the matching उस and उन, and the order of relative and main clause in speech and writing | जिस, जिन, जिसने, जिन्होंने [I] | `relative-jo-vo-basic`, `ergative-ne` | McGregor [I] |
| `infinitive-agreement` | grammar | The infinitive as a masculine verbal noun (oblique -ने before postpositions), and its agreement with a feminine object in obligation (-नी है), kept in careful speech and often dropped in casual speech | -ना, -ने, -नी [I] | `obligation-hai-padna-chahiye`, `ergative-ne` | McGregor [I]; spoken variation [I] |
| `approximative-sa` | grammar | The suffix -सा agreeing like an adjective for -ish and rather, for like after pronouns and nouns, and in fixed chunks such as कौन-सा and बहुत-सा | -सा, -सी, -से [I] | `adjective-agreement-hi`, `reduplication-and-echo-words` | McGregor [I] |
| `work-and-study-vocab` | vocabulary | Office life, exams, college and coaching | — | — | CEFR (shared id) |
| `technology-internet-vocab` | vocabulary | Apps, phones and online services, mostly English words in Hindi grammar | — | — | CEFR (shared id) |
| `housing-vocab` | vocabulary | Renting, landlords, flats and societies | — | — | CEFR (shared id) |
| `everyday-admin-vocab` | vocabulary | Banks, ID documents, forms and offices | — | — | CEFR (shared id) |
| `false-friends` | vocabulary | English words used with Indian meanings, and Hindi words that look like cognates, keyed by native language | — | `english-loans-in-hindi` | CEFR (shared id) |
| `register-doublets` | vocabulary | The same meaning in an everyday word (often of Persian or Arabic origin, or English) and a formal Sanskrit-derived word | मदद/सहायता, कोशिश/प्रयास [I] | `everyday-vocab` | McGregor [I]; register (judgement) |
| `confusable-verbs-hi` | vocabulary | Verb sets learners mix up: knowing (जानना, पहचानना, पता होना, and आना for a skill), bringing and taking (लाना, ले आना, ले जाना), leaving (छोड़ना, निकलना, चले जाना), and मिलना for meeting and for getting (added 9 Dec 2026, migration) | जानना, पहचानना, ले जाना, छोड़ना [I] | `common-verbs`, `compound-verbs-intro`, `skills-with-aana` | McGregor [I]; learner errors (judgement) |
| `loanword-sounds` | pronunciation | ज़, फ़, ऑ and English clusters as different speakers say them; all common variants accepted | ज़रूर/जरूर, कॉलेज [I] | `script-nuqta-letters`, `english-loans-in-hindi` | McGregor [I] |
| `vowel-reduction-fast-speech` | pronunciation | Shortened and centralised vowels and dropped syllables in fast speech and songs | — | `connected-speech-hi` | Spoken observation [I] |
| `spoken-fillers` | phrasing | मतलब, यार, अच्छा, वैसे, actually and basically as natives use them | — | `emphatic-particles-hi-bhi-to` | CEFR (shared id) |
| `idioms` | phrasing | Frequent muhavare, attested in Okiri captions | — | `everyday-vocab` | CEFR (shared id) |
| `sequencing-a-story` | phrasing | पहले, फिर, उसके बाद, आख़िर में with past forms | — | `conjunctive-kar`, `time-clauses-jab-tab` | CEFR (shared id) |
| `expressing-opinion` | phrasing | लगना, मेरे ख़याल से and मेरी राय में | — | `lagna-constructions` | CEFR (shared id) |
| `cause-and-consequence` | phrasing | क्योंकि, इसलिए, की वजह से and के कारण | — | `everyday-connectors` | CEFR (shared id) |
| `complaints-and-problems` | phrasing | Explaining a problem at a shop, office or with a landlord | — | `polite-requests` | CEFR (shared id) |
| `hopes-plans-ambitions` | phrasing | सोचना, इरादा and the subjunctive for wishes | — | `conditionals-agar-to` | CEFR (shared id) |
| `online-comments-and-replies` | phrasing | Comment-section Hindi and Hinglish | — | `informal-messages` | CEFR (shared id) |
| `summarising-a-short-text` | phrasing | Passing on the gist of an article or message | — | `reported-speech-ki` | CEFR (shared id) |
| `checking-understanding` | phrasing | मतलब …? and repeating back | — | `reported-speech-ki` | CEFR (shared id) |
| `informal-go-between` | phrasing | Relaying between a Hindi speaker and someone else | — | `reported-speech-ki` | CEFR (shared id) |
| `formal-register` | register | Formal Hindi for offices, interviews and announcements: आप forms, -इए, passives and formal vocabulary | — | `passive-jana`, `register-doublets` | CEFR (shared id) |
| `hinglish-register-choice` | register | Where Hinglish fits (friends, offices, social media, many films) and where Hindi is expected (news, government, elders in some settings, formal writing) | — | `hinglish-everyday-register`, `formal-register` | Register (judgement) |
| `respectful-plural-and-honorifics` | register | Plural agreement and आप forms for one respected person, and talking about elders who are not present | — | `ji-and-respect-markers` | McGregor [I] |

**Placement.** Conditionals, the presumptive, the passive, participles and reported speech
are the B1 core. `register-doublets` and `hinglish-register-choice` bring in register
choice, because B1 learners start meeting news and formal Hindi. The session 8 B1 grammar
additions fill the gaps between the A2 core and B1 storytelling and opinion: the oblique
relatives, जब तक, जैसा and जितना, पाना and -ने देना, the reflexive खुद and the reciprocal,
infinitive agreement, the vocative and -सा *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (9): `counterfactual-conditionals`, `passive-agent-dwara`, `participial-written-syntax`, `double-causatives`, `subjunctive-and-mood-extended`, `presumptive-and-contingent-past`, `ergative-in-complex-verbs`, `word-order-and-focus-hi`, `discourse-reference-hi`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (1): `standard-and-regional-sounds`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `news-hindi-register`, `hinglish-social-varieties`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `counterfactual-conditionals` | grammar | अगर … होता तो with the imperfective participle for what would have happened | अगर … -ता, तो … -ता [I] | `conditionals-agar-to` | McGregor [I] |
| `passive-agent-dwara` | grammar | The agent with द्वारा and से in news and official writing | द्वारा [I] | `passive-jana` | McGregor [I] |
| `participial-written-syntax` | grammar | Long participial phrases before the noun, typical of news and essays | — | `participles-hua-te-hue` | McGregor [I] |
| `double-causatives` | grammar | Second causatives with से for the person made to act | — | `causatives` | McGregor [I] |
| `subjunctive-and-mood-extended` | grammar | The subjunctive after चाहना कि, ताकि, शायद and in polite formal requests | — | `subjunctive-basic` | McGregor [I] |
| `presumptive-and-contingent-past` | grammar | गया होगा and the contingent forms | — | `presumptive-hoga` | McGregor [I] |
| `ergative-in-complex-verbs` | grammar | Agreement and ने with compound and conjunct verbs in the perfective | — | `ergative-edge-cases`, `compound-verb-choice` | McGregor [I] |
| `word-order-and-focus-hi` | grammar | The neutral order and its variations: the focused item just before the verb, topics fronted, material placed after the verb as an afterthought, and how ही, भी and तो move with focus | — | `emphatic-particles-hi-bhi-to`, `relative-jis-jin-forms` | Kachru 2006 [I]; Kidwai 2000 [I] |
| `discourse-reference-hi` | grammar | Dropping known subjects and objects across sentences, यही and वही for the very one, उक्त and निम्नलिखित in formal writing, and tracking who is who in a story | यही, वही, उक्त [I] | `relative-jis-jin-forms`, `demonstratives-hi` | Kachru 2006 [I] |
| `news-and-media-vocab` | vocabulary | News vocabulary, much of it formal Sanskrit-derived | — | `register-doublets` | CEFR (shared id) |
| `society-politics-vocab` | vocabulary | Elections, parliament, policy and social issues | — | `register-doublets` | CEFR (shared id) |
| `business-and-economy-vocab` | vocabulary | Markets, prices, companies and jobs | — | `register-doublets` | CEFR (shared id) |
| `science-environment-vocab` | vocabulary | Climate, health and technology terms | — | `register-doublets` | CEFR (shared id) |
| `arts-culture-vocab` | vocabulary | Film, music, literature and festivals | — | `register-doublets` | CEFR (shared id) |
| `word-building` | vocabulary | Prefixes and suffixes from both the Sanskrit and the Persian layer (-ता, -त्व, -ई, -दार, बे-, ना-, अ-) | — | `register-doublets` | CEFR (shared id) |
| `standard-and-regional-sounds` | pronunciation | Recognising regional features in Hindi speech (s/sh, z/j, vowel shifts) without marking them wrong | — | `loanword-sounds` | Spoken observation [I] |
| `argument-connectors` | phrasing | इसके अलावा, दूसरी ओर, इसलिए and हालाँकि | — | `participial-written-syntax` | CEFR (shared id) |
| `concession-and-opposition` | phrasing | हालाँकि, फिर भी, बावजूद | — | `argument-connectors` | CEFR (shared id) |
| `facilitating-a-discussion` | phrasing | Inviting views and moving a discussion along | — | `formal-register` | CEFR (shared id) |
| `hedging-and-nuance` | phrasing | शायद, लगना and the presumptive for softening | — | `presumptive-hoga` | CEFR (shared id) |
| `online-collaboration` | phrasing | Work group chats in Hinglish | — | `online-comments-and-replies` | CEFR (shared id) |
| `polite-disagreement` | phrasing | Disagreeing with elders and seniors respectfully | — | `hedging-and-nuance` | CEFR (shared id) |
| `reformulating` | phrasing | मतलब, यानी, दूसरे शब्दों में | — | `reported-speech-ki` | CEFR (shared id) |
| `relaying-detailed-arguments` | phrasing | Passing on arguments from a news report or talk | — | `reported-speech-ki`, `passive-agent-dwara` | CEFR (shared id) |
| `structuring-an-argument` | phrasing | Essay and talk structure | — | `argument-connectors` | CEFR (shared id) |
| `verb-noun-collocations` | phrasing | Fixed noun-verb pairs with करना, होना, लेना, देना | — | `conjunct-verbs-karna-hona` | CEFR (shared id) |
| `professional-writing-register` | register | Office emails and letters, which in practice are often in English or Hinglish; formal Hindi letters for government | — | `formal-register` | CEFR (shared id) |
| `news-hindi-register` | register | The formal Sanskrit-derived vocabulary and passive syntax of TV and print news, against the plainer style of digital news | — | `formal-register`, `news-and-media-vocab` | Register (judgement) |
| `hinglish-social-varieties` | register | Recognising heavy-English upper-class speech, corporate Hinglish, Mumbai speech and youth styles, and what each signals; recognition only | — | `hinglish-register-choice` | Kachru 1978 [I] |

**Placement.** News Hindi, formal passives and participial written style; Hinglish social
styles recognised. Word order and focus (`word-order-and-focus-hi`) and reference across
sentences (`discourse-reference-hi`) were added in session 8 for G25 and G28 *(judgement)*.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (1): `formal-literary-syntax`.
- Vocabulary (5): `tatsama-word-formation`, `urdu-poetic-register`, `academic-lexicon`, `proverbs-and-references`, `synonym-precision`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `regional-hindi-recognition`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `formal-literary-syntax` | grammar | Formal word-order variation and literary constructions in essays and fiction | — | `participial-written-syntax` | McGregor [I] |
| `tatsama-word-formation` | vocabulary | How formal vocabulary is built from Sanskrit roots and compounds (samas), for reading news and official text | — | `word-building` | McGregor [I] |
| `urdu-poetic-register` | vocabulary | The Perso-Arabic vocabulary of film songs, shayari and ghazals; recognition only | — | `register-doublets` | Register (judgement) |
| `academic-lexicon` | vocabulary | Academic Hindi vocabulary | — | `tatsama-word-formation` | CEFR (shared id) |
| `proverbs-and-references` | vocabulary | Lokoktiyan and references to films and epics | — | `idioms` | CEFR (shared id) |
| `synonym-precision` | vocabulary | Choosing between everyday, Sanskrit-derived and Perso-Arabic synonyms | — | `register-doublets` | CEFR (shared id) |
| `expressive-intonation` | pronunciation | Intonation for sarcasm, surprise and emphasis | — | `phrase-stress-hi` | CEFR (shared id) |
| `debate-and-persuasion` | phrasing | Arguing a case in a TV-debate or comment-thread style, without the shouting | — | `structuring-an-argument` | CEFR (shared id) |
| `explaining-cultural-references` | phrasing | Explaining references to films, festivals, epics and cricket | — | `proverbs-and-references` | CEFR (shared id) |
| `idiomatic-fluency` | phrasing | Using muhavare naturally, attested ones only | — | `idioms` | CEFR (shared id) |
| `irony-and-understatement` | phrasing | Recognising sarcasm and taunts (taane) in speech and comedy | — | `expressive-intonation` | CEFR (shared id) |
| `steering-a-discussion` | phrasing | Leading a meeting or family discussion with respect for seniority | — | `facilitating-a-discussion` | CEFR (shared id) |
| `storytelling-and-anecdote` | phrasing | Telling stories as stand-up comics and storytellers do | — | `sequencing-a-story` | CEFR (shared id) |
| `synthesis-of-sources` | phrasing | Combining several articles or clips into one account | — | `relaying-detailed-arguments` | CEFR (shared id) |
| `wordplay-and-humour` | phrasing | Puns across Hindi and English, rhymes and meme humour | — | `hinglish-register-choice` | CEFR (shared id) |
| `written-cohesion` | phrasing | Linking a long text in formal Hindi | — | `argument-connectors` | CEFR (shared id) |
| `register-switching` | register | Moving between Hinglish, everyday Hindi and formal Hindi in one conversation, as natives do | — | `hinglish-register-choice`, `formal-register` | CEFR (shared id) |
| `online-tone-and-register` | register | Comment-section and creator styles, and hostile styles recognised | — | `informal-messages` | CEFR (shared id) |
| `strong-language-awareness` | register | Recognising swearing and insults in film and online; never produced in tasks; recognition only | — | `tu-tum-aap` | CEFR (shared id) |
| `literary-and-journalistic-register` | register | Editorials, columns and modern fiction | — | `news-hindi-register` | CEFR (shared id) |
| `regional-hindi-recognition` | register | Recognising Mumbai speech, Haryanvi, Bihari and other regional Hindi in films and clips; recognition only | — | `standard-and-regional-sounds` | Dialect descriptions [I] |

**Placement.** `urdu-poetic-register`, `strong-language-awareness` and
`regional-hindi-recognition` are recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (1): `literary-hindi-recognition`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `hindi-urdu-continuum`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `literary-hindi-recognition` | grammar | Older literary Hindi and Braj or Awadhi forms in poetry and devotional songs; recognition only | — | `formal-literary-syntax` | Literary history [I] |
| `connotation-and-nuance` | vocabulary | Connotation across the Sanskrit, Perso-Arabic and English layers | — | `synonym-precision` | CEFR (shared id) |
| `rare-and-literary-lexicon` | vocabulary | Rare and literary words | — | `academic-lexicon` | CEFR (shared id) |
| `prosody-for-precision` | pronunciation | Using emphasis and phrasing to separate meanings | — | `expressive-intonation` | CEFR (shared id) |
| `regional-accents` | pronunciation | Following fast regional speech; recognition only | — | `regional-hindi-recognition` | CEFR (shared id) |
| `allusion-and-wordplay` | phrasing | Allusions to epics, film dialogue and poetry, and layered wordplay | — | `wordplay-and-humour` | CEFR (shared id) |
| `building-consensus` | phrasing | Building agreement in a family or office hierarchy | — | `steering-a-discussion` | CEFR (shared id) |
| `explaining-how-a-text-works` | phrasing | Explaining slant, framing and register choice in Hindi news | — | `synthesis-of-sources` | CEFR (shared id) |
| `fine-modification` | phrasing | Fine shades of certainty and politeness | — | `hedging-and-nuance` | CEFR (shared id) |
| `genre-conventions` | phrasing | Conventions of invitations, condolences, speeches and columns | — | `written-cohesion` | CEFR (shared id) |
| `managing-online-friction` | phrasing | Calming a heated comment thread | — | `online-tone-and-register` | CEFR (shared id) |
| `self-repair-and-restructuring` | phrasing | Restructuring smoothly mid-sentence | — | `idiomatic-fluency` | CEFR (shared id) |
| `social-meaning-of-variation` | register | What English mixing, Sanskrit or Perso-Arabic word choice and regional features say about a speaker | — | `register-switching`, `regional-hindi-recognition` | CEFR (shared id) |
| `institutional-and-diplomatic-register` | register | Official, parliamentary and ceremonial Hindi | — | `professional-writing-register` | CEFR (shared id) |
| `cross-cultural-mediation` | register | Mediating between Indian and other cultures on family, hierarchy and directness | — | `explaining-cultural-references` | CEFR (shared id) |
| `hindi-urdu-continuum` | register | Understanding spoken Urdu and the shared Hindustani base, and how the two standards differ in script and formal vocabulary; recognition only for Urdu | — | `urdu-poetic-register`, `social-meaning-of-variation` | Hindustani descriptions [I] |

**Placement.** `literary-hindi-recognition`, `regional-accents` and
`hindi-urdu-continuum` are recognition only; `literary-hindi-recognition` is grammar and
needs the recognition-only exemption.

---

## Script track (Pre-A1 / A1)

`validate.py` accepts only A1–C2, so the script track lives inside A1 with `script-` ids
(`validate.py` unchanged).

### Order and grouping

Grouped by **frequency and confusability**, sound first, real words only *(judgement)*:

| Step | Concept | Content | Why this order |
|---|---|---|---|
| 1 | `script-devanagari-basics` | The headline, inherent a, left to right | The idea of an abugida |
| 2 | `script-consonants-core` | Set 1: क र न म ह स त ल; set 2: ज प ब य व द ग | Frequency first [I]; real words from the first lesson with the inherent a |
| 3 | `script-vowel-letters`, `script-matras` | आ ी े ि ो first, then the rest | The commonest matras unlock most words [I] |
| 4 | `script-schwa-deletion` | Final and medial silent a | Without it every word is read wrongly |
| 5 | `script-varga-grid` | The remaining consonants in the grid | The grid explains aspiration and retroflexion |
| 6 | `script-nasal-marks` | Dot and moon-dot | हाँ, मैं, में, हिंदी |
| 7 | `script-confusable-letters` | Look-alike and sound-alike sets | After all letters are known |
| 8 | `script-common-conjuncts`, `script-r-forms` | क्या, स्त, प्र, त्र, क्ष, ज्ञ, reph and rakar | The 20 most frequent clusters only [I] |
| 9 | `script-nuqta-letters` | ड़ ढ़, then ज़ फ़ क़ ख़ ग़ | Flaps are native and frequent |
| 10 | `script-handwriting-strokes`, `script-keyboard-input` | Tracing and typing | Writing after reading |
| 11 | `script-reading-fluency` | The gate | Reading aids switch off |

Rare signs, rarer conjuncts and Devanagari digits wait for A2 (`script-rare-signs`,
`script-devanagari-numerals`), recognition only.

### Reading aids and when they fade

Romanisation matters more for Hindi than for Korean because Hindi readers see it daily (chat,
signs, film titles) [I]. The policy *(judgement)*:
1. **Learner romanisation** under Devanagari during the script track, in a simple
   Hinglish-style scheme with long vowels doubled and schwa deletion applied (as words are
   said, not letter by letter); ISO 15919 available in settings for learners who want it.
2. **Per-akshara fade:** romanisation hides for a word once every letter and matra in it is
   proved in two recognition items; it returns for a letter whose mastery slips.
3. **After `script-reading-fluency`:** no romanisation by default in captions or lessons.
   Tap-to-read gives audio and romanisation on request at every level.
4. **Romanised input stays accepted** in chat-style tasks at every level (real usage); in
   reading and writing tasks after the gate, Devanagari is required, with typing through the
   transliteration keyboard allowed.

### Finger tracing against recognition only

| Item | Practice | Why |
|---|---|---|
| The 10 vowel letters (without ऋ) and the matras | **Tracing** | Every word uses them; ि ordering needs the hand |
| The 31 common consonants (the 33 of the grid without ङ and ञ) | **Tracing**, by frequency set | Core shapes |
| ड़ ढ़ | Tracing | Native, frequent |
| The 20 most frequent conjuncts and half forms, reph and rakar | **Tracing** | Clusters are where handwriting and reading break |
| ज़ फ़ क़ ख़ ग़ | Recognition (dot added by tapping) | Optional in writing |
| ऋ, visarga, ङ ञ, rare conjuncts, Devanagari digits | Recognition only | Rare in everyday text |
| Words and sentences | Typing, not tracing | Phones are how learners write Hindi |

Stroke data and licences are in `docs/languages/hi.md` §E; no open Devanagari stroke-order
dataset with a commercial licence was found, so Okiri authors its own.

---

## Vocabulary targets per level

**Method:** thematic concepts are the spine; growth comes from a **spoken frequency list** fed
through tap-to-learn, reviews and micro-drills, most frequent first, ranks kept server-side.
The corpora and licences are in `docs/languages/hi.md` §2; the list is built from real
speech first (IndicVoices' extempore and conversational speech, pool captions), checked against
web text.

| Level | Receptive target (cumulative lemmas) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family on both sides, food, numbers to 100, town, transport, the respect words |
| A2 | ~2,000 | Shopping and UPI, travel, health, routine, cricket and films, feelings, English loans |
| B1 | ~3,000 | Work and study, technology, housing, admin, register doublets |
| B2 | ~5,000 | News, politics, economy, science, arts; word building in both layers |
| C1 | ~7,500+ | Academic and formal Sanskrit-derived vocabulary, Urdu poetic words for recognition |
| C2 | ~10,000+ | Literary and rare words, connotation |

**Planning numbers, not research findings** [I]. English spans are not counted.

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Ten oral vowels in practice, in short/long pairs that differ in quality
(`vowel-length-and-quality`), plus contrastive nasal vowels (`nasal-vowels`). ai and au are
usually monophthongs in standard Hindi [I].

**Consonants** [I]:
- **Stops in five places** (velar, palatal, retroflex, dental, labial), each voiceless or
  voiced and plain or aspirated: the four-way contrast (`aspiration-and-voicing`).
- **Dental against retroflex** (`dental-and-retroflex`); retroflex flaps ड़ ढ़
  (`retroflex-flaps`).
- **Nasals, r (a tap or trill), l, v (often [ʋ] or [w]), y, s, sh, h (often breathy).**
- **Breathy sonorants** [mʱ nʱ lʱ rʱ ɽʱ], written म्ह, न्ह, ल्ह and so on, in A1 forms such as
  तुम्हें, उन्हें, तुम्हारा (`script-common-conjuncts`, `aspiration-and-voicing`).
- **Letters whose Hindi value differs from the grid:** ष said like श; ज्ञ said gy; क्ष said
  kʃ; ऋ and ृ said ri; ण often said n; ङ and ञ only before a stop of their row.
- **Loan sounds** ज़ फ़ and others, merged with ज and फ by many speakers (`loanword-sounds`).

**Schwa deletion** is the biggest reading-pronunciation gap: written inherent vowels that are
not said (`script-schwa-deletion`, `schwa-deletion-in-speech`).

**Prosody.** No tone; weak word stress by syllable weight; phrase-final emphasis and rising
yes/no questions (`phrase-stress-hi`, `question-intonation`).

**What a transcript can and cannot score.** *Can, weakly:* a wrong vowel length or a missing
aspiration where it yields another word (काल/खाल), dental against retroflex where it yields
another word, a wrong gender ending. *Cannot:* aspiration and retroflexion when the word is
still recognised, nasalisation, schwa deletion, prosody. These need the pronunciation card's
audio scoring (MMS or Omnilingual), with Azure pronunciation assessment `hi-IN` as a benchmark
(`docs/languages/hi.md` §4). Reference audio is standard Delhi-region Hindi.

---

## Contrast notes per native language

Notes on concepts, keyed by id. All are [I].

### English (en), including heritage learners

- `sov-and-postpositions`, `relative-jo-vo-basic`: verb-final order, postpositions and
  correlatives reverse English patterns.
- `noun-gender-hi`, `adjective-agreement-hi`, `possessive-ka-ke-ki`: no gender in English;
  का agreeing with the possessed thing is new.
- `ergative-ne`, `ergative-edge-cases`: no equivalent; the most persistent error from A2.
- `dative-subjects-mujhe`, `having-ke-paas`: English "I like", "I have" become "to me … is".
- `aspiration-and-voicing`, `dental-and-retroflex`: English aspirates by position and has
  alveolar t d, so both contrasts are new; English speakers hear ट as t.
- `script-schwa-deletion`: romanised learners over-pronounce the inherent a.
- `tu-tum-aap`: one English you against three.
- `hinglish-everyday-register`, `english-loans-in-hindi`: positive transfer, but Indian
  English pronunciation and meanings differ (`false-friends`).
- **Heritage learners:** strong listening, weak Devanagari and formal register.

### Spanish (es)

- `aspiration-and-voicing`: Spanish has voicing but no aspiration.
- `noun-gender-hi`, `adjective-agreement-hi`: two genders in both (positive transfer), with
  different assignment.
- `tu-tum-aap`: tú/usted map partly onto तुम/आप.
- `dental-and-retroflex`: Spanish t d are dental (positive transfer); retroflexes are new.
- `sov-and-postpositions`: word order is new.

### Chinese, Simplified (zh-Hans)

- `aspiration-and-voicing`: Mandarin contrasts aspiration (positive transfer) but not voicing.
- `noun-gender-hi`, all agreement concepts: no gender or inflection in Mandarin.
- `dental-and-retroflex`: Mandarin retroflex sibilants help partly with retroflex stops.
- `relative-jo-vo-basic`: Mandarin relatives precede the noun; Hindi uses correlatives.
- `phrase-stress-hi`: learners may add pitch to every syllable.

### Portuguese, Brazil (pt-BR)

- `noun-gender-hi`: two genders (positive transfer); assignment differs.
- `aspiration-and-voicing`, `dental-and-retroflex`: both new; Brazilian t and d before i
  become affricates, which must not carry over.
- `nasal-vowels`: Portuguese nasal vowels transfer well.
- `tu-tum-aap`: você/o senhor partly.

### French (fr)

- `nasal-vowels`: positive transfer.
- `aspiration-and-voicing`: French has no aspiration.
- `noun-gender-hi`: two genders (positive transfer); assignment differs.
- `tu-tum-aap`: tu/vous map onto तुम/आप partly; तू has no French equivalent.
- `dental-and-retroflex`: French t d are dental (positive transfer).

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts:** `hinglish-social-varieties`, `urdu-poetic-register`,
   `strong-language-awareness`, `regional-hindi-recognition`, `regional-accents`,
   `literary-hindi-recognition`, `hindi-urdu-continuum`, `script-rare-signs`,
   `script-devanagari-numerals`, and (added 9 Dec 2026, to match the notes)
   `standard-and-regional-sounds`, `loanword-sounds`, `rare-and-literary-lexicon`.
   `proverbs-and-references` stays productive (C1 idiomatic use). One is grammar (`literary-hindi-recognition`) and needs the
   recognition-only exemption, as `ln.md` §12.
2. **Hinglish grading.** Accept any answer where the Hindi frame is right and the English words
   are ones natives use, and any pure-Hindi answer. Flag, don't fail, heavy English where the
   item asks for formal register (B1+). Never require an English insertion.
3. **Address grading.** आप is always accepted; तुम where the task sets a peer relationship;
   तू only where the task sets intimacy, and flagged elsewhere with the social reason.
4. **Negated present tenses.** नहीं + participle and नहीं + participle + auxiliary are both
   correct; never mark either wrong. The auxiliary-less form is the common spoken one.
5. **Agreement grading.** Gender and ने agreement errors are grammar errors from their level;
   the grader shows which noun the verb should agree with.
6. **Spelling tolerance.** Nuqta never required except ड़ ढ़; anusvara for chandrabindu
   accepted; chandrabindu with an above-headline vowel sign (the reverse) flagged as
   non-standard, not failed; standard variant spellings accepted; romanised answers accepted in chat tasks and
   converted for feedback.
7. **Attestation for slang and idiom,** as `ln.md` §12: only expressions attested in Okiri's
   captions or a cited source.

---

## Judgement calls to verify

1. **The script gate** (as Korean): pronunciation category plus an engine gate, or a new
   `script` category.
2. **A1 size (71, 15 in the script track).** If learners stall, move `ability-sakna`,
   `infinitive-want-chahna`, `skills-with-aana` and `having-ke-paas` to A2.
3. **Past of going and coming at A1, ने at A2:** check against course order.
4. **Compound verbs at A2 for production:** many courses wait until B1 [I].
5. **Learner romanisation scheme** (Hinglish-style with schwa deletion) against ISO 15919 as
   the default.
6. **Heritage placement:** level check, with the script track as a separate path.
7. **Nuqta and chandrabindu tolerance** in grading.
8. **Vocabulary targets** and the decision not to count English spans.
9. **Hindi and Urdu framing** (`hindi-urdu-continuum` at C2): respectful framing and placement
   to be confirmed; Urdu-script support is not planned.
10. **What the transcript can score** assumes an unbiased recogniser.

Owner items from the reviews (`reviews/hi.md` disagreement log, status `owner`; added in the
migration, 9 Dec 2026):

11. **Linguistic fixes resting on [I]** (O1): the schwa exception class, the invariant oblique
    -आ class, the letter values ष, ज्ञ, क्ष, ऋ and ण, breathy sonorants, the regional status of
    हम for I, 89 and 99 and the feminine -आ class, the nasal pairs other than हंस/हँस. Opening
    McGregor, Ohala 1983 or Kachru 2006 settles each.
12. **The ने groups** (O2): whether बोलना and भूलना take ने variably in speech; variable verbs are
    accepted either way meanwhile.
13. **Placements against a learner curriculum** (O3): the Kendriya Hindi Sansthan, Hindi-Urdu
    Flagship and STARTALK curricula are unopened; every placement, including the A1 chunk calls,
    `ne-vaala-agent` and `indefinites-koi-kuch`, is *(judgement)*.
14. **Prerequisite edges kept with reasons** (O4): `everyday-connectors` ← `conjunctive-kar`
    and `relaying-simple-information` ← `having-ke-paas`; the owner may drop either.
15. **Mastery and feed defaults** (O5): the Mastery evidence and Feed lines from B1 to C2 are
    category defaults; refining them per concept is content-authoring work.
16. **Frequency sources** (O6): the IndicVoices gate terms and the Leipzig terms page are
    unread; the Aksharantar licence shows only "cc"; the COMI-LINGUA dataset terms are unread.
17. **Stanza Hindi model** (O7): tagged Apache-2.0 but trained on CC BY-NC-SA data; is
    evaluation-only the right boundary?
18. **Learner gender and casual agreement** (O8): an optional learner-gender setting for
    agreement; accepting non-agreeing infinitives in casual speech (`infinitive-agreement`).
19. **What the pronunciation card scores** (O9): h-coloured vowels and nukta sounds, accepted
    either way today.
20. **The A1 chunk route** (O10): मैंने + fixed perfectives and chunk-level A1 mastery for
    `ability-sakna`, `skills-with-aana`, `infinitive-want-chahna` and `having-ke-paas`.
21. **Migration additions not reviewed** (O11): resolved 9 Dec 2026. A third AI checker
    (reviewer C) read `manner-adverbs-hi`, `confusable-verbs-hi`, the coverage block, the Use and
    Pitfalls text of the vocabulary and pronunciation entries, the phonology tables and the
    frequency licence; its 12 findings are applied (`reviews/hi.md`, "Post-migration check").
22. **Index drift outside this pass** (O12): `docs/curriculum/README.md` still lists hi at 201
    concepts; it should read 228 (A1 71, A2 48, B1 43, B2 29, C1 21, C2 16). Its owner updates it.
23. **Editorial check of sensitive glosses** (O13): every gloss in `festivals-and-religion-vocab`
    and `strong-language-awareness` passes the brief §6 editorial policy; only AI reviewers have
    read the wording.

---

## Sources

**Checked in this session (8 December 2026):**
- **Central Hindi Directorate,** *Devanagari lipi evam Hindi vartani ka manakikaran*, revised
  edition 2024: https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf
  (found by search; site returned HTTP 200 today) [V, secondary: content not read in full].
  **Re-opened 9 December 2026 by the resolver:** the PDF downloaded (HTTP 200, 15.2 MB); the
  title page reads देवनागरी लिपि एवं हिंदी वर्तनी का मानकीकरण, संशोधित संस्करण 2024, and §3.6.2
  (anusvara and chandrabindu) was read [V].

**From knowledge, not checked [I]:** McGregor, R. S., *Outline of Hindi Grammar* (OUP);
Snell, R. & Weightman, S., *Complete Hindi*; Kachru, Y. (2006) *Hindi* (John Benjamins); Ohala,
M. (1983) *Aspects of Hindi Phonology*; Kachru, B. (1978) on code-mixing; ACTFL guidelines;
added in session 8: Abbi, A. (1992) *Reduplication in South Asian Languages* (Allied);
Kidwai, A. (2000) *XP-Adjunction in Universal Grammar: Scrambling and Binding in Hindi-Urdu*
(OUP).

**Repository documents:** `docs/curriculum/can-do.md`, `docs/curriculum-map.md`,
`docs/launch-languages.md`, `docs/redesign-pass3-notes.md` (non-Latin decisions),
`docs/curriculum/es.md`, `de.md` and `tl.md` (format and the Taglish model),
`docs/native-language-plan.md` (Hindi as a native language), `docs/languages/hi.md`.

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, written in the migration (9 Dec 2026)
from the old completeness table (`notes/hi.md` §1 in the interim format) and this map. One row
per universal domain of STANDARD §3.3; all 103 shared ids of `can-do.md` §2 are in the map, so
no `shared:` row is needed [V computed]; `specific` rows list the Hindi-specific concepts no
domain row names. Notes are [I] unless tagged.

```coverage
g-nominal-classification | noun-gender-hi | Two grammatical genders, masculine and feminine; no noun classes or classifiers [I]
g-determiners-definiteness | demonstratives-hi, differential-object-ko, indefinites-koi-kuch | No articles: definiteness and specificity come from context, the demonstratives, एक for a specific indefinite, and को on specific objects (A2) [I]
g-number | plurals-direct, oblique-case, numbers-1-to-100 | Direct plural by gender class; plural -ओं in the oblique; nouns after numerals take the plural [I]
g-personal-reference | pronouns-hi, discourse-reference-hi | Pronouns with fused oblique forms (मुझे, उसे); third person = demonstratives; subject drop when clear [I]
g-present-nonpast | present-habitual, present-progressive | Participle + auxiliary; no synthetic present [I]
g-core-irregular-verbs | copula-hona-present, copula-past-tha, common-verbs, past-intransitive | होना is the irregular core; irregular perfectives (गया, किया, दिया, लिया) carried by common-verbs and the past [I]
g-copula-existential | copula-hona-present, copula-past-tha, having-ke-paas | होना for identity, description, location and existence; no separate existential verb [I]
g-possession | possessive-ka-ke-ki, having-ke-paas, reflexive-apna | Possession by का/के/की agreeing with the possessed; have by के पास (objects) and को/का for kin and body [I]
g-negation-basic | negation-nahin-na-mat | नहीं, मत, न
g-questions-basic | yes-no-questions-kya, question-words-hi | क्या as optional yes/no marker; wh-words in place before the verb
g-modification-basic | adjective-agreement-hi, common-adjectives | -आ adjectives agree in gender, number and case; invariable adjectives; prenominal
g-space-basic | sov-and-postpositions, core-postpositions-hi, oblique-case, compound-postpositions | Postpositions after the oblique noun; compound postpositions from A2
g-modality-basic | ability-sakna, infinitive-want-chahna, skills-with-aana | A1 at chunk level (resolver, reviewer B7)
g-future-near | future-ga, ne-vaala-agent | No separate near-future form: the -गा future and the present for plans at A1; -ने वाला for about-to is recognised from A2 and taught at B1 [I]
g-past-core | past-intransitive, ergative-ne, perfect-tenses | Perfective participle; split ergativity with ने from A2
g-past-aspect | past-habitual-and-progressive | Past habitual -ता था and past progressive रहा था against the perfective
g-future-simple | future-ga | The synthetic future -ऊँगा/-एगा/-ओगे/-एँगे with gender endings
g-object-reference | differential-object-ko, pronouns-hi | Fused object pronouns (मुझे, उसे) and को on specific or animate objects; the verb agrees with an object only when the subject is marked (ने, or the dative of obligation frames) and the object has no को [I]
g-reflexive-middle | reflexive-apna, reflexive-khud-and-reciprocal | अपना, ख़ुद, आपस में; no reflexive verb form [I]
g-imperative | imperatives-three-levels | Three levels matching तू, तुम, आप, plus the infinitive as instruction
g-comparison | comparison-se-zyada, equality-jaisa-jitna | से + adjective (+ ज़्यादा/कम), सबसे; equality with जैसा and जितना
g-adverbs | manner-adverbs-hi, reduplication-and-echo-words, participles-hua-te-hue | Manner adverbs with से and तरह से, the -ए forms (ऐसे, धीरे), reduplicated adverbs, adverbial participles; manner-adverbs-hi added in the migration (9 Dec 2026)
g-time-relations | duration-se-and-tak, present-progressive, perfect-tenses, time-clauses-jab-tab | Since and for with से + present; तक; in progress with रहा; recent past by the perfect
g-deixis | demonstratives-hi | Near यह/ये and far वह/वो, oblique इस/उस/इन/उन, यहाँ/वहाँ
g-quantity | indefinites-koi-kuch, approximative-sa, large-numbers-lakh-crore | कुछ, कोई, सब, बहुत; -सा; lakh and crore
g-relative-basic | relative-jo-vo-basic | Correlative जो … वो
g-necessity-obligation | obligation-hai-padna-chahiye | Dative subject + infinitive + है / पड़ना / चाहिए
g-word-order-clauses | sov-and-postpositions, word-order-and-focus-hi, relative-jo-vo-basic | Verb-final in main and subordinate clauses; finite कि-clauses follow the verb; relatives are correlative
g-case-system | oblique-case, core-postpositions-hi, ergative-ne, dative-subjects-mujhe, vocative-case-hi | Direct, oblique and vocative case on nouns, with postpositions carrying the relations; started at A1 because every postposition needs the oblique
g-conditional-hypothesis | conditionals-agar-to | अगर … तो with the subjunctive, future or habitual
g-mood-intro | subjunctive-basic, presumptive-hoga | Subjunctive (A2) and presumptive (B1)
g-anteriority-past | perfect-tenses | Past perfect: perfective + था
g-pronoun-system-extended | possessive-ka-ke-ki, demonstratives-hi, question-words-hi, indefinites-koi-kuch | Possessive pronouns are the possessive adjectives used alone; interrogative and indefinite pronouns with oblique forms (किस, किसी)
g-relative-extended | relative-jis-jin-forms | Oblique relatives जिस, जिन, जिन्होंने with postpositions
g-nonfinite-basic | infinitive-want-chahna, oblique-infinitive-purpose, conjunctive-kar, infinitive-agreement | Infinitive complements, oblique infinitive + को/के लिए, the -कर/-के conjunctive participle
g-reported-speech-basic | reported-speech-ki | कहना कि with the original tense kept
g-negation-extended | indefinites-koi-kuch, jab-tak-clauses, negation-nahin-na-mat | कोई नहीं, कुछ नहीं, कभी नहीं; न … न; the expletive नहीं in जब तक clauses
g-passive | passive-jana, passive-agent-dwara | Perfective + जाना; agent with द्वारा or से; the passive of inability
g-counterfactual-past | counterfactual-conditionals, presumptive-and-contingent-past | Past habitual participle in both clauses (अगर … होता तो)
g-mood-full | subjunctive-and-mood-extended, presumptive-and-contingent-past | Subjunctive after ताकि, चाहे, शायद and wishes; presumptive and contingent pasts
g-reported-speech-full | reported-speech-ki, indirect-questions-and-ki | Indirect questions with कि and the question word; no tense shift
g-future-anteriority | presumptive-and-contingent-past, presumptive-hoga | The future perfect is the presumptive perfect (गया होगा), also used for guesses about the past [I]
g-causative | causatives, double-causatives, permissive-ne-dena | Lengthened and -वा- causatives; -ने देना for letting
g-information-structure | word-order-and-focus-hi, emphatic-particles-hi-bhi-to | Pre-verbal focus, fronted topics, ही/भी/तो
g-nonfinite-advanced | participles-hua-te-hue, participial-written-syntax, ne-vaala-agent | Adjectival and adverbial participles, -ने वाला
g-indefinites | indefinites-koi-kuch | कोई, कुछ, कहीं, कभी and their oblique forms
g-literary-forms | formal-literary-syntax, literary-hindi-recognition | Literary constructions and older literary Hindi; the latter recognition only
g-sequence-of-tenses | reported-speech-ki, subjunctive-and-mood-extended | No tense backshift: reported speech keeps the original tense; mood choice in subordinate clauses is the agreement to learn [I]
g-formal-syntax | formal-literary-syntax, participial-written-syntax | Formal word order, long participial phrases
g-aspectual-periphrases | compound-verbs-intro, compound-verb-choice, continuative-and-repetitive, inceptive-ne-lagna | Compound verbs (light verbs), रहना/जाना continuatives, -ने लगना inceptive
g-nominal-style | participial-written-syntax, news-hindi-register, tatsama-word-formation | Nominal, Sanskrit-derived written style in news and official text (B2–C1)
p-segmental-inventory | aspiration-and-voicing, dental-and-retroflex, vowel-length-and-quality, nasal-vowels, geminate-consonants, retroflex-flaps, h-coloured-vowels, loanword-sounds | Four-way stops, dental/retroflex, vowel quality and length, nasal vowels, gemination, flaps
p-sound-spelling | script-matras, script-schwa-deletion, script-nasal-marks, script-common-conjuncts, script-r-forms, script-nuqta-letters, script-confusable-letters | Near-phonemic with schwa deletion, the nasal marks, conjuncts and nukta as the gaps
p-alphabet-script | script-devanagari-basics, script-vowel-letters, script-consonants-core, script-varga-grid, script-handwriting-strokes, script-keyboard-input, script-reading-fluency, script-rare-signs, script-devanagari-numerals, alphabet-and-spelling-aloud | The Devanagari script track with the reading gate
p-prosody-word | phrase-stress-hi, vowel-length-and-quality | No lexical tone; weak weight-based word stress; prominence is phrasal [I]
p-intonation | question-intonation, expressive-intonation, prosody-for-precision | Rising yes/no questions without क्या; focus and attitude
p-connected-speech | schwa-deletion-in-speech, connected-speech-hi, vowel-reduction-fast-speech | Schwa deletion, reduced है, fused negatives, nasal assimilation
p-varieties | standard-and-regional-sounds, regional-accents | Recognition only
r-address-system | tu-tum-aap, ji-and-respect-markers, kinship-address-terms, respectful-plural-and-honorifics | Three pronoun levels, जी, kin-term address, respectful plural
r-spoken-vs-written | informal-messages, formal-register, hinglish-everyday-register | Spoken ये/वो, -के, पर against written यह/वह, -कर, लेकिन; romanised chat
r-register-levels | formal-register, register-doublets, professional-writing-register, news-hindi-register | Everyday against Sanskrit-derived formal register; Hinglish as a register
r-informal-and-youth | hinglish-social-varieties, strong-language-awareness, online-tone-and-register | Recognition-weighted; strong language recognition only
v-variety-and-borrowing | english-loans-in-hindi, hinglish-register-choice, regional-hindi-recognition, urdu-poetic-register, hindi-urdu-continuum | English, Perso-Arabic and Sanskrit layers; regional Hindi and Urdu recognised
v-confusable-verbs | confusable-verbs-hi, skills-with-aana | Know (जानना, पहचानना, पता होना, आना), bring and take, leave; confusable-verbs-hi added in the migration (9 Dec 2026)
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, institutional-and-diplomatic-register | Offices, documents and government Hindi
specific | ergative-edge-cases, ergative-in-complex-verbs, manage-to-paana | Split ergativity beyond the core past: verbs that never, optionally or variably take ने, ने with compound verbs, and पाना, which blocks ने (the core ने is in g-past-core and g-case-system)
specific | lagna-constructions | Experiencer (dative-subject) constructions with लगना (the core मुझे frame is dative-subjects-mujhe, in g-case-system)
specific | conjunct-verbs-karna-hona | Conjunct verbs: noun or adjective + करना/होना, the main way Hindi makes new verbs
specific | tag-and-softener-na | The tag and softener ना/न in speech (discourse particle)
specific | festivals-and-religion-vocab | Culture-bound vocabulary of festivals and the main religious communities, glossed under the brief's editorial policy
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Hindi bundle loaded by language code.

### A1 (71 concepts)

```concepts
script-devanagari-basics | How Devanagari works | pronunciation | A1 | - | cando.a1.reading, cando.a1.writing, cando.a1.phonology | Devanagari is written left to right under a headline (shirorekha); each consonant letter carries an inherent a, vowel signs change it, there are no capital letters, and the danda (।) ends a sentence
script-vowel-letters | Independent vowel letters | pronunciation | A1 | script-devanagari-basics | cando.a1.reading, cando.a1.phonology | The vowel letters used at the start of a syllable, taught in short and long pairs; ऋ recognised only
script-matras | Vowel signs (matras) | pronunciation | A1 | script-vowel-letters | cando.a1.reading, cando.a1.phonology | The vowel signs that attach to a consonant above, below, before or after it; ि is written before the consonant but said after it; ृ (said ri) is a tenth, less frequent sign, taught for recognition
script-consonants-core | The core consonants by frequency | pronunciation | A1 | script-devanagari-basics | cando.a1.reading, cando.a1.phonology | The most frequent consonants first (क र न म ह स त ल ज प ब य व द ग), then the rest; each learnt with a real word
script-varga-grid | The consonant grid | pronunciation | A1 | script-consonants-core | cando.a1.reading, cando.a1.phonology | The traditional grid that orders consonants by place of articulation and by voicing and aspiration; it maps most of the sound system onto the letters, but some Hindi values differ from the grid (ष is said like श, ण often like न, ङ and ञ only before a stop of their row)
script-confusable-letters | Letters that look or sound alike | pronunciation | A1 | script-consonants-core, script-matras, script-varga-grid | cando.a1.reading, cando.a1.listening, cando.a1.phonology | Look-alike letters (घ/ध, ब/व, म/भ, प/ष/य, ख read as र+व, ड/ड़) and sound-alike sets (dental against retroflex, aspirated against plain, short against long vowels) in minimal pairs
script-schwa-deletion | The silent inherent a | pronunciation | A1 | script-matras | cando.a1.reading, cando.a1.listening, cando.a1.phonology | The inherent a is usually not said at the end of a word (it is kept after some final clusters such as -त्र and -क्य, and in monosyllables) and drops in the middle of many words, so spelling shows more syllables than speech
script-nasal-marks | Nasal marks: anusvara and chandrabindu | pronunciation | A1 | script-matras | cando.a1.reading, cando.a1.phonology | The dot (anusvara) for a nasal consonant before a consonant and for a nasal vowel whose vowel sign rises above the headline (में, हैं); the moon-dot (chandrabindu) for other nasal vowels (हाँ); much print also uses the dot where chandrabindu is standard
script-common-conjuncts | Half letters and common conjuncts | pronunciation | A1 | script-consonants-core, script-schwa-deletion | cando.a1.reading | Consonant clusters written with half forms and joined shapes, and the virama; only the most frequent clusters at A1, including क्ष (said kʃ) and ज्ञ (said gy), and म्ह, न्ह, ल्ह, each read as one breathy sound
script-r-forms | The forms of r | pronunciation | A1 | script-common-conjuncts | cando.a1.reading | R before a consonant as a hook on top (reph), r after a consonant as a stroke below (rakar), and the special shapes of रु and रू
script-nuqta-letters | Dotted letters | pronunciation | A1 | script-consonants-core, script-varga-grid | cando.a1.reading, cando.a1.phonology | The flaps ड़ and ढ़ (native and frequent), and the dotted letters for sounds from Persian, Arabic and English (क़ ख़ ग़ ज़ फ़), which many speakers and writers do not distinguish
script-handwriting-strokes | Writing the letters | pronunciation | A1 | script-consonants-core, script-matras | cando.a1.writing | Stroke order and direction for the letters and matras, with the headline drawn last; practised by finger tracing
script-keyboard-input | Typing Hindi | pronunciation | A1 | script-matras | cando.a1.writing, cando.a1.online | Typing Devanagari with a phonetic transliteration keyboard or the Devanagari keyboard; romanised typing accepted where natives use it
script-reading-fluency | Reading without romanisation | pronunciation | A1 | script-confusable-letters, script-schwa-deletion, script-common-conjuncts | cando.a1.reading, cando.a1.mediation | Decoding words, signs, menus and captions at speed without the romanisation layer; the checkpoint where reading aids switch off by default
alphabet-and-spelling-aloud | The varnamala and spelling aloud | pronunciation | A1 | script-varga-grid, script-vowel-letters | cando.a1.phonology, cando.a1.writing | The traditional alphabet order and letter names, spelling a name syllable by syllable, and writing foreign names in Devanagari
aspiration-and-voicing | Four kinds of stop | pronunciation | A1 | script-varga-grid | cando.a1.phonology, cando.a1.listening | Voiceless and voiced stops, each plain or aspirated, contrast in meaning; aspiration is scored at the pronunciation card
dental-and-retroflex | Dental against retroflex | pronunciation | A1 | script-varga-grid | cando.a1.phonology, cando.a1.listening | Tongue-tip dental t, d against curled-back retroflex ṭ, ḍ; English speakers hear both as their own t and d
vowel-length-and-quality | Short and long vowels | pronunciation | A1 | script-vowel-letters | cando.a1.phonology | Short and long vowel pairs differ in quality as well as length; ai and au are monophthongs in standard Hindi
nasal-vowels | Nasal vowels | pronunciation | A1 | script-nasal-marks | cando.a1.phonology | Nasal vowels that change meaning, in very frequent words
question-intonation | Questions by intonation | pronunciation | A1 | yes-no-questions-kya | cando.a1.phonology, cando.a1.interaction | A yes/no question can keep statement order and rise at the end, with or without क्या at the start
sov-and-postpositions | Verb-final order and postpositions | grammar | A1 | - | cando.a1.grammar | The verb comes last and relation words follow the noun (postpositions), the reverse of English prepositions
noun-gender-hi | Noun gender | grammar | A1 | - | cando.a1.grammar | Every noun is masculine or feminine; masculine -आ nouns and feminine -ई nouns as the guide, with frequent exceptions
plurals-direct | Plurals | grammar | A1 | noun-gender-hi | cando.a1.grammar | Direct-case plurals: -आ to -ए, feminine -एँ and -इयाँ, and nouns that do not change
oblique-case | The oblique case before postpositions | grammar | A1 | plurals-direct, sov-and-postpositions | cando.a1.grammar | A noun before a postposition changes form: masculine -आ to -ए (except kinship and Sanskrit-derived -आ nouns such as पिता, चाचा, which do not change in the singular), plurals to -ओं; taught first with the most frequent nouns
pronouns-hi | Pronouns | grammar | A1 | sov-and-postpositions | cando.a1.grammar | मैं, हम (we; also I in some regions and styles, recognised), तू, तुम, आप, यह/ये, वह/वो, and their oblique and object forms (मुझे, तुम्हें, उसे)
copula-hona-present | Is and are: होना | grammar | A1 | pronouns-hi | cando.a1.grammar, cando.a1.speaking | The present forms हूँ, है, हो, हैं; in negated present tenses the auxiliary है/हैं is often dropped after नहीं, and the copula itself only in fixed chunks (पता नहीं)
possessive-ka-ke-ki | Possession: का, के, की | grammar | A1 | noun-gender-hi, oblique-case | cando.a1.grammar | The possessive postposition agrees with the thing owned, as do मेरा, तुम्हारा, आपका and their forms
adjective-agreement-hi | Adjective agreement | grammar | A1 | noun-gender-hi | cando.a1.grammar | Adjectives ending in -आ agree in gender, number and case; other adjectives do not change
demonstratives-hi | This and that | grammar | A1 | pronouns-hi | cando.a1.grammar | यह/ये and वह/वो (the spoken forms ये and वो for both numbers), इस/उस before postpositions, यहाँ and वहाँ
present-habitual | The present habitual | grammar | A1 | copula-hona-present, adjective-agreement-hi | cando.a1.grammar, cando.a1.speaking | Verb stem + -ता/-ती/-ते + होना for what you usually do; the participle agrees with the subject; frequency words हमेशा, अक्सर, कभी-कभी, रोज़; in the negative the auxiliary may be kept or dropped
present-progressive | The present progressive | grammar | A1 | present-habitual | cando.a1.grammar | Stem + रहा/रही/रहे + होना for what is happening now
future-ga | The future | grammar | A1 | present-habitual | cando.a1.grammar, cando.a1.speaking | The future: subjunctive ending + -गा/-गे/-गी (-ऊँगा, -एगा, -ओगे, -एँगे; feminine -ऊँगी … -एँगी); irregular होगा, लूँगा, दूँगा
past-intransitive | The simple past of going and coming | grammar | A1 | present-habitual | cando.a1.grammar, cando.a1.speaking, cando.a1.online | The perfective of intransitive verbs agreeing with the subject (गया, आया, हुआ); the ने construction waits for A2, but first-person मैंने with a handful of fixed perfectives is taught as an A1 chunk
negation-nahin-na-mat | Not: नहीं, न and मत | grammar | A1 | present-habitual | cando.a1.grammar | नहीं for statements, मत for don't, न in the subjunctive and in tags
yes-no-questions-kya | Yes/no questions with क्या | grammar | A1 | copula-hona-present | cando.a1.grammar, cando.a1.interaction | Statement order with क्या at the start, or no marker at all with a rising tone
question-words-hi | Question words | grammar | A1 | yes-no-questions-kya | cando.a1.grammar, cando.a1.interaction | क्या, कौन, कहाँ, कब, क्यों, कैसे, कितना (agreeing) and कौन-सा, placed before the verb rather than at the front
dative-subjects-mujhe | Experiencer subjects: मुझे | grammar | A1 | pronouns-hi, sov-and-postpositions | cando.a1.grammar, cando.a1.speaking | Feelings, liking, knowing and needs take the person with को: पसंद होना, पता होना and चाहिए with मुझे
having-ke-paas | Having: के पास, का and को | grammar | A1 | possessive-ka-ke-ki, dative-subjects-mujhe | cando.a1.grammar, cando.a1.mediation | Hindi has no verb have: मेरे पास for things, का/के for relatives and body parts, को for illnesses
imperatives-three-levels | Commands at three levels | grammar | A1 | pronouns-hi | cando.a1.grammar, cando.a1.interaction | The command forms that match तू, तुम and आप (जा, जाओ, जाइए), the polite -इएगा recognised, and the infinitive used as a softer or later instruction recognised
ability-sakna | Can: सकना | grammar | A1 | present-habitual | cando.a1.grammar | Verb stem + सकना for ability and permission
infinitive-want-chahna | Wanting to do: -ना चाहना | grammar | A1 | present-habitual | cando.a1.grammar, cando.a1.speaking | The infinitive with चाहना for wanting to do something
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use, and the connectors और, लेकिन and या
numbers-1-to-100 | Numbers 1 to 100 | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Hindi numbers are irregular to 100 and each must be learnt; in everyday city speech English numbers are common for prices, times and phone numbers, and both are accepted
numbers-time | Prices and time | vocabulary | A1 | numbers-1-to-100 | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Prices in rupees, telling the time with बजे, साढ़े, सवा and पौने, and dates
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Family words, which distinguish mother's and father's side and age (चाचा, मामा, दादी, नानी); -आ kin terms do not change in the oblique singular
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Common foods, drinks and meals, including vegetarian defaults
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects
colors-vocab | Colours | vocabulary | A1 | adjective-agreement-hi | cando.a1.vocabulary | Colour words and their agreement
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, and saying where it hurts
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes, Indian and Western
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Heat, rain, cold and the monsoon
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | The market, shop, station, hospital, temple and other public places
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, sov-and-postpositions, imperatives-three-levels, possessive-ka-ke-ki | cando.a1.vocabulary | Left, right, straight, near and far with compound postpositions
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, many said in English
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days of the week, the Gregorian months used in daily life, and the Indian seasons
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement-hi | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | present-habitual | cando.a1.vocabulary | The most frequent verbs, learnt as infinitives
introducing-yourself | Introducing yourself | phrasing | A1 | copula-hona-present, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, where you are from, what you do, and the set questions people ask early (family, marriage, where you live)
likes-and-dislikes | Likes and dislikes | phrasing | A1 | dative-subjects-mujhe | cando.a1.speaking, cando.a1.online | पसंद होना and अच्छा लगना with मुझे, and agreeing with भी
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-hi, imperatives-three-levels | cando.a1.interaction, cando.a1.listening | Buying at a shop or market, bargaining politely, asking the price, paying by UPI or cash
simple-online-posts | Simple online posts | phrasing | A1 | past-intransitive, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post or comment about what you did or liked, in Devanagari or the romanised Hindi people actually type, with मैंने + a few fixed perfectives as chunks; filling the name, city and contact fields of a very simple online form
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, having-ke-paas | cando.a1.mediation | Passing on a time, price, platform or name from a sign, an announcement or another person, and inviting others to add something with short आप + -इए or क्या frames
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | नमस्ते and the greetings people use by community and region, thanks and apologies (often in English), and the joined-hands gesture
tu-tum-aap | Three ways to say you | register | A1 | pronouns-hi, greetings-politeness | cando.a1.interaction | आप for strangers, elders and respect; तुम for friends and equals; तू for intimates and children, rude elsewhere; the learner uses आप by default
ji-and-respect-markers | जी and other respect markers | register | A1 | tu-tum-aap | cando.a1.interaction, cando.a1.listening | जी after names and titles, हाँ जी and जी हाँ, and plural agreement for one respected person
hinglish-everyday-register | Hinglish is normal | register | A1 | sov-and-postpositions | cando.a1.listening, cando.a1.vocabulary | Everyday urban speech mixes English words into Hindi sentences; the learner may use the English words natives use, and pure Hindi is never wrong; Hindi and Urdu share one spoken base, so everyday Perso-Arabic words are ordinary Hindi
copula-past-tha | The past of होना: था | grammar | A1 | copula-hona-present | cando.a1.grammar, cando.a1.speaking | The past copula था, थी, थे, थीं agreeing in gender and number, for was, were and there was; it is also the past auxiliary of the later past tenses
core-postpositions-hi | The core postpositions | grammar | A1 | oblique-case | cando.a1.grammar, cando.a1.reading | The simple postpositions में (in), पर (on, at; spoken पे), से (from, with, by, than), तक (up to, until) and को (to, for, and the object marker), each after the oblique form
skills-with-aana | Knowing a skill: आना | grammar | A1 | dative-subjects-mujhe | cando.a1.grammar, cando.a1.speaking | Knowing how to do something or knowing a language takes the person with को and the verb आना agreeing with the skill, against सकना for being able on one occasion
geminate-consonants | Double consonants | pronunciation | A1 | script-common-conjuncts | cando.a1.phonology, cando.a1.reading | Long (geminate) consonants contrast with short ones and are written as a conjunct of the same letter; they are held, not released twice
kinship-address-terms | Kin terms for strangers | register | A1 | greetings-politeness, family-vocab | cando.a1.interaction, cando.a1.speaking | Addressing shopkeepers, drivers and strangers with kin terms (भैया, दीदी, अंकल, आंटी, बेटा for a child) or a title with जी; which fit by age and gender, and why a bare name sounds rude
```

### A2 (48 concepts)

```concepts
script-rare-signs | Rare signs and conjuncts | pronunciation | A2 | script-r-forms | cando.a2.reading | The visarga, ऋ, ऑ for English loans, the less frequent conjuncts and stacked forms; recognition only
script-devanagari-numerals | Devanagari digits | pronunciation | A2 | script-reading-fluency | cando.a2.reading | Recognising the Devanagari digits used in some print and official text; everyday writing uses international digits
retroflex-flaps | The flaps ड़ and ढ़ | pronunciation | A2 | dental-and-retroflex | cando.a2.phonology | Retroflex flaps between vowels and at word end, against the stops ड and ढ at word start
schwa-deletion-in-speech | Schwa deletion in longer words | pronunciation | A2 | script-schwa-deletion | cando.a2.phonology, cando.a2.listening | Where the inherent a drops in compounds, verb forms and longer words, and where formal reading keeps it
connected-speech-hi | Connected speech | pronunciation | A2 | phrase-stress-hi | cando.a2.phonology, cando.a2.listening | Reductions in casual speech: है said lightly, वो and ये, merged postpositions, fast negatives
phrase-stress-hi | Rhythm and stress | pronunciation | A2 | vowel-length-and-quality | cando.a2.phonology | Weak word stress that depends on syllable weight, and phrase-final emphasis; no tone
ergative-ne | The ने construction | grammar | A2 | past-intransitive, oblique-case | cando.a2.grammar, cando.a2.speaking | In the perfective, transitive verbs take the subject with ने and the verb agrees with the object, or stays masculine singular when the object has को
past-habitual-and-progressive | Used to and was doing | grammar | A2 | present-progressive | cando.a2.grammar | -ता था for habits and -रहा था for ongoing past actions
perfect-tenses | Has done, had done | grammar | A2 | ergative-ne | cando.a2.grammar | Perfective + है/था for the present and past perfect, often replaced by the simple past in speech
compound-verbs-intro | Compound verbs | grammar | A2 | ergative-ne | cando.a2.grammar, cando.a2.listening | A main verb stem plus जाना, लेना, देना, बैठना and others for completion and direction; extremely frequent in speech, so taught for production early
conjunct-verbs-karna-hona | Noun + करना / होना verbs | grammar | A2 | present-habitual | cando.a2.grammar, cando.a2.vocabulary | Verbs made from a noun or adjective plus करना or होना, including English words, which is how most new verbs enter Hindi
obligation-hai-padna-chahiye | Must, have to, should | grammar | A2 | dative-subjects-mujhe | cando.a2.grammar | Infinitive + है for plans and duties, + पड़ना for compulsion, + चाहिए for should, all with the person in को
subjunctive-basic | The subjunctive | grammar | A2 | future-ga | cando.a2.grammar, cando.a2.interaction | Forms like चलें and करूँ for suggestions, permission questions and wishes
conjunctive-kar | Having done: -कर / -के | grammar | A2 | present-habitual | cando.a2.grammar, cando.a2.writing | Linking a first action to a second; -के is the spoken form
compound-postpositions | Compound postpositions | grammar | A2 | possessive-ka-ke-ki | cando.a2.grammar | के बाद, से पहले, के लिए, के साथ, के बारे में, की तरह, के बिना and similar
comparison-se-zyada | Comparing | grammar | A2 | adjective-agreement-hi, sov-and-postpositions, core-postpositions-hi | cando.a2.grammar | से (ज़्यादा) for comparison and सबसे for the most
relative-jo-vo-basic | Relative clauses with जो | grammar | A2 | demonstratives-hi | cando.a2.grammar, cando.a2.reading | The correlative pattern जो … वो, and जो after the noun in speech
reflexive-apna | Own: अपना | grammar | A2 | possessive-ka-ke-ki | cando.a2.grammar | अपना replaces मेरा, तुम्हारा and उसका when the owner is the subject
lagna-constructions | It seems, I feel: लगना | grammar | A2 | dative-subjects-mujhe | cando.a2.grammar, cando.a2.speaking | लगना with मुझे for I think, भूख लगना and डर लगना for feelings, and लगना for how long something takes
emphatic-particles-hi-bhi-to | ही, भी and तो | grammar | A2 | sov-and-postpositions | cando.a2.grammar, cando.a2.listening | The particles for only and exactly, also and even, and the topic and contrast तो; very frequent and position-sensitive
time-clauses-jab-tab | When: जब … तब | grammar | A2 | relative-jo-vo-basic | cando.a2.grammar, cando.a2.speaking | Correlative time clauses, and जब with the spoken तो
oblique-infinitive-purpose | Going to do: -ने के लिए, -ने | grammar | A2 | compound-postpositions | cando.a2.grammar | The oblique infinitive for purpose and with जाना and आना
shopping-money-vocab | Shopping and money | vocabulary | A2 | - | cando.a2.vocabulary | Prices, bargaining, UPI payments, sizes and returns
travel-transport-vocab | Travel and transport | vocabulary | A2 | - | cando.a2.vocabulary | Trains, metro, autos and app cabs, platforms and tickets
health-vocab | Health | vocabulary | A2 | - | cando.a2.vocabulary | Symptoms, the chemist and the doctor; illnesses with को
daily-routine-vocab | Daily routine | vocabulary | A2 | - | cando.a2.vocabulary | Getting up, meals, work, travel and sleep
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | - | cando.a2.vocabulary | Cricket first, films, music, festivals and outings
describing-people | Describing people | vocabulary | A2 | - | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Emotions, often with लगना and होना
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Seasons, the monsoon, rivers, mountains and common animals
english-loans-in-hindi | English words in Hindi | vocabulary | A2 | hinglish-everyday-register | cando.a2.vocabulary, cando.a2.listening | The English words that are simply part of everyday Hindi (station, ticket, phone, office), with their Indian pronunciation, gender and plural
everyday-connectors | Everyday connectors | phrasing | A2 | conjunctive-kar | cando.a2.speaking, cando.a2.writing | और, लेकिन (spoken पर), इसलिए, तो, फिर, क्योंकि, या for or, and न … न for neither … nor
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | subjunctive-basic | cando.a2.interaction | Inviting, suggesting a time, accepting, and the polite indirect no
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Delivery and shopping apps, UPI, train booking and OTP steps
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short message or announcement
group-task-language | Language for group tasks | phrasing | A2 | subjunctive-basic | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting and agreeing in a small group
polite-requests | Polite requests | register | A2 | imperatives-three-levels, subjunctive-basic | cando.a2.interaction | ज़रा, कृपया (formal), -इएगा and question-form requests
informal-messages | Informal messages | register | A2 | hinglish-everyday-register | cando.a2.online, cando.a2.writing | Messaging as people really do it: much of it in romanised Hindi with English, with free spellings, abbreviations and emoji; read and written, with Devanagari shown alongside
differential-object-ko | को on objects | grammar | A2 | core-postpositions-hi, oblique-case | cando.a2.grammar, cando.a2.writing | Human and definite objects take को, indefinite and inanimate ones usually do not; Hindi has no articles, so को and एक do part of their work
indefinites-koi-kuch | Someone, something, nobody | grammar | A2 | negation-nahin-na-mat, question-words-hi | cando.a2.grammar, cando.a2.speaking | The indefinites कोई, कुछ, कहीं and कभी, with नहीं for nobody, nothing, nowhere and never; किसी before postpositions; कोई before a number for about; कुछ and कोई are met earlier as A1 chunks
inceptive-ne-lagna | Starting to: -ने लगना | grammar | A2 | oblique-infinitive-purpose | cando.a2.grammar, cando.a2.speaking | The oblique infinitive + लगना for beginning to do something, in every tense, and how it differs from शुरू करना
duration-se-and-tak | For, since and until | grammar | A2 | core-postpositions-hi, present-progressive | cando.a2.grammar, cando.a2.speaking | Duration and time since with से and the present for a state still going on (where English uses have been), तक for until and by, and frequency with बार and हर
reduplication-and-echo-words | Doubled words and echo words | grammar | A2 | common-adjectives, question-words-hi | cando.a2.grammar, cando.a2.listening | Reduplication for distribution, repetition and intensity (धीरे-धीरे, अलग-अलग, कौन-कौन) and echo words with व- for and the like; very frequent in speech
tag-and-softener-na | Tags and softeners: ना | grammar | A2 | negation-nahin-na-mat, imperatives-three-levels | cando.a2.interaction, cando.a2.grammar | ना or न at the end to seek agreement or after a command to coax, and है ना as a tag; tone decides between friendly and impatient
manner-adverbs-hi | Manner adverbs | grammar | A2 | core-postpositions-hi, adjective-agreement-hi | cando.a2.grammar | Manner adverbs: a noun or adjective + से (ध्यान से, आराम से, जल्दी से), तरह से, the -ए forms ऐसे, वैसे, कैसे and धीरे, and adverbs placed before the verb; -आ adjectives such as अच्छा also used as adverbs
large-numbers-lakh-crore | Lakh, crore, ordinals and fractions | vocabulary | A2 | numbers-1-to-100 | cando.a2.vocabulary, cando.a2.reading | The Indian number system (हज़ार, लाख, करोड़) and its comma grouping in prices and news, the ordinals from पहला, and the fractions आधा, डेढ़, ढाई, सवा, पौना
festivals-and-religion-vocab | Festivals, faith and rituals | vocabulary | A2 | days-months-seasons, greetings-politeness | cando.a2.vocabulary, cando.a2.interaction | The words for the main festivals of every community, places of worship, rituals, fasting and festival greetings, taught neutrally without ranking any faith
h-coloured-vowels | Vowels next to h | pronunciation | A2 | vowel-length-and-quality | cando.a2.phonology, cando.a2.listening | In standard spoken Hindi a short a next to h is said as an open e or o (कहना, रहना, पहला, बहुत), and h itself is breathy and often faint; the spelling does not show it
```

### B1 (43 concepts)

```concepts
loanword-sounds | Sounds in loanwords | pronunciation | B1 | script-nuqta-letters, english-loans-in-hindi | cando.b1.phonology | ज़, फ़, ऑ and English clusters as different speakers say them; all common variants accepted
vowel-reduction-fast-speech | Fast-speech vowels | pronunciation | B1 | connected-speech-hi | cando.b1.phonology, cando.b1.listening | Shortened and centralised vowels and dropped syllables in fast speech and songs
conditionals-agar-to | If … then | grammar | B1 | subjunctive-basic, future-ga | cando.b1.grammar, cando.b1.speaking | अगर … तो with the future, subjunctive or past for real and likely conditions
presumptive-hoga | Must be, probably is: होगा | grammar | B1 | future-ga | cando.b1.grammar, cando.b1.listening | The future of होना for guesses about now and the past; frequent in speech
passive-jana | The passive | grammar | B1 | ergative-ne | cando.b1.grammar, cando.b1.reading | Perfective + जाना for the passive, common in notices, news and formal speech; inability passives recognised
participles-hua-te-hue | Participles | grammar | B1 | relative-jo-vo-basic, past-intransitive | cando.b1.grammar, cando.b1.reading | Adjectival participles with हुआ and adverbial -ते हुए and -ते ही
causatives | Causative verbs | grammar | B1 | present-habitual | cando.b1.grammar | Verb pairs and triples for doing and getting done
reported-speech-ki | Reported speech with कि | grammar | B1 | relative-jo-vo-basic, ergative-ne | cando.b1.grammar, cando.b1.mediation | कहना कि with the original tense kept, and the colloquial direct quotation
compound-verb-choice | Choosing the compound verb | grammar | B1 | compound-verbs-intro | cando.b1.grammar | What जाना, लेना, देना, डालना, उठना and बैठना add; when the compound is not used (negatives, some questions)
continuative-and-repetitive | Keep doing: -ता रहना, -ता जाना | grammar | B1 | present-habitual | cando.b1.grammar | Continuation and gradual change
ergative-edge-cases | ने: the tricky cases | grammar | B1 | ergative-ne | cando.b1.grammar | The ने exceptions in three groups: never ने (लाना); optional or variable (समझना, बोलना, भूलना); intransitive bodily-action verbs that take ने (छींकना, खाँसना, थूकना; नहाना optional); and spoken variation
indirect-questions-and-ki | Indirect questions and कि clauses | grammar | B1 | reported-speech-ki | cando.b1.grammar, cando.b1.writing | पता होना कि, मालूम होना कि and कि after verbs of thinking
ne-vaala-agent | -ने वाला | grammar | B1 | oblique-infinitive-purpose | cando.b1.grammar | The agent and about-to forms: the one who, about to; the about-to use is recognised from A2 in frequent chunks
work-and-study-vocab | Work and study | vocabulary | B1 | - | cando.b1.vocabulary | Office life, exams, college and coaching
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary | Apps, phones and online services, mostly English words in Hindi grammar
housing-vocab | Housing | vocabulary | B1 | - | cando.b1.vocabulary | Renting, landlords, flats and societies
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Banks, ID documents, forms and offices
false-friends | False friends | vocabulary | B1 | english-loans-in-hindi | cando.b1.vocabulary | English words used with Indian meanings, and Hindi words that look like cognates, keyed by native language
register-doublets | Everyday and formal word pairs | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | The same meaning in an everyday word (often of Persian or Arabic origin, or English) and a formal Sanskrit-derived word
confusable-verbs-hi | Verbs learners confuse | vocabulary | B1 | common-verbs, compound-verbs-intro, skills-with-aana | cando.b1.vocabulary | Verb sets learners mix up: knowing (जानना, पहचानना, पता होना, and आना for a skill), bringing and taking (लाना, ले आना, ले जाना), leaving (छोड़ना, निकलना, चले जाना), and मिलना for meeting and for getting
spoken-fillers | Spoken fillers | phrasing | B1 | emphatic-particles-hi-bhi-to | cando.b1.listening, cando.b1.speaking | मतलब, यार, अच्छा, वैसे, actually and basically as natives use them
idioms | Everyday idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent muhavare, attested in Okiri captions
sequencing-a-story | Telling a story in order | phrasing | B1 | conjunctive-kar, time-clauses-jab-tab | cando.b1.speaking, cando.b1.writing | पहले, फिर, उसके बाद, आख़िर में with past forms
expressing-opinion | Giving an opinion | phrasing | B1 | lagna-constructions | cando.b1.speaking, cando.b1.interaction | लगना, मेरे ख़याल से and मेरी राय में
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | क्योंकि, इसलिए, की वजह से and के कारण
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem at a shop, office or with a landlord
hopes-plans-ambitions | Hopes and plans | phrasing | B1 | conditionals-agar-to | cando.b1.speaking | सोचना, इरादा and the subjunctive for wishes
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Comment-section Hindi and Hinglish
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-ki | cando.b1.mediation, cando.b1.reading | Passing on the gist of an article or message
checking-understanding | Checking understanding | phrasing | B1 | reported-speech-ki | cando.b1.interaction, cando.b1.mediation | मतलब …? and repeating back
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-ki | cando.b1.mediation | Relaying between a Hindi speaker and someone else
formal-register | Formal register | register | B1 | passive-jana, register-doublets | cando.b1.speaking, cando.b1.writing | Formal Hindi for offices, interviews and announcements: आप forms, -इए, passives and formal vocabulary
hinglish-register-choice | When to mix and when not to | register | B1 | hinglish-everyday-register, formal-register | cando.b1.speaking, cando.b1.writing | Where Hinglish fits (friends, offices, social media, many films) and where Hindi is expected (news, government, elders in some settings, formal writing)
respectful-plural-and-honorifics | Respect in grammar | register | B1 | ji-and-respect-markers | cando.b1.interaction | Plural agreement and आप forms for one respected person, and talking about elders who are not present
vocative-case-hi | The vocative | grammar | B1 | oblique-case, ji-and-respect-markers | cando.b1.listening, cando.b1.grammar | The forms for calling and addressing people (masculine -ए, plural -ओ without the nasal) heard in speeches, songs and calls to children; recognised first, then produced
reflexive-khud-and-reciprocal | Self and each other | grammar | B1 | reflexive-apna | cando.b1.grammar, cando.b1.speaking | खुद and अपने आप for oneself and by oneself, आपस में and एक-दूसरे for each other, and the emphatic uses of अपना
manage-to-paana | Managing to: पाना | grammar | B1 | ability-sakna, ergative-ne | cando.b1.grammar, cando.b1.speaking | Verb stem + पाना for managing or not managing to do something, mostly in the negative, never with ने, against सकना
permissive-ne-dena | Letting: -ने देना | grammar | B1 | oblique-infinitive-purpose, compound-verbs-intro | cando.b1.grammar, cando.b1.interaction | The oblique infinitive + देना for letting or allowing, with the person allowed in को, against the compound verb with देना
equality-jaisa-jitna | As … as, and like | grammar | B1 | comparison-se-zyada, relative-jo-vo-basic | cando.b1.grammar, cando.b1.speaking | Likeness and equality with जैसा, the correlatives जैसा … वैसा and जितना … उतना agreeing like adjectives, and बराबर
jab-tak-clauses | As long as and until: जब तक | grammar | B1 | time-clauses-jab-tab, duration-se-and-tak | cando.b1.grammar, cando.b1.writing | जब तक for as long as, and जब तक with नहीं for until, where the नहीं does not make the clause negative; तब तक in the main clause
relative-jis-jin-forms | Relative forms before postpositions | grammar | B1 | relative-jo-vo-basic, ergative-ne | cando.b1.grammar, cando.b1.writing | The oblique relative forms जिस, जिन, जिसे, जिन्हें, जिसने, जिन्होंने with the matching उस and उन, and the order of relative and main clause in speech and writing
infinitive-agreement | Infinitives as nouns | grammar | B1 | obligation-hai-padna-chahiye, ergative-ne | cando.b1.grammar, cando.b1.writing | The infinitive as a masculine verbal noun (oblique -ने before postpositions), and its agreement with a feminine object in obligation (-नी है), kept in careful speech and often dropped in casual speech
approximative-sa | The softening -सा | grammar | B1 | adjective-agreement-hi, reduplication-and-echo-words | cando.b1.grammar, cando.b1.vocabulary | The suffix -सा agreeing like an adjective for -ish and rather, for like after pronouns and nouns, and in fixed chunks such as कौन-सा and बहुत-सा
```

### B2 (29 concepts)

```concepts
standard-and-regional-sounds | Standard and regional pronunciations | pronunciation | B2 | loanword-sounds | cando.b2.phonology, cando.b2.listening | Recognising regional features in Hindi speech (s/sh, z/j, vowel shifts) without marking them wrong
counterfactual-conditionals | Unreal conditions | grammar | B2 | conditionals-agar-to | cando.b2.grammar | अगर … होता तो with the imperfective participle for what would have happened
passive-agent-dwara | Formal passives with द्वारा | grammar | B2 | passive-jana | cando.b2.grammar, cando.b2.reading | The agent with द्वारा and से in news and official writing
participial-written-syntax | Written participial style | grammar | B2 | participles-hua-te-hue | cando.b2.grammar, cando.b2.reading, cando.b2.writing | Long participial phrases before the noun, typical of news and essays
double-causatives | Getting something done by someone | grammar | B2 | causatives | cando.b2.grammar | Second causatives with से for the person made to act
subjunctive-and-mood-extended | The subjunctive extended | grammar | B2 | subjunctive-basic | cando.b2.grammar, cando.b2.writing | The subjunctive after चाहना कि, ताकि, शायद and in polite formal requests
presumptive-and-contingent-past | Guesses about the past | grammar | B2 | presumptive-hoga | cando.b2.grammar | गया होगा and the contingent forms
ergative-in-complex-verbs | ने with compound and conjunct verbs | grammar | B2 | ergative-edge-cases, compound-verb-choice | cando.b2.grammar | Agreement and ने with compound and conjunct verbs in the perfective
news-and-media-vocab | News and media | vocabulary | B2 | register-doublets | cando.b2.vocabulary, cando.b2.reading | News vocabulary, much of it formal Sanskrit-derived
society-politics-vocab | Society and politics | vocabulary | B2 | register-doublets | cando.b2.vocabulary, cando.b2.reading | Elections, parliament, policy and social issues
business-and-economy-vocab | Business and economy | vocabulary | B2 | register-doublets | cando.b2.vocabulary, cando.b2.reading | Markets, prices, companies and jobs
science-environment-vocab | Science and environment | vocabulary | B2 | register-doublets | cando.b2.vocabulary, cando.b2.reading | Climate, health and technology terms
arts-culture-vocab | Arts and culture | vocabulary | B2 | register-doublets | cando.b2.vocabulary, cando.b2.reading | Film, music, literature and festivals
word-building | Word building | vocabulary | B2 | register-doublets | cando.b2.vocabulary | Prefixes and suffixes from both the Sanskrit and the Persian layer (-ता, -त्व, -ई, -दार, बे-, ना-, अ-)
argument-connectors | Argument connectors | phrasing | B2 | participial-written-syntax | cando.b2.writing, cando.b2.speaking | इसके अलावा, दूसरी ओर, इसलिए and हालाँकि
concession-and-opposition | Concession and opposition | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | हालाँकि, फिर भी, बावजूद
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | formal-register | cando.b2.mediation, cando.b2.interaction | Inviting views and moving a discussion along
hedging-and-nuance | Hedging and nuance | phrasing | B2 | presumptive-hoga | cando.b2.speaking | शायद, लगना and the presumptive for softening
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Work group chats in Hinglish
polite-disagreement | Disagreeing politely | phrasing | B2 | hedging-and-nuance | cando.b2.interaction | Disagreeing with elders and seniors respectfully
reformulating | Reformulating | phrasing | B2 | reported-speech-ki | cando.b2.speaking, cando.b2.mediation | मतलब, यानी, दूसरे शब्दों में
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | reported-speech-ki, passive-agent-dwara | cando.b2.mediation | Passing on arguments from a news report or talk
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing | Essay and talk structure
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | conjunct-verbs-karna-hona | cando.b2.vocabulary | Fixed noun-verb pairs with करना, होना, लेना, देना
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Office emails and letters, which in practice are often in English or Hinglish; formal Hindi letters for government
news-hindi-register | News Hindi | register | B2 | formal-register, news-and-media-vocab | cando.b2.listening, cando.b2.reading | The formal Sanskrit-derived vocabulary and passive syntax of TV and print news, against the plainer style of digital news
hinglish-social-varieties | Social styles of Hinglish | register | B2 | hinglish-register-choice | cando.b2.listening, cando.b2.reading | Recognising heavy-English upper-class speech, corporate Hinglish, Mumbai speech and youth styles, and what each signals; recognition only
word-order-and-focus-hi | Word order, focus and afterthoughts | grammar | B2 | emphatic-particles-hi-bhi-to, relative-jis-jin-forms | cando.b2.grammar, cando.b2.speaking | The neutral order and its variations: the focused item just before the verb, topics fronted, material placed after the verb as an afterthought, and how ही, भी and तो move with focus
discourse-reference-hi | Reference across sentences | grammar | B2 | relative-jis-jin-forms, demonstratives-hi | cando.b2.writing, cando.b2.listening | Dropping known subjects and objects across sentences, यही and वही for the very one, उक्त and निम्नलिखित in formal writing, and tracking who is who in a story
```

### C1 (21 concepts)

```concepts
expressive-intonation | Expressive intonation | pronunciation | C1 | phrase-stress-hi | cando.c1.phonology | Intonation for sarcasm, surprise and emphasis
formal-literary-syntax | Formal and literary syntax | grammar | C1 | participial-written-syntax | cando.c1.grammar, cando.c1.reading | Formal word-order variation and literary constructions in essays and fiction
tatsama-word-formation | Sanskrit-derived word formation | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | How formal vocabulary is built from Sanskrit roots and compounds (samas), for reading news and official text
urdu-poetic-register | Urdu poetic register | vocabulary | C1 | register-doublets | cando.c1.vocabulary, cando.c1.listening | The Perso-Arabic vocabulary of film songs, shayari and ghazals; recognition only
academic-lexicon | Academic lexicon | vocabulary | C1 | tatsama-word-formation | cando.c1.vocabulary, cando.c1.reading | Academic Hindi vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Lokoktiyan and references to films and epics
synonym-precision | Synonym precision | vocabulary | C1 | register-doublets | cando.c1.vocabulary, cando.c1.writing | Choosing between everyday, Sanskrit-derived and Perso-Arabic synonyms
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing a case in a TV-debate or comment-thread style, without the shouting
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining references to films, festivals, epics and cricket
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction | Using muhavare naturally, attested ones only
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening | Recognising sarcasm and taunts (taane) in speech and comedy
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Leading a meeting or family discussion with respect for seniority
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling stories as stand-up comics and storytellers do
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several articles or clips into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | hinglish-register-choice | cando.c1.listening, cando.c1.online | Puns across Hindi and English, rhymes and meme humour
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking a long text in formal Hindi
register-switching | Register switching | register | C1 | hinglish-register-choice, formal-register | cando.c1.speaking, cando.c1.interaction | Moving between Hinglish, everyday Hindi and formal Hindi in one conversation, as natives do
online-tone-and-register | Online tone and register | register | C1 | informal-messages | cando.c1.online | Comment-section and creator styles, and hostile styles recognised
strong-language-awareness | Strong language awareness | register | C1 | tu-tum-aap | cando.c1.listening | Recognising swearing and insults in film and online; never produced in tasks; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | news-hindi-register | cando.c1.reading | Editorials, columns and modern fiction
regional-hindi-recognition | Regional Hindi | register | C1 | standard-and-regional-sounds | cando.c1.listening | Recognising Mumbai speech, Haryanvi, Bihari and other regional Hindi in films and clips; recognition only
```

### C2 (16 concepts)

```concepts
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using emphasis and phrasing to separate meanings
regional-accents | Regional accents | pronunciation | C2 | regional-hindi-recognition | cando.c2.phonology, cando.c2.listening | Following fast regional speech; recognition only
literary-hindi-recognition | Literary and older Hindi | grammar | C2 | formal-literary-syntax | cando.c2.grammar, cando.c2.reading | Older literary Hindi and Braj or Awadhi forms in poetry and devotional songs; recognition only
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotation across the Sanskrit, Perso-Arabic and English layers
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare and literary words
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening, cando.c2.reading | Allusions to epics, film dialogue and poetry, and layered wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Building agreement in a family or office hierarchy
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, framing and register choice in Hindi news
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.writing | Fine shades of certainty and politeness
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of invitations, condolences, speeches and columns
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming a heated comment thread
self-repair-and-restructuring | Self repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction, cando.c2.speaking | Restructuring smoothly mid-sentence
social-meaning-of-variation | The social meaning of variation | register | C2 | register-switching, regional-hindi-recognition | cando.c2.mediation | What English mixing, Sanskrit or Perso-Arabic word choice and regional features say about a speaker
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.speaking | Official, parliamentary and ceremonial Hindi
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.interaction | Mediating between Indian and other cultures on family, hierarchy and directness
hindi-urdu-continuum | Hindi and Urdu | register | C2 | urdu-poetic-register, social-meaning-of-variation | cando.c2.listening, cando.c2.mediation | Understanding spoken Urdu and the shared Hindustani base, and how the two standards differ in script and formal vocabulary; recognition only for Urdu
```
