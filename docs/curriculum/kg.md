# Kikongo ya Leta / Kituba (kg): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids of
its §1. Each concept was worked backwards from a can-do to what Kikongo ya Leta needs to do it:
the noun prefixes without agreement, the invariant copula *kele*, the tense and aspect particles
(*ke*, *me*, *ta*/*ata*, *-aka*, *vandaka*), clause-final *ve*, the linker *ya*, relative clauses
with *ya*, the derived verbs (*-il-*, *-ana*, *-is-*, *-ama*), unwritten tone, the prenasalised
word starts, and the French and Lingala mixing of real speech. It is not a translation of the
French map. Claude drafted it from the APiCS Kikongo-Kituba dataset (read today), corpus counts
made today and general knowledge; no native speaker or Kituba linguist has reviewed it, and it
says so concept by concept.

**Launch level.** Written for **full launch level** (no beta label, content as immersive as French
or Spanish), the level the owner asked about on 8 December 2026. Whether Kikongo launches at that
level is an owner decision; `docs/languages/kg.md` gives the evidence and the gaps, and its
verdict is that full launch is not feasible without an own voice and own speech recognition.

**Owner constraint applied: no native or volunteer reviewer panel.** This map relies on
attestation (a form counts only if it appears in APiCS, FLORES-200, the Kituba web text counted
here or Okiri's own caption corpus), automated checks (`launch-languages.md` §4.3) and, where a
check genuinely needs a human, **one paid professional Kituba linguist for a bounded one-off
review**, proposed as an owner decision in `docs/languages/kg.md` §7.3. It is not assumed here.

**The file code.** The file code is `kg` (ISO 639-1 for Kongo), as the owner set it. The variety
taught is Kituba, whose ISO 639-3 codes are `ktu` (DRC) and `mkw` (Republic of the Congo). The
locale metadata should say `ktu`, so that vendors and datasets are matched correctly
(`docs/languages/kg.md` §1, judgement call 1).

**Evidence tags.**
- **[V: APiCS 58-n]** checked today against the APiCS Kikongo-Kituba structure dataset (Mufwene
  2013, CLDF release), where *n* is the example number. These are published, glossed forms from the
  Bandundu area. They are the strongest evidence in this file.
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[V-att: source]** the form occurs today in native Kituba text: FLORES-200 `kon_Latn` (2,009
  sentences, which this study found to be Kituba, not Kongo), Radio Okapi Kikongo bulletins, the
  Kongo Wikipedia (also written mostly in Kituba), or FineWeb-2. The form is real usage; the gloss
  and the analysis are still [I].
- **[M]** counted here (frequency counts on FLORES-200 and FineWeb-2 text).
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine; **(verify)** marks a specific
  claim to check first.
- **Every Kituba form without [V: APiCS], [V-att] or [M] is [I].** Forms are kept minimal (words,
  particles and short APiCS sentences), never invented dialogue presented as authoritative.

---

## Dialect, orthography and the code-switching decision

**Variety taught: Kikongo ya Leta (Kituba) as spoken in western DRC**, the lingua franca of Kongo
Central, Kinshasa's Kongo-speaking quarters, Kwilu and Kwango, and the variety of Radio Okapi's
and RTNC's "Kikongo" news [V: Radio Okapi Journal kikongo, read today; APiCS 58]. APiCS describes
Kituba as spoken by over 10 million people in Bas-Congo and Bandundu (DRC) and the south of the
Republic of the Congo, lexified by Kimanyanga (a Kongo language), and used in elementary school, on
radio and TV, in church and in lower courts [V: APiCS 58 language description and features
309–324]. Okiri calls it **"Kikongo (Kikongo ya Leta)"** in the app, with "Kituba" and
"Munukutuba" as search names *(judgement; owner decision in the brief, §1)*.

**Why this variety and not a Kongo language** (the full comparison is in `docs/languages/kg.md` §1):
- **Speakers and reach:** Kituba is the regional lingua franca; the Kongo languages (Kisikongo,
  Kimanianga, Kintandu, Kiyombe, Kilari and others) have about 6 million L1 speakers split across
  varieties that are not all mutually intelligible [V, secondary: Wikipedia, Kongo language].
- **Data and tools:** FLORES-200 `kon_Latn` (so NLLB's "Kongo" scores too), the Kongo
  Wikipedia and FineWeb-2 `kng_Latn` (2.15M words) are Kituba [M: this study]; Google Cloud
  Translation lists Kituba as `ktu` and no Kongo code [V]; the 174 h "Kikongo" radio corpus comes
  from DRC radio archives and is probably Kituba [I]. The Kongo languages have about 1.1M words of
  FineWeb-2 text, over 90% of it Jehovah's Witness pages, plus 0.4M words in MADLAD-400 [M].
- **Learnability and checkability:** Kituba has no noun-class agreement, an invariant copula and
  particle-based tenses [V: APiCS], so generated text is easier to check automatically.
- **It pairs with the Lingala pilot:** the same country, the same broadcasters (Radio Okapi runs
  daily bulletins in both), the same French contact.

**Accepted in grading and labelled in content, not required:**
- **Munukutuba (Republic of the Congo)** forms and words; APiCS reports a larger gap between the
  DRC and Congo-Brazzaville varieties than inside the DRC, but no loss of intelligibility
  [V: APiCS features 328–329]. Named at B2 (`regional-lexicon-kg`).
- **Spelling variants found in real text**, folded by the grader: *kele*/*ikele*, *mpi*/*mpe*,
  *sambu*/*samu*, *nkento*/*nketo*, *nsi*/*insi*, *yo*/*yau*, *ta*/*ata* [M: all occur in FLORES-200
  or FineWeb-2 counts]; western *z* and *v* for *s* and *f* (*masa*/*maza*) [V: APiCS feature 327].
- **French words** that natives use (numbers above ten, school, admin, technology), and **Lingala
  words** in Kinshasa speech (`french-lingala-mixing`, A2).

**Recognition only:** the Kongo languages (`kongo-forms-recognition`, B2), Bible and hymn
language (`church-register-recognition`, C1), youth and city slang, strong language, regional
accents. **Not taught:** Kisikongo or any other Kongo language as a productive variety. A separate
Angolan Kikongo course is a later owner decision (`docs/languages/kg.md` §1).

**Orthography: the Latin alphabet as used in DRC schools, newspapers' Kituba pages and Radio
Okapi** [I]. What it means for Okiri:
- **No tone marks** in ordinary writing. FLORES-200 `kon_Latn` and the Radio Okapi bulletins write
  none [M]; APiCS marks tone only in phonetic examples [V]. Some Kongo Wikipedia articles use
  circumflexes (*Kôngo*, *Mbânza*) [V-att: Kongo Wikipedia via FineWeb-2]; the grader folds them.
- **y** writes the glide [V: APiCS feature 218]; there is no *h* in native words [V: APiCS
  feature 130].
- **Word division** follows FLORES-200 and Radio Okapi: tense particles are separate words (*ke*,
  *me*, *ta*), the past is a suffix (*-aka*), *ba-* is joined to French nouns (*ba civils* and
  *bacivils* both occur) [V-att: Radio Okapi]. The grader folds a space after *ba*.
- **Okiri's own text** uses the FLORES and Radio Okapi spellings *(judgement)*: *kele* in formal
  items, *ke* elsewhere; *mpi*; *sambu*; *nkento*.

**Code-switching: taught as real usage, with these rules** *(judgement)*:
1. **Frequency decides.** Where Kituba speakers normally use the French word (prices, clock times,
   school, offices, phones), Okiri teaches it that way and says so [V: APiCS feature 335 on
   French mixing among educated speakers].
2. **Kituba grammar carries the sentence.** French and Lingala words sit in the Kituba frame
   (particles, *ya*, *ve*). Learners are never required to insert French, and pure Kituba is never
   marked wrong.
3. **Register is taught explicitly:** A2 `french-lingala-mixing`, B2
   `code-switching-awareness-kg`, C1 `register-switching` and `youth-and-city-slang-kg`, C2
   `social-meaning-of-variation`.
4. **Captions and grading.** Feed captions keep French and Lingala spans as spoken and tag them
   (`launch-languages.md` §2.5). Tap-to-learn targets Kituba words; French spans are not counted
   as Kituba vocabulary.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below). French and
Portuguese speakers matter most: the Congolese diaspora in France and Belgium, and Angolans in
Portugal and Angola.

**Heritage learners.** Many learners will be heritage speakers of Congolese families in Belgium,
France and the UK who understand Lingala and some Kituba, or Angolans who know Kisikongo words.
They should place in through a level check, not start at A1 (judgement call 9). Angolan
heritage learners must be told plainly, before they start, that this is Kikongo ya Leta, not
Kisikongo (`docs/languages/kg.md` §1 and §6).

**Reference descriptions.** No CEFR reference description exists for Kituba that I know of [I].
The ordering rests on:
- **Muf13:** Mufwene, S. S. (2013), "Kikongo-Kituba", in Michaelis et al. (eds.), *The Survey of
  Pidgin and Creole Languages*, Vol. III, OUP; and the **APiCS Online structure dataset 58**,
  read today in its CLDF release (values and 181 glossed examples) [V].
- **Feh66:** Fehderau, H. W. (1966), *The Origin and Development of Kituba*, PhD thesis, Cornell
  (dialects; cited through APiCS feature 328) [V, secondary; text not read].
- **Muf97:** Mufwene, S. S. (1997), on Kituba regional variation (cited through APiCS) [I].
- **Laman 1936:** Laman, K. E., *Dictionnaire kikongo-français*, Brussels (Kongo languages; for
  `kongo-forms-recognition`) [V: bibliographic details via Glottolog; content I].
- **Attested forms:** FLORES-200 `kon_Latn` dev and devtest, Radio Okapi Kikongo bulletins and the
  Kongo Wikipedia (both through FineWeb-2), counted today [M].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 18 | 15 | 10 | 5 | 2 | 1 | 51 |
| Vocabulary | 14 | 10 | 8 | 7 | 5 | 2 | 46 |
| Pronunciation | 6 | 3 | 1 | 1 | 1 | 2 | 14 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 3 | 4 | 2 | 2 | 5 | 3 | 19 |
| **All concepts** | 46 | 37 | 32 | 25 | 22 | 15 | 177 |
| **Counted for level-up** (excluding pronunciation, D8) | 40 | 34 | 31 | 24 | 21 | 13 | 163 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets, introduces self and family, buys at the market, asks *ikwa*, with ke, me, -aka and ve | Talks about the past, habits and plans; future, was doing, can and must, relatives with *ya*, verb chains | Independent on familiar topics: if, when, because, reported speech, focus with *si*; follows slow radio | Follows radio and TV news, comedy and drama; argues and hedges; knows DRC and Brazzaville words; recognises Kongo forms | Fluent: proverbs, folk tales, church and broadcast registers, irony, slang recognised | Understands everything, including Kongo-coloured hymn language and every regional accent; mediates between Kituba, Kongo, French and Portuguese speakers |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~800 | ~1,600 | ~2,500 | ~4,000 | ~6,000 | ~8,000+ |
| **Feed media the learner can follow** | Learner channels, children's songs, slow vlogs with strong visuals | Simple interviews, cooking, church announcements, slow songs with lyrics | Radio Okapi and RTNC bulletins read slowly, simple theatre and films | Radio Okapi and RTNC at normal speed, Kituba films and theatre, talk | Comedy, sermons, folklore songs (*kintueni*), proverbs | Anything: fast street talk, Kongo-language songs and hymns, rural radio |

**Total:** 177 concepts. Grammar is front-loaded but light: Kituba has no agreement, no
articles, one copula and particle tenses [V: APiCS], so 51 grammar concepts suffice, fewer than
in Somali (73) or isiZulu. From B2 the map leans on register, regional variation and phrasing, as
the creole maps (`ht`, `jam`, `kea`) do *(judgement)*.

**Shared ids moved, kept or left out.**
- **Moved to A2:** `colors-vocab`. Kituba has only a few colour words and describes most colours
  by comparison (the colour of cassava leaves for green) [V: APiCS feature 116, 58-143], which
  needs `connective-ya`.
- **Kept:** `question-intonation` (A1); yes/no questions can be marked by intonation alone [I] or
  by the initial *nki* [V: APiCS 58-128].
- **Left out:** none.
- **Kituba-specific additions** (examples): `copula-kele-ke`, `have-ke-na`, `negation-final-ve`,
  `connective-ya`, `future-ta-ata`, `narrative-bare-verb`, `serial-verbs-baka`, `focus-cleft-si`,
  `stative-ama-forms`, `bulletin-grammar`, `kongo-forms-recognition`, `na-tone-pairs`,
  `prenasalised-onsets`, `french-loan-layer-kg`, `lingala-kituba-cognates`,
  `kikongo-ya-leta-awareness`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the market (*zandu*), a small shop, church, a taxi or bus stop in Matadi, Kinshasa or
  Pointe-Noire;
- money: Congolese francs (DRC) or CFA francs (Republic of the Congo); prices are often said in
  French [I];
- people: addressing elders as *tata* and *mama*, peers as *mpangi*;
- for diaspora learners: a family visit, a funeral gathering, a family WhatsApp group.

**Concepts (46)**
- Grammar (18): `noun-prefix-plurals-kg`, `personal-pronouns-kg`, `copula-kele-ke`, `locative-ke-na`, `have-ke-na`, `present-progressive-ke`, `perfect-me`, `past-aka`, `negation-final-ve`, `question-words-kg`, `yes-no-questions-kg`, `connective-ya`, `possessive-na-pronoun`, `demonstratives-yayi-yina`, `numbers-after-noun`, `imperative-kg`, `conjunction-na-ye`, `infinitive-ku`
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`
- Pronunciation (6): `five-vowels-kg`, `prenasalised-onsets`, `open-syllables-kg`, `penultimate-stress-tone`, `alphabet-and-spelling-aloud`, `question-intonation`
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`
- Register (3): `greetings-politeness`, `kin-address-terms-kg`, `kikongo-ya-leta-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `noun-prefix-plurals-kg` | grammar | Nouns come in singular and plural prefix pairs (mu-/ba-, di-/ma-, ki-/bi-, lu-/n-); many nouns simply add ba- (and ba- + a name means that person and their group); the prefix never spreads to other words, so there is no agreement | *muntu*/*bantu*, *diboko*/*maboko*, *nkento*/*bankento* [V: APiCS 58-31, 58-135] | — | APiCS 58 [V] |
| `personal-pronouns-kg` | grammar | mono, nge, yandi, beto, beno, bo, with yo for things (singular and plural); one form for subject and object, no polite you, no inclusive or exclusive we, and the subject pronoun is not dropped | *mono*, *nge*, *yandi*, *beto*, *beno*, *bo*, *yo* [V: APiCS features 13, 15, 18, 25, 62] | — | APiCS 58 [V] |
| `copula-kele-ke` | grammar | One invariant verb be for every person: kele, shortened to ke in speech, and written ikele in some news text; used before nouns, qualities and places | *Mono ke longi.* 'I am a teacher' [V: APiCS 58-96]; *ikele* [V-att: Radio Okapi, FineWeb-2] | `personal-pronouns-kg` | APiCS 58 [V] |
| `locative-ke-na` | grammar | Being somewhere with ke(le) + na + place; na is the all-purpose linker for at, in, to and from | *Beto ke na nzo.* 'We are at home' [V: APiCS 58-99] | `copula-kele-ke` | APiCS 58 [V] |
| `have-ke-na` | grammar | Possession is be with: ke(le) na + noun; there is no separate verb have | *Mono ke na mukanda yina.* 'I have that book' [V: APiCS 58-44] | `copula-kele-ke` | APiCS 58 [V] |
| `present-progressive-ke` | grammar | ke(le) before the verb for what is happening now and for general present statements; the commonest verb frame in speech and news | *Yandi ke dia.* 'He/she is eating' [V: APiCS 58-65] | `copula-kele-ke` | APiCS 58 [V] |
| `perfect-me` | grammar | me (full form mene) before the verb for what has just happened or has happened (has come, has eaten); me dominates in writing, mene is heard in speech | *Yandi me kwenda.* 'He/she has gone' [V: APiCS 58-56] | `personal-pronouns-kg` | APiCS 58 [V] |
| `past-aka` | grammar | The past suffix -aka on the verb for completed past events, the form for telling what you did | *Yandi kwendaka.* 'He/she went' [V: APiCS 58-59] | `personal-pronouns-kg` | APiCS 58 [V] |
| `negation-final-ve` | grammar | Negation is the particle ve, usually at the end of the clause after the object; the verb form does not change | *Yandi ke dia ve.* [V: APiCS 58-66]; *Mono kwendaka ve.* [V: APiCS 58-124] | `present-progressive-ke` | APiCS 58 [V] |
| `question-words-kg` | grammar | (i)nki (what), nani (who), wapi (where), ikwa (how many, how much) and nki mutindu (how); they stay where the answer would go instead of moving to the front | *Nge me mona nki?* [V: APiCS 58-15]; *Nge me kwenda wapi?* [V: APiCS 58-22]; *inki*, *ikwa* [V-att: FineWeb-2] | `present-progressive-ke` | APiCS 58 [V] |
| `yes-no-questions-kg` | grammar | A statement with rising intonation, or with the question word nki at the front; answers with ee or ve (verify the yes form) | *Nki yandi me kwisa?* 'Has he/she come?' [V: APiCS 58-128] | `present-progressive-ke` | APiCS 58 [V] |
| `connective-ya` | grammar | ya joins a noun to what follows it: an owner (Peter's child), a quality (a strong person), a material or a purpose; Kituba has few true adjectives, so ya + noun does most describing | *mwana ya Petelo* [V: APiCS 58-4]; *muntu ya ngolo* [V: APiCS 58-5] | `noun-prefix-plurals-kg` | APiCS 58 [V] |
| `possessive-na-pronoun` | grammar | Possessive pronouns are na + the ordinary pronoun after the noun (my child, our child); ya is used with names and nouns | *mwana na mono* 'my child' [V: APiCS 58-3] | `connective-ya`, `personal-pronouns-kg` | APiCS 58 [V] |
| `demonstratives-yayi-yina` | grammar | yayi (this, near) and yina (that, far) follow the noun and do not change for plural; they also do the work of the, which Kituba does not have | *muntu yayi*, *bantu yina* [V: APiCS 58-38, 58-39] | `noun-prefix-plurals-kg` | APiCS 58 [V] |
| `numbers-after-noun` | grammar | Numbers follow the noun, and the noun is plural from two up; mosi after a noun means a or one | *bantu zole* [V: APiCS 58-10]; *muntu mosi* [V: APiCS 58-40] | `noun-prefix-plurals-kg` | APiCS 58 [V] |
| `imperative-kg` | grammar | The bare verb is the command; Don't is the command + ve; softened with address terms and politeness words | *Kwenda!* [V: APiCS 58-76]; *Kwenda ve!* [V: APiCS 58-73] | `personal-pronouns-kg` | APiCS 58 [V] |
| `conjunction-na-ye` | grammar | na joins nouns (and, with: a high-tone na for and, a low-tone na for with) and ye joins clauses; mpi means also, and also links clauses in writing | *Petelo ná Maria* [V: APiCS 58-94]; *ye* [V: APiCS 58-95]; *mpi* [V-att: FLORES] | `personal-pronouns-kg` | APiCS 58 [V] |
| `infinitive-ku` | grammar | Dictionary verbs carry ku- (kudia, kusala, kwenda); the bare stem is used after tense markers, and the ku- form after verbs like zola and after ke when the action is ongoing | *Yandi kele (ku)dia.* [V: APiCS 58-61]; *kusala* [V-att: FLORES] | `noun-prefix-plurals-kg` | APiCS 58 [V] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, things and daily life, with their singular and plural prefixes | — | — | CEFR; frequency counts [M] |
| `numbers-time` | vocabulary | Numbers in Kituba (mosi to kumi, nkama, funda) and in French, which most people use for prices, phone numbers and clock times; dates and times of day | *mosi*, *zole*, *tatu*, *iya*, *tanu*, *kumi* [V-att: FLORES, Radio Okapi] | — | CEFR; frequency counts [M] |
| `family-vocab` | vocabulary | Close and extended family: tata, mama, mpangi (sibling), mwana, bakala, nkento, and the elder and younger sibling terms | *tata*, *mama*, *mpangi*, *mwana* [V-att: FineWeb-2] | — | CEFR; frequency counts [M] |
| `food-drink-vocab` | vocabulary | Everyday food and drink: cassava, fufu, fish, cassava leaves, beans, bread, water, and the words of a market stall | *madia*, *mbisi*, *saka-saka* [V: APiCS 58-35, 58-70] | — | CEFR; frequency counts [M] |
| `home-vocab` | vocabulary | House, rooms, yard and everyday objects | — | — | CEFR; frequency counts [M] |
| `body-vocab` | vocabulary | Body parts; diboko covers both hand and arm, and musapi covers finger and toe | *diboko*, *musapi* [V: APiCS 58-135, 58-136] | — | CEFR; frequency counts [M] |
| `clothing-vocab` | vocabulary | Everyday clothes and the wrap cloth (liputa, French pagne) | — | — | CEFR; frequency counts [M] |
| `weather-vocab` | vocabulary | Sun, heat, rain and cold, in the be + verb frame (the rain is falling, the sun is strong) | *Mvula ke noka.* 'It is raining' [V: APiCS 58-86] | `present-progressive-ke` | CEFR; frequency counts [M] |
| `places-town-vocab` | vocabulary | Market, church, school, hospital, shop, bus stop and village, as on signs and in town | *zandu*, *nzo-nkanda* [V-att: FineWeb-2] | — | CEFR; frequency counts [M] |
| `directions-vocab` | vocabulary | Left, right, in front, behind, inside and near, built from place nouns + ya | — | `locative-ke-na` | CEFR; frequency counts [M] |
| `jobs-vocab` | vocabulary | Naming jobs, including the French loans used for many of them | — | — | CEFR; frequency counts [M] |
| `days-months-seasons` | vocabulary | Today, tomorrow, yesterday, the week, months (ngonda) and the rainy and dry seasons; weekday names are often French | *bubu*, *mbasi*, *mazono*, *ngonda* [V-att: FLORES, FineWeb-2] | `numbers-time` | CEFR; frequency counts [M] |
| `common-adjectives` | vocabulary | The most frequent describing words (good, big, small, new, beautiful), most used with ya or after ke | *mbote*, *nene*, *fioti*, *kitoko* [V-att: FLORES] | `connective-ya` | CEFR; frequency counts [M] |
| `common-verbs` | vocabulary | The most frequent verbs, learnt in the ku- form with the stem used after tense markers | *kusala*, *kuzaba*, *kutuba*, *kwenda* [V-att: FLORES] | `infinitive-ku` | CEFR; frequency counts [M] |
| `five-vowels-kg` | pronunciation | Five vowels a, e, i, o, u, each pronounced fully and the same way in every position; no reduced vowels and no nasal vowels | — | — | APiCS features 121-123 [V] |
| `prenasalised-onsets` | pronunciation | Words often begin with a nasal + consonant (mb, mp, nd, nt, ng, nk, ns, nz); the nasal is not a separate syllable; English, Spanish and Portuguese speakers add a vowel before it | *mbote*, *nzo*, *nkento*, *ntangu* [V-att: FLORES] | `five-vowels-kg` | APiCS 58 [V]; [I] |
| `open-syllables-kg` | pronunciation | No syllable ends in a consonant; French loans gain vowels (kalasi, lupitalu) and learners must not clip final vowels | *lupitalu* [V-att: FLORES] | `five-vowels-kg` | APiCS feature 119 [V] |
| `penultimate-stress-tone` | pronunciation | Most words carry a high tone (heard as stress) on the next-to-last syllable; some words have other tone patterns; tone is not written and is modelled, not scored, at launch | *malembe* (LHL) [V: APiCS 58-151] | `five-vowels-kg` | APiCS feature 120 [V] |
| `alphabet-and-spelling-aloud` | pronunciation | The Latin alphabet as used in DRC schools: y for the glide, no h in native words, French letter names when spelling a name aloud | — | `five-vowels-kg` | APiCS feature 218 [V]; [I] |
| `question-intonation` | pronunciation | A rise at the end turns a statement into a yes/no question; question-word questions keep a falling end | — | `yes-no-questions-kg` | [I] |
| `introducing-yourself` | phrasing | Name (zina na mono), where you are from and live, your work and the languages you speak | *zina na mono* [I] | `copula-kele-ke`, `locative-ke-na`, `greetings-politeness` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like, love or want with zola + noun or verb, and what you do not like with ve | *Mono zola yandi.* [V: APiCS 58-78] | `present-progressive-ke`, `negation-final-ve` | CEFR |
| `everyday-transactions` | phrasing | Buying at the market, asking the price (ntalu, ikwa), paying in Congolese or CFA francs, and taking a taxi or bus | *ntalu* [V-att: FLORES] | `numbers-time`, `question-words-kg`, `demonstratives-yayi-yina` | CEFR |
| `simple-online-posts` | phrasing | Short posts and reactions about what you did and liked, greetings in a family WhatsApp group, and a simple form | — | `past-aka`, `likes-and-dislikes` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, price, place or time from a sign or another person, for example between a French-speaking and a Kituba-speaking relative | — | `numbers-time` | CEFR |
| `greetings-politeness` | register | Greeting before any request, the how-are-you exchange, thanks and leave-taking; mbote is the all-purpose greeting, matondo the thanks heard in Kituba areas (French merci is common too) | *mbote* [V: APiCS 58-181]; *matondo* [V-att: FineWeb-2] | — | APiCS 58 [V]; [I] |
| `kin-address-terms-kg` | register | There is no polite you, so respect comes from address terms: tata and mama for older men and women, mpangi for peers, mbuta for an elder, and titles; they are used alone, with no vocative word | *tata*, *mama*, *mpangi*, *mbuta* [V-att: FineWeb-2] | `family-vocab`, `greetings-politeness` | APiCS features 18, 107 [V] |
| `kikongo-ya-leta-awareness` | register | Okiri teaches Kikongo ya Leta (Kituba), the lingua franca of western DRC and southern Congo-Brazzaville; Munukutuba forms are accepted; the Kongo languages (Kisikongo, Kimanianga, Kintandu, Kiyombe, Kilari) are related but separate; Lingala and French are heard alongside | — | — | APiCS 58 [V]; Wikipedia [V, secondary] |

**Placement.**
- **Four tense frames at A1** (*ke* + verb, *me* + verb, verb + *-aka*, and *ve*) *(judgement)*.
  They are separate particles and one suffix with no person agreement [V: APiCS 58-56 to 58-66],
  so they cost little, and `cando.a1.online` asks for what the learner did.
- **`connective-ya` is A1** because Kituba describes and possesses almost everything with *ya*
  (Kituba has "really no adjectives" [V: APiCS feature 3]). It is the most frequent word in the
  FLORES-200 text (7,294 of 53,112 tokens) [M].
- **Pronunciation is light** (six concepts): five plain vowels and open syllables are easy; the
  work is in the *mb*, *nd*, *nk*, *nz* word starts. Tone is modelled, not scored (D8).
- **`kikongo-ya-leta-awareness` is A1** so learners, especially Angolan heritage learners, know
  from the first lesson which Kikongo this is.

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** mobile money, taxis and boats, the
clinic and pharmacy, church, weddings and mourning gatherings (*matanga*).

**Concepts (37)**
- Grammar (15): `future-ta-ata`, `past-progressive-vandaka`, `habitual-aka`, `narrative-bare-verb`, `modals-lenda-fwete`, `want-someone-to-zola`, `comparison-luta`, `relative-ya`, `complementiser-nde`, `applicative-ila`, `reciprocal-ana`, `reflexive-mosi`, `serial-verbs-baka`, `reduplication-kg`, `ordinal-numbers-ya`
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `colors-vocab`, `french-loan-layer-kg`
- Pronunciation (3): `na-tone-pairs`, `regional-s-z-f-v`, `loan-adaptation-kg`
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`
- Register (4): `polite-requests`, `informal-messages`, `occasion-formulas-kg`, `french-lingala-mixing`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `future-ta-ata` | grammar | ta (or ata, by region and speaker) before the verb for the future and for plans; the two forms are accepted everywhere (verify the regional split) | *Yandi ata kwenda.* [V: APiCS 58-58]; *ta* [V-att: FLORES] | `present-progressive-ke` | APiCS 58 [V] |
| `past-progressive-vandaka` | grammar | vandaka (past of be/sit) + verb or ku-verb for what was going on or used to happen; the background tense of stories | *Yandi vandaka kudia.* [V: APiCS 58-63] | `past-aka`, `present-progressive-ke` | APiCS 58 [V] |
| `habitual-aka` | grammar | ke or kele + verb with -aka for habits (he usually eats, people usually say); frequent in explanations and news | *Yandi kele diaka.* [V: APiCS 58-64]; *ke talaka* [V-att: FLORES] | `present-progressive-ke`, `past-aka` | APiCS 58 [V] |
| `narrative-bare-verb` | grammar | In a sequence of events the bare verb (no marker) carries the story forward after the scene is set; also used for states felt now | *Yandi pusa mono na kibaka.* [V: APiCS 58-20] | `past-aka` | APiCS 58 [V] |
| `modals-lenda-fwete` | grammar | lenda (can, may) and fwete (must) before the verb; negated with ve at the end | *Yandi lenda kwenda.* [V: APiCS 58-71]; *Yandi fwete kwenda.* [V: APiCS 58-100] | `present-progressive-ke` | APiCS 58 [V] |
| `want-someone-to-zola` | grammar | zola + the person + the bare verb for wanting someone to do something; the bare verb works as a subjunctive | *Mono zola yandi kwisa mbasi.* [V: APiCS 58-122] | `likes-and-dislikes` | APiCS 58 [V] |
| `comparison-luta` | grammar | X ke + quality + luta Y (X surpasses Y) for comparison, and kuluta (most) for the superlative | *Yandi ke ngolo luta mono.* [V: APiCS 58-55]; *kuluta* [V-att: FLORES] | `copula-kele-ke` | APiCS 58 [V] |
| `relative-ya` | grammar | ya + clause after the noun for who, which and that (the person who came, the person I saw); yina often comes between noun and clause | *muntu ya kwisaka* [V: APiCS 58-115]; *muntu yina ya mono monaka* [V: APiCS 58-11] | `connective-ya`, `past-aka` | APiCS 58 [V] |
| `complementiser-nde` | grammar | nde introduces what is said or thought (tuba nde, banza nde); it can be left out after think | *Yandi tuba nde* [V: APiCS 58-119]; *Mono banza (nde)* [V: APiCS 58-121] | `present-progressive-ke` | APiCS 58 [V] |
| `applicative-ila` | grammar | The suffix -il- or -el- before the final vowel adds a person the action is for or against (buy for me); frequent in requests | *Sumbila mono mukanda yayi!* [V: APiCS 58-113] | `imperative-kg` | APiCS 58 [V] |
| `reciprocal-ana` | grammar | The suffix -ana for each other and for meeting and marrying (monana, balana) | *Bo me balana.* [V: APiCS 58-112] | `perfect-me` | APiCS 58 [V] |
| `reflexive-mosi` | grammar | The pronoun + mosi (one) for reflexives and for emphasis and alone (he himself, he alone) | *yandi mosi* [V: APiCS 58-109] | `personal-pronouns-kg`, `numbers-after-noun` | APiCS 58 [V] |
| `serial-verbs-baka` | grammar | Two verbs in a row share a subject: baka (take) + object + verb, telema kwenda (get up and go), and pesa (give) after an object | *Yandi baka mbongo pesa mono.* [V: APiCS 58-106] | `past-aka` | APiCS 58 [V] |
| `reduplication-kg` | grammar | Doubling a word intensifies or spreads it (very slowly, very fast); some words exist only doubled | *malembe-malembe*, *mbangu-mbangu* [V: APiCS 58-32, 58-33] | `common-adjectives` | APiCS 58 [V] |
| `ordinal-numbers-ya` | grammar | Ordinals are ya + the number (the second person); first is ya ntete | *muntu ya ntete*, *muntu ya zole* [V: APiCS 58-46, 58-47] | `connective-ya`, `numbers-after-noun` | APiCS 58 [V] |
| `shopping-money-vocab` | vocabulary | Market and shop words, quantities, change, mobile money (M-Pesa, Airtel Money, Orange Money) and the two francs | — | `numbers-time` | CEFR |
| `travel-transport-vocab` | vocabulary | Taxi, bus, motorbike taxi, boat and train, tickets and fares | — | `directions-vocab` | CEFR |
| `health-vocab` | vocabulary | Illness, pain, the pharmacy and the clinic; feeling pain and hunger with wa (perceive) | *Mono kele wa mpasi.* 'I am in pain' [V: APiCS 58-139] | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | Daily activities, work, water and market runs, church on Sunday | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football, music, dancing, visits and the weekend | — | — | CEFR |
| `describing-people` | vocabulary | Appearance and character, mostly with ya + noun or ke + quality | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Joy, sorrow, fear, anger and shame, often with mona or wa (see, feel) | *Mono mona nsoni.* 'I was ashamed' [V: APiCS 58-89] | — | CEFR |
| `nature-and-animals-vocab` | vocabulary | Animals, plants, rivers and forest, with male and female animals marked by ya bakala and ya nkento | *nkombo ya bakala* 'he-goat' [V: APiCS 58-145] | — | CEFR |
| `colors-vocab` | vocabulary | A few colour words (white, black, red) and colours described by comparison with ya (the colour of cassava leaves for green); French colour names are common | *lele ya mpembe* [V: APiCS 58-142]; *ya kuler ya saka-saka* [V: APiCS 58-143] | `connective-ya` | APiCS feature 116 [V] |
| `french-loan-layer-kg` | vocabulary | The French layer: numbers above ten, school, administration, technology and many job names, adapted to open syllables (lupitalu) or kept as French; tagged by origin so content can track it | *lupitalu*, *universite* [V-att: FLORES] | `everyday-vocab` | APiCS feature 335 [V]; [I] |
| `na-tone-pairs` | pronunciation | Tone separates some word pairs, most usefully na with a low tone (with, at) and ná with a high tone (and); recognised and modelled, not scored at launch | *ná* [V: APiCS 58-94] | `conjunction-na-ye`, `penultimate-stress-tone` | APiCS features 70-71 [V] |
| `regional-s-z-f-v` | pronunciation | In the western variety some words use z for s and v for f (masa or maza, water); both are accepted in grading and spelling | *masa* / *maza* [V: APiCS feature 327; V-att: FLORES, FineWeb-2] | `five-vowels-kg` | APiCS feature 327 [V] |
| `loan-adaptation-kg` | pronunciation | French loans lose nasal vowels and final consonants and gain vowels; learners should accept both the adapted and the French pronunciation they hear | — | `open-syllables-kg` | [I] |
| `everyday-connectors` | phrasing | And, but (kansi), then, after that (na nima), because (sambu) and so, to join simple sentences | *kansi*, *sambu* [V-att: FLORES] | `conjunction-na-ye` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting, accepting and declining, and fixing a time and place | — | `future-ta-ata`, `numbers-time` | CEFR |
| `online-transactions` | phrasing | Paying and confirming with mobile money, topping up airtime, booking a ticket | — | `shopping-money-vocab` | CEFR |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, voice note or radio announcement | — | `everyday-connectors` | CEFR |
| `group-task-language` | phrasing | Suggesting, asking what others think and dividing a simple task | — | `invitations-and-arrangements` | CEFR |
| `polite-requests` | register | Requests softened with address terms, please (from French s'il vous plaît or a Kituba softener) and the -ila form (do it for me); a bare command to an elder is rude | — | `applicative-ila`, `kin-address-terms-kg` | [I] |
| `informal-messages` | register | WhatsApp and SMS style: French-Kituba mixing, spelling variants (mpe and mpi, samu and sambu, nketo and nkento) and dropped prefixes; recognised and accepted in chat-style answers | *mpe*, *samu* [V-att: FineWeb-2] | `greetings-politeness` | [I]; FineWeb-2 spellings [M] |
| `occasion-formulas-kg` | register | What to say after a death (matanga, the mourning gathering), at a wedding or birth, at Christmas and New Year, and the Christian blessings (Nzambi ...) woven into everyday speech | *Nzambi* [V-att: FLORES] | `greetings-politeness` | [I] |
| `french-lingala-mixing` | register | Speakers mix French words and, in Kinshasa, Lingala words into Kituba sentences; Okiri accepts the mixed words natives use and never requires them | — | `french-loan-layer-kg` | APiCS features 326, 335 [V] |

**Placement.**
- **The derived verbs (`applicative-ila`, `reciprocal-ana`) are A2** *(judgement)*: everyday
  requests (buy it for me) and social news (they got married) need them [V: APiCS 58-112, 58-113].
- **`narrative-bare-verb` is A2**: APiCS glosses the bare verb as the narrative tense [V: APiCS
  feature 51, 58-1, 58-20], and A2 storytelling cannot avoid it.
- **`french-lingala-mixing` is A2**: feed clips mix from the start, so the learner needs to know
  it is normal and accepted.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** radio news read slowly, church and
community life, work and study, the river and the fields.

**Concepts (32)**
- Grammar (10): `focus-cleft-si`, `conditional-kana`, `time-clauses-kg`, `purpose-cause-sambu`, `reported-speech-kg`, `stative-ama-forms`, `even-also-ataa-mpi`, `indefinites-kg`, `relative-resumptive-na-yo`, `causative-isa`
- Vocabulary (8): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `faith-and-church-vocab`, `farming-and-river-vocab`, `lingala-kituba-cognates`
- Pronunciation (1): `short-forms-ke-me`
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`
- Register (2): `formal-register`, `radio-news-register-kg`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `focus-cleft-si` | grammar | si before the focused phrase, then ya + the rest, for contrast and emphasis (it is this book he bought) | *Si mukanda yayi ya yandi sumbaka.* [V: APiCS 58-129] | `relative-ya` | APiCS 58 [V] |
| `conditional-kana` | grammar | kana (if) with the present, perfect or future in the result; real and likely conditions | *kana* [V-att: FLORES] | `future-ta-ata` | [I] |
| `time-clauses-kg` | grammar | ntangu (when, at the time that), na ntwala ya (before), na nima ya (after) and tii (until) to order events in a story | *ntangu*, *na nima ya* [V-att: FLORES] | `relative-ya` | [I] |
| `purpose-cause-sambu` | grammar | sambu (because) before a clause and sambu na (in order to, for) before a ku-verb or noun | *sambu na kusala* [V-att: FLORES] | `infinitive-ku` | [I] |
| `reported-speech-kg` | grammar | Reporting with tuba nde and other speech verbs, choosing direct or indirect speech, and the pronoun and time-word shifts; news uses it constantly | *Yandi tuba nde: beto ata kutana mbasi.* [V: APiCS 58-119] | `complementiser-nde` | APiCS 58 [V] |
| `stative-ama-forms` | grammar | Derived verbs in -ama and -ana that describe a state or an action undergone (be born, be seen, seem); APiCS reports no true passive, so news uses these forms or bo (they) for it was done | *kée monána* 'seems' [V: APiCS 58-157]; *butama* [V-att: Kituba Wikipedia] | `reciprocal-ana` | APiCS feature 90 [V]; (verify) |
| `even-also-ataa-mpi` | grammar | ataa (even) before the phrase and mpi (also, even) after it | *Ataa Petelo kwisaka ve.* [V: APiCS 58-133]; *yandi mpi* [V: APiCS 58-131] | `conjunction-na-ye` | APiCS 58 [V] |
| `indefinites-kg` | grammar | konso (each, any), yonso (all), muntu mosi ve (nobody), bantu (people, someone) and bima (things, something) | *Muntu mosi ve kwisaka.* [V: APiCS 58-126]; *Konso bakala* [V: APiCS 58-45] | `negation-final-ve`, `numbers-after-noun` | APiCS 58 [V] |
| `relative-resumptive-na-yo` | grammar | When the relative clause needs na (with, at), a pronoun is left at the end of it (na yo, na yandi) | *biki ya mono sonikaka mukanda na yo* [V: APiCS 58-117] | `relative-ya` | APiCS 58 [V] |
| `causative-isa` | grammar | The suffix -is- or -es- for making or helping someone do something (sadisa, help, from sala, work); many such verbs are learnt as words (verify the productive range) | *sadisa* [V-att: FLORES] | `applicative-ila` | [I] |
| `work-and-study-vocab` | vocabulary | Jobs, school and university words, mostly French loans fitted into Kituba frames | — | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, data, WhatsApp, TikTok and mobile money, nearly all in French or English | — | `french-loan-layer-kg` | CEFR |
| `housing-vocab` | vocabulary | Renting, plots, building materials, water and electricity cuts | — | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | ID papers, offices, fees and queues, often in French | — | `french-loan-layer-kg` | CEFR |
| `false-friends` | vocabulary | Words that look like French, Portuguese or Lingala words but mean something else; contents keyed by native language | — | `french-loan-layer-kg` | CEFR |
| `faith-and-church-vocab` | vocabulary | God, prayer, church, choir, pastor and the vocabulary of Catholic, Protestant, Kimbanguist and revival churches, which fill much of the Kituba media | *Nzambi*, *Yezu* [V-att: FineWeb-2] | `occasion-formulas-kg` | [I] |
| `farming-and-river-vocab` | vocabulary | Cassava growing and processing, fields, fishing, boats and the Congo and Kwilu rivers, the setting of much rural news | *bwala* 'village' [V-att: FLORES] | `food-drink-vocab`, `nature-and-animals-vocab` | [I] |
| `lingala-kituba-cognates` | vocabulary | Shared and different everyday words in Kituba and Lingala (mbote in both), for learners who know or hear Lingala; keyed to the Lingala course | *mbote* [V: APiCS 58-181] | `french-lingala-mixing` | [I] |
| `short-forms-ke-me` | pronunciation | In normal speech kele shortens to ke and mene to me, vowels merge across words and ku- is often dropped; recognised, and both forms accepted | *ke(le)*, *me(ne)* [V: APiCS 58-56, 58-57] | `present-progressive-ke`, `perfect-me` | APiCS 58 [V] |
| `spoken-fillers` | phrasing | Fillers and hesitation markers, many from French (bon, alors), and Kituba ones | — | `greetings-politeness` | CEFR |
| `idioms` | phrasing | Frequent fixed expressions, attested in captions or a cited source only | — | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with the past, the narrative bare verb and vandaka for background | — | `time-clauses-kg`, `past-progressive-vandaka` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with banza nde and similar frames | — | `complementiser-nde` | CEFR |
| `cause-and-consequence` | phrasing | Because, so, that is why | — | `purpose-cause-sambu` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining politely and asking for a fix | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about hopes, plans and ambitions | — | `future-ta-ata`, `want-someone-to-zola` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying on YouTube, Facebook and WhatsApp groups, with the French and Lingala mixing found there | — | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Summarising a short news item or post | — | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Checking and confirming by repeating back | — | `yes-no-questions-kg` | CEFR |
| `informal-go-between` | phrasing | Relaying between a French or Portuguese speaker and a Kituba speaker, for example at a family visit or a market | — | `checking-understanding` | CEFR |
| `formal-register` | register | Formal speech and writing: full forms (kele, mene), fewer French words, careful address terms, church and official styles | — | `polite-requests` | [I] |
| `radio-news-register-kg` | register | The style of Radio Okapi and RTNC bulletins: place-name openers, French institution names kept, ba- added to French nouns, ikele for kele, long ya chains | *Luyalu ya insi* [V-att: Radio Okapi] | `formal-register` | Radio Okapi bulletins [V] |

**Placement.**
- **`stative-ama-forms` is B1 and marked (verify).** APiCS reports no passive construction
  [V: APiCS feature 90] but glosses *mon-ána* as passive in 58-157, and news text has *butama*
  (be born) [V-att: Kongo Wikipedia]. The linguist (brief §7.3) should settle how productive these
  forms are.
- **`radio-news-register-kg` is B1** because Radio Okapi and RTNC are the largest steady supply of
  spoken Kituba, and `cando.b1.listening` names radio.
- **`faith-and-church-vocab` is B1** *(judgement)*: church music, sermons and church radio are a
  large part of Kituba media (brief §3).

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** radio and TV news at normal speed,
theatre and films, politics reported neutrally, regional differences.

**Concepts (25)**
- Grammar (5): `verb-fronting-focus`, `tense-sequences-kg`, `nominalisation-kg`, `bulletin-grammar`, `kongo-forms-recognition`
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `regional-lexicon-kg`
- Pronunciation (1): `regional-accent-recognition-kg`
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`
- Register (2): `professional-writing-register`, `code-switching-awareness-kg`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `verb-fronting-focus` | grammar | Putting the ku-verb at the front with ya and repeating the verb (it is the way he eats), for emphasis on the action | *Kudia yayi ya yandi ke dia.* [V: APiCS 58-130] | `focus-cleft-si`, `infinitive-ku` | APiCS 58 [V] |
| `tense-sequences-kg` | grammar | Combining vandaka, me, ta and -aka for had done, would have, was going to and future in the past in narratives and reports (verify the attested combinations) | — | `past-progressive-vandaka`, `conditional-kana` | [I] |
| `nominalisation-kg` | grammar | ku- infinitives as nouns and abstract nouns in ki-, lu- and bu- (kimfumu, luzingu, bumonisi), the backbone of news and argument | *kimfumu*, *luzingu* [V-att: FLORES, Radio Okapi] | `infinitive-ku`, `noun-prefix-plurals-kg` | [I] |
| `bulletin-grammar` | grammar | The compressed sentences of bulletins: place: subject me verb, reported speech with bo me tuba nde, and long noun chains with ya | *1/KINSHASA: ...* openings [V-att: Radio Okapi] | `radio-news-register-kg`, `reported-speech-kg` | Radio Okapi bulletins [V] |
| `kongo-forms-recognition` | grammar | Recognising forms of the Kongo languages heard in songs, church and Angolan speech: class agreement (kia, dia, lwa), the e- and o- prefixes, ka ... ko negation, muna and vana, vova for speak; recognition only | *muna*, *ye*, *kia*, *ko*, *vova* [V-att: FineWeb-2 kwy_Latn] | `kikongo-ya-leta-awareness`, `connective-ya` | FineWeb-2 counts [M]; Laman 1936 [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and online news vocabulary | — | `radio-news-register-kg` | CEFR |
| `society-politics-vocab` | vocabulary | Government, provinces, elections, security and humanitarian terms, worded neutrally | — | — | CEFR |
| `business-and-economy-vocab` | vocabulary | Trade, prices, the franc, the port of Matadi, mining and farming economy | — | `shopping-money-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Health campaigns, forest, river, climate and disease outbreaks | — | `health-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Music, theatre, film, dance and their genre names | — | — | CEFR |
| `word-building` | vocabulary | Families of words from one stem with ku-, ki-, lu-, mu- and the suffixes -il-, -is-, -ana | — | `nominalisation-kg` | CEFR |
| `regional-lexicon-kg` | vocabulary | Everyday words that differ between the DRC (Kongo Central, Kinshasa, Kwilu and Kwango) and Congo-Brazzaville (Munukutuba); both are accepted | — | `kikongo-ya-leta-awareness` | APiCS features 328-329 [V]; (verify list) |
| `regional-accent-recognition-kg` | pronunciation | Hearing the western, eastern (Bandundu) and northern (Congo-Brazzaville) accents and Kinshasa speech shaped by Lingala; recognition only | — | `regional-s-z-f-v` | APiCS feature 328 [V] |
| `argument-connectors` | phrasing | Moreover, however, on the other hand, consequently | — | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Although, even if, despite, whereas, with ataa and kansi | — | `argument-connectors` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions and building on others' ideas | — | `expressing-opinion` | CEFR |
| `hedging-and-nuance` | phrasing | Perhaps, it seems (ke monana), as far as I know | — | `conditional-kana` | CEFR |
| `online-collaboration` | phrasing | Linking to others' contributions and handling misunderstandings in a group thread | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing while showing respect to elders and peers | — | `formal-register` | CEFR |
| `reformulating` | phrasing | In other words, that is to say, restating | — | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments and significance of a detailed text or talk | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb and noun pairings (sala kisalu, baka nzila) that differ from the learner's language | — | `common-verbs` | CEFR |
| `professional-writing-register` | register | Notices, reports and official messages in Kituba, and where French is expected instead | — | `formal-register` | [I] |
| `code-switching-awareness-kg` | register | Where French, Lingala or Portuguese mixing fits (city talk, chat, comedy) and where it does not (church, elders, news), and what heavy mixing signals | — | `french-lingala-mixing` | APiCS feature 335 [V]; [I] |

**Placement.**
- **`kongo-forms-recognition` is B2 and recognition only** *(judgement)*. Learners will hear Kongo
  languages in songs, hymns and Angolan speech; they need to recognise class agreement (*kia*,
  *dia*, *lwa*), *muna* and *ko*, which FineWeb-2's Kisikongo text has at 12.6, 29.2 and 13.4 per
  1,000 words against 0.1, 0.0 and 0.1 in the Kituba text [M].
- **`bulletin-grammar` is B2** because `cando.b2.listening` is news; the Radio Okapi bulletins
  open each item with a place name and a colon [V-att: Radio Okapi].

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1. **Setting:** comedy, theatre, sermons, folklore
songs, proverbs and youth media.

**Concepts (22)**
- Grammar (2): `discourse-particles-kg`, `church-register-recognition`
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `kongo-history-culture-vocab`, `ideophones-kg`
- Pronunciation (1): `expressive-intonation`
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `youth-and-city-slang-kg`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `discourse-particles-kg` | grammar | Particles that shade meaning in speech: kaka (only, just), mpenza and kibeni (really, very), nde as a quotation and emphasis marker | *kaka*, *mpenza*, *kibeni* [V-att: FLORES] | `even-also-ataa-mpi` | [I] |
| `church-register-recognition` | grammar | Recognising the older and Kongo-coloured grammar of Bible translations and hymns (nkunga) that many listeners know by heart; recognition only | *nkunga* [V-att: YouTube titles] | `kongo-forms-recognition`, `faith-and-church-vocab` | [I] |
| `academic-lexicon` | vocabulary | Abstract and academic vocabulary, and where Kituba borrows French for it | — | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs (bingana) and references to songs, sermons and history; only attested ones are taught | — | `idioms` | [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms, including Kituba against French words | — | `word-building` | CEFR |
| `kongo-history-culture-vocab` | vocabulary | The Kingdom of Kongo and Mbanza Kongo, Kimpa Vita, Simon Kimbangu, independence history, and the words of rituals and ceremonies, told neutrally | *Mbanza Kongo* [V-att: Kituba Wikipedia]; *Simoni Kimbangu* [V-att: Kituba Wikipedia] | `arts-culture-vocab` | [I] |
| `ideophones-kg` | vocabulary | Ideophones and doubled sound words (very soft, the cock's crow) heard in storytelling, comedy and songs | *pete-pete* [V: APiCS 58-155]; *kokoriko* [V: APiCS 58-173] | `reduplication-kg` | APiCS 58 [V] |
| `expressive-intonation` | pronunciation | Intonation and lengthening for surprise, irony and emphasis in storytelling and comedy | — | `question-intonation`, `short-forms-ke-me` | [I] |
| `debate-and-persuasion` | phrasing | Arguing and persuading at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Kongo, Congolese and church references to outsiders | — | `kongo-history-culture-vocab` | CEFR |
| `idiomatic-fluency` | phrasing | Using idioms naturally | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement in talk and comedy | — | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story or folk tale (nsamu) with suspense, ideophones and dialogue | — | `sequencing-a-story`, `ideophones-kg` | CEFR |
| `synthesis-of-sources` | phrasing | Combining information from several sources, including French ones | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Wordplay and humour in comedy, theatre and songs | — | `idiomatic-fluency` | CEFR |
| `written-cohesion` | phrasing | Cohesive long texts with reference and linking | — | `argument-connectors` | CEFR |
| `register-switching` | register | Switching between church, family, street, office and broadcast registers | — | `code-switching-awareness-kg` | [I] |
| `online-tone-and-register` | register | Adapting tone and register in comments, groups and messages | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults and taboo words in comedy and street talk, and why not to use them; recognition only | — | `register-switching` | [I] |
| `literary-and-journalistic-register` | register | The registers of radio editorials, school readers, sermons and the small written literature | — | `radio-news-register-kg` | APiCS feature 318 [V] |
| `youth-and-city-slang-kg` | register | Recognising Kinshasa and Brazzaville youth slang that mixes Lingala, French and Kituba; recognition only | — | `code-switching-awareness-kg` | [I] |

**Placement.** APiCS notes that "very little literature is produced, other than classroom
materials" [V: APiCS feature 318], so C1 reading leans on radio scripts, sermons, school readers
and the Kongo Wikipedia rather than novels *(judgement)*.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1. **Setting:** anything, including Kongo-language hymns
and songs, rural radio and street talk.

**Concepts (15)**
- Grammar (1): `fine-aspect-choice-kg`
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`
- Pronunciation (2): `prosody-for-precision`, `regional-accents`
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `fine-aspect-choice-kg` | grammar | Choosing among the bare verb, -aka, me, ke, vandaka and ta and the focus constructions to convey exact stance, even under pressure | — | `tense-sequences-kg`, `verb-fronting-focus` | [I] |
| `connotation-and-nuance` | vocabulary | Connotation of near-synonyms and of Kituba against Kongo and French words | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Older, ritual and literary vocabulary from hymns, proverbs and Kongo tradition | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Using tone, stress and timing so finer points of meaning are clear | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following every Kituba region and Kituba spoken by Kongo, Lingala and Yaka speakers; recognition only | — | `regional-accent-recognition-kg` | [I] |
| `allusion-and-wordplay` | phrasing | Allusions to proverbs, hymns, songs and history, and wordplay | — | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register, understatement and irony | — | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise degree and qualification | — | `synonym-precision` | CEFR |
| `genre-conventions` | phrasing | Conventions of reports, speeches, sermons and songs | — | `literary-and-journalistic-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and calming misunderstandings and emotional reactions online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly others hardly notice | — | `idiomatic-fluency` | CEFR |
| `social-meaning-of-variation` | register | What French-heavy, Lingala-heavy, Kongo-coloured or rural speech says about a speaker, and the views some Kongo speakers hold about Kikongo ya Leta | — | `register-switching`, `regional-lexicon-kg` | [I] |
| `institutional-and-diplomatic-register` | register | Court, provincial assembly and public-information Kituba, and how it borrows from French | — | `professional-writing-register` | APiCS feature 322 [V] |
| `cross-cultural-mediation` | register | Mediating between Kituba and Kongo speakers, the DRC, Congo-Brazzaville and Angola, the diaspora in Belgium, France and Portugal, and generations within a family | — | `explaining-cultural-references` | [I] |

**Placement.** C2 adds one grammar concept (`fine-aspect-choice-kg`); the rest is the shared C2
set. Mediation between Kituba and Kongo speakers, and between Kituba and French or Portuguese
speakers, is the core of `cross-cultural-mediation`.

---

## Vocabulary targets per level

**No measured CEFR-level Kituba vocabulary figures exist, as far as I know** [I]. Kituba is
analytic, with fewer derived forms than Swahili or isiZulu, so the planning numbers are set a
little below the Tagalog and creole maps: about **800, 1,600, 2,500, 4,000, 6,000 and 8,000+
receptive lemmas**, cumulative, for A1 to C2 *(judgement)*. They are planning numbers, to be
revised once the spoken frequency list exists (`docs/languages/kg.md` §2).

**What counts as a lemma** (a proposal for the lemmatiser) *(judgement)*:
- **Nouns:** the singular is the lemma; the plural prefix (*ba-*, *ma-*, *bi-*, *n-*) is
  inflection. Irregular pairs (*muntu*/*bantu*, *diboko*/*maboko*) are listed so learners meet them.
- **Verbs:** the stem (dictionary form without *ku-*) is the lemma. *-aka* and the particles never
  count. Derived verbs with unpredictable meaning (*sadisa*, help) count as their own lemmas.
- **Particles** (*ke*, *kele*, *me*, *ta*, *ata*, *ve*, *ya*, *na*, *ye*, *nde*, *si*, *mpi*) are
  one lemma each, pinned so a noisy corpus cannot drop them.
- **French loans** count as lemmas and are tagged by origin; French spans in mixed speech are
  counted separately and do not count as Kituba lemmas.
- **Spelling variants** (*kele*/*ikele*, *mpi*/*mpe*, *sambu*/*samu*, circumflexes) are folded to
  one lemma before counting.

**The text is Bible-heavy.** 94% of FineWeb-2's Kituba documents (`kng_Latn`, 2,198 documents) are
jw.org or wol.jw.org pages [M]. A frequency list from web text over-ranks *Yehowa*, *Nzambi* and
scripture vocabulary; the ranking source must be speech (brief §2).

---

## Pronunciation inventory notes (for the pronunciation card)

- **Vowels:** five (a, e, i, o, u), three heights, no nasal vowels, no schwa [V: APiCS features
  121–123]. Learners from English, French and Portuguese must not reduce or nasalise them.
- **Syllables:** only simple onsets and no codas [V: APiCS features 118–119]; nasal + consonant
  word starts (*mb*, *nd*, *ng*, *nk*, *ns*, *nz*, *mp*, *nt*) are frequent [M: FLORES-200] and are
  the main consonant feedback. APiCS analyses them as sequences, not prenasalised segments
  [V: feature 129]; for feedback that makes no difference.
- **Consonants:** *f* and *v*, *s* and *z* exist [V: APiCS features 124, 126]; no *h*, no *ʃ*, no
  palatal nasal [V: features 125, 128, 130]; *r* exists mainly in loans [V: feature 183; loans I].
  Western speakers may say *z* and *v* for *s* and *f* in some words [V: feature 327].
- **Tone:** a simple lexical system, with a high tone on the next-to-last syllable as the dominant
  pattern and some words with other patterns; low-tone *na* (with) against high-tone *ná* (and)
  [V: APiCS features 70, 71, 120]. Tone is not written. The card plays it from reference audio and
  does not score it at launch.
- **No vendor or open model covers Kituba pronunciation scoring** [V: brief §4]. The card can align
  only once an own recogniser exists; until then it is unscored practice (brief §4, §7).

---

## Contrast notes per native language

Notes on concepts, not new concepts, keyed by id.

### English (en)

- `noun-prefix-plurals-kg`: plurals at the front of the word, not the end.
- `negation-final-ve`: negation at the end of the clause, not before the verb.
- `question-words-kg`: question words stay in place (you have seen what?) [V: APiCS feature 12].
- `prenasalised-onsets`: English speakers insert a vowel (*em-bote*); train *mb*, *nk* as one onset.
- `connective-ya`: "of" does most of the work English does with adjectives and 's.

### Spanish (es)

- `five-vowels-kg`: the same five vowels, a real advantage.
- `copula-kele-ke`: one be where Spanish has ser and estar.
- `personal-pronouns-kg`: Spanish drops subject pronouns; Kituba does not [V: APiCS feature 62].
- `open-syllables-kg`: easy; Spanish is mostly open-syllable too.

### Chinese, Simplified (zh-Hans)

- `copula-kele-ke`, `perfect-me`, `negation-final-ve`: particle grammar with no conjugation feels
  familiar (compare 了 and 在 + verb), an advantage.
- `penultimate-stress-tone`: tone exists but carries far less meaning than in Mandarin; do not
  over-tone.
- `prenasalised-onsets`: new; Mandarin has no nasal + stop onsets.
- `question-words-kg`: in-situ question words, as in Mandarin, an advantage.

### Hindi (hi)

- `negation-final-ve`: Hindi puts *nahīṁ* before the verb; Kituba puts *ve* at the end.
- `prenasalised-onsets`: Hindi has nasal + stop clusters inside words, which helps.
- `kin-address-terms-kg`: respect through kin terms is familiar.
- `connective-ya`: the order is reversed from Hindi *kā/kī* (possessed first, owner second).

### Portuguese, Brazil (pt-BR) and Angolan Portuguese speakers

- `five-vowels-kg`: suppress vowel reduction and nasal vowels.
- `kikongo-ya-leta-awareness`, `kongo-forms-recognition`: Angolan learners may know Kisikongo
  words (*muna* 'in', *vova* 'speak'); show the Kituba equivalents (*na*, *tuba*) and accept
  recognition of both.
- `french-loan-layer-kg`: French, not Portuguese, is the loan layer; Angolan Kikongo borrows from
  Portuguese instead [I].

### French (fr)

- `french-loan-layer-kg`, `french-lingala-mixing`: many French words are usable inside Kituba, a
  big head start; warn about adapted forms (*lupitalu* for *hôpital*) and false friends.
- `numbers-time`: prices and clock times in French are normal in speech [I].
- `negation-final-ve`: compare spoken French *pas* after the verb, a useful parallel.
- `focus-cleft-si`: *c'est ... que* gives a direct parallel [V: APiCS 58-129].
- `open-syllables-kg`: French final consonants are dropped or get a vowel in loans.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** Proved by listening and multiple choice, never by typed or
   spoken production:
   - `kongo-forms-recognition` (grammar)
   - `church-register-recognition` (grammar)
   - `regional-accent-recognition-kg`
   - `strong-language-awareness`
   - `youth-and-city-slang-kg`
   - `regional-accents`

   The two grammar ones need the same recognition-only exemption that `ln.md` §12 asks the FE-21
   owner for. `na-tone-pairs` and `penultimate-stress-tone` are recognised and modelled but not
   scored; they are pronunciation and do not count for level-up (D8).
2. **Spelling tolerance.** Folded at every level: *kele*/*ikele*, *mpi*/*mpe*, *sambu*/*samu*,
   *nkento*/*nketo*, *nsi*/*insi*, *yo*/*yau*, *ta*/*ata*, western *z*/*v*, circumflexes, a space
   after *ba-*. Never folded: different particles (*ke*, *me*, *ta* change the tense).
3. **Particle-level grading.** Tense items need matchers for the particle and the verb form it
   requires (bare stem after *ke*, *me*, *ta*; *-aka* for the past; *ve* at the end). "Right
   particle, wrong position of *ve*" is a different error from a wrong particle.
4. **Code-switching grading.** Accept answers whose Kituba frame is right and whose French words
   are ones natives use, and any pure-Kituba answer. Flag, do not fail, heavy French where the
   item asks for formal register (B1 and up). Never require a French insertion.
5. **Regional forms.** Munukutuba words and forms are accepted and labelled; Kongo-language forms
   in learner answers are accepted where the meaning is clear and labelled "Kongo".
6. **Attestation for idiom, proverb and slang.** Following `ln.md` §12, idiom, proverb and slang
   items use only expressions attested in Okiri's captions or a cited source, never invented
   ones. This matters more than usual: with no reviewer panel, attestation is the main check.

---

## Judgement calls to verify

1. **The variety decision** (Kituba, DRC western norm; Munukutuba accepted; Kongo languages for
   recognition) and the display name "Kikongo (Kikongo ya Leta)". Owner decision, brief §1.
2. **Every level placement tagged [I] or *(judgement)*,** starting with four tense frames at A1,
   `connective-ya` at A1 and the derived verbs at A2.
3. **Every example form without [V: APiCS] or [V-att]** (all [I]) needs checking before content is
   written on it, in particular: the yes form for answers (`yes-no-questions-kg`), *ikwa* for how
   many, *matondo* against French *merci* as the everyday thanks, and the noun-prefix pairs beyond
   those APiCS lists.
4. **The future marker:** APiCS (Bandundu) gives *ata*, FLORES-200 and Wikipedia give *ta*. Which
   is regional and which is register? Both are accepted meanwhile.
5. **`stative-ama-forms`:** how productive *-ama*/*-ana* are, given APiCS's "no passive".
6. **`causative-isa`:** the productive range of *-is-*.
7. **The spelling-variant table** (grading note 2): confirm that none of the folded pairs is a
   real contrast.
8. **Vocabulary targets:** no Kituba per-level measurement exists; the planning numbers are set
   below the creole maps on a judgement that Kituba is analytic.
9. **Heritage placement:** place heritage speakers by what they produce; Lingala-dominant
   Kinshasa families and Kisikongo-speaking Angolan families start in different places.
10. **Moved shared id:** `colors-vocab` to A2.
11. **Pronunciation scoring:** no vendor and no open model covers Kituba; the card stays unscored
    until Okiri's own recogniser exists (brief §4).
12. **The `kg` file code against `ktu` locale metadata** (header): an engineering choice for the
    owner.

---

## Sources

**Checked today (8 December 2026):**
- **APiCS Online, structure dataset 58: Kikongo-Kituba** (Mufwene 2013), language description,
  feature values and 181 glossed examples, read from the CLDF release:
  https://github.com/cldf-datasets/apics (`cldf/values.csv`, `examples.csv`, `languages.csv`);
  web view https://apics-online.info/contributions/58 . APiCS data are CC BY 4.0 [I: licence as
  stated by the CLDF dataset; check before quoting in content].
- **Mufwene, S. S. (2013).** "Kikongo-Kituba". In Michaelis, Maurer, Haspelmath & Huber (eds.),
  *The Survey of Pidgin and Creole Languages*, Vol. III, 3–12. Oxford: OUP. Bibliographic details
  through APiCS (https://apics-online.info/sources/1928); chapter text not read.
- **FLORES-200** `kon_Latn` dev and devtest (https://dl.fbaipublicfiles.com/nllb/flores200_dataset.tar.gz),
  counted here: 2,009 sentences, 53,112 tokens; diagnosed as Kituba by its particles (*ke* 1,662,
  *kele* 846, *me* 580, *ve* 495; *kia* 0, *muna* 0) [M].
- **FineWeb-2** `kng_Latn`, `ktu_Latn`, `kwy_Latn`, `yom_Latn`, `ldi_Latn`
  (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2), counted here [M].
- **Radio Okapi, Journal kikongo** (https://www.radiookapi.net/journal-kikongo), bulletins dated
  up to 8 December 2026 [V]; older bulletins with text headlines through FineWeb-2 [V-att].
- **Kongo Wikipedia** (https://kg.wikipedia.org), 2,163 articles [V: siteinfo API]; article texts
  read through FineWeb-2 [V-att].
- **Wikipedia, Kituba language** (https://en.wikipedia.org/wiki/Kituba_language) and **Kongo
  language** (https://en.wikipedia.org/wiki/Kongo_language) [V, secondary].
- **Laman (1936)** bibliographic record: https://glottolog.org/resource/reference/id/157048 .

**From knowledge, not checked in this session [I]:**
- Fehderau, H. W. (1966/1967), *The Origin and Development of Kituba* and his Kituba dictionaries.
- Swartenbroeckx, P. (1973), *Dictionnaire kikongo et kituba-français*.
- Mufwene, S. S. (1997), on Kituba variation.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`; `docs/curriculum/so.md`, `zu.md`, `ht.md`, `jam.md`, `kea.md`,
  `ln.md` (format, recognition-only convention);
- `docs/african-languages.md` (Kongo rows), `docs/language-opportunity-research.md` (Kikongo row);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection, §4.3 automated checks);
- `docs/languages/kg.md` (the launch brief that goes with this map).

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Kikongo ya Leta bundle loaded by language code (`kg`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (46 concepts)

```concepts
noun-prefix-plurals-kg | Noun prefixes and plurals | grammar | A1 | - | cando.a1.grammar, cando.a1.vocabulary | Nouns come in singular and plural prefix pairs (mu-/ba-, di-/ma-, ki-/bi-, lu-/n-); many nouns simply add ba- (and ba- + a name means that person and their group); the prefix never spreads to other words, so there is no agreement
personal-pronouns-kg | Personal pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | mono, nge, yandi, beto, beno, bo, with yo for things (singular and plural); one form for subject and object, no polite you, no inclusive or exclusive we, and the subject pronoun is not dropped
copula-kele-ke | Be: kele and ke | grammar | A1 | personal-pronouns-kg | cando.a1.grammar, cando.a1.speaking | One invariant verb be for every person: kele, shortened to ke in speech, and written ikele in some news text; used before nouns, qualities and places
locative-ke-na | Where: ke na | grammar | A1 | copula-kele-ke | cando.a1.grammar, cando.a1.interaction | Being somewhere with ke(le) + na + place; na is the all-purpose linker for at, in, to and from
have-ke-na | Have: ke na | grammar | A1 | copula-kele-ke | cando.a1.grammar, cando.a1.speaking | Possession is be with: ke(le) na + noun; there is no separate verb have
present-progressive-ke | Present: ke + verb | grammar | A1 | copula-kele-ke | cando.a1.grammar, cando.a1.speaking | ke(le) before the verb for what is happening now and for general present statements; the commonest verb frame in speech and news
perfect-me | Perfect: me + verb | grammar | A1 | personal-pronouns-kg | cando.a1.grammar, cando.a1.online | me (full form mene) before the verb for what has just happened or has happened (has come, has eaten); me dominates in writing, mene is heard in speech
past-aka | Past: verb + -aka | grammar | A1 | personal-pronouns-kg | cando.a1.grammar, cando.a1.online | The past suffix -aka on the verb for completed past events, the form for telling what you did
negation-final-ve | Negation with ve | grammar | A1 | present-progressive-ke | cando.a1.grammar | Negation is the particle ve, usually at the end of the clause after the object; the verb form does not change
question-words-kg | Question words | grammar | A1 | present-progressive-ke | cando.a1.grammar, cando.a1.interaction | (i)nki (what), nani (who), wapi (where), ikwa (how many, how much) and nki mutindu (how); they stay where the answer would go instead of moving to the front
yes-no-questions-kg | Yes/no questions | grammar | A1 | present-progressive-ke | cando.a1.grammar, cando.a1.interaction | A statement with rising intonation, or with the question word nki at the front; answers with ee or ve (verify the yes form)
connective-ya | The linker ya | grammar | A1 | noun-prefix-plurals-kg | cando.a1.grammar, cando.a1.reading | ya joins a noun to what follows it: an owner (Peter's child), a quality (a strong person), a material or a purpose; Kituba has few true adjectives, so ya + noun does most describing
possessive-na-pronoun | My, your, his: na + pronoun | grammar | A1 | connective-ya, personal-pronouns-kg | cando.a1.grammar, cando.a1.speaking | Possessive pronouns are na + the ordinary pronoun after the noun (my child, our child); ya is used with names and nouns
demonstratives-yayi-yina | This and that: yayi and yina | grammar | A1 | noun-prefix-plurals-kg | cando.a1.grammar, cando.a1.reading | yayi (this, near) and yina (that, far) follow the noun and do not change for plural; they also do the work of the, which Kituba does not have
numbers-after-noun | Counting things | grammar | A1 | noun-prefix-plurals-kg | cando.a1.grammar, cando.a1.vocabulary | Numbers follow the noun, and the noun is plural from two up; mosi after a noun means a or one
imperative-kg | Commands | grammar | A1 | personal-pronouns-kg | cando.a1.grammar, cando.a1.interaction | The bare verb is the command; Don't is the command + ve; softened with address terms and politeness words
conjunction-na-ye | And and with: na and ye | grammar | A1 | personal-pronouns-kg | cando.a1.grammar | na joins nouns (and, with: a high-tone na for and, a low-tone na for with) and ye joins clauses; mpi means also, and also links clauses in writing
infinitive-ku | The ku- infinitive | grammar | A1 | noun-prefix-plurals-kg | cando.a1.grammar, cando.a1.vocabulary | Dictionary verbs carry ku- (kudia, kusala, kwenda); the bare stem is used after tense markers, and the ku- form after verbs like zola and after ke when the action is ongoing
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, things and daily life, with their singular and plural prefixes
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Numbers in Kituba (mosi to kumi, nkama, funda) and in French, which most people use for prices, phone numbers and clock times; dates and times of day
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Close and extended family: tata, mama, mpangi (sibling), mwana, bakala, nkento, and the elder and younger sibling terms
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Everyday food and drink: cassava, fufu, fish, cassava leaves, beans, bread, water, and the words of a market stall
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | House, rooms, yard and everyday objects
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts; diboko covers both hand and arm, and musapi covers finger and toe
clothing-vocab | Clothing | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes and the wrap cloth (liputa, French pagne)
weather-vocab | Weather | vocabulary | A1 | present-progressive-ke | cando.a1.vocabulary | Sun, heat, rain and cold, in the be + verb frame (the rain is falling, the sun is strong)
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Market, church, school, hospital, shop, bus stop and village, as on signs and in town
directions-vocab | Directions | vocabulary | A1 | locative-ke-na | cando.a1.vocabulary | Left, right, in front, behind, inside and near, built from place nouns + ya
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Naming jobs, including the French loans used for many of them
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Today, tomorrow, yesterday, the week, months (ngonda) and the rainy and dry seasons; weekday names are often French
common-adjectives | Common describing words | vocabulary | A1 | connective-ya | cando.a1.vocabulary | The most frequent describing words (good, big, small, new, beautiful), most used with ya or after ke
common-verbs | Common verbs | vocabulary | A1 | infinitive-ku | cando.a1.vocabulary | The most frequent verbs, learnt in the ku- form with the stem used after tense markers
five-vowels-kg | Five vowels | pronunciation | A1 | - | cando.a1.phonology | Five vowels a, e, i, o, u, each pronounced fully and the same way in every position; no reduced vowels and no nasal vowels
prenasalised-onsets | mb, nd, ng, nk, nz at the start of words | pronunciation | A1 | five-vowels-kg | cando.a1.phonology | Words often begin with a nasal + consonant (mb, mp, nd, nt, ng, nk, ns, nz); the nasal is not a separate syllable; English, Spanish and Portuguese speakers add a vowel before it
open-syllables-kg | Every syllable ends in a vowel | pronunciation | A1 | five-vowels-kg | cando.a1.phonology | No syllable ends in a consonant; French loans gain vowels (kalasi, lupitalu) and learners must not clip final vowels
penultimate-stress-tone | Stress and tone on the next-to-last syllable | pronunciation | A1 | five-vowels-kg | cando.a1.phonology, cando.a1.listening | Most words carry a high tone (heard as stress) on the next-to-last syllable; some words have other tone patterns; tone is not written and is modelled, not scored, at launch
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | five-vowels-kg | cando.a1.phonology, cando.a1.writing | The Latin alphabet as used in DRC schools: y for the glide, no h in native words, French letter names when spelling a name aloud
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions-kg | cando.a1.phonology, cando.a1.interaction | A rise at the end turns a statement into a yes/no question; question-word questions keep a falling end
introducing-yourself | Introducing yourself | phrasing | A1 | copula-kele-ke, locative-ke-na, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name (zina na mono), where you are from and live, your work and the languages you speak
likes-and-dislikes | Likes and dislikes | phrasing | A1 | present-progressive-ke, negation-final-ve | cando.a1.speaking, cando.a1.online | Saying what you like, love or want with zola + noun or verb, and what you do not like with ve
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-kg, demonstratives-yayi-yina | cando.a1.interaction, cando.a1.listening | Buying at the market, asking the price (ntalu, ikwa), paying in Congolese or CFA francs, and taking a taxi or bus
simple-online-posts | Simple online posts | phrasing | A1 | past-aka, likes-and-dislikes | cando.a1.online, cando.a1.writing | Short posts and reactions about what you did and liked, greetings in a family WhatsApp group, and a simple form
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.reading | Passing on a name, price, place or time from a sign or another person, for example between a French-speaking and a Kituba-speaking relative
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Greeting before any request, the how-are-you exchange, thanks and leave-taking; mbote is the all-purpose greeting, matondo the thanks heard in Kituba areas (French merci is common too)
kin-address-terms-kg | tata, mama and mpangi as address | register | A1 | family-vocab, greetings-politeness | cando.a1.interaction, cando.a1.speaking | There is no polite you, so respect comes from address terms: tata and mama for older men and women, mpangi for peers, mbuta for an elder, and titles; they are used alone, with no vocative word
kikongo-ya-leta-awareness | Kikongo ya Leta and its neighbours | register | A1 | - | cando.a1.listening, cando.a1.reading | Okiri teaches Kikongo ya Leta (Kituba), the lingua franca of western DRC and southern Congo-Brazzaville; Munukutuba forms are accepted; the Kongo languages (Kisikongo, Kimanianga, Kintandu, Kiyombe, Kilari) are related but separate; Lingala and French are heard alongside
```

### A2 (37 concepts)

```concepts
future-ta-ata | Future: ta or ata + verb | grammar | A2 | present-progressive-ke | cando.a2.grammar, cando.a2.speaking | ta (or ata, by region and speaker) before the verb for the future and for plans; the two forms are accepted everywhere (verify the regional split)
past-progressive-vandaka | Was doing: vandaka + verb | grammar | A2 | past-aka, present-progressive-ke | cando.a2.grammar, cando.a2.speaking | vandaka (past of be/sit) + verb or ku-verb for what was going on or used to happen; the background tense of stories
habitual-aka | Usually: ke + verb-aka | grammar | A2 | present-progressive-ke, past-aka | cando.a2.grammar | ke or kele + verb with -aka for habits (he usually eats, people usually say); frequent in explanations and news
narrative-bare-verb | The bare verb in stories | grammar | A2 | past-aka | cando.a2.grammar, cando.a2.listening | In a sequence of events the bare verb (no marker) carries the story forward after the scene is set; also used for states felt now
modals-lenda-fwete | Can and must: lenda and fwete | grammar | A2 | present-progressive-ke | cando.a2.grammar, cando.a2.interaction | lenda (can, may) and fwete (must) before the verb; negated with ve at the end
want-someone-to-zola | Want someone to do: zola + person + verb | grammar | A2 | likes-and-dislikes | cando.a2.grammar, cando.a2.interaction | zola + the person + the bare verb for wanting someone to do something; the bare verb works as a subjunctive
comparison-luta | Comparing with luta | grammar | A2 | copula-kele-ke | cando.a2.grammar | X ke + quality + luta Y (X surpasses Y) for comparison, and kuluta (most) for the superlative
relative-ya | Relative clauses with ya | grammar | A2 | connective-ya, past-aka | cando.a2.grammar, cando.a2.reading | ya + clause after the noun for who, which and that (the person who came, the person I saw); yina often comes between noun and clause
complementiser-nde | Say that, think that: nde | grammar | A2 | present-progressive-ke | cando.a2.grammar, cando.a2.mediation | nde introduces what is said or thought (tuba nde, banza nde); it can be left out after think
applicative-ila | For someone: the -il-/-el- suffix | grammar | A2 | imperative-kg | cando.a2.grammar, cando.a2.interaction | The suffix -il- or -el- before the final vowel adds a person the action is for or against (buy for me); frequent in requests
reciprocal-ana | Each other: -ana | grammar | A2 | perfect-me | cando.a2.grammar | The suffix -ana for each other and for meeting and marrying (monana, balana)
reflexive-mosi | Myself, yourself: pronoun + mosi | grammar | A2 | personal-pronouns-kg, numbers-after-noun | cando.a2.grammar | The pronoun + mosi (one) for reflexives and for emphasis and alone (he himself, he alone)
serial-verbs-baka | Verb chains: baka ... and give, take, go | grammar | A2 | past-aka | cando.a2.grammar, cando.a2.speaking | Two verbs in a row share a subject: baka (take) + object + verb, telema kwenda (get up and go), and pesa (give) after an object
reduplication-kg | Doubling words | grammar | A2 | common-adjectives | cando.a2.grammar, cando.a2.vocabulary | Doubling a word intensifies or spreads it (very slowly, very fast); some words exist only doubled
ordinal-numbers-ya | First, second: ya + number | grammar | A2 | connective-ya, numbers-after-noun | cando.a2.grammar, cando.a2.reading | Ordinals are ya + the number (the second person); first is ya ntete
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Market and shop words, quantities, change, mobile money (M-Pesa, Airtel Money, Orange Money) and the two francs
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Taxi, bus, motorbike taxi, boat and train, tickets and fares
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, pain, the pharmacy and the clinic; feeling pain and hunger with wa (perceive)
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Daily activities, work, water and market runs, church on Sunday
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football, music, dancing, visits and the weekend
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character, mostly with ya + noun or ke + quality
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Joy, sorrow, fear, anger and shame, often with mona or wa (see, feel)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Animals, plants, rivers and forest, with male and female animals marked by ya bakala and ya nkento
colors-vocab | Colours | vocabulary | A2 | connective-ya | cando.a2.vocabulary | A few colour words (white, black, red) and colours described by comparison with ya (the colour of cassava leaves for green); French colour names are common
french-loan-layer-kg | French words in Kituba | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.reading | The French layer: numbers above ten, school, administration, technology and many job names, adapted to open syllables (lupitalu) or kept as French; tagged by origin so content can track it
na-tone-pairs | na and ná | pronunciation | A2 | conjunction-na-ye, penultimate-stress-tone | cando.a2.phonology, cando.a2.listening | Tone separates some word pairs, most usefully na with a low tone (with, at) and ná with a high tone (and); recognised and modelled, not scored at launch
regional-s-z-f-v | s or z, f or v | pronunciation | A2 | five-vowels-kg | cando.a2.phonology, cando.a2.listening | In the western variety some words use z for s and v for f (masa or maza, water); both are accepted in grading and spelling
loan-adaptation-kg | Saying French words the Kituba way | pronunciation | A2 | open-syllables-kg | cando.a2.phonology | French loans lose nasal vowels and final consonants and gain vowels; learners should accept both the adapted and the French pronunciation they hear
everyday-connectors | Everyday connectors | phrasing | A2 | conjunction-na-ye | cando.a2.writing, cando.a2.speaking | And, but (kansi), then, after that (na nima), because (sambu) and so, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | future-ta-ata, numbers-time | cando.a2.interaction | Inviting, suggesting, accepting and declining, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Paying and confirming with mobile money, topping up airtime, booking a ticket
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice, voice note or radio announcement
group-task-language | Group task language | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.online | Suggesting, asking what others think and dividing a simple task
polite-requests | Polite requests | register | A2 | applicative-ila, kin-address-terms-kg | cando.a2.interaction | Requests softened with address terms, please (from French s'il vous plaît or a Kituba softener) and the -ila form (do it for me); a bare command to an elder is rude
informal-messages | Chat style | register | A2 | greetings-politeness | cando.a2.online, cando.a2.writing | WhatsApp and SMS style: French-Kituba mixing, spelling variants (mpe and mpi, samu and sambu, nketo and nkento) and dropped prefixes; recognised and accepted in chat-style answers
occasion-formulas-kg | Condolences, congratulations, blessings | register | A2 | greetings-politeness | cando.a2.interaction, cando.a2.writing | What to say after a death (matanga, the mourning gathering), at a wedding or birth, at Christmas and New Year, and the Christian blessings (Nzambi ...) woven into everyday speech
french-lingala-mixing | French and Lingala in Kituba speech | register | A2 | french-loan-layer-kg | cando.a2.listening, cando.a2.interaction | Speakers mix French words and, in Kinshasa, Lingala words into Kituba sentences; Okiri accepts the mixed words natives use and never requires them
```

### B1 (32 concepts)

```concepts
focus-cleft-si | It is X that: si ... ya | grammar | B1 | relative-ya | cando.b1.grammar, cando.b1.speaking | si before the focused phrase, then ya + the rest, for contrast and emphasis (it is this book he bought)
conditional-kana | If: kana | grammar | B1 | future-ta-ata | cando.b1.grammar, cando.b1.speaking | kana (if) with the present, perfect or future in the result; real and likely conditions
time-clauses-kg | When, before, after | grammar | B1 | relative-ya | cando.b1.grammar, cando.b1.speaking | ntangu (when, at the time that), na ntwala ya (before), na nima ya (after) and tii (until) to order events in a story
purpose-cause-sambu | Because and in order to: sambu | grammar | B1 | infinitive-ku | cando.b1.grammar, cando.b1.writing | sambu (because) before a clause and sambu na (in order to, for) before a ku-verb or noun
reported-speech-kg | Reporting what people said | grammar | B1 | complementiser-nde | cando.b1.grammar, cando.b1.mediation | Reporting with tuba nde and other speech verbs, choosing direct or indirect speech, and the pronoun and time-word shifts; news uses it constantly
stative-ama-forms | Be done, be seen: -ama and -ana forms | grammar | B1 | reciprocal-ana | cando.b1.grammar, cando.b1.reading | Derived verbs in -ama and -ana that describe a state or an action undergone (be born, be seen, seem); APiCS reports no true passive, so news uses these forms or bo (they) for it was done
even-also-ataa-mpi | Even and also | grammar | B1 | conjunction-na-ye | cando.b1.grammar | ataa (even) before the phrase and mpi (also, even) after it
indefinites-kg | Somebody, nobody, everyone | grammar | B1 | negation-final-ve, numbers-after-noun | cando.b1.grammar | konso (each, any), yonso (all), muntu mosi ve (nobody), bantu (people, someone) and bima (things, something)
relative-resumptive-na-yo | The pen I wrote with | grammar | B1 | relative-ya | cando.b1.grammar, cando.b1.writing | When the relative clause needs na (with, at), a pronoun is left at the end of it (na yo, na yandi)
causative-isa | Make someone do: -is- | grammar | B1 | applicative-ila | cando.b1.grammar, cando.b1.vocabulary | The suffix -is- or -es- for making or helping someone do something (sadisa, help, from sala, work); many such verbs are learnt as words (verify the productive range)
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Jobs, school and university words, mostly French loans fitted into Kituba frames
technology-internet-vocab | Technology and the internet | vocabulary | B1 | french-loan-layer-kg | cando.b1.vocabulary | Phones, data, WhatsApp, TikTok and mobile money, nearly all in French or English
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, plots, building materials, water and electricity cuts
everyday-admin-vocab | Everyday admin | vocabulary | B1 | french-loan-layer-kg | cando.b1.vocabulary | ID papers, offices, fees and queues, often in French
false-friends | False friends | vocabulary | B1 | french-loan-layer-kg | cando.b1.vocabulary | Words that look like French, Portuguese or Lingala words but mean something else; contents keyed by native language
faith-and-church-vocab | Church and faith | vocabulary | B1 | occasion-formulas-kg | cando.b1.vocabulary, cando.b1.listening | God, prayer, church, choir, pastor and the vocabulary of Catholic, Protestant, Kimbanguist and revival churches, which fill much of the Kituba media
farming-and-river-vocab | Fields, cassava and the river | vocabulary | B1 | food-drink-vocab, nature-and-animals-vocab | cando.b1.vocabulary | Cassava growing and processing, fields, fishing, boats and the Congo and Kwilu rivers, the setting of much rural news
lingala-kituba-cognates | Kituba and Lingala side by side | vocabulary | B1 | french-lingala-mixing | cando.b1.vocabulary, cando.b1.mediation | Shared and different everyday words in Kituba and Lingala (mbote in both), for learners who know or hear Lingala; keyed to the Lingala course
short-forms-ke-me | kele to ke, mene to me | pronunciation | B1 | present-progressive-ke, perfect-me | cando.b1.phonology, cando.b1.listening | In normal speech kele shortens to ke and mene to me, vowels merge across words and ku- is often dropped; recognised, and both forms accepted
spoken-fillers | Spoken fillers | phrasing | B1 | greetings-politeness | cando.b1.interaction | Fillers and hesitation markers, many from French (bon, alors), and Kituba ones
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent fixed expressions, attested in captions or a cited source only
sequencing-a-story | Sequencing a story | phrasing | B1 | time-clauses-kg, past-progressive-vandaka | cando.b1.speaking, cando.b1.writing | Telling a story or a film plot in order with the past, the narrative bare verb and vandaka for background
expressing-opinion | Expressing opinion | phrasing | B1 | complementiser-nde | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with banza nde and similar frames
cause-and-consequence | Cause and consequence | phrasing | B1 | purpose-cause-sambu | cando.b1.speaking, cando.b1.writing | Because, so, that is why
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem, complaining politely and asking for a fix
hopes-plans-ambitions | Hopes plans ambitions | phrasing | B1 | future-ta-ata, want-someone-to-zola | cando.b1.speaking | Talking about hopes, plans and ambitions
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying on YouTube, Facebook and WhatsApp groups, with the French and Lingala mixing found there
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Summarising a short news item or post
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions-kg | cando.b1.interaction, cando.b1.mediation | Checking and confirming by repeating back
informal-go-between | Informal go between | phrasing | B1 | checking-understanding | cando.b1.mediation | Relaying between a French or Portuguese speaker and a Kituba speaker, for example at a family visit or a market
formal-register | Formal register | register | B1 | polite-requests | cando.b1.writing, cando.b1.reading | Formal speech and writing: full forms (kele, mene), fewer French words, careful address terms, church and official styles
radio-news-register-kg | Radio and TV news Kituba | register | B1 | formal-register | cando.b1.listening, cando.b1.reading | The style of Radio Okapi and RTNC bulletins: place-name openers, French institution names kept, ba- added to French nouns, ikele for kele, long ya chains
```

### B2 (25 concepts)

```concepts
verb-fronting-focus | Focusing the action itself | grammar | B2 | focus-cleft-si, infinitive-ku | cando.b2.grammar, cando.b2.speaking | Putting the ku-verb at the front with ya and repeating the verb (it is the way he eats), for emphasis on the action
tense-sequences-kg | Combining tense markers | grammar | B2 | past-progressive-vandaka, conditional-kana | cando.b2.grammar, cando.b2.writing | Combining vandaka, me, ta and -aka for had done, would have, was going to and future in the past in narratives and reports (verify the attested combinations)
nominalisation-kg | Nouns from verbs | grammar | B2 | infinitive-ku, noun-prefix-plurals-kg | cando.b2.grammar, cando.b2.reading | ku- infinitives as nouns and abstract nouns in ki-, lu- and bu- (kimfumu, luzingu, bumonisi), the backbone of news and argument
bulletin-grammar | News bulletin grammar | grammar | B2 | radio-news-register-kg, reported-speech-kg | cando.b2.grammar, cando.b2.listening | The compressed sentences of bulletins: place: subject me verb, reported speech with bo me tuba nde, and long noun chains with ya
kongo-forms-recognition | Kongo language forms | grammar | B2 | kikongo-ya-leta-awareness, connective-ya | cando.b2.grammar, cando.b2.listening | Recognising forms of the Kongo languages heard in songs, church and Angolan speech: class agreement (kia, dia, lwa), the e- and o- prefixes, ka ... ko negation, muna and vana, vova for speak; recognition only
news-and-media-vocab | News and media | vocabulary | B2 | radio-news-register-kg | cando.b2.vocabulary | Broadcast and online news vocabulary
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Government, provinces, elections, security and humanitarian terms, worded neutrally
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Trade, prices, the franc, the port of Matadi, mining and farming economy
science-environment-vocab | Science and environment | vocabulary | B2 | health-vocab | cando.b2.vocabulary | Health campaigns, forest, river, climate and disease outbreaks
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary | Music, theatre, film, dance and their genre names
word-building | Word building | vocabulary | B2 | nominalisation-kg | cando.b2.vocabulary | Families of words from one stem with ku-, ki-, lu-, mu- and the suffixes -il-, -is-, -ana
regional-lexicon-kg | DRC and Congo-Brazzaville words | vocabulary | B2 | kikongo-ya-leta-awareness | cando.b2.vocabulary, cando.b2.listening | Everyday words that differ between the DRC (Kongo Central, Kinshasa, Kwilu and Kwango) and Congo-Brazzaville (Munukutuba); both are accepted
regional-accent-recognition-kg | Regional accents | pronunciation | B2 | regional-s-z-f-v | cando.b2.phonology, cando.b2.listening | Hearing the western, eastern (Bandundu) and northern (Congo-Brazzaville) accents and Kinshasa speech shaped by Lingala; recognition only
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Moreover, however, on the other hand, consequently
concession-and-opposition | Concession and opposition | phrasing | B2 | argument-connectors | cando.b2.writing | Although, even if, despite, whereas, with ataa and kansi
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | expressing-opinion | cando.b2.mediation | Inviting reactions and building on others' ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | conditional-kana | cando.b2.speaking | Perhaps, it seems (ke monana), as far as I know
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking to others' contributions and handling misunderstandings in a group thread
polite-disagreement | Polite disagreement | phrasing | B2 | formal-register | cando.b2.interaction | Disagreeing while showing respect to elders and peers
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | In other words, that is to say, restating
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on the arguments and significance of a detailed text or talk
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | Introducing, developing and concluding an argument
verb-noun-collocations | Verb noun collocations | phrasing | B2 | common-verbs | cando.b2.vocabulary | Fixed verb and noun pairings (sala kisalu, baka nzila) that differ from the learner's language
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Notices, reports and official messages in Kituba, and where French is expected instead
code-switching-awareness-kg | When to mix and when not to | register | B2 | french-lingala-mixing | cando.b2.interaction, cando.b2.listening | Where French, Lingala or Portuguese mixing fits (city talk, chat, comedy) and where it does not (church, elders, news), and what heavy mixing signals
```

### C1 (22 concepts)

```concepts
discourse-particles-kg | Discourse words: kaka, mpenza, kibeni, nde | grammar | C1 | even-also-ataa-mpi | cando.c1.grammar, cando.c1.speaking | Particles that shade meaning in speech: kaka (only, just), mpenza and kibeni (really, very), nde as a quotation and emphasis marker
church-register-recognition | Bible and hymn language | grammar | C1 | kongo-forms-recognition, faith-and-church-vocab | cando.c1.grammar, cando.c1.reading | Recognising the older and Kongo-coloured grammar of Bible translations and hymns (nkunga) that many listeners know by heart; recognition only
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Abstract and academic vocabulary, and where Kituba borrows French for it
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Proverbs (bingana) and references to songs, sermons and history; only attested ones are taught
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms, including Kituba against French words
kongo-history-culture-vocab | Kongo history and culture | vocabulary | C1 | arts-culture-vocab | cando.c1.vocabulary, cando.c1.mediation | The Kingdom of Kongo and Mbanza Kongo, Kimpa Vita, Simon Kimbangu, independence history, and the words of rituals and ceremonies, told neutrally
ideophones-kg | Sound words and ideophones | vocabulary | C1 | reduplication-kg | cando.c1.vocabulary, cando.c1.listening | Ideophones and doubled sound words (very soft, the cock's crow) heard in storytelling, comedy and songs
expressive-intonation | Expressive intonation | pronunciation | C1 | question-intonation, short-forms-ke-me | cando.c1.phonology | Intonation and lengthening for surprise, irony and emphasis in storytelling and comedy
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing and persuading at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | kongo-history-culture-vocab | cando.c1.mediation | Explaining Kongo, Congolese and church references to outsiders
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Using idioms naturally
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement in talk and comedy
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story, ideophones-kg | cando.c1.speaking | Telling a story or folk tale (nsamu) with suspense, ideophones and dialogue
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining information from several sources, including French ones
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idiomatic-fluency | cando.c1.listening | Wordplay and humour in comedy, theatre and songs
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Cohesive long texts with reference and linking
register-switching | Register switching | register | C1 | code-switching-awareness-kg | cando.c1.interaction, cando.c1.online | Switching between church, family, street, office and broadcast registers
online-tone-and-register | Online tone | register | C1 | online-collaboration | cando.c1.online | Adapting tone and register in comments, groups and messages
strong-language-awareness | Strong language | register | C1 | register-switching | cando.c1.listening | Recognising insults and taboo words in comedy and street talk, and why not to use them; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | radio-news-register-kg | cando.c1.reading, cando.c1.writing | The registers of radio editorials, school readers, sermons and the small written literature
youth-and-city-slang-kg | Youth and city slang | register | C1 | code-switching-awareness-kg | cando.c1.listening, cando.c1.vocabulary | Recognising Kinshasa and Brazzaville youth slang that mixes Lingala, French and Kituba; recognition only
```

### C2 (15 concepts)

```concepts
fine-aspect-choice-kg | Fine tense and aspect choice | grammar | C2 | tense-sequences-kg, verb-fronting-focus | cando.c2.grammar, cando.c2.speaking | Choosing among the bare verb, -aka, me, ke, vandaka and ta and the focus constructions to convey exact stance, even under pressure
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary, cando.c2.reading | Connotation of near-synonyms and of Kituba against Kongo and French words
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Older, ritual and literary vocabulary from hymns, proverbs and Kongo tradition
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using tone, stress and timing so finer points of meaning are clear
regional-accents | Regional accents | pronunciation | C2 | regional-accent-recognition-kg | cando.c2.phonology, cando.c2.listening | Following every Kituba region and Kituba spoken by Kongo, Lingala and Yaka speakers; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.interaction, cando.c2.listening | Allusions to proverbs, hymns, songs and history, and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register, understatement and irony
fine-modification | Fine modification | phrasing | C2 | synonym-precision | cando.c2.speaking, cando.c2.interaction | Precise degree and qualification
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Conventions of reports, speeches, sermons and songs
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and calming misunderstandings and emotional reactions online
self-repair-and-restructuring | Self repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.speaking, cando.c2.interaction | Restructuring around a difficulty so smoothly others hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, regional-lexicon-kg | cando.c2.listening, cando.c2.speaking | What French-heavy, Lingala-heavy, Kongo-coloured or rural speech says about a speaker, and the views some Kongo speakers hold about Kikongo ya Leta
institutional-and-diplomatic-register | Institutional register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Court, provincial assembly and public-information Kituba, and how it borrows from French
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Kituba and Kongo speakers, the DRC, Congo-Brazzaville and Angola, the diaspora in Belgium, France and Portugal, and generations within a family
```
