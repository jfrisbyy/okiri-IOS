# Yoruba (yo): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids of
its §1. Each concept was worked backwards from a can-do to what Yoruba needs to do it: three
level tones written as marks on every syllable, the underdotted vowels, a language with no
inflection at all, the preverbal markers for aspect and negation (*ń*, *ti*, *máa*, *yóò*, *kò*,
*kì í*), focus with *ni*, relative clauses with *tí*, serial and split verbs, vowel elision
between words, and the respect system (*ẹ* and *wọ́n* for one older person). It is not a
translation of the French map. Claude drafted it from reference grammars, open corpora and
general knowledge; **no native speaker or Yoruba linguist has reviewed it**, and it says so
concept by concept. The launch brief that goes with it is `docs/languages/yo.md`.

**Why this map exists.** Yoruba is one of five languages "under measured review (not yet on the
list)" (`docs/redesign-pass3-notes.md`), with Amharic, Tigrinya, Hausa and Oromo. The owner asked
how well Okiri could serve it at **full launch level** (no beta label, content as immersive as
French or Spanish). The owner has ruled out a native or volunteer reviewer panel; the brief's §7
says what that leaves unverified and proposes a paid one-off linguist engagement as an owner
decision. Nothing in this map is labelled beta.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources; "[V, secondary]"
  means checked through a secondary summary (Wikipedia's *Yoruba language* and *Yoruba alphabet*
  articles), not the primary text.
- **[V-att: source]** the exact tone-marked form occurs today in a named native text: **CV** is
  the Common Voice Yoruba sentence set (5,410 sentences, CC0), **FLEURS** the `yo_ng`
  transcripts (CC BY 4.0), **BBC** the BBC News Yorùbá home page read today. The form is real
  usage; **the gloss and the grammatical analysis stay [I]**. Counts are in the method note under
  Sources.
- **[M]** counted here from open text (FineWeb-2 `yor_Latn`, FLEURS, Common Voice); method under
  Sources and in `docs/languages/yo.md` §2.
- **[I]** from my own knowledge, not checked here. *(judgement)* marks a placement or design
  decision that is mine; **(verify)** marks a specific claim a reviewer should check first.
- **Every example form without [V-att] is [I]** and needs checking. Forms are kept minimal:
  single words, particles and two-word chunks, never invented sentences, as `can-do.md` §3
  requires. Glosses are deliberately few.

---

## Dialect, orthography and the tone decision

**Variety taught: Standard Yoruba** (*Yorùbá àjùmọ̀lò* [I, verify]), the written and broadcast standard,
largely based on the Ọ̀yọ́ and Ibadan dialects with features from others [V, secondary: Wikipedia
*Yoruba language*]. It is the Yoruba of BBC News Yorùbá, Nigerian radio and television news,
schoolbooks and Nollywood's Yoruba films [I]. Lagos speech is close to it; its fast, mixed
urban style is taught as a register, not a separate variety *(judgement)*.

**Accepted and labelled, not required:**
- regional pronunciation and everyday words from Ìjẹ̀bú, Ẹ̀kìtì, Ọ̀ṣun and Ọ̀yọ́ areas in
  listening from B1 (`regional-accent-recognition-yo`), in grading where the form is a known
  standard alternative;
- **Yoruba of Benin** (and Togo) for recognition at C2 (`dialect-grammar-recognition-yo`),
  including its own alphabet with ɛ, ɔ, sh and kp [V, secondary: Wikipedia *Yoruba alphabet*];
- Yoruba-English mixing as a register (`yoruba-english-mixing`, A2), never required.

**Not taught:** Lucumí (the liturgical Yoruba of Santería) beyond a culture note, and the other
Yoruboid languages (Itsekiri, Igala) [I].

**Orthography: the Nigerian standard orthography** derived from the 1966 Yoruba Orthography
Committee report and Bamgbọ́ṣe's 1965 study [V, secondary: Wikipedia *Yoruba language*]. What it
means for Okiri:
- **Letters.** 25 letters: no c, q, v, x, z; with ẹ, ọ, ṣ and the digraph gb; p is the double
  stop kp [V, secondary: *Yoruba alphabet*].
- **Tones.** High tone is written with the acute and low tone with the grave; mid tone is
  unmarked except on syllabic nasals, where a macron can mark it; falling and rising tones on one
  vowel appear as circumflex and caron or as two marks on a doubled vowel [V, secondary].
- **Nasal vowels** are written vowel plus *n*; **long vowels** are written double (*dáadáa*)
  [V, secondary].
- **Elision** is written as it is said: *nílé* from *ní ilé*; an apostrophe is optional
  [V, secondary].
- **Unicode.** Most tone-marked letters have no precomposed code point (ẹ́ is U+1EB9 plus
  U+0301). FLEURS keeps 32 distinct combining sequences after NFC, and 70 malformed sequences
  (a tone mark stacked twice, or on a consonant) [M]. Okiri stores NFC, uses U+0323 for the
  underdot (FLEURS uses it throughout; no U+0329 vertical-line forms were found) [M], and
  normalises any older o̩/e̩/s̩ spellings to it *(judgement)*.

### How tones are taught (the decision this map rests on)

The owner's key question was whether tone-marked Yoruba can be generated and checked reliably.
This map assumes the answer in `docs/languages/yo.md` §5 and §7: **not by an LLM alone; yes with
an attested lexicon, a diacritic-restoration cross-check and a paid linguist's sign-off.** Given
that, tones are taught like this *(judgement)*:

1. **Tones from the first lesson, as part of each word** (`three-level-tones`,
   `tone-marks-reading`, `syllabic-nasal-yo`). There is no toneless "simplified" Yoruba in
   Okiri's own text: every syllable is displayed with its tone marks and underdots, at every
   level, because they carry meaning (*ọkọ̀* 'vehicle' against *ọkọ* 'husband' [V-att: CV; glosses
   I]) and because the standard and the best native sources write them (BBC News Yorùbá's
   headlines are almost all fully marked today [V]).
2. **Listening first, production second.** Tone is learnt from audio before it is produced:
   minimal-pair listening at A2 (`tone-minimal-pairs-listening`), connected-speech tone at B1. The
   tap card plays the word and shows its tone pattern as marks, never as colour alone.
3. **Reading text that natives write without marks is its own skill.** 83.8% of FineWeb-2's
   Yoruba web documents have fewer than one tone mark per ten words, and 17.4% of FLEURS
   reference sentences have none at all [M]. YouTube titles are mostly unmarked capitals
   [V-doc: `ios/tools/language-readiness/results/african/youtube/yoruba.json`]. So learners meet
   unmarked chat at A2 (`informal-messages`) and learn to read unmarked text from context at B1
   (`reading-untoned-text`).
4. **Grading typed answers** (details under "Proving content and grading"):
   - a **missing** tone mark or underdot is accepted with a note in chat-style and free answers,
     because natives type that way [M];
   - a **wrong** mark (a high where the word has a low, a dot on the wrong vowel) is an error
     when the item tests that word, and a note elsewhere;
   - spelling and tone items (`tone-marks-reading`, dictation) require full marks.
5. **Spoken tone is feedback, not a score.** Omnilingual's tone-mark detection in the GOP scorer
   reaches AUC 0.81 on simulated errors [V-doc: `docs/omnilingual-vs-mms.md` §5], good enough for
   a hint ("this sounded like a low tone"), not for a pass or fail. Pronunciation never counts for
   level-up anyway (D8). Tone carries grammar too (*ti* perfect against *tí* relative), so
   **the grader enforces tones through grammar and vocabulary items**: picking or typing the
   wrong-toned word in a tone-sensitive item is a wrong word.
6. **Typing.** iOS has a Yoruba keyboard [V: Apple iOS feature availability]; Okiri also offers
   a tone picker on long-press for learners on other keyboards *(judgement)*.

**Code-switching: taught as real usage** *(judgement)*:
1. Urban and educated speakers mix English words and phrases into Yoruba sentences, and a
   Yoruba-English code-switching speech corpus with word-level language labels exists (YECS,
   120 h [V]). Where natives normally use the English word, Okiri teaches it that way and
   accepts it; pure Yoruba is never marked wrong; English is never required.
2. Yoruba grammar carries the sentence: English words take Yoruba markers and word order.
3. Register is taught explicitly: A2 `yoruba-english-mixing`, B1 `code-switching-awareness-yo`,
   C1 `register-switching`, C2 `social-meaning-of-variation`.
4. Captions keep English spans and tag them; English spans do not count as Yoruba vocabulary.
   Nigerian Pidgin spans (common in comedy) are tagged as Pidgin, not English.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).

**Heritage learners are a core audience.** 166,000 US home speakers and 9,942 England and Wales
main-language speakers [V-doc: `docs/language-opportunity-research.md` S6, S7]. Many heritage
learners follow family speech, speak some, mix English, and cannot read tone marks. They place
by a level check, not from A1 (judgement call 9), and Kiri never shames "bad Yoruba".

**Reference descriptions.** No CEFR reference description for Yoruba is known to me [I]. The
order rests on:
- **Bam66:** Bamgbọ́ṣe, A. (1966), *A Grammar of Yoruba*, Cambridge University Press [I].
- **Awo78:** Awóbùlúyì, O. (1978), *Essentials of Yoruba Grammar*, Oxford University Press
  Nigeria [I].
- **Sch93:** Schleicher, A. Y. F. (1993), *Jẹ́ Ká Sọ Yorùbá*, Yale University Press, a learner
  course for the A1–B1 order; and her *Yorùbá Yé Mi* (2008) [I].
- **Yoruba language** and **Yoruba alphabet** [V, secondary]: the Wikipedia articles read today
  for the standard's basis, the 1966 orthography, letters, tone marking, nasal vowels, elision,
  Benin's alphabet, serial verbs and the respect plural.
- **Attested forms [V-att]:** Common Voice `yo` sentences, FLEURS `yo_ng` transcripts and the
  BBC News Yorùbá home page, read today.
- **Frequency [M]:** a tone-marked frequency list counted today from the 3,721 fully marked,
  non-religious FineWeb-2 documents plus the Common Voice sentences (1.27M tokens); method in
  the brief §2.
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels


| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 22 | 17 | 14 | 7 | 3 | 3 | 66 |
| Vocabulary | 15 | 10 | 7 | 8 | 5 | 2 | 47 |
| Pronunciation | 8 | 4 | 2 | 2 | 2 | 2 | 20 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 4 | 4 | 3 | 5 | 3 | 23 |
| **All concepts** | 54 | 40 | 38 | 30 | 24 | 17 | 203 |
| **Counted for level-up** (excluding pronunciation, D8) | 46 | 36 | 36 | 28 | 22 | 15 | 183 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Hears and reads the three tones; greets an elder properly; introduces self and family; buys at the market with *èló* | Talks about the past, habits and plans with *ti*, *máa ń*, *yóò*; focuses with *ni*/*ló*; uses serial verbs and *tí* chunks | Independent on familiar topics: relatives, conditions, time clauses, reported speech; follows radio and BBC Yorùbá read clearly; reads untoned text | Follows TV news, Yoruba films and talk shows; argues and hedges; knows news style and modern coinages | Proverbs, oríkì, indirect elder speech, slang recognised, register switching | Understands everything, including Ifá verse and regional speech; mediates between regions, generations and the diaspora |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Learner-directed Yoruba, children's songs, slow cooking and family clips with strong visuals | Kids' and learner channels, slow vlogs, simple interviews, songs with lyrics | BBC Yorùbá video, radio magazine shows, slow Yoruba films, gospel and fuji lyrics | Yoruba films (Yorubahood, ApataTV+), news bulletins, comedy skits | Fast comedy, fuji and hip-hop lyrics, oríkì, talk radio | Anything: Ifá chants, ewì poetry, regional radio, palace speech |

**Total: 203 concepts** (183 count for level-up). **Why the shape differs from the European
maps.** Yoruba has no inflection, so A1 grammar is about word order, pronouns, the preverbal
markers and a few function words, not endings. The weight at A1 is **pronunciation** (eight
concepts): the three tones, the tone marks, ẹ and ọ, nasal vowels, kp and gb and the syllabic
nasal are needed to say or read a single word. Pronunciation does not count for level-up (D8),
so tones are enforced through vocabulary and grammar items (above). B2 and up lean on register,
proverbs, oríkì and regional variation *(judgement)*.

**Frequency first** *(judgement, from the [M] list)*: the ten most frequent tone-marked words in
the non-religious marked web text and Common Voice are *tí, àwọn, ní, ó, ti, ni, tó, ń, àti,
láti*; *náà, fún, sí, pé, ṣe, wọ́n, kò, wọn, fi, kí* follow [M]. All twenty are taught at A1 or
A2, as markers, pronouns, connectors or common verbs. Relative *tí* is introduced as chunks at A2
instead of B1 because it is the most frequent word in the language's text, and the perfect *ti*
(mid tone, unmarked) is taught against it in the same unit.

**Shared ids moved, kept or left out.**
- **Left out:** `question-intonation`. Yoruba marks yes-no questions with *ṣé*, *ǹjẹ́* and
  final particles; intonation in a three-tone language is constrained (as the Vietnamese map
  decided) [I]. If reviewers find intonation-only questions frequent in casual speech, add it at
  A1 (judgement call 6).
- **Kept at A1:** every other shared A1 id, including `colors-vocab`, which teaches the three
  basic colour words and how other colours are named [I].
- **Yoruba-specific additions** (examples): `three-level-tones`, `tone-marks-reading`,
  `syllabic-nasal-yo`, `labial-velars-kp-gb`, `respect-pronouns-e-won`,
  `age-and-greeting-etiquette`, `focus-fronting-ni-lo`, `third-person-object-tone-copy`,
  `serial-verbs-yo`, `split-verbs-yo`, `vowel-elision-and-contraction`, `reading-untoned-text`,
  `yoruba-names-and-meanings`, `royal-and-chieftaincy-address`, `oriki-and-praise-poetry`,
  `ideophones-yo`, `indirectness-and-elder-speech`, `ifa-and-classical-verse-recognition`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the market (*ọjà*), a small shop, a bus stop or motor park, a church or mosque;
- money: naira, bargaining as normal;
- people: greeting elders first and with *ẹ*, aunties and uncles as address terms;
- for diaspora learners: a family visit, a naming ceremony, a party (owambe), a family group chat.

**Concepts (54)**
- Grammar (22): `svo-and-invariant-words`, `subject-pronouns-yo`, `emphatic-pronouns-yo`, `object-pronouns-yo`, `copula-ni-identification`, `copula-je`, `location-and-existence-wa`, `have-ni`, `stative-verbs-as-adjectives`, `noun-modifier-order-yo`, `plural-awon`, `possessives-yo`, `demonstratives-yii-yen`, `negation-ko-o`, `progressive-n`, `bare-verb-past`, `future-yoo-maa`, `yes-no-questions-se-nje`, `question-words-yo`, `prepositions-ni-si-fun`, `imperatives-yo`, `conjunctions-ati-pelu-si`
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`
- Pronunciation (8): `three-level-tones`, `tone-marks-reading`, `seven-oral-vowels`, `nasal-vowels-yo`, `labial-velars-kp-gb`, `syllabic-nasal-yo`, `vowel-length-yo`, `alphabet-and-spelling-aloud`
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`
- Register (4): `greetings-politeness`, `respect-pronouns-e-won`, `age-and-greeting-etiquette`, `standard-yoruba-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `svo-and-invariant-words` | grammar | Subject, verb, object order; nouns, verbs and adjectives never change form for person, number, tense or gender, so meaning comes from word order, tone and small function words | — | — | Bam66 [I]; Sch93 [I] |
| `subject-pronouns-yo` | grammar | The short subject pronouns mo, o, ó, a, ẹ, wọ́n before the verb; the high-tone ó is he, she or it; the pronoun is normally required | *mo*, *ó*, *wọ́n* [V-att: CV, FLEURS, BBC] | `svo-and-invariant-words` | Bam66 [I]; Sch93 [I] |
| `emphatic-pronouns-yo` | grammar | The long pronouns èmi, ìwọ, òun, àwa, ẹ̀yin, àwọn used alone, in one-word answers, after àti and in focus | *èmi*, *òun*, *àwa* [V-att: CV] | `subject-pronouns-yo` | Bam66 [I] |
| `object-pronouns-yo` | grammar | mi, ọ or ẹ, wa, yín, wọn after the verb or preposition; the third-person singular object comes at A2 | *wa*, *yín* [V-att: CV] | `subject-pronouns-yo` | Bam66 [I] |
| `copula-ni-identification` | grammar | ni after a phrase identifies or names it (my name is, it is X who); the same ni later carries focus | *ni* [V-att: CV, FLEURS, BBC] | `svo-and-invariant-words` | Bam66 [I]; Awo78 [I] |
| `copula-je` | grammar | jẹ́ links a subject to what it is (job, origin, relationship); learners meet ni and jẹ́ side by side | *jẹ́* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I]; Sch93 [I] |
| `location-and-existence-wa` | grammar | wà for being located or existing, and its negative kò sí (is not there, there is none); the everyday where-is-it exchange | *wà*, *kò sí* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I] |
| `have-ni` | grammar | ní after the subject means have; the same spelling before a noun is the preposition at or in, told apart by position | *ní* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I] |
| `stative-verbs-as-adjectives` | grammar | Most describing words are verbs (it is big, it is red) and take the verb's negation; after a noun many take a modifier form | *tóbi* 'be big', *ńlá* 'big (after a noun)' [V-att: CV, FLEURS] | `svo-and-invariant-words` | Bam66 [I]; Awo78 [I] |
| `noun-modifier-order-yo` | grammar | The noun comes first, followed by adjective, possessor, numeral and demonstrative, in a fixed order | — | `svo-and-invariant-words` | Bam66 [I] |
| `plural-awon` | grammar | Nouns have no plural ending; àwọn before a noun marks a definite plural, and numbers or context do the rest | *àwọn* [V-att: CV, FLEURS, BBC] | `noun-modifier-order-yo` | Bam66 [I] |
| `possessives-yo` | grammar | The owner follows the thing owned (my house, his name); the third-person form rẹ̀ and the low tone that links some possessors | *orúkọ* 'name', *rẹ̀* [V-att: CV, FLEURS] | `noun-modifier-order-yo`, `object-pronouns-yo` | Bam66 [I]; Sch93 [I] |
| `demonstratives-yii-yen` | grammar | yìí (this), yẹn (that) and náà (the one already mentioned) after the noun; náà is one of the most frequent words in speech and news | *yìí*, *yẹn*, *náà* [V-att: CV, FLEURS] | `noun-modifier-order-yo` | Bam66 [I]; frequency [M] |
| `negation-ko-o` | grammar | kò before the verb, and the short ò after a pronoun (mi ò, a ò, wọn ò) that natives use in speech | *kò*, *mi ò* [V-att: CV] | `subject-pronouns-yo` | Bam66 [I]; Sch93 [I] |
| `progressive-n` | grammar | The syllabic ń before the verb for actions in progress; it becomes the habitual with máa at A2 | *ń* [V-att: CV, FLEURS, BBC] | `subject-pronouns-yo` | Bam66 [I] |
| `bare-verb-past` | grammar | An action verb with no marker reports a completed event (I went, she bought); a state verb with no marker is present | — | `svo-and-invariant-words` | Bam66 [I]; Awo78 [I] |
| `future-yoo-maa` | grammar | yóò, máa and the spoken á for what will happen; á fuses with pronouns in speech (verify the fused forms) | *yóò*, *máa* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I] |
| `yes-no-questions-se-nje` | grammar | ṣé or ǹjẹ́ at the start of a statement makes a yes-no question; answers bẹ́ẹ̀ ni and rárá | *ṣé*, *ǹjẹ́*, *rárá* [V-att: CV] | `svo-and-invariant-words` | Sch93 [I] |
| `question-words-yo` | grammar | kí ni (what), ta ni (who), níbo (where), báwo (how), mélòó (how many), èló (how much), èwo (which); they come first, often with ni or ló | *kí ni*, *ta ni*, *níbo*, *báwo*, *mélòó*, *èló* [V-att: CV] | `copula-ni-identification` | Sch93 [I] |
| `prepositions-ni-si-fun` | grammar | ní (at, in), sí (to), láti (from) and fún (for), and the contracted forms they make with a following vowel (nílé at home) | *ní*, *sí*, *láti*, *fún* [V-att: CV, FLEURS]; *nílé* [V-att: CV, BBC] | `svo-and-invariant-words` | Yoruba alphabet [V, secondary] for the contraction; Bam66 [I] |
| `imperatives-yo` | grammar | The bare verb as a command, the plural or respectful command with ẹ, and softening with please | — | `svo-and-invariant-words` | Sch93 [I] |
| `conjunctions-ati-pelu-si` | grammar | àti joins nouns (and), pẹ̀lú means with or together with, and sì joins a second clause (and also) | *àti*, *pẹ̀lú*, *sì* [V-att: CV, FLEURS] | `svo-and-invariant-words` | Bam66 [I]; frequency [M] |
| `everyday-vocab` | vocabulary | The most frequent concrete nouns and function words from the spoken frequency list | *ilé*, *ọmọ*, *owó* [V-att: CV] | — | CEFR; frequency [M] |
| `numbers-time` | vocabulary | Counting to 20 with the counting and modifier forms, prices, clock times and the Yoruba time-of-day words; larger numbers at B1 | *méjì*, *mẹ́ta*, *ogún* [V-att: CV, FLEURS] | — | CEFR; Sch93 [I] |
| `family-vocab` | vocabulary | Parents, children and the age-based sibling words (older and younger sibling, with no gender), spouses and in-laws | *bàbá*, *ìyá*, *ẹ̀gbọ́n*, *àbúrò*, *ìyàwó* [V-att: CV] | — | CEFR; [I] |
| `food-drink-vocab` | vocabulary | Staples, soups and swallows, drinks and eating out | *oúnjẹ*, *omi* [V-att: CV, FLEURS] | — | CEFR; [I] |
| `home-vocab` | vocabulary | Rooms, furniture, the compound and household objects | *ilé* [V-att: CV] | — | CEFR |
| `colors-vocab` | vocabulary | The basic colour words (black, white, red) and how other colours are named by comparison with things | *dúdú*, *funfun*, *pupa* [V-att: CV, FLEURS] | `stative-verbs-as-adjectives` | CEFR; [I] |
| `body-vocab` | vocabulary | Body parts and their many idiomatic uses (ọwọ́ hand in lọ́wọ́) | *ojú*, *lọ́wọ́* [V-att: CV] | — | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes and Yoruba dress (agbádá, bùbá, ìró, gèlè) | *aṣọ* [V-att: CV]; garment names [I] | — | CEFR; [I] |
| `weather-vocab` | vocabulary | Rain, sun, heat, harmattan and the two seasons | — | — | CEFR |
| `places-town-vocab` | vocabulary | Market, school, church, mosque, hospital, bus stop and the town (ìlú) | *ìlú*, *ọjà* [V-att: CV, FLEURS] | — | CEFR |
| `directions-vocab` | vocabulary | Left, right, near, far, in front, behind; asking the way | — | `prepositions-ni-si-fun` | CEFR |
| `jobs-vocab` | vocabulary | Common occupations, many built with oní- or olù- | *olùkọ́* 'teacher' [V-att: CV] | — | CEFR |
| `days-months-seasons` | vocabulary | The days of the week and the months as used in news and speech, and the rainy and dry seasons | *oṣù*, *ọdún* [V-att: CV] | `numbers-time` | CEFR; [I] |
| `common-adjectives` | vocabulary | The most frequent describing verbs and modifiers (big, small, good, new) | *ńlá*, *kékeré* [V-att: CV] | `stative-verbs-as-adjectives` | CEFR; frequency [M] |
| `common-verbs` | vocabulary | The most frequent verbs: go, come, take, carry, say, see, know, want, eat | *lọ*, *wá*, *mú*, *gbé* [V-att: CV] | `svo-and-invariant-words` | CEFR; frequency [M] |
| `three-level-tones` | pronunciation | Every syllable carries a high, mid or low tone and the tone is part of the word; heard and imitated from the first lesson, scored only as a hint | — | — | Yoruba language [V, secondary] |
| `tone-marks-reading` | pronunciation | Acute for high, grave for low, mid unmarked; marks also sit on syllabic nasals; Okiri always shows them | *á*, *à*, *a*; *ń* [V, secondary] | `three-level-tones` | Yoruba alphabet [V, secondary] |
| `seven-oral-vowels` | pronunciation | a, e, ẹ, i, o, ọ, u; the underdot marks the open e and o and changes the word | *ẹ*, *ọ* [V, secondary] | — | Yoruba alphabet [V, secondary] |
| `nasal-vowels-yo` | pronunciation | Nasal vowels are written vowel plus n (in, ẹn, an, ọn, un); the n is not a separate consonant | — | `seven-oral-vowels` | Yoruba alphabet [V, secondary] |
| `labial-velars-kp-gb` | pronunciation | p is the double stop kp and gb its voiced partner, both made at lips and back of the mouth at once; there is no plain p in native words | — | — | Yoruba alphabet [V, secondary] |
| `syllabic-nasal-yo` | pronunciation | n or m as a syllable of its own with a tone (ń, ǹ), as in the progressive marker and in nǹkan | *ń*, *nǹkan* [V-att: CV] | `three-level-tones` | Yoruba alphabet [V, secondary] |
| `vowel-length-yo` | pronunciation | A long vowel is written twice and each half can carry its own tone | *dáadáa* 'well' [V-att: CV; V, secondary] | `seven-oral-vowels` | Yoruba alphabet [V, secondary] |
| `alphabet-and-spelling-aloud` | pronunciation | The 25-letter Nigerian alphabet without c, q, v, x, z and with ẹ, ọ, ṣ and gb; spelling a name aloud with its tones | — | `seven-oral-vowels` | Yoruba alphabet [V, secondary] |
| `introducing-yourself` | phrasing | Name, where you are from and live, your work and the languages you speak; naming with orúkọ … ni | *orúkọ* [V-att: CV] | `copula-ni-identification`, `possessives-yo`, `greetings-politeness` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like, love, want or do not like, with fẹ́ and its negative | *fẹ́* [V-att: CV] | `negation-ko-o` | CEFR |
| `everyday-transactions` | phrasing | Buying at the market and asking the price (èló), bargaining politely, taking a bus, okada or keke | *èló* [V-att: CV] | `numbers-time`, `question-words-yo` | CEFR; [I] |
| `simple-online-posts` | phrasing | Short posts and reactions about what you did and liked, greetings in a family group chat, a simple form | — | `bare-verb-past`, `likes-and-dislikes` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent | — | `numbers-time` | CEFR |
| `greetings-politeness` | register | Greetings by time of day and occasion, how-are-you exchanges, thanks and leave-taking; a greeting comes before any request | *káàárọ̀* [V-att: CV]; other greeting forms [I] | — | Sch93 [I]; [I] |
| `respect-pronouns-e-won` | register | The plural ẹ addresses one older or senior person and wọ́n refers to one respected person; o to an elder is rude | *ẹ*, *wọ́n* [V-att: CV] | `subject-pronouns-yo`, `greetings-politeness` | Yoruba language [V, secondary]; [I] |
| `age-and-greeting-etiquette` | register | Younger people greet first; the ẹ kú family of greetings for work, the time of day and occasions; kneeling and prostrating are explained, not required | *ẹ kú* (verify) [I] | `greetings-politeness` | [I] |
| `standard-yoruba-awareness` | register | Okiri teaches Standard Yoruba (based on Ọ̀yọ́ and Ibadan speech); Lagos, Ìjẹ̀bú, Ẹ̀kìtì and Benin speech is heard in the feed and accepted where it is a standard alternative | — | — | Yoruba language [V, secondary] |

**Placement.**
- **Tones and tone marks at A1, before anything else** *(judgement)*: they are part of every word.
- **Three time frames at A1** (bare verb for completed events, *ń* for now, *yóò*/*máa* for the
  future): each is one invariant word before the verb, and `cando.a1.online` asks for what the
  learner did *(judgement)*.
- **Two copulas at A1** (*ni*, *jẹ́*) and **two meanings of *ní*** (have, at): all four are in the
  top 30 words [M] and needed for introductions.
- **Respect at A1** (`respect-pronouns-e-won`, `age-and-greeting-etiquette`): greeting an elder
  with *o* instead of *ẹ* is a social error that every heritage learner's family will notice [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** bank transfers and POS payments,
buses and okadas, the clinic and pharmacy, festivals and family occasions.

**Concepts (40)**
- Grammar (17): `third-person-object-tone-copy`, `perfect-ti`, `habitual-maa-n`, `negative-forms-full`, `prohibitive-ma-and-lets`, `focus-fronting-ni-lo`, `relative-clauses-ti-intro`, `serial-verbs-yo`, `split-verbs-yo`, `comparatives-ju`, `modal-verbs-yo`, `clause-linkers-yo`, `pe-complement-intro`, `quantifiers-yo`, `independent-possessives-ti`, `preverbal-adverbs-yo`, `counting-forms-yo`
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `yoruba-names-and-meanings`, `english-loans-yo`
- Pronunciation (4): `vowel-elision-and-contraction`, `contour-tones-yo`, `tone-minimal-pairs-listening`, `vowel-harmony-yo`
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`
- Register (4): `polite-requests`, `informal-messages`, `occasion-greetings-e-ku`, `yoruba-english-mixing`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `third-person-object-tone-copy` | grammar | The third-person singular object is a copy of the verb's last vowel, usually with a tone set by the verb (see it, know it) | *rí i* [V-att: CV, FLEURS] | `object-pronouns-yo` | Bam66 [I]; Awo78 [I] |
| `perfect-ti` | grammar | ti before the verb for has done or had done; told apart from the relative tí by tone | *ti*, *wọ́n ti* [V-att: CV, FLEURS] | `bare-verb-past` | Bam66 [I] |
| `habitual-maa-n` | grammar | máa ń for habits and routines; the habitual negative kì í | *máa ń*, *kì í* [V-att: CV, FLEURS] | `progressive-n` | Bam66 [I]; Sch93 [I] |
| `negative-forms-full` | grammar | kò tíì (not yet), kò ní (will not), kì í (does not usually), and which marker each tense and aspect takes | *kò tíì*, *kò ní* [V-att: CV] | `negation-ko-o`, `future-yoo-maa`, `perfect-ti` | Bam66 [I] |
| `prohibitive-ma-and-lets` | grammar | má before a verb forbids; jẹ́ ká suggests; both very frequent in requests and invitations | *má*, *jẹ́ ká* [V-att: CV] | `imperatives-yo` | Sch93 [I] |
| `focus-fronting-ni-lo` | grammar | A phrase moved to the front with ni is the focus (it was X who); ló is ni plus ó; a subject left behind is resumed by ó | *ló* [V-att: CV, FLEURS, BBC] | `copula-ni-identification`, `question-words-yo` | Awo78 [I]; Bam66 [I] |
| `relative-clauses-ti-intro` | grammar | tí after a noun starts a relative clause; met first as chunks (ẹni tí, ohun tí, ibi tí); tí is the most frequent word in Yoruba text | *ẹni tí*, *ohun tí* [V-att: CV, FLEURS] | `noun-modifier-order-yo` | Bam66 [I]; frequency [M] |
| `serial-verbs-yo` | grammar | Serial verbs share one subject and express bring, take away, use something to do something; the object sits between them | *mú*, *gbé* [V-att: CV] (combinations [I]) | `svo-and-invariant-words` | Yoruba language [V, secondary]; Bam66 [I] |
| `split-verbs-yo` | grammar | Some verbs come in two parts with the object between them (stop something) | *dá … dúró* [V-att: CV] | `serial-verbs-yo` | Awo78 [I] |
| `comparatives-ju` | grammar | ju after the describing verb for more than; jùlọ for the most | *ju*, *jùlọ* [V-att: CV, FLEURS] | `stative-verbs-as-adjectives` | Bam66 [I] |
| `modal-verbs-yo` | grammar | lè (can), gbọ́dọ̀ (must), fẹ́ (want) and ní láti (have to) before the main verb | *lè*, *gbọ́dọ̀*, *ní láti* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I] |
| `clause-linkers-yo` | grammar | ṣùgbọ́n and àmọ́ (but), nítorí and torí (because), tàbí (or), lẹ́yìn náà (after that) | *ṣùgbọ́n*, *àmọ́*, *nítorí*, *torí*, *tàbí* [V-att: CV, FLEURS] | `conjunctions-ati-pelu-si` | frequency [M]; [I] |
| `pe-complement-intro` | grammar | pé after say, know, think and hear introduces what was said or known | *pé* [V-att: CV, FLEURS, BBC] | `svo-and-invariant-words` | Bam66 [I] |
| `quantifiers-yo` | grammar | gbogbo (all), kan (a, one, some), díẹ̀ (a little), púpọ̀ (a lot) and their positions | *gbogbo*, *díẹ̀*, *púpọ̀* [V-att: CV, FLEURS] | `noun-modifier-order-yo` | Bam66 [I] |
| `independent-possessives-ti` | grammar | Possessive pronouns that stand alone (mine, yours, his), built on ti | *tèmi*, *tirẹ̀* [V-att: CV] | `possessives-yo` | Bam66 [I] |
| `preverbal-adverbs-yo` | grammar | Adverbs that stand before the verb: tún (again), ṣẹ̀ṣẹ̀ (just), kàn (simply), tilẹ̀ (even) | *tún*, *ṣẹ̀ṣẹ̀* [V-att: CV, FLEURS] | `progressive-n` | Awo78 [I] |
| `counting-forms-yo` | grammar | The different forms of a number for counting, for modifying a noun and for ordering; numbers follow the noun | *ọ̀kan*, *méjì* [V-att: CV, FLEURS] | `numbers-time` | Sch93 [I] |
| `shopping-money-vocab` | vocabulary | Market goods, quantities, change, bank transfer and mobile payments | *owó*, *ọjà* [V-att: CV] | `numbers-time` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Vehicles, routes, motor parks, fares and traffic | *ọkọ̀* [V-att: CV, FLEURS, BBC] | `directions-vocab` | CEFR |
| `health-vocab` | vocabulary | Illness, pain, the pharmacy and the clinic | — | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | Daily activities, school and work, eating and going out | *jẹun* [V-att: CV] | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football, music, parties (owambe), films and visits | — | — | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states, many as describing verbs and body-part idioms (inú mi dùn) | — | `stative-verbs-as-adjectives` | CEFR; [I] |
| `nature-and-animals-vocab` | vocabulary | Animals, plants, farming and landscape | — | — | CEFR |
| `yoruba-names-and-meanings` | vocabulary | Personal names are sentences or phrases with meanings (Olú-, Adé-, Olúwa-), and names given by circumstances of birth; a heritage favourite | *Olúwa* [V-att: CV]; name examples [I] | `family-vocab` | [I]; YorubaName.com [V, existence] |
| `english-loans-yo` | vocabulary | English words adapted with Yoruba vowels and tones (governor, video), and when the English spelling is kept instead | *gómìnà*, *fídíò* [V-att: CV, BBC] | `tone-marks-reading` | [I] |
| `vowel-elision-and-contraction` | pronunciation | When two words meet, a vowel often drops or merges and the tone moves (ní ilé to nílé); written contractions and what they come from | *nílé*, *lọ́wọ́* [V-att: CV] | `seven-oral-vowels`, `prepositions-ni-si-fun` | Yoruba alphabet [V, secondary] |
| `contour-tones-yo` | pronunciation | Rising and falling tones on one syllable, mostly where two tones meet after a contraction; written as two marks on a doubled vowel or a circumflex or caron | — | `three-level-tones`, `vowel-elision-and-contraction` | Yoruba alphabet [V, secondary]; Yoruba language [V, secondary] |
| `tone-minimal-pairs-listening` | pronunciation | Hearing words that differ only in tone or underdot in context (the vehicle, husband, farm set); learners rely on context first, tone second | *ọkọ̀* 'vehicle', *ọkọ* 'husband' [V-att: CV]; other members of the set [I] | `three-level-tones` | [I] |
| `vowel-harmony-yo` | pronunciation | In Standard Yoruba some prefix vowels match the vowels of the root (e with e, ẹ with ẹ); recognition only, never scored **Recognition only.** | — | `seven-oral-vowels` | Yoruba language [V, secondary] |
| `everyday-connectors` | phrasing | and, but, then, after that, because and so, to join simple sentences | — | `clause-linkers-yo` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting, accepting and declining, and fixing a time and place | — | `prohibitive-ma-and-lets`, `numbers-time` | CEFR |
| `online-transactions` | phrasing | Paying, confirming a bank transfer, booking a ride or a ticket | — | `shopping-money-vocab` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, voice note or announcement | — | `everyday-connectors`, `pe-complement-intro` | CEFR |
| `group-task-language` | phrasing | Suggesting, asking what others think and dividing a simple task | — | `prohibitive-ma-and-lets` | CEFR |
| `polite-requests` | register | Requests with please and the respectful ẹ, thanking with the ẹ ṣé or ẹ ṣeun forms, softening with address terms | *ẹ jọ̀ọ́* (verify) [I] | `imperatives-yo`, `respect-pronouns-e-won` | Sch93 [I]; [I] |
| `informal-messages` | register | Messages typed without tone marks or underdots, shortened greetings and English words; recognised, and accepted in chat-style answers | — | `greetings-politeness` | [M] (84% of web documents unmarked) |
| `occasion-greetings-e-ku` | register | The ẹ kú greetings for festivals, births, condolences, work and weather, and the replies each expects | *ẹ kú* + occasion (verify) [I] | `age-and-greeting-etiquette` | [I] |
| `yoruba-english-mixing` | register | Educated and urban speakers mix English words into Yoruba sentences; Okiri accepts the English words natives use and never requires them | — | `english-loans-yo` | [I]; LyngualLabs YECS [V, existence] |

**Placement.**
- **Focus with *ni*/*ló* at A2**: *ló* is in the top 40 words [M] and question words already use
  it at A1, so A2 makes it productive *(judgement)*.
- **Relative *tí* as chunks at A2, full at B1**: *tí* is the most frequent word in the marked
  text [M].
- **`third-person-object-tone-copy` is A2**: A1 can avoid it with nouns; A2 storytelling cannot.
- **`vowel-elision-and-contraction` is A2** for production and A1 for recognition (contracted
  forms like *nílé* appear in A1 texts as whole words).

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** renting, offices and forms, radio
news and BBC Yorùbá, relaying between a grandparent and an English-speaking relative.

**Concepts (38)**
- Grammar (14): `relative-clauses-ti`, `conditional-ti-ba`, `time-clauses-yo`, `ki-subjunctive-purpose`, `reported-speech-pe`, `logophoric-oun`, `negative-focus-kii-se`, `gerund-reduplication`, `noun-derivation-prefixes`, `reduplication-distributive`, `aspect-combinations-yo`, `impersonal-won-passive`, `sentence-final-particles-yo`, `comparison-of-equality`
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `large-numbers-yo`, `religion-and-festival-vocab`
- Pronunciation (2): `tone-in-connected-speech`, `regional-accent-recognition-yo`
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`
- Register (4): `formal-register`, `royal-and-chieftaincy-address`, `code-switching-awareness-yo`, `reading-untoned-text`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-ti` | grammar | Relative clauses on subjects, objects and places, the resumptive pronoun where the clause needs one, and tó (tí plus ó) | *tí*, *tó* [V-att: CV, FLEURS, BBC] | `relative-clauses-ti-intro` | Bam66 [I]; Awo78 [I] |
| `conditional-ti-ba` | grammar | tí … bá (if, when) and bí (if) for real conditions, with the future or a command in the main clause | *bí* [V-att: CV, FLEURS]; *tí … bá* [I] | `relative-clauses-ti-intro`, `clause-linkers-yo` | Bam66 [I] |
| `time-clauses-yo` | grammar | nígbà tí (when), lẹ́yìn tí (after), kí … tó (before) for telling stories in order | *nígbà tí*, *lẹ́yìn tí*, *kí ó tó* [V-att: CV, FLEURS] | `relative-clauses-ti-intro` | Bam66 [I] |
| `ki-subjunctive-purpose` | grammar | kí for wishes, indirect commands and purpose (tell him to come, so that), and in blessings | *kí* [V-att: CV, FLEURS] | `pe-complement-intro` | Bam66 [I] |
| `reported-speech-pe` | grammar | Reporting statements and questions with pé and bóyá, and the pronoun shifts this needs | *pé* [V-att] | `pe-complement-intro` | Bam66 [I] |
| `logophoric-oun` | grammar | In reported speech òun can refer back to the person who said it, unlike ó (verify the rule and its spoken use) | *òun* [V-att: CV] | `reported-speech-pe`, `emphatic-pronouns-yo` | [I] (verify) |
| `negative-focus-kii-se` | grammar | kì í ṣe to deny an identity or a focused phrase (it is not X), against kò for verbs | *kì í ṣe* [V-att: CV] | `focus-fronting-ni-lo`, `habitual-maa-n` | Bam66 [I] |
| `gerund-reduplication` | grammar | A verb's first consonant is repeated with a high-tone i to make a noun (going, buying); used in headlines and focus | *lílọ* [V-att: CV, FLEURS] | `svo-and-invariant-words` | Awo78 [I] |
| `noun-derivation-prefixes` | grammar | Prefixes that make nouns from verbs and phrases: ì- and à- for acts and results, oní- and olù- for people who do or own something | *olùkọ́*, *akẹ́kọ̀ọ́* [V-att: CV] | `svo-and-invariant-words` | Awo78 [I] |
| `reduplication-distributive` | grammar | Full repetition for distribution and manner (one by one, little by little) | *ọ̀kọ̀ọ̀kan*, *díẹ̀díẹ̀* [V-att: FLEURS, CV] | `quantifiers-yo` | Awo78 [I] |
| `aspect-combinations-yo` | grammar | Markers in sequence: had been doing (ti ń), will have done (yóò ti), used to (máa ń … tẹ́lẹ̀) | — | `perfect-ti`, `habitual-maa-n` | Bam66 [I] |
| `impersonal-won-passive` | grammar | Yoruba has no passive; impersonal wọ́n (they) says something was done, very frequent in news | *wọ́n ti* [V-att: CV, FLEURS] | `subject-pronouns-yo` | Bam66 [I] |
| `sentence-final-particles-yo` | grammar | Short final particles (o, ni, ṣá and others) that soften, insist or warn; frequent in speech, rare in writing (verify the set) | *ṣá* [V-att: CV]; set [I] | `svo-and-invariant-words` | [I] (verify) |
| `comparison-of-equality` | grammar | bí and gẹ́gẹ́ bí (like, as) and bíi for comparison and examples | *gẹ́gẹ́ bí* [V-att: CV, FLEURS] | `comparatives-ju` | [I] |
| `work-and-study-vocab` | vocabulary | Workplaces, school and university, exams and jobs | *ẹ̀kọ́*, *akẹ́kọ̀ọ́* [V-att: CV] | — | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, the internet, apps and social media; coined Yoruba words next to English ones | *ayélujára* 'internet' [V-att: CV, BBC] | — | CEFR; [I] |
| `housing-vocab` | vocabulary | Renting, landlords, agents, rooms and utilities | — | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Forms, offices, IDs and banks | — | — | CEFR |
| `false-friends` | vocabulary | English loans whose Yoruba meaning has shifted, keyed by the learner's language | — | — | CEFR; [I] |
| `large-numbers-yo` | vocabulary | Large numbers in news and money, and the traditional count by twenties with subtraction, recognised more than produced (verify current use) | *ogún*, *ọgọ́rùn-ún* [V-att: CV, FLEURS] | `counting-forms-yo` | [I] (verify) |
| `religion-and-festival-vocab` | vocabulary | Christian, Muslim and traditional religious life and festivals, named evenly | *ẹ̀sìn*, *mùsùlùmí*, *ìgbàgbọ́* [V-att: CV] | — | [I] |
| `tone-in-connected-speech` | pronunciation | How tones change in fast speech: downstep, high tones spreading, and tones carried over when vowels drop | — | `contour-tones-yo` | [I] |
| `regional-accent-recognition-yo` | pronunciation | Recognising Lagos, Ìjẹ̀bú, Ẹ̀kìtì and Ọ̀ṣun-area speech in clear clips; recognition only **Recognition only.** | — | `standard-yoruba-awareness` | Yoruba language [V, secondary] |
| `spoken-fillers` | phrasing | Hesitation words and fillers natives use | — | — | CEFR |
| `idioms` | phrasing | Frequent idioms, many built on body parts (inú, ọwọ́, ojú); attested sources only | — | `body-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film's plot in order | — | `time-clauses-yo` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with brief reasons | — | `reported-speech-pe` | CEFR |
| `cause-and-consequence` | phrasing | Because, so, that is why | — | `clause-linkers-yo` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely, for example about a ride, a delivery or a landlord | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Hopes and plans, and the blessing formulas that often go with them | — | `ki-subjunctive-purpose`, `future-yoo-maa` | CEFR |
| `online-comments-and-replies` | phrasing | Reacting and replying in comment threads, untoned as natives type | — | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Summarising a short article or clip | — | `reported-speech-pe` | CEFR |
| `checking-understanding` | phrasing | Repeating back and checking you understood | — | `yes-no-questions-se-nje` | CEFR |
| `informal-go-between` | phrasing | Relaying between an elder who speaks Yoruba and a relative who speaks English | — | `reported-speech-pe` | CEFR |
| `formal-register` | register | Formal speech and writing: respectful forms, fewer English words, fuller vocabulary | — | `respect-pronouns-e-won` | CEFR |
| `royal-and-chieftaincy-address` | register | Addressing and referring to obas and chiefs (Kábíyèsí), titles and the honorific wọ́n in news about them | *Kábíyèsí*, *ọba* [V-att: CV] | `respect-pronouns-e-won` | [I] |
| `code-switching-awareness-yo` | register | Where mixing is normal (urban talk, social media) and where it is not (elders, ceremonies, news) | — | `yoruba-english-mixing` | [I] |
| `reading-untoned-text` | register | Most Yoruba online, in titles and on signs is written without tone marks or underdots; reading it from context, and knowing when a missing mark matters | *awon* for *àwọn* [V-att: FLEURS] | `tone-marks-reading`, `informal-messages` | [M] (FineWeb-2 and FLEURS counts) |

**Placement.**
- **`reading-untoned-text` is B1** *(judgement)*: learners first need a solid toned vocabulary to
  recover marks from context; before B1 they meet unmarked text only in chat.
- **`logophoric-oun` and `sentence-final-particles-yo` are marked (verify)**: both are described
  from memory and need a linguist's check before content is written on them.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** TV and radio news, Yoruba films,
talk shows, politics and the economy, coined vocabulary.

**Concepts (30)**
- Grammar (7): `headline-news-style-yo`, `counterfactual-iba`, `concessive-clauses-yo`, `predicate-cleft-yo`, `topic-comment-yo`, `complex-verb-sequences`, `long-noun-phrases-yo`
- Vocabulary (8): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `ideophones-yo`, `modern-coinages-yo`
- Pronunciation (2): `fast-speech-elision-yo`, `tone-and-intonation-yo`
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`
- Register (3): `professional-writing-register`, `news-register-yo`, `religious-register-recognition`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `headline-news-style-yo` | grammar | News Yoruba: impersonal wọ́n, verbal nouns, quoted speech with a dash and the speaker's name, long noun phrases | — | `impersonal-won-passive`, `gerund-reduplication` | BBC News Yorùbá headlines [V]; [I] |
| `counterfactual-iba` | grammar | ìbá and bí … bá for unreal conditions and regrets (if I had known) | *ìbá* [V-att: FLEURS] | `conditional-ti-ba` | Bam66 [I] |
| `concessive-clauses-yo` | grammar | bí ó tilẹ̀ jẹ́ pé (although) and other concessive patterns | *bí ó tilẹ̀ jẹ́ pé* [V-att: FLEURS] | `conditional-ti-ba` | [I] |
| `predicate-cleft-yo` | grammar | Focusing an action by fronting its verbal noun and keeping the verb in place (it was buying that I did) | — | `focus-fronting-ni-lo`, `gerund-reduplication` | Awo78 [I] |
| `topic-comment-yo` | grammar | Putting a topic at the front with a resuming pronoun, common in argument and conversation | — | `focus-fronting-ni-lo` | [I] |
| `complex-verb-sequences` | grammar | Serial and split verbs combined with aspect and modal markers in one clause | — | `serial-verbs-yo`, `split-verbs-yo` | [I] |
| `long-noun-phrases-yo` | grammar | Compounds and noun phrases with several modifiers and relative clauses, as in institutions' names and news | *orílẹ̀-èdè* [V-att: CV] | `noun-derivation-prefixes`, `relative-clauses-ti` | [I] |
| `news-and-media-vocab` | vocabulary | The vocabulary of news, reporting and media | *ìròyìn* [V-att: CV, BBC] | — | CEFR |
| `society-politics-vocab` | vocabulary | Government, states, elections, parties and courts | *ìjọba*, *ìpínlẹ̀*, *ìdìbò* [V-att: CV, BBC] | — | CEFR |
| `business-and-economy-vocab` | vocabulary | Trade, prices, inflation and the economy | — | — | CEFR |
| `science-environment-vocab` | vocabulary | Science, health and the environment, with coined and borrowed terms | — | — | CEFR |
| `arts-culture-vocab` | vocabulary | Film, music genres, theatre, festivals and crafts | — | — | CEFR |
| `word-building` | vocabulary | Building and analysing words from prefixes, compounds and phrases | — | `noun-derivation-prefixes` | CEFR |
| `ideophones-yo` | vocabulary | Sound-symbolic words for manner, speed, colour and texture, often repeated (quickly, very white); attested forms only | *kíákíá* [V-att: FLEURS] | `three-level-tones` | [I] |
| `modern-coinages-yo` | vocabulary | Coined Yoruba terms used in news and education next to English loans, and which one people actually say | *ayélujára*, *ẹ̀rọ* [V-att: CV, BBC] | `english-loans-yo` | [I] |
| `fast-speech-elision-yo` | pronunciation | Following heavy elision and contraction in fast talk, comedy and radio | — | `tone-in-connected-speech` | [I] |
| `tone-and-intonation-yo` | pronunciation | How emphasis, questions and emotion are carried without breaking the word tones | — | `tone-in-connected-speech` | [I] |
| `argument-connectors` | phrasing | Connectors for building an argument | — | `clause-linkers-yo` | CEFR |
| `concession-and-opposition` | phrasing | Conceding and opposing points | — | `concessive-clauses-yo` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions and developing others' ideas | — | — | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims and expressing degrees of certainty | — | — | CEFR |
| `online-collaboration` | phrasing | Working with several people online, handling disagreement | — | — | CEFR |
| `polite-disagreement` | phrasing | Disagreeing politely, especially with someone older | — | `respect-pronouns-e-won` | CEFR |
| `reformulating` | phrasing | Saying it another way when not understood | — | — | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments | — | `reported-speech-pe` | CEFR |
| `structuring-an-argument` | phrasing | Structuring an essay or a spoken case | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb plus noun pairs, many of them idiomatic | — | — | CEFR |
| `professional-writing-register` | register | Reports, letters and announcements | — | `formal-register` | CEFR |
| `news-register-yo` | register | Broadcast and written news Yoruba (BBC Yorùbá, radio bulletins), fully tone-marked in the best outlets | — | `headline-news-style-yo` | BBC News Yorùbá [V]; [I] |
| `religious-register-recognition` | register | Recognising the registers of sermons, Islamic preaching and traditional worship, treated with equal respect; recognition only **Recognition only.** | — | `religion-and-festival-vocab` | [I] |

**Placement.** News style, counterfactuals, concessives and the verb-focus construction are B2.
Ideophones are B2 vocabulary, though children's content and comedy use them earlier as
recognised chunks *(judgement)*.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1. **Setting:** proverbs in speech, oríkì,
comedy and youth media, editorials.

**Concepts (24)**
- Grammar (3): `reference-tracking-long-text-yo`, `literary-word-order-yo`, `proverb-structure-yo`
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `oriki-and-praise-poetry`, `youth-slang-yo`
- Pronunciation (2): `expressive-intonation`, `fast-colloquial-speech-yo`
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `indirectness-and-elder-speech`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `reference-tracking-long-text-yo` | grammar | Keeping reference clear over long stretches with òun, náà, relatives and repeated nouns | — | `logophoric-oun`, `relative-clauses-ti` | [I] |
| `literary-word-order-yo` | grammar | Fronting, parallelism and repetition in literary prose, speeches and song | — | `topic-comment-yo` | [I] |
| `proverb-structure-yo` | grammar | The compact two-part structures of proverbs and how speakers quote only the first half | — | `topic-comment-yo`, `conditional-ti-ba` | [I] |
| `academic-lexicon` | vocabulary | Academic and specialised Yoruba vocabulary | — | `word-building` | CEFR; [I] |
| `proverbs-and-references` | vocabulary | Proverbs (òwe) as used in speech, film and news; attested sources only | *òwe* [V-att: CV] | `idioms` | [I] |
| `synonym-precision` | vocabulary | Yoruba, coined and English-origin near-synonyms by register and meaning | *ènìyàn*, *èèyàn* [V-att: CV, FLEURS] | `modern-coinages-yo` | [I] |
| `oriki-and-praise-poetry` | vocabulary | Praise names and praise poetry for people, families and towns; what they mean and when they are used | *oríkì* [V-att: CV, BBC] | `yoruba-names-and-meanings` | [I] |
| `youth-slang-yo` | vocabulary | Current slang in music, comedy and social media, including mixed Yoruba, Pidgin and English; recognition only **Recognition only.** | — | `code-switching-awareness-yo` | [I] |
| `expressive-intonation` | pronunciation | Intonation and expressive lengthening for surprise, irony and emphasis | — | `tone-and-intonation-yo` | [I] |
| `fast-colloquial-speech-yo` | pronunciation | Following fast overlapping talk in comedy, talk shows and films | — | `fast-speech-elision-yo` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and countering at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining proverbs, oríkì, festivals and history to outsiders and diaspora relatives | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Fluent use of idioms and fixed expressions | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and indirect criticism | — | `hedging-and-nuance` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Folktale (àlọ́) and anecdote conventions | — | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining long sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns that turn on tone, and the humour of skits and comedy | — | `tone-minimal-pairs-listening` | CEFR; [I] |
| `written-cohesion` | phrasing | Linking long written text | — | `argument-connectors` | CEFR |
| `register-switching` | register | Moving between formal, everyday and mixed Yoruba as the situation changes | — | `formal-register`, `code-switching-awareness-yo` | CEFR; [I] |
| `online-tone-and-register` | register | Adapting tone to online audiences and platforms | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults, curses and taboo words and how strong they are; recognition only **Recognition only.** | — | `youth-slang-yo` | CEFR; [I] |
| `literary-and-journalistic-register` | register | The registers of the novel, the play, the editorial and broadcast news | — | `news-register-yo` | CEFR |
| `indirectness-and-elder-speech` | register | Indirect criticism and advice through proverbs and hints, and how a younger speaker responds | — | `proverbs-and-references`, `respect-pronouns-e-won` | [I] |

**Placement.** Proverbs (*òwe*) and oríkì are C1 concepts but appear in content from B1 as
recognised chunks; C1 is about using and explaining them. Slang and strong language are
recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1. **Setting:** Ifá verse and chanted poetry,
palace and legislative speech, regional radio, mediating across regions and the diaspora.

**Concepts (17)**
- Grammar (3): `ifa-and-classical-verse-recognition`, `dialect-grammar-recognition-yo`, `fine-aspect-choice-yo`
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`
- Pronunciation (2): `prosody-for-precision`, `regional-accents`
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `ifa-and-classical-verse-recognition` | grammar | How Ifá divination verse, ewì and chanted poetry work: archaic forms, parallelism and tone play; recognition and analysis only **Recognition only.** | *ifá* [V-att: CV] | `literary-word-order-yo`, `oriki-and-praise-poetry` | [I] |
| `dialect-grammar-recognition-yo` | grammar | Recognising regional grammar and words (Ìjẹ̀bú, Ẹ̀kìtì, Ọ̀yọ́) and Yoruba of Benin and its spelling (ɛ, ɔ, sh, kp); recognition only **Recognition only.** | — | `regional-accent-recognition-yo` | Yoruba alphabet [V, secondary]; [I] |
| `fine-aspect-choice-yo` | grammar | Choosing among aspect markers and focus structures to convey exact stance and emphasis | — | `aspect-combinations-yo`, `predicate-cleft-yo` | [I] |
| `connotation-and-nuance` | vocabulary | Connotation and social meaning of near-synonyms and loans | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Literary, archaic and deep Yoruba vocabulary | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Using tone, pitch range and timing so finer points of meaning are clear | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following any regional accent and Benin Yoruba; recognition only **Recognition only.** | — | `regional-accent-recognition-yo` | CEFR; [I] |
| `allusion-and-wordplay` | phrasing | Allusions to proverbs, oríkì and songs, and wordplay | — | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion towards agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register and irony | — | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise degree and qualification | — | `synonym-precision` | CEFR |
| `genre-conventions` | phrasing | Conventions of reviews, reports, speeches and verse forms | — | `literary-and-journalistic-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and calming misunderstandings online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty smoothly | — | `idiomatic-fluency` | CEFR |
| `social-meaning-of-variation` | register | What regional speech, English mixing and deep Yoruba say about a speaker, at home and in the diaspora | — | `register-switching` | [I] |
| `institutional-and-diplomatic-register` | register | Legislative, legal, palace and diplomatic Yoruba | — | `professional-writing-register` | CEFR; [I] |
| `cross-cultural-mediation` | register | Mediating between Yoruba communities in Nigeria, Benin and the diaspora, generations, and the learner's own | — | `explaining-cultural-references` | CEFR |

**Placement.** C2 adds three Yoruba grammar concepts (Ifá and classical verse, regional and
Benin grammar, fine aspect choice) to the shared C2 ids. Verse and regional grammar are
recognition and analysis, not production *(judgement)*.

---


## Vocabulary targets per level

**No measured CEFR-level Yoruba vocabulary figures exist, as far as I know** [I]. The map uses
the planning numbers of the Somali, Tagalog and creole maps: about **1,000, 2,000, 3,000, 5,000,
7,000+ and 10,000+ receptive lemmas**, cumulative, for A1 to C2, to be revised once the spoken
list exists (`docs/languages/yo.md` §2).

**What counts as a lemma in Yoruba** (a proposal for the lemmatiser) *(judgement)*:
- **The tone-marked form is the lemma.** Words that differ only by tone or underdot are
  different lemmas (*ọkọ̀*, *ọkọ*), so counts must be made on **fully marked text**: in FLEURS,
  84.7% of tokens have a bare (unmarked) form that appears with more than one marking [M]
  (inconsistent marking and true homographs together).
- **Contractions are split** before counting (*nílé* → *ní* + *ilé*; *ló* → *ni* + *ó*), with
  a contraction table; elided vowels are restored from the table, not guessed.
- **Derived nouns** with *ì-*, *à-*, *oní-*, *olù-* and reduplicated verbal nouns count as their
  own lemmas when the meaning is not predictable, as dictionaries list them.
- **Split and serial verbs** are counted as their parts, and the frequent combinations (*dá …
  dúró*) are listed as multi-word units.
- **English spans** in mixed speech are counted separately; adapted loans (*gómìnà*) are Yoruba
  lemmas.
- **Unmarked tokens** in transcripts are restored by the diacritic restorer before counting, and
  counted only if the restorer is confident; otherwise they go to a review list.

---

## Pronunciation inventory notes (for the pronunciation card)

- **Tones:** three level tones (high, mid, low) and contour tones from combinations [V,
  secondary]. The card plays the tone pattern and gives a hint when Omnilingual's posterior
  prefers another tone mark (AUC 0.81 on simulated errors [V-doc]); it never fails a learner on
  tone at launch.
- **Vowels:** seven oral vowels (a, e, ẹ, i, o, ọ, u) and the nasal vowels written with *n*;
  standard Yoruba has simplified vowel harmony [V, secondary]. ẹ/e and ọ/o carry meaning and are
  the first vowel feedback.
- **Consonants:** *p* = [k͡p] and *gb* = [ɡ͡b], made at the lips and the velum at once; *ṣ* =
  [ʃ]; *r* is a tap; *j* = [d͡ʒ] [V, secondary]. kp and gb are the main consonant feedback for
  every native language served.
- **Syllabic nasals** with their own tone (*ń*, *ǹ*) [V, secondary].
- **Elision and contraction** between words change which vowels are heard; the card aligns
  against the contracted form natives say, with the full form accepted.
- **No stress system** separate from tone for teaching purposes *(judgement)*.

The card aligns with Omnilingual `yor_Latn` (Apache-2.0). Reference audio comes from the chosen
TTS voice only after the TTS tone check (`docs/languages/yo.md` §4), and from licensed native
recordings where available.

---

## Contrast notes per native language

Notes on concepts, not new concepts, keyed by id.

### English (en), including Yoruba-British and Yoruba-American heritage learners

- `three-level-tones`, `tone-marks-reading`: English uses pitch for intonation only; tone as part
  of the word is the main hurdle. Heritage learners often hear tone well but cannot read marks.
- `labial-velars-kp-gb`: no English sound is made at two places at once; learners say p or b.
- `seven-oral-vowels`: English speakers diphthongise e and o; ẹ and ọ are new letters.
- `focus-fronting-ni-lo`: English marks focus with stress; Yoruba fronts with *ni*.
- `third-person-object-tone-copy`: a pronoun that copies the verb's vowel has no English parallel.
- `respect-pronouns-e-won`: English *you* has no respect form; heritage learners know the rule
  socially but may not know it is grammar.
- `yoruba-english-mixing`: reassure heritage learners that mixed Yoruba at home is real Yoruba.

### Spanish (es)

- `seven-oral-vowels`: five Spanish vowels help; ẹ and ọ are new.
- `three-level-tones`: Spanish stress does not transfer; warn that a stressed-sounding syllable
  is not a high tone.
- `subject-pronouns-yo`: Spanish drops pronouns; Yoruba needs the short pronoun.
- `labial-velars-kp-gb`: new.

### Chinese, Simplified (zh-Hans)

- `three-level-tones`: Mandarin speakers grasp lexical tone at once; warn that Yoruba's are level
  tones (high, mid, low), not contours, and mid is unmarked.
- `svo-and-invariant-words`, `serial-verbs-yo`: both languages lack inflection and use serial
  verbs, a real advantage.
- `tone-marks-reading`: pinyin marks look similar but mean other tones (acute is high in Yoruba,
  rising in pinyin).
- `focus-fronting-ni-lo`: *shì … de* gives a parallel.

### Hindi (hi)

- `three-level-tones`: new; Hindi has no lexical tone.
- `seven-oral-vowels`, `nasal-vowels-yo`: Hindi nasal vowels help with Yoruba's.
- `respect-pronouns-e-won`: *āp* gives a close parallel for *ẹ* to one elder.
- `svo-and-invariant-words`: Hindi is verb-final and inflected; Yoruba is SVO with no endings.

### Portuguese, Brazil (pt-BR)

- `nasal-vowels-yo`: Brazilian nasal vowels help, but Yoruba writes them with *n* only.
- `seven-oral-vowels`: Portuguese open é/ó correspond roughly to ẹ/ọ, an advantage [I].
- `three-level-tones`: new.
- Many Brazilian learners know Yoruba words from Candomblé; the religious register is treated
  with respect (`religious-register-recognition`).

### French (fr)

- `seven-oral-vowels`: French è and ò-like open vowels help with ẹ and ọ.
- `three-level-tones`: new; French has no word stress either, which helps learners keep tones
  level.
- `focus-fronting-ni-lo`: *c'est … qui* gives a parallel.
- `dialect-grammar-recognition-yo`: learners in Benin meet French-influenced Yoruba spelling.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** Proved by listening and multiple choice, never by typed or
   spoken production:
   - `vowel-harmony-yo`
   - `regional-accent-recognition-yo`
   - `religious-register-recognition`
   - `youth-slang-yo`
   - `strong-language-awareness`
   - `ifa-and-classical-verse-recognition`
   - `dialect-grammar-recognition-yo`
   - `regional-accents`

   Two are grammar (`ifa-and-classical-verse-recognition`, `dialect-grammar-recognition-yo`), and
   the mastery rule wants one productive use for grammar. They need the same recognition-only
   exemption that `ln.md` §12 asks the FE-21 owner for.
2. **Tone and underdot tolerance in typed answers.**
   - **Missing marks:** accepted with a note in chat-style and free answers at every level;
     flagged (not failed) in formal items from B1.
   - **Wrong marks:** an error when the item tests that word or a tone-carrying grammar word
     (*ti*/*tí*, *ni*/*ní*); a note elsewhere.
   - **Spelling, dictation and `tone-marks-reading` items:** full marks required.
   - **Normalisation before comparison:** NFC, U+0323 for the underdot, stacked duplicate marks
     removed, apostrophe elision folded.
3. **Contractions.** The grader accepts the contracted and the full form (*nílé* and *ní ilé*;
   *ló* and *ni ó*) unless the item is about contraction.
4. **Focus and marker grading.** Items on *ni*/*ló*, *ti*/*tí*, *kò*/*kì í*/*kò tíì*/*kò ní*
   need matchers at the marker level: the marker, its tone and the pronoun form it requires.
5. **Code-switching grading.** Accept a correct Yoruba frame with English words natives use, and
   any pure-Yoruba answer; flag heavy English in formal items (B1 and up); never require English.
   Pidgin spans are accepted in informal items at B2 and up only.
6. **Respect.** In items addressed to an elder, *o* where *ẹ* is required is an error, explained
   as a social one.
7. **Attestation for idiom, proverb, oríkì and slang.** Following `ln.md` §12, these items use
   only expressions attested in Okiri's captions or a cited source, never invented ones; for
   Yoruba this also means **attested tone marking**, checked against the lexicon.

---

## Judgement calls to verify

1. **Every level placement tagged [I] or *(judgement)*,** starting with: three time frames at
   A1; *ni*/*ló* focus at A2; relative *tí* chunks at A2; `reading-untoned-text` at B1. Check them
   against Schleicher's *Jẹ́ Ká Sọ Yorùbá* order and with a teacher of Yoruba as a foreign
   language.
2. **Every example form without [V-att]** needs checking, and every gloss (all [I]). In
   particular: the greeting and *ẹ kú* forms (`greetings-politeness`, `age-and-greeting-etiquette`,
   `occasion-greetings-e-ku`, `polite-requests`), which were **not** found in the news-heavy
   corpora; the tone minimal-pair set in `tone-minimal-pairs-listening` beyond *ọkọ̀*/*ọkọ*; the
   fused future forms with *á*.
3. **`logophoric-oun`**: whether spoken Standard Yoruba uses *òun* this way consistently enough
   to teach productively at B1.
4. **`sentence-final-particles-yo`**: the set of particles and their meanings.
5. **The tone policy** (above): whether missing marks should be accepted silently or with a note,
   and whether wrong marks outside tested words should be notes. Decide with the linguist.
6. **`question-intonation` left out:** check whether intonation-only yes-no questions are
   frequent in casual speech.
7. **`large-numbers-yo`:** how far the traditional count by twenties with subtraction is still
   used, and whether learners need to produce it.
8. **Vocabulary targets:** planning numbers only.
9. **Heritage placement:** place heritage speakers by what they produce and read; their
   listening may be two bands above their reading of tone marks.
10. **Benin Yoruba** at C2 recognition only: confirm with Beninese users whether Okiri should
    accept Benin spelling earlier.
11. **The Unicode policy** (U+0323 underdot, NFC, folding o̩ to ọ): confirm it matches iOS and
    Gboard Yoruba keyboard output.
12. **Shared-id contents** that assume Nigerian settings (okada, keke, POS, owambe): check that
    they suit diaspora learners too.

---

## Sources

**Checked today (8 December 2026):**
- **Yoruba language** (Wikipedia, https://en.wikipedia.org/wiki/Yoruba_language) [V, secondary],
  read for: speakers (about 48M L1, 2M L2, 2023); dialect groups; Standard Yoruba based on Ọ̀yọ́
  and Ibadan; the 1875 CMS standard and the 1966 Orthography Committee; three level tones and
  contours; simplified vowel harmony in the standard; serial verbs; *ẹ* and *wọ́n* plural forms;
  diacritics often omitted online.
- **Yoruba alphabet** (Wikipedia, https://en.wikipedia.org/wiki/Yoruba_alphabet)
  [V, secondary], read for: the 25 letters; p = kp; gb; nasal vowels with *n*; long vowels
  doubled; acute, grave and unmarked mid; contours; tones on nasals; elision (*nílé*, *sọ́dọ̀*);
  the Benin alphabet (ɛ, ɔ, sh, kp).
- **Common Voice `yo` sentence collector file** (CC0; 5,410 sentences, every sentence tone-marked
  [M]): https://raw.githubusercontent.com/common-voice/common-voice/main/server/data/yo/sentence-collector.txt
- **FLEURS `yo_ng` transcripts** (CC BY 4.0; 1,841 unique sentences):
  https://huggingface.co/datasets/google/fleurs/tree/main/data/yo_ng
- **BBC News Yorùbá** home page (https://www.bbc.com/yoruba), headlines read today.
- **FineWeb-2 `yor_Latn`** train file (`data/yor_Latn/train/000_00000.parquet`, 122,318,650 bytes;
  79,999 documents, 52.4M whitespace words) for the tone-marking counts and the marked frequency
  list: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2
- **Apple iOS feature availability** (Yoruba keyboard listed): https://www.apple.com/ios/feature-availability/
- **YECS**, LyngualLabs (Yoruba-English code-switching speech, 120 h, 140 speakers):
  https://lynguallabs.org/yecs

**From knowledge, not checked in this session [I]:**
- Bamgbọ́ṣe, A. (1966). *A Grammar of Yoruba.* Cambridge University Press.
- Bamgbọ́ṣe, A. (1965). *Yoruba Orthography.* Ibadan University Press.
- Awóbùlúyì, O. (1978). *Essentials of Yoruba Grammar.* Oxford University Press Nigeria.
- Schleicher, A. Y. F. (1993). *Jẹ́ Ká Sọ Yorùbá.* Yale University Press; (2008) *Yorùbá Yé Mi.*
- Rowlands, E. C. (1969). *Teach Yourself Yoruba.* English Universities Press.
- Abraham, R. C. (1958). *Dictionary of Modern Yoruba.* University of London Press.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:** `docs/curriculum/can-do.md`; `docs/curriculum/so.md` and `vi.md`
(format, tone handling); `docs/languages/yo.md` (the brief); `docs/omnilingual-vs-mms.md` (GOP
tone AUC); `docs/language-opportunity-research.md` (demand); `docs/african-languages.md`.

**Method note for [V-att] and [M].** Downloads (the Common Voice sentence file, FLEURS TSVs,
OpenSLR 86 line indexes, the FineWeb-2 parquet, the BBC page) went to a session scratch folder,
were parsed only with `python3 -I`, and the FineWeb-2 file was deleted after counting. A form is
[V-att] when its exact NFC, lower-cased, tone-marked spelling occurs as a whole word or phrase in
the named source. No audio was downloaded.

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Yoruba bundle loaded by language code (`yo`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (54 concepts)

```concepts
svo-and-invariant-words | Word order and words that never change | grammar | A1 | - | cando.a1.grammar | Subject, verb, object order; nouns, verbs and adjectives never change form for person, number, tense or gender, so meaning comes from word order, tone and small function words
subject-pronouns-yo | Short subject pronouns | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.speaking | The short subject pronouns mo, o, ó, a, ẹ, wọ́n before the verb; the high-tone ó is he, she or it; the pronoun is normally required
emphatic-pronouns-yo | Emphatic pronouns | grammar | A1 | subject-pronouns-yo | cando.a1.grammar, cando.a1.interaction | The long pronouns èmi, ìwọ, òun, àwa, ẹ̀yin, àwọn used alone, in one-word answers, after àti and in focus
object-pronouns-yo | Object pronouns after the verb | grammar | A1 | subject-pronouns-yo | cando.a1.grammar | mi, ọ or ẹ, wa, yín, wọn after the verb or preposition; the third-person singular object comes at A2
copula-ni-identification | ni: naming and identifying | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.speaking | ni after a phrase identifies or names it (my name is, it is X who); the same ni later carries focus
copula-je | jẹ́: being a teacher, a Nigerian | grammar | A1 | subject-pronouns-yo | cando.a1.grammar, cando.a1.speaking | jẹ́ links a subject to what it is (job, origin, relationship); learners meet ni and jẹ́ side by side
location-and-existence-wa | wà and kò sí: being somewhere, existing | grammar | A1 | subject-pronouns-yo | cando.a1.grammar, cando.a1.interaction | wà for being located or existing, and its negative kò sí (is not there, there is none); the everyday where-is-it exchange
have-ni | ní: to have | grammar | A1 | subject-pronouns-yo | cando.a1.grammar | ní after the subject means have; the same spelling before a noun is the preposition at or in, told apart by position
stative-verbs-as-adjectives | Describing words that behave like verbs | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.vocabulary | Most describing words are verbs (it is big, it is red) and take the verb's negation; after a noun many take a modifier form
noun-modifier-order-yo | Noun first, then its modifiers | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.reading | The noun comes first, followed by adjective, possessor, numeral and demonstrative, in a fixed order
plural-awon | Plural with àwọn | grammar | A1 | noun-modifier-order-yo | cando.a1.grammar | Nouns have no plural ending; àwọn before a noun marks a definite plural, and numbers or context do the rest
possessives-yo | Possession: noun plus owner | grammar | A1 | noun-modifier-order-yo, object-pronouns-yo | cando.a1.grammar, cando.a1.speaking | The owner follows the thing owned (my house, his name); the third-person form rẹ̀ and the low tone that links some possessors
demonstratives-yii-yen | yìí, yẹn and náà | grammar | A1 | noun-modifier-order-yo | cando.a1.grammar, cando.a1.mediation | yìí (this), yẹn (that) and náà (the one already mentioned) after the noun; náà is one of the most frequent words in speech and news
negation-ko-o | Negation with kò and ò | grammar | A1 | subject-pronouns-yo | cando.a1.grammar | kò before the verb, and the short ò after a pronoun (mi ò, a ò, wọn ò) that natives use in speech
progressive-n | ń: doing it now | grammar | A1 | subject-pronouns-yo | cando.a1.grammar | The syllabic ń before the verb for actions in progress; it becomes the habitual with máa at A2
bare-verb-past | A bare verb tells what happened | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.online | An action verb with no marker reports a completed event (I went, she bought); a state verb with no marker is present
future-yoo-maa | Future with yóò, máa and á | grammar | A1 | subject-pronouns-yo | cando.a1.grammar | yóò, máa and the spoken á for what will happen; á fuses with pronouns in speech (verify the fused forms)
yes-no-questions-se-nje | Yes-no questions with ṣé and ǹjẹ́ | grammar | A1 | svo-and-invariant-words | cando.a1.interaction, cando.a1.grammar | ṣé or ǹjẹ́ at the start of a statement makes a yes-no question; answers bẹ́ẹ̀ ni and rárá
question-words-yo | Question words | grammar | A1 | copula-ni-identification | cando.a1.interaction, cando.a1.listening | kí ni (what), ta ni (who), níbo (where), báwo (how), mélòó (how many), èló (how much), èwo (which); they come first, often with ni or ló
prepositions-ni-si-fun | ní, sí, láti, fún | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.reading | ní (at, in), sí (to), láti (from) and fún (for), and the contracted forms they make with a following vowel (nílé at home)
imperatives-yo | Commands and requests | grammar | A1 | svo-and-invariant-words | cando.a1.interaction | The bare verb as a command, the plural or respectful command with ẹ, and softening with please
conjunctions-ati-pelu-si | àti, pẹ̀lú and sì | grammar | A1 | svo-and-invariant-words | cando.a1.grammar, cando.a1.writing | àti joins nouns (and), pẹ̀lú means with or together with, and sì joins a second clause (and also)
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | The most frequent concrete nouns and function words from the spoken frequency list
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.mediation | Counting to 20 with the counting and modifier forms, prices, clock times and the Yoruba time-of-day words; larger numbers at B1
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Parents, children and the age-based sibling words (older and younger sibling, with no gender), spouses and in-laws
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Staples, soups and swallows, drinks and eating out
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture, the compound and household objects
colors-vocab | Colours | vocabulary | A1 | stative-verbs-as-adjectives | cando.a1.vocabulary | The basic colour words (black, white, red) and how other colours are named by comparison with things
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and their many idiomatic uses (ọwọ́ hand in lọ́wọ́)
clothing-vocab | Clothing | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes and Yoruba dress (agbádá, bùbá, ìró, gèlè)
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Rain, sun, heat, harmattan and the two seasons
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Market, school, church, mosque, hospital, bus stop and the town (ìlú)
directions-vocab | Directions | vocabulary | A1 | prepositions-ni-si-fun | cando.a1.vocabulary, cando.a1.interaction | Left, right, near, far, in front, behind; asking the way
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common occupations, many built with oní- or olù-
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | The days of the week and the months as used in news and speech, and the rainy and dry seasons
common-adjectives | Common describing words | vocabulary | A1 | stative-verbs-as-adjectives | cando.a1.vocabulary | The most frequent describing verbs and modifiers (big, small, good, new)
common-verbs | Common verbs | vocabulary | A1 | svo-and-invariant-words | cando.a1.vocabulary | The most frequent verbs: go, come, take, carry, say, see, know, want, eat
three-level-tones | Three tones: high, mid, low | pronunciation | A1 | - | cando.a1.phonology, cando.a1.listening | Every syllable carries a high, mid or low tone and the tone is part of the word; heard and imitated from the first lesson, scored only as a hint
tone-marks-reading | Reading the tone marks | pronunciation | A1 | three-level-tones | cando.a1.phonology, cando.a1.reading | Acute for high, grave for low, mid unmarked; marks also sit on syllabic nasals; Okiri always shows them
seven-oral-vowels | Seven vowels: e and ẹ, o and ọ | pronunciation | A1 | - | cando.a1.phonology | a, e, ẹ, i, o, ọ, u; the underdot marks the open e and o and changes the word
nasal-vowels-yo | Nasal vowels written with n | pronunciation | A1 | seven-oral-vowels | cando.a1.phonology | Nasal vowels are written vowel plus n (in, ẹn, an, ọn, un); the n is not a separate consonant
labial-velars-kp-gb | p and gb | pronunciation | A1 | - | cando.a1.phonology | p is the double stop kp and gb its voiced partner, both made at lips and back of the mouth at once; there is no plain p in native words
syllabic-nasal-yo | The syllable n with its own tone | pronunciation | A1 | three-level-tones | cando.a1.phonology | n or m as a syllable of its own with a tone (ń, ǹ), as in the progressive marker and in nǹkan
vowel-length-yo | Long vowels written double | pronunciation | A1 | seven-oral-vowels | cando.a1.phonology | A long vowel is written twice and each half can carry its own tone
alphabet-and-spelling-aloud | The alphabet and spelling aloud | pronunciation | A1 | seven-oral-vowels | cando.a1.writing, cando.a1.phonology | The 25-letter Nigerian alphabet without c, q, v, x, z and with ẹ, ọ, ṣ and gb; spelling a name aloud with its tones
introducing-yourself | Introducing yourself | phrasing | A1 | copula-ni-identification, possessives-yo, greetings-politeness | cando.a1.speaking, cando.a1.writing | Name, where you are from and live, your work and the languages you speak; naming with orúkọ … ni
likes-and-dislikes | Likes and dislikes | phrasing | A1 | negation-ko-o | cando.a1.speaking, cando.a1.online | Saying what you like, love, want or do not like, with fẹ́ and its negative
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-yo | cando.a1.interaction, cando.a1.online | Buying at the market and asking the price (èló), bargaining politely, taking a bus, okada or keke
simple-online-posts | Simple online posts | phrasing | A1 | bare-verb-past, likes-and-dislikes | cando.a1.online, cando.a1.writing | Short posts and reactions about what you did and liked, greetings in a family group chat, a simple form
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.listening | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Greetings by time of day and occasion, how-are-you exchanges, thanks and leave-taking; a greeting comes before any request
respect-pronouns-e-won | ẹ and wọ́n for respect | register | A1 | subject-pronouns-yo, greetings-politeness | cando.a1.interaction, cando.a1.grammar | The plural ẹ addresses one older or senior person and wọ́n refers to one respected person; o to an elder is rude
age-and-greeting-etiquette | Age, greeting first and the ẹ kú formulas | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | Younger people greet first; the ẹ kú family of greetings for work, the time of day and occasions; kneeling and prostrating are explained, not required
standard-yoruba-awareness | Standard Yoruba and the other varieties | register | A1 | - | cando.a1.listening, cando.a1.reading | Okiri teaches Standard Yoruba (based on Ọ̀yọ́ and Ibadan speech); Lagos, Ìjẹ̀bú, Ẹ̀kìtì and Benin speech is heard in the feed and accepted where it is a standard alternative
```

### A2 (40 concepts)

```concepts
third-person-object-tone-copy | Him, her, it: the echo vowel | grammar | A2 | object-pronouns-yo | cando.a2.grammar | The third-person singular object is a copy of the verb's last vowel, usually with a tone set by the verb (see it, know it)
perfect-ti | ti: has done, already | grammar | A2 | bare-verb-past | cando.a2.grammar, cando.a2.speaking | ti before the verb for has done or had done; told apart from the relative tí by tone
habitual-maa-n | máa ń: what you usually do | grammar | A2 | progressive-n | cando.a2.grammar, cando.a2.speaking | máa ń for habits and routines; the habitual negative kì í
negative-forms-full | Not yet, won't, never | grammar | A2 | negation-ko-o, future-yoo-maa, perfect-ti | cando.a2.grammar | kò tíì (not yet), kò ní (will not), kì í (does not usually), and which marker each tense and aspect takes
prohibitive-ma-and-lets | má (don't) and jẹ́ ká (let's) | grammar | A2 | imperatives-yo | cando.a2.grammar, cando.a2.interaction | má before a verb forbids; jẹ́ ká suggests; both very frequent in requests and invitations
focus-fronting-ni-lo | Focus: putting it first with ni and ló | grammar | A2 | copula-ni-identification, question-words-yo | cando.a2.grammar, cando.a2.speaking | A phrase moved to the front with ni is the focus (it was X who); ló is ni plus ó; a subject left behind is resumed by ó
relative-clauses-ti-intro | tí after a noun: the one who, the thing that | grammar | A2 | noun-modifier-order-yo | cando.a2.grammar, cando.a2.reading | tí after a noun starts a relative clause; met first as chunks (ẹni tí, ohun tí, ibi tí); tí is the most frequent word in Yoruba text
serial-verbs-yo | Two verbs in a row | grammar | A2 | svo-and-invariant-words | cando.a2.grammar, cando.a2.speaking | Serial verbs share one subject and express bring, take away, use something to do something; the object sits between them
split-verbs-yo | Verbs that wrap around their object | grammar | A2 | serial-verbs-yo | cando.a2.grammar | Some verbs come in two parts with the object between them (stop something)
comparatives-ju | Comparing with ju and jùlọ | grammar | A2 | stative-verbs-as-adjectives | cando.a2.grammar | ju after the describing verb for more than; jùlọ for the most
modal-verbs-yo | lè, gbọ́dọ̀, fẹ́ and ní láti | grammar | A2 | subject-pronouns-yo | cando.a2.grammar, cando.a2.interaction | lè (can), gbọ́dọ̀ (must), fẹ́ (want) and ní láti (have to) before the main verb
clause-linkers-yo | But, because, or, then | grammar | A2 | conjunctions-ati-pelu-si | cando.a2.grammar, cando.a2.writing | ṣùgbọ́n and àmọ́ (but), nítorí and torí (because), tàbí (or), lẹ́yìn náà (after that)
pe-complement-intro | pé: say that, know that | grammar | A2 | svo-and-invariant-words | cando.a2.grammar, cando.a2.mediation | pé after say, know, think and hear introduces what was said or known
quantifiers-yo | All, some, a little, a lot | grammar | A2 | noun-modifier-order-yo | cando.a2.grammar | gbogbo (all), kan (a, one, some), díẹ̀ (a little), púpọ̀ (a lot) and their positions
independent-possessives-ti | Mine and yours: tèmi, tirẹ̀ | grammar | A2 | possessives-yo | cando.a2.grammar | Possessive pronouns that stand alone (mine, yours, his), built on ti
preverbal-adverbs-yo | tún, ṣẹ̀ṣẹ̀ and other words before the verb | grammar | A2 | progressive-n | cando.a2.grammar | Adverbs that stand before the verb: tún (again), ṣẹ̀ṣẹ̀ (just), kàn (simply), tilẹ̀ (even)
counting-forms-yo | Counting forms and number order | grammar | A2 | numbers-time | cando.a2.grammar, cando.a2.vocabulary | The different forms of a number for counting, for modifying a noun and for ordering; numbers follow the noun
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Market goods, quantities, change, bank transfer and mobile payments
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Vehicles, routes, motor parks, fares and traffic
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, pain, the pharmacy and the clinic
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary, cando.a2.speaking | Daily activities, school and work, eating and going out
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football, music, parties (owambe), films and visits
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary, cando.a2.speaking | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | stative-verbs-as-adjectives | cando.a2.vocabulary | Emotions and states, many as describing verbs and body-part idioms (inú mi dùn)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Animals, plants, farming and landscape
yoruba-names-and-meanings | Yoruba names and what they mean | vocabulary | A2 | family-vocab | cando.a2.vocabulary, cando.a2.reading | Personal names are sentences or phrases with meanings (Olú-, Adé-, Olúwa-), and names given by circumstances of birth; a heritage favourite
english-loans-yo | English loans in Yoruba spelling | vocabulary | A2 | tone-marks-reading | cando.a2.vocabulary, cando.a2.reading | English words adapted with Yoruba vowels and tones (governor, video), and when the English spelling is kept instead
vowel-elision-and-contraction | Vowels that drop or merge | pronunciation | A2 | seven-oral-vowels, prepositions-ni-si-fun | cando.a2.phonology, cando.a2.listening | When two words meet, a vowel often drops or merges and the tone moves (ní ilé to nílé); written contractions and what they come from
contour-tones-yo | Rising and falling tones | pronunciation | A2 | three-level-tones, vowel-elision-and-contraction | cando.a2.phonology | Rising and falling tones on one syllable, mostly where two tones meet after a contraction; written as two marks on a doubled vowel or a circumflex or caron
tone-minimal-pairs-listening | Words that differ only by tone | pronunciation | A2 | three-level-tones | cando.a2.listening, cando.a2.phonology | Hearing words that differ only in tone or underdot in context (the vehicle, husband, farm set); learners rely on context first, tone second
vowel-harmony-yo | Vowel harmony in prefixes | pronunciation | A2 | seven-oral-vowels | cando.a2.phonology | In Standard Yoruba some prefix vowels match the vowels of the root (e with e, ẹ with ẹ); recognition only, never scored
everyday-connectors | Everyday connectors | phrasing | A2 | clause-linkers-yo | cando.a2.writing, cando.a2.speaking | and, but, then, after that, because and so, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | prohibitive-ma-and-lets, numbers-time | cando.a2.interaction, cando.a2.online | Inviting, suggesting, accepting and declining, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Paying, confirming a bank transfer, booking a ride or a ticket
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors, pe-complement-intro | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice, voice note or announcement
group-task-language | Group task language | phrasing | A2 | prohibitive-ma-and-lets | cando.a2.mediation, cando.a2.online | Suggesting, asking what others think and dividing a simple task
polite-requests | Polite requests | register | A2 | imperatives-yo, respect-pronouns-e-won | cando.a2.interaction | Requests with please and the respectful ẹ, thanking with the ẹ ṣé or ẹ ṣeun forms, softening with address terms
informal-messages | Chat and voice-note style | register | A2 | greetings-politeness | cando.a2.writing, cando.a2.online | Messages typed without tone marks or underdots, shortened greetings and English words; recognised, and accepted in chat-style answers
occasion-greetings-e-ku | Greetings for occasions | register | A2 | age-and-greeting-etiquette | cando.a2.interaction, cando.a2.online | The ẹ kú greetings for festivals, births, condolences, work and weather, and the replies each expects
yoruba-english-mixing | Yoruba with English words | register | A2 | english-loans-yo | cando.a2.listening, cando.a2.speaking | Educated and urban speakers mix English words into Yoruba sentences; Okiri accepts the English words natives use and never requires them
```

### B1 (38 concepts)

```concepts
relative-clauses-ti | Relative clauses with tí | grammar | B1 | relative-clauses-ti-intro | cando.b1.grammar, cando.b1.reading | Relative clauses on subjects, objects and places, the resumptive pronoun where the clause needs one, and tó (tí plus ó)
conditional-ti-ba | If and when: tí … bá | grammar | B1 | relative-clauses-ti-intro, clause-linkers-yo | cando.b1.grammar, cando.b1.speaking | tí … bá (if, when) and bí (if) for real conditions, with the future or a command in the main clause
time-clauses-yo | When, after, before | grammar | B1 | relative-clauses-ti-intro | cando.b1.grammar, cando.b1.speaking | nígbà tí (when), lẹ́yìn tí (after), kí … tó (before) for telling stories in order
ki-subjunctive-purpose | kí: so that, in order to, may it be | grammar | B1 | pe-complement-intro | cando.b1.grammar | kí for wishes, indirect commands and purpose (tell him to come, so that), and in blessings
reported-speech-pe | Reported speech | grammar | B1 | pe-complement-intro | cando.b1.grammar, cando.b1.mediation | Reporting statements and questions with pé and bóyá, and the pronoun shifts this needs
logophoric-oun | òun pointing back to the speaker | grammar | B1 | reported-speech-pe, emphatic-pronouns-yo | cando.b1.grammar, cando.b1.listening | In reported speech òun can refer back to the person who said it, unlike ó (verify the rule and its spoken use)
negative-focus-kii-se | It is not: kì í ṣe | grammar | B1 | focus-fronting-ni-lo, habitual-maa-n | cando.b1.grammar | kì í ṣe to deny an identity or a focused phrase (it is not X), against kò for verbs
gerund-reduplication | Verbal nouns by repeating the first syllable | grammar | B1 | svo-and-invariant-words | cando.b1.grammar, cando.b1.vocabulary | A verb's first consonant is repeated with a high-tone i to make a noun (going, buying); used in headlines and focus
noun-derivation-prefixes | Making nouns with ì-, à-, oní-, olù- | grammar | B1 | svo-and-invariant-words | cando.b1.grammar, cando.b1.vocabulary | Prefixes that make nouns from verbs and phrases: ì- and à- for acts and results, oní- and olù- for people who do or own something
reduplication-distributive | Repeating for each and little by little | grammar | B1 | quantifiers-yo | cando.b1.grammar | Full repetition for distribution and manner (one by one, little by little)
aspect-combinations-yo | Combining ti, ń and máa | grammar | B1 | perfect-ti, habitual-maa-n | cando.b1.grammar | Markers in sequence: had been doing (ti ń), will have done (yóò ti), used to (máa ń … tẹ́lẹ̀)
impersonal-won-passive | They said, it was done: impersonal wọ́n | grammar | B1 | subject-pronouns-yo | cando.b1.grammar, cando.b1.reading | Yoruba has no passive; impersonal wọ́n (they) says something was done, very frequent in news
sentence-final-particles-yo | Attitude words at the end of a sentence | grammar | B1 | svo-and-invariant-words | cando.b1.interaction, cando.b1.grammar | Short final particles (o, ni, ṣá and others) that soften, insist or warn; frequent in speech, rare in writing (verify the set)
comparison-of-equality | As, like: bí and gẹ́gẹ́ bí | grammar | B1 | comparatives-ju | cando.b1.grammar | bí and gẹ́gẹ́ bí (like, as) and bíi for comparison and examples
work-and-study-vocab | Work and study | vocabulary | B1 | - | cando.b1.vocabulary | Workplaces, school and university, exams and jobs
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.online | Phones, the internet, apps and social media; coined Yoruba words next to English ones
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, landlords, agents, rooms and utilities
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Forms, offices, IDs and banks
false-friends | False friends | vocabulary | B1 | - | cando.b1.vocabulary | English loans whose Yoruba meaning has shifted, keyed by the learner's language
large-numbers-yo | Large numbers and the traditional count | vocabulary | B1 | counting-forms-yo | cando.b1.vocabulary, cando.b1.mediation | Large numbers in news and money, and the traditional count by twenties with subtraction, recognised more than produced (verify current use)
religion-and-festival-vocab | Religion and festivals | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.reading | Christian, Muslim and traditional religious life and festivals, named evenly
tone-in-connected-speech | Tone in connected speech | pronunciation | B1 | contour-tones-yo | cando.b1.phonology, cando.b1.listening | How tones change in fast speech: downstep, high tones spreading, and tones carried over when vowels drop
regional-accent-recognition-yo | Hearing regional accents | pronunciation | B1 | standard-yoruba-awareness | cando.b1.listening | Recognising Lagos, Ìjẹ̀bú, Ẹ̀kìtì and Ọ̀ṣun-area speech in clear clips; recognition only
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction, cando.b1.listening | Hesitation words and fillers natives use
idioms | Idioms | phrasing | B1 | body-vocab | cando.b1.vocabulary, cando.b1.speaking | Frequent idioms, many built on body parts (inú, ọwọ́, ojú); attested sources only
sequencing-a-story | Sequencing a story | phrasing | B1 | time-clauses-yo | cando.b1.speaking, cando.b1.writing | Telling a story or a film's plot in order
expressing-opinion | Expressing an opinion | phrasing | B1 | reported-speech-pe | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with brief reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | clause-linkers-yo | cando.b1.speaking, cando.b1.writing | Because, so, that is why
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely, for example about a ride, a delivery or a landlord
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | ki-subjunctive-purpose, future-yoo-maa | cando.b1.speaking, cando.b1.writing | Hopes and plans, and the blessing formulas that often go with them
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Reacting and replying in comment threads, untoned as natives type
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-pe | cando.b1.mediation, cando.b1.reading | Summarising a short article or clip
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions-se-nje | cando.b1.interaction, cando.b1.mediation | Repeating back and checking you understood
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-pe | cando.b1.mediation | Relaying between an elder who speaks Yoruba and a relative who speaks English
formal-register | Formal register | register | B1 | respect-pronouns-e-won | cando.b1.writing, cando.b1.speaking | Formal speech and writing: respectful forms, fewer English words, fuller vocabulary
royal-and-chieftaincy-address | Kings, chiefs and titles | register | B1 | respect-pronouns-e-won | cando.b1.interaction, cando.b1.reading | Addressing and referring to obas and chiefs (Kábíyèsí), titles and the honorific wọ́n in news about them
code-switching-awareness-yo | When English mixing fits | register | B1 | yoruba-english-mixing | cando.b1.listening, cando.b1.interaction | Where mixing is normal (urban talk, social media) and where it is not (elders, ceremonies, news)
reading-untoned-text | Reading Yoruba written without tone marks | register | B1 | tone-marks-reading, informal-messages | cando.b1.reading, cando.b1.online | Most Yoruba online, in titles and on signs is written without tone marks or underdots; reading it from context, and knowing when a missing mark matters
```

### B2 (30 concepts)

```concepts
headline-news-style-yo | Headline and news style | grammar | B2 | impersonal-won-passive, gerund-reduplication | cando.b2.grammar, cando.b2.reading | News Yoruba: impersonal wọ́n, verbal nouns, quoted speech with a dash and the speaker's name, long noun phrases
counterfactual-iba | Would have: ìbá … ni | grammar | B2 | conditional-ti-ba | cando.b2.grammar | ìbá and bí … bá for unreal conditions and regrets (if I had known)
concessive-clauses-yo | Although, even if | grammar | B2 | conditional-ti-ba | cando.b2.grammar, cando.b2.speaking | bí ó tilẹ̀ jẹ́ pé (although) and other concessive patterns
predicate-cleft-yo | Focusing the verb itself | grammar | B2 | focus-fronting-ni-lo, gerund-reduplication | cando.b2.grammar | Focusing an action by fronting its verbal noun and keeping the verb in place (it was buying that I did)
topic-comment-yo | Topic first, comment after | grammar | B2 | focus-fronting-ni-lo | cando.b2.grammar, cando.b2.speaking | Putting a topic at the front with a resuming pronoun, common in argument and conversation
complex-verb-sequences | Long verb chains | grammar | B2 | serial-verbs-yo, split-verbs-yo | cando.b2.grammar | Serial and split verbs combined with aspect and modal markers in one clause
long-noun-phrases-yo | Long noun phrases and compounds | grammar | B2 | noun-derivation-prefixes, relative-clauses-ti | cando.b2.grammar, cando.b2.reading | Compounds and noun phrases with several modifiers and relative clauses, as in institutions' names and news
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news, reporting and media
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Government, states, elections, parties and courts
business-and-economy-vocab | Business and economy | vocabulary | B2 | - | cando.b2.vocabulary | Trade, prices, inflation and the economy
science-environment-vocab | Science and environment | vocabulary | B2 | - | cando.b2.vocabulary | Science, health and the environment, with coined and borrowed terms
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary | Film, music genres, theatre, festivals and crafts
word-building | Word building | vocabulary | B2 | noun-derivation-prefixes | cando.b2.vocabulary | Building and analysing words from prefixes, compounds and phrases
ideophones-yo | Ideophones | vocabulary | B2 | three-level-tones | cando.b2.vocabulary, cando.b2.listening | Sound-symbolic words for manner, speed, colour and texture, often repeated (quickly, very white); attested forms only
modern-coinages-yo | New words for new things | vocabulary | B2 | english-loans-yo | cando.b2.vocabulary, cando.b2.reading | Coined Yoruba terms used in news and education next to English loans, and which one people actually say
fast-speech-elision-yo | Fast speech | pronunciation | B2 | tone-in-connected-speech | cando.b2.phonology, cando.b2.listening | Following heavy elision and contraction in fast talk, comedy and radio
tone-and-intonation-yo | Intonation in a tone language | pronunciation | B2 | tone-in-connected-speech | cando.b2.phonology | How emphasis, questions and emotion are carried without breaking the word tones
argument-connectors | Argument connectors | phrasing | B2 | clause-linkers-yo | cando.b2.writing, cando.b2.speaking | Connectors for building an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-clauses-yo | cando.b2.speaking, cando.b2.writing | Conceding and opposing points
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | - | cando.b2.interaction, cando.b2.mediation | Inviting reactions and developing others' ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | - | cando.b2.speaking | Softening claims and expressing degrees of certainty
online-collaboration | Online collaboration | phrasing | B2 | - | cando.b2.online | Working with several people online, handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | respect-pronouns-e-won | cando.b2.interaction | Disagreeing politely, especially with someone older
reformulating | Reformulating | phrasing | B2 | - | cando.b2.interaction | Saying it another way when not understood
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | reported-speech-pe | cando.b2.mediation | Passing on detailed information and arguments
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Structuring an essay or a spoken case
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | - | cando.b2.vocabulary | Fixed verb plus noun pairs, many of them idiomatic
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Reports, letters and announcements
news-register-yo | The register of news | register | B2 | headline-news-style-yo | cando.b2.listening, cando.b2.reading | Broadcast and written news Yoruba (BBC Yorùbá, radio bulletins), fully tone-marked in the best outlets
religious-register-recognition | Religious registers | register | B2 | religion-and-festival-vocab | cando.b2.listening | Recognising the registers of sermons, Islamic preaching and traditional worship, treated with equal respect; recognition only
```

### C1 (24 concepts)

```concepts
reference-tracking-long-text-yo | Keeping track of who is who | grammar | C1 | logophoric-oun, relative-clauses-ti | cando.c1.grammar, cando.c1.reading | Keeping reference clear over long stretches with òun, náà, relatives and repeated nouns
literary-word-order-yo | Literary and oratorical style | grammar | C1 | topic-comment-yo | cando.c1.grammar, cando.c1.writing | Fronting, parallelism and repetition in literary prose, speeches and song
proverb-structure-yo | How proverbs are built | grammar | C1 | topic-comment-yo, conditional-ti-ba | cando.c1.grammar, cando.c1.listening | The compact two-part structures of proverbs and how speakers quote only the first half
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary | Academic and specialised Yoruba vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Proverbs (òwe) as used in speech, film and news; attested sources only
synonym-precision | Choosing between near-synonyms | vocabulary | C1 | modern-coinages-yo | cando.c1.vocabulary | Yoruba, coined and English-origin near-synonyms by register and meaning
oriki-and-praise-poetry | Oríkì: praise names and poetry | vocabulary | C1 | yoruba-names-and-meanings | cando.c1.vocabulary, cando.c1.reading | Praise names and praise poetry for people, families and towns; what they mean and when they are used
youth-slang-yo | Youth and street slang | vocabulary | C1 | code-switching-awareness-yo | cando.c1.vocabulary, cando.c1.listening | Current slang in music, comedy and social media, including mixed Yoruba, Pidgin and English; recognition only
expressive-intonation | Expressive intonation | pronunciation | C1 | tone-and-intonation-yo | cando.c1.phonology | Intonation and expressive lengthening for surprise, irony and emphasis
fast-colloquial-speech-yo | Fast colloquial speech | pronunciation | C1 | fast-speech-elision-yo | cando.c1.listening, cando.c1.phonology | Following fast overlapping talk in comedy, talk shows and films
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and countering at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining proverbs, oríkì, festivals and history to outsiders and diaspora relatives
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction | Fluent use of idioms and fixed expressions
irony-and-understatement | Irony and understatement | phrasing | C1 | hedging-and-nuance | cando.c1.listening | Recognising and using irony and indirect criticism
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Folktale (àlọ́) and anecdote conventions
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining long sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | tone-minimal-pairs-listening | cando.c1.listening, cando.c1.speaking | Puns that turn on tone, and the humour of skits and comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking long written text
register-switching | Register switching | register | C1 | formal-register, code-switching-awareness-yo | cando.c1.interaction, cando.c1.online | Moving between formal, everyday and mixed Yoruba as the situation changes
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online | Adapting tone to online audiences and platforms
strong-language-awareness | Strong language | register | C1 | youth-slang-yo | cando.c1.vocabulary | Recognising insults, curses and taboo words and how strong they are; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | news-register-yo | cando.c1.reading, cando.c1.writing | The registers of the novel, the play, the editorial and broadcast news
indirectness-and-elder-speech | Speaking indirectly, as elders do | register | C1 | proverbs-and-references, respect-pronouns-e-won | cando.c1.interaction, cando.c1.mediation | Indirect criticism and advice through proverbs and hints, and how a younger speaker responds
```

### C2 (17 concepts)

```concepts
ifa-and-classical-verse-recognition | Ifá verses and classical poetry | grammar | C2 | literary-word-order-yo, oriki-and-praise-poetry | cando.c2.grammar, cando.c2.reading | How Ifá divination verse, ewì and chanted poetry work: archaic forms, parallelism and tone play; recognition and analysis only
dialect-grammar-recognition-yo | Regional grammar and Benin Yoruba | grammar | C2 | regional-accent-recognition-yo | cando.c2.grammar, cando.c2.listening | Recognising regional grammar and words (Ìjẹ̀bú, Ẹ̀kìtì, Ọ̀yọ́) and Yoruba of Benin and its spelling (ɛ, ɔ, sh, kp); recognition only
fine-aspect-choice-yo | Fine choices of aspect and focus | grammar | C2 | aspect-combinations-yo, predicate-cleft-yo | cando.c2.grammar | Choosing among aspect markers and focus structures to convey exact stance and emphasis
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotation and social meaning of near-synonyms and loans
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Literary, archaic and deep Yoruba vocabulary
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using tone, pitch range and timing so finer points of meaning are clear
regional-accents | Regional accents | pronunciation | C2 | regional-accent-recognition-yo | cando.c2.listening, cando.c2.phonology | Following any regional accent and Benin Yoruba; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.interaction, cando.c2.listening | Allusions to proverbs, oríkì and songs, and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register and irony
fine-modification | Fine modification | phrasing | C2 | synonym-precision | cando.c2.speaking | Precise degree and qualification
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Conventions of reviews, reports, speeches and verse forms
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and calming misunderstandings online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty smoothly
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching | cando.c2.interaction, cando.c2.writing | What regional speech, English mixing and deep Yoruba say about a speaker, at home and in the diaspora
institutional-and-diplomatic-register | Institutional register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Legislative, legal, palace and diplomatic Yoruba
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation | Mediating between Yoruba communities in Nigeria, Benin and the diaspora, generations, and the learner's own
```
