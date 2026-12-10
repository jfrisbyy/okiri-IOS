# Arabic (ar): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what a learner of Arabic needs:
the Arabic script read right to left, two varieties (Egyptian for speech, Modern Standard
Arabic for print), roots and patterns, gender and agreement, and the registers between them.
It is not a translation of the French map. Claude drafted it from reference grammars and
general knowledge. No native speaker or Arabic teacher has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) and against what
Arabic itself needs; teaching notes for every concept are in `docs/curriculum/notes/ar.md`.
AI only: no native speaker reviewed this revision. Nothing was renamed, deleted or re-levelled.
- **Added (22):** A1 `nisba-adjectives`, `quantifiers-egy`, `long-ee-oo-and-diphthongs`; A2
  `collective-and-unit-nouns`, `reflexive-and-reciprocal`, `lissa-duration-frequency-egy`,
  `negative-indefinites-egy`, `msa-questions-reading`, `prohibitions-and-lets-egy`,
  `similarity-and-equality`, `msa-suffix-pronouns`, `big-numbers-ordinals-fractions`,
  `occasion-formulas-egy`, `names-titles-and-kunya`, `taboo-and-sensitive-topics`; B1
  `phase-verbs-egy`, `indefinite-relative-clauses`, `topic-comment-and-clefts`,
  `msa-verb-conjugation`, `msa-spelling-rules`, `code-switching-with-english`; B2
  `msa-adverbial-accusatives`.
- **Prerequisites added:** `msa-verb-conjugation` to `formal-register` and to
  `msa-moods-in-writing` (formal writing needs the full MSA paradigm).
- **Re-described:** in the level tables' "Example forms" column, fourteen entries that were
  short clauses are now labels (morphemes, function words and frames), to keep the map free of
  target-language sentences (`can-do.md` §3).
- **Counts:** 211 → 233 concepts; summary tables, level bullets and implementation-list
  headings updated; `validate.py` OK.

**Revision 2 (9 Dec 2026, session 8 resolver).** Applied the accepted findings of two
independent AI reviews (`docs/curriculum/reviews/ar.md`). AI only. No id renamed or deleted.
- **Added (1):** A1 `script-dagger-alif-and-wasla` (dagger alif and hamzat al-wasl), now a
  prerequisite of `script-reading-fluency`.
- **Re-levelled (1):** `bare-imperfect-uses` B1 → A1 (prerequisite now `present-tense-egy`); it is
  now a prerequisite of `wanting-and-can-egy`, `modals-extended-egy`,
  `prohibitions-and-lets-egy` and `time-clauses-lamma`.
- **Re-filed (1):** `msa-spelling-rules` pronunciation → grammar (counts for level-up), now a
  prerequisite of `msa-moods-in-writing` and `professional-writing-register`.
- **Prerequisites changed:** `quantifiers-egy` now `definite-article-il`, `numbers-0-to-100`;
  `fiih-there-is` now `nominal-sentences-egy` (mafiish as a chunk); `reported-speech-egy` adds
  `past-tense-egy`, `possessive-suffixes-egy`. Three prerequisites were removed (on
  `bare-imperfect-uses`, `quantifiers-egy`, `fiih-there-is`) because they gated early chunks
  behind later concepts.
- **Re-described:** sun letters (all 14, plus Cairo ج), Cairo ث ذ ظ values, vowel length and
  stress, the A2 MSA pausal criterion, both MSA passives, MSA suffixes (-nii), irregular
  imperatives, the MSA feminine elative, time-unit duals at A1, ellipsis in
  `topic-comment-and-clefts`, productive routes for five A2 MSA reading concepts, and eleven
  more example-form cells relabelled.
- **Implementation list** reordered within each level so that no concept comes before a
  prerequisite at its own level; ids unchanged.
- **Counts:** 233 → 234 (A1 78, A2 51, B1 38, B2 29, C1 22, C2 16); `validate.py` OK.

**Migration to the shared standard (9 Dec 2026, session 8).** The three ar files were migrated
from the interim format (`docs/curriculum/notes/README.md`) to `docs/languages/STANDARD.md`: the
old completeness table is now the `## Completeness checklist` coverage block below; teaching
notes are `docs/curriculum/notes/ar.md`, pronunciation notes `docs/curriculum/phonology/ar.md`,
the frequency plan `docs/curriculum/frequency/ar.md`, reviews `docs/curriculum/reviews/ar.md`.
AI only. No id renamed, deleted or re-levelled.
- **Added (4),** because four universal domains of STANDARD §3.3 had no concept: A2 grammar
  `manner-adverbs-egy` (`g-adverbs`), B1 grammar `past-perfect-kaan-egy` (`g-anteriority-past`),
  B1 vocabulary `confusable-verbs-egy` (`v-confusable-verbs`), B2 grammar
  `future-perfect-yikuun` (`g-future-anteriority`). All forms [I]; levels *(judgement)*. Neither
  reviewer saw them (review file, "Post-review changes (migration)").
- **Counts:** 234 → 238 (A1 78, A2 52, B1 40, B2 30, C1 22, C2 16; 198 counted for level-up);
  `validate.py` OK.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label. Arabic is in the last non-Latin group
(`redesign-pass3-notes.md`, "Non-Latin languages added": Korean and Russian, then Hindi and
Greek, then Japanese and Chinese, then Arabic). The dual track below is the default chosen
under the owner's delegated discretion and recorded there: **Egyptian Arabic for listening and
speaking, Modern Standard Arabic for reading and news.** The speech stack and engine work are in
`docs/languages/ar.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Arabic example form in this file is [I]**. They were checked by two independent AI
  reviewers (`docs/curriculum/reviews/ar.md`) and stay an open item until each is attested in a
  cited source; no native-speaker review is assumed or promised. Forms are kept to labels:
  letters, single words and paradigm cells, endings, fixed formulas and frames by label; no
  cell holds a clause with its own arguments, and there are no invented example dialogues.

---

## Dialect, orthography and the dual track

**What is taught: two varieties of one language, each for what natives use it for.**

| | **Egyptian Arabic** (مصري, il-3ammiyya il-masriyya) | **Modern Standard Arabic** (الفصحى, MSA) |
|---|---|---|
| Used by natives for | Almost all speech in Egypt: home, street, work, films, series, songs, comedy, most YouTube, and much informal writing (chat, social media, ads) [I] | News, signs, forms, books, schoolwork, formal letters, speeches and religious life; read across the whole Arab world [I] |
| Okiri skills | **Listening and speaking** (Kiri, calls, scenes, the speaking card), informal writing | **Reading** (signs, menus, news, articles) and formal writing; listening to news |
| Variety | Cairo speech (Cairene), the variety of Egyptian film and TV [I] | Contemporary MSA as written in the press, read aloud in pausal form [I] |
| Pronunciation | ق as a glottal stop in everyday words, ج as g, ث ذ ظ as t/s, d/z, z (`qaf-jim-and-interdentals`) | q, j (Egyptian g accepted), th, dh (`msa-standard-sounds`) |
| Spelling | No official standard; the common conventions of Egyptian writers and subtitles (ده, دي, مش, عايز, إيه), with variants accepted (`script-egyptian-spelling`) | Standard spelling; hamza and ta marbuta conventions; harakat optional |
| Track tag | `Egyptian` (ids ending `-egy`) | `MSA` (ids starting `msa-`) |

**Why Egyptian for speech** *(owner default under delegated discretion, to verify)*: Egypt
is the most populous Arab country and its films, series and songs have circulated across the
Arab world for decades, so Egyptian is the spoken variety most widely understood by other
Arabs [I]. It also has the largest body of spoken media for the feed. **Why MSA for reading:**
it is what is printed everywhere, it is the language of news, and it carries over to every
Arab country [I].

**How the two tracks relate** (the design of this map) *(judgement)*:
1. **One script, one sound-to-letter system,** taught once in the script track. The Cairo
   readings of ق ج ث ذ ظ are a single concept (`qaf-jim-and-interdentals`), and the bridge
   concept `script-egyptian-spelling` explains how Egyptian is written with MSA letters.
2. **A shared core** (tagged `Both`, about a third of the map): gender, the article, adjective
   agreement, idafa, plurals and the dual, roots and patterns, the derived verb forms, verbal
   nouns, comparatives and most vocabulary. These are taught once and proved in either track.
3. **Speech leads, print follows.** A1 speaking is Egyptian; A1 reading is the script plus the
   MSA words of public print (`signs-and-print-vocab-msa`). MSA grammar starts at A2 for
   reading (`msa-sentence-types-reading`, `msa-pronouns-demonstratives`,
   `msa-tense-markers-reading`), becomes short formal writing at B1 (`formal-register`),
   productive formal writing at B2, and formal speech with case endings at C1
   (`formal-irab-production`).
4. **Pairs, not translations.** Where the tracks use different everyday words, they are learnt
   as pairs (`egy-msa-word-pairs`: dilwa2ti/al-aan, 3aayiz/uriidu), and every MSA card shows
   the Egyptian equivalent on tap. Natives move along a continuum between the two (Badawi's
   levels), which the map teaches as register from B1 (`writing-ammiya-or-fusha`) to C1
   (`educated-spoken-arabic`, `register-switching`).
5. **No variety is presented as wrong or lesser.** Egyptian is not "broken MSA" and MSA is not
   "the real Arabic"; each is the right Arabic for its job *(judgement)*.

**Accepted for recognition, not taught for production:**
- **Other Egyptian speech** (Upper Egyptian / Sa'idi, Alexandrian) from B2
  (`egyptian-regional-sounds`).
- **Other Arabic dialects:** Levantine and Gulf from C1 (`other-dialects-recognition`),
  Maghrebi from C2 (`regional-accents`), with mediation across dialects at C2
  (`pan-arab-dialect-mediation`).
- **Classical Arabic and the language of religious texts** (`quranic-echoes-recognition`, C1;
  `classical-arabic-recognition`, C2), approached with respect and never as drill material
  for jokes or games *(judgement)*.
- **Case endings** in print and news from B1 (`msa-case-endings-recognition`); produced only in
  formal speech at C1, which is also how most educated natives use them [I].

**Orthography.**
- **Script:** Arabic, right to left, in Naskh-style type for reading and captions.
- **MSA:** standard spelling. Hamza is written in Okiri's text; answers that drop it (ا for
  أ or إ) are accepted with a note, because everyday print and typing drop it often [I]. ة and ه, ى and ي at word end are accepted as variants in answers (common in
  Egyptian typing) [I].
- **Egyptian:** written in Arabic script with the conventions of Egyptian subtitles, novels and
  social media [I]. Variant spellings are accepted (`script-egyptian-spelling`); Arabizi is
  accepted in chat-style tasks (`arabizi-chat`).
- **Harakat (short-vowel marks):** a reading aid that fades with mastery (§ Script track).
- **Digits:** Arabic-Indic digits (٠١٢٣) are taught for reading because Egypt uses them on
  prices, plates and forms; Western digits are accepted everywhere (`script-eastern-digits`).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (the six launch native languages).
Arabic is not one of them, so the interface is never in Arabic for these learners; all Arabic
on screen is target-language content inside a left-to-right interface (or a right-to-left one
for a future Arabic-speaking learner of another language), which is why the right-to-left work
in `docs/languages/ar.md` §E.5 is about content blocks, not the whole layout.

**Heritage learners are a core audience** (Arab diaspora families in the US, UK, France,
Canada and elsewhere; the US has 1.31M home speakers of Arabic [V-doc:
`language-opportunity-research.md`, US Census table]). Many understand a dialect (often not
Egyptian), speak some, and read little MSA. They place in through a level check, take the
script track separately, and keep their own dialect: Kiri accepts other dialects in
conversation without marking them wrong (judgement call 7).

**Reference descriptions.** No CEFR reference description for Arabic was found [I]. The
ordering rests on:
- **Abdel-Massih et al.:** Abdel-Massih, E. T., Abdel-Malek, Z. N. & Badawi, E.-S. M., *A
  Reference Grammar of Egyptian Arabic* (Georgetown University Press) [I].
- **Woidich 2006:** Woidich, M., *Das Kairenisch-Arabische: eine Grammatik* (Harrassowitz) [I].
- **Hinds & Badawi 1986:** Hinds, M. & Badawi, E.-S., *A Dictionary of Egyptian Arabic*
  (Librairie du Liban) [I].
- **Ryding 2005:** Ryding, K. C., *A Reference Grammar of Modern Standard Arabic* (Cambridge
  University Press) [I].
- **Badawi, Carter & Gully 2004:** *Modern Written Arabic: A Comprehensive Grammar* (Routledge)
  [I].
- **Watson 2002:** Watson, J. C. E., *The Phonology and Morphology of Arabic* (Oxford University
  Press), with Cairene data [I].
- **Badawi 1973:** Badawi, E.-S. M., *Mustawayat al-'arabiyya al-mu'asira fi Misr* (levels of
  contemporary Arabic in Egypt), the continuum model behind the register concepts [I].
- **Ferguson 1959:** Ferguson, C. A., "Diglossia", *Word* 15 [I].
- **Al-Kitaab:** Brustad, K., Al-Batal, M. & Al-Tonsi, A., *Al-Kitaab fii Ta'allum al-'Arabiyya*
  (Georgetown University Press), whose third edition integrates Egyptian or Levantine with MSA
  from the first lesson: the closest published model of this dual track [I].
- **ACTFL Arabic proficiency guidelines,** for the A1–B1 order [I].
- **Lisaan Masry** (Egyptian–English dictionary, https://www.lisaanmasry.org, answered HTTP 200
  today) as a spelling and gloss cross-check [V, existence only].
- **Wright's grammar** (Wright, W., *A Grammar of the Arabic Language*) for classical structures
  at C2 [I].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`); the script track's gate is
separate (see the A1 section).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 23 | 25 | 16 | 9 | 2 | 1 | 76 |
| Vocabulary | 17 | 11 | 7 | 6 | 4 | 2 | 47 |
| Pronunciation | 29 | 4 | 2 | 2 | 1 | 2 | 40 |
| Phrasing | 6 | 7 | 11 | 10 | 9 | 7 | 50 |
| Register | 3 | 5 | 4 | 3 | 6 | 4 | 25 |
| **All concepts** | 78 | 52 | 40 | 30 | 22 | 16 | 238 |
| **Counted for level-up** (excluding pronunciation, D8) | 49 | 48 | 38 | 28 | 21 | 14 | 198 |

**By track** (the `Track` column in each level table):

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Script | 20 | 0 | 0 | 0 | 0 | 0 | 20 |
| Egyptian | 28 | 26 | 20 | 1 | 9 | 2 | 86 |
| MSA | 1 | 6 | 8 | 16 | 5 | 4 | 40 |
| Both | 29 | 20 | 12 | 13 | 8 | 10 | 92 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads Arabic script without transliteration; introduces self, shops, asks prices and gets around in Egyptian; reads signs and menus | Talks about the past, plans and routine in Egyptian; reads short MSA notices and headlines with help | Independent in Egyptian on familiar topics; reads easy news; writes short formal MSA | Follows TV news and films; writes formal MSA; follows talk shows that mix both | Moves between street Egyptian, educated speech and MSA; recognises Levantine and Gulf | Understands virtually everything in media; recognises classical and Maghrebi Arabic; mediates across dialects |
| **Receptive vocabulary target, cumulative lemmas (planning numbers)** | ~900 | ~2,000 | ~3,500 | ~5,500 | ~8,000+ | ~11,000+ |
| **Feed media the learner can follow** | Kids' songs and cartoons, learner channels, cooking with strong visuals, all with Arabic captions and the aid layer | Slow vlogs, street interviews (Easy Arabic), recipes, music with the two-line limit, MSA learner news | Explainers, talk shows, web series, easy MSA news | TV news (MSA), films and series, podcasts, most creators | Fast comedy, mahraganat and rap, talk-show debate, Levantine and Gulf clips | Anything: sermons and speeches, poetry, classical recitation recognised, Maghrebi media |

**Total:** 238 concepts (211 before the 9 December 2026 revision, 233 after the author pass,
234 after the resolver pass, 238 after the migration to the shared standard). A1 (78) is the largest
level because it carries the script track: 19 `script-` concepts and
`alphabet-and-spelling-aloud`. Without them A1 has 58 concepts, nine of which are sound
concepts (emphatics, ع and ح, Cairo ق and ج, Egyptian ee and oo, and others) that are taught
alongside the letters.

**Why the vocabulary targets are higher than Hindi's and close to French's.** A learner needs
two everyday vocabularies where the tracks differ (`egy-msa-word-pairs`), though roots and
patterns make the second much cheaper than the first (`roots-and-patterns`, `word-building`)
*(judgement)*. They are planning numbers, not research findings [I].

**Counting.** Arabic attaches the article, conjunctions, prepositions and pronouns to words
(wa-, bi-, li-, -ha, -hum), so a written "word" often holds three or four units. The frequency
lists rank **lemmas** after clitic segmentation, separately for Egyptian speech and for MSA
print, and link pairs across them (`docs/languages/ar.md` §2 and §E.1).

---

## Level by level
### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** a Cairo kiosk, a koshari shop, the metro and the microbus, a pharmacy,
a café (ahwa); prices in pounds, paid in cash or by phone wallet; addressing strangers with
hadritak, ya ustaaz and ya madaam.

**The script track** is the first part of A1: the `script-` concepts plus
`alphabet-and-spelling-aloud` and the sound concepts, described under § Script track. Speech
starts at the same time: the learner hears and says Egyptian phrases with the aid layer while
the letters are being learnt.

- Grammar (23): `nominal-sentences-egy`, `pronouns-egy`, `noun-gender`, `definite-article-il`, `adjective-agreement`, `possessive-suffixes-egy`, `idafa-construct`, `bitaa3-possession`, `demonstratives-egy`, `plurals-sound-and-broken`, `prepositions-with-suffixes`, `present-tense-egy`, `past-tense-egy`, `future-ha-egy`, `negation-mish-ma-sh`, `questions-egy`, `having-3and-ma3a`, `fiih-there-is`, `imperative-egy`, `bare-imperfect-uses`, `wanting-and-can-egy`, `nisba-adjectives`, `quantifiers-egy`.
- Vocabulary (17): `everyday-vocab`, `numbers-0-to-100`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`, `signs-and-print-vocab-msa`.
- Pronunciation (29): `script-arabic-basics`, `script-reading-direction`, `script-letters-set-1`, `script-letters-set-2`, `script-letters-set-3`, `script-dot-families`, `script-positional-forms`, `script-non-joining-letters`, `script-long-vowels`, `script-harakat`, `script-shadda-tanwin`, `script-hamza-seats`, `script-dagger-alif-and-wasla`, `script-special-shapes`, `script-egyptian-spelling`, `script-eastern-digits`, `script-handwriting-strokes`, `script-keyboard-input`, `script-reading-fluency`, `alphabet-and-spelling-aloud`, `emphatic-consonants`, `pharyngeals-ain-ha`, `khaa-and-ghayn`, `qaf-jim-and-interdentals`, `vowel-length`, `gemination`, `sun-and-moon-letters`, `question-intonation`, `long-ee-oo-and-diphthongs`.
- Phrasing (6): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`, `everyday-faith-formulas`.
- Register (3): `greetings-politeness`, `two-arabics-diglossia`, `polite-address-egy`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `nominal-sentences-egy` | Egyptian | grammar | Present-tense is and are are not said: subject plus adjective, noun or place | pronoun + adjective, no copula (أنا … ) [I] | — | Abdel-Massih et al. [I] |
| `pronouns-egy` | Egyptian | grammar | ana, inta, inti, huwwa, hiyya, ihna, intu, humma; you is different for a man, a woman and a group | إنتَ / إنتِ [I] | — | Abdel-Massih et al. [I] |
| `noun-gender` | Both | grammar | Most feminine nouns end in ta marbuta (-a); a few frequent ones are feminine without it | مدرّس / مدرّسة [I] | — | Ryding 2005 [I] |
| `definite-article-il` | Both | grammar | One article for every noun, written ال, said il- in Egyptian and al- in MSA reading | البيت [I] | `noun-gender` | Abdel-Massih et al. [I] |
| `adjective-agreement` | Both | grammar | The adjective follows the noun and agrees in gender, number and definiteness | noun + adjective: ال on both or neither, ـة on both or neither (labels) [I] | `definite-article-il` | Ryding 2005 [I] |
| `possessive-suffixes-egy` | Egyptian | grammar | Possession by suffix (-i, -ak, -ik, -u, -ha, -na, -ku, -hum), with ta marbuta said -it before a suffix | بيتي، عربيتك [I] | `pronouns-egy` | Abdel-Massih et al. [I] |
| `idafa-construct` | Both | grammar | Two nouns side by side for the X of Y, only the last taking the article; shared by both tracks and very frequent on signs | باب البيت، محطة مترو [I] | `definite-article-il`, `possessive-suffixes-egy` | Ryding 2005 [I] |
| `bitaa3-possession` | Egyptian | grammar | بتاع, بتاعة, بتوع after the noun for mine, yours and whose; very frequent in Cairo speech and absent from MSA | definite noun + بتاع / بتاعة / بتوع + suffix (labels) [I] | `idafa-construct` | Abdel-Massih et al. [I] |
| `demonstratives-egy` | Egyptian | grammar | ده, دي, دول after a noun that takes the article, or alone; MSA hadha comes at A2 for reading | definite noun + ده / دي / دول (labels) [I] | `adjective-agreement` | Abdel-Massih et al. [I] |
| `plurals-sound-and-broken` | Both | grammar | Sound plurals in -iin and -aat and broken (internal) plurals, learnt with each noun from the start | مهندسين، بيوت [I] | `noun-gender` | Ryding 2005 [I] |
| `prepositions-with-suffixes` | Egyptian | grammar | في, على, من, لـ, مع and عند with suffixes, and their Egyptian shapes | ليّا، معاك [I] | `possessive-suffixes-egy` | Abdel-Massih et al. [I] |
| `present-tense-egy` | Egyptian | grammar | The imperfect prefixes (a-, ti-, yi-, ni-) with bi- for what you do now or usually | بيكتب، باشرب [I] | `pronouns-egy` | Abdel-Massih et al. [I] |
| `past-tense-egy` | Egyptian | grammar | Perfect suffixes for completed actions (katab, katabt, katabit, katabna) | كتبت، روحنا [I] | `pronouns-egy` | Abdel-Massih et al. [I] |
| `future-ha-egy` | Egyptian | grammar | ha- (also heard as 7a-) plus the imperfect for plans and the future | هـ + imperfect (هاروح) [I] | `present-tense-egy` | Abdel-Massih et al. [I] |
| `negation-mish-ma-sh` | Egyptian | grammar | مش for nouns, adjectives, participles and the future; ما…ش around verbs and some prepositions | مش + participle or adjective; ما + verb + ش (labels) [I] | `present-tense-egy`, `past-tense-egy` | Abdel-Massih et al. [I]; Woidich 2006 [I] |
| `questions-egy` | Egyptian | grammar | إيه, مين, فين, إمتى, ليه, إزاي, كام, أنهي, usually left where the answer would go rather than moved to the front | فين، إيه left in place [I] | `nominal-sentences-egy` | Abdel-Massih et al. [I] |
| `having-3and-ma3a` | Egyptian | grammar | There is no verb have: عندي for owning, معايا for having on you, ليّا for relatives and what is owed | عندي، معايا، ليّا [I] | `prepositions-with-suffixes` | Abdel-Massih et al. [I] |
| `fiih-there-is` | Egyptian | grammar | فيه for there is and there are, مفيش for there is not (taught as a chunk first and explained later by `negation-mish-ma-sh`) | فيه، مفيش [I] | `nominal-sentences-egy` | Abdel-Massih et al. [I] |
| `imperative-egy` | Egyptian | grammar | Command forms for a man, a woman and a group, and the polite wrappers law samaht and min fadlak; and the frequent irregular imperatives ta3aala, haat, khud, kul and iddi | روح، روحي، روحوا [I] | `present-tense-egy` | Abdel-Massih et al. [I] |
| `bare-imperfect-uses` | Egyptian | grammar | The imperfect without bi- after 3aayiz, mumkin, laazim and the other modals, after 3ashaan (purpose) and 2abl ma, and in suggestions, contrasted with the bi- imperfect from the start (re-levelled from B1 to A1 on 9 December 2026) | عشان / ممكن / لازم + bare imperfect (labels) [I] | `present-tense-egy` | Abdel-Massih et al. [I] |
| `wanting-and-can-egy` | Egyptian | grammar | عايز, عايزة, عايزين with a noun or verb, ممكن for can and may I, لازم for must | عايز + noun or bare imperfect; ممكن + bare imperfect (labels) [I] | `present-tense-egy`, `bare-imperfect-uses` | Abdel-Massih et al. [I] |
| `everyday-vocab` | Both | vocabulary | Core high-frequency words for people, objects and daily life, in their Egyptian forms, with the MSA word shown where it differs | — | — | CEFR (shared id); frequency list (docs/languages/ar.md §2) |
| `numbers-0-to-100` | Egyptian | vocabulary | Egyptian number forms (wa7id, itneen, talaata …, the -taashar teens, the tens), with Arabic-Indic digits; MSA number words recognised in print; the duals of time units (yomeen, sa3teen) are met as chunks, and the dual itself is taught at A2 (`dual-forms`) | تلاتة، حداشر، عشرين [I] | — | Abdel-Massih et al. [I] |
| `numbers-time` | Egyptian | vocabulary | Prices in pounds and piastres, telling the time with is-saa3a, wi-nuss and wi-rub3 and illa, and dates | الساعة، ونص، وربع، إلا [I] | `numbers-0-to-100` | Abdel-Massih et al. [I] |
| `family-vocab` | Both | vocabulary | Family words, including the separate words for uncles and aunts on the mother's and the father's side | عمّ، خال [I] | — | CEFR (shared id) |
| `food-drink-vocab` | Egyptian | vocabulary | Everyday Egyptian food and drink (ful, koshari, 3eesh for bread, shaay, ahwa) and the MSA menu words | عيش، فول، شاي [I] | — | CEFR (shared id) |
| `home-vocab` | Both | vocabulary | Rooms, furniture and everyday objects in a flat | أوضة، شقة [I] | — | CEFR (shared id) |
| `colors-vocab` | Both | vocabulary | Colour words and their masculine, feminine and plural forms | أحمر، حمرا [I] | `adjective-agreement` | CEFR (shared id) |
| `body-vocab` | Both | vocabulary | Body parts and saying where it hurts | راس، بطن [I] | — | CEFR (shared id) |
| `clothing-vocab` | Egyptian | vocabulary | Everyday clothes, with the loans Egyptians use | قميص، بنطلون [I] | — | CEFR (shared id) |
| `weather-vocab` | Both | vocabulary | Heat, cold, sun, wind and the rare rain | حر، برد [I] | — | CEFR (shared id) |
| `places-town-vocab` | Both | vocabulary | Street, metro, pharmacy, mosque, church, market, kiosk and other public places | صيدلية، محطة [I] | — | CEFR (shared id) |
| `directions-vocab` | Egyptian | vocabulary | Right, left, straight on, near and far, and landmarks as Cairenes give directions | يمين، شمال، على طول [I] | `places-town-vocab`, `prepositions-with-suffixes` | CEFR (shared id) |
| `jobs-vocab` | Both | vocabulary | Common jobs and their feminine forms | مهندس، دكتورة [I] | — | CEFR (shared id) |
| `days-months-seasons` | Both | vocabulary | Days of the week, the month names used in Egypt (the European-derived names; the Levantine names and Hijri months recognised) and seasons | الحد، يناير [I] | `numbers-time` | CEFR (shared id) |
| `common-adjectives` | Both | vocabulary | Frequent describing words and their opposites | كويس، وحش [I] | `adjective-agreement` | CEFR (shared id); frequency list |
| `common-verbs` | Egyptian | vocabulary | The most frequent verbs, learnt by their past and present stems | راح/يروح، عمل/يعمل [I] | `present-tense-egy`, `past-tense-egy` | CEFR (shared id); frequency list |
| `signs-and-print-vocab-msa` | MSA | vocabulary | The MSA words of public print: entrance, exit, open, closed, no entry, pull, push, prices and menu headings; read, not spoken | دخول، خروج، مغلق [I] | `script-reading-fluency` | Street print (judgement) |
| `script-arabic-basics` | Script | pronunciation | Arabic is an abjad written right to left in joined letters: consonants and long vowels are letters, short vowels are optional marks, and there are no capital letters | كتب = k-t-b [I] | — | Ryding 2005 [I] |
| `script-reading-direction` | Script | pronunciation | Lines, pages and books run right to left; digits and Latin words inside Arabic text run left to right, so a mixed line is read in both directions | ٢٥ جنيه [I] | `script-arabic-basics` | Unicode bidirectional algorithm, UAX 9 [V UAX 9 Unicode Bidirectional Algorithm v18.0.0 rev 52 (Arabic-Indic digits are class AN, shown left to right), unicode.org/reports/tr9/, read 2026-12-09] |
| `script-letters-set-1` | Script | pronunciation | The ten most frequent letters first (ا ل م ن ي و ه ر ب ت), each met in a real word in the first lesson | ا ل م ن ي و ه ر ب ت [I] | `script-arabic-basics` | Letter frequency (judgement; recount on the corpus in docs/languages/ar.md §2) |
| `script-letters-set-2` | Script | pronunciation | ك س ع د ف ق ح ج, including the first two sounds English lacks (ع and ح) | ك س ع د ف ق ح ج [I] | `script-letters-set-1` | Letter frequency (judgement) |
| `script-letters-set-3` | Script | pronunciation | The less frequent letters ش ص خ ط ز ث ذ ض غ ظ and the hamza ء, with each emphatic taught against its plain partner | ش ص خ ط ز ث ذ ض غ ظ ء [I] | `script-letters-set-2` | Letter frequency (judgement) |
| `script-dot-families` | Script | pronunciation | One base shape carries different letters by the number and place of dots (ب ت ث ن ي, ج ح خ, د ذ, ر ز, س ش, ص ض, ط ظ, ع غ, ف ق); the main look-alike set for reading | ب ت ث ن ي [I] | `script-letters-set-1` | Confusability sets (judgement) |
| `script-positional-forms` | Script | pronunciation | Each letter has isolated, initial, medial and final shapes; a few change a lot (ه ع غ ك ي), most only gain or lose a tail | ع عـ ـعـ ـع [I] | `script-letters-set-1` | Unicode Arabic shaping [I] |
| `script-non-joining-letters` | Script | pronunciation | ا د ذ ر ز و (and ة and ء) never join the next letter, so words break into pieces; learners must tell gaps inside a word from spaces between words | دار، وزير [I] | `script-positional-forms` | Unicode Arabic shaping [I] |
| `script-long-vowels` | Script | pronunciation | ا و ي as the long vowels aa, uu, ii, the same و and ي as the consonants w and y, and alif maqsura ى at the end of words; long aa is usually written with ا, and the frequent exceptions are taught in `script-dagger-alif-and-wasla` | باب، نور، دين [I] | `script-letters-set-1` | Ryding 2005 [I] |
| `script-harakat` | Script | pronunciation | Fatha, kasra and damma for short a, i and u, and sukun for no vowel; shown as a reading aid during the script track and faded with mastery | كَتَب، كِتاب [I] | `script-long-vowels` | Ryding 2005 [I] |
| `script-shadda-tanwin` | Script | pronunciation | Shadda marks a doubled consonant, which changes meaning; tanwin marks -an, -in and -un, met in MSA and in fixed everyday words such as shukran and ahlan | شكرًا، مدرّس [I] | `script-harakat` | Ryding 2005 [I] |
| `script-hamza-seats` | Script | pronunciation | The glottal stop hamza written on alif, waw, ya or the line, and alif madda; read at A1, with the hamza often left off in everyday writing (accepted) | أ إ ؤ ئ ء آ [I] | `script-harakat` | Ryding 2005 [I] |
| `script-dagger-alif-and-wasla` | Script | pronunciation | The long aa that is not written with ا in a few very frequent words (dagger alif, a small superscript alif in vowelled text: هذا, هذه, ذلك, لكن, الله, هؤلاء as labels), and hamzat al-wasl (ٱ): the vowel of the article and the initial i- of ابن, اسم, اثنان, of Forms VII–X and their verbal nouns and of many imperatives drops after a preceding word, unlike hamzat al-qat' (أ إ), which is always said | هذا، لكن، الله (dagger alif); ال، ابن، اسم (wasla) [I] | `script-long-vowels`, `script-hamza-seats` | Ryding 2005 [I] |
| `script-special-shapes` | Script | pronunciation | ة (the feminine ending said -a, or -it before a following noun or suffix), ى at the end of a word, and the required ligature لا | مدرسة، على، لا [I] | `script-positional-forms` | Unicode Arabic shaping [I] |
| `script-egyptian-spelling` | Script | pronunciation | Egyptian is written with the same letters but read with Cairo sounds (ق often a glottal stop, ج as g, ث and ذ as t, s, d or z); colloquial spelling has no fixed standard, so common variants are shown and accepted | قلب said ʔalb, جميل said gamiil [I] | `script-letters-set-3`, `qaf-jim-and-interdentals` | Hinds & Badawi 1986 [I]; Woidich 2006 [I] |
| `script-eastern-digits` | Script | pronunciation | The digits ٠١٢٣٤٥٦٧٨٩, used in Egypt on prices, number plates, buses and forms alongside 0 to 9; numbers are read left to right | ٢٥ = 25 [I] | `script-reading-direction` | Unicode Arabic-Indic digits [V Unicode Arabic chart U+0600–06FF, unicode.org/charts/PDF/U0600.pdf (Unicode 18.0.0): ARABIC-INDIC DIGIT ZERO to NINE at U+0660–0669, read 2026-12-09] |
| `script-handwriting-strokes` | Script | pronunciation | Tracing each letter right to left, body first and dots and marks last, then joined forms in short words; practised by finger tracing | — | `script-positional-forms`, `script-dot-families` | School primers [I] |
| `script-keyboard-input` | Script | pronunciation | The iOS Arabic keyboard (the system joins letters automatically), harakat optional; Arabizi accepted in chat-style tasks | — | `script-positional-forms` | iOS Arabic keyboard [I] |
| `script-reading-fluency` | Script | pronunciation | Decoding signs, menus, prices and short captions without the transliteration layer; the checkpoint where transliteration switches off by default and harakat begin to thin | — | `script-non-joining-letters`, `script-dot-families`, `script-shadda-tanwin`, `script-special-shapes`, `script-dagger-alif-and-wasla` | Okiri script gate (judgement) |
| `alphabet-and-spelling-aloud` | Script | pronunciation | The letter names (alif, ba, ta …) and the usual alphabet order, spelling a name aloud, and writing foreign names in Arabic letters | — | `script-letters-set-3` | Ryding 2005 [I] |
| `emphatic-consonants` | Both | pronunciation | ص ض ط ظ are said with the tongue root pulled back, which darkens neighbouring vowels; practised in minimal pairs against س د ت and ز | صيف / سيف [I] | `script-letters-set-3` | Watson 2002 [I] |
| `pharyngeals-ain-ha` | Both | pronunciation | The voiced pharyngeal ع and the voiceless ح, contrasted with hamza and ه in very frequent words | عين، حلو [I] | `script-letters-set-2` | Watson 2002 [I] |
| `khaa-and-ghayn` | Both | pronunciation | The back fricatives خ (as in Scottish loch) and غ (a gargled r), against ك, ق and ر | خمسة، غالي [I] | `script-letters-set-3` | Watson 2002 [I] |
| `qaf-jim-and-interdentals` | Both | pronunciation | In Cairo speech ق is usually a glottal stop and ج is g; ث is t in everyday words and s in learned ones, ذ is d or z, and ظ is an emphatic d in everyday words and an emphatic z in learned ones (`learned-words-keep-qaf`); MSA reading keeps q, th and dh, with Egyptian g for ج accepted | قهوة said ʔahwa [I] | `script-letters-set-2` | Woidich 2006 [I]; Watson 2002 [I] |
| `vowel-length` | Both | pronunciation | Long and short vowels change meaning; in Egyptian a long vowel is kept only in a stressed syllable, so it shortens when a suffix moves the stress away and before two consonants, and the same word can sound shorter in a phrase | جمل / جمال [I] | `script-long-vowels` | Watson 2002 [I] |
| `gemination` | Both | pronunciation | Holding a doubled (shadda) consonant longer; doubling changes meaning and verb form | درس / درّس [I] | `script-shadda-tanwin` | Watson 2002 [I] |
| `sun-and-moon-letters` | Both | pronunciation | The l of the article merges into a following sun letter (ت ث د ذ ر ز س ش ص ض ط ظ ل ن, 14 letters) and is kept before the moon letters; in Cairo speech it also commonly merges into ج (said g) and optionally into ك and ق; written ال either way | الشمس said ish-shams [I] | `definite-article-il` | Ryding 2005 [I] |
| `question-intonation` | Both | pronunciation | Egyptian yes/no questions keep statement order and rise at the end; written MSA adds hal | — | `questions-egy` | Watson 2002 [I] |
| `introducing-yourself` | Egyptian | phrasing | Name, where you are from, what you do and the questions people ask early (family, work, where you live) | — | `nominal-sentences-egy`, `greetings-politeness` | CEFR (shared id) |
| `likes-and-dislikes` | Egyptian | phrasing | بحب, مش بحب, عاجبني and agreeing with kamaan | بحب، مش بحب، عاجبني [I] | `present-tense-egy` | CEFR (shared id) |
| `everyday-transactions` | Egyptian | phrasing | Buying at a kiosk, shop or market, asking the price, friendly bargaining, paying cash or by phone wallet | بكام، فكة [I] | `numbers-time`, `wanting-and-can-egy`, `questions-egy` | CEFR (shared id) |
| `simple-online-posts` | Egyptian | phrasing | A short post or comment about what you did or liked, in Arabic script or in Arabizi as many Egyptians type | — | `past-tense-egy`, `likes-and-dislikes` | CEFR (shared id) |
| `relaying-simple-information` | Both | phrasing | Passing on a price, time, platform, name or the gist of a sign to someone else | — | `numbers-time`, `signs-and-print-vocab-msa` | CEFR (shared id) |
| `everyday-faith-formulas` | Both | phrasing | The formulas every Egyptian uses whatever their faith: inshallah, alhamdulillah, mashallah, ya rabb, and their social meanings (hope, polite maybe, thanks, admiring without envy) | إن شاء الله، الحمد لله [I] | `greetings-politeness` | Badawi 1973 [I]; cultural notes (docs/languages/ar.md §6) |
| `greetings-politeness` | Both | register | Greetings and their set replies (ahlan, ahlan biik; sabaa7 il-kheer, sabaa7 in-nuur; as-salaamu 3aleekum), thanks and apologies | صباح الخير / صباح النور [I] | — | Abdel-Massih et al. [I] |
| `two-arabics-diglossia` | Both | register | Egyptians speak Egyptian Arabic and read and write MSA for news, signs and forms; the learner speaks Egyptian, reads MSA, and is told which one each card uses | — | — | Ferguson 1959 [I]; Badawi 1973 [I] |
| `polite-address-egy` | Egyptian | register | حضرتك for polite you, and the address terms ya ustaaz, ya madaam, ya 7agg, ya basha, ya ganaab; the learner uses hadritak with strangers and elders | حضرتك، يا أستاذ [I] | `pronouns-egy`, `greetings-politeness` | Abdel-Massih et al. [I] |
| `nisba-adjectives` | Both | grammar | The relational ending -i / -iyya (plural -iyyiin, MSA -iyyuun) that makes nationality, origin and many everyday adjectives from nouns and place names; needed for saying where you are from | ـي / ـية (masri / masriyya) [I] | `noun-gender`, `adjective-agreement` | Ryding 2005 [I] |
| `quantifiers-egy` | Egyptian | grammar | kull (every, all of), ba3d (some of), shwayya (a little), kitiir (a lot), kaam (how many) and khaalis/abadan as intensifiers, with the article and number rules each one takes | كل، بعض، شوية، كتير [I] | `definite-article-il`, `numbers-0-to-100` | Abdel-Massih et al. [I] |
| `long-ee-oo-and-diphthongs` | Both | pronunciation | The same written ي and و after fatha are read as long ee and oo in Egyptian speech and as the diphthongs ay and aw in MSA reading; both are accepted in their track | ـيـ / ـو (beet / bayt) [I] | `script-long-vowels` | Watson 2002 [I] |

**Placement.**
- **Script track first, then the rest of A1 interleaved,** as for Korean and Hindi. Arabic has
  more letters to learn than Hangul and four shapes per letter, but a regular sound-to-letter
  map once harakat are shown [I], so the gate comes after about three to four weeks of
  practice rather than days *(judgement)*.
- **The script gate** *(judgement)*: script concepts are pronunciation (outside level-up, D8),
  and A1 cannot complete until `script-reading-fluency` is proved.
- **Speaking is Egyptian from day one;** the only MSA at A1 is reading public print
  (`signs-and-print-vocab-msa`) and the explicit diglossia concept (`two-arabics-diglossia`),
  so learners know from the start why two forms exist *(judgement)*.
- **The bare imperfect at A1** (`bare-imperfect-uses`, re-levelled from B1 on 9 December
  2026): A1 frames with 3aayiz, mumkin and laazim already need it, and the bi-/bare contrast is
  core from the first lessons in Cairene grammars [I].
- **bitaa3 at A1** (`bitaa3-possession`): it is one of the most frequent words of Cairo speech
  and has no MSA counterpart to wait for [I].
- **Faith formulas at A1** (`everyday-faith-formulas`): inshallah and alhamdulillah are in
  almost every conversation, used by Muslims and Christians alike [I]; they are taught as social
  formulas, with their meaning explained respectfully.

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. Setting adaptation: a family visit, ride apps,
a doctor's visit, plans for the weekend, a football match on TV in a café.

- Grammar (25): `active-participles-egy`, `kaan-and-past-habits`, `object-suffixes-egy`, `indirect-object-li`, `comparatives-and-elatives`, `relative-illi`, `roots-and-patterns`, `weak-verbs-egy`, `modals-extended-egy`, `time-clauses-lamma`, `real-conditionals-egy`, `dual-forms`, `number-noun-agreement`, `msa-sentence-types-reading`, `msa-pronouns-demonstratives`, `msa-tense-markers-reading`, `collective-and-unit-nouns`, `reflexive-and-reciprocal`, `lissa-duration-frequency-egy`, `negative-indefinites-egy`, `msa-questions-reading`, `prohibitions-and-lets-egy`, `similarity-and-equality`, `msa-suffix-pronouns`, `manner-adverbs-egy`.
- Vocabulary (11): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `egy-msa-word-pairs`, `loanwords-in-egyptian`, `big-numbers-ordinals-fractions`.
- Pronunciation (4): `word-stress-egy`, `connected-speech-egy`, `msa-reading-aloud-pausal`, `learned-words-keep-qaf`.
- Phrasing (7): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `hospitality-insistence`, `occasion-formulas-egy`.
- Register (5): `polite-requests`, `informal-messages`, `arabizi-chat`, `names-titles-and-kunya`, `taboo-and-sensitive-topics`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `active-participles-egy` | Egyptian | grammar | Participles such as raayi7, 3aarif, saakin and 3ayiz used as present states and recent results, agreeing in gender and number | رايح، عارفة، ساكنين [I] | `present-tense-egy` | Abdel-Massih et al. [I]; Woidich 2006 [I] |
| `kaan-and-past-habits` | Egyptian | grammar | كان with a noun, adjective or bi- verb for was, used to and was doing; 3ammaal for something going on and on | كان + بـ-imperfect; عمّال [I] | `past-tense-egy`, `present-tense-egy` | Abdel-Massih et al. [I] |
| `object-suffixes-egy` | Egyptian | grammar | Object suffixes on verbs and the stress shift and -sh they cause in the negative | verb + ـه (-u); ما + verb + ـهو + ش (labels) [I] | `possessive-suffixes-egy`, `negation-mish-ma-sh` | Abdel-Massih et al. [I] |
| `indirect-object-li` | Egyptian | grammar | The indirect-object suffixes -li, -lak, -lu attached to the verb, and two objects on one verb | verb + ـلي / ـلك / ـله; verb + object suffix + ـلي (labels) [I] | `object-suffixes-egy` | Abdel-Massih et al. [I] |
| `comparatives-and-elatives` | Both | grammar | The af3al pattern for bigger, better and the most, with min for than; shared by both tracks; the MSA feminine elative fu3laa (kubraa, uulaa) is recognised in print at A2 and produced in formal writing at B2 | أكبر من، أحسن حاجة [I] | `adjective-agreement` | Ryding 2005 [I] |
| `relative-illi` | Egyptian | grammar | اللي for who, which and that, with a pronoun left in the clause; MSA alladhi and allati are recognised at B1 | definite noun + اللي + verb + resumptive suffix (labels) [I] | `demonstratives-egy` | Abdel-Massih et al. [I] |
| `roots-and-patterns` | Both | grammar | Most words are built from a three-consonant root on a pattern (k-t-b: katab, kitaab, maktab, kaatib); recognising the root unlocks families of words in both tracks | كتب، كتاب، مكتب، كاتب [I] | `plurals-sound-and-broken`, `past-tense-egy` | Ryding 2005 [I] |
| `weak-verbs-egy` | Egyptian | grammar | Very frequent verbs whose root has w, y or a doubled letter (shaaf, mishi, 7abb) and their stem changes | شاف/يشوف، مشي/يمشي، حب/يحب [I] | `past-tense-egy`, `present-tense-egy` | Abdel-Massih et al. [I] |
| `modals-extended-egy` | Egyptian | grammar | il-mafruud for should, yimkin for maybe, ya reet for I wish, and the modal phrases with the bare imperfect | المفروض، يمكن، يا ريت [I] | `wanting-and-can-egy`, `bare-imperfect-uses` | Abdel-Massih et al. [I] |
| `time-clauses-lamma` | Egyptian | grammar | لما, قبل ما and بعد ما with the right verb form | لما + perfect; قبل ما + bare imperfect; بعد ما + perfect (labels) [I] | `past-tense-egy`, `bare-imperfect-uses` | Abdel-Massih et al. [I] |
| `real-conditionals-egy` | Egyptian | grammar | Real conditions with law or iza and the past tense in the if-clause | لو + perfect [I] | `past-tense-egy` | Abdel-Massih et al. [I] |
| `dual-forms` | Both | grammar | -een in Egyptian (-aan and -ayn in MSA) for two of a noun, used instead of the number two | يومين، كتابين [I] | `plurals-sound-and-broken` | Ryding 2005 [I] |
| `number-noun-agreement` | Egyptian | grammar | Three to ten take a plural noun (talat kutub), eleven and up take a singular (7idaashar kitaab); the full MSA rules are recognised later | تلات كتب، عشرين جنيه [I] | `dual-forms`, `numbers-0-to-100` | Abdel-Massih et al. [I] |
| `msa-sentence-types-reading` | MSA | grammar | MSA sentences in print: verb-first news sentences, nominal sentences and laysa; read at A2 with verb-first order rebuilt from tiles, and written in short formal notes from B1 | verb-first order: verb + subject (labels) [I] | `nominal-sentences-egy`, `script-reading-fluency` | Ryding 2005 [I] |
| `msa-pronouns-demonstratives` | MSA | grammar | huwa, hiya, nahnu, antum, hum and hadha, hadhihi, dhalika, tilka, placed before the noun as in print; recognised in print, then chosen and typed for a given noun | هذا، هذه، نحن [I] | `pronouns-egy`, `demonstratives-egy` | Ryding 2005 [I] |
| `msa-tense-markers-reading` | MSA | grammar | The markers that tell time and negation in print: sa- and sawfa (will), lam (did not), lan (will not), qad (has, may), ma and la; recognised in print, then chosen for a given time and polarity | سوف، لم، لن، قد [I] | `future-ha-egy`, `negation-mish-ma-sh`, `msa-sentence-types-reading` | Ryding 2005 [I] |
| `shopping-money-vocab` | Both | vocabulary | Prices, change, sizes, returns, phone wallets and receipts | — | — | CEFR (shared id) |
| `travel-transport-vocab` | Both | vocabulary | Metro, microbus, taxi and ride apps, trains, tickets and stations | — | — | CEFR (shared id) |
| `health-vocab` | Both | vocabulary | Symptoms, the pharmacy and the doctor | — | — | CEFR (shared id) |
| `daily-routine-vocab` | Both | vocabulary | Getting up, meals, work, prayer times as part of the day, evenings out and sleep | — | — | CEFR (shared id) |
| `leisure-sports-vocab` | Both | vocabulary | Football first (league and national team), films, music, outings and cafés | — | — | CEFR (shared id) |
| `describing-people` | Both | vocabulary | Appearance and character | — | — | CEFR (shared id) |
| `feelings-vocab` | Both | vocabulary | Emotions and states, many as participles and adjectives | — | — | CEFR (shared id) |
| `nature-and-animals-vocab` | Both | vocabulary | The Nile, the sea, the desert, the seasons and common animals | — | — | CEFR (shared id) |
| `egy-msa-word-pairs` | Both | vocabulary | The everyday words that differ between the tracks (3aayiz/uriidu, dilwa2ti/al-aan, izzay/kayfa, kwayyis/jayyid, feen/ayna), learnt as pairs so reading and speaking reinforce each other | دلوقتي / الآن [I] | `everyday-vocab`, `two-arabics-diglossia` | Al-Kitaab integrated approach [I]; Badawi 1973 [I] |
| `loanwords-in-egyptian` | Egyptian | vocabulary | Everyday words from English, French, Italian and Turkish (and their Egyptian sounds and plurals), and English terms in tech and office talk | تليفون، أسانسير [I] | `everyday-vocab` | Hinds & Badawi 1986 [I] |
| `word-stress-egy` | Egyptian | pronunciation | Cairene stress falls on a heavy final syllable (CVVC, CVCC), otherwise on a heavy penult, otherwise on the penult or antepenult by the Cairene counting rule, and moves when suffixes are added; it differs from MSA and Levantine stress in some word shapes | مدرسة: Cairene madrása vs MSA/Levantine mádrasa [I] | `vowel-length` | Watson 2002 [I] |
| `connected-speech-egy` | Egyptian | pronunciation | Dropped short vowels, the article and prepositions running into the next word, and helping vowels between consonant clusters | — | `word-stress-egy`, `sun-and-moon-letters` | Watson 2002 [I] |
| `msa-reading-aloud-pausal` | MSA | pronunciation | Reading print aloud without case endings at a pause (the everyday way), with the wasla vowel elided across words; MSA q, th and dh are modelled, and Egyptian values are accepted until `msa-standard-sounds` (B1) | — | `script-reading-fluency`, `msa-sentence-types-reading` | Ryding 2005 [I] |
| `learned-words-keep-qaf` | Egyptian | pronunciation | Egyptians say q (and often th as s, dh as z) in words from MSA, religion and the news, while keeping the glottal stop in everyday words; both habits are taught | قانون said qanuun [I] | `qaf-jim-and-interdentals` | Woidich 2006 [I] |
| `everyday-connectors` | Both | phrasing | wi, bass, 3ashaan, ba3deen, 3ala fikra and their MSA reading equivalents wa, lakin, li-anna, thumma | — | `time-clauses-lamma` | CEFR (shared id) |
| `invitations-and-arrangements` | Egyptian | phrasing | Inviting, suggesting a time, accepting, and saying no politely, often with inshallah | — | `modals-extended-egy`, `future-ha-egy` | CEFR (shared id) |
| `online-transactions` | Egyptian | phrasing | Delivery and ride apps, phone-wallet payments and app messages, many in Egyptian Arabic with English words | — | `shopping-money-vocab` | CEFR (shared id) |
| `relaying-the-main-point` | Both | phrasing | Passing on the main point of a short message, announcement or MSA notice in Egyptian | — | `everyday-connectors` | CEFR (shared id) |
| `group-task-language` | Egyptian | phrasing | Asking what others think, suggesting and agreeing in a small group | — | `modals-extended-egy` | CEFR (shared id) |
| `hospitality-insistence` | Egyptian | phrasing | itfaddal, the offer-refuse-insist exchange, and how to accept or decline food and help gracefully | اتفضل، لا والله [I] | `imperative-egy`, `polite-address-egy` | Cultural notes (docs/languages/ar.md §6) |
| `polite-requests` | Egyptian | register | law samaht, min fadlak, mumkin with hadritak, and softening with ma3lesh and baraaha | لو سمحت، ممكن حضرتك … [I] | `imperative-egy`, `wanting-and-can-egy` | CEFR (shared id) |
| `informal-messages` | Egyptian | register | Messages as Egyptians really write them: colloquial in Arabic script, with free spellings, English words and emoji | — | `simple-online-posts` | CEFR (shared id) |
| `arabizi-chat` | Egyptian | register | Arabic in Latin letters with digits for missing sounds (2 hamza, 3 ain, 5 kha, 7 ha), read and accepted in chat-style tasks; converted to Arabic script for feedback | Arabizi digits: 2 = ء، 3 = ع، 7 = ح، 5 = خ (labels) [I] | `informal-messages`, `script-egyptian-spelling` | Real chat usage (judgement) |
| `collective-and-unit-nouns` | Both | grammar | Collectives for produce, animals and materials (the kind in general) and the unit noun in -a for one of them, with its own plural for counting; frequent in food shopping | collective / collective + ة [I] | `plurals-sound-and-broken`, `noun-gender` | Ryding 2005 [I] |
| `reflexive-and-reciprocal` | Both | grammar | nafs- with a suffix for myself, yourself and the same, and ba3d (Egyptian ba3d, MSA ba3duhum ba3dan) for each other; the reflexive and reciprocal verb forms come at B1 | نفس، بعض [I] | `possessive-suffixes-egy`, `object-suffixes-egy` | Abdel-Massih et al. [I] |
| `lissa-duration-frequency-egy` | Egyptian | grammar | lissa (still, not yet, just now), khalaas (already, done), ba2aa-li and min for duration, and the frequency words kull, marra, daayman, saa3aat and abadan | لسه، خلاص، بقالي، من [I] | `active-participles-egy`, `negation-mish-ma-sh`, `numbers-time` | Abdel-Massih et al. [I] |
| `negative-indefinites-egy` | Egyptian | grammar | Negative indefinites built from the negation plus 7add, 7aaga, wala, abadan and khaalis, and wala for not even and neither nor | ولا، حد، حاجة، أبدًا [I] | `negation-mish-ma-sh`, `fiih-there-is` | Abdel-Massih et al. [I] |
| `msa-questions-reading` | MSA | grammar | hal and a- for yes/no questions and the MSA question words (maadhaa, maa, man, ayna, mataa, kayfa, kam, limaadhaa, ayy), fronted as in print, each linked to its Egyptian pair; recognised in print, then built from tiles | هل، ماذا، كيف، أين [I] | `questions-egy`, `msa-sentence-types-reading` | Ryding 2005 [I] |
| `prohibitions-and-lets-egy` | Egyptian | grammar | The negative imperative ma-ti-…-sh, balaash, mamnuu3 on signs (MSA mamnuu3 and la + jussive recognised), and the hortatives yalla and khalliina with the bare imperfect | ما تـ…ش، بلاش، ممنوع، يلا [I] | `imperative-egy`, `negation-mish-ma-sh`, `bare-imperfect-uses` | Abdel-Massih et al. [I] |
| `similarity-and-equality` | Both | grammar | zayy and zayy ma for like and as, nafs il- for the same, and the MSA forms mithl and ka- recognised in print | زي، زي ما، نفس، مثل، كـ [I] | `comparatives-and-elatives` | Ryding 2005 [I] |
| `msa-suffix-pronouns` | MSA | grammar | The MSA possessive and object suffixes (-ii, object -nii, -ka, -ki, -hu, -haa, -naa, -kum, -hum, -humaa, -hunna) and how each differs from its Egyptian partner; recognised in print, then chosen and typed on a given noun, verb or preposition | ـه، ـها، ـكم، ـهم [I] | `msa-pronouns-demonstratives`, `possessive-suffixes-egy` | Ryding 2005 [I] |
| `big-numbers-ordinals-fractions` | Both | vocabulary | miyya, miteen and the hundreds, alf and alfeen, malyoon; ordinals (awwil, taani, taalit) and fractions (nuss, rub3, tilt), for prices, floors, dates and phone numbers | مية، ألف، أول، ربع [I] | `numbers-0-to-100`, `numbers-time` | Abdel-Massih et al. [I] |
| `occasion-formulas-egy` | Egyptian | phrasing | The fixed wish and its fixed reply for everyday moments: after a meal, a shower or haircut, something new bought, an illness, a return from travel, good news; learnt as pairs | مبروك / الله يبارك فيك؛ سلامتك / الله يسلمك [I] | `everyday-faith-formulas`, `greetings-politeness` | Abdel-Massih et al. [I] |
| `names-titles-and-kunya` | Both | register | How Arabic names are built (given name, father, grandfather, family), kunya (umm X, abu X), titles (doktoor, bashmuhandis, ustaaz, 7agg) and nicknames, and which to use for whom | أم، أبو، دكتور، أستاذ [I] | `polite-address-egy` | Hinds & Badawi 1986 [I] |
| `taboo-and-sensitive-topics` | Both | register | What not to joke about or ask early (religion, politics, income, a woman's family), praise with mashallah to avoid the evil eye, the left hand and the shoe, and why swearing is held back until C1 | ما شاء الله [I] | `everyday-faith-formulas`, `polite-address-egy` | — (judgement) |
| `manner-adverbs-egy` | Egyptian | grammar | How Egyptian says how and how much: bi- + noun for manner (bi-sur3a, bi-raa7a), a masculine adjective used after the verb as an adverb (kwayyis), kida and izzaay, and the degree words awi (after the word) and giddan; MSA -an adverbs recognised in print, produced at B2 in `msa-adverbial-accusatives` (added 9 December 2026, migration) | بسرعة، كويس، قوي (labels) [I] | `adjective-agreement`, `prepositions-with-suffixes` | Abdel-Massih et al. [I] |

**Placement.** Participles, kaan, object suffixes and roots and patterns are the A2 core
of Egyptian [I]. MSA starts as reading here: three grammar concepts and `egy-msa-word-pairs`
let a learner read short notices and headlines with help. `arabizi-chat` makes the Latin-letter
writing that Egyptians use in chat explicit.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. Setting adaptation: renting a flat through a
broker, office life, university, bank and ID paperwork (forms in MSA).

- Grammar (16): `hypothetical-conditionals-egy`, `reported-speech-egy`, `passive-it-egy`, `verb-forms-ii-to-x`, `verbal-nouns-masdar`, `msa-case-endings-recognition`, `msa-verb-moods-recognition`, `nonhuman-plural-agreement`, `msa-connectives-reading`, `msa-numbers-reading`, `phase-verbs-egy`, `indefinite-relative-clauses`, `topic-comment-and-clefts`, `msa-verb-conjugation`, `msa-spelling-rules`, `past-perfect-kaan-egy`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `easy-news-vocab-msa`, `confusable-verbs-egy`.
- Pronunciation (2): `msa-standard-sounds`, `fast-speech-egy`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (4): `formal-register`, `writing-ammiya-or-fusha`, `religious-occasions-register`, `code-switching-with-english`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `hypothetical-conditionals-egy` | Egyptian | grammar | law with kaan for what would happen or would have happened | لو + كان … كان [I] | `real-conditionals-egy`, `kaan-and-past-habits` | Abdel-Massih et al. [I] |
| `reported-speech-egy` | Egyptian | grammar | 2aal inn, the complement inn with suffixes, and reported questions with iza | قال إن + suffix (إنه) [I] | `relative-illi`, `past-tense-egy`, `possessive-suffixes-egy` | Abdel-Massih et al. [I] |
| `passive-it-egy` | Egyptian | grammar | The it- and in- verb forms for passive and change of state | اتبنى، انكسر [I] | `roots-and-patterns` | Woidich 2006 [I] |
| `verb-forms-ii-to-x` | Both | grammar | What each derived pattern adds (causative, reciprocal, reflexive, asking for), in Egyptian speech and MSA print | درّس، قابل، اتعلم، استعمل [I] | `roots-and-patterns`, `weak-verbs-egy` | Ryding 2005 [I] |
| `verbal-nouns-masdar` | Both | grammar | The noun of each verb pattern, very frequent in MSA headlines and formal speech | كتابة، دراسة، استعمال [I] | `roots-and-patterns` | Ryding 2005 [I] |
| `msa-case-endings-recognition` | MSA | grammar | The case and mood endings of fully vowelled text (-u, -a, -i, tanwin, -uuna/-iina, -aani/-ayni) recognised when read or heard in news; recognition only | المعلمون / المعلمين [I] | `msa-sentence-types-reading`, `script-shadda-tanwin` | Ryding 2005 [I] |
| `msa-verb-moods-recognition` | MSA | grammar | The subjunctive after an and lan and the jussive after lam and la recognised in print; recognition only | لن + subjunctive (-a); لم + jussive (sukun) (labels) [I] | `msa-tense-markers-reading` | Ryding 2005 [I] |
| `nonhuman-plural-agreement` | Both | grammar | In MSA non-human plurals take feminine singular agreement; Egyptian often uses plural agreement; both are read and accepted in their track | السيارات الجديدة [I] | `adjective-agreement`, `plurals-sound-and-broken` | Ryding 2005 [I] |
| `msa-connectives-reading` | MSA | grammar | alladhi, allati, alladhina, anna, inna, li-anna and hatta in print and short formal writing | الذي، التي، أنّ [I] | `msa-pronouns-demonstratives`, `reported-speech-egy` | Ryding 2005 [I] |
| `msa-numbers-reading` | MSA | grammar | Reading numbers, dates, percentages and years in news; the reversed gender of 3 to 10 recognised | ثلاثة أيام، عام ٢٠٢٦ [I] | `number-noun-agreement`, `msa-case-endings-recognition` | Ryding 2005 [I] |
| `work-and-study-vocab` | Both | vocabulary | Office life, university, exams and job hunting | — | — | CEFR (shared id) |
| `technology-internet-vocab` | Egyptian | vocabulary | Apps, phones and online services, many as English loans in Egyptian | — | — | CEFR (shared id) |
| `housing-vocab` | Egyptian | vocabulary | Renting, landlords, the doorman (bawwaab) and building life | — | — | CEFR (shared id) |
| `everyday-admin-vocab` | Both | vocabulary | Banks, ID cards, forms and offices, where the forms are in MSA | — | — | CEFR (shared id) |
| `false-friends` | Both | vocabulary | Loanwords with Egyptian meanings and Arabic words that look like cognates, keyed by native language | — | `loanwords-in-egyptian` | CEFR (shared id) |
| `easy-news-vocab-msa` | MSA | vocabulary | The few hundred MSA words that carry most headlines (announce, government, ministry, president, agreement, price, rise) | أعلن، الحكومة، ارتفاع [I] | `msa-sentence-types-reading`, `verbal-nouns-masdar` | Frequency list on news text (docs/languages/ar.md §2) |
| `msa-standard-sounds` | MSA | pronunciation | q, th, dh, the emphatic dh and the j of MSA (Egyptian g accepted), and MSA word stress, for reading aloud and formal speech | — | `learned-words-keep-qaf`, `msa-reading-aloud-pausal` | Ryding 2005 [I] |
| `fast-speech-egy` | Egyptian | pronunciation | Heavy vowel loss, contractions and run-together phrases in films, series and street talk | — | `connected-speech-egy` | Spoken observation [I] |
| `spoken-fillers` | Egyptian | phrasing | ya3ni, ba2a, ya3am, tab, khalaas and maa as natives use them | — | `active-participles-egy` | CEFR (shared id) |
| `idioms` | Egyptian | phrasing | Frequent Egyptian idioms, attested in Okiri captions | — | `everyday-vocab` | CEFR (shared id) |
| `sequencing-a-story` | Egyptian | phrasing | il-awwil, ba3deen, wi ba3d kida and fi il-aakhir with past forms | — | `time-clauses-lamma` | CEFR (shared id) |
| `expressing-opinion` | Egyptian | phrasing | ana shaayif inn, fi ra2yi and a3taqid in formal speech | — | `reported-speech-egy` | CEFR (shared id) |
| `cause-and-consequence` | Egyptian | phrasing | 3ashaan, 3ashaan kida, bi-sabab and li-anna | — | `everyday-connectors` | CEFR (shared id) |
| `complaints-and-problems` | Egyptian | phrasing | Explaining a problem at a shop, office or with a landlord | — | `polite-requests` | CEFR (shared id) |
| `hopes-plans-ambitions` | Egyptian | phrasing | nifsi, naawi and ya reet for wishes and plans | — | `hypothetical-conditionals-egy` | CEFR (shared id) |
| `online-comments-and-replies` | Egyptian | phrasing | Comment-section Egyptian, in Arabic script and Arabizi | — | `arabizi-chat` | CEFR (shared id) |
| `summarising-a-short-text` | Both | phrasing | Passing on the gist of an MSA article in Egyptian | — | `easy-news-vocab-msa`, `reported-speech-egy` | CEFR (shared id) |
| `checking-understanding` | Egyptian | phrasing | ya3ni …? and repeating back | — | `reported-speech-egy` | CEFR (shared id) |
| `informal-go-between` | Egyptian | phrasing | Relaying between an Egyptian speaker and someone else | — | `reported-speech-egy` | CEFR (shared id) |
| `formal-register` | Both | register | Short formal writing in MSA (emails, forms, notices) and polite formal speech in Egyptian with MSA words | — | `msa-connectives-reading`, `polite-address-egy`, `msa-verb-conjugation` | CEFR (shared id) |
| `writing-ammiya-or-fusha` | Both | register | Colloquial in chats, social media, ads and some fiction; MSA in news, forms, books and formal letters; what each choice signals | — | `two-arabics-diglossia`, `informal-messages` | Badawi 1973 [I] |
| `religious-occasions-register` | Both | register | Greetings and replies for Ramadan, the two Eids and Coptic Christmas and Easter, condolence formulas, and when a learner uses them; no faith is assumed | رمضان كريم، كل سنة وانت طيب [I] | `everyday-faith-formulas` | Cultural notes (docs/languages/ar.md §6) |
| `phase-verbs-egy` | Egyptian | grammar | Phase and auxiliary verbs with an imperfect: ba2a (became, started to), fidil (kept on), ibtada (began), rigi3 (did again), 2a3ad (stayed doing), and the MSA aspectual verbs recognised | بقى، فضل، ابتدا، رجع [I] | `kaan-and-past-habits`, `bare-imperfect-uses` | Woidich 2006 [I] |
| `indefinite-relative-clauses` | Both | grammar | After an indefinite noun Arabic uses no relative word (no illi, no alladhi), only the clause with its returning pronoun; both tracks | indefinite noun + clause with resumptive pronoun [I] | `relative-illi` | Ryding 2005 [I] |
| `topic-comment-and-clefts` | Both | grammar | Fronting a topic and picking it up with a pronoun suffix, the cleft with a pronoun plus illi (it was X who), emphatic independent pronouns, and MSA ammaa … fa- recognised; and spoken ellipsis and reference across sentences: answering with the bare verb or participle, gapping after wi and bass, and picking up a referent with a suffix in the next sentence | topic + resumptive suffix; huwwa illi [I] | `relative-illi`, `object-suffixes-egy` | Watson 2002 [I] |
| `msa-verb-conjugation` | MSA | grammar | The full MSA perfect and imperfect, including the dual, the feminine plural and the indicative -uuna, with weak and hamzated verbs; needed to read print and to write short formal texts | كتبَ، يكتبون، كتبْنَ [I] | `msa-tense-markers-reading`, `msa-suffix-pronouns`, `weak-verbs-egy` | Ryding 2005 [I] |
| `msa-spelling-rules` | MSA | grammar | The spelling rules a writer needs: hamza seat choice, ة against ت, ى against ا, the silent alif after plural verbs, tanwin alif, and Arabic punctuation ، ؛ ؟; typed in formal-writing items (re-filed from pronunciation to grammar on 9 December 2026) | ة / ت، ى / ا، ـوا [I] | `script-hamza-seats`, `msa-sentence-types-reading` | Ryding 2005 [I] |
| `code-switching-with-english` | Egyptian | register | How educated Cairenes mix English words and phrases into Egyptian at work, in tech and online, what it signals, and when to keep it out (elders, formal settings) | English insertions [I] | `loanwords-in-egyptian`, `writing-ammiya-or-fusha` | Badawi 1973 [I] |
| `confusable-verbs-egy` | Egyptian | vocabulary | Verb sets learners confuse: bring, take and take someone or something somewhere (gaab, khad, wadda); leave (saab, mishi, khalla); say, speak and tell (2aal, itkallim, 7aka); see and look (shaaf, baSS); with the MSA pair shown where it differs (added 9 December 2026, migration) | جاب، خد، ودّى (labels) [I] | `common-verbs`, `weak-verbs-egy` | Hinds & Badawi 1986 [I] |
| `past-perfect-kaan-egy` | Egyptian | grammar | The past before the past: kaan + perfect (had done) and kaan + active participle (had already eaten; with motion verbs it means was going) for an event before a past reference point, often with lissa or khalaas; MSA kaana qad + perfect recognised in print (added 9 December 2026, migration) | كان + perfect; كان + participle (labels) [I] | `kaan-and-past-habits`, `active-participles-egy` | Abdel-Massih et al. [I]; Ryding 2005 [I] |

**Placement.** Unreal conditions, reported speech, passives and the derived verb forms are
the B1 core in Egyptian; on the MSA side the learner reads easy news and writes short formal
text. Case endings and moods are **recognition only** at B1 (they are read in vowelled text and
heard in news) *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. Setting adaptation: news and current affairs in
MSA, discussions at work and with family, professional email.

- Grammar (9): `msa-moods-in-writing`, `msa-passive-and-participles`, `msa-conditionals-concessive`, `inna-and-sisters`, `kaana-and-sisters`, `msa-negation-system`, `hal-circumstantial`, `msa-adverbial-accusatives`, `future-perfect-yikuun`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `msa-news-reading-aloud`, `egyptian-regional-sounds`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `news-msa-register`, `spoken-msa-on-tv`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `msa-moods-in-writing` | MSA | grammar | Using the subjunctive and jussive correctly in written MSA (an, lan, li-, lam, la) | يجب أن …، لم … [I] | `msa-verb-moods-recognition`, `msa-verb-conjugation`, `msa-spelling-rules` | Ryding 2005 [I] |
| `msa-passive-and-participles` | MSA | grammar | Both MSA passives, the internal passive (kutiba, yuktabu) and the periphrastic tamma + verbal noun of news style, and active and passive participles in news | kutiba / yuktabu (labels); تمّ + masdar; المتحدث، المسؤول [I] | `passive-it-egy`, `msa-verb-moods-recognition` | Ryding 2005 [I] |
| `msa-conditionals-concessive` | MSA | grammar | idha, in, law with la-, raghma anna and wa-in in argument and news | إذا، لو … لـ، رغم أنّ [I] | `hypothetical-conditionals-egy`, `msa-connectives-reading` | Ryding 2005 [I] |
| `inna-and-sisters` | MSA | grammar | inna, anna, lakinna, ka-anna, layta and la3alla with the accusative subject | إنّ، لكنّ [I] | `msa-case-endings-recognition`, `msa-connectives-reading` | Ryding 2005 [I] |
| `kaana-and-sisters` | MSA | grammar | kaana, laysa, asbaha, ma zaala and their accusative predicates in MSA | ما زال، أصبح [I] | `msa-case-endings-recognition` | Ryding 2005 [I] |
| `msa-negation-system` | MSA | grammar | la, lam, lan, ma, laysa and ghayr in formal writing and speech | غير، ليس [I] | `msa-moods-in-writing` | Ryding 2005 [I] |
| `hal-circumstantial` | MSA | grammar | wa-huwa clauses and the circumstantial accusative in narrative and news | — | `msa-case-endings-recognition` | Ryding 2005 [I] |
| `news-and-media-vocab` | MSA | vocabulary | News vocabulary in MSA | — | `easy-news-vocab-msa` | CEFR (shared id) |
| `society-politics-vocab` | MSA | vocabulary | Elections, government, policy and social issues | — | `easy-news-vocab-msa` | CEFR (shared id) |
| `business-and-economy-vocab` | MSA | vocabulary | Prices, inflation, the pound, companies and work | — | `easy-news-vocab-msa` | CEFR (shared id) |
| `science-environment-vocab` | MSA | vocabulary | Climate, water, the Nile, health and technology | — | `easy-news-vocab-msa` | CEFR (shared id) |
| `arts-culture-vocab` | MSA | vocabulary | Film, music, literature and heritage | — | `easy-news-vocab-msa` | CEFR (shared id) |
| `word-building` | Both | vocabulary | Deriving nouns, adjectives and places from roots and patterns (maf3al, fa33aal, -iyya), the main way to guess new MSA words | مكتب، مدرسة، اشتراكية [I] | `verb-forms-ii-to-x`, `verbal-nouns-masdar` | CEFR (shared id); Ryding 2005 [I] |
| `msa-news-reading-aloud` | MSA | pronunciation | Reading a news item aloud as broadcasters do: case endings where they matter, pausal forms elsewhere | — | `msa-standard-sounds`, `msa-case-endings-recognition` | Broadcast observation [I] |
| `egyptian-regional-sounds` | Egyptian | pronunciation | Upper Egyptian (Sa'idi) g for ق and other features, and Alexandrian speech, recognised without being marked wrong; recognition only | — | `fast-speech-egy` | Woidich 2006 [I] |
| `argument-connectors` | Both | phrasing | kamaan, bi-l-idaafa li, min naa7ya tanya and their MSA forms | — | `msa-connectives-reading` | CEFR (shared id) |
| `concession-and-opposition` | Both | phrasing | ma3a inn, raghma anna, wa-lakin | — | `argument-connectors` | CEFR (shared id) |
| `facilitating-a-discussion` | Both | phrasing | Inviting views and moving a discussion on | — | `formal-register` | CEFR (shared id) |
| `hedging-and-nuance` | Both | phrasing | yimkin, ghaaliban, ma3 inn and softening | — | `modals-extended-egy` | CEFR (shared id) |
| `online-collaboration` | Both | phrasing | Work group chats in Egyptian with English terms | — | `online-comments-and-replies` | CEFR (shared id) |
| `polite-disagreement` | Both | phrasing | Disagreeing with elders and seniors respectfully | — | `hedging-and-nuance` | CEFR (shared id) |
| `reformulating` | Both | phrasing | ya3ni, bi-ma3na aakhar, aqSid (أقصد) | — | `reported-speech-egy` | CEFR (shared id) |
| `relaying-detailed-arguments` | Both | phrasing | Passing on arguments from MSA news in Egyptian | — | `msa-passive-and-participles`, `reported-speech-egy` | CEFR (shared id) |
| `structuring-an-argument` | Both | phrasing | Talk and essay structure in MSA | — | `argument-connectors` | CEFR (shared id) |
| `verb-noun-collocations` | Both | phrasing | Fixed verb-noun pairs (akhad qaraar, 3amal mushkila) | — | `verbal-nouns-masdar` | CEFR (shared id) |
| `professional-writing-register` | MSA | register | Office emails and letters in MSA, and the colloquial-with-English style of internal chats | — | `formal-register`, `msa-moods-in-writing`, `msa-spelling-rules` | CEFR (shared id) |
| `news-msa-register` | MSA | register | Headline style, verb-first sentences, passives with tamma and the set phrases of broadcast news | — | `news-and-media-vocab`, `msa-passive-and-participles` | Badawi 1973 [I] |
| `spoken-msa-on-tv` | Both | register | Talk shows, interviews and sermons that move between MSA and Egyptian in one turn; following both | — | `news-msa-register`, `writing-ammiya-or-fusha` | Badawi 1973 [I] |
| `msa-adverbial-accusatives` | MSA | grammar | The -an adverbs (jiddan, aydan, ta2kiidan), the cognate object for emphasis, the accusative of purpose and of specification (tamyiz), frequent in news and formal writing | جدًا، أيضًا، تأكيدًا [I] | `msa-case-endings-recognition`, `verbal-nouns-masdar` | Badawi, Carter & Gully 2004 [I] |
| `future-perfect-yikuun` | Both | grammar | Anteriority in the future and confident guesses about the past: Egyptian ha-yikuun + perfect or participle (will have done; must have done), MSA sa-yakuunu qad + perfect in print (added 9 December 2026, migration) | هيكون + perfect; سيكون قد + perfect (labels) [I] | `future-ha-egy`, `past-perfect-kaan-egy`, `kaana-and-sisters` | Abdel-Massih et al. [I]; Ryding 2005 [I] |

**Placement.** MSA becomes productive in writing: moods, passives, conditionals, the
negation system and the inna and kaana families. Spoken MSA on talk shows is followed, not yet
produced.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (2): `formal-irab-production`, `literary-msa-syntax`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `quranic-echoes-recognition`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `educated-spoken-arabic`, `other-dialects-recognition`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `formal-irab-production` | MSA | grammar | Producing case endings where formal speech and fully vowelled writing expect them (speeches, recitation of prepared text) | — | `inna-and-sisters`, `kaana-and-sisters`, `msa-news-reading-aloud` | Ryding 2005 [I] |
| `literary-msa-syntax` | MSA | grammar | Long sentences, fronting for emphasis and the inverted order of essays and fiction | — | `hal-circumstantial`, `msa-conditionals-concessive` | Badawi, Carter & Gully 2004 [I] |
| `academic-lexicon` | MSA | vocabulary | Academic MSA vocabulary | — | `word-building` | CEFR (shared id) |
| `proverbs-and-references` | Egyptian | vocabulary | Egyptian proverbs and references to films, songs and football | — | `idioms` | CEFR (shared id) |
| `synonym-precision` | Both | vocabulary | Choosing between Egyptian, MSA and loan synonyms by register | — | `egy-msa-word-pairs`, `word-building` | CEFR (shared id) |
| `quranic-echoes-recognition` | Both | vocabulary | Recognising the Quranic and classical phrases that run through everyday speech, songs and speeches, treated with respect; recognition only | — | `religious-occasions-register` | Cultural notes (judgement) |
| `expressive-intonation` | Egyptian | pronunciation | Intonation for sarcasm, surprise, teasing and emphasis in Egyptian | — | `word-stress-egy` | CEFR (shared id) |
| `debate-and-persuasion` | Both | phrasing | Arguing a case in talk-show style, mixing MSA and Egyptian | — | `structuring-an-argument` | CEFR (shared id) |
| `explaining-cultural-references` | Egyptian | phrasing | Explaining references to films, songs, football and festivals | — | `proverbs-and-references` | CEFR (shared id) |
| `idiomatic-fluency` | Egyptian | phrasing | Using attested idioms naturally | — | `idioms` | CEFR (shared id) |
| `irony-and-understatement` | Egyptian | phrasing | Egyptian irony and teasing (2afsha), in speech and comedy | — | `expressive-intonation` | CEFR (shared id) |
| `steering-a-discussion` | Both | phrasing | Leading a meeting or family discussion with respect for seniority | — | `facilitating-a-discussion` | CEFR (shared id) |
| `storytelling-and-anecdote` | Egyptian | phrasing | Telling stories as Egyptian storytellers and comics do | — | `sequencing-a-story` | CEFR (shared id) |
| `synthesis-of-sources` | Both | phrasing | Combining several MSA articles or clips into one account | — | `relaying-detailed-arguments` | CEFR (shared id) |
| `wordplay-and-humour` | Egyptian | phrasing | Puns and wordplay, a favourite Egyptian art (2afsha battles, nokta) | — | `irony-and-understatement` | CEFR (shared id) |
| `written-cohesion` | MSA | phrasing | Linking a long text in MSA | — | `argument-connectors` | CEFR (shared id) |
| `register-switching` | Both | register | Moving between street Egyptian, educated Egyptian and MSA in one conversation, as natives do | — | `spoken-msa-on-tv`, `formal-register` | CEFR (shared id); Badawi 1973 [I] |
| `online-tone-and-register` | Egyptian | register | Creator, comment and hostile styles, in Arabic script and Arabizi | — | `informal-messages` | CEFR (shared id) |
| `strong-language-awareness` | Egyptian | register | Recognising swearing and insults in films and online; never produced in tasks; recognition only | — | `polite-address-egy` | CEFR (shared id) |
| `literary-and-journalistic-register` | MSA | register | Editorials, columns and modern fiction | — | `news-msa-register`, `literary-msa-syntax` | CEFR (shared id) |
| `educated-spoken-arabic` | Both | register | The mixed MSA-and-Egyptian of lectures, explainers and professional talk, the level between street speech and print in Badawi's model | — | `spoken-msa-on-tv` | Badawi 1973 [I] |
| `other-dialects-recognition` | Both | register | Recognising Levantine and Gulf Arabic in films, songs and clips, their main signposts and how they differ from Egyptian; recognition only | — | `educated-spoken-arabic` | Dialect descriptions [I] |

**Placement.** Case endings are produced only where formal speech expects them
(`formal-irab-production`) *(judgement)*. `quranic-echoes-recognition`,
`strong-language-awareness` and `other-dialects-recognition` are recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (1): `classical-arabic-recognition`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `pan-arab-dialect-mediation`.

| Id | Track | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|---|
| `classical-arabic-recognition` | MSA | grammar | Recognising the structures of classical prose and poetry and of religious texts; recognition only, approached with respect | — | `literary-msa-syntax`, `quranic-echoes-recognition` | Wright's grammar [I] |
| `connotation-and-nuance` | Both | vocabulary | Connotation across Egyptian, MSA and loan layers | — | `synonym-precision` | CEFR (shared id) |
| `rare-and-literary-lexicon` | MSA | vocabulary | Rare and literary MSA words | — | `academic-lexicon` | CEFR (shared id) |
| `prosody-for-precision` | Both | pronunciation | Using stress and phrasing to separate meanings | — | `expressive-intonation` | CEFR (shared id) |
| `regional-accents` | Both | pronunciation | Following fast regional and pan-Arab speech, including Maghrebi Arabic in media; recognition only | — | `egyptian-regional-sounds`, `other-dialects-recognition` | CEFR (shared id) |
| `allusion-and-wordplay` | Both | phrasing | Allusions to films, songs, poetry and proverbs, and layered wordplay | — | `wordplay-and-humour` | CEFR (shared id) |
| `building-consensus` | Both | phrasing | Building agreement in a family or office hierarchy | — | `steering-a-discussion` | CEFR (shared id) |
| `explaining-how-a-text-works` | MSA | phrasing | Explaining slant, framing and register choice in Arabic news | — | `synthesis-of-sources` | CEFR (shared id) |
| `fine-modification` | Both | phrasing | Fine shades of certainty and politeness | — | `hedging-and-nuance` | CEFR (shared id) |
| `genre-conventions` | Both | phrasing | Conventions of invitations, condolences, speeches and columns | — | `written-cohesion` | CEFR (shared id) |
| `managing-online-friction` | Egyptian | phrasing | Calming a heated comment thread | — | `online-tone-and-register` | CEFR (shared id) |
| `self-repair-and-restructuring` | Egyptian | phrasing | Restructuring smoothly mid-sentence | — | `idiomatic-fluency` | CEFR (shared id) |
| `social-meaning-of-variation` | Both | register | What MSA words, English mixing, Cairo or Sa'idi features and other dialects say about a speaker | — | `register-switching`, `other-dialects-recognition` | CEFR (shared id) |
| `institutional-and-diplomatic-register` | MSA | register | Official, parliamentary and ceremonial MSA | — | `professional-writing-register`, `formal-irab-production` | CEFR (shared id) |
| `cross-cultural-mediation` | Both | register | Mediating between Egyptian and other cultures on family, hospitality, faith and directness | — | `explaining-cultural-references` | CEFR (shared id) |
| `pan-arab-dialect-mediation` | Both | register | Shifting towards educated, MSA-leaning speech so that speakers of other dialects follow, as Arabs do across borders | — | `other-dialects-recognition`, `register-switching` | Badawi 1973 [I]; judgement |

**Placement.** `classical-arabic-recognition` and `regional-accents` are recognition only;
`classical-arabic-recognition` is grammar and needs the recognition-only exemption.

---

## Script track (Pre-A1 / A1)

`validate.py` accepts only A1–C2, so the script track lives inside A1 with `script-` ids
(`validate.py` unchanged). The script concepts are first-class concepts with prerequisites,
like the rest of the map.

### Order and grouping

Grouped by **frequency and confusability**, sound first, real words only *(judgement)*:

| Step | Concepts | Content | Why this order |
|---|---|---|---|
| 1 | `script-arabic-basics`, `script-reading-direction` | Abjad, joining, no capitals; right to left with numbers left to right | The two ideas that differ most from Latin |
| 2 | `script-letters-set-1`, `script-long-vowels` | ا ل م ن ي و ه ر ب ت; ا و ي as long vowels | Frequency first [I]; real words (باب, نور, بنت) from the first day |
| 3 | `script-positional-forms`, `script-non-joining-letters` | Four shapes per letter; the six letters that do not join forward | Without this no real word can be read |
| 4 | `script-harakat` | Fatha, kasra, damma, sukun | Short vowels make set 1 words readable aloud |
| 5 | `script-letters-set-2`, `pharyngeals-ain-ha`, `qaf-jim-and-interdentals` | ك س ع د ف ق ح ج; the sounds of ع and ح; Cairo ق and ج | The first new sounds, and the first Egyptian readings |
| 6 | `script-dot-families` | Dot families across sets 1 and 2 | Once enough letters share a base shape |
| 7 | `script-letters-set-3`, `emphatic-consonants`, `khaa-and-ghayn` | ش ص خ ط ز ث ذ ض غ ظ ء; emphatics against plain partners | Least frequent letters last |
| 8 | `script-shadda-tanwin`, `gemination`, `script-hamza-seats`, `script-dagger-alif-and-wasla`, `script-special-shapes` | Shadda, tanwin, hamza seats, dagger alif and wasla, ة ى لا | The marks and shapes in the commonest words (شكرًا, مدرسة, لا) |
| 9 | `script-egyptian-spelling` | Reading Egyptian captions with Cairo sounds | Bridges the two tracks |
| 10 | `script-eastern-digits` | ٠ to ٩ | Prices and plates |
| 11 | `script-handwriting-strokes`, `script-keyboard-input` | Tracing and typing | Writing after reading |
| 12 | `script-reading-fluency` | The gate | Transliteration switches off; harakat begin to thin |

`alphabet-and-spelling-aloud` (letter names and order) comes after set 3; the order of the
traditional alphabet is not the teaching order.

### Right-to-left reading

Reading direction is its own concept (`script-reading-direction`) because three directions
meet in Okiri's screens *(judgement)*:
- Arabic lines run right to left; captions, cards and the reading view right-align Arabic
  blocks inside the learner's left-to-right interface.
- Numbers and Latin words inside Arabic run left to right, so a price line such as "٢٥ جنيه"
  or a sentence with an English brand name is read in both directions.
- Swipe and progress gestures in the Okiri interface keep the learner's own direction; only the
  Arabic content flips. Details are in `docs/languages/ar.md` §E.5.

### Reading aids and when they fade

Two aids, tied to mastery, with tap-to-read (audio, transliteration, harakat, gloss and the
other-track equivalent) always available *(judgement)*:

1. **Transliteration** in an Okiri learner scheme close to how Egyptians write Arabizi
   (2 for hamza, 3 for ع, 7 for ح, kh, sh, gh, long vowels doubled), because learners will meet
   that scheme in comments; ALA-LC romanisation is available in settings for MSA.
   - Shown under every Arabic word during the script track.
   - **Per-word fade:** hidden for a word once every letter and shape in it has been proved in
     two recognition items; it returns for a letter whose mastery slips.
   - **Off by default after `script-reading-fluency`.**
2. **Harakat** (short-vowel marks):
   - **Full vocalisation** during the script track, on both tracks.
   - **Partial** after the gate and through A2: shadda always, short vowels only where a word
     is ambiguous or new; Egyptian captions show harakat only on words the learner has not met.
   - **None** by default from B1 in MSA reading, except on new words, passive forms and verb
     moods; full harakat remain on tap. This matches how natives read, since print is
     unvowelled [I].
   - **Case endings** are shown only in items that teach them
     (`msa-case-endings-recognition`, `formal-irab-production`).
3. **Track label:** every caption and card carries a small "Egyptian" or "MSA" label until B1,
   then on tap.

### Finger tracing against recognition only

| Item | Practice | Why |
|---|---|---|
| The 28 letters in isolated form | **Tracing**, by frequency set | Core shapes; stroke direction right to left |
| Initial, medial and final forms of the 12 most frequent letters, and joins in short real words | **Tracing** | Joining is where handwriting and reading break [I] |
| Dots (number and position) | **Tracing**, drawn last | The dot families are the main reading confusion |
| hamza on its seats, ة, ى, لا | **Tracing** | Very frequent shapes |
| Harakat and shadda | **Tap to place** (not traced) | Learners rarely handwrite them; placing them checks understanding |
| Arabic-Indic digits ٠–٩ | **Tracing** | Needed for prices; easily confused with Latin 0 and 5 shapes |
| Rare positional variants, calligraphic forms, Nastaliq and Kufi styles | Recognition only | Seen in logos and titles, not written |
| Words and sentences | Typing, not tracing | Phones are how learners write Arabic |

Stroke data and licences are in `docs/languages/ar.md` §E.6. No open Arabic stroke-order
dataset with a commercial licence was found, so Okiri authors its own medians.

---

## Vocabulary targets per level

**Method:** thematic concepts are the spine; growth comes from **two frequency lists** fed
through tap-to-learn, reviews and micro-drills, most frequent first, ranks kept server-side:
an **Egyptian spoken list** (real speech first: transcribed Egyptian YouTube and broadcast
speech, pool captions) and an **MSA print list** (news text). A link table joins pairs
(`egy-msa-word-pairs`) so that knowing one raises the other's familiarity. Corpora and licences
are in `docs/languages/ar.md` §2.

| Level | Receptive target (cumulative lemmas) | Main domains added |
|---|---|---|
| A1 | ~900 | Personal details, family on both sides, food, numbers to 100, town, transport, signs and menus (MSA) |
| A2 | ~2,000 | Shopping and wallets, travel, health, routine, football, feelings, loans; the first word pairs |
| B1 | ~3,500 | Work and study, technology, housing, admin; core news words (MSA) |
| B2 | ~5,500 | News, politics, economy, science, arts (MSA); word building from roots |
| C1 | ~8,000+ | Academic MSA, proverbs, register synonyms |
| C2 | ~11,000+ | Literary and rare words, connotation |

**Planning numbers, not research findings** [I]. A pair counts as two lemmas only when the
forms are unrelated (dilwa2ti / al-aan), not when they share a root.

---

## Pronunciation inventory notes (for the pronunciation card)

**Consonants** [I]:
- **Emphatics** ص ض ط ظ against plain س د ت ز (`emphatic-consonants`): the most important
  contrast for intelligibility, and the one that colours the vowels.
- **Pharyngeals** ع and ح, the glottal stop (hamza and Cairo ق), and **back fricatives** خ غ
  (`pharyngeals-ain-ha`, `khaa-and-ghayn`).
- **Cairo values** of ق ج ث ذ ظ (`qaf-jim-and-interdentals`) and **learned words** that keep q
  (`learned-words-keep-qaf`); MSA values for reading aloud (`msa-standard-sounds`).
- **Gemination** (`gemination`) and **sun-letter assimilation** (`sun-and-moon-letters`).

**Vowels.** Three short and three long in MSA; Egyptian adds long ee and oo (beet, yoom) and
keeps long vowels only in stressed syllables, shortening them when a suffix moves the stress and
before two consonants (`vowel-length`) [I].

**Prosody.** Weight-based word stress that shifts with suffixes (`word-stress-egy`); rising
yes/no questions (`question-intonation`); expressive intonation for teasing and irony at C1.

**What a transcript can and cannot score.** *Can, weakly:* an emphatic or pharyngeal that turns
the word into another word (صيف/سيف, قلب/كلب), a missing shadda that changes a verb form, a
wrong gender ending. *Cannot:* emphasis that leaves the word recognisable, vowel colouring,
stress, intonation. These need the pronunciation card's audio scoring (Omnilingual `arz_Arab`
and `arb_Arab`), with Azure pronunciation assessment `ar-EG` as a benchmark
(`docs/languages/ar.md` §4). Reference audio is Cairo speech for Egyptian items and broadcast
MSA for MSA items; an Egyptian g for ج is never marked wrong in MSA items.

---

## Contrast notes per native language

Notes on concepts, keyed by id. All are [I].

### English (en), including heritage learners

- `script-arabic-basics`, `script-reading-direction`: right-to-left reading and unwritten short
  vowels are the biggest early hurdles.
- `emphatic-consonants`, `pharyngeals-ain-ha`, `khaa-and-ghayn`: no English equivalents;
  English speakers hear ص as s and ع as nothing.
- `nominal-sentences-egy`: no is in the present; learners insert one.
- `noun-gender`, `adjective-agreement`, `pronouns-egy`: gendered you and verbs are new.
- `plurals-sound-and-broken`: broken plurals have no English parallel.
- `idafa-construct`: the X of Y without of, and only one article.
- `two-arabics-diglossia`: the idea of two varieties needs explaining once and early.
- **Heritage learners:** strong listening in their family dialect, weak reading and MSA; their
  dialect is accepted in speech.

### Spanish (es)

- Hundreds of Arabic loans in Spanish (aceite, azúcar, ojalá, the al- words) give positive
  transfer for `roots-and-patterns` and `definite-article-il` [I].
- `khaa-and-ghayn`: Spanish j helps with خ.
- `noun-gender`, `adjective-agreement`: two genders in both (positive transfer), different
  assignment.
- `polite-address-egy`: usted maps partly onto hadritak.

### Chinese, Simplified (zh-Hans)

- `script-arabic-basics`: an alphabetic, joined script is new, but learners are used to a
  writing system with many shapes.
- `noun-gender`, all agreement concepts: no gender or inflection in Mandarin.
- `pharyngeals-ain-ha`, `emphatic-consonants`: new; Mandarin h is closer to خ than to ح.
- `word-stress-egy`: learners may add a tone to every syllable.

### Hindi (hi)

- Many shared loans from Arabic through Persian and Urdu (kitaab, waqt, zaruur, dil) give
  positive transfer for vocabulary and `roots-and-patterns` [I].
- `khaa-and-ghayn`, `qaf-jim-and-interdentals`: the nuqta sounds of Hindi (ख़ ग़ क़) prepare
  خ غ ق.
- `script-reading-direction`: Hindi readers who know Urdu script read Arabic letters already;
  others face a new direction.
- `noun-gender`: two genders in both, different assignment.

### Portuguese, Brazil (pt-BR)

- Arabic loans (azeite, alface, oxalá) help vocabulary [I].
- `noun-gender`: two genders (positive transfer).
- `emphatic-consonants`, `pharyngeals-ain-ha`: new.
- `polite-address-egy`: você / o senhor partly.

### French (fr)

- Loans in Egyptian from French (asanseer, bantaloon, kuafeer) help early vocabulary
  (`loanwords-in-egyptian`) [I].
- `khaa-and-ghayn`: the French r is close to غ (positive transfer).
- `noun-gender`: two genders (positive transfer); assignment differs.
- `polite-address-egy`: vous maps partly onto hadritak.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts:** `msa-case-endings-recognition`, `msa-verb-moods-recognition`,
   `egyptian-regional-sounds`, `quranic-echoes-recognition`, `strong-language-awareness`,
   `other-dialects-recognition`, `classical-arabic-recognition`, `regional-accents`. Three are
   grammar (`msa-case-endings-recognition`, `msa-verb-moods-recognition`,
   `classical-arabic-recognition`) and need the recognition-only exemption, as `ln.md` §12; the
   first two are produced later through `formal-irab-production` and `msa-moods-in-writing`.
2. **Track-aware grading.** An item tagged Egyptian accepts Egyptian answers and also an
   MSA-leaning answer that natives would accept (flagged, not failed); an item tagged MSA
   accepts MSA and flags Egyptian forms with the MSA equivalent. Items tagged Both accept
   either.
3. **Spelling tolerance** (details in `docs/languages/ar.md` §E.3): harakat ignored unless the
   item teaches them; hamza seats, ة/ه and ى/ي variants accepted with a note; Egyptian
   variant spellings accepted; Arabizi accepted in chat tasks and converted for feedback.
4. **Gender grading.** The learner's own gender and the addressee's gender are set per scene;
   inta/inti and verb endings are graded against them. A learner may choose how Kiri
   addresses them.
5. **Dialect tolerance in speech.** Heritage and other-dialect speakers are not marked wrong for
   Levantine, Gulf or Maghrebi forms in free conversation; targeted Egyptian items still ask
   for the Egyptian form.
6. **Attestation for slang and idiom,** as `ln.md` §12: only expressions attested in Okiri's
   captions or a cited source.
7. **Religious content** is never used for drills, games, jokes or wrong-answer distractors;
   faith formulas are taught as social language with their meaning explained.
8. **A1 answer modality before typing.** Until `script-keyboard-input` is proved, productive
   evidence for A1 Egyptian concepts comes from Say it (graded on the transcript) and from
   joined-tile building in Arabic script; typed Arabic recall is required only after it.
   Arabizi stays limited to chat-style tasks and the script track (`non-latin-foundation.md`
   §6.2).
9. **A2 MSA reading grammar is productive, not recognition only.** `msa-sentence-types-reading`,
   `msa-pronouns-demonstratives`, `msa-tense-markers-reading`, `msa-questions-reading` and
   `msa-suffix-pronouns` are proved by recognition plus one productive item each (tiles, a
   chosen form or a typed suffix), so no recognition-only exemption is needed for them.

---

## Judgement calls to verify

1. **The dual track itself:** Egyptian for speech, MSA for print. Check with learners and
   teachers that Egyptian (not Levantine) is the right spoken default, and that MSA reading from
   A2 is not too early. A learner-selectable Levantine speech track is the obvious later option.
2. **The script gate** (as for Korean and Hindi): pronunciation category plus an engine gate,
   or a new `script` category.
3. **A1 size (78, of which 20 in the script track; A2 52).** The resolver pass added
   `script-dagger-alif-and-wasla` and re-levelled `bare-imperfect-uses` to A1. If learners
   stall, move `having-3and-ma3a` and `bitaa3-possession` to A2.
4. **Learner transliteration scheme** (Arabizi-like digits) against a scholarly scheme
   (ALA-LC or DIN 31635) as the default.
5. **Harakat fade timing:** none by default in MSA from B1 may be too early for some learners.
6. **Case endings:** recognition at B1, production only at C1 in formal speech. Many courses
   teach full case endings from the start [I].
7. **Heritage placement and other dialects:** a level check, the script track as a separate
   path, and acceptance of the learner's own dialect in speech.
8. **Egyptian spelling conventions** for Okiri's own text (ده/دا, إيه/ايه, هـ/ح future): pick
   one house style (owner decision), checked against Lisaan Masry and the pool captions; AI
   review only.
9. **Vocabulary targets** and the two-list method with linked pairs.
10. **Faith formulas at A1** and the respectful framing of religious language throughout:
    checked by two AI reviewers only; an open item until checked against published guidance on
    their use by Muslims and Coptic Christians.
11. **Arabic-Indic digits at A1:** check how often they appear in today's Egyptian print and
    apps against Western digits.
12. **What the transcript can score** assumes an unbiased recogniser across Egyptian and MSA.

**Owner rows from the reviews** (`docs/curriculum/reviews/ar.md`, disagreement log, added in the
migration to the shared standard, 9 December 2026):

13. **OW1 README index.** `docs/curriculum/README.md` still lists ar at 211; its owner updates
    it to 238 (A1 78, A2 52, B1 40, B2 30, C1 22, C2 16; 198 counted for level-up).
14. **OW2 Frequency plan and legal checks.** Confirm the per-track plan (`frequency/ar.md`); a
    lawyer confirms counts from Common Crawl text and server-side GPL-2.0 calima use; a person
    reads Leipzig's usage page; set the `arz_Arab` dialect-ID threshold; MASC chain of title.
15. **OW3 Removed prerequisites.** Confirm the three removals (`bare-imperfect-uses`,
    `quantifiers-egy`, `fiih-there-is`).
16. **OW4 Mastery wording.** Bespoke per-entry thresholds and per-entry A1 modality wording
    beyond the profile defaults in the notes Preamble.
17. **OW5 A1 and A2 load** (78 and 52): watch for stalls; move candidates in call 3.
18. **OW6 Forms and placements are [I].** Check against Woidich, Abdel-Massih et al., Ryding and
    a published sequence (Al-Kitaab, ACTFL), including the kaan + ha- frequency claim.
19. **OW7 `msa-spelling-rules`** as grammar (current) or vocabulary.
20. **OW8 Paradigm cells** in the Example-forms column: keep as labels or relabel.
21. **OW9 Egyptian house spelling** (same as call 8).
22. **OW10 Faith, occasion and taboo content:** check against published guidance before shipping.
23. **OW11 AI-only review:** no native review was done or is promised.
24. **OW12 Migration additions** (four concepts, written Pitfalls and Common errors, the
    phonology tables, the frequency primary change) were not seen by the reviewers. *Resolved:*
    checked by a third AI pass (reviewer C, 9 Dec 2026; `reviews/ar.md`, "Post-migration check
    (reviewer C)"), eleven fixes applied, no new owner item.
25. **OW13 ODC-By 1.0:** add `odc-by-1.0` to the standard's allowed licence set, or move the MSA
    list from FineWeb-2 `arb_Arab` to Hindawi or Leipzig (`frequency/ar.md`).

---

## Sources

**Checked in this session (8 December 2026):**
- **Lisaan Masry**, Egyptian–English dictionary: https://www.lisaanmasry.org (HTTP 200)
  [V, existence only]. Re-fetched 2026-12-09: the page is titled "Egyptian Arabic Dictionary" and
  states no licence and no level or spelling policy, so it verifies nothing beyond existence.
- The speech, corpus and tool sources are listed and dated in `docs/languages/ar.md` §9.

- Unicode, read 2026-12-09 [V]: *Arabic* code chart U+0600–06FF, Unicode 18.0.0
  (https://www.unicode.org/charts/PDF/U0600.pdf, saved and read locally: ARABIC-INDIC DIGIT ZERO
  to NINE at U+0660–0669, ARABIC LETTER SUPERSCRIPT ALEF U+0670, ARABIC TATWEEL U+0640, harakat
  U+064B–0652, hamza letters U+0621–0626); UAX #9, *Unicode Bidirectional Algorithm*, version
  18.0.0, revision 52 (https://www.unicode.org/reports/tr9/: Arabic-Indic digits are bidi class
  AN, and numbers keep left-to-right order inside right-to-left text). The shaping chapter was not
  opened; "Unicode Arabic shaping [I]" tags stay [I].

**From knowledge, not checked [I]:** Abdel-Massih, Abdel-Malek & Badawi, *A Reference Grammar
of Egyptian Arabic*; Woidich (2006) *Das Kairenisch-Arabische*; Hinds & Badawi (1986) *A
Dictionary of Egyptian Arabic*; Ryding (2005) *A Reference Grammar of Modern Standard Arabic*;
Badawi, Carter & Gully (2004) *Modern Written Arabic*; Watson (2002) *The Phonology and
Morphology of Arabic*; Badawi (1973) *Mustawayat al-'arabiyya al-mu'asira fi Misr*; Ferguson
(1959) "Diglossia"; Brustad, Al-Batal & Al-Tonsi, *Al-Kitaab*; Wright, *A Grammar of the Arabic
Language*; ACTFL guidelines; Unicode UAX 9 and the Arabic shaping data.

**Repository documents:** `docs/curriculum/can-do.md`, `docs/curriculum-map.md`,
`docs/launch-languages.md`, `docs/redesign-pass3-notes.md` (non-Latin decisions),
`docs/curriculum/es.md`, `de.md` and `hi.md` (format and the script-track model),
`docs/native-language-plan.md` (right-to-left and font notes),
`docs/language-opportunity-research.md`, `docs/languages/ar.md`.

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, written in the migration (9 Dec 2026)
from the old completeness table (`notes/ar.md` §1 in the interim format: G1–G30, P1–P6, V1–V4,
R1–R4, S1–S3) and this map. One row per universal domain of STANDARD §3.3, none `n/a`; all 103
shared ids of `can-do.md` §2 are in the map, so no `shared:` row is needed [V computed]; the
`specific` rows list the Arabic-specific concepts that no domain row names. Four domains had no
concept and got one in the migration (`manner-adverbs-egy`, `past-perfect-kaan-egy`,
`confusable-verbs-egy`, `future-perfect-yikuun`; header, "Migration to the shared standard").
Notes are [I] unless tagged.

```coverage
g-nominal-classification | noun-gender, nonhuman-plural-agreement | Two genders, masculine and feminine; most feminines in ta marbuta; non-human plurals take feminine singular agreement in MSA (B1); no noun classes or classifiers [I]
g-determiners-definiteness | definite-article-il, idafa-construct, adjective-agreement | One definite article (il- / al-) and no indefinite article; definiteness also by idafa (only the last noun takes the article) and carried by the adjective [I]
g-number | plurals-sound-and-broken, dual-forms, number-noun-agreement, collective-and-unit-nouns, numbers-0-to-100 | Sound and broken plurals from A1; dual at A2 (time-unit duals as chunks at A1); 3–10 + plural, 11+ + singular; collective and unit nouns [I]
g-personal-reference | pronouns-egy, possessive-suffixes-egy, prepositions-with-suffixes, msa-pronouns-demonstratives, msa-suffix-pronouns | Independent pronouns with gendered you; pro-drop (the verb carries person); suffix pronouns on nouns, prepositions and verbs [I]
g-present-nonpast | present-tense-egy, bare-imperfect-uses | bi- imperfect for now and usually; the bare imperfect after modals, 3ashaan and in suggestions [I]
g-core-irregular-verbs | common-verbs, nominal-sentences-egy, having-3and-ma3a, imperative-egy, weak-verbs-egy | No present be (zero copula) and no verb have (3and, ma3a); frequent irregular stems learnt as past/present pairs from A1 (common-verbs) and irregular imperatives; weak-root paradigms at A2 [I]
g-copula-existential | nominal-sentences-egy, fiih-there-is, kaan-and-past-habits, msa-sentence-types-reading | Zero copula in the present; fiih and mafiish for there is; kaan for the past; laysa in MSA [I]
g-possession | possessive-suffixes-egy, idafa-construct, bitaa3-possession, having-3and-ma3a | Suffixes, idafa and Egyptian bitaa3; have by 3and, ma3a and li- [I]
g-negation-basic | negation-mish-ma-sh, fiih-there-is | mish for non-verbal predicates and the future; the ma…sh circumfix on verbs; mafiish [I]
g-questions-basic | questions-egy, question-intonation, msa-questions-reading | Egyptian wh-words in situ, rising yes/no questions; MSA hal and fronted wh-words in print (A2) [I]
g-modification-basic | adjective-agreement, nisba-adjectives, common-adjectives | Adjective after the noun, agreeing in gender, number and definiteness; nisba adjectives [I]
g-space-basic | prepositions-with-suffixes, directions-vocab, places-town-vocab | Prepositions (fi, 3ala, min, li-, ma3a, 3and) with suffixes; no case on nouns in Egyptian [I]
g-modality-basic | wanting-and-can-egy, bare-imperfect-uses | 3aayiz, mumkin, laazim + bare imperfect [I]
g-future-near | future-ha-egy, active-participles-egy | ha- + imperfect for plans; raayi7 for going to (A2) [I]
g-past-core | past-tense-egy | The perfect (suffix conjugation) for completed events [I]
g-past-aspect | kaan-and-past-habits | kaan + bi- imperfect for used to and was doing, against the bare perfect; 3ammaal for ongoing action [I]
g-future-simple | future-ha-egy, msa-tense-markers-reading | Egyptian has one future, ha- + imperfect, used for both plans and the future proper; MSA sa- and sawfa in print (A2) [I]
g-object-reference | object-suffixes-egy, indirect-object-li, msa-suffix-pronouns | Object suffixes on the verb, the -li/-lak indirect-object suffixes, MSA -nii [I]
g-reflexive-middle | reflexive-and-reciprocal, verb-forms-ii-to-x | nafs- + suffix and ba3d; middle and reflexive meanings by derived verb forms (V, VI, VII, VIII) at B1 [I]
g-imperative | imperative-egy, prohibitions-and-lets-egy | Imperative for a man, a woman and a group; negative imperative ma-ti-…-sh and balaash; let's [I]
g-comparison | comparatives-and-elatives, similarity-and-equality | af3al + min; the elative as superlative; zayy and nafs [I]
g-adverbs | manner-adverbs-egy, lissa-duration-frequency-egy, quantifiers-egy, msa-adverbial-accusatives | bi- + noun and adjectives as manner adverbs, awi and giddan (manner-adverbs-egy, added in the migration); frequency adverbs; MSA -an adverbs produced at B2 [I]
g-time-relations | lissa-duration-frequency-egy, active-participles-egy, time-clauses-lamma, kaan-and-past-habits | lissa, khalaaS, ba2aa-li and min for since, for, ago, just and still; participles for in-progress states and recent results [I]
g-deixis | demonstratives-egy, msa-pronouns-demonstratives | ده/دي/دول after the noun; MSA hadha and dhalika before it (A2) [I]
g-quantity | quantifiers-egy, numbers-0-to-100, big-numbers-ordinals-fractions, collective-and-unit-nouns | kull, ba3d, shwayya, kitiir, kaam; units for collectives; no measure words [I]
g-relative-basic | relative-illi | illi with a resumptive pronoun; no relative after an indefinite head (B1) [I]
g-necessity-obligation | wanting-and-can-egy, modals-extended-egy | laazim (must), il-mafruud (should) [I]
g-word-order-clauses | msa-sentence-types-reading, questions-egy, topic-comment-and-clefts, relative-illi | Egyptian SVO with wh in situ and topic-comment fronting; MSA verb-first news sentences and nominal sentences; subordinate clauses keep main-clause order [I]
g-case-system | msa-case-endings-recognition, inna-and-sisters, kaana-and-sisters, msa-adverbial-accusatives, formal-irab-production | No case in Egyptian; MSA case endings recognised at B1, produced in writing contexts at B2 and in formal speech at C1 (design choice: most educated natives drop them in speech) [I]
g-conditional-hypothesis | real-conditionals-egy, hypothetical-conditionals-egy | law or iza + perfect for real conditions (A2); law + kaan for unreal ones (B1) [I]
g-mood-intro | msa-verb-moods-recognition | No mood in Egyptian (the bare imperfect is not a subjunctive); MSA subjunctive and jussive recognised in print at B1 [I]
g-anteriority-past | past-perfect-kaan-egy | kaan + perfect or participle; MSA kaana qad + perfect (added in the migration) [I]
g-pronoun-system-extended | bitaa3-possession, msa-pronouns-demonstratives, msa-suffix-pronouns, questions-egy, demonstratives-egy | Possessive pronouns via bitaa3 + suffix (mine); demonstrative and interrogative pronouns; there are no adverbial pronouns of the en/y type [I]
g-relative-extended | indefinite-relative-clauses, msa-connectives-reading | Relatives after indefinite heads (no illi); MSA alladhi, allati and their forms; prepositions keep a resumptive suffix [I]
g-nonfinite-basic | bare-imperfect-uses, verbal-nouns-masdar, active-participles-egy | No infinitive: verb + bare imperfect, the masdar and participles fill the role [I]
g-reported-speech-basic | reported-speech-egy | 2aal inn + suffix; no tense back-shift [I]
g-negation-extended | negative-indefinites-egy, msa-negation-system | 7add, 7aaga, wala, abadan with negation; the MSA laa, lam, lan, maa, laysa, ghayr system (B2) [I]
g-passive | passive-it-egy, msa-passive-and-participles | Egyptian it-/in- passive; MSA internal passive and tamma + masdar [I]
g-counterfactual-past | hypothetical-conditionals-egy, msa-conditionals-concessive | law + kaan with kaan + ha-, kaan + perfect in the result; context decides present or past [I]
g-mood-full | msa-moods-in-writing, msa-negation-system | Subjunctive after an, li-, kay, lan; jussive after lam and the prohibitive laa, in MSA writing [I]
g-reported-speech-full | reported-speech-egy, msa-connectives-reading | Reported questions with iza/law and wh-words; MSA anna and reporting verbs in print; no tense shift [I]
g-future-anteriority | future-perfect-yikuun | ha-yikuun + perfect; MSA sa-yakuunu qad + perfect (added in the migration) [I]
g-causative | verb-forms-ii-to-x | Causative Forms II and IV (and khalla + verb in speech) [I]
g-information-structure | topic-comment-and-clefts, msa-sentence-types-reading, literary-msa-syntax | Topic-comment fronting with resumptive pronouns, clefts, ellipsis; VS against SV in MSA [I]
g-nonfinite-advanced | msa-passive-and-participles, hal-circumstantial, active-participles-egy | MSA active and passive participles; the circumstantial hal clause [I]
g-indefinites | negative-indefinites-egy, quantifiers-egy, indefinite-relative-clauses | 7add, 7aaga, ayy, kull, ba3d [I]
g-literary-forms | literary-msa-syntax, classical-arabic-recognition | Literary MSA syntax at C1; classical Arabic recognition only at C2 [I]
g-sequence-of-tenses | reported-speech-egy, time-clauses-lamma, msa-moods-in-writing | No back-shift: Arabic tense in subordinate clauses is relative to the main clause; the bare/bi- imperfect and the MSA moods are what agree across clauses [I]
g-formal-syntax | literary-msa-syntax, formal-irab-production, msa-adverbial-accusatives | Formal written word order, case-marked formal speech, accusative adverbials [I]
g-aspectual-periphrases | phase-verbs-egy, kaan-and-past-habits, lissa-duration-frequency-egy | ba2a, fiDil, ibtada, rigi3 + imperfect; 3ammaal; lissa [I]
g-nominal-style | verbal-nouns-masdar, news-msa-register, academic-lexicon | Masdar-heavy news and academic MSA [I]
p-segmental-inventory | emphatic-consonants, pharyngeals-ain-ha, khaa-and-ghayn, qaf-jim-and-interdentals, vowel-length, gemination, long-ee-oo-and-diphthongs, learned-words-keep-qaf, msa-standard-sounds | Emphatics, pharyngeals, back fricatives, Cairo correspondences, length and gemination [I]
p-sound-spelling | script-long-vowels, script-harakat, script-shadda-tanwin, script-hamza-seats, script-dagger-alif-and-wasla, script-special-shapes, script-egyptian-spelling, sun-and-moon-letters | Short vowels unwritten without harakat; hamza seats, ة ى, dagger alif and wasla; Egyptian read with Cairo values [I]
p-alphabet-script | script-arabic-basics, script-reading-direction, script-letters-set-1, script-letters-set-2, script-letters-set-3, script-dot-families, script-positional-forms, script-non-joining-letters, script-eastern-digits, script-handwriting-strokes, script-keyboard-input, script-reading-fluency, alphabet-and-spelling-aloud | The Arabic script track with the reading gate `script-reading-fluency` [V-doc `non-latin-foundation.md` §2.4]
p-prosody-word | word-stress-egy, vowel-length | Weight-based stress that moves with suffixes; phonemic length; no tone or pitch accent [I]
p-intonation | question-intonation, expressive-intonation, prosody-for-precision | Rising yes/no questions; wide pitch range for surprise and irony; focus [I]
p-connected-speech | sun-and-moon-letters, connected-speech-egy, fast-speech-egy, msa-reading-aloud-pausal, msa-news-reading-aloud | Article assimilation, vowel loss and helping vowels, pausal forms and wasla elision [I]
p-varieties | egyptian-regional-sounds, regional-accents | Sa'idi and Alexandrian from B2, Maghrebi and others at C2; recognition only [I]
r-address-system | polite-address-egy, greetings-politeness, names-titles-and-kunya | No grammatical T/V: hadritak, titles and kunya [I]
r-spoken-vs-written | two-arabics-diglossia, informal-messages, writing-ammiya-or-fusha, arabizi-chat | Diglossia is the core axis: Egyptian speech against MSA print from A1 [I]
r-register-levels | two-arabics-diglossia, formal-register, educated-spoken-arabic, register-switching, spoken-msa-on-tv | The continuum from street Egyptian through educated speech to MSA (Badawi 1973 [I]) [I]
r-informal-and-youth | arabizi-chat, informal-messages, strong-language-awareness, online-tone-and-register | Arabizi and chat writing; strong language recognition only at C1 [I]
v-variety-and-borrowing | loanwords-in-egyptian, egy-msa-word-pairs, code-switching-with-english, other-dialects-recognition | English, French, Italian and Turkish loans; Egyptian–MSA pairs; Levantine and Gulf recognised [I]
v-confusable-verbs | confusable-verbs-egy, false-friends | gaab/khad/wadda, saab/mishi/khalla, 2aal/itkallim/7aka (added in the migration); false friends by native language [I]
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, institutional-and-diplomatic-register | Forms, offices and government MSA [I]
specific | roots-and-patterns, weak-verbs-egy, word-building | Root-and-pattern morphology: roots, weak roots and word families
specific | msa-tense-markers-reading, msa-verb-conjugation, msa-numbers-reading, msa-spelling-rules | MSA forms beyond the domain rows: tense and negation markers in print, the full MSA paradigm, MSA number rules and MSA spelling (the second track of the dual design)
specific | msa-conditionals-concessive | MSA conditionals and concession (in addition to g-counterfactual-past)
specific | signs-and-print-vocab-msa, easy-news-vocab-msa | MSA print vocabulary for the reading track
specific | everyday-faith-formulas, occasion-formulas-egy, religious-occasions-register, quranic-echoes-recognition | Faith and occasion formulas used across religions, and Quranic echoes recognised
specific | hospitality-insistence, taboo-and-sensitive-topics | Culture-bound interaction: the offer-refuse-insist exchange and sensitive topics
specific | news-msa-register, spoken-msa-on-tv, pan-arab-dialect-mediation | Diglossia registers: news MSA, spoken MSA on TV and mediating across dialects
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Arabic bundle loaded by language code. The track (Egyptian, MSA, Both, Script) is in the
level tables above; it is an extra field for the bundle, like the can-do ids.

### A1 (78 concepts)

```concepts
script-arabic-basics | How Arabic script works | pronunciation | A1 | - | cando.a1.reading, cando.a1.writing, cando.a1.phonology | Arabic is an abjad written right to left in joined letters: consonants and long vowels are letters, short vowels are optional marks, and there are no capital letters
script-reading-direction | Right to left, numbers left to right | pronunciation | A1 | script-arabic-basics | cando.a1.reading, cando.a1.writing | Lines, pages and books run right to left; digits and Latin words inside Arabic text run left to right, so a mixed line is read in both directions
script-letters-set-1 | First letters: the most frequent | pronunciation | A1 | script-arabic-basics | cando.a1.reading, cando.a1.phonology | The ten most frequent letters first (ا ل م ن ي و ه ر ب ت), each met in a real word in the first lesson
script-letters-set-2 | Second letter set | pronunciation | A1 | script-letters-set-1 | cando.a1.reading, cando.a1.phonology | ك س ع د ف ق ح ج, including the first two sounds English lacks (ع and ح)
script-letters-set-3 | Third letter set | pronunciation | A1 | script-letters-set-2 | cando.a1.reading, cando.a1.phonology | The less frequent letters ش ص خ ط ز ث ذ ض غ ظ and the hamza ء, with each emphatic taught against its plain partner
script-dot-families | Letters told apart by dots | pronunciation | A1 | script-letters-set-1 | cando.a1.reading | One base shape carries different letters by the number and place of dots (ب ت ث ن ي, ج ح خ, د ذ, ر ز, س ش, ص ض, ط ظ, ع غ, ف ق); the main look-alike set for reading
script-positional-forms | Letter shapes by position | pronunciation | A1 | script-letters-set-1 | cando.a1.reading, cando.a1.writing | Each letter has isolated, initial, medial and final shapes; a few change a lot (ه ع غ ك ي), most only gain or lose a tail
script-non-joining-letters | Letters that do not join forward | pronunciation | A1 | script-positional-forms | cando.a1.reading, cando.a1.writing | ا د ذ ر ز و (and ة and ء) never join the next letter, so words break into pieces; learners must tell gaps inside a word from spaces between words
script-long-vowels | Long vowels and the weak letters | pronunciation | A1 | script-letters-set-1 | cando.a1.reading, cando.a1.phonology | ا و ي as the long vowels aa, uu, ii, the same و and ي as the consonants w and y, and alif maqsura ى at the end of words; long aa is usually written with ا, and the frequent exceptions are taught in `script-dagger-alif-and-wasla`
script-harakat | Short vowel marks (harakat) | pronunciation | A1 | script-long-vowels | cando.a1.reading, cando.a1.phonology | Fatha, kasra and damma for short a, i and u, and sukun for no vowel; shown as a reading aid during the script track and faded with mastery
script-shadda-tanwin | Shadda and tanwin | pronunciation | A1 | script-harakat | cando.a1.reading, cando.a1.phonology | Shadda marks a doubled consonant, which changes meaning; tanwin marks -an, -in and -un, met in MSA and in fixed everyday words such as shukran and ahlan
script-hamza-seats | Hamza and its seats | pronunciation | A1 | script-harakat | cando.a1.reading | The glottal stop hamza written on alif, waw, ya or the line, and alif madda; read at A1, with the hamza often left off in everyday writing (accepted)
script-dagger-alif-and-wasla | Dagger alif and the elided alif (wasla) | pronunciation | A1 | script-long-vowels, script-hamza-seats | cando.a1.reading, cando.a1.phonology | The long aa that is not written with ا in a few very frequent words (dagger alif, a small superscript alif in vowelled text: هذا, هذه, ذلك, لكن, الله, هؤلاء as labels), and hamzat al-wasl (ٱ): the vowel of the article and the initial i- of ابن, اسم, اثنان, of Forms VII–X and their verbal nouns and of many imperatives drops after a preceding word, unlike hamzat al-qat' (أ إ), which is always said
script-special-shapes | Ta marbuta, alif maqsura and lam-alif | pronunciation | A1 | script-positional-forms | cando.a1.reading | ة (the feminine ending said -a, or -it before a following noun or suffix), ى at the end of a word, and the required ligature لا
script-eastern-digits | Arabic-Indic digits | pronunciation | A1 | script-reading-direction | cando.a1.reading, cando.a1.mediation | The digits ٠١٢٣٤٥٦٧٨٩, used in Egypt on prices, number plates, buses and forms alongside 0 to 9; numbers are read left to right
script-handwriting-strokes | Writing the letters | pronunciation | A1 | script-positional-forms, script-dot-families | cando.a1.writing | Tracing each letter right to left, body first and dots and marks last, then joined forms in short words; practised by finger tracing
script-keyboard-input | Typing Arabic | pronunciation | A1 | script-positional-forms | cando.a1.writing, cando.a1.online | The iOS Arabic keyboard (the system joins letters automatically), harakat optional; Arabizi accepted in chat-style tasks
script-reading-fluency | Reading without transliteration | pronunciation | A1 | script-non-joining-letters, script-dot-families, script-shadda-tanwin, script-special-shapes, script-dagger-alif-and-wasla | cando.a1.reading, cando.a1.mediation | Decoding signs, menus, prices and short captions without the transliteration layer; the checkpoint where transliteration switches off by default and harakat begin to thin
alphabet-and-spelling-aloud | Letter names and spelling aloud | pronunciation | A1 | script-letters-set-3 | cando.a1.phonology, cando.a1.writing | The letter names (alif, ba, ta …) and the usual alphabet order, spelling a name aloud, and writing foreign names in Arabic letters
emphatic-consonants | Emphatic consonants | pronunciation | A1 | script-letters-set-3 | cando.a1.phonology, cando.a1.listening | ص ض ط ظ are said with the tongue root pulled back, which darkens neighbouring vowels; practised in minimal pairs against س د ت and ز
pharyngeals-ain-ha | The sounds of ع and ح | pronunciation | A1 | script-letters-set-2 | cando.a1.phonology, cando.a1.listening | The voiced pharyngeal ع and the voiceless ح, contrasted with hamza and ه in very frequent words
khaa-and-ghayn | The sounds of خ and غ | pronunciation | A1 | script-letters-set-3 | cando.a1.phonology | The back fricatives خ (as in Scottish loch) and غ (a gargled r), against ك, ق and ر
qaf-jim-and-interdentals | Cairo sounds for ق ج ث ذ ظ | pronunciation | A1 | script-letters-set-2 | cando.a1.phonology, cando.a1.listening | In Cairo speech ق is usually a glottal stop and ج is g; ث is t in everyday words and s in learned ones, ذ is d or z, and ظ is an emphatic d in everyday words and an emphatic z in learned ones (`learned-words-keep-qaf`); MSA reading keeps q, th and dh, with Egyptian g for ج accepted
script-egyptian-spelling | How Egyptian is written | pronunciation | A1 | script-letters-set-3, qaf-jim-and-interdentals | cando.a1.reading, cando.a1.listening, cando.a1.phonology | Egyptian is written with the same letters but read with Cairo sounds (ق often a glottal stop, ج as g, ث and ذ as t, s, d or z); colloquial spelling has no fixed standard, so common variants are shown and accepted
vowel-length | Short and long vowels | pronunciation | A1 | script-long-vowels | cando.a1.phonology | Long and short vowels change meaning; in Egyptian a long vowel is kept only in a stressed syllable, so it shortens when a suffix moves the stress away and before two consonants, and the same word can sound shorter in a phrase
long-ee-oo-and-diphthongs | Egyptian ee and oo against MSA ay and aw | pronunciation | A1 | script-long-vowels | cando.a1.phonology, cando.a1.reading | The same written ي and و after fatha are read as long ee and oo in Egyptian speech and as the diphthongs ay and aw in MSA reading; both are accepted in their track
gemination | Doubled consonants | pronunciation | A1 | script-shadda-tanwin | cando.a1.phonology | Holding a doubled (shadda) consonant longer; doubling changes meaning and verb form
nominal-sentences-egy | Sentences without is | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Present-tense is and are are not said: subject plus adjective, noun or place
pronouns-egy | Personal pronouns | grammar | A1 | - | cando.a1.grammar | ana, inta, inti, huwwa, hiyya, ihna, intu, humma; you is different for a man, a woman and a group
noun-gender | Masculine and feminine nouns | grammar | A1 | - | cando.a1.grammar | Most feminine nouns end in ta marbuta (-a); a few frequent ones are feminine without it
definite-article-il | The article il- | grammar | A1 | noun-gender | cando.a1.grammar | One article for every noun, written ال, said il- in Egyptian and al- in MSA reading
sun-and-moon-letters | The article before sun and moon letters | pronunciation | A1 | definite-article-il | cando.a1.phonology | The l of the article merges into a following sun letter (ت ث د ذ ر ز س ش ص ض ط ظ ل ن, 14 letters) and is kept before the moon letters; in Cairo speech it also commonly merges into ج (said g) and optionally into ك and ق; written ال either way
adjective-agreement | Adjectives after the noun | grammar | A1 | definite-article-il | cando.a1.grammar | The adjective follows the noun and agrees in gender, number and definiteness
nisba-adjectives | Nisba adjectives (-i, -iyya) | grammar | A1 | noun-gender, adjective-agreement | cando.a1.grammar, cando.a1.speaking | The relational ending -i / -iyya (plural -iyyiin, MSA -iyyuun) that makes nationality, origin and many everyday adjectives from nouns and place names; needed for saying where you are from
possessive-suffixes-egy | My, your, his: suffixes | grammar | A1 | pronouns-egy | cando.a1.grammar | Possession by suffix (-i, -ak, -ik, -u, -ha, -na, -ku, -hum), with ta marbuta said -it before a suffix
idafa-construct | Noun plus noun possession (idafa) | grammar | A1 | definite-article-il, possessive-suffixes-egy | cando.a1.grammar, cando.a1.reading | Two nouns side by side for the X of Y, only the last taking the article; shared by both tracks and very frequent on signs
bitaa3-possession | The possessive bitaa3 | grammar | A1 | idafa-construct | cando.a1.grammar, cando.a1.speaking | بتاع, بتاعة, بتوع after the noun for mine, yours and whose; very frequent in Cairo speech and absent from MSA
demonstratives-egy | This and that: da, di, dool | grammar | A1 | adjective-agreement | cando.a1.grammar | ده, دي, دول after a noun that takes the article, or alone; MSA hadha comes at A2 for reading
plurals-sound-and-broken | Plurals | grammar | A1 | noun-gender | cando.a1.grammar | Sound plurals in -iin and -aat and broken (internal) plurals, learnt with each noun from the start
prepositions-with-suffixes | Prepositions with pronoun suffixes | grammar | A1 | possessive-suffixes-egy | cando.a1.grammar | في, على, من, لـ, مع and عند with suffixes, and their Egyptian shapes
present-tense-egy | The present with bi- | grammar | A1 | pronouns-egy | cando.a1.grammar, cando.a1.speaking | The imperfect prefixes (a-, ti-, yi-, ni-) with bi- for what you do now or usually
past-tense-egy | The past | grammar | A1 | pronouns-egy | cando.a1.grammar, cando.a1.speaking | Perfect suffixes for completed actions (katab, katabt, katabit, katabna)
future-ha-egy | The future with ha- | grammar | A1 | present-tense-egy | cando.a1.grammar | ha- (also heard as 7a-) plus the imperfect for plans and the future
negation-mish-ma-sh | Negation: mish and ma…sh | grammar | A1 | present-tense-egy, past-tense-egy | cando.a1.grammar | مش for nouns, adjectives, participles and the future; ما…ش around verbs and some prepositions
questions-egy | Question words in place | grammar | A1 | nominal-sentences-egy | cando.a1.grammar, cando.a1.interaction | إيه, مين, فين, إمتى, ليه, إزاي, كام, أنهي, usually left where the answer would go rather than moved to the front
question-intonation | Questions by intonation | pronunciation | A1 | questions-egy | cando.a1.phonology, cando.a1.interaction | Egyptian yes/no questions keep statement order and rise at the end; written MSA adds hal
having-3and-ma3a | Having: 3and, ma3a, li | grammar | A1 | prepositions-with-suffixes | cando.a1.grammar, cando.a1.speaking | There is no verb have: عندي for owning, معايا for having on you, ليّا for relatives and what is owed
fiih-there-is | There is: fiih and mafiish | grammar | A1 | nominal-sentences-egy | cando.a1.grammar, cando.a1.interaction | فيه for there is and there are, مفيش for there is not (taught as a chunk first and explained later by `negation-mish-ma-sh`)
imperative-egy | Commands | grammar | A1 | present-tense-egy | cando.a1.grammar, cando.a1.interaction | Command forms for a man, a woman and a group, and the polite wrappers law samaht and min fadlak; and the frequent irregular imperatives ta3aala, haat, khud, kul and iddi
bare-imperfect-uses | The bare imperfect | grammar | A1 | present-tense-egy | cando.a1.grammar | The imperfect without bi- after 3aayiz, mumkin, laazim and the other modals, after 3ashaan (purpose) and 2abl ma, and in suggestions, contrasted with the bi- imperfect from the start (re-levelled from B1 to A1 on 9 December 2026)
wanting-and-can-egy | Want, need and can | grammar | A1 | present-tense-egy, bare-imperfect-uses | cando.a1.grammar, cando.a1.speaking | عايز, عايزة, عايزين with a noun or verb, ممكن for can and may I, لازم for must
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Core high-frequency words for people, objects and daily life, in their Egyptian forms, with the MSA word shown where it differs
numbers-0-to-100 | Numbers 0 to 100 | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Egyptian number forms (wa7id, itneen, talaata …, the -taashar teens, the tens), with Arabic-Indic digits; MSA number words recognised in print; the duals of time units (yomeen, sa3teen) are met as chunks, and the dual itself is taught at A2 (`dual-forms`)
quantifiers-egy | Quantifiers: kull, ba3d, shwayya, kitiir | grammar | A1 | definite-article-il, numbers-0-to-100 | cando.a1.grammar, cando.a1.interaction | kull (every, all of), ba3d (some of), shwayya (a little), kitiir (a lot), kaam (how many) and khaalis/abadan as intensifiers, with the article and number rules each one takes
numbers-time | Prices, times and dates | vocabulary | A1 | numbers-0-to-100 | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Prices in pounds and piastres, telling the time with is-saa3a, wi-nuss and wi-rub3 and illa, and dates
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Family words, including the separate words for uncles and aunts on the mother's and the father's side
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Everyday Egyptian food and drink (ful, koshari, 3eesh for bread, shaay, ahwa) and the MSA menu words
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects in a flat
colors-vocab | Colours | vocabulary | A1 | adjective-agreement | cando.a1.vocabulary | Colour words and their masculine, feminine and plural forms
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and saying where it hurts
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes, with the loans Egyptians use
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Heat, cold, sun, wind and the rare rain
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Street, metro, pharmacy, mosque, church, market, kiosk and other public places
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, prepositions-with-suffixes | cando.a1.vocabulary, cando.a1.interaction | Right, left, straight on, near and far, and landmarks as Cairenes give directions
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs and their feminine forms
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days of the week, the month names used in Egypt (the European-derived names; the Levantine names and Hijri months recognised) and seasons
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | present-tense-egy, past-tense-egy | cando.a1.vocabulary | The most frequent verbs, learnt by their past and present stems
signs-and-print-vocab-msa | Words on signs and menus | vocabulary | A1 | script-reading-fluency | cando.a1.vocabulary, cando.a1.reading, cando.a1.mediation | The MSA words of public print: entrance, exit, open, closed, no entry, pull, push, prices and menu headings; read, not spoken
likes-and-dislikes | Likes and dislikes | phrasing | A1 | present-tense-egy | cando.a1.speaking | بحب, مش بحب, عاجبني and agreeing with kamaan
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, wanting-and-can-egy, questions-egy | cando.a1.interaction, cando.a1.speaking | Buying at a kiosk, shop or market, asking the price, friendly bargaining, paying cash or by phone wallet
simple-online-posts | Simple online posts | phrasing | A1 | past-tense-egy, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post or comment about what you did or liked, in Arabic script or in Arabizi as many Egyptians type
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time, signs-and-print-vocab-msa | cando.a1.mediation, cando.a1.listening | Passing on a price, time, platform, name or the gist of a sign to someone else
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Greetings and their set replies (ahlan, ahlan biik; sabaa7 il-kheer, sabaa7 in-nuur; as-salaamu 3aleekum), thanks and apologies
introducing-yourself | Introducing yourself | phrasing | A1 | nominal-sentences-egy, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, where you are from, what you do and the questions people ask early (family, work, where you live)
everyday-faith-formulas | Inshallah and other everyday formulas | phrasing | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | The formulas every Egyptian uses whatever their faith: inshallah, alhamdulillah, mashallah, ya rabb, and their social meanings (hope, polite maybe, thanks, admiring without envy)
two-arabics-diglossia | Two kinds of Arabic | register | A1 | - | cando.a1.reading, cando.a1.listening, cando.a1.mediation | Egyptians speak Egyptian Arabic and read and write MSA for news, signs and forms; the learner speaks Egyptian, reads MSA, and is told which one each card uses
polite-address-egy | Polite address: hadritak and titles | register | A1 | pronouns-egy, greetings-politeness | cando.a1.interaction | حضرتك for polite you, and the address terms ya ustaaz, ya madaam, ya 7agg, ya basha, ya ganaab; the learner uses hadritak with strangers and elders
```

### A2 (52 concepts)

```concepts
word-stress-egy | Word stress in Egyptian | pronunciation | A2 | vowel-length | cando.a2.phonology | Cairene stress falls on a heavy final syllable (CVVC, CVCC), otherwise on a heavy penult, otherwise on the penult or antepenult by the Cairene counting rule, and moves when suffixes are added; it differs from MSA and Levantine stress in some word shapes
connected-speech-egy | Connected speech | pronunciation | A2 | word-stress-egy, sun-and-moon-letters | cando.a2.phonology, cando.a2.listening | Dropped short vowels, the article and prepositions running into the next word, and helping vowels between consonant clusters
learned-words-keep-qaf | Learned words keep q | pronunciation | A2 | qaf-jim-and-interdentals | cando.a2.phonology, cando.a2.listening | Egyptians say q (and often th as s, dh as z) in words from MSA, religion and the news, while keeping the glottal stop in everyday words; both habits are taught
active-participles-egy | Active participles as verbs | grammar | A2 | present-tense-egy | cando.a2.grammar, cando.a2.speaking | Participles such as raayi7, 3aarif, saakin and 3ayiz used as present states and recent results, agreeing in gender and number
kaan-and-past-habits | kaan for past states and habits | grammar | A2 | past-tense-egy, present-tense-egy | cando.a2.grammar, cando.a2.speaking | كان with a noun, adjective or bi- verb for was, used to and was doing; 3ammaal for something going on and on
lissa-duration-frequency-egy | Still, not yet, for how long and how often | grammar | A2 | active-participles-egy, negation-mish-ma-sh, numbers-time | cando.a2.grammar, cando.a2.speaking | lissa (still, not yet, just now), khalaas (already, done), ba2aa-li and min for duration, and the frequency words kull, marra, daayman, saa3aat and abadan
manner-adverbs-egy | Manner and degree adverbs | grammar | A2 | adjective-agreement, prepositions-with-suffixes | cando.a2.grammar, cando.a2.speaking | How Egyptian says how and how much: bi- + noun for manner, a masculine adjective after the verb as an adverb, kida and izzaay, and the degree words awi and giddan; MSA -an adverbs recognised in print (produced at B2 in msa-adverbial-accusatives)
object-suffixes-egy | Object pronouns on verbs | grammar | A2 | possessive-suffixes-egy, negation-mish-ma-sh | cando.a2.grammar | Object suffixes on verbs and the stress shift and -sh they cause in the negative
negative-indefinites-egy | Nobody, nothing, never | grammar | A2 | negation-mish-ma-sh, fiih-there-is | cando.a2.grammar | Negative indefinites built from the negation plus 7add, 7aaga, wala, abadan and khaalis, and wala for not even and neither nor
indirect-object-li | To me, for him: -li and -lu | grammar | A2 | object-suffixes-egy | cando.a2.grammar | The indirect-object suffixes -li, -lak, -lu attached to the verb, and two objects on one verb
reflexive-and-reciprocal | Reflexive nafs and reciprocal ba3d | grammar | A2 | possessive-suffixes-egy, object-suffixes-egy | cando.a2.grammar | nafs- with a suffix for myself, yourself and the same, and ba3d (Egyptian ba3d, MSA ba3duhum ba3dan) for each other; the reflexive and reciprocal verb forms come at B1
comparatives-and-elatives | Comparing: akbar, a7san | grammar | A2 | adjective-agreement | cando.a2.grammar | The af3al pattern for bigger, better and the most, with min for than; shared by both tracks; the MSA feminine elative fu3laa (kubraa, uulaa) is recognised in print at A2 and produced in formal writing at B2
similarity-and-equality | Like, the same as, as … as | grammar | A2 | comparatives-and-elatives | cando.a2.grammar, cando.a2.speaking | zayy and zayy ma for like and as, nafs il- for the same, and the MSA forms mithl and ka- recognised in print
relative-illi | Relative clauses with illi | grammar | A2 | demonstratives-egy | cando.a2.grammar | اللي for who, which and that, with a pronoun left in the clause; MSA alladhi and allati are recognised at B1
roots-and-patterns | Roots and patterns | grammar | A2 | plurals-sound-and-broken, past-tense-egy | cando.a2.grammar, cando.a2.vocabulary | Most words are built from a three-consonant root on a pattern (k-t-b: katab, kitaab, maktab, kaatib); recognising the root unlocks families of words in both tracks
weak-verbs-egy | Hollow, defective and doubled verbs | grammar | A2 | past-tense-egy, present-tense-egy | cando.a2.grammar | Very frequent verbs whose root has w, y or a doubled letter (shaaf, mishi, 7abb) and their stem changes
modals-extended-egy | Should, might, I wish | grammar | A2 | wanting-and-can-egy, bare-imperfect-uses | cando.a2.grammar | il-mafruud for should, yimkin for maybe, ya reet for I wish, and the modal phrases with the bare imperfect
prohibitions-and-lets-egy | Do not, no smoking and let us | grammar | A2 | imperative-egy, negation-mish-ma-sh, bare-imperfect-uses | cando.a2.interaction, cando.a2.grammar, cando.a2.reading | The negative imperative ma-ti-…-sh, balaash, mamnuu3 on signs (MSA mamnuu3 and la + jussive recognised), and the hortatives yalla and khalliina with the bare imperfect
time-clauses-lamma | When, before, after | grammar | A2 | past-tense-egy, bare-imperfect-uses | cando.a2.grammar | لما, قبل ما and بعد ما with the right verb form
real-conditionals-egy | If: law and iza | grammar | A2 | past-tense-egy | cando.a2.grammar | Real conditions with law or iza and the past tense in the if-clause
dual-forms | Two of something: the dual | grammar | A2 | plurals-sound-and-broken | cando.a2.grammar | -een in Egyptian (-aan and -ayn in MSA) for two of a noun, used instead of the number two
collective-and-unit-nouns | Collective and unit nouns | grammar | A2 | plurals-sound-and-broken, noun-gender | cando.a2.grammar, cando.a2.vocabulary | Collectives for produce, animals and materials (the kind in general) and the unit noun in -a for one of them, with its own plural for counting; frequent in food shopping
number-noun-agreement | Counting nouns | grammar | A2 | dual-forms, numbers-0-to-100 | cando.a2.grammar | Three to ten take a plural noun (talat kutub), eleven and up take a singular (7idaashar kitaab); the full MSA rules are recognised later
msa-sentence-types-reading | Reading MSA sentences | grammar | A2 | nominal-sentences-egy, script-reading-fluency | cando.a2.reading, cando.a2.grammar | MSA sentences in print: verb-first news sentences, nominal sentences and laysa; read at A2 with verb-first order rebuilt from tiles, and written in short formal notes from B1
msa-reading-aloud-pausal | Reading MSA aloud: pausal forms | pronunciation | A2 | script-reading-fluency, msa-sentence-types-reading | cando.a2.phonology, cando.a2.reading | Reading print aloud without case endings at a pause (the everyday way), with the wasla vowel elided across words; MSA q, th and dh are modelled, and Egyptian values are accepted until `msa-standard-sounds` (B1)
msa-pronouns-demonstratives | MSA pronouns and this and that | grammar | A2 | pronouns-egy, demonstratives-egy | cando.a2.reading, cando.a2.grammar | huwa, hiya, nahnu, antum, hum and hadha, hadhihi, dhalika, tilka, placed before the noun as in print; recognised in print, then chosen and typed for a given noun
msa-suffix-pronouns | MSA pronoun suffixes in print | grammar | A2 | msa-pronouns-demonstratives, possessive-suffixes-egy | cando.a2.reading, cando.a2.grammar | The MSA possessive and object suffixes (-ii, object -nii, -ka, -ki, -hu, -haa, -naa, -kum, -hum, -humaa, -hunna) and how each differs from its Egyptian partner; recognised in print, then chosen and typed on a given noun, verb or preposition
msa-tense-markers-reading | MSA tense words: sa-, lam, lan, qad | grammar | A2 | future-ha-egy, negation-mish-ma-sh, msa-sentence-types-reading | cando.a2.reading, cando.a2.grammar | The markers that tell time and negation in print: sa- and sawfa (will), lam (did not), lan (will not), qad (has, may), ma and la; recognised in print, then chosen for a given time and polarity
msa-questions-reading | MSA question words in print | grammar | A2 | questions-egy, msa-sentence-types-reading | cando.a2.reading, cando.a2.grammar | hal and a- for yes/no questions and the MSA question words (maadhaa, maa, man, ayna, mataa, kayfa, kam, limaadhaa, ayy), fronted as in print, each linked to its Egyptian pair; recognised in print, then built from tiles
shopping-money-vocab | Shopping and money | vocabulary | A2 | - | cando.a2.vocabulary, cando.a2.interaction | Prices, change, sizes, returns, phone wallets and receipts
big-numbers-ordinals-fractions | Hundreds, thousands, ordinals and fractions | vocabulary | A2 | numbers-0-to-100, numbers-time | cando.a2.vocabulary, cando.a2.interaction | miyya, miteen and the hundreds, alf and alfeen, malyoon; ordinals (awwil, taani, taalit) and fractions (nuss, rub3, tilt), for prices, floors, dates and phone numbers
travel-transport-vocab | Travel and transport | vocabulary | A2 | - | cando.a2.vocabulary, cando.a2.interaction | Metro, microbus, taxi and ride apps, trains, tickets and stations
health-vocab | Health | vocabulary | A2 | - | cando.a2.vocabulary | Symptoms, the pharmacy and the doctor
daily-routine-vocab | Daily routine | vocabulary | A2 | - | cando.a2.vocabulary | Getting up, meals, work, prayer times as part of the day, evenings out and sleep
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football first (league and national team), films, music, outings and cafés
describing-people | Describing people | vocabulary | A2 | - | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Emotions and states, many as participles and adjectives
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | The Nile, the sea, the desert, the seasons and common animals
egy-msa-word-pairs | Egyptian and MSA word pairs | vocabulary | A2 | everyday-vocab, two-arabics-diglossia | cando.a2.vocabulary, cando.a2.reading, cando.a2.listening | The everyday words that differ between the tracks (3aayiz/uriidu, dilwa2ti/al-aan, izzay/kayfa, kwayyis/jayyid, feen/ayna), learnt as pairs so reading and speaking reinforce each other
loanwords-in-egyptian | Loanwords in Egyptian | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.listening | Everyday words from English, French, Italian and Turkish (and their Egyptian sounds and plurals), and English terms in tech and office talk
everyday-connectors | Everyday connectors | phrasing | A2 | time-clauses-lamma | cando.a2.writing, cando.a2.speaking | wi, bass, 3ashaan, ba3deen, 3ala fikra and their MSA reading equivalents wa, lakin, li-anna, thumma
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | modals-extended-egy, future-ha-egy | cando.a2.interaction | Inviting, suggesting a time, accepting, and saying no politely, often with inshallah
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Delivery and ride apps, phone-wallet payments and app messages, many in Egyptian Arabic with English words
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation | Passing on the main point of a short message, announcement or MSA notice in Egyptian
group-task-language | Group task language | phrasing | A2 | modals-extended-egy | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting and agreeing in a small group
hospitality-insistence | Hospitality and polite insisting | phrasing | A2 | imperative-egy, polite-address-egy | cando.a2.interaction | itfaddal, the offer-refuse-insist exchange, and how to accept or decline food and help gracefully
occasion-formulas-egy | Formulas for everyday occasions | phrasing | A2 | everyday-faith-formulas, greetings-politeness | cando.a2.interaction, cando.a2.online | The fixed wish and its fixed reply for everyday moments: after a meal, a shower or haircut, something new bought, an illness, a return from travel, good news; learnt as pairs
polite-requests | Polite requests | register | A2 | imperative-egy, wanting-and-can-egy | cando.a2.interaction | law samaht, min fadlak, mumkin with hadritak, and softening with ma3lesh and baraaha
names-titles-and-kunya | Names, titles and kunya | register | A2 | polite-address-egy | cando.a2.interaction | How Arabic names are built (given name, father, grandfather, family), kunya (umm X, abu X), titles (doktoor, bashmuhandis, ustaaz, 7agg) and nicknames, and which to use for whom
informal-messages | Informal messages | register | A2 | simple-online-posts | cando.a2.writing, cando.a2.online | Messages as Egyptians really write them: colloquial in Arabic script, with free spellings, English words and emoji
arabizi-chat | Arabizi | register | A2 | informal-messages, script-egyptian-spelling | cando.a2.online, cando.a2.reading | Arabic in Latin letters with digits for missing sounds (2 hamza, 3 ain, 5 kha, 7 ha), read and accepted in chat-style tasks; converted to Arabic script for feedback
taboo-and-sensitive-topics | Sensitive topics and taboos | register | A2 | everyday-faith-formulas, polite-address-egy | cando.a2.interaction, cando.a2.online | What not to joke about or ask early (religion, politics, income, a woman's family), praise with mashallah to avoid the evil eye, the left hand and the shoe, and why swearing is held back until C1
```

### B1 (40 concepts)

```concepts
msa-standard-sounds | MSA pronunciation | pronunciation | B1 | learned-words-keep-qaf, msa-reading-aloud-pausal | cando.b1.phonology | q, th, dh, the emphatic dh and the j of MSA (Egyptian g accepted), and MSA word stress, for reading aloud and formal speech
fast-speech-egy | Fast speech and film dialogue | pronunciation | B1 | connected-speech-egy | cando.b1.phonology, cando.b1.listening | Heavy vowel loss, contractions and run-together phrases in films, series and street talk
hypothetical-conditionals-egy | Unreal conditions | grammar | B1 | real-conditionals-egy, kaan-and-past-habits | cando.b1.grammar | law with kaan for what would happen or would have happened
past-perfect-kaan-egy | The past before the past | grammar | B1 | kaan-and-past-habits, active-participles-egy | cando.b1.grammar, cando.b1.speaking | kaan + perfect and kaan + active participle for an event before a past reference point (had done, had already eaten); MSA kaana qad + perfect recognised in print
reported-speech-egy | Reported speech | grammar | B1 | relative-illi, past-tense-egy, possessive-suffixes-egy | cando.b1.grammar | 2aal inn, the complement inn with suffixes, and reported questions with iza
indefinite-relative-clauses | Relative clauses without a relative word | grammar | B1 | relative-illi | cando.b1.grammar, cando.b1.reading | After an indefinite noun Arabic uses no relative word (no illi, no alladhi), only the clause with its returning pronoun; both tracks
topic-comment-and-clefts | Topic first, then comment; clefts | grammar | B1 | relative-illi, object-suffixes-egy | cando.b1.grammar, cando.b1.speaking | Fronting a topic and picking it up with a pronoun suffix, the cleft with a pronoun plus illi (it was X who), emphatic independent pronouns, and MSA ammaa … fa- recognised; and spoken ellipsis and reference across sentences: answering with the bare verb or participle, gapping after wi and bass, and picking up a referent with a suffix in the next sentence
passive-it-egy | Passives with it- and in- | grammar | B1 | roots-and-patterns | cando.b1.grammar | The it- and in- verb forms for passive and change of state
verb-forms-ii-to-x | Verb forms II to X | grammar | B1 | roots-and-patterns, weak-verbs-egy | cando.b1.grammar, cando.b1.vocabulary | What each derived pattern adds (causative, reciprocal, reflexive, asking for), in Egyptian speech and MSA print
verbal-nouns-masdar | Verbal nouns (masdar) | grammar | B1 | roots-and-patterns | cando.b1.grammar, cando.b1.reading | The noun of each verb pattern, very frequent in MSA headlines and formal speech
phase-verbs-egy | Begin, keep on, become, go back to | grammar | B1 | kaan-and-past-habits, bare-imperfect-uses | cando.b1.grammar, cando.b1.speaking | Phase and auxiliary verbs with an imperfect: ba2a (became, started to), fidil (kept on), ibtada (began), rigi3 (did again), 2a3ad (stayed doing), and the MSA aspectual verbs recognised
msa-case-endings-recognition | MSA case endings (recognition) | grammar | B1 | msa-sentence-types-reading, script-shadda-tanwin | cando.b1.reading, cando.b1.grammar | The case and mood endings of fully vowelled text (-u, -a, -i, tanwin, -uuna/-iina, -aani/-ayni) recognised when read or heard in news; recognition only
msa-verb-moods-recognition | MSA verb moods (recognition) | grammar | B1 | msa-tense-markers-reading | cando.b1.reading, cando.b1.grammar | The subjunctive after an and lan and the jussive after lam and la recognised in print; recognition only
msa-verb-conjugation | MSA verb conjugation | grammar | B1 | msa-tense-markers-reading, msa-suffix-pronouns, weak-verbs-egy | cando.b1.writing, cando.b1.reading, cando.b1.grammar | The full MSA perfect and imperfect, including the dual, the feminine plural and the indicative -uuna, with weak and hamzated verbs; needed to read print and to write short formal texts
msa-spelling-rules | Writing MSA correctly | grammar | B1 | script-hamza-seats, msa-sentence-types-reading | cando.b1.writing | The spelling rules a writer needs: hamza seat choice, ة against ت, ى against ا, the silent alif after plural verbs, tanwin alif, and Arabic punctuation ، ؛ ؟; typed in formal-writing items (re-filed from pronunciation to grammar on 9 December 2026)
nonhuman-plural-agreement | Agreement with non-human plurals | grammar | B1 | adjective-agreement, plurals-sound-and-broken | cando.b1.grammar, cando.b1.reading | In MSA non-human plurals take feminine singular agreement; Egyptian often uses plural agreement; both are read and accepted in their track
msa-connectives-reading | MSA relatives and that-clauses | grammar | B1 | msa-pronouns-demonstratives, reported-speech-egy | cando.b1.reading, cando.b1.grammar, cando.b1.writing | alladhi, allati, alladhina, anna, inna, li-anna and hatta in print and short formal writing
msa-numbers-reading | Numbers in MSA print | grammar | B1 | number-noun-agreement, msa-case-endings-recognition | cando.b1.reading | Reading numbers, dates, percentages and years in news; the reversed gender of 3 to 10 recognised
work-and-study-vocab | Work and study | vocabulary | B1 | - | cando.b1.vocabulary | Office life, university, exams and job hunting
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.online | Apps, phones and online services, many as English loans in Egyptian
housing-vocab | Housing | vocabulary | B1 | - | cando.b1.vocabulary | Renting, landlords, the doorman (bawwaab) and building life
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary, cando.b1.reading | Banks, ID cards, forms and offices, where the forms are in MSA
false-friends | False friends | vocabulary | B1 | loanwords-in-egyptian | cando.b1.vocabulary | Loanwords with Egyptian meanings and Arabic words that look like cognates, keyed by native language
confusable-verbs-egy | Verbs learners confuse | vocabulary | B1 | common-verbs, weak-verbs-egy | cando.b1.vocabulary | Verb sets learners confuse: bring, take and take somewhere (gaab, khad, wadda); leave (saab, mishi, khalla); say, speak and tell (2aal, itkallim, 7aka); see and look (shaaf, baSS); the MSA pair shown where it differs
easy-news-vocab-msa | Core news words | vocabulary | B1 | msa-sentence-types-reading, verbal-nouns-masdar | cando.b1.vocabulary, cando.b1.reading, cando.b1.listening | The few hundred MSA words that carry most headlines (announce, government, ministry, president, agreement, price, rise)
spoken-fillers | Spoken fillers | phrasing | B1 | active-participles-egy | cando.b1.speaking, cando.b1.interaction | ya3ni, ba2a, ya3am, tab, khalaas and maa as natives use them
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent Egyptian idioms, attested in Okiri captions
sequencing-a-story | Sequencing a story | phrasing | B1 | time-clauses-lamma | cando.b1.speaking, cando.b1.writing | il-awwil, ba3deen, wi ba3d kida and fi il-aakhir with past forms
expressing-opinion | Expressing opinion | phrasing | B1 | reported-speech-egy | cando.b1.speaking | ana shaayif inn, fi ra2yi and a3taqid in formal speech
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.writing | 3ashaan, 3ashaan kida, bi-sabab and li-anna
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem at a shop, office or with a landlord
hopes-plans-ambitions | Hopes plans ambitions | phrasing | B1 | hypothetical-conditionals-egy | cando.b1.speaking | nifsi, naawi and ya reet for wishes and plans
online-comments-and-replies | Online comments and replies | phrasing | B1 | arabizi-chat | cando.b1.online | Comment-section Egyptian, in Arabic script and Arabizi
summarising-a-short-text | Summarising a short text | phrasing | B1 | easy-news-vocab-msa, reported-speech-egy | cando.b1.mediation, cando.b1.reading | Passing on the gist of an MSA article in Egyptian
checking-understanding | Checking understanding | phrasing | B1 | reported-speech-egy | cando.b1.interaction, cando.b1.mediation | ya3ni …? and repeating back
informal-go-between | Informal go between | phrasing | B1 | reported-speech-egy | cando.b1.mediation | Relaying between an Egyptian speaker and someone else
formal-register | Formal register | register | B1 | msa-connectives-reading, polite-address-egy, msa-verb-conjugation | cando.b1.writing, cando.b1.interaction | Short formal writing in MSA (emails, forms, notices) and polite formal speech in Egyptian with MSA words
writing-ammiya-or-fusha | When Egyptians write which Arabic | register | B1 | two-arabics-diglossia, informal-messages | cando.b1.writing, cando.b1.online, cando.b1.reading | Colloquial in chats, social media, ads and some fiction; MSA in news, forms, books and formal letters; what each choice signals
code-switching-with-english | English in Egyptian speech | register | B1 | loanwords-in-egyptian, writing-ammiya-or-fusha | cando.b1.interaction, cando.b1.online | How educated Cairenes mix English words and phrases into Egyptian at work, in tech and online, what it signals, and when to keep it out (elders, formal settings)
religious-occasions-register | Religious occasions and respect | register | B1 | everyday-faith-formulas | cando.b1.interaction | Greetings and replies for Ramadan, the two Eids and Coptic Christmas and Easter, condolence formulas, and when a learner uses them; no faith is assumed
```

### B2 (30 concepts)

```concepts
msa-news-reading-aloud | Reading news aloud | pronunciation | B2 | msa-standard-sounds, msa-case-endings-recognition | cando.b2.phonology, cando.b2.speaking | Reading a news item aloud as broadcasters do: case endings where they matter, pausal forms elsewhere
egyptian-regional-sounds | Regional Egyptian sounds | pronunciation | B2 | fast-speech-egy | cando.b2.phonology, cando.b2.listening | Upper Egyptian (Sa'idi) g for ق and other features, and Alexandrian speech, recognised without being marked wrong; recognition only
msa-moods-in-writing | MSA moods in writing | grammar | B2 | msa-verb-moods-recognition, msa-verb-conjugation, msa-spelling-rules | cando.b2.grammar, cando.b2.writing | Using the subjunctive and jussive correctly in written MSA (an, lan, li-, lam, la)
msa-passive-and-participles | MSA passives and participles | grammar | B2 | passive-it-egy, msa-verb-moods-recognition | cando.b2.grammar, cando.b2.reading | Both MSA passives, the internal passive (kutiba, yuktabu) and the periphrastic tamma + verbal noun of news style, and active and passive participles in news
msa-conditionals-concessive | MSA conditionals and concession | grammar | B2 | hypothetical-conditionals-egy, msa-connectives-reading | cando.b2.grammar, cando.b2.reading, cando.b2.writing | idha, in, law with la-, raghma anna and wa-in in argument and news
inna-and-sisters | inna and its sisters | grammar | B2 | msa-case-endings-recognition, msa-connectives-reading | cando.b2.grammar, cando.b2.reading | inna, anna, lakinna, ka-anna, layta and la3alla with the accusative subject
kaana-and-sisters | kaana and its sisters | grammar | B2 | msa-case-endings-recognition | cando.b2.grammar, cando.b2.reading | kaana, laysa, asbaha, ma zaala and their accusative predicates in MSA
future-perfect-yikuun | Future perfect and confident guesses | grammar | B2 | future-ha-egy, past-perfect-kaan-egy, kaana-and-sisters | cando.b2.grammar, cando.b2.reading | Egyptian ha-yikuun + perfect or participle for will have done and must have done; MSA sa-yakuunu qad + perfect recognised in print
msa-negation-system | The MSA negation system | grammar | B2 | msa-moods-in-writing | cando.b2.grammar, cando.b2.writing | la, lam, lan, ma, laysa and ghayr in formal writing and speech
msa-adverbial-accusatives | MSA adverbial accusatives | grammar | B2 | msa-case-endings-recognition, verbal-nouns-masdar | cando.b2.reading, cando.b2.writing, cando.b2.grammar | The -an adverbs (jiddan, aydan, ta2kiidan), the cognate object for emphasis, the accusative of purpose and of specification (tamyiz), frequent in news and formal writing
hal-circumstantial | Circumstantial clauses (hal) | grammar | B2 | msa-case-endings-recognition | cando.b2.grammar, cando.b2.reading | wa-huwa clauses and the circumstantial accusative in narrative and news
news-and-media-vocab | News and media | vocabulary | B2 | easy-news-vocab-msa | cando.b2.vocabulary, cando.b2.reading | News vocabulary in MSA
society-politics-vocab | Society politics | vocabulary | B2 | easy-news-vocab-msa | cando.b2.vocabulary, cando.b2.reading | Elections, government, policy and social issues
business-and-economy-vocab | Business and economy | vocabulary | B2 | easy-news-vocab-msa | cando.b2.vocabulary, cando.b2.reading | Prices, inflation, the pound, companies and work
science-environment-vocab | Science environment | vocabulary | B2 | easy-news-vocab-msa | cando.b2.vocabulary, cando.b2.reading | Climate, water, the Nile, health and technology
arts-culture-vocab | Arts culture | vocabulary | B2 | easy-news-vocab-msa | cando.b2.vocabulary, cando.b2.reading | Film, music, literature and heritage
word-building | Word building from roots | vocabulary | B2 | verb-forms-ii-to-x, verbal-nouns-masdar | cando.b2.vocabulary | Deriving nouns, adjectives and places from roots and patterns (maf3al, fa33aal, -iyya), the main way to guess new MSA words
argument-connectors | Argument connectors | phrasing | B2 | msa-connectives-reading | cando.b2.writing | kamaan, bi-l-idaafa li, min naa7ya tanya and their MSA forms
concession-and-opposition | Concession and opposition | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | ma3a inn, raghma anna, wa-lakin
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | formal-register | cando.b2.mediation, cando.b2.interaction | Inviting views and moving a discussion on
hedging-and-nuance | Hedging and nuance | phrasing | B2 | modals-extended-egy | cando.b2.speaking | yimkin, ghaaliban, ma3 inn and softening
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Work group chats in Egyptian with English terms
polite-disagreement | Polite disagreement | phrasing | B2 | hedging-and-nuance | cando.b2.interaction | Disagreeing with elders and seniors respectfully
reformulating | Reformulating | phrasing | B2 | reported-speech-egy | cando.b2.interaction | ya3ni, bi-ma3na aakhar, aqSid (أقصد)
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | msa-passive-and-participles, reported-speech-egy | cando.b2.mediation | Passing on arguments from MSA news in Egyptian
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Talk and essay structure in MSA
verb-noun-collocations | Verb noun collocations | phrasing | B2 | verbal-nouns-masdar | cando.b2.vocabulary | Fixed verb-noun pairs (akhad qaraar, 3amal mushkila)
professional-writing-register | Professional writing | register | B2 | formal-register, msa-moods-in-writing, msa-spelling-rules | cando.b2.writing | Office emails and letters in MSA, and the colloquial-with-English style of internal chats
news-msa-register | The register of news | register | B2 | news-and-media-vocab, msa-passive-and-participles | cando.b2.reading, cando.b2.listening | Headline style, verb-first sentences, passives with tamma and the set phrases of broadcast news
spoken-msa-on-tv | MSA on talk shows | register | B2 | news-msa-register, writing-ammiya-or-fusha | cando.b2.listening | Talk shows, interviews and sermons that move between MSA and Egyptian in one turn; following both
```

### C1 (22 concepts)

```concepts
expressive-intonation | Expressive intonation | pronunciation | C1 | word-stress-egy | cando.c1.phonology | Intonation for sarcasm, surprise, teasing and emphasis in Egyptian
formal-irab-production | Case endings in formal speech | grammar | C1 | inna-and-sisters, kaana-and-sisters, msa-news-reading-aloud | cando.c1.grammar, cando.c1.speaking, cando.c1.writing | Producing case endings where formal speech and fully vowelled writing expect them (speeches, recitation of prepared text)
literary-msa-syntax | Literary MSA syntax | grammar | C1 | hal-circumstantial, msa-conditionals-concessive | cando.c1.grammar, cando.c1.reading | Long sentences, fronting for emphasis and the inverted order of essays and fiction
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic MSA vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Egyptian proverbs and references to films, songs and football
synonym-precision | Synonym precision | vocabulary | C1 | egy-msa-word-pairs, word-building | cando.c1.vocabulary | Choosing between Egyptian, MSA and loan synonyms by register
quranic-echoes-recognition | Quranic and classical echoes | vocabulary | C1 | religious-occasions-register | cando.c1.vocabulary, cando.c1.listening | Recognising the Quranic and classical phrases that run through everyday speech, songs and speeches, treated with respect; recognition only
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing a case in talk-show style, mixing MSA and Egyptian
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining references to films, songs, football and festivals
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Using attested idioms naturally
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening | Egyptian irony and teasing (2afsha), in speech and comedy
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Leading a meeting or family discussion with respect for seniority
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling stories as Egyptian storytellers and comics do
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.reading | Combining several MSA articles or clips into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | irony-and-understatement | cando.c1.listening | Puns and wordplay, a favourite Egyptian art (2afsha battles, nokta)
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking a long text in MSA
register-switching | Register switching | register | C1 | spoken-msa-on-tv, formal-register | cando.c1.interaction, cando.c1.speaking | Moving between street Egyptian, educated Egyptian and MSA in one conversation, as natives do
online-tone-and-register | Online tone | register | C1 | informal-messages | cando.c1.online | Creator, comment and hostile styles, in Arabic script and Arabizi
strong-language-awareness | Strong language | register | C1 | polite-address-egy | cando.c1.listening | Recognising swearing and insults in films and online; never produced in tasks; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | news-msa-register, literary-msa-syntax | cando.c1.reading | Editorials, columns and modern fiction
educated-spoken-arabic | Educated spoken Arabic | register | C1 | spoken-msa-on-tv | cando.c1.listening, cando.c1.speaking | The mixed MSA-and-Egyptian of lectures, explainers and professional talk, the level between street speech and print in Badawi's model
other-dialects-recognition | Other Arabic dialects | register | C1 | educated-spoken-arabic | cando.c1.listening | Recognising Levantine and Gulf Arabic in films, songs and clips, their main signposts and how they differ from Egyptian; recognition only
```

### C2 (16 concepts)

```concepts
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using stress and phrasing to separate meanings
regional-accents | Regional accents | pronunciation | C2 | egyptian-regional-sounds, other-dialects-recognition | cando.c2.phonology, cando.c2.listening | Following fast regional and pan-Arab speech, including Maghrebi Arabic in media; recognition only
classical-arabic-recognition | Classical Arabic | grammar | C2 | literary-msa-syntax, quranic-echoes-recognition | cando.c2.reading, cando.c2.grammar | Recognising the structures of classical prose and poetry and of religious texts; recognition only, approached with respect
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotation across Egyptian, MSA and loan layers
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare and literary MSA words
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening, cando.c2.reading | Allusions to films, songs, poetry and proverbs, and layered wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Building agreement in a family or office hierarchy
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, framing and register choice in Arabic news
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking | Fine shades of certainty and politeness
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of invitations, condolences, speeches and columns
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming a heated comment thread
self-repair-and-restructuring | Self repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.interaction | Restructuring smoothly mid-sentence
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, other-dialects-recognition | cando.c2.listening | What MSA words, English mixing, Cairo or Sa'idi features and other dialects say about a speaker
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register, formal-irab-production | cando.c2.writing, cando.c2.speaking | Official, parliamentary and ceremonial MSA
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation | Mediating between Egyptian and other cultures on family, hospitality, faith and directness
pan-arab-dialect-mediation | Mediating across Arabic dialects | register | C2 | other-dialects-recognition, register-switching | cando.c2.mediation, cando.c2.interaction | Shifting towards educated, MSA-leaning speech so that speakers of other dialects follow, as Arabs do across borders
```
