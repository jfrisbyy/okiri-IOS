# Tagalog / Filipino (tl): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Tagalog needs: the
ang/ng/sa marker system, verb focus and aspect, second-position clitics, the linker, the
particles and the respect system. It is not a translation of the French map. Claude drafted
it from reference grammars and general knowledge. No native speaker or Filipino linguist has
reviewed it, and it says so concept by concept.

**Revision (9 Dec 2026, session 8).** Completeness check against
`docs/curriculum/notes/README.md` §5 (teaching notes in `docs/curriculum/notes/tl.md`). AI
only: no native speaker reviewed it, and none is promised.
- **Added (13):** at A2 `reflexive-sarili` (G3), `negative-indefinites-tl` (G9),
  `quantifiers-tl` (G14), `spatial-nouns-motion-tl` (G15), `time-frequency-tl` (G16),
  `religion-and-fiesta-vocab-tl` (V4), `interjections-tl` (G27, V4) and
  `hyphen-and-loan-spelling` (S1); at B1 `epistemic-baka-siguro` (G12), `time-clauses-tl`
  (G16, G18), `complement-clauses-tl` (G20) and `reduplication-tl` (G26); at B2
  `ellipsis-and-reference-tl` (G28). 202 → 215 concepts (A2 43 → 51, B1 39 → 43, B2 27 → 28).
- **Re-levelled:** none. **Renamed or removed:** none.
- **Example column:** 23 entries that were Tagalog sentences or sentence-like chunks were
  replaced with labels (markers, particles, affixes, citation forms or a named frame), per
  `can-do.md` §3. Descriptions are unchanged.
- `python3 docs/curriculum/validate.py docs/curriculum/tl.md` passes after the revision.

**Resolver revision (9 Dec 2026, session 8).** Two independent AI reviews and their resolution
are in `docs/curriculum/reviews/tl.md`. AI only: no native speaker checked any of it.
- **Added (2), A2 grammar:** `stative-naka` (review A5) and `manner-demonstratives-tl`
  (review A6). 215 → 217 concepts (A2 51 → 53; grammar 86 → 88; 199 count for level-up).
- **Re-described:** `pseudo-verbs-gusto` (actor form of *puwede* and *dapat*), `imperatives-tl`
  (*mo/ninyo* with object focus), `enclitic-order`, `ng-pronouns` and `inclusive-exclusive-we`
  (*kita*), `demonstratives-tl` (*nandito* series), `question-words-tl` (*kanino*, *gaano*),
  `nakaka-adjectives` and `formal-register` (formal and spoken reduplication), `nang-vs-ng`,
  `paki-requests` (with *pa-*; display name changed, id kept), `deep-affixation-recognition`,
  `fine-modification`, `self-repair-and-restructuring`, `connected-speech-reductions`, and five
  descriptions rewritten as labels (`ang-clefts`, `checking-understanding`,
  `indirect-refusals-hiya`, `hopes-plans-ambitions`, `verb-noun-collocations`).
- **Prerequisites changed:** `yes-no-questions-ba`, `basic-particles` and `paki-requests` no
  longer wait on clitic placement or full aspect morphology; `pseudo-verbs-gusto` needs only
  `ng-pronouns`; `question-intonation` needs only `five-vowels-tl`; no non-pronunciation
  concept depends on a pronunciation concept any more (`informal-messages`,
  `reported-speech-daw`, `irony-and-understatement`); `negation-hindi-huwag` now needs
  `existential-may-wala`.
- **Can-dos:** `cando.c2.grammar` is now also served by the productive `fine-modification`
  and `self-repair-and-restructuring`.
- **Order:** `weather-vocab` now comes before `nature-and-animals-vocab`, its dependent.
- **Re-levelled, renamed or removed:** none. `validate.py` passes (217 concepts).

**Migration to the shared standard (9 Dec 2026, session 8).** The language files were moved
from the interim format (`docs/curriculum/notes/README.md`) to `docs/languages/STANDARD.md`:
this map gained a `## Completeness checklist` coverage block (STANDARD §3.4), built from the
interim notes' completeness table (old §1); the notes are now one entry per concept
(`docs/curriculum/notes/tl.md`); the pronunciation notes are `docs/curriculum/phonology/tl.md`;
the frequency plan is `docs/curriculum/frequency/tl.md`; and the review file follows STANDARD
§2.6. **No concept was added, renamed, removed or re-levelled** (217 concepts). The frequency
plan's primary source changed from filtered FineWeb-2 (ODC-By 1.0, outside the STANDARD licence
set) to FLEURS `fil_ph`, which matches this map's "Vocabulary targets" section and the brief.
Every former open item is now a judgement call below (calls 12–22). AI only: no native speaker
checked any of it.

**Launch level.** The owner decided on 8 December 2026 that Tagalog launches at full launch
level, with no beta label and content as immersive as French or Spanish. Nothing in this map
is labelled beta. Where the speech stack routes differently from Spanish, see
`docs/languages/tl.md`. The main difference is pronunciation feedback, which has no vendor
scorer for Filipino.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources;
  "[V, secondary]" means checked through a secondary summary (for example Wikipedia's account
  of the KWF rules), not the primary text.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Tagalog example form in this file is [I]** and needs native verification. The forms
  are kept minimal: single words, morphemes and two- or three-word chunks, never invented
  dialogue presented as authoritative. In line with `can-do.md` §3, morphemes, markers and
  particles appear as labels.

---

## Dialect, orthography and the Taglish decision

**Variety taught: Manila Tagalog-based Filipino as it is spoken.** This is the everyday speech
of Metro Manila, which is also the speech of national TV, radio and most YouTube creators
[I]. "Filipino" is the constitutional name of the national language and "Tagalog" the name
of the language it is built on. The two are the same spoken system for teaching purposes
[I]. Okiri says "Tagalog" in marketing, where learners search for it ("learn tagalog" is the
measured query in `language-opportunity-research.md`), and "Tagalog (Filipino)" in the
language picker *(judgement)*.

**Accepted for recognition, not taught for production:**
- **Southern Tagalog** (Batangas, Quezon) and Bulacan features: particles and intonation from
  C2 (`regional-tagalog-recognition`, `regional-accents`). In listening they appear from B1
  in feed clips without penalty.
- **Tagalog spoken by first-language speakers of other Philippine languages** (Cebuano,
  Ilocano, Hiligaynon, Kapampangan): accents in the feed from B1, named at C2
  (`regional-accents`).
- **Deep or purist Tagalog** (*malalim na Tagalog*): recognition only, at C1
  (`deep-tagalog-lexicon`).

**Orthography: the KWF rules.** Okiri follows the Komisyon sa Wikang Filipino's
*Ortograpiyang Pambansa* and the *Manwal sa Masinop na Pagsulat*. Sources date the rules 2013
or 2014 [V, secondary; the date varies by source]. What the rules mean for Okiri:
- **Alphabet.** The 28-letter alphabet in use since 1987, with ñ and ng [V, secondary].
- **Accent marks.** Optional, so Okiri writes without them. The pronunciation card shows
  stress and the glottal stop separately (`stress-and-accent-marks`). The article says the marks
  are optional, used mainly to show pronunciation or tell homophones apart, and everyday writing omits them [V Wikipedia Filipino orthography, en.wikipedia.org/wiki/Filipino_orthography, read 2026-12-09].
- **ng and nang.** The marker *ng* and the word *nang* are spelled differently
  (`nang-vs-ng`) [V, secondary]. The grader accepts *ng* for *nang* in chat-style answers at
  A1–A2 and flags it from B1.
- **Loanwords.** Under the rules, new loans may keep their original spelling [V, secondary].
  Okiri writes English words in English spelling inside Taglish (*nag-text*), as natives do,
  and accepts common respellings.
- **Older spellings.** Pre-1987 spellings are recognition only (`archaic-literary-forms`).
- **Grading.** At every level, the grader accepts the common variant spellings of real chat:
  *'yung*/*yung*, *kasi*/*kase* and *po*/*pô* [I].

**Taglish: taught as a real register, with these rules** *(judgement)*:
1. **Frequency decides.** Real Manila video mixes English into Tagalog sentences constantly
   (Bautista 2004 describes Taglish as a mode of discourse in its own right [I]). Where
   natives normally say a thing in English, Okiri teaches it that way:
   - big numbers, years and phone numbers;
   - technology and work words;
   - many adjectives of approval and disapproval.
   Concepts that natives rarely produce are marked **recognition only**
   (§ Proving content and grading).
2. **Tagalog grammar carries the sentence.** What Okiri teaches is the frame: markers, focus,
   aspect, clitics and particles. English content words go into that frame
   (`english-words-tagalog-grammar`, A2). The learner is never required to insert English, and
   pure Tagalog is never marked wrong.
3. **Register is taught explicitly.**
   - A1, `taglish-everyday-register`: mixing is normal.
   - B1, `taglish-register-choice`: where it fits and where formal Filipino is expected.
   - B2, `taglish-social-varieties`: conyo and other social styles, recognition only.
   - C1, `register-switching`.
   - C2, `social-meaning-of-variation`.
4. **Captions and grading.** Feed captions keep English spans as spoken and tag them as
   English spans (`launch-languages.md` §2.5 span detection). Tap-to-learn targets Tagalog
   words; English spans are not counted as vocabulary to learn.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).
**Heritage learners are the core audience.** The opportunity research counts 1.72M US home
speakers of Tagalog and 4.44M Filipino Americans [V-doc: `language-opportunity-research.md`
S6, S10]. Most heritage learners understand a great deal, speak some, and lack focus control,
particles, *po* in production, and the confidence to answer in Tagalog. They should place in
through a level check rather than start at A1 (judgement call 8). Kiri's tone with them must
be encouraging and never corrective about "not speaking properly" (`docs/languages/tl.md`,
cultural notes).

**Reference descriptions.** No CEFR reference description exists for Tagalog or Filipino that
I know of: there is no *Plan curricular* or *Profile* [I]. The ordering rests on:
- **S&O72:** Schachter, P. & Otanes, F. T., *Tagalog Reference Grammar*, University of
  California Press, 1972. Bibliographic details checked [V Glottolog, glottolog.org/resource/reference/id/117594, read 2026-12-09: University of California Press, Berkeley and Los Angeles, 1972, x+566 pp., reprint 1983]. Chapter numbers cited here are
  from memory [I].
- **K93:** Kroeger, P., *Phrase Structure and Grammatical Relations in Tagalog* (CSLI, 1993),
  on focus, clitic placement and relativisation [I].
- **H05:** Himmelmann, N., "Tagalog", in Adelaar & Himmelmann (eds.), *The Austronesian
  Languages of Asia and Madagascar* (Routledge, 2005) [V Wikipedia Tagalog phonology reference list, en.wikipedia.org/wiki/Tagalog_phonology, read 2026-12-09: author, year, chapter and Routledge listed; pages not checked].
- **Rubino:** Rubino, C., *Tagalog-English/English-Tagalog Dictionary* (Hippocrene) [I].
- **Bau04:** Bautista, M. L. S. (2004), "Tagalog-English code switching as a mode of
  discourse", *Asia Pacific Education Review* 5(2) [I].
- **KWF 2014:** the Komisyon sa Wikang Filipino's *Ortograpiyang Pambansa* and *Manwal sa
  Masinop na Pagsulat*, checked through Wikipedia [V, secondary]; the KWF library
  catalogue entry was only seen in search results [I].
- **University course order:** US university Filipino/Tagalog programs (for example Hawai'i,
  UC Berkeley, UCLA) and the ACTFL guidelines they teach to, for the A1–B1 order [I].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 29 | 21 | 9 | 3 | 2 | 88 |
| Vocabulary | 14 | 13 | 6 | 6 | 5 | 2 | 46 |
| Pronunciation | 8 | 4 | 2 | 1 | 1 | 2 | 18 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 2 | 3 | 2 | 4 | 3 | 18 |
| **All concepts** | 55 | 53 | 43 | 28 | 22 | 16 | 217 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 49 | 41 | 27 | 21 | 14 | 199 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets with *po*, introduces self, buys at a store, rides a jeepney, asks *magkano*, with help | Uses object focus for definite things, talks about the past and plans, mixes English words into Tagalog grammar like natives | Independent on familiar topics: picks the right focus, tells stories, uses particles, follows talk radio and vlogs | Follows TV news and teleserye, argues, handles formal Filipino and Taglish register choices | Fluent: comedy, *hugot*, slang recognition, formal essays, register switching | Understands everything, including regional Tagalog and literary forms; mediates between the Philippines, the diaspora and outsiders |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Learner-directed Tagalog, kids' songs and cartoons, slow cooking and family vlogs with strong visuals | Vlogs, cooking, simple interviews, ads, OPM ballads with lyrics | Talk shows, radio *teleradyo*, celebrity interviews, slow TV news | Primetime news (*24 Oras*, *TV Patrol*), teleserye, films, podcasts | Fast comedy, noontime shows, Twitch-style streams, rap and hip-hop lyrics, satire | Anything: provincial radio, literature readings, Senate hearings, wordplay-heavy comedy |

**Total:** 217 concepts (202 before the 9 December revision, 215 after the author's pass,
217 after the resolver's). Grammar is front-loaded:
- **A1–B1** carry markers, focus, aspect, clitics and particles.
- **B2 and up** lean on register, Taglish control and phrasing, as in the Haitian Creole and
  Swahili maps *(judgement)*.

**Shared ids moved or added.**
- **Moved to A2:** `weather-vocab` and `clothing-vocab`. This keeps A1 near 55 while the
  marker and focus system gets room *(judgement)*.
- **Kept, with a narrower job:** `question-intonation`. Intonation alone marks yes/no
  questions when *ba* is dropped [I].
- **Tagalog-specific additions:**
  - `three-number-systems`;
  - `taglish-everyday-register`, `taglish-register-choice` and `taglish-social-varieties`;
  - `po-opo-respect` and `kinship-address-terms`;
  - `cultural-values-vocab`;
  - `indirect-refusals-hiya`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the *sari-sari* store, the market, a jeepney or tricycle, the mall, church;
- money: prices in pesos;
- people: addressing strangers as *Ate*, *Kuya*, *Tita*.

- Grammar (24): `predicate-first-order`, `ang-topic-marker`, `ng-marker`, `sa-marker`, `personal-name-markers`, `ang-pronouns`, `inclusive-exclusive-we`, `ng-pronouns`, `sa-pronouns`, `linker-na-ng`, `ma-adjectives`, `ang-exclamatives`, `demonstratives-tl`, `existential-may-wala`, `negation-hindi-huwag`, `clitic-pronoun-position`, `um-verbs-aspect`, `mag-verbs-aspect`, `pseudo-verbs-gusto`, `yes-no-questions-ba`, `question-words-tl`, `basic-particles`, `paki-requests`, `imperatives-tl`.
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`, `three-number-systems`.
- Pronunciation (8): `five-vowels-tl`, `glottal-stop`, `ng-velar-nasal`, `stress-and-accent-marks`, `tapped-r-and-plain-stops`, `spelling-ng-mga`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `po-opo-respect`, `kinship-address-terms`, `taglish-everyday-register`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `predicate-first-order` | grammar | The basic order: the predicate (a noun, adjective or verb) comes first and the ang-phrase it is about follows; there is no verb to be | frame: predicate + topic (label) | — | S&O72 ch. 2 [I]; K93 [I] |
| `ang-topic-marker` | grammar | Ang marks the noun the sentence is about (the topic, usually definite); mga before a noun marks plural | *ang bata*, *ang mga bata* [I] | `predicate-first-order` | S&O72 ch. 2 [I] |
| `ng-marker` | grammar | The marker ng (written ng, said nang) for possessors and for non-topic actors and objects, which are often indefinite | *bahay ng lola* [I] | `ang-topic-marker` | S&O72 ch. 2 [I]; H05 [I] |
| `sa-marker` | grammar | Sa for place, direction, recipient and definite non-topic objects; nasa and nasaan for where something or someone is | *sa palengke*, *nasa kusina* [I] | `ang-topic-marker` | S&O72 ch. 2 [I] |
| `personal-name-markers` | grammar | The markers used with personal names: si (topic), ni (possessor or actor), kay (sa-type), and plural sina, nina, kina | *si Ana*, *kay Ana* [I] | `ang-topic-marker`, `ng-marker`, `sa-marker` | S&O72 ch. 2 [I] |
| `ang-pronouns` | grammar | Ako, ka or ikaw, siya, kami, tayo, kayo, sila: the topic pronouns, with ka after the predicate and ikaw at the start; siya for he and she alike | — | `predicate-first-order` | S&O72 ch. 3 [I] |
| `inclusive-exclusive-we` | grammar | Two words for we: tayo includes the listener and kami excludes them, with the matching natin and namin; kita as the dual you and I is rare and for recognition only (the common kita is the ko plus ka form under ng-pronouns) | — | `ang-pronouns` | S&O72 ch. 3 [I] |
| `ng-pronouns` | grammar | Ko, mo, niya, namin, natin, ninyo, nila: possessors after the noun and non-topic actors after the verb; kita replaces ko plus ka (I as actor, you as topic), while ko plus kayo stays two words | *bahay ko*; *kita* (= *ko* + *ka*) [I] | `ang-pronouns`, `ng-marker` | S&O72 ch. 3 [I] |
| `sa-pronouns` | grammar | Akin, iyo, kaniya, amin, atin, inyo, kanila: possession before the noun with the linker, as a predicate (mine), and after sa | *akin*, *iyo*, *kanila* [I] | `ng-pronouns`, `sa-marker` | S&O72 ch. 3 [I] |
| `linker-na-ng` | grammar | The linker that joins a modifier and a noun in either order: -ng after a vowel, -g after n, na after other consonants | *magandang bahay* / *bahay na maganda* [I] | `predicate-first-order` | S&O72 ch. 3 [I]; K93 [I] |
| `ma-adjectives` | grammar | Ma- adjectives and bare-root adjectives, placed before or after the noun with the linker, and their plural with mga | *maganda*, *malaki* [I] | `linker-na-ng` | S&O72 ch. 4 [I] |
| `ang-exclamatives` | grammar | Ang plus the adjective root for how hot, how pretty: the most frequent evaluative frame in vlogs and conversation | frame: *ang* + adjective root (label) | `ma-adjectives`, `ang-topic-marker` | S&O72 ch. 4 [I]; frequency (judgement) |
| `demonstratives-tl` | grammar | Ito, iyan, iyon with their ng and sa forms, a three-way distance system, dito, diyan, doon, the spoken 'to, 'yan, 'yun, and nandito, nandiyan, nandoon (formal narito, nariyan, naroon) for being here or there | *ito*, *'yan*, *dito*, *nandito* [I] | `ang-topic-marker` | S&O72 ch. 3 [I] |
| `existential-may-wala` | grammar | May and mayroon (spoken meron) for there is and have, wala for there is not and do not have; may goes straight before the noun | *may*, *mayroon*, *meron*, *wala* [I] | `ng-marker` | S&O72 ch. 6 [I] |
| `negation-hindi-huwag` | grammar | Hindi negates a predicate, wala negates existence and having, huwag (spoken 'wag) negates a command | *hindi*, *wala*, *huwag*, *'wag* [I] | `predicate-first-order`, `existential-may-wala` | S&O72 ch. 6 [I] |
| `clitic-pronoun-position` | grammar | Short pronouns sit right after the first word of the clause, so they come before the verb after hindi, a question word and similar words | frame: *hindi* + short pronoun + verb (label) | `ang-pronouns`, `ng-pronouns`, `negation-hindi-huwag` | S&O72 ch. 6 [I]; K93 [I] |
| `um-verbs-aspect` | grammar | Actor-focus -um- verbs in four forms: infinitive, completed, ongoing or habitual, and contemplated; Tagalog marks aspect, not tense | *kumain*, *kumakain*, *kakain* [I] | `predicate-first-order`, `ang-pronouns` | S&O72 ch. 5 [I]; H05 [I] |
| `mag-verbs-aspect` | grammar | Actor-focus mag- verbs and their nag-, nag- plus reduplication and mag- plus reduplication forms, for many everyday activities | *nagluto*, *nagluluto*, *magluluto* [I] | `um-verbs-aspect` | S&O72 ch. 5 [I] |
| `pseudo-verbs-gusto` | grammar | Want, not want, need, can and should before an infinitive or a noun: gusto, ayaw and kailangan take a ng-actor; with puwede (formal maaari) and dapat the actor's form follows the next verb's focus, the ang-form plus the linker with an actor-focus verb and the ng-form with an object-focus verb | *gusto*, *ayaw*, *kailangan*, *puwede*, *dapat* [I] | `ng-pronouns` | S&O72 ch. 5 [I] |
| `yes-no-questions-ba` | grammar | Yes/no questions by rising intonation, with or without the particle ba; answers oo, opo and hindi | *ba*, *oo*, *opo*, *hindi* [I] | `predicate-first-order` | S&O72 ch. 6 [I] |
| `question-words-tl` | grammar | Ano, sino, kanino (whose, to or for whom), saan, kailan, bakit, paano, ilan, magkano, alin and nasaan, placed first and often followed by ang; gaano plus ka- and an adjective root for how big, how long or how far (recognised at A1, produced at A2) | *ano*, *kanino*, *magkano*; *gaano* + *ka-* + root (label) [I] | `predicate-first-order` | S&O72 ch. 6 [I] |
| `basic-particles` | grammar | The first particles: na (already, now), pa (still, yet, more), lang (only, just) and din or rin (also) | *na*, *pa*, *lang*, *din*/*rin* [I] | `predicate-first-order` | S&O72 ch. 6 [I]; frequency (judgement) |
| `paki-requests` | grammar | Paki- with a verb root for please do (you do it for me), against pa- with a root for let me have or may I get (the buying and borrowing frame); both taught as chunks at A1 | *paki-* + root; *pa-* + root (*pabili*) (labels) [I] | `predicate-first-order` | S&O72 ch. 5 [I] |
| `imperatives-tl` | grammar | Commands with an actor-focus infinitive and ka or kayo (with an object-focus verb the addressee is the actor in the ng-form mo or ninyo, from A2), let's with tayo, and tara for come on, let's go | actor-focus infinitive + *ka*/*kayo*/*tayo*; object-focus infinitive + *mo*/*ninyo*; *tara* [I] | `um-verbs-aspect`, `ang-pronouns` | S&O72 ch. 5 [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use for them | — | — | CEFR; frequency list |
| `numbers-time` | vocabulary | Native Tagalog numbers, how to say a price and a date, and telling the time | — | — | CEFR (shared id); [I] |
| `family-vocab` | vocabulary | Family members and kinship terms, with the separate words for older sibling and the in-law terms | — | — | CEFR (shared id); [I] |
| `food-drink-vocab` | vocabulary | Common foods, drinks and meals (almusal, tanghalian, merienda, hapunan), rice words and street food | — | — | CEFR (shared id); [I] |
| `home-vocab` | vocabulary | Rooms, furniture and everyday objects at home, many of them Spanish or English loans | — | — | CEFR (shared id); [I] |
| `colors-vocab` | vocabulary | Colour words, most of them Spanish loans used with the linker | — | `linker-na-ng` | CEFR (shared id); [I] |
| `body-vocab` | vocabulary | Body parts, and masakit and sumasakit for saying what hurts | — | — | CEFR (shared id); [I] |
| `places-town-vocab` | vocabulary | Shops, the sari-sari store, market, church, mall, terminal and public places, and the signs that name them | — | — | CEFR (shared id); [I] |
| `directions-vocab` | vocabulary | Left, right, straight on, near, far, and the sa phrases of position | — | `places-town-vocab`, `sa-marker` | CEFR (shared id); [I] |
| `jobs-vocab` | vocabulary | Common jobs, many of them English or Spanish loans | — | — | CEFR (shared id); [I] |
| `days-months-seasons` | vocabulary | Days and months (Spanish-derived names, often said in English), the wet and dry seasons, and holidays | — | `numbers-time` | CEFR (shared id); [I] |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | — | `ma-adjectives` | CEFR (shared id); frequency list |
| `common-verbs` | vocabulary | The most frequent verb roots, learnt with the affix they take | — | `um-verbs-aspect`, `mag-verbs-aspect` | CEFR (shared id); frequency list |
| `three-number-systems` | vocabulary | Native numbers for counting small amounts, Spanish-derived numbers for clock time and many prices, English numbers for big amounts, phone numbers and years | *alas-tres* 'three o'clock' [I] | `numbers-time` | Frequency (judgement); S&O72 [I] |
| `five-vowels-tl` | pronunciation | Five vowel letters; i and e, and u and o, were once one sound each in native words, so their spelling varies; vowels are never reduced to a schwa | — | — | S&O72 ch. 1 [I]; H05 [I] |
| `glottal-stop` | pronunciation | The glottal stop is a real consonant: at the end of many words, before every written initial vowel and between vowels; ordinary spelling does not show it | — | `five-vowels-tl` | S&O72 ch. 1 [I] |
| `ng-velar-nasal` | pronunciation | The ng sound anywhere in a word, including at the start, where English and Spanish speakers do not have it | *ngayon* [I] | `five-vowels-tl` | S&O72 ch. 1 [I] |
| `stress-and-accent-marks` | pronunciation | Stress and final glottal stop tell some words apart; the dictionary accent marks show both but are optional and rarely written | — | `five-vowels-tl` | KWF 2014 [V, secondary]; S&O72 ch. 1 [I] |
| `tapped-r-and-plain-stops` | pronunciation | A tapped r and p, t, k without the puff of air English adds | — | `five-vowels-tl` | S&O72 ch. 1 [I] |
| `spelling-ng-mga` | pronunciation | The written words ng (said nang) and mga (said manga), and the 28-letter Filipino alphabet with ñ and ng | — | `ng-marker`, `ang-topic-marker` | KWF 2014 [V, secondary] |
| `alphabet-and-spelling-aloud` | pronunciation | Spelling a name or email aloud: natives use the English letter names, while the old abakada names are taught in school | — | `spelling-ng-mga` | [I] |
| `question-intonation` | pronunciation | The rising melody that turns a statement into a yes/no question when ba is left out | — | `five-vowels-tl` | S&O72 ch. 1 [I] |
| `introducing-yourself` | phrasing | Name, age, where you are from and live, your job, and whether you are Filipino-American or learning for family | — | `predicate-first-order`, `greetings-politeness` | CEFR (shared id); [I] |
| `likes-and-dislikes` | phrasing | Saying what you like, love and dislike with gusto, ayaw and mahilig, and agreeing with din or rin | — | `pseudo-verbs-gusto` | CEFR (shared id); [I] |
| `everyday-transactions` | phrasing | Buying at a store or market, asking the price, ordering food, riding a jeepney or tricycle and paying the fare | — | `three-number-systems`, `question-words-tl`, `paki-requests` | CEFR (shared id); [I] |
| `simple-online-posts` | phrasing | A short post or comment about what you did or liked, a reaction to a post, and a simple online form | — | `likes-and-dislikes`, `ang-exclamatives` | CEFR (shared id); [I] |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place from a sign, a notice or another person | — | `three-number-systems`, `sa-marker` | CEFR (shared id); [I] |
| `greetings-politeness` | register | Kumusta, salamat, pasensya, ingat and the greetings by time of day; leave-taking, and mano po to elders | *salamat*, *kumusta*, *ingat* [I] | — | [I] |
| `po-opo-respect` | register | Po and opo with anyone older or in authority, and kayo and ninyo used to one person as extra respect | *po*, *opo* [I] | `greetings-politeness`, `ang-pronouns` | S&O72 [I] |
| `kinship-address-terms` | register | Kin terms used as titles for family and for strangers: Ate, Kuya, Tita, Tito, Lola, Lolo, and Manong and Manang | *Ate*, *Kuya*, *Tita* [I] | `family-vocab`, `po-opo-respect` | [I] |
| `taglish-everyday-register` | register | Everyday Manila speech mixes English words into Tagalog sentences; the learner may use the English nouns natives use, and pure Tagalog is never wrong | — | `predicate-first-order` | Bau04 [I]; Thompson 2003 [I] |

**Placement.**
- **The markers are the A1 core.** Without *ang*, *ng*, *sa* and the three pronoun sets, no
  sentence about self or family is possible, so all of them sit here. S&O72 and every course
  I know of introduce them first [I].
- **Actor-focus aspect starts at A1.** Learners need -um- and mag- verbs in all their aspect
  forms to say what they do and plan *(judgement)*.
- **Object focus waits for A2.** A1 learners avoid it by using actor focus with indefinite
  objects, as children's speech does [I].
- **`clitic-pronoun-position` is at A1.** The pronoun jumps after *hindi* in the first
  negative sentences anyone says, so it cannot wait *(judgement)*.
- **No A1 interaction concept waits on clitic placement or full aspect** (resolver, review
  B1). `yes-no-questions-ba`, `basic-particles` and `paki-requests` need only
  `predicate-first-order`, and `pseudo-verbs-gusto` only `ng-pronouns`, because the app blocks
  lesson items until every prerequisite is mastered. Their notes teach clitic position and
  the infinitive after *gusto* as chunks first.
- **`taglish-everyday-register` is a register concept, not a grammar one.** At A1 it only
  licenses the English nouns natives use.

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (29): `in-object-focus`, `i-object-focus`, `an-locative-focus`, `focus-choice-basic`, `ma-perception-verbs`, `ma-intransitive-verbs`, `nakaka-adjectives`, `recent-perfective-ka`, `past-time-reference`, `future-plans`, `ang-clefts`, `relative-linker-clauses`, `comparatives-mas`, `intensifiers-tl`, `enclitic-order`, `pa-na-nuances`, `kapag-when`, `para-purpose`, `tag-questions-diba`, `english-words-tagalog-grammar`, `ay-inversion`, `ordinal-distributive-numbers`, `reflexive-sarili`, `negative-indefinites-tl`, `quantifiers-tl`, `spatial-nouns-motion-tl`, `time-frequency-tl`, `stative-naka`, `manner-demonstratives-tl`.
- Vocabulary (13): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `weather-vocab`, `nature-and-animals-vocab`, `clothing-vocab`, `spanish-loan-layer`, `religion-and-fiesta-vocab-tl`, `interjections-tl`.
- Pronunciation (4): `d-r-alternation`, `colloquial-contractions`, `affix-sound-changes`, `hyphen-and-loan-spelling`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (2): `polite-requests`, `informal-messages`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `in-object-focus` | grammar | The object as topic: -in verbs in completed, ongoing and contemplated forms, with the actor in the ng-form | *kinain* (infix *-in-*) [I] | `um-verbs-aspect`, `ng-pronouns` | S&O72 ch. 5 [I]; H05 [I] |
| `i-object-focus` | grammar | I- verbs where the topic is the thing moved, given, put or cooked: ibigay, ilagay, iluto | *ibinigay* [I] | `in-object-focus` | S&O72 ch. 5 [I] |
| `an-locative-focus` | grammar | -an verbs where the topic is the place, the person affected or the surface: puntahan, tulungan, bayaran | *tinulungan* [I] | `in-object-focus`, `sa-marker` | S&O72 ch. 5 [I] |
| `focus-choice-basic` | grammar | The A2 rule of thumb: a definite object becomes the topic with an object-focus verb; an indefinite one stays with ng after an actor-focus verb | — | `in-object-focus`, `mag-verbs-aspect` | S&O72 ch. 5 [I]; K93 [I] |
| `ma-perception-verbs` | grammar | Ma- object-focus verbs of seeing, hearing, understanding and forgetting, much more frequent in speech than other forms of these roots | *nakita*, *narinig* [I] | `in-object-focus` | S&O72 ch. 5 [I] |
| `ma-intransitive-verbs` | grammar | Intransitive ma- verbs and their na-, na- plus reduplication and ma- plus reduplication forms, for body actions and states | *natulog* [I] | `um-verbs-aspect` | S&O72 ch. 5 [I] |
| `nakaka-adjectives` | grammar | Nakaka- plus a root for things that make you laugh, annoy you or embarrass you; constant in vlogs and comments; speech repeats the prefix syllable (the nakakatawa type) and formal writing the root's first syllable (the nakatatawa type), and both are accepted | *nakakatawa*, *nakakainis*; formal *nakatatawa* [I] | `ma-adjectives`, `um-verbs-aspect` | S&O72 [I]; frequency (judgement) |
| `recent-perfective-ka` | grammar | Ka- plus reduplication for an action just completed, usually with lang and the ng-actor | *kakakain* (*ka-* + reduplication) [I] | `um-verbs-aspect`, `basic-particles` | S&O72 ch. 5 [I] |
| `past-time-reference` | grammar | The completed form with kahapon, kanina, noong and last week for past events; the ongoing form with dati or noon for past habits | — | `um-verbs-aspect`, `mag-verbs-aspect` | S&O72 ch. 5 [I] |
| `future-plans` | grammar | The contemplated form with bukas, mamaya and next week for plans, and balak and plano for intentions | — | `um-verbs-aspect` | S&O72 ch. 5 [I] |
| `ang-clefts` | grammar | Putting a noun or pronoun first and the verb after ang to answer who or which: the cleft frame question word or pronoun + ang + verb | frame: *sino* / pronoun + *ang* + verb (label) | `ang-topic-marker`, `um-verbs-aspect` | S&O72 ch. 9 [I] |
| `relative-linker-clauses` | grammar | The linker as relative marker (the person who …), and why the verb's focus must match the noun being described | frame: head noun + linker + actor-focus verb (label) | `linker-na-ng`, `um-verbs-aspect` | S&O72 ch. 3 [I]; K93 [I] |
| `comparatives-mas` | grammar | Comparison with mas and kaysa (spoken kesa), the superlative pinaka-, and kasing- and pareho for equal | *mas mura* [I] | `ma-adjectives` | S&O72 ch. 4 [I] |
| `intensifiers-tl` | grammar | Degree: napaka-, sobra plus the linker, the English super and very, reduplicated adjectives, and ang … ng … exclamations | *sobrang sarap* [I] | `ang-exclamatives` | S&O72 ch. 4 [I]; frequency (judgement) |
| `enclitic-order` | grammar | The order when several short words stack after the first word: one-syllable pronouns (ko, mo, ka) first, then na or pa, then po or ho, then other particles such as din, lang and ba, with two-syllable pronouns (siya, kami, sila …) normally after the particles; the inner order of the rarer particles is unverified | — | `basic-particles`, `clitic-pronoun-position` | S&O72 ch. 6 [I]; K93 [I] |
| `pa-na-nuances` | grammar | Hindi na (not anymore), hindi pa (not yet), wala na, meron pa, and pa for more | — | `basic-particles`, `negation-hindi-huwag` | S&O72 ch. 6 [I] |
| `kapag-when` | grammar | Kapag or pag with the contemplated or ongoing form for whenever and when in the future | — | `um-verbs-aspect` | S&O72 ch. 7 [I] |
| `para-purpose` | grammar | Purpose and beneficiary: para sa plus a noun, para plus an infinitive or clause | *para*, *para sa* [I] | `sa-marker` | S&O72 ch. 7 [I] |
| `tag-questions-diba` | grammar | Sentence-final tags and softeners: di ba (right?), ha (OK?), 'no, and eh for giving a reason | — | `yes-no-questions-ba` | [I]; frequency (judgement) |
| `english-words-tagalog-grammar` | grammar | How natives turn English roots into Tagalog verbs with affixes and aspect, and attach English adjectives with the linker | *nag-text*, *i-send* [I] | `mag-verbs-aspect`, `in-object-focus`, `taglish-everyday-register` | Bau04 [I]; K93 [I] |
| `ay-inversion` | grammar | The topic-first order with ay, usual in writing, news, speeches and prayer and rare in casual talk: recognised at A2, produced in formal register from B1 | — | `predicate-first-order` | S&O72 ch. 9 [I]; frequency (judgement) |
| `reflexive-sarili` | grammar | Reflexive and emphatic self: sarili with a possessive pronoun, sarili as own with the linker, and mag-isa for by oneself | *sarili*, *mag-isa* [I] | `ng-pronouns`, `sa-pronouns` | S&O72 ch. 3 [I] |
| `negative-indefinites-tl` | grammar | Nobody, nothing, nowhere, never: wala plus the linker before a noun or an indefinite, wala … kahit isa, hindi … kailanman, and the formal sinuman and anuman | *walang*, *kailanman*, *sinuman* [I] | `negation-hindi-huwag`, `existential-may-wala`, `question-words-tl`, `linker-na-ng` | S&O72 ch. 6 [I] |
| `quantifiers-tl` | grammar | Lahat, marami, kaunti, ilan, iba, bawat and kalahati with the linker before a noun; a numeral plus the linker for counting (Tagalog has no classifiers); mga before a number for about | *lahat*, *marami*, *bawat* [I] | `linker-na-ng`, `numbers-time` | S&O72 ch. 8 [I] |
| `spatial-nouns-motion-tl` | grammar | Position with sa plus a relational noun plus ng (loob, labas, ilalim, ibabaw, tabi, harap, likod); source with galing and mula sa; goal with papunta and hanggang; the motion verbs of going, leaving and arriving | *sa loob ng*, *galing sa* [I] | `sa-marker`, `um-verbs-aspect`, `directions-vocab` | S&O72 ch. 7 [I] |
| `time-frequency-tl` | grammar | Frequency and duration: tuwing (every), araw-araw, lagi or palagi, madalas, minsan, and hindi … kailanman; duration with a time span, and mula … hanggang (from … until) | *tuwing*, *araw-araw*, *minsan* [I] | `numbers-time`, `um-verbs-aspect` | S&O72 ch. 7 [I] |
| `stative-naka` | grammar | Naka- plus a root for a resulting state or position (seated, lying down, wearing something, living at a place), with no aspect forms; told apart from the completed abilitative naka- (B1) and from nakaka- | *naka-* + root (*nakaupo*, *nakatira*) [I] | `ma-adjectives`, `um-verbs-aspect` | S&O72 ch. 5 [I]; added by the resolver, 9 Dec 2026 (review A5) |
| `manner-demonstratives-tl` | grammar | Manner and likeness demonstratives ganito, ganyan and ganoon (spoken ganun) for like this or like that, and with the linker before a noun for this kind of or that kind of | *ganito*, *ganyan*, *ganoon*, *ganun* [I] | `demonstratives-tl`, `linker-na-ng` | S&O72 ch. 3 [I]; added by the resolver, 9 Dec 2026 (review A6) |
| `ordinal-distributive-numbers` | grammar | Ika- ordinals and una, the distributive tig- (each), and isa-isa (one by one) | *ikalawa*, *tig-isa* [I] | `numbers-time` | S&O72 ch. 8 [I] |
| `shopping-money-vocab` | vocabulary | Prices, change, discounts, sizes, the peso and sentimo, haggling at the market and paying by e-wallet | — | `numbers-time`, `three-number-systems` | CEFR (shared id); [I] |
| `travel-transport-vocab` | vocabulary | Jeepney, tricycle, bus, MRT and LRT, ride-hailing, traffic, the fare and getting off (para po) | — | `places-town-vocab` | CEFR (shared id); [I] |
| `health-vocab` | vocabulary | Symptoms, the doctor, the pharmacy and the health centre, with masakit and may sakit | — | `body-vocab` | CEFR (shared id); [I] |
| `daily-routine-vocab` | vocabulary | The verbs and time words of a typical day | — | `common-verbs` | CEFR (shared id); [I] |
| `leisure-sports-vocab` | vocabulary | Basketball, videoke, malling, games, music and series, with the English words natives use | — | `likes-and-dislikes` | CEFR (shared id); [I] |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR (shared id); [I] |
| `feelings-vocab` | vocabulary | Emotions and moods, including the ones English splits differently (hiya, tampo, kilig) | — | `common-adjectives` | CEFR (shared id); [I] |
| `weather-vocab` | vocabulary | Hot, rainy and humid weather, typhoon signals and flood words | — | `days-months-seasons` | CEFR (shared id); [I] |
| `nature-and-animals-vocab` | vocabulary | Animals, the sea and islands, mountains, rice fields and typhoons | — | `weather-vocab` | CEFR (shared id); [I] |
| `clothing-vocab` | vocabulary | Clothes and accessories, mostly English and Spanish loans, and the barong and Filipiniana | — | — | CEFR (shared id); [I] |
| `spanish-loan-layer` | vocabulary | The Spanish-derived words of everyday Tagalog (household, food, time, religion), their respelling, and their shifted meanings | *kutsara*, *sapatos* [I] | `everyday-vocab` | Rubino [I] |
| `religion-and-fiesta-vocab-tl` | vocabulary | Church and Mass, the patron saint and the town fiesta, Simbang Gabi, Noche Buena, Undas and Holy Week, and the Muslim and other faiths of the Philippines named respectfully | — | `days-months-seasons` | [I] |
| `interjections-tl` | vocabulary | Interjections and reaction words (naku, aray, hay, ay, uy, grabe, sayang, sige): what each signals, how strong it is and where it fits | *naku*, *aray*, *sayang* [I] | `ang-exclamatives` | [I]; frequency (judgement) |
| `d-r-alternation` | pronunciation | D becomes r between vowels in some words and particles: din and rin, daw and raw, dito and rito | — | `five-vowels-tl` | S&O72 ch. 1 [I] |
| `colloquial-contractions` | pronunciation | The shortened forms of speech and chat: 'di, 'yan, 'yun, 'to, 'wag, meron, and kase for kasi | — | `demonstratives-tl`, `negation-hindi-huwag` | [I]; frequency (judgement) |
| `affix-sound-changes` | pronunciation | What happens when a suffix is added: o becomes u, stress moves, an h or n is inserted, and some vowels drop | *inom* → *inumin* [I] | `in-object-focus` | S&O72 ch. 1 [I] |
| `hyphen-and-loan-spelling` | pronunciation | Spelling beyond ng and mga: the hyphen after a consonant-final prefix before a vowel (it shows the glottal stop), before English roots and in full reduplication; o and u in suffixed forms; respelled and unrespelled loans | *mag-aral*, *nag-text* [I] | `glottal-stop`, `spelling-ng-mga` | KWF 2014 [V, secondary, loans only]; [I] |
| `everyday-connectors` | phrasing | At saka, pero, kasi, kaya, tapos and pagkatapos for linking simple sentences | — | `predicate-first-order` | CEFR (shared id); [I] |
| `invitations-and-arrangements` | phrasing | Inviting with tara and gusto mo ba, accepting, declining kindly, and fixing a time and place | — | `future-plans`, `imperatives-tl` | CEFR (shared id); [I] |
| `online-transactions` | phrasing | Ordering food or goods online, delivery and courier messages, and simple app and seller chats in Taglish | — | `everyday-transactions`, `shopping-money-vocab` | CEFR (shared id); [I] |
| `relaying-the-main-point` | phrasing | Telling someone the main point of a short message, notice or announcement | — | `relaying-simple-information`, `everyday-connectors` | CEFR (shared id); [I] |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a simple shared task | — | `invitations-and-arrangements` | CEFR (shared id); [I] |
| `polite-requests` | register | Softening requests with paki-, puwede po ba, sana and naman, and the respect forms with elders and staff | *puwede po ba*, *paki-* [I] | `paki-requests`, `po-opo-respect` | [I] |
| `informal-messages` | register | How chats open and close, Taglish texting, common abbreviations, and the spelling natives use online | — | `greetings-politeness`, `demonstratives-tl` | [I] |

**Placement.**
- **Object focus is A2, in three steps:**
  - `in-object-focus`;
  - `i-object-focus` and `an-locative-focus`;
  - the rule of thumb `focus-choice-basic`.

  Full choice in connected speech is B1 (`focus-selection`). This is the hardest part of
  Tagalog for every native-language group [I], so it gets two levels.
- **`ma-perception-verbs` comes early.** Forms like *nakita* and *narinig* are among the most
  frequent verbs in speech [I, to be confirmed by the frequency list], so they enter at A2,
  before the general abilitative (`abilitative-maka`, B1) *(judgement)*.
- **`english-words-tagalog-grammar` is A2.** A2 vlogs are full of such verbs, and producing
  them is easy once mag- and -in are known.
- **`ay-inversion` is A2 for recognition only.** A2 readers meet it in every sign and news
  headline; production is expected only in formal register from B1 (`formal-register`).
- **`nakaka-adjectives` is A2,** for its frequency in vlogs and comments *(judgement)*.
- **`stative-naka` is A2** (added by the resolver, review A5). The A1 frame *nakatira sa*
  is met as a chunk in `introducing-yourself`; the pattern is taught here, before the
  completed abilitative *naka-* of `abilitative-maka` (B1), which it must be told apart from.
- **`manner-demonstratives-tl` is A2** (added by the resolver, review A6): *ganito* and its
  series need the A1 demonstratives and the linker. The locative series *nandito* is A1,
  inside `demonstratives-tl`.
- **A2 chunks of B1 concepts** (review A15) *(judgement)*: the have-you-ever experience
  question with completed abilitative *naka-*/*nakapag-* plus *na*, and the *makiki-*
  service requests (pass through, use, borrow), are taught at A2 as fixed chunks inside
  `past-time-reference` and `polite-requests`; the patterns stay at B1 (`abilitative-maka`,
  `social-maki`).
- **Added 9 December 2026 at A2:** `reflexive-sarili`, `negative-indefinites-tl`,
  `quantifiers-tl`, `spatial-nouns-motion-tl` and `time-frequency-tl` close checklist gaps
  G3, G9, G14, G15 and G16 (`docs/curriculum/notes/README.md` §5); `religion-and-fiesta-vocab-tl`
  and `interjections-tl` cover culture-bound and reaction vocabulary (V4); `hyphen-and-loan-spelling`
  covers the spelling rules learners need once they write affixed and Taglish forms (S1)
  *(judgement)*.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1.

- Grammar (21): `focus-selection`, `abilitative-maka`, `involuntary-na`, `causative-pa`, `social-maki`, `reciprocal-mag-an`, `pag-gerund`, `nang-vs-ng`, `manner-adverbs`, `kung-conditionals`, `sana-optative`, `reported-speech-daw`, `indefinites-kahit`, `repetitive-actions`, `past-narrative-aspect`, `um-mag-contrast`, `discourse-particles`, `epistemic-baka-siguro`, `time-clauses-tl`, `complement-clauses-tl`, `reduplication-tl`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `cultural-values-vocab`.
- Pronunciation (2): `nasal-assimilation`, `intonation-and-particles`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `indirect-refusals-hiya`, `taglish-register-choice`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `focus-selection` | grammar | Choosing among actor, object and locative focus in connected speech by what is definite and what the talk is about | — | `focus-choice-basic`, `i-object-focus`, `an-locative-focus` | S&O72 ch. 5 [I]; K93 [I]; H05 [I] |
| `abilitative-maka` | grammar | Ability and managing to do something: maka- and makapag- forms, and nakaka- for being able now | *nakapunta* [I] | `um-verbs-aspect`, `mag-verbs-aspect` | S&O72 ch. 5 [I] |
| `involuntary-na` | grammar | Na- forms for things that happen by accident or without intending them: dropped, broken, forgotten | *nahulog*, *nasira* [I] | `ma-perception-verbs` | S&O72 ch. 5 [I] |
| `causative-pa` | grammar | Having or letting someone do something: magpa- (get a haircut), pa- … -in, and ipa- | *magpagupit* [I] | `mag-verbs-aspect`, `in-object-focus` | S&O72 ch. 5 [I] |
| `social-maki` | grammar | Maki- for joining others and the polite makiki- forms for passing through or asking a favour | *makiki-*, *makikiraan* [I] | `mag-verbs-aspect` | S&O72 ch. 5 [I] |
| `reciprocal-mag-an` | grammar | Mag- … -an for doing something to each other (talk, fight, text each other) and magka- for mutual relations | *mag-* … *-an* + root (the help-each-other type, root *tulong*); lexical reciprocals such as *usap* take no *-an* (labels) [I] | `mag-verbs-aspect` | S&O72 ch. 5 [I] |
| `pag-gerund` | grammar | Pag- and pagka- nominalisations used as topics, objects and time clauses (pagdating …, upon arriving) | *pagluluto* [I] | `mag-verbs-aspect` | S&O72 ch. 7 [I] |
| `nang-vs-ng` | grammar | Nang as when (in the past), so that, the manner linker, between repeated verbs and as na plus the linker, against the marker ng: the same sound, a spelling rule natives often miss | — | `ng-marker`, `linker-na-ng` | KWF 2014 [V, secondary]; S&O72 [I] |
| `manner-adverbs` | grammar | Manner with an adjective before the verb plus the linker, or after the verb with nang | — | `nang-vs-ng` | S&O72 ch. 4 [I] |
| `kung-conditionals` | grammar | Kung with the contemplated form for open conditions, kung hindi (otherwise), and kung for whether in indirect questions | — | `kapag-when` | S&O72 ch. 7 [I] |
| `sana-optative` | grammar | Sana for wishes and hopes, and with a completed form for regrets | — | `basic-particles` | S&O72 ch. 6 [I] |
| `reported-speech-daw` | grammar | The hearsay particle daw or raw (they say, he said), and reporting with sabi … na and tanong … kung | — | `basic-particles` | S&O72 ch. 6 [I] |
| `indefinites-kahit` | grammar | Kahit ano, kahit sino, kahit saan, kahit kailan and kahit na for even if | — | `question-words-tl` | S&O72 ch. 7 [I] |
| `repetitive-actions` | grammar | Verb plus nang plus verb for doing again and again, reduplicated roots, and paulit-ulit | *kain nang kain* [I] | `um-verbs-aspect` | S&O72 ch. 5 [I] |
| `past-narrative-aspect` | grammar | Combining completed, ongoing and just-completed forms with noon, tapos, habang and bigla to tell a story | — | `past-time-reference`, `ma-intransitive-verbs` | S&O72 ch. 5 [I] |
| `um-mag-contrast` | grammar | Roots that take both affixes with a change of meaning, and roots that take only one | — | `um-verbs-aspect`, `mag-verbs-aspect` | S&O72 ch. 5 [I] |
| `discourse-particles` | grammar | Particles that soften, insist, wonder, mark surprise and hedge: naman, nga, kaya, pala, yata, talaga | *naman*, *pala*, *yata* [I] | `basic-particles`, `enclitic-order` | S&O72 ch. 6 [I] |
| `epistemic-baka-siguro` | grammar | Degrees of likelihood: baka (maybe, it might; also lest), siguro (probably), malamang (most likely), sigurado and tiyak (surely), and formal maaari; baka with the contemplated form for warnings | *baka*, *siguro*, *malamang* [I] | `pseudo-verbs-gusto`, `basic-particles` | S&O72 ch. 6 [I] |
| `time-clauses-tl` | grammar | Time clauses: bago (before), habang (while), pagkatapos (after), hanggang (until), noong and nang (when, in the past), and pag- plus a root (upon) | *bago*, *habang*, *noong* [I] | `time-frequency-tl`, `kapag-when`, `pag-gerund` | S&O72 ch. 7 [I] |
| `complement-clauses-tl` | grammar | That-clauses with na after verbs of knowing, saying and thinking (alam, sabi, akala, sa tingin), and indirect questions with kung or a question word | *na* (complementiser), *kung* [I] | `linker-na-ng`, `question-words-tl`, `kung-conditionals` | S&O72 ch. 7 [I]; K93 [I] |
| `reduplication-tl` | grammar | Reduplication beyond aspect: full reduplication for every and one by one, for pretend or toy versions with -an, for somewhat with colours and adjectives, and for intensity | *araw-araw*, *bahay-bahayan* [I] | `repetitive-actions`, `intensifiers-tl` | S&O72 ch. 8 [I]; H05 [I] |
| `work-and-study-vocab` | vocabulary | Office, BPO and call-centre work, school levels, exams and enrolment, largely in Taglish | — | `jobs-vocab` | CEFR (shared id); [I] |
| `technology-internet-vocab` | vocabulary | Phones, load, data, apps, social media and the Taglish verbs built on them | — | `english-words-tagalog-grammar` | CEFR (shared id); [I] |
| `housing-vocab` | vocabulary | Renting, the boarding house and condo, utilities, the barangay and neighbours | — | `home-vocab` | CEFR (shared id); [I] |
| `everyday-admin-vocab` | vocabulary | IDs, the barangay clearance, banks, remittances and government offices | — | `places-town-vocab` | CEFR (shared id); [I] |
| `false-friends` | vocabulary | Spanish- and English-derived words whose meaning shifted in Tagalog, keyed by native language | — | `spanish-loan-layer` | CEFR (shared id); [I] |
| `cultural-values-vocab` | vocabulary | Hiya, utang na loob, pakikisama, bayanihan, malasakit and bahala na: what they mean and how they are used | — | `feelings-vocab` | [I] |
| `nasal-assimilation` | pronunciation | The final nasal of mang-, pang- and sing- merges with the first consonant of the root | *mang-* + *bili* → *mamili* [I] | `affix-sound-changes` | S&O72 ch. 1 [I] |
| `intonation-and-particles` | pronunciation | The melodies of statements, questions, lists and sentence-final eh, ha and 'no, and how they carry attitude | — | `question-intonation`, `tag-questions-diba` | [I] |
| `spoken-fillers` | phrasing | Ano, ganun, parang, ay, so, like and basically: the fillers and hedges of real Taglish speech | — | `discourse-particles` | CEFR (shared id); [I] |
| `idioms` | phrasing | Frequent idioms and body-part expressions | — | `cultural-values-vocab` | CEFR (shared id); [I] |
| `sequencing-a-story` | phrasing | Una, tapos, pagkatapos, bigla, sa wakas: telling events in order | — | `past-narrative-aspect` | CEFR (shared id); [I] |
| `expressing-opinion` | phrasing | Sa tingin ko, para sa akin, feeling ko, and giving a brief reason | — | `discourse-particles` | CEFR (shared id); [I] |
| `cause-and-consequence` | phrasing | Kasi, dahil, kaya, kaya nga, at dahil dito | — | `everyday-connectors` | CEFR (shared id); [I] |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely, to a seller, a landlord or customer service | — | `polite-requests`, `involuntary-na` | CEFR (shared id); [I] |
| `hopes-plans-ambitions` | phrasing | Sana, balak, pangarap, and gusto with the linker before maging (want to become) | — | `sana-optative`, `future-plans` | CEFR (shared id); [I] |
| `online-comments-and-replies` | phrasing | Comment-section Taglish: reacting, agreeing, asking and replying under a video or post | — | `informal-messages`, `expressing-opinion` | CEFR (shared id); [I] |
| `summarising-a-short-text` | phrasing | Passing on the gist of a short article, post or message | — | `relaying-the-main-point` | CEFR (shared id); [I] |
| `checking-understanding` | phrasing | Repeating back and asking for clarification: a what-again request with ulit, an in-other-words check with ibig sabihin, and a right? check with tama | — | `tag-questions-diba` | CEFR (shared id); [I] |
| `informal-go-between` | phrasing | Relaying between a Tagalog speaker and someone who does not speak it, with daw and sabi niya | — | `reported-speech-daw` | CEFR (shared id); [I] |
| `formal-register` | register | Formal Filipino of news, school, church and government: ay order, fewer English words, formal connectors, full forms, and the formal reduplication after multi-syllable prefixes (root syllable repeated, the nakatatawa type) | — | `ay-inversion`, `po-opo-respect` | CEFR (shared id); [I] |
| `indirect-refusals-hiya` | register | Saying no without saying no (non-committal answers: a we-will-see reply, sige, a Taglish try reply), reading such answers, and how hiya shapes requests | — | `polite-requests`, `cultural-values-vocab` | [I] |
| `taglish-register-choice` | register | Where heavy Taglish fits (friends, vlogs, offices) and where Filipino is expected (news, ceremonies, elders in the province, formal writing) | — | `taglish-everyday-register`, `formal-register` | Bau04 [I] |

**Placement.**
- **B1 completes the core verb morphology.** Learners can now choose among the main focuses,
  and the abilitative, involuntary, causative, social and reciprocal affixes all arrive here.
- **`discourse-particles` is grammar and B1.** Particles such as *naman*, *pala* and *kaya* are
  what make Tagalog sound native. They are frequent at every level, but a learner cannot use
  them productively before focus and aspect are stable *(judgement)*. A1 learners meet them
  only in chunks.
- **`nang-vs-ng` is B1** because it is a spelling contrast, and writing at length starts at
  B1. Natives often confuse the two [I].
- **Added 9 December 2026 at B1:** `epistemic-baka-siguro` (G12), `time-clauses-tl` (G16,
  G18), `complement-clauses-tl` (G20) and `reduplication-tl` (G26), each needing the A2 and
  B1 morphology first *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (9): `benefactive-ipag`, `instrumental-ipang`, `stacked-affixes`, `counterfactuals`, `formal-connectors`, `nominalised-predicates`, `agentless-object-focus`, `aspect-nuance`, `ellipsis-and-reference-tl`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (1): `connected-speech-reductions`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (2): `professional-writing-register`, `taglish-social-varieties`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `benefactive-ipag` | grammar | The person something is done for as topic: ipag- and i- (cook for, buy for) | *ipagluto* [I] | `focus-selection` | S&O72 ch. 5 [I] |
| `instrumental-ipang` | grammar | Ipang- for the instrument and ika- for the cause as topic; recognised in writing, rarely produced in speech **Recognition only.** | — | `focus-selection` | S&O72 ch. 5 [I] |
| `stacked-affixes` | grammar | Reading and building combined affixes (makapagpa-, ipinapa-, pinaki-) from the outside in | — | `causative-pa`, `social-maki`, `abilitative-maka` | S&O72 ch. 5 [I] |
| `counterfactuals` | grammar | Kung … sana with completed forms for unreal past conditions (if I had …), and the formal sana'y | — | `kung-conditionals`, `sana-optative` | S&O72 ch. 7 [I] |
| `formal-connectors` | grammar | Upang, sapagkat, subalit, ngunit, samantalang, bagaman and gayunman: the connectors of news and essays, against spoken para, kasi and pero | — | `ay-inversion`, `cause-and-consequence` | S&O72 ch. 7 [I] |
| `nominalised-predicates` | grammar | Clefts and nominalised verbs for focus and contrast in argument (what he did was …) | — | `pag-gerund`, `ang-clefts` | S&O72 ch. 9 [I] |
| `agentless-object-focus` | grammar | Object focus with no actor as Tagalog's equivalent of the passive in news reports and notices | — | `focus-selection` | K93 [I]; H05 [I] |
| `aspect-nuance` | grammar | Contemplated forms for the imminent and the hypothetical, ongoing forms for repeated past, and aspect in requests | — | `past-narrative-aspect` | S&O72 ch. 5 [I] |
| `ellipsis-and-reference-tl` | grammar | Leaving out a known topic or actor, referring back with demonstratives and their ng and sa forms, and keeping track of who did what when the focus changes from clause to clause | — | `focus-selection`, `demonstratives-tl`, `clitic-pronoun-position` | H05 [I]; K93 [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and tabloid news vocabulary: balita, ulat, nasawi, sugatan, imbestigasyon | — | `formal-register` | CEFR (shared id); [I] |
| `society-politics-vocab` | vocabulary | Government, elections, the barangay, the Senate and courts, and social issues | — | `news-and-media-vocab` | CEFR (shared id); [I] |
| `business-and-economy-vocab` | vocabulary | Prices, inflation, jobs, overseas work and remittances, mostly in Taglish | — | `shopping-money-vocab` | CEFR (shared id); [I] |
| `science-environment-vocab` | vocabulary | Typhoons, floods, earthquakes and volcanoes, climate and health science | — | `nature-and-animals-vocab` | CEFR (shared id); [I] |
| `arts-culture-vocab` | vocabulary | OPM, teleserye, film, literature, festivals and fiestas | — | `leisure-sports-vocab` | CEFR (shared id); [I] |
| `word-building` | vocabulary | Ka- … -an, pang-, pala-, taga-, ma- … -in and mapag- for nouns, adjectives and agent words | — | `pag-gerund` | CEFR (shared id); [I] |
| `connected-speech-reductions` | pronunciation | Syllables and words merged in fast speech: dropped vowels, merged particles and clipped pronouns; and how stress and intonation still mark contrast and focus at speed | — | `colloquial-contractions` | [I] |
| `argument-connectors` | phrasing | Una sa lahat, bukod dito, sa kabilang banda, kaya naman | — | `formal-connectors` | CEFR (shared id); [I] |
| `concession-and-opposition` | phrasing | Kahit na, bagaman, pero, subalit, gayunpaman | — | `indefinites-kahit`, `formal-connectors` | CEFR (shared id); [I] |
| `facilitating-a-discussion` | phrasing | Inviting views, linking them and moving the talk on | — | `checking-understanding` | CEFR (shared id); [I] |
| `hedging-and-nuance` | phrasing | Yata, siguro, parang, medyo, baka: softening a claim | — | `discourse-particles` | CEFR (shared id); [I] |
| `online-collaboration` | phrasing | Group chats and shared tasks: linking replies, handling disagreement and keeping the group on track | — | `online-comments-and-replies` | CEFR (shared id); [I] |
| `polite-disagreement` | phrasing | Disagreeing without causing hiya or loss of face | — | `indirect-refusals-hiya`, `hedging-and-nuance` | CEFR (shared id); [I] |
| `reformulating` | phrasing | Ibig kong sabihin, in other words, ang punto ko: saying it another way | — | `checking-understanding` | CEFR (shared id); [I] |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments and stance of a news segment or discussion | — | `summarising-a-short-text`, `reported-speech-daw` | CEFR (shared id); [I] |
| `structuring-an-argument` | phrasing | Claim, reasons, example and conclusion in spoken and written Filipino | — | `argument-connectors` | CEFR (shared id); [I] |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (verb + ng + noun, such as the make-a-decision and give-an-opinion pairs) and their Taglish equivalents | — | `focus-selection` | CEFR (shared id); [I] |
| `professional-writing-register` | register | Emails, reports and notices at work: mostly English or formal Filipino, and when each is expected | — | `formal-register` | CEFR (shared id); [I] |
| `taglish-social-varieties` | register | Recognising conyo Taglish, heavy-English upper-class speech, provincial-accented Tagalog and youth styles, and what each signals; recognition only **Recognition only.** | — | `taglish-register-choice` | [I] |

**Placement.**
- **The remaining focus types arrive at B2.** Benefactive and instrumental focus are rare in
  speech [I], so the instrumental is recognition only.
- **`ellipsis-and-reference-tl` was added at B2 on 9 December 2026** (G28): tracking zero
  topics across focus changes needs `focus-selection` first *(judgement)*.
- **B2 is where formal Filipino becomes a production target.** That means news register,
  formal connectors, and leaving the actor out as the equivalent of a passive.
- **`taglish-social-varieties` is B2 recognition.** Learners now meet conyo and class-marked
  speech in the feed and should read its social meaning, not copy it *(judgement)*.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (3): `deep-affixation-recognition`, `creative-affixation`, `formal-syntax-control`.
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `youth-slang-recognition`, `deep-tagalog-lexicon`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (4): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `deep-affixation-recognition` | grammar | Affixes met mainly in literature and formal prose (for example magsi- and magsipag- for plural actors, ipinang- and rare stacked combinations); recognition only | — | `stacked-affixes`, `word-building` | S&O72 [I] |
| `creative-affixation` | grammar | The productive play of social media and comedy: pa- for pretending (pa-cute), nag-feeling, ma-English adjectives | *pa-cute* [I] | `english-words-tagalog-grammar`, `stacked-affixes` | [I] |
| `formal-syntax-control` | grammar | Keeping control of long ay-sentences, stacked relative clauses and nominalisations in essays and speeches | — | `formal-connectors`, `nominalised-predicates` | [I] |
| `academic-lexicon` | vocabulary | The Filipino of the university, with the English terms that usually replace it | — | `formal-register`, `word-building` | CEFR (shared id); [I] |
| `proverbs-and-references` | vocabulary | Salawikain, sayings, and references to film, teleserye, songs and history | — | `idioms` | CEFR (shared id); [I] |
| `synonym-precision` | vocabulary | Choosing among near-synonyms of native, Spanish and English origin | — | `word-building` | CEFR (shared id); [I] |
| `youth-slang-recognition` | vocabulary | Syllable-reversal slang, gay lingo (swardspeak) and fast-changing online slang; recognition only, never graded as production **Recognition only.** | — | `taglish-social-varieties` | [I] |
| `deep-tagalog-lexicon` | vocabulary | Deep or purist Tagalog words, many coined to replace loans, that natives recognise but rarely say; recognition only **Recognition only.** | — | `synonym-precision` | [I] |
| `expressive-intonation` | pronunciation | Intonation for sarcasm, teasing, surprise and emphasis | — | `intonation-and-particles` | [I] |
| `debate-and-persuasion` | phrasing | Arguing a case and persuading, in formal Filipino and in Taglish | — | `structuring-an-argument` | CEFR (shared id); [I] |
| `explaining-cultural-references` | phrasing | Explaining Filipino cultural references to outsiders, and outside references to Filipinos | — | `proverbs-and-references` | CEFR (shared id); [I] |
| `idiomatic-fluency` | phrasing | Using idiom and particles naturally in fast conversation | — | `idioms`, `discourse-particles` | CEFR (shared id); [I] |
| `irony-and-understatement` | phrasing | Sarcasm, teasing (asaran) and understatement in comedy and comments | — | `idiomatic-fluency` | CEFR (shared id); [I] |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing views | — | `facilitating-a-discussion` | CEFR (shared id); [I] |
| `storytelling-and-anecdote` | phrasing | Kuwento: the long, digressive, funny story of Filipino conversation and vlogs | — | `sequencing-a-story` | CEFR (shared id); [I] |
| `synthesis-of-sources` | phrasing | Combining Filipino- and English-language sources on one topic | — | `relaying-detailed-arguments` | CEFR (shared id); [I] |
| `wordplay-and-humour` | phrasing | Puns, hugot lines, banat and the comedy of noontime shows and sketches | — | `irony-and-understatement` | CEFR (shared id); [I] |
| `written-cohesion` | phrasing | Linking paragraphs and references across a long Filipino text | — | `formal-syntax-control` | CEFR (shared id); [I] |
| `register-switching` | register | Moving between formal Filipino, everyday Taglish and English-heavy speech as people and settings change | — | `taglish-register-choice`, `professional-writing-register` | CEFR (shared id); [I] |
| `online-tone-and-register` | register | Tone in comments, group chats and posts: respect, teasing and the risk of being seen as mayabang | — | `online-collaboration` | CEFR (shared id); [I] |
| `strong-language-awareness` | register | Recognising swearing and insults, how strong they are, and why learners should not use them; recognition only **Recognition only.** | — | `youth-slang-recognition` | CEFR (shared id); [I] |
| `literary-and-journalistic-register` | register | The registers of broadsheet, tabloid and broadcast news, and of literary prose and poetry | — | `formal-register`, `news-and-media-vocab` | CEFR (shared id); [I] |

**Placement.**
- **C1 is about range.** It covers comedy, irony, *hugot* lines, slang recognition, deep
  Tagalog recognition and formal writing.
- **`creative-affixation` is productive.** Affixing English and slang roots is how natives
  joke and comment, and a fluent learner should be able to do it *(judgement)*.
- **Slang, gay lingo and strong language are recognition only.** Learner production of slang
  is risky and dates fast.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (2): `regional-tagalog-recognition`, `archaic-literary-forms`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `regional-tagalog-recognition` | grammar | Recognising Batangas, Bulacan, Quezon and Marinduque Tagalog forms and particles; recognition only **Recognition only.** | — | `taglish-social-varieties` | [I] |
| `archaic-literary-forms` | grammar | Forms found in older literature, songs and prayers, and the pre-1987 spelling; recognition only **Recognition only.** | — | `deep-affixation-recognition` | [I] |
| `connotation-and-nuance` | vocabulary | What a native, Spanish or English word choice says about the speaker and the moment | — | `synonym-precision` | CEFR (shared id); [I] |
| `rare-and-literary-lexicon` | vocabulary | The vocabulary of literature, poetry and oratory | — | `deep-tagalog-lexicon` | CEFR (shared id); [I] |
| `prosody-for-precision` | pronunciation | Full control of stress, glottal stops and melody so that every shade of meaning is clear | — | `expressive-intonation` | [I] |
| `regional-accents` | pronunciation | Recognising the Tagalog of Batangas and other provinces, and Tagalog spoken by Cebuano, Ilocano and other first-language speakers; recognition only **Recognition only.** | — | `expressive-intonation` | [I] |
| `allusion-and-wordplay` | phrasing | Layered allusions to songs, films, politics and religion | — | `wordplay-and-humour` | CEFR (shared id); [I] |
| `building-consensus` | phrasing | Guiding a group to agreement while saving everyone's face | — | `steering-a-discussion` | CEFR (shared id); [I] |
| `explaining-how-a-text-works` | phrasing | Explaining slant, register and irony in a news piece, speech or column | — | `synthesis-of-sources` | CEFR (shared id); [I] |
| `fine-modification` | phrasing | Precise qualification with particles, adverbs and aspect, keeping focus, aspect and clitic order under control | — | `hedging-and-nuance` | CEFR (shared id); [I] |
| `genre-conventions` | phrasing | Writing to the conventions of column, speech, review and formal letter | — | `literary-and-journalistic-register` | CEFR (shared id); [I] |
| `managing-online-friction` | phrasing | Calming bashers and handling misunderstandings with tact | — | `online-tone-and-register` | CEFR (shared id); [I] |
| `self-repair-and-restructuring` | phrasing | Rephrasing mid-sentence so smoothly that listeners barely notice, re-choosing the verb's focus and keeping markers and clitics right in the new structure | — | `register-switching` | CEFR (shared id); [I] |
| `social-meaning-of-variation` | register | What Taglish, conyo, provincial and deep Tagalog say about class, region and identity | — | `register-switching`, `taglish-social-varieties` | CEFR (shared id); [I] |
| `institutional-and-diplomatic-register` | register | Government, church and diplomatic Filipino | — | `professional-writing-register` | CEFR (shared id); [I] |
| `cross-cultural-mediation` | register | Mediating between the Philippines, the diaspora and outsiders | — | `explaining-cultural-references` | CEFR (shared id); [I] |

**Placement.** C2 is recognition of regional and older Tagalog, plus mediation between the
Philippines, the diaspora and outsiders, which is the heritage learner's real goal.

---

## Vocabulary targets per level

**Method** (as `curriculum-map.md` §9 and `vocabulary-frequency-plan.md`): the thematic
concepts above are the spine. Vocabulary growth comes from a **spoken frequency list** fed
through tap-to-learn, reviews and micro-drills, most frequent first, with ranks kept
server-side. The build plan, corpora and licences are in `docs/languages/tl.md`.

The list is built from real speech:
- YouTube captions of Okiri's pool;
- FLEURS `fil_ph` transcripts;
- radio transcribed by the speech worker.

It is built the way `lingala-frequency.md` built Lingala's, and checked against FineWeb-2
`fil_Latn` web text.

**Settled in the migration (9 Dec 2026):** the interim notes had proposed filtered FineWeb-2
(ODC-By 1.0) as the interim base ranking, against this section and the brief
(`docs/languages/tl.md` §2.1, "never the ranking source"). ODC-By 1.0 is not in the licence set
`docs/languages/STANDARD.md` §2.4 allows for a primary source, so the frequency plan
(`docs/curriculum/frequency/tl.md`) now names FLEURS `fil_ph` as the primary (treated as
CC BY-SA 4.0, the stricter of the FLEURS card's CC BY 4.0 and the CC BY-SA 4.0 of the FLORES
sentences it reads), re-ranked by Okiri's own caption counts, with FineWeb-2 as an internal
cross-check only. Whether ODC-By 1.0 should join the allowed set is judgement call 15.

| Level | Receptive target (cumulative lemmas) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family and kin terms, food, numbers in three systems, town, transport, the respect words |
| A2 | ~2,000 | Shopping, travel, health, routine, leisure, feelings, weather, the Spanish loan layer |
| B1 | ~3,000 | Work (including BPO), school, technology, housing, admin, values vocabulary |
| B2 | ~5,000 | News, politics, economy and remittances, disasters and environment, arts |
| C1 | ~7,000+ | Academic Filipino, proverbs, slang and deep Tagalog for recognition |
| C2 | ~10,000+ | Literary and rare words, connotation |

**These are planning numbers, not research findings.** They follow the creole and African
maps (lower than es and fr above B2), because:
- much higher-register vocabulary is English inside Taglish;
- English spans are not counted as Tagalog lemmas *(judgement)*.

**Counting.** Counts are of **roots plus affix pattern** (a "lemma" is the root, with the
productive affixes stripped). Tagalog verbs carry many affix and aspect forms, so the
frequency list needs a Tagalog morphological analyser before ranking
(`docs/languages/tl.md` §2).

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Five vowel letters. In native words [i]/[e] and [u]/[o] were historically one
sound each, and spelling still varies (`five-vowels-tl`) [I]. Vowels are not reduced to a
schwa, but casual speech raises and drops some unstressed vowels [I].

**Consonants** [I]:
- **Stops:** /p t k b d g/, with p t k unaspirated.
- **The glottal stop /ʔ/ is a full consonant,** at word ends, before every written initial
  vowel and between vowels. Ordinary spelling does not show it (`glottal-stop`).
- **Nasals:** /m n ŋ/, with /ŋ/ also at the start of words (`ng-velar-nasal`).
- **Fricatives:** /s h/, plus /f v z/ and others in loans.
- **Others:** a tapped /ɾ/, /l/, /w j/, and /tʃ dʒ/ in loans and in fast speech (*tiyan*,
  *diyan*).
- **d and r alternate** in some words and particles (`d-r-alternation`).

**Stress and the glottal stop distinguish words.** Dictionaries mark four word classes
(called *malumay*, *mabilis*, *malumi* and *maragsa*) by penultimate or final stress and the
presence of a final glottal stop [I]. The everyday spelling Okiri uses does not mark them, so
the pronunciation card shows them from the lexicon (`stress-and-accent-marks`).

**Rhythm and intonation.** Syllable-timed rhythm [I]. Melody does much of the work of
attitude together with the sentence-final particles (`intonation-and-particles`,
`expressive-intonation`).

**The hard sounds, by native language:**
- initial ng (en, es, pt-BR, fr, hi);
- the glottal stop (everyone, and especially French and Spanish speakers, who do not hear it
  as a consonant);
- the tap (en, zh-Hans);
- unaspirated stops (en, zh-Hans);
- stress placement (fr).

**What a transcript can and cannot score.** The speaking engine sees a recogniser's
transcript, not phones [I].
- **Can be inferred, weakly:** a wrong stress or missing glottal stop that yields another word
  in the lexicon; a dropped marker or particle; a wrong affix or aspect form.
- **Cannot be scored from a transcript:** the glottal stop where no minimal pair exists, vowel
  quality, the tap, aspiration and intonation.
- **No vendor scores Filipino pronunciation.** Azure's pronunciation assessment does not list
  fil-PH [V-doc: `docs/languages/tl.md`]. The pronunciation card therefore needs Okiri's own
  approach: comparison with reference audio, plus phone-level scoring from an open model. The
  card stays outside level-up (D8). This does not block launch, because the owner accepted
  less exact pronunciation feedback for these languages.

---

## Contrast notes per native language

Notes on concepts, keyed by id, not new concepts. All are [I].

### English (en), including Filipino-American heritage learners

**For non-heritage learners:**
- **No grammatical equivalent of focus** (`in-object-focus`, `focus-selection`).
  - Learners overuse actor focus with definite objects.
  - They try to build a passive (`agentless-object-focus`).
- **Predicate-first order and no copula** (`predicate-first-order`): learners insert a "be"
  word, or put the subject first and overuse *ay* (`ay-inversion`).
- **Aspect, not tense** (`um-verbs-aspect`): the contemplated and ongoing forms are not future
  and present, and the completed form is not the past.
- **Clitic placement** (`clitic-pronoun-position`, `enclitic-order`): English word order puts
  pronouns in the wrong place.
- **One "we" in English** (`inclusive-exclusive-we`).
- **Respect** (`po-opo-respect`, `kinship-address-terms`): English "you" has no respect form;
  *po* must be practised until it is automatic.
- **Pronunciation:**
  - English aspirates p t k;
  - English has no initial ng;
  - English speakers drop glottal stops.

**For heritage learners:**
- They usually control `ang-exclamatives`, `basic-particles` and the frequent chunks.
- They usually lack:
  - focus choice;
  - `po-opo-respect` in production;
  - `nang-vs-ng` spelling;
  - formal register;
  - confidence to produce more than chunks.
- They should test into A2 or B1 with targeted review, not restart at A1.

### Spanish (es)

- **The Spanish loan layer is a big head start** (`spanish-loan-layer`, `days-months-seasons`,
  `three-number-systems`).
- **But many loans shifted meaning or form** (`false-friends`).
- **Spanish clock time is the Tagalog default** (*alas-tres* [I]), which Spanish speakers get
  for free.
- **Grammar transfer is nil:** focus, aspect, markers and clitic placement are all new. The
  pro-drop habit helps a little (`clitic-pronoun-position`: pronouns are short and unstressed).
- **Pronunciation:**
  - Spanish has the tap and unaspirated stops (positive transfer);
  - Spanish does not have the glottal stop or initial ng.

### Chinese, Simplified (zh-Hans)

- **No inflection in Chinese.** Tagalog infixes (-um-, -in-) and reduplication for aspect are
  new; Mandarin aspect particles help with the idea of aspect but not the form
  (`um-verbs-aspect`).
- **Topic prominence** in Mandarin helps with the idea of an *ang*-topic (`ang-topic-marker`).
- **Pronunciation:** Mandarin final-consonant limits make Tagalog final consonants and the
  glottal stop harder (`glottal-stop`).
- **Tone transfer:** Tagalog has no tones; learners may put pitch on every syllable
  (`stress-and-accent-marks`).
- **Respect:** *po* has no direct Mandarin equivalent, though honorific awareness transfers
  (`po-opo-respect`).

### Hindi (hi)

- **Word order:** Hindi is verb-final and Tagalog predicate-first (`predicate-first-order`).
- **Case and postpositions:** Hindi case postpositions map loosely onto *ng* and *sa*
  (`ng-marker`, `sa-marker`), which helps the idea of markers.
- **Ergative-like alignment:** Hindi has ergative alignment in the perfective, which some
  analyses relate to Tagalog object focus [I]. Treat this as a possible help, not a rule
  (`in-object-focus`).
- **Respect:** Hindi *aap* and plural respect map well onto *kayo* to one person
  (`po-opo-respect`).
- **Pronunciation:**
  - Hindi has unaspirated stops and the tap (positive transfer);
  - Hindi has no initial ng and no glottal stop.

### Portuguese, Brazil (pt-BR)

- **Spanish-derived loans are recognisable** through Portuguese cognates
  (`spanish-loan-layer`), with more false friends than for Spanish speakers (`false-friends`).
- **Grammar transfer is nil** (focus, aspect, markers).
- **Pronunciation:**
  - Brazilian Portuguese reduces unstressed vowels and palatalises t and d before i; both must
    be avoided (`five-vowels-tl`);
  - Portuguese has no glottal stop.

### French (fr)

- **French stresses the final syllable by phrase**, so learners struggle with lexical stress
  and stress-based pairs (`stress-and-accent-marks`).
- **No glottal stop** (`glottal-stop`).
- **Grammar transfer is nil;** a few Spanish loans are recognisable through French cognates.
- **Respect:** *vous* to one person maps well onto *kayo* for respect (`po-opo-respect`).

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These concepts are proved by listening and multiple choice,
   never by typed or spoken production:
   - `instrumental-ipang`
   - `taglish-social-varieties`
   - `deep-affixation-recognition`
   - `youth-slang-recognition`
   - `deep-tagalog-lexicon`
   - `strong-language-awareness`
   - `regional-tagalog-recognition`
   - `archaic-literary-forms`
   - `regional-accents`

   Four of them are grammar, and the mastery rule wants one productive use for grammar:
   - `instrumental-ipang`;
   - `deep-affixation-recognition`;
   - `regional-tagalog-recognition`;
   - `archaic-literary-forms`.

   They need the same recognition-only exemption that `ln.md` §12 asks the FE-21 owner for.
   Today the app's only recognition-only list (`ConceptTaxonomy.recognitionOnlyIds`) holds two
   French ids, and the tl row format has no productive flag, so the exemption needs a per-row
   flag in the bundle, not only the words "recognition only" in the description (review B3).
   `cando.c2.grammar` is also served by two productive concepts, `fine-modification` and
   `self-repair-and-restructuring`, so C2 grammatical control is not proved by recognition
   alone.
   `ay-inversion` is **not** recognition only, because natives produce it in formal speech.
   It is recognised at A2 and produced at B1 through `formal-register`.
2. **Taglish grading.**
   - **Accept:** any answer where the Tagalog frame is right and the English words are ones
     natives use, and any pure-Tagalog answer.
   - **Flag, don't fail:** heavy English where the item asks for formal register (B1 and up).
   - **Never require:** an English insertion.
3. **Focus grading.** Grammar items on focus need matchers at the morpheme level:
   - the affix;
   - the aspect form;
   - the marker on the topic;
   - the ng/sa phrase.

   "Wrong focus but understandable" is a different error from a wrong aspect.
4. **Spelling tolerance.**
   - **Accent marks:** never required.
   - **ng for nang:** accepted at A1–A2 and flagged from B1.
   - **Chat spellings:** common ones accepted at every level (*'yung*, *kase*, *pano*), but not
     shown as Okiri's own spelling.
5. **Attestation for slang and idiom.** Following `ln.md` §12, slang, idiom, *hugot* and
   proverb items must use only expressions attested in Okiri's captions or a cited source,
   never invented ones.

---

## Judgement calls to verify

1. **Every level placement tagged [I] or *(judgement)*,** starting with:
   - object focus at A2 and full focus selection at B1;
   - `discourse-particles` at B1;
   - `ma-perception-verbs` and `nakaka-adjectives` at A2.

   Check them against the sequence of a US university Filipino program (Hawai'i or UCLA)
   and with a native-speaker teacher.
2. **The Taglish policy:**
   - which English words count as "what natives say" at each level;
   - whether the grader's Taglish acceptance list should come from the frequency list (English
     spans with high counts in Okiri's own captions).

   The recommendation is yes, data-driven *(judgement)*.
3. **Every example form in this file** (all [I]) needs native verification before content is
   written on it. In particular:
   - the aspect forms of mag- and ma- verbs;
   - `recent-perfective-ka`;
   - the stacked-affix examples.
4. **The recognition-only list:** confirm with native speakers which items natives genuinely
   do not produce, especially:
   - `instrumental-ipang`;
   - `deep-tagalog-lexicon`;
   - that the dual reading of *kita* (you and I) is rare and recognition only, while the
     portmanteau *kita* (= *ko* + *ka*) is taught from A1 in `ng-pronouns`.
5. **The orthography date and details:** confirm 2013 against 2014 and the current loanword
   rules from the KWF's own publication (kwf.gov.ph returned 403 to the script today).
6. **The frequency claims behind `three-number-systems`, `ang-exclamatives`,
   `basic-particles` and `ma-perception-verbs`:** confirm with the spoken frequency list.
7. **Vocabulary targets:**
   - no Tagalog per-level vocabulary measurement exists that I know of;
   - the planning numbers follow the creole maps.
8. **Heritage placement:** the level check must place heritage speakers by what they produce,
   not what they understand. Their receptive level may be two bands above their productive
   one.
9. **Tagalog vs Filipino naming** in the app and store listing. Some Filipinos prefer
   "Filipino" for the national language. The recommendation is "Tagalog (Filipino)"
   *(judgement)*; ask community partners.
10. **Moved shared ids** (`weather-vocab` and `clothing-vocab` to A2).
11. **Pronunciation scoring:** confirm that no vendor offers Filipino pronunciation
    assessment, and choose the own-model route (`docs/languages/tl.md` §4).
12. **Implementation-list order across categories** (review log D3): the list is ordered by
    level and then category, so `introducing-yourself` (phrasing) precedes its prerequisite
    `greetings-politeness` (register). If the bundle loader ever uses row order as teaching
    order, a topological sort in the loader settles it; the owner decides whether that is needed.
13. **The label rule for target-language text** (review log D4): fixed formulae of up to three
    words with no writer-built clause count as labels. The owner may want the stricter rule
    (single words only), which would touch about 20 example cells.
14. **Mastery evidence** (review log D5): the `MasteryRule` owner signs off the notes' default
    mastery and evidence rule, the shared CEFR-band rubric for AI-judged items, and whether
    per-concept feed items are needed in data. Spoken mastery waits for a tl learner recogniser.
15. **Frequency primary and ODC-By** (review log D6): whether ODC-By 1.0 joins the STANDARD
    allowed licence set so that filtered FineWeb-2 can rank again, and the lawyer questions on
    Common Crawl's third-party-rights clause and on a server-side MIT model trained partly on
    GPL-3.0 data (calamanCy / TLUnified-NER).
16. **Clitic order** (review log D7): the inner order of the rarer second-position particles in
    `enclitic-order` is unverified and not tested; reading Schachter & Otanes 1972 ch. 6 settles
    it.
17. **Forms checked only from memory** (review log D8): the *ni-* allomorph of *-in-*, the *nang*
    function list, *magsi-*/*magsipag-* as literary, the range of stative *naka-*, the strength
    order *baka*/*siguro*/*malamang*, *sinuman*/*anuman*/*kailanman*, which reduplication
    patterns are productive, *galing* against *mula*, and the KWF hyphen rules. Reading
    S&O72 ch. 5–6 and the KWF *Manwal* settles most; no content is written on them until then.
18. **FE-21 exemption and a per-row recognition-only flag** (review log D9) for
    `instrumental-ipang`, `deep-affixation-recognition`, `regional-tagalog-recognition` and
    `archaic-literary-forms`; `ConceptTaxonomy.recognitionOnlyIds` holds only two French ids.
19. **Leipzig and machine-translated web text** (review log D10): retry the Leipzig Tagalog
    download page from a normal browser (anti-bot page today), and replace the word-list spam
    filter and the `tl.`/`fil.` subdomain rule with a classifier before the FineWeb-2
    cross-check is run on the 3.6 GB train file.
20. **Index count** (review log D11): `docs/curriculum/README.md` still lists tl at 202
    (55/43/39/27/22/16); it should read 217 (55/53/43/28/22/16). The index owner updates it.
21. **`interjections-tl` category** (review log D12): filed as vocabulary (counts for level-up);
    moving it to phrasing is a category change only, no rename.
22. **Second concept for pseudo-verb + infinitive** (review log D1): the resolver kept one
    concept with B's prerequisite edge; a separate pseudo-verb + infinitive concept would be a
    new id, the owner's call.
23. **The *sala* stress set** (review log D14, post-migration check C3): Wikipedia's homograph
    table glosses unaccented *sala* as 'fault', against the checker's [I] knowledge (*salà*
    'fault, error', *sala* 'living room'). The set was taken out of `stress-and-accent-marks`;
    a dictionary (UP Diksiyonaryong Filipino or Rubino) settles the four glosses before it
    returns.
24. **Pitfalls of phrasing and register entries** (review log D15, post-migration check C12):
    the migration filled these with the former "Register boundary" text (some read only
    "neutral" or "formal"), not with learner errors as STANDARD §2.2 asks. The owner decides
    whether a writing pass replaces them with typical errors by native language.

---

## Sources

**Checked today (8 December 2026):**
- **Schachter, P. & Otanes, F. T. (1972).** *Tagalog Reference Grammar.* Berkeley: University
  of California Press. Bibliographic details checked through the Glottolog, WALS and
  HathiTrust records (https://glottolog.org/resource/reference/id/117594). The text was not
  re-read.
- **Filipino orthography** (Wikipedia, https://en.wikipedia.org/wiki/Filipino_orthography),
  read for these KWF rules [V, secondary]:
  - the 28-letter alphabet (1987);
  - the 2013 *Ortograpiyang Pambansa* (in effect 2014);
  - optional accent marks;
  - the ng/nang distinction;
  - the loanword rules.
- **Azure Speech language support** (pronunciation assessment table of 33 locales read 2026-12-09, fil-PH absent; fil-PH present in speech to text, text to speech, language identification and video translation) [V Azure Speech language support, learn.microsoft.com, read 2026-12-09]:
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support.
- **FLEURS `fil_ph`** transcripts (Hugging Face `google/fleurs`):
  https://huggingface.co/datasets/google/fleurs.

**Identified, not opened [I]:**
- **KWF library catalogue** entry for the *Manwal sa Masinop na Pagsulat* (2014, ed. V. S.
  Almario), https://library.kwf.gov.ph/bib/1571, seen only in search results; a fetch on 2026-12-09 of https://library.kwf.gov.ph/bib/1571 returned only a bot-protection page (Anubis), so the record stays unread [I].

**From knowledge, not checked in this session [I]:**
- Kroeger, P. (1993). *Phrase Structure and Grammatical Relations in Tagalog.* Stanford: CSLI.
- Himmelmann, N. P. (2005). "Tagalog." In A. Adelaar & N. P. Himmelmann (eds.), *The
  Austronesian Languages of Asia and Madagascar*, 350–376. London: Routledge.
- Ramos, T. V. (1971). *Tagalog Structures.* Honolulu: University of Hawai'i Press.
- Rubino, C. (1998/2002). *Tagalog-English, English-Tagalog Dictionary.* New York: Hippocrene.
- Bautista, M. L. S. (2004). "Tagalog-English code switching as a mode of discourse." *Asia
  Pacific Education Review* 5(2), 226–233.
- Thompson, R. M. (2003). *Filipino English and Taglish: Language Switching from Multiple
  Perspectives.* Amsterdam: John Benjamins.
- UP Diksiyonaryong Filipino (Almario, ed.), for spelling and senses.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`;
- `docs/curriculum/es.md`, `ht.md`, `sw.md`, `ln.md` (format, recognition-only convention);
- `docs/language-opportunity-research.md` (Tagalog row, S6, S10, S16–S20);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/vocabulary-frequency-plan.md` and `docs/lingala-frequency.md`;
- `docs/languages/tl.md` (the launch brief that goes with this map).

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, built in the migration (9 Dec 2026)
from the interim notes' completeness table (old §1, checklist rows G1–G30, P1–P6, V1–V4,
R1–R4, S1–S3) and this map. Every domain of STANDARD §3.3 has a row; every shared id of
`can-do.md` §2 is in the map, so no `shared:` row is needed [V computed: acceptance suite C2];
the language-specific concepts that no domain row names are in the `specific` rows. Notes are
[I] unless tagged. Old checklist rows with no domain here: S2 (typing and input) is covered by
grader normalisation (curly and straight apostrophes, hyphen forms, *n* for *ñ*, accent marks
never required) and S3 (reading aids) by the pronunciation card, as the interim table said.

```coverage
g-nominal-classification | personal-name-markers | No grammatical gender, noun class or classifiers [I]; the one nominal split the grammar marks is personal names (si, ni, kay) against common nouns (ang, ng, sa)
g-determiners-definiteness | ang-topic-marker, ng-marker, sa-marker | No articles; definiteness and specificity come from ang against ng and from the verb's focus [I]
g-number | ang-topic-marker, quantifiers-tl | Plural is the optional particle mga; numerals take the linker and no classifier [I]
g-personal-reference | ang-pronouns, ng-pronouns, sa-pronouns, inclusive-exclusive-we, clitic-pronoun-position | Three pronoun sets matching the markers, short pronouns in second position, inclusive and exclusive we, kita as ko plus ka
g-present-nonpast | um-verbs-aspect, mag-verbs-aspect | Aspect, not tense: the ongoing or habitual form covers the present
g-core-irregular-verbs | predicate-first-order, existential-may-wala, pseudo-verbs-gusto | No irregular conjugation [I]; be has no verb (predicate first), have and there is are may, mayroon and wala, and the uninflected pseudo-verbs carry want, need and can
g-copula-existential | predicate-first-order, existential-may-wala, sa-marker, demonstratives-tl, stative-naka | No copula; nasa locates, may and wala state existence, the nandito series says being here or there
g-possession | ng-pronouns, sa-pronouns, ng-marker, existential-may-wala | Possessor after the noun with ng, before it with a sa-pronoun and the linker; have is may or mayroon
g-negation-basic | negation-hindi-huwag | hindi, wala and huwag, with the short pronoun moving after hindi
g-questions-basic | yes-no-questions-ba, question-words-tl | The particle ba or rising intonation; question words first
g-modification-basic | ma-adjectives, linker-na-ng | Adjectives on either side of the noun with the linker; no agreement except optional plural
g-space-basic | sa-marker, demonstratives-tl, directions-vocab, spatial-nouns-motion-tl | sa for place and direction; relational nouns at A2
g-modality-basic | pseudo-verbs-gusto | gusto, ayaw, kailangan, puwede and dapat before an infinitive or a noun
g-future-near | um-verbs-aspect, mag-verbs-aspect, future-plans | The contemplated aspect form, with time words, for plans
g-past-core | um-verbs-aspect, mag-verbs-aspect, in-object-focus, past-time-reference | The completed aspect form for completed events; first met at A1 with the aspect forms
g-past-aspect | past-time-reference, recent-perfective-ka, past-narrative-aspect, aspect-nuance | Aspect is the core of the verb: completed against ongoing in the past, and the recent perfective
g-future-simple | future-plans | No separate future: the contemplated aspect serves both near and later future
g-object-reference | in-object-focus, i-object-focus, an-locative-focus, focus-choice-basic, ng-pronouns | Objects are marked by the verb's focus and the markers, not by object pronoun forms
g-reflexive-middle | reflexive-sarili, ma-intransitive-verbs, involuntary-na | sarili for reflexive and emphatic self; ma- intransitives and involuntary na- forms for middle-like meanings
g-imperative | imperatives-tl, paki-requests | Infinitive with ka or kayo (mo or ninyo with object focus), tayo for let's, paki- and pa- requests
g-comparison | comparatives-mas | mas, kaysa, pinaka-, kasing-
g-adverbs | intensifiers-tl, time-frequency-tl, manner-adverbs | Degree and frequency words at A2; manner with the linker or nang at B1
g-time-relations | recent-perfective-ka, pa-na-nuances, time-frequency-tl, past-time-reference | just (ka- plus reduplication), still and already (pa, na), frequency and duration
g-deixis | demonstratives-tl, manner-demonstratives-tl | Three-way distance; the manner series ganito, ganyan, ganoon
g-quantity | quantifiers-tl, ordinal-distributive-numbers, numbers-time | Quantifiers with the linker; ordinals and distributives
g-relative-basic | relative-linker-clauses | The linker as relative marker, with the focus restriction on the head
g-necessity-obligation | pseudo-verbs-gusto | kailangan and dapat (pseudo-verbs); no separate obligation construction at this level
g-word-order-clauses | predicate-first-order, clitic-pronoun-position, enclitic-order, ay-inversion, complement-clauses-tl | Predicate-first, second-position clitics, the marked ay order, na and kung clauses after the main clause
g-case-system | ang-topic-marker, ng-marker, sa-marker, personal-name-markers | No case inflection on nouns; the phrase markers ang, ng and sa (si, ni, kay with names) do the relational work of case
g-conditional-hypothesis | kapag-when, kung-conditionals | kapag for whenever and real future conditions, kung for open conditions
g-mood-intro | sana-optative, epistemic-baka-siguro | No subjunctive; wishes with sana and likelihood with baka and siguro
g-anteriority-past | past-narrative-aspect, time-clauses-tl | No pluperfect; the past before the past is shown by time clauses (bago, pagkatapos) and narrative aspect
g-pronoun-system-extended | sa-pronouns, demonstratives-tl, question-words-tl, indefinites-kahit | Possessive sa-pronouns, demonstrative pronouns, kanino, kahit plus a question word
g-relative-extended | relative-linker-clauses, focus-selection | Only the topic relativises, so relativising other roles means choosing the verb's focus
g-nonfinite-basic | pseudo-verbs-gusto, para-purpose, pag-gerund | The infinitive after pseudo-verbs and para; pag- and pagka- nominalisations
g-reported-speech-basic | reported-speech-daw, complement-clauses-tl | The hearsay particle daw or raw; sabi and tanong with na and kung
g-negation-extended | negative-indefinites-tl, pa-na-nuances | wala plus the linker, kailanman, hindi na and hindi pa
g-passive | agentless-object-focus, in-object-focus, focus-selection | No passive: object focus with the actor left out is the equivalent
g-counterfactual-past | counterfactuals | kung … sana with completed forms
g-mood-full | counterfactuals, aspect-nuance, epistemic-baka-siguro | No mood category; irrealis is sana, kung … sana, baka and the contemplated form for the hypothetical
g-reported-speech-full | reported-speech-daw, complement-clauses-tl, relaying-detailed-arguments | Reported questions with kung; no tense shift because Tagalog marks aspect, not tense
g-future-anteriority | time-clauses-tl, kapag-when, aspect-nuance | No future perfect; anteriority in the future by kapag and pagkatapos clauses and the particle na
g-causative | causative-pa | magpa-, pa- … -in, ipa-
g-information-structure | ang-clefts, ay-inversion, nominalised-predicates, focus-selection | Clefts with ang, ay inversion, focus choice as topic selection
g-nonfinite-advanced | pag-gerund, relative-linker-clauses, formal-syntax-control | Verb forms with the linker work as participle-like modifiers; pag- nominalisations; long formal clauses at C1
g-indefinites | indefinites-kahit, negative-indefinites-tl | kahit plus a question word; sinuman and anuman (formal)
g-literary-forms | deep-affixation-recognition, archaic-literary-forms | Recognition only
g-sequence-of-tenses | past-narrative-aspect, time-clauses-tl | No tense, so no sequence of tenses; the question becomes aspect choice across clauses
g-formal-syntax | formal-syntax-control, ay-inversion, formal-connectors | Long ay sentences, formal connectors, stacked relatives
g-aspectual-periphrases | recent-perfective-ka, repetitive-actions, aspect-nuance | Phase and aspect by affix, reduplication and particles rather than auxiliaries
g-nominal-style | nominalised-predicates, pag-gerund, formal-syntax-control | pag- and pagka- nominalisations and nominalised predicates
p-segmental-inventory | five-vowels-tl, glottal-stop, ng-velar-nasal, tapped-r-and-plain-stops, d-r-alternation | See docs/curriculum/phonology/tl.md
p-sound-spelling | spelling-ng-mga, stress-and-accent-marks, hyphen-and-loan-spelling, nang-vs-ng | KWF spelling; ng and mga, the hyphen, nang against ng
p-alphabet-script | alphabet-and-spelling-aloud, spelling-ng-mga | Latin script, the 28-letter alphabet; English letter names for spelling aloud
p-prosody-word | stress-and-accent-marks | Lexical stress and final glottal stop; no tone
p-intonation | question-intonation, intonation-and-particles, expressive-intonation | Question rise; particle melodies; expressive contours at C1
p-connected-speech | colloquial-contractions, affix-sound-changes, nasal-assimilation, connected-speech-reductions | Contractions, affix sound changes, nasal assimilation, fast-speech reductions
p-varieties | regional-accents, regional-tagalog-recognition | Recognition only
r-address-system | po-opo-respect, kinship-address-terms, greetings-politeness | po and opo, plural you for one person, kin titles
r-spoken-vs-written | colloquial-contractions, informal-messages, formal-register, taglish-register-choice | Chat spellings and contractions against formal Filipino; Taglish where it fits
r-register-levels | formal-register, taglish-register-choice, register-switching | Formal Filipino, everyday Taglish, English-heavy speech
r-informal-and-youth | youth-slang-recognition, taglish-social-varieties, strong-language-awareness | Recognition only
v-variety-and-borrowing | spanish-loan-layer, english-words-tagalog-grammar, taglish-everyday-register, deep-tagalog-lexicon | The Spanish loan layer, English inside Taglish, purist coinages for recognition
v-confusable-verbs | um-mag-contrast, false-friends | Roots that change meaning with -um- or mag-; shifted loans
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, institutional-and-diplomatic-register | Barangay and government offices, then institutional Filipino at C2
specific | ang-exclamatives, nakaka-adjectives | Exclamative ang plus root and affective nakaka- adjectives
specific | basic-particles, discourse-particles, tag-questions-diba, interjections-tl | Second-position and final particles, tags and reaction words
specific | ma-perception-verbs, abilitative-maka, social-maki, reciprocal-mag-an, benefactive-ipag, instrumental-ipang, stacked-affixes, creative-affixation | Verb affixes beyond the core focuses: perception and abilitative ma-/maka-, social maki-, reciprocal, benefactive, instrumental, stacked and playful affixation
specific | reduplication-tl | Reduplication beyond aspect
specific | three-number-systems | Native, Spanish-derived and English numbers by context
specific | religion-and-fiesta-vocab-tl, cultural-values-vocab, indirect-refusals-hiya | Culture-bound vocabulary and face
specific | ellipsis-and-reference-tl | Zero topics and reference tracking across focus changes
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Tagalog bundle loaded by language code (`tl`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (55 concepts)

```concepts
predicate-first-order | Predicate-first sentences | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | The basic order: the predicate (a noun, adjective or verb) comes first and the ang-phrase it is about follows; there is no verb to be
ang-topic-marker | Ang and mga | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.reading | Ang marks the noun the sentence is about (the topic, usually definite); mga before a noun marks plural
ng-marker | Ng (possessor and non-topic) | grammar | A1 | ang-topic-marker | cando.a1.grammar | The marker ng (written ng, said nang) for possessors and for non-topic actors and objects, which are often indefinite
sa-marker | Sa and nasa (place, direction, recipient) | grammar | A1 | ang-topic-marker | cando.a1.grammar, cando.a1.mediation | Sa for place, direction, recipient and definite non-topic objects; nasa and nasaan for where something or someone is
personal-name-markers | Si, ni, kay | grammar | A1 | ang-topic-marker, ng-marker, sa-marker | cando.a1.grammar | The markers used with personal names: si (topic), ni (possessor or actor), kay (sa-type), and plural sina, nina, kina
ang-pronouns | Topic pronouns | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.speaking | Ako, ka or ikaw, siya, kami, tayo, kayo, sila: the topic pronouns, with ka after the predicate and ikaw at the start; siya for he and she alike
inclusive-exclusive-we | Tayo vs kami | grammar | A1 | ang-pronouns | cando.a1.grammar, cando.a1.interaction | Two words for we: tayo includes the listener and kami excludes them, with the matching natin and namin; kita as the dual you and I is rare and for recognition only (the common kita is the ko plus ka form under ng-pronouns)
ng-pronouns | Ng pronouns (ko, mo, niya …) | grammar | A1 | ang-pronouns, ng-marker | cando.a1.grammar, cando.a1.speaking | Ko, mo, niya, namin, natin, ninyo, nila: possessors after the noun and non-topic actors after the verb; kita replaces ko plus ka (I as actor, you as topic), while ko plus kayo stays two words
sa-pronouns | Sa pronouns and possession (akin, iyo …) | grammar | A1 | ng-pronouns, sa-marker | cando.a1.grammar | Akin, iyo, kaniya, amin, atin, inyo, kanila: possession before the noun with the linker, as a predicate (mine), and after sa
linker-na-ng | The linker (na, -ng, -g) | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.writing | The linker that joins a modifier and a noun in either order: -ng after a vowel, -g after n, na after other consonants
ma-adjectives | Adjectives (ma- and bare roots) | grammar | A1 | linker-na-ng | cando.a1.grammar, cando.a1.speaking | Ma- adjectives and bare-root adjectives, placed before or after the noun with the linker, and their plural with mga
ang-exclamatives | Ang + adjective root (how …!) | grammar | A1 | ma-adjectives, ang-topic-marker | cando.a1.grammar, cando.a1.listening | Ang plus the adjective root for how hot, how pretty: the most frequent evaluative frame in vlogs and conversation
demonstratives-tl | Demonstratives and place words | grammar | A1 | ang-topic-marker | cando.a1.grammar, cando.a1.mediation | Ito, iyan, iyon with their ng and sa forms, a three-way distance system, dito, diyan, doon, the spoken 'to, 'yan, 'yun, and nandito, nandiyan, nandoon (formal narito, nariyan, naroon) for being here or there
existential-may-wala | May, mayroon, wala | grammar | A1 | ng-marker | cando.a1.grammar, cando.a1.interaction | May and mayroon (spoken meron) for there is and have, wala for there is not and do not have; may goes straight before the noun
negation-hindi-huwag | Hindi, wala and huwag | grammar | A1 | predicate-first-order, existential-may-wala | cando.a1.grammar | Hindi negates a predicate, wala negates existence and having, huwag (spoken 'wag) negates a command
clitic-pronoun-position | Short pronouns move up | grammar | A1 | ang-pronouns, ng-pronouns, negation-hindi-huwag | cando.a1.grammar | Short pronouns sit right after the first word of the clause, so they come before the verb after hindi, a question word and similar words
um-verbs-aspect | Um- verbs and aspect | grammar | A1 | predicate-first-order, ang-pronouns | cando.a1.grammar, cando.a1.speaking | Actor-focus -um- verbs in four forms: infinitive, completed, ongoing or habitual, and contemplated; Tagalog marks aspect, not tense
mag-verbs-aspect | Mag- verbs and aspect | grammar | A1 | um-verbs-aspect | cando.a1.grammar | Actor-focus mag- verbs and their nag-, nag- plus reduplication and mag- plus reduplication forms, for many everyday activities
pseudo-verbs-gusto | Gusto, ayaw, kailangan, puwede, dapat | grammar | A1 | ng-pronouns | cando.a1.grammar, cando.a1.interaction | Want, not want, need, can and should before an infinitive or a noun: gusto, ayaw and kailangan take a ng-actor; with puwede (formal maaari) and dapat the actor's form follows the next verb's focus, the ang-form plus the linker with an actor-focus verb and the ng-form with an object-focus verb
yes-no-questions-ba | Yes/no questions and ba | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.interaction | Yes/no questions by rising intonation, with or without the particle ba; answers oo, opo and hindi
question-words-tl | Question words | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.interaction | Ano, sino, kanino (whose, to or for whom), saan, kailan, bakit, paano, ilan, magkano, alin and nasaan, placed first and often followed by ang; gaano plus ka- and an adjective root for how big, how long or how far (recognised at A1, produced at A2)
basic-particles | Na, pa, lang, din/rin | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.listening | The first particles: na (already, now), pa (still, yet, more), lang (only, just) and din or rin (also)
paki-requests | Paki- and pa- requests | grammar | A1 | predicate-first-order | cando.a1.grammar, cando.a1.interaction | Paki- with a verb root for please do (you do it for me), against pa- with a root for let me have or may I get (the buying and borrowing frame); both taught as chunks at A1
imperatives-tl | Commands and let's | grammar | A1 | um-verbs-aspect, ang-pronouns | cando.a1.grammar | Commands with an actor-focus infinitive and ka or kayo (with an object-focus verb the addressee is the actor in the ng-form mo or ninyo, from A2), let's with tayo, and tara for come on, let's go
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use for them
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Native Tagalog numbers, how to say a price and a date, and telling the time
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Family members and kinship terms, with the separate words for older sibling and the in-law terms
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Common foods, drinks and meals (almusal, tanghalian, merienda, hapunan), rice words and street food
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects at home, many of them Spanish or English loans
colors-vocab | Colours | vocabulary | A1 | linker-na-ng | cando.a1.vocabulary | Colour words, most of them Spanish loans used with the linker
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, and masakit and sumasakit for saying what hurts
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Shops, the sari-sari store, market, church, mall, terminal and public places, and the signs that name them
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, sa-marker | cando.a1.vocabulary | Left, right, straight on, near, far, and the sa phrases of position
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, many of them English or Spanish loans
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days and months (Spanish-derived names, often said in English), the wet and dry seasons, and holidays
common-adjectives | Common adjectives | vocabulary | A1 | ma-adjectives | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | um-verbs-aspect, mag-verbs-aspect | cando.a1.vocabulary | The most frequent verb roots, learnt with the affix they take
three-number-systems | Which numbers natives use where | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Native numbers for counting small amounts, Spanish-derived numbers for clock time and many prices, English numbers for big amounts, phone numbers and years
five-vowels-tl | Vowels | pronunciation | A1 | - | cando.a1.phonology | Five vowel letters; i and e, and u and o, were once one sound each in native words, so their spelling varies; vowels are never reduced to a schwa
glottal-stop | The glottal stop | pronunciation | A1 | five-vowels-tl | cando.a1.phonology | The glottal stop is a real consonant: at the end of many words, before every written initial vowel and between vowels; ordinary spelling does not show it
ng-velar-nasal | Ng at the start of a word | pronunciation | A1 | five-vowels-tl | cando.a1.phonology | The ng sound anywhere in a word, including at the start, where English and Spanish speakers do not have it
stress-and-accent-marks | Stress and the accent marks | pronunciation | A1 | five-vowels-tl | cando.a1.phonology, cando.a1.reading | Stress and final glottal stop tell some words apart; the dictionary accent marks show both but are optional and rarely written
tapped-r-and-plain-stops | Tapped r and unaspirated stops | pronunciation | A1 | five-vowels-tl | cando.a1.phonology | A tapped r and p, t, k without the puff of air English adds
spelling-ng-mga | Spelling: ng, mga and the alphabet | pronunciation | A1 | ng-marker, ang-topic-marker | cando.a1.phonology, cando.a1.writing, cando.a1.reading | The written words ng (said nang) and mga (said manga), and the 28-letter Filipino alphabet with ñ and ng
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | spelling-ng-mga | cando.a1.phonology, cando.a1.writing | Spelling a name or email aloud: natives use the English letter names, while the old abakada names are taught in school
question-intonation | Question intonation | pronunciation | A1 | five-vowels-tl | cando.a1.phonology, cando.a1.listening | The rising melody that turns a statement into a yes/no question when ba is left out
introducing-yourself | Introducing yourself | phrasing | A1 | predicate-first-order, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, age, where you are from and live, your job, and whether you are Filipino-American or learning for family
likes-and-dislikes | Likes and dislikes | phrasing | A1 | pseudo-verbs-gusto | cando.a1.speaking, cando.a1.online | Saying what you like, love and dislike with gusto, ayaw and mahilig, and agreeing with din or rin
everyday-transactions | Everyday transactions | phrasing | A1 | three-number-systems, question-words-tl, paki-requests | cando.a1.interaction, cando.a1.listening | Buying at a store or market, asking the price, ordering food, riding a jeepney or tricycle and paying the fare
simple-online-posts | Simple online posts | phrasing | A1 | likes-and-dislikes, ang-exclamatives | cando.a1.online, cando.a1.writing | A short post or comment about what you did or liked, a reaction to a post, and a simple online form
relaying-simple-information | Relaying simple information | phrasing | A1 | three-number-systems, sa-marker | cando.a1.mediation, cando.a1.reading | Passing on a name, time, price or place from a sign, a notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Kumusta, salamat, pasensya, ingat and the greetings by time of day; leave-taking, and mano po to elders
po-opo-respect | Po, opo and plural respect | register | A1 | greetings-politeness, ang-pronouns | cando.a1.interaction, cando.a1.speaking | Po and opo with anyone older or in authority, and kayo and ninyo used to one person as extra respect
kinship-address-terms | Ate, Kuya, Tito, Tita, Lola | register | A1 | family-vocab, po-opo-respect | cando.a1.interaction, cando.a1.vocabulary | Kin terms used as titles for family and for strangers: Ate, Kuya, Tita, Tito, Lola, Lolo, and Manong and Manang
taglish-everyday-register | Taglish is normal | register | A1 | predicate-first-order | cando.a1.listening, cando.a1.vocabulary | Everyday Manila speech mixes English words into Tagalog sentences; the learner may use the English nouns natives use, and pure Tagalog is never wrong
```

### A2 (53 concepts)

```concepts
in-object-focus | -in verbs (object focus) | grammar | A2 | um-verbs-aspect, ng-pronouns | cando.a2.grammar, cando.a2.speaking | The object as topic: -in verbs in completed, ongoing and contemplated forms, with the actor in the ng-form
i-object-focus | i- verbs (object focus) | grammar | A2 | in-object-focus | cando.a2.grammar | I- verbs where the topic is the thing moved, given, put or cooked: ibigay, ilagay, iluto
an-locative-focus | -an verbs (location focus) | grammar | A2 | in-object-focus, sa-marker | cando.a2.grammar | -an verbs where the topic is the place, the person affected or the surface: puntahan, tulungan, bayaran
focus-choice-basic | Choosing actor or object focus | grammar | A2 | in-object-focus, mag-verbs-aspect | cando.a2.grammar, cando.a2.speaking | The A2 rule of thumb: a definite object becomes the topic with an object-focus verb; an indefinite one stays with ng after an actor-focus verb
ma-perception-verbs | Nakita, narinig, naintindihan | grammar | A2 | in-object-focus | cando.a2.grammar, cando.a2.listening | Ma- object-focus verbs of seeing, hearing, understanding and forgetting, much more frequent in speech than other forms of these roots
ma-intransitive-verbs | Ma- verbs (sleep, bathe, be scared) | grammar | A2 | um-verbs-aspect | cando.a2.grammar | Intransitive ma- verbs and their na-, na- plus reduplication and ma- plus reduplication forms, for body actions and states
nakaka-adjectives | Nakaka- (making you feel) | grammar | A2 | ma-adjectives, um-verbs-aspect | cando.a2.grammar, cando.a2.listening | Nakaka- plus a root for things that make you laugh, annoy you or embarrass you; constant in vlogs and comments; speech repeats the prefix syllable (the nakakatawa type) and formal writing the root's first syllable (the nakatatawa type), and both are accepted
recent-perfective-ka | Ka- (just did) | grammar | A2 | um-verbs-aspect, basic-particles | cando.a2.grammar | Ka- plus reduplication for an action just completed, usually with lang and the ng-actor
past-time-reference | Talking about the past | grammar | A2 | um-verbs-aspect, mag-verbs-aspect | cando.a2.grammar, cando.a2.speaking | The completed form with kahapon, kanina, noong and last week for past events; the ongoing form with dati or noon for past habits
future-plans | Talking about plans | grammar | A2 | um-verbs-aspect | cando.a2.grammar, cando.a2.speaking | The contemplated form with bukas, mamaya and next week for plans, and balak and plano for intentions
ang-clefts | Ang clefts (who did it) | grammar | A2 | ang-topic-marker, um-verbs-aspect | cando.a2.grammar, cando.a2.interaction | Putting a noun or pronoun first and the verb after ang to answer who or which: the cleft frame question word or pronoun + ang + verb
relative-linker-clauses | Relative clauses with the linker | grammar | A2 | linker-na-ng, um-verbs-aspect | cando.a2.grammar, cando.a2.writing | The linker as relative marker (the person who …), and why the verb's focus must match the noun being described
comparatives-mas | Mas, pinaka-, kasing- | grammar | A2 | ma-adjectives | cando.a2.grammar | Comparison with mas and kaysa (spoken kesa), the superlative pinaka-, and kasing- and pareho for equal
intensifiers-tl | Napaka-, sobrang, super | grammar | A2 | ang-exclamatives | cando.a2.grammar, cando.a2.speaking | Degree: napaka-, sobra plus the linker, the English super and very, reduplicated adjectives, and ang … ng … exclamations
enclitic-order | Order of stacked clitics | grammar | A2 | basic-particles, clitic-pronoun-position | cando.a2.grammar | The order when several short words stack after the first word: one-syllable pronouns (ko, mo, ka) first, then na or pa, then po or ho, then other particles such as din, lang and ba, with two-syllable pronouns (siya, kami, sila …) normally after the particles; the inner order of the rarer particles is unverified
pa-na-nuances | Na vs pa (anymore, not yet) | grammar | A2 | basic-particles, negation-hindi-huwag | cando.a2.grammar | Hindi na (not anymore), hindi pa (not yet), wala na, meron pa, and pa for more
kapag-when | Kapag and pag (when, whenever) | grammar | A2 | um-verbs-aspect | cando.a2.grammar | Kapag or pag with the contemplated or ongoing form for whenever and when in the future
para-purpose | Para and para sa | grammar | A2 | sa-marker | cando.a2.grammar | Purpose and beneficiary: para sa plus a noun, para plus an infinitive or clause
tag-questions-diba | Di ba, ha, 'no, eh | grammar | A2 | yes-no-questions-ba | cando.a2.grammar, cando.a2.interaction | Sentence-final tags and softeners: di ba (right?), ha (OK?), 'no, and eh for giving a reason
english-words-tagalog-grammar | English words in Tagalog grammar | grammar | A2 | mag-verbs-aspect, in-object-focus, taglish-everyday-register | cando.a2.grammar, cando.a2.online | How natives turn English roots into Tagalog verbs with affixes and aspect, and attach English adjectives with the linker
ay-inversion | Ay inversion | grammar | A2 | predicate-first-order | cando.a2.grammar, cando.a2.reading | The topic-first order with ay, usual in writing, news, speeches and prayer and rare in casual talk: recognised at A2, produced in formal register from B1
reflexive-sarili | Sarili (self, own) | grammar | A2 | ng-pronouns, sa-pronouns | cando.a2.grammar | Reflexive and emphatic self: sarili with a possessive pronoun, sarili as own with the linker, and mag-isa for by oneself
negative-indefinites-tl | Nobody, nothing, never | grammar | A2 | negation-hindi-huwag, existential-may-wala, question-words-tl, linker-na-ng | cando.a2.grammar | Nobody, nothing, nowhere, never: wala plus the linker before a noun or an indefinite, wala … kahit isa, hindi … kailanman, and the formal sinuman and anuman
quantifiers-tl | Lahat, marami, bawat | grammar | A2 | linker-na-ng, numbers-time | cando.a2.grammar | Lahat, marami, kaunti, ilan, iba, bawat and kalahati with the linker before a noun; a numeral plus the linker for counting (Tagalog has no classifiers); mga before a number for about
spatial-nouns-motion-tl | Position, source and goal | grammar | A2 | sa-marker, um-verbs-aspect, directions-vocab | cando.a2.grammar, cando.a2.speaking | Position with sa plus a relational noun plus ng (loob, labas, ilalim, ibabaw, tabi, harap, likod); source with galing and mula sa; goal with papunta and hanggang; the motion verbs of going, leaving and arriving
time-frequency-tl | How often and how long | grammar | A2 | numbers-time, um-verbs-aspect | cando.a2.grammar, cando.a2.speaking | Frequency and duration: tuwing (every), araw-araw, lagi or palagi, madalas, minsan, and hindi … kailanman; duration with a time span, and mula … hanggang (from … until)
stative-naka | Naka- (state and position) | grammar | A2 | ma-adjectives, um-verbs-aspect | cando.a2.grammar, cando.a2.speaking | Naka- plus a root for a resulting state or position (seated, lying down, wearing something, living at a place), with no aspect forms; told apart from the completed abilitative naka- (B1) and from nakaka-
manner-demonstratives-tl | Ganito, ganyan, ganoon | grammar | A2 | demonstratives-tl, linker-na-ng | cando.a2.grammar, cando.a2.speaking | Manner and likeness demonstratives ganito, ganyan and ganoon (spoken ganun) for like this or like that, and with the linker before a noun for this kind of or that kind of
ordinal-distributive-numbers | Ordinals and distributives | grammar | A2 | numbers-time | cando.a2.grammar | Ika- ordinals and una, the distributive tig- (each), and isa-isa (one by one)
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time, three-number-systems | cando.a2.vocabulary | Prices, change, discounts, sizes, the peso and sentimo, haggling at the market and paying by e-wallet
travel-transport-vocab | Travel and transport | vocabulary | A2 | places-town-vocab | cando.a2.vocabulary | Jeepney, tricycle, bus, MRT and LRT, ride-hailing, traffic, the fare and getting off (para po)
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, the doctor, the pharmacy and the health centre, with masakit and may sakit
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | The verbs and time words of a typical day
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Basketball, videoke, malling, games, music and series, with the English words natives use
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Emotions and moods, including the ones English splits differently (hiya, tampo, kilig)
weather-vocab | Weather | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary | Hot, rainy and humid weather, typhoon signals and flood words
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | weather-vocab | cando.a2.vocabulary | Animals, the sea and islands, mountains, rice fields and typhoons
clothing-vocab | Clothing | vocabulary | A2 | - | cando.a2.vocabulary | Clothes and accessories, mostly English and Spanish loans, and the barong and Filipiniana
spanish-loan-layer | The Spanish loan layer | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.reading | The Spanish-derived words of everyday Tagalog (household, food, time, religion), their respelling, and their shifted meanings
religion-and-fiesta-vocab-tl | Faith, fiestas and holidays | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary, cando.a2.reading | Church and Mass, the patron saint and the town fiesta, Simbang Gabi, Noche Buena, Undas and Holy Week, and the Muslim and other faiths of the Philippines named respectfully
interjections-tl | Naku, aray, sayang | vocabulary | A2 | ang-exclamatives | cando.a2.vocabulary, cando.a2.listening | Interjections and reaction words (naku, aray, hay, ay, uy, grabe, sayang, sige): what each signals, how strong it is and where it fits
d-r-alternation | D becomes r | pronunciation | A2 | five-vowels-tl | cando.a2.phonology | D becomes r between vowels in some words and particles: din and rin, daw and raw, dito and rito
colloquial-contractions | Spoken short forms | pronunciation | A2 | demonstratives-tl, negation-hindi-huwag | cando.a2.phonology, cando.a2.listening | The shortened forms of speech and chat: 'di, 'yan, 'yun, 'to, 'wag, meron, and kase for kasi
affix-sound-changes | Sound changes with suffixes | pronunciation | A2 | in-object-focus | cando.a2.phonology | What happens when a suffix is added: o becomes u, stress moves, an h or n is inserted, and some vowels drop
hyphen-and-loan-spelling | Hyphens and loanword spelling | pronunciation | A2 | glottal-stop, spelling-ng-mga | cando.a2.phonology, cando.a2.writing | Spelling beyond ng and mga: the hyphen after a consonant-final prefix before a vowel (it shows the glottal stop), before English roots and in full reduplication; o and u in suffixed forms; respelled and unrespelled loans
everyday-connectors | Everyday connectors | phrasing | A2 | predicate-first-order | cando.a2.writing, cando.a2.speaking | At saka, pero, kasi, kaya, tapos and pagkatapos for linking simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | future-plans, imperatives-tl | cando.a2.interaction, cando.a2.online | Inviting with tara and gusto mo ba, accepting, declining kindly, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | everyday-transactions, shopping-money-vocab | cando.a2.online, cando.a2.reading | Ordering food or goods online, delivery and courier messages, and simple app and seller chats in Taglish
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, everyday-connectors | cando.a2.mediation, cando.a2.listening | Telling someone the main point of a short message, notice or announcement
group-task-language | Group task language | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting and agreeing in a simple shared task
polite-requests | Polite requests | register | A2 | paki-requests, po-opo-respect | cando.a2.interaction, cando.a2.writing | Softening requests with paki-, puwede po ba, sana and naman, and the respect forms with elders and staff
informal-messages | Informal messages and chat | register | A2 | greetings-politeness, demonstratives-tl | cando.a2.writing, cando.a2.online | How chats open and close, Taglish texting, common abbreviations, and the spelling natives use online
```

### B1 (43 concepts)

```concepts
focus-selection | Choosing the verb's focus | grammar | B1 | focus-choice-basic, i-object-focus, an-locative-focus | cando.b1.grammar, cando.b1.speaking | Choosing among actor, object and locative focus in connected speech by what is definite and what the talk is about
abilitative-maka | Maka- and makapag- (can, managed to) | grammar | B1 | um-verbs-aspect, mag-verbs-aspect | cando.b1.grammar | Ability and managing to do something: maka- and makapag- forms, and nakaka- for being able now
involuntary-na | Accidental na- | grammar | B1 | ma-perception-verbs | cando.b1.grammar, cando.b1.speaking | Na- forms for things that happen by accident or without intending them: dropped, broken, forgotten
causative-pa | Causatives (magpa-, pa- … -in) | grammar | B1 | mag-verbs-aspect, in-object-focus | cando.b1.grammar | Having or letting someone do something: magpa- (get a haircut), pa- … -in, and ipa-
social-maki | Maki- and makiki- (join in, excuse me) | grammar | B1 | mag-verbs-aspect | cando.b1.grammar, cando.b1.interaction | Maki- for joining others and the polite makiki- forms for passing through or asking a favour
reciprocal-mag-an | Reciprocals (nag- … -an) | grammar | B1 | mag-verbs-aspect | cando.b1.grammar | Mag- … -an for doing something to each other (talk, fight, text each other) and magka- for mutual relations
pag-gerund | Pag- nouns (the doing of) | grammar | B1 | mag-verbs-aspect | cando.b1.grammar, cando.b1.writing | Pag- and pagka- nominalisations used as topics, objects and time clauses (pagdating …, upon arriving)
nang-vs-ng | Nang vs ng | grammar | B1 | ng-marker, linker-na-ng | cando.b1.grammar, cando.b1.writing | Nang as when (in the past), so that, the manner linker, between repeated verbs and as na plus the linker, against the marker ng: the same sound, a spelling rule natives often miss
manner-adverbs | Manner adverbs | grammar | B1 | nang-vs-ng | cando.b1.grammar | Manner with an adjective before the verb plus the linker, or after the verb with nang
kung-conditionals | Kung (if) | grammar | B1 | kapag-when | cando.b1.grammar, cando.b1.speaking | Kung with the contemplated form for open conditions, kung hindi (otherwise), and kung for whether in indirect questions
sana-optative | Sana (hopefully, should have) | grammar | B1 | basic-particles | cando.b1.grammar, cando.b1.speaking | Sana for wishes and hopes, and with a completed form for regrets
reported-speech-daw | Daw/raw and reported speech | grammar | B1 | basic-particles | cando.b1.grammar, cando.b1.mediation | The hearsay particle daw or raw (they say, he said), and reporting with sabi … na and tanong … kung
indefinites-kahit | Kahit (any, even) | grammar | B1 | question-words-tl | cando.b1.grammar | Kahit ano, kahit sino, kahit saan, kahit kailan and kahit na for even if
repetitive-actions | Repeated and continuing actions | grammar | B1 | um-verbs-aspect | cando.b1.grammar | Verb plus nang plus verb for doing again and again, reduplicated roots, and paulit-ulit
past-narrative-aspect | Aspect in a story | grammar | B1 | past-time-reference, ma-intransitive-verbs | cando.b1.grammar, cando.b1.speaking | Combining completed, ongoing and just-completed forms with noon, tapos, habang and bigla to tell a story
um-mag-contrast | Um- vs mag- | grammar | B1 | um-verbs-aspect, mag-verbs-aspect | cando.b1.grammar | Roots that take both affixes with a change of meaning, and roots that take only one
discourse-particles | Naman, nga, kaya, pala, yata | grammar | B1 | basic-particles, enclitic-order | cando.b1.grammar, cando.b1.listening | Particles that soften, insist, wonder, mark surprise and hedge: naman, nga, kaya, pala, yata, talaga
epistemic-baka-siguro | Baka, siguro, malamang | grammar | B1 | pseudo-verbs-gusto, basic-particles | cando.b1.grammar, cando.b1.speaking | Degrees of likelihood: baka (maybe, it might; also lest), siguro (probably), malamang (most likely), sigurado and tiyak (surely), and formal maaari; baka with the contemplated form for warnings
time-clauses-tl | Bago, habang, pagkatapos | grammar | B1 | time-frequency-tl, kapag-when, pag-gerund | cando.b1.grammar, cando.b1.writing | Time clauses: bago (before), habang (while), pagkatapos (after), hanggang (until), noong and nang (when, in the past), and pag- plus a root (upon)
complement-clauses-tl | That-clauses and indirect questions | grammar | B1 | linker-na-ng, question-words-tl, kung-conditionals | cando.b1.grammar, cando.b1.mediation | That-clauses with na after verbs of knowing, saying and thinking (alam, sabi, akala, sa tingin), and indirect questions with kung or a question word
reduplication-tl | Reduplication (every, pretend, somewhat) | grammar | B1 | repetitive-actions, intensifiers-tl | cando.b1.grammar, cando.b1.vocabulary | Reduplication beyond aspect: full reduplication for every and one by one, for pretend or toy versions with -an, for somewhat with colours and adjectives, and for intensity
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Office, BPO and call-centre work, school levels, exams and enrolment, largely in Taglish
technology-internet-vocab | Technology and the internet | vocabulary | B1 | english-words-tagalog-grammar | cando.b1.vocabulary | Phones, load, data, apps, social media and the Taglish verbs built on them
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, the boarding house and condo, utilities, the barangay and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | places-town-vocab | cando.b1.vocabulary | IDs, the barangay clearance, banks, remittances and government offices
false-friends | False friends | vocabulary | B1 | spanish-loan-layer | cando.b1.vocabulary | Spanish- and English-derived words whose meaning shifted in Tagalog, keyed by native language
cultural-values-vocab | Words for Filipino values | vocabulary | B1 | feelings-vocab | cando.b1.vocabulary, cando.b1.reading | Hiya, utang na loob, pakikisama, bayanihan, malasakit and bahala na: what they mean and how they are used
nasal-assimilation | Nasal changes (mang-, pang-, sing-) | pronunciation | B1 | affix-sound-changes | cando.b1.phonology | The final nasal of mang-, pang- and sing- merges with the first consonant of the root
intonation-and-particles | Intonation and sentence-final particles | pronunciation | B1 | question-intonation, tag-questions-diba | cando.b1.phonology, cando.b1.listening | The melodies of statements, questions, lists and sentence-final eh, ha and 'no, and how they carry attitude
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles | cando.b1.listening, cando.b1.interaction | Ano, ganun, parang, ay, so, like and basically: the fillers and hedges of real Taglish speech
idioms | Idioms | phrasing | B1 | cultural-values-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent idioms and body-part expressions
sequencing-a-story | Sequencing a story | phrasing | B1 | past-narrative-aspect | cando.b1.speaking, cando.b1.writing | Una, tapos, pagkatapos, bigla, sa wakas: telling events in order
expressing-opinion | Expressing opinions | phrasing | B1 | discourse-particles | cando.b1.speaking, cando.b1.online | Sa tingin ko, para sa akin, feeling ko, and giving a brief reason
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | Kasi, dahil, kaya, kaya nga, at dahil dito
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests, involuntary-na | cando.b1.interaction | Explaining a problem and complaining politely, to a seller, a landlord or customer service
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | sana-optative, future-plans | cando.b1.speaking, cando.b1.writing | Sana, balak, pangarap, and gusto with the linker before maging (want to become)
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages, expressing-opinion | cando.b1.online, cando.b1.reading | Comment-section Taglish: reacting, agreeing, asking and replying under a video or post
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the gist of a short article, post or message
checking-understanding | Checking understanding | phrasing | B1 | tag-questions-diba | cando.b1.interaction, cando.b1.mediation | Repeating back and asking for clarification: a what-again request with ulit, an in-other-words check with ibig sabihin, and a right? check with tama
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-daw | cando.b1.mediation, cando.b1.interaction | Relaying between a Tagalog speaker and someone who does not speak it, with daw and sabi niya
formal-register | Formal register | register | B1 | ay-inversion, po-opo-respect | cando.b1.writing, cando.b1.reading | Formal Filipino of news, school, church and government: ay order, fewer English words, formal connectors, full forms, and the formal reduplication after multi-syllable prefixes (root syllable repeated, the nakatatawa type)
indirect-refusals-hiya | Indirect refusals and hiya | register | B1 | polite-requests, cultural-values-vocab | cando.b1.interaction, cando.b1.listening | Saying no without saying no (non-committal answers: a we-will-see reply, sige, a Taglish try reply), reading such answers, and how hiya shapes requests
taglish-register-choice | When to mix and when not to | register | B1 | taglish-everyday-register, formal-register | cando.b1.speaking, cando.b1.writing | Where heavy Taglish fits (friends, vlogs, offices) and where Filipino is expected (news, ceremonies, elders in the province, formal writing)
```

### B2 (28 concepts)

```concepts
benefactive-ipag | Benefactive focus (ipag-, i-) | grammar | B2 | focus-selection | cando.b2.grammar | The person something is done for as topic: ipag- and i- (cook for, buy for)
instrumental-ipang | Instrumental and reason focus (ipang-, ika-) | grammar | B2 | focus-selection | cando.b2.grammar, cando.b2.reading | Ipang- for the instrument and ika- for the cause as topic; recognised in writing, rarely produced in speech; recognition only
stacked-affixes | Stacked affixes | grammar | B2 | causative-pa, social-maki, abilitative-maka | cando.b2.grammar, cando.b2.reading | Reading and building combined affixes (makapagpa-, ipinapa-, pinaki-) from the outside in
counterfactuals | Counterfactuals | grammar | B2 | kung-conditionals, sana-optative | cando.b2.grammar, cando.b2.speaking | Kung … sana with completed forms for unreal past conditions (if I had …), and the formal sana'y
formal-connectors | Formal connectors | grammar | B2 | ay-inversion, cause-and-consequence | cando.b2.grammar, cando.b2.writing | Upang, sapagkat, subalit, ngunit, samantalang, bagaman and gayunman: the connectors of news and essays, against spoken para, kasi and pero
nominalised-predicates | Nominalised predicates and contrast | grammar | B2 | pag-gerund, ang-clefts | cando.b2.grammar, cando.b2.speaking | Clefts and nominalised verbs for focus and contrast in argument (what he did was …)
agentless-object-focus | Leaving the actor out | grammar | B2 | focus-selection | cando.b2.grammar, cando.b2.reading | Object focus with no actor as Tagalog's equivalent of the passive in news reports and notices
aspect-nuance | Aspect beyond time | grammar | B2 | past-narrative-aspect | cando.b2.grammar | Contemplated forms for the imminent and the hypothetical, ongoing forms for repeated past, and aspect in requests
ellipsis-and-reference-tl | Ellipsis and reference | grammar | B2 | focus-selection, demonstratives-tl, clitic-pronoun-position | cando.b2.grammar, cando.b2.writing | Leaving out a known topic or actor, referring back with demonstratives and their ng and sa forms, and keeping track of who did what when the focus changes from clause to clause
news-and-media-vocab | News and media | vocabulary | B2 | formal-register | cando.b2.vocabulary, cando.b2.reading | Broadcast and tabloid news vocabulary: balita, ulat, nasawi, sugatan, imbestigasyon
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, elections, the barangay, the Senate and courts, and social issues
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Prices, inflation, jobs, overseas work and remittances, mostly in Taglish
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Typhoons, floods, earthquakes and volcanoes, climate and health science
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | OPM, teleserye, film, literature, festivals and fiestas
word-building | Word building | vocabulary | B2 | pag-gerund | cando.b2.vocabulary | Ka- … -an, pang-, pala-, taga-, ma- … -in and mapag- for nouns, adjectives and agent words
connected-speech-reductions | Fast-speech reductions | pronunciation | B2 | colloquial-contractions | cando.b2.phonology, cando.b2.listening | Syllables and words merged in fast speech: dropped vowels, merged particles and clipped pronouns; and how stress and intonation still mark contrast and focus at speed
argument-connectors | Argument connectors | phrasing | B2 | formal-connectors | cando.b2.writing, cando.b2.speaking | Una sa lahat, bukod dito, sa kabilang banda, kaya naman
concession-and-opposition | Concession and opposition | phrasing | B2 | indefinites-kahit, formal-connectors | cando.b2.speaking, cando.b2.writing | Kahit na, bagaman, pero, subalit, gayunpaman
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting views, linking them and moving the talk on
hedging-and-nuance | Hedging and nuance | phrasing | B2 | discourse-particles | cando.b2.speaking, cando.b2.interaction | Yata, siguro, parang, medyo, baka: softening a claim
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Group chats and shared tasks: linking replies, handling disagreement and keeping the group on track
polite-disagreement | Polite disagreement | phrasing | B2 | indirect-refusals-hiya, hedging-and-nuance | cando.b2.interaction, cando.b2.online | Disagreeing without causing hiya or loss of face
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Ibig kong sabihin, in other words, ang punto ko: saying it another way
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-daw | cando.b2.mediation, cando.b2.listening | Passing on the arguments and stance of a news segment or discussion
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Claim, reasons, example and conclusion in spoken and written Filipino
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | focus-selection | cando.b2.vocabulary | Fixed verb-noun pairs (verb + ng + noun, such as the make-a-decision and give-an-opinion pairs) and their Taglish equivalents
professional-writing-register | Professional writing register | register | B2 | formal-register | cando.b2.writing, cando.b2.online | Emails, reports and notices at work: mostly English or formal Filipino, and when each is expected
taglish-social-varieties | Conyo, jologs and other social styles | register | B2 | taglish-register-choice | cando.b2.listening, cando.b2.reading | Recognising conyo Taglish, heavy-English upper-class speech, provincial-accented Tagalog and youth styles, and what each signals; recognition only
```

### C1 (22 concepts)

```concepts
deep-affixation-recognition | Rare and literary affixes | grammar | C1 | stacked-affixes, word-building | cando.c1.grammar, cando.c1.reading | Affixes met mainly in literature and formal prose (for example magsi- and magsipag- for plural actors, ipinang- and rare stacked combinations); recognition only
creative-affixation | Creative affixes on English and slang | grammar | C1 | english-words-tagalog-grammar, stacked-affixes | cando.c1.grammar, cando.c1.vocabulary | The productive play of social media and comedy: pa- for pretending (pa-cute), nag-feeling, ma-English adjectives
formal-syntax-control | Long formal sentences | grammar | C1 | formal-connectors, nominalised-predicates | cando.c1.grammar, cando.c1.writing | Keeping control of long ay-sentences, stacked relative clauses and nominalisations in essays and speeches
academic-lexicon | Academic lexicon | vocabulary | C1 | formal-register, word-building | cando.c1.vocabulary | The Filipino of the university, with the English terms that usually replace it
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Salawikain, sayings, and references to film, teleserye, songs and history
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing among near-synonyms of native, Spanish and English origin
youth-slang-recognition | Youth and reversal slang | vocabulary | C1 | taglish-social-varieties | cando.c1.vocabulary, cando.c1.listening | Syllable-reversal slang, gay lingo (swardspeak) and fast-changing online slang; recognition only, never graded as production
deep-tagalog-lexicon | Malalim na Tagalog | vocabulary | C1 | synonym-precision | cando.c1.vocabulary, cando.c1.reading | Deep or purist Tagalog words, many coined to replace loans, that natives recognise but rarely say; recognition only
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-and-particles | cando.c1.phonology, cando.c1.speaking | Intonation for sarcasm, teasing, surprise and emphasis
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing a case and persuading, in formal Filipino and in Taglish
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining Filipino cultural references to outsiders, and outside references to Filipinos
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, discourse-particles | cando.c1.interaction, cando.c1.vocabulary | Using idiom and particles naturally in fast conversation
irony-and-understatement | Irony and understatement | phrasing | C1 | idiomatic-fluency | cando.c1.listening, cando.c1.online | Sarcasm, teasing (asaran) and understatement in comedy and comments
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions, summarising and weighing views
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking, cando.c1.listening | Kuwento: the long, digressive, funny story of Filipino conversation and vlogs
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.reading | Combining Filipino- and English-language sources on one topic
wordplay-and-humour | Wordplay and humour | phrasing | C1 | irony-and-understatement | cando.c1.listening, cando.c1.vocabulary | Puns, hugot lines, banat and the comedy of noontime shows and sketches
written-cohesion | Written cohesion | phrasing | C1 | formal-syntax-control | cando.c1.writing | Linking paragraphs and references across a long Filipino text
register-switching | Register switching | register | C1 | taglish-register-choice, professional-writing-register | cando.c1.interaction, cando.c1.speaking | Moving between formal Filipino, everyday Taglish and English-heavy speech as people and settings change
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online, cando.c1.writing | Tone in comments, group chats and posts: respect, teasing and the risk of being seen as mayabang
strong-language-awareness | Strong language awareness | register | C1 | youth-slang-recognition | cando.c1.listening, cando.c1.vocabulary | Recognising swearing and insults, how strong they are, and why learners should not use them; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | formal-register, news-and-media-vocab | cando.c1.reading, cando.c1.writing | The registers of broadsheet, tabloid and broadcast news, and of literary prose and poetry
```

### C2 (16 concepts)

```concepts
regional-tagalog-recognition | Regional Tagalog | grammar | C2 | taglish-social-varieties | cando.c2.grammar, cando.c2.listening | Recognising Batangas, Bulacan, Quezon and Marinduque Tagalog forms and particles; recognition only
archaic-literary-forms | Older and literary Tagalog | grammar | C2 | deep-affixation-recognition | cando.c2.grammar, cando.c2.reading | Forms found in older literature, songs and prayers, and the pre-1987 spelling; recognition only
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary, cando.c2.reading | What a native, Spanish or English word choice says about the speaker and the moment
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | deep-tagalog-lexicon | cando.c2.vocabulary, cando.c2.reading | The vocabulary of literature, poetry and oratory
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Full control of stress, glottal stops and melody so that every shade of meaning is clear
regional-accents | Regional accents | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.listening | Recognising the Tagalog of Batangas and other provinces, and Tagalog spoken by Cebuano, Ilocano and other first-language speakers; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.interaction, cando.c2.listening | Layered allusions to songs, films, politics and religion
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding a group to agreement while saving everyone's face
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, register and irony in a news piece, speech or column
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.interaction, cando.c2.grammar | Precise qualification with particles, adverbs and aspect, keeping focus, aspect and clitic order under control
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Writing to the conventions of column, speech, review and formal letter
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming bashers and handling misunderstandings with tact
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | register-switching | cando.c2.speaking, cando.c2.interaction, cando.c2.grammar | Rephrasing mid-sentence so smoothly that listeners barely notice, re-choosing the verb's focus and keeping markers and clitics right in the new structure
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, taglish-social-varieties | cando.c2.listening, cando.c2.speaking | What Taglish, conyo, provincial and deep Tagalog say about class, region and identity
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Government, church and diplomatic Filipino
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between the Philippines, the diaspora and outsiders
```

