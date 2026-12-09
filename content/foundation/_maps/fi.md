<!-- Source commit: 97cc66e5078f993703666a814d21542f3de19720; path: docs/curriculum/fi.md -->
# Finnish (fi): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Finnish needs: cases instead
of prepositions and articles, consonant gradation and word stems, vowel harmony, the negative
verb, the partitive and the total object, possession with *olla*, the passive, the infinitives
and participles, and above all the distance between written Finnish (*kirjakieli*) and the
Finnish people actually speak (*puhekieli*). It is not a translation of the French or German
map. Claude drafted it from reference grammars and general knowledge. No native speaker or
Finnish linguist has reviewed it.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label. Nothing in this map is labelled beta. Routing, sources
and the build checklist are in `docs/languages/fi.md`.

**Changes, 2026-12-09** (completeness check against `docs/languages/STANDARD.md` §3). Added the
`## Completeness checklist` section with its coverage block, and 8 concepts for Finnish learner
difficulties or universal domains that had none (ids new, no existing id renamed or removed; all
forms [I]): `present-for-future` (A1, no future tense), `reverse-gradation`,
`predicative-partitive`, `reflexive-itse`, `numerals-in-cases` (A2), `genitive-plural`,
`plural-only-nouns`, `confusable-verb-pairs` (B1). Totals are now 228 concepts (206 for
level-up). The readiness brief `docs/languages/fi.md` still says 220.

**Changes, 2026-12-09, review resolution** (`docs/curriculum/reviews/fi.md`). No id renamed,
removed or added. Corrected descriptions: the plural total object takes -t (`object-cases`);
compounds usually have a basic-form first part (`compound-nouns`); *haluta* removed from
`partitive-singular`; `quantity-in-endings` scope; definiteness vs object case
(`no-articles-no-gender`); `agent-participle` widened to short spoken forms. Overlaps removed:
*-matta* only in `matta-and-maton`; *vaikka* only in `more-subordinators`; the spoken let's only
in `passive-as-we`. Eleven recognition-only concepts now end with "recognition only". Prerequisites
added or replaced for `verb-types-present`, `possession-minulla-on`, `liking-with-elative`,
`introducing-yourself`, `past-tense-imperfect`, `relative-joka`, `everyday-colloquial-finnish`,
`irony-and-understatement`, `dialect-awareness` and `relaying-detailed-arguments`. `adverbs-sti`
re-levelled from B1 to A2 (id unchanged; A2 now 43 concepts, B1 44). Pronunciation scoring
aligned with the phonology notes. Source tags re-checked.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Finnish example form in this file is [I]** and needs native verification. Forms are
  kept minimal: single words, endings and two- or three-word chunks, used as labels, in line
  with `can-do.md` §3.

---

## Variety, orthography and the two-track decision

**Variety taught: Standard Finnish in two registers, taught side by side from A1** *(judgement,
following the brief for this map)*:
- **Kirjakieli** (written standard, *yleiskieli*): the language of writing, news reading,
  official texts and formal speech. Norms: the Institute for the Languages of Finland (Kotus),
  its *Kielitoimiston sanakirja* (kielitoimistonsanakirja.fi, online [V that it serves]) and
  its language-advice bank *Kielitoimiston ohjepankki* [I].
- **Puhekieli** (spoken Finnish): the general colloquial Finnish of the capital region and of
  national media, vlogs and conversation, as described by *Iso suomen kielioppi* and by
  spoken-Finnish teaching sites such as Uusi kielemme [I; the site exists, V]. Real Finnish
  video uses it almost everywhere outside news reading, so learners who only know kirjakieli
  cannot follow the feed.

**The two-track rules** *(judgement)*:
1. **Taught for production in speech and chat from A1** (`kirjakieli-and-puhekieli`,
   `spoken-finnish-reductions`):
   - the pronouns *mä*, *sä*, *se*, *me*, *te*, *ne*, with *se* and *ne* for people
     (`personal-pronouns`);
   - *oon*, *oot*, *ollaan* and the other short verb forms (`olla-present`);
   - the passive as the we-form, *me mennään*, and as let's (`passive-as-we`);
   - questions with *-ks* (*onks*, *tuuks*) and the tag *eiks* (`yes-no-questions-ko`);
   - *mun*, *sun* instead of possessive suffixes (`possessive-suffix-recognition`);
   - *et* for *että*, *tää*, *toi*, and the spoken numbers *yks*, *kaks*, *viis*, *kuus*;
   - the past participle without final *-t*: *ostanu* for *ostanut* (`past-negative`,
     `perfect-tense`).
2. **Taught for writing in parallel:** every A1–A2 concept shows the kirjakieli form next to
   the spoken one; learners write kirjakieli in forms, emails and formal tasks. Possessive
   suffixes are recognised from A2 and produced in writing from B1
   (`possessive-suffixes-production`).
3. **Recognition only** (natives rarely produce them in speech): *hän* in casual talk, the
   written we-form *me menemme* in speech, the potential mood (`potential-mood-recognition`),
   the instructive, comitative and abessive cases outside fixed chunks (`rare-cases-recognition`),
   the fifth infinitive (`literary-and-archaic-forms`). The participial constructions
   (`referative-construction`, `temporal-construction`, `final-construction`, `agent-participle`)
   are read from B2 and written in formal tasks; they are not expected in speech, except the short spoken agent participle (*mun tekemä*), which is accepted in speech [I].
4. **Regional colloquial Finnish** (Turku and Tampere *mää*, eastern *mie*, Savo, Ostrobothnian,
   Oulu speech) is heard in feed clips from B1 without penalty and taught for recognition at C1
   (`dialect-pronunciation`, `dialect-awareness`). The grader accepts regional pronoun forms.

**Orthography.** Kotus norms as above [I]. The spoken forms have no official spelling; Okiri
writes them as the Uusi kielemme [I] and *Puhutsä suomee?* materials do: *mä* and *Onks* are attested in the course page's module titles [V-att Puhutsä suomee?, sites.google.com/view/puhekielikurssi/puhekielen-verkkokurssi/for-students, read 2026-12-09], *mä oon* in Wikipedia "Finnish grammar" [V-att, https://en.wikipedia.org/wiki/Finnish_grammar, read 2026-12-09]
and accepts the common variants in chat (`orthography-and-norm-points`).

**Finland is officially bilingual.** Swedish is the second national language and is taught as
a launch language of its own (`docs/curriculum/sv.md`, including Finland Swedish). Sámi
languages, Finnish Romani, Karelian and the sign languages also have legal standing [I]; they
are not taught here.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. Contrast notes are below.

**Reference descriptions used.**
- **ISK:** Hakulinen, Vilkuna, Korhonen, Koivisto, Heinonen & Alho, *Iso suomen kielioppi*
  (2004), the reference grammar of both written and spoken Finnish, online as VISK (Kotus) [I].
- **KS:** *Kielitoimiston sanakirja* (Kotus), online [V that it serves].
- **KAR:** Karlsson, *Finnish: An Essential Grammar* (Routledge), the standard learner
  reference grammar in English; cited from memory [I].
- **SM:** the *Suomen mestari* textbook series (Finn Lectura), for the order of topics in Finnish
  as a second language teaching, A1–B1 [I].
- **OPH:** the Finnish National Agency for Education's curricula for adult integration training
  and Finnish as a second language [I].
- **YKI:** the National Certificates of Language Proficiency, six levels aligned with CEFR A1–C2;
  level 3 corresponds to B1 [V].
- **UK:** Uusi kielemme (uusikielemme.fi), a large reference on spoken Finnish [V exists; contents
  not read]. **PSK:** *Puhutsä suomee?*, an online spoken-Finnish course [V exists].
- **STY:** Suomi, Toivanen & Ylitalo, *Finnish Sound Structure* (2008), for quantity, stress and
  intonation [I].
- **PAU:** Paunonen, *Tsennaaks stadii, bonjaaks slangii* (Helsinki slang dictionary) [I].
- **CEFR:** a communicative target from the shared can-do layer (`can-do.md`).

**How far the sources were checked.** No reference grammar was read at the inventory level in
this pass. Level placements are mine *(judgement)*, informed by the usual order of the
*Suomen mestari* series and integration curricula as I know them [I]. Checking the A1–B1
placements against the integration-training curriculum and the Jyväskylä research on the
linguistic features of each CEFR level (Cefling and Topling projects [I]) is the first
verification task.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 26 | 23 | 19 | 16 | 6 | 3 | 93 |
| Vocabulary | 15 | 8 | 7 | 6 | 4 | 2 | 42 |
| Pronunciation | 10 | 3 | 3 | 2 | 2 | 2 | 22 |
| Phrasing | 5 | 6 | 12 | 10 | 10 | 7 | 50 |
| Register | 3 | 3 | 3 | 3 | 6 | 3 | 21 |
| **All concepts** | 59 | 43 | 44 | 37 | 28 | 17 | 228 |
| **Counted for level-up** (excluding pronunciation, D8) | 49 | 40 | 41 | 35 | 26 | 15 | 206 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges in both mä and minä forms: local cases, partitive basics, the negative verb, minulla on | Tells what happened in the past and perfect; total and partial objects; plural cases; necessity with the genitive | Independent on familiar topics: conditional, relative joka, the passive in all tenses, the zero person, particles | Follows news and argument: participial constructions, derivation, written word order; colloquial Helsinki Finnish | Reads official and academic Finnish; follows fast puhekieli, slang and regional speech | Controls style, connotation and variation, including dialect and literary forms |
| **Receptive vocabulary target, cumulative lemmas (planning numbers, as French D5)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Finnish and easy-Finnish news (selkouutiset), very slow, both subtitles | Easy-Finnish news, children's TV, slow vlogs in clear puhekieli with Finnish subtitles | Vlogs, explainers and regular news at moderate speed | Normal-speed news, talk shows, podcasts, most series | Fast colloquial speech, comedy, slang, regional speech | Anything: dialect, dense debate, literary readings |

**Total:** 228 concepts (grammar 93, vocabulary 42, pronunciation 22, phrasing 50, register
21); 206 count for level-up. Of the 228 ids, 102 are shared ids of `can-do.md` §2 (all of
them except `question-intonation`, left out on purpose; see A1) and 126 are Finnish-specific.
Nothing is authored yet.

**Why the shape differs.** Finnish front-loads case morphology the way German front-loads
gender: the A1 can-dos (saying where things are, where you come from and go, what you have
and want) need the six local cases, the partitive, the genitive and consonant gradation. A1 is
therefore the largest band, and it is larger again because every core form is taught twice,
written and spoken. The grammar of formal writing (participial constructions, derivation,
nominal style) arrives late, at B2–C1, because natives rarely speak it.

**Feed media** *(judgement)*: from A1 the feed may show clear puhekieli vlogs (with Finnish
subtitles) as well as selkouutiset, because spoken Finnish is the target. Regional colloquial
clips from B1, tagged by region. Strong dialect and dense slang from C1, tagged so they never
count as standard evidence.


---

## Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Finnish life (a *R-kioski* or supermarket, the HSL ticket app, a Kela or Migri
appointment, a *sauna* evening, the summer cottage); the can-dos themselves are unchanged. Each
table lists the concepts of its level with their sources; the implementation list has display
names and can-do ids.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1). Every concept shows the kirjakieli and puhekieli forms together.

**Concepts (59)**
- Grammar (26): `no-articles-no-gender`, `personal-pronouns`, `olla-present`, `verb-types-present`, `negative-verb`, `yes-no-questions-ko`, `question-words`, `echo-answers`, `nominative-plural-t`, `consonant-gradation-basics`, `noun-stem-types`, `partitive-singular`, `genitive-singular`, `inner-local-cases`, `outer-local-cases`, `possession-minulla-on`, `existential-sentences`, `demonstratives`, `imperative-singular`, `infinitive-after-verbs`, `liking-with-elative`, `passive-as-we`, `conjunctions-ja-mutta-tai-vai`, `past-of-frequent-verbs`, `compound-nouns`, `present-for-future`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (10): `vowel-length`, `consonant-length`, `front-rounded-vowels`, `diphthongs`, `vowel-harmony`, `first-syllable-stress`, `letter-sound-correspondence`, `spoken-finnish-reductions`, `d-and-loan-sounds`, `alphabet-and-spelling-aloud`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `kirjakieli-and-puhekieli`, `sina-and-te`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `no-articles-no-gender` | grammar | Finnish has no articles and no grammatical gender; one pronoun covers he and she; definiteness shows mainly in word order; object case marks boundedness, not definiteness | — | ISK [I]; KAR [I] |
| `personal-pronouns` | grammar | minä, sinä, hän, me, te, he in writing; mä, sä, se, me, te, ne in speech, where se and ne also refer to people; both taught from the start | `no-articles-no-gender` | ISK [I]; two-track policy *(judgement)* |
| `olla-present` | grammar | olen, olet, on, olemme, olette, ovat, and the spoken oon, oot, on, ollaan, ootte, on | `personal-pronouns` | ISK [I]; UK [I] |
| `verb-types-present` | grammar | Personal endings on the verb stem, how to find the stem in verb types 1 to 6, and the spoken third person plural with the singular form | `olla-present`, `consonant-gradation-basics` | ISK [I]; SM 1 [I] |
| `negative-verb` | grammar | en, et, ei, emme, ette, eivät plus the verb stem; spoken me ei and ne ei; ei alone as the everyday no | `verb-types-present` | ISK [I] |
| `yes-no-questions-ko` | grammar | The verb first with -ko or -kö; the spoken -ks (onks, tuuks) and the tag eiks | `verb-types-present` | ISK [I]; UK [I] |
| `question-words` | grammar | mikä, kuka, missä, mistä, mihin, milloin, miten, miksi and paljonko, with their spoken short forms | `verb-types-present` | ISK [I] |
| `echo-answers` | grammar | Saying yes by repeating the verb and no with the negative verb; joo as the everyday yes and kyllä as the emphatic one | `yes-no-questions-ko`, `negative-verb` | ISK [I] |
| `nominative-plural-t` | grammar | The basic form and the plural -t added to the word stem | `no-articles-no-gender` | ISK [I] |
| `consonant-gradation-basics` | grammar | kk to k, pp to p, tt to t, and the frequent weak grades (k dropped, p to v, t to d, nk to ng, nt to nn) when an ending closes the syllable | `nominative-plural-t` | ISK [I]; KAR [I] |
| `noun-stem-types` | grammar | The stem every ending attaches to, and the frequent types (-i words with an e-stem, -nen words with -se-, -us words), learnt with each word | `consonant-gradation-basics` | ISK [I] |
| `partitive-singular` | grammar | -a, -ä, -ta, -tä for amounts and mass nouns, after numbers other than one, and in negative sentences | `noun-stem-types` | ISK [I]; SM 1 [I] |
| `genitive-singular` | grammar | -n for possession and before postpositions, and the genitive of names | `noun-stem-types` | ISK [I] |
| `inner-local-cases` | grammar | Inessive -ssa, elative -sta and illative (-Vn, -hVn, -seen) for in, out of and into, and for most towns and countries | `genitive-singular` | ISK [I]; placement *(judgement)* |
| `outer-local-cases` | grammar | Adessive -lla, ablative -lta and allative -lle for on, at, from and to, for some places and for people | `inner-local-cases` | ISK [I] |
| `possession-minulla-on` | grammar | Having with the adessive and on (minulla on, mulla on); there is no verb for have | `outer-local-cases`, `olla-present`, `partitive-singular` | ISK [I] |
| `existential-sentences` | grammar | The place first, then on, then the new thing; the partitive for an amount of something | `possession-minulla-on`, `partitive-singular` | ISK [I] |
| `demonstratives` | grammar | tämä, tuo and se with the spoken tää, toi and se, in their most frequent cases | `personal-pronouns` | ISK [I]; UK [I] |
| `imperative-singular` | grammar | The singular imperative (the stem) as heard in instructions and signs, and älä for don't | `verb-types-present` | ISK [I] |
| `infinitive-after-verbs` | grammar | haluan, voin, osaan and saan plus the basic infinitive | `verb-types-present` | ISK [I] |
| `liking-with-elative` | grammar | Liking with tykätä or pitää plus the elative; the frequent spoken tykätä taught first | `inner-local-cases`, `verb-types-present` | ISK [I]; frequency *(judgement)* |
| `passive-as-we` | grammar | me plus the passive (me mennään) as the normal spoken we-form, and the passive alone for let's; written me menemme recognised | `verb-types-present`, `personal-pronouns` | ISK [I]; two-track policy *(judgement)* |
| `conjunctions-ja-mutta-tai-vai` | grammar | Joining words and clauses; vai for or in questions and tai elsewhere | `verb-types-present` | ISK [I] |
| `past-of-frequent-verbs` | grammar | Late A1, as chunks: olin, oli, menin, kävin, söin, tein, with their spoken forms | `olla-present` | Frequency *(judgement)* |
| `compound-nouns` | grammar | The last part is the head and takes the endings; the first part is usually in the basic form, sometimes a genitive (kaupungintalo) | `noun-stem-types` | ISK [I] |
| `present-for-future` | grammar | Finnish has no future tense: the present with a time word (huomenna) for plans and future events, and aikoa plus the infinitive for intentions | `verb-types-present`, `infinitive-after-verbs` | ISK [I]; KAR [I] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each with its stem | `noun-stem-types` | Frequency list |
| `numbers-time` | vocabulary | Numbers with the spoken yks, kaks, viis, kuus, seittemän and kaheksan, the partitive after numbers, prices in euros and the 24-hour clock | `partitive-singular` | CEFR; UK [I] |
| `family-vocab` | vocabulary | Family members, with the spoken forms used inside families | `noun-stem-types` | CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shopping lists, with the partitive for amounts | `partitive-singular` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects, including the sauna | `noun-stem-types` | CEFR |
| `colors-vocab` | vocabulary | Basic colours | — | CEFR |
| `body-vocab` | vocabulary | Parts of the body | `noun-stem-types` | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes, sizes and colours when shopping | `noun-stem-types` | CEFR |
| `weather-vocab` | vocabulary | Weather words and sentences without a subject (sataa, on kylmä) | — | CEFR |
| `places-town-vocab` | vocabulary | Shops, services and places, with the case each takes | `inner-local-cases` | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on and position words inside instructions | `imperative-singular` | CEFR |
| `jobs-vocab` | vocabulary | Job titles, gender-neutral in form, and saying what you do | `noun-stem-types` | CEFR |
| `days-months-seasons` | vocabulary | Days, months and seasons, written lower case, with the case each time expression takes | `outer-local-cases` | CEFR; KS [I] |
| `common-adjectives` | vocabulary | Frequent adjectives, used after on at this level | `noun-stem-types` | CEFR |
| `common-verbs` | vocabulary | The most frequent verbs with their type and spoken forms marked | `verb-types-present` | Frequency list |
| `vowel-length` | pronunciation | Every vowel is short or long, written single or double; length changes the word | — | STY [I] |
| `consonant-length` | pronunciation | Double consonants are held longer; vowel and consonant length together are the main intelligibility feature | `vowel-length` | STY [I] |
| `front-rounded-vowels` | pronunciation | The front vowels y, ö and ä, kept apart from u, o and a | — | STY [I] |
| `diphthongs` | pronunciation | The diphthongs, each said as one syllable, and how they differ from two vowels in a row | `vowel-length` | STY [I] |
| `vowel-harmony` | pronunciation | Back vowels (a, o, u) and front vowels (ä, ö, y) do not mix in a native word, so endings come in a and ä versions; e and i are neutral | `front-rounded-vowels` | ISK [I]; STY [I] |
| `first-syllable-stress` | pronunciation | Main stress always on the first syllable, and a lighter stress on odd syllables in long words | — | STY [I] |
| `letter-sound-correspondence` | pronunciation | Spelling matches sound; the trilled r, h before consonants, ng and nk | `vowel-length` | STY [I] |
| `spoken-finnish-reductions` | pronunciation | The dropped vowels and consonants of puhekieli (mä, sä, oon, kaks, tääl, siel, mennään), heard and said from the start | `personal-pronouns`, `olla-present` | UK [I]; two-track policy *(judgement)* |
| `d-and-loan-sounds` | pronunciation | d in the standard and its spoken variants, and b, g, f and š in loanwords | `letter-sound-correspondence` | STY [I] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names including å, ä and ö, and the symbols needed to spell an email address | `letter-sound-correspondence` | CEFR |
| `introducing-yourself` | phrasing | Name, origin, where you live, age, job and languages, in the spoken and written forms, and asking the same of others | `olla-present`, `question-words`, `greetings-politeness`, `kirjakieli-and-puhekieli`, `inner-local-cases`, `partitive-singular` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like and dislike doing and having | `liking-with-elative` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices and paying, mostly by card, with the partitive for what you want | `numbers-time`, `infinitive-after-verbs` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Finnish forms (etunimi, sukunimi, henkilötunnus) | `introducing-yourself`, `likes-and-dislikes`, `past-of-frequent-verbs` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `inner-local-cases` | CEFR (as French D9) |
| `greetings-politeness` | register | moi, hei, terve and moikka, huomenta, kiitos and kiitti, anteeksi, and the absence of an everyday word for please | — | CEFR; [I] |
| `kirjakieli-and-puhekieli` | register | The two registers every Finn uses: what changes between them (pronouns, short verb forms, the we-form, -ks questions, mun instead of suffixes) and when each is expected | `personal-pronouns` | ISK [I]; two-track policy *(judgement)* |
| `sina-and-te` | register | sinä is the normal way to address almost anyone; te to one person is formal, used in some service settings and to some elderly people | `personal-pronouns` | ISK [I] |

**Placement.** Four choices are mine *(judgement)*:
- **All six local cases at A1** (`inner-local-cases`, `outer-local-cases`), because saying where
  you live, where you come from and where you are going is inside the A1 can-dos, and the cases
  are the only way to say it.
- **The spoken we-form at A1** (`passive-as-we`): it is how every Finn says "we" and "let's",
  and textbook *me menemme* is rarely heard.
- **Past tense of frequent verbs at late A1** as chunks (`past-of-frequent-verbs`), for
  `cando.a1.online`; the full past tense is A2.
- **`question-intonation` is left out.** Finnish marks questions with *-ko*/*-kö* or a question
  word, and questions do not rise in pitch [I]; teaching a rise would teach an error. The
  shared id is optional where intonation does not mark questions (`can-do.md` §2).

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (43)**
- Grammar (23): `past-tense-imperfect`, `past-negative`, `perfect-tense`, `plural-stem-i`, `partitive-plural`, `adjective-case-agreement`, `object-cases`, `necessity-genitive-subject`, `postpositions-genitive`, `time-expressions-cases`, `conditional-politeness`, `possessive-suffix-recognition`, `clitics-kin-kaan`, `comparative-superlative`, `subordinators-etta-kun-koska-jos`, `verb-government-cases`, `impersonal-passive-present`, `motion-and-direction`, `reverse-gradation`, `predicative-partitive`, `reflexive-itse`, `numerals-in-cases`, `adverbs-sti`.
- Vocabulary (8): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`.
- Pronunciation (3): `boundary-gemination`, `long-word-rhythm`, `quantity-in-endings`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (3): `polite-requests`, `informal-messages`, `conversation-norms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `past-tense-imperfect` | grammar | The -i- past with its stem changes by verb type | `past-of-frequent-verbs`, `consonant-gradation-basics`, `verb-types-present` | ISK [I]; SM 2 [I] |
| `past-negative` | grammar | The negative verb plus the -nut or -nyt participle, plural -neet; spoken en ostanu | `past-tense-imperfect`, `negative-verb` | ISK [I]; UK [I] |
| `perfect-tense` | grammar | olla plus the -nut participle for experience and present relevance, with the spoken forms | `past-negative` | ISK [I] |
| `plural-stem-i` | grammar | -i- before the endings of plural cases, and the stem changes it causes | `inner-local-cases`, `outer-local-cases` | ISK [I] |
| `partitive-plural` | grammar | -ja, -jä, -ita and -itä for an amount of countable things and for plural objects | `plural-stem-i`, `partitive-singular` | ISK [I] |
| `adjective-case-agreement` | grammar | Adjectives and demonstratives take the same case and number as their noun | `inner-local-cases` | ISK [I] |
| `object-cases` | grammar | Partitive for an ongoing or partial action and in negatives; -n in the singular and -t in the plural for a finished whole; personal pronouns with -t | `partitive-singular`, `genitive-singular` | ISK [I]; KAR [I] |
| `necessity-genitive-subject` | grammar | Necessity with the subject in the genitive (minun täytyy, mun pitää) and the verb in the third person | `genitive-singular`, `infinitive-after-verbs` | ISK [I] |
| `postpositions-genitive` | grammar | The genitive plus a postposition for place and time (edessä, vieressä, jälkeen, kanssa) | `genitive-singular` | ISK [I] |
| `time-expressions-cases` | grammar | maanantaina, kesällä, tunnissa, viikon päästä, vuosi sitten, ensi viikolla, juuri for just and lähtien or alkaen for since, and the case behind each | `outer-local-cases` | ISK [I] |
| `conditional-politeness` | grammar | The fixed polite forms haluaisin, voisitko, saisinko and olisiko, before the full conditional at B1 | `infinitive-after-verbs` | ISK [I]; placement *(judgement)* |
| `possessive-suffix-recognition` | grammar | -ni, -si, -nsa, -mme and -nne in writing and formal introductions recognised; speech uses mun and sun instead; recognition only | `genitive-singular` | ISK [I]; two-track policy |
| `clitics-kin-kaan` | grammar | -kin for also and -kaan for not either, and the word they attach to | `negative-verb` | ISK [I] |
| `comparative-superlative` | grammar | -mpi and -in with their stems, kuin, and the irregular comparison of hyvä | `adjective-case-agreement` | ISK [I] |
| `subordinators-etta-kun-koska-jos` | grammar | Frequent subordinators with unchanged word order; spoken et for että | `conjunctions-ja-mutta-tai-vai` | ISK [I] |
| `verb-government-cases` | grammar | Verbs that take a fixed case (odottaa and auttaa with the partitive, käydä with the inessive), learnt as units | `inner-local-cases`, `partitive-singular` | ISK [I] |
| `impersonal-passive-present` | grammar | The impersonal passive for what people do, on signs and in instructions | `passive-as-we` | ISK [I] |
| `motion-and-direction` | grammar | Verbs of motion with the direction cases, and mistä, mihin and minne | `inner-local-cases`, `outer-local-cases` | ISK [I] |
| `reverse-gradation` | grammar | Words whose basic form has the weak grade and whose inflected forms have the strong grade (hammas, hampaan; hypätä, hyppään): nouns in -e and -as and verb types 3 and 4, learnt by type | `consonant-gradation-basics`, `noun-stem-types` | ISK [I]; KAR [I] |
| `predicative-partitive` | grammar | The predicative adjective or noun in the partitive after a mass noun or a plural subject (hyvää, isoja) and in the nominative after a countable singular one | `partitive-singular`, `partitive-plural` | ISK [I]; SM [I] |
| `reflexive-itse` | grammar | itse in its cases with a possessive suffix (itseni, itsensä) for myself and herself, the spoken itte- forms, and itse for emphasis; many reflexive meanings are verbs of their own instead | `possessive-suffix-recognition` | ISK [I]; UK [I] |
| `numerals-in-cases` | grammar | Ordinals (ensimmäinen, toinen), dates, and numbers taking case endings like nouns (kahdessa, kolmannella), with clock times using puoli, yli and vaille | `numbers-time`, `inner-local-cases`, `outer-local-cases` | ISK [I]; SM [I] |
| `adverbs-sti` | grammar | Adverbs from adjectives with -sti, and the frequent irregular adverbs | `adjective-case-agreement` | ISK [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, prices, offers and paying by card or MobilePay | `everyday-transactions` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Tickets, apps, departures, platforms, delays and announcements | `motion-and-direction` | CEFR |
| `health-vocab` | vocabulary | Illness and pain with the adessive (minulla on kuumetta), booking at the health centre, the pharmacy | `possession-minulla-on` | CEFR; OPH [I] |
| `daily-routine-vocab` | vocabulary | The day's routine verbs with their cases | `verb-types-present` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, sports, the cottage, the sauna and going out | `liking-with-elative` | CEFR |
| `describing-people` | vocabulary | Appearance and character | `adjective-case-agreement` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many with the adessive (minulla on tylsää) | `possession-minulla-on` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Forest, lakes, seasons in nature, plants and animals, and everyman's right as a word field | `plural-stem-i` | CEFR |
| `boundary-gemination` | pronunciation | The consonant doubled at the start of a word after certain forms in standard speech, heard and accepted, not required; recognition only | `consonant-length` | STY [I]; ISK [I] |
| `long-word-rhythm` | pronunciation | Secondary stress and even rhythm in long compounds and case forms, without stressing the ending | `first-syllable-stress` | STY [I] |
| `quantity-in-endings` | pronunciation | Hearing and saying the long vowels of endings (illative, partitive, passive) and the consonant length that gradation changes | `vowel-length`, `consonant-length` | STY [I] |
| `everyday-connectors` | phrasing | ja, mutta, tai, vai, että, kun, koska, jos and sitten to join simple sentences into an account (the forms are owned by the two grammar concepts) | `subordinators-etta-kun-koska-jos` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with a reason, suggesting a time and place, with mennäänkö as a suggestion | `conditional-politeness`, `time-expressions-cases` | CEFR |
| `online-transactions` | phrasing | Booking, ordering and registering online, and the confirmation messages, including bank-ID log-in screens as text | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement, with että-clauses | `relaying-simple-information`, `subordinators-etta-kun-koska-jos` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting with the we-passive, agreeing and dividing up a simple task | `conditional-politeness`, `passive-as-we` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with simple time words | `past-tense-imperfect`, `everyday-connectors` | CEFR |
| `polite-requests` | register | Requests made polite with the conditional and questions, since Finnish has no everyday please word | `conditional-politeness`, `sina-and-te` | CEFR; [I] |
| `informal-messages` | register | Short chats and notes in written puhekieli, with its common spellings and abbreviations | `kirjakieli-and-puhekieli`, `simple-online-posts` | CEFR; UK [I] |
| `conversation-norms` | register | Comfortable silence, little small talk with strangers, direct requests and meaning what you say, and how not to misread them | `greetings-politeness` | [I]; register id *(judgement)* |

**Placement.** A2 is the past-tense and object band: the past and its negative, the perfect,
the plural stem with *-i-*, the partitive plural, and total vs partial objects. The polite
conditional forms come as fixed units at A2 (`conditional-politeness`) before the full
conditional at B1 *(judgement)*. Possessive suffixes are recognition only at A2
(`possessive-suffix-recognition`): learners see them in writing and in formal introductions,
but speech uses *mun* and *sun*. `conversation-norms` is a register id because Finnish norms
on silence, small talk and directness are where newcomers most often misread people [I].

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (44)**
- Grammar (19): `pluperfect`, `conditional-full`, `if-clauses-real-unreal`, `relative-joka`, `indirect-questions`, `possessive-suffixes-production`, `passive-past-and-perfect`, `imperative-plural-and-lets`, `essive-and-translative`, `ma-infinitive-forms`, `indefinite-pronouns`, `nominative-object-rule`, `abstract-local-case-uses`, `zero-person`, `more-subordinators`, `connector-adverbs`, `participles-as-adjectives-basic`, `genitive-plural`, `plural-only-nouns`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `everyday-slang-and-loans`, `confusable-verb-pairs`.
- Pronunciation (3): `sentence-stress-and-rhythm`, `connected-speech-reductions`, `intonation-patterns`.
- Phrasing (12): `discourse-particles-and-clitics`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-finnish`, `indirect-politeness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `pluperfect` | grammar | olin plus the -nut participle for an earlier past | `perfect-tense` | ISK [I] |
| `conditional-full` | grammar | -isi- forms of all verb types, and the perfect conditional for the unreal past | `conditional-politeness` | ISK [I] |
| `if-clauses-real-unreal` | grammar | jos with the indicative for real conditions and the conditional in both clauses for unreal ones | `conditional-full`, `subordinators-etta-kun-koska-jos` | ISK [I] |
| `relative-joka` | grammar | joka in all cases and numbers; the spoken mikä as a relative recognised | `adjective-case-agreement`, `plural-stem-i`, `partitive-plural` | ISK [I] |
| `indirect-questions` | grammar | -ko on the first word for yes/no questions, and question words for open ones | `yes-no-questions-ko` | ISK [I] |
| `possessive-suffixes-production` | grammar | Writing with -ni, -si and -nsa, the genitive pronoun before them, and -nsa referring back to the subject | `possessive-suffix-recognition` | ISK [I] |
| `passive-past-and-perfect` | grammar | The passive past, perfect and pluperfect and their negatives, and the spoken we-forms in the past | `impersonal-passive-present`, `perfect-tense` | ISK [I] |
| `imperative-plural-and-lets` | grammar | The plural imperative -kaa/-kää, the negative plural imperative älkää, and the written let's form -kaamme recognised; the spoken let's (the bare passive) is owned by passive-as-we | `imperative-singular`, `passive-as-we` | ISK [I] |
| `essive-and-translative` | grammar | -na for a role or state and -ksi for becoming or changing, with their frequent chunks | `genitive-singular` | ISK [I] |
| `ma-infinitive-forms` | grammar | Going to do, being busy doing and coming from doing with -maan, -massa and -masta (-matta is taught in matta-and-maton) | `infinitive-after-verbs`, `inner-local-cases` | ISK [I] |
| `indefinite-pronouns` | grammar | joku and jokin in their cases, kukaan and mikään in negative sentences, and kaikki and jokainen | `partitive-singular` | ISK [I] |
| `nominative-object-rule` | grammar | Total objects without -n after imperatives, necessity expressions and the passive | `object-cases` | ISK [I]; KAR [I] |
| `abstract-local-case-uses` | grammar | The local cases for topics, states, means and the person affected (puhua jostakin, minulle sopii) | `verb-government-cases` | ISK [I] |
| `zero-person` | grammar | Sentences with no subject that mean anyone or you in general, frequent in speech and instructions | `necessity-genitive-subject` | ISK [I]; placement *(judgement)* |
| `more-subordinators` | grammar | vaikka, jotta, ennen kuin, sen jälkeen kun and kunnes | `subordinators-etta-kun-koska-jos` | ISK [I] |
| `connector-adverbs` | grammar | siksi, sen takia, kuitenkin, lisäksi, sitten and eli | `more-subordinators` | ISK [I] |
| `participles-as-adjectives-basic` | grammar | The present -va, past -nut and passive -ttu participles before nouns and on signs | `perfect-tense` | ISK [I] |
| `genitive-plural` | grammar | The genitive plural endings -en, -den, -tten, -iden and -itten, which stem types take which, and the genitive plural before postpositions and in necessity sentences | `plural-stem-i`, `genitive-singular` | ISK [I]; KAR [I] |
| `plural-only-nouns` | grammar | Nouns used only or mostly in the plural (housut, sakset, häät) and the plural numerals yhdet and kahdet that count them | `nominative-plural-t`, `numerals-in-cases` | ISK [I] |
| `work-and-study-vocab` | vocabulary | Jobs, applications, the workplace, unions, school types, vocational school and university | `jobs-vocab` | CEFR; OPH [I] |
| `technology-internet-vocab` | vocabulary | Devices, apps, accounts and online services, with English loans and their Finnish forms | `everyday-vocab` | CEFR |
| `housing-vocab` | vocabulary | Renting, housing companies, the sauna shift, deposits and neighbours | `home-vocab` | CEFR; [I] |
| `everyday-admin-vocab` | vocabulary | Henkilötunnus, registration, Kela, Migri, tax cards, banks and letters from authorities | `everyday-vocab` | CEFR; OPH [I] |
| `false-friends` | vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language | `everyday-vocab` | CEFR; contrast notes |
| `everyday-slang-and-loans` | vocabulary | The colloquial words of daily life (kiva, duuni, kämppä, fiilis, okei) and the intensifiers of speech | `kirjakieli-and-puhekieli` | UK [I]; PAU [I] |
| `confusable-verb-pairs` | vocabulary | tietää, tuntea and osata for know; tuoda and viedä for bring and take; lähteä and jättää for leave; with the case each verb governs | `common-verbs`, `verb-government-cases` | ISK [I]; KS [I] |
| `sentence-stress-and-rhythm` | pronunciation | Even rhythm, the phrase accent on new information and unstressed function words | `first-syllable-stress`, `long-word-rhythm` | STY [I] |
| `connected-speech-reductions` | pronunciation | Recognising the reductions of fast puhekieli (merged pronouns and verbs, dropped endings); recognition only | `spoken-finnish-reductions`, `sentence-stress-and-rhythm` | UK [I]; placement *(judgement)* |
| `intonation-patterns` | pronunciation | Falling melody in statements and questions alike, a narrow pitch range, and continuation melody in lists | `sentence-stress-and-rhythm` | STY [I] |
| `discourse-particles-and-clitics` | phrasing | The particles and clitics of speech: no, niin, joo, kyl, vaan, sit, ihan and aika, and the softening -han, -pa and -s | `echo-answers`, `clitics-kin-kaan` | ISK [I]; frequency *(judgement)* |
| `spoken-fillers` | phrasing | Hesitation sounds, niinku, tota, siis and the in-breath joo | — | CEFR; UK [I] |
| `idioms` | phrasing | High-frequency idioms of conversation, taught as units with their register | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot with time clauses and sequencing adverbs | `pluperfect`, `connector-adverbs` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with mielestäni, minusta and luulen, and brief reasons | `subordinators-etta-kun-koska-jos` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results with koska, siksi, sen takia and joten | `connector-adverbs` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining politely and asking for a solution | `conditional-full`, `indirect-questions` | CEFR |
| `hopes-plans-ambitions` | phrasing | Hopes, plans and wishes with the conditional and aikoa | `conditional-full`, `ma-infinitive-forms` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and replying to others, and asking for clarification | `expressing-opinion` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information in a short, clear text on a familiar subject | `relaying-the-main-point`, `passive-past-and-perfect` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking for repetition and confirming details | `indirect-questions` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what one person says to another in everyday situations | `relaying-the-main-point`, `sina-and-te` | CEFR |
| `formal-register` | register | Formal emails and letters in kirjakieli: greetings, closings and the expected forms | `polite-requests`, `possessive-suffixes-production` | CEFR |
| `spoken-vs-written-finnish` | register | The deeper differences: hän vs se, possessive suffixes vs mun, me menemme vs me mennään, written subordinate clauses vs spoken ones | `kirjakieli-and-puhekieli`, `possessive-suffixes-production` | ISK [I] |
| `indirect-politeness` | register | Requests and suggestions through the passive, the conditional and the zero person instead of a direct you | `conditional-full`, `impersonal-passive-present` | ISK [I]; [I] |

**Placement.** B1 is the independence band: the full conditional, the relative pronoun in all
cases, the passive in all tenses, the *-maan* forms, essive and translative, and the zero person
(`zero-person`), which is very frequent in speech and instructions and has no equivalent in the
learners' languages [I]. `nominative-object-rule` is B1 because it applies to imperatives and
necessity forms learners already use. `discourse-particles-and-clitics` (*no*, *niin*, *kyl*,
*vaan*, *sit*, *ihan*, *-han*, *-pa*, *-s*) is its own phrasing concept because these carry
attitude in almost every spoken turn [I]. `indirect-politeness` covers the Finnish habit of
asking through the passive and conditional rather than a direct "you".

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (37)**
- Grammar (16): `referative-construction`, `temporal-construction`, `final-construction`, `agent-participle`, `participle-attributes`, `instructive-infinitive`, `potential-mood-recognition`, `passive-other-moods`, `causative-verbs`, `automative-verbs`, `nominalisation`, `comparison-advanced`, `concessive-and-conditional-connectives`, `matta-and-maton`, `necessive-on-tehtava`, `word-order-and-focus`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `contrastive-emphasis`, `assimilation-across-words`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-finnish`, `formal-spoken-standard`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `referative-construction` | grammar | The participle with a possessive suffix instead of an että-clause after verbs of saying and thinking | `possessive-suffixes-production`, `participles-as-adjectives-basic` | ISK [I]; written-only *(judgement)* |
| `temporal-construction` | grammar | The temporal construction for when and after, with a possessive suffix or a genitive doer | `possessive-suffixes-production`, `participles-as-adjectives-basic` | ISK [I] |
| `final-construction` | grammar | The -kseen form for in order to, in writing | `possessive-suffixes-production` | ISK [I] |
| `agent-participle` | grammar | The doer in the genitive before a participle (isän rakentama), in writing, fixed phrases and short spoken forms (mun tekemä) | `participles-as-adjectives-basic`, `genitive-singular` | ISK [I] |
| `participle-attributes` | grammar | The four participles with their own complements before the noun, as in the news | `participles-as-adjectives-basic` | ISK [I] |
| `instructive-infinitive` | grammar | The -en form of the second infinitive for manner, in writing and fixed phrases | `ma-infinitive-forms` | ISK [I] |
| `potential-mood-recognition` | grammar | -ne- forms and lienee for probability in formal text; recognition only | `conditional-full` | ISK [I]; recognition policy |
| `passive-other-moods` | grammar | The passive conditional, and its spoken use as a suggestion | `passive-past-and-perfect`, `conditional-full` | ISK [I] |
| `causative-verbs` | grammar | -tta- verbs for making or having something done, as a derivation pattern | `verb-types-present` | ISK [I] |
| `automative-verbs` | grammar | -UtU-, -stU- and -ntU- verbs for something changing on its own, paired with their transitive verbs | `causative-verbs` | ISK [I] |
| `nominalisation` | grammar | -minen, -us, -ys, -mus and -ja nouns, and the noun-heavy style of written reports | `ma-infinitive-forms` | ISK [I] |
| `comparison-advanced` | grammar | Comparison with the partitive instead of kuin, superlatives in cases, and yhä with the comparative | `comparative-superlative` | ISK [I] |
| `concessive-and-conditional-connectives` | grammar | siitä huolimatta, mikäli, ellei and joskin, building on vaikka (owned by more-subordinators) | `more-subordinators` | ISK [I] |
| `matta-and-maton` | grammar | -matta for without doing and -maton adjectives for not done or without | `ma-infinitive-forms` | ISK [I] |
| `necessive-on-tehtava` | grammar | The -tava participle for what must be done, in formal text | `necessity-genitive-subject`, `participle-attributes` | ISK [I] |
| `word-order-and-focus` | grammar | Free word order for topic and focus: known information first, new information last, and contrastive fronting | `existential-sentences` | ISK [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and press vocabulary, including public service media and the wording of news reports | `everyday-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Parliament, government, municipalities and wellbeing services counties, elections, welfare and migration | `news-and-media-vocab` | CEFR; [I] |
| `business-and-economy-vocab` | vocabulary | Companies, the labour market, collective agreements, finance and trade | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Climate, energy, forests, recycling, health research and technology in the news | `news-and-media-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, music, design and reviews | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Derivational suffixes and long compounds, to understand and form words never seen before | `compound-nouns`, `nominalisation` | ISK [I] |
| `contrastive-emphasis` | pronunciation | Emphasis through stress, word order and particles rather than a large pitch movement | `sentence-stress-and-rhythm`, `intonation-patterns` | STY [I] |
| `assimilation-across-words` | pronunciation | n assimilating to the next consonant within and across words, and other sandhi of connected speech, accepted and never required; recognition only | `boundary-gemination` | STY [I] |
| `argument-connectors` | phrasing | Connectors for adding, contrasting, conceding and concluding in an argument | `connector-adverbs` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and setting out the opposite with vaikka, toisaalta and sen sijaan | `concessive-and-conditional-connectives` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, building on others' ideas and keeping a discussion moving | `indirect-questions`, `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with the conditional, ehkä, kai, varmaan and the particles | `conditional-full`, `discourse-particles-and-clitics` | CEFR |
| `online-collaboration` | phrasing | Linking contributions to others' in group work online, handling misunderstandings and disagreements | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing plainly but politely, as Finnish norms allow, without personal attack | `hedging-and-nuance`, `expressing-opinion` | CEFR; [I] |
| `reformulating` | phrasing | Saying it another way, clarifying and correcting yourself | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts in your field | `summarising-a-short-text`, `indirect-questions` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument, weighing advantages and disadvantages | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs of everyday and written Finnish, with their cases | `verb-government-cases` | CEFR |
| `professional-writing-register` | register | Reports, applications and work emails: neutral tone, plain style and expected formulas | `formal-register`, `nominalisation` | CEFR |
| `everyday-colloquial-finnish` | register | Helsinki slang basics and youth speech on top of general puhekieli: slang words, English loans and casual word order | `spoken-vs-written-finnish`, `everyday-slang-and-loans` | PAU [I]; UK [I] |
| `formal-spoken-standard` | register | The register of news reading, speeches and official talk, where written forms are spoken: hän, possessive suffixes, written verb forms | `spoken-vs-written-finnish` | ISK [I] |

**Placement.** B2 is written Finnish: the participial constructions (referative, temporal,
final, agent participle), participial attributes, derivation (causative and automative verbs,
nouns from verbs) and the potential mood for recognition. Natives write these and read them in
the news but rarely say them, so they are reading targets first and writing targets in formal
tasks *(judgement)*. `formal-spoken-standard` names the register of news reading and speeches,
where kirjakieli is spoken. `everyday-colloquial-finnish` adds Helsinki slang and youth speech
on top of the general puhekieli taught since A1.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (28)**
- Grammar (6): `nominal-vs-verbal-style`, `topic-drop-and-ellipsis`, `colloquial-syntax`, `aspect-through-case`, `clitic-combinations`, `rare-cases-recognition`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `dialect-pronunciation`.
- Phrasing (10): `particle-nuance`, `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `dialect-awareness`, `official-finnish`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `nominal-vs-verbal-style` | grammar | Choosing nominal or verbal style by genre, unpacking long participle phrases and rewriting one into the other | `nominalisation`, `participle-attributes` | ISK [I] |
| `topic-drop-and-ellipsis` | grammar | Dropped subjects and verbs in speech and messages, understood and used appropriately | `word-order-and-focus` | ISK [I] |
| `colloquial-syntax` | grammar | Patterns of fast speech: repeated pronouns, että at the end, niinku as a link, mikä as a relative, se before names | `everyday-colloquial-finnish`, `relative-joka` | ISK [I]; UK [I] |
| `aspect-through-case` | grammar | How the choice of partitive or total object changes the meaning of a whole sentence, and the hard cases | `object-cases`, `nominative-object-rule` | ISK [I]; KAR [I] |
| `clitic-combinations` | grammar | -kohan, -kos, -pas, -hAn with -kO and other stacked clitics, and the nuance each adds | `discourse-particles-and-clitics` | ISK [I] |
| `rare-cases-recognition` | grammar | The rare cases in fixed phrases and formal writing, recognised; ilman with the partitive as the everyday alternative; recognition only | `essive-and-translative` | ISK [I]; recognition policy |
| `academic-lexicon` | vocabulary | The general academic vocabulary of reports, essays and lectures, including the native Finnish terms for international words | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Common proverbs, quotations from songs, films, literature and the Kalevala, and references natives allude to | `idioms` | CEFR |
| `synonym-precision` | vocabulary | Near-synonyms and their differences in meaning, register and collocation | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Slang of films, series and youth speech, and regional colloquial words in general use | `everyday-colloquial-finnish` | PAU [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, impatience and emphasis within Finnish's narrow pitch range | `contrastive-emphasis`, `intonation-patterns` | STY [I] |
| `dialect-pronunciation` | pronunciation | Following regional colloquial Finnish at speed: southwestern, Tampere, Savo, Ostrobothnian, northern and eastern features; recognition only | `connected-speech-reductions`, `diphthongs` | ISK [I] |
| `particle-nuance` | phrasing | Stressed and combined particles and the fine attitudes they signal | `discourse-particles-and-clitics` | ISK [I] |
| `debate-and-persuasion` | phrasing | Arguing a case at length, anticipating objections and persuading | `structuring-an-argument`, `polite-disagreement` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Finnish cultural references (sisu, the sauna, the cottage, Juhannus) to people who do not share them | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Natural use of idioms, particles and fixed expressions without visible searching | `idioms`, `discourse-particles-and-clitics` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using the dry irony and understatement of Finnish humour | `hedging-and-nuance`, `idioms` | CEFR; [I] |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote with timing, the historic present and listener involvement | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, compound and case wordplay, and the styles of Finnish comedy | `idioms`, `compound-nouns` | CEFR |
| `written-cohesion` | phrasing | Linking a long text with reference words, connectors and word order | `argument-connectors`, `word-order-and-focus` | CEFR |
| `register-switching` | register | Moving smoothly between kirjakieli, neutral puhekieli and slang as the situation changes | `formal-register`, `everyday-colloquial-finnish` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register to platform and audience online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing and insults, which are frequent in Finnish speech, and how strong each is; milder euphemisms may be produced; the strong words recognition only | `colloquial-lexicon` | CEFR; [I] |
| `literary-and-journalistic-register` | register | The conventions of literary prose and of quality journalism | `participle-attributes`, `formal-spoken-standard` | CEFR |
| `dialect-awareness` | register | The main dialect groups, the pronoun forms each uses; recognition only | `spoken-vs-written-finnish` | ISK [I] |
| `official-finnish` | register | Reading letters and decisions from Kela, Migri and other authorities, and explaining them in plain Finnish | `everyday-admin-vocab`, `nominal-vs-verbal-style` | [I] |

**Placement.** C1 grammar covers the edges: aspect carried by object case, clitic
combinations, the rare cases, nominal style, and the syntax of fast speech
(`colloquial-syntax`, `topic-drop-and-ellipsis`). `dialect-awareness` serves the variety policy
(recognition of the main dialect groups, never production), and `official-finnish` serves
reading letters from Kela, Migri and other authorities and explaining them in plain Finnish.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (17)**
- Grammar (3): `literary-and-archaic-forms`, `stylistic-word-order`, `orthography-and-norm-points`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `literary-and-archaic-forms` | grammar | The fifth infinitive, older case and possessive forms, and the language of the Kalevala, hymns and older literature; recognition only | `rare-cases-recognition`, `potential-mood-recognition` | ISK [I]; recognition policy |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis, and control of information structure across long sentences | `word-order-and-focus`, `nominal-vs-verbal-style` | ISK [I] |
| `orthography-and-norm-points` | grammar | Compound spelling, capitalisation, Kotus recommendations, and spoken spellings used on purpose in writing | `compound-nouns`, `kirjakieli-and-puhekieli` | KS [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including historically loaded words | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of quantity, stress, rhythm and melody for fine distinctions of meaning | `expressive-intonation` | STY [I] |
| `regional-accents` | pronunciation | Following regional and dialect speech at natural speed; recognition only | `dialect-pronunciation` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant, understatement and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with modifiers, particles, clitics and degree words | `hedging-and-nuance`, `particle-nuance` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social and generational variation and the choice between kirjakieli and puhekieli signal | `dialect-awareness`, `register-switching` | CEFR |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `official-finnish`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Finnish and other norms of silence, directness, punctuality and personal space | `explaining-cultural-references`, `conversation-norms` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds three Finnish grammar ids: literary and
archaic forms (the fifth infinitive, older possessive and case forms, the language of the
*Kalevala* and older literature), stylistic word order, and the norm points of written Finnish
(compound spelling, capitalisation, spoken spellings in writing) *(judgement)*.

---

## Vocabulary targets per level

**Official and research lists.**

| Level | Source | Size | Status |
|---|---|---|---|
| A1–C2 | YKI tests (six levels aligned with CEFR) | no word list | [V] levels; no list as far as I know [I] |
| A1–B1 | Integration-training and S2 curricula (OPH) | topic lists, no ranked word list | [I] |
| all | Kotus, *Frequency List of Written Finnish Word Forms* (Kielipankki), from the Finnish Parole corpus | 17M running words; forms, not lemmas | [V]; licence on a linked metadata page, not read |
| all | Kielipankki, *Frequency Lexicon of the Finnish Newspaper Language* (taajuussanasto9996) | 9,996 lemmas from 43,999,826 words of newspaper text (2004) | [V, README read 2026-12-09] licence CC BY-ND-NC 1.0: internal checking only |

There is no CEFR-graded Finnish lexicon comparable to Kelly or SVALex that I know of [I]. Level
tags therefore come from Okiri's own frequency ranks plus the topic lists of the A1–B1
curricula *(judgement)*.

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These targets are planning numbers, not
research findings.** Finnish may need different numbers, for two reasons *(judgement; measure
on the frequency list before changing)*:
- **Derivation.** Finnish builds many lemmas from one root with productive suffixes (a
  causative, an automative, a nominalisation). If each counts as its own lemma, coverage per
  lemma is lower than in French; if transparent derivations count as known with their root, the
  French numbers may hold.
- **Compounds,** as in German and Swedish: transparent compounds count as known when their
  parts are known (`de.md` §3).

**Counting needs a lemmatiser.** A single Finnish noun has well over a dozen case forms in each
number, plus possessive suffixes and clitics, so word-form lists are close to useless for
teaching order [I]. Every count goes through a morphological analyser, and the spoken forms
(*mä*, *oon*, *mennään* as we, *kaks*) are mapped to their lemma before ranking
(`docs/languages/fi.md` §2.2).

**Spoken ranks.** Finnish subtitles and most written corpora are in kirjakieli, so they
under-count spoken forms. The spoken ranks come from transcripts of real speech
(`docs/languages/fi.md` §2).

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.**
- **Quantity** (`vowel-length`, `quantity-in-endings`): eight vowels, each short or long, with
  length written by doubling. Length distinguishes words and grammatical forms. This is the
  main intelligibility feature for learners from every native language served.
- **y, ö and ä** (`front-rounded-vowels`): the front rounded vowels and open *ä*, kept apart
  from *u*, *o* and *a*. Vowel harmony makes them predictable in endings (`vowel-harmony`).
- **Diphthongs** (`diphthongs`): said as one syllable, unlike vowel sequences across syllables.

**Consonants.**
- **Consonant length** (`consonant-length`): single vs double stops, nasals, *l*, *r* and *s*.
- **r** is trilled or tapped; **h** is pronounced before consonants (`letter-sound-correspondence`).
- **d** varies in speech; **b**, **g**, **f** and **š** appear in loans (`d-and-loan-sounds`).
- **Boundary gemination** (`boundary-gemination`) and **nasal assimilation**
  (`assimilation-across-words`): features of standard connected speech, accepted and never
  required.

**Prosody.**
- **Stress:** always on the first syllable (`first-syllable-stress`), secondary stress in long
  words (`long-word-rhythm`).
- **Intonation:** falling in statements and questions, with a narrow range
  (`intonation-patterns`); emphasis through stress, order and particles (`contrastive-emphasis`).
  No question rise is taught.

**What can be scored automatically** *(judgement; the phonology notes `docs/curriculum/phonology/fi.md`
are the authority, changed 2026-12-09 after review)*: today, transcript matching misses most
Finnish pronunciation errors, because the recogniser's language model writes the intended word.
Every pronunciation concept is practice only (D8) and is proven by listening-discrimination
items, not by Say-it.
- scorable once duration and forced-alignment scoring exist (planned, not built): vowel and
  consonant length (duration ratios), *y*/*u*, *ö*/*o* and *ä*/*a*, first-syllable stress;
  *r* quality is missed in most words even then;
- with care: diphthong vs vowel sequence, *d* variants (accepted either way);
- feedback only, not scored: intonation, boundary gemination, regional variants (accepted,
  never marked wrong), fast-speech reductions (recognition only).
- Azure's fi-FI pronunciation assessment, which lists fi-FI [V, 8 December 2026], is a possible
  benchmark for the MMS-based scorer the owner chose.

Every reference recording is made twice where the forms differ: kirjakieli for read text and
puhekieli for dialogue.

---

## Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `inner-local-cases`, `outer-local-cases`, `partitive-singular`: English uses prepositions and
  word order; case endings for everything English does with *in*, *to*, *from* and *some* are
  the heaviest load. Give many feed examples of the same noun in different cases.
- `object-cases`, `aspect-through-case`: English marks aspect with verb forms; Finnish with the
  object's case.
- `possession-minulla-on`: no verb for *have*; learners look for one.
- `no-articles-no-gender`: no articles is easy; learners over-translate *the* and *a* as *se*
  and *yksi*.
- `personal-pronouns`: *se* for people in speech sounds like *it* to English speakers; it is
  not rude.
- `false-friends`: some English loans shift meaning in Finnish slang.
- Pronunciation: `vowel-length` and `consonant-length` (English length is not phonemic in the
  same way), `front-rounded-vowels`, the trilled *r*, `first-syllable-stress` in names and
  loans; English diphthongisation of long vowels must not carry over.

### Spanish (es)

- `inner-local-cases`, `outer-local-cases`: as for English.
- `personal-pronouns`: Spanish drops subject pronouns, and so does written Finnish in the first
  and second person (*olen*), a positive transfer; speech uses the pronouns (*mä oon*).
- `negative-verb`: the inflected negative verb is new.
- `sina-and-te`: Finnish *sinä* to almost everyone is closer to Latin American *tú* norms in
  some countries than to *usted* norms.
- Pronunciation: no vowel or consonant length in Spanish (`vowel-length`, `consonant-length`);
  no front rounded vowels; the trilled *r* is a positive transfer; Spanish stress varies,
  Finnish stress does not.

### Simplified Chinese (zh-Hans)

- `inner-local-cases`, `partitive-singular`, `consonant-gradation-basics`, `noun-stem-types`:
  Mandarin has no inflection, so stems and endings carry the heaviest load. Plan extra spaced
  review and tile-based form building.
- `no-articles-no-gender`: Mandarin has no articles or gender either (positive); spoken
  Mandarin also uses one pronoun sound for he and she (positive for `personal-pronouns`).
- `existential-sentences`: Mandarin also puts the place first in existentials (positive).
- `yes-no-questions-ko`: Mandarin question particles are a partial bridge to *-ko*.
- Pronunciation: Finnish has no lexical tone, so pitch must not be used for words; long
  consonants and final consonants attract inserted vowels; pinyin *ü* helps with *y*.

### Hindi (hi)

- `inner-local-cases`, `postpositions-genitive`: Hindi uses postpositions after the noun, a
  positive bridge to Finnish cases and postpositions.
- `possession-minulla-on`: Hindi expresses possession with a postposition and *to be*
  (*mere paas hai*), a close positive transfer.
- `word-order-and-focus`: Hindi is verb-final with flexible order; Finnish is SVO by default but
  flexible, so the idea of order for focus transfers.
- `sina-and-te`: Hindi's three levels of *you* vs Finnish *sinä* to almost everyone.
- Many Hindi-speaking learners also know English: the English notes apply.
- Pronunciation: Hindi has vowel length (positive for `vowel-length`) and geminate consonants
  (positive for `consonant-length`); front rounded vowels are absent; Finnish *t* and *d* are
  dental, not retroflex.

### Brazilian Portuguese (pt-BR)

- `inner-local-cases`, `outer-local-cases`: as for Spanish.
- `personal-pronouns`: subject drop in written Finnish matches Portuguese habits; speech uses
  pronouns.
- `sina-and-te`: *você* is informal in Brazil, close to *sinä* (positive).
- Pronunciation: no vowel or consonant length; nasal vowels must not appear before *n* or *m*;
  *t* and *d* palatalised before *i* in Brazil must not carry over; inserted vowels after final
  consonants.

### French (fr)

- `inner-local-cases`, `outer-local-cases`, `partitive-singular`: French *du*, *de la* and *des*
  give a small bridge to the partitive for amounts (positive), but the Finnish partitive does
  much more.
- `no-articles-no-gender`: French learners must stop marking gender and articles.
- `sina-and-te`: French *vous* norms do not transfer; Finnish uses *sinä* far more widely.
- Pronunciation: French has front rounded vowels (positive for `front-rounded-vowels`); French
  stress is phrase-final, Finnish is word-initial; French has no length contrast; the uvular
  *r* should become a trill (accepted at first, noted).

---

## Proving content and grading notes specific to this map

- **Two registers, both correct.** In informal tasks the grader accepts puhekieli and
  kirjakieli forms, and natural mixes (*mä olen*). In formal tasks from B1 it flags spoken forms
  with a note (`spoken-vs-written-finnish`), never as wrong in meaning.
- **Endings are graded at the morpheme level.** A wrong case ending, a missing gradation or a
  vowel-harmony error is marked separately from the word choice, so feedback names the concept
  (`inner-local-cases`, `consonant-gradation-basics`). A typed harmony error (*-ssa* for *-ssä*)
  is charged to the concept that owns the ending (`inner-local-cases`, `outer-local-cases`,
  `partitive-singular`, `yes-no-questions-ko`, `verb-types-present`), whose productive proof
  includes the harmony variant; `vowel-harmony` is a pronunciation concept (D8) and gets
  feedback only.
- **One form, one owner.** Where a form is named by two concepts (a grammar concept and a
  phrasing concept that uses it), evidence credits the concept the item's task targets; forms
  are not double-counted (review 2026-12-09).
- **Answer formats.** Ending tiles for case and person forms from A1 (pick the stem, then the
  ending), because typing full forms is hard at first; free typing from A2.
- **Normalisation.** The grader lemmatises both registers to the same lemma, so *mä*, *minä*
  and *mie* count as the same word (`docs/languages/fi.md` §2.2).
- **Recognition-only concepts** (description ending "recognition only", the `ln.md` §12
  convention): `possessive-suffix-recognition`, `potential-mood-recognition`,
  `rare-cases-recognition`, `literary-and-archaic-forms`, `dialect-awareness`,
  `strong-language-awareness` (the strong words; euphemisms may be produced), and the
  pronunciation concepts `connected-speech-reductions`, `boundary-gemination`,
  `assimilation-across-words`, `dialect-pronunciation` and `regional-accents`. They are proven
  by listening and reading items only and count for level-up only after the owner's FE-21
  exemption.

---

## Judgement calls to verify

In rough order of impact:
1. **Every example form is [I].** A native reviewer checks the forms named in descriptions,
   especially the spoken spellings, before content is authored.
2. **The two-track policy from A1.** Teaching *mä*, *oon* and *me mennään* alongside the written
   forms from the first week. Check with teachers of Finnish as a second language whether the
   double load at A1 slows learners down, and whether to delay one track for some learners.
3. **All six local cases at A1** and the order of A1–A2 morphology. Compare with the
   integration-training curriculum and the *Suomen mestari* order.
4. **Possessive suffixes recognised at A2, produced in writing at B1.**
5. **Participial constructions at B2 as reading targets.** Some syllabi put them at B1 for
   reading.
6. **Leaving out `question-intonation`.** Confirm that Finnish questions do not rise.
7. **Vocabulary targets for an agglutinative, derivation-rich language** (§ Vocabulary targets).
8. **Which spoken spellings to accept** in chat-style answers.
9. **Frequency-list licences** (Kotus Parole list, the newspaper lexicon is ND-NC, Suomi24 is
   ACA+NC, Lahjoita puhetta needs a fee for commercial use).
10. **The dialect pronoun forms** accepted in grading.
11. **The A1 proving load** (review 2026-12-09, reviewer B): A1 has 49 level-up concepts, 26 of
    them grammar, each with a productive proof. The notes now treat forms taught later
    (conditional chunks, *että*, *nimeni on*) as unanalysed chunks and narrow the
    `outer-local-cases` proof to pronoun chunks and listed place names. Whether to go further
    (re-level `compound-nouns` to A2 for production, or prove more A1 grammar by recognition)
    is an owner decision; see `docs/curriculum/reviews/fi.md`, disagreement log.
12. **False friends for es, pt-BR, fr, hi and zh-Hans** are pending: the note gives an English
    list only. The lists are built from dictionary checks before `false-friends` content is
    authored for those learners.

---

## Sources

- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume*. (Via `can-do.md`.)
- Hakulinen, A., Vilkuna, M., Korhonen, R., Koivisto, V., Heinonen, T. R., & Alho, I. (2004).
  *Iso suomen kielioppi*. SKS. Online edition (VISK) by Kotus. [I]
- Karlsson, F. *Finnish: An Essential Grammar*. Routledge (several editions). [I]
- Kielipankki. *Frequency List of Written Finnish Word Forms* (Kotus; Finnish Parole corpus,
  17M words). https://www.kielipankki.fi/?p=17145 [V, read 8 December 2026]
- Kielipankki. *Frequency Lexicon of the Finnish Newspaper Language* (taajuussanasto9996),
  README: "License: CC BY-ND-NC 1.0"; the 9,996 most common lemmas, compiled in 2004 from
  43,999,826 words of newspaper text. https://www.kielipankki.fi/download/taajuussanasto9996/README.txt
  [V, read 2026-12-09]
- Kotus. *Kielitoimiston sanakirja*. https://www.kielitoimistonsanakirja.fi [V that it serves]
- Kotus. Open data and licensing (primary licence CC BY 4.0 [I]; the page was not read: the URL
  https://kotus.fi/en/corpora_and_other_material/about_the_corpora_and_other_material/open_data_and_licensing
  returned Kotus's "page not found" page on 2026-12-09 [V])
- Paunonen, H. *Tsennaaks stadii, bonjaaks slangii: Stadin slangin suursanakirja*. [I]
- *Puhutsä suomee?* Spoken Finnish online materials.
  https://sites.google.com/view/puhekielikurssi/puhekielen-verkkokurssi/for-students [V exists; read 2026-12-09: module titles attest *mä*, *sä*, *sul*, *oot*, *Onks*, *Meneeks*, *Mennäänks*, *muuttanu*]
- Suomi, K., Toivanen, J., & Ylitalo, R. (2008). *Finnish Sound Structure*. University of Oulu. [I]
- Uusi kielemme. https://uusikielemme.fi [V that the site serves]
- YKI test: six levels aligned with CEFR (A1 = 1 ... B1 = 3 ... C2 = 6).
  https://en.wikipedia.org/wiki/YKI_test [V, read 2026-12-09]; the Migri page
  https://migri.fi/en/national-certificate-of-language-proficiency-yki- returned HTTP 403 to the evidence pass on 2026-12-09 and was not read [I]
- Wikipedia. *Finnish grammar*. https://en.wikipedia.org/wiki/Finnish_grammar [V, read 2026-12-09];
  used for the forms named in `notes/fi.md` Sources lines.
- International Phonetic Association. List of the Illustrations of the IPA published in JIPA since 1998.
  https://www.internationalphoneticassociation.org/content/audio-files-illustrations-ipa-public [V, read
  2026-12-09]: no Finnish entry.
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/de.md` (structure, compound rule);
  `docs/launch-languages.md` §3; `docs/redesign-pass3-notes.md` (owner decisions of 8 December
  2026); `docs/languages/fi.md`.


---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4. Every universal domain of STANDARD §3.3
is mapped to concepts of this map or marked `n/a` with a reason true of Finnish; the one shared
id the map leaves out has its own row; every other concept that is neither a shared id nor named
in a domain row is listed in a `specific` row. Claims about Finnish in the notes are [I] unless
marked otherwise; the domain list is [V-doc] (STANDARD §3.3). The 8 concepts added on 9 December
2026 came out of this check (see Changes in the header).

```coverage
g-nominal-classification | no-articles-no-gender | No grammatical gender or noun classes; one third-person pronoun for he and she [I]
g-determiners-definiteness | no-articles-no-gender, existential-sentences, word-order-and-focus, demonstratives | No articles; definiteness shows mainly through word order and existential order; object case marks boundedness and quantity, not definiteness, and overlaps with the/some only for mass and plural objects; spoken se and yks are not articles [I]
g-number | nominative-plural-t, partitive-singular, plural-stem-i, partitive-plural, genitive-plural, plural-only-nouns | Plural -t and -i-; numerals other than one take the partitive singular [I]
g-personal-reference | personal-pronouns, verb-types-present, olla-present | Person marked on the verb; written first and second person drop the pronoun, speech keeps it; se and ne for people in speech [I]
g-present-nonpast | verb-types-present | Personal endings on the stem across six verb types [I]
g-core-irregular-verbs | olla-present, common-verbs, past-of-frequent-verbs | Finnish verbs are largely regular by type; olla and a few frequent verbs (nähdä, tehdä) are taught as chunks [I]
g-copula-existential | olla-present, existential-sentences | olla for identity and description; place-first existential sentences [I]
g-possession | possession-minulla-on, genitive-singular, possessive-suffix-recognition, possessive-suffixes-production | No have-verb: adessive plus on; genitive and possessive suffixes for possessors [I]
g-negation-basic | negative-verb, echo-answers | The inflected negative verb plus the stem; ei alone as no [I]
g-questions-basic | yes-no-questions-ko, question-words | Clitic -ko/-kö on the fronted word; spoken -ks [I]
g-modification-basic | common-adjectives, adjective-case-agreement, predicative-partitive | Adjectives precede the noun and agree in case and number; predicative partitive with mass and plural subjects [I]
g-space-basic | inner-local-cases, outer-local-cases, postpositions-genitive, motion-and-direction | Six local cases and genitive postpositions instead of prepositions [I]
g-modality-basic | infinitive-after-verbs, necessity-genitive-subject | haluta, voida, osata, saada plus the basic infinitive at A1, with täytyy and pitää as chunks; must with the genitive subject is analysed from A2 [I]
g-future-near | present-for-future | No future tense; the present with a time word, and aikoa plus the infinitive [I]
g-past-core | past-of-frequent-verbs, past-tense-imperfect, past-negative, perfect-tense | Imperfect for completed events; perfect for experience and present relevance [I]
g-past-aspect | perfect-tense, object-cases, aspect-through-case | No habitual vs completed split in the past tenses; boundedness is marked by the object case (partitive vs total object) [I]
g-future-simple | present-for-future | No future tense distinct from the present; the same concept covers both future domains [I]
g-object-reference | object-cases, nominative-object-rule | Object case (partitive, genitive-form, nominative) and personal pronouns in -t [I]
g-reflexive-middle | reflexive-itse, automative-verbs | itse with possessive suffixes for reflexives; middle meaning by derived automative verbs [I]
g-imperative | imperative-singular, imperative-plural-and-lets | Singular imperative at A1, plural and the passive as let's at B1 [I]
g-comparison | comparative-superlative, comparison-advanced | -mpi and -in with kuin, then the partitive comparative [I]
g-adverbs | time-expressions-cases, adverbs-sti | Many Finnish adverbials are case forms (time-expressions-cases, A2); the -sti derivation and hyvin, paljon, vähän are also A2 [I]
g-time-relations | time-expressions-cases, perfect-tense, ma-infinitive-forms | sitten and päästä for ago and in, juuri for just, lähtien and alkaen for since (A2); the perfect with a duration for since and for; in progress (olla -massa) only at B1 (ma-infinitive-forms), later than the domain's A2 [I]
g-deixis | demonstratives | tämä, tuo, se and the spoken tää, toi, se [I]
g-quantity | partitive-singular, partitive-plural, numbers-time, numerals-in-cases, indefinite-pronouns | Amounts are marked by the partitive; numerals inflect like nouns [I]
g-relative-basic | relative-joka, colloquial-syntax | late: joka inflects in every case and number, so it needs case agreement and the plural stem (A2) first; placed at B1 as in the Suomen mestari order [I]
g-necessity-obligation | necessity-genitive-subject, necessive-on-tehtava | Genitive subject with täytyy, pitää, tarvitsee; the -tava form in formal text [I]
g-word-order-clauses | existential-sentences, subordinators-etta-kun-koska-jos, word-order-and-focus, stylistic-word-order | SVO by default, the same order in subordinate clauses, and free order for topic and focus [I]
g-case-system | partitive-singular, genitive-singular, inner-local-cases, outer-local-cases, object-cases, plural-stem-i, genitive-plural, essive-and-translative, abstract-local-case-uses, verb-government-cases, rare-cases-recognition | About fifteen cases, obligatory from A1 [I]
g-conditional-hypothesis | conditional-politeness, conditional-full, if-clauses-real-unreal | The -isi- conditional in both clauses for unreal conditions [I]
g-mood-intro | n/a | No subjunctive: irrealis is marked by the conditional mood (g-conditional-hypothesis); the potential mood is in g-mood-full [I]
g-anteriority-past | pluperfect | olin plus the -nut participle [I]
g-pronoun-system-extended | demonstratives, question-words, possessive-suffix-recognition, possessive-suffixes-production, reflexive-itse | Demonstrative and interrogative pronouns inflect for case; possession uses the genitive and suffixes, not possessive pronouns [I]
g-relative-extended | relative-joka, colloquial-syntax | joka in all cases covers relatives with prepositions; spoken mikä as a relative [I]
g-nonfinite-basic | infinitive-after-verbs, ma-infinitive-forms | The basic infinitive after verbs; the -maan, -massa, -masta forms [I]
g-reported-speech-basic | subordinators-etta-kun-koska-jos, indirect-questions | että clauses and -ko questions for reporting [I]
g-negation-extended | past-negative, clitics-kin-kaan, indefinite-pronouns, matta-and-maton | -kaan, kukaan and mikään in negative scope; -matta and -maton [I]
g-passive | impersonal-passive-present, passive-past-and-perfect, passive-other-moods | The impersonal passive (no agent) in all tenses and moods [I]
g-counterfactual-past | conditional-full, if-clauses-real-unreal | The perfect conditional (olisin tehnyt) in both clauses [I]
g-mood-full | conditional-full, imperative-plural-and-lets, potential-mood-recognition | Four moods: indicative, conditional, imperative and the rare potential (recognition) [I]
g-reported-speech-full | indirect-questions, referative-construction | Reported speech with että or the referative participle construction; no obligatory backshift [I]
g-future-anteriority | perfect-tense, temporal-construction | Anteriority in the future uses the perfect (kun olen ...); there is no future perfect [I]
g-causative | causative-verbs | Derived -ttA- causative verbs [I]
g-information-structure | word-order-and-focus, contrastive-emphasis, discourse-particles-and-clitics | Topic first, focus by fronting and clitics (-hAn, -pA); no cleft construction is needed [I]
g-nonfinite-advanced | participles-as-adjectives-basic, participle-attributes, agent-participle, referative-construction, temporal-construction, final-construction, instructive-infinitive, matta-and-maton | The participial and infinitival constructions that replace subordinate clauses in writing [I]
g-indefinites | indefinite-pronouns | joku, jokin, kukaan, mikään, kaikki, jokainen [I]
g-literary-forms | potential-mood-recognition, rare-cases-recognition, literary-and-archaic-forms | Potential mood, rare cases, fifth infinitive and older forms, recognition only [I]
g-sequence-of-tenses | referative-construction, if-clauses-real-unreal | Tense across clauses shows in the choice of participle in the referative construction (-vAn for simultaneous, -neen for earlier) and in conditional agreement [I]
g-formal-syntax | participle-attributes, nominal-vs-verbal-style, official-finnish | Formal written syntax is the participle-heavy, nominal style of official and news text [I]
g-aspectual-periphrases | ma-infinitive-forms, aspect-through-case | olla -massa for progressive, -maan for going to; aspect otherwise via object case [I]
g-nominal-style | nominalisation, nominal-vs-verbal-style | -minen nouns and the noun-heavy style of reports [I]
p-segmental-inventory | vowel-length, consonant-length, front-rounded-vowels, diphthongs, d-and-loan-sounds | Phonemic length for vowels and consonants, front rounded vowels, trilled r [I]
p-sound-spelling | letter-sound-correspondence, vowel-harmony, quantity-in-endings | Near one-to-one spelling; doubled letters mark length; harmony chooses the ending vowel [I]
p-alphabet-script | alphabet-and-spelling-aloud | Latin alphabet with å, ä, ö [I]
p-prosody-word | first-syllable-stress, long-word-rhythm | Fixed first-syllable stress, secondary stress in long words; no tone [I]
p-intonation | sentence-stress-and-rhythm, intonation-patterns, contrastive-emphasis, expressive-intonation | Falling melody in statements and questions; narrow pitch range [I]
p-connected-speech | spoken-finnish-reductions, connected-speech-reductions, boundary-gemination, assimilation-across-words | Puhekieli reductions, boundary gemination and nasal assimilation [I]
p-varieties | dialect-pronunciation, regional-accents | Regional colloquial Finnish for recognition [I]
r-address-system | sina-and-te | sinä to almost everyone; te to one person in some formal settings [I]
r-spoken-vs-written | kirjakieli-and-puhekieli, spoken-vs-written-finnish | Two registers taught side by side from A1 [I]
r-register-levels | formal-register, formal-spoken-standard, everyday-colloquial-finnish, register-switching | Kirjakieli, spoken standard, puhekieli and slang [I]
r-informal-and-youth | everyday-slang-and-loans, everyday-colloquial-finnish, colloquial-lexicon, colloquial-syntax | Helsinki slang and youth speech [I]
v-variety-and-borrowing | everyday-slang-and-loans, colloquial-lexicon, dialect-awareness | English loans in slang, Helsinki slang, dialect words [I]
v-confusable-verbs | confusable-verb-pairs | tietää, tuntea, osata; tuoda and viedä; lähteä and jättää [I]
v-institutional-lexicon | everyday-admin-vocab, official-finnish | Kela, Migri and authority letters [I]
shared:question-intonation | n/a | Finnish marks questions with -ko/-kö or a question word, and question melody falls like a statement, so a rising question pattern is not taught (see A1 placement) [I]
specific | consonant-gradation-basics, noun-stem-types, compound-nouns, liking-with-elative, passive-as-we, conjunctions-ja-mutta-tai-vai | A1 Finnish-specific grammar: gradation, stems, compounds, elative government, the spoken we-form, vai vs tai
specific | spoken-finnish-reductions | A1 puhekieli pronunciation (also in p-connected-speech)
specific | telling-what-you-did | A2 phrasing for narrating past events with the past and perfect; not a shared id
specific | clitics-kin-kaan, more-subordinators, connector-adverbs, zero-person, reverse-gradation, numerals-in-cases | Finnish-specific grammar A2-B1: clitics, subordinators, connectors, the zero person, reverse gradation, inflected numerals
specific | concessive-and-conditional-connectives, discourse-particles-and-clitics, clitic-combinations, topic-drop-and-ellipsis, orthography-and-norm-points | Connectives, particles and clitics, ellipsis, norm points of written Finnish
specific | conversation-norms, indirect-politeness, everyday-colloquial-finnish, formal-spoken-standard, dialect-awareness, official-finnish, particle-nuance | Finnish register and pragmatics: silence and directness, indirect requests, spoken standard, dialects, particle nuance
```

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/fi.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (59 concepts)

```concepts
no-articles-no-gender | No articles, no gender | grammar | A1 | - | cando.a1.grammar | Finnish has no articles and no grammatical gender; one pronoun covers he and she; definiteness shows mainly in word order; object case marks boundedness, not definiteness
personal-pronouns | Pronouns, written and spoken | grammar | A1 | no-articles-no-gender | cando.a1.grammar, cando.a1.speaking | minä, sinä, hän, me, te, he in writing; mä, sä, se, me, te, ne in speech, where se and ne also refer to people; both taught from the start
olla-present | olla | grammar | A1 | personal-pronouns | cando.a1.grammar, cando.a1.speaking | olen, olet, on, olemme, olette, ovat, and the spoken oon, oot, on, ollaan, ootte, on
verb-types-present | Present tense and verb types | grammar | A1 | olla-present, consonant-gradation-basics | cando.a1.grammar | Personal endings on the verb stem, how to find the stem in verb types 1 to 6, and the spoken third person plural with the singular form
negative-verb | The negative verb | grammar | A1 | verb-types-present | cando.a1.grammar | en, et, ei, emme, ette, eivät plus the verb stem; spoken me ei and ne ei; ei alone as the everyday no
yes-no-questions-ko | Questions with -ko and -kö | grammar | A1 | verb-types-present | cando.a1.interaction, cando.a1.grammar | The verb first with -ko or -kö; the spoken -ks (onks, tuuks) and the tag eiks
question-words | Question words | grammar | A1 | verb-types-present | cando.a1.interaction | mikä, kuka, missä, mistä, mihin, milloin, miten, miksi and paljonko, with their spoken short forms
echo-answers | Answering by repeating the verb | grammar | A1 | yes-no-questions-ko, negative-verb | cando.a1.interaction | Saying yes by repeating the verb and no with the negative verb; joo as the everyday yes and kyllä as the emphatic one
nominative-plural-t | Basic form and plural -t | grammar | A1 | no-articles-no-gender | cando.a1.grammar, cando.a1.vocabulary | The basic form and the plural -t added to the word stem
consonant-gradation-basics | Consonant gradation | grammar | A1 | nominative-plural-t | cando.a1.grammar, cando.a1.reading | kk to k, pp to p, tt to t, and the frequent weak grades (k dropped, p to v, t to d, nk to ng, nt to nn) when an ending closes the syllable
noun-stem-types | Word stems | grammar | A1 | consonant-gradation-basics | cando.a1.grammar, cando.a1.vocabulary | The stem every ending attaches to, and the frequent types (-i words with an e-stem, -nen words with -se-, -us words), learnt with each word
partitive-singular | The partitive | grammar | A1 | noun-stem-types | cando.a1.grammar | -a, -ä, -ta, -tä for amounts and mass nouns, after numbers other than one, and in negative sentences
genitive-singular | The genitive -n | grammar | A1 | noun-stem-types | cando.a1.grammar | -n for possession and before postpositions, and the genitive of names
inner-local-cases | In, out of, into | grammar | A1 | genitive-singular | cando.a1.grammar, cando.a1.speaking | Inessive -ssa, elative -sta and illative (-Vn, -hVn, -seen) for in, out of and into, and for most towns and countries
outer-local-cases | On, at, from, to | grammar | A1 | inner-local-cases | cando.a1.grammar, cando.a1.speaking | Adessive -lla, ablative -lta and allative -lle for on, at, from and to, for some places and for people
possession-minulla-on | minulla on | grammar | A1 | outer-local-cases, olla-present, partitive-singular | cando.a1.speaking, cando.a1.grammar | Having with the adessive and on (minulla on, mulla on); there is no verb for have
existential-sentences | Existential sentences | grammar | A1 | possession-minulla-on, partitive-singular | cando.a1.speaking, cando.a1.reading | The place first, then on, then the new thing; the partitive for an amount of something
demonstratives | tämä, tuo, se | grammar | A1 | personal-pronouns | cando.a1.grammar, cando.a1.interaction | tämä, tuo and se with the spoken tää, toi and se, in their most frequent cases
imperative-singular | Imperative | grammar | A1 | verb-types-present | cando.a1.listening, cando.a1.interaction | The singular imperative (the stem) as heard in instructions and signs, and älä for don't
infinitive-after-verbs | Verb plus infinitive | grammar | A1 | verb-types-present | cando.a1.grammar, cando.a1.interaction | haluan, voin, osaan and saan plus the basic infinitive
liking-with-elative | tykätä and pitää | grammar | A1 | inner-local-cases, verb-types-present | cando.a1.speaking | Liking with tykätä or pitää plus the elative; the frequent spoken tykätä taught first
passive-as-we | The spoken we-form | grammar | A1 | verb-types-present, personal-pronouns | cando.a1.speaking, cando.a1.grammar | me plus the passive (me mennään) as the normal spoken we-form, and the passive alone for let's; written me menemme recognised
conjunctions-ja-mutta-tai-vai | ja, mutta, tai, vai | grammar | A1 | verb-types-present | cando.a1.writing | Joining words and clauses; vai for or in questions and tai elsewhere
past-of-frequent-verbs | Past tense of frequent verbs | grammar | A1 | olla-present | cando.a1.speaking, cando.a1.online | Late A1, as chunks: olin, oli, menin, kävin, söin, tein, with their spoken forms
compound-nouns | Compound nouns | grammar | A1 | noun-stem-types | cando.a1.reading, cando.a1.vocabulary | The last part is the head and takes the endings; the first part is usually in the basic form, sometimes a genitive (kaupungintalo)
present-for-future | Present for the future | grammar | A1 | verb-types-present, infinitive-after-verbs | cando.a1.grammar, cando.a1.speaking | Finnish has no future tense: the present with a time word (huomenna) for plans and future events, and aikoa plus the infinitive for intentions
everyday-vocab | Everyday words | vocabulary | A1 | noun-stem-types | cando.a1.vocabulary, cando.a1.listening | Core words for people, things and daily life, each with its stem
numbers-time | Numbers, prices and time | vocabulary | A1 | partitive-singular | cando.a1.listening, cando.a1.mediation | Numbers with the spoken yks, kaks, viis, kuus, seittemän and kaheksan, the partitive after numbers, prices in euros and the 24-hour clock
family-vocab | Family | vocabulary | A1 | noun-stem-types | cando.a1.speaking, cando.a1.vocabulary | Family members, with the spoken forms used inside families
food-drink-vocab | Food and drink | vocabulary | A1 | partitive-singular | cando.a1.vocabulary, cando.a1.reading | Foods, drinks and meals as on menus and shopping lists, with the partitive for amounts
home-vocab | Home | vocabulary | A1 | noun-stem-types | cando.a1.vocabulary, cando.a1.speaking | Rooms, furniture and household objects, including the sauna
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | Basic colours
body-vocab | Body | vocabulary | A1 | noun-stem-types | cando.a1.vocabulary | Parts of the body
clothing-vocab | Clothes | vocabulary | A1 | noun-stem-types | cando.a1.vocabulary | Everyday clothes, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.online | Weather words and sentences without a subject (sataa, on kylmä)
places-town-vocab | Places in town | vocabulary | A1 | inner-local-cases | cando.a1.vocabulary, cando.a1.reading | Shops, services and places, with the case each takes
directions-vocab | Directions | vocabulary | A1 | imperative-singular | cando.a1.listening, cando.a1.vocabulary | Left, right, straight on and position words inside instructions
jobs-vocab | Jobs | vocabulary | A1 | noun-stem-types | cando.a1.speaking, cando.a1.vocabulary | Job titles, gender-neutral in form, and saying what you do
days-months-seasons | Days, months and seasons | vocabulary | A1 | outer-local-cases | cando.a1.vocabulary, cando.a1.writing | Days, months and seasons, written lower case, with the case each time expression takes
common-adjectives | Common adjectives | vocabulary | A1 | noun-stem-types | cando.a1.vocabulary, cando.a1.speaking | Frequent adjectives, used after on at this level
common-verbs | Common verbs | vocabulary | A1 | verb-types-present | cando.a1.vocabulary | The most frequent verbs with their type and spoken forms marked
vowel-length | Short and long vowels | pronunciation | A1 | - | cando.a1.phonology, cando.a1.listening | Every vowel is short or long, written single or double; length changes the word
consonant-length | Short and long consonants | pronunciation | A1 | vowel-length | cando.a1.phonology, cando.a1.listening | Double consonants are held longer; vowel and consonant length together are the main intelligibility feature
front-rounded-vowels | y, ö and ä | pronunciation | A1 | - | cando.a1.phonology | The front vowels y, ö and ä, kept apart from u, o and a
diphthongs | Diphthongs | pronunciation | A1 | vowel-length | cando.a1.phonology | The diphthongs, each said as one syllable, and how they differ from two vowels in a row
vowel-harmony | Vowel harmony | pronunciation | A1 | front-rounded-vowels | cando.a1.phonology, cando.a1.grammar | Back vowels (a, o, u) and front vowels (ä, ö, y) do not mix in a native word, so endings come in a and ä versions; e and i are neutral
first-syllable-stress | Stress on the first syllable | pronunciation | A1 | - | cando.a1.phonology | Main stress always on the first syllable, and a lighter stress on odd syllables in long words
letter-sound-correspondence | One letter, one sound | pronunciation | A1 | vowel-length | cando.a1.phonology, cando.a1.reading | Spelling matches sound; the trilled r, h before consonants, ng and nk
spoken-finnish-reductions | Everyday spoken forms | pronunciation | A1 | personal-pronouns, olla-present | cando.a1.listening, cando.a1.phonology | The dropped vowels and consonants of puhekieli (mä, sä, oon, kaks, tääl, siel, mennään), heard and said from the start
d-and-loan-sounds | d and the loan sounds | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | d in the standard and its spoken variants, and b, g, f and š in loanwords
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | letter-sound-correspondence | cando.a1.writing, cando.a1.phonology | Letter names including å, ä and ö, and the symbols needed to spell an email address
introducing-yourself | Introducing yourself | phrasing | A1 | olla-present, question-words, greetings-politeness, kirjakieli-and-puhekieli, inner-local-cases, partitive-singular | cando.a1.speaking, cando.a1.interaction | Name, origin, where you live, age, job and languages, in the spoken and written forms, and asking the same of others
likes-and-dislikes | Likes and dislikes | phrasing | A1 | liking-with-elative | cando.a1.speaking, cando.a1.online | Saying what you like and dislike doing and having
everyday-transactions | Shops, cafés and kiosks | phrasing | A1 | numbers-time, infinitive-after-verbs | cando.a1.interaction, cando.a1.listening | Ordering, asking prices and paying, mostly by card, with the partitive for what you want
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes, past-of-frequent-verbs | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Finnish forms (etunimi, sukunimi, henkilötunnus)
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, inner-local-cases | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening | moi, hei, terve and moikka, huomenta, kiitos and kiitti, anteeksi, and the absence of an everyday word for please
kirjakieli-and-puhekieli | Written and spoken Finnish | register | A1 | personal-pronouns | cando.a1.listening, cando.a1.writing | The two registers every Finn uses: what changes between them (pronouns, short verb forms, the we-form, -ks questions, mun instead of suffixes) and when each is expected
sina-and-te | sinä and te | register | A1 | personal-pronouns | cando.a1.interaction | sinä is the normal way to address almost anyone; te to one person is formal, used in some service settings and to some elderly people
```

### A2 (43 concepts)

```concepts
past-tense-imperfect | Past tense | grammar | A2 | past-of-frequent-verbs, consonant-gradation-basics, verb-types-present | cando.a2.speaking, cando.a2.grammar | The -i- past with its stem changes by verb type
past-negative | Negative past | grammar | A2 | past-tense-imperfect, negative-verb | cando.a2.grammar | The negative verb plus the -nut or -nyt participle, plural -neet; spoken en ostanu
perfect-tense | Perfect | grammar | A2 | past-negative | cando.a2.grammar, cando.a2.speaking | olla plus the -nut participle for experience and present relevance, with the spoken forms
plural-stem-i | Plural cases with -i- | grammar | A2 | inner-local-cases, outer-local-cases | cando.a2.grammar | -i- before the endings of plural cases, and the stem changes it causes
partitive-plural | Partitive plural | grammar | A2 | plural-stem-i, partitive-singular | cando.a2.grammar | -ja, -jä, -ita and -itä for an amount of countable things and for plural objects
adjective-case-agreement | Adjectives agree in case | grammar | A2 | inner-local-cases | cando.a2.grammar | Adjectives and demonstratives take the same case and number as their noun
object-cases | Total and partial object | grammar | A2 | partitive-singular, genitive-singular | cando.a2.grammar, cando.a2.writing | Partitive for an ongoing or partial action and in negatives; -n in the singular and -t in the plural for a finished whole; personal pronouns with -t
necessity-genitive-subject | täytyy, pitää, tarvitsee | grammar | A2 | genitive-singular, infinitive-after-verbs | cando.a2.grammar, cando.a2.speaking | Necessity with the subject in the genitive (minun täytyy, mun pitää) and the verb in the third person
postpositions-genitive | Postpositions | grammar | A2 | genitive-singular | cando.a2.grammar | The genitive plus a postposition for place and time (edessä, vieressä, jälkeen, kanssa)
time-expressions-cases | Time in cases | grammar | A2 | outer-local-cases | cando.a2.grammar, cando.a2.listening | maanantaina, kesällä, tunnissa, viikon päästä, vuosi sitten, ensi viikolla, juuri for just and lähtien or alkaen for since, and the case behind each
conditional-politeness | Polite conditional forms | grammar | A2 | infinitive-after-verbs | cando.a2.interaction | The fixed polite forms haluaisin, voisitko, saisinko and olisiko, before the full conditional at B1
possessive-suffix-recognition | Possessive suffixes: recognition | grammar | A2 | genitive-singular | cando.a2.reading | -ni, -si, -nsa, -mme and -nne in writing and formal introductions recognised; speech uses mun and sun instead; recognition only
clitics-kin-kaan | -kin and -kaan | grammar | A2 | negative-verb | cando.a2.grammar | -kin for also and -kaan for not either, and the word they attach to
comparative-superlative | Comparison | grammar | A2 | adjective-case-agreement | cando.a2.grammar | -mpi and -in with their stems, kuin, and the irregular comparison of hyvä
subordinators-etta-kun-koska-jos | että, kun, koska, jos | grammar | A2 | conjunctions-ja-mutta-tai-vai | cando.a2.grammar | Frequent subordinators with unchanged word order; spoken et for että
verb-government-cases | Verbs and their cases | grammar | A2 | inner-local-cases, partitive-singular | cando.a2.grammar, cando.a2.vocabulary | Verbs that take a fixed case (odottaa and auttaa with the partitive, käydä with the inessive), learnt as units
impersonal-passive-present | The passive for people in general | grammar | A2 | passive-as-we | cando.a2.reading, cando.a2.grammar | The impersonal passive for what people do, on signs and in instructions
motion-and-direction | Where from and where to | grammar | A2 | inner-local-cases, outer-local-cases | cando.a2.grammar, cando.a2.speaking | Verbs of motion with the direction cases, and mistä, mihin and minne
reverse-gradation | Reverse consonant gradation | grammar | A2 | consonant-gradation-basics, noun-stem-types | cando.a2.grammar | Words whose basic form has the weak grade and whose inflected forms have the strong grade (hammas, hampaan; hypätä, hyppään): nouns in -e and -as and verb types 3 and 4, learnt by type
predicative-partitive | Partitive after olla | grammar | A2 | partitive-singular, partitive-plural | cando.a2.grammar, cando.a2.writing | The predicative adjective or noun in the partitive after a mass noun or a plural subject (hyvää, isoja) and in the nominative after a countable singular one
reflexive-itse | itse and reflexive meaning | grammar | A2 | possessive-suffix-recognition | cando.a2.grammar | itse in its cases with a possessive suffix (itseni, itsensä) for myself and herself, the spoken itte- forms, and itse for emphasis; many reflexive meanings are verbs of their own instead
numerals-in-cases | Numbers in cases and ordinals | grammar | A2 | numbers-time, inner-local-cases, outer-local-cases | cando.a2.grammar, cando.a2.listening | Ordinals (ensimmäinen, toinen), dates, and numbers taking case endings like nouns (kahdessa, kolmannella), with clock times using puoli, yli and vaille
adverbs-sti | Adverbs in -sti | grammar | A2 | adjective-case-agreement | cando.a2.grammar | Adverbs from adjectives with -sti, and the frequent irregular adverbs
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary, cando.a2.reading | Shops, quantities, prices, offers and paying by card or MobilePay
travel-transport-vocab | Travel and transport | vocabulary | A2 | motion-and-direction | cando.a2.vocabulary, cando.a2.listening | Tickets, apps, departures, platforms, delays and announcements
health-vocab | Health | vocabulary | A2 | possession-minulla-on | cando.a2.vocabulary, cando.a2.speaking | Illness and pain with the adessive (minulla on kuumetta), booking at the health centre, the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | verb-types-present | cando.a2.vocabulary, cando.a2.speaking | The day's routine verbs with their cases
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | liking-with-elative | cando.a2.vocabulary | Hobbies, sports, the cottage, the sauna and going out
describing-people | Describing people | vocabulary | A2 | adjective-case-agreement | cando.a2.vocabulary, cando.a2.speaking | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | possession-minulla-on | cando.a2.vocabulary, cando.a2.online | Feelings and moods, many with the adessive (minulla on tylsää)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | plural-stem-i | cando.a2.vocabulary | Forest, lakes, seasons in nature, plants and animals, and everyman's right as a word field
boundary-gemination | Doubled sounds across words | pronunciation | A2 | consonant-length | cando.a2.phonology, cando.a2.listening | The consonant doubled at the start of a word after certain forms in standard speech, heard and accepted, not required; recognition only
long-word-rhythm | Rhythm of long words | pronunciation | A2 | first-syllable-stress | cando.a2.phonology | Secondary stress and even rhythm in long compounds and case forms, without stressing the ending
quantity-in-endings | Length in endings | pronunciation | A2 | vowel-length, consonant-length | cando.a2.phonology, cando.a2.listening | Hearing and saying the long vowels of endings (illative, partitive, passive) and the consonant length that gradation changes
everyday-connectors | Everyday connectors | phrasing | A2 | subordinators-etta-kun-koska-jos | cando.a2.writing, cando.a2.speaking | ja, mutta, tai, vai, että, kun, koska, jos and sitten to join simple sentences into an account (the forms are owned by the two grammar concepts)
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | conditional-politeness, time-expressions-cases | cando.a2.interaction, cando.a2.online | Inviting, accepting, declining with a reason, suggesting a time and place, with mennäänkö as a suggestion
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, and the confirmation messages, including bank-ID log-in screens as text
relaying-the-main-point | Passing on the main point | phrasing | A2 | relaying-simple-information, subordinators-etta-kun-koska-jos | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement, with että-clauses
group-task-language | Working on a task together | phrasing | A2 | conditional-politeness, passive-as-we | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting with the we-passive, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | past-tense-imperfect, everyday-connectors | cando.a2.speaking, cando.a2.online | A short series of past events about the weekend, a trip or work, with simple time words
polite-requests | Polite requests | register | A2 | conditional-politeness, sina-and-te | cando.a2.interaction | Requests made polite with the conditional and questions, since Finnish has no everyday please word
informal-messages | Informal messages | register | A2 | kirjakieli-and-puhekieli, simple-online-posts | cando.a2.writing, cando.a2.online | Short chats and notes in written puhekieli, with its common spellings and abbreviations
conversation-norms | Silence, small talk and directness | register | A2 | greetings-politeness | cando.a2.interaction, cando.a2.mediation | Comfortable silence, little small talk with strangers, direct requests and meaning what you say, and how not to misread them
```

### B1 (44 concepts)

```concepts
pluperfect | Pluperfect | grammar | B1 | perfect-tense | cando.b1.grammar, cando.b1.writing | olin plus the -nut participle for an earlier past
conditional-full | The conditional | grammar | B1 | conditional-politeness | cando.b1.grammar, cando.b1.speaking | -isi- forms of all verb types, and the perfect conditional for the unreal past
if-clauses-real-unreal | Real and unreal conditions | grammar | B1 | conditional-full, subordinators-etta-kun-koska-jos | cando.b1.speaking, cando.b1.grammar | jos with the indicative for real conditions and the conditional in both clauses for unreal ones
relative-joka | Relative pronoun joka | grammar | B1 | adjective-case-agreement, plural-stem-i, partitive-plural | cando.b1.grammar, cando.b1.reading | joka in all cases and numbers; the spoken mikä as a relative recognised
indirect-questions | Indirect questions | grammar | B1 | yes-no-questions-ko | cando.b1.interaction, cando.b1.grammar | -ko on the first word for yes/no questions, and question words for open ones
possessive-suffixes-production | Possessive suffixes in writing | grammar | B1 | possessive-suffix-recognition | cando.b1.writing | Writing with -ni, -si and -nsa, the genitive pronoun before them, and -nsa referring back to the subject
passive-past-and-perfect | Passive in the past and perfect | grammar | B1 | impersonal-passive-present, perfect-tense | cando.b1.reading, cando.b1.grammar | The passive past, perfect and pluperfect and their negatives, and the spoken we-forms in the past
imperative-plural-and-lets | Plural imperative and let's | grammar | B1 | imperative-singular, passive-as-we | cando.b1.interaction | The plural imperative -kaa/-kää, the negative plural imperative älkää, and the written let's form -kaamme recognised; the spoken let's (the bare passive) is owned by passive-as-we
essive-and-translative | Essive and translative | grammar | B1 | genitive-singular | cando.b1.grammar | -na for a role or state and -ksi for becoming or changing, with their frequent chunks
ma-infinitive-forms | The -maan forms | grammar | B1 | infinitive-after-verbs, inner-local-cases | cando.b1.grammar | Going to do, being busy doing and coming from doing with -maan, -massa and -masta (-matta is taught in matta-and-maton)
indefinite-pronouns | joku, jokin, kukaan, mikään | grammar | B1 | partitive-singular | cando.b1.grammar | joku and jokin in their cases, kukaan and mikään in negative sentences, and kaikki and jokainen
nominative-object-rule | Objects with no ending | grammar | B1 | object-cases | cando.b1.grammar | Total objects without -n after imperatives, necessity expressions and the passive
abstract-local-case-uses | Local cases with abstract meanings | grammar | B1 | verb-government-cases | cando.b1.grammar, cando.b1.vocabulary | The local cases for topics, states, means and the person affected (puhua jostakin, minulle sopii)
zero-person | The zero person | grammar | B1 | necessity-genitive-subject | cando.b1.grammar, cando.b1.reading | Sentences with no subject that mean anyone or you in general, frequent in speech and instructions
more-subordinators | More subordinators | grammar | B1 | subordinators-etta-kun-koska-jos | cando.b1.writing | vaikka, jotta, ennen kuin, sen jälkeen kun and kunnes
connector-adverbs | Linking adverbs | grammar | B1 | more-subordinators | cando.b1.writing | siksi, sen takia, kuitenkin, lisäksi, sitten and eli
participles-as-adjectives-basic | Participles as adjectives | grammar | B1 | perfect-tense | cando.b1.reading | The present -va, past -nut and passive -ttu participles before nouns and on signs
genitive-plural | Genitive plural | grammar | B1 | plural-stem-i, genitive-singular | cando.b1.grammar | The genitive plural endings -en, -den, -tten, -iden and -itten, which stem types take which, and the genitive plural before postpositions and in necessity sentences
plural-only-nouns | Plural-only nouns | grammar | B1 | nominative-plural-t, numerals-in-cases | cando.b1.grammar, cando.b1.vocabulary | Nouns used only or mostly in the plural (housut, sakset, häät) and the plural numerals yhdet and kahdet that count them
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary, cando.b1.speaking | Jobs, applications, the workplace, unions, school types, vocational school and university
technology-internet-vocab | Technology and the internet | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.online | Devices, apps, accounts and online services, with English loans and their Finnish forms
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary, cando.b1.reading | Renting, housing companies, the sauna shift, deposits and neighbours
everyday-admin-vocab | Everyday administration | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | Henkilötunnus, registration, Kela, Migri, tax cards, banks and letters from authorities
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language
everyday-slang-and-loans | Everyday colloquial words | vocabulary | B1 | kirjakieli-and-puhekieli | cando.b1.vocabulary, cando.b1.listening | The colloquial words of daily life (kiva, duuni, kämppä, fiilis, okei) and the intensifiers of speech
confusable-verb-pairs | Confusable verbs | vocabulary | B1 | common-verbs, verb-government-cases | cando.b1.vocabulary | tietää, tuntea and osata for know; tuoda and viedä for bring and take; lähteä and jättää for leave; with the case each verb governs
sentence-stress-and-rhythm | Sentence stress and rhythm | pronunciation | B1 | first-syllable-stress, long-word-rhythm | cando.b1.phonology | Even rhythm, the phrase accent on new information and unstressed function words
connected-speech-reductions | Fast-speech reductions | pronunciation | B1 | spoken-finnish-reductions, sentence-stress-and-rhythm | cando.b1.listening, cando.b1.phonology | Recognising the reductions of fast puhekieli (merged pronouns and verbs, dropped endings); recognition only
intonation-patterns | Intonation | pronunciation | B1 | sentence-stress-and-rhythm | cando.b1.phonology | Falling melody in statements and questions alike, a narrow pitch range, and continuation melody in lists
discourse-particles-and-clitics | no, niin, kyl, vaan, -han, -pa | phrasing | B1 | echo-answers, clitics-kin-kaan | cando.b1.interaction, cando.b1.listening | The particles and clitics of speech: no, niin, joo, kyl, vaan, sit, ihan and aika, and the softening -han, -pa and -s
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction | Hesitation sounds, niinku, tota, siis and the in-breath joo
idioms | Everyday idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | High-frequency idioms of conversation, taught as units with their register
sequencing-a-story | Telling a story in order | phrasing | B1 | pluperfect, connector-adverbs | cando.b1.speaking, cando.b1.writing | Telling a story or a film plot with time clauses and sequencing adverbs
expressing-opinion | Giving opinions | phrasing | B1 | subordinators-etta-kun-koska-jos | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with mielestäni, minusta and luulen, and brief reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | connector-adverbs | cando.b1.speaking, cando.b1.writing | Reasons and results with koska, siksi, sen takia and joten
complaints-and-problems | Complaints and problems | phrasing | B1 | conditional-full, indirect-questions | cando.b1.interaction | Explaining a problem, complaining politely and asking for a solution
hopes-plans-ambitions | Hopes and plans | phrasing | B1 | conditional-full, ma-infinitive-forms | cando.b1.speaking | Hopes, plans and wishes with the conditional and aikoa
online-comments-and-replies | Comments and replies | phrasing | B1 | expressing-opinion | cando.b1.online | Commenting on posts and replying to others, and asking for clarification
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point, passive-past-and-perfect | cando.b1.mediation, cando.b1.reading | Passing on the information in a short, clear text on a familiar subject
checking-understanding | Checking understanding | phrasing | B1 | indirect-questions | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for repetition and confirming details
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point, sina-and-te | cando.b1.mediation | Relaying the main sense of what one person says to another in everyday situations
formal-register | Formal register | register | B1 | polite-requests, possessive-suffixes-production | cando.b1.writing, cando.b1.interaction | Formal emails and letters in kirjakieli: greetings, closings and the expected forms
spoken-vs-written-finnish | Spoken and written Finnish | register | B1 | kirjakieli-and-puhekieli, possessive-suffixes-production | cando.b1.writing, cando.b1.listening | The deeper differences: hän vs se, possessive suffixes vs mun, me menemme vs me mennään, written subordinate clauses vs spoken ones
indirect-politeness | Asking without saying you | register | B1 | conditional-full, impersonal-passive-present | cando.b1.interaction | Requests and suggestions through the passive, the conditional and the zero person instead of a direct you
```

### B2 (37 concepts)

```concepts
referative-construction | Reporting with a participle | grammar | B2 | possessive-suffixes-production, participles-as-adjectives-basic | cando.b2.reading, cando.b2.writing | The participle with a possessive suffix instead of an että-clause after verbs of saying and thinking
temporal-construction | Time with -ttua and -essa | grammar | B2 | possessive-suffixes-production, participles-as-adjectives-basic | cando.b2.reading | The temporal construction for when and after, with a possessive suffix or a genitive doer
final-construction | Purpose with -kseen | grammar | B2 | possessive-suffixes-production | cando.b2.reading | The -kseen form for in order to, in writing
agent-participle | Agent participle | grammar | B2 | participles-as-adjectives-basic, genitive-singular | cando.b2.reading | The doer in the genitive before a participle (isän rakentama), in writing, fixed phrases and short spoken forms (mun tekemä)
participle-attributes | Participles with complements | grammar | B2 | participles-as-adjectives-basic | cando.b2.reading | The four participles with their own complements before the noun, as in the news
instructive-infinitive | The instructive infinitive | grammar | B2 | ma-infinitive-forms | cando.b2.reading | The -en form of the second infinitive for manner, in writing and fixed phrases
potential-mood-recognition | Potential mood | grammar | B2 | conditional-full | cando.b2.reading | -ne- forms and lienee for probability in formal text; recognition only
passive-other-moods | Passive in the conditional | grammar | B2 | passive-past-and-perfect, conditional-full | cando.b2.grammar | The passive conditional, and its spoken use as a suggestion
causative-verbs | Causative verbs | grammar | B2 | verb-types-present | cando.b2.vocabulary, cando.b2.grammar | -tta- verbs for making or having something done, as a derivation pattern
automative-verbs | Verbs of change | grammar | B2 | causative-verbs | cando.b2.vocabulary | -UtU-, -stU- and -ntU- verbs for something changing on its own, paired with their transitive verbs
nominalisation | Nouns from verbs | grammar | B2 | ma-infinitive-forms | cando.b2.writing, cando.b2.reading | -minen, -us, -ys, -mus and -ja nouns, and the noun-heavy style of written reports
comparison-advanced | Advanced comparison | grammar | B2 | comparative-superlative | cando.b2.grammar | Comparison with the partitive instead of kuin, superlatives in cases, and yhä with the comparative
concessive-and-conditional-connectives | Concession and condition | grammar | B2 | more-subordinators | cando.b2.writing | siitä huolimatta, mikäli, ellei and joskin, building on vaikka (owned by more-subordinators)
matta-and-maton | Without: -matta and -maton | grammar | B2 | ma-infinitive-forms | cando.b2.grammar | -matta for without doing and -maton adjectives for not done or without
necessive-on-tehtava | Necessity with on tehtävä | grammar | B2 | necessity-genitive-subject, participle-attributes | cando.b2.reading, cando.b2.writing | The -tava participle for what must be done, in formal text
word-order-and-focus | Word order and focus | grammar | B2 | existential-sentences | cando.b2.grammar, cando.b2.speaking | Free word order for topic and focus: known information first, new information last, and contrastive fronting
news-and-media-vocab | News and media | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary, cando.b2.listening | Broadcast and press vocabulary, including public service media and the wording of news reports
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Parliament, government, municipalities and wellbeing services counties, elections, welfare and migration
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, the labour market, collective agreements, finance and trade
science-environment-vocab | Science and environment | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Climate, energy, forests, recycling, health research and technology in the news
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary, cando.b2.reading | Literature, film, music, design and reviews
word-building | Word building | vocabulary | B2 | compound-nouns, nominalisation | cando.b2.vocabulary, cando.b2.reading | Derivational suffixes and long compounds, to understand and form words never seen before
contrastive-emphasis | Emphasis | pronunciation | B2 | sentence-stress-and-rhythm, intonation-patterns | cando.b2.phonology | Emphasis through stress, word order and particles rather than a large pitch movement
assimilation-across-words | Assimilation across words | pronunciation | B2 | boundary-gemination | cando.b2.phonology, cando.b2.listening | n assimilating to the next consonant within and across words, and other sandhi of connected speech, accepted and never required; recognition only
argument-connectors | Argument connectors | phrasing | B2 | connector-adverbs | cando.b2.writing, cando.b2.speaking | Connectors for adding, contrasting, conceding and concluding in an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-and-conditional-connectives | cando.b2.speaking, cando.b2.writing | Conceding a point and setting out the opposite with vaikka, toisaalta and sen sijaan
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | indirect-questions, checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, building on others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | conditional-full, discourse-particles-and-clitics | cando.b2.speaking, cando.b2.interaction | Softening claims with the conditional, ehkä, kai, varmaan and the particles
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking contributions to others' in group work online, handling misunderstandings and disagreements
polite-disagreement | Polite disagreement | phrasing | B2 | hedging-and-nuance, expressing-opinion | cando.b2.interaction, cando.b2.online | Disagreeing plainly but politely, as Finnish norms allow, without personal attack
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Saying it another way, clarifying and correcting yourself
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, indirect-questions | cando.b2.mediation | Passing on detailed information and arguments from complex texts in your field
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding an argument, weighing advantages and disadvantages
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | verb-government-cases | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs of everyday and written Finnish, with their cases
professional-writing-register | Professional writing | register | B2 | formal-register, nominalisation | cando.b2.writing | Reports, applications and work emails: neutral tone, plain style and expected formulas
everyday-colloquial-finnish | Colloquial Helsinki Finnish | register | B2 | spoken-vs-written-finnish, everyday-slang-and-loans | cando.b2.listening, cando.b2.interaction | Helsinki slang basics and youth speech on top of general puhekieli: slang words, English loans and casual word order
formal-spoken-standard | Kirjakieli in speech | register | B2 | spoken-vs-written-finnish | cando.b2.listening, cando.b2.speaking | The register of news reading, speeches and official talk, where written forms are spoken: hän, possessive suffixes, written verb forms
```

### C1 (28 concepts)

```concepts
nominal-vs-verbal-style | Nominal and verbal style | grammar | C1 | nominalisation, participle-attributes | cando.c1.writing, cando.c1.reading, cando.c1.grammar | Choosing nominal or verbal style by genre, unpacking long participle phrases and rewriting one into the other
topic-drop-and-ellipsis | Ellipsis in speech | grammar | C1 | word-order-and-focus | cando.c1.listening, cando.c1.online | Dropped subjects and verbs in speech and messages, understood and used appropriately
colloquial-syntax | Syntax of speech | grammar | C1 | everyday-colloquial-finnish, relative-joka | cando.c1.listening, cando.c1.interaction | Patterns of fast speech: repeated pronouns, että at the end, niinku as a link, mikä as a relative, se before names
aspect-through-case | Aspect through object case | grammar | C1 | object-cases, nominative-object-rule | cando.c1.grammar | How the choice of partitive or total object changes the meaning of a whole sentence, and the hard cases
clitic-combinations | Clitic combinations | grammar | C1 | discourse-particles-and-clitics | cando.c1.interaction, cando.c1.grammar | -kohan, -kos, -pas, -hAn with -kO and other stacked clitics, and the nuance each adds
rare-cases-recognition | Instructive, comitative and abessive | grammar | C1 | essive-and-translative | cando.c1.reading | The rare cases in fixed phrases and formal writing, recognised; ilman with the partitive as the everyday alternative; recognition only
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | The general academic vocabulary of reports, essays and lectures, including the native Finnish terms for international words
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.mediation | Common proverbs, quotations from songs, films, literature and the Kalevala, and references natives allude to
synonym-precision | Precise synonyms | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Near-synonyms and their differences in meaning, register and collocation
colloquial-lexicon | Slang and colloquial words | vocabulary | C1 | everyday-colloquial-finnish | cando.c1.vocabulary, cando.c1.listening | Slang of films, series and youth speech, and regional colloquial words in general use
expressive-intonation | Expressive intonation | pronunciation | C1 | contrastive-emphasis, intonation-patterns | cando.c1.phonology, cando.c1.speaking | Intonation for surprise, irony, impatience and emphasis within Finnish's narrow pitch range
dialect-pronunciation | Regional pronunciation | pronunciation | C1 | connected-speech-reductions, diphthongs | cando.c1.listening, cando.c1.phonology | Following regional colloquial Finnish at speed: southwestern, Tampere, Savo, Ostrobothnian, northern and eastern features; recognition only
particle-nuance | Particle nuance | phrasing | C1 | discourse-particles-and-clitics | cando.c1.interaction, cando.c1.listening | Stressed and combined particles and the fine attitudes they signal
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument, polite-disagreement | cando.c1.speaking, cando.c1.interaction | Arguing a case at length, anticipating objections and persuading
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining Finnish cultural references (sisu, the sauna, the cottage, Juhannus) to people who do not share them
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, discourse-particles-and-clitics | cando.c1.interaction | Natural use of idioms, particles and fixed expressions without visible searching
irony-and-understatement | Irony and understatement | phrasing | C1 | hedging-and-nuance, idioms | cando.c1.listening, cando.c1.online | Recognising and using the dry irony and understatement of Finnish humour
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions, summarising and weighing viewpoints
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote with timing, the historic present and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, compound-nouns | cando.c1.listening, cando.c1.reading | Puns, compound and case wordplay, and the styles of Finnish comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, word-order-and-focus | cando.c1.writing | Linking a long text with reference words, connectors and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-finnish | cando.c1.speaking, cando.c1.interaction | Moving smoothly between kirjakieli, neutral puhekieli and slang as the situation changes
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone and register to platform and audience online
strong-language-awareness | Strong language | register | C1 | colloquial-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising swearing and insults, which are frequent in Finnish speech, and how strong each is; milder euphemisms may be produced; the strong words recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | participle-attributes, formal-spoken-standard | cando.c1.reading | The conventions of literary prose and of quality journalism
dialect-awareness | Dialect awareness | register | C1 | spoken-vs-written-finnish | cando.c1.listening, cando.c1.mediation | The main dialect groups, the pronoun forms each uses; recognition only
official-finnish | Official Finnish | register | C1 | everyday-admin-vocab, nominal-vs-verbal-style | cando.c1.reading, cando.c1.mediation | Reading letters and decisions from Kela, Migri and other authorities, and explaining them in plain Finnish
```

### C2 (17 concepts)

```concepts
literary-and-archaic-forms | Literary and archaic forms | grammar | C2 | rare-cases-recognition, potential-mood-recognition | cando.c2.reading | The fifth infinitive, older case and possessive forms, and the language of the Kalevala, hymns and older literature; recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | word-order-and-focus, nominal-vs-verbal-style | cando.c2.writing, cando.c2.grammar | Marked orders for rhythm and emphasis, and control of information structure across long sentences
orthography-and-norm-points | Spelling norms | grammar | C2 | compound-nouns, kirjakieli-and-puhekieli | cando.c2.writing | Compound spelling, capitalisation, Kotus recommendations, and spoken spellings used on purpose in writing
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including historically loaded words
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of quantity, stress, rhythm and melody for fine distinctions of meaning
regional-accents | Regional accents | pronunciation | C2 | dialect-pronunciation | cando.c2.listening, cando.c2.phonology | Following regional and dialect speech at natural speed; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant, understatement and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, particle-nuance | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with modifiers, particles, clitics and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | dialect-awareness, register-switching | cando.c2.listening, cando.c2.mediation | What regional, social and generational variation and the choice between kirjakieli and puhekieli signal
institutional-and-diplomatic-register | Institutional register | register | C2 | official-finnish, professional-writing-register | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references, conversation-norms | cando.c2.mediation | Mediating between Finnish and other norms of silence, directness, punctuality and personal space
```
