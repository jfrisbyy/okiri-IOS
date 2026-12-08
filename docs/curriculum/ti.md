# Tigrinya (ti): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Tigrinya needs: the fidel
script (an abugida of syllable characters) with Tigrinya's own letters for the pharyngeals and
the softened k and q, the separate article እቲ/እታ, gender in "you", "he/she", "you all" and
"they", the copula እዩ and the existential ኣሎ, the imperfective, perfective and gerund, the
present with ኣሎ, relative clauses with ዝ-, negation with ኣይ-…-ን, broken plurals, gemination,
ejectives and pharyngeals, and the two calendars. It is not a translation of the French map or
of the Amharic map (`am.md`), although the script track shares its engine with Amharic. Claude
drafted it from reference descriptions, a frequency count of real Tigrinya web text made for this
map, native YouTube titles read today, and general knowledge. **No native speaker or Tigrinya
linguist has reviewed it.**

**Launch level.** Tigrinya is one of five languages "under measured review (not yet on the
list)" (`redesign-pass3-notes.md`, 8 December 2026, with Amharic, Yoruba, Hausa and Oromo). This
map is written to the full-launch standard so the owner can decide on real material. The
readiness brief, with the speech stack, the engine requirements and the survey of what is
available to close each gap, is `docs/languages/ti.md`.

**A politically sensitive language.** Tigrinya is the main language of Eritrea and of the
Tigray region of Ethiopia, two communities divided by the 1998–2000 border war, the 2020–22
Tigray war and today's tensions (several news titles read today concern Eritrea–Ethiopia
military tension [V-att: YouTube titles]). The map never treats one variety as the correct one,
teaches both calendars, and keeps conflict topics recognition-only (brief §6).

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources; "[V, secondary]"
  means through a secondary summary (Wikipedia's *Tigrinya language* article, or a search
  result), not the primary text.
- **[M]** measured here: letter, order, row, punctuation and spelling-variant counts from the
  whole FineWeb-2 `tir_Ethi` train split (72,033 documents, 29.2M Ethiopic word tokens, 107.3M
  Ethiopic letters), split where stated by source domain (Eritrean sites, Tigray sites,
  international broadcasters), and Unicode properties from Python's `unicodedata`.
- **[M-att]** the written form occurs in that FineWeb-2 split (the string is real usage). The
  gloss and the grammatical analysis are still [I]. Web text is skewed to news, politics and
  church sites (17.2% of words come from ten religious domains [M]), so attestation proves only
  that a spelling exists.
- **[V-att: source]** the form appears in a native title read today (YouTube titles of BBC News
  ትግርኛ, Tigrai Media Corporation, EMMA TUBE and others).
- **[I]** from my own knowledge, not checked here. *(judgement)* marks a placement or design
  decision that is mine; **(verify)** marks a form or claim a reviewer should check first.
- **Every example form without [M-att], [V-att], [M] or [V] is [I].** Forms are kept minimal:
  single words, affixes and two-word chunks; there are no invented sentences. In line with
  `can-do.md` §3, affixes and function words appear as labels.

---

## Dialect, orthography and the variety decision

**Variety taught: the shared written standard, with two home varieties for speech.** Wikipedia
says Tigrinya dialects differ "phonetically, lexically, and grammatically", that none is accepted
as a standard, and that the Asmara dialect is the one most used in books, films and news
[V, secondary]. Eritrea and Tigray each have their own media, schools and spelling habits, and
learners (mostly heritage learners in the diaspora) belong to one family or the other. The
decision *(judgement; owner decision in the brief, §1)*:

- **One grammar core.** Almost all grammar concepts are shared; the map teaches them once.
- **The learner picks a home variety at onboarding:** **Eritrean** (Asmara-based) or **Tigray**
  (Mekelle-based), with "not sure" defaulting to the Eritrean track because it is the variety of
  most books, films and diaspora media [V, secondary] and of most of the web text measured here
  [M]. The choice changes only the forms Okiri shows first and the reference audio; **the grader
  accepts both varieties everywhere**, silently.
- **Where the varieties differ in frequent words,** the content shows the home form and labels the
  other on tap (`eritrean-and-tigray-forms`, A2). Measured examples, by source domain [M]:
  - "now": ሕጂ on Eritrean sites (10,701 against 1,351 for ሕዚ), ሕዚ on Tigray sites (1,446 against
    133 for ሕጂ);
  - injera: ጣይታ on Eritrean sites (36) and none on Tigray sites, where only እንጀራ appears (31);
  - car: ማኪና (640) and መኪና (3,188) both attested [M-att]; which variety prefers which is
    (verify).
- **Recognised, not taught for production:** regional speech of Eritrean and Tigray districts
  (`regional-accents`, `regional-varieties-recognition-ti`, C2); urban youth slang (C1); Ge'ez
  church phrases (C2).

**Orthography: the fidel as Tigrinya writers use it.** What it means for Okiri:
- **The script.** An abugida: each character writes a consonant plus a vowel; a row holds one
  consonant in seven vowel orders (ä, u, i, a, e, ɨ or no vowel, o). Gaim and Park count 32 base
  consonants × 7 orders plus 5 labialised sets × 5 orders = 249 characters for Tigrinya [V]. Left
  to right, spaces between words, no capital letters.
- **Tigrinya's own letters.** The pharyngeal rows ሐ (ħ) and ዐ (ʕ) are separate sounds from ሀ
  (h) and አ (glottal stop) [V, secondary], unlike Amharic, where they are homophones. The rows ኸ
  and ቐ write k and q' softened after a vowel [V, secondary]. Shares of letters [M]: ሐ 2.82%, ዐ
  2.02%, ሀ 1.37%, ኸ 1.44%, ቐ 0.69%.
- **Gemination is not written** [V]: ቀረበ is *qäräbä* "he approached" or *qärräbä* "he
  offered" (Gaim and Park, and Wikipedia). The sixth order does not say whether a short vowel is
  pronounced. Both are learnt by ear and shown by the reading aid (§ Script track).
- **Two letter pairs are spelt interchangeably.** ሰ/ሠ (ሠ is 0.04% of letters, almost gone [M])
  and ጸ/ፀ. Wikipedia notes that in Eritrea one of the s/s' series is now old-fashioned
  [V, secondary]. The measurement shows a clean split by country [M]: on Eritrean sites ጸ is 14.5‰
  of letters and ፀ 0.83‰; on Tigray sites ጸ is 1.73‰ and ፀ 15.97‰. Word pairs: ጽቡቕ 10,549 /
  ፅቡቕ 1,373; ጸገም 10,606 / ፀገም 3,992; ጸሓይ 2,249 / ፀሓይ 519 [M]. ኀ is 0.03% of letters [M].
- **Okiri's policy** *(judgement)*: Okiri's own text spells ጸ or ፀ by the learner's home variety;
  the grader **folds ሰ/ሠ and ጸ/ፀ silently** at every level. It **never** folds ሀ/ሐ, አ/ዐ, ከ/ኸ
  or ቀ/ቐ, because in Tigrinya those change words. This matches the round-4 measurement scorer
  (`ios/tools/language-readiness/round4/score_ethiopic_folded.py`, which folds only ሠ→ሰ and ፀ→ጸ
  for `tir`) [V-doc].
- **Word-initial a** is written with the fourth order ኣ in Tigrinya (ኣብ 917,134) far more than
  with አ (አብ 39,064, 4.1%) [M]; both are accepted, ኣ is taught.
- **The copula** is written whole (እዩ 313,080, ኢዩ 57,004) or fused to the previous word (ዩ,
  'ዩ) [M]; all accepted.
- **Punctuation** [M]: full stop ። (1,323,644), the old word divider ፡ (1,034,091, still very
  common, and the colon of clock times: "1፡00" [V-att]), comma ፣ (360,700), ፥ (82,211), ፤
  (63,004), ፦ (11,720); questions take ? (65,393) or ፧ (16,173); two colons "::" for a full stop
  in chat (11,895).
- **Numbers.** Western digits in daily life; Ethiopic numerals in church texts, chapters and some
  dates (፲ 2,281, ፩ 1,532, ፻ 813 [M]). Gaim and Park say native numerals have been supplanted
  [V]. Taught at A2 for recognition.
- **Dates and clocks differ by variety.** Eritrean media give Gregorian dates with Tigrinya month
  names: "29 ጥሪ 2026" (BBC News ትግርኛ, 29 January 2026) and "ሰሉስ 17 ሕዳር 2026" (EMMA TUBE,
  Tuesday 17 November 2026) [V-att]. Tigray media use the Ethiopian calendar and clock: "ሕዳር
  28/2019 ዓ.ም" and "ምሸት ሰዓት 1፡00" (Tigrai Media Corporation, 7 December 2026, 7 pm)
  [V-att]. **The same month name, ሕዳር, is November in one and roughly 10 November to 9 December
  in the other** [I: Ethiopian calendar arithmetic]. `calendars-and-clocks-ti` (A1) teaches the
  learner's home system first and the other for recognition.
- **Romanised Tigrinya** is common in comments; the TiALD dataset of YouTube comments includes
  Latin transliterations [V]. Informal spellings use x for ጸ, as channel names read today show
  ("Laza Hxanat" for ላዛ ህጻናት, "Kowakbti Hixanat" for ከዋኽብቲ ህጻናት, "Xbah Podcast" for ጽባሕ)
  [V-att]. Okiri accepts romanised input in chat tasks at every level (§ Script track).

**Naming.** "Tigrinya" / ትግርኛ (11,839 [M-att]; ትግሪኛ 299). English spellings include Tigrigna
and Tigrinia. Not to be confused with Tigre (ትግረ), a different language of Eritrea. Tigrinya is
presented as a language of Eritrea and of Tigray, never as "Eritrean" or "Ethiopian" alone (brief
§6).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).

**Heritage learners are the core audience.** Wikipedia gives 9.9 million native speakers
(2022–23) [V, secondary]; Gaim and Park, about 10 million [V]. Large diaspora communities live in
Germany, Sweden, Norway, the Netherlands, Switzerland, the UK, Israel and North America (figures
in the brief, §3.6). Diaspora children often understand family Tigrinya, speak some, and cannot
read fidel. They place in through a level check and take the script track separately (judgement
call 8). Swedish and French public-service sites publish refugee information in Tigrinya
(informationsverige.se and refugies.info, 641,534 words in the web split [M]), a sign of the
asylum-seeker population and of an adult-learner audience among caseworkers and volunteers.

**Reference descriptions.** No CEFR reference description for Tigrinya was found [I]. The order
rests on:
- **Leslau 1941:** Leslau, W., *Documents tigrigna: grammaire et textes*, Klincksieck [I]; the
  rule source HornMorpho names for Tigrinya [V].
- **Mason 1996:** Mason, J. (ed.), *Tigrinya Grammar*, Red Sea Press [I], a learner grammar.
- **Kane 2000:** Kane, T. L., *Tigrinya-English Dictionary*, Dunwoody [I]; the lexicon source of
  HornMorpho's Tigrinya analyser [V].
- **Gaim and Park 2025:** *Natural Language Processing for Tigrinya: Current State and Future
  Directions*, arXiv 2507.17974 (v3, 30 December 2025) [V], for the script count, gemination and
  resources.
- **WP:** the Wikipedia *Tigrinya language* article, read today [V, secondary].
- **Counts [M]:** the FineWeb-2 split above, overall and by source domain.
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`); the script gate is separate
(A1 section).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 19 | 12 | 6 | 1 | 1 | 63 |
| Vocabulary | 16 | 10 | 6 | 7 | 4 | 2 | 45 |
| Pronunciation | 26 | 5 | 2 | 1 | 1 | 2 | 37 |
| Phrasing | 5 | 5 | 11 | 10 | 10 | 7 | 48 |
| Register | 4 | 5 | 2 | 3 | 5 | 4 | 23 |
| **All concepts** | 75 | 44 | 33 | 27 | 21 | 16 | 216 |
| **Counted for level-up** (excluding pronunciation, D8) | 49 | 39 | 31 | 26 | 20 | 14 | 179 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads fidel without romanisation; greets by gender and number, introduces self, shops in nakfa or birr, reads a date in the home calendar, with help | Uses the gerund, has-done, will, relative clauses, must and let's; talks about the past and plans; meets the other variety's frequent forms | Independent on familiar topics: conditions, the passive, reported speech with ኢሉ; follows talk shows, podcasts and slow news | Follows TV news, films and series, argues and hedges, reads news style | Fluent: proverbs, ideophones, verse with hidden meanings recognised, register switching, slang recognised | Understands virtually everything, including regional speech and Ge'ez phrases; mediates between Eritreans and Tigrayans, faiths, generations and the diaspora |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,500+ | ~10,000+ |
| **Feed media the learner can follow** | Children's songs (Beles Bubu, Mesob Hixanat, Kowakbti Hixanat), learner channels, cooking with strong visuals, all with fidel captions | Slow vlogs, short stories read aloud, simple interviews, music videos with the two-line limit | Podcasts and audiobooks (Kezahta, Eri Meskerem stories), sports news, BBC and VOA Tigrinya read clearly | Eri-TV, Tigrai TV and BBC news, films and series (HDMONA, Mara), comedy sketches | Fast comedy, songs with double meanings, slang | Anything: parliament and official speeches, church recitation, regional radio |

**Total:** 216 concepts. A1 (75) is the largest level because it carries the script
track: 19 `script-` concepts plus `alphabet-and-spelling-aloud`. Without them A1 has
55 concepts, five of which are sound concepts the script track leans on.

**Shared ids moved, kept or left out.** All 103 shared ids are used at their default levels.
`question-intonation` is kept at A1 because yes/no questions without ዶ are heard [I] (verify,
judgement call 6). Tigrinya-specific additions include the script track (with
`script-pharyngeal-letters`, `script-spirant-letters` and `script-variant-letters`, which differ
from Amharic), `calendars-and-clocks-ti`, `eritrean-and-tigray-forms`,
`gender-in-verbs-and-address-ti`, `definite-article-eti`, `present-with-allo`,
`question-particle-do`, `broken-plurals`, `stative-perfect-ti`, `compound-verbs-bele`,
`reported-speech-ilu`, `pharyngeal-consonants`, `spirantised-velars`,
`conflict-and-identity-sensitivity` and `qene-and-double-meaning`.

**Counting.** Tigrinya attaches ብ-, ን-, ዝ-, ከም-, the possessive and object suffixes and -ን
("and") to words, and verbs carry subject and object affixes. The frequency list therefore ranks
**lemmas** from a morphological analyser (HornMorpho; brief §E), with ሰ/ሠ and ጸ/ፀ folded first.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** the market (ዕዳጋ) and the corner shop (ድኳን), buses and minibuses, coffee
with neighbours, prices in nakfa (Eritrea) or birr (Tigray), a date in the home calendar;
greeting a man, a woman and a group differently.

**The script track** is the first part of A1: 19 `script-` concepts plus
`alphabet-and-spelling-aloud`, described under § Script track. Sound first, real words only.

- Grammar (24): `sov-word-order-ti`, `personal-pronouns-ti`, `copula-eyu`, `existential-allo`, `possession-alleni`, `noun-gender-ti`, `definite-article-eti`, `plural-suffixes-ti`, `object-marker-ne`, `possessive-suffixes-ti`, `genitive-nay`, `prepositions-ti`, `demonstratives-ti`, `adjectives-ti`, `imperfective-present-ti`, `present-with-allo`, `perfective-past-ti`, `gender-in-verbs-and-address-ti`, `negation-ay-n`, `imperatives-ti`, `question-words-ti`, `question-particle-do`, `want-and-can-ti`, `and-n-n-coordination`.
- Vocabulary (16): `everyday-vocab`, `numbers-time`, `calendars-and-clocks-ti`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (26): `script-fidel-basics`, `script-core-rows-set1`, `script-vowel-orders`, `script-sixth-order`, `script-core-rows-set2`, `script-pharyngeal-letters`, `script-spirant-letters`, `script-ejective-letters`, `script-derived-rows`, `script-remaining-rows`, `script-irregular-forms`, `script-variant-letters`, `script-labialised-forms`, `script-gemination-unwritten`, `script-confusable-letters`, `script-punctuation`, `script-handwriting-strokes`, `script-keyboard-input`, `script-reading-fluency`, `alphabet-and-spelling-aloud`, `seven-vowels-ti`, `pharyngeal-consonants`, `spirantised-velars`, `ejective-consonants-ti`, `gemination-contrast-ti`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `polite-plural-address`, `titles-and-address-terms-ti`, `religious-everyday-formulas-ti`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `sov-word-order-ti` | grammar | Subject, object, verb, with the copula or verb last and the subject often dropped because the verb shows the person | — | — | WP [V, secondary]; Leslau 1941 [I]; Mason 1996 [I] |
| `personal-pronouns-ti` | grammar | Ten pronouns: I, you (man), you (woman), he, she, we, you all (men or mixed), you all (women), they (men or mixed), they (women); usually dropped | ኣነ, ንስኻ, ንስኺ, ንሱ, ንሳ, ንሕና, ንስኹም, ንስኽን, ንሳቶም, ንሳተን [M-att] | — | WP [V, secondary]; Leslau 1941 [I]; Mason 1996 [I] |
| `copula-eyu` | grammar | እዩ and its person forms for X is Y, spelt with እ- or ኢ- (both common), and the negative ኣይኮነን | እየ, ኢኻ, ኢኺ, እዩ/ኢዩ, እያ, ኢና, እዮም, ኣይኮነን [M-att] | `personal-pronouns-ti`, `sov-word-order-ti` | WP (እዩ) [V, secondary]; FineWeb-2 counts [M] |
| `existential-allo` | grammar | ኣሎ (masculine), ኣላ (feminine), ኣለዉ (plural) for there is or is somewhere, የለን for there is not; also I am (somewhere) | ኣሎ, ኣላ, ኣለዉ/ኣለው, ኣለኹ, የለን [M-att] | `copula-eyu` | WP (ኣሎ) [V, secondary]; FineWeb-2 counts [M] |
| `possession-alleni` | grammar | Have is there is plus an object suffix (ኣለኒ I have, ኣለካ you have); not having uses የብለይን and its person forms | ኣለኒ, ኣለካ, ኣለዎ, የብለይን, የብሉን [M-att] | `existential-allo` | Leslau 1941 [I]; Mason 1996 [I] |
| `noun-gender-ti` | grammar | Nouns are masculine or feminine, mostly by natural sex; gender shows in the article, the demonstrative, adjectives and the verb | ወዲ/ጓል [M-att] | — | WP [V, secondary] |
| `definite-article-eti` | grammar | A separate article before the noun, from the demonstrative: እቲ (masculine), እታ (feminine), እቶም and እተን (plural); no indefinite article, ሓደ or ሓንቲ for a certain one | እቲ, እታ, እቶም, እተን [M-att] | `noun-gender-ti` | WP (እታ ጓል) [V, secondary]; FineWeb-2 counts [M] |
| `plural-suffixes-ti` | grammar | The external plurals -ታት and -ኣት (and -ኦት for people), learnt with frequent nouns; the broken plurals come at A2 | ሰባት, ከተማታት, ሃገራት [M-att] | `noun-gender-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `object-marker-ne` | grammar | ን- before a definite or named object and before pronouns (to me, to him); the same prefix marks for and to | ንዓይ, ንዓኻ, ንዕኡ [M-att]; ነቲ [M-att] | `definite-article-eti`, `sov-word-order-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `possessive-suffixes-ti` | grammar | Possession as a suffix on the noun, with gender for your and his or her (my name, your name to a man or a woman, his name, her name) | ስመይ, ስምካ, ስምኪ, ስሙ, ስማ, ገዛና, ኣደይ [M-att] | `noun-gender-ti`, `personal-pronouns-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `genitive-nay` | grammar | ናይ before the possessor (of Eritrea, of the school), also as mine and yours with suffixes; very frequent in names of organisations | ናይ, ናይቲ [M-att] | `possessive-suffixes-ti` | FineWeb-2 counts [M] |
| `prepositions-ti` | grammar | ኣብ (in, at), ናብ (to), ካብ (from), ምስ (with), ብ- (by, with), ብዛዕባ (about), and frames with ኣብ before a place noun (on, inside, near) | ኣብ, ናብ, ካብ, ምስ, ብዛዕባ, ኣብ ልዕሊ, ኣብ ውሽጢ, ኣብ ጥቓ [M-att] | `sov-word-order-ti` | FineWeb-2 counts [M] |
| `demonstratives-ti` | grammar | Masculine, feminine and plural this (እዚ, እዛ, እዞም, እዘን) and that, which doubles as the article | እዚ, እዛ, እዞም, እዘን [M-att] | `noun-gender-ti` | FineWeb-2 counts [M] |
| `adjectives-ti` | grammar | Adjectives usually precede the noun and many have feminine and plural forms (good for a man and for a woman) | ጽቡቕ/ጽብቕቲ, ዓቢ, ሓድሽ [M-att] | `definite-article-eti` | Leslau 1941 [I]; Mason 1996 [I] |
| `imperfective-present-ti` | grammar | Person prefixes on the stem for habits, general truths and the near future; the form learners meet first in questions and plans | ይኸይድ, እኸይድ, ትኸይድ, ንኸይድ [M-att] | `personal-pronouns-ti`, `sov-word-order-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `present-with-allo` | grammar | The imperfective followed by ኣሎ (and its person forms) for what is happening now; the everyday present of speech | ይኸይድ ኣሎ [M-att, 525 times] | `imperfective-present-ti`, `existential-allo` | FineWeb-2 counts [M]; Leslau 1941 [I]; Mason 1996 [I] |
| `perfective-past-ti` | grammar | The perfective with person suffixes for completed actions (he went, he came, I saw); the dictionary form is the third-person masculine | ከደ, መጸ, ርእየ [M-att] | `personal-pronouns-ti` | HornMorpho lemma convention [V]; Leslau 1941 [I]; Mason 1996 [I] |
| `gender-in-verbs-and-address-ti` | grammar | Verbs, pronouns, suffixes and the copula mark the gender of you and he or she, in the singular and the plural; the learner picks the form for the person addressed | ኢኻ/ኢኺ, በጃኻ/በጃኺ, ተዛረብ/ተዛረቢ [M-att] | `imperfective-present-ti`, `perfective-past-ti` | WP (ተዛረብ/ተዛረቢ) [V, secondary] |
| `negation-ay-n` | grammar | Negation wraps the verb: ኣይ- before and -ን after in main clauses (he did not go, he does not know) | ኣይከደን, ኣይፈልጥን, ኣይመጸን [M-att] | `perfective-past-ti`, `imperfective-present-ti` | WP (ኣይፈለጠን) [V, secondary] |
| `imperatives-ti` | grammar | Commands to a man, a woman and a group (go, come, sit down), and the negative command with ኣይት- | ኪድ, ኪዲ, ኪዱ, ንዓ, ንዒ, ንዑ [M-att]; ኣይትኺድ [M-att] | `gender-in-verbs-and-address-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `question-words-ti` | grammar | What, who, where, when, why, how, how many or how much, which | እንታይ, መን, ኣበይ, መዓስ, ስለምንታይ, ከመይ, ክንደይ, ኣየናይ [M-att] | `copula-eyu` | FineWeb-2 counts [M] |
| `question-particle-do` | grammar | The particle ዶ after the questioned word, and the fused forms ድዩ and ድያ (is it?); intonation alone is also heard | ዶ, ድዩ, ድያ [M-att] | `copula-eyu` | FineWeb-2 counts [M]; Leslau 1941 [I]; Mason 1996 [I] |
| `want-and-can-ti` | grammar | ክ- on the imperfective followed by ደለየ (want) or ክእል (can): I want to go, he can come | እደሊ, ይደሊ, ይኽእል, እኽእል [M-att] | `imperfective-present-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `and-n-n-coordination` | grammar | Joining nouns with -ን on each (Eritrea and Ethiopia), and clauses with ድማ, ውን and ከኣ (and, also) | ኤርትራን, ድማ, ውን, ከኣ [M-att] | `sov-word-order-ti` | FineWeb-2 counts [M] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, things and daily life, from the spoken frequency list | ሰብ, ነገር, ገዛ, ግዜ, መዓልቲ, ዓዲ [M-att] | — | Frequency list [M] |
| `numbers-time` | vocabulary | Numbers to a million with the feminine one, prices in nakfa or birr, and telling the time | ሓደ/ሓንቲ, ክልተ, ሰለስተ, ዓሰርተ, ሚእቲ, ሽሕ, ናቕፋ, ብር [M-att] | — | FineWeb-2 counts [M] |
| `calendars-and-clocks-ti` | vocabulary | Eritrean usage gives Gregorian dates with Tigrinya month names (ጥሪ is January); Tigray uses the Ethiopian calendar and clock, so the same month name is a different date; the learner's home variety first, the other recognised | 29 ጥሪ 2026 [V-att: BBC]; ሕዳር 28/2019 ዓ.ም, ምሸት ሰዓት 1፡00 [V-att: Tigrai Media] | `numbers-time` | YouTube titles, 8 Dec 2026 [V] |
| `family-vocab` | vocabulary | Family words and the habit of naming people by their relation | ኣደ, ኣቦ, ሓው, ሓብቲ, ወዲ, ጓል, ስድራ [M-att] | — | CEFR (shared id) |
| `food-drink-vocab` | vocabulary | Injera and stews, the coffee ceremony, tea, bread, fasting food; the injera word differs by variety | ጣይታ/እንጀራ, ጸብሒ, ቡን, ሻሂ, ባኒ, ማይ [M-att] | — | CEFR (shared id) |
| `home-vocab` | vocabulary | Rooms, furniture and household objects | ገዛ, ክፍሊ, ማዕጾ, መስኮት, ዓራት [M-att] | — | CEFR (shared id) |
| `colors-vocab` | vocabulary | Colour words with their feminine forms | ቀይሕ, ጸሊም, ጻዕዳ, ሰማያዊ, ቀጠልያ [M-att] | `adjectives-ti` | CEFR (shared id) |
| `body-vocab` | vocabulary | Body parts and saying where it hurts | ርእሲ, ኢድ, እግሪ, ዓይኒ, ከብዲ [M-att] | — | CEFR (shared id) |
| `clothing-vocab` | vocabulary | Everyday and traditional clothes, including the white cotton shawl | ክዳን, ጫማ, ሳእኒ, ነጸላ [M-att] | — | CEFR (shared id) |
| `weather-vocab` | vocabulary | Rain, sun, cold, heat and wind, the rainy season and the dry season | ዝናብ, ጸሓይ/ፀሓይ, ቁሪ, ዋዒ, ክረምቲ, ሓጋይ [M-att] | — | CEFR (shared id) |
| `places-town-vocab` | vocabulary | Shop, market, church, mosque, hospital, school, bank | ድኳን, ዕዳጋ, ቤተ ክርስትያን, መስጊድ, ሆስፒታል, ባንክ [M-att] | — | CEFR (shared id) |
| `directions-vocab` | vocabulary | Right, left, straight on, near, far | የማን, ጸጋም, ቀጥታ, ቀረባ, ርሑቕ [M-att] | `places-town-vocab`, `prepositions-ti` | CEFR (shared id) |
| `jobs-vocab` | vocabulary | Common jobs, with masculine and feminine forms where they exist | መምህር, ሓኪም, ሓረስታይ, ነጋዳይ, ተማሃራይ [M-att] | — | CEFR (shared id) |
| `days-months-seasons` | vocabulary | Days of the week, the twelve month names and their two uses, the Ethiopian thirteenth month, and the seasons | ሰኑይ, ሰሉስ, ሰንበት, ጥሪ, መስከረም, ጳጉሜን [M-att] | `calendars-and-clocks-ti` | CEFR (shared id); FineWeb-2 counts [M] |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | ዓቢ, ንእሽቶ, ጽቡቕ, ሕማቕ, ብዙሕ, ሓድሽ [M-att] | `adjectives-ti` | Frequency list [M] |
| `common-verbs` | vocabulary | The most frequent verbs, learnt in the third-person masculine perfective that dictionaries use | ከደ, መጸ, ኮነ, በለ, ገበረ [M-att] | `perfective-past-ti` | Frequency list [M] |
| `script-fidel-basics` | pronunciation | Each character is a consonant plus a vowel; a row holds one consonant in seven vowel orders; left to right, spaces between words, no capital letters | ለ ሉ ሊ ላ ሌ ል ሎ [I] | — | WP [V, secondary]; Gaim and Park 2025 [V]; Unicode [M] |
| `script-core-rows-set1` | pronunciation | Rows ነ ተ መ በ አ ለ ረ የ ዘ ከ, 69.7% of letters in web text, first in their sixth and fourth orders, each with a real word | ነ ተ መ በ አ ለ ረ የ ዘ ከ [M] | `script-fidel-basics` | Row count, FineWeb-2 [M] |
| `script-vowel-orders` | pronunciation | The marks that turn a first-order letter into the other orders, taught by frequency: sixth, fourth, first, then third, second, seventh, fifth | በ ቡ ቢ ባ ቤ ብ ቦ [I] | `script-core-rows-set1` | Order frequency [M] |
| `script-sixth-order` | pronunciation | The most frequent order (45.5% of letters) writes a bare consonant or a consonant plus a short central vowel, and the script does not say which | ን ብ ም ት ይ ር [M] | `script-vowel-orders` | Order frequency [M] |
| `script-core-rows-set2` | pronunciation | Rows ሰ ደ ወ ገ ፈ ሀ, which with set 1 and the pharyngeal rows bring coverage of web text to about 92% of letters | ሰ ደ ወ ገ ፈ ሀ [M] | `script-vowel-orders` | Row count [M] |
| `script-pharyngeal-letters` | pronunciation | ሐ (ħ) and ዐ (ʕ) are separate sounds from ሀ (h) and አ (glottal stop) in Tigrinya, so the rows are never interchangeable (unlike Amharic); 4.8% of letters | ሓደ, ሕጂ, ዓዲ, ዕለት [M-att] | `script-core-rows-set2` | WP (pharyngeals) [V, secondary]; row count [M] |
| `script-spirant-letters` | pronunciation | The rows ኸ (x) and ቐ (the fricative q') write k and q' softened after a vowel; spelling keeps them apart from ከ and ቀ; 2.1% of letters | ኸ/ከ, ቐ/ቀ; ዝኸይድ, ናቕፋ [M-att] | `script-core-rows-set1` | WP (velar spirantisation) [V, secondary]; row count [M] |
| `script-ejective-letters` | pronunciation | ቀ ጠ ጸ ጰ ጨ against their plain partners ከ ተ ሰ ፐ ቸ, linked to the ejective sounds | ቀ/ከ, ጠ/ተ, ጸ/ሰ [I] | `script-core-rows-set2` | WP (ejectives) [V, secondary] |
| `script-derived-rows` | pronunciation | Rows whose letter is another row's letter with a stroke added, learnt as pairs (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, በ/ቨ, ከ/ኸ, ቀ/ቐ); pairs to check against a primer | ሰ/ሸ, ተ/ቸ, ቀ/ቐ [I] (verify) | `script-core-rows-set2` | Unicode letter names [M]; shapes [I] |
| `script-remaining-rows` | pronunciation | Rows under 0.5% of letters each (ሸ ጀ ፐ ጰ ኘ ጨ ቨ ቸ ዠ), each with one frequent word or loan | ሸ ጀ ፐ ጨ [M] | `script-derived-rows` | Row count [M] |
| `script-irregular-forms` | pronunciation | Orders whose shape does not follow the regular mark for that row, learnt one by one from the most frequent; list from a school chart, to be checked | ሩ, ፉ [I] (verify) | `script-vowel-orders` | Fidel chart [I] |
| `script-variant-letters` | pronunciation | Two pairs of letters spelt interchangeably: ሠ is rare (0.04%), and ፀ is the usual spelling in Tigray where Eritrea writes ጸ; both accepted everywhere, the learner's variety shown | ጽቡቕ/ፅቡቕ, ጸገም/ፀገም, ጸሓይ/ፀሓይ [M-att] | `script-ejective-letters` | Spelling counts by source [M]; WP [V, secondary] |
| `script-labialised-forms` | pronunciation | The five labialised sets (kʷ, qʷ, gʷ, xʷ, q'ʷ fricative) in five orders each, with ዃ, ቋ, ጓ, ኳ the frequent ones | ዃ ቋ ጓ ኳ; ምዃኑ [M] | `script-vowel-orders` | Gaim and Park 2025 (32 × 7 + 5 × 5) [V]; letter count [M] |
| `script-gemination-unwritten` | pronunciation | Consonant length changes meaning but the script does not show it; read from the word with the help of the reading aid and audio | ቀረበ qäräbä 'he approached' / qärräbä 'he offered' [V] | `script-sixth-order` | Gaim and Park 2025 [V]; WP [V, secondary] |
| `script-confusable-letters` | pronunciation | Look-alike pairs (a row and its derived row, small order marks) and sound-alike sets (ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ, ejective against plain) in minimal pairs | ሀ/ሐ, አ/ዐ, ከ/ኸ [I] | `script-derived-rows`, `script-pharyngeal-letters`, `script-spirant-letters` | Confusability sets (judgement) |
| `script-punctuation` | pronunciation | The full stop ።, the word divider ፡ (still common, also in clock times), comma ፣, semicolons ፤ and ፥, the colon-like ፦, and both ? and ፧ for questions | ። ፡ ፣ ፤ ፥ ፦ ? ፧ [M] | `script-fidel-basics` | Punctuation counts [M] |
| `script-handwriting-strokes` | pronunciation | Stroke direction for the base letters and the regular vowel marks, by finger tracing; order checked loosely because it is not standardised | — | `script-core-rows-set1`, `script-vowel-orders` | School fidel charts [I] |
| `script-keyboard-input` | pronunciation | iOS has no built-in Tigrinya keyboard, so learners use Okiri's in-app fidel builder, a third-party phonetic keyboard, or romanised typing in chat tasks | — | `script-vowel-orders` | Apple feature list (no Tigrinya) [V]; Keyman [V] |
| `script-reading-fluency` | pronunciation | Decoding words, signs, menus and captions at speed without romanisation; the checkpoint where reading aids switch off by default | — | `script-sixth-order`, `script-confusable-letters`, `script-gemination-unwritten`, `script-labialised-forms`, `script-variant-letters` | Okiri script gate (judgement) |
| `alphabet-and-spelling-aloud` | pronunciation | The traditional fidel order and chanting a row, spelling a name letter by letter, and writing foreign names in fidel | ሀ ሁ ሂ ሃ ሄ ህ ሆ [I] | `script-core-rows-set2`, `script-variant-letters` | Fidel chart [I] |
| `seven-vowels-ti` | pronunciation | The seven vowel sounds of the orders, including the central vowels of the first and sixth orders that English speakers merge | ä, ɨ [I] | `script-vowel-orders` | WP (seven vowels) [V, secondary] |
| `pharyngeal-consonants` | pronunciation | Making ħ (ሐ) and ʕ (ዐ) in the throat, apart from h and the glottal stop; they change words and are scored at the pronunciation card | ሓደ, ዓዲ [M-att] | `script-pharyngeal-letters` | WP [V, secondary] |
| `spirantised-velars` | pronunciation | k and q' become fricatives after a vowel unless doubled (x, and a fricative q'), as the spelling shows; hard again when geminated | ይኸይድ, ናቕፋ [M-att] | `script-spirant-letters` | WP [V, secondary] |
| `ejective-consonants-ti` | pronunciation | Ejectives t', ch', k', p', s' made with a closed throat, against plain t, ch, k, p, s | ጠ/ተ, ጸ/ሰ [I] | `script-ejective-letters` | WP [V, secondary] |
| `gemination-contrast-ti` | pronunciation | Holding a consonant longer makes another word; taught with frequent pairs and scored where it yields another word | ቀረበ qäräbä / qärräbä [V] | `script-gemination-unwritten` | Gaim and Park 2025 [V]; WP [V, secondary] |
| `question-intonation` | pronunciation | A yes/no question can keep statement order without ዶ and change only the final melody; the contour needs checking | — | `question-particle-do` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `introducing-yourself` | phrasing | Name, where you are from, what you do, and the questions people ask early | ስመይ [M-att] | `copula-eyu`, `greetings-politeness` | CEFR (shared id) |
| `likes-and-dislikes` | phrasing | Saying what you like and do not like, with the verb for liking and its negative | — | `imperfective-present-ti` | CEFR (shared id) |
| `everyday-transactions` | phrasing | Asking the price, bargaining politely at the market, paying in cash or by phone | ክንደይ, ዋጋ [M-att] | `numbers-time`, `question-words-ti`, `imperatives-ti` | CEFR (shared id) |
| `simple-online-posts` | phrasing | A short post or comment about what you did or liked, in fidel or in the romanised Tigrinya people type | — | `perfective-past-ti`, `script-keyboard-input` | CEFR (shared id); TiALD (Latin-script comments) [V] |
| `relaying-simple-information` | phrasing | Passing on a time, price, place or name from a sign or another person, converting between the calendars where needed | — | `numbers-time`, `calendars-and-clocks-ti` | CEFR (shared id) |
| `greetings-politeness` | register | Hello, how are you to a man, a woman and a group, the answers, thanks, sorry, and goodbye by gender and number | ሰላም, ከመይ ኣለኻ/ኣሎኻ, ከመይ ኣለኺ, ደሓን, የቐንየለይ, ይቕረታ, ደሓን ኩን [M-att] | — | FineWeb-2 counts [M]; Leslau 1941 [I]; Mason 1996 [I] |
| `polite-plural-address` | register | The plural you (ንስኹም) and plural verb forms for one elder, stranger or official; the learner uses it by default with strangers | ንስኹም, ኣለኹም, በጃኹም [M-att] | `personal-pronouns-ti`, `greetings-politeness` | Leslau 1941 [I]; Mason 1996 [I] (verify scope) |
| `titles-and-address-terms-ti` | register | Mr, Mrs and Miss before the first name, and brother and sister as friendly address | ኣቶ, ወይዘሮ, ወይዘሪት, ሓወይ [M-att] | `polite-plural-address` | FineWeb-2 counts [M]; naming practice [I] |
| `religious-everyday-formulas-ti` | register | The thanks-to-God answers in greetings used by Christians and Muslims, recognised and used naturally, never required | ኣምላኽ ይመስገን, ምስጋና ንኣምላኽ [M-att] | `greetings-politeness` | FineWeb-2 counts [M] |

**Placement.**
- **Script track first, then the rest of A1 interleaved**, as for Hindi and Amharic. Ten rows
  cover 69.7% of letters in web text and the sixth and fourth orders alone are 64.4% [M], so the
  gate comes after a few weeks *(judgement)*.
- **The script gate** *(judgement, as `hi`, `ko` and `am`)*: script concepts are pronunciation
  (outside level-up, D8), and A1 cannot complete until `script-reading-fluency` is proved.
- **Gender of address at A1** (`gender-in-verbs-and-address-ti`): "you" to a man, a woman, men
  and women differ in the pronoun, the copula, the verb and every suffix from the first greeting
  (ከመይ ኣለኻ to a man, ከመይ ኣለኺ to a woman, ከመይ ኣለኹም to a group, all attested [M-att]).
- **The present with ኣሎ at A1** (`present-with-allo`): it is the everyday present for what is
  happening now (ይኸይድ ኣሎ, 525 times [M-att]); the imperfective alone sounds habitual or future
  [I].
- **The article እቲ/እታ at A1**: እቲ is the fifth most frequent word in web text (255,406 [M]) and
  is needed in the first phrases.
- **Dates and clocks at A1**: `cando.a1.listening` and `cando.a1.mediation` name times and dates,
  and the two systems give different dates for the same words [V-att].
- **Twenty-four grammar concepts** is high for A1; most are small affixes met in every sentence.
  If learners stall, move `question-particle-do`, `and-n-n-coordination` and `demonstratives-ti`
  to the start of A2 (judgement call 2).

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** family visits, the coffee ceremony,
weddings, phone money, appointments, asylum and residence offices for diaspora learners.

- Grammar (19): `gerund-and-present-perfect`, `gerund-chains`, `past-copula-neyru`, `future-ki-eyu`, `infinitive-mi`, `object-suffixes-on-verbs-ti`, `benefactive-malefactive-suffixes`, `relative-clauses-zi`, `when-clauses-mis-kelo`, `conditional-ente`, `purpose-mienti-ki`, `obligation-ki-alleni`, `jussive-lets`, `comparison-kab`, `stative-perfect-ti`, `compound-verbs-bele`, `reflexive-baeli`, `because-sile-ti`, `broken-plurals`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `ordinal-numbers-ti`, `loanword-layers-ti`.
- Pronunciation (5): `script-ethiopic-numerals`, `script-rare-letters`, `palatalisation-ti`, `word-stress-and-rhythm-ti`, `connected-speech-ti`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (5): `polite-requests`, `informal-messages`, `honorific-plural-third-person`, `eritrean-and-tigray-forms`, `tigrinya-english-mixing`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `gerund-and-present-perfect` | grammar | The gerund (having gone) alone as a narrative past, and with ኣሎ for what has happened and still holds | ከይዱ, ገይሩ, መጺኡ; ከይዱ ኣሎ [M-att] | `perfective-past-ti`, `existential-allo` | Leslau 1941 [I]; Mason 1996 [I] |
| `gerund-chains` | grammar | Gerunds for and then, so that a chain of actions ends in one finite verb | ገይሩ, ከይዱ [M-att] | `gerund-and-present-perfect` | Leslau 1941 [I]; Mason 1996 [I] |
| `past-copula-neyru` | grammar | ነይሩ as the past of እዩ and ኣሎ, and after the imperfective for past habits and past progressive | ነይሩ, ነይራ, ነይረ, ነይሮም [M-att] | `copula-eyu`, `imperfective-present-ti` | FineWeb-2 counts [M] |
| `future-ki-eyu` | grammar | ክ- on the imperfective with እዩ for a planned or certain future (I will go) | ክኸይድ እየ [M-att]; ክኸውን [M-att] | `imperfective-present-ti`, `copula-eyu` | Leslau 1941 [I]; Mason 1996 [I] |
| `infinitive-mi` | grammar | The verbal noun with ም- (going, coming), used as a noun and after some verbs | ምኻድ, ምምጻእ, ምግባር [M-att] | `imperfective-present-ti` | FineWeb-2 counts [M] |
| `object-suffixes-on-verbs-ti` | grammar | Object pronouns attached to the verb, gender-marked for you, him and her | ርእየዮ, ሃበኒ [M-att] | `object-marker-ne`, `perfective-past-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `benefactive-malefactive-suffixes` | grammar | Verb suffixes with -ል- (for someone's benefit) and -ብ- (to someone's cost), heard in thanks, requests and complaints | ገይሩለይ [M-att]; የቐንየለይ [M-att] | `object-suffixes-on-verbs-ti` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `relative-clauses-zi` | grammar | ዝ- on the verb makes a relative clause placed before the noun (who went, who goes, that is there) | ዝኸደ, ዝኸይድ, ዘሎ, ዝነበረ [M-att] | `perfective-past-ti`, `imperfective-present-ti` | WP (ዝፈለጠ) [V, secondary] |
| `when-clauses-mis-kelo` | grammar | ምስ with a past verb for when, and ክ- with ከሎ or እንከሎ for while | ምስ, ከሎ, እንከሎ [M-att] | `perfective-past-ti`, `imperfective-present-ti` | FineWeb-2 counts [M]; Leslau 1941 [I]; Mason 1996 [I] |
| `conditional-ente` | grammar | Real conditions with እንተ before the verb, and the very frequent እንተኾይኑ and እንተኾነ | እንተ, እንተኾይኑ, እንተኾነ [M-att] | `perfective-past-ti` | FineWeb-2 counts [M] |
| `purpose-mienti-ki` | grammar | ክ- on the imperfective, often with ምእንቲ, for purpose and for wanting someone else to act | ምእንቲ ክ- [M-att] | `imperfective-present-ti` | FineWeb-2 counts [M] |
| `obligation-ki-alleni` | grammar | Obligation as ክ- on the imperfective plus ኣለ- with an object suffix (I must do it) | ክገብር ኣለኒ [M-att] | `possession-alleni`, `want-and-can-ti` | FineWeb-2 counts [M] |
| `jussive-lets` | grammar | The jussive for suggestions and permission (let's go, let him go); the first-person singular form to check | ንኺድ, ይኺድ [M-att] | `imperatives-ti` | Leslau 1941 [I]; Mason 1996 [I] (verify 1st singular) |
| `comparison-kab` | grammar | ካብ (than) with an adjective or with the verb to exceed, and the superlative with ዝ- | ዝዓበየ, ዝበለጸ, ይበልጽ [M-att] | `adjectives-ti`, `prepositions-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `stative-perfect-ti` | grammar | States such as tired, ill and afraid are said with the perfective (I have tired), not an adjective | ደኺመ, ሓሚመ, ፈሪሐ [M-att] | `perfective-past-ti` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `compound-verbs-bele` | grammar | A fixed word plus በለ (said) as one verb (be quiet, sit down); very frequent in speech | ስቕ በለ, ኮፍ በለ [M-att] | `perfective-past-ti` | FineWeb-2 counts [M] |
| `reflexive-baeli` | grammar | ባዕል- (by oneself) and ርእሲ (head) with possessive suffixes for myself and himself | ባዕለይ, ባዕሉ, ርእሰይ, ንርእሱ [M-att] | `possessive-suffixes-ti` | FineWeb-2 counts [M] |
| `because-sile-ti` | grammar | ስለ with a ዝ- verb for because, ምኽንያቱ for the reason is, and ስለዚ for so | ስለ ዝኾነ, ምኽንያቱ, ስለዚ [M-att] | `relative-clauses-zi` | FineWeb-2 counts [M] |
| `broken-plurals` | grammar | Plurals made by changing the inside of the word, learnt with each frequent noun | ገዛ/ኣባይቲ, ፈረስ/ኣፍራስ, ዑፍ/ኣዕዋፍ [M-att] | `plural-suffixes-ti` | WP (ፈረስ, plural) [V, secondary]; FineWeb-2 counts [M] |
| `shopping-money-vocab` | vocabulary | Nakfa and birr, change, prices, mobile money and cards | ናቕፋ, ብር, ዋጋ, ዶላር [M-att] | `numbers-time` | CEFR (shared id) |
| `travel-transport-vocab` | vocabulary | Bus, taxi, car (two words by variety), bicycle, aeroplane and the airport | ኣውቶቡስ, ታክሲ, ማኪና/መኪና, ብሽክለታ, ነፋሪት [M-att] | `directions-vocab` | CEFR (shared id) |
| `health-vocab` | vocabulary | Illness, the clinic, medicine and saying how you feel | ጥዕና, ሕማም, ሓኪም, መድሃኒት [M-att] | `body-vocab` | CEFR (shared id) |
| `daily-routine-vocab` | vocabulary | Morning, meals, work, coffee time, evening | ንግሆ, ቁርሲ, ምሳሕ, ድራር, ምሸት [M-att] | `common-verbs` | CEFR (shared id) |
| `leisure-sports-vocab` | vocabulary | Football, cycling (a national passion in Eritrea), music, films, dancing | ብሽክለታ, ሙዚቃ, ፊልም, ጓይላ [M-att] | — | CEFR (shared id) |
| `describing-people` | vocabulary | Appearance and character | ነዊሕ, ሓጺር [M-att] | `common-adjectives` | CEFR (shared id) |
| `feelings-vocab` | vocabulary | Happy, sad, tired, worried, and how feelings are said with stative perfects | ሕጉስ, ጉሁይ, ደኺመ [M-att] | `stative-perfect-ti` | CEFR (shared id) |
| `nature-and-animals-vocab` | vocabulary | Highlands, rivers, the sea, livestock and wildlife | ጎቦ, ሩባ, ባሕሪ, ገመል, ኣድጊ [M-att] | — | CEFR (shared id) |
| `ordinal-numbers-ti` | vocabulary | Ordinals and their abbreviation with a digit and ይ (2ይ ክፋል, part 2), used for parts, floors and grades | ቀዳማይ, ካልኣይ, ሳልሳይ [M-att]; 2ይ ክፋል [V-att: YouTube titles] | `numbers-time` | FineWeb-2 counts [M] |
| `loanword-layers-ti` | vocabulary | Italian loans in Eritrea, Amharic loans in Tigray, English everywhere, and Arabic, with their fidel spellings | ማኪና, ብሽክለታ, ባኒ, ኢንተርነት, ሞባይል [M-att] | `everyday-vocab` | FineWeb-2 counts [M]; layers [I] |
| `script-ethiopic-numerals` | pronunciation | The Ethiopic number signs for 1 to 9, the tens, 100 and 10,000, with no zero, met in church texts, chapters and some dates; recognition only | ፩ ፪ ፲ ፻ ፼ [M] | `script-reading-fluency`, `numbers-time` | Numeral counts [M] |
| `script-rare-letters` | pronunciation | ኀ and the rows and forms below 0.05% of letters, and the extended letters of other Ethiopic-script languages, recognised when met; recognition only | ኀ ዸ [M] | `script-reading-fluency` | Letter count [M] |
| `palatalisation-ti` | pronunciation | Consonant and vowel changes in feminine and plural forms (speak to a man and to a woman), heard and spelt; the rules to check | ተዛረብ/ተዛረቢ [M-att] | `gender-in-verbs-and-address-ti`, `seven-vowels-ti` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `word-stress-and-rhythm-ti` | pronunciation | Weak word stress, the rhythm that gemination gives, and the phrase-final melody | — | `gemination-contrast-ti` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `connected-speech-ti` | pronunciation | Dropped central vowels, the copula fused to the previous word (written ዩ, 'ዩ), and reduced frequent words at normal speed | ዩ, ዮም [M-att] | `seven-vowels-ti`, `gemination-contrast-ti` | FineWeb-2 counts [M] |
| `everyday-connectors` | phrasing | And, but, or, so, then, also | ግን, ወይ, ድማ, ስለዚ, ደሓር [M-att] | `and-n-n-coordination` | CEFR (shared id) |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining politely, fixing a time and saying which clock | — | `jussive-lets`, `calendars-and-clocks-ti` | CEFR (shared id) |
| `online-transactions` | phrasing | Ordering, paying by phone or transfer, and messaging a seller | — | `shopping-money-vocab` | CEFR (shared id) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short message or announcement | — | `gerund-chains` | CEFR (shared id) |
| `group-task-language` | phrasing | Suggesting, asking what others think, agreeing on who does what | — | `jussive-lets` | CEFR (shared id) |
| `polite-requests` | register | Please to a man, a woman and politely, and the formal please in writing | በጃኻ, በጃኺ, በጃኹም, ብኽብረትካ, ብኽብረትኩም [M-att] | `polite-plural-address`, `benefactive-malefactive-suffixes` | FineWeb-2 counts [M] |
| `informal-messages` | register | Short chat messages in fidel or romanised Tigrinya, with the casual punctuation and spellings people use | — | `simple-online-posts` | TiALD [V]; [I] |
| `honorific-plural-third-person` | register | The plural ንሶም and plural verb forms for a respected person, heard constantly in news about officials | ንሶም, ገሊጾም, ሓቢሮም [M-att] | `polite-plural-address` | FineWeb-2 counts [M] |
| `eritrean-and-tigray-forms` | register | The frequent differences between Eritrean and Tigray Tigrinya (now, injera, car, the calendar, ጸ/ፀ spelling), produced in the learner's variety and recognised in the other | ሕጂ/ሕዚ, ጣይታ/እንጀራ, ጸ/ፀ [M-att, by source] | `greetings-politeness`, `calendars-and-clocks-ti` | Counts by source domain [M] |
| `tigrinya-english-mixing` | register | Diaspora and urban speech mixing English (and in Asmara Italian) words into Tigrinya grammar; accepted in speaking, never required | ኦኬ [I] | `loanword-layers-ti` | [I] |

**Placement.**
- **The gerund at A2** (`gerund-and-present-perfect`): it is the narrative past of stories and the
  reporting form of news (ገሊጹ 9,268, ኣፍሊጡ 9,312, ሓቢሩ 11,226 [M-att]), but it builds on the
  perfective.
- **Relative clauses at A2** (`relative-clauses-zi`): ዝ- forms are among the most frequent words
  (ዘሎ 119,645, ዝኾነ 46,931 [M-att]); Tigrinya uses them where English uses adjectives and
  participles.
- **Broken plurals at A2**: frequent nouns need them early (ኣባይቲ 4,858 [M-att]), but the
  patterns are lexical, so they come after the external plurals.
- **The future with ክ- at A2**: the imperfective already covers plans at A1.
- **States in the perfect at A2** (`stative-perfect-ti`): "I am tired" is ደኺመ (216 [M-att]), a
  perfective; it is a frequent surprise for learners.
- **`eritrean-and-tigray-forms` at A2**: after the home variety is stable, the learner meets the
  other variety's frequent words in the feed.
- **Ethiopic numerals at A2, recognition only**: Western digits dominate [M].

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** work and study, offices, holidays,
podcasts, Telegram and Facebook groups.

- Grammar (12): `hypothetical-conditional-ti`, `concessive-wala`, `passive-te-ti`, `causative-a-ti`, `reported-speech-ilu`, `verbal-nouns-ti`, `relative-as-noun-and-cleft-ti`, `temporal-clauses-ti`, `without-key`, `complement-clauses-kem`, `reciprocal-stems-ti`, `possibility-yikil`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `holidays-and-religious-life-vocab`.
- Pronunciation (2): `focus-and-sentence-stress-ti`, `throat-sounds-in-connected-speech`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (2): `formal-register`, `written-vs-spoken-tigrinya`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `hypothetical-conditional-ti` | grammar | Unreal conditions with እንተ plus a ዝ- verb, and with ነይሩ for if it had been | እንተዝኸውን, እንተዝነብር [M-att] | `conditional-ente`, `past-copula-neyru` | FineWeb-2 counts [M]; Leslau 1941 [I]; Mason 1996 [I] |
| `concessive-wala` | grammar | Concession with ዋላ and ዋላኳ, and እንተኾነ for however | ዋላ, ዋላኳ, እንተኾነ [M-att] | `conditional-ente` | FineWeb-2 counts [M] |
| `passive-te-ti` | grammar | The ተ- stem for passive and reflexive meanings, very common in news (it was said, it was announced, it became known) | ተባሂሉ, ተገሊጹ, ተፈሊጡ [M-att] | `perfective-past-ti` | FineWeb-2 counts [M] |
| `causative-a-ti` | grammar | Causative stems with ኣ- and ኣስ- (bring, show, teach) | ኣምጺኡ, ኣርእዩ [M-att] | `perfective-past-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `reported-speech-ilu` | grammar | Direct quotation followed by ኢሉ, ኢላ, ኢሎም (he, she, they said) is the normal way to report speech; ይብል for says | ኢሉ, ኢላ, ኢሎም, ይብል [M-att] | `gerund-and-present-perfect`, `gender-in-verbs-and-address-ti` | FineWeb-2 counts [M] |
| `verbal-nouns-ti` | grammar | Nouns made from verbs (the act, the doer, the place), recognised and then produced in the frequent patterns | ምግባር, ምምሕዳር [M-att] | `infinitive-mi` | Leslau 1941 [I]; Mason 1996 [I] |
| `relative-as-noun-and-cleft-ti` | grammar | A ዝ- clause with an article as a noun (the one who went) and cleft sentences that focus one part | — | `relative-clauses-zi` | Leslau 1941 [I]; Mason 1996 [I] |
| `temporal-clauses-ti` | grammar | ክሳብ (until), ቅድሚ (before) and ድሕሪ (after) with a verb or a noun | ክሳብ, ቅድሚ, ድሕሪ [M-att] | `when-clauses-mis-kelo` | FineWeb-2 counts [M] |
| `without-key` | grammar | ከይ- on the verb for without doing and before doing, and ብዘይ with a noun | ከይከደ, ከይተረፈ, ብዘይ [M-att] | `negation-ay-n` | FineWeb-2 counts [M] |
| `complement-clauses-kem` | grammar | ከም with a ዝ- verb for that after know, hear, say and think; written joined or apart | ከምዝኸደ, ከም ዝ- [M-att] | `relative-clauses-zi` | FineWeb-2 counts [M] |
| `reciprocal-stems-ti` | grammar | The reciprocal stem with ተ- and a long a for doing to each other | ተዛራረቡ, ተፋለጡ [M-att] | `passive-te-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `possibility-yikil` | grammar | ክኸውን ይኽእል for may be, ይኽእል እዩ for it is possible, and ይመስለኒ for I think | ክኸውን ይኽእል, ይመስለኒ [M-att] | `want-and-can-ti`, `future-ki-eyu` | FineWeb-2 counts [M] |
| `work-and-study-vocab` | vocabulary | Jobs, school, university, exams, salary | ስራሕ, ትምህርቲ, ዩኒቨርሲቲ, ፈተና, ደሞዝ [M-att] | `jobs-vocab` | CEFR (shared id) |
| `technology-internet-vocab` | vocabulary | Phones, apps, Telegram and TikTok, mostly English loans | ስልኪ, ሞባይል, ቴሌግራም, ፌስቡክ, ኢንተርነት [M-att] | `loanword-layers-ti` | CEFR (shared id) |
| `housing-vocab` | vocabulary | Renting, neighbours, water and electricity | ኪራይ, ጎረቤት, ኤለክትሪክ [M-att] | `home-vocab` | CEFR (shared id) |
| `everyday-admin-vocab` | vocabulary | Forms, ID, passports, banks, offices and appointments, including the asylum and residence words diaspora learners meet | መንነት, ፓስፖርት, ቤት ጽሕፈት, ቆጸራ [M-att] | `work-and-study-vocab` | CEFR (shared id) |
| `false-friends` | vocabulary | Loans whose meaning shifted in Tigrinya, keyed by native language | — | `loanword-layers-ti` | CEFR (shared id) |
| `holidays-and-religious-life-vocab` | vocabulary | Meskel, Timket, Christmas, Easter, Eid, Ramadan, fasting seasons, Ashenda and the coffee ceremony, for every faith evenly | መስቀል, ጥምቀት, ልደት, ፋሲካ, ረመዳን, ዒድ, ጾም, ኣሸንዳ [M-att] | `days-months-seasons` | [I]; FineWeb-2 counts [M] |
| `focus-and-sentence-stress-ti` | pronunciation | How emphasis, lists and unfinished sentences are said | — | `word-stress-and-rhythm-ti` | [I] (verify) |
| `throat-sounds-in-connected-speech` | pronunciation | Keeping ejectives, pharyngeals and geminates distinct at normal speed, and hearing them in songs and talk | — | `ejective-consonants-ti`, `pharyngeal-consonants`, `connected-speech-ti` | [I] |
| `spoken-fillers` | phrasing | The small words of talk: so, well, I mean, really | እሞ, ደኣ, ማለት, ዋእ [M-att] | `connected-speech-ti` | CEFR (shared id); FineWeb-2 counts [M] |
| `idioms` | phrasing | Frequent idioms attested in Okiri's captions | — | `compound-verbs-bele` | CEFR (shared id) |
| `sequencing-a-story` | phrasing | First, then, after that, in the end, with gerund chains | ድሕሪኡ, ብድሕሪኡ [M-att] | `gerund-chains`, `temporal-clauses-ti` | CEFR (shared id) |
| `expressing-opinion` | phrasing | I think, in my view, I agree, I do not agree | ይመስለኒ [M-att] | `possibility-yikil`, `complement-clauses-kem` | CEFR (shared id) |
| `cause-and-consequence` | phrasing | Because, so, that is why, as a result | ስለዚ, ምኽንያቱ [M-att] | `because-sile-ti` | CEFR (shared id) |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely | ጸገም/ፀገም [M-att] | `benefactive-malefactive-suffixes` | CEFR (shared id) |
| `hopes-plans-ambitions` | phrasing | What you hope, plan and want to become | ተስፋ [M-att] | `future-ki-eyu`, `purpose-mienti-ki` | CEFR (shared id) |
| `online-comments-and-replies` | phrasing | Reading and writing comments on YouTube, Telegram and TikTok, in fidel and romanised Tigrinya | — | `informal-messages` | CEFR (shared id); TiALD [V] |
| `summarising-a-short-text` | phrasing | The main points of a short article or clip in your own words | — | `reported-speech-ilu` | CEFR (shared id) |
| `checking-understanding` | phrasing | Do you mean, did I understand, say it again | — | `question-words-ti` | CEFR (shared id) |
| `informal-go-between` | phrasing | Relaying what one person says to another in a family, shop or office, often between generations | — | `reported-speech-ilu` | CEFR (shared id) |
| `formal-register` | register | The formal pronouns, verbs and vocabulary of official letters, speeches and the news | — | `honorific-plural-third-person` | CEFR (shared id) |
| `written-vs-spoken-tigrinya` | register | Forms that differ between writing and speech (the copula written whole or fused), and spelling habits of news against chat | እዩ/'ዩ [M-att] | `copula-eyu`, `formal-register` | FineWeb-2 counts [M] |

**Placement.**
- **The passive at B1**, with the news verbs already met at A2 as wholes (ተባሂሉ 12,248, ተገሊጹ
  5,741 [M-att]).
- **Reported speech with ኢሉ at B1**: direct quotation plus "he said" is the normal way to report
  speech (ኢሉ 35,767, ኢሎም 27,018 [M-att]), simpler than indirect speech in European languages.
- **`holidays-and-religious-life-vocab`** covers Orthodox, Catholic, Protestant and Muslim life
  evenly (brief §6), and Ashenda, the girls' festival of August [I].

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** TV news, films and series, politics
reported neutrally, the economy, remittances.

- Grammar (6): `headline-news-style-ti`, `frequentative-stems-ti`, `relatives-with-prepositions-ti`, `counterfactual-past-ti`, `nominalised-clauses-mikhan`, `by-doing-bimi`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `geez-loan-layer-ti`.
- Pronunciation (1): `fast-speech-ti`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `conflict-and-identity-sensitivity`, `code-switching-awareness-ti`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `headline-news-style-ti` | grammar | The reporting verbs and forms of news: gerunds for said and announced, honorific plurals for officials, the passive, ብምባል for saying that | ገሊጹ, ኣፍሊጡ, ሓቢሩ, ተገሊጹ, ብምባል [M-att] | `passive-te-ti`, `gerund-and-present-perfect`, `honorific-plural-third-person` | FineWeb-2 counts [M] |
| `frequentative-stems-ti` | grammar | Reduplicated stems for repeated, scattered or slight actions | ሰባቢሩ [M-att] (verify gloss) | `causative-a-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `relatives-with-prepositions-ti` | grammar | ዝ- clauses whose gap is a place, time or instrument, kept by a -ሉ suffix on the verb | ዝኸደሉ, ዝነበረሉ [M-att] | `relative-as-noun-and-cleft-ti`, `benefactive-malefactive-suffixes` | FineWeb-2 counts [M] |
| `counterfactual-past-ti` | grammar | Past counterfactuals and regrets | — | `hypothetical-conditional-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `nominalised-clauses-mikhan` | grammar | The verbal noun of be with suffixes (that it is), among the most frequent words of written Tigrinya | ምዃኑ [M-att, 44,433 times] | `verbal-nouns-ti`, `complement-clauses-kem` | FineWeb-2 counts [M] |
| `by-doing-bimi` | grammar | ብ- with the verbal noun for by doing and while doing, a frequent written linker | ብምግባር, ብምባል [M-att] | `infinitive-mi`, `prepositions-ti` | FineWeb-2 counts [M] |
| `news-and-media-vocab` | vocabulary | Broadcast and online news vocabulary | ዜና, ሓበሬታ, ቀጥታዊ ፈነወ, ቃለ መሕተት [M-att] | — | CEFR (shared id) |
| `society-politics-vocab` | vocabulary | Government, regions, elections, peace, refugees, in neutral wording | መንግስቲ, ዞባ, ክልል, ምርጫ, ሰላም, ስደተኛ [M-att] | `news-and-media-vocab` | CEFR (shared id) |
| `business-and-economy-vocab` | vocabulary | Prices, trade, the economy, remittances | ቁጠባ, ንግዲ, ዋጋ [M-att] | `shopping-money-vocab` | CEFR (shared id) |
| `science-environment-vocab` | vocabulary | Drought, rain, climate, health, the sea | ክሊማ, ባሕሪ [M-att] | `weather-vocab` | CEFR (shared id) |
| `arts-culture-vocab` | vocabulary | Music, film, poetry and their genres | ደርፊ, ፊልም, ግጥሚ, ጥበብ [M-att] | — | CEFR (shared id) |
| `word-building` | vocabulary | Root and pattern families: one root giving a verb, its derived stems and its nouns | — | `verbal-nouns-ti` | Leslau 1941 [I]; Mason 1996 [I] |
| `geez-loan-layer-ti` | vocabulary | Formal and church vocabulary from Ge'ez and its everyday near-synonyms | — | `word-building` | [I] |
| `fast-speech-ti` | pronunciation | Following dramas, comedy and talk at full speed: elisions, fused copulas and the speech of young urban speakers | — | `throat-sounds-in-connected-speech` | [I] |
| `argument-connectors` | phrasing | Moreover, however, therefore, for example, on the contrary | ብተወሳኺ, ይኹን እምበር, ንኣብነት, ብኣንጻሩ [M-att] | `cause-and-consequence` | CEFR (shared id) |
| `concession-and-opposition` | phrasing | Although, even if, despite, whereas | ዋላኳ [M-att] | `concessive-wala` | CEFR (shared id) |
| `facilitating-a-discussion` | phrasing | Inviting reactions and building on others' ideas | — | `expressing-opinion` | CEFR (shared id) |
| `hedging-and-nuance` | phrasing | Perhaps, it seems, almost, about, as far as I know | ይመስል, ዳርጋ, ኣስታት [M-att] | `possibility-yikil` | CEFR (shared id) |
| `online-collaboration` | phrasing | Linking to others' posts and sorting out misunderstandings in group chats | — | `online-comments-and-replies` | CEFR (shared id) |
| `polite-disagreement` | phrasing | Disagreeing while keeping face, especially with elders | — | `expressing-opinion`, `polite-plural-address` | CEFR (shared id) |
| `reformulating` | phrasing | In other words, that is to say | ማለት [M-att] | `checking-understanding` | CEFR (shared id) |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments and significance of a detailed text or talk | — | `summarising-a-short-text` | CEFR (shared id) |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding | — | `argument-connectors` | CEFR (shared id) |
| `verb-noun-collocations` | phrasing | Fixed verb and noun pairings that differ from the learner's language | — | `compound-verbs-bele` | CEFR (shared id) |
| `professional-writing-register` | register | Letters, reports and minutes in standard written Tigrinya | — | `formal-register` | CEFR (shared id) |
| `conflict-and-identity-sensitivity` | register | Recognising references to Eritrea, Tigray, the 2020 to 2022 war, refugees and national service in news and talk, and how outlets frame them differently; recognition only | — | `society-politics-vocab` | [I] |
| `code-switching-awareness-ti` | register | Where mixing fits (diaspora youth, tech, Asmara Italian) and where Tigrinya is expected (news, elders, church, formal settings) | — | `tigrinya-english-mixing` | [I] |

**Placement.**
- **`headline-news-style-ti` is B2** because `cando.b2.reading` and `cando.b2.listening` are news;
  its typical forms are among the most frequent words of web text (ምዃኑ 44,433, ብምባል 11,787
  [M]).
- **`conflict-and-identity-sensitivity` is recognition only** *(judgement)*: learners need to
  recognise references to the wars, refugees and national service in news and talk; Okiri never
  asks a learner's origin or politics and never auto-publishes on these topics (brief §6).

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (1): `literary-gerund-style`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `ideophones-and-expressive-verbs-ti`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (10): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`, `qene-and-double-meaning`.
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `urban-youth-slang-ti`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `literary-gerund-style` | grammar | Long gerund chains and embedded relatives in novels, essays and editorials | — | `gerund-chains`, `by-doing-bimi` | Leslau 1941 [I]; Mason 1996 [I] |
| `academic-lexicon` | vocabulary | Vocabulary of lectures, reports and research | — | `geez-loan-layer-ti` | CEFR (shared id) |
| `proverbs-and-references` | vocabulary | Frequent proverbs and sayings, attested in Okiri's captions or a cited collection | ምስላ, ምስላታት [M-att] | `idioms` | CEFR (shared id) |
| `synonym-precision` | vocabulary | Choosing between near-synonyms by register, variety and connotation | — | `word-building` | CEFR (shared id) |
| `ideophones-and-expressive-verbs-ti` | vocabulary | Sound-symbolic words used with በለ for manner, speed and sound in lively speech | — | `compound-verbs-bele` | Leslau 1941 [I]; Mason 1996 [I] (verify) |
| `expressive-intonation` | pronunciation | Melody for irony, surprise, anger and warmth | — | `focus-and-sentence-stress-ti` | CEFR (shared id) |
| `debate-and-persuasion` | phrasing | Persuading and rebutting | — | `structuring-an-argument` | CEFR (shared id) |
| `explaining-cultural-references` | phrasing | Explaining references to history, religion, songs and films | — | `holidays-and-religious-life-vocab` | CEFR (shared id) |
| `idiomatic-fluency` | phrasing | Using idiom naturally in conversation | — | `idioms` | CEFR (shared id) |
| `irony-and-understatement` | phrasing | Recognising and using irony, teasing and understatement | — | `expressive-intonation` | CEFR (shared id) |
| `steering-a-discussion` | phrasing | Guiding a group with questions and summaries | — | `facilitating-a-discussion` | CEFR (shared id) |
| `storytelling-and-anecdote` | phrasing | Telling a story with timing and voices | ዛንታ [V-att: YouTube titles] | `sequencing-a-story` | CEFR (shared id) |
| `synthesis-of-sources` | phrasing | Combining several sources into one account | — | `relaying-detailed-arguments` | CEFR (shared id) |
| `wordplay-and-humour` | phrasing | Puns and jokes in comedy sketches and social media | ዋዛ [M-att] | `irony-and-understatement` | CEFR (shared id) |
| `written-cohesion` | phrasing | Linking long written texts with reference and connectors | — | `structuring-an-argument` | CEFR (shared id) |
| `qene-and-double-meaning` | phrasing | The church verse tradition and songs with a surface and a hidden meaning; recognition only | ቅኔ [M-att] | `wordplay-and-humour` | [I] |
| `register-switching` | register | Moving between formal, everyday, mixed and street registers | — | `code-switching-awareness-ti`, `formal-register` | CEFR (shared id) |
| `online-tone-and-register` | register | Adapting tone in public comments, private chats and work groups | — | `online-collaboration` | CEFR (shared id) |
| `strong-language-awareness` | register | Recognising insults and taboo words and their weight, including the abusive political comments common online; recognition only | — | `register-switching` | CEFR (shared id); TiALD [V] |
| `literary-and-journalistic-register` | register | The style of editorials, commentaries and novels | ሓተታ [M-att] | `headline-news-style-ti` | CEFR (shared id) |
| `urban-youth-slang-ti` | register | The slang of young speakers in Asmara, Mekelle and the diaspora in comedy, songs and social media; recognition only | — | `register-switching` | [I] |

**Placement.** `qene-and-double-meaning`, `strong-language-awareness` and `urban-youth-slang-ti`
are recognition only: learners meet them in songs, comedy and comments, and production is not a
goal *(judgement)*. Only expressions attested in Okiri's captions or a cited source are used.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (1): `geez-and-archaic-forms-recognition-ti`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `regional-varieties-recognition-ti`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `geez-and-archaic-forms-recognition-ti` | grammar | Ge'ez phrases in church services and hymns, and older literary forms; recognition only | — | `geez-loan-layer-ti`, `literary-gerund-style` | [I] |
| `connotation-and-nuance` | vocabulary | Fine shades of meaning and connotation | — | `synonym-precision` | CEFR (shared id) |
| `rare-and-literary-lexicon` | vocabulary | Words of literature, poetry and older texts | ግጥሚ [M-att] | `academic-lexicon` | CEFR (shared id) |
| `prosody-for-precision` | pronunciation | Using stress, melody and timing to make fine distinctions | — | `expressive-intonation` | CEFR (shared id) |
| `regional-accents` | pronunciation | Recognising regional speech in Eritrea and Tigray and Tigrinya spoken as a second language; recognition only | — | `fast-speech-ti` | CEFR (shared id); Horn-ASR dialect labels [V] |
| `allusion-and-wordplay` | phrasing | Allusions to scripture, history, songs and films | — | `qene-and-double-meaning` | CEFR (shared id) |
| `building-consensus` | phrasing | Guiding a group towards agreement | — | `steering-a-discussion` | CEFR (shared id) |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register and irony | — | `synthesis-of-sources` | CEFR (shared id) |
| `fine-modification` | phrasing | Precise qualification and degree | — | `hedging-and-nuance` | CEFR (shared id) |
| `genre-conventions` | phrasing | Conventions of letters, reports, speeches, eulogies and wedding speeches | — | `written-cohesion` | CEFR (shared id) |
| `managing-online-friction` | phrasing | Calming conflict and handling hostile comments | — | `online-tone-and-register` | CEFR (shared id) |
| `self-repair-and-restructuring` | phrasing | Restructuring mid-sentence without others noticing | — | `reformulating` | CEFR (shared id) |
| `social-meaning-of-variation` | register | What accent, variety, mixing and slang say about a speaker, and why choosing forms can be read politically | — | `register-switching`, `eritrean-and-tigray-forms` | CEFR (shared id) |
| `institutional-and-diplomatic-register` | register | Parliament, diplomacy and official ceremony | — | `professional-writing-register` | CEFR (shared id) |
| `cross-cultural-mediation` | register | Mediating between Eritreans and Tigrayans, faiths and generations, and between the homeland and the diaspora | — | `explaining-cultural-references` | CEFR (shared id) |
| `regional-varieties-recognition-ti` | register | Regional words and forms of Eritrean and Tigray districts, met in songs and regional media; recognition only | — | `regional-accents` | Horn-ASR dialect labels [V]; Gedamu and Hadgu 2023 [I] |

**Placement.** Regional varieties and Ge'ez phrases are recognition only, as Maay is in `so.md`,
literary Hindi in `hi.md` and Ge'ez in `am.md`. `social-meaning-of-variation` explicitly covers
why the choice between Eritrean and Tigray forms can be read politically.

---

## Script track (Pre-A1 / A1)

`validate.py` accepts only A1–C2, so the script track lives inside A1 with `script-` ids
(`validate.py` unchanged), filed as pronunciation with a gate concept, as in `hi.md`, `ko.md`,
`ar.md` and `am.md` (`non-latin-foundation.md` §2.1 and §12, decision 1). The engine is the same
as Amharic's; the data (row order, confusable sets, fold table, romanisation table) is
Tigrinya's own.

### Order and grouping

Fidel is taught **by row frequency and by vowel-order frequency**, sound first, with real words,
not row by row in the traditional order *(judgement)*. Measured on the FineWeb-2 split [M]:

- **Order frequency:** sixth 45.5%, fourth 18.9%, first 18.7%, third 6.9%, second 4.7%, seventh
  4.1%, fifth 1.2%; the eighth column (the -ua forms of regular rows) 0.004%. The sixth order is
  more dominant than in Amharic (37.8% [V-doc: `am.md`]), and the fourth order is boosted by the
  word-initial ኣ (3.21% of all letters on its own).
- **Row frequency (share of letters, cumulative):** ነ 10.1, ተ 19.5, መ 27.4, በ 35.2, አ 42.6, ለ
  49.2, ረ 55.4, የ 60.6, ዘ 65.2, ከ 69.7; then ሰ 74.1, ደ 77.6, ወ 81.1, ገ 84.2, ሐ 87.0, ዐ 89.0, ፈ
  90.8; then ኸ 92.2, ጸ 93.6, ሀ 94.9, ቀ 96.0, ጠ 97.0, ቐ 97.7; the rest (ሸ ጀ ፀ ፐ ጰ, the
  labialised rows, ኘ ጨ ቨ ቸ ሠ ኀ ዠ) make up 2.3%.
- **Most frequent single characters:** ን 5.9%, ብ 4.5%, ም 4.3%, ት 4.2%, ኣ 3.2%, ይ 2.9%, ር 2.7%,
  እ 2.6%, ል 2.4%, ስ 2.3%, ዝ 2.3%; most are sixth-order forms that write prefixes and suffixes
  (ብ-, ም-, ዝ-, -ን).

| Step | Concept | Content | Why this order |
|---|---|---|---|
| 1 | `script-fidel-basics` | Row × order, left to right, spaces | The idea of an abugida |
| 2 | `script-core-rows-set1` | ነ ተ መ በ አ ለ ረ የ ዘ ከ in the sixth, fourth and first orders | 69.7% of letters [M]; real words from the first card (ኣብ, ናብ, ናይ) |
| 3 | `script-vowel-orders`, `seven-vowels-ti` | Then third, second, seventh, fifth | By order frequency [M] |
| 4 | `script-sixth-order` | Bare consonant or short vowel | 45.5% of letters, and ambiguous [M] |
| 5 | `script-core-rows-set2` | ሰ ደ ወ ገ ፈ ሀ | Plain rows, to about 85% with set 1 [M] |
| 6 | `script-pharyngeal-letters`, `pharyngeal-consonants` | ሐ ዐ against ሀ አ | Distinct sounds in Tigrinya; 4.8% of letters [M] |
| 7 | `script-spirant-letters`, `spirantised-velars` | ኸ ቐ against ከ ቀ | Tigrinya's own rows; 2.1% [M] |
| 8 | `script-ejective-letters`, `ejective-consonants-ti` | ቀ ጠ ጸ ጰ ጨ against plain rows | To 97.7% of letters [M] |
| 9 | `script-gemination-unwritten`, `gemination-contrast-ti` | Length not written | Without it many words are misread |
| 10 | `script-variant-letters` | ሰ/ሠ, ጸ/ፀ; the home variety's spelling | Spelling splits by country [M] |
| 11 | `script-derived-rows`, `script-remaining-rows` | Rows built by an added stroke; the rare rows | Shapes reuse known rows |
| 12 | `script-labialised-forms`, `script-irregular-forms` | ዃ ቋ ጓ ኳ; irregular marks | Frequent forms first (ዃ in ምዃኑ, 89,717 [M]) |
| 13 | `script-confusable-letters`, `script-punctuation` | Look-alike and sound-alike sets; ። ፡ ፣ ? ፧ | After all rows are known |
| 14 | `script-handwriting-strokes`, `script-keyboard-input`, `alphabet-and-spelling-aloud` | Tracing, typing, the fidel order | Writing after reading |
| 15 | `script-reading-fluency` | The gate | Reading aids switch off |

**Numerals and rare letters** wait for A2 (`script-ethiopic-numerals`, `script-rare-letters`),
recognition only: Ethiopic numerals appear in church texts, chapter numbers and some dates [M],
and ኀ (0.03%) is a rare spelling variant [M].

**Labialised forms.** Tigrinya has five labialised sets (kʷ, qʷ, gʷ, xʷ and the fricative qʷ),
each in five orders [V]. Measured, the -ua forms dominate: ዃ 89,717 (94% of it in ምዃ- words such
as ምዃኑ), ቋ 54,744, ጓ 45,051, ኳ 43,976; then the first-order forms ጐ, ኰ, ዀ [M]. The ue forms
(ኵ ጕ ዅ) are mostly spelling variants of sixth-order forms (ኵሉ 8,890 beside ኩሉ 53,135 [M-att])
and are read, not taught for writing *(judgement; verify with the linguist)*.

**Confusables** *(judgement; each set to check with the linguist)*:
- **Sound-alike pairs that are not homophones in Tigrinya:** ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ. These are the
  sets an Amharic-literate learner or an Amharic-trained model gets wrong.
- **Ejective against plain:** ጠ/ተ, ጨ/ቸ, ቀ/ከ, ጰ/ፐ, ጸ/ሰ.
- **Look-alike rows:** a row and the row derived from it by an added stroke (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ,
  ደ/ጀ, በ/ቨ, ከ/ኸ, ቀ/ቐ) [I].
- **Small order marks:** second against third order, fourth against fifth on narrow letters.
- **Variant letters** (ሰ/ሠ, ጸ/ፀ) are **not** confusables: they are folded, and the card says so.

### Reading aids and when they fade

Fidel spelling hides two things a learner cannot guess: **gemination** and **whether a
sixth-order letter carries a vowel**. Unlike Amharic, **no open Tigrinya gemination lexicon was
found** (brief §E.2), so the aid depends more on the analyser and on a human check. The policy
*(judgement)*:
1. **Learner romanisation** under fidel during the script track, generated deterministically on
   the server from a table, never by an LLM (`non-latin-foundation.md` §12, decision 4). Proposed
   scheme (judgement call 3): first order *e*, fourth *a*, fifth *ē*, sixth *ə* only where said
   and nothing where silent; ħ as *ḥ* and ʕ as *ʿ* (typed *hh* and *'*); ኸ as *kh*, ቐ as *qh*;
   ejectives with an apostrophe (*t'*, *ts'*, *ch'*, *k'*, *p'*); geminates doubled; *sh ch zh ny
   j* for the palatals. A scholarly transcription (ä, ɨ, dot-below ejectives) is available in
   settings.
2. **Gemination and epenthesis** come from HornMorpho's Tigrinya analysis where it gives them,
   and from a gemination list Okiri builds and has checked (brief §E.2). Words not covered show
   the romanisation without doubling and a "length not checked" flag, never a guess.
3. **Per-character fade:** romanisation hides for a word once every fidel character in it is
   proved in two recognition items; it returns for a character whose mastery slips (unit of fade:
   the fidel character, `non-latin-foundation.md` §1). The pharyngeal and spirant rows have their
   own mastery entries, so an Amharic-literate learner who misreads ሐ as h is caught.
4. **The gemination hint fades separately**, per word: a doubled-consonant mark stays on tap until
   the learner has heard and repeated the word, because the script never shows it.
5. **After `script-reading-fluency`:** no romanisation by default in captions or lessons.
   Tap-to-read gives audio, romanisation and the gemination hint on request at every level.
6. **Romanised input stays accepted** in chat-style tasks at every level (real usage, including
   the informal x for ጸ); in reading and writing tasks after the gate, fidel is required, typed
   with Okiri's fidel builder or a phonetic keyboard (no built-in iOS keyboard exists [V]).

### Finger tracing against recognition only

| Item | Practice | Why |
|---|---|---|
| The first-order letter of each row in sets 1 and 2, the pharyngeal, spirant and ejective rows (25 rows) | **Tracing** | The base shapes every other order is built on |
| The regular vowel-order marks, shown on three rows each | **Tracing** | One mark serves many rows |
| The 100 most frequent characters by count [M], including their irregular forms | **Tracing** | Covers most of what learners read |
| The -ua forms ዃ ቋ ጓ ኳ | Tracing, by frequency | Frequent in the most common words |
| Every other order form | Recognition, tracing on tap | Regular once the mark is known |
| The variant letters ሠ and the other variety's ጸ or ፀ | Recognition, tracing on tap | Folded; same sound as a known letter |
| Ethiopic numerals, rare letters (ኀ), punctuation | Recognition only | Rare in everyday writing |
| Words and sentences | Typing, not tracing | Phones are how learners write Tigrinya |

Stroke data and licences are in `docs/languages/ti.md` §E.6. No open fidel stroke-order dataset
with a commercial licence was found; Okiri authors its own medians over an OFL font, shared with
Amharic (the Tigrinya-only rows ቐ and ኸ and their orders are the extra work).

---

## Vocabulary targets per level

**Method:** thematic concepts are the spine; growth comes from a **spoken frequency list** fed
through tap-to-learn, reviews and micro-drills, most frequent first, ranks kept server-side. The
sources and licences are in `docs/languages/ti.md` §2: real speech first (pool captions,
transcribed speech corpora), checked against web text.

**Web text is skewed, not spammy.** Unlike the Amharic sample, the Tigrinya web split shows no
adult spam among its frequent words [M]. It is dominated instead by news, opposition and
government sites and churches: the ten largest domains give 47.7% of the words, VOA and BBC 13.8%,
ten religious domains 17.2% [M]; ኤርትራ is the 11th most frequent word, ኢትዮጵያ the 25th, ትግራይ the
44th, and the acronym of Eritrea's governing party, ህግደፍ, the 59th [M]. Web text is therefore never the ranking source.

| Level | Receptive target (cumulative lemmas) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family, food and coffee, numbers, dates in the home calendar, town, greetings by gender and number |
| A2 | ~2,000 | Shopping and money, transport, health, routine, feelings, loans, the other variety's frequent words |
| B1 | ~3,000 | Work and study, technology, housing, admin (incl. residence and asylum), holidays and religious life |
| B2 | ~5,000 | News, politics (neutral), economy, science, arts, root and pattern families, the Ge'ez layer |
| C1 | ~7,500+ | Academic and formal vocabulary, proverbs, ideophones, slang for recognition |
| C2 | ~10,000+ | Literary and church vocabulary, regional words |

**Planning numbers, not research findings** [I]. English and Italian spans are not counted as
Tigrinya lemmas.

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Seven vowels, one per order [V, secondary]; the central vowels of the first and sixth
orders are the hard ones for most learners (`seven-vowels-ti`). An epenthetic ɨ breaks consonant
clusters, and the script does not show it (`script-sixth-order`) [I].

**Consonants** [V, secondary unless marked]:
- **Pharyngeals** ħ (ሐ) and ʕ (ዐ), kept from Ge'ez and distinct from h and the glottal stop
  (`pharyngeal-consonants`): the feature that most separates Tigrinya from Amharic.
- **Spirantised velars:** k and the ejective q' become fricatives after a vowel unless geminated,
  and the spelling shows it with ኸ and ቐ (`spirantised-velars`).
- **Ejectives** p', t', ch', k', s' against plain p, t, ch, k, s (`ejective-consonants-ti`).
- **Gemination,** contrastive and unwritten (`gemination-contrast-ti`).
- **Labialised** kʷ, gʷ, qʷ and their fricative partners (`script-labialised-forms`).
- **Palatals** sh, zh, ch, j, ny; feminine and plural forms change consonants and vowels
  (`palatalisation-ti`) [I] (verify).

**Prosody.** No lexical tone; weak word stress; rhythm shaped by gemination; phrase-final melody
for questions without ዶ [I] (verify).

**What a transcript can and cannot score.** *Can, weakly:* a pharyngeal said as h or a glottal
stop where that yields another word, an ejective said as plain where that yields another word, a
wrong gender ending, a missing ኣይ-…-ን. *Cannot:* gemination and the central vowels when the word
is still recognised, spirantisation, prosody. These need the pronunciation card's audio scoring
on Okiri's own model (brief §4); no vendor offers pronunciation assessment for Tigrinya [V: Azure
lists no Tigrinya speech locale]. Reference audio comes from the learner's home variety.

---

## Contrast notes per native language

Notes on concepts, keyed by id. All are [I].

### English (en), including heritage learners

- `sov-word-order-ti`, `relative-clauses-zi`: verb-final order and relatives before the noun
  reverse English patterns.
- `gender-in-verbs-and-address-ti`, `imperatives-ti`: English "you" and "they" have no gender;
  Tigrinya marks it even in the plural. Addressing a woman with the masculine form is the most
  visible early error.
- `possession-alleni`, `stative-perfect-ti`: "I have" is "there is to me", and "I am tired" is a
  past-tense verb.
- `pharyngeal-consonants`, `spirantised-velars`, `ejective-consonants-ti`: none exist in English.
- `gemination-contrast-ti`: English has no contrastive length within words.
- `polite-plural-address`: one English "you" against the singular and the respectful plural.
- **Heritage learners:** strong listening, weak fidel, gemination right by ear, the home variety
  only; little formal register or news style, and often no familiarity with the other variety.

### Spanish (es)

- `gender-in-verbs-and-address-ti`: Spanish has gendered nouns and vosotros/vosotras-like
  plurals in Spain, a partial bridge to the gendered plural "you".
- `polite-plural-address`: usted maps onto the respectful plural, with plural rather than
  third-person verbs.
- `definite-article-eti`: an article before the noun with gender and number (positive transfer).
- `pharyngeal-consonants`: Spanish j is velar, not pharyngeal; ħ is new.

### Chinese, Simplified (zh-Hans)

- `definite-article-eti`, `plural-suffixes-ti`, all agreement concepts: no articles or inflection
  in Mandarin.
- `relative-clauses-zi`: relatives before the noun, as in Mandarin (positive transfer).
- `ejective-consonants-ti`: Mandarin contrasts aspiration, not glottalisation.
- `question-particle-do`: a question particle, like 吗 (positive transfer), but placed after the
  questioned word, not only at the end.

### Hindi (hi)

- `sov-word-order-ti`: verb-final order transfers well; Tigrinya uses prepositions (ኣብ, ካብ)
  where Hindi uses postpositions.
- `possession-alleni`: Hindi मेरे पास is close in spirit.
- `script-fidel-basics`: an abugida like Devanagari, but with no inherent-vowel deletion rule;
  the sixth order works differently.
- `gemination-contrast-ti`: Hindi has geminates too (positive transfer); ejectives and
  pharyngeals are new.

### Portuguese, Brazil (pt-BR)

- `noun-gender-ti`, `definite-article-eti`: two genders and a gendered article before the noun
  (positive transfer).
- `pharyngeal-consonants`, `ejective-consonants-ti`, `gemination-contrast-ti`: all new.

### French (fr)

- `definite-article-eti`: le/la/les map onto እቲ/እታ/እቶም-እተን (positive transfer).
- `gender-in-verbs-and-address-ti`: French has no gendered "tu" or "vous".
- `polite-plural-address`: tu/vous maps onto the singular and the respectful plural.
- `pharyngeal-consonants`, `ejective-consonants-ti`: both new.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These are proved by listening and multiple choice, never by
   typed or spoken production:
   - `script-ethiopic-numerals`
   - `script-rare-letters`
   - `conflict-and-identity-sensitivity`
   - `qene-and-double-meaning`
   - `strong-language-awareness`
   - `urban-youth-slang-ti`
   - `geez-and-archaic-forms-recognition-ti`
   - `regional-accents`
   - `regional-varieties-recognition-ti`
   - the other variety's forms within `eritrean-and-tigray-forms` and `calendars-and-clocks-ti`
     (the home variety's forms are produced).

   One of them is grammar (`geez-and-archaic-forms-recognition-ti`), and the mastery rule wants
   one productive use for grammar. It needs the same recognition-only exemption that `ln.md` §12
   asks the FE-21 owner for.
2. **Spelling tolerance.**
   - **Folded silently at every level:** ሰ/ሠ and ጸ/ፀ (all orders); ኣ/አ at the start of a word;
     the copula written whole or fused (እዩ, ኢዩ, ዩ, 'ዩ); ኣለዉ/ኣለው-type final -ዉ/-ው.
   - **Folded provisionally, to confirm with the linguist:** the rare ኀ row to ሐ (0.03% of
     letters [M]) and the labialised ue forms to the sixth-order forms they vary with (ኵሉ/ኩሉ
     [M-att]); the brief's `ti-fidel-v1` table (§E.3) lists them.
   - **Never folded:** ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ, a different consonant row (ተ/ጠ, ሰ/ሸ), a wrong order,
     a missing sixth-order suffix letter; these change words.
   - **Punctuation:** ። and :: and . accepted as a full stop; ? and ፧ accepted; ፡ treated as a
     space.
   - **Both varieties accepted everywhere** (ሕጂ/ሕዚ, ጣይታ/እንጀራ), never flagged as errors.
3. **Gender grading.** Items set the gender and number of the person addressed or spoken about;
   the wrong gender is a grammar error linked to `gender-in-verbs-and-address-ti`. The learner's
   own gender (for agreeing first-person forms and for how Kiri addresses the learner) comes from
   an optional onboarding choice; without it, both forms are accepted
   (`non-latin-foundation.md` §12, decision 4).
4. **Politeness grading.** The respectful plural is always accepted; the singular where the task
   sets a peer relationship, flagged with the social reason elsewhere.
5. **Calendar grading.** A date item states the calendar; an answer in the other calendar with
   the right conversion is accepted with a note, never marked wrong.
6. **Code-switching grading.** Accept answers whose Tigrinya frame is right and whose English or
   Italian words are ones natives use; never require an insertion; flag heavy mixing in formal
   items from B1.
7. **Attestation for idiom, proverb and slang,** as `ln.md` §12: only expressions attested in
   Okiri's captions or a cited source.

---

## Judgement calls to verify

1. **The variety policy:** one grammar core, a home variety chosen at onboarding, "not sure"
   defaulting to Eritrean, both always accepted. Check that this reads as neutral to both
   communities, and whether "not sure" should default to Tigray for learners in Ethiopia or the
   US (owner decision, brief §1).
2. **A1 size (75; 20 in the script track; 24 grammar).** If learners stall, move
   `question-particle-do`, `and-n-n-coordination` and `demonstratives-ti` to the start of A2.
3. **The learner romanisation scheme** (e, a, ē, ə; ḥ and ʿ for the pharyngeals; kh and qh for the
   spirants; apostrophe ejectives; doubled geminates) against a scholarly scheme as the default.
4. **Okiri's own spelling** of ጸ/ፀ by variety, and which reference dictionary fixes the rest
   (Kane 2000, or a current Eritrean or Tigray dictionary).
5. **Calendars at A1:** whether a Tigray-variety learner abroad really needs the Ethiopian clock
   at A1, and whether Eritrean speech uses the Ethiopian clock in daily life (not checked here
   [I]); the alternative is international time at A1 and both systems at A2.
6. **`question-intonation` kept at A1:** check how often yes/no questions omit ዶ and what the
   contour is.
7. **Every example form without [M-att], [V-att] or [V] (all [I])** needs checking before content
   is written on it, and so do the glosses of attested forms. In particular: the jussive
   first-person singular (no candidate form was attested, so none is given), the scope of the
   respectful plural (`polite-plural-address`), the -ል-/-ብ- verb suffixes, the stative perfects,
   the frequentative ሰባቢሩ, the derived-row and irregular-form lists of the script track, and the
   Wikipedia plural "ኣፍራሰ", which is unattested (ኣፍራስ is attested 147 times [M]).
8. **Heritage placement:** place by what learners produce; take the script track separately.
9. **Recognition-only list:** especially `conflict-and-identity-sensitivity` (should B2 learners
   be able to talk about the wars productively?) and `qene-and-double-meaning`.
10. **Vocabulary targets:** no Tigrinya per-level vocabulary measurement exists that I know of;
    the planning numbers follow the Amharic, Hindi and Somali maps.
11. **What the transcript can score** assumes a recogniser that keeps ሀ/ሐ, አ/ዐ and ከ/ኸ apart in
    its output. Recognisers trained mostly on Amharic may fold them; check in the bake-off.
12. **Who checks all of the above.** The owner has ruled out a native or volunteer reviewer
    panel. Items 1, 3, 4, 5, 6, 7 and the stroke data cannot be signed off from text sources
    alone; the brief proposes a paid professional linguist (one fluent in both varieties) for a
    one-off review as an owner decision (`docs/languages/ti.md` §7.3).

---

## Sources

**Checked today (8 December 2026):**
- **Tigrinya language** (Wikipedia, https://en.wikipedia.org/wiki/Tigrinya_language)
  [V, secondary], read for: speakers (9.9M, 2022–23), status in Eritrea and Ethiopia, dialects
  and the Asmara dialect's use in books, films and news, the pharyngeals, spirantisation,
  ejectives, seven vowels, gemination (ቀረበ), the old-fashioned s/s' series in Eritrea, gender in
  verbs (ተዛረብ/ተዛረቢ), broken plurals (ፈረስ), the copula እዩ and ኣሎ, negation (ኣይፈለጠን), the
  relative ዝ- (ዝፈለጠ), the article (እታ ጓል).
- **Gaim, F. and Park, J. C. (2025),** *Natural Language Processing for Tigrinya: Current State
  and Future Directions*, arXiv 2507.17974v3 (https://arxiv.org/abs/2507.17974) [V]: 32 × 7 + 5
  × 5 = 249 characters, gemination (qäräbä/qärräbä), numerals supplanted, input methods,
  resources.
- **FineWeb-2 `tir_Ethi` train split** (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2,
  `data/tir_Ethi/train/000_00000.parquet`, 130.7 MB, all 72,033 documents; ODC-By 1.0), counted
  with a script in a scratch folder: letters, orders, rows, punctuation, numerals, spelling
  variants overall and by source domain, word attestations, phrase counts [M]. Nothing from it is
  stored in the repository.
- **Unicode** properties of the Ethiopic block through Python `unicodedata` [M].
- **YouTube titles** read through search pages today (BBC News ትግርኛ, Tigrai Media Corporation,
  Dimtsi Weyane, EMMA TUBE, Eri-TV and others), for the dates, clock times, ordinals and informal
  romanisation [V-att].
- **HornMorpho** repository page (https://github.com/hltdi/HornMorpho) [V]: Tigrinya analysis,
  lemma convention, Kane's dictionary as lexicon, Leslau (1941) and Sahle (1998) as rule sources.
- **TiALD** dataset card (https://huggingface.co/datasets/fgaim/tigrinya-abusive-language-detection)
  [V]: YouTube comments in fidel and Latin transliteration.
- **Apple iOS feature availability** (https://www.apple.com/ios/feature-availability/) [V]: no
  Tigrinya keyboard listed (Amharic is).
- **Azure Speech language support**
  (https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support) [V]:
  Tigrinya only as a speech-translation text language; no speech or pronunciation locale.
- **`ios/tools/language-readiness/round4/score_ethiopic_folded.py`** [V-doc]: the round-4 fold
  table for `tir`.

**From knowledge, not checked in this session [I]:**
- Leslau, W. (1941). *Documents tigrigna (éthiopien septentrional): grammaire et textes.* Paris:
  Klincksieck.
- Mason, J. (ed.) (1996). *Tigrinya Grammar.* Lawrenceville, NJ: Red Sea Press.
- Kane, T. L. (2000). *Tigrinya-English Dictionary.* Springfield, VA: Dunwoody Press.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:** `docs/curriculum/can-do.md`; `docs/curriculum/am.md`, `hi.md`, `ar.md`
and `so.md` (format, script track, recognition-only convention); `docs/non-latin-foundation.md`;
`docs/languages/am.md`, `hi.md` and `so.md`; `docs/redesign-pass3-notes.md` (round 4);
`docs/languages/ti.md` (the brief that goes with this map).

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Tigrinya bundle loaded by language code (`ti`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (75 concepts)

```concepts
sov-word-order-ti | Verb at the end | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Subject, object, verb, with the copula or verb last and the subject often dropped because the verb shows the person
personal-pronouns-ti | Personal pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Ten pronouns: I, you (man), you (woman), he, she, we, you all (men or mixed), you all (women), they (men or mixed), they (women); usually dropped
copula-eyu | The copula እዩ and its negative | grammar | A1 | personal-pronouns-ti, sov-word-order-ti | cando.a1.grammar, cando.a1.speaking | እዩ and its person forms for X is Y, spelt with እ- or ኢ- (both common), and the negative ኣይኮነን
existential-allo | There is: ኣሎ and የለን | grammar | A1 | copula-eyu | cando.a1.grammar, cando.a1.interaction | ኣሎ (masculine), ኣላ (feminine), ኣለዉ (plural) for there is or is somewhere, የለን for there is not; also I am (somewhere)
possession-alleni | Have: ኣለኒ | grammar | A1 | existential-allo | cando.a1.grammar, cando.a1.speaking | Have is there is plus an object suffix (ኣለኒ I have, ኣለካ you have); not having uses የብለይን and its person forms
noun-gender-ti | Masculine and feminine nouns | grammar | A1 | - | cando.a1.grammar | Nouns are masculine or feminine, mostly by natural sex; gender shows in the article, the demonstrative, adjectives and the verb
definite-article-eti | The article እቲ, እታ, እቶም, እተን | grammar | A1 | noun-gender-ti | cando.a1.grammar, cando.a1.reading | A separate article before the noun, from the demonstrative: እቲ (masculine), እታ (feminine), እቶም and እተን (plural); no indefinite article, ሓደ or ሓንቲ for a certain one
plural-suffixes-ti | Plural endings | grammar | A1 | noun-gender-ti | cando.a1.grammar | The external plurals -ታት and -ኣት (and -ኦት for people), learnt with frequent nouns; the broken plurals come at A2
object-marker-ne | ን- for a definite object | grammar | A1 | definite-article-eti, sov-word-order-ti | cando.a1.grammar | ን- before a definite or named object and before pronouns (to me, to him); the same prefix marks for and to
possessive-suffixes-ti | My, your, his: possessive suffixes | grammar | A1 | noun-gender-ti, personal-pronouns-ti | cando.a1.grammar, cando.a1.speaking | Possession as a suffix on the noun, with gender for your and his or her (my name, your name to a man or a woman, his name, her name)
genitive-nay | Of: ናይ | grammar | A1 | possessive-suffixes-ti | cando.a1.grammar, cando.a1.reading | ናይ before the possessor (of Eritrea, of the school), also as mine and yours with suffixes; very frequent in names of organisations
prepositions-ti | In, to, from, with | grammar | A1 | sov-word-order-ti | cando.a1.grammar | ኣብ (in, at), ናብ (to), ካብ (from), ምስ (with), ብ- (by, with), ብዛዕባ (about), and frames with ኣብ before a place noun (on, inside, near)
demonstratives-ti | This and that | grammar | A1 | noun-gender-ti | cando.a1.grammar | Masculine, feminine and plural this (እዚ, እዛ, እዞም, እዘን) and that, which doubles as the article
adjectives-ti | Adjectives and agreement | grammar | A1 | definite-article-eti | cando.a1.grammar | Adjectives usually precede the noun and many have feminine and plural forms (good for a man and for a woman)
imperfective-present-ti | The imperfective: I go, I will go | grammar | A1 | personal-pronouns-ti, sov-word-order-ti | cando.a1.grammar, cando.a1.speaking | Person prefixes on the stem for habits, general truths and the near future; the form learners meet first in questions and plans
present-with-allo | Happening now: verb plus ኣሎ | grammar | A1 | imperfective-present-ti, existential-allo | cando.a1.grammar, cando.a1.speaking | The imperfective followed by ኣሎ (and its person forms) for what is happening now; the everyday present of speech
perfective-past-ti | The perfective past | grammar | A1 | personal-pronouns-ti | cando.a1.grammar, cando.a1.speaking | The perfective with person suffixes for completed actions (he went, he came, I saw); the dictionary form is the third-person masculine
gender-in-verbs-and-address-ti | You to a man, you to a woman | grammar | A1 | imperfective-present-ti, perfective-past-ti | cando.a1.grammar, cando.a1.interaction | Verbs, pronouns, suffixes and the copula mark the gender of you and he or she, in the singular and the plural; the learner picks the form for the person addressed
negation-ay-n | Not: ኣይ- ... -ን | grammar | A1 | perfective-past-ti, imperfective-present-ti | cando.a1.grammar | Negation wraps the verb: ኣይ- before and -ን after in main clauses (he did not go, he does not know)
imperatives-ti | Commands | grammar | A1 | gender-in-verbs-and-address-ti | cando.a1.grammar, cando.a1.interaction | Commands to a man, a woman and a group (go, come, sit down), and the negative command with ኣይት-
question-words-ti | Question words | grammar | A1 | copula-eyu | cando.a1.grammar, cando.a1.interaction | What, who, where, when, why, how, how many or how much, which
question-particle-do | Yes/no questions with ዶ | grammar | A1 | copula-eyu | cando.a1.grammar, cando.a1.interaction | The particle ዶ after the questioned word, and the fused forms ድዩ and ድያ (is it?); intonation alone is also heard
want-and-can-ti | Want to, can | grammar | A1 | imperfective-present-ti | cando.a1.grammar, cando.a1.speaking | ክ- on the imperfective followed by ደለየ (want) or ክእል (can): I want to go, he can come
and-n-n-coordination | And: -ን ... -ን | grammar | A1 | sov-word-order-ti | cando.a1.grammar | Joining nouns with -ን on each (Eritrea and Ethiopia), and clauses with ድማ, ውን and ከኣ (and, also)
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, things and daily life, from the spoken frequency list
numbers-time | Numbers, prices and the time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Numbers to a million with the feminine one, prices in nakfa or birr, and telling the time
calendars-and-clocks-ti | Dates and clocks in Eritrea and Tigray | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.mediation | Eritrean usage gives Gregorian dates with Tigrinya month names (ጥሪ is January); Tigray uses the Ethiopian calendar and clock, so the same month name is a different date; the learner's home variety first, the other recognised
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Family words and the habit of naming people by their relation
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Injera and stews, the coffee ceremony, tea, bread, fasting food; the injera word differs by variety
home-vocab | The home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and household objects
colors-vocab | Colours | vocabulary | A1 | adjectives-ti | cando.a1.vocabulary | Colour words with their feminine forms
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and saying where it hurts
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Everyday and traditional clothes, including the white cotton shawl
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Rain, sun, cold, heat and wind, the rainy season and the dry season
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Shop, market, church, mosque, hospital, school, bank
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, prepositions-ti | cando.a1.vocabulary, cando.a1.interaction | Right, left, straight on, near, far
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, with masculine and feminine forms where they exist
days-months-seasons | Days, months, seasons | vocabulary | A1 | calendars-and-clocks-ti | cando.a1.vocabulary | Days of the week, the twelve month names and their two uses, the Ethiopian thirteenth month, and the seasons
common-adjectives | Common adjectives | vocabulary | A1 | adjectives-ti | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | perfective-past-ti | cando.a1.vocabulary | The most frequent verbs, learnt in the third-person masculine perfective that dictionaries use
script-fidel-basics | How fidel works | pronunciation | A1 | - | cando.a1.reading, cando.a1.writing, cando.a1.phonology | Each character is a consonant plus a vowel; a row holds one consonant in seven vowel orders; left to right, spaces between words, no capital letters
script-core-rows-set1 | First ten rows | pronunciation | A1 | script-fidel-basics | cando.a1.reading, cando.a1.phonology | Rows ነ ተ መ በ አ ለ ረ የ ዘ ከ, 69.7% of letters in web text, first in their sixth and fourth orders, each with a real word
script-vowel-orders | The seven vowel orders | pronunciation | A1 | script-core-rows-set1 | cando.a1.reading, cando.a1.phonology | The marks that turn a first-order letter into the other orders, taught by frequency: sixth, fourth, first, then third, second, seventh, fifth
script-sixth-order | The sixth order | pronunciation | A1 | script-vowel-orders | cando.a1.reading, cando.a1.listening, cando.a1.phonology | The most frequent order (45.5% of letters) writes a bare consonant or a consonant plus a short central vowel, and the script does not say which
script-core-rows-set2 | Six more plain rows | pronunciation | A1 | script-vowel-orders | cando.a1.reading, cando.a1.phonology | Rows ሰ ደ ወ ገ ፈ ሀ, which with set 1 and the pharyngeal rows bring coverage of web text to about 92% of letters
script-pharyngeal-letters | ሐ and ዐ: the throat letters | pronunciation | A1 | script-core-rows-set2 | cando.a1.reading, cando.a1.phonology | ሐ (ħ) and ዐ (ʕ) are separate sounds from ሀ (h) and አ (glottal stop) in Tigrinya, so the rows are never interchangeable (unlike Amharic); 4.8% of letters
script-spirant-letters | ኸ and ቐ: the soft k and q | pronunciation | A1 | script-core-rows-set1 | cando.a1.reading, cando.a1.phonology | The rows ኸ (x) and ቐ (the fricative q') write k and q' softened after a vowel; spelling keeps them apart from ከ and ቀ; 2.1% of letters
script-ejective-letters | Ejective rows | pronunciation | A1 | script-core-rows-set2 | cando.a1.reading, cando.a1.phonology | ቀ ጠ ጸ ጰ ጨ against their plain partners ከ ተ ሰ ፐ ቸ, linked to the ejective sounds
script-derived-rows | Rows built by an added stroke | pronunciation | A1 | script-core-rows-set2 | cando.a1.reading | Rows whose letter is another row's letter with a stroke added, learnt as pairs (ሰ/ሸ, ተ/ቸ, ነ/ኘ, ዘ/ዠ, ደ/ጀ, በ/ቨ, ከ/ኸ, ቀ/ቐ); pairs to check against a primer
script-remaining-rows | The rare rows | pronunciation | A1 | script-derived-rows | cando.a1.reading | Rows under 0.5% of letters each (ሸ ጀ ፐ ጰ ኘ ጨ ቨ ቸ ዠ), each with one frequent word or loan
script-irregular-forms | Irregular vowel marks | pronunciation | A1 | script-vowel-orders | cando.a1.reading | Orders whose shape does not follow the regular mark for that row, learnt one by one from the most frequent; list from a school chart, to be checked
script-variant-letters | ሰ/ሠ and ጸ/ፀ | pronunciation | A1 | script-ejective-letters | cando.a1.reading, cando.a1.writing | Two pairs of letters spelt interchangeably: ሠ is rare (0.04%), and ፀ is the usual spelling in Tigray where Eritrea writes ጸ; both accepted everywhere, the learner's variety shown
script-labialised-forms | The -ua letters | pronunciation | A1 | script-vowel-orders | cando.a1.reading, cando.a1.phonology | The five labialised sets (kʷ, qʷ, gʷ, xʷ, q'ʷ fricative) in five orders each, with ዃ, ቋ, ጓ, ኳ the frequent ones
script-gemination-unwritten | Double consonants are not written | pronunciation | A1 | script-sixth-order | cando.a1.reading, cando.a1.phonology | Consonant length changes meaning but the script does not show it; read from the word with the help of the reading aid and audio
script-confusable-letters | Look-alikes and sound-alikes | pronunciation | A1 | script-derived-rows, script-pharyngeal-letters, script-spirant-letters | cando.a1.reading, cando.a1.listening, cando.a1.phonology | Look-alike pairs (a row and its derived row, small order marks) and sound-alike sets (ሀ/ሐ, አ/ዐ, ከ/ኸ, ቀ/ቐ, ejective against plain) in minimal pairs
script-punctuation | Punctuation | pronunciation | A1 | script-fidel-basics | cando.a1.reading, cando.a1.writing | The full stop ።, the word divider ፡ (still common, also in clock times), comma ፣, semicolons ፤ and ፥, the colon-like ፦, and both ? and ፧ for questions
script-handwriting-strokes | Tracing fidel | pronunciation | A1 | script-core-rows-set1, script-vowel-orders | cando.a1.writing | Stroke direction for the base letters and the regular vowel marks, by finger tracing; order checked loosely because it is not standardised
script-keyboard-input | Typing Tigrinya | pronunciation | A1 | script-vowel-orders | cando.a1.writing, cando.a1.online | iOS has no built-in Tigrinya keyboard, so learners use Okiri's in-app fidel builder, a third-party phonetic keyboard, or romanised typing in chat tasks
script-reading-fluency | Reading gate | pronunciation | A1 | script-sixth-order, script-confusable-letters, script-gemination-unwritten, script-labialised-forms, script-variant-letters | cando.a1.reading | Decoding words, signs, menus and captions at speed without romanisation; the checkpoint where reading aids switch off by default
alphabet-and-spelling-aloud | The fidel order and spelling aloud | pronunciation | A1 | script-core-rows-set2, script-variant-letters | cando.a1.writing, cando.a1.phonology | The traditional fidel order and chanting a row, spelling a name letter by letter, and writing foreign names in fidel
seven-vowels-ti | Seven vowels | pronunciation | A1 | script-vowel-orders | cando.a1.phonology, cando.a1.listening | The seven vowel sounds of the orders, including the central vowels of the first and sixth orders that English speakers merge
pharyngeal-consonants | Saying ħ and ʕ | pronunciation | A1 | script-pharyngeal-letters | cando.a1.phonology, cando.a1.listening | Making ħ (ሐ) and ʕ (ዐ) in the throat, apart from h and the glottal stop; they change words and are scored at the pronunciation card
spirantised-velars | Soft k and q after vowels | pronunciation | A1 | script-spirant-letters | cando.a1.phonology, cando.a1.listening | k and q' become fricatives after a vowel unless doubled (x, and a fricative q'), as the spelling shows; hard again when geminated
ejective-consonants-ti | Ejectives | pronunciation | A1 | script-ejective-letters | cando.a1.phonology, cando.a1.listening | Ejectives t', ch', k', p', s' made with a closed throat, against plain t, ch, k, p, s
gemination-contrast-ti | Long and short consonants | pronunciation | A1 | script-gemination-unwritten | cando.a1.phonology, cando.a1.listening | Holding a consonant longer makes another word; taught with frequent pairs and scored where it yields another word
question-intonation | Question melody | pronunciation | A1 | question-particle-do | cando.a1.phonology, cando.a1.interaction | A yes/no question can keep statement order without ዶ and change only the final melody; the contour needs checking
introducing-yourself | Introducing yourself | phrasing | A1 | copula-eyu, greetings-politeness | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, where you are from, what you do, and the questions people ask early
likes-and-dislikes | Likes and dislikes | phrasing | A1 | imperfective-present-ti | cando.a1.speaking | Saying what you like and do not like, with the verb for liking and its negative
everyday-transactions | Buying and paying | phrasing | A1 | numbers-time, question-words-ti, imperatives-ti | cando.a1.interaction, cando.a1.listening | Asking the price, bargaining politely at the market, paying in cash or by phone
simple-online-posts | Short posts | phrasing | A1 | perfective-past-ti, script-keyboard-input | cando.a1.online, cando.a1.writing | A short post or comment about what you did or liked, in fidel or in the romanised Tigrinya people type
relaying-simple-information | Passing on a time or a price | phrasing | A1 | numbers-time, calendars-and-clocks-ti | cando.a1.mediation | Passing on a time, price, place or name from a sign or another person, converting between the calendars where needed
greetings-politeness | Greetings | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Hello, how are you to a man, a woman and a group, the answers, thanks, sorry, and goodbye by gender and number
polite-plural-address | Polite you | register | A1 | personal-pronouns-ti, greetings-politeness | cando.a1.interaction | The plural you (ንስኹም) and plural verb forms for one elder, stranger or official; the learner uses it by default with strangers
titles-and-address-terms-ti | Titles and address | register | A1 | polite-plural-address | cando.a1.interaction | Mr, Mrs and Miss before the first name, and brother and sister as friendly address
religious-everyday-formulas-ti | Thanks to God in greetings | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | The thanks-to-God answers in greetings used by Christians and Muslims, recognised and used naturally, never required
```

### A2 (44 concepts)

```concepts
gerund-and-present-perfect | The gerund and has done | grammar | A2 | perfective-past-ti, existential-allo | cando.a2.grammar, cando.a2.speaking | The gerund (having gone) alone as a narrative past, and with ኣሎ for what has happened and still holds
gerund-chains | Chains of actions | grammar | A2 | gerund-and-present-perfect | cando.a2.grammar, cando.a2.speaking | Gerunds for and then, so that a chain of actions ends in one finite verb
past-copula-neyru | Was: ነይሩ | grammar | A2 | copula-eyu, imperfective-present-ti | cando.a2.grammar, cando.a2.speaking | ነይሩ as the past of እዩ and ኣሎ, and after the imperfective for past habits and past progressive
future-ki-eyu | Will: ክ- plus the copula | grammar | A2 | imperfective-present-ti, copula-eyu | cando.a2.grammar, cando.a2.speaking | ክ- on the imperfective with እዩ for a planned or certain future (I will go)
infinitive-mi | The infinitive ም- | grammar | A2 | imperfective-present-ti | cando.a2.grammar | The verbal noun with ም- (going, coming), used as a noun and after some verbs
object-suffixes-on-verbs-ti | Him, her, me on the verb | grammar | A2 | object-marker-ne, perfective-past-ti | cando.a2.grammar | Object pronouns attached to the verb, gender-marked for you, him and her
benefactive-malefactive-suffixes | For me, against me: -ለ- and -ብ- | grammar | A2 | object-suffixes-on-verbs-ti | cando.a2.grammar | Verb suffixes with -ል- (for someone's benefit) and -ብ- (to someone's cost), heard in thanks, requests and complaints
relative-clauses-zi | Who, which: ዝ- | grammar | A2 | perfective-past-ti, imperfective-present-ti | cando.a2.grammar, cando.a2.reading | ዝ- on the verb makes a relative clause placed before the noun (who went, who goes, that is there)
when-clauses-mis-kelo | When and while | grammar | A2 | perfective-past-ti, imperfective-present-ti | cando.a2.grammar | ምስ with a past verb for when, and ክ- with ከሎ or እንከሎ for while
conditional-ente | If: እንተ | grammar | A2 | perfective-past-ti | cando.a2.grammar | Real conditions with እንተ before the verb, and the very frequent እንተኾይኑ and እንተኾነ
purpose-mienti-ki | In order to | grammar | A2 | imperfective-present-ti | cando.a2.grammar | ክ- on the imperfective, often with ምእንቲ, for purpose and for wanting someone else to act
obligation-ki-alleni | Must | grammar | A2 | possession-alleni, want-and-can-ti | cando.a2.grammar, cando.a2.interaction | Obligation as ክ- on the imperfective plus ኣለ- with an object suffix (I must do it)
jussive-lets | Let's and let him | grammar | A2 | imperatives-ti | cando.a2.grammar, cando.a2.interaction | The jussive for suggestions and permission (let's go, let him go); the first-person singular form to check
comparison-kab | Comparing with ካብ | grammar | A2 | adjectives-ti, prepositions-ti | cando.a2.grammar | ካብ (than) with an adjective or with the verb to exceed, and the superlative with ዝ-
stative-perfect-ti | I am tired: states in the perfect | grammar | A2 | perfective-past-ti | cando.a2.grammar, cando.a2.speaking | States such as tired, ill and afraid are said with the perfective (I have tired), not an adjective
compound-verbs-bele | Compound verbs with በለ | grammar | A2 | perfective-past-ti | cando.a2.grammar, cando.a2.vocabulary | A fixed word plus በለ (said) as one verb (be quiet, sit down); very frequent in speech
reflexive-baeli | Myself: ባዕለይ and ርእሰይ | grammar | A2 | possessive-suffixes-ti | cando.a2.grammar | ባዕል- (by oneself) and ርእሲ (head) with possessive suffixes for myself and himself
because-sile-ti | Because and so | grammar | A2 | relative-clauses-zi | cando.a2.grammar | ስለ with a ዝ- verb for because, ምኽንያቱ for the reason is, and ስለዚ for so
broken-plurals | Broken plurals | grammar | A2 | plural-suffixes-ti | cando.a2.grammar, cando.a2.vocabulary | Plurals made by changing the inside of the word, learnt with each frequent noun
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Nakfa and birr, change, prices, mobile money and cards
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Bus, taxi, car (two words by variety), bicycle, aeroplane and the airport
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, the clinic, medicine and saying how you feel
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Morning, meals, work, coffee time, evening
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football, cycling (a national passion in Eritrea), music, films, dancing
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary, cando.a2.speaking | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | stative-perfect-ti | cando.a2.vocabulary | Happy, sad, tired, worried, and how feelings are said with stative perfects
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Highlands, rivers, the sea, livestock and wildlife
ordinal-numbers-ti | First, second | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Ordinals and their abbreviation with a digit and ይ (2ይ ክፋል, part 2), used for parts, floors and grades
loanword-layers-ti | Loanwords | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.reading | Italian loans in Eritrea, Amharic loans in Tigray, English everywhere, and Arabic, with their fidel spellings
script-ethiopic-numerals | Ethiopic numerals | pronunciation | A2 | script-reading-fluency, numbers-time | cando.a2.reading | The Ethiopic number signs for 1 to 9, the tens, 100 and 10,000, with no zero, met in church texts, chapters and some dates; recognition only
script-rare-letters | Rare letters | pronunciation | A2 | script-reading-fluency | cando.a2.reading | ኀ and the rows and forms below 0.05% of letters, and the extended letters of other Ethiopic-script languages, recognised when met; recognition only
palatalisation-ti | Sounds that shift in feminine forms | pronunciation | A2 | gender-in-verbs-and-address-ti, seven-vowels-ti | cando.a2.phonology, cando.a2.grammar | Consonant and vowel changes in feminine and plural forms (speak to a man and to a woman), heard and spelt; the rules to check
word-stress-and-rhythm-ti | Stress and rhythm | pronunciation | A2 | gemination-contrast-ti | cando.a2.phonology | Weak word stress, the rhythm that gemination gives, and the phrase-final melody
connected-speech-ti | Connected speech | pronunciation | A2 | seven-vowels-ti, gemination-contrast-ti | cando.a2.listening, cando.a2.phonology | Dropped central vowels, the copula fused to the previous word (written ዩ, 'ዩ), and reduced frequent words at normal speed
everyday-connectors | And, but, or, so | phrasing | A2 | and-n-n-coordination | cando.a2.writing, cando.a2.speaking | And, but, or, so, then, also
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | jussive-lets, calendars-and-clocks-ti | cando.a2.interaction | Inviting, accepting, declining politely, fixing a time and saying which clock
online-transactions | Buying online | phrasing | A2 | shopping-money-vocab | cando.a2.online | Ordering, paying by phone or transfer, and messaging a seller
relaying-the-main-point | Passing on the main point | phrasing | A2 | gerund-chains | cando.a2.mediation | Passing on the main point of a short message or announcement
group-task-language | Working on a task together | phrasing | A2 | jussive-lets | cando.a2.mediation, cando.a2.online | Suggesting, asking what others think, agreeing on who does what
polite-requests | Please | register | A2 | polite-plural-address, benefactive-malefactive-suffixes | cando.a2.interaction | Please to a man, a woman and politely, and the formal please in writing
informal-messages | Chat messages | register | A2 | simple-online-posts | cando.a2.writing, cando.a2.online | Short chat messages in fidel or romanised Tigrinya, with the casual punctuation and spellings people use
honorific-plural-third-person | He or she, respectfully | register | A2 | polite-plural-address | cando.a2.interaction, cando.a2.listening | The plural ንሶም and plural verb forms for a respected person, heard constantly in news about officials
eritrean-and-tigray-forms | Two home varieties | register | A2 | greetings-politeness, calendars-and-clocks-ti | cando.a2.listening, cando.a2.reading | The frequent differences between Eritrean and Tigray Tigrinya (now, injera, car, the calendar, ጸ/ፀ spelling), produced in the learner's variety and recognised in the other
tigrinya-english-mixing | Mixing English and Italian | register | A2 | loanword-layers-ti | cando.a2.speaking, cando.a2.listening | Diaspora and urban speech mixing English (and in Asmara Italian) words into Tigrinya grammar; accepted in speaking, never required
```

### B1 (33 concepts)

```concepts
hypothetical-conditional-ti | If it were: እንተ- with ዝ- | grammar | B1 | conditional-ente, past-copula-neyru | cando.b1.grammar, cando.b1.speaking | Unreal conditions with እንተ plus a ዝ- verb, and with ነይሩ for if it had been
concessive-wala | Although, even if | grammar | B1 | conditional-ente | cando.b1.grammar | Concession with ዋላ and ዋላኳ, and እንተኾነ for however
passive-te-ti | The passive ተ- | grammar | B1 | perfective-past-ti | cando.b1.grammar, cando.b1.reading | The ተ- stem for passive and reflexive meanings, very common in news (it was said, it was announced, it became known)
causative-a-ti | Making someone do: ኣ- | grammar | B1 | perfective-past-ti | cando.b1.grammar | Causative stems with ኣ- and ኣስ- (bring, show, teach)
reported-speech-ilu | He said: ኢሉ | grammar | B1 | gerund-and-present-perfect, gender-in-verbs-and-address-ti | cando.b1.grammar, cando.b1.mediation | Direct quotation followed by ኢሉ, ኢላ, ኢሎም (he, she, they said) is the normal way to report speech; ይብል for says
verbal-nouns-ti | Nouns from verbs | grammar | B1 | infinitive-mi | cando.b1.grammar, cando.b1.vocabulary | Nouns made from verbs (the act, the doer, the place), recognised and then produced in the frequent patterns
relative-as-noun-and-cleft-ti | The one who, it is X that | grammar | B1 | relative-clauses-zi | cando.b1.grammar, cando.b1.speaking | A ዝ- clause with an article as a noun (the one who went) and cleft sentences that focus one part
temporal-clauses-ti | Until, before, after | grammar | B1 | when-clauses-mis-kelo | cando.b1.grammar, cando.b1.speaking | ክሳብ (until), ቅድሚ (before) and ድሕሪ (after) with a verb or a noun
without-key | Without doing: ከይ- | grammar | B1 | negation-ay-n | cando.b1.grammar | ከይ- on the verb for without doing and before doing, and ብዘይ with a noun
complement-clauses-kem | That: ከም ዝ- | grammar | B1 | relative-clauses-zi | cando.b1.grammar, cando.b1.listening | ከም with a ዝ- verb for that after know, hear, say and think; written joined or apart
reciprocal-stems-ti | Each other | grammar | B1 | passive-te-ti | cando.b1.grammar | The reciprocal stem with ተ- and a long a for doing to each other
possibility-yikil | May, might, I think | grammar | B1 | want-and-can-ti, future-ki-eyu | cando.b1.grammar | ክኸውን ይኽእል for may be, ይኽእል እዩ for it is possible, and ይመስለኒ for I think
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Jobs, school, university, exams, salary
technology-internet-vocab | Technology and the internet | vocabulary | B1 | loanword-layers-ti | cando.b1.vocabulary, cando.b1.online | Phones, apps, Telegram and TikTok, mostly English loans
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, neighbours, water and electricity
everyday-admin-vocab | Everyday admin | vocabulary | B1 | work-and-study-vocab | cando.b1.vocabulary, cando.b1.reading | Forms, ID, passports, banks, offices and appointments, including the asylum and residence words diaspora learners meet
false-friends | False friends | vocabulary | B1 | loanword-layers-ti | cando.b1.vocabulary | Loans whose meaning shifted in Tigrinya, keyed by native language
holidays-and-religious-life-vocab | Holidays and religious life | vocabulary | B1 | days-months-seasons | cando.b1.vocabulary, cando.b1.listening | Meskel, Timket, Christmas, Easter, Eid, Ramadan, fasting seasons, Ashenda and the coffee ceremony, for every faith evenly
focus-and-sentence-stress-ti | Emphasis | pronunciation | B1 | word-stress-and-rhythm-ti | cando.b1.phonology | How emphasis, lists and unfinished sentences are said
throat-sounds-in-connected-speech | Ejectives and throat sounds at speed | pronunciation | B1 | ejective-consonants-ti, pharyngeal-consonants, connected-speech-ti | cando.b1.phonology, cando.b1.listening | Keeping ejectives, pharyngeals and geminates distinct at normal speed, and hearing them in songs and talk
spoken-fillers | Spoken fillers | phrasing | B1 | connected-speech-ti | cando.b1.interaction, cando.b1.listening | The small words of talk: so, well, I mean, really
idioms | Idioms | phrasing | B1 | compound-verbs-bele | cando.b1.vocabulary, cando.b1.listening | Frequent idioms attested in Okiri's captions
sequencing-a-story | Telling a story in order | phrasing | B1 | gerund-chains, temporal-clauses-ti | cando.b1.speaking, cando.b1.writing | First, then, after that, in the end, with gerund chains
expressing-opinion | Giving an opinion | phrasing | B1 | possibility-yikil, complement-clauses-kem | cando.b1.speaking, cando.b1.interaction | I think, in my view, I agree, I do not agree
cause-and-consequence | Cause and consequence | phrasing | B1 | because-sile-ti | cando.b1.speaking, cando.b1.writing | Because, so, that is why, as a result
complaints-and-problems | Problems and complaints | phrasing | B1 | benefactive-malefactive-suffixes | cando.b1.interaction | Explaining a problem and complaining politely
hopes-plans-ambitions | Hopes and plans | phrasing | B1 | future-ki-eyu, purpose-mienti-ki | cando.b1.speaking, cando.b1.writing | What you hope, plan and want to become
online-comments-and-replies | Comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Reading and writing comments on YouTube, Telegram and TikTok, in fidel and romanised Tigrinya
summarising-a-short-text | Summarising | phrasing | B1 | reported-speech-ilu | cando.b1.mediation, cando.b1.reading | The main points of a short article or clip in your own words
checking-understanding | Checking understanding | phrasing | B1 | question-words-ti | cando.b1.interaction, cando.b1.mediation | Do you mean, did I understand, say it again
informal-go-between | Go-between in the family | phrasing | B1 | reported-speech-ilu | cando.b1.mediation | Relaying what one person says to another in a family, shop or office, often between generations
formal-register | Formal Tigrinya | register | B1 | honorific-plural-third-person | cando.b1.writing, cando.b1.speaking | The formal pronouns, verbs and vocabulary of official letters, speeches and the news
written-vs-spoken-tigrinya | Written and spoken forms | register | B1 | copula-eyu, formal-register | cando.b1.reading, cando.b1.listening | Forms that differ between writing and speech (the copula written whole or fused), and spelling habits of news against chat
```

### B2 (27 concepts)

```concepts
headline-news-style-ti | News style | grammar | B2 | passive-te-ti, gerund-and-present-perfect, honorific-plural-third-person | cando.b2.reading, cando.b2.listening, cando.b2.grammar | The reporting verbs and forms of news: gerunds for said and announced, honorific plurals for officials, the passive, ብምባል for saying that
frequentative-stems-ti | Repeated actions | grammar | B2 | causative-a-ti | cando.b2.grammar | Reduplicated stems for repeated, scattered or slight actions
relatives-with-prepositions-ti | The place where, the day when | grammar | B2 | relative-as-noun-and-cleft-ti, benefactive-malefactive-suffixes | cando.b2.grammar | ዝ- clauses whose gap is a place, time or instrument, kept by a -ሉ suffix on the verb
counterfactual-past-ti | If it had been | grammar | B2 | hypothetical-conditional-ti | cando.b2.grammar | Past counterfactuals and regrets
nominalised-clauses-mikhan | The fact that: ምዃኑ | grammar | B2 | verbal-nouns-ti, complement-clauses-kem | cando.b2.grammar, cando.b2.reading | The verbal noun of be with suffixes (that it is), among the most frequent words of written Tigrinya
by-doing-bimi | By doing: ብም- | grammar | B2 | infinitive-mi, prepositions-ti | cando.b2.grammar | ብ- with the verbal noun for by doing and while doing, a frequent written linker
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary | Broadcast and online news vocabulary
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, regions, elections, peace, refugees, in neutral wording
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Prices, trade, the economy, remittances
science-environment-vocab | Science and environment | vocabulary | B2 | weather-vocab | cando.b2.vocabulary | Drought, rain, climate, health, the sea
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary | Music, film, poetry and their genres
word-building | Roots and patterns | vocabulary | B2 | verbal-nouns-ti | cando.b2.vocabulary | Root and pattern families: one root giving a verb, its derived stems and its nouns
geez-loan-layer-ti | The Ge'ez layer | vocabulary | B2 | word-building | cando.b2.vocabulary, cando.b2.reading | Formal and church vocabulary from Ge'ez and its everyday near-synonyms
fast-speech-ti | Fast speech | pronunciation | B2 | throat-sounds-in-connected-speech | cando.b2.phonology, cando.b2.listening | Following dramas, comedy and talk at full speed: elisions, fused copulas and the speech of young urban speakers
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Moreover, however, therefore, for example, on the contrary
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-wala | cando.b2.writing, cando.b2.speaking | Although, even if, despite, whereas
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | expressing-opinion | cando.b2.mediation, cando.b2.interaction | Inviting reactions and building on others' ideas
hedging-and-nuance | Hedging | phrasing | B2 | possibility-yikil | cando.b2.speaking, cando.b2.writing | Perhaps, it seems, almost, about, as far as I know
online-collaboration | Working together online | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking to others' posts and sorting out misunderstandings in group chats
polite-disagreement | Disagreeing politely | phrasing | B2 | expressing-opinion, polite-plural-address | cando.b2.interaction, cando.b2.online | Disagreeing while keeping face, especially with elders
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction | In other words, that is to say
relaying-detailed-arguments | Relaying arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on the arguments and significance of a detailed text or talk
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding
verb-noun-collocations | Verb and noun pairs | phrasing | B2 | compound-verbs-bele | cando.b2.vocabulary | Fixed verb and noun pairings that differ from the learner's language
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Letters, reports and minutes in standard written Tigrinya
conflict-and-identity-sensitivity | Conflict and identity in the news | register | B2 | society-politics-vocab | cando.b2.listening, cando.b2.mediation | Recognising references to Eritrea, Tigray, the 2020 to 2022 war, refugees and national service in news and talk, and how outlets frame them differently; recognition only
code-switching-awareness-ti | When mixing fits | register | B2 | tigrinya-english-mixing | cando.b2.speaking, cando.b2.listening | Where mixing fits (diaspora youth, tech, Asmara Italian) and where Tigrinya is expected (news, elders, church, formal settings)
```

### C1 (21 concepts)

```concepts
literary-gerund-style | Literary style | grammar | C1 | gerund-chains, by-doing-bimi | cando.c1.reading, cando.c1.grammar | Long gerund chains and embedded relatives in novels, essays and editorials
academic-lexicon | Academic vocabulary | vocabulary | C1 | geez-loan-layer-ti | cando.c1.vocabulary | Vocabulary of lectures, reports and research
proverbs-and-references | Proverbs | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Frequent proverbs and sayings, attested in Okiri's captions or a cited collection
synonym-precision | Choosing the right word | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Choosing between near-synonyms by register, variety and connotation
ideophones-and-expressive-verbs-ti | Ideophones | vocabulary | C1 | compound-verbs-bele | cando.c1.vocabulary, cando.c1.speaking | Sound-symbolic words used with በለ for manner, speed and sound in lively speech
expressive-intonation | Expressive melody | pronunciation | C1 | focus-and-sentence-stress-ti | cando.c1.phonology | Melody for irony, surprise, anger and warmth
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and rebutting
explaining-cultural-references | Explaining cultural references | phrasing | C1 | holidays-and-religious-life-vocab | cando.c1.mediation | Explaining references to history, religion, songs and films
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Using idiom naturally in conversation
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony, teasing and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with questions and summaries
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story with timing and voices
synthesis-of-sources | Combining sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining several sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | irony-and-understatement | cando.c1.listening, cando.c1.online | Puns and jokes in comedy sketches and social media
written-cohesion | Cohesion in long texts | phrasing | C1 | structuring-an-argument | cando.c1.writing, cando.c1.reading | Linking long written texts with reference and connectors
qene-and-double-meaning | Hidden meanings in verse | phrasing | C1 | wordplay-and-humour | cando.c1.reading, cando.c1.listening | The church verse tradition and songs with a surface and a hidden meaning; recognition only
register-switching | Switching register | register | C1 | code-switching-awareness-ti, formal-register | cando.c1.speaking, cando.c1.online | Moving between formal, everyday, mixed and street registers
online-tone-and-register | Online tone | register | C1 | online-collaboration | cando.c1.online | Adapting tone in public comments, private chats and work groups
strong-language-awareness | Strong language | register | C1 | register-switching | cando.c1.listening, cando.c1.vocabulary | Recognising insults and taboo words and their weight, including the abusive political comments common online; recognition only
literary-and-journalistic-register | Literary and journalistic style | register | C1 | headline-news-style-ti | cando.c1.reading, cando.c1.writing | The style of editorials, commentaries and novels
urban-youth-slang-ti | Urban youth slang | register | C1 | register-switching | cando.c1.listening, cando.c1.vocabulary | The slang of young speakers in Asmara, Mekelle and the diaspora in comedy, songs and social media; recognition only
```

### C2 (16 concepts)

```concepts
geez-and-archaic-forms-recognition-ti | Ge'ez and older forms | grammar | C2 | geez-loan-layer-ti, literary-gerund-style | cando.c2.reading, cando.c2.grammar | Ge'ez phrases in church services and hymns, and older literary forms; recognition only
connotation-and-nuance | Connotation | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Fine shades of meaning and connotation
rare-and-literary-lexicon | Literary vocabulary | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Words of literature, poetry and older texts
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using stress, melody and timing to make fine distinctions
regional-accents | Regional accents | pronunciation | C2 | fast-speech-ti | cando.c2.listening, cando.c2.phonology | Recognising regional speech in Eritrea and Tigray and Tigrinya spoken as a second language; recognition only
allusion-and-wordplay | Allusion | phrasing | C2 | qene-and-double-meaning | cando.c2.reading, cando.c2.listening | Allusions to scripture, history, songs and films
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding a group towards agreement
explaining-how-a-text-works | How a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.writing | Precise qualification and degree
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of letters, reports, speeches, eulogies and wedding speeches
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming conflict and handling hostile comments
self-repair-and-restructuring | Self-repair | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring mid-sentence without others noticing
social-meaning-of-variation | What variation signals | register | C2 | register-switching, eritrean-and-tigray-forms | cando.c2.interaction, cando.c2.listening | What accent, variety, mixing and slang say about a speaker, and why choosing forms can be read politically
institutional-and-diplomatic-register | Institutional register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.speaking | Parliament, diplomacy and official ceremony
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Eritreans and Tigrayans, faiths and generations, and between the homeland and the diaspora
regional-varieties-recognition-ti | Regional varieties | register | C2 | regional-accents | cando.c2.listening, cando.c2.vocabulary | Regional words and forms of Eritrean and Tigray districts, met in songs and regional media; recognition only
```
