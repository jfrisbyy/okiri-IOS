# Lingala pilot: concept map draft, own ASR model, data and pilot plan

**Status:** preparation for owner review, 7 December 2026; revised the same day for three
owner decisions. Nothing here changes code. It turns the Lingala verdict in
`language-expansion.md` (§0, §3.9, §3.10) into a plan that can start now.

**It follows these owner decisions** (`redesign-pass3-notes.md`, "Decided (8 December 2026)"):
- **Lingala is an in-scope Latin-script target.** Learners' own languages at launch are six:
  English, Spanish, Mandarin (Simplified), Hindi, Brazilian Portuguese and **French**. French
  → Lingala is a first-class pair, and an important one (§7.3).
- **Every capability must work for Lingala,** routed to the best provider or to Okiri's own
  model.
- **No human engineering team.** Claude builds everything. **No paid human review panels.**
  Translations and generated text are made by AI without paid review.
- **Build on Meta's MMS now, while Okiri is pre-commercial:** MMS-1b-all with its Lingala
  adapter for recognition, and MMS-TTS for voice, fine-tuned and improved for Okiri's own use.
  - MMS is CC-BY-NC 4.0. Any paid or public release needs a licence from Meta or a swap to a
    model trained on a commercially usable base (XLS-R or Whisper).
  - The lasting asset is Okiri's own collected audio, captions and corrections.
  - Recognition runs in a separate Python speech worker: batch for captions, chunked for
    live use.

**How to read it.**

| Section | What it holds |
|---|---|
| §1 | Summary |
| §2 | Draft A1–B1 concept map (structured like `curriculum-map.md`) |
| §3 | Data: speech, text, TTS, content |
| §4 | **The centrepiece:** Okiri's own Lingala ASR. MMS adapter fine-tuning first; the commercial swap to XLS-R or Whisper documented |
| §5 | **A native Lingala text model:** native text online, how to ground or train generation on it, how to measure quality with no paid panel, and the honest limits on the way to C1/C2 |
| §6 | Pilot plan with no paid panel: steps, owners, optional volunteers, gates, timeline, budget, risks |
| §7 | Can a learner go from zero to fluency in Lingala with Okiri? |
| §8 | What the app needs for Lingala that it does not need for French, including ASR routing |
| §9 | Sources |

**Evidence tags,** as in `language-expansion.md`:
- **[V]** verified on 7 December 2026 against a primary source (a dataset card or its files,
  a model card or API, a vendor or publisher page, a paper, or the APiCS database);
- **[M]** measured or read directly in this study;
- **[I]** inferred: my judgement or an estimate, to be checked.

> **The concept map in §2 has not been validated by a Lingala speaker or linguist, and with no
> paid panel it may never be.** I am not a Lingala speaker. Each grammar claim is tied to a
> source in its row, or marked as my judgement. Rows marked **(verify)** are the least
> certain. §2.9 says how to check it without paid reviewers, and what risk remains.

---

## 1. Summary

**Concept map.** 108 draft concepts: 42 at A1, 35 at A2, 31 at B1.
- It uses the existing `Concept` schema and the five `GapCategory` values unchanged.
- It describes **Kinshasa Lingala**, the variety the reference grammar (Meeuwis 2020) and the
  APiCS dataset cover. The formal register of news, church and print enters at B1 as
  recognition.

**Own ASR model: the centrepiece (§4).**

1. **Primary (pre-commercial):** continue training MMS-1b-all's **existing Lingala adapter**,
   following Hugging Face's MMS adapter recipe.
   - **Data:**
     - WAXAL Lingala: 90.5 h of transcribed spontaneous speech, speaker-disjoint v2 splits,
       CC-BY-SA 4.0 [V];
     - FLEURS Lingala: 18.24 h train, 1.07 h dev, 2.58 h test; CC-BY 4.0 [V, computed from
       the split files];
     - Okiri's own clips, as they are collected.
   - **Trainable size:** about 2.3 million parameters, a 9 MB adapter file [V].
   - **Compute:** about 25–55 A100-hours, roughly **$30–120** at current rental prices [V
     prices, I hours].
   - **Starting points:**
     - zero-shot MMS gets **11.2% WER on FLEURS** read speech [M];
     - it gets **28.9% on WAXAL's spontaneous test set** (Diack et al. 2026) [V];
     - that paper's adapter *re-initialisation* made things worse (33.3%) [V]. This recipe
       continues training the existing adapter instead.
   - **Expected after fine-tuning** [I]: 20–28% on WAXAL, and **30–45% on real YouTube clips
     before any in-domain data.** The 20% caption gate needs Okiri's own corrected clips.
2. **Commercial swap, documented and ready (§4.7):**
   - **XLS-R 300M** (Apache-2.0 [V]): 18.8% WER at 100 h for Lingala in Nahabwe et al. 2025
     [V];
   - **Whisper large-v3** (Apache-2.0) or **large-v3-turbo** (MIT) [V]: 33.5% on WAXAL's test
     set [V];
   - trained on the same data. About **$50–150** of GPU.

**Evaluation without a paid panel (§4.5).**
- **Reference-free signals:** cross-model disagreement, calibrated confidence and LLM spot
  checks. These can show a model is bad. They cannot prove it is good.
- **An honest WER on real clips needs a native transcript.** The plan asks for a 30-minute
  gold set: about 3 hours of one volunteer's time, or about $50–120 paid once. It is the
  single most valuable human contribution in the pilot.

**TTS (§3.3).**
- **Meta publishes no MMS-TTS checkpoint for Lingala** [V]: `lin` is absent from the
  1,107-language list and the download returns 403.
- **Primary:** fine-tune an MMS-TTS (VITS) checkpoint on BibleTTS Lingala (71.6 h, one studio
  speaker, CC-BY-SA) [V]. Non-commercial, like the ASR.
- **Comparison:** ElevenLabs Eleven v4, which lists Lingala [V].

**Native text model (§5).** This is the owner's path towards C1/C2 Lingala that is grounded
in real native text, not only a general LLM.
- **Inventory.** Native Lingala text online is small and overlapping:
  - about 10–20 million distinct words of web text, all Common Crawl derived [I, from sizes
    verified in §5.1];
  - religious sites make up about a fifth of a web sample [M];
  - the only large spontaneous-speech text is WAXAL's 0.5 million words;
  - **Radio Okapi publishes two Lingala news journals a day as MP3** [V], a transcribable
    news-register source.
- **Ranked approaches:**
  1. **Retrieval-grounded generation:** native examples retrieved as style and usage
     references. Works now, about $0.
  2. **A native-trained scoring model** to rerank and filter generated text.
  3. **LoRA fine-tuning** of an open LLM on the native corpus: Qwen3-8B or 14B, or
     Mistral-Small-3.1-24B, all Apache-2.0 [V]; about $10–100 per run.
  4. **Continued training** as Okiri's own transcriptions grow. Every 1,000 hours of
     transcribed video adds roughly 7–8 million words of spoken Kinshasa Lingala [I].
- **Measurement without a panel:** perplexity, a native-vs-generated classifier, round-trip
  consistency, FLORES chrF++, attestation and agreement. These can catch unnatural text. **They
  cannot certify C1/C2 quality.** Only native judgement can.

**Pilot (§6).**
- **Timeline:** 12 weeks, built by Claude.
- **Cash:** about **$250–900 one-off plus $60–150 a month**, against $13,000–34,000 for
  the panel-based plan this replaces (`language-expansion.md` §3.9).
- **Native involvement:** optional and small.
- **The quality risk** of having no native review is stated in §6.6. Unreviewed Lingala is
  shipped labelled as beta.

**Zero to fluency (§7).**
- **Time:** FSI puts Swahili at about 900 class hours to professional working proficiency
  for English speakers [V]. Lingala is not on FSI's list. My estimate is 900–1,100 hours,
  given tone [I].
- **Realistic levels with Okiri:** A2 in the pilot; B1 after a year of data growth; B2 only
  with licensed broadcast content and much better captions and text. **Not fluency (C1+)
  from Okiri alone today.** The native text model and the transcription flywheel (§5) are
  what could move that ceiling.
- **French speakers start ahead:**
  - in WAXAL's spontaneous Lingala, about **44% of utterances contain at least one French
    word**, and about **3% of tokens** are French [M, rough];
  - talk shows likely carry more;
  - the grammar (noun classes, verb extensions, tone) is new to them too.

**Owner decisions this plan needs:**
1. **Variety.** Kinshasa Lingala taught, with the formal register as B1 recognition
   (recommended).
2. **Tone marks.** Not shown, as in everyday writing; tone taught through audio
   (recommended).
3. **A GPU rental account** (RunPod or similar) for Claude to use, with a spending cap.
4. **Buy the reference grammar.** Meeuwis 2020 (about €150), plus the French 2021 edition if
   affordable. It is the cheapest substitute for a linguist (§2.9).
5. **Ask for one or two volunteer native speakers** for the 30-minute gold set and a
   20-sentence rating, or approve about $100–300 for them (§6.3).
6. **Licence log.**
   - MMS routes are flagged non-commercial in config; a launch check blocks paid release
     (§8.4).
   - Processing YouTube clip audio at all (owner decision 6 in `language-expansion.md` §5)
     remains open.
   - So does whether MMS-generated labels may train the commercial model (§4.7).

---

## 2. Draft concept map, A1–B1

### 2.1 What this is, and what it is not

- **The same structure as the French map** (`curriculum-map.md` §7). For each level:
  - can-do statements paraphrased from the CEFR Companion Volume and adapted to Lingala
    settings;
  - the concepts by category;
  - a table of each concept with its proposed id, category, description, prerequisites and
    source.
- **It contains no Lingala content.** Morphemes and particles (*ko-*, *-el-*, *té*, *ya*)
  appear only as grammar labels, as the French taxonomy names *ne… pas*. All content is drafted by
  Claude, grounded in native examples (§5.2), and labelled beta until a native speaker has
  reviewed it (§2.9).
- **Ids.** Proposed ids are permanent once content uses them, as in `ConceptTaxonomy.swift`.
  - Where a concept has the same communicative target as a French concept, the French id is
    reused (`introducing-yourself`, `numbers-time`, `everyday-connectors`). This lets
    cross-language analytics compare like with like.
  - Grammar ids are Lingala-specific (`negation-te`, not `negation`).
  - Stores are keyed by language (`LanguageKeyed.swift`), so a shared id never mixes two
    languages' evidence. The FE-21 owner should confirm this.
- **Where it lives.** The map is a per-language bundle loaded by language code
  (`language-expansion.md` §4.4, "Curriculum data"). It does not go into the French
  `ConceptTaxonomy.swift` array. `capabilities.conceptMap` stays false for Lingala until A1
  has proving content.
- **Pronunciation concepts stay outside the level-up rule (D8),** as in French. Tone in
  particular cannot be scored from a transcript.

### 2.2 The variety question, and why it shapes the map

Lingala grew out of the pidginisation of Bobangi in the 1880s. Meeuwis describes two lines
of development [V, APiCS dataset 60 and the 2020 grammar's announcement]:
- **Missionaries engineered a "standard" Lingala** in the north-west in the early 20th
  century. It has a fuller concord system and uses *-ko-* for the present as well as the
  future.
- **Kinshasa Lingala** kept a reduced agreement system. Since the late colonial era it has
  been the most influential variety, and Meeuwis's grammar covers it [V, Kunzmann 2022].

What Okiri's feed (vlogs, theatre, talk radio, interviews) carries is mostly Kinshasa
Lingala. The one exception is **news broadcasts**, which "mostly" use another, more formal
variety [V, APiCS feature 315].

| Point | Kinshasa Lingala (taught) | Formal / north-western register (B1 recognition) | Source |
|---|---|---|---|
| Adjective agreement | No adjective agrees in noun class; some agree in number | Fuller class concord | APiCS F40, F328 [V] |
| Object marking | Only subject prefixes on the verb; objects are independent pronouns | Object prefixes in the formal register (verify) | APiCS F17 [V]; formal side (verify) |
| Preradical *-ko-* | Future only | Future and present | APiCS F328 [V] |
| Vowels | Coded with three heights; *ɛ* and *ɔ* not listed as phonemes | Seven vowels (adds *ɛ*, *ɔ*) | APiCS F121, F254, F259, F327 [V]; many courses teach seven [I] |
| French | Heavy insertion of French; more with higher social class | Less | Meeuwis 2020 ch. 10 (per Kunzmann 2022) [V]; APiCS F333–335 [V] |

**Recommendation** [I]: teach Kinshasa Lingala at A1–A2, and bring in the formal register at
B1 as a recognition concept (`formal-register`). The grader then accepts both forms of
anything that differs between them (§8.1).

### 2.3 Summary across levels

| | A1 | A2 | B1 |
|---|---|---|---|
| **In one line** | Gets through greetings, the market, a taxi, and talk about self and family, when the other person speaks slowly and helps | Handles routine tasks; talks about the past, habits and plans in simple sentences; starts to use verb extensions | Independent on familiar topics; tells stories, gives opinions, follows talk radio and theatre, and recognises the news register |
| **Concepts** | 42 | 35 | 31 |
| Grammar | 17 | 17 | 12 |
| Vocabulary | 12 | 8 | 6 |
| Pronunciation | 5 | 2 | 1 |
| Phrasing | 5 | 6 | 9 |
| Register | 3 | 2 | 3 |
| **Counted for level-up** (pronunciation excluded, D8) | 37 | 33 | 30 |
| **Receptive vocabulary target, cumulative lemmas** [I] | about 1,000 | about 2,000 | about 3,000 |
| **Feed media** | Learner-directed Lingala, children's songs and stories, slow vlogs with strong visuals | Cooking, vlogs, interviews, simple sketches | Talk radio, *théâtre congolais*, interviews, news (formal register) |

**The vocabulary targets are placeholders** [I]. They copy the French planning numbers
(`curriculum-map.md` §9) because no measured per-level Lingala figures exist that I found.
Two differences should change them once the pilot's frequency list exists:
- verb extensions derive many verbs from one root (§3.2 decides whether those count as
  separate lemmas);
- much of Kinshasa speech is French insertion, which is tracked as a separate list (§3.2).

### 2.4 A1: Breakthrough

**Can do at the end of A1** (CEFR Companion Volume paraphrased and adapted [I])

| Skill | Can do |
|---|---|
| Listening | Follows slow, clear Lingala with pauses about greetings, family, prices, times and directions, and catches French numbers and words inside Lingala speech |
| Reading | Understands very short messages and signs written in everyday (unmarked) spelling |
| Speaking | Says who they are, where they live and what they like, in short separate phrases |
| Writing | Writes a short greeting or message about self and family |
| Interaction | Greets people with the right respect forms, asks and answers simple questions, buys at a market and takes a taxi, with help |
| Online interaction | Posts a short greeting or reaction; fills in a simple form |
| Mediation | Passes on a price, time, name or place from a sign or another person |

**Concepts (42)**
- Grammar (17): `noun-classes-and-plurals`, `subject-markers`, `independent-pronouns`,
  `infinitive-ko`, `copula-to-be`, `having-and-there-is`, `present-perfect-i`,
  `progressive-be-ko`, `future-ko`, `negation-te`, `questions-lingala`, `connective-ya`,
  `demonstratives-lingala`, `adjectives-after-noun`, `preposition-na`,
  `no-articles-specific-reference`, `imperative-lingala`.
- Vocabulary (12): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`,
  `home-vocab`, `body-vocab`, `colors-vocab`, `market-money-vocab`,
  `places-transport-vocab`, `days-and-time-words`, `common-verbs`, `quality-words`.
- Pronunciation (5): `two-level-tones`, `lexical-tone-pairs`, `vowels-and-open-syllables`,
  `prenasalised-consonants`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-wants-needs`, `everyday-transactions`,
  `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `respectful-address`, `french-in-lingala-awareness`.

**Source keys** used in the tables (full entries in §9):
- **M20 ch. n:** Meeuwis 2020, chapter as summarised by Kunzmann 2022 [V for the topic; the
  content has not been read].
- **APiCS Fn:** APiCS Lingala dataset (Meeuwis), feature n [V].
- **B&M09:** Brisard & Meeuwis 2009.
- **M95:** Meeuwis 1995, the tenses.
- **M97:** Meeuwis 1997, imminence and volition.
- **Bok88:** Bokamba 1988.
- **M&B98:** Meeuwis & Blommaert 1998.
- **G&C88:** Guthrie & Carrington 1988.
- **FSI:** the FSI *Lingala Basic Course*, 1963.
- **CEFR:** a CEFR-derived communicative target, as in the French map.
- **[I]:** my judgement.

For sources not read in full ([V] for existence only), the row states what the source is
expected to cover. Validation means checking that.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `noun-classes-and-plurals` | grammar | Nouns belong to classes marked by a prefix, and a class pairs a singular prefix with a plural one (*mo-/ba-*, *mo-/mi-*, *li-/ma-*, *e-/bi-*, and others). The four plural prefixes are *ba-*, *mi-*, *ma-* and *bi-*. Class 9/10 nouns have no singular/plural distinction | — | M20 ch. 3; APiCS F22, F23, F25 |
| `subject-markers` | grammar | The subject prefix on every verb, by person and number. In the third person, human and non-human subjects take different prefixes | — | APiCS F13, F62; M20 ch. 6 |
| `independent-pronouns` | grammar | The free pronouns, for emphasis, after prepositions and as objects. The third person splits animate and inanimate. No polite "you": the plural is only rarely used to address one person politely | `subject-markers` | APiCS F13, F17, F18 |
| `infinitive-ko` | grammar | The infinitive (*ko-* + root + final *-a*): the dictionary form, and the form after "want to", "go to" and other verbs | — | APiCS F43 (examples); M20 ch. 6 |
| `copula-to-be` | grammar | The verb "to be" for identity, description and location, and the present-tense contexts where it can be left out | `subject-markers` | APiCS F73–76 |
| `having-and-there-is` | grammar | "Have" as "be with" (no separate verb for owning), and saying what exists with no dummy subject | `copula-to-be`, `preposition-na` | APiCS F64, F77, F78 |
| `present-perfect-i` | grammar | The high-tone *-í* form. With verbs of state it gives the present state ("I know", "I fear"). With action verbs it gives a past action whose result holds now. Taught as the central everyday form | `subject-markers` | B&M09; APiCS F48, F51 |
| `progressive-be-ko` | grammar | "Is doing": "be" + infinitive, and the contracted *-zo-* form heard in fast speech | `copula-to-be`, `infinitive-ko` | APiCS F43, F46, F47 |
| `future-ko` | grammar | The future with the prefix *-ko-* before the root: the only tense prefix before the root in Kinshasa Lingala | `subject-markers` | APiCS F43, F328 |
| `negation-te` | grammar | Negating with the particle *té* after the verb and its object. Tense marking stays the same in the negative | `present-perfect-i` | APiCS F50, F100, F101 |
| `questions-lingala` | grammar | Yes/no questions by intonation alone. Question words for who, what, where, when, how, how many and why, at the start of the sentence or in place | `subject-markers` | APiCS F12, F19, F103 |
| `connective-ya` | grammar | The connective *ya* for "of" phrases and possession, with the owned thing first. In Kinshasa it does not change for noun class (verify) | `noun-classes-and-plurals` | M20 ch. 5; APiCS F2, F37–39; "does not change" (verify) |
| `demonstratives-lingala` | grammar | "This" and "that" (a two-way contrast), usually after the noun and sometimes before it | `noun-classes-and-plurals` | APiCS F5, F32, F33 |
| `adjectives-after-noun` | grammar | Adjectives follow the noun. Some change for plural; none changes for noun class in Kinshasa Lingala. Many qualities are said with verbs or "of" phrases instead | `noun-classes-and-plurals` | APiCS F3, F40; "many qualities" [I] |
| `preposition-na` | grammar | The all-purpose preposition *na*: "with", "and" (joining nouns), "at/in/to" and "by" (the agent) | — | M20 ch. 5; APiCS F70, F71, F79–81 |
| `no-articles-specific-reference` | grammar | There are no articles. "One" and "other" after a noun mark "a certain" | `noun-classes-and-plurals` | APiCS F9, F10, F28 |
| `imperative-lingala` | grammar | Telling someone to do something: the bare imperative, the plural form, and softening it | `subject-markers` | APiCS F56; FSI |
| `everyday-vocab` | vocabulary | Core words for daily life, people and things | — | CEFR |
| `numbers-time` | vocabulary | Lingala numbers, which follow the noun, and the French numbers used in Kinshasa for prices, times, dates and phone numbers | — | APiCS F6, F35; French numbers [I] |
| `family-vocab` | vocabulary | Family and extended-kin terms, including those also used as respectful titles | — | CEFR; titles [I] |
| `food-drink-vocab` | vocabulary | Everyday Congolese foods, drinks and meals | — | CEFR |
| `home-vocab` | vocabulary | The house, the compound and everyday objects | — | CEFR |
| `body-vocab` | vocabulary | Body parts. One word covers both "hand" and "arm", and one covers both "finger" and "toe" | — | APiCS F112, F113 |
| `colors-vocab` | vocabulary | The basic colour terms and how other colours are named (often with French words or "the colour of …") | — | (verify); [I] |
| `market-money-vocab` | vocabulary | Market goods, prices, money and quantities | `numbers-time` | CEFR; [I] |
| `places-transport-vocab` | vocabulary | Places in town, getting about by taxi, bus and motorbike, and directions | — | CEFR; [I] |
| `days-and-time-words` | vocabulary | Days, parts of the day, and time words. One word means both "yesterday" and "tomorrow", and the verb's tense tells which (verify) | `numbers-time` | (verify); [I] |
| `common-verbs` | vocabulary | The most frequent verbs, learnt in their infinitive form | `infinitive-ko` | CEFR; frequency list (§3.2) |
| `quality-words` | vocabulary | The small set of true adjectives, and the frequent words used to describe people and things | `adjectives-after-noun` | APiCS F40; [I] |
| `two-level-tones` | pronunciation | Lingala has a high and a low tone, used for both lexical and grammatical distinctions. Falling and rising tones are combinations of the two. Everyday writing does not mark tone, so it is learnt by ear | — | APiCS F120; M20 ch. 2 |
| `lexical-tone-pairs` | pronunciation | Hearing and saying words that differ only in tone | `two-level-tones` | M20 ch. 2; (verify the pairs used) |
| `vowels-and-open-syllables` | pronunciation | The vowels, and syllables that are simple consonant–vowel units, with no final consonants and no clusters | — | APiCS F118, F119, F121, F327 |
| `prenasalised-consonants` | pronunciation | The *mb*, *nd*, *ng* and *nz* sounds at the start of a syllable | `vowels-and-open-syllables` | APiCS F129, F231–243 |
| `question-intonation` | pronunciation | The melody that turns a statement into a yes/no question, since there is no question particle | `questions-lingala`, `two-level-tones` | APiCS F103 |
| `introducing-yourself` | phrasing | Name, origin, where you live, family and the languages you speak | `subject-markers`, `copula-to-be`, `greetings-politeness` | CEFR (as French D3) |
| `likes-wants-needs` | phrasing | Saying what you like, want and need. One frequent verb covers "like", "love" and "want" (verify) | `infinitive-ko`, `present-perfect-i` | (verify); [I] |
| `everyday-transactions` | phrasing | Buying at the market or a shop, paying, and taking a taxi | `market-money-vocab`, `questions-lingala` | CEFR; [I] |
| `simple-online-posts` | phrasing | A short post, greeting or reaction in a group chat, and a simple form | `introducing-yourself` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a price, time, name or place | `numbers-time` | CEFR (as French D9) |
| `greetings-politeness` | register | Greetings, asking after someone's health and family, thanks and leave-taking | — | FSI; CEFR |
| `respectful-address` | register | With no polite pronoun, respect comes from kinship titles and terms for elders and strangers, and from how one greets and asks | `greetings-politeness`, `family-vocab` | APiCS F18 (no pronoun); titles [I] |
| `french-in-lingala-awareness` | register | Recognising that French words, numbers and phrases inside Lingala speech are normal in Kinshasa, and that their share varies with the speaker and setting | — | M20 ch. 10; APiCS F333–335; Bok88; M&B98 |

### 2.5 A2: Waystage

| Skill | Can do |
|---|---|
| Listening | Understands short, clear talk about family, daily routine, shopping, health and work, with French insertions; follows a slow cooking or vlog clip |
| Reading | Short messages, adverts and notices in everyday spelling, including texting conventions |
| Speaking | Describes routine, past events and habits; makes simple comparisons |
| Writing | Short messages and notes joined with simple connectors |
| Interaction | Bargains, makes and answers invitations, apologises and asks for help; uses mobile money and simple online services |
| Online interaction | Chats about feelings and plans; orders and pays online |
| Mediation | Passes on the main point of a short message or announcement, including from French into Lingala for a listener |

**Concepts (35)**
- Grammar (17): `past-aki`, `habitual-aka`, `past-progressive`, `subjunctive-hortative`,
  `prohibitive`, `objects-after-the-verb`, `supplementary-ba-plural`,
  `relative-clauses-lingala`, `comparison-surpass`, `ability-and-obligation`,
  `reflexive-mi`, `applicative-el`, `causative-is`, `reciprocal-an`,
  `indefinites-and-negation`, `ordinals-and-dates`, `french-nouns-in-lingala`.
- Vocabulary (8): `health-vocab`, `daily-routine-vocab`, `travel-directions-vocab`,
  `describing-people`, `feelings-vocab`, `leisure-music-sport-vocab`, `jobs-vocab`,
  `weather-nature-vocab`.
- Pronunciation (2): `grammatical-tone`, `french-sounds-in-loanwords`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`,
  `bargaining`, `mobile-money-and-online-transactions`, `relaying-the-main-point`,
  `group-task-language`.
- Register (2): `polite-requests`, `informal-messages`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `past-aki` | grammar | The past form (*-ákí*) for completed events, contrasted with the *-í* form whose result still holds. Root extensions sit between the root and the past marker | `present-perfect-i` | M95; B&M09; APiCS F45; exact semantics (verify) |
| `habitual-aka` | grammar | The habitual *-aka*: repeated, discontinuous habits and states, as against the continuous present of *-í*. A time-limited habit can also use the progressive | `present-perfect-i`, `progressive-be-ko` | APiCS F47, F48; other uses of *-aka* (verify) |
| `past-progressive` | grammar | "Was doing": "be" in the past + infinitive | `past-aki`, `progressive-be-ko` | APiCS F46 (periphrasis); past form (verify) |
| `subjunctive-hortative` | grammar | The form for "let's", "so that", wishes and soft commands. It is distinguished from other forms partly by tone on the subject prefix, so it is taught with audio | `imperative-lingala`, `two-level-tones` | APiCS F28 (examples gloss a subjunctive); tone detail (verify) |
| `prohibitive` | grammar | "Don't …": a special imperative construction with the normal negator | `imperative-lingala`, `negation-te` | APiCS F56 |
| `objects-after-the-verb` | grammar | Objects as nouns or independent pronouns after the verb, and both orders of recipient and thing in "give" sentences | `independent-pronouns` | APiCS F17, F57, F60, F61 |
| `supplementary-ba-plural` | grammar | Adding *ba-* to a noun (class 9/10 nouns and French loans included) for a specific or definite plural, as against the regular plural for "any" | `noun-classes-and-plurals`, `no-articles-specific-reference` | APiCS F22, F28 |
| `relative-clauses-lingala` | grammar | Relative clauses after the noun, with a relative particle or none, and a gap or a resumptive pronoun | `demonstratives-lingala` | M20 ch. 5; APiCS F7, F92–94 |
| `comparison-surpass` | grammar | Comparing with a verb meaning "surpass"; the adjective itself does not change | `adjectives-after-noun` | M20 ch. 7; APiCS F41, F42 |
| `ability-and-obligation` | grammar | "Can" (two verbs: ability from circumstances versus know-how) and "must / have to" | `infinitive-ko` | APiCS F55; "must" (verify) |
| `reflexive-mi` | grammar | The reflexive prefix *-mí-* before the root ("oneself") | `subject-markers` | APiCS F87, F90 |
| `applicative-el` | grammar | The applicative extension *-el-*: doing something for, to or at someone, or for a purpose (rarely with an instrument) | `infinitive-ko`, `objects-after-the-verb` | M20 ch. 6; APiCS F69, F91 |
| `causative-is` | grammar | The causative extension *-is-*: making or letting someone do something | `infinitive-ko` | M20 ch. 6; APiCS F90 (example) |
| `reciprocal-an` | grammar | The *-an-* extension for "each other" | `infinitive-ko` | M20 ch. 6 ("neuter/reciprocal"); APiCS F89 |
| `indefinites-and-negation` | grammar | "Someone", "something" and "anything" built on generic nouns; "nobody", "nothing", "never", "not yet" and "no longer" with *té* | `negation-te` | APiCS F21, F102; "not yet / no longer" (verify) |
| `ordinals-and-dates` | grammar | Ordinals made as the connective + a cardinal ("first" is special), and dates | `connective-ya`, `numbers-time` | APiCS F35 |
| `french-nouns-in-lingala` | grammar | French nouns inside Lingala: the *ba-* plural, how they take Lingala modifiers, and how they are pronounced | `supplementary-ba-plural`, `french-in-lingala-awareness` | M20 ch. 10 (plurals of French nouns); Bok88 |
| `health-vocab` | vocabulary | Illness, the doctor, the pharmacy | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine and household tasks | `common-verbs` | CEFR |
| `travel-directions-vocab` | vocabulary | Travel in and out of town, directions and landmarks | `places-transport-vocab` | CEFR |
| `describing-people` | vocabulary | Appearance and character | `quality-words` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states, many of them verbs of state in the *-í* form | `present-perfect-i` | CEFR; [I] |
| `leisure-music-sport-vocab` | vocabulary | Music, dance, football and going out | — | CEFR; [I] |
| `jobs-vocab` | vocabulary | Jobs and work places (many are French words) | — | CEFR; [I] |
| `weather-nature-vocab` | vocabulary | Weather, seasons (rainy and dry), the river and animals. Rain "falls" | — | APiCS F65; CEFR |
| `grammatical-tone` | pronunciation | Hearing tense and mood differences carried by tone (for example the subjunctive), and keeping them apart in speech | `two-level-tones`, `subjunctive-hortative` | APiCS F120; M20 ch. 2; examples (verify) |
| `french-sounds-in-loanwords` | pronunciation | Sounds that occur only in loanwords (the trilled or French *r*, *sh*, *zh*), and the social meaning of more French-like pronunciation | `vowels-and-open-syllables` | APiCS F183, F195, F196, F333 |
| `everyday-connectors` | phrasing | "And", "but", "because", "so", "then" and "when" | `negation-te` | M20 ch. 8; CEFR |
| `invitations-and-arrangements` | phrasing | Suggesting, accepting, declining, fixing a time and place | `subjunctive-hortative`, `future-ko` | CEFR |
| `bargaining` | phrasing | Haggling at the market: offers, counter-offers, closing the deal politely | `everyday-transactions`, `comparison-surpass` | [I] |
| `mobile-money-and-online-transactions` | phrasing | Paying, transferring and ordering by phone or online | `everyday-transactions` | CEFR (as French D9); [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short text or announcement, including one heard in French | `relaying-simple-information`, `everyday-connectors` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a shared task | `invitations-and-arrangements` | CEFR (as French D9) |
| `polite-requests` | register | Softening a request with the subjunctive, titles and courtesy phrases | `subjunctive-hortative`, `respectful-address` | [I] |
| `informal-messages` | register | Texting conventions: spelling variation, abbreviations, French mixed in | `simple-online-posts` | M20 ch. 2 (orthographic variation); [I] |

### 2.6 B1: Threshold

| Skill | Can do |
|---|---|
| Listening | Main points of talk radio, interviews and *théâtre congolais* on familiar topics; the gist of news in the formal register |
| Reading | Straightforward factual texts and personal messages; recognises the formal spelling and concord of church and news writing |
| Speaking | Tells a story, explains a problem, gives reasons for an opinion |
| Writing | Simple connected text about experiences and plans |
| Interaction | Joins unprepared conversations on familiar topics; complains and asks for a fix; checks understanding |
| Online interaction | Comments and replies in some detail; asks for clarification in a thread |
| Mediation | Summarises a short text; acts as an informal go-between, Lingala ↔ French or the learner's own language |

**Concepts (31)**
- Grammar (12): `passive-am`, `agentless-neuter`, `impersonal-they`, `reversive-ol`,
  `combined-extensions`, `focus-nde-and-verb-doubling`, `if-clauses`,
  `that-clauses-and-reported-speech`, `time-and-purpose-clauses`,
  `imminence-and-volition`, `noun-derivation-and-class-shifts`, `french-verbs-in-lingala`.
- Vocabulary (6): `work-and-study-vocab`, `technology-phone-vocab`,
  `news-and-public-life-vocab`, `music-and-lyrics-vocab`, `church-and-religion-vocab`,
  `housing-and-admin-vocab`.
- Pronunciation (1): `tone-in-connected-speech`.
- Phrasing (9): `expressing-opinion`, `sequencing-a-story`, `cause-and-consequence`,
  `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`,
  `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-lingala`, `code-switching-norms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `passive-am` | grammar | The passive extension *-am-*, with the agent introduced by *na* | `applicative-el`, `preposition-na` | M20 ch. 6 (passive with *-am-*); APiCS F90 |
| `agentless-neuter` | grammar | The "neuter" (stative) use of *-an-*: the subject undergoes the action and no agent can be named | `passive-am`, `reciprocal-an` | APiCS F90; M20 ch. 6 |
| `impersonal-they` | grammar | The "non-promotional passive": the active verb with the third-person plural "they" (people in general), with the agent introduced by *na* | `passive-am` | APiCS F90; M20 ch. 6 |
| `reversive-ol` | grammar | The reversive extension *-ol-*: undoing an action (untie, uncover). Which verbs have it is lexical | `causative-is` | Common Bantu extension [I]; M20 ch. 6 lists extensions beyond those named in the review (verify that it covers *-ol-*); G&C88 (verify) |
| `combined-extensions` | grammar | Stacking extensions (for example causative + applicative, or reflexive + causative, which can carry a passive sense) and their order | `applicative-el`, `causative-is`, `reflexive-mi` | M20 ch. 6 ("single or combined root extensions"); APiCS F90 |
| `focus-nde-and-verb-doubling` | grammar | Putting a noun phrase in focus by fronting it with the particle *ndé*, and focus by verb doubling | `relative-clauses-lingala` | M20 ch. 9; APiCS F104, F105 |
| `if-clauses` | grammar | Real and hypothetical conditions | `future-ko`, `past-aki` | M20 ch. 8; forms (verify) |
| `that-clauses-and-reported-speech` | grammar | Reporting what someone said, thought or knows, with or without a complementiser | `everyday-connectors` | M20 ch. 8; APiCS F95–98 |
| `time-and-purpose-clauses` | grammar | "When", "before", "after", "until"; "so that" with the subjunctive | `subjunctive-hortative`, `everyday-connectors` | M20 ch. 8; APiCS F28 (purpose example) |
| `imminence-and-volition` | grammar | "About to", "nearly" and "on the point of", and how they relate to wanting | `future-ko`, `likes-wants-needs` | M97 |
| `noun-derivation-and-class-shifts` | grammar | Making nouns from verbs with class prefixes (agent, abstract, instrument), and the meaning shifts when a noun moves class | `noun-classes-and-plurals`, `applicative-el` | M20 ch. 3 (noun derivation, semantic shifts) |
| `french-verbs-in-lingala` | grammar | French verbs inside Lingala verb frames: which tense and aspect forms carry them, and how | `french-nouns-in-lingala`, `past-aki` | M20 ch. 10 (code-switching in verbs, by TAM form); Bok88 |
| `work-and-study-vocab` | vocabulary | Work, school and university | `jobs-vocab` | CEFR |
| `technology-phone-vocab` | vocabulary | Phones, the internet and social media (much of it French) | — | CEFR; [I] |
| `news-and-public-life-vocab` | vocabulary | Politics, society and events, as in news broadcasts | `formal-register` | CEFR; APiCS F315 |
| `music-and-lyrics-vocab` | vocabulary | The vocabulary and figurative language of rumba and gospel lyrics | `leisure-music-sport-vocab` | [I] |
| `church-and-religion-vocab` | vocabulary | Church vocabulary, for recognition: much public and broadcast Lingala is religious | — | [I]; feed sample in `language-expansion.md` §3.5 |
| `housing-and-admin-vocab` | vocabulary | Renting, services, offices and simple forms | `home-vocab` | CEFR |
| `tone-in-connected-speech` | pronunciation | How tones spread and stay stable across words in fast speech | `grammatical-tone` | M20 ch. 2 (tone spreading and stability) |
| `expressing-opinion` | phrasing | Giving and asking for opinions, agreeing and disagreeing | `that-clauses-and-reported-speech` | CEFR |
| `sequencing-a-story` | phrasing | Telling events in order, with time links | `past-aki`, `time-and-purpose-clauses` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results beyond the basic connectors | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining what is wrong and asking for it to be put right | `polite-requests`, `past-aki` | CEFR |
| `hopes-plans-ambitions` | phrasing | Wishes, intentions and plans | `future-ko`, `if-clauses` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and replying in some detail | `expressing-opinion`, `informal-messages` | CEFR (as French D9) |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear text on a familiar subject | `relaying-the-main-point`, `that-clauses-and-reported-speech` | CEFR (as French D9) |
| `checking-understanding` | phrasing | Repeating back, asking for clarification, confirming | `questions-lingala`, `group-task-language` | CEFR (as French D9) |
| `informal-go-between` | phrasing | Passing on, in Lingala, what someone said in French or another language, for a listener who could not follow it | `that-clauses-and-reported-speech` | CEFR (as French D9); a common Kinshasa situation [I] |
| `formal-register` | register | Recognising the formal register of news, church and print: fuller noun-class concord, object prefixes, *-ko-* for the present, and formal word choices | `noun-classes-and-plurals`, `objects-after-the-verb`, `future-ko` | APiCS F315, F328; object prefixes (verify) |
| `spoken-vs-written-lingala` | register | How the written language varies: spelling variants, no tone marks, contractions written or not | `informal-messages` | M20 ch. 2 (orthography); `language-expansion.md` §3.1 [M] |
| `code-switching-norms` | register | When mixing French in is natural, when it is marked, and how it signals social position and closeness | `french-verbs-in-lingala` | M&B98; APiCS F333–335; Meeuwis & Blommaert 1994 |

### 2.7 Beyond B1 (not drafted)

B2–C2 are out of the pilot's scope. Candidates for later, all [I]:
- proverbs and figurative speech;
- Kinshasa youth slang;
- the full formal-register concord system as a productive skill;
- Brazzaville and north-western varieties as recognition;
- the language of rumba and *libanga* (shout-outs in songs);
- the register of political speeches.

### 2.8 Proving content per concept

The French template (`curriculum-map.md` §8) applies unchanged, with five additions:
- **Tone items are audio-only.** No typed recall item may hinge on tone, because the
  learner types without tone marks. Tone-only contrasts are proved by listening choices (two
  recordings, pick one), not typed answers.
- **Every grammar concept needs morpheme-level scene matchers** (§8.2), not only target
  forms taken from items.
- **French-insertion concepts** (`french-nouns-in-lingala`, `french-verbs-in-lingala`) need
  items in which the French part is fixed and the Lingala frame is what is tested.
- **Formal-register items are recognition only** at B1 (multiple choice and listening),
  never typed production.
- **Provenance and labels.** Each concept's teaching card cites the grammar section it rests
  on. Items record the native examples they were grounded on, and carry a "reviewed by"
  field that stays empty until a native speaker reviews them. Unreviewed items are shared
  across learners only with the beta label. This departs from `language-expansion.md` §2.3,
  following the owner's decision that there is no paid review.

Rough volume [I]: A1–A2 with 77 concepts at 12 items each comes to about **920 items**, close
to French A1–A2's 936 (`language-expansion.md` §3.9). Add about 230 probes, 77 teaching cards
and about 460 feed proving pieces (2 recall checks, 3 Say-it lines and 1 scene each).

### 2.9 Checking this map without a paid linguist

With no paid linguist or panel, validation has to come from sources and data. In order of
value:

1. **Read Meeuwis 2020 against every row** (or the 2021 French edition), starting with the
   rows marked (verify).
   - The owner buys the book (about €150). Claude reads it if it is supplied as a PDF or as
     page photos.
   - This is the single cheapest substitute for a linguist. It covers Kinshasa Lingala
     specifically, and its eleven chapters line up with the map's grammar rows (§9).
2. **Cross-check with public material:**
   - **the APiCS Lingala dataset** (CC BY 4.0, already used);
   - **the FSI *Lingala Basic Course*** (1963, US government work, likely public domain [I]).
     Its 24 units are human-written Lingala and give an order of presentation to compare
     with. Its register is older and more formal than today's Kinshasa;
   - **Bokamba & Bokamba 2004**, *Tósolola na Lingála*, which has a functional-notional
     syllabus (a used copy).
3. **Check against data:**
   - **every concept's forms must occur in real speech.** The segmenter (§8.2) runs over the
     WAXAL transcripts (495,000 words) and Okiri's captions. A concept whose markers never
     occur at its level is moved or dropped. This catches mistakes about Kinshasa usage that
     books written for other registers would not;
   - **each vocabulary concept's domain is checked against the top 2,000 lemmas** of the
     frequency list (§3.2).
4. **Optional volunteer check:** one native speaker spends about an hour sorting the concept
   names by "when would a beginner need this?" (§6.3).

**Risk without a linguist.** Wrong teaching is the main risk. A rule stated wrongly in a
teaching card is learnt by every learner who reaches it; a bad caption only misleads in one
clip. Two things reduce that risk:
- teaching cards cite the grammar section they come from;
- every card is labelled "beta, not reviewed by a Lingala teacher" until someone has
  reviewed it.

---

## 3. Data plan

### 3.1 Speech data for ASR

| Dataset | Lingala hours | Speech | Licence | Commercial use | Role |
|---|---|---|---|---|---|
| **FLEURS** `ln_cd` | **18.24 train, 1.07 dev, 2.58 test** (3,350 / 209 / 478 utterances; 1,506 distinct train sentences) [V, summed from the `num_samples` column of the split files] | Read FLORES sentences, 2–3 speakers per sentence | **CC-BY 4.0** [V, Hugging Face API] | Yes, with attribution | Training (both tracks); FLEURS-40 and the full test set as the read-speech benchmark. **MMS was trained on FLEURS train** [V, `language-expansion.md`], so FLEURS scores flatter MMS |
| **WAXAL** `lin_asr` (Google and partners, 2026) | **Labelled: 72.3 train, 9.1 validation, 9.1 test** (v2 speaker-disjoint split; 495,205 words) [V, `split_comparison.csv`]. The paper gives 101.5 h transcribed, 205 speakers [V]. **Unlabelled: 70,843 utterances,** about 350 h at the labelled mean of 18 s [V count, I hours] | Image-prompted **spontaneous** speech in natural settings, 16 kHz; French insertions occur (§7.3) [M] | **CC-BY-SA 4.0** (Digital Umuganda / AfriVoice) [V, per-provider table on the card] | Yes, with attribution and share-alike | **The main training set.** Use the **v2 split map**: in v1, 98.6% of the evaluation speakers are also in train [V]. Unlabelled audio for self-training (§4.4) |
| **BibleTTS** Lingala (from Biblica's open.bible) | 71.6 aligned, 151.7 unaligned; 15,117 verses [V] | One speaker, studio, 48 kHz / 24-bit; Bible register | CC-BY-SA 4.0 [V] | Yes, with share-alike | **TTS** (§3.3). Not ASR training: one voice, the wrong register |
| **Radio Okapi "Journal lingala"** | Two bulletins a day (morning and evening), published as MP3 on radiookapi.net; the list page shows episode numbers in the 380s–410s [V]. Archive depth not checked; if it is complete, roughly 130–200 h [I] | Broadcast news, formal register, read and interviewed | Not stated on the page read; Radio Okapi / MONUSCO copyright assumed [I] | Ask before any commercial use | **Untranscribed in-domain audio** for self-training and for the news-register text corpus (§5.1), pre-commercial only. Ask Radio Okapi for permission before any commercial use |
| **Okiri clip pool** (YouTube) | Grows with the pool: a few thousand videos exist [I, `language-expansion.md` §3.5] | The feed's own audio | Transcripts stored server-side as the owner checked; downloading audio for training remains an open question (owner decision 6) | Pre-commercial only, pending decision 6 | Self-training data and the durable asset (§4.4) |
| **Common Voice** | 0 h [V, `language-expansion.md`] | — | CC0 | — | None |
| Community re-packs on Hugging Face (`*/Lingala_100hrs` and similar) | — | Probably re-packed WAXAL or FLEURS [I] | None declared [V] | Unknown | Do not use; take the originals |

**Total transcribed and usable now:** about 110 hours (FLEURS 21.9 + WAXAL 90.5), plus several
hundred untranscribed hours (WAXAL, Radio Okapi, the clip pool).

**Licence posture** (owner decision, 8 December 2026):
- **MMS** (CC-BY-NC) is used while pre-commercial.
- **Training data is chosen so that the commercial swap can reuse it.**
  - FLEURS (CC-BY) and WAXAL (CC-BY-SA) are both commercially usable.
  - WAXAL's share-alike may extend to trained weights. The conservative answer is to publish
    a WAXAL-trained commercial model's weights under CC-BY-SA, if the owner accepts that
    (§4.7).
  - Radio Okapi audio and YouTube audio are pre-commercial only until permission is settled.

### 3.1.1 The real-clip gold set (the one human task worth asking for)

**What.** 30 minutes of real feed clips transcribed by a native speaker, from scratch. It is
used **only for evaluation** and never trained on.
- **Clips:** 30 clips of about 60 s from at least 15 channels **not used for training**.
- **Genre mix:** vlogs and interviews 10; talk and call-in radio 6; theatre and sketches 6;
  news 4; cooking and children's content 4. No music.

**Who.** One volunteer the owner finds (§6.3), or one paid transcriber for about 3 hours
(about $50–120).

**Conventions** (Claude writes a one-page guide):
- everyday spelling, no tone marks;
- French words in normal French spelling, wrapped in `<fr>…</fr>`;
- numbers written as words, in the language spoken;
- `[?]` for anything unclear;
- no ASR pre-fill, which would bias the test towards that system.

**Reference error reduction.** After the first scoring, the transcriber relistens only to the
segments where the reference and both models disagree, and fixes their own slips. A single
transcriber's reference has errors too: a few points of WER [I]. Without this pass the
measured WER is inflated.

**Statistical honesty.**
- 30 minutes is about 3,500–4,500 words [I]. A bootstrap over clips gives roughly ±3–5 WER
  points [I].
- That is enough to tell 20% from 30%. It is not enough to rank two models that are 2 points
  apart.

### 3.2 A Lingala frequency list from corpora

| Corpus | Lingala size | Register | Licence | Commercial use | Use |
|---|---|---|---|---|---|
| **Okiri corrected captions** | Grows with the pool; about 300 clips by Gate 3 | Spoken, the feed's own | Okiri's transcripts; storage allowed per the owner's check | Server-side | **Primary spoken source** |
| **WAXAL `lin_asr` transcripts** | 495,205 words labelled (v2) [V] | Spontaneous description, with French insertions | CC-BY-SA 4.0 [V] | Yes; keep ranks server-only (below) | **Second spoken source**: the largest open spontaneous Lingala text that I found |
| **FineWeb-2 `lin_Latn`** | 21,681 documents, about 27 MB of Parquet [V]; about 11 million words [I, from a 53-document sample averaging 526 words] | Web. The sample's domains: Lingala Wikipedia, jw.org, lds.org, VOA Lingala, lyrics sites, Congolese news and blogs [M] | ODC-By 1.0, plus Common Crawl's terms of use [V] | Yes, with attribution | Web source **after filtering out religious domains** |
| **OPUS NLLB-mined** (via `allenai/nllb`) | 2.91 million English–Lingala and 692,000 French–Lingala pairs; about 8 million monolingual tokens [V, `language-expansion.md`] | Web-mined, noisy | ODC-BY, "also bound to the terms of the original source" [V, dataset card] | Yes, with attribution | Web source, deduplicated against FineWeb-2 |
| **Lingala Wikipedia** | 5,364 articles [V, `language-expansion.md`] | Encyclopaedic, partly formal | CC BY-SA (and GFDL) [V, card tags] | Yes; share-alike | Small weight |
| **MasakhaNEWS** `lin` | 870 news articles [V] | News | Card says AFL-3.0 [V]; underlying articles belong to their publishers [I] | Counts only, never text | News-register weight for B1 |
| **FLEURS / FLORES** transcripts | About 4,000 sentences [M] | Translated Wikipedia-style text | CC-BY 4.0 / CC-BY-SA 4.0 | Yes | Small weight |
| **Belebele** `lin_Latn` | 900 questions [I] on FLORES passages | — | CC-BY-SA 4.0 [V] | Yes | **Evaluation of LLM reading only**, not ranking |
| **Google SMOL / GATITOS** (`en_ln`) | Short sentence, document and lexicon sets [V, configs]; size not read | Curated translations | CC-BY 4.0 [V] | Yes | Seed glossary for the lemmatiser and the ASR corrector |
| **CC-100** | 2.3 MB compressed [V, `language-expansion.md`] | Web | Card "unknown" [V]; Common Crawl terms [I] | Unclear | Skip: tiny, and covered by FineWeb-2 |
| **Glot500-c** | Aggregated | Mixed | Per-source licences [V] | Varies | Skip; take the sources directly |
| **Bible** (open.bible, BibleTTS text), **JW300** | 15,117 verses | Religious, archaic | CC-BY-SA; JW300 withdrawn | — | **Excluded from ranking** (`language-expansion.md` §1.1) |
| **OpenSubtitles** | None [V, `language-expansion.md`] | — | — | — | No subtitle-based list is possible |

**Method** [I]:
1. **Tokenise on whitespace and punctuation.** Lingala has no elision, so the French tokeniser
   rules do not apply. Keep `<fr>` spans from captions and WAXAL as French tokens, counted
   in a **separate "French in Kinshasa speech" list.** That list matters to learners: it
   holds the numbers, time words and nouns Kinshasa speakers use in French.
2. **Filter the web text.**
   - Drop documents from religious domains: jw.org, lds.org, and a list Claude extends from domain statistics.
   - Drop documents that are mostly French (language ID per sentence) and near-duplicates.
3. **Lemmatise with a rule-based stripper**, written from Meeuwis 2020 and the APiCS data and
   tested against WAXAL transcripts. No public Lingala
   lemmatiser was found [I, `language-expansion.md` §3.6].
   - Nouns: class prefixes (*mo-/ba-*, *mo-/mi-*, *li-/ma-*, *e-/bi-*, *lo-*, *bo-*, *N-*)
     and supplementary *ba-* are stripped to a singular headword.
   - Verbs: subject prefix + optional *-ko-* or *-zo-* + optional *-mí-* + root +
     extensions + final (*-a*, *-í*, *-ákí*, *-aka*). The headword is the infinitive.
   - **Decision (recommended default; revisit if a linguist is ever involved):** are extended verbs (applicative, causative and so on)
     their own lemmas linked to the base, as dictionaries usually list them [I], or folded
     into the base? Recommended: their own lemmas, because the learner meets them as new
     words.
4. **Weight the sources** [I]:

   | Source | Weight |
   |---|---|
   | Spoken: captions + WAXAL | 60% |
   | Web: FineWeb-2 + NLLB | 30% |
   | Wikipedia + news + FLORES | 10% |

5. **Check the top 2,000 lemmas automatically:**
   - attested in at least two independent sources (spoken and web);
   - not a French word misfiled as Lingala (checked against a French lexicon);
   - not a Bible-only form.

   An optional volunteer glance at the top 300 catches the worst errors. The panel check
   (about $600–1,200 in `language-expansion.md` §3.9) is dropped by owner decision.
6. **Storage.** Server-only, in the same `word_frequency` pattern as the French plan.
   - Clients receive bands and "teach next" lists, never ranks
     (`vocabulary-frequency-plan.md`; `redesign-pass3-notes.md`, "The word-rank list stays
     off the app").
   - This keeps the CC-BY-SA question (WAXAL, Wikipedia) limited to the server, as for
     Lexique.
7. **Rebuild monthly** as captions accumulate (§3.9).

### 3.3 TTS

#### 3.3.1 What exists

| Option | Lingala | Licence and price | Status |
|---|---|---|---|
| **Meta MMS-TTS** (VITS, 1,107 languages) | **No official Lingala checkpoint.** `lin` is not in Meta's list of MMS-TTS languages (1,144 entries read), and the download URL returns 403 [V]. The `facebook/mms-tts-lin` model page returns 401 [V]. Swahili (`swh`) does exist [V] | CC-BY-NC 4.0 [V, `mms-tts-eng` card] | The owner's "MMS-TTS lin" has to be **made by fine-tuning** (below) |
| Community `khof312/mms-tts-lin` | The Swahili MMS-TTS checkpoint fine-tuned on FLEURS Lingala, per its card [V] | No licence declared [V]; inherits the base's non-commercial terms [I] | Proof that the approach works; do not ship it |
| **ElevenLabs Eleven v4 / v4 Turbo / v3 / v3 Conversational** | Listed as "Lingala (ln)" [V] | $0.08 / $0.04 / $0.08 / $0.04 per 1,000 characters [V] | Commercial; quality untested. The comparison voice |
| Azure, Google, Apple | None [V/I, `language-expansion.md`] | — | No voice means **silence**, never a French voice |

#### 3.3.2 Primary recipe: fine-tune MMS-TTS on BibleTTS Lingala (pre-commercial)

- **Base:** an MMS-TTS VITS checkpoint from a related language. Swahili `swh` is the closest
  listed Bantu language [I]. A Lingala tokenizer is built from the training text, following
  the community model's approach.
- **Data:** BibleTTS Lingala, 71.6 h aligned from one studio speaker (CC-BY-SA) [V].
  - Take about 5–10 h of shorter, conversational-sounding verses [I].
  - Normalise the text to everyday spelling, matching the captions and content: no tone
    marks, *ɛ/ɔ* folded.
- **Tooling:** `ylacombe/finetune-hf-vits`, which the fairseq MMS README points to for
  fine-tuning MMS-TTS with Transformers [V, README]. It needs the full checkpoint with the
  discriminator, which Meta publishes per language [V, README].
- **Compute:** about 5–15 GPU-hours on one A100 [I], so **$10–35**.
- **Register risk.** The voice will sound like a Bible reading: slow and solemn. It suits
  word audio and slow A1 lines more than lively dialogue.
  - The flywheel's fix is to fine-tune later on clean single-speaker segments from Okiri's
    own clips. Each speaker would need 1–2 hours [I].

#### 3.3.3 How to judge the two voices without a panel

- **Intelligibility proxy:** synthesise 100 held-out sentences with each voice, recognise them
  with the Lingala ASR (§4), and compute WER against the input text.
  - This measures pronunciation and segment quality. It does not measure naturalness or tone.
  - A voice at a WER close to the ASR's FLEURS score is intelligible to the model, which is a
    floor, not proof [I].
- **Tone:** no automatic check is trustworthy. One volunteer listening to 20 lines (about 15
  minutes) is the only real test (§6.3).
- **Choice:**
  - pre-commercial: MMS-TTS if its intelligibility is within 5 WER points of ElevenLabs [I],
    since it costs nothing per character;
  - otherwise ElevenLabs v4;
  - at the commercial swap: ElevenLabs, or an own VITS voice trained from scratch on
    BibleTTS (CC-BY-SA data, own weights).

The voice recording spec from the earlier draft (one native speaker, 3–5 h, studio) is kept as
an **optional later step** if the owner ever pays for a voice. It is not part of this pilot.

### 3.4 Content sourcing

**Known regular sources** (`language-expansion.md` §3.5) [M]:
- RTNC's daily *Ba sango na biso* news;
- Top Congo FM;
- *théâtre congolais* troupes;
- rumba and gospel labels;
- children's song channels;
- church teaching;
- plus **Radio Okapi's Lingala journals** (audio, §3.1) [V].

**Curation without a panel** (Claude, server-side):
1. **Discover channels** from the topic × level query bank in Lingala (pass-3 clip pool) and
   from the channels of videos that already pass.
2. **Detect the language from audio, not titles.** Only 19 of 156 sampled titles were mainly
   Lingala [M]. Run the Lingala ASR and a language-ID pass on a 60 s sample: accept if MMS
   confidence is high and French tokens are below a threshold [I].
3. **Tag each clip:** genre, level band (from speech rate and frequency coverage), register
   (formal or everyday, by a lexical classifier trained on news versus WAXAL text), French
   share, audio quality, music, and safety (the LLM reads the transcript and title).
4. **Accept a channel** with at least 5 accepted clips. Spot-check one clip per channel by
   transcript reading. Volunteers or the owner can flag channels later.

**Genres to aim for, by level** [I]:

| Level | Genres |
|---|---|
| A1 | Learner channels, children's songs and stories, cooking and market vlogs |
| A2 | Vlogs and interviews, diaspora creators (often slower), street interviews |
| B1 | Theatre and sketches, talk and call-in radio, football talk, news (formal register), church teaching (kept a minority) |

Music is watch-only unless its lyrics are transcribed and licensed.

---

## 4. Okiri's own Lingala ASR model

### 4.1 Starting point: published and measured numbers

| System | Test set | WER | CER | Source |
|---|---|---|---|---|
| MMS-1b-all + Lingala adapter, zero-shot | FLEURS-40 (read) | **11.2%** | 3.4% | [M] `language-expansion.md` §3.2 (MMS saw FLEURS train) |
| MMS-1B-all, zero-shot | **WAXAL v2 test (spontaneous)** | **28.85%** | 10.0% | Diack et al. 2026, Lingala row [V] |
| MMS-1B-all, adapter **re-initialised** and fine-tuned on WAXAL (lr 1e-3, ≤ 1,500 steps, batch 32) | WAXAL v2 test | 33.25% ± 4.2 | 11.0% | same [V] |
| Whisper large-v3, zero-shot → fully fine-tuned on WAXAL | WAXAL v2 test | 103.3% → **33.48% ± 1.5** | 50.7% → 11.2% | same [V] |
| Gemma-3n-E2B (LoRA) | WAXAL v2 test | 40.9% | 18.4% | same [V] |
| MMS-300m fine-tuned on WAXAL (WAXAL-NET) | WAXAL test, filtered | 42.6% | 18.9% | model card `waxal-benchmarking/mms-300m-waxal-lin` [V] |
| XLS-R / w2v-BERT / Whisper / MMS fine-tuned, Lingala, by training hours | Not identified in the text I read | 100 h: XLS-R **18.82%**, MMS 23.96%, w2v-BERT 24.19%, Whisper 25.25%. 10 h: 23.25 / 27.61 / 29.33 / 32.63 | 100 h: 5.7–10.2% | Nahabwe et al. 2025, arXiv:2512.10968 [V] |
| Whisper large-v3, zero-shot | FLEURS-40 | 74.7% | 16.3% | [M] |

**What these say:**
- **Zero-shot MMS is already the best open starting point** on spontaneous Lingala (28.9%).
- **Re-initialising the adapter threw that away.** Diack et al. rebuilt the adapter "to
  match each language's character set" [V] and ended worse than zero-shot. The pretrained
  Lingala adapter was presumably trained on far more data, including Bible readings and
  FLEURS [I].
- **So the recipe below *continues* training the existing `lin` adapter, with its existing
  vocabulary,** at a lower learning rate, and mixes in FLEURS so read speech is not
  forgotten. Whether this beats zero-shot on WAXAL is the first experiment, not a given.
- **Real YouTube clips will be harder than WAXAL** [I]: music beds, overlapping speakers,
  fast theatre speech, denser French. Expect **30–45% WER before in-domain data** and
  **20–30% after one or two rounds of Okiri's own data** [I]. The ≤ 20% gate is reachable
  only through that data.

### 4.2 Data preparation (exact steps)

1. **Download** FLEURS `ln_cd` and WAXAL `lin_asr`. WAXAL is about 4.8 GB labelled and 19.3 GB
   unlabelled, as Parquet [V].
   - Store everything as untrusted data in a fresh directory and read it with `python -I`
     (`ios/tools/language-readiness/README.md`).
2. **Re-split WAXAL with the v2 split map** (`data/ASR_v2/metadata/split_map/lin.csv`). Read all
   three v1 labelled splits and relabel each row. Drop the two unmapped rows, including
   `lin_9193` with an empty transcript [V].
3. **Audio:** decode, convert to mono, resample to 16 kHz.
   - Keep 1–20 s utterances. WAXAL's mean is 18 s; longer ones are split at silences with
     voice-activity detection, then text-aligned with the current model's CTC alignment.
     Drop any utterance that fails to align.
4. **Text normalisation** to MMS's `lin` vocabulary. The vocabulary was read from
   `vocab.json` [V]: a–z, digits, common punctuation, and French accented letters (à á â ç
   è é í ó ú …). It has no *ɛ* or *ɔ*.
   - Lowercase, then **NFC**.
   - Fold *ɛ→e* and *ɔ→o*.
   - **Strip tone diacritics on Lingala words.** Neither corpus writes tone, so this rarely
     fires. Keep French accented letters, because the vocabulary has them.
   - Remove punctuation except the apostrophe.
   - Replace characters outside the vocabulary. If more than one per utterance, drop it.
   - Digits: FLEURS's normalised column already spells numbers. In WAXAL, drop utterances
     with digits (no Lingala number verbaliser yet) and count how many.
5. **Filters:**
   - characters per second between 5 and 25, which catches misaligned pairs [I];
   - drop exact duplicate transcripts that cross the train/test boundary.
6. **Splits:**

   | Split | Contents |
   |---|---|
   | train | WAXAL v2 train (72.3 h) + FLEURS train (18.2 h) |
   | dev | WAXAL v2 validation + FLEURS dev |
   | test | WAXAL v2 test, FLEURS test (and the FLEURS-40 sample), and the real-clip gold set (§3.1.1). Never trained on |

7. **Augmentation** for the YouTube domain [I]: speed perturbation 0.9/1.0/1.1, and additive
   noise and music at 5–20 dB SNR.
   - Use noise and music sources with commercial-friendly licences, so the same pipeline
     serves the swap (check each source's licence first).
   - Augment training only.

### 4.3 Primary recipe: continue training MMS-1b-all's Lingala adapter

This follows Hugging Face's MMS adapter fine-tuning recipe (von Platen, "Fine-tuning MMS
Adapter Models for Multi-Lingual ASR") [V]. **One change:** the existing Lingala adapter and
vocabulary are loaded instead of re-initialised.

- **Model:**
  - `Wav2Vec2ForCTC.from_pretrained("facebook/mms-1b-all", target_lang="lin")` with the
    Lingala processor and tokenizer;
  - `attention_dropout`, `hidden_dropout` and `feat_proj_dropout` at 0.0;
  - `layerdrop` 0.0;
  - `ctc_loss_reduction="mean"`;
  - `ctc_zero_infinity=True`.

  These are the blog's settings plus `ctc_zero_infinity` [V blog; I for the last].
- **Do not** call `init_adapter_layers()`. Do not resize the vocabulary.
- `model.freeze_base_model()`, then set `requires_grad` on the adapter parameters only.
  - That is about 2.3 million trainable parameters: the `lin` adapter file is 9.05 MB in
    fp32 [V].
  - The blog gives about 2.5 million per adapter [V].
- **Training** (the blog's values [V] adjusted for continuing rather than starting [I]):

  | Setting | Value |
  |---|---|
  | Learning rate | **1e-4**, swept over {3e-5, 1e-4, 3e-4}. The blog used 1e-3 from a fresh adapter; Diack et al. used 1e-3 and got worse results |
  | Warmup | 200 steps, then linear decay |
  | Batch | 32 utterances (16 × 2 accumulation), `group_by_length` |
  | Steps | Up to 6,000 (about 2–3 epochs of 90 h), evaluated every 250, early stopping with patience 4 on dev WER |
  | Precision | fp16 or bf16, gradient checkpointing |
  | SpecAugment | `mask_time_prob` 0.05, `mask_time_length` 10. Not in the blog; standard for wav2vec2 fine-tuning [I] |

- **Selection:** the checkpoint with the lowest dev WER. Report WAXAL v2 test, FLEURS test and
  the gold set. **Keep the zero-shot adapter as the baseline.** Ship the new one only if it
  beats zero-shot on WAXAL test *and* the gold set, and does not lose more than 2 points on
  FLEURS.
- **Save** as `adapter.lin.safetensors`, the blog's naming [V]. Version it as
  `okiri-mms-lin-vN` with a manifest: data hashes, the git revision of the training script,
  metrics.
- **Stage 2, only if adapter-only plateaus** [I]: also unfreeze the top 4 of the 48
  transformer layers at lr 1e-5. This is still CC-BY-NC.
- **An n-gram language model** for CTC decoding [I]:
  - a KenLM 5-gram on the normalised training transcripts plus filtered Lingala web text
    (§3.2, §5.1), decoded with `pyctcdecode` at beam 100;
  - tune `alpha` (0.3–1.0) and `beta` (0–2) on dev;
  - **keep it only if dev WER drops.** Nahabwe et al. found an LM helped w2v-BERT at every
    size but hurt XLS-R beyond 1 h [V], so it must be measured, not assumed;
  - the LM also gives the reference-free fluency signal in §4.5.

### 4.4 Okiri's own data: the flywheel and the durable asset

**What is kept for every Lingala clip** (owner decision: the asset is the data):
- the audio segment;
- the timestamps;
- each model's raw output, with version;
- the LLM-corrected caption;
- the confidence per word;
- any human correction (a volunteer, or a learner's "caption wrong" report confirmed by a
  second source);
- provenance: video id, channel, licence status.

It is stored server-side next to the transcripts, as already allowed.

**Self-training rounds** [I; the method follows noisy-student training for ASR, Park et al.
2020, recalled, not re-read]:
1. **Transcribe** untranscribed audio with the current best model. Sources: WAXAL unlabelled
   (about 350 h, CC-BY-SA); Radio Okapi journals and clip-pool audio, both pre-commercial.
2. **Keep a segment as a pseudo-label only if three tests pass:**
   - mean CTC posterior above a threshold set on dev, so that kept dev segments score
     ≤ 10% WER;
   - **agreement with a second, different recogniser** (fine-tuned Whisper large-v3 from
     §4.7, or a vendor recogniser where a key exists): WER between the two outputs ≤ 15%;
   - the n-gram LM's perplexity within the range of native text.
3. **Retrain the adapter** on human labels + pseudo-labels, weighting human labels ×2. Stop
   when dev and gold-set WER stop improving.
4. **Keep pseudo-labels apart from human labels.** That keeps errors from piling up, and lets
   the commercial swap decide what to reuse (§4.7).

**Two recognisers are needed anyway:** pass 3 requires code-switch detection without per-word
language tags, "for example with two recognisers". Whisper (French-capable) beside MMS
supplies both the agreement check and the French spans.

### 4.5 Evaluation on real clips without a paid panel

| Method | What it shows | What it cannot show | Confidence |
|---|---|---|---|
| **Gold set** (§3.1.1): 30 minutes, one native transcriber, reconciliation pass | True WER and CER on real clips, ±3–5 points [I] | Fine distinctions between close models | **High.** The only real measurement; the caption gate uses it |
| **WAXAL v2 test and FLEURS test** | Progress on spontaneous and read speech; regressions | Real-clip domain: music, theatre, dense French | High for the domain they cover; optimistic for YouTube |
| **Cross-model disagreement** (MMS against fine-tuned Whisper, and a vendor if a key exists) | **A lower bound:** if two models' outputs differ by D, the two WERs sum to about ≥ D (edit distance is a metric; length normalisation makes it approximate). High disagreement proves at least one model is bad | Low disagreement does not prove either is good: models share errors (proper nouns, French spans, music) | **Good for "no-go", weak for "go."** Calibrate the D-to-WER relation on WAXAL test and the gold set |
| **Calibrated confidence** (CTC posteriors, Whisper log-probabilities) | A clip-level WER estimate, after fitting confidence → WER on labelled sets; ranks clips for display and self-training | Calibration drifts on out-of-domain audio, which is exactly the YouTube case | Medium |
| **LLM spot check** (Claude or another frontier model reads caption, title and description, and flags non-words, broken morphology and impossible sentences) | Catches gross failures: segmentation errors, gibberish, wrong language | Hears nothing. Its Lingala is moderate (52.7 chrF++ on 20 FLORES sentences [M]). It can "fix" a correct word into a wrong one, as in the correction test (`language-expansion.md` §3.2) | **Low** as a measure. Use it as a filter, scored against the gold set (precision and recall of its flags) |
| **Lexicon and LM checks** (out-of-vocabulary rate against the lemmatised corpus; n-gram perplexity) | Fluency of the output as Lingala text | Correctness against the audio | Low–medium; cheap, so run it on every clip |
| **TTS round trip** (synthesise text, recognise it) | ASR robustness on clean speech | Nothing about real clips | Low |

**Honest limit.** Without the 30-minute gold set, Okiri cannot state a WER on real clips. It can
only say "not obviously broken". The ≤ 20% gate in §6.4 then becomes unmeasurable, and
captions ship labelled as beta with confidence gating (§8.4).

### 4.6 Compute and cost

GPU prices read on 7 December 2026 (RunPod, on demand) [V]:

| GPU | Community cloud | Secure cloud |
|---|---|---|
| A100 80 GB | $1.19–1.39/h | $2.09–2.19/h |
| H100 | $1.99–2.69/h | $2.89–4.39/h |
| L40S | $0.79/h | — |
| A40 | $0.35/h | — |

Hours are my estimates [I]. The HF blog says one adapter run on 4 h of data takes "less than 30
minutes" [V]; MMS-1b is about a billion parameters.

| Job | GPU-hours (A100) | Cost at $1.2–2.2/h |
|---|---|---|
| Zero-shot baselines and data preparation checks | 2–4 | $3–9 |
| Adapter runs: 3 learning rates × up to 6,000 steps on 90 h | 12–30 | $15–65 |
| n-gram LM build and decoding sweeps (mostly CPU) | 1–3 | $2–7 |
| Self-training round: transcribe about 350 h (about 50–100× real time) + retrain | 8–18 | $10–40 |
| **MMS track total** | **about 25–55** | **about $30–120** |
| Commercial swap track (§4.7), when wanted | 30–70 | $40–150 |
| MMS-TTS fine-tune (§3.3.2) | 5–15 | $10–35 |

**Storage:** about 100 GB of volume while training, roughly $7–15 a month [I].

**Inference:** CPU is enough for batch captions. MMS-1b-all ran at about 2.7× real time on 4
CPU cores [M: 279 s for 12.5 minutes, `language-expansion.md` §3.2], so 1,000 clip-minutes
take about 6 hours on 4 cores.

### 4.7 The commercial swap path (documented, not run first)

The commercial swap retrains on the same prepared data with a commercially usable base.

| Base | Licence | Recipe | Expected |
|---|---|---|---|
| **XLS-R 300M** (`facebook/wav2vec2-xls-r-300m`; 1B also available) | Apache-2.0 [V] | HF XLS-R blog settings [V]: dropouts 0.0, `mask_time_prob` 0.05, `layerdrop` 0.0, CTC mean, feature encoder frozen, batch 32, warmup 500, fp16, `group_by_length`. The blog's lr was 3e-4 for 30 epochs on about 4–6 h; for about 100 h use **1e-4, 15–20 epochs**, early stopping [I]. Character vocabulary as in §4.2 | Lingala, 100 h: **18.8% WER** (Nahabwe et al. 2025, test set not identified in my read) [V]. Best data scaling of the four models in that study [V] |
| **w2v-BERT 2.0** (`facebook/w2v-bert-2.0`) | MIT [V] | HF w2v-BERT blog [V]: dropouts 0.0, `mask_time_prob` 0.0, `add_adapter=True`, lr 5e-5, batch 32, 10 epochs, warmup 500, fp16, gradient checkpointing | Lingala, 100 h: 24.2%, 22.7% with an LM (Nahabwe et al.) [V] |
| **Whisper large-v3** / **large-v3-turbo** | Apache-2.0 / MIT [V, model tags] (code MIT) | WAXAL paper settings [V]: full fine-tuning, lr 1e-5, batch 4 × 8 = 32, ≤ 20,000 steps, max label 448, early stopping patience 4; language token `<|ln|>` exists [V, `language-expansion.md`] | WAXAL v2 test: **33.5% ± 1.5** (large-v3) [V]. Outputs punctuation, casing and timestamps, and handles French spans natively: the better caption formatter [I] |

**Recommendation for the swap** [I]:
- XLS-R 300M CTC as the main recogniser: best published Lingala WER at 100 h, cheap, runs on
  CPU;
- Whisper-turbo as the second recogniser and caption formatter;
- choose on the gold set.

**What carries over and what may not:**
- **Carries over unchanged:** the data pipeline, the splits, the gold set, the human
  corrections, the evaluation harness, the speech worker and the routing.
- **Pseudo-labels produced by MMS** (a CC-BY-NC model) used to train a commercial model:
  whether that is allowed is unsettled [I].
  - Conservative path: at swap time, regenerate pseudo-labels with the commercial model's
    own first version, trained on human labels plus FLEURS and WAXAL only, and drop the
    MMS-made ones.
  - This costs one extra self-training round (about $10–40).
- **WAXAL share-alike:** if the owner accepts it, publish the commercial model's weights
  under CC-BY-SA 4.0. That settles the open "are weights Adapted Material?" question
  conservatively. The cost is that anyone may reuse the model; the moat stays in the data
  and the app [I].

---

## 5. A native Lingala text model: the path towards C1/C2

**The aim.** Generated Lingala (news rewrites, discover pieces, Kiri, scenes, glosses) should
read like native Kinshasa Lingala at every level, up to C1/C2. A general LLM alone will not get
there:
- my 20-sentence check gives 52.7 chrF++ English → Lingala [M], about Google Translate's level;
- IrokoBench lists Lingala among the five weakest African languages for every LLM it tested
  (`language-expansion.md` §2.3) [V there].

The licence posture is unchanged: pre-commercial now, and Okiri's own data is the asset.

### 5.1 Inventory: native Lingala text and transcribable audio online

| Source | Size (Lingala) | Register | Licence and access | Use now |
|---|---|---|---|---|
| **FineWeb-2** `lin_Latn` | 21,681 documents, 27 MB of Parquet [V]; about 11 million words [I, from a 53-document sample] | Web. In the sample: Wikipedia 10 documents, jw.org 6, lds.org 4, VOA Lingala 3, lyrics and blog sites, Congolese news [M] | ODC-By 1.0 + Common Crawl terms [V] | Main web text, after filtering religious domains |
| **MADLAD-400** `ln` | `clean` 7.2 MB gzipped, `noisy` 89.5 MB gzipped [V, file sizes]; about 3–4 million words clean [I] | Web; "noisy" holds much non-Lingala | Card metadata says ODC-By; the README text says CC-BY-4.0 [V] | Clean split; deduplicate against FineWeb-2 |
| **OPUS NLLB-mined** | About 8 million monolingual tokens; 2.91 million English–Lingala and 692,000 French–Lingala pairs [V, `language-expansion.md`] | Web-mined, noisy | ODC-BY, plus the original sources' terms [V] | Text; parallel pairs for translation evaluation and training |
| **CC-100** `ln` | 2.38 MB xz [V, HTTP size]; about 1.5 million words [I] | Web | No licence stated on the card ("unknown") [V]; Common Crawl terms [I] | Mostly covered by FineWeb-2; skip |
| **Glot500-c** `lin_Latn` | 15.2 MB Arrow [V] | Aggregated from other corpora | Each source's own licence [V] | Skip; use the sources directly |
| **Wikipedia** (ln) | 5,364 articles [V, `language-expansion.md`] | Encyclopaedic, partly formal | CC BY-SA | Small weight |
| **MasakhaNEWS** `lin` | 870 articles [V] | News | AFL-3.0 on the card [V]; articles belong to their publishers [I] | Evaluation and counts only |
| **WAXAL transcripts** | 495,205 words [V] | **Spontaneous spoken Kinshasa-style Lingala,** with French | CC-BY-SA 4.0 [V] | **The most valuable text for the spoken register** |
| **FLEURS / FLORES** | About 4,000 sentences [M] | Translated Wikipedia-style text | CC-BY 4.0 / CC-BY-SA 4.0 | Evaluation (FLORES chrF++) |
| **Bible** (open.bible; BibleTTS text) | 15,117 aligned verses [V] | Religious, archaic | CC-BY-SA [V] | **Excluded** from style references and ranking |
| **jw.org, lds.org** and other church sites | Large share of crawled Lingala [M] | Religious | Copyrighted; JW300 was withdrawn from OPUS [I] | Excluded |
| **FSI *Lingala Basic Course*** (1963) | 24 units of dialogues and drills [V, catalogue] | Human-written, 1960s and fairly formal | US government work, likely public domain [I] | Style references for A1–A2 dialogues, labelled as older usage |
| **Radio Okapi "Journal lingala"** | Two MP3 bulletins a day [V] | Broadcast news | Copyright Radio Okapi / MONUSCO assumed [I] | **Transcribe with the ASR** for news-register text, pre-commercial |
| **Top Congo FM, RTNC** (YouTube) | Daily programmes [M] | Talk, call-in, news | YouTube terms | Through the clip pool |
| **VOA Lingala** (2018–2025) | Unknown; service largely shut in 2025 [V, press] | News | US government work, generally public domain apart from wire copy [I] | Check whether the archive is online; if so, a public-domain news corpus |
| **Song lyrics** (lyrics sites; Okiri's own transcriptions of songs) | Large; rumba and gospel | Poetic, figurative, code-mixed | **Copyrighted lyrics** | Research only; never generated or shown verbatim |
| **Social media and forums** (Facebook, X, TikTok, WhatsApp) | Large in reality | The most informal written register | Platform terms forbid scraping [I] | Not used |
| **YouTube comments** | Many, on Lingala videos | Informal written Lingala mixed with French | YouTube Data API (`commentThreads`), under the API's storage and refresh rules [I] | Possible pre-commercial source of informal written style; check the API policy first |
| **Okiri's own MMS-transcribed clips** | Grows: each 1,000 hours of video ≈ **7–8 million words** at about 120–130 words a minute [I] | **Spoken Kinshasa Lingala across genres**: talk, theatre, vlogs, news | Okiri's transcripts (storage allowed) | **The flywheel** (§5.4). Weight by caption confidence |

**Totals** [I]:
- **Web text:** about 10–20 million distinct words once FineWeb-2, MADLAD, NLLB, CC-100 and
  Wikipedia are deduplicated. They overlap heavily, because all come from Common Crawl. About a
  fifth is religious (sample [M]).
- **Spoken text:** about 0.5 million words (WAXAL), plus whatever Okiri transcribes.
- **For scale:** French Wikipedia alone has 2.79 million articles (`language-expansion.md`
  §3.3).

### 5.2 Approaches, ranked

| Rank | Approach | What it does | Cost | When |
|---|---|---|---|---|
| **1** | **Retrieval-grounded generation** | Index native sentences by topic, register, level and grammar concept: WAXAL, Okiri's high-confidence captions, filtered web text, FSI dialogues, Radio Okapi transcripts. At generation time, retrieve 10–30 native examples close to the task and put them in the prompt as *usage and style references* ("write like these; prefer constructions and words attested here"). After generation, flag words and bigrams never attested in the corpus | Embeddings: an open multilingual encoder (licence to check per model), CPU-friendly; a few dollars | **Now** |
| **2** | **A native-trained scorer** | Train a KenLM 5-gram and a small character-level or byte-level LM on the native corpus, excluding religious text. Generate N candidates with the frontier LLM and rerank by native perplexity and attestation | Under $10 of compute | **Now** |
| **3** | **LoRA fine-tuning of an open LLM** | Continued pre-training with LoRA on the native corpus (about 15–30 million words, maybe 30–60 million tokens, since English-centric tokenizers split Lingala finely [I]). Then a small instruction set built from native data (rewrite to a level, continue a dialogue, gloss a line). Use the result as a **rewriter** that makes a frontier model's draft more native, not as the main writer | See the table below | After the corpus passes about 20 million words, or after §5.3's metrics show 1 and 2 have plateaued |
| **4** | **Continued training as the corpus grows** | Rebuild the index monthly, the scorer monthly and the LoRA quarterly from new transcripts, weighted by confidence and by human corrections. Every model version is scored on the same frozen test sets (§5.3) | Small per round | Ongoing |

**Candidate open LLMs for approach 3** (licences read from the Hugging Face model tags [V];
GPU hours [I]):

| Model | Licence | LoRA hours on one H100, about 60 million tokens × 2 epochs | Cost at $2–4.4/h |
|---|---|---|---|
| **Qwen3-8B** | Apache-2.0 | 4–8 | $10–35 |
| **Qwen3-14B** | Apache-2.0 | 8–16 | $20–70 |
| **Mistral-Small-3.1-24B-Instruct** | Apache-2.0 | 14–28 | $30–125 |
| Gemma 3 12B / 27B | Gemma terms (custom; commercial use allowed under its use policy [I]) | 8–30 | $20–130 |
| Llama 3.1 8B | Llama 3.1 Community License | 4–8 | $10–35 |
| Aya-101 (13B, mT5-based) | Apache-2.0 | 8–16 | $20–70 |
| Aya Expanse 8B | **CC-BY-NC 4.0** | — | Avoid: non-commercial, like MMS |

**Choice** [I]: start with **Qwen3-8B** (Apache-2.0 keeps the commercial path open), and move
to 14B only if the 8B rewriter improves §5.3's metrics but stays well below them.
- **First measure the zero-shot FLORES chrF++ of each candidate.** Whether Aya-101's 101
  languages include Lingala was not checked.
- **Honest expectation:** a LoRA 8B model will not out-write a frontier model on content or
  instruction following. Its value is surface nativeness (word choice, contractions, the *pe*
  versus *mpe* register, French insertion patterns), and as a rewriter and scorer.

### 5.3 Measuring quality automatically, without a panel

All tests run on **frozen test sets**:
- FLORES devtest (1,012 sentences);
- 500 held-out native sentences from WAXAL test;
- 500 from Okiri's highest-confidence captions;
- 200 news sentences from MasakhaNEWS.

None of these is trained on or used for retrieval.

| Metric | What it measures | What it gives for A1–B1 | What it gives for C1/C2 |
|---|---|---|---|
| **FLORES-200 chrF++** (English → Lingala, French → Lingala) against published NLLB 48.0 and Google 48.4 [V] | Translation adequacy and surface overlap with a human reference | Good: a standard, comparable number. Watch for contamination, since FLORES is public | Weak: formal written text, no idiom, slang or humour |
| **Belebele** `lin_Latn` (reading comprehension, CC-BY-SA) [V] | Whether the model *understands* Lingala | Good proxy for glossing and tap-to-translate | Weak |
| **Perplexity under the native-trained LM** (§5.2 rank 2) | How native-like the word sequences are | Good at catching calques, wrong word order and invented forms | Partial: the corpus is too small and too skewed (news and religion) to know rare idioms and youth registers. Low perplexity means "like the corpus", not "like a C2 speaker" |
| **Native-vs-generated classifier.** Fine-tune a multilingual encoder (XLM-R, MIT [I]) to tell native sentences from generated ones on matched topics | Detectable "machine-ness" | Good relative signal: accuracy falling towards 50% means generation is harder to tell apart | Medium. It can latch onto topic or length cues, so match them. It only knows the registers in its training data |
| **Attestation rate** | Share of generated word forms (after segmentation) and bigrams attested in independent native text | Good: catches non-existent forms and broken morphology | Weak for rare but correct C1/C2 vocabulary, which may be unattested in a small corpus |
| **Round trip** (Lingala → English or French → Lingala; or meaning → Lingala → meaning, judged by an LLM and chrF) | Meaning preservation | Medium | Low: a model can round-trip its own errors consistently. Says nothing about naturalness |
| **Agreement** between independent generators (the frontier LLM, the LoRA rewriter, NLLB-200 (CC-BY-NC, allowed pre-commercial)) | Consensus forms; disagreements mark uncertain spans | Medium: flags spans for regeneration | Low |
| **Grammar checks** with the concept matchers (§8.2): agreement, extension order, negation placement | Rule violations | Good for the map's concepts | Only for what the map encodes, which stops at B1 |
| **Optional native check:** one volunteer rates 20 outputs 1–5 (§6.3) | Real naturalness | **The only valid signal** | **Required.** No automatic metric here can certify C1/C2 |

**Confidence for C1/C2, honestly.**
- These metrics can show that text is **not detectably unnatural relative to the native
  corpus**, and that it is **adequate in meaning.**
- They cannot certify the things that define C1/C2: correct register shifts, idiom, proverbs,
  humour, cultural allusion, youth language, and the fine choice between near-synonyms.
- So Okiri should **not label generated Lingala as C1/C2** until a native speaker has judged
  a sample of it.
- Until then, everything above B1 is labelled experimental (§7).

### 5.4 Honest limits, and how the flywheel closes them

| Limit | Why it matters | How the flywheel addresses it |
|---|---|---|
| **Corpus size:** about 10–20 million web words + 0.5 million spoken words | Far too little to learn rare vocabulary and idiom (frontier models train on trillions of tokens); C1/C2 lives in the long tail | Okiri's own transcriptions add about 7–8 million words per 1,000 video hours [I]. A few thousand hours of Lingala video exist (`language-expansion.md` §3.5), so the ceiling is perhaps 20–40 million spoken words [I]. That is real growth, but not unlimited |
| **Religious skew** (about a fifth of the web sample; Bible and church corpora) | Generated text drifts into a solemn, archaic register | Exclude religious domains from references and the scorer; tag church clips as a register; weight spoken captions above web text |
| **News and formal skew** | The written web is mostly formal; Kinshasa everyday speech is under-represented in text | Spoken captions from vlogs, theatre and talk radio are exactly the missing register; WAXAL seeds it now |
| **Register gaps** (youth slang, intimate talk, humour, rumba poetics) | Essential for C1/C2; barely written down anywhere legal to collect | Partly from theatre, comedy and talk shows in the clip pool. Lyrics stay research-only. Slang needs native input to be trusted |
| **ASR noise in the flywheel** (25–40% WER at first) | Training on errors teaches errors; a self-reinforcing loop | Use only high-confidence segments where two recognisers agree (§4.4); keep human-corrected text as a separate trusted tier; check attestation against independent web text; retrain only when frozen metrics improve |
| **No tone in text** | Text models never learn tone; TTS and listening carry it | Out of scope for text; handled by audio (§3.3) |
| **No native judgement** | Every metric in §5.3 is a proxy | One volunteer hour per quarter rating 20 outputs is enough to catch a drifting model. Without it, C1/C2 claims stay unsupported |

**How the loop runs.**
1. More clips with better captions.
2. More spoken native text.
3. A better scorer, retrieval index and rewriter, and a better ASR language model.
4. Better captions and more native-sounding generation.
5. Learners and volunteers correct what they notice, and those corrections become the gold
   tier.

Every stage keeps its data, so the commercial swap of any model only means retraining, not
re-collecting.

---

## 6. Pilot plan: no paid engineers, no paid panels

### 6.1 Who does what

| Role | Who | Time | Does |
|---|---|---|---|
| **Engineering, data, models, content drafting** | Claude | — | Everything in §§3–5 and §8: data pipelines, training, the speech worker, plug-ins, the frequency list, the retrieval index, concept-map cross-checks, A1–A2 content drafts, captioning, evaluation |
| **Owner** | The owner | 1–2 hours a week | Decisions in §1; the GPU account and spending cap; buying the grammar; finding volunteers; gate decisions; licence log |
| **Volunteers (optional, minimal)** | 1–2 native Kinshasa Lingala speakers the owner knows or finds | About 5–6 hours each in total | §6.3 only |

### 6.2 Steps

| # | Step | Owner | Week | Output |
|---|---|---|---|---|
| 0 | Decisions; GPU account with cap; buy Meeuwis 2020; ask for volunteers | Owner | 0–1 | Go-ahead |
| 1 | Download and prepare FLEURS and WAXAL (§4.2); zero-shot baselines (MMS, Whisper) on FLEURS-40, FLEURS test and WAXAL v2 test | Claude | 1 | Baseline table |
| 2 | MMS adapter continued training, learning-rate sweep, n-gram LM (§4.3) | Claude | 1–2 | `okiri-mms-lin-v1` |
| 3 | Python speech worker (batch + chunked), deployed on a CPU host; routing config for `ln` (§8.4) | Claude | 2–3 | Captions flowing into the clip pool as `okiriGenerated` |
| 4 | Channel discovery and audio language-ID (§3.4); caption the first 300 clips | Claude | 2–5 | Pilot feed |
| 5 | **Gold set** (30 min) from a volunteer, with the reconciliation pass (§3.1.1) | Volunteer | 3–5 | Real-clip WER |
| 6 | Fine-tune Whisper large-v3 as the second recogniser (also the first commercial-swap rehearsal, §4.7); self-training round on WAXAL unlabelled + Radio Okapi + clip audio (§4.4) | Claude | 4–6 | `v2` models; agreement signals |
| 7 | Frequency list v0 (§3.2); retrieval index and native scorer (§5.2 ranks 1–2) | Claude | 4–6 | Server `word_frequency` for `ln`; grounded generation |
| 8 | Concept map cross-check against Meeuwis 2020 and corpus checks (§2.9); Lingala plug-ins: segmenter, grader, scene matchers, code-switch policy (§8) | Claude | 4–9 | Map v1; Lingala runs end to end |
| 9 | MMS-TTS fine-tune on BibleTTS; ElevenLabs v4 comparison (§3.3) | Claude | 5–7 | A voice |
| 10 | A1–A2 content drafts: about 920 items, grounded in native examples, labelled beta (§2.8) | Claude | 6–10 | A1–A2 bundle |
| 11 | Volunteer ratings: 20 generated items + 20 TTS lines (§6.3) | Volunteer | 9–10 | Gate 2 |
| 12 | Gates; internal beta with friendly learners (heritage and French-speaking) | Owner, Claude | 10–12 | Go or no-go for a labelled beta |

### 6.3 Optional native involvement: as small as possible

The whole ask fits on one page. The owner sends it to one or two people they know, or a
Congolese community group.

| Task | Time | Why it matters |
|---|---|---|
| Transcribe 30 minutes of clips (§3.1.1), then relisten to disputed segments | About 3–4 h | **The only honest caption WER.** Without it, Gate 1 cannot be measured |
| Rate 20 generated items (Kiri messages, news rewrites, scene turns) 1–5 for "would a Kinshasa speaker say this?" | About 1 h | **The only honest naturalness signal** (Gate 2); calibrates §5.3's automatic metrics |
| Listen to 20 TTS lines from each voice and say which tones or words are wrong | About 30 min | Tone cannot be checked automatically |
| Sort the A1–B1 concept names by "when would a beginner need this?" | About 1 h | A sanity check on level placement (§2.9) |

**Total:** about 5–6 hours for one person. If the owner prefers to pay, this is about
$100–300 at $15–40 an hour (`language-expansion.md` §3.9 rates).

**If nobody is available, the pilot still runs.** In that case:
- Gates 1 and 2 are not measured;
- captions and generated text ship labelled "beta, not checked by a Lingala speaker";
- the risks in §6.6 are accepted.

### 6.4 Gates

| Gate | When | Measure | Pass | If no volunteer |
|---|---|---|---|---|
| **0. Model beats zero-shot** | Week 2 | Fine-tuned adapter against zero-shot MMS on WAXAL v2 test and FLEURS test | Better on WAXAL; FLEURS no more than 2 points worse | Same (no human needed) |
| **1. Captions** | Week 6 | **Caption WER on the 30-minute gold set, after LLM correction** | **≤ 20%** → captions with full tap-to-learn. **20–30%** → captions shown, tap-to-learn only on high-confidence words. **> 30%** → watch-only with captions off by default | **Not measurable.** Ship the 20–30% behaviour, and only if cross-model disagreement on clips is below the level that, on WAXAL test, corresponds to ≤ 30% WER (§4.5) |
| **2. Naturalness** | Week 10 | Volunteer ratings of 20 generated items and the TTS voice | Mean ≥ 4/5, no item below 3 | Not measurable. Generated text is labelled beta, and the automatic metrics (§5.3) must not get worse between versions |
| **3. Volume** | Week 10 | Captioned clips across A1–B1 | ≥ 300, at least 60 per band (`language-expansion.md` §3.10) | Same |
| **Licence** | Before any paid or public release | Every `ln` route's licence field | No `nonCommercial` route active in a paid or public build (§8.4) | Same |

**Is ≤ 20% WER realistic?** Not on the first model: §4.1 points to 30–45% on real clips. It is
the target for after one or two flywheel rounds with Okiri's own data. Until then, the tiered
caption behaviour in Gate 1 keeps learners from being taught misrecognised words.

### 6.5 Timeline and budget

**12 weeks** from the owner's go-ahead (steps in §6.2). B1 content and anything beyond comes
after the pilot.

**Cash budget** (estimates [I], verified prices where marked):

| Item | One-off | Monthly |
|---|---|---|
| GPU: MMS track (§4.6) | $30–120 | — |
| GPU: Whisper second recogniser and self-training | $20–60 | — |
| GPU: MMS-TTS fine-tune | $10–35 | — |
| GPU: LoRA rewriter (§5.2 rank 3), if reached in the pilot | $0–35 | — |
| Storage while training | — | $7–15 |
| Speech worker host (a CPU VPS, about 8 vCPU) [I] | — | $40–80 |
| LLM correction of captions: $3–15 per 1,000 clip-minutes (`language-expansion.md` §3.9) | — | $10–40 at pilot scale |
| ElevenLabs v4 comparison and use: $0.08 per 1,000 characters [V] | Under $5 | $0–20 |
| Meeuwis 2020 (about €150 [V, publisher listing]); optionally the 2021 French edition and a used *Tósolola* | $170–350 | — |
| Optional volunteer thanks, or paid help (§6.3) | $0–300 | — |
| **Total** | **about $250–900** | **about $60–150** |

Engineering is Claude's time, with no cash line.

For comparison: the panel-based plan in `language-expansion.md` §3.9 cost $13,000–34,000 plus
2–3 engineer-months. The money saved is the native review, which is exactly the quality risk
below.

### 6.6 Risks of minimal native involvement

| Risk | Likelihood [I] | Effect | Mitigation |
|---|---|---|---|
| Wrong grammar taught (map or teaching cards) | Medium | Every learner who reaches the concept learns the error | Source citations on cards; check against Meeuwis 2020; corpus attestation (§2.9); beta label |
| Unnatural or wrong generated Lingala (Kiri, news, scenes) | High at first | Learners pick up odd phrasing; heritage learners lose trust quickly | Retrieval grounding and native scorer (§5); conservative levels; "report this" button; beta label |
| Caption errors taught as words | High at first (30–45% WER) | Wrong words enter "Learning" | Confidence-gated tap-to-learn; lexicon attestation; Gate 1 tiers |
| TTS with wrong tones | Medium–high | Learners imitate wrong tones; hard to unlearn | Prefer native clip audio for word examples where available; a 30-minute volunteer listen; label synthetic audio |
| Register drift (religious or formal) | Medium | Sounds odd to Kinshasa speakers | Exclude religious text; weight spoken captions |
| Self-training reinforces ASR errors | Medium | WER stalls or regresses | Agreement filters; frozen test sets; keep human labels separate |
| No measured WER on real clips (no gold set) | Depends on volunteers | Quality is unknown and claims are unsupported | Get the 30-minute gold set; it is the cheapest, most valuable human input |

---

## 7. Can a learner go from zero to fluency in Lingala with Okiri?

### 7.1 How long it takes, from published data

**FSI's timelines** [V: the State Department's "Foreign Language Training" page, archived by
the UNT web archive on 5 January 2021]. FSI gives the time usually needed to reach
"Professional Working Proficiency", Speaking-3 / Reading-3 on the ILR scale. They are averages
from FSI's experience, varying with aptitude, prior languages and classroom time.

| Category | Time | Languages (selection) |
|---|---|---|
| I | 24–30 weeks (600–750 class hours) | French 30 weeks; Spanish, Portuguese 24 |
| II | About 36 weeks (900 class hours) | German, Haitian Creole, Indonesian, Malay, **Swahili** |
| III | About 44 weeks (1,100 class hours) | "Hard languages"; the page says the list is not exhaustive. Includes Amharic, Somali |
| IV | 88 weeks (2,200 class hours) | Arabic, Mandarin, Cantonese, Japanese, Korean |

**Lingala is not on the list.** My estimate is Category II–III: **about 900–1,100 class hours
to S-3/R-3 for an English speaker** [I]. The reasoning:
- **Like Swahili:** a Bantu language with noun classes and verb extensions, in Latin script,
  with a phonemic spelling.
- **Harder than Swahili:** lexical and grammatical tone, which Swahili lacks [I]; much less
  learning material; and almost no written texts at higher levels.
- **Easier than Swahili in one respect:** Kinshasa Lingala's reduced concord (§2.2).

**Read the hours carefully:**
- FSI hours are intensive classroom hours with teachers, about 25 a week, plus homework.
  App minutes are not equivalent.
- ILR 3 is roughly CEFR B2+/C1. There is no official equivalence [I].
- At 20–30 minutes a day, a learner spends about 120–180 hours a year. Even if app time
  counted fully, 900 hours is **5–7 years** [I, arithmetic].

### 7.2 The real limits for Lingala specifically

1. **Native content at B2 and above is thin.**
   - A few thousand watchable videos across a few hundred channels
     (`language-expansion.md` §3.5).
   - APiCS codes Lingala's use in literature as "limited, and only a very recent
     phenomenon", newspaper editorials as limited, and TV and radio news as limited *in the
     Kinshasa variety* [V, APiCS F315, F318, F319].
   - Lingala Wikipedia has 5,364 articles.
   - B2+ needs breadth (documentaries, films, books, debate). For Lingala, listening has talk
     radio, theatre, music and church; reading has very little.
2. **Captions are imperfect.**
   - At 30–45% WER on real clips at first (§4.1), captions help comprehension with the audio
     but cannot safely teach new words at B1+.
   - Even at the 20% gate, one word in five is wrong.
   - Tap-to-learn on the feed, Okiri's core mechanism, therefore works less well in Lingala
     than in French for a long time.
3. **LLM Lingala is passable, not native.**
   - About Google Translate's level (52.7 chrF++ on 20 sentences [M]).
   - Generated reading, news rewrites and Kiri conversation will contain unnatural or wrong
     forms. Without native review, more so at B1+, where register and idiom matter.
   - §5 reduces this but cannot certify C1/C2.
4. **There is no external yardstick.** There is no CEFR description or exam for Lingala that
   I found (`language-expansion.md` §3.7), so Okiri's levels are its own.
5. **Speaking feedback is partial.** Tone cannot be scored, and learner-speech ASR is
   unmeasured. Fluency needs real conversation partners, which Kiri and scenes only simulate.

### 7.3 The French-speaker advantage

French is now one of the six launch native languages, and it matters most for Lingala:
- **French is part of Kinshasa Lingala.** Meeuwis calls code-switching with French
  "ubiquitous", typically French elements inserted into a Lingala frame [V, via Kunzmann 2022].
  APiCS records that the higher the speaker's social class, the more French in phonology,
  vocabulary and even morphology [V, F333–335].
- **Measured on real spontaneous speech** [M, rough]:
  - Method: 800 WAXAL train transcripts (22,559 tokens), with French identified by a 20,000-word
    French list, after removing Lingala homographs and the 400 most frequent FLEURS-Lingala
    tokens.
  - Result: about **3% of tokens are French** (photo, couleur, robe, stade, jardin, classe, bien
    and so on), and **about 44% of utterances contain at least one French word.**
  - This is a floor. It misses French spelled the Lingala way and French glued to Lingala
    prefixes. Picture descriptions are also noun-heavy and fairly casual; talk shows likely
    carry more French [I].
- **For a French speaker this means:**
  - those words are free comprehension;
  - the formal and news registers' many French loans are transparent;
  - explanations come in French;
  - a French edition of the reference grammar exists (Meeuwis 2021).

  In the app, French tokens count as known when computing coverage for French-native learners
  (§8.3). Their beginner clips are therefore more comprehensible earlier, and the feed can
  serve them real Kinshasa speech sooner than English speakers.
- **What it does not change:** noun classes, verb extensions, tense by suffix and tone, and the
  core Bantu vocabulary are as new to a French speaker as to anyone. The advantage is
  strongest at A1–A2 listening, and does not change the category of difficulty [I].
- **Heritage learners** (often with French too) usually understand far more than they can say,
  and can go further, faster [I].

### 7.4 What level is realistic, phase by phase

Times assume about 20–30 minutes a day, and are judgements [I].

| Phase | What exists | Realistic level | Time for a dedicated learner |
|---|---|---|---|
| **Pilot** (this plan, 12 weeks) | MMS captions at 30–45% WER, gated; A1–B1 map, A1–A2 content, unreviewed; about 300 clips; MMS-TTS or ElevenLabs voice | **A1–A2** (A2 listening on curated clips, with captions as support; text conversation with Kiri at A2) | A1 in 2–3 months; A2 in 6–9 months |
| **Year 1** (flywheel running) | ASR at about 20–30% on real clips; 1,000+ clips; B1 content; retrieval-grounded generation; a few volunteer checks | **B1** receptive (talk radio and theatre on familiar topics); B1 written interaction with Kiri and scenes | B1 in about 1.5–2 years |
| **Later** (only with licensed broadcast audio, ASR ≤ 15%, a LoRA rewriter and steady native review) | Several thousand captioned hours; native-checked generation | **B2** listening; B2 reading limited by what has been written in Lingala | 3+ years |
| **C1/C2 "fluency"** | Not available from Okiri alone | **Not realistic with Okiri alone.** It needs immersion and conversation with native speakers. Okiri can be the companion for it, not the whole path | — |

**The honest answer.**
- **From zero to a confident conversational B1, Kinshasa variety: yes, plausibly,** if the
  flywheel runs for about a year and the learner puts in daily time.
- **French speakers and heritage learners get there faster.**
- **From zero to C1/C2 fluency with Okiri alone: no, not today.** The limits are the thin
  native content above B2, imperfect captions, and unreviewed generated Lingala. §5's native
  text model and the transcription flywheel are what could raise that ceiling over time. A
  native speaker's judgement is still needed to say whether it has.

---

## 8. What the app needs for Lingala that it does not need for French

`language-expansion.md` §4.4 lists the French assumptions in the tree. This section is the
Lingala side: what each per-language plug-in must do, and how the ASR model is routed. File
references are to the tree as read on 7 December 2026.

### 8.1 AnswerGrader: a Lingala grader plug-in

`AnswerGrader.swift` today:
- folds diacritics (`fold`: `.diacriticInsensitive`);
- grades an answer that differs only in diacritics as `.closeAccents` ("check the accents");
- has French elision followers, `leadingArticles` and thin-space handling.

| Rule | French today | Lingala |
|---|---|---|
| Diacritics | A diacritic-only difference is an accent slip (`.closeAccents`) | **Tone marks are optional and never a slip.** Content is written without them; if a learner types them (from a tone-marked dictionary), a missing or extra tone mark grades fully correct. `.closeAccents` must not fire for combining acute, grave, circumflex or caron on vowels |
| Vowel letters | — | **Fold *ɛ→e* and *ɔ→o*** (and the capitals). These are base letters, not diacritics, so `fold` does not merge them today |
| Articles | `leadingArticles` leniency | **None:** Lingala has no articles (APiCS F9, F10). Turn article leniency off |
| Elision | `elisionFollowers`, *d'*-style alternatives | **None** |
| Noun-class prefixes | — | An answer with the right stem and a wrong class prefix (a singular prefix for a plural, or the wrong plural prefix) is a **named grammar error** ("check the plural prefix"). It counts as negative evidence for `noun-classes-and-plurals`, not as a spelling slip |
| Supplementary *ba-* | — | When an item does not force definiteness, accept both the regular plural and the *ba-* plural (`supplementary-ba-plural`). The item declares which it tests |
| Subject prefixes | — | A wrong person or animacy prefix (human versus non-human) is a named error for `subject-markers` |
| Fragments | `isHeadwordFragment` (a dropped subject or auxiliary) | A verb typed without its subject prefix (bare root + final) is a fragment, except where the infinitive or imperative is the answer |
| Register variants | — | Accept both everyday and formal variants where they differ (contracted *-zo-* versus "be" + infinitive; spoken versus formal spellings from a variant list built from Meeuwis 2020 and corpus counts). Mark the formal one "also correct (formal)" |
| French loanwords | — | Accept a loanword in standard French spelling and in the Lingala-adapted spelling, both taken from corpus counts |
| Word boundaries | Separator-only alternatives | Lingala writers vary in joining or separating some particles and pronouns [I, M20 ch. 2 "variation of spellings"]. Use the same spelling-key rule (accepted, not advertised) with a list built from corpus counts |
| Numbers | French only | Accept a Lingala number or the French one, except in items that test Lingala numbers |

**Tests:** extend `AnswerGraderTests` with a Lingala table run under the `ln` config, as the
synthetic "xx" language is used today (`TargetLanguageConfig.swift` header).

### 8.2 SceneJudge: morpheme-level target matching

`SceneJudge.swift` today:
- takes **target forms from a concept's authored items**: blanks, alternatives, and frame
  headwords such as *ne… pas*;
- matches them as **contiguous folded words**;
- never lets a one-word form shorter than `Tuning.sceneJudgeMinSingleWordLetters` count alone.

That does not work for Lingala grammar:
- **The targets are morphemes inside words.** *-el-*, *-is-*, *-an-*, *-am-*, *-ol-*,
  *-mí-*, *-ko-*, *-í*, *-ákí*, *-aka* all sit inside the verb. A learner proves
  `applicative-el` with *any* verb in the applicative, not the item's verb.
- **Tone-only contrasts are invisible in a transcript.** A transcript cannot show which
  form was meant (for example the subjunctive, `grammatical-tone`).

What Lingala needs:
- **A Lingala segmenter** shared by the server's `_shared/lang/ln.ts`, the lemmatiser (§3.2)
  and the app. It splits a verb into subject prefix, optional *-ko-* or *-zo-*, optional
  *-mí-*, root, extensions and final, with a root lexicon from the frequency list.
  - Ambiguous splits return several analyses. The judge counts a match only if every
    analysis agrees, or passes the reply to the LLM check.
- **Per-concept matchers in place of item-derived forms:** for example "a verb whose stem
  contains the applicative extension", or "a noun with supplementary *ba-*".
  - The matcher is part of the concept's bundle entry, written by Claude from the
    grammar and tested on WAXAL transcripts.
  - `SceneTarget` gains a matcher kind alongside `forms`.
- **Tone-only concepts are never scene-judged** (§2.8). For the subjunctive, the text-visible
  part is matched (the construction and context) and the LLM check decides.
- **The LLM check stays as it is.** It only sees replies the matcher accepted, and its prompt
  carries the variety and register.
- **French inside a Lingala reply is not an error** when it is a natural insertion (§8.3).
  The judge evaluates the Lingala frame around it (`french-verbs-in-lingala`).

### 8.3 Code-switching policy (speaking engine, coverage, captions)

French is part of Kinshasa Lingala (§2.2, §7.3). The speaking engine, though, treats a switch
to the learner's own language as a gap (`redesign-pass3-notes.md`, "Language switches in
speaking"). For Lingala, the per-language **insertion policy** is:
- **Natural insertions are neither gaps nor errors.** These are the high-frequency items on
  the "French in Kinshasa speech" list (§3.2): numbers, times, many nouns, discourse words.
  This holds for every learner.
- **Other French from a French-native learner** is a soft vocabulary target. It is classified
  as vocabulary and shown as "a Lingala way to say it", not as an error, since many native
  speakers would also say it in French.
- **English, or any other own language** (Spanish, Hindi, Mandarin, Portuguese), is a switch,
  exactly as today: a word, phrase or grammar target.
- **Detection.** No provider tags Lingala and French per word.
  - The second recogniser (Whisper, §4.4) recognises French natively; where it and MMS
    differ on a span, and Whisper's span is French, the span is tagged French.
  - LLM span detection is the fallback, as pass 3 allows.
- **Comprehensibility.** For **French-native learners**, French tokens in a clip count as
  known. For others they count as unknown, except the natural-insertion list once learnt.
  - Coverage is computed per learner at ranking time (`curriculum-map.md` §10), so this is a
    per-pair rule, not a clip tag.
  - This is how the French-speaker advantage (§7.3) reaches the feed.

### 8.4 ASR routing, captions, audio and other surfaces

**How the model plugs into per-language routing.** The owner decided that recognition runs in
a separate Python speech worker: batch for captions, chunks for live use. Proposed shape [I]:

```
CONFIG.languages.ln.asr = {
  caption: { provider: "okiri-speech-worker", model: "mms-1b-all", adapter: "okiri-mms-lin-v1",
             decoder: "ctc+kenlm-ln-v1", second: "whisper-large-v3-ln-v1",
             licence: "CC-BY-NC-4.0", commercialUse: false,
             measured: { goldSetWER, waxalTestWER, fleursWER, date } },
  learner: { provider: "okiri-speech-worker", mode: "chunked", chunkSeconds: 3,
             model: same, licence: same, commercialUse: false },
}
```

- **Server.** The clip-pool caption waterfall for `ln` is:
  1. YouTube captions (almost never present);
  2. the speech worker in batch mode;
  3. LLM correction with title, description, neighbouring lines and a glossary;
  4. word confidence;
  5. stored as `okiriGenerated`, with the model version.

  Supadata's `generate` mode is skipped for `ln` (Whisper-class, so poor for Lingala, per
  `language-expansion.md`).
- **App.** `TargetLanguageConfig` for `ln` carries:
  - the learner-ASR endpoint;
  - `LanguageCapability.speechRecognition` once Gate 0 passes;
  - the split `captionASR` / `learnerASR` with measured WER, as proposed in
    `language-expansion.md` §4.4.

  `SpeechToText.swift` becomes a provider protocol: ElevenLabs Scribe for most languages,
  and the Okiri worker for `ln`. Live Say it and voice Talk send about 3 s chunks.
- **Swap.** The commercial swap changes only `model`, `adapter`, `licence` and `commercialUse`.
  The worker serves both models behind one API.
- **Launch check.** A build or release check fails if any route active for a paid or public
  build has `commercialUse: false`. That keeps the logged licence risk from shipping
  unnoticed.
- **Worker hosting.** A CPU host runs batch captions (MMS at about 2.7× real time on 4 cores
  [M]). A GPU host is used only for training and large backfills.

**Other surfaces:**

| Area | Lingala need |
|---|---|
| **Captions shown to learners** | Labelled as Okiri's ("Okiri captions, beta"). Words below the confidence threshold are shown but **not tap-to-learn**, not counted as evidence, and not added to "Learning". The Gate 1 tiers decide the default (§6.4). Owner decision 6 (Okiri-made captions over YouTube clips, and processing their audio) stays open |
| **TTS routing** | `ln` voice: the fine-tuned MMS-TTS (non-commercial flag) or ElevenLabs Eleven v4. **Silence** when neither is available, never a French voice |
| **Tap-a-word** | A tapped verb shows its parts from the segmenter: root meaning, extension, tense ("cook + for someone + done"). The headword is the infinitive; the lemma joins "Learning" |
| **Tone tool** | Replaces the Accent tool for Lingala: tone pairs, grammatical tone, question melody, audio-first. Prefer native clip audio over synthetic voices for tone examples |
| **Clip difficulty** | Lingala syllables are consonant–vowel with no codas (APiCS F118, F119), so syllables ≈ vowels. There is no published Lingala speech-rate reference, so thresholds are calibrated on the pilot's clips |
| **Variety and register tags** | Kinshasa everyday, plus formal news and church registers, tagged. Other varieties are hidden at A1–A2 |
| **Concept tagging** | `HeuristicTagger` and `ConceptTagger` get Lingala heuristics from the segmenter (an extension present implies its concept) |
| **Generation** | Every Lingala generation call goes through retrieval grounding and the native scorer (§5.2). Prompts carry `{variety}`, `{register}` and the orthography note (no tone marks, the chosen spellings). Lingala outputs are tagged unreviewed until someone reviews them |
| **Explanations** | In the learner's own language: the six launch languages, French first for Lingala's likely audience |
| **Search** | `languages.text_search_config = 'simple'`; lowercase without locale rules |

---

## 9. Sources

Checked on 7 December 2026. **[V]** = read at the source; **[I]** = from memory or inferred;
"existence" means the record was found but the content was not read.

**Reference grammars and linguistics**
- Meeuwis, Michael. 2020. *A Grammatical Overview of Lingála: Revised and Extended Edition.*
  LINCOM Studies in African Linguistics 81. Munich: LINCOM. 333 pp. ISBN 978-3-96939-004-7.
  [V, publisher announcement on LINGUIST List 31.2780 and the Kunzmann review; content not read]
  Eleven chapters:
  1. history;
  2. phonology and tonology, including orthography;
  3. the noun;
  4. the noun phrase;
  5. other parts of speech (connectives *ya* and *na*, pronouns, demonstratives, relativisers,
     numerals, interrogatives);
  6. the verb (TAM and root extensions: applicative, causative, neuter/reciprocal, passive
     *-am-*);
  7. the verb phrase (negation, comparatives);
  8. clause combinations;
  9. focus (verb doubling, *ndé*);
  10. code-switching with French;
  11. an interlinearised sample text.

  It describes **Kinshasa Lingála**.
- Meeuwis, Michael. 2021. *Grammaire descriptive du lingála: Édition revue et élargie.*
  Munich: LINCOM. [V, existence, via the Kunzmann review] The French edition, useful for French-speaking
  readers and any future reviewer.
- Meeuwis, Michael. 2010. *A Grammatical Overview of Lingála.* Munich: LINCOM. 209 pp. ISBN
  978-3-86288-023-2. [V, bookseller record] The first edition, cited by
  `language-expansion.md` §3.7.
- Meeuwis, Michael. 1998. *Lingala.* Languages of the World/Materials 261. München: LINCOM
  Europa. [V, APiCS bibliography]
- Kunzmann, Janika. 2022. Review of Meeuwis 2020. *Afrikanistik-Aegyptologie-Online* 2022.
  https://doi.org/10.18716/ojs/aaeo/2022_3485 [V, read in full] The source for what each
  chapter of Meeuwis 2020 covers.
- Meeuwis, Michael. 2013. "Lingala structure dataset." In Michaelis, Susanne Maria, Philippe
  Maurer, Martin Haspelmath & Magnus Huber (eds.), *Atlas of Pidgin and Creole Language
  Structures Online (APiCS)*, dataset 60. https://apics-online.info/contributions/60.
  CC BY 4.0.
  - [V] Read through the CLDF export (github.com/cldf-datasets/apics), for the Kinshasa
    default lect: feature values and comments for F2–F7, F9–F13, F17–F19, F21–F23, F25,
    F28, F32–F33, F35, F37–F48, F50–F51, F55–F57, F60–F62, F64–F65, F69–F71, F73–F81,
    F87, F89–F94, F95–F98, F100–F105, F107, F112–F113, F118–F121, F129, F183, F195–F196,
    F231–243, F254, F259 and F315–F335.
  - The year 2013 and the companion survey chapter in *The Survey of Pidgin and Creole
    Languages*, vol. 3 (Oxford University Press) are [I].
- Brisard, Frank & Michael Meeuwis. 2009. "Present and perfect in Bantu: The case of Lingála."
  *Journal of African Languages and Linguistics* 30: 21–43. [V, APiCS bibliography; the
  argument as summarised in APiCS F51]
- Meeuwis, Michael. 1995. "The Lingala tenses: A reappraisal." *Afrikanistische
  Arbeitspapiere* 43: 97–118. [V, APiCS bibliography; content not read]
- Meeuwis, Michael. 1997. "Imminence and volition in Lingala grammar." *Annales Aequatoria*
  18: 529–544. [V, APiCS bibliography; content not read]
- Meeuwis, Michael. 2001. "Tense and aspect in Lingala, and Lingala's history: Some feedback on
  Nurse." *Afrikanistische Arbeitspapiere* 67: 145–168. [V, APiCS bibliography]
- Meeuwis, Michael & Jan Blommaert. 1994. "The 'Markedness Model' and the absence of society:
  Remarks on codeswitching." *Multilingua* 13(4): 387–423. [V, citation]
- Meeuwis, Michael & Jan Blommaert. 1998. "A monolectal view of code-switching: Layered
  code-switching among Zairians in Belgium." In Peter Auer (ed.), *Code-Switching in
  Conversation: Language, Interaction and Identity*, 76–99. London: Routledge. [V, APiCS
  bibliography]
- Bokamba, Eyamba G. 1988. "Code-mixing, language variation, and linguistic theory: Evidence
  from Bantu languages." *Lingua* 76(1): 21–62. doi:10.1016/0024-3841(88)90017-4. [V,
  citation; Lingala–French and Swahili–English]
- Guthrie, Malcolm & John F. Carrington. 1988. *Lingala: Grammar and Dictionary.*
  London/Didcot: Baptist Missionary Society. 238 pp. ISBN 0-901733-08-3. [V, citation]
  Revises the 1939 French and 1935 English editions. A north-western, missionary-standard
  orientation is likely [I].
- Redden, James E., F. Bongo and associates. 1963. *Lingala Basic Course.* Washington, DC:
  Foreign Service Institute. [V, catalogue and front matter] A US government work, likely
  public domain in the US [I, `language-expansion.md`].
- Bokamba, Eyamba G. & Molingo Virginie Bokamba. 2004. *Tósolola na Lingála: Let's Speak
  Lingala.* ISBN 978-0-9679587-7-4. 492 pp. Publisher given as NALRC Press by the ISBN
  listing and as University of Illinois Press by the author's faculty page; to confirm.
  Described as the first Lingala textbook with a functional-notional syllabus [V, listing]. The
  closest thing to a communicative Lingala syllabus that I found; **§2 should be compared against
  it** (§2.9).
- Council of Europe. 2020. *CEFR Companion Volume.* As cited in `curriculum-map.md` §11. All
  can-do statements here are paraphrases adapted by me.

**Data**
- WAXAL: Diack et al., arXiv:2602.02734, Table 3 [V]. Dataset `google/WaxalNLP`: card,
  per-provider licence table, `lin_asr` sizes from the datasets-server API and
  `data/ASR_v2/metadata/split_comparison.csv` [V].
- FLEURS: `google/fleurs`, licence from the Hugging Face API (cc-by-4.0) [V].
- BibleTTS: https://masakhane-io.github.io/bibleTTS [V].
- FineWeb-2: `HuggingFaceFW/fineweb-2`, config `lin_Latn`. Size from the datasets-server
  API; ODC-By 1.0 and Common Crawl terms from the card; domain sample from the first 53 rows
  [V/M].
- NLLB: `allenai/nllb` card, licensing section [V]. OPUS sizes from `language-expansion.md`.
- MasakhaNEWS `masakhane/masakhanews` (`lin`, 870 rows, AFL-3.0 tag); Belebele
  `facebook/belebele` (`lin_Latn`, CC-BY-SA 4.0); Google SMOL `google/smol` (`smolsent__en_ln`,
  `smoldoc__en_ln`, `gatitos__en_ln`, CC-BY 4.0); Glot500 `cis-lmu/Glot500`; CC-100 card tag
  "unknown" [V, Hugging Face API].
- VOA Lingala launch: USAGM press release (November 2018) [V, search summary]; 2025 shutdown:
  press reports [V, search summary].

**Vendors**
- ElevenLabs models (Lingala in Eleven v4, v4 Turbo, v3, v3 Conversational):
  https://elevenlabs.io/docs/models.md [V].
- ElevenLabs speech to text (Lingala `lin` listed, in no accuracy bucket):
  https://elevenlabs.io/docs/capabilities/speech-to-text [V].
- ElevenLabs API pricing (v4 and v3 $0.08, v4 Turbo and v3 Conversational $0.04 per 1,000
  characters; Scribe v3 batch $0.20 per hour): https://elevenlabs.io/pricing/api [V].
- Other ASR vendors as in `language-expansion.md` §6.

**ASR models, recipes and results** (added for §4)
- Diack et al. 2026, WAXAL, arXiv:2602.02734 [V].
  - Lingala ASR baselines on the v2 test: zero-shot and fine-tuned WER and CER for Gemma-3n-E2B,
    Whisper-large-v3 and MMS-1B-all.
  - Training settings: Whisper lr 1e-5, batch 32, ≤ 20,000 steps; MMS adapters
    re-initialised, lr 1e-3, ≤ 1,500 steps; H100s.
- Nahabwe, A., S. Kagumire, D. Musinguzi, B. Beijuka, J. M. Kyagaba, P. Nabende, A. Katumba &
  J. Nakatumba-Nabende. 2025. "Benchmarking Automatic Speech Recognition Models for African
  Languages." arXiv:2512.10968 [V].
  - Lingala WER and CER by training hours for XLS-R, w2v-BERT, Whisper and MMS, with and
    without an n-gram LM.
  - Batch 64, lr 1e-5 to 1e-3 per language, early stopping patience 10.
  - The Lingala test set was not identified in what I read.
- `waxal-benchmarking/mms-300m-waxal-lin` model card (WER 42.6%, CER 18.9%, CC-BY-NC) [V],
  citing "The WAXAL ASR Benchmark", arXiv:2606.02375 [V, citation only].
- von Platen, P. "Fine-tuning MMS Adapter Models for Multi-Lingual ASR." Hugging Face blog,
  https://huggingface.co/blog/mms_adapters [V]. The adapter recipe: `freeze_base_model`,
  adapter-only training of about 2.5M parameters, lr 1e-3, batch 32, 4 epochs, warmup 100,
  saved as `adapter.<lang>.safetensors`.
- von Platen, P. "Fine-Tune XLSR-Wav2Vec2 for low-resource ASR with Transformers."
  https://huggingface.co/blog/fine-tune-xlsr-wav2vec2 [V]. XLS-R settings: lr 3e-4, batch 32,
  30 epochs, `mask_time_prob` 0.05, dropouts 0.
- Hugging Face. "Fine-Tune W2V2-Bert for low-resource ASR."
  https://huggingface.co/blog/fine-tune-w2v2-bert [V]. lr 5e-5, batch 32, 10 epochs,
  `add_adapter`; Mongolian WER 32.4% against Whisper-large-v3's 33.3%.
- `facebook/mms-1b-all`: `vocab.json` (Lingala character set) and `adapter.lin.safetensors`
  (9,054,748 bytes) [V]. Model licences from Hugging Face tags [V]:
  - `facebook/wav2vec2-xls-r-300m` and `-1b`: Apache-2.0;
  - `facebook/w2v-bert-2.0`: MIT;
  - `openai/whisper-large-v3`: Apache-2.0;
  - `openai/whisper-large-v3-turbo`: MIT;
  - `facebook/mms-300m`, `mms-1b`, `mms-1b-all`: CC-BY-NC-4.0.
- Park, D. S. et al. 2020. "Improved Noisy Student Training for Automatic Speech Recognition."
  Interspeech 2020 [I, recalled; not re-read].
- RunPod GPU pricing, https://www.runpod.io/pricing, read 7 December 2026 [V].

**TTS** (added for §3.3)
- Meta MMS-TTS language list: https://dl.fbaipublicfiles.com/mms/tts/all-tts-languages.html.
  1,144 entries read; no Lingala; `lin.tar.gz` returns 403 [V].
- fairseq MMS README (TTS download layout, full checkpoints, pointer to
  `ylacombe/finetune-hf-vits`) [V].
- Community model `khof312/mms-tts-lin`: card tags `mms-tts-swh`, `dataset:google/fleurs`; no
  licence [V].

**Native text and LLMs** (added for §5)
- MADLAD-400 (`allenai/MADLAD-400`), `data/ln` file sizes; the card's licence statements [V].
- CC-100 `ln.txt.xz` size from data.statmt.org [V].
- Glot500 `lin_Latn` file size [V].
- Radio Okapi, https://www.radiookapi.net/journal-lingala and journal pages with MP3 files,
  read 7 December 2026 [V].
- Open-LLM licences from Hugging Face tags [V]:
  - Qwen3-8B, Qwen3-14B, Qwen2.5-7B-Instruct, Mistral-Small-3.1-24B-Instruct-2503, Aya-101:
    Apache-2.0;
  - Gemma 3: Gemma terms;
  - Llama 3.1 8B: Llama 3.1 licence;
  - Aya Expanse 8B: CC-BY-NC-4.0.

**Learning time** (added for §7)
- U.S. Department of State, "Foreign Language Training" (FSI's experience with language
  learning; category table). Archived copy, UNT Libraries web archive, capture of 5 January
  2021:
  https://webarchive.library.unt.edu/web/20210105072258/https://www.state.gov/foreign-language-training
  [V, read in full]. The live page returned 403 from this environment.
- WAXAL Lingala transcripts, 800 rows sampled through the datasets-server API, for the French
  share in §7.3 [M]. French word list: FrequencyWords `fr_50k` (CC-BY-SA), used for measurement
  only.

**Repository documents relied on**
- `docs/language-expansion.md`: measured numbers, costs, gates and §4.4.
- `docs/curriculum-map.md`: structure, templates and §10 tags.
- `docs/redesign-pass3-notes.md`: language scope, switches, mastery and captions.
- `docs/vocabulary-frequency-plan.md`: the server-only rank rule.
- `ios/FluentFrenchIOS/Models/ConceptTaxonomy.swift`, `Models.swift` (`GapCategory`) and
  `TargetLanguageConfig.swift`.
- `ios/FluentFrenchIOS/Services/AnswerGrader.swift` and `SceneJudge.swift`.
- `ios/tools/language-readiness/`.
