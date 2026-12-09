<!-- Source commit: 97cc66e5078f993703666a814d21542f3de19720; path: docs/curriculum/hu.md -->
# Hungarian (hu): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Hungarian needs: vowel
harmony and the endings it chooses, two verb conjugations (indefinite and definite), about
eighteen case endings in place of prepositions, possessive endings in place of a verb for
*have*, verbal prefixes that move, and a word order built around the focus position before the
verb. It is not a translation of the French, German or Finnish map. Claude drafted it from
reference grammars and general knowledge. No native speaker or Hungarian linguist has
reviewed it.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label (`redesign-pass3-notes.md`, "Nine more launch
languages"). Nothing in this map is labelled beta. Routing, sources and the build checklist are
in `docs/languages/hu.md`.

**Changes, 2026-12-09.** Added the `## Completeness checklist` section (`docs/languages/STANDARD.md`
§3) before the implementation list. A completeness pass against the universal domains, the
contrast notes and the learner grammars cited below (from memory, [I]) found ten well-known
difficulties with no concept, so ten concepts were added, all at A2 (no existing id renamed,
removed or re-levelled): grammar `object-pronouns-engem-teged`, `reflexive-suffix-verbs`,
`manner-adverbs-an-en`, `possessive-pronouns-enyem`, `personal-postpositions`,
`demonstrative-case-agreement`, `ordinals-and-multiplicatives`, `mixed-and-neutral-vowel-words`;
vocabulary `confusable-verb-pairs`, `diminutives-and-short-forms`. The map now has 227 concepts
(206 counted for level-up). Entries for the new ids are in `docs/curriculum/notes/hu.md`.

**Changes after review, 2026-12-09.** Two independent AI reviews and a resolution pass
(`docs/curriculum/reviews/hu.md`) corrected descriptions (the imperative prefix order, *tiétek*,
vowel harmony, possessive endings, *-ik* verbs, *j*-assimilation, the question contour), replaced
whole Hungarian sentences in descriptions with labels, marked the ten recognition-only concepts
"recognition only", retagged claims that rested on search snippets as [I], moved *-ba* for *-ban*
to the socially marked forms, and adjusted five prerequisite lists. One concept was added at A2,
`verb-case-government` (no id renamed, removed or re-levelled). The map now has 228 concepts
(207 counted for level-up).

**Evidence tags.**
- **[V]** checked against a source named in the text or in Sources, on 8 December 2026 or, where
  the tag says so, 9 December 2026 (resolution pass).
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Hungarian example form in this file is [I]** and needs native verification. Forms are
  kept minimal: single words, endings and two- or three-word chunks, used as labels, in line
  with `can-do.md` §3.

---

## Variety, orthography and the frequency-first decision

**Variety taught: Standard Hungarian** (*köznyelv*), the general educated spoken and written
language of Hungary, as heard on national radio and television and in Budapest *(judgement,
following the brief for this map)*. Hungarian is unusually uniform: the regional varieties of
Hungary are mutually intelligible with the standard, and the main difference learners meet is
between careful and casual speech, not between regions [I].

**Frequency first.** Teaching follows what natives actually say *(judgement)*:
1. **Taught for production from A1:** the casual forms every speaker uses in speech and chat:
   *szia* and *helló*, *köszi*, the spoken *meg* for *and*, *tök* as an intensifier (B1,
   `everyday-slang-and-loans`), and the possessive endings, which Hungarian speakers use in
   speech as well as in writing (`possessive-suffixes-singular`). The short forms *asszem*,
   *nemtom*, *szal* and *mer* are recognised from A1 (`spoken-hungarian-reductions`,
   recognition only) and produced in chat from A2 (`informal-messages`), after their full forms.
2. **Both accepted, the written form taught for writing:** the first person of the traditional
   *-ik* verbs, *eszem* in writing and often *eszek* in speech; for most other *-ik* verbs the
   *-k* form is the normal one (`ik-verbs`) [V: Wikipedia "Hungarian verbs", read 2026-12-09,
   https://en.wikipedia.org/wiki/Hungarian_verbs: "most verbs usually take the regular form for
   this person", while with "some basic -ik verbs, the assimilated variant is stigmatized"].
3. **Recognition only:** constructions that many natives produce but that carry social stigma
   in writing and in school (the merger of indicative and subjunctive forms, known in Hungarian
   as *suksükölés*; `colloquial-grammar-recognition`, C1), *-ba/-be* for *-ban/-ben*, which
   "carries a connotation of rural or unsophisticated speech" [V: Wikipedia "Hungarian noun
   phrase", read 2026-12-09, https://en.wikipedia.org/wiki/Hungarian_noun_phrase]
   (`spoken-vs-written-hungarian`, `colloquial-grammar-recognition`), the old passive in *-tatik/-tetik*
   and the *-ván/-vén* participle (`literary-and-archaic-forms`, C2), the less frequent cases
   outside fixed words (`rare-cases-recognition`, B2). Okiri never presents a stigmatised form
   as a mistake to mock; it explains where it is heard and what it signals
   (`social-meaning-of-variation`).
4. **Regional and cross-border Hungarian** (the *ö* for *e* of parts of the east and south,
   the Palóc *a*, the Hungarian of Transylvania, southern Slovakia, Vojvodina and
   Transcarpathia) is heard in feed clips from B2 without penalty and taught for recognition at
   C1 (`regional-pronunciation-recognition`, `dialect-pronunciation`, `dialect-awareness`).
   These are full varieties of Hungarian, never presented as deviations.

**Orthography.** *A magyar helyesírás szabályai*, 12th edition (AkH 12), in force since
September 2015 and online at helyesiras.mta.hu [V AkH 12, helyesiras.mta.hu/helyesiras/default/akh12, read 2026-12-09] (the portal page is headed "12. kiadás" and states 2015 and 1 September 2015). Accented
vowels are separate letters: *ö* and *ő*, *ü* and *ű*, *o* and *ó* are never folded together in
grading, because length and rounding change the word. Typed answers with the legacy
substitutes *õ* and *û* (from old keyboard layouts) are normalised to *ő* and *ű* [I]
(`docs/languages/hu.md` §2.3).

**Name order and dates.** Hungarian puts the family name first (*Kovács Anna*) and writes dates
year first (*2026. december 8.*) [I]. Okiri's UI and examples follow this inside Hungarian
content.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. Contrast notes are below.

**Reference descriptions used.**
- **RO:** Rounds, *Hungarian: An Essential Grammar* (Routledge, 2nd ed.), the standard learner
  reference grammar in English; cited from memory [I].
- **KK:** Kenesei, Vago & Fenyvesi, *Hungarian* (Routledge Descriptive Grammars, 1998) [I].
- **Kiss:** É. Kiss, *The Syntax of Hungarian* (Cambridge University Press, 2002), for topic,
  focus and the position of the verbal prefix [I].
- **PH:** Siptár & Törkenczy, *The Phonology of Hungarian* (Oxford University Press, 2000) [I].
- **Szi:** Szita & Görbe, *Gyakorló magyar nyelvtan / A Practical Hungarian Grammar* (Akadémiai
  Kiadó), a learner grammar used in Hungarian-as-a-foreign-language teaching [I].
- **KON:** Kontra and colleagues' sociolinguistic work on Hungarian, including the Budapest
  Sociolinguistic Interview, for stigmatised forms and cross-border varieties [I].
- **AkH:** *A magyar helyesírás szabályai*, 12th edition (2015) [I: edition and date seen only
  in a search snippet].
- **MID:** Hungarian-as-a-foreign-language course requirements and exams: the Stipendium
  Hungaricum *magyar mint idegen nyelv* course outcomes (Tempus Public Foundation) [I: seen
  only in a search snippet; not read], and the accredited Hungarian exams (ECL, ELTE ORIGÓ),
  whose exam levels (reportedly A2, B1, B2 and C1 under Hungarian law) are [I: seen only in a
  search snippet; not read].
- **CEFR:** a communicative target from the shared can-do layer (`can-do.md`).

**How far the sources were checked.** No reference grammar was read at the inventory level in
this pass, and a web search on 8 December 2026 found no published CEFR inventory of Hungarian
grammar by level (a statement of search effort, not a verified absence) [I]. Level placements are therefore mine *(judgement)*, informed by the
order of learner grammars as I know them [I]. Checking A1–B1 against the Stipendium Hungaricum
course outcomes and the ECL and ORIGÓ specifications is the first verification task.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 29 | 28 | 18 | 12 | 4 | 3 | 94 |
| Vocabulary | 15 | 10 | 6 | 6 | 4 | 2 | 43 |
| Pronunciation | 9 | 3 | 3 | 2 | 2 | 2 | 21 |
| Phrasing | 5 | 6 | 12 | 10 | 9 | 7 | 49 |
| Register | 3 | 3 | 3 | 3 | 6 | 3 | 21 |
| **All concepts** | 61 | 50 | 42 | 33 | 25 | 17 | 228 |
| **Counted for level-up** (excluding pronunciation, D8) | 52 | 47 | 39 | 31 | 23 | 15 | 207 |
| of which recognition only (count only after FE-21) | 0 | 0 | 0 | 1 | 3 | 1 | 5 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges with vowel harmony, both conjugations, the local cases and *nekem van* | Tells what happened; verbal prefixes and where they move; possessed plurals; polite conditional and the *tetszik* form | Independent on familiar topics: full conditional, *hogy* with the subjunctive, relative clauses, topic and focus | Follows news and argument: participial phrases, derivation, reported speech; colloquial Budapest speech | Reads official and literary Hungarian; follows slang, fast speech and regional and cross-border varieties | Controls style, connotation and variation, including archaic literary forms |
| **Receptive vocabulary target, cumulative lemmas (planning numbers, as French D5)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Hungarian, very slow, strong visuals, both subtitles | Slow, clear learner series, children's content and street interviews with subtitles | Vlogs, explainers and news at moderate speed | Normal-speed news, talk shows, podcasts, most series | Fast colloquial speech, comedy, slang, regional and cross-border speech | Anything, including literary readings and dense debate |

**Total:** 228 concepts (grammar 94, vocabulary 43, pronunciation 21, phrasing 49, register 21); 207 count for level-up, five of them recognition only (`rare-cases-recognition` at B2; `colloquial-grammar-recognition`, `strong-language-awareness` and `dialect-awareness` at C1; `literary-and-archaic-forms` at C2), which count only after the owner's FE-21 exemption. Of the ids, 103 are the shared ids of `can-do.md` §2 (all of them) and
the rest are Hungarian-specific. Nothing is authored yet.

**Why the shape differs.** Hungarian front-loads morphology, as Finnish and German do. The A1
can-dos (introducing yourself, saying where you live, come from and go, what you have and want,
ordering) need vowel harmony, the definite conjugation, the object ending, the nine local cases,
possessive endings and *nekem van*, so A1 is the largest band, with 29 grammar concepts. The
second wave at A2 is the verbal prefix and its movement, which governs word order in almost
every sentence. The grammar of formal writing (long participial phrases, nominal style,
derivation) arrives at B2, because natives rarely speak it.

**Feed media** *(judgement)*: Hungary has no easy-language news service comparable to Finland's
*selkouutiset* or Germany's *Nachrichten in einfacher Sprache* that I know of [I]. A1–A2 feed
content therefore leans on learner channels, street-interview formats and children's content,
with Okiri's own news rewrites (`social-news`) filling the gap. Regionally coloured speech from
B2, tagged by region; strong slang and dialect from C1, tagged so they never count as standard
evidence.

---

## Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Hungarian life (a *kisbolt* or supermarket, the BKK ticket app, a *kormányablak*
government office, the thermal baths, the Balaton in summer); the can-dos themselves are
unchanged. Each table lists the concepts of its level with their sources; the implementation
list has display names and can-do ids.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (61)**
- Grammar (29): `no-gender-one-pronoun`, `articles-a-az-egy`, `personal-pronouns-and-drop`, `van-and-zero-copula`, `vowel-harmony-suffix-choice`, `stem-final-a-e-lengthening`, `present-indefinite-conjugation`, `irregular-present-verbs`, `definite-conjugation`, `lak-lek-form`, `accusative-t`, `plural-k`, `negation-nem-and-nincs`, `yes-no-questions`, `question-words`, `focus-before-verb`, `inner-local-cases`, `surface-local-cases`, `proximity-local-cases`, `instrumental-val-vel`, `dative-nak-nek`, `possessive-suffixes-singular`, `possession-nekem-van`, `postpositions-basic`, `demonstratives-ez-az`, `infinitive-after-verbs`, `kell-and-lehet`, `past-of-frequent-verbs`, `coordinating-conjunctions`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `vowel-length-and-quality`, `front-rounded-vowels`, `consonant-length`, `digraph-consonants`, `palatal-consonants`, `first-syllable-stress`, `spoken-hungarian-reductions`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `te-vs-on-and-maga`, `names-and-titles`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `no-gender-one-pronoun` | grammar | Hungarian has no grammatical gender; ő covers he and she, and ők they; nouns and adjectives never change for gender | — | KK [I]; RO [I] |
| `articles-a-az-egy` | grammar | Definite a before consonants and az before vowels, indefinite egy, and the article where English has none (general statements, names of institutions) | `no-gender-one-pronoun` | RO [I]; KK [I] |
| `personal-pronouns-and-drop` | grammar | én, te, ő, mi, ti, ők; the verb ending already shows the person, so subject pronouns appear only for emphasis or contrast | `no-gender-one-pronoun` | RO [I] |
| `van-and-zero-copula` | grammar | vagyok, vagy, van, vagyunk, vagytok, vannak; no van in the third person before a noun or adjective (a name, a job, a description), but van for place and existence | `personal-pronouns-and-drop` | RO [I]; KK [I] |
| `vowel-harmony-suffix-choice` | grammar | Back-vowel words take back endings and front-vowel words front ones; two-form endings (-ban/-ben) and three-form endings (-hoz/-hez/-höz, with -höz when the last vowel is ö, ő, ü or ű) | — | PH [I]; RO [I] |
| `stem-final-a-e-lengthening` | grammar | A word ending in a or e lengthens it to á or é before most endings, which learners must write and say | `vowel-harmony-suffix-choice` | PH [I] |
| `present-indefinite-conjugation` | grammar | The present-tense endings used with no object or an indefinite object, the linking vowels, the -ol/-el/-öl second person after sibilant stems, and -ik verbs in the third person; the first person -m of the traditional -ik verbs needed at A1 and A2 (lakom, eszem, dolgozom) is taught here as forms | `personal-pronouns-and-drop`, `vowel-harmony-suffix-choice` | RO [I]; Szi [I] |
| `irregular-present-verbs` | grammar | megy, jön, eszik, iszik, tesz, vesz, visz, hisz, alszik: the irregular present forms of the most frequent verbs, learnt as units | `present-indefinite-conjugation` | RO [I]; frequency *(judgement)* |
| `definite-conjugation` | grammar | A second set of verb endings used when the object is definite (with a or az, a name, ezt or azt, him or her, a possessed noun); the central verb concept of Hungarian | `present-indefinite-conjugation`, `articles-a-az-egy` | RO [I]; KK [I]; Szi [I] |
| `lak-lek-form` | grammar | One ending for I do something to you (szeretlek, látlak, hívlak), heard constantly in songs and conversation | `definite-conjugation` | RO [I] |
| `accusative-t` | grammar | -t with or without a linking vowel marks the direct object, so word order is free to show focus | `vowel-harmony-suffix-choice`, `stem-final-a-e-lengthening` | RO [I] |
| `plural-k` | grammar | -k with its linking vowels; a noun after a number or a quantity word (két, sok, néhány) stays singular | `vowel-harmony-suffix-choice` | RO [I] |
| `negation-nem-and-nincs` | grammar | nem directly before what it negates; nincs and nincsenek as the negative of van for place and existence; nem vagyok for the other persons | `van-and-zero-copula` | RO [I]; KK [I] |
| `yes-no-questions` | grammar | Yes/no questions keep statement word order and are marked by melody alone; igen, nem and the short answer by repeating the verb (the echo with the prefix alone comes with prefix-separation at A2) | `present-indefinite-conjugation` | KK [I]; Kiss [I] |
| `question-words` | grammar | mi, ki, hol, honnan, hova, mikor, hogy, mennyi, mennyibe kerül, miért, melyik, milyen; the question word stands directly before the verb | `present-indefinite-conjugation` | RO [I] |
| `focus-before-verb` | grammar | The new or stressed element sits directly before the verb, where question words and nem also go; the basic idea behind Hungarian word order | `question-words` | Kiss [I]; KK [I] |
| `inner-local-cases` | grammar | -ban/-ben, -ba/-be and -ból/-ből for being in, going into and coming out of, with most foreign towns and countries | `vowel-harmony-suffix-choice` | RO [I] |
| `surface-local-cases` | grammar | -n (-on/-en/-ön), -ra/-re and -ról/-ről for surfaces, and for most Hungarian towns and Magyarország itself (Budapesten, not Budapestben) | `inner-local-cases` | RO [I] |
| `proximity-local-cases` | grammar | -nál/-nél, -hoz/-hez/-höz and -tól/-től for at, to and from a person or place (the doctor's, a friend's) | `surface-local-cases` | RO [I] |
| `instrumental-val-vel` | grammar | -val/-vel for with and by, and the v that turns into a copy of the final consonant (busszal, Péterrel) | `vowel-harmony-suffix-choice` | RO [I]; PH [I] |
| `dative-nak-nek` | grammar | -nak/-nek for giving to and doing for someone, and the personal forms nekem, neked, neki as chunks | `vowel-harmony-suffix-choice` | RO [I] |
| `possessive-suffixes-singular` | grammar | -m, -d, -a/-e or -ja/-je, -nk, -tok/-tek/-tök, -uk/-ük or -juk/-jük for my, your, his or her, our, your (pl.), their; used in speech as well as writing | `vowel-harmony-suffix-choice`, `stem-final-a-e-lengthening` | RO [I]; Szi [I] |
| `possession-nekem-van` | grammar | There is no verb for have: an optional dative possessor (nekem) + van + the possessed noun (kutyám), and nincs for not having | `dative-nak-nek`, `possessive-suffixes-singular`, `van-and-zero-copula` | RO [I] |
| `postpositions-basic` | grammar | mellett, alatt, fölött, előtt, mögött, között, után come after the noun, which keeps its basic form | `inner-local-cases` | RO [I] |
| `demonstratives-ez-az` | grammar | ez and az, and the pattern ez a ház with the article kept; ezt and azt with the definite conjugation | `articles-a-az-egy` | RO [I] |
| `infinitive-after-verbs` | grammar | The infinitive -ni after szeret, akar and tud, and szeretnék as the everyday polite I would like | `present-indefinite-conjugation` | RO [I] |
| `kell-and-lehet` | grammar | kell for need and must with a noun or an infinitive, lehet for it is possible, szabad for it is allowed, and their negatives | `infinitive-after-verbs` | RO [I] |
| `past-of-frequent-verbs` | grammar | Late A1, as chunks: voltam, volt, mentem, ettem, láttam, csináltam, in both conjugations | `definite-conjugation`, `van-and-zero-copula` | Frequency *(judgement)* |
| `coordinating-conjunctions` | grammar | és and the spoken meg for and, de for but, vagy for or, and is for also after the word it adds to | — | RO [I] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each learnt with its plural and object form where the stem changes | `articles-a-az-egy` | Frequency list |
| `numbers-time` | vocabulary | Numbers, két before a noun and kettő alone, prices in forint, the 24-hour clock, fél, negyed and háromnegyed counted towards the next hour, and dates written year first | `plural-k` | RO [I]; AkH [I] |
| `family-vocab` | vocabulary | Family members with possessive endings (anyám, apukám), and separate words for older and younger siblings | `possessive-suffixes-singular` | CEFR; RO [I] |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shopping lists | `accusative-t` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects, with the case each takes | `inner-local-cases` | CEFR |
| `colors-vocab` | vocabulary | Basic colours, including the two words for red (piros and vörös) and when each is used | — | CEFR; [I] |
| `body-vocab` | vocabulary | Parts of the body, usually with a possessive ending, and fáj for pain | `possessive-suffixes-singular` | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes, sizes and colours when shopping | `accusative-t` | CEFR |
| `weather-vocab` | vocabulary | Weather words and subjectless weather verbs (esik), and meleg or hideg with van | — | CEFR |
| `places-town-vocab` | vocabulary | Shops, services and places as named on signs, with the -ban or -n each takes | `surface-local-cases` | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on and position words inside instructions | `inner-local-cases` | CEFR |
| `jobs-vocab` | vocabulary | Job titles, gender-neutral in form, and saying what you do without van | `van-and-zero-copula` | CEFR |
| `days-months-seasons` | vocabulary | Days, months and seasons, written lower case, with -n for days and -ban for months | `surface-local-cases` | CEFR; AkH [I] |
| `common-adjectives` | vocabulary | Frequent adjectives, which do not agree with a following noun | `van-and-zero-copula` | CEFR |
| `common-verbs` | vocabulary | The most frequent verbs, with -ik verbs and irregular stems marked | `present-indefinite-conjugation` | Frequency list |
| `vowel-length-and-quality` | pronunciation | Every vowel is short or long, marked with an accent; a and á, e and é also differ in quality, not only length; length changes the word | — | PH [I] |
| `front-rounded-vowels` | pronunciation | The front rounded vowels, short and long, kept apart from o, ó, u, ú and from each other | `vowel-length-and-quality` | PH [I] |
| `consonant-length` | pronunciation | Double consonants are held longer and distinguish words; double digraphs write only the first letter twice (ssz, ggy) | — | PH [I]; AkH [I] |
| `digraph-consonants` | pronunciation | sz, s, zs, cs, dz, dzs; s is the sh sound and sz the s sound, the most frequent reading trap for learners | — | PH [I] |
| `palatal-consonants` | pronunciation | The palatal stops gy and ty, ny, and ly said like j | `digraph-consonants` | PH [I] |
| `first-syllable-stress` | pronunciation | Main stress always on the first syllable, whatever the length of the vowels later in the word | — | PH [I] |
| `spoken-hungarian-reductions` | pronunciation | The short forms natives say and write in chat (asszem, nemtom, szal, mer, oszt), heard and understood from the start; produced only from A2 in informal-messages; recognition only | `personal-pronouns-and-drop` | KON [I]; frequency *(judgement)* |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names with the accented vowels and the digraphs as letters, and the symbols needed to spell an email address | `digraph-consonants`, `vowel-length-and-quality` | CEFR; AkH [I] |
| `question-intonation` | pronunciation | The rise-fall on the second-to-last syllable of a yes/no question (in a one-syllable question the rise-fall is on that syllable), not the English rise; question-word questions fall | `yes-no-questions`, `first-syllable-stress` | PH [I]; Kiss [I] |
| `introducing-yourself` | phrasing | Name (family name first in Hungarian contexts), origin, where you live, age, job and languages, and asking the same of others with te or ön | `van-and-zero-copula`, `question-words`, `greetings-politeness`, `te-vs-on-and-maga`, `present-indefinite-conjugation`, `inner-local-cases`, `surface-local-cases` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like with szeret and tetszik, and what you do not | `infinitive-after-verbs`, `definite-conjugation` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices with mennyibe kerül, buying and paying with szeretnék and the object ending | `numbers-time`, `infinitive-after-verbs`, `accusative-t`, `definite-conjugation` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Hungarian forms (vezetéknév, keresztnév, születési dátum) | `introducing-yourself`, `likes-and-dislikes`, `past-of-frequent-verbs` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `inner-local-cases` | CEFR (as French D9) |
| `greetings-politeness` | register | szia and sziasztok, helló, jó napot (kívánok), viszlát, köszönöm and köszi, bocsánat, elnézést; csókolom as the greeting some children and adults use to older people, recognised | — | CEFR; [I] |
| `te-vs-on-and-maga` | register | te with friends, family, young people and online; ön and maga as formal you with third-person verbs; ön in service and writing, maga more personal and sometimes curt | `personal-pronouns-and-drop` | RO [I]; KON [I] |
| `names-and-titles` | register | Family name before given name, úr and asszony after the name, néni and bácsi for older people, and the traditional -né married names recognised | `greetings-politeness` | [I]; register id *(judgement)* |

**Placement.** Five choices are mine *(judgement)*:
- **The definite conjugation at A1** (`definite-conjugation`), as early as the indefinite one.
  Ordering *the* coffee, liking *this* film or seeing *Anna* needs it, and it is the single
  most frequent source of learner errors [I]. Tiles make the choice visible: the learner first
  picks "is the object definite?", then the ending.
- **All nine local cases at A1** (`inner-local-cases`, `surface-local-cases`,
  `proximity-local-cases`), because saying where you live, come from and go is inside the A1
  can-dos, and Hungarian has no other way to say it. The *-ban* versus *-n* choice for towns is
  taught with the frequent place names.
- **The focus position at A1** (`focus-before-verb`): question words and *nem* go directly
  before the verb, so word order cannot wait. The full topic–focus model is B1.
- **Past tense of frequent verbs at late A1** as chunks (`past-of-frequent-verbs`), for
  `cando.a1.online`; the full past is A2.
- **`question-intonation` is kept and rewritten.** Hungarian yes/no questions have the same
  word order as statements and are marked only by melody: a rise-fall near the end, not the
  English final rise [I]. Teaching the English rise would teach an accent that natives can
  misread, so the pronunciation card models the Hungarian contour.

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (50)**
- Grammar (28): `past-tense-full`, `verbal-prefixes-basics`, `prefix-separation`, `future-and-fog`, `possessed-plural-and-cases`, `possessive-construction`, `personal-infinitive`, `conditional-polite`, `imperative-basic`, `stem-alternations`, `comparative-superlative`, `time-expressions-cases`, `three-way-place-adverbs`, `pronouns-with-case-endings`, `subordinators-basic`, `potential-hat-het`, `is-sem-and-double-negation`, `compound-nouns-and-derivation`, `adjective-agreement-rules`, `object-pronouns-engem-teged`, `reflexive-suffix-verbs`, `manner-adverbs-an-en`, `possessive-pronouns-enyem`, `personal-postpositions`, `demonstrative-case-agreement`, `ordinals-and-multiplicatives`, `mixed-and-neutral-vowel-words`, `verb-case-government`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `confusable-verb-pairs`, `diminutives-and-short-forms`.
- Pronunciation (3): `assimilation-in-speech`, `length-contrasts-in-words`, `focus-stress`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (3): `polite-requests`, `informal-messages`, `tetszik-address`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `past-tense-full` | grammar | -t or -tt by stem type in both conjugations, and the one past tense for every past meaning | `past-of-frequent-verbs`, `definite-conjugation` | RO [I]; Szi [I] |
| `verbal-prefixes-basics` | grammar | meg-, el-, ki-, be-, fel-, le-, át-, vissza-, haza- for direction and for a completed action | `present-indefinite-conjugation`, `inner-local-cases` | RO [I]; KK [I] |
| `prefix-separation` | grammar | The prefix follows the verb after nem, a question word or a focus (nem ... be), goes before an auxiliary (be ... akar), and can stand alone as a yes/no answer (meg) | `verbal-prefixes-basics`, `focus-before-verb` | Kiss [I]; RO [I] |
| `future-and-fog` | grammar | The present tense with a time word for the future, fog plus the infinitive, and lesz for will be | `infinitive-after-verbs` | RO [I] |
| `possessed-plural-and-cases` | grammar | -aim, -eid, -ai for my or your things, and case endings after a possessive (a házamban, a barátomnak) | `possessive-suffixes-singular` | RO [I] |
| `possessive-construction` | grammar | The owner in the basic form and the owned thing with a possessive ending, or the owner with -nak/-nek and the article | `possessive-suffixes-singular`, `dative-nak-nek` | RO [I]; KK [I] |
| `personal-infinitive` | grammar | kell, lehet, szabad and muszáj with an infinitive carrying a person ending, and nekem or neked for emphasis | `kell-and-lehet` | RO [I] |
| `conditional-polite` | grammar | szeretnék, lenne, tudna, lehetne and kérnék as fixed polite units before the full conditional at B1 | `infinitive-after-verbs` | RO [I]; placement *(judgement)* |
| `imperative-basic` | grammar | The -j imperative and its sound changes (gyere, menj, nézd, add), the prefix after the verb in positive and negative commands (menj be, ne menj be), ne in negative ones, and menjünk for let's | `present-indefinite-conjugation`, `verbal-prefixes-basics` | RO [I] |
| `stem-alternations` | grammar | Nouns whose stem changes before endings (vowel dropped, vowel shortened, v added), learnt with each word | `accusative-t`, `plural-k` | PH [I]; RO [I] |
| `comparative-superlative` | grammar | -bb with linking vowels, leg- for the superlative, mint for than, and jobb, több, legjobb | `vowel-harmony-suffix-choice` | RO [I] |
| `time-expressions-cases` | grammar | -kor for clock times, -n for days, -ig for until, -tól -ig, múlva, óta, ezelőtt and jövő héten, -án/-én for the day of the month, recent-past words (az előbb), and the case behind each | `surface-local-cases` | RO [I] |
| `three-way-place-adverbs` | grammar | itt and ott, ide and oda, innen and onnan: the three-way system behind every Hungarian place expression | `inner-local-cases` | RO [I] |
| `pronouns-with-case-endings` | grammar | Case endings with person endings for pronouns (nálam, velem, tőled, rólad, benne) | `dative-nak-nek`, `proximity-local-cases` | RO [I] |
| `subordinators-basic` | grammar | Frequent subordinators, the comma before them, and the spoken mer for mert | `coordinating-conjunctions` | RO [I]; AkH [I] |
| `potential-hat-het` | grammar | -hat/-het for may and can, and asking permission with it (bejöhetek?) | `present-indefinite-conjugation` | RO [I] |
| `is-sem-and-double-negation` | grammar | is after the word it stresses, sem and se for neither, and double negation with senki, semmi, sehol | `negation-nem-and-nincs` | RO [I] |
| `compound-nouns-and-derivation` | grammar | The last part of a compound is the head; frequent suffixes -s, -i, -ság/-ség and -ás/-és make words learners can guess | `vowel-harmony-suffix-choice` | RO [I]; AkH [I] |
| `adjective-agreement-rules` | grammar | An adjective before a noun never takes endings, but a predicate adjective takes the plural (predicate plural: nagyok) | `plural-k`, `common-adjectives` | RO [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, prices, offers and paying by card | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Tickets, passes, apps, platforms, delays and announcements | `three-way-place-adverbs` | CEFR |
| `health-vocab` | vocabulary | Illness and pain with fáj and nekem van, the doctor's surgery and the pharmacy | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine verbs, many with prefixes (felkel, elindul, hazamegy) | `verbal-prefixes-basics` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, sports, the thermal baths and going out | `likes-and-dislikes` | CEFR |
| `describing-people` | vocabulary | Appearance and character | `adjective-agreement-rules` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many with a dative or a case on a pronoun | `pronouns-with-case-endings` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Lakes, rivers, the Great Plain, plants and animals | `stem-alternations` | CEFR |
| `assimilation-in-speech` | pronunciation | Voicing assimilation, and the j that merges with t, d, l, n (and gy, ty, ny) before it (látja, adja, tolja), heard and said | `consonant-length`, `palatal-consonants` | PH [I] |
| `length-contrasts-in-words` | pronunciation | Minimal pairs for vowel and consonant length in frequent words and in endings | `vowel-length-and-quality`, `consonant-length` | PH [I] |
| `focus-stress` | pronunciation | The focused word carries the sentence stress and the verb after it loses its stress | `focus-before-verb`, `first-syllable-stress` | Kiss [I]; PH [I] |
| `everyday-connectors` | phrasing | és, meg, de, vagy, mert, ha, amikor, aztán and utána to join simple sentences | `subordinators-basic` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with a reason, suggesting a time and place, with menjünk and nincs kedved? | `conditional-polite`, `time-expressions-cases` | CEFR |
| `online-transactions` | phrasing | Booking, ordering and registering online, and the confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement with azt írja, hogy | `relaying-simple-information`, `subordinators-basic` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting with menjünk and csináljuk, agreeing and dividing up a simple task | `conditional-polite`, `imperative-basic` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with simple time words | `past-tense-full`, `everyday-connectors` | CEFR |
| `polite-requests` | register | Requests with the conditional, legyen szíves and lenne szíves, kérem and kérlek | `conditional-polite`, `te-vs-on-and-maga` | CEFR; [I] |
| `informal-messages` | register | Short chats in written colloquial Hungarian, with its short forms, emoji habits and abbreviations; the short forms (asszem, mer) produced here for the first time | `spoken-hungarian-reductions`, `simple-online-posts`, `subordinators-basic` | CEFR; [I] |
| `tetszik-address` | register | tetszik plus an infinitive as the respectful way children and younger adults address older people (with lenni and similar infinitives); heard constantly, produced with older people | `te-vs-on-and-maga`, `infinitive-after-verbs` | KON [I]; register id *(judgement)* |
| `object-pronouns-engem-teged` | grammar | engem, téged, őt, minket, titeket, őket; a first- or second-person object takes the indefinite conjugation and a third-person one the definite; őt and őket are usually left out because the definite ending already shows them | `definite-conjugation`, `lak-lek-form`, `accusative-t` | RO [I]; KK [I] |
| `reflexive-suffix-verbs` | grammar | Everyday verbs that are reflexive or middle by their suffix, not by a pronoun (mosakodik, öltözik, fésülködik, borotválkozik), mostly -ik verbs; where Spanish, French and Portuguese use a reflexive pronoun | `present-indefinite-conjugation` | RO [I]; KK [I] |
| `manner-adverbs-an-en` | grammar | Adverbs of manner from adjectives with -n, -an/-en and -ul/-ül (szépen, gyorsan, rosszul), and the irregular jól | `vowel-harmony-suffix-choice`, `common-adjectives` | RO [I] |
| `possessive-pronouns-enyem` | grammar | enyém, tiéd, övé, miénk, tiétek, övék for mine, yours and so on, their plurals (enyéim, tieid, tieitek), and kié? for whose? | `possessive-suffixes-singular` | RO [I] |
| `personal-postpositions` | grammar | Postpositions take person endings in place of a pronoun (mellettem, előtted, alatta, közöttünk), as the cases do in pronouns-with-case-endings | `postpositions-basic`, `possessive-suffixes-singular` | RO [I] |
| `demonstrative-case-agreement` | grammar | ez and az take the same case and plural as their noun, with the article kept and the final consonant assimilated (ebben a házban, abból, ezzel, azokat) | `demonstratives-ez-az`, `inner-local-cases` | RO [I] |
| `ordinals-and-multiplicatives` | grammar | Ordinals with -dik and the irregular első and második, -szor/-szer/-ször for how many times, and fractions with -ad/-ed (harmad, negyed) | `numbers-time`, `vowel-harmony-suffix-choice` | RO [I] |
| `verb-case-government` | grammar | Verbs, adjectives and postpositions that govern a fixed case, learnt as verb plus case (vár -ra/-re, gondol -ra/-re, fél -tól/-től, beszél -ról/-ről, segít -nak/-nek, találkozik -val/-vel, emlékszik -ra/-re), and the postpositions that need a case (-hoz képest, -val szemben, -on kívül) | `inner-local-cases`, `surface-local-cases`, `proximity-local-cases`, `dative-nak-nek`, `instrumental-val-vel` | RO [I]; KK [I] |
| `mixed-and-neutral-vowel-words` | grammar | Words with only i, í or é that nevertheless take back endings (híd, ír, cél), and mixed-vowel words and loans whose set of endings is learnt with the word | `vowel-harmony-suffix-choice`, `stem-alternations` | PH [I]; RO [I] |
| `confusable-verb-pairs` | vocabulary | tud and ismer for know, hoz and visz for bring and take, jön and megy for come and go, jár and megy for going regularly and going once, kér and kérdez for ask, tanul and tanít for learn and teach | `common-verbs` | RO [I]; contrast notes |
| `diminutives-and-short-forms` | vocabulary | Diminutives in -ka/-ke and -cska/-cske, and the short -i forms of names and everyday words (Peti, Zsuzsi, csoki, fagyi), frequent in casual speech and with children | `everyday-vocab` | RO [I]; frequency first *(judgement)* |

**Placement.** A2 is the verbal-prefix band: prefixes for direction and completion, and the
rule that moves the prefix after the verb under negation, focus and questions
(`prefix-separation`). It is the concept most learners take longest to master [I], so it is
practised in feed clips from A2 to B1. The polite conditional forms come as fixed units at A2
(`conditional-polite`) before the full conditional at B1 *(judgement)*. `tetszik-address` is a
register id at A2 because it is heard constantly and is the polite way for younger people to
address older ones; learners who do not recognise it misread everyday exchanges [I].

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (42)**
- Grammar (18): `conditional-full`, `if-clauses-real-unreal`, `subjunctive-in-clauses`, `relative-clauses`, `pointer-words-azt-hogy`, `indirect-questions-e`, `ik-verbs`, `adverbial-participle-va-ve`, `adjectival-participles`, `causative-tat-tet`, `translative-essive-and-ert`, `aspect-through-prefixes`, `passive-alternatives`, `reflexive-and-reciprocal`, `indefinite-pronouns`, `connector-adverbs`, `topic-focus-word-order`, `e-and-ek-forms`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `everyday-slang-and-loans`.
- Pronunciation (3): `connected-speech-reductions`, `intonation-patterns`, `loanword-pronunciation`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-hungarian`, `indirect-politeness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `conditional-full` | grammar | -na/-ne and -ná/-né in both conjugations, and the past conditional with volna | `conditional-polite`, `past-tense-full` | RO [I] |
| `if-clauses-real-unreal` | grammar | ha with the present or past for real conditions, and the conditional in both clauses for unreal ones | `conditional-full`, `subordinators-basic` | RO [I] |
| `subjunctive-in-clauses` | grammar | The imperative forms after wanting, asking, telling and purpose (azt ... hogy + subjunctive: gyere) | `imperative-basic`, `subordinators-basic` | RO [I]; KK [I] |
| `relative-clauses` | grammar | aki, ami, amely, ahol, amikor and the case they carry; the spoken ami where writing prefers amely | `subordinators-basic`, `pronouns-with-case-endings` | RO [I]; KON [I] |
| `pointer-words-azt-hogy` | grammar | azt, arról, annak, abban in the main clause pointing to the hogy- or relative clause that follows | `relative-clauses` | KK [I] |
| `indirect-questions-e` | grammar | -e on the verb for indirect yes/no questions (-e on the verb: jön-e), and question words for open ones | `yes-no-questions`, `subordinators-basic` | RO [I] |
| `ik-verbs` | grammar | -ik verbs in all persons; the first person -m expected for a closed set of traditional -ik verbs (eszem, iszom, alszom, lakom), -k normal for most others and for -zik verbs made from nouns; the -k form of the traditional verbs, frequent in speech, understood and kept out of formal writing | `present-indefinite-conjugation` | KON [I]; AkH [I] |
| `adverbial-participle-va-ve` | grammar | -va/-ve for how something is done and for states (nyitva, zárva, ülve), and van with it for a resulting state | `past-tense-full` | RO [I] |
| `adjectival-participles` | grammar | Present -ó/-ő and past -t/-tt participles before nouns (a futó ember, a tegnap vett könyv) | `past-tense-full` | RO [I] |
| `causative-tat-tet` | grammar | -at/-et and -tat/-tet for having something done or making someone do it (megjavíttatom) | `past-tense-full` | RO [I] |
| `translative-essive-and-ert` | grammar | -vá/-vé for becoming, -ként for as, -ul/-ül in magyarul, and -ért for for, in exchange for and in order to get | `stem-alternations`, `instrumental-val-vel` | RO [I] |
| `aspect-through-prefixes` | grammar | meg- and other prefixes for a completed action, and the prefix after the verb for an action in progress | `prefix-separation` | KK [I]; Kiss [I] |
| `passive-alternatives` | grammar | The third-person plural for they say, -ódik/-ődik and -ul/-ül verbs (megoldódik), and van with -va/-ve (be van zárva), where other languages use a passive | `adverbial-participle-va-ve` | KK [I] |
| `reflexive-and-reciprocal` | grammar | magam, magad, maga and their cases, and egymás for each other | `pronouns-with-case-endings` | RO [I] |
| `indefinite-pronouns` | grammar | valaki, valami, valahol, bárki, akármi, mindenki, minden, senki and semmi | `is-sem-and-double-negation` | RO [I] |
| `connector-adverbs` | grammar | ezért, tehát, viszont, pedig, ugyanis, különben | `subordinators-basic` | RO [I] |
| `topic-focus-word-order` | grammar | The full order: topic first, then quantifiers, then focus, then the verb and the rest; contrastive topics | `focus-before-verb`, `prefix-separation` | Kiss [I] |
| `e-and-ek-forms` | grammar | -é for the one belonging to (Annáé), and -ék for someone and their family or group (Péterék), frequent in speech | `possessive-construction` | RO [I] |
| `work-and-study-vocab` | vocabulary | Workplaces, schooling, applications and meetings | `everyday-connectors` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps and online life, with the many English loans and their Hungarian spellings | `online-transactions` | CEFR |
| `housing-vocab` | vocabulary | Renting, the panel blocks and older city flats, bills and repairs | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Offices, forms, the address card and the tax number as word fields | `polite-requests` | CEFR; [I] |
| `false-friends` | vocabulary | Words that mislead, keyed by native language (contrast notes) | `everyday-vocab` | CEFR |
| `everyday-slang-and-loans` | vocabulary | tök as an intensifier, király, durva, cuki, szuper, lájkol, posztol: the colloquial words in every vlog | `informal-messages` | KON [I]; frequency *(judgement)* |
| `connected-speech-reductions` | pronunciation | The reductions of fast speech, never required; recognition only | `spoken-hungarian-reductions`, `assimilation-in-speech` | PH [I] |
| `intonation-patterns` | pronunciation | Falling statements, the question rise-fall, lists, and the melody of surprise and politeness | `question-intonation`, `focus-stress` | PH [I] |
| `loanword-pronunciation` | pronunciation | How English and German loans are said and spelt in Hungarian (menedzser, lájk), and foreign names | `digraph-consonants` | AkH [I] |
| `discourse-particles` | phrasing | hát, na, ugye, szóval, mondjuk, amúgy, persze, csak, már and még as they shape everyday talk | `everyday-connectors` | KON [I] |
| `spoken-fillers` | phrasing | ö, hát, szóval, izé and tudod to hold the floor while thinking | `discourse-particles` | CEFR; [I] |
| `idioms` | phrasing | Frequent idioms of everyday speech | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with először, aztán, végül | `telling-what-you-did`, `connector-adverbs` | CEFR |
| `expressing-opinion` | phrasing | szerintem, úgy gondolom, hogy, nekem az a véleményem and asking for others' views | `subordinators-basic` | CEFR |
| `cause-and-consequence` | phrasing | Giving reasons and results with mert, ezért, tehát and ugyanis | `connector-adverbs` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely in a shop, office or flat | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about plans and hopes with fog, szeretnék and the conditional | `conditional-full`, `future-and-fog` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying on social media and forums | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the main information of a clear text | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking jól értem, hogy and confirming details | `indirect-questions-e` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what is said between people informally | `checking-understanding` | CEFR |
| `formal-register` | register | Formal letters and emails, ön forms, Tisztelt and Üdvözlettel | `te-vs-on-and-maga`, `polite-requests` | CEFR |
| `spoken-vs-written-hungarian` | register | What changes between speech and writing: short forms, the -k first person of -ik verbs, -ba for -ban recognised as socially marked speech; which forms writing avoids and why, without mocking speakers | `ik-verbs`, `spoken-hungarian-reductions` | KON [I]; AkH [I] |
| `indirect-politeness` | register | Softening with the conditional, talán, esetleg and lehet, hogy | `conditional-full`, `polite-requests` | [I] |

**Placement.** B1 completes the verb system (the full conditional, *hogy* with the subjunctive,
participles, the causative) and the word-order model (`topic-focus-word-order`). `ik-verbs` is
B1 rather than A1 because the first-person forms the A1 and A2 can-dos need (*lakom*, *eszem*,
*dolgozom*) are taught as forms in `present-indefinite-conjugation` and `irregular-present-verbs`;
`ik-verbs` adds the whole traditional list, the *-k* default for the other *-ik* verbs and the
register split *(judgement)*. Hungarian has no productive passive in speech; `passive-alternatives` teaches
what natives use instead.

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (33)**
- Grammar (12): `future-and-able-participles`, `participial-phrases-written`, `nominal-style`, `verb-derivation`, `noun-adjective-derivation`, `prefix-figurative-meanings`, `reported-speech-tense`, `past-conditional-uses`, `concessive-clauses`, `infinitive-correlatives`, `rare-cases-recognition`, `marked-word-order`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `regional-pronunciation-recognition`, `reading-aloud-fluency`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-hungarian`, `media-register`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `future-and-able-participles` | grammar | The future participle for what must be done (fizetendő) and -ható/-hető for -able (iható) | `adjectival-participles` | RO [I] |
| `participial-phrases-written` | grammar | Long pre-noun participial phrases of news and official writing, and how to unpack them | `adjectival-participles` | KK [I] |
| `nominal-style` | grammar | Nominalisations with -ás/-és and the dense noun phrases of formal writing | `compound-nouns-and-derivation` | KK [I] |
| `verb-derivation` | grammar | Frequentative -gat/-get, -kodik/-kedik, -ít, -ul/-ül, -z: how one root yields many verbs | `compound-nouns-and-derivation` | KK [I] |
| `noun-adjective-derivation` | grammar | -ság/-ség, -ó/-ő, -s, -i, -talan/-telen, -beli and other productive suffixes | `compound-nouns-and-derivation` | KK [I] |
| `prefix-figurative-meanings` | grammar | Prefixed verbs whose meaning is not the sum of the parts (meggondol, elront, kibír, beválik) | `aspect-through-prefixes` | KK [I] |
| `reported-speech-tense` | grammar | The original tense kept in reported speech, and reporting verbs with azt mondta, hogy and állítólag | `pointer-words-azt-hogy` | KK [I] |
| `past-conditional-uses` | grammar | The past conditional for regret, criticism and missed chances, and lett volna | `conditional-full` | RO [I] |
| `concessive-clauses` | grammar | bár, habár, noha, ha ... is and akármennyire | `if-clauses-real-unreal` | RO [I] |
| `infinitive-correlatives` | grammar | ahhoz, hogy, anélkül, hogy, ahelyett, hogy and similar pointer-word constructions | `pointer-words-azt-hogy` | KK [I] |
| `rare-cases-recognition` | grammar | -stul/-stül, -nként, -képp(en) and the essive -ul/-ül outside fixed words; recognition only | `translative-essive-and-ert` | KK [I] |
| `marked-word-order` | grammar | Verb-first orders, contrastive topics and the word orders of emphasis and narration | `topic-focus-word-order` | Kiss [I] |
| `news-and-media-vocab` | vocabulary | The vocabulary of news, broadcasting and the press | `everyday-admin-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Government, parliament, elections, local government and public debate | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, markets, prices and the economy | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Science, climate and the environment | `nature-and-animals-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, music, theatre and folk arts | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Growing vocabulary from roots and suffixes, and guessing unknown words | `noun-adjective-derivation`, `verb-derivation` | CEFR |
| `regional-pronunciation-recognition` | pronunciation | Regionally coloured standard speech heard in national media, such as the ö for e of parts of the east and south, never marked wrong; recognition only | `intonation-patterns` | PH [I]; KON [I] |
| `reading-aloud-fluency` | pronunciation | Fluent rhythm and length in long words and compounds when reading aloud | `first-syllable-stress`, `length-contrasts-in-words` | PH [I] |
| `argument-connectors` | phrasing | egyrészt, másrészt, ráadásul, ennek ellenére, ebből következik | `connector-adverbs` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and opposing it | `concessive-clauses` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, developing others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | talán, valószínűleg, bizonyos mértékig and the conditional to soften claims | `indirect-politeness` | CEFR |
| `online-collaboration` | phrasing | Working with several people online, linking contributions and handling disagreement | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing politely and defending a view | `expressing-opinion` | CEFR |
| `reformulating` | phrasing | vagyis, azaz, más szóval, úgy értem | `spoken-fillers` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `summarising-a-short-text`, `reported-speech-tense` | CEFR |
| `structuring-an-argument` | phrasing | Laying out an argument with its advantages and disadvantages | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (döntést hoz, kérdést tesz fel, részt vesz) | `nominal-style` | CEFR |
| `professional-writing-register` | register | Reports, applications and professional emails | `formal-register` | CEFR |
| `everyday-colloquial-hungarian` | register | Fast colloquial speech of vlogs, podcasts and talk shows, followed and answered in kind | `spoken-vs-written-hungarian`, `everyday-slang-and-loans` | KON [I] |
| `media-register` | register | The styles of public service news, commercial TV, online portals and tabloids, and how each signals its stance | `news-and-media-vocab` | [I] |

**Placement.** B2 is the written-Hungarian band: long participial phrases, nominal style and
derivation, which news and official texts use heavily and speech rarely does [I]. Derivation is
split into verb and noun-adjective concepts because Hungarian builds many words from one root,
and transparent derivations are how a B2 reader grows vocabulary (`word-building`).

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (25)**
- Grammar (4): `colloquial-grammar-recognition`, `complex-sentence-architecture`, `aspectual-nuance`, `nominal-and-legal-style`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `dialect-pronunciation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `dialect-awareness`, `official-hungarian`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `colloquial-grammar-recognition` | grammar | The colloquial constructions heard in fast speech (-ba for -ban, the -k first person, the indicative-subjunctive merger, aszongya), recognised and their social meaning understood, never mocked; recognition only | `spoken-vs-written-hungarian`, `subjunctive-in-clauses` | KON [I] |
| `complex-sentence-architecture` | grammar | Long sentences with several pointer words, participial phrases and embedded clauses, written and read | `infinitive-correlatives`, `participial-phrases-written` | KK [I] |
| `aspectual-nuance` | grammar | Fine distinctions of aspect, prefix choice and the progressive order | `prefix-figurative-meanings` | KK [I] |
| `nominal-and-legal-style` | grammar | The grammar of laws, decisions and official letters | `nominal-style`, `future-and-able-participles` | KK [I] |
| `academic-lexicon` | vocabulary | Academic and abstract vocabulary, including the words of the 19th-century language reform | `word-building` | CEFR; [I] |
| `proverbs-and-references` | vocabulary | Proverbs, sayings and shared cultural references | `idioms` | CEFR |
| `synonym-precision` | vocabulary | Choosing between near-synonyms | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Slang, youth language and the older Budapest slang | `everyday-colloquial-hungarian` | KON [I] |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise, emphasis and attitude | `intonation-patterns` | CEFR |
| `dialect-pronunciation` | pronunciation | Recognising the main regional pronunciations, including the Palóc a and the Hungarian of Transylvania; recognition only | `regional-pronunciation-recognition` | PH [I]; KON [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating complex subjects | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining cultural references and managing ambiguity | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idiom naturally and spontaneously | `idioms`, `colloquial-lexicon` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement, frequent in Hungarian humour | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote with timing and listener involvement | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, compound and suffix wordplay, and the styles of Hungarian comedy | `idioms`, `compound-nouns-and-derivation` | CEFR |
| `written-cohesion` | phrasing | Linking a long text with pointer words, connectors and word order | `argument-connectors`, `marked-word-order` | CEFR |
| `register-switching` | register | Moving between ön and te, formal and colloquial Hungarian as the situation changes | `formal-register`, `everyday-colloquial-hungarian` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register to platform and audience online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing and insults, frequent in casual speech, and how strong each is; recognition only | `colloquial-lexicon` | CEFR |
| `literary-and-journalistic-register` | register | The conventions of literary prose and of quality journalism | `participial-phrases-written`, `media-register` | CEFR |
| `dialect-awareness` | register | The main dialect areas and the Hungarian spoken in Romania, Slovakia, Serbia, Ukraine and elsewhere, recognised as full varieties of Hungarian; recognition only | `dialect-pronunciation` | KON [I] |
| `official-hungarian` | register | Reading letters and decisions from authorities and explaining them in plain Hungarian | `everyday-admin-vocab`, `nominal-and-legal-style` | [I] |

**Placement.** C1 adds four Hungarian ids to the shared ones: colloquial grammar for
recognition, complex written sentences, aspectual nuance and legal style, plus
`colloquial-lexicon`, `dialect-pronunciation`, `dialect-awareness` and `official-hungarian`.
`dialect-awareness` explicitly covers the Hungarian spoken outside Hungary, by about two
million people in neighbouring countries [I], as full varieties.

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
| `literary-and-archaic-forms` | grammar | The old passive in -tatik/-tetik, the -ván/-vén participle, archaic verb forms and the language of older literature and hymns; recognition only | `rare-cases-recognition`, `nominal-and-legal-style` | KK [I] |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis across long sentences | `marked-word-order`, `complex-sentence-architecture` | Kiss [I] |
| `orthography-and-norm-points` | grammar | Compound spelling, j and ly, hyphens with names and endings, and other AkH points natives also look up | `compound-nouns-and-derivation`, `spoken-vs-written-hungarian` | AkH [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including historically loaded words | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of length, stress and melody for fine distinctions of meaning | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following regional speech at natural speed; recognition only | `dialect-pronunciation` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with particles, modifiers and degree words | `hedging-and-nuance`, `discourse-particles` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social and generational variation signals, and the long public debate about stigmatised forms | `dialect-awareness`, `colloquial-grammar-recognition` | KON [I] |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `official-hungarian`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Hungarian and other norms of address, titles, directness and hospitality | `explaining-cultural-references`, `names-and-titles` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds three Hungarian grammar ids: literary
and archaic forms, stylistic word order, and the spelling norms of AkH 12 that natives also
look up *(judgement)*.

---

## Vocabulary targets per level

**Official and research lists.**

| Level | Source | Size | Status |
|---|---|---|---|
| A2–C1 | Accredited Hungarian-as-a-foreign-language exams (ECL, ORIGÓ) | topic lists, no ranked word list | [I] |
| A1–B2 | Stipendium Hungaricum *magyar mint idegen nyelv* course outcomes | course outcomes | [I: seen only in a search snippet; not read] |
| all | Hungarian Webcorpus 2.0 (BME HLT) | a little over 9 billion words from Common Crawl and Wikipedia | [V]; Common Crawl terms for the CC part, CC BY-SA 4.0 for Wikipedia and the analysis columns |
| all | Hungarian National Corpus (MNSZ2, HUN-REN NYTK) | large written corpus with a small informal subcorpus | [I]; research access |
| spoken | BEA spoken Hungarian database (HUN-REN NYTK); BEA-Base and BEA-Large ASR subsets | BEA-Large 255 h, 433 speakers [V Gedeon et al. BEA-Large and BEA-Dialogue abstract, arxiv.org/abs/2511.13529, read 2026-12-09] | access after registration; licence not stated [I] |

There is no CEFR-graded Hungarian lexicon comparable to Kelly or the *Profile deutsch* lists
that I know of [I]. Level tags come from Okiri's own frequency ranks plus the topic lists of
the course outcomes and exam specifications *(judgement)*.

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These are planning numbers, not research
findings.** Hungarian may need different numbers *(judgement; measure on the frequency list
before changing)*:
- **Derivation.** One root yields many lemmas through productive suffixes (`verb-derivation`,
  `noun-adjective-derivation`). If transparent derivations count as known with their root, the
  French numbers may hold; if each counts as its own lemma, coverage per lemma is lower.
- **Compounds,** as in German and Finnish: transparent compounds count as known when their
  parts are known.
- **Prefixed verbs.** *Megy*, *bemegy*, *kimegy*, *elmegy* and *hazamegy* are separate lemmas
  in a dictionary; transparent directional ones count with the root, figurative ones
  (`prefix-figurative-meanings`) count on their own.

**Counting needs a lemmatiser.** A Hungarian noun has hundreds of possible inflected forms
(cases, possessive endings, plural, *-é*, *-ék*) and a verb has two conjugations [I], so
word-form lists are close to useless for teaching order. Every count goes through a
morphological analyser (`docs/languages/hu.md` §2.3), with the spoken short forms (*asszem*,
*nemtom*, *mer*) and the spoken *-k* forms of *-ik* verbs mapped to their lemma first.

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.**
- **Length and quality** (`vowel-length-and-quality`, `length-contrasts-in-words`): seven
  short and seven long vowels, with the accent marking length. *a* and *á*, *e* and *é* also
  differ in quality, so a long *a* is not just a longer short *a*. Length distinguishes words
  and endings; it is the main intelligibility feature for every native language served.
- **ö, ő, ü, ű** (`front-rounded-vowels`): kept apart from *o*, *ó*, *u*, *ú*; vowel harmony
  makes them predictable in three-form endings.

**Consonants.**
- **Digraphs** (`digraph-consonants`): *s* is the *sh* sound and *sz* the *s* sound, the
  reverse of what most learners expect; *zs*, *cs*, *dz*, *dzs*.
- **Palatals** (`palatal-consonants`): *gy*, *ty*, *ny*, and *ly* said as *j*.
- **Length** (`consonant-length`): double consonants held longer.
- **Assimilation** (`assimilation-in-speech`): voicing, and *j* merging with the consonant before it in *látja*, *tudja*, *hallja*.

**Prosody.**
- **Stress:** always on the first syllable (`first-syllable-stress`), with the focused word
  carrying sentence stress and the verb after it destressed (`focus-stress`).
- **Intonation:** falling statements; the yes/no question rise-fall (`question-intonation`):
  a rise on the second-to-last syllable and a fall on the last, with the whole rise-fall on the
  syllable in a one-syllable question [I], the most distinctive Hungarian contour for learners.

**What can be scored automatically** *(judgement; verify with the MMS-based scorer the owner
chose; Azure pronunciation assessment does not list hu-HU [V], so there is no commercial
benchmark)*:
- **planned, not measured.** Nothing below has been tested. Once the MMS-based scorer is
  tested, duration ratios for length (intervocalic consonants only) and phone checks for *s*
  versus *sz* and *ö/ü* versus *o/u* are the first candidates for scoring; *a* versus *á*
  quality, the palatals and *j*-assimilation come after them, if at all;
- feedback only, not scored: first-syllable stress, the question contour, focus stress,
  regional variants (accepted, never marked wrong), fast-speech reductions (recognition only);
- the full list, with what transcript matching can and cannot catch today, is in
  `docs/curriculum/phonology/hu.md` ("Concept notes" and "Speech technology notes") [V-doc].

---

## Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `definite-conjugation`, `lak-lek-form`: English has nothing like a verb ending that depends on
  whether the object is definite. The heaviest single load at A1; use tiles and many feed
  examples of the same verb with *a* and *egy* objects.
- `inner-local-cases`, `surface-local-cases`, `proximity-local-cases`: English prepositions
  become endings; English *in*, *on* and *at* do not map one to one.
- `focus-before-verb`, `prefix-separation`: English word order is fixed for grammar; Hungarian
  word order is fixed for focus. Learners put the stressed word in the wrong place.
- `possession-nekem-van`: no verb for *have*.
- `plural-k`: no plural after numbers (*két alma*), the opposite of English.
- Pronunciation: `digraph-consonants` (*s* and *sz* reversed), `vowel-length-and-quality`,
  `front-rounded-vowels`, `first-syllable-stress` on names and loans, and the
  `question-intonation` contour, which differs from the English rise.

### Spanish (es)

- `definite-conjugation`: Spanish object clitics agree with the object, which is a small
  bridge, but the definite/indefinite split is new.
- `personal-pronouns-and-drop`: Spanish also drops subject pronouns (positive transfer).
- `te-vs-on-and-maga`: Spanish *usted* with third-person verbs is a close bridge to *ön* and
  *maga* (positive).
- `no-gender-one-pronoun`: Spanish learners must stop marking gender.
- Pronunciation: Spanish has no vowel length and no front rounded vowels; the trilled *r* is
  shared (positive); *s* versus *sz* is less of a trap than for English speakers but *zs* and
  *cs* are new.

### Simplified Chinese (zh-Hans)

- All case and conjugation concepts: Mandarin has no inflection, so endings carry the heaviest
  load. Plan extra spaced review and tile-based form building.
- `no-gender-one-pronoun`: spoken Mandarin also uses one sound for he and she (positive).
- `plural-k`: Mandarin does not mark plural after numbers either (positive).
- `focus-before-verb`: Mandarin topic-first order is a partial bridge to Hungarian topic and
  focus.
- Pronunciation: no lexical tone, so pitch must not be used for words; long vowels and
  consonant clusters attract inserted vowels; pinyin *ü* helps with *ü*.

### Hindi (hi)

- `inner-local-cases`, `postpositions-basic`: Hindi uses postpositions after the noun, a
  positive bridge to Hungarian endings and postpositions.
- `possession-nekem-van`: Hindi expresses possession with a postposition and *to be*
  (*mere paas hai*), a close positive transfer.
- `focus-before-verb`: Hindi is verb-final with the focus often just before the verb, a
  partial bridge.
- `te-vs-on-and-maga`: Hindi's three levels of *you* make the Hungarian distinctions natural.
- Many Hindi-speaking learners also know English: the English notes apply.
- Pronunciation: Hindi has vowel length and geminates (positive); front rounded vowels are
  absent; Hungarian *t* and *d* are dental, not retroflex.

### Brazilian Portuguese (pt-BR)

- As for Spanish on cases, conjugation and gender.
- `te-vs-on-and-maga`: *você* with third-person verbs is a bridge to *ön*.
- Pronunciation: no vowel length; nasal vowels must not appear before *n* or *m*; *t* and *d*
  palatalised before *i* in Brazil must not carry over (Hungarian *ty* and *gy* are separate
  sounds, and *ti* is not *ty*).

### French (fr)

- `definite-conjugation`: French *le*, *la* and *les* as object clitics are a small bridge.
- `te-vs-on-and-maga`: *vous* and *tu* norms are close to *ön* and *te*, but Hungarian uses *te*
  more widely, and *tetszik* has no French equivalent.
- `no-gender-one-pronoun`: French learners must stop marking gender.
- Pronunciation: French has front rounded vowels (positive for `front-rounded-vowels`); French
  stress is phrase-final and Hungarian word-initial; French has no length contrast; the uvular
  *r* should become a tap or trill (accepted at first, noted).

---

## Proving content and grading notes specific to this map

- **Endings are graded at the morpheme level.** A wrong case ending, a vowel-harmony error or
  the wrong conjugation is marked separately from the word choice, so feedback names the
  concept (`vowel-harmony-suffix-choice`, `definite-conjugation`, `inner-local-cases`).
- **Answer formats.** Stem-plus-ending tiles for case, possessive and person forms at A1 (pick
  the stem, then the ending; for verbs, first pick definite or indefinite); word-order tiles
  for the focus slot from A1 and for prefix placement from A2; free typing from A2.
- **Normalisation.** Unicode NFC; *ő* and *ű* never folded to *ö* and *ü* or to *o* and *u*;
  the legacy *õ* and *û* normalised to *ő* and *ű*; the *-k* first person is always accepted
  for -ik verbs outside the traditional list (`ik-verbs` note), and for the traditional verbs it
  is accepted in informal tasks with a note and rejected only in formal ones; *-ba* for *-ban* is
  never the target of a typed answer, and in informal Say-it items it is let through as a heard
  colloquial form with a note, not counted as the taught form (judgement call 11)
  (`docs/languages/hu.md` §2.3).
- **Recognition-only concepts** (the ten whose description ends "recognition only":
  `spoken-hungarian-reductions`, `connected-speech-reductions`, `rare-cases-recognition`,
  `regional-pronunciation-recognition`, `colloquial-grammar-recognition`,
  `dialect-pronunciation`, `strong-language-awareness`, `dialect-awareness`,
  `literary-and-archaic-forms`, `regional-accents`) are proven by listening and reading items
  only. Five of them are pronunciation (never counted, D8); the other five count for level-up
  only after the owner's FE-21 exemption: B2 1, C1 3, C2 1 (see the Summary).

---

## Judgement calls to verify

In rough order of impact:
1. **Every example form is [I].** A native reviewer checks the forms named in descriptions,
   especially the spoken short forms and the chat spellings, before content is authored.
2. **The definite conjugation and all nine local cases at A1.** Compare with the Stipendium
   Hungaricum course outcomes and a Hungarian-as-a-foreign-language teacher's order.
3. **Prefix separation at A2.** Some courses delay it to B1; check whether learners can follow
   A2 feed clips without it.
4. **The policy on *-ik* verbs, *-ba* for *-ban* and *suksükölés*.** Which spoken forms to accept
   in informal answers, and how to explain the social meaning without either endorsing or
   mocking. This needs a sociolinguist's view as well as a teacher's.
5. **The question-intonation contour.** Confirm the description and the scoring approach.
6. **The *tetszik* form at A2 for production.** Check how far learners are expected to produce
   it and with whom.
7. **Vocabulary targets for an agglutinative, derivation-rich language** (§ Vocabulary targets),
   including how prefixed verbs count.
8. **Cross-border varieties** in `dialect-awareness`: terminology and framing reviewed by
   speakers from Romania, Slovakia, Serbia and Ukraine.
9. **Frequency-list licences:** Webcorpus 2.0 (Common Crawl terms plus CC BY-SA), the BEA
   corpora (registration, terms unknown), MNSZ2 (research access).
10. **Name order** in Okiri's UI when it shows Hungarian names in other-language screens.
11. **-ba for -ban in informal Say-it** (review A5, owner). The resolution pass moved *-ba/-be*
    for *-ban/-ben* to recognition with social meaning, following Wikipedia "Hungarian noun
    phrase" (rural or unsophisticated connotation), and lets it through in informal Say-it only
    as a heard form with a note. Confirm, or reject it outright in speech too.
12. **FE-21 and the recognition-only concepts** (review B5, owner). Ten concepts are recognition
    only; five of them are counted for level-up (B2 1, C1 3, C2 1) and can count only after the
    FE-21 exemption. Confirm the exemption for Hungarian, or exclude the five from level-up.
13. **`ik-verbs` placement** (review B1). The resolution pass kept `ik-verbs` at B1 and taught
    the A1 and A2 first-person forms in `present-indefinite-conjugation`; re-levelling `ik-verbs`
    to A1 was the reviewer's alternative. Confirm with a teacher's order.

---

## Sources

- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume*. (Via `can-do.md`.)
- Rounds, C. *Hungarian: An Essential Grammar*. Routledge (2nd ed.). [I]
- Kenesei, I., Vago, R. M., & Fenyvesi, A. (1998). *Hungarian*. Routledge Descriptive
  Grammars. [I]
- É. Kiss, K. (2002). *The Syntax of Hungarian*. Cambridge University Press. [I]
- Siptár, P., & Törkenczy, M. (2000). *The Phonology of Hungarian*. Oxford University Press. [I]
- Szita, Sz., & Görbe, T. *Gyakorló magyar nyelvtan / A Practical Hungarian Grammar*. Akadémiai
  Kiadó. [I]
- Kontra, M. (and colleagues). Work on Hungarian sociolinguistics and the Budapest
  Sociolinguistic Interview. [I]
- *A magyar helyesírás szabályai*, 12th edition (2015), online: https://helyesiras.mta.hu
  [V AkH 12, helyesiras.mta.hu/helyesiras/default/akh12, read 2026-12-09]
- BME HLT. *Hungarian Webcorpus 2.0*. https://hlt.bme.hu/en/resources/webcorpus2 [V, read
  8 December 2026]
- Mihajlik, P., et al. (2022). *BEA-Base: A Benchmark for ASR of Spontaneous Hungarian*.
  LREC 2022. https://aclanthology.org/2022.lrec-1.211 ; BEA-Large and BEA-Dialogue:
  https://arxiv.org/abs/2511.13529 [V Mihajlik et al. BEA-Base abstract, aclanthology.org/2022.lrec-1.211, read 2026-12-09] [V Gedeon et al. BEA-Large and BEA-Dialogue abstract, arxiv.org/abs/2511.13529, read 2026-12-09]
- Tempus Public Foundation. Stipendium Hungaricum *magyar mint idegen nyelv* course outcomes.
  https://www.tka.hu/docs/palyazatok/mid_kurzus_kimeneti_kovetelmenyek_0302.pdf [I: seen only
  in a search snippet; not read]
- Wikipedia. "Hungarian verbs" and "Hungarian noun phrase".
  https://en.wikipedia.org/wiki/Hungarian_verbs, https://en.wikipedia.org/wiki/Hungarian_noun_phrase
  [V, secondary: read 9 December 2026 by the resolution pass]
- Azure Speech language support, pronunciation assessment locales (hu-HU not listed).
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support [V, read
  8 December 2026]
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/de.md` and `docs/curriculum/fi.md`
  (structure, compound and derivation rules); `docs/launch-languages.md` §3;
  `docs/redesign-pass3-notes.md` (owner decisions of 8 December 2026); `docs/languages/hu.md`.

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, checked by
`python3 ios/tools/languages/acceptance.py --lang hu` (check C2). Each universal domain of
STANDARD §3.3 is mapped to the concepts of this map that realise it; two domains start above the
domain's latest level and carry a `late:` reason (`g-relative-basic`, `g-literary-forms`). No
domain is marked n/a: where Hungarian lacks the category (pluperfect, future perfect, productive
passive, sequence of tenses), the row names the concepts that teach how Hungarian does without
it. All 103 shared ids of `can-do.md` §2 are in the map, so there are no `shared:` rows. Every
other concept is named in a domain row or a `specific` row. Notes on Hungarian are [I] unless
tagged otherwise; placements are *(judgement)*.

```coverage
g-nominal-classification | no-gender-one-pronoun | No grammatical gender or noun classes; one third-person pronoun (ő, ők) for he, she and they [I]
g-determiners-definiteness | articles-a-az-egy, demonstrative-case-agreement | Definite a/az and indefinite egy; definiteness also selects the verb conjugation (g-object-reference) [I]
g-number | plural-k, possessed-plural-and-cases | Plural -k with linking vowels; the noun stays singular after numerals and quantity words; possessed plural -i- [I]
g-personal-reference | personal-pronouns-and-drop, pronouns-with-case-endings, personal-postpositions | Person shown by the verb ending, subject pronouns only for emphasis; pronouns carry case and postpositions take person endings [I]
g-present-nonpast | present-indefinite-conjugation, definite-conjugation | One non-past tense in two conjugations, indefinite and definite [I]
g-core-irregular-verbs | irregular-present-verbs, van-and-zero-copula | van, megy, jön, eszik, iszik, tesz, vesz, visz, hisz, alszik [I]
g-copula-existential | van-and-zero-copula, negation-nem-and-nincs | No van in the third person before a noun or adjective; van for place and existence, nincs for its negative [I]
g-possession | possessive-suffixes-singular, possession-nekem-van, possessive-construction, possessed-plural-and-cases, possessive-pronouns-enyem, e-and-ek-forms | Possessive endings on the owned noun; no verb for have, the dative plus van instead [I]
g-negation-basic | negation-nem-and-nincs | nem before what it negates, nincs for not there; it takes the position before the verb (with prefix-separation at A2) [I]
g-questions-basic | yes-no-questions, question-words | Yes/no questions by melody alone; question words in the focus slot before the verb [I]
g-modification-basic | common-adjectives, adjective-agreement-rules | An adjective before a noun takes no endings (taught with common-adjectives at A1); a predicate adjective takes the plural (A2) [I]
g-space-basic | inner-local-cases, surface-local-cases, proximity-local-cases, postpositions-basic, three-way-place-adverbs | Nine local case endings in three series (where, where to, where from) and postpositions in place of prepositions [I]
g-modality-basic | infinitive-after-verbs, kell-and-lehet, potential-hat-het | akar, tud, szeret plus -ni; kell, lehet, szabad; the -hat/-het suffix for may and can [I]
g-future-near | present-indefinite-conjugation, future-and-fog | No separate near-future form: the present tense with a time word expresses plans from A1; fog and lesz at A2 [I]
g-past-core | past-of-frequent-verbs, past-tense-full | One past tense (-t/-tt) for every past meaning, in both conjugations [I]
g-past-aspect | aspect-through-prefixes, verbal-prefixes-basics | No aspectual past tenses: completion is marked by verbal prefixes (meg-), ongoing action by the prefix placed after the verb [I]
g-future-simple | future-and-fog | fog plus the infinitive, lesz for will be, and the present tense with a time word [I]
g-object-reference | accusative-t, definite-conjugation, lak-lek-form, object-pronouns-engem-teged | Object ending -t, the definite conjugation for definite objects, -lak/-lek for I ... you, and object pronouns [I]
g-reflexive-middle | reflexive-suffix-verbs, reflexive-and-reciprocal, passive-alternatives | Reflexive and middle meaning mostly by verb suffix (A2); the reflexive pronoun maga and egymás at B1 [I]
g-imperative | imperative-basic | The -j imperative with its sound changes, prefix placement and ne [I]
g-comparison | comparative-superlative | -bb, leg-, mint [I]
g-adverbs | manner-adverbs-an-en, three-way-place-adverbs | Manner adverbs with -n/-an/-en and -ul/-ül; place adverbs in three series [I]
g-time-relations | time-expressions-cases, aspect-through-prefixes | óta for since, ezelőtt for ago, múlva for in, -ig for until, recent past with az előbb and épp (time-expressions-cases note); ongoing action by prefix order (B1) [I]
g-deixis | demonstratives-ez-az, demonstrative-case-agreement, three-way-place-adverbs | ez and az with the article kept and the noun's case copied; itt/ott, ide/oda, innen/onnan [I]
g-quantity | plural-k, ordinals-and-multiplicatives, indefinite-pronouns | Quantity words take a singular noun; ordinals, -szor/-szer for times, fractions; minden, semmi, valami [I]
g-relative-basic | relative-clauses | late: relative pronouns carry the full case system (akit, amiben, akinek) and pick the conjugation of their clause, so they follow the A1-A2 cases and conjugations; A2 learners join clauses with subordinators-basic, and subject and object aki, akit, ami, amit are taught as A2 chunks in the describing-people note [I] *(judgement)*
g-necessity-obligation | kell-and-lehet, personal-infinitive | kell and muszáj with a plain or personal infinitive [I]
g-word-order-clauses | focus-before-verb, prefix-separation, topic-focus-word-order, marked-word-order, stylistic-word-order | Order is set by information structure (topic, focus directly before the verb, then the rest) in main and subordinate clauses alike, not by grammatical role; the verbal prefix moves with focus and negation [I]
g-case-system | accusative-t, dative-nak-nek, instrumental-val-vel, verb-case-government, inner-local-cases, surface-local-cases, proximity-local-cases, time-expressions-cases, translative-essive-and-ert, rare-cases-recognition | About eighteen case endings [V Wikipedia Hungarian grammar, en.wikipedia.org/wiki/Hungarian_grammar, read 2026-12-09]; the core ones start at A1, the rare ones are recognition at B2 [I]
g-conditional-hypothesis | conditional-polite, conditional-full, if-clauses-real-unreal | -na/-ne and -ná/-né, polite units at A2, full conditional and ha-clauses at B1 [I]
g-mood-intro | subjunctive-in-clauses, imperative-basic | The imperative-subjunctive forms after wanting, asking and purpose with hogy [I]
g-anteriority-past | past-tense-full, aspect-through-prefixes | Modern standard Hungarian has no pluperfect: one past tense, with már, előtte, miután and the completive prefix showing what happened first (taught in the aspect-through-prefixes note); the old past plus volt form is literary only [I]
g-pronoun-system-extended | possessive-pronouns-enyem, e-and-ek-forms, pronouns-with-case-endings, reflexive-and-reciprocal, indefinite-pronouns, question-words, pointer-words-azt-hogy | Possessive pronouns (enyém), -é, pronouns with case endings, pointer pronouns (azt, arról) [I]
g-relative-extended | relative-clauses, pointer-words-azt-hogy | aki, ami, amely and their cases; pointer words in the main clause [I]
g-nonfinite-basic | infinitive-after-verbs, personal-infinitive, adverbial-participle-va-ve, adjectival-participles | -ni with and without person endings; -va/-ve; -ó/-ő and -t/-tt participles [I]
g-reported-speech-basic | pointer-words-azt-hogy, indirect-questions-e | azt mondta, hogy with the original tense kept; -e for indirect yes/no questions [I]
g-negation-extended | is-sem-and-double-negation, indefinite-pronouns | sem and se; obligatory double negation with senki, semmi, sehol [I]
g-passive | passive-alternatives, future-and-able-participles, literary-and-archaic-forms | No productive passive in modern speech: third-person plural, -ódik/-ődik verbs and van with -va/-ve; the old -tatik/-tetik passive is literary (C2, recognition) [I]
g-counterfactual-past | past-conditional-uses, conditional-full | The past conditional with volna, and lett volna [I]
g-mood-full | subjunctive-in-clauses, infinitive-correlatives, colloquial-grammar-recognition | Subjunctive after hogy in purpose and pointer-word constructions (ahhoz, hogy); the colloquial indicative-subjunctive merger recognised at C1 [I]
g-reported-speech-full | reported-speech-tense, indirect-questions-e | No tense shift: the original tense is kept; reporting verbs and állítólag [I]
g-future-anteriority | aspect-through-prefixes, future-and-fog | No future perfect: a prefixed present or fog with mire or addigra marks completion before a future point (taught in the future-and-fog note) [I]
g-causative | causative-tat-tet | -at/-et and -tat/-tet [I]
g-information-structure | focus-before-verb, topic-focus-word-order, marked-word-order, focus-stress | Topic and focus are coded by position and stress, the core of Hungarian syntax (Kiss) [I]
g-nonfinite-advanced | adjectival-participles, participial-phrases-written, future-and-able-participles, adverbial-participle-va-ve | Long pre-noun participial phrases of writing; -andó/-endő and -ható/-hető [I]
g-indefinites | indefinite-pronouns | vala-, bár-, akár-, minden-, se- series [I]
g-literary-forms | literary-and-archaic-forms | late: the old passive, the -ván/-vén participle and the past plus volt are rare even in current literature, so under the frequency-first decision they are recognition only at C2 [I] *(judgement)*
g-sequence-of-tenses | reported-speech-tense, complex-sentence-architecture | Hungarian has no sequence of tenses: subordinate clauses keep the tense of the original viewpoint, which is the point taught [I]
g-formal-syntax | participial-phrases-written, nominal-and-legal-style, complex-sentence-architecture | Formal writing is marked by long participial phrases, nominal style and pointer-word chains rather than inversion [I]
g-aspectual-periphrases | aspect-through-prefixes, adverbial-participle-va-ve, aspectual-nuance | Aspect and phase by prefixes, prefix order and van/marad with -va/-ve, not by auxiliaries [I]
g-nominal-style | nominal-style, nominal-and-legal-style | Nominalisations with -ás/-és in formal and legal writing [I]
p-segmental-inventory | vowel-length-and-quality, front-rounded-vowels, consonant-length, palatal-consonants, digraph-consonants | Vowel and consonant length, ö/ő/ü/ű, the palatals gy, ty, ny [I]
p-sound-spelling | digraph-consonants, vowel-length-and-quality, assimilation-in-speech, length-contrasts-in-words | Spelling is close to phonemic; digraphs, accents for length, and assimilation that spelling does not show [I]
p-alphabet-script | alphabet-and-spelling-aloud | Latin alphabet with accented vowels and digraph letters; no script track [I]
p-prosody-word | first-syllable-stress, length-contrasts-in-words | Fixed first-syllable stress; vowel and consonant quantity [I]
p-intonation | question-intonation, intonation-patterns, focus-stress, expressive-intonation | The yes/no rise-fall, falling statements, focus stress [I]
p-connected-speech | assimilation-in-speech, spoken-hungarian-reductions, connected-speech-reductions | Voicing and j-assimilation; reductions of fast speech [I]
p-varieties | regional-pronunciation-recognition, dialect-pronunciation, regional-accents | Regional and cross-border pronunciation, recognised [I]
r-address-system | te-vs-on-and-maga, names-and-titles, tetszik-address | te, ön, maga and tetszik; family name first, néni and bácsi [I]
r-spoken-vs-written | spoken-vs-written-hungarian, informal-messages, spoken-hungarian-reductions | Short forms, the -k first person of -ik verbs, -ba for -ban in casual speech [I]
r-register-levels | formal-register, everyday-colloquial-hungarian, media-register, professional-writing-register | From official to colloquial [I]
r-informal-and-youth | everyday-slang-and-loans, colloquial-lexicon, strong-language-awareness | tök, király, durva; youth and Budapest slang [I]
v-variety-and-borrowing | everyday-slang-and-loans, loanword-pronunciation, dialect-awareness, technology-internet-vocab | English and German loans and their Hungarian spelling; cross-border vocabulary [I]
v-confusable-verbs | confusable-verb-pairs | tud/ismer, hoz/visz, jön/megy, kér/kérdez, tanul/tanít [I]
v-institutional-lexicon | everyday-admin-vocab, official-hungarian, nominal-and-legal-style | kormányablak, forms, decisions from authorities [I]
specific | vowel-harmony-suffix-choice, stem-final-a-e-lengthening, stem-alternations, mixed-and-neutral-vowel-words | Agglutinative morphophonology: which ending variant a stem takes and how the stem changes before it; no universal domain covers it [I]
specific | ik-verbs, prefix-figurative-meanings | The -ik conjugation and the lexicalised meanings of prefixed verbs [I]
specific | compound-nouns-and-derivation, verb-derivation, noun-adjective-derivation | Compounding and productive derivation, the main route to vocabulary growth (word-building is the shared id) [I]
specific | coordinating-conjunctions, subordinators-basic, connector-adverbs, concessive-clauses | Clause linking with és, de, mert, hogy, ezért, bár and the comma rules of AkH [I]
specific | discourse-particles, telling-what-you-did, indirect-politeness, diminutives-and-short-forms | Hungarian discourse particles (hát, na, ugye), narrating the past, softening, and the diminutives and short forms of casual speech [I]
specific | verb-case-government | Case government (vonzat): each verb, adjective and postposition learnt with the case it governs (vár -ra, fél -tól, -hoz képest) [I]
specific | reading-aloud-fluency, orthography-and-norm-points | Reading long compounds aloud; AkH 12 spelling points such as j and ly and compound spelling [V-doc: AkH 12 edition, this map's Sources]
```

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/hu.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (61 concepts)

```concepts
no-gender-one-pronoun | No gender, one pronoun | grammar | A1 | - | cando.a1.grammar | Hungarian has no grammatical gender; ő covers he and she, and ők they; nouns and adjectives never change for gender
articles-a-az-egy | Articles a, az, egy | grammar | A1 | no-gender-one-pronoun | cando.a1.grammar | Definite a before consonants and az before vowels, indefinite egy, and the article where English has none (general statements, names of institutions)
personal-pronouns-and-drop | Pronouns and pronoun drop | grammar | A1 | no-gender-one-pronoun | cando.a1.grammar, cando.a1.speaking | én, te, ő, mi, ti, ők; the verb ending already shows the person, so subject pronouns appear only for emphasis or contrast
van-and-zero-copula | van and the missing is | grammar | A1 | personal-pronouns-and-drop | cando.a1.grammar, cando.a1.speaking | vagyok, vagy, van, vagyunk, vagytok, vannak; no van in the third person before a noun or adjective (a name, a job, a description), but van for place and existence
vowel-harmony-suffix-choice | Vowel harmony in endings | grammar | A1 | - | cando.a1.grammar, cando.a1.reading | Back-vowel words take back endings and front-vowel words front ones; two-form endings (-ban/-ben) and three-form endings (-hoz/-hez/-höz, with -höz when the last vowel is ö, ő, ü or ű)
stem-final-a-e-lengthening | a and e lengthen before endings | grammar | A1 | vowel-harmony-suffix-choice | cando.a1.grammar | A word ending in a or e lengthens it to á or é before most endings, which learners must write and say
present-indefinite-conjugation | Present tense, indefinite | grammar | A1 | personal-pronouns-and-drop, vowel-harmony-suffix-choice | cando.a1.grammar | The present-tense endings used with no object or an indefinite object, the linking vowels, the -ol/-el/-öl second person after sibilant stems, and -ik verbs in the third person; the first person -m of the traditional -ik verbs needed at A1 and A2 (lakom, eszem, dolgozom) is taught here as forms
irregular-present-verbs | Frequent irregular verbs | grammar | A1 | present-indefinite-conjugation | cando.a1.grammar, cando.a1.vocabulary | megy, jön, eszik, iszik, tesz, vesz, visz, hisz, alszik: the irregular present forms of the most frequent verbs, learnt as units
definite-conjugation | The definite conjugation | grammar | A1 | present-indefinite-conjugation, articles-a-az-egy | cando.a1.grammar | A second set of verb endings used when the object is definite (with a or az, a name, ezt or azt, him or her, a possessed noun); the central verb concept of Hungarian
lak-lek-form | The -lak/-lek form | grammar | A1 | definite-conjugation | cando.a1.grammar, cando.a1.interaction | One ending for I do something to you (szeretlek, látlak, hívlak), heard constantly in songs and conversation
accusative-t | The object ending -t | grammar | A1 | vowel-harmony-suffix-choice, stem-final-a-e-lengthening | cando.a1.grammar | -t with or without a linking vowel marks the direct object, so word order is free to show focus
plural-k | Plural -k, and no plural after numbers | grammar | A1 | vowel-harmony-suffix-choice | cando.a1.grammar | -k with its linking vowels; a noun after a number or a quantity word (két, sok, néhány) stays singular
negation-nem-and-nincs | nem, nincs and sincs | grammar | A1 | van-and-zero-copula | cando.a1.grammar, cando.a1.interaction | nem directly before what it negates; nincs and nincsenek as the negative of van for place and existence; nem vagyok for the other persons
yes-no-questions | Yes/no questions | grammar | A1 | present-indefinite-conjugation | cando.a1.interaction | Yes/no questions keep statement word order and are marked by melody alone; igen, nem and the short answer by repeating the verb (the echo with the prefix alone comes with prefix-separation at A2)
question-words | Question words | grammar | A1 | present-indefinite-conjugation | cando.a1.interaction | mi, ki, hol, honnan, hova, mikor, hogy, mennyi, mennyibe kerül, miért, melyik, milyen; the question word stands directly before the verb
focus-before-verb | Focus directly before the verb | grammar | A1 | question-words | cando.a1.grammar, cando.a1.speaking | The new or stressed element sits directly before the verb, where question words and nem also go; the basic idea behind Hungarian word order
inner-local-cases | In, into, out of | grammar | A1 | vowel-harmony-suffix-choice | cando.a1.grammar, cando.a1.speaking | -ban/-ben, -ba/-be and -ból/-ből for being in, going into and coming out of, with most foreign towns and countries
surface-local-cases | On, onto, off | grammar | A1 | inner-local-cases | cando.a1.grammar | -n (-on/-en/-ön), -ra/-re and -ról/-ről for surfaces, and for most Hungarian towns and Magyarország itself (Budapesten, not Budapestben)
proximity-local-cases | At, to, from someone | grammar | A1 | surface-local-cases | cando.a1.grammar | -nál/-nél, -hoz/-hez/-höz and -tól/-től for at, to and from a person or place (the doctor's, a friend's)
instrumental-val-vel | With: -val/-vel | grammar | A1 | vowel-harmony-suffix-choice | cando.a1.grammar | -val/-vel for with and by, and the v that turns into a copy of the final consonant (busszal, Péterrel)
dative-nak-nek | To and for: -nak/-nek | grammar | A1 | vowel-harmony-suffix-choice | cando.a1.grammar | -nak/-nek for giving to and doing for someone, and the personal forms nekem, neked, neki as chunks
possessive-suffixes-singular | Possessive endings | grammar | A1 | vowel-harmony-suffix-choice, stem-final-a-e-lengthening | cando.a1.grammar, cando.a1.speaking | -m, -d, -a/-e or -ja/-je, -nk, -tok/-tek/-tök, -uk/-ük or -juk/-jük for my, your, his or her, our, your (pl.), their; used in speech as well as writing
possession-nekem-van | Having: nekem van | grammar | A1 | dative-nak-nek, possessive-suffixes-singular, van-and-zero-copula | cando.a1.grammar, cando.a1.speaking | There is no verb for have: an optional dative possessor (nekem) + van + the possessed noun (kutyám), and nincs for not having
postpositions-basic | Postpositions | grammar | A1 | inner-local-cases | cando.a1.grammar | mellett, alatt, fölött, előtt, mögött, között, után come after the noun, which keeps its basic form
demonstratives-ez-az | ez and az with the article | grammar | A1 | articles-a-az-egy | cando.a1.grammar | ez and az, and the pattern ez a ház with the article kept; ezt and azt with the definite conjugation
infinitive-after-verbs | -ni after verbs; szeretnék | grammar | A1 | present-indefinite-conjugation | cando.a1.grammar, cando.a1.interaction | The infinitive -ni after szeret, akar and tud, and szeretnék as the everyday polite I would like
kell-and-lehet | kell, lehet, szabad | grammar | A1 | infinitive-after-verbs | cando.a1.grammar | kell for need and must with a noun or an infinitive, lehet for it is possible, szabad for it is allowed, and their negatives
past-of-frequent-verbs | Past of frequent verbs | grammar | A1 | definite-conjugation, van-and-zero-copula | cando.a1.grammar, cando.a1.speaking | Late A1, as chunks: voltam, volt, mentem, ettem, láttam, csináltam, in both conjugations
coordinating-conjunctions | és, de, vagy, meg | grammar | A1 | - | cando.a1.grammar, cando.a1.writing | és and the spoken meg for and, de for but, vagy for or, and is for also after the word it adds to
everyday-vocab | Everyday words | vocabulary | A1 | articles-a-az-egy | cando.a1.vocabulary | Core words for people, things and daily life, each learnt with its plural and object form where the stem changes
numbers-time | Numbers and time | vocabulary | A1 | plural-k | cando.a1.vocabulary, cando.a1.listening | Numbers, két before a noun and kettő alone, prices in forint, the 24-hour clock, fél, negyed and háromnegyed counted towards the next hour, and dates written year first
family-vocab | Family | vocabulary | A1 | possessive-suffixes-singular | cando.a1.vocabulary | Family members with possessive endings (anyám, apukám), and separate words for older and younger siblings
food-drink-vocab | Food and drink | vocabulary | A1 | accusative-t | cando.a1.vocabulary | Foods, drinks and meals as on menus and shopping lists
home-vocab | Home | vocabulary | A1 | inner-local-cases | cando.a1.vocabulary | Rooms, furniture and household objects, with the case each takes
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | Basic colours, including the two words for red (piros and vörös) and when each is used
body-vocab | Body | vocabulary | A1 | possessive-suffixes-singular | cando.a1.vocabulary | Parts of the body, usually with a possessive ending, and fáj for pain
clothing-vocab | Clothes | vocabulary | A1 | accusative-t | cando.a1.vocabulary | Everyday clothes, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Weather words and subjectless weather verbs (esik), and meleg or hideg with van
places-town-vocab | Places in town | vocabulary | A1 | surface-local-cases | cando.a1.vocabulary, cando.a1.reading | Shops, services and places as named on signs, with the -ban or -n each takes
directions-vocab | Directions | vocabulary | A1 | inner-local-cases | cando.a1.vocabulary, cando.a1.listening | Left, right, straight on and position words inside instructions
jobs-vocab | Jobs | vocabulary | A1 | van-and-zero-copula | cando.a1.vocabulary | Job titles, gender-neutral in form, and saying what you do without van
days-months-seasons | Days, months, seasons | vocabulary | A1 | surface-local-cases | cando.a1.vocabulary | Days, months and seasons, written lower case, with -n for days and -ban for months
common-adjectives | Common adjectives | vocabulary | A1 | van-and-zero-copula | cando.a1.vocabulary | Frequent adjectives, which do not agree with a following noun
common-verbs | Common verbs | vocabulary | A1 | present-indefinite-conjugation | cando.a1.vocabulary | The most frequent verbs, with -ik verbs and irregular stems marked
vowel-length-and-quality | Long and short vowels | pronunciation | A1 | - | cando.a1.phonology | Every vowel is short or long, marked with an accent; a and á, e and é also differ in quality, not only length; length changes the word
front-rounded-vowels | ö, ő, ü, ű | pronunciation | A1 | vowel-length-and-quality | cando.a1.phonology | The front rounded vowels, short and long, kept apart from o, ó, u, ú and from each other
consonant-length | Double consonants | pronunciation | A1 | - | cando.a1.phonology | Double consonants are held longer and distinguish words; double digraphs write only the first letter twice (ssz, ggy)
digraph-consonants | Two-letter consonants | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | sz, s, zs, cs, dz, dzs; s is the sh sound and sz the s sound, the most frequent reading trap for learners
palatal-consonants | gy, ty, ny, ly | pronunciation | A1 | digraph-consonants | cando.a1.phonology | The palatal stops gy and ty, ny, and ly said like j
first-syllable-stress | Stress on the first syllable | pronunciation | A1 | - | cando.a1.phonology | Main stress always on the first syllable, whatever the length of the vowels later in the word
spoken-hungarian-reductions | Frequent spoken short forms | pronunciation | A1 | personal-pronouns-and-drop | cando.a1.listening, cando.a1.phonology | The short forms natives say and write in chat (asszem, nemtom, szal, mer, oszt), heard and understood from the start; produced only from A2 in informal-messages; recognition only
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | digraph-consonants, vowel-length-and-quality | cando.a1.phonology, cando.a1.writing | Letter names with the accented vowels and the digraphs as letters, and the symbols needed to spell an email address
question-intonation | Yes/no question melody | pronunciation | A1 | yes-no-questions, first-syllable-stress | cando.a1.phonology, cando.a1.interaction | The rise-fall on the second-to-last syllable of a yes/no question (in a one-syllable question the rise-fall is on that syllable), not the English rise; question-word questions fall
introducing-yourself | Introducing yourself | phrasing | A1 | van-and-zero-copula, question-words, greetings-politeness, te-vs-on-and-maga, present-indefinite-conjugation, inner-local-cases, surface-local-cases | cando.a1.speaking, cando.a1.interaction | Name (family name first in Hungarian contexts), origin, where you live, age, job and languages, and asking the same of others with te or ön
likes-and-dislikes | Likes and dislikes | phrasing | A1 | infinitive-after-verbs, definite-conjugation | cando.a1.speaking | Saying what you like with szeret and tetszik, and what you do not
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, infinitive-after-verbs, accusative-t, definite-conjugation | cando.a1.interaction, cando.a1.listening | Ordering, asking prices with mennyibe kerül, buying and paying with szeretnék and the object ending
simple-online-posts | Simple online posts | phrasing | A1 | introducing-yourself, likes-and-dislikes, past-of-frequent-verbs | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Hungarian forms (vezetéknév, keresztnév, születési dátum)
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time, inner-local-cases | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction | szia and sziasztok, helló, jó napot (kívánok), viszlát, köszönöm and köszi, bocsánat, elnézést; csókolom as the greeting some children and adults use to older people, recognised
te-vs-on-and-maga | te, ön and maga | register | A1 | personal-pronouns-and-drop | cando.a1.interaction, cando.a1.grammar | te with friends, family, young people and online; ön and maga as formal you with third-person verbs; ön in service and writing, maga more personal and sometimes curt
names-and-titles | Names and titles | register | A1 | greetings-politeness | cando.a1.reading, cando.a1.interaction | Family name before given name, úr and asszony after the name, néni and bácsi for older people, and the traditional -né married names recognised
```

### A2 (50 concepts)

```concepts
past-tense-full | Past tense | grammar | A2 | past-of-frequent-verbs, definite-conjugation | cando.a2.grammar, cando.a2.speaking | -t or -tt by stem type in both conjugations, and the one past tense for every past meaning
verbal-prefixes-basics | Verbal prefixes | grammar | A2 | present-indefinite-conjugation, inner-local-cases | cando.a2.grammar | meg-, el-, ki-, be-, fel-, le-, át-, vissza-, haza- for direction and for a completed action
prefix-separation | When the prefix moves | grammar | A2 | verbal-prefixes-basics, focus-before-verb | cando.a2.grammar | The prefix follows the verb after nem, a question word or a focus (nem ... be), goes before an auxiliary (be ... akar), and can stand alone as a yes/no answer (meg)
future-and-fog | Future: present tense and fog | grammar | A2 | infinitive-after-verbs | cando.a2.grammar | The present tense with a time word for the future, fog plus the infinitive, and lesz for will be
possessed-plural-and-cases | Possessed plurals and cases | grammar | A2 | possessive-suffixes-singular | cando.a2.grammar | -aim, -eid, -ai for my or your things, and case endings after a possessive (a házamban, a barátomnak)
possessive-construction | Anna kutyája | grammar | A2 | possessive-suffixes-singular, dative-nak-nek | cando.a2.grammar | The owner in the basic form and the owned thing with a possessive ending, or the owner with -nak/-nek and the article
personal-infinitive | mennem kell | grammar | A2 | kell-and-lehet | cando.a2.grammar | kell, lehet, szabad and muszáj with an infinitive carrying a person ending, and nekem or neked for emphasis
conditional-polite | Polite conditional forms | grammar | A2 | infinitive-after-verbs | cando.a2.grammar, cando.a2.interaction | szeretnék, lenne, tudna, lehetne and kérnék as fixed polite units before the full conditional at B1
imperative-basic | Imperative | grammar | A2 | present-indefinite-conjugation, verbal-prefixes-basics | cando.a2.grammar, cando.a2.interaction | The -j imperative and its sound changes (gyere, menj, nézd, add), the prefix after the verb in positive and negative commands (menj be, ne menj be), ne in negative ones, and menjünk for let's
stem-alternations | Changing stems | grammar | A2 | accusative-t, plural-k | cando.a2.grammar | Nouns whose stem changes before endings (vowel dropped, vowel shortened, v added), learnt with each word
comparative-superlative | Comparison | grammar | A2 | vowel-harmony-suffix-choice | cando.a2.grammar | -bb with linking vowels, leg- for the superlative, mint for than, and jobb, több, legjobb
time-expressions-cases | Time expressions | grammar | A2 | surface-local-cases | cando.a2.grammar | -kor for clock times, -n for days, -ig for until, -tól -ig, múlva, óta, ezelőtt and jövő héten, -án/-én for the day of the month, recent-past words (az előbb), and the case behind each
three-way-place-adverbs | Where, where to, where from | grammar | A2 | inner-local-cases | cando.a2.grammar | itt and ott, ide and oda, innen and onnan: the three-way system behind every Hungarian place expression
pronouns-with-case-endings | Personal forms of the cases | grammar | A2 | dative-nak-nek, proximity-local-cases | cando.a2.grammar | Case endings with person endings for pronouns (nálam, velem, tőled, rólad, benne)
subordinators-basic | hogy, mert, ha, amikor | grammar | A2 | coordinating-conjunctions | cando.a2.grammar, cando.a2.writing | Frequent subordinators, the comma before them, and the spoken mer for mert
potential-hat-het | -hat and -het | grammar | A2 | present-indefinite-conjugation | cando.a2.grammar, cando.a2.interaction | -hat/-het for may and can, and asking permission with it (bejöhetek?)
is-sem-and-double-negation | is, sem and double negation | grammar | A2 | negation-nem-and-nincs | cando.a2.grammar | is after the word it stresses, sem and se for neither, and double negation with senki, semmi, sehol
compound-nouns-and-derivation | Compounds and common suffixes | grammar | A2 | vowel-harmony-suffix-choice | cando.a2.grammar, cando.a2.vocabulary | The last part of a compound is the head; frequent suffixes -s, -i, -ság/-ség and -ás/-és make words learners can guess
adjective-agreement-rules | When adjectives agree | grammar | A2 | plural-k, common-adjectives | cando.a2.grammar | An adjective before a noun never takes endings, but a predicate adjective takes the plural (predicate plural: nagyok)
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary | Shops, quantities, prices, offers and paying by card
travel-transport-vocab | Travel and transport | vocabulary | A2 | three-way-place-adverbs | cando.a2.vocabulary, cando.a2.listening | Tickets, passes, apps, platforms, delays and announcements
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness and pain with fáj and nekem van, the doctor's surgery and the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | verbal-prefixes-basics | cando.a2.vocabulary | The day's routine verbs, many with prefixes (felkel, elindul, hazamegy)
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Hobbies, sports, the thermal baths and going out
describing-people | Describing people | vocabulary | A2 | adjective-agreement-rules | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | pronouns-with-case-endings | cando.a2.vocabulary | Feelings and moods, many with a dative or a case on a pronoun
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | stem-alternations | cando.a2.vocabulary | Lakes, rivers, the Great Plain, plants and animals
assimilation-in-speech | Sound changes in speech | pronunciation | A2 | consonant-length, palatal-consonants | cando.a2.phonology | Voicing assimilation, and the j that merges with t, d, l, n (and gy, ty, ny) before it (látja, adja, tolja), heard and said
length-contrasts-in-words | Length that changes meaning | pronunciation | A2 | vowel-length-and-quality, consonant-length | cando.a2.phonology | Minimal pairs for vowel and consonant length in frequent words and in endings
focus-stress | Stress on the focus | pronunciation | A2 | focus-before-verb, first-syllable-stress | cando.a2.phonology, cando.a2.speaking | The focused word carries the sentence stress and the verb after it loses its stress
everyday-connectors | Everyday connectors | phrasing | A2 | subordinators-basic | cando.a2.writing, cando.a2.speaking | és, meg, de, vagy, mert, ha, amikor, aztán and utána to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | conditional-polite, time-expressions-cases | cando.a2.interaction | Inviting, accepting, declining with a reason, suggesting a time and place, with menjünk and nincs kedved?
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, and the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, subordinators-basic | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement with azt írja, hogy
group-task-language | Group task language | phrasing | A2 | conditional-polite, imperative-basic | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting with menjünk and csináljuk, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | past-tense-full, everyday-connectors | cando.a2.speaking, cando.a2.listening | A short series of past events about the weekend, a trip or work, with simple time words
polite-requests | Polite requests | register | A2 | conditional-polite, te-vs-on-and-maga | cando.a2.interaction | Requests with the conditional, legyen szíves and lenne szíves, kérem and kérlek
informal-messages | Informal messages | register | A2 | spoken-hungarian-reductions, simple-online-posts, subordinators-basic | cando.a2.writing, cando.a2.online | Short chats in written colloquial Hungarian, with its short forms, emoji habits and abbreviations; the short forms (asszem, mer) produced here for the first time
tetszik-address | The tetszik form | register | A2 | te-vs-on-and-maga, infinitive-after-verbs | cando.a2.interaction, cando.a2.listening | tetszik plus an infinitive as the respectful way children and younger adults address older people (with lenni and similar infinitives); heard constantly, produced with older people
object-pronouns-engem-teged | Object pronouns | grammar | A2 | definite-conjugation, lak-lek-form, accusative-t | cando.a2.grammar, cando.a2.speaking | engem, téged, őt, minket, titeket, őket; a first- or second-person object takes the indefinite conjugation and a third-person one the definite; őt and őket are usually left out because the definite ending already shows them
reflexive-suffix-verbs | Reflexive and middle verbs by suffix | grammar | A2 | present-indefinite-conjugation | cando.a2.grammar, cando.a2.speaking | Everyday verbs that are reflexive or middle by their suffix, not by a pronoun (mosakodik, öltözik, fésülködik, borotválkozik), mostly -ik verbs; where Spanish, French and Portuguese use a reflexive pronoun
manner-adverbs-an-en | Adverbs of manner | grammar | A2 | vowel-harmony-suffix-choice, common-adjectives | cando.a2.grammar | Adverbs of manner from adjectives with -n, -an/-en and -ul/-ül (szépen, gyorsan, rosszul), and the irregular jól
possessive-pronouns-enyem | Possessive pronouns | grammar | A2 | possessive-suffixes-singular | cando.a2.grammar | enyém, tiéd, övé, miénk, tiétek, övék for mine, yours and so on, their plurals (enyéim, tieid, tieitek), and kié? for whose?
personal-postpositions | Postpositions with person endings | grammar | A2 | postpositions-basic, possessive-suffixes-singular | cando.a2.grammar | Postpositions take person endings in place of a pronoun (mellettem, előtted, alatta, közöttünk), as the cases do in pronouns-with-case-endings
demonstrative-case-agreement | ez and az with case endings | grammar | A2 | demonstratives-ez-az, inner-local-cases | cando.a2.grammar | ez and az take the same case and plural as their noun, with the article kept and the final consonant assimilated (ebben a házban, abból, ezzel, azokat)
ordinals-and-multiplicatives | Ordinals, times and fractions | grammar | A2 | numbers-time, vowel-harmony-suffix-choice | cando.a2.grammar, cando.a2.vocabulary | Ordinals with -dik and the irregular első and második, -szor/-szer/-ször for how many times, and fractions with -ad/-ed (harmad, negyed)
verb-case-government | Verbs and the cases they take | grammar | A2 | inner-local-cases, surface-local-cases, proximity-local-cases, dative-nak-nek, instrumental-val-vel | cando.a2.grammar | Verbs, adjectives and postpositions that govern a fixed case, learnt as verb plus case (vár -ra/-re, gondol -ra/-re, fél -tól/-től, beszél -ról/-ről, segít -nak/-nek, találkozik -val/-vel, emlékszik -ra/-re), and the postpositions that need a case (-hoz képest, -val szemben, -on kívül)
mixed-and-neutral-vowel-words | Harmony in neutral and mixed words | grammar | A2 | vowel-harmony-suffix-choice, stem-alternations | cando.a2.grammar, cando.a2.writing | Words with only i, í or é that nevertheless take back endings (híd, ír, cél), and mixed-vowel words and loans whose set of endings is learnt with the word
confusable-verb-pairs | Verb pairs learners confuse | vocabulary | A2 | common-verbs | cando.a2.vocabulary | tud and ismer for know, hoz and visz for bring and take, jön and megy for come and go, jár and megy for going regularly and going once, kér and kérdez for ask, tanul and tanít for learn and teach
diminutives-and-short-forms | Diminutives and short forms | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.listening | Diminutives in -ka/-ke and -cska/-cske, and the short -i forms of names and everyday words (Peti, Zsuzsi, csoki, fagyi), frequent in casual speech and with children
```

### B1 (42 concepts)

```concepts
conditional-full | The conditional | grammar | B1 | conditional-polite, past-tense-full | cando.b1.grammar | -na/-ne and -ná/-né in both conjugations, and the past conditional with volna
if-clauses-real-unreal | Real and unreal conditions | grammar | B1 | conditional-full, subordinators-basic | cando.b1.grammar, cando.b1.speaking | ha with the present or past for real conditions, and the conditional in both clauses for unreal ones
subjunctive-in-clauses | hogy with the subjunctive | grammar | B1 | imperative-basic, subordinators-basic | cando.b1.grammar | The imperative forms after wanting, asking, telling and purpose (azt ... hogy + subjunctive: gyere)
relative-clauses | Relative clauses | grammar | B1 | subordinators-basic, pronouns-with-case-endings | cando.b1.grammar, cando.b1.writing | aki, ami, amely, ahol, amikor and the case they carry; the spoken ami where writing prefers amely
pointer-words-azt-hogy | Pointer words before hogy | grammar | B1 | relative-clauses | cando.b1.grammar | azt, arról, annak, abban in the main clause pointing to the hogy- or relative clause that follows
indirect-questions-e | Indirect questions with -e | grammar | B1 | yes-no-questions, subordinators-basic | cando.b1.grammar, cando.b1.mediation | -e on the verb for indirect yes/no questions (-e on the verb: jön-e), and question words for open ones
ik-verbs | -ik verbs in speech and writing | grammar | B1 | present-indefinite-conjugation | cando.b1.grammar | -ik verbs in all persons; the first person -m expected for a closed set of traditional -ik verbs (eszem, iszom, alszom, lakom), -k normal for most others and for -zik verbs made from nouns; the -k form of the traditional verbs, frequent in speech, understood and kept out of formal writing
adverbial-participle-va-ve | The -va/-ve form | grammar | B1 | past-tense-full | cando.b1.grammar | -va/-ve for how something is done and for states (nyitva, zárva, ülve), and van with it for a resulting state
adjectival-participles | Participles as adjectives | grammar | B1 | past-tense-full | cando.b1.grammar, cando.b1.reading | Present -ó/-ő and past -t/-tt participles before nouns (a futó ember, a tegnap vett könyv)
causative-tat-tet | Having something done | grammar | B1 | past-tense-full | cando.b1.grammar | -at/-et and -tat/-tet for having something done or making someone do it (megjavíttatom)
translative-essive-and-ert | -vá/-vé, -ként, -ért | grammar | B1 | stem-alternations, instrumental-val-vel | cando.b1.grammar | -vá/-vé for becoming, -ként for as, -ul/-ül in magyarul, and -ért for for, in exchange for and in order to get
aspect-through-prefixes | Completion and progress | grammar | B1 | prefix-separation | cando.b1.grammar | meg- and other prefixes for a completed action, and the prefix after the verb for an action in progress
passive-alternatives | Saying it without a passive | grammar | B1 | adverbial-participle-va-ve | cando.b1.grammar, cando.b1.reading | The third-person plural for they say, -ódik/-ődik and -ul/-ül verbs (megoldódik), and van with -va/-ve (be van zárva), where other languages use a passive
reflexive-and-reciprocal | Reflexive and reciprocal | grammar | B1 | pronouns-with-case-endings | cando.b1.grammar | magam, magad, maga and their cases, and egymás for each other
indefinite-pronouns | Indefinite pronouns | grammar | B1 | is-sem-and-double-negation | cando.b1.grammar | valaki, valami, valahol, bárki, akármi, mindenki, minden, senki and semmi
connector-adverbs | Connecting adverbs | grammar | B1 | subordinators-basic | cando.b1.grammar, cando.b1.writing | ezért, tehát, viszont, pedig, ugyanis, különben
topic-focus-word-order | Topic, focus and verb | grammar | B1 | focus-before-verb, prefix-separation | cando.b1.grammar, cando.b1.speaking | The full order: topic first, then quantifiers, then focus, then the verb and the rest; contrastive topics
e-and-ek-forms | -é and -ék | grammar | B1 | possessive-construction | cando.b1.grammar | -é for the one belonging to (Annáé), and -ék for someone and their family or group (Péterék), frequent in speech
work-and-study-vocab | Work and study | vocabulary | B1 | everyday-connectors | cando.b1.vocabulary | Workplaces, schooling, applications and meetings
technology-internet-vocab | Technology and the internet | vocabulary | B1 | online-transactions | cando.b1.vocabulary, cando.b1.online | Devices, apps and online life, with the many English loans and their Hungarian spellings
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, the panel blocks and older city flats, bills and repairs
everyday-admin-vocab | Everyday admin | vocabulary | B1 | polite-requests | cando.b1.vocabulary, cando.b1.reading | Offices, forms, the address card and the tax number as word fields
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that mislead, keyed by native language (contrast notes)
everyday-slang-and-loans | Everyday slang and loans | vocabulary | B1 | informal-messages | cando.b1.vocabulary, cando.b1.listening | tök as an intensifier, király, durva, cuki, szuper, lájkol, posztol: the colloquial words in every vlog
connected-speech-reductions | Fast-speech reductions | pronunciation | B1 | spoken-hungarian-reductions, assimilation-in-speech | cando.b1.listening, cando.b1.phonology | The reductions of fast speech, never required; recognition only
intonation-patterns | Intonation patterns | pronunciation | B1 | question-intonation, focus-stress | cando.b1.phonology | Falling statements, the question rise-fall, lists, and the melody of surprise and politeness
loanword-pronunciation | Loanwords | pronunciation | B1 | digraph-consonants | cando.b1.phonology | How English and German loans are said and spelt in Hungarian (menedzser, lájk), and foreign names
discourse-particles | Discourse particles | phrasing | B1 | everyday-connectors | cando.b1.listening, cando.b1.interaction | hát, na, ugye, szóval, mondjuk, amúgy, persze, csak, már and még as they shape everyday talk
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles | cando.b1.interaction | ö, hát, szóval, izé and tudod to hold the floor while thinking
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | Frequent idioms of everyday speech
sequencing-a-story | Sequencing a story | phrasing | B1 | telling-what-you-did, connector-adverbs | cando.b1.speaking | Telling a story or a film plot in order with először, aztán, végül
expressing-opinion | Expressing an opinion | phrasing | B1 | subordinators-basic | cando.b1.speaking, cando.b1.online | szerintem, úgy gondolom, hogy, nekem az a véleményem and asking for others' views
cause-and-consequence | Cause and consequence | phrasing | B1 | connector-adverbs | cando.b1.speaking, cando.b1.writing | Giving reasons and results with mert, ezért, tehát and ugyanis
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely in a shop, office or flat
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | conditional-full, future-and-fog | cando.b1.speaking | Talking about plans and hopes with fog, szeretnék and the conditional
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying on social media and forums
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the main information of a clear text
checking-understanding | Checking understanding | phrasing | B1 | indirect-questions-e | cando.b1.interaction, cando.b1.mediation | Repeating back, asking jól értem, hogy and confirming details
informal-go-between | Informal go-between | phrasing | B1 | checking-understanding | cando.b1.mediation | Relaying the main sense of what is said between people informally
formal-register | Formal register | register | B1 | te-vs-on-and-maga, polite-requests | cando.b1.writing, cando.b1.interaction | Formal letters and emails, ön forms, Tisztelt and Üdvözlettel
spoken-vs-written-hungarian | Spoken and written Hungarian | register | B1 | ik-verbs, spoken-hungarian-reductions | cando.b1.listening, cando.b1.writing | What changes between speech and writing: short forms, the -k first person of -ik verbs, -ba for -ban recognised as socially marked speech; which forms writing avoids and why, without mocking speakers
indirect-politeness | Indirect politeness | register | B1 | conditional-full, polite-requests | cando.b1.interaction | Softening with the conditional, talán, esetleg and lehet, hogy
```

### B2 (33 concepts)

```concepts
future-and-able-participles | -andó/-endő and -ható/-hető | grammar | B2 | adjectival-participles | cando.b2.grammar, cando.b2.reading | The future participle for what must be done (fizetendő) and -ható/-hető for -able (iható)
participial-phrases-written | Long participial phrases | grammar | B2 | adjectival-participles | cando.b2.reading, cando.b2.grammar | Long pre-noun participial phrases of news and official writing, and how to unpack them
nominal-style | Nominal style | grammar | B2 | compound-nouns-and-derivation | cando.b2.reading, cando.b2.writing | Nominalisations with -ás/-és and the dense noun phrases of formal writing
verb-derivation | Verb derivation | grammar | B2 | compound-nouns-and-derivation | cando.b2.vocabulary, cando.b2.grammar | Frequentative -gat/-get, -kodik/-kedik, -ít, -ul/-ül, -z: how one root yields many verbs
noun-adjective-derivation | Noun and adjective derivation | grammar | B2 | compound-nouns-and-derivation | cando.b2.vocabulary, cando.b2.grammar | -ság/-ség, -ó/-ő, -s, -i, -talan/-telen, -beli and other productive suffixes
prefix-figurative-meanings | Figurative prefix meanings | grammar | B2 | aspect-through-prefixes | cando.b2.grammar, cando.b2.vocabulary | Prefixed verbs whose meaning is not the sum of the parts (meggondol, elront, kibír, beválik)
reported-speech-tense | Reported speech | grammar | B2 | pointer-words-azt-hogy | cando.b2.mediation, cando.b2.grammar | The original tense kept in reported speech, and reporting verbs with azt mondta, hogy and állítólag
past-conditional-uses | The past conditional in use | grammar | B2 | conditional-full | cando.b2.grammar | The past conditional for regret, criticism and missed chances, and lett volna
concessive-clauses | Concession | grammar | B2 | if-clauses-real-unreal | cando.b2.grammar, cando.b2.writing | bár, habár, noha, ha ... is and akármennyire
infinitive-correlatives | ahhoz, hogy; anélkül, hogy | grammar | B2 | pointer-words-azt-hogy | cando.b2.grammar | ahhoz, hogy, anélkül, hogy, ahelyett, hogy and similar pointer-word constructions
rare-cases-recognition | Less frequent cases | grammar | B2 | translative-essive-and-ert | cando.b2.reading | -stul/-stül, -nként, -képp(en) and the essive -ul/-ül outside fixed words; recognition only
marked-word-order | Marked word order | grammar | B2 | topic-focus-word-order | cando.b2.grammar, cando.b2.speaking | Verb-first orders, contrastive topics and the word orders of emphasis and narration
news-and-media-vocab | News and media | vocabulary | B2 | everyday-admin-vocab | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news, broadcasting and the press
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, parliament, elections, local government and public debate
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, markets, prices and the economy
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Science, climate and the environment
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Literature, film, music, theatre and folk arts
word-building | Word building | vocabulary | B2 | noun-adjective-derivation, verb-derivation | cando.b2.vocabulary | Growing vocabulary from roots and suffixes, and guessing unknown words
regional-pronunciation-recognition | Regional standard speech | pronunciation | B2 | intonation-patterns | cando.b2.listening, cando.b2.phonology | Regionally coloured standard speech heard in national media, such as the ö for e of parts of the east and south, never marked wrong; recognition only
reading-aloud-fluency | Reading aloud | pronunciation | B2 | first-syllable-stress, length-contrasts-in-words | cando.b2.phonology, cando.b2.speaking | Fluent rhythm and length in long words and compounds when reading aloud
argument-connectors | Argument connectors | phrasing | B2 | connector-adverbs | cando.b2.writing, cando.b2.speaking | egyrészt, másrészt, ráadásul, ennek ellenére, ebből következik
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-clauses | cando.b2.writing, cando.b2.interaction | Conceding a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, developing others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | indirect-politeness | cando.b2.speaking, cando.b2.interaction | talán, valószínűleg, bizonyos mértékig and the conditional to soften claims
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online, linking contributions and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction | Disagreeing politely and defending a view
reformulating | Reformulating | phrasing | B2 | spoken-fillers | cando.b2.interaction, cando.b2.speaking | vagyis, azaz, más szóval, úgy értem
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-tense | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Laying out an argument with its advantages and disadvantages
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | nominal-style | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs (döntést hoz, kérdést tesz fel, részt vesz)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Reports, applications and professional emails
everyday-colloquial-hungarian | Everyday colloquial Hungarian | register | B2 | spoken-vs-written-hungarian, everyday-slang-and-loans | cando.b2.listening, cando.b2.interaction | Fast colloquial speech of vlogs, podcasts and talk shows, followed and answered in kind
media-register | Media register | register | B2 | news-and-media-vocab | cando.b2.reading, cando.b2.listening | The styles of public service news, commercial TV, online portals and tabloids, and how each signals its stance
```

### C1 (25 concepts)

```concepts
colloquial-grammar-recognition | Colloquial grammar | grammar | C1 | spoken-vs-written-hungarian, subjunctive-in-clauses | cando.c1.listening, cando.c1.grammar | The colloquial constructions heard in fast speech (-ba for -ban, the -k first person, the indicative-subjunctive merger, aszongya), recognised and their social meaning understood, never mocked; recognition only
complex-sentence-architecture | Complex sentences | grammar | C1 | infinitive-correlatives, participial-phrases-written | cando.c1.writing, cando.c1.grammar | Long sentences with several pointer words, participial phrases and embedded clauses, written and read
aspectual-nuance | Aspect and prefix nuance | grammar | C1 | prefix-figurative-meanings | cando.c1.grammar | Fine distinctions of aspect, prefix choice and the progressive order
nominal-and-legal-style | Legal and official style | grammar | C1 | nominal-style, future-and-able-participles | cando.c1.reading | The grammar of laws, decisions and official letters
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic and abstract vocabulary, including the words of the 19th-century language reform
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs, sayings and shared cultural references
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms
colloquial-lexicon | Colloquial lexicon | vocabulary | C1 | everyday-colloquial-hungarian | cando.c1.vocabulary, cando.c1.listening | Slang, youth language and the older Budapest slang
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-patterns | cando.c1.phonology | Intonation for irony, surprise, emphasis and attitude
dialect-pronunciation | Dialect pronunciation | pronunciation | C1 | regional-pronunciation-recognition | cando.c1.listening, cando.c1.phonology | Recognising the main regional pronunciations, including the Palóc a and the Hungarian of Transylvania; recognition only
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and debating complex subjects
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining cultural references and managing ambiguity
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, colloquial-lexicon | cando.c1.interaction | Using idiom naturally and spontaneously
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement, frequent in Hungarian humour
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and weighing viewpoints
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote with timing and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, compound-nouns-and-derivation | cando.c1.listening, cando.c1.reading | Puns, compound and suffix wordplay, and the styles of Hungarian comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, marked-word-order | cando.c1.writing | Linking a long text with pointer words, connectors and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-hungarian | cando.c1.speaking, cando.c1.interaction | Moving between ön and te, formal and colloquial Hungarian as the situation changes
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone and register to platform and audience online
strong-language-awareness | Strong language | register | C1 | colloquial-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising swearing and insults, frequent in casual speech, and how strong each is; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | participial-phrases-written, media-register | cando.c1.reading | The conventions of literary prose and of quality journalism
dialect-awareness | Dialect and regional awareness | register | C1 | dialect-pronunciation | cando.c1.listening, cando.c1.mediation | The main dialect areas and the Hungarian spoken in Romania, Slovakia, Serbia, Ukraine and elsewhere, recognised as full varieties of Hungarian; recognition only
official-hungarian | Official Hungarian | register | C1 | everyday-admin-vocab, nominal-and-legal-style | cando.c1.reading, cando.c1.mediation | Reading letters and decisions from authorities and explaining them in plain Hungarian
```

### C2 (17 concepts)

```concepts
literary-and-archaic-forms | Literary and archaic forms | grammar | C2 | rare-cases-recognition, nominal-and-legal-style | cando.c2.reading | The old passive in -tatik/-tetik, the -ván/-vén participle, archaic verb forms and the language of older literature and hymns; recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | marked-word-order, complex-sentence-architecture | cando.c2.writing, cando.c2.grammar | Marked orders for rhythm and emphasis across long sentences
orthography-and-norm-points | Spelling norms | grammar | C2 | compound-nouns-and-derivation, spoken-vs-written-hungarian | cando.c2.writing | Compound spelling, j and ly, hyphens with names and endings, and other AkH points natives also look up
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including historically loaded words
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of length, stress and melody for fine distinctions of meaning
regional-accents | Regional accents | pronunciation | C2 | dialect-pronunciation | cando.c2.listening, cando.c2.phonology | Following regional speech at natural speed; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, discourse-particles | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with particles, modifiers and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | dialect-awareness, colloquial-grammar-recognition | cando.c2.listening, cando.c2.mediation | What regional, social and generational variation signals, and the long public debate about stigmatised forms
institutional-and-diplomatic-register | Institutional register | register | C2 | official-hungarian, professional-writing-register | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references, names-and-titles | cando.c2.mediation | Mediating between Hungarian and other norms of address, titles, directness and hospitality
```

