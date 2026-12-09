<!-- Source commit: 97cc66e5078f993703666a814d21542f3de19720; path: docs/curriculum/nb.md -->
# Norwegian Bokmål (nb): the A1–C2 concept map

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure in `can-do.md` §3 and is the Norwegian bundle that
`launch-languages.md` §3.1 calls for. Norwegian is a full launch language with no beta label
(owner, 8 December 2026, `redesign-pass3-notes.md`). The readiness brief is
`docs/languages/nb.md`. **Code note:** this map uses `nb` (Bokmål); the backend's
`speak.routing.agentLanguages` lists Norwegian as `no`, and Deepgram and ElevenLabs use `no`
[V-doc: `docs/languages/nb.md`, "Language codes", S1–S7]. The bundle loader needs an alias `no` → `nb` (brief, build checklist).

**Changes, 2026-12-09** (stage 1, map completeness; STANDARD §3):
- Added the `## Completeness checklist` section with its coverage block.
- Added 9 concepts for universal domains or well-known learner difficulties that had none:
  `interrogative-hvilken-and-hva-slags` (A1), `progressive-and-habitual`,
  `posture-verbs-for-location`, `bare-nouns-without-article`, `adverbs-from-adjectives`,
  `quantity-words`, `necessity-and-trenger-ikke` (A2), `confusable-verbs` (B1),
  `future-perfect` (B2). All are [I] from general knowledge of Norwegian grammar (NRG not
  read today).
- Re-levelled `relative-clauses-som` from B1 to A2 (id unchanged), so the first relative clauses
  sit within their domain's latest level.
- Totals: 211 → 220 concepts, 188 → 197 counted for level-up.

**Changes, 2026-12-09** (stage 2, resolution of the two AI reviews; log in
`docs/curriculum/reviews/nb.md`):
- Added 4 concepts: `ordinals-and-dates` (A1), `bli-become` (A2),
  `prepositional-verbs-and-adjectives` (B1), `aspectual-periphrases` (B2). All [I].
- Re-levelled `da-vs-naar` from B1 to A2 (id unchanged) and made it a prerequisite of
  `telling-what-you-did`, so the *da*/*når* contrast is taught before A2 past narration.
- The nine recognition-only concepts outside pronunciation now end their descriptions with
  "recognition only" (STANDARD §2.1); they count for level-up only after the FE-21 exemption (§6).
- Corrected: the silent t (pronoun *det* and suffix *-et*, not the article *et*); the present
  tense rule (irregular presents); question and dialect intonation (no "East ends low" claim);
  §3 now follows `docs/curriculum/frequency/nb.md` (NoTa-Oslo and NoWaC are NonCommercial, so
  internal cross-checks only); the NRK airtime figure is re-tagged [I].
- Totals: 220 → 224 concepts, 197 → 201 counted for level-up (9 of them recognition only).

**Variety and orthography.**
- **Written standard taught (produced and graded):** Bokmål in the official 2005 norm and its
  later adjustments, as recorded in *Norsk Ordbank* and *Bokmålsordboka* (Språkrådet and the
  University of Bergen) [V for the open data and the Ordbank licence, ordbokene.no, 8 December
  2026]. **Every official optional form is accepted** in grading: feminine or masculine forms of
  feminine nouns, -a or -et in the past tense, and the radical and conservative spelling pairs
  (`bokmaal-optional-forms`). Content uses one consistent, moderate choice: feminine forms for
  the everyday nouns where Eastern speech uses them, -et in the past tense *(judgement)*.
- **Spoken reference:** Eastern Norwegian (*østnorsk*) as spoken in and around Oslo, which is the
  closest speech to written Bokmål [I]. Norway has **no official spoken standard**; everyone
  speaks a dialect or regional variety, and dialects are used on national TV, in parliament and
  at work [I]. So listening to other dialects starts at B1 (`dialect-recognition`), much earlier
  than in German, and every dialect is accepted in a learner's speech.
- **Nynorsk** is the other official written standard, the main written form of about 11% of
  primary and lower-secondary pupils (11.1% in SSB's 2025 figure) [V, ssb.no, 8 December 2026;
  re-checked by review A on 9 December 2026]. NRK's Nynorsk share of TV airtime (about 18% in
  2025) is [I]: the SSB page does not give it, and NRK's own language-use report was not read. It
  is taught for **recognition only**: reading from B1
  (`nynorsk-recognition`), fluent reading at C1 (`nynorsk-reading-fluency`). Never required in
  production.
- **Recognition only:** the formal *De*; the older units-first numbers (`old-counting-order`);
  the thick l (`thick-l-recognition`); the Oslo multiethnolect (C1); riksmål and pre-reform
  spellings (C2); Danish and Swedish as neighbour languages (C1).

**Frequency-first and real usage** *(judgement)*:
1. vocabulary order comes from spoken sources first (§3);
2. the everyday spoken patterns come first where they differ from textbook order: the possessive
   after a definite noun (`possessives-after-noun`, A1) before the possessive in front; possession
   with *til* (`possession-with-til`, A2) alongside the *-s* genitive; *den her* demonstratives
   before *denne* (`demonstratives-spoken`);
3. forms natives rarely produce are recognition-only (see above);
4. no learner is marked wrong for any official Bokmål form or any standard spoken form.

**Native languages served:** English (en), Spanish (es), Simplified Chinese (zh-Hans), Hindi
(hi), Brazilian Portuguese (pt-BR), French (fr). Contrast notes are in §5.

**Reference descriptions** (full entries in §7):
- **HK-dir:** the national curriculum for Norwegian for adult immigrants and the *Norskprøven*.
  The HK-dir page lists the six CEFR levels A1–C2 and says that Norway has tests for A1–C1 but
  not for C2 [V HK-dir, https://prove.hkdir.no/en/language-levels, read 2026-12-09]. The earlier
  statement that the test is split into three tiers (A1–A2, A2–B1, B1–B2) with C1 separate is
  not on that page and is downgraded to [I] (2026-12-09). The curriculum's level-by-level content
  was not read; placements attributed to it are [I].
- **NRG:** Faarlund, Lie & Vannebo, *Norsk referansegrammatikk* (1997), for word order, the
  field model and the verb system [I].
- **Kristoffersen:** *The Phonology of Norwegian* (2000), for tonal accents, retroflexes and
  vowels [I].
- **Norsk Ordbank / Bokmålsordboka:** the official inflection lexicon (CC BY 4.0) and dictionary
  [V licence for the Ordbank].
- **Språkrådet:** the Language Council's norm decisions and plain-language (*klarspråk*) guidance [I].
- **CEFR:** a communicative target from the can-do layer.

**Evidence tags.** [V] means checked on 8 December 2026 with the source named. [I] means my
knowledge, unchecked. *(judgement)* marks a placement or policy of mine. Example forms are kept
to labels and function words (`can-do.md` §3); every one is [I] unless marked.

**How the map was built.** Backwards from each can-do in `can-do.md` §1: what Norwegian needs
(three genders with an optional feminine, the suffixed article and double definiteness, V2 and
the placement of *ikke*, particle verbs, the two passives, tonal accents and retroflexes, and a
landscape of dialects with two written standards), then the order from the adult curriculum and
the grammars, then the contrast notes. The map has 224 concepts: grammar 83, vocabulary 44, pronunciation 23, phrasing 50, register 24; 201 count for level-up, 9 of them recognition only (FE-21). All 103 shared ids of
`can-do.md` §2 are used; the rest are Norwegian-specific. Many Norwegian ids mirror the Danish
map's (`da.md`), because the grammars are close; the differences are listed in §2's placement
notes.

---

## 1. Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 21 | 28 | 15 | 13 | 4 | 2 | 83 |
| Vocabulary | 17 | 8 | 7 | 6 | 4 | 2 | 44 |
| Pronunciation | 11 | 3 | 3 | 2 | 2 | 2 | 23 |
| Phrasing | 5 | 6 | 12 | 10 | 10 | 7 | 50 |
| Register | 3 | 3 | 4 | 3 | 8 | 3 | 24 |
| **All concepts** | 57 | 48 | 41 | 34 | 28 | 16 | 224 |
| **Counted for level-up** (pronunciation excluded, D8) | 46 | 45 | 38 | 32 | 26 | 14 | 201 |
| of which recognition only (count only after the FE-21 exemption, STANDARD §2.1) | 1 | 0 | 3 | 0 | 4 | 1 | 9 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges in Eastern-style Norwegian; hears the two word melodies | Talks about the past and plans; handles routine tasks | Independent on familiar topics; recognises the main dialects and reads Nynorsk | Follows TV news and debate in several dialects; writes Bokmål consistently | Follows any regional speech with little effort; reads Nynorsk fluently; switches register | Controls style and variation; mediates between communities |
| **Norskprøven reference** | A1–A2 test [I] | A1–A2 and A2–B1 tests [I] | A2–B1 and B1–B2 tests [I] | B1–B2 test [I] | C1 test [V HK-dir, prove.hkdir.no, read 2026-12-09] | no test [V HK-dir, prove.hkdir.no, read 2026-12-09] |
| **Okiri receptive target, cumulative lemmas** (as French D5; §3) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Eastern Norwegian, very slow, strong visuals, subtitles in both languages | Slow, clear learner series, children's TV and children's news | Clear speech in Eastern and, tagged, other dialects; youth series; Nynorsk text with support | Normal-speed news and talk shows in any major dialect; most films and series | Fast colloquial speech, strong dialects, comedy | Anything, including strongly local dialects |

**Why the shape differs from Danish and German.** Grammar is close to Danish (no person
endings, no case, V2, particle verbs) but adds a third gender and double definiteness. Listening
is easier than Danish (less reduction) [I] but dialect variety is far greater in real media, so
the register band carries dialect recognition from B1 and Nynorsk reading. Pronunciation is
heavy at A1 (eleven concepts) because tonal accents, retroflexes and the sh and kj sounds affect
recognition from the first word; tonal accents are never graded.

**Feed media** *(judgement)*: Eastern Norwegian clips only at A1–A2, with subtitles; other
dialects from B1, tagged by dialect area so the recommender can hold them back and so they count
as listening evidence for `dialect-recognition`; Nynorsk text (NRK articles, captions) from B1,
tagged by written standard. NRK's own subtitles are usually in Bokmål even when the speaker uses
a dialect [I], which suits learners.

---

## 2. Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Norwegian life (a kiosk, a ferry, a cabin trip, a letter from the welfare office); the
can-dos themselves are unchanged.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (57)**
- Grammar (21): `noun-gender-three`, `definite-suffix`, `plural-patterns`, `personal-pronouns`, `present-tense-one-form`, `infinitive-with-aa`, `vaere-and-ha`, `verb-second`, `questions-hv-and-verb-first`, `negation-ikke`, `ja-nei-jo`, `modal-verbs`, `det-er-existential`, `adjective-agreement-indefinite`, `possessives-after-noun`, `past-frequent-verbs`, `imperative`, `basic-prepositions`, `coordinating-conjunctions`, `compound-nouns`, `interrogative-hvilken-and-hva-slags`.
- Vocabulary (17): `everyday-vocab`, `numbers-time`, `ordinals-and-dates`, `old-counting-order`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (11): `vowel-inventory`, `vowel-length-and-double-consonants`, `tonal-accents`, `retroflex-clusters`, `sj-and-kj-sounds`, `sound-spelling-patterns`, `high-frequency-spoken-forms`, `r-sound`, `word-stress-first-syllable`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `du-as-default`, `takk-routines`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `noun-gender-three` | grammar | Masculine (en), feminine (ei) and neuter (et); Bokmål lets feminine nouns take masculine forms, and both are correct; Eastern speech keeps the feminine for many everyday nouns | — | NRG [I]; Bokmålsordboka [I] |
| `definite-suffix` | grammar | "The" is an ending on the noun: -en, -a (or -en for feminine nouns), -et, plural -ene | `noun-gender-three` | NRG [I]; Norsk Ordbank [V licence] |
| `plural-patterns` | grammar | Plural -er or -r, no ending for many one-syllable neuter nouns (with -ene in the definite), and the few frequent irregular plurals | `noun-gender-three` | NRG [I]; Norsk Ordbank [I] |
| `personal-pronouns` | grammar | jeg, du, han, hun, den, det, vi, dere, de and their object forms; den and det for things by gender; dem for de in parts of Eastern speech recognised | — | NRG [I]; spoken-usage note [I] |
| `present-tense-one-form` | grammar | The present usually adds -r to the infinitive (a few frequent verbs are irregular: er, gjør, vet, and the modals kan, vil, skal, må, bør) and is the same for every person; one present for simple and ongoing meanings | `personal-pronouns` | NRG [I] |
| `infinitive-with-aa` | grammar | Infinitives end in -e (none after a stressed vowel) and take å except after modal verbs; å and og sound alike in speech, a spelling trap natives share | `present-tense-one-form` | NRG [I] |
| `vaere-and-ha` | grammar | er and har in the present, var and hadde in the past; identity, origin, job and age with være, possession with ha | `personal-pronouns` | NRG [I] |
| `verb-second` | grammar | The finite verb is the second element of a main clause; a fronted time, place or object puts the subject after the verb | `present-tense-one-form` | NRG [I] |
| `questions-hv-and-verb-first` | grammar | Yes/no questions with the verb first; hva, hvem, hvor, når, hvordan, hvorfor, hvor mye and hvor mange with the verb second; the spoken how-word recognised | `verb-second` | NRG [I]; spoken-usage note [I] |
| `negation-ikke` | grammar | ikke after the finite verb in a main clause; ingen with nouns, which speech often replaces with ikke noen and ikke noe | `verb-second` | NRG [I] |
| `ja-nei-jo` | grammar | Answering yes/no questions, and jo to contradict a negative question or statement | `negation-ikke`, `questions-hv-and-verb-first` | NRG [I] |
| `modal-verbs` | grammar | kan, vil, skal and må with a bare infinitive; vil gjerne ha for ordering; skal for plans; har lyst til for wanting to | `infinitive-with-aa` | NRG [I]; HK-dir læreplan A1 [I] |
| `det-er-existential` | grammar | Saying what exists or is available with det er, det var and det finnes, det being a dummy subject | `vaere-and-ha` | NRG [I] |
| `adjective-agreement-indefinite` | grammar | Adjectives add -t with neuter nouns and -e in the plural, before an indefinite noun and after er; masculine and feminine share one form | `noun-gender-three`, `plural-patterns` | NRG [I] |
| `possessives-after-noun` | grammar | The everyday spoken order puts the possessive after a definite noun (the car mine); the possessive before the noun is for contrast and formal writing; agreement in gender and number | `definite-suffix` | NRG [I]; spoken-usage note [I]; frequency-first *(judgement)* |
| `past-frequent-verbs` | grammar | The past tense of a handful of very frequent verbs learnt as fixed forms (was, had, went, saw, came, did), enough for short posts about what you did | `vaere-and-ha` | frequency list (§3) [I]; placement *(judgement)* |
| `imperative` | grammar | The imperative is the stem (the infinitive without its -e), softened with bare and da in speech | `infinitive-with-aa` | NRG [I] |
| `basic-prepositions` | grammar | i, på, til, fra, med, om and hos in fixed chunks for times and places, where the choice between i and på must be learnt per noun | — | NRG [I]; chunk-first *(judgement)* |
| `coordinating-conjunctions` | grammar | Joining words and main clauses with og, men, eller and for, which leave word order unchanged | `verb-second` | NRG [I] |
| `compound-nouns` | grammar | Compounds are written as one word (writing them apart is a common error that changes meaning); the last part gives gender and plural; the linking -s- and -e- | `noun-gender-three` | Språkrådet guidance [I]; NRG [I] |
| `interrogative-hvilken-and-hva-slags` | grammar | hvilken, hvilket and hvilke agree in gender and number with the noun they ask about; speech often uses hva slags and hva for en, ei or et instead | `questions-hv-and-verb-first`, `noun-gender-three` | NRG [I]; spoken-usage note [I] |
| `everyday-vocab` | vocabulary | The most frequent words of everyday speech, ranked by the subtitle frequency list (§3), each noun learnt with its gender and plural | `noun-gender-three` | FrequencyWords `no` [V-doc: `docs/curriculum/frequency/nb.md`]; CEFR |
| `numbers-time` | vocabulary | Numbers in the official tens-first order, prices in kroner, the 24-hour clock, and halv for the half hour before (half three is 2:30), with kvart over and kvart på | — | NRG [I]; CEFR |
| `ordinals-and-dates` | vocabulary | Ordinals første to trettiførste, written with a full stop after the digit; dates said with den plus ordinal plus month and written day first; birth dates on forms | `numbers-time`, `days-months-seasons` | NRG [I]; Språkrådet [I] |
| `old-counting-order` | vocabulary | The units-before-tens order (one-and-twenty) that the 1951 reform replaced, still heard from older speakers and in some fixed uses; recognised, not produced; recognition only | `numbers-time` | NRG [I]; history [I] |
| `family-vocab` | vocabulary | Family members, partners (kjæreste), marital status and ages | `noun-gender-three` | CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shopping lists, including the packed lunch and brown cheese | `noun-gender-three` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects, with their genders | `noun-gender-three` | CEFR |
| `colors-vocab` | vocabulary | Basic colours with their -t and -e forms | `adjective-agreement-indefinite` | CEFR |
| `body-vocab` | vocabulary | Parts of the body, with their plurals | `noun-gender-three` | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes, wool layers and rain gear, sizes and colours when shopping | `noun-gender-three` | CEFR |
| `weather-vocab` | vocabulary | Weather words and the impersonal det with weather verbs; small talk about the weather | — | CEFR |
| `places-town-vocab` | vocabulary | Shops, services, stations and places in town as named on signs | `noun-gender-three` | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on and position words inside instructions | `imperative` | CEFR |
| `jobs-vocab` | vocabulary | Job titles (mostly one form for women and men) and no article after være with a job | `noun-gender-three` | NRG [I] |
| `days-months-seasons` | vocabulary | Days, months and seasons written with small letters, with på for days and i for months | `basic-prepositions` | Språkrådet [I] |
| `common-adjectives` | vocabulary | The most frequent adjectives, with their -t and -e forms | `adjective-agreement-indefinite` | frequency list (§3) [I] |
| `common-verbs` | vocabulary | The most frequent verbs in speech, with their past forms marked | `present-tense-one-form` | frequency list (§3) [I] |
| `vowel-inventory` | pronunciation | Nine vowel letters including y, æ, ø and å; u as a central rounded vowel and o often said like u; the diphthongs ei, au and øy | — | Kristoffersen [I] |
| `vowel-length-and-double-consonants` | pronunciation | Vowel length distinguishes words; a double consonant after a vowel marks it short, but a single consonant does not always mark it long (no final -mm in Bokmål; short function words) | `vowel-inventory` | Kristoffersen [I] |
| `tonal-accents` | pronunciation | Accent 1 and accent 2, two pitch melodies that separate a few word pairs and give Norwegian its sing-song sound; heard and imitated, never graded | `vowel-inventory` | Kristoffersen [I] |
| `retroflex-clusters` | pronunciation | In Eastern speech r merges with a following t, d, n, l or s into one retroflex sound; rs sounds like sh | `vowel-inventory` | Kristoffersen [I] |
| `sj-and-kj-sounds` | pronunciation | The sh-sound spelt sj, skj and sk before i and y, and the kj-sound spelt kj, tj and k before i and y; many younger speakers merge them, which is accepted | `sound-spelling-patterns` | Kristoffersen [I] |
| `sound-spelling-patterns` | pronunciation | Silent h before v and j, silent final d after vowels and in -ld and -nd, the silent t in the pronoun det and the definite suffix -et (the article et keeps its t), g before i and y, and -ig | `vowel-inventory` | Kristoffersen [I]; Språkrådet [I] |
| `high-frequency-spoken-forms` | pronunciation | The spoken forms of the most frequent words (I, me, you, it, what, not, something, and, to), taught from day one so real speech is recognisable | `sound-spelling-patterns` | Kristoffersen [I]; spoken corpus check (§3) *(judgement)* |
| `r-sound` | pronunciation | The tapped r of Eastern speech, with the uvular r of the West and South accepted | `vowel-inventory` | Kristoffersen [I] |
| `word-stress-first-syllable` | pronunciation | Stress on the first syllable of native words, unstressed prefixes be- and for-, final stress in many loans | — | Kristoffersen [I] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names including æ, ø and å, and the symbols needed to spell an email address | `sound-spelling-patterns` | CEFR |
| `question-intonation` | pronunciation | Questions are marked mainly by word order and tags, not by pitch; melodies differ by dialect, and Eastern phrases end with a phrase-accent rise and little final fall in statements too, so pitch alone is a weak cue | `questions-hv-and-verb-first`, `tonal-accents` | Kristoffersen [I] |
| `introducing-yourself` | phrasing | Name, origin, where you live, age, job and languages, and asking the same of others | `vaere-and-ha`, `questions-hv-and-verb-first`, `greetings-politeness` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like with liker and gjerne, and what you do not like | `modal-verbs` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices and paying in a shop, café or kiosk, with card and mobile payment as the norm | `numbers-time`, `modal-verbs`, `takk-routines` | CEFR; HK-dir læreplan A1 [I] |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Norwegian forms (name, address, national identity number, postcode) | `introducing-yourself`, `past-frequent-verbs` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `basic-prepositions` | CEFR (as French D9) |
| `greetings-politeness` | register | The everyday hi and its variants, greetings by time of day, how are you, thanks and simple apologies | — | CEFR; spoken-usage note [I] |
| `du-as-default` | register | du and first names with practically everyone, including teachers, doctors and managers; the formal De only recognised in old texts and a few ceremonial uses | `personal-pronouns` | NRG [I]; Språkrådet [I] |
| `takk-routines` | register | The thanks expected after a meal, for the last time you met and at the end of the day, and their standard answers; Norwegian has no everyday word for please, so kan du and takk do that work | `greetings-politeness` | cultural note [I] |

**Placement.**
- **Gender with an optional feminine.** `noun-gender-three` teaches *ei* and *-a* for the
  everyday feminine nouns of Eastern speech and accepts the masculine forms everywhere, since
  both are official Bokmål.
- **`possessives-after-noun` at A1** is a frequency-first choice: the possessive after the
  definite noun is the normal spoken order [I] (verify against NoTa-Oslo counts); the possessive
  before the noun is taught for contrast in the same concept.
- **Pronunciation is front-loaded** (eleven concepts) for listening; `tonal-accents` and
  `retroflex-clusters` are recognised and imitated, never graded. `sj-and-kj-sounds` accepts the
  merger common among younger speakers.
- **`old-counting-order`** is recognition only: the official tens-first order dates from 1951,
  but the older order is still heard [I].
- **`du-as-default`** replaces a T/V concept; **`takk-routines`** is a Norwegian register id.

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (48)**
- Grammar (28): `past-tense-weak`, `past-tense-strong`, `present-perfect`, `preterite-vs-perfect`, `future-expressions`, `double-definiteness`, `comparative-superlative`, `subordinate-clause-order`, `sentence-adverbial-placement`, `particle-verbs`, `reflexive-verbs`, `reflexive-possessive-sin`, `s-verbs`, `demonstratives-spoken`, `possession-with-til`, `man-and-indefinite-pronouns`, `adverbs-of-motion-and-place`, `time-expressions`, `modal-past-and-polite-forms`, `relative-clauses-som`, `progressive-and-habitual`, `posture-verbs-for-location`, `bare-nouns-without-article`, `adverbs-from-adjectives`, `quantity-words`, `necessity-and-trenger-ikke`, `bli-become`, `da-vs-naar`.
- Vocabulary (8): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`.
- Pronunciation (3): `tonal-accent-patterns`, `thick-l-recognition`, `unstressed-e-and-endings`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (3): `polite-requests`, `informal-messages`, `softening-with-da-and-bare`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `past-tense-weak` | grammar | The regular past patterns (-et or -a, -te, -de, -dde); Bokmål allows both -et and -a in the first group, and both are accepted | `past-frequent-verbs` | NRG [I]; Norsk Ordbank [I] |
| `past-tense-strong` | grammar | The frequent strong and irregular verbs with a vowel change, learnt in sets ranked by frequency | `past-tense-weak` | NRG [I]; frequency list (§3) [I] |
| `present-perfect` | grammar | har plus participle; er as an option with some verbs of movement and change of state, har always accepted | `past-tense-weak` | NRG [I] |
| `preterite-vs-perfect` | grammar | The past tense for finished time, the perfect for experience and present relevance, much as in English | `present-perfect`, `past-tense-strong` | NRG [I] |
| `future-expressions` | grammar | The present with a time word as the default future, skal for plans, vil for intentions, and kommer til å for predictions | `modal-verbs` | NRG [I] |
| `double-definiteness` | grammar | den, det or de before an adjective in -e, and the noun keeps its definite ending as well (double definiteness, unlike Danish); frequent exceptions: hele with the definite noun and no front article, neste and forrige with the bare noun, samme often without den, selve with the definite noun | `adjective-agreement-indefinite`, `definite-suffix` | NRG [I] |
| `comparative-superlative` | grammar | -ere and -est, mer and mest for long adjectives, the frequent irregulars, and enn for than | `common-adjectives` | NRG [I] |
| `subordinate-clause-order` | grammar | at, fordi, hvis, når and om introduce clauses with subject before verb and no inversion; a fronted clause makes the main clause invert | `verb-second`, `coordinating-conjunctions` | NRG [I] |
| `sentence-adverbial-placement` | grammar | ikke, alltid, aldri, også and nok come after the finite verb in main clauses and before it in subordinate clauses | `subordinate-clause-order`, `negation-ikke` | NRG [I] |
| `particle-verbs` | grammar | Verb plus stressed particle with a meaning of its own (getting up, finding out, coming in); the particle after a pronoun object | `verb-second` | NRG [I] |
| `reflexive-verbs` | grammar | seg and the other reflexive pronouns with verbs that are reflexive in Norwegian (sitting down, looking forward, hurrying) | `personal-pronouns` | NRG [I] |
| `reflexive-possessive-sin` | grammar | sin, si, sitt and sine for the subject's own thing in the third person, against hans and hennes for someone else's | `possessives-after-noun`, `reflexive-verbs` | NRG [I] |
| `s-verbs` | grammar | Frequent verbs that always end in -s (to think as opinion, to exist, to succeed) and the reciprocal meet and see each other; synes vs tror vs mener | `present-tense-one-form` | NRG [I]; frequency list (§3) [I] |
| `demonstratives-spoken` | grammar | den her, det her, de her and den der with a definite noun in speech; denne, dette and disse mainly in writing | `definite-suffix` | NRG [I]; spoken-usage note [I] |
| `possession-with-til` | grammar | -s on names without an apostrophe, and the everyday spoken pattern of the definite noun plus til plus the owner | `possessives-after-noun` | NRG [I]; spoken-usage note [I] |
| `man-and-indefinite-pronouns` | grammar | man as the general subject on signs and in instructions; noen, noe, ingen, alle and alt | `personal-pronouns` | NRG [I] |
| `adverbs-of-motion-and-place` | grammar | Pairs with one form for movement and one for location (home, out, in, up, down) | `basic-prepositions` | NRG [I] |
| `time-expressions` | grammar | for ... siden for ago, i for duration, om for a time ahead, på for time taken, and siden with the perfect | `basic-prepositions`, `present-perfect` | NRG [I] |
| `modal-past-and-polite-forms` | grammar | kunne, ville, skulle, måtte and burde; could you and I would like as polite requests | `modal-verbs` | NRG [I] |
| `relative-clauses-som` | grammar | som for subject and object, left out when it is the object; the preposition at the end; som after a subject question word in an indirect question | `subordinate-clause-order` | NRG [I] |
| `progressive-and-habitual` | grammar | There is no progressive verb form: the plain present, holder på med å, or a posture verb plus og (sitter og, står og, ligger og) with both verbs in the same tense mark an ongoing action; pleier å and pleide å mark habits | `present-tense-one-form`, `infinitive-with-aa` | NRG [I] |
| `posture-verbs-for-location` | grammar | Location is usually stated with står (upright), ligger (flat), sitter (fixed in place) or henger rather than er, for things as well as people, also after det in existential sentences | `det-er-existential`, `basic-prepositions` | NRG [I] |
| `bare-nouns-without-article` | grammar | No article with jobs, nationality and religion after være and bli, and with possessions and activities named as a type (having a car or a dog, taking the bus); English speakers tend to add en, others leave it out where it is needed | `noun-gender-three`, `definite-suffix` | NRG [I] |
| `adverbs-from-adjectives` | grammar | The neuter -t form of an adjective serves as the adverb of manner, adjectives in -ig stay unchanged; degree words veldig, ganske, litt, altfor and så, with spoken intensifiers recognised | `adjective-agreement-indefinite` | NRG [I] |
| `quantity-words` | grammar | mye and lite with mass nouns, mange and få with plurals, litt, flere and færre; measure phrases take no word for of (a cup coffee, a kilo apples) | `plural-patterns`, `man-and-indefinite-pronouns` | NRG [I] |
| `necessity-and-trenger-ikke` | grammar | må ikke means must not (a prohibition), so need not is trenger ikke (å); være nødt til and ha behov for for necessity; lov and ikke lov on signs and in rules | `modal-verbs` | NRG [I] |
| `bli-become` | grammar | bli (ble, blitt) as a full verb for a change of state and for a future state, against være for a present state; adjectives after bli agree as after være | `vaere-and-ha`, `past-tense-strong` | NRG [I]; Bokmålsordboka [I] |
| `da-vs-naar` | grammar | da for a single past event, når for repeated events and for the present and future | `subordinate-clause-order`, `preterite-vs-perfect` | NRG [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, offers, bottle deposits, mobile payment and receipts | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Trains, buses, trams, ferries and planes, tickets in apps, departures and delays, with announcements | `basic-prepositions` | CEFR |
| `health-vocab` | vocabulary | Illness, symptoms, the regular GP, the pharmacy and calling in sick | `body-vocab` | CEFR; HK-dir læreplan [I] |
| `daily-routine-vocab` | vocabulary | The day's routine with its reflexive and particle verbs | `reflexive-verbs`, `particle-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, clubs, skiing, hiking and the cabin, football and going out | `likes-and-dislikes` | CEFR |
| `describing-people` | vocabulary | Appearance and character, with adjective forms | `double-definiteness` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many with reflexive verbs | `reflexive-verbs` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Mountains, fjords, forests, coast, weather and animals, with their plurals | `plural-patterns` | CEFR |
| `tonal-accent-patterns` | pronunciation | The broad patterns of accent 1 and accent 2 in one- and two-syllable words and in compounds; imitation encouraged, not graded | `tonal-accents` | Kristoffersen [I] |
| `thick-l-recognition` | pronunciation | The retroflex flap heard for some l and rd sounds in Eastern and Central speech; recognised, not taught for production | `retroflex-clusters` | Kristoffersen [I] |
| `unstressed-e-and-endings` | pronunciation | Unstressed e as a weak vowel in endings such as -er, -en, -et and -ene, which carry number and definiteness | `vowel-inventory` | Kristoffersen [I] |
| `everyday-connectors` | phrasing | og, men, eller, for, fordi, så and da to join simple sentences, keeping track of which change word order | `subordinate-clause-order` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with a reason and agreeing a time and place, with the habit of planning ahead | `future-expressions`, `numbers-time` | CEFR; cultural note [I] |
| `online-transactions` | phrasing | Booking, ordering and registering online, electronic ID logins and confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement with at-clauses | `relaying-simple-information`, `subordinate-clause-order` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting, agreeing and dividing up a simple practical task, the way a voluntary work party is organised | `modal-past-and-polite-forms` | CEFR (as French D9); cultural note [I] |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with simple time words | `preterite-vs-perfect`, `everyday-connectors`, `da-vs-naar` | CEFR |
| `polite-requests` | register | Requests softened with past modals, gjerne and a question form instead of a bare imperative | `modal-past-and-polite-forms`, `softening-with-da-and-bare` | CEFR |
| `informal-messages` | register | Short chats and thank-you notes to friends: openings, closings, common abbreviations and emoji conventions | `simple-online-posts` | CEFR |
| `softening-with-da-and-bare` | register | Sentence-final da and the word bare, which make requests, questions and encouragement friendly; their tone depends on intonation | `imperative` | NRG [I]; placement *(judgement)* |

**Placement.** As in Danish, A2 is the past-tense and word-order band. Two Norwegian
differences: `double-definiteness` (the article in front and the ending on the noun) and
`possession-with-til`, the everyday spoken possessive. `past-tense-weak` accepts both official
endings of the first weak class. `softening-with-da-and-bare` is A2 because sentence-final *da*
is everywhere in speech and changes the tone of a request or question [I].
`relative-clauses-som` moved here from B1 on 9 December 2026: subject and object *som* are
needed for A2 descriptions of people and things, and the universal domain for first relative
clauses ends at A2 (STANDARD §3.3) *(judgement)*. The other A2 additions of that date
(`progressive-and-habitual`, `posture-verbs-for-location`, `bare-nouns-without-article`,
`adverbs-from-adjectives`, `quantity-words`, `necessity-and-trenger-ikke`) close completeness
gaps found by the checklist; A2 grammar is heavy (28) but most of these are short points met in
routine A2 texts. The review resolution of the same day added `bli-become` (bli as "become" and
the future of være, a well-known difficulty) and moved `da-vs-naar` here from B1, because A2
past narration (`telling-what-you-did`, `everyday-connectors`) already uses *da* and the typical
error (*når* for one past event) appears there *(judgement)*.

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (41)**
- Grammar (15): `s-passive`, `bli-passive`, `pluperfect`, `indirect-questions-and-speech`, `hypothetical-conditionals`, `temporal-conjunctions`, `causal-concessive-result`, `connector-adverbs-and-inversion`, `infinitive-clauses-and-purpose`, `object-shift`, `cleft-sentences`, `dummy-det`, `adjective-irregularities`, `la-and-faa-constructions`, `prepositional-verbs-and-adjectives`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `particle-verb-meanings`, `confusable-verbs`.
- Pronunciation (3): `sentence-stress-and-rhythm`, `connected-speech-reductions`, `dialect-melodies`.
- Phrasing (12): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `modal-particles`.
- Register (4): `formal-register`, `spoken-vs-written-norwegian`, `dialect-recognition`, `nynorsk-recognition`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `s-passive` | grammar | Passive with -s on the infinitive and present for rules, instructions and general statements, as on signs and in recipes | `present-tense-one-form` | NRG [I] |
| `bli-passive` | grammar | bli or ble plus participle for events and the past; av for the agent | `present-perfect`, `s-passive` | NRG [I] |
| `pluperfect` | grammar | hadde plus participle for an earlier past, especially with etter at | `present-perfect` | NRG [I] |
| `indirect-questions-and-speech` | grammar | om for yes/no questions and question words for open ones, with subordinate word order; tense backshift in reported speech | `subordinate-clause-order`, `questions-hv-and-verb-first` | NRG [I] |
| `hypothetical-conditionals` | grammar | hvis plus past tense with ville or skulle plus infinitive for unreal present conditions; hvis bare for wishes | `modal-past-and-polite-forms`, `subordinate-clause-order` | NRG [I] |
| `temporal-conjunctions` | grammar | før, etter at, mens, til, siden and så snart, with the tense sequence etter at requires | `da-vs-naar`, `pluperfect` | NRG [I] |
| `causal-concessive-result` | grammar | fordi, siden for known reasons, selv om for concession and så for results | `subordinate-clause-order` | NRG [I] |
| `connector-adverbs-and-inversion` | grammar | derfor, likevel, ellers, dessuten and så take the first position, so the verb follows them directly | `verb-second`, `everyday-connectors` | NRG [I] |
| `infinitive-clauses-and-purpose` | grammar | å plus infinitive after verbs, adjectives and nouns; for å for purpose; uten å and i stedet for å | `infinitive-with-aa` | NRG [I] |
| `object-shift` | grammar | An unstressed pronoun object moves before ikke in a simple tense, but not with an auxiliary or in a subordinate clause | `sentence-adverbial-placement` | NRG [I] |
| `cleft-sentences` | grammar | Highlighting one part with det er ... som, very frequent in speech, including in questions | `relative-clauses-som` | NRG [I]; spoken-usage note [I] |
| `dummy-det` | grammar | det for weather, time and distance, and as a placeholder for an at-clause or infinitive that follows | `det-er-existential` | NRG [I] |
| `adjective-irregularities` | grammar | The forms of small and other (with a feminine form), adjectives in -sk and -ig, indeclinable adjectives and the pattern of gammel and gamle | `double-definiteness` | NRG [I]; Norsk Ordbank [I] |
| `la-and-faa-constructions` | grammar | la for letting and having something done; få for getting, managing and being allowed to | `modal-verbs` | NRG [I] |
| `prepositional-verbs-and-adjectives` | grammar | The preposition a verb or adjective requires, learnt with it (glad i, redd for, interessert i, flink til, tenke på, vente på, høre på, enig med and enig i); the choice rarely matches the learner's language | `basic-prepositions`, `particle-verbs` | NRG [I]; Bokmålsordboka [I] |
| `work-and-study-vocab` | vocabulary | Jobs, workplaces, applications, unions, sick leave, school types and education | `jobs-vocab` | CEFR; HK-dir læreplan [I] |
| `technology-internet-vocab` | vocabulary | Devices, apps, accounts and digital public services, with English loans and their Norwegian gender | `everyday-vocab` | CEFR |
| `housing-vocab` | vocabulary | Renting, buying, housing cooperatives, deposits, utilities, viewings and neighbours | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Registering an address, the national identity number, tax returns and the welfare office | `everyday-vocab` | CEFR; HK-dir læreplan [I] |
| `false-friends` | vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language | `everyday-vocab` | CEFR; contrast notes |
| `particle-verb-meanings` | vocabulary | The recurring meanings of opp, ut, inn, ned, av, over and til across verbs, to guess unknown particle verbs | `particle-verbs` | NRG [I] |
| `confusable-verbs` | vocabulary | vite, kjenne and kunne for three kinds of knowing; ligge and legge, sitte and sette (being in a position vs putting); gå on foot vs kjøre and dra by vehicle or for leaving; låne for both borrow and lend; hente, ta med and bringe | `past-tense-strong`, `posture-verbs-for-location` | NRG [I]; Bokmålsordboka [I] |
| `sentence-stress-and-rhythm` | pronunciation | Stress-timed rhythm, the main accent on new information, and weak forms of pronouns and auxiliaries | `word-stress-first-syllable`, `unstressed-e-and-endings` | Kristoffersen [I] |
| `connected-speech-reductions` | pronunciation | Recognising the reductions of fast speech (dropped endings, merged words); recognition only, nothing graded in production | `high-frequency-spoken-forms` | Kristoffersen [I]; placement *(judgement)* |
| `dialect-melodies` | pronunciation | The low-tone word melodies of the East and the high-tone melodies of the West and North; a rise at the end of a phrase belongs to the dialect's melody (Eastern statements end with one too), so it is not read as a question | `tonal-accent-patterns`, `question-intonation` | Kristoffersen [I] |
| `spoken-fillers` | phrasing | Hesitation sounds, the tags ikke sant and eller and other fillers that buy time and invite agreement | — | CEFR |
| `idioms` | phrasing | High-frequency idioms from conversation, taught as units with their register | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or film plot in order with time clauses and sequencing words | `temporal-conjunctions`, `telling-what-you-did` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with brief reasons, choosing between think, believe and mean | `s-verbs`, `subordinate-clause-order` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results with the right word order for each connector | `causal-concessive-result`, `connector-adverbs-and-inversion` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining calmly and asking for a solution in shops, offices and rented flats | `hypothetical-conditionals`, `indirect-questions-and-speech` | CEFR |
| `hopes-plans-ambitions` | phrasing | Hopes, plans and wishes with infinitive clauses, conditionals and the future | `hypothetical-conditionals`, `infinitive-clauses-and-purpose` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and replying about experiences and impressions, and asking for clarification | `expressing-opinion` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear, short text on a familiar subject | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking for repetition and confirming details | `indirect-questions-and-speech` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what one person says to another in everyday situations | `relaying-the-main-point` | CEFR |
| `modal-particles` | phrasing | The attitude words jo, vel, nok, da, altså, liksom and bare: their place in the sentence and what each adds | `softening-with-da-and-bare`, `sentence-adverbial-placement` | NRG [I] |
| `formal-register` | register | Formal emails and letters: salutations, closings and the conventions of official correspondence, which in Norway still use du and first names | `du-as-default`, `modal-past-and-polite-forms` | CEFR; Språkrådet klarspråk [I] |
| `spoken-vs-written-norwegian` | register | There is no official spoken standard; Bokmål is written and everyone speaks a dialect or regional standard; the gaps between the written forms and Eastern speech; recognition only | `high-frequency-spoken-forms`, `possession-with-til` | Språkrådet [I]; *(judgement)* |
| `dialect-recognition` | register | The main dialect areas (East, West, Trøndelag, North) recognised by a few markers (the word for I, the r, the melody); dialects are normal on TV, at work and in school; recognition only | `spoken-vs-written-norwegian`, `dialect-melodies` | Språkrådet [I]; Kristoffersen [I] |
| `nynorsk-recognition` | register | Recognising the other written standard on NRK, in public life and in Western media: its main spelling and form differences from Bokmål; never required in production; recognition only | `spoken-vs-written-norwegian` | SSB målformstatistikk [V]; Språkrådet [I] |

**Placement.** B1 grammar matches the Danish map (passives, conditionals, object shift,
clefts); relative clauses with *som* and `da-vs-naar` moved to A2 on 9 December 2026, and
`confusable-verbs` (vocabulary) and `prepositional-verbs-and-adjectives` were added then. The register band is where Norwegian differs: `dialect-recognition` and
`nynorsk-recognition` are B1, not C1, because a B1 learner following NRK or a Norwegian workplace
meets both every day *(judgement)*. They are recognition targets with listening and reading
items only. `dialect-melodies` (pronunciation) supports them: a phrase-final rise is part of the
Eastern melody (WP-NP [V, secondary, via `docs/curriculum/phonology/nb.md`]) and of other
dialects' melodies [I], and learners must not read it as a question. How Western and Northern
phrases end is not stated in content until checked (§6).

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (34)**
- Grammar (13): `passive-choice`, `participles-as-adjectives`, `past-conditional`, `verb-first-conditionals`, `nominalisation`, `modal-perfect-hearsay`, `advanced-relatives`, `group-genitive`, `particle-vs-prefix-verbs`, `topicalisation-and-fronting`, `bokmaal-optional-forms`, `future-perfect`, `aspectual-periphrases`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `contrastive-focus-accent`, `tonal-accent-in-production`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-norwegian`, `english-in-norwegian`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `passive-choice` | grammar | s-passive for rules and general statements, bli-passive for events; har blitt in the perfect; modal plus passive infinitive | `s-passive`, `bli-passive` | NRG [I] |
| `participles-as-adjectives` | grammar | Present participles in -ende and past participles before nouns with adjective endings | `double-definiteness`, `present-perfect` | NRG [I] |
| `past-conditional` | grammar | hvis plus past perfect with ville ha plus participle, and the spoken shortcut with hadde in both halves | `hypothetical-conditionals`, `pluperfect` | NRG [I]; spoken-usage note [I] |
| `verb-first-conditionals` | grammar | Conditional clauses with the verb first, common in writing and formal speech | `past-conditional` | NRG [I] |
| `nominalisation` | grammar | Nouns from verbs and adjectives (-ing, -else, -het) and the nominal style of news and reports | `compound-nouns` | NRG [I] |
| `modal-perfect-hearsay` | grammar | skal ha plus participle for reports and rumour, må ha for inference, kan ha for possibility; frequent in news | `present-perfect`, `modal-past-and-polite-forms` | NRG [I] |
| `advanced-relatives` | grammar | hvis, noe som referring to a whole clause, hvor, and preposition plus relative in formal writing | `relative-clauses-som` | NRG [I] |
| `group-genitive` | grammar | The -s at the end of a whole noun phrase, and til or av plus noun as the alternatives | `possession-with-til` | NRG [I] |
| `particle-vs-prefix-verbs` | grammar | Pairs where the particle verb is literal and the prefixed verb is figurative or formal | `particle-verbs` | NRG [I] |
| `topicalisation-and-fronting` | grammar | Choosing the first position for topic, contrast and linking; fronted objects and clauses | `connector-adverbs-and-inversion`, `object-shift` | NRG [I] |
| `bokmaal-optional-forms` | grammar | The official choices within Bokmål (feminine or masculine forms, -a or -et past, pairs of radical and conservative spellings) and keeping one's choices consistent in a text | `past-tense-weak`, `noun-gender-three` | Norsk Ordbank [V licence]; Språkrådet 2005 norm [I] |
| `future-perfect` | grammar | vil ha, skal ha and kommer til å ha plus participle for what will be done by a given time; in speech the present perfect with a time word is the usual choice | `future-expressions`, `present-perfect` | NRG [I] |
| `aspectual-periphrases` | grammar | Phase and aspect periphrases: være i ferd med å (in the process of, about to), holde på å (nearly, about to) against holde på med å (busy doing), bli plus present participle (bli sittende) and komme plus present participle of motion (komme gående); recognised first, then produced | `progressive-and-habitual`, `participles-as-adjectives` | NRG [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and press vocabulary, including the public broadcaster and the wording of news reports | `everyday-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | The Storting, government, counties and municipalities, parties, elections, the welfare state and Sámi institutions | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, the labour market, oil and the sovereign wealth fund, finance and trade | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Climate, hydropower, electric cars, fisheries and health research in the news | `news-and-media-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, series, music and reviews | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Prefixes, suffixes and multi-part compounds, to understand and form words never seen before | `compound-nouns`, `particle-verb-meanings` | NRG [I] |
| `contrastive-focus-accent` | pronunciation | Moving the main stress to contrast or correct | `sentence-stress-and-rhythm` | Kristoffersen [I] |
| `tonal-accent-in-production` | pronunciation | Producing accent 1 and accent 2 in frequent words, with feedback only; never marked wrong, since the melodies differ by dialect | `tonal-accent-patterns` | Kristoffersen [I]; *(judgement)* |
| `argument-connectors` | phrasing | Connectors for adding, contrasting, conceding and concluding, with their word-order effects | `connector-adverbs-and-inversion` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and setting out the opposite | `causal-concessive-result` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, building on others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with modals, nok, vel and probability adverbs | `modal-particles`, `modal-perfect-hearsay` | CEFR |
| `online-collaboration` | phrasing | Linking contributions to others' in online group work and handling disagreement | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing in a consensus-minded culture: direct about facts, careful about people, often through a question | `expressing-opinion`, `hedging-and-nuance` | CEFR; cultural note [I] |
| `reformulating` | phrasing | Saying it another way, clarifying and correcting yourself | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts in your field | `summarising-a-short-text`, `indirect-questions-and-speech` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument and weighing pros and cons | `argument-connectors` | CEFR; Norskprøven B1-B2 writing task [I] |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs of everyday and written Norwegian | `particle-verbs` | CEFR |
| `professional-writing-register` | register | Reports, applications and work emails in the plain, friendly style that public guidance recommends | `formal-register`, `nominalisation` | CEFR; Språkrådet klarspråk [I] |
| `everyday-colloquial-norwegian` | register | Colloquial forms heard in series and conversation: slang, chat spellings that follow the dialect, and everyday swearing | `spoken-vs-written-norwegian`, `connected-speech-reductions` | *(judgement)*; [I] |
| `english-in-norwegian` | register | English loans and code-mixing at work, online and in youth speech; their Norwegian pronunciation and gender; when Norwegians switch to English with learners | `technology-internet-vocab` | [I] |

**Placement.** `bokmaal-optional-forms` is B2 writing: by B2 a learner writes longer texts and
needs to keep the optional forms consistent. `modal-perfect-hearsay` is B2 for the news.
`tonal-accent-in-production` is feedback-only. `aspectual-periphrases` (added 9 December 2026)
covers the phase periphrases above the A2 ones in `progressive-and-habitual`.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (28)**
- Grammar (4): `participial-constructions`, `subject-and-verb-ellipsis`, `fixed-subjunctive-forms`, `complex-sentence-architecture`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `regional-pronunciation`.
- Phrasing (10): `modal-particle-combinations`, `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (8): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `multiethnolect-awareness`, `scandinavian-neighbour-languages`, `officialese-and-plain-language`, `nynorsk-reading-fluency`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `participial-constructions` | grammar | Long attributive participle phrases and other compressed constructions of formal writing | `participles-as-adjectives` | NRG [I] |
| `subject-and-verb-ellipsis` | grammar | Omitted subjects and auxiliaries in casual speech and messages, understood and used appropriately | `topicalisation-and-fronting` | NRG [I] |
| `fixed-subjunctive-forms` | grammar | Old subjunctive forms surviving in wishes, blessings and set phrases | `imperative` | NRG [I] |
| `complex-sentence-architecture` | grammar | Long written sentences with several embedded clauses, kept readable with fronting and the field model | `topicalisation-and-fronting`, `advanced-relatives` | NRG [I] |
| `academic-lexicon` | vocabulary | The general academic vocabulary of reports, essays and lectures | `word-building` | CEFR; Norskprøven C1 [I] |
| `proverbs-and-references` | vocabulary | Common proverbs, quotations, song lines and cultural references natives allude to | `idioms` | CEFR |
| `synonym-precision` | vocabulary | Near-synonyms and their differences in meaning, register and collocation | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Informal and slang words from films, series and youth speech, with regional and generational colouring | `everyday-colloquial-norwegian` | CEFR; [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, impatience and emphasis | `contrastive-focus-accent`, `dialect-melodies` | Kristoffersen [I] |
| `regional-pronunciation` | pronunciation | Following the main dialects at natural speed: dropped final vowels in Trøndelag, palatalised consonants in the North and Centre, the uvular r of the West and South | `dialect-melodies`, `retroflex-clusters` | Kristoffersen [I] |
| `modal-particle-combinations` | phrasing | Combinations of particles, stressed vs unstressed uses and the fine attitudes they signal | `modal-particles` | NRG [I] |
| `debate-and-persuasion` | phrasing | Arguing a case at length, anticipating objections and persuading | `structuring-an-argument`, `polite-disagreement` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Norwegian cultural references to people who do not share them | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Natural use of idioms, particles and fixed expressions without searching for words | `idioms`, `modal-particles` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using dry irony and understatement in speech and writing | `expressive-intonation`, `modal-particles` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote with timing and listener involvement | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, dialect humour and the styles of Norwegian comedy and satire | `idioms`, `compound-nouns` | CEFR |
| `written-cohesion` | phrasing | Linking a long text with reference words, connectors and the first position of each sentence | `argument-connectors`, `topicalisation-and-fronting` | CEFR |
| `register-switching` | register | Moving smoothly between formal, neutral and informal Norwegian as the situation changes | `formal-register`, `everyday-colloquial-norwegian` | CEFR |
| `online-tone-and-register` | register | Adapting tone to platform and audience online, including dialect spellings in informal writing | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing, insults and taboo words and how strong each is; recognition only | `colloquial-lexicon` | CEFR |
| `literary-and-journalistic-register` | register | The conventions of literary prose and quality journalism, in both written standards | `participles-as-adjectives`, `nominalisation` | CEFR |
| `multiethnolect-awareness` | register | Recognising the multiethnolect of younger Oslo speakers, its loanwords and word order, and the public debate around it, without producing it; recognition only | `dialect-recognition` | sociolinguistic literature [I] |
| `scandinavian-neighbour-languages` | register | Following Swedish (easy to hear) and Danish (easy to read, harder to hear) as Norwegians do; recognition only | `spoken-vs-written-norwegian` | [I] |
| `officialese-and-plain-language` | register | Reading letters from authorities, contracts and notices, and explaining them in plain Norwegian | `everyday-admin-vocab`, `nominalisation` | Språkrådet klarspråk [I] |
| `nynorsk-reading-fluency` | register | Reading Nynorsk news, literature and official texts at the same speed as Bokmål; recognition only | `nynorsk-recognition` | Språkrådet [I] |

**Placement.** C1 adds fluent Nynorsk reading, the urban multiethnolect (recognition only,
described as a variety, not as an error), neighbour-language comprehension and official letters.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (16)**
- Grammar (2): `older-norms-and-riksmaal`, `stylistic-word-order`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `older-norms-and-riksmaal` | grammar | Dano-Norwegian texts before the twentieth-century reforms, the conservative riksmål norm still used by some writers, and the spellings each reform changed; recognition only | `bokmaal-optional-forms` | Språkrådet [I]; history [I] |
| `stylistic-word-order` | grammar | Marked word orders for rhythm and emphasis, and information structure across long sentences | `complex-sentence-architecture` | NRG [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including loaded words in public debate and the language-form debate | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words from literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of stress, word melody, rhythm and intonation to signal fine distinctions | `expressive-intonation` | Kristoffersen [I] |
| `regional-accents` | pronunciation | Following any dialect at natural speed, including strongly local ones | `regional-pronunciation`, `multiethnolect-awareness` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement, central to Norwegian meeting culture | `steering-a-discussion` | CEFR; cultural note [I] |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant, understatement and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with modifiers, particles and degree words | `hedging-and-nuance`, `modal-particle-combinations` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What dialect, written standard and sociolect signal in Norway, and why dialect loyalty is valued | `dialect-recognition`, `register-switching` | CEFR; [I] |
| `institutional-and-diplomatic-register` | register | The register of institutions, the courts and formal public speech | `officialese-and-plain-language`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Norwegian and other communities, explaining norms of equality, informality and modesty | `explaining-cultural-references` | CEFR |

**Placement.** C2 adds the history of the written norms (Dano-Norwegian, the reforms, riksmål),
which explains the variation learners meet in older and conservative texts.

---

## 3. Vocabulary targets per level, and the frequency list

**Official per-level lists.** I know of no official CEFR-levelled Norwegian word list
comparable to the Goethe lists [I] (verify with HK-dir's test materials). Okiri's targets are the
French D5 planning numbers: about 1,000, 2,000, 3,000, 5,000, 8,000+ and 12,000+ cumulative
lemmas for A1–C2.

**Frequency sources** (the full plan, licences, URLs and version pins are in
`docs/curriculum/frequency/nb.md`, which this section follows since 9 December 2026; licence
facts below are [V-doc: that file, catalogue read 2026-12-09]):

| Source | What it gives | Licence | Use |
|---|---|---|---|
| FrequencyWords 2018 `no` (OpenSubtitles 2018) | Spoken-like word-form counts, about 52.7 million tokens | Content CC BY-SA 4.0 (upstream OpenSubtitles has no formal licence) | **Primary**, lemmatised with Norsk Ordbank |
| Norsk Ordbank – bokmål 2005 (Språkbanken) | Lemmas and every official inflected form, to lemmatise and accept every optional form | CC BY 4.0 | Lemmatiser lexicon |
| NB Samtale; NPSC 2.0 (Språkbanken) | Transcribed conversation (24 h) and parliamentary speech (140 h) | CC0 | Companions: spoken cross-checks |
| NB N-grams 2026 (National Library) | Written profile from books and newspapers | CC0 | Companion: reading targets, particle-verb bigrams |
| NoTa-Oslo transcriptions (Text Laboratory, UiO) | About 957,000 tokens of Oslo conversation | CC BY-NC-SA 4.0 (full corpus CLARIN ACA-NC-ND) | **Cross-check internal only** (NonCommercial) |
| NoWaC frequency lists (Text Laboratory) | Web-corpus Bokmål frequencies | CC BY-NC-SA 2.0 | **Cross-check internal only** (NonCommercial) |
| Okiri clip pool | Counts from the captions learners actually see | Okiri's own counts | Long-term re-rank [I] |

**Ranking rule** *(judgement)*: rank lemmas by the FrequencyWords `no` counts after
lemmatisation with Norsk Ordbank, with the CC0 spoken sets as cross-checks and NoTa-Oslo read
internally only (no derived numbers in any Okiri file); normalise all optional Bokmål forms and Nynorsk forms to one Bokmål lemma through Norsk
Ordbank before counting (a Nynorsk and a Bokmål form of the same word count together). Dialect
spellings in chat-style captions map to the Bokmål lemma where the Ordbank or a small dialect
table resolves them, and are dropped otherwise.

**Compounds.** As in German and Danish: a transparent compound counts as known when its parts
are known, an opaque one is its own lemma, and compounds are split before ranking.

---

## 4. Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Nine vowel letters with long and short forms (`vowel-inventory`,
`vowel-length-and-double-consonants`); a central rounded u and an o that is often u-like; the
diphthongs ei, au and øy; unstressed e in endings (`unstressed-e-and-endings`).

**Consonants.** Retroflex clusters in Eastern speech (`retroflex-clusters`); the sh-sound and
the kj-sound, often merged by younger speakers (`sj-and-kj-sounds`); the tapped r of the East,
the uvular r of the West and South (`r-sound`); silent letters in frequent words
(`sound-spelling-patterns`); the thick l, recognised only (`thick-l-recognition`).

**Tonal accents.** Two word melodies, accent 1 and accent 2, that distinguish some word pairs
and give each dialect its melody (`tonal-accents`, `tonal-accent-patterns`,
`tonal-accent-in-production`). Their realisation differs by dialect [I], so they are never
graded.

**Prosody.** First-syllable stress in native words; stress-timed rhythm; word melodies that differ
by dialect (`dialect-melodies`). Eastern phrases end with a phrase-accent rise and little or no
final fall (WP-NP [V, secondary, via `docs/curriculum/phonology/nb.md`]); how Western and Northern
phrases end is [I] and is not stated in audio content until checked (§6).

**What can be scored automatically** *(judgement; verify with the MMS-based scorer)*:
- reliably: vowel quality in minimal pairs, vowel length, the sh-sound vs s, retroflex vs plain
  clusters (feedback only, since non-retroflex dialects exist), stress position;
- feedback only, never scored: tonal accents, r type, the kj and sh merger, intonation, every
  dialect feature.

---

## 5. Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `verb-second`, `sentence-adverbial-placement`: the persistent word-order errors, as in Danish.
- `present-tense-one-form`, `preterite-vs-perfect`: positive transfer.
- `definite-suffix`, `double-definiteness`: the article as an ending, and two definiteness
  markers at once, are new.
- `possessives-after-noun`, `possession-with-til`: the spoken orders have no English model.
- `false-friends`: high yield (the Norwegian words that look like *eventually*, *actual*, *gift*,
  *fart*, *rar*).
- Pronunciation: `tonal-accents` is new; retroflexes resemble American r-coloured clusters (a
  partial bridge); English spelling values interfere with `sound-spelling-patterns`.

### Spanish (es)

- `noun-gender-three`: Spanish genders do not map onto three Norwegian genders.
- `personal-pronouns`: subject pronouns are required; Spanish drops them.
- `verb-second`: new.
- `du-as-default`: formal address habits do not transfer.
- Pronunciation: five vowels against nine vowel letters with length; front rounded vowels are
  new; the Spanish tap is a positive transfer for the Eastern `r-sound`; clusters attract a
  prothetic e.

### Simplified Chinese (zh-Hans)

- `noun-gender-three`, `definite-suffix`, `double-definiteness`, `adjective-agreement-indefinite`:
  no gender, articles or agreement in Mandarin; heavy load.
- `present-tense-one-form`: positive transfer; tense marking is new.
- `tonal-accents`: Mandarin speakers hear pitch readily (positive), but Norwegian word melodies
  are not lexical tones on every syllable and carry little meaning; learners must not over-weight
  them.
- Pronunciation: final consonants and clusters attract inserted vowels; pinyin values interfere
  with spelling.

### Hindi (hi)

- `noun-gender-three`: Hindi's two genders do not map.
- `verb-second`: new; Hindi is verb-final.
- `retroflex-clusters`: Hindi retroflex consonants are a strong positive transfer for Eastern
  Norwegian retroflexes [I].
- `du-as-default`: three Hindi levels of "you" against one Norwegian everyday form.
- Many Hindi-speaking learners also know English: the English notes apply.

### Brazilian Portuguese (pt-BR)

- `noun-gender-three`: two genders that do not map; pronoun dropping does not carry over.
- `preterite-vs-perfect`: the Portuguese compound perfect means a repeated or continuing action,
  so the Norwegian perfect is misread.
- Pronunciation: nasal vowels must not carry over; inserted vowels after final consonants; the
  Brazilian tap is a positive transfer for the Eastern `r-sound`.

### French (fr)

- `noun-gender-three`: two genders that do not map; the neuter is new.
- `verb-second`, `particle-verbs`: new.
- Pronunciation: French front rounded vowels help with y and ø (positive); the French uvular r
  matches the Western `r-sound` (accepted); French phrase-final stress against Norwegian
  first-syllable stress; `tonal-accents` is new.

---

## 6. Judgement calls to verify

In rough order of impact:
1. **Spoken patterns first** (`possessives-after-noun` at A1, `possession-with-til` at A2):
   confirm against NoTa-Oslo counts.
2. **Dialect recognition and Nynorsk reading at B1.** Confirm with teachers that B1 learners can
   handle them as recognition-only targets, and tune how much non-Eastern content the feed shows
   at B1.
3. **Moderate Bokmål as the content norm** (feminine for everyday feminine nouns, -et past):
   check with Norwegian reviewers that it reads as natural, neutral Bokmål; all official forms
   stay accepted in grading.
4. **No reference description for Norwegian.** Check the A1–B2 placements against the HK-dir
   curriculum and Norskprøven task descriptions.
5. **Tonal accents and retroflexes as feedback only.** Confirm with MMS scoring trials.
6. **Licences:** settled in `docs/curriculum/frequency/nb.md` (NoTa-Oslo and NoWaC are
   NonCommercial, internal cross-checks only); open: the OpenSubtitles upstream question for a
   lawyer (`vocabulary-frequency-plan.md` §1.5).
7. **Code alias** `no` → `nb` everywhere routing uses `no`.
8. **Multiethnolect framing** at C1: review with Norwegian sociolinguists so it is respectful
   and current.
9. **Phrase-final melodies outside the East** (owner, from the 2026-12-09 reviews): whether
   Western and Northern statements "end high" is [I]. Audio content for `question-intonation`,
   `dialect-melodies` and `expressive-intonation` states no direction for those dialects until a
   source is read.
10. **Recognition-only concepts and level-up** (owner, FE-21): nine non-pronunciation concepts
    are recognition only (`old-counting-order`, `spoken-vs-written-norwegian`,
    `dialect-recognition`, `nynorsk-recognition`, `strong-language-awareness`,
    `multiethnolect-awareness`, `scandinavian-neighbour-languages`, `nynorsk-reading-fluency`,
    `older-norms-and-riksmaal`). Until the FE-21 exemption is decided they could block level-up at
    A1, B1, C1 and C2; decide whether they count.
11. **NRK Nynorsk airtime figure** (about 18%, [I]): verify against NRK's own language-use report
    before any content or marketing quotes it.

---

## 7. Sources

- Faarlund, J. T., Lie, S., & Vannebo, K. I. (1997). *Norsk referansegrammatikk*.
  Universitetsforlaget. [I]
- HK-dir. *Norskprøven*: language levels and test structure. https://prove.hkdir.no/en/language-levels
  [V, read 2026-12-09 for the six levels and the A1–C1 tests without C2; the three-tier structure is [I]]
- Kristoffersen, G. (2000). *The Phonology of Norwegian*. Oxford University Press. [I]
- Nasjonalbiblioteket, Språkbanken. *Norwegian Parliamentary Speech Corpus 2.0* (CC0).
  https://www.nb.no/sprakbanken/ ; https://huggingface.co/datasets/NbAiLab/NPSC [V Hugging Face dataset card, read 2026-12-09: sound and transcriptions CC-ZERO, the Hugging Face curation CC-BY-SA-3, about 140 hours, Bokmål 87.2% and Nynorsk 12.8%; the version "2.0" is from the Språkbanken catalogue entry `oai-nb-no-sbr-84`, see `frequency/nb.md`]
- Språkbanken. *Norsk Ordbank* (CC BY 4.0), per https://ordbokene.no/eng/about/open-data
  [V, read 8 December 2026]
- Statistics Norway (SSB). Nynorsk as main written form in schools (2025: 11.1% of pupils).
  https://www.ssb.no/utdanning/grunnskoler/artikler/kor-mange-har-nynorsk-som-hovudmal-i-noreg
  [V SSB, www.ssb.no, read 2026-12-09: 11.1% of pupils in 2025, 68,842 pupils, down 6.6 percentage
  points since 1992]. The page gives no NRK airtime figure (review A, 9 December 2026).
- `docs/curriculum/frequency/nb.md` (frequency plan, licences read 9 December 2026) [V-doc].
- Text Laboratory, University of Oslo. *NoTa-Oslo*. https://tekstlab.uio.no/nota/oslo/english.html
  [V NoTa-Oslo page, read 2026-12-09: 166 Oslo informants, about 957,000 words, built 2004–2006]
- Council of Europe (2020). *CEFR Companion Volume*. (Via `can-do.md`.)
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/da.md`; `docs/curriculum/de.md`;
  `docs/launch-languages.md` §2–3; `docs/vocabulary-frequency-plan.md` §1;
  `backend/supabase/functions/_shared/config.ts` (`speak.routing`).

---

## Completeness checklist

The coverage block of STANDARD §3.4. Every universal domain of §3.3 is mapped to concepts of this
map or marked `n/a` with a reason true of Norwegian Bokmål; every concept is a shared id, named
in a domain row, or listed in a `specific` row. All 103 shared ids of `can-do.md` §2 are in the
map, so no `shared:` rows are needed. Facts in the notes are [I] (general knowledge of Norwegian
grammar; NRG and Kristoffersen were not read today) unless marked. The completeness check against
Norwegian's well-known learner difficulties (the readiness brief `docs/languages/nb.md`, the
contrast notes in §5 and the reference grammar as known [I]) added nine concepts on 9 December
2026, listed in the header's change note.

```coverage
g-nominal-classification | noun-gender-three, compound-nouns | Three genders (en, ei, et), with feminine nouns allowed masculine forms in Bokmål; the last part of a compound gives the gender [I]
g-determiners-definiteness | definite-suffix, double-definiteness, bare-nouns-without-article, demonstratives-spoken | Indefinite article before the noun, definite as a suffix, double definiteness with adjectives, and article omission with jobs and type nouns [I]
g-number | plural-patterns, unstressed-e-and-endings | Plural -er or -r, zero plural in many one-syllable neuters, a few irregulars; nouns after numerals are plural [I]
g-personal-reference | personal-pronouns, man-and-indefinite-pronouns, dummy-det | No person endings on verbs, so the subject pronoun is always present; subject and object forms [I]
g-present-nonpast | present-tense-one-form, infinitive-with-aa | One present form in -r for every person [I]
g-core-irregular-verbs | vaere-and-ha, past-frequent-verbs, past-tense-strong | være and ha, then the frequent strong verbs learnt by frequency [I]
g-copula-existential | vaere-and-ha, det-er-existential, posture-verbs-for-location, bli-become | være for identity and description; det er and det finnes for existence; posture verbs for location; bli for becoming and future states [I]
g-possession | possessives-after-noun, possession-with-til, reflexive-possessive-sin, group-genitive, vaere-and-ha | Possessive after the definite noun in speech, -s genitive, til-possession, reflexive sin; have is ha [I]
g-negation-basic | negation-ikke, ja-nei-jo | ikke after the finite verb; jo to contradict a negative [I]
g-questions-basic | questions-hv-and-verb-first, interrogative-hvilken-and-hva-slags | Verb-first yes/no questions and hv-words with V2 [I]
g-modification-basic | adjective-agreement-indefinite, double-definiteness, adjective-irregularities | Adjectives agree in gender, number and definiteness and come before the noun [I]
g-space-basic | basic-prepositions, adverbs-of-motion-and-place, posture-verbs-for-location | Prepositions (i or på learnt per noun) and motion vs location adverb pairs [I]
g-modality-basic | modal-verbs | kan, vil, skal, må with a bare infinitive [I]
g-future-near | modal-verbs, future-expressions | skal for plans at A1; the present with a time word and kommer til å at A2 [I]
g-past-core | past-frequent-verbs, past-tense-weak, past-tense-strong, present-perfect, preterite-vs-perfect | Preterite and har-perfect, distributed much as in English [I]
g-past-aspect | progressive-and-habitual, preterite-vs-perfect | No grammatical aspect in the past; habit is pleide å and ongoing action a posture verb plus og or holdt på med å [I]
g-future-simple | future-expressions | No future tense; skal, vil, kommer til å and the present with a time word [I]
g-object-reference | personal-pronouns, object-shift | Object pronoun forms; unstressed pronoun objects shift before ikke [I]
g-reflexive-middle | reflexive-verbs, s-verbs | seg and the other reflexives; -s verbs for reciprocal and deponent meanings [I]
g-imperative | imperative | The imperative is the verb stem [I]
g-comparison | comparative-superlative | -ere and -est, mer and mest, irregulars, enn [I]
g-adverbs | adverbs-from-adjectives, adverbs-of-motion-and-place, sentence-adverbial-placement | Manner adverbs from the neuter -t form; placement of sentence adverbials by clause type [I]
g-time-relations | time-expressions, progressive-and-habitual, da-vs-naar | Ago, for, in and since with siden, i, om; ongoing action without a progressive form; da or når for when, re-levelled to A2 on 9 December 2026 [I]
g-deixis | demonstratives-spoken | den her and den der in speech; denne, dette, disse in writing [I]
g-quantity | quantity-words, man-and-indefinite-pronouns | mye and mange, litt and få; measure phrases without a word for of [I]
g-relative-basic | relative-clauses-som | som for subject and object, omitted as object; re-levelled to A2 on 9 December 2026 [I]
g-necessity-obligation | necessity-and-trenger-ikke, modal-past-and-polite-forms | må ikke is a prohibition, so need not is trenger ikke; være nødt til; burde [I]
g-word-order-clauses | verb-second, subordinate-clause-order, sentence-adverbial-placement, connector-adverbs-and-inversion, object-shift, complex-sentence-architecture | V2 in main clauses; subject before verb and adverbial before verb in subordinate clauses [I]
g-case-system | n/a | Nouns have no case morphology; only the -s genitive (g-possession) and the subject and object forms of pronouns (g-personal-reference) remain [I]
g-conditional-hypothesis | hypothetical-conditionals, verb-first-conditionals | hvis plus present for real and plus past with ville or skulle for unreal conditions [I]
g-mood-intro | n/a | No productive subjunctive in Bokmål: irrealis is marked by the past tense and ville or skulle, see g-conditional-hypothesis; old subjunctive forms survive only in set phrases (fixed-subjunctive-forms, listed under g-literary-forms) [I]
g-anteriority-past | pluperfect | hadde plus participle, especially with etter at [I]
g-pronoun-system-extended | reflexive-possessive-sin, demonstratives-spoken, interrogative-hvilken-and-hva-slags, man-and-indefinite-pronouns | Possessives also stand alone with the same forms; hvilken agrees with the noun [I]
g-relative-extended | relative-clauses-som, advanced-relatives | Preposition stranding with som at A2; hvis, noe som, hvor and preposition plus relative in formal writing at B2 [I]
g-nonfinite-basic | infinitive-with-aa, infinitive-clauses-and-purpose | å plus infinitive; for å for purpose; uten å, i stedet for å [I]
g-reported-speech-basic | indirect-questions-and-speech | at-clauses with subordinate word order [I]
g-negation-extended | negation-ikke, sentence-adverbial-placement, object-shift, necessity-and-trenger-ikke | ingen vs ikke noen, the position of ikke by clause type and with pronoun objects [I]
g-passive | s-passive, bli-passive, passive-choice | Two passives: -s for rules and general statements, bli for events [I]
g-counterfactual-past | past-conditional | hvis plus past perfect with ville ha, and the spoken hadde ... hadde pattern [I]
g-mood-full | n/a | No mood category beyond the imperative: there is no subjunctive to choose against the indicative, so mood choice after conjunctions does not arise; irrealis is covered by g-conditional-hypothesis and g-counterfactual-past [I]
g-reported-speech-full | indirect-questions-and-speech, modal-perfect-hearsay | Reported questions with om and question words, tense backshift; skal ha for reported claims [I]
g-future-anteriority | future-perfect | vil ha, skal ha, kommer til å ha plus participle; the perfect with a time word in speech [I]
g-causative | la-and-faa-constructions | la for letting and having something done, få for getting it done [I]
g-information-structure | cleft-sentences, topicalisation-and-fronting, contrastive-focus-accent | det er ... som clefts, very frequent in speech; the first position for topic and contrast [I]
g-nonfinite-advanced | participles-as-adjectives, participial-constructions | Present participles in -ende and past participles as adjectives; long participle phrases in formal writing [I]
g-indefinites | man-and-indefinite-pronouns | noen, noe, ingen, alle, alt and man [I]
g-literary-forms | fixed-subjunctive-forms, older-norms-and-riksmaal | No separate literary tenses; old subjunctive forms in set phrases and pre-reform spellings are recognition targets [I]
g-sequence-of-tenses | indirect-questions-and-speech, pluperfect | Backshift in reported speech and the pluperfect for anteriority; no mood agreement [I]
g-formal-syntax | verb-first-conditionals, participial-constructions, complex-sentence-architecture, stylistic-word-order | Formal written syntax: verb-first conditions, compressed participle phrases, long embedded sentences [I]
g-aspectual-periphrases | progressive-and-habitual, aspectual-periphrases | Posture verb plus og, holde på med å and pleie å at A2 because they are everyday speech; være i ferd med å, holde på å, bli and komme plus present participle at B2 [I]
g-nominal-style | nominalisation | -ing, -else and -het nouns and the nominal style of news and reports [I]
p-segmental-inventory | vowel-inventory, vowel-length-and-double-consonants, retroflex-clusters, sj-and-kj-sounds, r-sound, thick-l-recognition, unstressed-e-and-endings | Nine vowel letters with front rounded vowels, distinctive length, retroflexes, the sh and kj sounds [I]
p-sound-spelling | sound-spelling-patterns, high-frequency-spoken-forms | Silent letters, double consonants after short vowels, and the spoken forms of frequent words [I]
p-alphabet-script | alphabet-and-spelling-aloud | Latin alphabet with æ, ø and å [I]
p-prosody-word | word-stress-first-syllable, tonal-accents, tonal-accent-patterns, tonal-accent-in-production | First-syllable stress and the two tonal accents, never graded [I]
p-intonation | question-intonation, sentence-stress-and-rhythm, dialect-melodies, contrastive-focus-accent, expressive-intonation | Questions marked mainly by word order and tags; melodies differ by dialect, and Eastern phrases end with a phrase-accent rise and little final fall (WP-NP [V, secondary]); Western phrase ends not stated until checked [I]
p-connected-speech | connected-speech-reductions, high-frequency-spoken-forms | Reductions of fast speech, recognition only [I]
p-varieties | dialect-melodies, regional-pronunciation, regional-accents | No spoken standard: dialect listening starts at B1 [I]
r-address-system | du-as-default, greetings-politeness | du with practically everyone; De recognition only [I]
r-spoken-vs-written | spoken-vs-written-norwegian, subject-and-verb-ellipsis | Written Bokmål vs spoken dialects and regional standards [I]
r-register-levels | formal-register, professional-writing-register, register-switching | A flat register scale: du and first names even in formal letters [I]
r-informal-and-youth | everyday-colloquial-norwegian, colloquial-lexicon, multiethnolect-awareness, strong-language-awareness | Colloquial and youth speech, the Oslo multiethnolect recognised only [I]
v-variety-and-borrowing | english-in-norwegian, bokmaal-optional-forms, nynorsk-recognition, nynorsk-reading-fluency, scandinavian-neighbour-languages, dialect-recognition | Two written standards, optional forms within Bokmål, English loans and the neighbour languages [I]
v-confusable-verbs | confusable-verbs, s-verbs, particle-vs-prefix-verbs | vite, kjenne, kunne; ligge and legge, sitte and sette; gå vs kjøre; synes, tror, mener [I]
v-institutional-lexicon | everyday-admin-vocab, officialese-and-plain-language | Letters from the welfare office and tax authority, and plain-language guidance [I]
specific | old-counting-order, takk-routines, softening-with-da-and-bare, telling-what-you-did | Norwegian-specific: the pre-1951 number order (recognition), the thank-you routines, sentence-final da and bare, and narrating the past with the new past forms
specific | particle-verbs, particle-verb-meanings, s-verbs, modal-particles, modal-particle-combinations | Particle verbs with stressed particles and the modal particles jo, vel, nok, da, altså
specific | da-vs-naar, temporal-conjunctions, causal-concessive-result, coordinating-conjunctions | Conjunction choices that change word order or tense (da for one past event, når for repeated ones)
specific | modal-perfect-hearsay, modal-past-and-polite-forms, la-and-faa-constructions | Modal perfects for hearsay and inference; past modals as politeness
specific | ordinals-and-dates, prepositional-verbs-and-adjectives | Ordinals with the written full stop and the den-plus-ordinal date pattern; the fixed preposition each verb and adjective takes (added 9 December 2026)
specific | dialect-recognition, nynorsk-recognition, nynorsk-reading-fluency, scandinavian-neighbour-languages, bokmaal-optional-forms, older-norms-and-riksmaal | The two written standards and the dialect landscape (also named in domain rows)
```

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/nb.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1), with `no` as an alias of `nb`.

### A1 (57 concepts)

```concepts
noun-gender-three | Noun gender: en, ei and et | grammar | A1 | - | cando.a1.grammar, cando.a1.vocabulary | Masculine (en), feminine (ei) and neuter (et); Bokmål lets feminine nouns take masculine forms, and both are correct; Eastern speech keeps the feminine for many everyday nouns
definite-suffix | The definite ending | grammar | A1 | noun-gender-three | cando.a1.grammar, cando.a1.reading | "The" is an ending on the noun: -en, -a (or -en for feminine nouns), -et, plural -ene
plural-patterns | Noun plurals | grammar | A1 | noun-gender-three | cando.a1.grammar, cando.a1.vocabulary | Plural -er or -r, no ending for many one-syllable neuter nouns (with -ene in the definite), and the few frequent irregular plurals
personal-pronouns | Subject and object pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | jeg, du, han, hun, den, det, vi, dere, de and their object forms; den and det for things by gender; dem for de in parts of Eastern speech recognised
present-tense-one-form | Present tense: one form for all | grammar | A1 | personal-pronouns | cando.a1.grammar, cando.a1.speaking | The present usually adds -r to the infinitive (a few frequent verbs are irregular: er, gjør, vet, and the modals kan, vil, skal, må, bør) and is the same for every person; one present for simple and ongoing meanings
infinitive-with-aa | The infinitive with å | grammar | A1 | present-tense-one-form | cando.a1.grammar | Infinitives end in -e (none after a stressed vowel) and take å except after modal verbs; å and og sound alike in speech, a spelling trap natives share
vaere-and-ha | være and ha | grammar | A1 | personal-pronouns | cando.a1.grammar, cando.a1.speaking | er and har in the present, var and hadde in the past; identity, origin, job and age with være, possession with ha
verb-second | Verb second | grammar | A1 | present-tense-one-form | cando.a1.grammar, cando.a1.writing | The finite verb is the second element of a main clause; a fronted time, place or object puts the subject after the verb
questions-hv-and-verb-first | Questions | grammar | A1 | verb-second | cando.a1.interaction, cando.a1.grammar | Yes/no questions with the verb first; hva, hvem, hvor, når, hvordan, hvorfor, hvor mye and hvor mange with the verb second; the spoken how-word recognised
negation-ikke | Negation with ikke | grammar | A1 | verb-second | cando.a1.grammar | ikke after the finite verb in a main clause; ingen with nouns, which speech often replaces with ikke noen and ikke noe
ja-nei-jo | ja, nei and jo | grammar | A1 | negation-ikke, questions-hv-and-verb-first | cando.a1.interaction | Answering yes/no questions, and jo to contradict a negative question or statement
modal-verbs | Modal verbs | grammar | A1 | infinitive-with-aa | cando.a1.grammar, cando.a1.interaction | kan, vil, skal and må with a bare infinitive; vil gjerne ha for ordering; skal for plans; har lyst til for wanting to
det-er-existential | det er and det finnes | grammar | A1 | vaere-and-ha | cando.a1.speaking, cando.a1.reading | Saying what exists or is available with det er, det var and det finnes, det being a dummy subject
adjective-agreement-indefinite | Adjective agreement | grammar | A1 | noun-gender-three, plural-patterns | cando.a1.grammar | Adjectives add -t with neuter nouns and -e in the plural, before an indefinite noun and after er; masculine and feminine share one form
possessives-after-noun | Possessives after the noun | grammar | A1 | definite-suffix | cando.a1.speaking, cando.a1.grammar | The everyday spoken order puts the possessive after a definite noun (the car mine); the possessive before the noun is for contrast and formal writing; agreement in gender and number
past-frequent-verbs | Past of the most frequent verbs | grammar | A1 | vaere-and-ha | cando.a1.speaking, cando.a1.online | The past tense of a handful of very frequent verbs learnt as fixed forms (was, had, went, saw, came, did), enough for short posts about what you did
imperative | Imperative | grammar | A1 | infinitive-with-aa | cando.a1.listening, cando.a1.interaction | The imperative is the stem (the infinitive without its -e), softened with bare and da in speech
basic-prepositions | Basic prepositions as chunks | grammar | A1 | - | cando.a1.grammar, cando.a1.mediation | i, på, til, fra, med, om and hos in fixed chunks for times and places, where the choice between i and på must be learnt per noun
coordinating-conjunctions | og, men, eller, for | grammar | A1 | verb-second | cando.a1.writing | Joining words and main clauses with og, men, eller and for, which leave word order unchanged
compound-nouns | Compound nouns | grammar | A1 | noun-gender-three | cando.a1.reading, cando.a1.vocabulary | Compounds are written as one word (writing them apart is a common error that changes meaning); the last part gives gender and plural; the linking -s- and -e-
interrogative-hvilken-and-hva-slags | Which and what kind | grammar | A1 | questions-hv-and-verb-first, noun-gender-three | cando.a1.grammar, cando.a1.interaction | hvilken, hvilket and hvilke agree in gender and number with the noun they ask about; speech often uses hva slags and hva for en, ei or et instead
everyday-vocab | Everyday words | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary, cando.a1.listening | The most frequent words of everyday speech, ranked by the subtitle frequency list (§3), each noun learnt with its gender and plural
numbers-time | Numbers, prices and time | vocabulary | A1 | - | cando.a1.listening, cando.a1.mediation | Numbers in the official tens-first order, prices in kroner, the 24-hour clock, and halv for the half hour before (half three is 2:30), with kvart over and kvart på
ordinals-and-dates | Ordinals and dates | vocabulary | A1 | numbers-time, days-months-seasons | cando.a1.vocabulary, cando.a1.writing | Ordinals første to trettiførste, written with a full stop after the digit; dates said with den plus ordinal plus month and written day first; birth dates on forms
old-counting-order | The older units-first numbers | vocabulary | A1 | numbers-time | cando.a1.listening | The units-before-tens order (one-and-twenty) that the 1951 reform replaced, still heard from older speakers and in some fixed uses; recognised, not produced; recognition only
family-vocab | Family | vocabulary | A1 | noun-gender-three | cando.a1.speaking, cando.a1.vocabulary | Family members, partners (kjæreste), marital status and ages
food-drink-vocab | Food and drink | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary, cando.a1.reading | Foods, drinks and meals as on menus and shopping lists, including the packed lunch and brown cheese
home-vocab | Home | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary, cando.a1.speaking | Rooms, furniture and household objects, with their genders
colors-vocab | Colours | vocabulary | A1 | adjective-agreement-indefinite | cando.a1.vocabulary | Basic colours with their -t and -e forms
body-vocab | Body | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary | Parts of the body, with their plurals
clothing-vocab | Clothes | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary | Everyday clothes, wool layers and rain gear, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.online | Weather words and the impersonal det with weather verbs; small talk about the weather
places-town-vocab | Places in town | vocabulary | A1 | noun-gender-three | cando.a1.vocabulary, cando.a1.reading | Shops, services, stations and places in town as named on signs
directions-vocab | Directions | vocabulary | A1 | imperative | cando.a1.listening, cando.a1.vocabulary | Left, right, straight on and position words inside instructions
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-three | cando.a1.speaking, cando.a1.vocabulary | Job titles (mostly one form for women and men) and no article after være with a job
days-months-seasons | Days, months and seasons | vocabulary | A1 | basic-prepositions | cando.a1.vocabulary, cando.a1.writing | Days, months and seasons written with small letters, with på for days and i for months
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement-indefinite | cando.a1.vocabulary, cando.a1.speaking | The most frequent adjectives, with their -t and -e forms
common-verbs | Common verbs | vocabulary | A1 | present-tense-one-form | cando.a1.vocabulary | The most frequent verbs in speech, with their past forms marked
vowel-inventory | Norwegian vowels | pronunciation | A1 | - | cando.a1.phonology, cando.a1.listening | Nine vowel letters including y, æ, ø and å; u as a central rounded vowel and o often said like u; the diphthongs ei, au and øy
vowel-length-and-double-consonants | Long and short vowels | pronunciation | A1 | vowel-inventory | cando.a1.phonology | Vowel length distinguishes words; a double consonant after a vowel marks it short, but a single consonant does not always mark it long (no final -mm in Bokmål; short function words)
tonal-accents | The two word melodies | pronunciation | A1 | vowel-inventory | cando.a1.listening, cando.a1.phonology | Accent 1 and accent 2, two pitch melodies that separate a few word pairs and give Norwegian its sing-song sound; heard and imitated, never graded
retroflex-clusters | Retroflex sounds | pronunciation | A1 | vowel-inventory | cando.a1.phonology | In Eastern speech r merges with a following t, d, n, l or s into one retroflex sound; rs sounds like sh
sj-and-kj-sounds | The sh-sound and the kj-sound | pronunciation | A1 | sound-spelling-patterns | cando.a1.phonology, cando.a1.reading | The sh-sound spelt sj, skj and sk before i and y, and the kj-sound spelt kj, tj and k before i and y; many younger speakers merge them, which is accepted
sound-spelling-patterns | Spelling and sound | pronunciation | A1 | vowel-inventory | cando.a1.phonology, cando.a1.reading | Silent h before v and j, silent final d after vowels and in -ld and -nd, the silent t in the pronoun det and the definite suffix -et (the article et keeps its t), g before i and y, and -ig
high-frequency-spoken-forms | How the commonest words are said | pronunciation | A1 | sound-spelling-patterns | cando.a1.listening, cando.a1.phonology | The spoken forms of the most frequent words (I, me, you, it, what, not, something, and, to), taught from day one so real speech is recognisable
r-sound | The r | pronunciation | A1 | vowel-inventory | cando.a1.phonology | The tapped r of Eastern speech, with the uvular r of the West and South accepted
word-stress-first-syllable | Word stress | pronunciation | A1 | - | cando.a1.phonology | Stress on the first syllable of native words, unstressed prefixes be- and for-, final stress in many loans
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | sound-spelling-patterns | cando.a1.writing, cando.a1.phonology | Letter names including æ, ø and å, and the symbols needed to spell an email address
question-intonation | Question intonation | pronunciation | A1 | questions-hv-and-verb-first, tonal-accents | cando.a1.phonology, cando.a1.interaction | Questions are marked mainly by word order and tags, not by pitch; melodies differ by dialect, and Eastern phrases end with a phrase-accent rise and little final fall in statements too, so pitch alone is a weak cue
introducing-yourself | Introducing yourself | phrasing | A1 | vaere-and-ha, questions-hv-and-verb-first, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, origin, where you live, age, job and languages, and asking the same of others
likes-and-dislikes | Likes and dislikes | phrasing | A1 | modal-verbs | cando.a1.speaking, cando.a1.online | Saying what you like with liker and gjerne, and what you do not like
everyday-transactions | Shops, cafés and kiosks | phrasing | A1 | numbers-time, modal-verbs, takk-routines | cando.a1.interaction, cando.a1.listening | Ordering, asking prices and paying in a shop, café or kiosk, with card and mobile payment as the norm
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, past-frequent-verbs | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Norwegian forms (name, address, national identity number, postcode)
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, basic-prepositions | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and leave-takings | register | A1 | - | cando.a1.interaction, cando.a1.listening | The everyday hi and its variants, greetings by time of day, how are you, thanks and simple apologies
du-as-default | du with everyone | register | A1 | personal-pronouns | cando.a1.interaction, cando.a1.writing | du and first names with practically everyone, including teachers, doctors and managers; the formal De only recognised in old texts and a few ceremonial uses
takk-routines | Thank-you routines | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | The thanks expected after a meal, for the last time you met and at the end of the day, and their standard answers; Norwegian has no everyday word for please, so kan du and takk do that work
```

### A2 (48 concepts)

```concepts
past-tense-weak | Past tense: weak verbs | grammar | A2 | past-frequent-verbs | cando.a2.grammar, cando.a2.speaking | The regular past patterns (-et or -a, -te, -de, -dde); Bokmål allows both -et and -a in the first group, and both are accepted
past-tense-strong | Past tense: strong and irregular verbs | grammar | A2 | past-tense-weak | cando.a2.grammar | The frequent strong and irregular verbs with a vowel change, learnt in sets ranked by frequency
present-perfect | Present perfect | grammar | A2 | past-tense-weak | cando.a2.grammar, cando.a2.speaking | har plus participle; er as an option with some verbs of movement and change of state, har always accepted
preterite-vs-perfect | Past or perfect | grammar | A2 | present-perfect, past-tense-strong | cando.a2.grammar | The past tense for finished time, the perfect for experience and present relevance, much as in English
future-expressions | Talking about the future | grammar | A2 | modal-verbs | cando.a2.grammar, cando.a2.interaction | The present with a time word as the default future, skal for plans, vil for intentions, and kommer til å for predictions
double-definiteness | Adjectives with "the" | grammar | A2 | adjective-agreement-indefinite, definite-suffix | cando.a2.grammar | den, det or de before an adjective in -e, and the noun keeps its definite ending as well (double definiteness, unlike Danish); frequent exceptions: hele with the definite noun and no front article, neste and forrige with the bare noun, samme often without den, selve with the definite noun
comparative-superlative | Comparing | grammar | A2 | common-adjectives | cando.a2.grammar, cando.a2.speaking | -ere and -est, mer and mest for long adjectives, the frequent irregulars, and enn for than
subordinate-clause-order | Word order in subordinate clauses | grammar | A2 | verb-second, coordinating-conjunctions | cando.a2.grammar, cando.a2.writing | at, fordi, hvis, når and om introduce clauses with subject before verb and no inversion; a fronted clause makes the main clause invert
sentence-adverbial-placement | Where ikke goes | grammar | A2 | subordinate-clause-order, negation-ikke | cando.a2.grammar | ikke, alltid, aldri, også and nok come after the finite verb in main clauses and before it in subordinate clauses
particle-verbs | Particle verbs | grammar | A2 | verb-second | cando.a2.grammar, cando.a2.vocabulary | Verb plus stressed particle with a meaning of its own (getting up, finding out, coming in); the particle after a pronoun object
reflexive-verbs | Reflexive verbs | grammar | A2 | personal-pronouns | cando.a2.grammar | seg and the other reflexive pronouns with verbs that are reflexive in Norwegian (sitting down, looking forward, hurrying)
reflexive-possessive-sin | sin, si, sitt and sine | grammar | A2 | possessives-after-noun, reflexive-verbs | cando.a2.grammar | sin, si, sitt and sine for the subject's own thing in the third person, against hans and hennes for someone else's
s-verbs | Verbs ending in -s | grammar | A2 | present-tense-one-form | cando.a2.grammar, cando.a2.interaction | Frequent verbs that always end in -s (to think as opinion, to exist, to succeed) and the reciprocal meet and see each other; synes vs tror vs mener
demonstratives-spoken | this and that | grammar | A2 | definite-suffix | cando.a2.grammar, cando.a2.interaction | den her, det her, de her and den der with a definite noun in speech; denne, dette and disse mainly in writing
possession-with-til | Possession with -s and til | grammar | A2 | possessives-after-noun | cando.a2.grammar, cando.a2.speaking | -s on names without an apostrophe, and the everyday spoken pattern of the definite noun plus til plus the owner
man-and-indefinite-pronouns | man and indefinite pronouns | grammar | A2 | personal-pronouns | cando.a2.grammar, cando.a2.reading | man as the general subject on signs and in instructions; noen, noe, ingen, alle and alt
adverbs-of-motion-and-place | Home and at home, out and outside | grammar | A2 | basic-prepositions | cando.a2.grammar | Pairs with one form for movement and one for location (home, out, in, up, down)
time-expressions | Ago, for, in | grammar | A2 | basic-prepositions, present-perfect | cando.a2.grammar, cando.a2.speaking | for ... siden for ago, i for duration, om for a time ahead, på for time taken, and siden with the perfect
modal-past-and-polite-forms | Past modals and polite forms | grammar | A2 | modal-verbs | cando.a2.grammar, cando.a2.interaction | kunne, ville, skulle, måtte and burde; could you and I would like as polite requests
relative-clauses-som | Relative clauses | grammar | A2 | subordinate-clause-order | cando.a2.grammar, cando.a2.writing | som for subject and object, left out when it is the object; the preposition at the end; som after a subject question word in an indirect question
progressive-and-habitual | Ongoing and habitual actions | grammar | A2 | present-tense-one-form, infinitive-with-aa | cando.a2.grammar, cando.a2.speaking | There is no progressive verb form: the plain present, holder på med å, or a posture verb plus og (sitter og, står og, ligger og) with both verbs in the same tense mark an ongoing action; pleier å and pleide å mark habits
posture-verbs-for-location | Where things are: står, ligger, sitter | grammar | A2 | det-er-existential, basic-prepositions | cando.a2.grammar, cando.a2.vocabulary | Location is usually stated with står (upright), ligger (flat), sitter (fixed in place) or henger rather than er, for things as well as people, also after det in existential sentences
bare-nouns-without-article | Nouns without an article | grammar | A2 | noun-gender-three, definite-suffix | cando.a2.grammar | No article with jobs, nationality and religion after være and bli, and with possessions and activities named as a type (having a car or a dog, taking the bus); English speakers tend to add en, others leave it out where it is needed
adverbs-from-adjectives | Adverbs from adjectives and degree words | grammar | A2 | adjective-agreement-indefinite | cando.a2.grammar | The neuter -t form of an adjective serves as the adverb of manner, adjectives in -ig stay unchanged; degree words veldig, ganske, litt, altfor and så, with spoken intensifiers recognised
quantity-words | Quantities: mye, mange, litt, få | grammar | A2 | plural-patterns, man-and-indefinite-pronouns | cando.a2.grammar, cando.a2.vocabulary | mye and lite with mass nouns, mange and få with plurals, litt, flere and færre; measure phrases take no word for of (a cup coffee, a kilo apples)
necessity-and-trenger-ikke | Must not and need not | grammar | A2 | modal-verbs | cando.a2.grammar, cando.a2.reading | må ikke means must not (a prohibition), so need not is trenger ikke (å); være nødt til and ha behov for for necessity; lov and ikke lov on signs and in rules
bli-become | bli: become, get, will be | grammar | A2 | vaere-and-ha, past-tense-strong | cando.a2.grammar, cando.a2.speaking | bli (ble, blitt) as a full verb for a change of state and for a future state, against være for a present state; adjectives after bli agree as after være
da-vs-naar | da or når | grammar | A2 | subordinate-clause-order, preterite-vs-perfect | cando.a2.grammar, cando.a2.speaking | da for a single past event, når for repeated events and for the present and future
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary, cando.a2.reading | Shops, quantities, offers, bottle deposits, mobile payment and receipts
travel-transport-vocab | Travel and transport | vocabulary | A2 | basic-prepositions | cando.a2.vocabulary, cando.a2.listening | Trains, buses, trams, ferries and planes, tickets in apps, departures and delays, with announcements
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary, cando.a2.interaction | Illness, symptoms, the regular GP, the pharmacy and calling in sick
daily-routine-vocab | Daily routine | vocabulary | A2 | reflexive-verbs, particle-verbs | cando.a2.vocabulary, cando.a2.speaking | The day's routine with its reflexive and particle verbs
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary, cando.a2.speaking | Hobbies, clubs, skiing, hiking and the cabin, football and going out
describing-people | Describing people | vocabulary | A2 | double-definiteness | cando.a2.vocabulary, cando.a2.speaking | Appearance and character, with adjective forms
feelings-vocab | Feelings | vocabulary | A2 | reflexive-verbs | cando.a2.vocabulary | Feelings and moods, many with reflexive verbs
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | plural-patterns | cando.a2.vocabulary | Mountains, fjords, forests, coast, weather and animals, with their plurals
tonal-accent-patterns | Which words take which melody | pronunciation | A2 | tonal-accents | cando.a2.phonology, cando.a2.listening | The broad patterns of accent 1 and accent 2 in one- and two-syllable words and in compounds; imitation encouraged, not graded
thick-l-recognition | The thick l | pronunciation | A2 | retroflex-clusters | cando.a2.listening | The retroflex flap heard for some l and rd sounds in Eastern and Central speech; recognised, not taught for production
unstressed-e-and-endings | Unstressed endings | pronunciation | A2 | vowel-inventory | cando.a2.phonology, cando.a2.listening | Unstressed e as a weak vowel in endings such as -er, -en, -et and -ene, which carry number and definiteness
everyday-connectors | Everyday connectors | phrasing | A2 | subordinate-clause-order | cando.a2.writing, cando.a2.speaking | og, men, eller, for, fordi, så and da to join simple sentences, keeping track of which change word order
invitations-and-arrangements | Invitations and plans | phrasing | A2 | future-expressions, numbers-time | cando.a2.interaction, cando.a2.online | Inviting, accepting, declining with a reason and agreeing a time and place, with the habit of planning ahead
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, electronic ID logins and confirmation messages
relaying-the-main-point | Passing on the main point | phrasing | A2 | relaying-simple-information, subordinate-clause-order | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement with at-clauses
group-task-language | Working on a task together | phrasing | A2 | modal-past-and-polite-forms | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting, agreeing and dividing up a simple practical task, the way a voluntary work party is organised
telling-what-you-did | Telling what you did | phrasing | A2 | preterite-vs-perfect, everyday-connectors, da-vs-naar | cando.a2.speaking, cando.a2.writing | A short series of past events about the weekend, a trip or work, with simple time words
polite-requests | Polite requests | register | A2 | modal-past-and-polite-forms, softening-with-da-and-bare | cando.a2.interaction | Requests softened with past modals, gjerne and a question form instead of a bare imperative
informal-messages | Informal messages | register | A2 | simple-online-posts | cando.a2.writing, cando.a2.online | Short chats and thank-you notes to friends: openings, closings, common abbreviations and emoji conventions
softening-with-da-and-bare | Softening with da and bare | register | A2 | imperative | cando.a2.interaction, cando.a2.listening | Sentence-final da and the word bare, which make requests, questions and encouragement friendly; their tone depends on intonation
```

### B1 (41 concepts)

```concepts
s-passive | The s-passive | grammar | B1 | present-tense-one-form | cando.b1.grammar, cando.b1.reading | Passive with -s on the infinitive and present for rules, instructions and general statements, as on signs and in recipes
bli-passive | The bli-passive | grammar | B1 | present-perfect, s-passive | cando.b1.grammar | bli or ble plus participle for events and the past; av for the agent
pluperfect | Past perfect | grammar | B1 | present-perfect | cando.b1.grammar, cando.b1.speaking | hadde plus participle for an earlier past, especially with etter at
indirect-questions-and-speech | Reported questions and speech | grammar | B1 | subordinate-clause-order, questions-hv-and-verb-first | cando.b1.grammar, cando.b1.mediation | om for yes/no questions and question words for open ones, with subordinate word order; tense backshift in reported speech
hypothetical-conditionals | If I were | grammar | B1 | modal-past-and-polite-forms, subordinate-clause-order | cando.b1.grammar, cando.b1.speaking | hvis plus past tense with ville or skulle plus infinitive for unreal present conditions; hvis bare for wishes
temporal-conjunctions | Time clauses | grammar | B1 | da-vs-naar, pluperfect | cando.b1.grammar, cando.b1.writing | før, etter at, mens, til, siden and så snart, with the tense sequence etter at requires
causal-concessive-result | Reasons, concession and results | grammar | B1 | subordinate-clause-order | cando.b1.grammar | fordi, siden for known reasons, selv om for concession and så for results
connector-adverbs-and-inversion | Connector adverbs | grammar | B1 | verb-second, everyday-connectors | cando.b1.grammar, cando.b1.writing | derfor, likevel, ellers, dessuten and så take the first position, so the verb follows them directly
infinitive-clauses-and-purpose | Infinitive clauses and purpose | grammar | B1 | infinitive-with-aa | cando.b1.grammar | å plus infinitive after verbs, adjectives and nouns; for å for purpose; uten å and i stedet for å
object-shift | Where pronoun objects go | grammar | B1 | sentence-adverbial-placement | cando.b1.grammar | An unstressed pronoun object moves before ikke in a simple tense, but not with an auxiliary or in a subordinate clause
cleft-sentences | det er ... som | grammar | B1 | relative-clauses-som | cando.b1.grammar, cando.b1.listening | Highlighting one part with det er ... som, very frequent in speech, including in questions
dummy-det | det as a placeholder | grammar | B1 | det-er-existential | cando.b1.grammar | det for weather, time and distance, and as a placeholder for an at-clause or infinitive that follows
adjective-irregularities | Irregular adjectives | grammar | B1 | double-definiteness | cando.b1.grammar | The forms of small and other (with a feminine form), adjectives in -sk and -ig, indeclinable adjectives and the pattern of gammel and gamle
la-and-faa-constructions | la and få | grammar | B1 | modal-verbs | cando.b1.grammar | la for letting and having something done; få for getting, managing and being allowed to
prepositional-verbs-and-adjectives | Fixed prepositions after verbs and adjectives | grammar | B1 | basic-prepositions, particle-verbs | cando.b1.grammar, cando.b1.vocabulary | The preposition a verb or adjective requires, learnt with it (glad i, redd for, interessert i, flink til, tenke på, vente på, høre på, enig med and enig i); the choice rarely matches the learner's language
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary, cando.b1.speaking | Jobs, workplaces, applications, unions, sick leave, school types and education
technology-internet-vocab | Technology and the internet | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.online | Devices, apps, accounts and digital public services, with English loans and their Norwegian gender
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary, cando.b1.reading | Renting, buying, housing cooperatives, deposits, utilities, viewings and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | Registering an address, the national identity number, tax returns and the welfare office
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language
particle-verb-meanings | Particle verb meanings | vocabulary | B1 | particle-verbs | cando.b1.vocabulary, cando.b1.listening | The recurring meanings of opp, ut, inn, ned, av, over and til across verbs, to guess unknown particle verbs
confusable-verbs | Verbs learners confuse | vocabulary | B1 | past-tense-strong, posture-verbs-for-location | cando.b1.vocabulary, cando.b1.speaking | vite, kjenne and kunne for three kinds of knowing; ligge and legge, sitte and sette (being in a position vs putting); gå on foot vs kjøre and dra by vehicle or for leaving; låne for both borrow and lend; hente, ta med and bringe
sentence-stress-and-rhythm | Sentence stress and rhythm | pronunciation | B1 | word-stress-first-syllable, unstressed-e-and-endings | cando.b1.phonology | Stress-timed rhythm, the main accent on new information, and weak forms of pronouns and auxiliaries
connected-speech-reductions | Connected speech | pronunciation | B1 | high-frequency-spoken-forms | cando.b1.listening | Recognising the reductions of fast speech (dropped endings, merged words); recognition only, nothing graded in production
dialect-melodies | Regional melodies | pronunciation | B1 | tonal-accent-patterns, question-intonation | cando.b1.listening, cando.b1.phonology | The low-tone word melodies of the East and the high-tone melodies of the West and North; a rise at the end of a phrase belongs to the dialect's melody (Eastern statements end with one too), so it is not read as a question
spoken-fillers | Spoken fillers and tags | phrasing | B1 | - | cando.b1.interaction | Hesitation sounds, the tags ikke sant and eller and other fillers that buy time and invite agreement
idioms | Everyday idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | High-frequency idioms from conversation, taught as units with their register
sequencing-a-story | Telling a story in order | phrasing | B1 | temporal-conjunctions, telling-what-you-did | cando.b1.speaking, cando.b1.writing | Telling a story or film plot in order with time clauses and sequencing words
expressing-opinion | Giving an opinion | phrasing | B1 | s-verbs, subordinate-clause-order | cando.b1.speaking, cando.b1.interaction | Giving and asking for opinions with brief reasons, choosing between think, believe and mean
cause-and-consequence | Cause and consequence | phrasing | B1 | causal-concessive-result, connector-adverbs-and-inversion | cando.b1.speaking, cando.b1.writing | Reasons and results with the right word order for each connector
complaints-and-problems | Complaints and problems | phrasing | B1 | hypothetical-conditionals, indirect-questions-and-speech | cando.b1.interaction | Explaining a problem, complaining calmly and asking for a solution in shops, offices and rented flats
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | hypothetical-conditionals, infinitive-clauses-and-purpose | cando.b1.speaking | Hopes, plans and wishes with infinitive clauses, conditionals and the future
online-comments-and-replies | Comments and replies online | phrasing | B1 | expressing-opinion | cando.b1.online | Commenting on posts and replying about experiences and impressions, and asking for clarification
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the information in a clear, short text on a familiar subject
checking-understanding | Checking understanding | phrasing | B1 | indirect-questions-and-speech | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for repetition and confirming details
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point | cando.b1.mediation | Relaying the main sense of what one person says to another in everyday situations
modal-particles | Modal particles | phrasing | B1 | softening-with-da-and-bare, sentence-adverbial-placement | cando.b1.interaction, cando.b1.listening | The attitude words jo, vel, nok, da, altså, liksom and bare: their place in the sentence and what each adds
formal-register | Formal register | register | B1 | du-as-default, modal-past-and-polite-forms | cando.b1.writing | Formal emails and letters: salutations, closings and the conventions of official correspondence, which in Norway still use du and first names
spoken-vs-written-norwegian | Spoken and written Norwegian | register | B1 | high-frequency-spoken-forms, possession-with-til | cando.b1.listening, cando.b1.reading | There is no official spoken standard; Bokmål is written and everyone speaks a dialect or regional standard; the gaps between the written forms and Eastern speech; recognition only
dialect-recognition | Recognising the main dialects | register | B1 | spoken-vs-written-norwegian, dialect-melodies | cando.b1.listening | The main dialect areas (East, West, Trøndelag, North) recognised by a few markers (the word for I, the r, the melody); dialects are normal on TV, at work and in school; recognition only
nynorsk-recognition | Reading Nynorsk | register | B1 | spoken-vs-written-norwegian | cando.b1.reading | Recognising the other written standard on NRK, in public life and in Western media: its main spelling and form differences from Bokmål; never required in production; recognition only
```

### B2 (34 concepts)

```concepts
passive-choice | Choosing a passive | grammar | B2 | s-passive, bli-passive | cando.b2.grammar, cando.b2.writing | s-passive for rules and general statements, bli-passive for events; har blitt in the perfect; modal plus passive infinitive
participles-as-adjectives | Participles as adjectives | grammar | B2 | double-definiteness, present-perfect | cando.b2.grammar, cando.b2.reading | Present participles in -ende and past participles before nouns with adjective endings
past-conditional | Unreal past | grammar | B2 | hypothetical-conditionals, pluperfect | cando.b2.grammar | hvis plus past perfect with ville ha plus participle, and the spoken shortcut with hadde in both halves
verb-first-conditionals | Conditions without hvis | grammar | B2 | past-conditional | cando.b2.grammar, cando.b2.reading | Conditional clauses with the verb first, common in writing and formal speech
nominalisation | Nominal style | grammar | B2 | compound-nouns | cando.b2.grammar, cando.b2.reading | Nouns from verbs and adjectives (-ing, -else, -het) and the nominal style of news and reports
modal-perfect-hearsay | Hearsay and inference with modals | grammar | B2 | present-perfect, modal-past-and-polite-forms | cando.b2.grammar, cando.b2.listening | skal ha plus participle for reports and rumour, må ha for inference, kan ha for possibility; frequent in news
advanced-relatives | Advanced relative clauses | grammar | B2 | relative-clauses-som | cando.b2.grammar, cando.b2.writing | hvis, noe som referring to a whole clause, hvor, and preposition plus relative in formal writing
group-genitive | The group genitive | grammar | B2 | possession-with-til | cando.b2.grammar | The -s at the end of a whole noun phrase, and til or av plus noun as the alternatives
particle-vs-prefix-verbs | Particle and prefix verbs | grammar | B2 | particle-verbs | cando.b2.grammar, cando.b2.vocabulary | Pairs where the particle verb is literal and the prefixed verb is figurative or formal
topicalisation-and-fronting | What goes first | grammar | B2 | connector-adverbs-and-inversion, object-shift | cando.b2.grammar, cando.b2.speaking | Choosing the first position for topic, contrast and linking; fronted objects and clauses
bokmaal-optional-forms | Bokmål's optional forms | grammar | B2 | past-tense-weak, noun-gender-three | cando.b2.writing, cando.b2.reading | The official choices within Bokmål (feminine or masculine forms, -a or -et past, pairs of radical and conservative spellings) and keeping one's choices consistent in a text
future-perfect | Future perfect | grammar | B2 | future-expressions, present-perfect | cando.b2.grammar, cando.b2.writing | vil ha, skal ha and kommer til å ha plus participle for what will be done by a given time; in speech the present perfect with a time word is the usual choice
aspectual-periphrases | Phase and aspect periphrases | grammar | B2 | progressive-and-habitual, participles-as-adjectives | cando.b2.grammar, cando.b2.reading | Phase and aspect periphrases: være i ferd med å (in the process of, about to), holde på å (nearly, about to) against holde på med å (busy doing), bli plus present participle (bli sittende) and komme plus present participle of motion (komme gående); recognised first, then produced
news-and-media-vocab | News and media | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary, cando.b2.listening | Broadcast and press vocabulary, including the public broadcaster and the wording of news reports
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | The Storting, government, counties and municipalities, parties, elections, the welfare state and Sámi institutions
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, the labour market, oil and the sovereign wealth fund, finance and trade
science-environment-vocab | Science and environment | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Climate, hydropower, electric cars, fisheries and health research in the news
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Literature, film, series, music and reviews
word-building | Word building | vocabulary | B2 | compound-nouns, particle-verb-meanings | cando.b2.vocabulary | Prefixes, suffixes and multi-part compounds, to understand and form words never seen before
contrastive-focus-accent | Contrastive stress | pronunciation | B2 | sentence-stress-and-rhythm | cando.b2.phonology | Moving the main stress to contrast or correct
tonal-accent-in-production | Word melodies in your own speech | pronunciation | B2 | tonal-accent-patterns | cando.b2.phonology | Producing accent 1 and accent 2 in frequent words, with feedback only; never marked wrong, since the melodies differ by dialect
argument-connectors | Argument connectors | phrasing | B2 | connector-adverbs-and-inversion | cando.b2.writing, cando.b2.speaking | Connectors for adding, contrasting, conceding and concluding, with their word-order effects
concession-and-opposition | Concession and opposition | phrasing | B2 | causal-concessive-result | cando.b2.speaking, cando.b2.writing | Conceding a point and setting out the opposite
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, building on others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | modal-particles, modal-perfect-hearsay | cando.b2.speaking, cando.b2.interaction | Softening claims with modals, nok, vel and probability adverbs
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking contributions to others' in online group work and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion, hedging-and-nuance | cando.b2.interaction | Disagreeing in a consensus-minded culture: direct about facts, careful about people, often through a question
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction | Saying it another way, clarifying and correcting yourself
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, indirect-questions-and-speech | cando.b2.mediation | Passing on detailed information and arguments from complex texts in your field
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding an argument and weighing pros and cons
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | particle-verbs | cando.b2.vocabulary | Fixed verb-noun pairs of everyday and written Norwegian
professional-writing-register | Professional writing | register | B2 | formal-register, nominalisation | cando.b2.writing | Reports, applications and work emails in the plain, friendly style that public guidance recommends
everyday-colloquial-norwegian | Colloquial Norwegian | register | B2 | spoken-vs-written-norwegian, connected-speech-reductions | cando.b2.listening, cando.b2.interaction | Colloquial forms heard in series and conversation: slang, chat spellings that follow the dialect, and everyday swearing
english-in-norwegian | English in Norwegian | register | B2 | technology-internet-vocab | cando.b2.listening, cando.b2.vocabulary | English loans and code-mixing at work, online and in youth speech; their Norwegian pronunciation and gender; when Norwegians switch to English with learners
```

### C1 (28 concepts)

```concepts
participial-constructions | Participial constructions | grammar | C1 | participles-as-adjectives | cando.c1.grammar, cando.c1.reading | Long attributive participle phrases and other compressed constructions of formal writing
subject-and-verb-ellipsis | Dropped subjects and verbs | grammar | C1 | topicalisation-and-fronting | cando.c1.grammar, cando.c1.listening | Omitted subjects and auxiliaries in casual speech and messages, understood and used appropriately
fixed-subjunctive-forms | Fixed subjunctive forms | grammar | C1 | imperative | cando.c1.grammar | Old subjunctive forms surviving in wishes, blessings and set phrases
complex-sentence-architecture | Complex sentences | grammar | C1 | topicalisation-and-fronting, advanced-relatives | cando.c1.writing, cando.c1.grammar | Long written sentences with several embedded clauses, kept readable with fronting and the field model
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | The general academic vocabulary of reports, essays and lectures
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Common proverbs, quotations, song lines and cultural references natives allude to
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Near-synonyms and their differences in meaning, register and collocation
colloquial-lexicon | Colloquial vocabulary | vocabulary | C1 | everyday-colloquial-norwegian | cando.c1.vocabulary, cando.c1.listening | Informal and slang words from films, series and youth speech, with regional and generational colouring
expressive-intonation | Expressive intonation | pronunciation | C1 | contrastive-focus-accent, dialect-melodies | cando.c1.phonology | Intonation for surprise, irony, impatience and emphasis
regional-pronunciation | Regional pronunciation | pronunciation | C1 | dialect-melodies, retroflex-clusters | cando.c1.listening, cando.c1.phonology | Following the main dialects at natural speed: dropped final vowels in Trøndelag, palatalised consonants in the North and Centre, the uvular r of the West and South
modal-particle-combinations | Particle combinations | phrasing | C1 | modal-particles | cando.c1.interaction | Combinations of particles, stressed vs unstressed uses and the fine attitudes they signal
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument, polite-disagreement | cando.c1.speaking, cando.c1.interaction | Arguing a case at length, anticipating objections and persuading
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining Norwegian cultural references to people who do not share them
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, modal-particles | cando.c1.interaction | Natural use of idioms, particles and fixed expressions without searching for words
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation, modal-particles | cando.c1.listening, cando.c1.online | Recognising and using dry irony and understatement in speech and writing
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions, summarising and weighing viewpoints
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote with timing and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, compound-nouns | cando.c1.listening | Puns, dialect humour and the styles of Norwegian comedy and satire
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, topicalisation-and-fronting | cando.c1.writing | Linking a long text with reference words, connectors and the first position of each sentence
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-norwegian | cando.c1.interaction, cando.c1.online | Moving smoothly between formal, neutral and informal Norwegian as the situation changes
online-tone-and-register | Online tone | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone to platform and audience online, including dialect spellings in informal writing
strong-language-awareness | Strong language | register | C1 | colloquial-lexicon | cando.c1.listening | Recognising swearing, insults and taboo words and how strong each is; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | participles-as-adjectives, nominalisation | cando.c1.reading | The conventions of literary prose and quality journalism, in both written standards
multiethnolect-awareness | Urban multiethnolect | register | C1 | dialect-recognition | cando.c1.listening | Recognising the multiethnolect of younger Oslo speakers, its loanwords and word order, and the public debate around it, without producing it; recognition only
scandinavian-neighbour-languages | Reading and hearing Danish and Swedish | register | C1 | spoken-vs-written-norwegian | cando.c1.mediation, cando.c1.listening | Following Swedish (easy to hear) and Danish (easy to read, harder to hear) as Norwegians do; recognition only
officialese-and-plain-language | Official letters | register | C1 | everyday-admin-vocab, nominalisation | cando.c1.reading, cando.c1.mediation | Reading letters from authorities, contracts and notices, and explaining them in plain Norwegian
nynorsk-reading-fluency | Reading Nynorsk fluently | register | C1 | nynorsk-recognition | cando.c1.reading | Reading Nynorsk news, literature and official texts at the same speed as Bokmål; recognition only
```

### C2 (16 concepts)

```concepts
older-norms-and-riksmaal | Older and conservative written norms | grammar | C2 | bokmaal-optional-forms | cando.c2.reading | Dano-Norwegian texts before the twentieth-century reforms, the conservative riksmål norm still used by some writers, and the spellings each reform changed; recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | complex-sentence-architecture | cando.c2.grammar, cando.c2.writing | Marked word orders for rhythm and emphasis, and information structure across long sentences
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including loaded words in public debate and the language-form debate
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words from literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Full control of stress, word melody, rhythm and intonation to signal fine distinctions
regional-accents | Regional accents | pronunciation | C2 | regional-pronunciation, multiethnolect-awareness | cando.c2.listening | Following any dialect at natural speed, including strongly local ones
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.interaction, cando.c2.reading | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement, central to Norwegian meeting culture
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant, understatement and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, modal-particle-combinations | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with modifiers, particles and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair | phrasing | C2 | reformulating | cando.c2.speaking, cando.c2.interaction | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | dialect-recognition, register-switching | cando.c2.listening, cando.c2.mediation | What dialect, written standard and sociolect signal in Norway, and why dialect loyalty is valued
institutional-and-diplomatic-register | Institutional register | register | C2 | officialese-and-plain-language, professional-writing-register | cando.c2.writing | The register of institutions, the courts and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Norwegian and other communities, explaining norms of equality, informality and modesty
```

