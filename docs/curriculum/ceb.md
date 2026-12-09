# Cebuano / Bisaya (ceb): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Cebuano needs: the
ang/sa/og marker system, verb voice with its done/not-yet-done split, second-position short
pronouns, the linker *nga*, the particles, and a respect system without *po*. It is not a
translation of the French map, and it is not the Tagalog map with words swapped: Cebuano
shares Tagalog's architecture but differs in markers, verb morphology, negation and
politeness, and every such concept has its own id here. Claude drafted it from reference
grammars, the 2022 KWF orthography guide and general knowledge. No native speaker or
Cebuano linguist has reviewed it, and it says so concept by concept.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the full check was in
the interim notes §1 and is now the coverage block in "Completeness checklist" below. AI only: no native speaker has reviewed this revision either.
- **Added (8):** `spatial-nouns-motion-ceb` (A1 grammar, G15); `reflexive-kaugalingon-ceb`
  (A2 grammar, G3); `quantifiers-ceb` (A2 grammar, G14); `epistemic-basin-tingali-ceb` (A2
  grammar, G12); `mao-identification-ceb` (A2 grammar, G25); `religion-and-fiesta-vocab-ceb`
  (A2 vocabulary, V4); `negative-indefinites-ceb` (B1 grammar, G9); `ellipsis-and-reference-ceb`
  (B2 grammar, G28).
- **Re-levelled:** none. **Renamed or removed:** none.
- **Example forms:** fourteen short example *sentences* tagged [I] in the level tables were
  replaced by labels (markers, particles, affixes, citation forms), to meet `can-do.md` §3.
  Forms printed in the KWF 2022 guide [V] were kept.
- Totals: 200 → 208 concepts.

**Resolver revision (9 Dec 2026, session 8).** Applied the accepted findings of two independent
AI reviews (`docs/curriculum/reviews/ceb.md`). AI only: no native speaker checked this either.
- **Added (2):** `duration-and-until-ceb` (A2 grammar, G16); `voice-and-focus-for-style-ceb`
  (C2 grammar, a productive concept for `cando.c2.grammar`).
- **Re-described:** `demonstratives-ceb` (four degrees, *diri*), `negation-dili-wala-ayaw`
  (the form after *wala*), `pseudo-verbs-ganahan`, `question-words-ceb` (*unsaon*, *man*),
  `imperatives-ceb` (*pag-*), `enclitic-order-ceb` (*na*/*pa* before the short pronoun),
  `non-actor-imperatives`, `affix-sound-changes-ceb` (*inom* → *imnon*), `reciprocal-mag-ceb`
  (*-ay*/*-anay*), `benefactive-voice-ceb`, `instrumental-ipang-ceb` (plain *i-* instrument).
- **Prerequisites added:** `negation-dili-wala-ayaw` and `og-indefinite-marker` +=
  `actor-voice-mo-ni-nag`; `introducing-yourself` += `nominative-pronouns-ceb`,
  `personal-markers-si-ni-kang`; `informal-messages` += `basic-particles-ceb`.
- **Example column:** every remaining multi-word chunk, including the four phrases printed in
  KWF 2022, is now a label (pattern plus citation); single words and affixes stay.
- **Native-review wording removed:** open points are settled against named references and
  Okiri captions, or logged as open in the review file. Totals: 208 → 210 concepts.

**Migration (9 Dec 2026, session 8).** Moved to the shared standard
`docs/languages/STANDARD.md`: this map gains the `## Completeness checklist` coverage block
(built from the interim completeness check); the notes, phonology, frequency plan and reviews
are now five files (`notes/`, `phonology/`, `frequency/`, `reviews/` under
`docs/curriculum/`). No concept was added, renamed, removed or re-levelled. The frequency
plan's primary source changed from FineWeb-2 (ODC-By 1.0, then not in the STANDARD §2.4 allowed
set) to FLEURS `ceb_ph` (CC BY 4.0), and the evidence pass of 9 December restored FineWeb-2
(ODC-By-1.0 is now allowed, licence page read) as primary with FLEURS as companion; see
judgement call 18. Open review items became owner
items, judgement calls 14–20. AI only.

**Launch level.** The owner decided on 8 December 2026 that Cebuano launches at full launch
level, with no beta label and content as immersive as French or Spanish. Nothing in this map
is labelled beta. Where the speech stack routes differently, see `docs/languages/ceb.md`. The
main differences are live speech recognition (no vendor streams Cebuano with a published
accuracy) and pronunciation feedback (no vendor scorer); the owner accepted both.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources;
  "[V, secondary]" means checked through a secondary summary (Wikipedia), not the primary
  text. "[V: KWF 2022 §n]" means the form is an example printed in that section of the KWF
  orthography guide, read today.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Cebuano example form not tagged [V] is [I].** Before content is written on it, a
  form must be attested in a cited reference (W72, B&Y71, T09, KWF 2022) or in Okiri's
  captions (attestation rule, judgement call 3). The forms are single words, morphemes and
  pattern labels, never sentences or invented dialogue. In line with `can-do.md` §3, morphemes,
  markers and particles appear as labels.

---

## Dialect, orthography and the Bislish decision

**Variety taught: urban Cebu City Cebuano as it is spoken.** This is the everyday speech of
Metro Cebu (Cebu City, Mandaue, Lapu-Lapu), the speech of Cebu radio (DYHP, Bombo Radyo Cebu,
Brigada) and of GMA Regional TV's *Balitang Bisdak* [I for the radio and TV claim; the
programmes themselves were seen today, `docs/languages/ceb.md` §3]. Two notes on the name of
the standard:
- Wikipedia describes the *written* standard as historically based on the Carcar–Dalaguete
  (Sialo) dialect of southern Cebu, and also names "Urban Cebuano" of Metro Cebu
  [V Wikipedia Cebuano language, en.wikipedia.org/wiki/Cebuano_language, read 2026-12-09]. For teaching purposes Okiri follows Metro Cebu speech and the 2022 KWF
  spelling; the two do not conflict at the level of this map *(judgement)*.
- **Naming.** Speakers mostly call the language *Bisaya* (also *Binisaya* and
  *Sinugbuanon*); the KWF spells it *Sebwano* in Filipino [V, secondary]. The KWF guide
  defines *Bisaya* as a person of the Visayas and *Binisaya* as the language
  [V: KWF 2022 §11]. Some speakers in Leyte and Mindanao reject "Cebuano" for their own
  speech [V Wikipedia Cebuano language, en.wikipedia.org/wiki/Cebuano_language, read 2026-12-09] (the page names portions of Leyte, Northern Mindanao, Davao Region, Caraga and Zamboanga Peninsula). Okiri says **"Cebuano (Bisaya)"** in the language picker and uses
  both words in marketing *(judgement; judgement call 9)*.

**Accepted for recognition, not taught for production:**
- **Mindanao Bisaya, Davao especially**, with its Tagalog vocabulary and some Tagalog grammar
  [V, secondary]. Much of the creator scene is in Mindanao, so these accents appear in feed
  clips from A2 without penalty, as a register at B2 (`bisaya-social-varieties`) and named at
  C2 (`regional-cebuano-recognition`, `regional-accents`).
- **Boholano** (for example *y* pronounced [dʒ]) [V, secondary], **Leyte** (Kana) and
  **Negros** Cebuano: from B1 in listening, named at C2.
- **Deep or literary Binisaya:** recognition only, at C1 (`deep-binisaya-lexicon`).

**Orthography: the KWF *Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)* (2022).**
Published by the Komisyon sa Wikang Filipino with the language centres of the University of
San Carlos, Cebu Normal University and Cebu Technological University (ISBN
978-621-450-278-3) [V: read today]. What it means for Okiri:
- **Alphabet.** Twenty native letters, with ng as one letter, plus c, f, j, ñ, q, v, x and z
  for loans and names [V: KWF 2022 §1.1] (`alphabet-and-spelling-aloud`).
- **Vowels.** Five vowel letters; the guide says the language had only a, i and u before
  Spanish contact [V: KWF 2022 §1.1] (`vowels-ceb`). In native words **u is written in the
  first and middle syllables and o in the last**; loans keep their vowels
  [V: KWF 2022 §7.1] (`o-u-spelling-rule`).
- **Accent marks.** Four marks (acute, grave, circumflex, macron) show stress and the final
  glottal stop. The guide says they are a guide to pronunciation and **are not used in
  writing** [V: KWF 2022 §1.2, "Tandaan"]. Okiri writes without them and shows stress on the
  pronunciation card (`stress-ceb`).
- **og and ug; kon and kun.** The guide separates *og* (the marker: an indefinite object, and
  the linker in some fixed phrases) from *ug* (and), and *kon* (if) from *kun* (or). It says
  *kung* is Filipino, not Cebuano, even though young people say it [V: KWF 2022 §14–15]
  (`ug-og-kon-kun-spelling`). Real writing mixes all of these.
- **The three wheres.** The guide distinguishes *asa* (where to, future), *diin* (where,
  done or came from) and *hain* (where something is now) [V: KWF 2022 §12]
  (`question-words-ceb`). Everyday speech uses *asa* far more loosely [I]; the grader accepts
  *asa* for all three until B1.
- **Grading.** At every level the grader accepts the common chat spellings: *jud* for
  *gyud*, *sad* for *sab*, *kaau* for *kaayo*, *ug* for *og*, *kung* for *kon*, and o/u and
  e/i swaps [I]. Okiri's own text follows the KWF guide.

**Bislish: taught as a real register, with the Taglish rules of `tl.md`** *(judgement)*:
1. **Frequency decides.** Educated and young speakers mix English into Cebuano constantly
   ("Bislish") [V, secondary]; Davao speech also mixes in Tagalog [V, secondary]. Where
   natives normally say a thing in English (big numbers, years, technology, work, many
   adjectives), Okiri teaches it that way. Concepts natives rarely produce are marked
   **recognition only** (§ Proving content and grading).
2. **Cebuano grammar carries the sentence.** Okiri teaches the frame (markers, voice, the
   done/not-yet-done split, short pronouns and particles). English content words go into it
   (`bislish-verbs`, A2). The learner is never required to insert English, and pure Cebuano
   is never marked wrong.
3. **Tagalog is handled differently from English.** Tagalog words in Davao speech are
   recognised (B2, `bisaya-social-varieties`) but not taught for production, because a
   learner who sounds Tagalog in Cebu is heard as an outsider [I]. The grader flags, but does
   not fail, Tagalog function words in Cebuano answers (*po*, *ng*, *naman*, *kasi*) and
   explains them (`respect-without-po`, `tagalog-cebuano-false-friends`).
4. **Register is taught explicitly.**
   - A1, `bislish-everyday-register`: mixing is normal.
   - B1, `bislish-register-choice`: where it fits and where fuller Cebuano is expected.
   - B2, `bisaya-social-varieties`: Davao Bisaya, conyo and other styles, recognition only.
   - C1, `register-switching`.
   - C2, `social-meaning-of-variation`.
5. **Captions and grading.** Feed captions keep English and Tagalog spans as spoken and tag
   them as such (`launch-languages.md` §2.5 span detection, with a third language).
   Tap-to-learn targets Cebuano words; English and Tagalog spans are not counted as Cebuano
   vocabulary.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below), plus notes
for learners who already know Tagalog, whatever their native language.

**Who learns Cebuano** [I unless stated]:
- **Partners and families of Cebuano speakers,** in the Philippines and abroad, and
  **foreigners living in the Visayas and Mindanao** (retirees, remote workers, missionaries,
  students). These learners mostly start from zero and want everyday talk with in-laws, the
  market and the tricycle driver. The learner-channel scene fits this audience: among the
  channels found today are a Cebu-based teacher (Cebuano101) and a German expat married into
  a Filipino family in Surigao City (`docs/languages/ceb.md` §3.1) [V].
- **Heritage learners:** 53,970 US home speakers [V-doc: `language-opportunity-research.md`
  S6]. Like Tagalog heritage learners, they understand more than they produce and should
  place in through a level check (judgement call 8).
- **Filipinos from other regions,** mostly Tagalog speakers who move to Cebu or Davao for work
  or study. They are a large domestic audience, but Tagalog is not yet an Okiri native
  language. Judgement call 10 asks whether to add it.

**Reference descriptions.** No CEFR reference description for Cebuano exists that I know of
[I]. The ordering rests on:
- **W72:** Wolff, J. U., *A Dictionary of Cebuano Visayan* (Cornell University Southeast Asia
  Program and Linguistic Society of the Philippines, 1972) [I].
- **BC66:** Wolff, J. U., *Beginning Cebuano*, Parts 1 and 2 (Yale University Press,
  1966–1967), the classic course order [I].
- **B&Y71:** Bunye, M. V. R. & Yap, E. P., *Cebuano Grammar Notes* and *Cebuano for
  Beginners* (University of Hawai'i Press, PALI Language Texts, 1971) [I].
- **T09:** Tanangkingsing, M., *A Functional Reference Grammar of Cebuano* (PhD
  dissertation, National Taiwan University, 2009), on voice, mood and discourse [I].
- **KWF 2022:** Tan, J. M. P., Bacalla, L. A., Martinez-Lastimosa, B., Licen, C. R. C. &
  Magan, R. G., *Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)*, Komisyon sa Wikang
  Filipino, 2022. **Read today** [V]; section numbers cited are the guide's own.
- **Wikipedia, "Cebuano language"** for dialects, vowels, naming and code-switching
  [V, secondary].
- **Rubino:** Rubino, C., *Tagalog-English/English-Tagalog Dictionary* (Hippocrene), for the
  Tagalog side of the look-alike list [I].
- **CEFR:** the shared communicative ids of `can-do.md` §2.
- **The Tagalog map** (`docs/curriculum/tl.md`), for the shared pipeline decisions
  (span policy, recognition-only convention, grading tolerance).

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 26 | 18 | 9 | 3 | 3 | 83 |
| Vocabulary | 14 | 12 | 7 | 6 | 5 | 2 | 46 |
| Pronunciation | 7 | 3 | 2 | 1 | 1 | 2 | 16 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 2 | 3 | 2 | 4 | 3 | 18 |
| **All concepts** | 54 | 48 | 41 | 28 | 22 | 17 | 210 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 45 | 39 | 27 | 21 | 15 | 194 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets elders properly without *po*, introduces self, buys at a store, rides a jeepney, asks *tagpila*, with help | Uses object voice for definite things, talks about the past and plans, uses -a and -i commands, mixes English words into Cebuano grammar like natives | Independent on familiar topics: picks the right voice, tells stories, uses particles, follows radio and vlogs | Follows *Balitang Bisdak* and radio commentary, argues, handles formal Cebuano and Bislish register choices | Fluent: Bisaya comedy, parody songs, slang recognition, formal writing, register switching | Understands everything, including Boholano, Leyte and Davao speech and literary forms; mediates between the Visayas and Mindanao, Manila, the diaspora and foreign partners |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Cebuano nursery rhymes and kids' songs, learner channels, slow cooking and family vlogs with strong visuals | Vlogs, short Bisaya vines with clear visuals, simple interviews, ballads and Bisaya-version covers with lyrics | *Kuan On One*-style interviews, radio call-ins, slower news, horror and love-story narration | *Balitang Bisdak*, radio commentary, podcasts, Bisrock and rap lyrics | Fast vines, live comedy duos, parody songs, gay-lingo podcasts (recognition) | Anything: provincial radio, Boholano and Leyte speech, *balak*, radio drama, wordplay-heavy comedy |

**Total:** 210 concepts (200 before the 9 December 2026 revision, 208 after the author pass). Grammar is front-loaded:
- **A1–B1** carry markers, voice, the done/not-yet-done split, short pronouns and particles.
- **B2 and up** lean on register, Bislish control and phrasing, as in the Tagalog,
  Haitian Creole and Swahili maps *(judgement)*.

**Shared ids moved or added.**
- **Moved to A2:** `weather-vocab` and `clothing-vocab`, as in `tl.md`, to keep A1 near 55
  while the marker and voice system gets room *(judgement)*.
- **Kept, with a narrower job:** `question-intonation` (intonation alone marks yes/no
  questions when *ba* is dropped [I]).
- **Cebuano-specific additions** (no shared id covers them):
  - `three-number-systems-ceb` and `numeral-ka-counting`;
  - `bislish-everyday-register`, `bislish-register-choice` and `bisaya-social-varieties`;
  - `respect-without-po` and `kinship-address-terms-ceb`;
  - `tagalog-cebuano-false-friends` and `cultural-values-vocab-ceb`;
  - `indirect-refusals-ceb`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the *sari-sari* store, Carbon market, a jeepney, tricycle or *habal-habal*
  (motorbike taxi), the mall, church;
- money: prices in pesos;
- people: addressing strangers as *Nong*, *Nang*, *Te* or *Day*.

- Grammar (24): `predicate-initial-ceb`, `ang-nominative-ceb`, `sa-marker-ceb`, `og-indefinite-marker`, `personal-markers-si-ni-kang`, `nominative-pronouns-ceb`, `inclusive-exclusive-we-ceb`, `genitive-pronouns-ceb`, `linker-nga`, `preposed-possessives-ceb`, `adjectives-ceb`, `ka-exclamatives`, `demonstratives-ceb`, `existential-naa-wala`, `negation-dili-wala-ayaw`, `enclitic-position-ceb`, `actor-voice-mo-ni-nag`, `pseudo-verbs-ganahan`, `yes-no-questions-ceb`, `question-words-ceb`, `basic-particles-ceb`, `imperatives-ceb`, `numeral-ka-counting`, `spatial-nouns-motion-ceb`.
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`, `three-number-systems-ceb`.
- Pronunciation (7): `vowels-ceb`, `glottal-stop-ceb`, `ng-velar-nasal-ceb`, `stress-ceb`, `tapped-r-plain-stops-ceb`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `respect-without-po`, `kinship-address-terms-ceb`, `bislish-everyday-register`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `predicate-initial-ceb` | grammar | The predicate (a noun, adjective or verb) comes first and the ang-phrase it is about follows; there is no verb to be | noun predicate, then *ko* (label) [I] | — | T09 [I]; B&Y71 [I] | |
| `ang-nominative-ceb` | grammar | Ang marks the noun the sentence is about, usually definite; mga before a noun marks plural; in speech ang often shrinks to 'y after a vowel | *ang* + common noun (label); *mga* + noun (pattern printed in KWF 2022 §13.1) [V] | `predicate-initial-ceb` | KWF 2022 [V]; T09 [I] | |
| `sa-marker-ceb` | grammar | Sa marks a definite possessor, a definite non-topic actor, and place, direction and recipient: one marker where Tagalog splits ng and sa | noun + *sa* + possessor (order label) [I] | `ang-nominative-ceb` | T09 [I]; W72 [I] | |
| `og-indefinite-marker` | grammar | Og (often written ug, and shortened to 'g in speech) marks an indefinite or non-specific object after an actor-voice verb or a word like ganahan | *ganahan* + *og* + noun (frame printed in KWF 2022 §14.1) [V] | `sa-marker-ceb`, `actor-voice-mo-ni-nag` | KWF 2022 §14 [V]; T09 [I] | |
| `personal-markers-si-ni-kang` | grammar | The markers used with personal names: si (topic), ni (possessor or actor), kang (sa-type), and plural forms with sila si | *si*, *ni*, *kang* + personal name (label) [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_grammar, read 2026-12-09] | `ang-nominative-ceb`, `sa-marker-ceb` | B&Y71 [I] | |
| `nominative-pronouns-ceb` | grammar | Ako (ko), ikaw (ka), siya, kami (mi), kita (ta), kamo (mo), sila: full forms start a sentence and short forms follow the first word; siya for he and she alike | — | `predicate-initial-ceb` | B&Y71 [I]; T09 [I] | |
| `inclusive-exclusive-we-ceb` | grammar | Two words for we: kita (ta) includes the listener and kami (mi) excludes them, with the matching nato and namo; ta also makes let's | *kita*/*ta*, *kami*/*mi*, *nato*, *namo* [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_grammar, read 2026-12-09] | `nominative-pronouns-ceb` | B&Y71 [I] | |
| `genitive-pronouns-ceb` | grammar | Nako (ko), nimo (mo), niya, namo, nato, ninyo, nila: possessors after the noun and non-topic actors after the verb | — | `nominative-pronouns-ceb`, `sa-marker-ceb` | B&Y71 [I] | |
| `linker-nga` | grammar | Nga joins a modifier and a noun in either order and introduces relative clauses; after a vowel it often shortens to -ng | adjective + *nga* + noun, either order (label) [I] | `predicate-initial-ceb` | KWF 2022 §13.2 [V]; T09 [I] | |
| `preposed-possessives-ceb` | grammar | Akong, imong, iyang, among, atong, inyong, ilang before the noun: the everyday way to say my, your, his or her | *akong* + noun (label) [I] | `genitive-pronouns-ceb`, `linker-nga` | B&Y71 [I]; frequency (judgement) | |
| `adjectives-ceb` | grammar | Bare-root and ma- adjectives used as predicates or with nga before or after the noun, with mga for plural | *nindot*, *dako*, *maayo* [I] | `linker-nga` | B&Y71 [I] | |
| `ka-exclamatives` | grammar | Ka- plus an adjective root for how nice, how hot, how tasty: the most frequent evaluative frame in vlogs and comments | *ka-* + root: *kanindot*, *kalami* [I] | `adjectives-ceb` | W72 [I]; frequency (judgement) | |
| `demonstratives-ceb` | grammar | Kini, kana, kadto taught as three degrees of distance, with kiri (very near) recognised; the place words diri and dinhi (here), dinha, didto; the presentatives ania, anaa, atua; and the spoken short forms ni, na, to | *kiri*, *kini*, *kana*, *kadto*; *diri*, *dinhi*, *dinha*, *didto* [V, secondary: Wikipedia Cebuano grammar] | `ang-nominative-ceb` | B&Y71 [I] | |
| `existential-naa-wala` | grammar | Naa or aduna (with -y before a noun) for there is and have, wala(y) for there is not; naa also says where something is | *naa*, *naay*, *aduna*, *wala*, *walay* [I] | `og-indefinite-marker` | B&Y71 [I] | |
| `negation-dili-wala-ayaw` | grammar | Dili negates a predicate or a future action, wala negates existence and past actions, ayaw negates a command; after wala an actor verb takes its not-yet-done form (mo-, mag-), and the non-actor dependent forms (-a, -i, i-) follow at A2 | *dili*, *wala*, *ayaw*; *wala* + *mo-*/*mag-* [V, secondary: Wikipedia Cebuano grammar] | `predicate-initial-ceb`, `actor-voice-mo-ni-nag` | B&Y71 [I]; T09 [I] | |
| `enclitic-position-ceb` | grammar | Short pronouns sit right after the first word of the clause, so they come before the verb after dili, wala, a question word and similar words | negator + short pronoun + verb (order label) [I] | `nominative-pronouns-ceb`, `genitive-pronouns-ceb`, `negation-dili-wala-ayaw` | T09 [I] | |
| `actor-voice-mo-ni-nag` | grammar | Actor-voice verbs mark done against not yet done: mo- for future and intended actions, ni- or mi- for a completed action, nag- for one done or under way | *mokaon*, *nikaon*, *nagkaon* [I] | `predicate-initial-ceb`, `nominative-pronouns-ceb` | T09 [I]; BC66 [I] | |
| `pseudo-verbs-ganahan` | grammar | Like, want, need, can and know how: ganahan, gusto, kinahanglan, pwede or mahimo, and kabalo, with a verb or an og-object; ganahan and kabalo take a topic pronoun, gusto a genitive one | *ganahan*, *gusto*, *kinahanglan*, *kabalo* [I] | `genitive-pronouns-ceb`, `actor-voice-mo-ni-nag` | B&Y71 [I] | |
| `yes-no-questions-ceb` | grammar | Yes/no questions by rising intonation, with or without ba; answers oo, dili and wala depending on what is negated | *ba*; answers *oo*, *dili*, *wala* [I] | `enclitic-position-ceb` | B&Y71 [I] | |
| `question-words-ceb` | grammar | Unsa, kinsa, kanus-a, ngano, pila, tagpila, unsaon (how, not yet done) and giunsa (how, done), kumusta, and three words for where: asa (going to), diin (done or came from), hain (where something is now); man after the question word in spoken questions, as a chunk | *diin* … *gikan* with *man* (frame printed in KWF 2022 §12.2) [V]; *unsaon*, *giunsa* [I] | `predicate-initial-ceb` | KWF 2022 §12 [V]; B&Y71 [I] | |
| `basic-particles-ceb` | grammar | The first particles: na (already, now), pa (still, yet, more), lang or ra (only, just) and pud, sad or usab (also) | *na*, *pa*, *lang*, *ra*, *pud* [I] | `enclitic-position-ceb` | B&Y71 [I]; frequency (judgement) | |
| `imperatives-ceb` | grammar | Commands with the bare root and ka or mo, pag- commands from mag- verbs, let's with ta, dali for come on, and palihug for please | *pag-* + root, *ta* (let's), *dali*, *palihug* [I]; *pag-* command [V, secondary: Wikipedia Cebuano grammar] | `actor-voice-mo-ni-nag`, `inclusive-exclusive-we-ceb` | B&Y71 [I] | |
| `numeral-ka-counting` | grammar | A native number joins a counted noun with ka (two people, three days); prices and clock times often use other number systems | numeral + *ka* + noun (label) [V Wikipedia Cebuano grammar, en.wikipedia.org/wiki/Cebuano_grammar, read 2026-12-09] | `numbers-time` | B&Y71 [I] | |
| `spatial-nouns-motion-ceb` | grammar | Position words used as nouns after sa and joined with sa or nga (on top of, under, inside, outside, in front of, behind, beside), and the motion words of going, coming and coming from (adto, anhi, gikan, ngadto, padulong) | *ibabaw*, *ilalom*, *sulod*, *gawas*, *atubangan*, *luyo*, *tupad*; *gikan*, *ngadto* [I] | `sa-marker-ceb`, `demonstratives-ceb` | B&Y71 [I]; W72 [I] | |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use for them | — | — | CEFR (shared id); frequency list | |
| `numbers-time` | vocabulary | Native Cebuano numbers, how to say a price and a date, and telling the time | — | — | CEFR (shared id); [I] | |
| `family-vocab` | vocabulary | Family members and kin terms, with the words for older and younger sibling and the in-law terms | — | — | CEFR (shared id); [I] | |
| `food-drink-vocab` | vocabulary | Meals (pamahaw, paniudto, panihapon, meryenda), rice and puso, lechon, and street food | — | — | CEFR (shared id); [I] | |
| `home-vocab` | vocabulary | Rooms, furniture and everyday objects at home, many of them Spanish or English loans | — | — | CEFR (shared id); [I] | |
| `colors-vocab` | vocabulary | Colour words, most of them Spanish loans used with nga | — | `linker-nga` | CEFR (shared id); [I] | |
| `body-vocab` | vocabulary | Body parts, and saying what hurts with sakit | — | — | CEFR (shared id); [I] | |
| `places-town-vocab` | vocabulary | The sari-sari store, market, church, mall, terminal, plaza and other public places, and the signs that name them | — | — | CEFR (shared id); [I] | |
| `directions-vocab` | vocabulary | Left (wala, which also means none), right (tuo), straight on, near, far, and the sa phrases of position | — | `places-town-vocab`, `sa-marker-ceb` | CEFR (shared id); [I] | |
| `jobs-vocab` | vocabulary | Common jobs, many of them English or Spanish loans | — | — | CEFR (shared id); [I] | |
| `days-months-seasons` | vocabulary | Days and months (Spanish-derived names, often said in English), the wet and dry seasons, fiestas and Sinulog | — | `numbers-time` | CEFR (shared id); [I] | |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | — | `adjectives-ceb` | CEFR (shared id); frequency list | |
| `common-verbs` | vocabulary | The most frequent verb roots, learnt with the affixes they take | — | `actor-voice-mo-ni-nag` | CEFR (shared id); frequency list | |
| `three-number-systems-ceb` | vocabulary | Native numbers for counting with ka, Spanish-derived numbers for clock time and many prices, English numbers for big amounts, phone numbers and years | *alas* + Spanish-derived numeral for clock time (label) [I] | `numbers-time` | Frequency (judgement); B&Y71 [I] | |
| `vowels-ceb` | pronunciation | Native words had three vowel sounds; i and e, and u and o, still behave as one sound each, so pronunciation varies and spelling follows rules; vowels are never reduced to a schwa | — | — | KWF 2022 §1.1 [V]; Wikipedia [V, secondary] | |
| `glottal-stop-ceb` | pronunciation | The glottal stop is a consonant: at the end of many words, before a written initial vowel and between vowels; spelling shows it only as a hyphen inside some words | *gún-ob* [V: KWF 2022 §7.1] | `vowels-ceb` | KWF 2022 [V]; Wikipedia [V, secondary] | |
| `ng-velar-nasal-ceb` | pronunciation | The ng sound anywhere in a word, including at the start, which English, Spanish and French speakers lack | *ngalan* [I] | `vowels-ceb` | KWF 2022 §6 [V] | |
| `stress-ceb` | pronunciation | Stress and a final glottal stop distinguish words; four accent marks show them in dictionaries and teaching, but everyday writing leaves them out | *dápit* 'invite' vs *dapìt* 'place' [V: KWF 2022 §9] | `vowels-ceb` | KWF 2022 §1.2, §9 [V] | |
| `tapped-r-plain-stops-ceb` | pronunciation | A tapped r, and p, t, k without the puff of air English adds | — | `vowels-ceb` | [I] | |
| `alphabet-and-spelling-aloud` | pronunciation | The 20-letter native alphabet with ng as one letter, eight more letters for loans and names, mga said manga, and spelling a name aloud with English-style letter names | — | `vowels-ceb` | KWF 2022 §1.1 [V] | |
| `question-intonation` | pronunciation | The rising melody that turns a statement into a yes/no question when ba is left out | — | `yes-no-questions-ceb` | [I] | |
| `introducing-yourself` | phrasing | Name, age, where you are from and live, your job, and why you are learning (a partner, family, work, or a move to the Visayas or Mindanao) | — | `predicate-initial-ceb`, `greetings-politeness`, `nominative-pronouns-ceb`, `personal-markers-si-ni-kang` | CEFR (shared id); [I] | |
| `likes-and-dislikes` | phrasing | Saying what you like and dislike with ganahan, dili ganahan and gusto, and agreeing with pud | — | `pseudo-verbs-ganahan` | CEFR (shared id); [I] | |
| `everyday-transactions` | phrasing | Buying at a store or market, asking tagpila, ordering food, riding a jeepney, tricycle or habal-habal and asking to stop | — | `three-number-systems-ceb`, `question-words-ceb`, `imperatives-ceb` | CEFR (shared id); [I] | |
| `simple-online-posts` | phrasing | A short post or comment about what you did or liked, a reaction to a post, and a simple online form | — | `likes-and-dislikes`, `ka-exclamatives` | CEFR (shared id); [I] | |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place from a sign, a notice or another person | — | `three-number-systems-ceb`, `sa-marker-ceb` | CEFR (shared id); [I] | |
| `greetings-politeness` | register | Maayong buntag, udto, hapon and gabii, kumusta, salamat, walay sapayan, pasayloa ko, amping, and mano to elders | *salamat*, *amping* [I] | — | [I] | |
| `respect-without-po` | register | Cebuano has no po: respect comes from titles (Ma'am, Sir, Nong, Nang), a softer tone, palihug and indirect requests; learners who know Tagalog must not carry po over | — | `greetings-politeness`, `nominative-pronouns-ceb` | [I] | |
| `kinship-address-terms-ceb` | register | Kin terms used as titles for family and strangers: Nong and Nang for older people, Day and Dong for younger ones, Te and Kuya, Tiya, Tiyo, Lola and Lolo | *Nong*, *Nang*, *Day*, *Dong* [I] | `family-vocab`, `respect-without-po` | [I] | |
| `bislish-everyday-register` | register | Everyday speech mixes English words (and, especially in Mindanao, some Tagalog words) into Cebuano sentences; the learner may use the English nouns natives use, and pure Cebuano is never wrong | — | `predicate-initial-ceb` | Wikipedia [V, secondary]; [I] | |

**Placement.**
- **The markers are the A1 core.** *Ang*, *sa*, *og* and the three pronoun sets come first
  in every course I know of [I]. Cebuano's *sa* does the work of Tagalog's *ng* and *sa*
  together for common nouns [I], so A1 has one marker fewer than Tagalog but a separate
  indefinite *og*.
- **Actor voice starts at A1 with the done/not-yet-done split.** Cebuano verbs are usually
  described as marking real (done or under way) against unreal (future, intended) rather
  than Tagalog-style aspect (T09) [I]. Learners need *mo-*, *ni-* and *nag-* to say what they
  did and will do *(judgement)*.
- **Negation sits early, with the *wala* rule.** After *wala* an actor-voice verb takes its
  not-yet-done form (*mo-*, *mag-*); the non-actor dependent forms (*-a*, *-i*, *i-*) and the
  attested *gi-* alternative come at A2 [V, secondary: Wikipedia Cebuano grammar]. Every beginner says "I didn't …" in the first week, so it cannot
  wait *(judgement)*.
- **`preposed-possessives-ceb` is A1.** *Akong*, *imong* and friends are the everyday way to
  say *my* and *your* [I, to be confirmed by the frequency list].
- **`respect-without-po` is A1** because it is the first error learners with any Tagalog
  make, and because new learners otherwise sound blunt to elders [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (26): `object-voice-on-gi`, `locative-voice-an`, `conveyance-voice-i`, `voice-choice-basic`, `non-actor-imperatives`, `potentive-maka-ma`, `oblique-pronouns-kanako`, `past-time-reference-ceb`, `future-plans-ceb`, `ongoing-habitual-ga`, `ang-clefts-ceb`, `relative-clauses-nga`, `comparatives-mas-ceb`, `intensifiers-ceb`, `enclitic-order-ceb`, `na-pa-nuances-ceb`, `kon-if-when`, `para-aron-purpose`, `tag-questions-ceb`, `bislish-verbs`, `ordinal-distributive-ceb`, `reflexive-kaugalingon-ceb`, `quantifiers-ceb`, `epistemic-basin-tingali-ceb`, `mao-identification-ceb`, `duration-and-until-ceb`.
- Vocabulary (12): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `weather-vocab`, `clothing-vocab`, `spanish-loan-layer-ceb`, `religion-and-fiesta-vocab-ceb`.
- Pronunciation (3): `colloquial-contractions-ceb`, `affix-sound-changes-ceb`, `o-u-spelling-rule`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (2): `polite-requests`, `informal-messages`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `object-voice-on-gi` | grammar | The object as topic: -on for an action not yet done, gi- for one done, gina- for one under way, with the actor in the genitive | *kaonon*, *gikaon*; actor in the genitive (*nako*) [I] | `actor-voice-mo-ni-nag`, `genitive-pronouns-ceb` | T09 [I]; BC66 [I] | |
| `locative-voice-an` | grammar | -an verbs where the topic is the place, the person affected or the surface; gi- … -an once it is done | *gitabangan* [I] | `object-voice-on-gi`, `sa-marker-ceb` | T09 [I] | |
| `conveyance-voice-i` | grammar | I- verbs where the topic is the thing given, moved, put or cooked; gi- once it is done | *ihatag*, *gihatag* [I] | `object-voice-on-gi` | T09 [I] | |
| `voice-choice-basic` | grammar | The A2 rule of thumb: a definite object becomes the topic with an object-voice verb; an indefinite one stays as an og-object after an actor-voice verb | — | `object-voice-on-gi`, `og-indefinite-marker` | T09 [I] | |
| `non-actor-imperatives` | grammar | The command forms of the non-actor voices: -a for -on verbs, -i for -an verbs, and i- kept for conveyance verbs; the same dependent forms follow wala in past negation | *-a*, *-i*, *i-* [V, secondary: Wikipedia Cebuano grammar] | `object-voice-on-gi`, `locative-voice-an`, `imperatives-ceb` | B&Y71 [I]; frequency (judgement) | |
| `potentive-maka-ma` | grammar | Naka- and maka- for the actor, na- and ma- for the object: seeing, hearing, understanding and managing to do, much more frequent in speech than the plain forms of these roots | *nakita*, *nakasabot* [I] | `object-voice-on-gi` | T09 [I]; frequency (judgement) | |
| `oblique-pronouns-kanako` | grammar | Kanako, kanimo, kaniya, kanamo, kanato, kaninyo, kanila: pronouns after para, in sa-type uses and for emphasis | *para* + oblique pronoun (label) [I] | `genitive-pronouns-ceb`, `sa-marker-ceb` | B&Y71 [I] | |
| `past-time-reference-ceb` | grammar | Completed forms with gahapon, ganiha, niadtong and last week, and ga- forms with kaniadto for past habits | — | `actor-voice-mo-ni-nag` | T09 [I] | |
| `future-plans-ceb` | grammar | Mo- forms with ugma, unya and sunod semana for plans, and plano and buot for intentions | — | `actor-voice-mo-ni-nag` | T09 [I] | |
| `ongoing-habitual-ga` | grammar | Ga-, naga- and gina- for what is happening now and what happens regularly, with permi and kanunay | *gakaon* [I] | `actor-voice-mo-ni-nag` | T09 [I] | |
| `ang-clefts-ceb` | grammar | Putting a noun or pronoun first and the verb after ang (often 'y) to answer who or which | question word + *'y* + verb (order label) [I] | `ang-nominative-ceb`, `actor-voice-mo-ni-nag` | T09 [I] | |
| `relative-clauses-nga` | grammar | Nga as relative marker (the person who …), and why the verb's voice must match the noun being described | — | `linker-nga`, `actor-voice-mo-ni-nag` | KWF 2022 §13.2 [V]; T09 [I] | |
| `comparatives-mas-ceb` | grammar | Comparison with mas and kaysa or sa, the superlatives labing and pinaka-, and parehas and ingon ka for equal | *mas* + adjective (label) [I] | `adjectives-ceb` | B&Y71 [I] | |
| `intensifiers-ceb` | grammar | Degree with kaayo after the adjective, grabe or sobra before it, the English super and very, and reduplication | adjective + *kaayo* (order label) [I] | `ka-exclamatives` | B&Y71 [I]; frequency (judgement) | |
| `enclitic-order-ceb` | grammar | The order when several short words stack after the first word: na or pa first, then the short pronoun, then man, ba, lang, gyud and similar particles, whose order varies | *na*/*pa* + *ko*/*ka*/*ta* (order label) [I] | `basic-particles-ceb`, `enclitic-position-ceb` | T09 [I] | |
| `na-pa-nuances-ceb` | grammar | Dili na (not anymore), wala pa (not yet), wala na, naa pa, and pa for more | — | `basic-particles-ceb`, `negation-dili-wala-ayaw` | B&Y71 [I] | |
| `kon-if-when` | grammar | Kon with a mo- form for if and whenever; the Tagalog kung is heard among young speakers but is not standard | *kon* + *mo-* form (frame printed in KWF 2022 §15) [V] | `actor-voice-mo-ni-nag` | KWF 2022 §15 [V] | |
| `para-aron-purpose` | grammar | Purpose and beneficiary: para sa or para kang with a noun, para or aron with a clause for so that | *para* + genitive or oblique pronoun (label) [I] | `sa-marker-ceb` | B&Y71 [I] | |
| `tag-questions-ceb` | grammar | Sentence-final tags and softeners: di ba (right?), no, ha, and sa (first, for now) | — | `yes-no-questions-ceb` | [I]; frequency (judgement) | |
| `bislish-verbs` | grammar | How natives turn English roots into Cebuano verbs with affixes and attach English adjectives with nga | *nag-text*, *i-send* [I] | `actor-voice-mo-ni-nag`, `object-voice-on-gi`, `bislish-everyday-register` | [I] | |
| `ordinal-distributive-ceb` | grammar | Ika- ordinals and una, tag- for each (tagpila, tag-usa), and tinagsa for one by one | *ikaduha* [I] | `numeral-ka-counting` | B&Y71 [I] | |
| `reflexive-kaugalingon-ceb` | grammar | Kaugalingon (self, own) with a genitive or preposed possessive for reflexive and emphatic self and for one's own; reciprocal meaning is a separate verb form (`reciprocal-mag-ceb`) | *kaugalingon*; preposed possessive + *kaugalingon* (label) [I] | `preposed-possessives-ceb` | B&Y71 [I]; W72 [I] | |
| `quantifiers-ceb` | grammar | Tanan (all), daghan (many, much), pipila (a few), gamay (a little), matag and kada (each, every), uban (others), and how they join the noun with nga or -ng | *tanan*, *daghan*, *pipila*, *matag*, *kada* [I] | `numeral-ka-counting`, `linker-nga` | B&Y71 [I] | |
| `epistemic-basin-tingali-ceb` | grammar | Possibility and likelihood: basin (might, in case), tingali (perhaps), siguro (probably), morag (it seems), and sigurado (sure); the core of hedging before the B2 phrasing work | *basin*, *tingali*, *siguro*, *morag* [I] | `basic-particles-ceb`, `pseudo-verbs-ganahan` | W72 [I] | |
| `mao-identification-ceb` | grammar | Mao for identification and agreement (that's it, that's the one, so that's why): mao ni, mao na, mao to, dili mao, mao ba, and mao nga as a connector | *mao*, *mao nga* [I] | `ang-nominative-ceb`, `demonstratives-ceb` | T09 [I]; FineWeb-2 rank [V computed] | |
| `duration-and-until-ceb` | grammar | How long and until when: sulod sa with a time span (for, within), hangtod (until), sukad (since), gikan … hangtod (from … to), and dugay and kadiyot (a long time, a moment) | *sulod sa*, *hangtod*, *sukad*, *dugay*, *kadiyot* [I] | `numbers-time`, `sa-marker-ceb`, `past-time-reference-ceb` | B&Y71 [I]; W72 [I] | |
| `shopping-money-vocab` | vocabulary | Prices, change, discounts, sizes, the peso, haggling at the market and paying by e-wallet | — | `numbers-time`, `three-number-systems-ceb` | CEFR (shared id); [I] | |
| `travel-transport-vocab` | vocabulary | Jeepney, multicab, habal-habal, tricycle, bus, V-hire, ferries between islands, traffic, the fare and getting off | — | `places-town-vocab` | CEFR (shared id); [I] | |
| `health-vocab` | vocabulary | Symptoms, the doctor, the pharmacy and the health centre, and saying what hurts | — | `body-vocab` | CEFR (shared id); [I] | |
| `daily-routine-vocab` | vocabulary | The verbs and time words of a typical day | — | `common-verbs` | CEFR (shared id); [I] | |
| `leisure-sports-vocab` | vocabulary | Basketball, videoke, malling, the beach, fiestas, games and series, with the English words natives use | — | `likes-and-dislikes` | CEFR (shared id); [I] | |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR (shared id); [I] | |
| `feelings-vocab` | vocabulary | Emotions and moods, including kapoy, lipay, guol, kalagot, kulba, ulaw and mingaw (missing someone) | — | `common-adjectives` | CEFR (shared id); [I] | |
| `nature-and-animals-vocab` | vocabulary | Animals (langgam is a bird), the sea and islands, mountains and typhoons | — | `weather-vocab` | CEFR (shared id); [I] | |
| `weather-vocab` | vocabulary | Heat, rain, typhoons, floods and typhoon signals | — | `days-months-seasons` | CEFR (shared id); [I] | |
| `clothing-vocab` | vocabulary | Clothes and accessories, mostly English and Spanish loans | — | — | CEFR (shared id); [I] | |
| `spanish-loan-layer-ceb` | vocabulary | Spanish-derived everyday words (household, food, time, religion), their respelling, and their shifted meanings | *pilosopo* [V: KWF 2022 §7.1] | `everyday-vocab` | KWF 2022 §7.1 [V]; W72 [I] | |
| `religion-and-fiesta-vocab-ceb` | vocabulary | Church and fiesta life: the mass, prayers and novenas, the Santo Niño and patron saints, the barrio fiesta, Sinulog, baptisms and weddings, and the godparent ties (ninong, ninang, kumpare, kumare) that extend kinship | *misa*, *fiesta*, *ninong*, *ninang*, *kumpare* [I] | `family-vocab`, `days-months-seasons` | [I] | |
| `colloquial-contractions-ceb` | pronunciation | The shortened forms of speech and chat: wa, di, naa, unsay, kinsay, and a pronoun joined to og (kog, mog) | — | `demonstratives-ceb`, `negation-dili-wala-ayaw` | [I]; frequency (judgement) | |
| `affix-sound-changes-ceb` | pronunciation | What happens when a suffix is added: an unstressed vowel drops, stress moves, and a glottal stop or h appears | *inom* → *imnon*, *imna* [V, secondary: Wikipedia Cebuano grammar]; *dala* → *dad-on* [I]; *kan-on* 'cooked rice' is a separate noun | `object-voice-on-gi` | T09 [I] | |
| `o-u-spelling-rule` | pronunciation | In native words u is written in the first and middle syllables and o in the last; loans keep their vowels; chat spelling varies | *tulón*, *gún-ob* [V: KWF 2022 §7.1] | `vowels-ceb` | KWF 2022 §7.1 [V] | |
| `everyday-connectors` | phrasing | Ug, pero, kay, unya, mao nga and dayon for linking simple sentences | — | `predicate-initial-ceb` | CEFR (shared id); [I] | |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining kindly, and fixing a time and place | — | `future-plans-ceb`, `imperatives-ceb` | CEFR (shared id); [I] | |
| `online-transactions` | phrasing | Ordering food or goods online, delivery and courier messages, and simple seller chats in Bislish | — | `everyday-transactions`, `shopping-money-vocab` | CEFR (shared id); [I] | |
| `relaying-the-main-point` | phrasing | Telling someone the main point of a short message, notice or announcement | — | `relaying-simple-information`, `everyday-connectors` | CEFR (shared id); [I] | |
| `group-task-language` | phrasing | Asking what others think, suggesting and agreeing in a simple shared task | — | `invitations-and-arrangements` | CEFR (shared id); [I] | |
| `polite-requests` | register | Softening requests with palihug, pwede ba, unta and sa, and the respectful tone used with elders and staff | — | `imperatives-ceb`, `respect-without-po` | [I] | |
| `informal-messages` | register | How chats open and close, Bislish texting, and the spellings natives use online (jud, kaau, sad) | — | `greetings-politeness`, `colloquial-contractions-ceb`, `basic-particles-ceb` | [I] | |

**Placement.**
- **Object voice is A2, in three steps:** `object-voice-on-gi`; then
  `locative-voice-an` and `conveyance-voice-i`; then the rule of thumb `voice-choice-basic`.
  Full choice in connected speech is B1 (`voice-selection-ceb`). This is the hardest part of
  the language for every native-language group [I], so it gets two levels.
- **`non-actor-imperatives` is A2.** The *-a* and *-i* command forms are among the most
  frequent verb forms in everyday requests [I, to be confirmed by the frequency list] and
  differ from Tagalog *(judgement)*.
- **`potentive-maka-ma` comes early.** Forms such as *nakita* and *nakasabot* are among the
  most frequent verbs in speech [I], so they enter at A2 *(judgement)*.
- **`bislish-verbs` is A2.** A2 vlogs are full of such verbs, and producing them is easy once
  *mo-*, *nag-* and *gi-* are known.
- **`o-u-spelling-rule` is A2** because writing starts in earnest at A2; it is sourced from
  the KWF guide [V].

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1.

- Grammar (18): `voice-selection-ceb`, `accidental-na`, `causative-pa-ceb`, `distributive-mang`, `reciprocal-mag-ceb`, `pag-nominalisation-ceb`, `time-clauses-pag-inig`, `conditionals-kon`, `unta-optative`, `reported-speech-kuno`, `indefinites-bisan`, `reduplication-ceb`, `narrative-forms-ceb`, `mo-mag-contrast`, `discourse-particles-ceb`, `manner-adverbs-ceb`, `ug-og-kon-kun-spelling`, `negative-indefinites-ceb`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `cultural-values-vocab-ceb`, `tagalog-cebuano-false-friends`.
- Pronunciation (2): `nasal-assimilation-ceb`, `intonation-and-particles-ceb`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `indirect-refusals-ceb`, `bislish-register-choice`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `voice-selection-ceb` | grammar | Choosing among actor, object, location and conveyance voice in connected speech by what is definite and what the talk is about | — | `voice-choice-basic`, `conveyance-voice-i`, `locative-voice-an` | T09 [I] | |
| `accidental-na` | grammar | Na- and ka- forms for things that happen by accident or without intention: dropped, broken, fell asleep | *nahulog*, *naguba* [I] | `potentive-maka-ma` | T09 [I] | |
| `causative-pa-ceb` | grammar | Having or letting someone do something: magpa- (get it done), pa- … -on and ipa- | — | `actor-voice-mo-ni-nag`, `object-voice-on-gi` | T09 [I] | |
| `distributive-mang` | grammar | Mang- and nang- for actions done by several people or repeatedly, including the everyday let's eat | *mang-* + *kaon* → *mangaon* [I] | `actor-voice-mo-ni-nag` | W72 [I] | |
| `reciprocal-mag-ceb` | grammar | Mag- and nag- with the suffix -ay or -anay (and the older -in- … -ay pattern, now partly lexicalised as in tinabangay) for doing something to each other, and magka- for mutual relations; plain mag- is not reciprocal | *-ay*, *-anay*, *-in-* … *-ay* [V, secondary: Wikipedia Cebuano grammar, for *nag-* … *-in-* … *-ay*; *-anay* is [I]] | `actor-voice-mo-ni-nag` | T09 [I] | |
| `pag-nominalisation-ceb` | grammar | Pag- nominalisations used as topics and objects (the cooking, the leaving) | — | `actor-voice-mo-ni-nag` | T09 [I] | |
| `time-clauses-pag-inig` | grammar | Pag- for when something happened, inig- for when it will happen, with human (after), samtang (while) and sukad (since) | *inig-* + root + genitive short pronoun (label) [I] | `kon-if-when`, `pag-nominalisation-ceb` | T09 [I] | |
| `conditionals-kon` | grammar | Kon for open conditions, kon dili (otherwise), and kon for whether in indirect questions | — | `kon-if-when` | KWF 2022 §15 [V]; T09 [I] | |
| `unta-optative` | grammar | Unta for wishes and hopes, and with a completed form for regrets | — | `basic-particles-ceb` | B&Y71 [I] | |
| `reported-speech-kuno` | grammar | The hearsay particle kuno (they say), and reporting with ingon siya nga and nangutana siya kon | — | `basic-particles-ceb` | B&Y71 [I] | |
| `indefinites-bisan` | grammar | Bisan unsa, bisan kinsa, bisan asa, bisan kanus-a, and bisan pa for even if | — | `question-words-ceb` | B&Y71 [I] | |
| `reduplication-ceb` | grammar | Reduplicated roots for doing something casually or a little (strolling, snacking), for repetition and for diminutives | *lakaw-lakaw* [I] | `actor-voice-mo-ni-nag` | W72 [I] | |
| `narrative-forms-ceb` | grammar | Combining ni-, nag-, naka- and gi- forms with unya, dayon, kalit and pagkahuman to tell a story | — | `past-time-reference-ceb`, `potentive-maka-ma` | T09 [I] | |
| `mo-mag-contrast` | grammar | Roots that take both mo- and mag- with a change of meaning or duration, and roots that take only one | — | `actor-voice-mo-ni-nag`, `ongoing-habitual-ga` | T09 [I]; W72 [I] | |
| `discourse-particles-ceb` | grammar | Particles that soften, insist, wonder, mark surprise and agree: man, diay, gyud (jud), kaha, baya, bitaw, lagi, gani | *man*, *diay*, *gyud*, *kaha* [I] | `basic-particles-ceb`, `enclitic-order-ceb` | B&Y71 [I]; frequency (judgement) | |
| `manner-adverbs-ceb` | grammar | Manner with an adjective plus nga before the verb, and reduplicated forms such as slowly and quickly | *hinay-hinay* [I] | `adjectives-ceb` | B&Y71 [I] | |
| `ug-og-kon-kun-spelling` | grammar | The standard spelling separates og (the marker) from ug (and), and kon (if) from kun (or); everyday writing mixes them | *kun* in the fixed 'more or less' phrase printed in KWF 2022 §15 [V] | `og-indefinite-marker`, `kon-if-when` | KWF 2022 §14–15 [V] | |
| `negative-indefinites-ceb` | grammar | Nobody, nothing, nowhere and never: walay (bisan) kinsa, walay (bisan) unsa, dili gyud and wala gyud, and how the scope of dili and wala changes with na, pa and gyud | *walay* (+ *bisan*) + question word; *wala*/*dili* + *gyud* (labels) [I] | `indefinites-bisan`, `na-pa-nuances-ceb` | B&Y71 [I] | |
| `work-and-study-vocab` | vocabulary | Office, BPO and IT Park work, school levels, exams and enrolment, largely in Bislish | — | `jobs-vocab` | CEFR (shared id); [I] | |
| `technology-internet-vocab` | vocabulary | Phones, load, data, apps, social media and the Bislish verbs built on them | — | `bislish-verbs` | CEFR (shared id); [I] | |
| `housing-vocab` | vocabulary | Renting, the boarding house and condo, utilities, the barangay and neighbours | — | `home-vocab` | CEFR (shared id); [I] | |
| `everyday-admin-vocab` | vocabulary | IDs, barangay clearance, banks, remittances, visas for foreign partners and government offices | — | `places-town-vocab` | CEFR (shared id); [I] | |
| `false-friends` | vocabulary | Spanish- and English-derived words whose meaning shifted in Cebuano, keyed by native language | — | `spanish-loan-layer-ceb` | CEFR (shared id); [I] | |
| `cultural-values-vocab-ceb` | vocabulary | Ulaw, utang kabubut-on, tinabangay, malasakit, bahala na and Bisdak pride: what they mean and how they are used | — | `feelings-vocab` | [I] | |
| `tagalog-cebuano-false-friends` | vocabulary | Words that look Tagalog but mean something else in Cebuano (langgam is a bird, not an ant; libog means confused, and is an embarrassing mistake in Tagalog), for anyone who knows Tagalog | — | `everyday-vocab` | W72 [I]; Rubino [I] | |
| `nasal-assimilation-ceb` | pronunciation | The final nasal of mang- and pang- merges with the first consonant of the root | *mang-* + *kaon* → *mangaon* [I] | `affix-sound-changes-ceb` | W72 [I] | |
| `intonation-and-particles-ceb` | pronunciation | The melodies of statements, questions and lists, and how sentence-final particles carry attitude | — | `question-intonation`, `tag-questions-ceb` | [I] | |
| `spoken-fillers` | phrasing | Kanang, kuan, unsa to, bitaw, ambot, so and like: the fillers and hedges of real Bisaya speech | — | `discourse-particles-ceb` | CEFR (shared id); [I] | |
| `idioms` | phrasing | Frequent idioms and body-part expressions | — | `cultural-values-vocab-ceb` | CEFR (shared id); [I] | |
| `sequencing-a-story` | phrasing | Una, unya, dayon, pagkahuman, sa katapusan: telling events in order | — | `narrative-forms-ceb` | CEFR (shared id); [I] | |
| `expressing-opinion` | phrasing | Para nako, sa akong tan-aw, feeling nako, and giving a brief reason | — | `discourse-particles-ceb` | CEFR (shared id); [I] | |
| `cause-and-consequence` | phrasing | Kay, tungod kay, mao nga, busa | — | `everyday-connectors` | CEFR (shared id); [I] | |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely, to a seller, a landlord or customer service | — | `polite-requests`, `accidental-na` | CEFR (shared id); [I] | |
| `hopes-plans-ambitions` | phrasing | Unta, plano, damgo, and saying what you want to become | — | `unta-optative`, `future-plans-ceb` | CEFR (shared id); [I] | |
| `online-comments-and-replies` | phrasing | Comment-section Bislish: reacting, agreeing, asking and replying under a video or post | — | `informal-messages`, `expressing-opinion` | CEFR (shared id); [I] | |
| `summarising-a-short-text` | phrasing | Passing on the gist of a short article, post or message | — | `relaying-the-main-point` | CEFR (shared id); [I] | |
| `checking-understanding` | phrasing | Repeating back, asking what someone means and checking that you got it right | — | `tag-questions-ceb` | CEFR (shared id); [I] | |
| `informal-go-between` | phrasing | Relaying between a Cebuano speaker and someone who does not speak it, with kuno and ingon siya | — | `reported-speech-kuno` | CEFR (shared id); [I] | |
| `formal-register` | register | Formal Cebuano of news, church, school and government: fuller forms, fewer English words and formal connectors | — | `polite-requests` | CEFR (shared id); [I] | |
| `indirect-refusals-ceb` | register | Saying no without saying no (I'll see, sige lang, later), reading such answers, and how ulaw shapes requests | — | `polite-requests`, `cultural-values-vocab-ceb` | [I] | |
| `bislish-register-choice` | register | Where heavy Bislish fits (friends, vlogs, offices, Cebu City malls) and where fuller Cebuano is expected (radio, church, elders in the province, formal writing) | — | `bislish-everyday-register`, `formal-register` | [I] | |

**Placement.**
- **B1 completes the core verb morphology:** voice selection, accidental *na-*, causatives,
  distributive *mang-* and reciprocals.
- **`discourse-particles-ceb` is grammar and B1.** *Man*, *diay*, *gyud*, *baya* and *bitaw*
  make speech sound native; a learner cannot use them productively before voice and the
  verb forms are stable *(judgement)*. A1 learners meet them only in chunks.
- **`ug-og-kon-kun-spelling` is B1,** like `nang-vs-ng` in `tl.md`: a spelling contrast that
  matters once writing at length starts, and one natives often mix [V that the guide calls
  it a common confusion: KWF 2022 §15].
- **`tagalog-cebuano-false-friends` is B1** for all learners, but the level check surfaces it
  at once for anyone who knows Tagalog (contrast notes) *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (9): `benefactive-voice-ceb`, `instrumental-ipang-ceb`, `stacked-affixes-ceb`, `counterfactuals-ceb`, `formal-connectors-ceb`, `nominalised-predicates-ceb`, `agentless-object-voice-ceb`, `tense-mood-nuance-ceb`, `ellipsis-and-reference-ceb`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (1): `connected-speech-reductions`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (2): `professional-writing-register`, `bisaya-social-varieties`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `benefactive-voice-ceb` | grammar | The person something is done for as topic with i- and gi- (cook for, buy for), the same i- that marks the thing moved and the instrument, and -an/-i benefactives on some roots (buy for) | *i-*, *gi-*; *-an*, *-i* [I] | `voice-selection-ceb` | T09 [I] | |
| `instrumental-ipang-ceb` | grammar | The instrument as topic: plain i-/gi- (productive, taught with conveyance-voice-i), ipang-/gipang- on mang-/pang- roots, and ika- for the cause; the concept itself is tested as role recognition; recognition only **Recognition only.** | *i-*/*gi-* instrument [V, secondary: Wikipedia Cebuano grammar]; *ipang-*, *ika-* [I] | `voice-selection-ceb` | W72 [I] |
| `stacked-affixes-ceb` | grammar | Reading and building combined affixes (makapa-, gipa-, nagpaka-) from the outside in | — | `causative-pa-ceb`, `distributive-mang`, `potentive-maka-ma` | W72 [I] | |
| `counterfactuals-ceb` | grammar | Kon … pa unta with completed forms for unreal past conditions (if I had …) | — | `conditionals-kon`, `unta-optative` | T09 [I] | |
| `formal-connectors-ceb` | grammar | Busa, apan, sanglit, aron, tungod kay, samtang and bisan pa man: the connectors of news and essays, against spoken kay, pero and mao nga | — | `cause-and-consequence`, `formal-register` | [I] | |
| `nominalised-predicates-ceb` | grammar | Clefts and nominalised verbs for focus and contrast in argument (what he did was …) | — | `pag-nominalisation-ceb`, `ang-clefts-ceb` | T09 [I] | |
| `agentless-object-voice-ceb` | grammar | Gi- verbs with no actor as Cebuano's equivalent of the passive in news reports and notices | *gipadakop* [V: Superbalita Cebu headline, 8 Dec 2026] | `voice-selection-ceb` | T09 [I] | |
| `tense-mood-nuance-ceb` | grammar | Mo- forms for the hypothetical and habitual, hapit for nearly, and the not-yet-real forms in polite requests | — | `narrative-forms-ceb` | T09 [I] | |
| `ellipsis-and-reference-ceb` | grammar | Following and building reference across sentences: dropping a known topic or actor, kini, kana and kadto pointing back, siya for he and she alike and how speakers disambiguate, and mao for resuming what was said | *kini*, *kana*, *kadto*, *siya*, *mao* [I] | `enclitic-order-ceb`, `mao-identification-ceb`, `voice-selection-ceb` | T09 [I] | |
| `news-and-media-vocab` | vocabulary | Broadcast and tabloid news vocabulary: balita, arrests, injuries, deaths and investigations | — | `formal-register` | CEFR (shared id); [I] | |
| `society-politics-vocab` | vocabulary | Government, elections, the barangay, the province and the Capitol, courts, and social issues | — | `news-and-media-vocab` | CEFR (shared id); [I] | |
| `business-and-economy-vocab` | vocabulary | Prices, inflation, jobs, tourism, overseas work and remittances, mostly in Bislish | — | `shopping-money-vocab` | CEFR (shared id); [I] | |
| `science-environment-vocab` | vocabulary | Typhoons, floods, earthquakes, the sea and reefs, climate and health science | — | `nature-and-animals-vocab` | CEFR (shared id); [I] | |
| `arts-culture-vocab` | vocabulary | Bisrock and Bisaya pop, film, balak and sugilanon, festivals and Sinulog | — | `leisure-sports-vocab` | CEFR (shared id); [I] | |
| `word-building` | vocabulary | Ka- … -an, tig-, pang-, ma- … -on and ka- for nouns, adjectives and agent words | — | `pag-nominalisation-ceb` | CEFR (shared id); W72 [I] | |
| `connected-speech-reductions` | pronunciation | Syllables and words merged in fast speech: dropped vowels, merged particles and clipped pronouns | — | `colloquial-contractions-ceb` | [I] | |
| `argument-connectors` | phrasing | First, besides this, on the other hand, and so: ordering an argument in Cebuano | — | `formal-connectors-ceb` | CEFR (shared id); [I] | |
| `concession-and-opposition` | phrasing | Bisan pa, apan, pero and bisan pa man: conceding and opposing | — | `indefinites-bisan`, `formal-connectors-ceb` | CEFR (shared id); [I] | |
| `facilitating-a-discussion` | phrasing | Inviting views, linking them and moving the talk on | — | `checking-understanding` | CEFR (shared id); [I] | |
| `hedging-and-nuance` | phrasing | Tingali, basin, morag and medyo: softening a claim | — | `discourse-particles-ceb` | CEFR (shared id); [I] | |
| `online-collaboration` | phrasing | Group chats and shared tasks: linking replies, handling disagreement and keeping the group on track | — | `online-comments-and-replies` | CEFR (shared id); [I] | |
| `polite-disagreement` | phrasing | Disagreeing without shaming anyone | — | `indirect-refusals-ceb`, `hedging-and-nuance` | CEFR (shared id); [I] | |
| `reformulating` | phrasing | Saying it another way: what I mean is, in other words, my point is | — | `checking-understanding` | CEFR (shared id); [I] | |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments and stance of a news segment or radio discussion | — | `summarising-a-short-text`, `reported-speech-kuno` | CEFR (shared id); [I] | |
| `structuring-an-argument` | phrasing | Claim, reasons, example and conclusion in spoken and written Cebuano | — | `argument-connectors` | CEFR (shared id); [I] | |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (make a decision, give an opinion) and their Bislish equivalents | — | `voice-selection-ceb` | CEFR (shared id); [I] | |
| `professional-writing-register` | register | Emails, reports and notices at work: mostly English or formal Cebuano, and when each is expected | — | `formal-register` | CEFR (shared id); [I] | |
| `bisaya-social-varieties` | register | Recognising Davao Bisaya with Tagalog words, Davao conyo, English-heavy Cebu City speech, provincial speech and youth styles, and what each signals; recognition only **Recognition only.** | — | `bislish-register-choice` | Wikipedia [V, secondary]; [I] |

**Placement.**
- **The remaining voices arrive at B2.** Benefactive and instrumental voice share the *i-*
  affix with conveyance voice (one affix, three topic roles). Plain *i-* with an instrument
  topic is productive and is practised with `conveyance-voice-i`; `instrumental-ipang-ceb`
  tests the role and the rarer *ipang-* and *ika-* forms, so it stays recognition only [I].
- **B2 is where formal Cebuano becomes a production target:** news register, formal
  connectors, and leaving the actor out as the equivalent of a passive (`gipadakop`-style
  headlines, seen on Superbalita Cebu today [V]).
- **`bisaya-social-varieties` is B2 recognition.** Learners now meet Davao conyo, English-heavy
  Cebu City speech and Tagalog-mixed Mindanao speech in the feed and should read their
  social meaning, not copy them *(judgement)*.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (3): `deep-affixation-recognition-ceb`, `creative-affixation-ceb`, `formal-syntax-control-ceb`.
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `youth-slang-recognition-ceb`, `deep-binisaya-lexicon`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (4): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `deep-affixation-recognition-ceb` | grammar | Affixes met mainly in literature, radio drama and formal prose; recognition only **Recognition only.** | — | `stacked-affixes-ceb`, `word-building` | W72 [I] |
| `creative-affixation-ceb` | grammar | The productive play of comedy and comments: pa- for pretending, affixed English roots and slang | — | `bislish-verbs`, `stacked-affixes-ceb` | [I] | |
| `formal-syntax-control-ceb` | grammar | Keeping control of long sentences, stacked relative clauses and nominalisations in essays and speeches | — | `formal-connectors-ceb`, `nominalised-predicates-ceb` | [I] | |
| `academic-lexicon` | vocabulary | The Cebuano of school and university, with the English terms that usually replace it | — | `formal-register`, `word-building` | CEFR (shared id); [I] | |
| `proverbs-and-references` | vocabulary | Panultihon (sayings), and references to classic songs, comedy, film and local history | — | `idioms` | CEFR (shared id); [I] | |
| `synonym-precision` | vocabulary | Choosing among near-synonyms of native, Spanish, English and Tagalog origin | — | `word-building` | CEFR (shared id); [I] | |
| `youth-slang-recognition-ceb` | vocabulary | Bisaya gay lingo and fast-changing online slang; recognition only, never graded as production **Recognition only.** | — | `bisaya-social-varieties` | [I] |
| `deep-binisaya-lexicon` | vocabulary | Literary and purist Cebuano words that natives recognise but rarely say; recognition only **Recognition only.** | — | `synonym-precision` | [I] |
| `expressive-intonation` | pronunciation | Intonation for sarcasm, teasing, surprise and emphasis | — | `intonation-and-particles-ceb` | [I] | |
| `debate-and-persuasion` | phrasing | Arguing a case and persuading, in formal Cebuano and in Bislish | — | `structuring-an-argument` | CEFR (shared id); [I] | |
| `explaining-cultural-references` | phrasing | Explaining Bisaya cultural references to outsiders, and outside references to Bisaya speakers | — | `proverbs-and-references` | CEFR (shared id); [I] | |
| `idiomatic-fluency` | phrasing | Using idiom and particles naturally in fast conversation | — | `idioms`, `discourse-particles-ceb` | CEFR (shared id); [I] | |
| `irony-and-understatement` | phrasing | Teasing, sarcasm and understatement in comedy, radio and comments | — | `expressive-intonation` | CEFR (shared id); [I] | |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing views | — | `facilitating-a-discussion` | CEFR (shared id); [I] | |
| `storytelling-and-anecdote` | phrasing | Istorya and sugilanon: the long, funny or scary story of conversation, vlogs and radio drama | — | `sequencing-a-story` | CEFR (shared id); [I] | |
| `synthesis-of-sources` | phrasing | Combining Cebuano, Tagalog and English sources on one topic | — | `relaying-detailed-arguments` | CEFR (shared id); [I] | |
| `wordplay-and-humour` | phrasing | Bisaya jokes, parody songs, puns and the comedy of vines and live comedy duos | — | `irony-and-understatement` | CEFR (shared id); [I] | |
| `written-cohesion` | phrasing | Linking paragraphs and references across a long Cebuano text | — | `formal-syntax-control-ceb` | CEFR (shared id); [I] | |
| `register-switching` | register | Moving between formal Cebuano, everyday Bislish, Tagalog and English as people and settings change | — | `bislish-register-choice`, `professional-writing-register` | CEFR (shared id); [I] | |
| `online-tone-and-register` | register | Tone in comments, group chats and posts: respect, teasing and the risk of seeming arrogant | — | `online-collaboration` | CEFR (shared id); [I] | |
| `strong-language-awareness` | register | Recognising swearing and insults, how strong they are, and why learners should not use them; recognition only **Recognition only.** | — | `youth-slang-recognition-ceb` | CEFR (shared id); [I] |
| `literary-and-journalistic-register` | register | The registers of tabloid, broadsheet and radio news, and of balak (poetry) and sugilanon (short stories) | — | `formal-register`, `news-and-media-vocab` | CEFR (shared id); [I] | |

**Placement.**
- **C1 is about range:** comedy, parody, slang recognition, deep Binisaya recognition and
  formal writing.
- **`creative-affixation-ceb` is productive.** Affixing English and slang roots is how natives
  joke and comment, and a fluent learner should be able to do it *(judgement)*.
- **Slang, gay lingo and strong language are recognition only.** Learner production of slang
  is risky and dates fast.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (3): `regional-cebuano-recognition`, `archaic-literary-forms-ceb`, `voice-and-focus-for-style-ceb`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `regional-cebuano-recognition` | grammar | Recognising Boholano, Leyte, Davao and other Mindanao, Negros and southern Cebu forms; recognition only **Recognition only.** | — | `bisaya-social-varieties` | Wikipedia [V, secondary]; [I] |
| `archaic-literary-forms-ceb` | grammar | Forms found in older literature, songs and prayers, and older Spanish-style spellings; recognition only **Recognition only.** | — | `deep-affixation-recognition-ceb` | [I] |
| `voice-and-focus-for-style-ceb` | grammar | Choosing voice, clefts, fronting and the topic for emphasis, cohesion and tone across a long text or speech, and recasting the same content in another voice without losing control; productive | — | `formal-syntax-control-ceb`, `nominalised-predicates-ceb`, `agentless-object-voice-ceb` | T09 [I]; *(judgement)* | |
| `connotation-and-nuance` | vocabulary | What a native, Spanish, English or Tagalog word choice says about the speaker and the moment | — | `synonym-precision` | CEFR (shared id); [I] | |
| `rare-and-literary-lexicon` | vocabulary | The vocabulary of literature, poetry and oratory | — | `deep-binisaya-lexicon` | CEFR (shared id); [I] | |
| `prosody-for-precision` | pronunciation | Full control of stress, glottal stops and melody so that every shade of meaning is clear | — | `expressive-intonation` | [I] | |
| `regional-accents` | pronunciation | Recognising the Cebuano of Bohol, Leyte, Mindanao and Negros, and Cebuano spoken by speakers of other Philippine languages; recognition only **Recognition only.** | — | `expressive-intonation` | Wikipedia [V, secondary]; [I] |
| `allusion-and-wordplay` | phrasing | Layered allusions to songs, films, politics and religion | — | `wordplay-and-humour` | CEFR (shared id); [I] | |
| `building-consensus` | phrasing | Guiding a group to agreement while saving everyone's face | — | `steering-a-discussion` | CEFR (shared id); [I] | |
| `explaining-how-a-text-works` | phrasing | Explaining slant, register and irony in a news piece, radio commentary or column | — | `synthesis-of-sources` | CEFR (shared id); [I] | |
| `fine-modification` | phrasing | Precise qualification with particles, adverbs and verb forms | — | `hedging-and-nuance` | CEFR (shared id); [I] | |
| `genre-conventions` | phrasing | Writing to the conventions of column, speech, review and formal letter | — | `literary-and-journalistic-register` | CEFR (shared id); [I] | |
| `managing-online-friction` | phrasing | Calming bashers and handling misunderstandings with tact | — | `online-tone-and-register` | CEFR (shared id); [I] | |
| `self-repair-and-restructuring` | phrasing | Rephrasing mid-sentence so smoothly that listeners barely notice | — | `register-switching` | CEFR (shared id); [I] | |
| `social-meaning-of-variation` | register | What Bislish, Tagalog-mixing, provincial and deep Binisaya say about class, region and identity, including the relationship with Manila | — | `register-switching`, `bisaya-social-varieties` | CEFR (shared id); [I] | |
| `institutional-and-diplomatic-register` | register | Government, church and diplomatic Cebuano | — | `professional-writing-register` | CEFR (shared id); [I] | |
| `cross-cultural-mediation` | register | Mediating between the Visayas and Mindanao, Manila, the diaspora and foreign partners | — | `explaining-cultural-references` | CEFR (shared id); [I] | |

**Placement.** `voice-and-focus-for-style-ceb` is the productive C2 grammar concept, so
`cando.c2.grammar` is proved by production and not only by the two recognition-only concepts
*(judgement)*. C2 is otherwise recognition of regional and older Cebuano, plus mediation between the
Visayas and Mindanao, Manila, the diaspora and foreign partners, which is what a partner or
long-term resident ends up doing.

---

## Vocabulary targets per level

**Method** (as `curriculum-map.md` §9 and `vocabulary-frequency-plan.md`): the thematic
concepts above are the spine. Vocabulary growth comes from a **spoken frequency list** fed
through tap-to-learn, reviews and micro-drills, most frequent first, with ranks kept
server-side. The build plan, corpora and licences are in `docs/languages/ceb.md` §2.

The list is built from real speech:
- captions of Okiri's Cebuano pool (vlogs, vines, radio and *Balitang Bisdak*);
- FLEURS `ceb_ph` transcripts (read speech, a comparison set);
- radio transcribed by the speech worker where permission allows.

It is built the way `lingala-frequency.md` built Lingala's, and checked against FineWeb-2
`ceb_Latn` web text **after** removing bot-generated encyclopaedia text (Cebuano Wikipedia's
6.1 million articles were mostly created by bots, Lsjbot from December 2012, about 99 % of the first 1.4 million [V Wikipedia Cebuano Wikipedia, en.wikipedia.org/wiki/Cebuano_Wikipedia, read 2026-12-09]; see `ceb.md` §2).

| Level | Receptive target (cumulative lemmas) | Main domains added |
|---|---|---|
| A1 | ~1,000 | Personal details, family and kin titles, food, numbers in three systems, town, transport, greetings |
| A2 | ~2,000 | Shopping, travel between islands, health, routine, leisure, feelings, weather, the Spanish loan layer |
| B1 | ~3,000 | Work (BPO, IT Park), school, technology, housing, admin and visas, values vocabulary, Tagalog look-alikes |
| B2 | ~5,000 | News, politics, economy and remittances, typhoons and the sea, arts and festivals |
| C1 | ~7,000+ | School and university Cebuano, sayings, slang and deep Binisaya for recognition |
| C2 | ~10,000+ | Literary and rare words, connotation |

**These are planning numbers, not research findings.** They follow `tl.md` (lower than es and
fr above B2) because much higher-register vocabulary is English inside Bislish, and English
and Tagalog spans are not counted as Cebuano lemmas *(judgement)*.

**Counting.** Counts are of **roots plus affix pattern**. Cebuano verbs carry many voice and
mood forms, and suffixes make vowels drop (*inom* → *imnon* [V, secondary: Wikipedia Cebuano grammar]; *kan-on* 'cooked rice' is its own noun lemma [I]), so the frequency list needs
a Cebuano affix analyser before ranking. It shares its engine with the Tagalog analyser and
differs in the affix table (`ceb.md` §2.2).

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.** Five vowel letters over a historically three-vowel system: /a/, /i/, /u/, with
[e] and [o] mostly variants of /i/ and /u/ in native words [V, secondary; KWF 2022 §1.1].
Speakers vary between them, which Manila media mocks as the "Bisaya accent" in English and
Tagalog. Okiri never presents this as an error in Cebuano, and never as a joke
(`docs/languages/ceb.md` §6) *(judgement)*.

**Consonants** [I unless stated]:
- **Stops:** /p t k b d g/, with p t k unaspirated.
- **The glottal stop /ʔ/ is a full consonant,** at word ends, before written initial vowels
  and between vowels. Everyday spelling shows it only as a hyphen inside some words
  (*gún-ob* [V: KWF 2022 §7.1]) (`glottal-stop-ceb`).
- **Nasals:** /m n ŋ/, with /ŋ/ also at the start of words (`ng-velar-nasal-ceb`).
- **Fricatives:** /s h/, plus /f v z/ and others in loans.
- **Others:** a tapped /ɾ/, /l/, /w j/; Boholano pronounces *y* as [dʒ] [V, secondary].

**Stress and the glottal stop distinguish words.** The KWF guide gives four accent marks (acute,
grave, circumflex, macron) and pairs such as *dápit* 'invite' and *dapìt* 'place'
[V: KWF 2022 §9]. Everyday writing does not mark them [V: KWF 2022 §1.2], so the
pronunciation card shows stress from the lexicon (`stress-ceb`).

**Rhythm and intonation.** Syllable-timed rhythm [I]. Melody and sentence-final particles carry
much of the attitude (`intonation-and-particles-ceb`, `expressive-intonation`).

**The hard sounds, by native language:**
- initial ng (en, es, pt-BR, fr, hi);
- the glottal stop (everyone, and especially French and Spanish speakers);
- the tap (en, zh-Hans);
- unaspirated stops (en, zh-Hans);
- stress placement (fr).

**What a transcript can and cannot score.** The speaking engine sees a recogniser's
transcript, not phones [I].
- **Can be inferred, weakly:** a wrong stress or missing glottal stop that yields another word
  in the lexicon; a dropped marker or particle; a wrong voice affix or verb form.
- **Cannot be scored from a transcript:** the glottal stop where no minimal pair exists, vowel
  quality, the tap, aspiration and intonation.
- **No vendor scores Cebuano pronunciation.** Azure's pronunciation assessment does not list
  `ceb-PH` [V, `docs/languages/ceb.md` §4]. The card uses the scorer Okiri builds for Tagalog:
  forced alignment with an open model (Omnilingual `ceb_Latn`) plus comparison with reference
  audio. It stays outside level-up (D8). This does not block launch, because the owner
  accepted less exact pronunciation feedback.

---

## Contrast notes per native language

Notes on concepts, keyed by id, not new concepts. All are [I].

### English (en), including Cebuano-American heritage learners and foreign partners

**For learners starting from zero** (most partners and expats):
- **No grammatical equivalent of voice** (`object-voice-on-gi`, `voice-selection-ceb`).
  - Learners overuse actor voice with definite objects.
  - They try to build a passive (`agentless-object-voice-ceb`).
- **Predicate-first order and no copula** (`predicate-initial-ceb`): learners insert a "be"
  word or put the subject first.
- **Done/not yet done, not tense** (`actor-voice-mo-ni-nag`): *mo-* is not simply future,
  and past negation with *wala* takes the not-yet-done form (`negation-dili-wala-ayaw`).
- **Short-pronoun placement** (`enclitic-position-ceb`, `enclitic-order-ceb`).
- **One "we" in English** (`inclusive-exclusive-we-ceb`).
- **Respect:** English "you" has no respect form; titles (`kinship-address-terms-ceb`) do the
  work and must become automatic.
- **Pronunciation:** English aspirates p t k, has no initial ng and drops glottal stops.

**For heritage learners:**
- They usually control `ka-exclamatives`, `basic-particles-ceb` and frequent chunks.
- They usually lack voice choice, `ug-og-kon-kun-spelling`, formal register and the
  confidence to produce more than chunks.
- They should test into A2 or B1 with targeted review, not restart at A1.

### Learners who already know Tagalog (any native language)

This group includes Filipino Americans who learnt some Tagalog, Okiri's own Tagalog learners
adding a second Philippine language, and Tagalog speakers moving to Cebu or Davao.
- **Huge positive transfer:** the architecture is the same (predicate-first order, voice,
  linker, short pronouns, the Spanish and English loan layers).
- **But the forms differ almost everywhere:**
  - markers: *sa* covers most of Tagalog *ng* and *sa*, and *og* has no Tagalog twin
    (`sa-marker-ceb`, `og-indefinite-marker`);
  - verbs: *mo-/ni-/nag-* and *-on/gi-* against Tagalog *-um-/mag-* and *-in*
    (`actor-voice-mo-ni-nag`, `object-voice-on-gi`);
  - negation: *dili*, *wala*, *ayaw* against *hindi*, *wala*, *huwag*
    (`negation-dili-wala-ayaw`);
  - commands with *-a* and *-i* (`non-actor-imperatives`).
- **No *po*** (`respect-without-po`): the single most audible transfer error.
- **Look-alike words** (`tagalog-cebuano-false-friends`), some of them embarrassing.
- **The three wheres** (`question-words-ceb`): Tagalog *saan* splits into *asa*, *diin* and
  *hain*.
- **They should place by a level check** that tests Cebuano forms, not comprehension alone,
  because Tagalog knowledge inflates receptive scores.

### Spanish (es)

- **The Spanish loan layer is a big head start** (`spanish-loan-layer-ceb`,
  `days-months-seasons`, `three-number-systems-ceb`), but many loans shifted meaning or form
  (`false-friends`).
- **Spanish clock time is the Cebuano default** (*alas tres* [I]).
- **Grammar transfer is nil:** voice, markers and short-pronoun placement are all new.
- **Pronunciation:** Spanish has the tap and unaspirated stops; it lacks the glottal stop and
  initial ng.

### Chinese, Simplified (zh-Hans)

- **No inflection in Chinese.** Cebuano prefixes, suffixes and reduplication are new;
  Mandarin aspect particles help with the idea of done against not done, not with the form
  (`actor-voice-mo-ni-nag`).
- **Topic prominence** helps with the idea of an *ang* topic (`ang-nominative-ceb`).
- **Pronunciation:** final consonants and the glottal stop are hard (`glottal-stop-ceb`); no
  tones, so pitch must not be put on every syllable (`stress-ceb`).

### Hindi (hi)

- **Word order:** Hindi is verb-final and Cebuano predicate-first (`predicate-initial-ceb`).
- **Postpositions** map loosely onto *sa* and *og* (`sa-marker-ceb`, `og-indefinite-marker`).
- **Ergative-like alignment** in the Hindi perfective may help with object voice; treat it as
  a possible help, not a rule (`object-voice-on-gi`).
- **Respect:** Hindi *aap* helps the idea of respect; Cebuano carries it in titles, not
  pronouns (`respect-without-po`).
- **Pronunciation:** unaspirated stops and the tap transfer well; no initial ng and no
  glottal stop.

### Portuguese, Brazil (pt-BR)

- **Spanish-derived loans are recognisable** through Portuguese cognates
  (`spanish-loan-layer-ceb`), with more false friends than for Spanish speakers.
- **Grammar transfer is nil.**
- **Pronunciation:** Brazilian Portuguese reduces unstressed vowels and palatalises t and d
  before i; both must be avoided (`vowels-ceb`). No glottal stop.

### French (fr)

- **Phrase-final stress** makes lexical stress and stress pairs hard (`stress-ceb`).
- **No glottal stop** (`glottal-stop-ceb`).
- **Grammar transfer is nil;** some Spanish loans are recognisable through French cognates.
- **Respect:** *vous* has no Cebuano pronoun equivalent; titles do the work
  (`respect-without-po`).

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These are proved by listening and multiple choice, never by
   typed or spoken production:
   - `instrumental-ipang-ceb` (B2, grammar)
   - `bisaya-social-varieties` (B2, register)
   - `deep-affixation-recognition-ceb` (C1, grammar)
   - `youth-slang-recognition-ceb` (C1, vocabulary)
   - `deep-binisaya-lexicon` (C1, vocabulary)
   - `strong-language-awareness` (C1, register)
   - `regional-cebuano-recognition` (C2, grammar)
   - `archaic-literary-forms-ceb` (C2, grammar)
   - `regional-accents` (C2, pronunciation)

   Four of them are grammar, and the mastery rule wants one productive use
   for grammar:
   - `instrumental-ipang-ceb`;
   - `deep-affixation-recognition-ceb`;
   - `regional-cebuano-recognition`;
   - `archaic-literary-forms-ceb`.

   They need the same recognition-only exemption that `ln.md` §12 and `tl.md` ask the FE-21
   owner for. `cando.c2.grammar` no longer depends on that exemption: the productive
   `voice-and-focus-for-style-ceb` also serves it.
2. **Bislish grading.**
   - **Accept:** any answer where the Cebuano frame is right and the English words are ones
     natives use, and any pure-Cebuano answer.
   - **Flag, don't fail:** heavy English where the item asks for formal register (B1 and up),
     and Tagalog function words (*po*, *ng*, *naman*, *kasi*) at any level, with an
     explanation.
   - **Never require:** an English insertion.
3. **Voice grading.** Grammar items on voice need matchers at the morpheme level: the affix,
   the done/not-yet-done form, the marker on the topic, and the *sa* or *og* phrase. "Wrong
   voice but understandable" is a different error from a wrong verb form.
4. **Spelling tolerance.**
   - **Accent marks:** never required (the KWF guide does not use them in writing
     [V: KWF 2022 §1.2]).
   - **ug for og, kung for kon, asa for diin or hain:** accepted at A1–A2, flagged from B1.
   - **Chat spellings** (*jud*, *sad*, *kaau*, o/u and e/i swaps): accepted at every level,
     never shown as Okiri's own spelling.
5. **Attestation for slang and idiom.** As in `ln.md` §12 and `tl.md`, slang, idiom, sayings
   and joke items must use only expressions attested in Okiri's captions or a cited source,
   never invented ones.
6. **Strong language before C1.** Feed media from A2 (vines, comedy) carries strong
   interjections and insults. From A2 the rule is "recognise, do not use": such spans get a
   content note when tapped, are never drilled for production and never used as jokes; the full
   strength scale is taught at C1 (`strong-language-awareness`). Look-alikes with a sexual
   meaning (`tagalog-cebuano-false-friends`) follow the same rule *(judgement)*.

---

## Judgement calls to verify

1. **Every level placement tagged [I] or *(judgement)*,** starting with:
   - object voice at A2 and full voice selection at B1;
   - `non-actor-imperatives` and `potentive-maka-ma` at A2;
   - `discourse-particles-ceb` at B1.

   Check them against *Beginning Cebuano* (BC66), Bunye & Yap (B&Y71) and the caption
   frequency list; the two AI reviewers did so as far as their knowledge reaches
   (`docs/curriculum/reviews/ceb.md`), and what stays unsettled is logged there as open.
2. **The verb-form descriptions** in `actor-voice-mo-ni-nag`, `ongoing-habitual-ga` and
   `negation-dili-wala-ayaw`: in particular *ni-* against *mi-* in Metro Cebu, *nag-* against
   *ga-*. These are the core of A1 and [I]. Which form follows *wala* is settled by the
   resolver: *mo-*/*mag-* for actor voice, the dependent *-a*, *-i*, *i-* forms for the
   other voices, with *gi-* also attested after *wala* [V, secondary: Wikipedia Cebuano
   grammar].
3. **Attestation rule.** A form not tagged [V] may be used in content only once it is attested
   in a cited reference (W72, B&Y71, T09, KWF 2022) or in Okiri's captions. No human check is
   promised.
4. **The recognition-only list:** check against caption frequency which items natives
   genuinely do not produce, especially `instrumental-ipang-ceb` and `deep-binisaya-lexicon`.
5. **The Bislish and Tagalog policy:** which English words count as "what natives say" at
   each level, and whether flagging Tagalog function words is right for Davao learners. The
   recommendation is data-driven acceptance lists from the frequency data *(judgement)*.
6. **The KWF rules against real usage:** *og*/*ug*, *kon*/*kun*/*kung* and the three wheres
   are prescribed by the 2022 guide [V], but everyday writing mixes them [I]. Confirm the
   A1–A2 tolerance against how often captions and comments use each spelling.
7. **Frequency claims** behind `preposed-possessives-ceb`, `ka-exclamatives`,
   `non-actor-imperatives`, `potentive-maka-ma` and `three-number-systems-ceb`: confirm with
   the spoken frequency list.
8. **Heritage and Tagalog-speaker placement:** the level check must place by Cebuano
   production, since receptive scores are inflated by Tagalog.
9. **Naming:** "Cebuano (Bisaya)" in the picker, both words in marketing. Owner decision; the
   Mindanao objection to "Cebuano" is documented [V, secondary].
10. **Tagalog as a native language for `ceb`:** adding `tl` as a source language would serve
    Filipinos moving to Cebu and Davao. That is an owner decision outside this map.
11. **Vocabulary targets:** no per-level Cebuano vocabulary measurement exists that I know of;
    the planning numbers follow `tl.md`.
12. **Moved shared ids** (`weather-vocab` and `clothing-vocab` to A2).
13. **`tagalog-cebuano-false-friends` contents:** the two examples (*langgam*, *libog*) are
    [I]; each list item must be attested in W72 or Rubino with both meanings before use, and
    items with sexual meanings follow the content rule in "Proving content" item 6.
14. **Enclitic order** (`enclitic-order-ceb`, review log D7): *na*/*pa* before the short
    pronoun is the resolver's reading [I]; attest it in captions or B&Y71/T09 before drills are
    authored. Owner item.
15. ***wala* + dependent *-a* against *gi-*** (review log D4): both are taught or accepted;
    which is more frequent in speech is settled from captions. Owner item.
16. **Strong language below C1** (review log D5): a content rule ("Proving content" item 6)
    covers A2–B1; the owner decides whether R4 should also be a concept below C1.
17. **The productive share of `instrumental-ipang-ceb`** (review log D2): the concept stays
    recognition-only and on the FE-21 list; caption frequency of *ipang-* and instrument *i-*
    may move more of it to production (see call 4). Owner item.
18. **Primary frequency source** (review log D10, changed in the migration): the interim plan
    proposed filtered FineWeb-2 (ODC-By 1.0), which is not in the licence set allowed by
    `docs/languages/STANDARD.md` §2.4. The primary is now FLEURS `ceb_ph` (CC BY 4.0) with
    Okiri's caption counts as the re-ranker; FineWeb-2 is an internal cross-check. The owner
    decides whether ODC-By 1.0 joins the allowed set (and FineWeb-2 may rank), and a lawyer
    answers the Common Crawl third-party-copyright question
    (`docs/curriculum/frequency/ceb.md`). **Evidence pass, 9 December:** ODC-By-1.0 is now in the
    allowed set and the FineWeb-2 card and the ODC-By text were read, so FineWeb-2 is primary
    again and FLEURS is the companion cross-check; the Common Crawl question stays open.
19. **Leipzig and machine-translated web text:** retry the Leipzig Cebuano download page
    (anti-bot page on 9 December 2026) and confirm that the `ceb.*` subdomain sites are
    machine-translated before FineWeb-2 is used even as a cross-check. Owner item.
20. **`docs/curriculum/README.md`** (review log D9) still shows ceb at 200 concepts; the index
    owner updates it to 210 (54/48/41/28/22/17).
21. **Upstream licence of the FLEURS text** (post-migration check C3): FLEURS transcripts are
    FLoRes sentences, and the FLoRes README lists CC BY-SA 4.0 (FLORES-200 [V]; FLoRes-101
    assumed [I]). The plan treats a shipped FLEURS-derived rank file as share-alike until the
    owner decides whether counts are an adaptation (`docs/curriculum/frequency/ceb.md`,
    Licence obligations). Owner item; it does not change the allowed-licence gate.

---

## Sources

**Checked today (8 December 2026):**
- **KWF 2022.** *Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno) / Gabay sa
  Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)*. Manila: Komisyon sa Wikang Filipino, 2022.
  ISBN 978-621-450-278-3 (print), 978-621-450-279-0 (PDF). Read in full as text from
  https://kwfwikaatkultura.ph/wp-content/uploads/2024/03/Sebwano.pdf (85 pages). Sections
  used: §1.1 (alphabet, vowels), §1.2 and §9 (accent marks), §7.1 (o and u), §11 (Bisaya
  and Binisaya), §12 (asa, diin, hain), §13 (mga, nga), §14 (og, ug), §15 (kon, kun).
- **Wikipedia, "Cebuano language"** (https://en.wikipedia.org/wiki/Cebuano_language), read for
  speakers, dialects, the Sialo standard, vowels, stress, naming, Bislish and Davao mixing
  [V, secondary].
- **Wikipedia, "Cebuano Wikipedia"** (https://en.wikipedia.org/wiki/Cebuano_Wikipedia):
  6,116,371 articles on the page read 2026-12-09 (the live counter moves; the earlier figure was 6,116,383); most articles were made by automated programs, "most notably Sverker Johansson's Lsjbot", which began in December 2012, and about 99 % of the 1.4 million articles of end 2015 were bot-made [V Wikipedia Cebuano Wikipedia, en.wikipedia.org/wiki/Cebuano_Wikipedia, read 2026-12-09].
- **Superbalita Cebu** headlines (https://www.sunstar.com.ph/superbalita-cebu), for the
  *gipadakop* headline form.
- **Azure Speech language support** (no `ceb-PH` pronunciation assessment):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support.
- **FLEURS `ceb_ph`** transcripts (Hugging Face `google/fleurs`), counted today.

**Checked 9 December 2026 (session 8 revision):**
- **FineWeb-2 `ceb_Latn` test split** (`HuggingFaceFW/fineweb-2`, file
  `data/ceb_Latn/test/000_00000.parquet`, 2,891,938 bytes): 2,017 documents, 1,135,183 word
  tokens; *mao* ranks in the top 20 word forms [V computed]. Details and the licence check are
  in `docs/curriculum/frequency/ceb.md`.

**Checked 9 December 2026 (evidence pass):** Wikipedia "Cebuano language", "Cebuano grammar"
and "Cebuano Wikipedia" (URLs above) and the KWF guide were re-read; tags `[V Wikipedia ..., read 2026-12-09]`
point here. See `docs/curriculum/reviews/ceb.md`, Evidence pass.

**Checked 9 December 2026 (resolver):**
- **Wikipedia, "Cebuano grammar"** (https://en.wikipedia.org/wiki/Cebuano_grammar)
  [V, secondary]: demonstrative table (*kiri*, *diri*, *ngari*, *nganhi*), imperative forms
  (*-a*, *-i*, *i-*, bare stem or *pag-*), verb forms after *wala*, the reciprocal
  *nag-* … *-in-* … *-ay*, *imnon*/*imna*, and that *na* and *pa* do not co-occur.

**From knowledge, not checked in this session [I]:**
- Wolff, J. U. (1972). *A Dictionary of Cebuano Visayan.* Ithaca: Cornell University
  Southeast Asia Program; Manila: Linguistic Society of the Philippines.
- Wolff, J. U. (1966–1967). *Beginning Cebuano*, Parts 1 and 2. New Haven: Yale University
  Press.
- Bunye, M. V. R. & Yap, E. P. (1971). *Cebuano Grammar Notes*; *Cebuano for Beginners.*
  Honolulu: University of Hawai'i Press.
- Tanangkingsing, M. (2009). *A Functional Reference Grammar of Cebuano.* PhD dissertation,
  National Taiwan University.
- Rubino, C. *Tagalog-English, English-Tagalog Dictionary.* New York: Hippocrene.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`;
- `docs/curriculum/tl.md` (shared pipeline decisions), `es.md`, `ht.md`, `sw.md`, `ln.md`
  (format, recognition-only convention);
- `docs/language-opportunity-research.md` (Cebuano row, S6, S26, S28);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/vocabulary-frequency-plan.md` and `docs/lingala-frequency.md`;
- `docs/languages/ceb.md` (the launch brief that goes with this map).

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, migrated on 9 December 2026 from the
interim completeness check (old `docs/curriculum/notes/ceb.md` §1, checklist G1–G30, P1–P6,
V1–V4, R1–R4, S1–S3). One row per universal domain of STANDARD §3.3, naming the Cebuano
concepts that realise it; no domain is `n/a` and none starts above its latest level. All 103
shared ids are in the map, so there are no `shared:` rows. `specific` rows account for the
Cebuano-specific concepts that no domain names. Notes are [I] unless the map tags them.

```coverage
g-nominal-classification | personal-markers-si-ni-kang, ang-nominative-ceb | No grammatical gender or noun class [I]; the one noun split that grammar sees is personal names (si, ni, kang) against common nouns (ang, sa, og); siya serves he and she
g-determiners-definiteness | ang-nominative-ceb, sa-marker-ceb, og-indefinite-marker | No articles; definiteness rides on the phrase markers: ang and sa for definite, og for indefinite or non-specific
g-number | ang-nominative-ceb, numeral-ka-counting | Plural mga before the noun, optional when context shows it; numeral + ka + noun, no classifiers
g-personal-reference | nominative-pronouns-ceb, genitive-pronouns-ceb, inclusive-exclusive-we-ceb, enclitic-position-ceb | Three pronoun sets (topic, genitive, oblique at A2) with full and short forms; short forms are second-position clitics; inclusive vs exclusive we; zero topics recognised from A1
g-present-nonpast | actor-voice-mo-ni-nag, ongoing-habitual-ga | Voice affixes mark done (real) against not yet done (unreal), not tense; ga-/naga- for ongoing and habitual
g-core-irregular-verbs | predicate-initial-ceb, existential-naa-wala, spatial-nouns-motion-ceb | No irregular conjugation [I]; be is the predicate-first clause with no copula, have is naa/aduna/wala, go and come are the motion words adto, anhi, gikan
g-copula-existential | predicate-initial-ceb, existential-naa-wala, mao-identification-ceb | No copula; naa/aduna and wala for existence and location; mao for identification
g-possession | genitive-pronouns-ceb, preposed-possessives-ceb, sa-marker-ceb, existential-naa-wala | Possessor after the noun (sa, genitive pronoun) or preposed akong-type forms; have is naa/aduna
g-negation-basic | negation-dili-wala-ayaw | Three negators: dili, wala, ayaw; after wala the not-yet-done form
g-questions-basic | yes-no-questions-ceb, question-words-ceb | Intonation with or without ba; question words including the three wheres (KWF 2022 §12)
g-modification-basic | adjectives-ceb, linker-nga, ka-exclamatives | No agreement; the linker nga joins modifier and noun in either order
g-space-basic | sa-marker-ceb, spatial-nouns-motion-ceb, demonstratives-ceb, directions-vocab | No prepositions beyond sa; position words are nouns after sa; place demonstratives diri, dinhi, dinha, didto
g-modality-basic | pseudo-verbs-ganahan | Pseudo-verbs ganahan, gusto, kinahanglan, pwede/mahimo, kabalo with a verb or an og-object
g-future-near | actor-voice-mo-ni-nag, future-plans-ceb | No separate near future: the mo- (not yet done) form with time words
g-past-core | actor-voice-mo-ni-nag, object-voice-on-gi, past-time-reference-ceb | Done forms ni-/mi-, nag-, gi-, with past time words
g-past-aspect | ongoing-habitual-ga, past-time-reference-ceb, narrative-forms-ceb | Past habit with ga- and kaniadto; background vs event through ni-/nag-/naka-/gi- choice in narrative
g-future-simple | future-plans-ceb | No future distinct from the not-yet-done form; plans with mo- and ugma, unya; intentions with plano, buot
g-object-reference | og-indefinite-marker, object-voice-on-gi, voice-choice-basic, oblique-pronouns-kanako | No object pronoun series: a definite object becomes the topic (object voice), an indefinite one takes og; oblique pronouns for sa-type uses
g-reflexive-middle | reflexive-kaugalingon-ceb, accidental-na | Reflexive with kaugalingon; middle and non-volitional events with na-/ka- accidental forms
g-imperative | imperatives-ceb, non-actor-imperatives | Bare root or pag- for actor voice; -a, -i, i- for the non-actor voices; ayaw for prohibitions
g-comparison | comparatives-mas-ceb | mas with kaysa/sa; labing and pinaka- for superlatives
g-adverbs | intensifiers-ceb, manner-adverbs-ceb | Degree with kaayo, grabe, sobra; manner with adjective + nga before the verb and reduplication
g-time-relations | duration-and-until-ceb, na-pa-nuances-ceb, ongoing-habitual-ga, past-time-reference-ceb | sulod sa, hangtod, sukad; na and pa for already, not yet, still; ga- for in progress
g-deixis | demonstratives-ceb | Kini, kana, kadto with kiri recognised; place and presentative forms
g-quantity | quantifiers-ceb, numeral-ka-counting, ordinal-distributive-ceb | tanan, daghan, pipila, matag/kada; ka counting; tag- distributives
g-relative-basic | relative-clauses-nga, linker-nga | nga relatives; the verb's voice must match the noun relativised
g-necessity-obligation | pseudo-verbs-ganahan | kinahanglan for need and must, within the pseudo-verb set
g-word-order-clauses | predicate-initial-ceb, enclitic-position-ceb, enclitic-order-ceb, ang-clefts-ceb | Predicate-initial in main and subordinate clauses; second-position clitics; fronting with ang clefts
g-case-system | ang-nominative-ceb, sa-marker-ceb, og-indefinite-marker, personal-markers-si-ni-kang | No case morphology on nouns; the relational system is carried by phrase markers (ang/si, sa/ni/kang, og), taught from A1
g-conditional-hypothesis | kon-if-when, conditionals-kon, unta-optative | kon with mo- forms for real conditions; unreal present through unta and the not-yet-done form
g-mood-intro | unta-optative, tense-mood-nuance-ceb | No subjunctive; irrealis is the not-yet-done form plus unta (wish) and kuno (hearsay, see reported-speech-kuno)
g-anteriority-past | narrative-forms-ceb, time-clauses-pag-inig, na-pa-nuances-ceb | No pluperfect; anteriority by na (already), human and pagkahuman (after) and pag- clauses
g-pronoun-system-extended | oblique-pronouns-kanako, demonstratives-ceb, question-words-ceb, indefinites-bisan | Oblique pronouns, demonstrative pronouns, question words used as pronouns; bisan indefinites
g-relative-extended | relative-clauses-nga, voice-selection-ceb | Only the topic can be relativised, so voice selection does the work of prepositional relatives
g-nonfinite-basic | pseudo-verbs-ganahan, pag-nominalisation-ceb, time-clauses-pag-inig | Verb + verb after pseudo-verbs; pag- nominalisations; pag-/inig- time clauses
g-reported-speech-basic | reported-speech-kuno | kuno (hearsay) and ingon siya nga
g-negation-extended | negative-indefinites-ceb, na-pa-nuances-ceb | walay (bisan) kinsa/unsa, dili/wala gyud; dili na, wala pa
g-passive | agentless-object-voice-ceb, object-voice-on-gi | No passive: object voice with the actor dropped does its work in news and notices
g-counterfactual-past | counterfactuals-ceb | kon … pa unta with done forms
g-mood-full | tense-mood-nuance-ceb, counterfactuals-ceb, unta-optative | No subjunctive system; the B2 step is the full real/unreal choice, regrets and counterfactuals
g-reported-speech-full | reported-speech-kuno, conditionals-kon | No tense shift; reported questions with kon (whether) and question words
g-future-anteriority | time-clauses-pag-inig, tense-mood-nuance-ceb | No future perfect; inig- (when it will happen) and na with not-yet-done forms
g-causative | causative-pa-ceb, stacked-affixes-ceb | magpa-, pa- … -on, ipa-; stacked affixes such as makapa-, gipa-
g-information-structure | ang-clefts-ceb, nominalised-predicates-ceb, mao-identification-ceb, voice-and-focus-for-style-ceb | Fronting with ang clefts, nominalised predicates, mao for focus; voice for topic choice
g-nonfinite-advanced | pag-nominalisation-ceb, time-clauses-pag-inig, formal-syntax-control-ceb | No participles [I]; non-finite clauses are pag-/inig- forms and nominalisations, controlled in long sentences at C1
g-indefinites | indefinites-bisan, negative-indefinites-ceb | bisan + question word; walay bisan + question word
g-literary-forms | archaic-literary-forms-ceb, deep-affixation-recognition-ceb | No literary tense system; older and literary forms and affixes are recognition only, met at C1–C2 (deep affixation C1, archaic forms C2)
g-sequence-of-tenses | narrative-forms-ceb, tense-mood-nuance-ceb | No sequence-of-tenses rule: each clause takes the real or unreal form of its own event, which these concepts teach
g-formal-syntax | formal-syntax-control-ceb, formal-connectors-ceb | Long formal sentences, formal connectors (busa, apan, sanglit)
g-aspectual-periphrases | ongoing-habitual-ga, na-pa-nuances-ceb, tense-mood-nuance-ceb | Phase and aspect by affix and particle (ga-, na, pa, hapit), not by auxiliaries
g-nominal-style | nominalised-predicates-ceb, pag-nominalisation-ceb, formal-syntax-control-ceb | Nominalised and condensed style in news and essays
p-segmental-inventory | vowels-ceb, glottal-stop-ceb, ng-velar-nasal-ceb, tapped-r-plain-stops-ceb | Three historical vowels, the glottal stop, initial ng, tap and unaspirated stops
p-sound-spelling | alphabet-and-spelling-aloud, o-u-spelling-rule, ug-og-kon-kun-spelling, stress-ceb | Near-phonemic KWF 2022 spelling; stress and glottal stop unwritten
p-alphabet-script | alphabet-and-spelling-aloud | Latin script, 20 native letters plus 8 for loans (KWF 2022 §1.1)
p-prosody-word | stress-ceb | Lexical stress and final glottal stop; no tone
p-intonation | question-intonation, intonation-and-particles-ceb, expressive-intonation, prosody-for-precision | Rising yes/no melody without ba; attitude on final particles
p-connected-speech | colloquial-contractions-ceb, affix-sound-changes-ceb, nasal-assimilation-ceb, connected-speech-reductions | Contractions, syncope under suffixes, nasal assimilation, fast-speech merging
p-varieties | regional-accents, regional-cebuano-recognition, bisaya-social-varieties | Bohol, Leyte, Mindanao, Negros; Davao Bisaya; recognition only
r-address-system | greetings-politeness, respect-without-po, kinship-address-terms-ceb | No T/V pronouns and no po; respect through titles and kin terms
r-spoken-vs-written | formal-register, colloquial-contractions-ceb, informal-messages | Spoken contractions and chat spellings vs KWF written forms; formal register at B1
r-register-levels | formal-register, bislish-register-choice, professional-writing-register | The Bislish-to-fuller-Cebuano scale is the register scale
r-informal-and-youth | youth-slang-recognition-ceb, strong-language-awareness, bisaya-social-varieties | Gay lingo and online slang recognition only
v-variety-and-borrowing | spanish-loan-layer-ceb, bislish-verbs, deep-binisaya-lexicon, tagalog-cebuano-false-friends | Spanish layer, English in Bislish, Tagalog look-alikes, deep Binisaya
v-confusable-verbs | mo-mag-contrast, false-friends | Roots that change meaning between mo- and mag-; shifted loans
v-institutional-lexicon | everyday-admin-vocab, professional-writing-register, institutional-and-diplomatic-register | Administrative Cebuano is largely English inside Bislish; Cebuano frames taught
specific | locative-voice-an, conveyance-voice-i, benefactive-voice-ceb, instrumental-ipang-ceb | The voice (focus) system beyond actor and object voice: location, conveyance, benefactive and instrument topics
specific | potentive-maka-ma, distributive-mang, reciprocal-mag-ceb | Verb affix families with no universal domain: potentive and ability forms, distributive mang-, reciprocal -ay/-anay
specific | basic-particles-ceb, discourse-particles-ceb, tag-questions-ceb, epistemic-basin-tingali-ceb | Second-position and sentence-final particles, tags and the modal adverbs of likelihood
specific | reduplication-ceb, creative-affixation-ceb | Word formation by reduplication and productive affix play
specific | para-aron-purpose, ellipsis-and-reference-ceb | Purpose clauses with para/aron; zero topics and cross-sentence reference
specific | three-number-systems-ceb | Native, Spanish-derived and English numbers by domain
specific | bislish-everyday-register, indirect-refusals-ceb | Bislish as an everyday register; indirect refusals
specific | religion-and-fiesta-vocab-ceb, cultural-values-vocab-ceb | Culture-bound vocabulary: church and fiesta life, values words
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Cebuano bundle loaded by language code (`ceb`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (54 concepts)

```concepts
predicate-initial-ceb | Predicate-first sentences | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | The predicate (a noun, adjective or verb) comes first and the ang-phrase it is about follows; there is no verb to be
ang-nominative-ceb | Ang and mga | grammar | A1 | predicate-initial-ceb | cando.a1.grammar, cando.a1.reading | Ang marks the noun the sentence is about, usually definite; mga before a noun marks plural; in speech ang often shrinks to 'y after a vowel
sa-marker-ceb | Sa (of, by, at, to) | grammar | A1 | ang-nominative-ceb | cando.a1.grammar, cando.a1.mediation | Sa marks a definite possessor, a definite non-topic actor, and place, direction and recipient: one marker where Tagalog splits ng and sa
og-indefinite-marker | Og for indefinite objects | grammar | A1 | sa-marker-ceb, actor-voice-mo-ni-nag | cando.a1.grammar | Og (often written ug, and shortened to 'g in speech) marks an indefinite or non-specific object after an actor-voice verb or a word like ganahan
personal-markers-si-ni-kang | Si, ni, kang | grammar | A1 | ang-nominative-ceb, sa-marker-ceb | cando.a1.grammar | The markers used with personal names: si (topic), ni (possessor or actor), kang (sa-type), and plural forms with sila si
nominative-pronouns-ceb | Topic pronouns | grammar | A1 | predicate-initial-ceb | cando.a1.grammar, cando.a1.speaking | Ako (ko), ikaw (ka), siya, kami (mi), kita (ta), kamo (mo), sila: full forms start a sentence and short forms follow the first word; siya for he and she alike
inclusive-exclusive-we-ceb | Kita vs kami | grammar | A1 | nominative-pronouns-ceb | cando.a1.grammar, cando.a1.interaction | Two words for we: kita (ta) includes the listener and kami (mi) excludes them, with the matching nato and namo; ta also makes let's
genitive-pronouns-ceb | Nako, nimo, niya | grammar | A1 | nominative-pronouns-ceb, sa-marker-ceb | cando.a1.grammar, cando.a1.speaking | Nako (ko), nimo (mo), niya, namo, nato, ninyo, nila: possessors after the noun and non-topic actors after the verb
linker-nga | The linker nga and -ng | grammar | A1 | predicate-initial-ceb | cando.a1.grammar, cando.a1.writing | Nga joins a modifier and a noun in either order and introduces relative clauses; after a vowel it often shortens to -ng
preposed-possessives-ceb | Akong, imong, iyang | grammar | A1 | genitive-pronouns-ceb, linker-nga | cando.a1.grammar, cando.a1.speaking | Akong, imong, iyang, among, atong, inyong, ilang before the noun: the everyday way to say my, your, his or her
adjectives-ceb | Adjectives | grammar | A1 | linker-nga | cando.a1.grammar, cando.a1.speaking | Bare-root and ma- adjectives used as predicates or with nga before or after the noun, with mga for plural
ka-exclamatives | Ka- + root (how …!) | grammar | A1 | adjectives-ceb | cando.a1.grammar, cando.a1.listening | Ka- plus an adjective root for how nice, how hot, how tasty: the most frequent evaluative frame in vlogs and comments
demonstratives-ceb | Demonstratives and place words | grammar | A1 | ang-nominative-ceb | cando.a1.grammar, cando.a1.mediation | Kini, kana, kadto taught as three degrees of distance, with kiri (very near) recognised; the place words diri and dinhi (here), dinha, didto; the presentatives ania, anaa, atua; and the spoken short forms ni, na, to
existential-naa-wala | Naa, aduna, wala | grammar | A1 | og-indefinite-marker | cando.a1.grammar, cando.a1.interaction | Naa or aduna (with -y before a noun) for there is and have, wala(y) for there is not; naa also says where something is
negation-dili-wala-ayaw | Dili, wala, ayaw | grammar | A1 | predicate-initial-ceb, actor-voice-mo-ni-nag | cando.a1.grammar | Dili negates a predicate or a future action, wala negates existence and past actions, ayaw negates a command; after wala an actor verb takes its not-yet-done form (mo-, mag-), and the non-actor dependent forms (-a, -i, i-) follow at A2
enclitic-position-ceb | Short pronouns move up | grammar | A1 | nominative-pronouns-ceb, genitive-pronouns-ceb, negation-dili-wala-ayaw | cando.a1.grammar | Short pronouns sit right after the first word of the clause, so they come before the verb after dili, wala, a question word and similar words
actor-voice-mo-ni-nag | Actor verbs: mo-, ni-, nag- | grammar | A1 | predicate-initial-ceb, nominative-pronouns-ceb | cando.a1.grammar, cando.a1.speaking | Actor-voice verbs mark done against not yet done: mo- for future and intended actions, ni- or mi- for a completed action, nag- for one done or under way
pseudo-verbs-ganahan | Ganahan, gusto, kinahanglan, pwede | grammar | A1 | genitive-pronouns-ceb, actor-voice-mo-ni-nag | cando.a1.grammar, cando.a1.interaction | Like, want, need, can and know how: ganahan, gusto, kinahanglan, pwede or mahimo, and kabalo, with a verb or an og-object; ganahan and kabalo take a topic pronoun, gusto a genitive one
yes-no-questions-ceb | Yes/no questions and ba | grammar | A1 | enclitic-position-ceb | cando.a1.grammar, cando.a1.interaction | Yes/no questions by rising intonation, with or without ba; answers oo, dili and wala depending on what is negated
question-words-ceb | Question words and the three wheres | grammar | A1 | predicate-initial-ceb | cando.a1.grammar, cando.a1.interaction | Unsa, kinsa, kanus-a, ngano, pila, tagpila, unsaon (how, not yet done) and giunsa (how, done), kumusta, and three words for where: asa (going to), diin (done or came from), hain (where something is now); man after the question word in spoken questions, as a chunk
basic-particles-ceb | Na, pa, lang, pud | grammar | A1 | enclitic-position-ceb | cando.a1.grammar, cando.a1.listening | The first particles: na (already, now), pa (still, yet, more), lang or ra (only, just) and pud, sad or usab (also)
imperatives-ceb | Commands, let's and palihug | grammar | A1 | actor-voice-mo-ni-nag, inclusive-exclusive-we-ceb | cando.a1.grammar, cando.a1.interaction | Commands with the bare root and ka or mo, pag- commands from mag- verbs, let's with ta, dali for come on, and palihug for please
numeral-ka-counting | Counting with ka | grammar | A1 | numbers-time | cando.a1.grammar, cando.a1.mediation | A native number joins a counted noun with ka (two people, three days); prices and clock times often use other number systems
spatial-nouns-motion-ceb | Position and motion words | grammar | A1 | sa-marker-ceb, demonstratives-ceb | cando.a1.grammar, cando.a1.speaking | Position words used as nouns after sa (on top of, under, inside, outside, in front of, behind, beside) and the motion words adto, anhi, gikan, ngadto and padulong
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life, including the English words natives use for them
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Native Cebuano numbers, how to say a price and a date, and telling the time
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Family members and kin terms, with the words for older and younger sibling and the in-law terms
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Meals (pamahaw, paniudto, panihapon, meryenda), rice and puso, lechon, and street food
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and everyday objects at home, many of them Spanish or English loans
colors-vocab | Colours | vocabulary | A1 | linker-nga | cando.a1.vocabulary | Colour words, most of them Spanish loans used with nga
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, and saying what hurts with sakit
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | The sari-sari store, market, church, mall, terminal, plaza and other public places, and the signs that name them
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, sa-marker-ceb | cando.a1.vocabulary | Left (wala, which also means none), right (tuo), straight on, near, far, and the sa phrases of position
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common jobs, many of them English or Spanish loans
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | Days and months (Spanish-derived names, often said in English), the wet and dry seasons, fiestas and Sinulog
common-adjectives | Common adjectives | vocabulary | A1 | adjectives-ceb | cando.a1.vocabulary | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | actor-voice-mo-ni-nag | cando.a1.vocabulary | The most frequent verb roots, learnt with the affixes they take
three-number-systems-ceb | Which numbers natives use where | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Native numbers for counting with ka, Spanish-derived numbers for clock time and many prices, English numbers for big amounts, phone numbers and years
vowels-ceb | Three vowel sounds, five letters | pronunciation | A1 | - | cando.a1.phonology | Native words had three vowel sounds; i and e, and u and o, still behave as one sound each, so pronunciation varies and spelling follows rules; vowels are never reduced to a schwa
glottal-stop-ceb | The glottal stop | pronunciation | A1 | vowels-ceb | cando.a1.phonology | The glottal stop is a consonant: at the end of many words, before a written initial vowel and between vowels; spelling shows it only as a hyphen inside some words
ng-velar-nasal-ceb | Ng at the start of a word | pronunciation | A1 | vowels-ceb | cando.a1.phonology | The ng sound anywhere in a word, including at the start, which English, Spanish and French speakers lack
stress-ceb | Stress tells words apart | pronunciation | A1 | vowels-ceb | cando.a1.phonology, cando.a1.reading | Stress and a final glottal stop distinguish words; four accent marks show them in dictionaries and teaching, but everyday writing leaves them out
tapped-r-plain-stops-ceb | Tapped r and unaspirated stops | pronunciation | A1 | vowels-ceb | cando.a1.phonology | A tapped r, and p, t, k without the puff of air English adds
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | vowels-ceb | cando.a1.phonology, cando.a1.writing, cando.a1.reading | The 20-letter native alphabet with ng as one letter, eight more letters for loans and names, mga said manga, and spelling a name aloud with English-style letter names
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions-ceb | cando.a1.phonology, cando.a1.listening | The rising melody that turns a statement into a yes/no question when ba is left out
introducing-yourself | Introducing yourself | phrasing | A1 | predicate-initial-ceb, greetings-politeness, nominative-pronouns-ceb, personal-markers-si-ni-kang | cando.a1.speaking, cando.a1.interaction | Name, age, where you are from and live, your job, and why you are learning (a partner, family, work, or a move to the Visayas or Mindanao)
likes-and-dislikes | Likes and dislikes | phrasing | A1 | pseudo-verbs-ganahan | cando.a1.speaking, cando.a1.online | Saying what you like and dislike with ganahan, dili ganahan and gusto, and agreeing with pud
everyday-transactions | Everyday transactions | phrasing | A1 | three-number-systems-ceb, question-words-ceb, imperatives-ceb | cando.a1.interaction, cando.a1.listening | Buying at a store or market, asking tagpila, ordering food, riding a jeepney, tricycle or habal-habal and asking to stop
simple-online-posts | Simple online posts | phrasing | A1 | likes-and-dislikes, ka-exclamatives | cando.a1.online, cando.a1.writing | A short post or comment about what you did or liked, a reaction to a post, and a simple online form
relaying-simple-information | Relaying simple information | phrasing | A1 | three-number-systems-ceb, sa-marker-ceb | cando.a1.mediation, cando.a1.reading | Passing on a name, time, price or place from a sign, a notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Maayong buntag, udto, hapon and gabii, kumusta, salamat, walay sapayan, pasayloa ko, amping, and mano to elders
respect-without-po | Respect without po | register | A1 | greetings-politeness, nominative-pronouns-ceb | cando.a1.interaction, cando.a1.speaking | Cebuano has no po: respect comes from titles (Ma'am, Sir, Nong, Nang), a softer tone, palihug and indirect requests; learners who know Tagalog must not carry po over
kinship-address-terms-ceb | Nong, Nang, Day, Dong | register | A1 | family-vocab, respect-without-po | cando.a1.interaction, cando.a1.vocabulary | Kin terms used as titles for family and strangers: Nong and Nang for older people, Day and Dong for younger ones, Te and Kuya, Tiya, Tiyo, Lola and Lolo
bislish-everyday-register | Bislish is normal | register | A1 | predicate-initial-ceb | cando.a1.listening, cando.a1.vocabulary | Everyday speech mixes English words (and, especially in Mindanao, some Tagalog words) into Cebuano sentences; the learner may use the English nouns natives use, and pure Cebuano is never wrong
```

### A2 (48 concepts)

```concepts
object-voice-on-gi | Object voice: -on and gi- | grammar | A2 | actor-voice-mo-ni-nag, genitive-pronouns-ceb | cando.a2.grammar, cando.a2.speaking | The object as topic: -on for an action not yet done, gi- for one done, gina- for one under way, with the actor in the genitive
locative-voice-an | Location voice: -an and gi- … -an | grammar | A2 | object-voice-on-gi, sa-marker-ceb | cando.a2.grammar | -an verbs where the topic is the place, the person affected or the surface; gi- … -an once it is done
conveyance-voice-i | Conveyance voice: i- and gi- | grammar | A2 | object-voice-on-gi | cando.a2.grammar | I- verbs where the topic is the thing given, moved, put or cooked; gi- once it is done
voice-choice-basic | Choosing actor or object voice | grammar | A2 | object-voice-on-gi, og-indefinite-marker | cando.a2.grammar, cando.a2.speaking | The A2 rule of thumb: a definite object becomes the topic with an object-voice verb; an indefinite one stays as an og-object after an actor-voice verb
non-actor-imperatives | Commands with -a and -i | grammar | A2 | object-voice-on-gi, locative-voice-an, imperatives-ceb | cando.a2.grammar, cando.a2.interaction | The command forms of the non-actor voices: -a for -on verbs, -i for -an verbs, and i- kept for conveyance verbs; the same dependent forms follow wala in past negation
potentive-maka-ma | Maka- and ma- (saw, managed, can) | grammar | A2 | object-voice-on-gi | cando.a2.grammar, cando.a2.listening | Naka- and maka- for the actor, na- and ma- for the object: seeing, hearing, understanding and managing to do, much more frequent in speech than the plain forms of these roots
oblique-pronouns-kanako | Kanako, kanimo | grammar | A2 | genitive-pronouns-ceb, sa-marker-ceb | cando.a2.grammar | Kanako, kanimo, kaniya, kanamo, kanato, kaninyo, kanila: pronouns after para, in sa-type uses and for emphasis
past-time-reference-ceb | Talking about the past | grammar | A2 | actor-voice-mo-ni-nag | cando.a2.grammar, cando.a2.speaking | Completed forms with gahapon, ganiha, niadtong and last week, and ga- forms with kaniadto for past habits
future-plans-ceb | Talking about plans | grammar | A2 | actor-voice-mo-ni-nag | cando.a2.grammar, cando.a2.speaking | Mo- forms with ugma, unya and sunod semana for plans, and plano and buot for intentions
ongoing-habitual-ga | Ga- and naga- (now and usually) | grammar | A2 | actor-voice-mo-ni-nag | cando.a2.grammar | Ga-, naga- and gina- for what is happening now and what happens regularly, with permi and kanunay
ang-clefts-ceb | Who did it (ang clefts) | grammar | A2 | ang-nominative-ceb, actor-voice-mo-ni-nag | cando.a2.grammar, cando.a2.interaction | Putting a noun or pronoun first and the verb after ang (often 'y) to answer who or which
relative-clauses-nga | Relative clauses with nga | grammar | A2 | linker-nga, actor-voice-mo-ni-nag | cando.a2.grammar, cando.a2.writing | Nga as relative marker (the person who …), and why the verb's voice must match the noun being described
comparatives-mas-ceb | Mas, labing, pinaka- | grammar | A2 | adjectives-ceb | cando.a2.grammar | Comparison with mas and kaysa or sa, the superlatives labing and pinaka-, and parehas and ingon ka for equal
intensifiers-ceb | Kaayo, grabe, sobra | grammar | A2 | ka-exclamatives | cando.a2.grammar, cando.a2.speaking | Degree with kaayo after the adjective, grabe or sobra before it, the English super and very, and reduplication
enclitic-order-ceb | Order of stacked short words | grammar | A2 | basic-particles-ceb, enclitic-position-ceb | cando.a2.grammar | The order when several short words stack after the first word: na or pa first, then the short pronoun, then man, ba, lang, gyud and similar particles, whose order varies
na-pa-nuances-ceb | Na vs pa (anymore, not yet) | grammar | A2 | basic-particles-ceb, negation-dili-wala-ayaw | cando.a2.grammar | Dili na (not anymore), wala pa (not yet), wala na, naa pa, and pa for more
kon-if-when | Kon (if, when) | grammar | A2 | actor-voice-mo-ni-nag | cando.a2.grammar | Kon with a mo- form for if and whenever; the Tagalog kung is heard among young speakers but is not standard
para-aron-purpose | Para and aron | grammar | A2 | sa-marker-ceb | cando.a2.grammar | Purpose and beneficiary: para sa or para kang with a noun, para or aron with a clause for so that
tag-questions-ceb | Di ba, no, sa | grammar | A2 | yes-no-questions-ceb | cando.a2.grammar, cando.a2.interaction | Sentence-final tags and softeners: di ba (right?), no, ha, and sa (first, for now)
bislish-verbs | English words in Cebuano grammar | grammar | A2 | actor-voice-mo-ni-nag, object-voice-on-gi, bislish-everyday-register | cando.a2.grammar, cando.a2.online | How natives turn English roots into Cebuano verbs with affixes and attach English adjectives with nga
ordinal-distributive-ceb | Ordinals and distributives | grammar | A2 | numeral-ka-counting | cando.a2.grammar | Ika- ordinals and una, tag- for each (tagpila, tag-usa), and tinagsa for one by one
reflexive-kaugalingon-ceb | Kaugalingon (self, own) | grammar | A2 | preposed-possessives-ceb | cando.a2.grammar | Kaugalingon with a genitive or preposed possessive for reflexive and emphatic self and for one's own; reciprocal meaning is a verb form (reciprocal-mag-ceb)
quantifiers-ceb | Quantifiers | grammar | A2 | numeral-ka-counting, linker-nga | cando.a2.grammar, cando.a2.vocabulary | Tanan, daghan, pipila, gamay, matag, kada and uban, and how they join the noun with nga or -ng
epistemic-basin-tingali-ceb | Basin, tingali, siguro | grammar | A2 | basic-particles-ceb, pseudo-verbs-ganahan | cando.a2.grammar, cando.a2.speaking | Possibility and likelihood with basin, tingali, siguro, morag and sigurado; the core of hedging before the B2 phrasing work
mao-identification-ceb | Mao (that's it, the one) | grammar | A2 | ang-nominative-ceb, demonstratives-ceb | cando.a2.grammar, cando.a2.interaction | Mao for identification and agreement (mao ni, mao na, mao to, dili mao, mao ba) and mao nga as a connector
duration-and-until-ceb | Duration and until | grammar | A2 | numbers-time, sa-marker-ceb, past-time-reference-ceb | cando.a2.grammar, cando.a2.speaking | How long and until when: sulod sa with a time span (for, within), hangtod (until), sukad (since), gikan … hangtod (from … to), and dugay and kadiyot (a long time, a moment)
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time, three-number-systems-ceb | cando.a2.vocabulary | Prices, change, discounts, sizes, the peso, haggling at the market and paying by e-wallet
travel-transport-vocab | Travel and transport | vocabulary | A2 | places-town-vocab | cando.a2.vocabulary | Jeepney, multicab, habal-habal, tricycle, bus, V-hire, ferries between islands, traffic, the fare and getting off
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, the doctor, the pharmacy and the health centre, and saying what hurts
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | The verbs and time words of a typical day
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Basketball, videoke, malling, the beach, fiestas, games and series, with the English words natives use
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Emotions and moods, including kapoy, lipay, guol, kalagot, kulba, ulaw and mingaw (missing someone)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | weather-vocab | cando.a2.vocabulary | Animals (langgam is a bird), the sea and islands, mountains and typhoons
weather-vocab | Weather | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary | Heat, rain, typhoons, floods and typhoon signals
clothing-vocab | Clothing | vocabulary | A2 | - | cando.a2.vocabulary | Clothes and accessories, mostly English and Spanish loans
spanish-loan-layer-ceb | The Spanish loan layer | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary, cando.a2.reading | Spanish-derived everyday words (household, food, time, religion), their respelling, and their shifted meanings
religion-and-fiesta-vocab-ceb | Church, fiesta and godparents | vocabulary | A2 | family-vocab, days-months-seasons | cando.a2.vocabulary, cando.a2.reading | Mass, prayers and novenas, the Santo Niño and patron saints, the barrio fiesta and Sinulog, baptisms and weddings, and the godparent ties (ninong, ninang, kumpare, kumare)
colloquial-contractions-ceb | Spoken short forms | pronunciation | A2 | demonstratives-ceb, negation-dili-wala-ayaw | cando.a2.phonology, cando.a2.listening | The shortened forms of speech and chat: wa, di, naa, unsay, kinsay, and a pronoun joined to og (kog, mog)
affix-sound-changes-ceb | Sound changes with suffixes | pronunciation | A2 | object-voice-on-gi | cando.a2.phonology | What happens when a suffix is added: an unstressed vowel drops, stress moves, and a glottal stop or h appears
o-u-spelling-rule | Writing o and u | pronunciation | A2 | vowels-ceb | cando.a2.phonology, cando.a2.writing | In native words u is written in the first and middle syllables and o in the last; loans keep their vowels; chat spelling varies
everyday-connectors | Everyday connectors | phrasing | A2 | predicate-initial-ceb | cando.a2.writing, cando.a2.speaking | Ug, pero, kay, unya, mao nga and dayon for linking simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | future-plans-ceb, imperatives-ceb | cando.a2.interaction, cando.a2.online | Inviting, accepting, declining kindly, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | everyday-transactions, shopping-money-vocab | cando.a2.online, cando.a2.reading | Ordering food or goods online, delivery and courier messages, and simple seller chats in Bislish
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, everyday-connectors | cando.a2.mediation, cando.a2.listening | Telling someone the main point of a short message, notice or announcement
group-task-language | Group task language | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting and agreeing in a simple shared task
polite-requests | Polite requests | register | A2 | imperatives-ceb, respect-without-po | cando.a2.interaction, cando.a2.writing | Softening requests with palihug, pwede ba, unta and sa, and the respectful tone used with elders and staff
informal-messages | Informal messages and chat | register | A2 | greetings-politeness, colloquial-contractions-ceb, basic-particles-ceb | cando.a2.writing, cando.a2.online | How chats open and close, Bislish texting, and the spellings natives use online (jud, kaau, sad)
```

### B1 (41 concepts)

```concepts
voice-selection-ceb | Choosing the verb's voice | grammar | B1 | voice-choice-basic, conveyance-voice-i, locative-voice-an | cando.b1.grammar, cando.b1.speaking | Choosing among actor, object, location and conveyance voice in connected speech by what is definite and what the talk is about
accidental-na | Accidental na- | grammar | B1 | potentive-maka-ma | cando.b1.grammar, cando.b1.speaking | Na- and ka- forms for things that happen by accident or without intention: dropped, broken, fell asleep
causative-pa-ceb | Causatives (pa-, magpa-) | grammar | B1 | actor-voice-mo-ni-nag, object-voice-on-gi | cando.b1.grammar | Having or letting someone do something: magpa- (get it done), pa- … -on and ipa-
distributive-mang | Mang- (several people, one after another) | grammar | B1 | actor-voice-mo-ni-nag | cando.b1.grammar, cando.b1.interaction | Mang- and nang- for actions done by several people or repeatedly, including the everyday let's eat
reciprocal-mag-ceb | Reciprocals (mag-, nag-) | grammar | B1 | actor-voice-mo-ni-nag | cando.b1.grammar | Mag- and nag- with the suffix -ay or -anay (and the older -in- … -ay pattern, now partly lexicalised as in tinabangay) for doing something to each other, and magka- for mutual relations; plain mag- is not reciprocal
pag-nominalisation-ceb | Pag- nouns | grammar | B1 | actor-voice-mo-ni-nag | cando.b1.grammar, cando.b1.writing | Pag- nominalisations used as topics and objects (the cooking, the leaving)
time-clauses-pag-inig | Pag- and inig- (when) | grammar | B1 | kon-if-when, pag-nominalisation-ceb | cando.b1.grammar, cando.b1.speaking | Pag- for when something happened, inig- for when it will happen, with human (after), samtang (while) and sukad (since)
conditionals-kon | Conditions with kon | grammar | B1 | kon-if-when | cando.b1.grammar, cando.b1.speaking | Kon for open conditions, kon dili (otherwise), and kon for whether in indirect questions
unta-optative | Unta (hopefully, should have) | grammar | B1 | basic-particles-ceb | cando.b1.grammar, cando.b1.speaking | Unta for wishes and hopes, and with a completed form for regrets
reported-speech-kuno | Kuno and reported speech | grammar | B1 | basic-particles-ceb | cando.b1.grammar, cando.b1.mediation | The hearsay particle kuno (they say), and reporting with ingon siya nga and nangutana siya kon
indefinites-bisan | Bisan (any, even) | grammar | B1 | question-words-ceb | cando.b1.grammar | Bisan unsa, bisan kinsa, bisan asa, bisan kanus-a, and bisan pa for even if
reduplication-ceb | Reduplication (casually, a bit, again) | grammar | B1 | actor-voice-mo-ni-nag | cando.b1.grammar | Reduplicated roots for doing something casually or a little (strolling, snacking), for repetition and for diminutives
narrative-forms-ceb | Verb forms in a story | grammar | B1 | past-time-reference-ceb, potentive-maka-ma | cando.b1.grammar, cando.b1.speaking | Combining ni-, nag-, naka- and gi- forms with unya, dayon, kalit and pagkahuman to tell a story
mo-mag-contrast | Mo- vs mag- | grammar | B1 | actor-voice-mo-ni-nag, ongoing-habitual-ga | cando.b1.grammar | Roots that take both mo- and mag- with a change of meaning or duration, and roots that take only one
discourse-particles-ceb | Man, diay, gyud, kaha, baya, bitaw | grammar | B1 | basic-particles-ceb, enclitic-order-ceb | cando.b1.grammar, cando.b1.listening | Particles that soften, insist, wonder, mark surprise and agree: man, diay, gyud (jud), kaha, baya, bitaw, lagi, gani
manner-adverbs-ceb | Manner | grammar | B1 | adjectives-ceb | cando.b1.grammar | Manner with an adjective plus nga before the verb, and reduplicated forms such as slowly and quickly
ug-og-kon-kun-spelling | Ug vs og, kon vs kun | grammar | B1 | og-indefinite-marker, kon-if-when | cando.b1.grammar, cando.b1.writing | The standard spelling separates og (the marker) from ug (and), and kon (if) from kun (or); everyday writing mixes them
negative-indefinites-ceb | Nobody, nothing, never | grammar | B1 | indefinites-bisan, na-pa-nuances-ceb | cando.b1.grammar | Walay (bisan) kinsa, walay (bisan) unsa, dili gyud and wala gyud, and how the scope of dili and wala changes with na, pa and gyud
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Office, BPO and IT Park work, school levels, exams and enrolment, largely in Bislish
technology-internet-vocab | Technology and the internet | vocabulary | B1 | bislish-verbs | cando.b1.vocabulary | Phones, load, data, apps, social media and the Bislish verbs built on them
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, the boarding house and condo, utilities, the barangay and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | places-town-vocab | cando.b1.vocabulary | IDs, barangay clearance, banks, remittances, visas for foreign partners and government offices
false-friends | False friends | vocabulary | B1 | spanish-loan-layer-ceb | cando.b1.vocabulary | Spanish- and English-derived words whose meaning shifted in Cebuano, keyed by native language
cultural-values-vocab-ceb | Words for Bisaya values | vocabulary | B1 | feelings-vocab | cando.b1.vocabulary, cando.b1.reading | Ulaw, utang kabubut-on, tinabangay, malasakit, bahala na and Bisdak pride: what they mean and how they are used
tagalog-cebuano-false-friends | Tagalog look-alikes | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.mediation | Words that look Tagalog but mean something else in Cebuano (langgam is a bird, not an ant; libog means confused, and is an embarrassing mistake in Tagalog), for anyone who knows Tagalog
nasal-assimilation-ceb | Nasal changes (mang-, pang-) | pronunciation | B1 | affix-sound-changes-ceb | cando.b1.phonology | The final nasal of mang- and pang- merges with the first consonant of the root
intonation-and-particles-ceb | Intonation and sentence-final particles | pronunciation | B1 | question-intonation, tag-questions-ceb | cando.b1.phonology, cando.b1.listening | The melodies of statements, questions and lists, and how sentence-final particles carry attitude
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles-ceb | cando.b1.listening, cando.b1.interaction | Kanang, kuan, unsa to, bitaw, ambot, so and like: the fillers and hedges of real Bisaya speech
idioms | Idioms | phrasing | B1 | cultural-values-vocab-ceb | cando.b1.vocabulary, cando.b1.listening | Frequent idioms and body-part expressions
sequencing-a-story | Sequencing a story | phrasing | B1 | narrative-forms-ceb | cando.b1.speaking, cando.b1.writing | Una, unya, dayon, pagkahuman, sa katapusan: telling events in order
expressing-opinion | Expressing opinions | phrasing | B1 | discourse-particles-ceb | cando.b1.speaking, cando.b1.online | Para nako, sa akong tan-aw, feeling nako, and giving a brief reason
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | Kay, tungod kay, mao nga, busa
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests, accidental-na | cando.b1.interaction | Explaining a problem and complaining politely, to a seller, a landlord or customer service
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | unta-optative, future-plans-ceb | cando.b1.speaking, cando.b1.writing | Unta, plano, damgo, and saying what you want to become
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages, expressing-opinion | cando.b1.online, cando.b1.reading | Comment-section Bislish: reacting, agreeing, asking and replying under a video or post
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the gist of a short article, post or message
checking-understanding | Checking understanding | phrasing | B1 | tag-questions-ceb | cando.b1.interaction, cando.b1.mediation | Repeating back, asking what someone means and checking that you got it right
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-kuno | cando.b1.mediation, cando.b1.interaction | Relaying between a Cebuano speaker and someone who does not speak it, with kuno and ingon siya
formal-register | Formal register | register | B1 | polite-requests | cando.b1.writing, cando.b1.reading | Formal Cebuano of news, church, school and government: fuller forms, fewer English words and formal connectors
indirect-refusals-ceb | Indirect refusals and ulaw | register | B1 | polite-requests, cultural-values-vocab-ceb | cando.b1.interaction, cando.b1.listening | Saying no without saying no (I'll see, sige lang, later), reading such answers, and how ulaw shapes requests
bislish-register-choice | When to mix and when not to | register | B1 | bislish-everyday-register, formal-register | cando.b1.speaking, cando.b1.writing | Where heavy Bislish fits (friends, vlogs, offices, Cebu City malls) and where fuller Cebuano is expected (radio, church, elders in the province, formal writing)
```

### B2 (28 concepts)

```concepts
benefactive-voice-ceb | Benefactive voice | grammar | B2 | voice-selection-ceb | cando.b2.grammar | The person something is done for as topic with i- and gi- (cook for, buy for), the same i- that marks the thing moved and the instrument, and -an/-i benefactives on some roots (buy for)
instrumental-ipang-ceb | Instrumental and reason voice | grammar | B2 | voice-selection-ceb | cando.b2.grammar, cando.b2.reading | The instrument as topic: plain i-/gi- (productive, taught with conveyance-voice-i), ipang-/gipang- on mang-/pang- roots, and ika- for the cause; the concept itself is tested as role recognition; recognition only
stacked-affixes-ceb | Stacked affixes | grammar | B2 | causative-pa-ceb, distributive-mang, potentive-maka-ma | cando.b2.grammar, cando.b2.reading | Reading and building combined affixes (makapa-, gipa-, nagpaka-) from the outside in
counterfactuals-ceb | Counterfactuals | grammar | B2 | conditionals-kon, unta-optative | cando.b2.grammar, cando.b2.speaking | Kon … pa unta with completed forms for unreal past conditions (if I had …)
formal-connectors-ceb | Formal connectors | grammar | B2 | cause-and-consequence, formal-register | cando.b2.grammar, cando.b2.writing | Busa, apan, sanglit, aron, tungod kay, samtang and bisan pa man: the connectors of news and essays, against spoken kay, pero and mao nga
nominalised-predicates-ceb | Nominalised predicates and contrast | grammar | B2 | pag-nominalisation-ceb, ang-clefts-ceb | cando.b2.grammar, cando.b2.speaking | Clefts and nominalised verbs for focus and contrast in argument (what he did was …)
agentless-object-voice-ceb | Leaving the actor out | grammar | B2 | voice-selection-ceb | cando.b2.grammar, cando.b2.reading | Gi- verbs with no actor as Cebuano's equivalent of the passive in news reports and notices
tense-mood-nuance-ceb | Mood beyond time | grammar | B2 | narrative-forms-ceb | cando.b2.grammar | Mo- forms for the hypothetical and habitual, hapit for nearly, and the not-yet-real forms in polite requests
ellipsis-and-reference-ceb | Ellipsis and reference | grammar | B2 | enclitic-order-ceb, mao-identification-ceb, voice-selection-ceb | cando.b2.grammar, cando.b2.listening | Dropping a known topic or actor, kini, kana and kadto pointing back, siya for he and she alike and how speakers disambiguate, and mao for resuming what was said
news-and-media-vocab | News and media | vocabulary | B2 | formal-register | cando.b2.vocabulary, cando.b2.reading | Broadcast and tabloid news vocabulary: balita, arrests, injuries, deaths and investigations
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, elections, the barangay, the province and the Capitol, courts, and social issues
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Prices, inflation, jobs, tourism, overseas work and remittances, mostly in Bislish
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Typhoons, floods, earthquakes, the sea and reefs, climate and health science
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Bisrock and Bisaya pop, film, balak and sugilanon, festivals and Sinulog
word-building | Word building | vocabulary | B2 | pag-nominalisation-ceb | cando.b2.vocabulary | Ka- … -an, tig-, pang-, ma- … -on and ka- for nouns, adjectives and agent words
connected-speech-reductions | Fast-speech reductions | pronunciation | B2 | colloquial-contractions-ceb | cando.b2.phonology, cando.b2.listening | Syllables and words merged in fast speech: dropped vowels, merged particles and clipped pronouns
argument-connectors | Argument connectors | phrasing | B2 | formal-connectors-ceb | cando.b2.writing, cando.b2.speaking | First, besides this, on the other hand, and so: ordering an argument in Cebuano
concession-and-opposition | Concession and opposition | phrasing | B2 | indefinites-bisan, formal-connectors-ceb | cando.b2.speaking, cando.b2.writing | Bisan pa, apan, pero and bisan pa man: conceding and opposing
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting views, linking them and moving the talk on
hedging-and-nuance | Hedging and nuance | phrasing | B2 | discourse-particles-ceb | cando.b2.speaking, cando.b2.interaction | Tingali, basin, morag and medyo: softening a claim
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Group chats and shared tasks: linking replies, handling disagreement and keeping the group on track
polite-disagreement | Polite disagreement | phrasing | B2 | indirect-refusals-ceb, hedging-and-nuance | cando.b2.interaction, cando.b2.online | Disagreeing without shaming anyone
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Saying it another way: what I mean is, in other words, my point is
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-kuno | cando.b2.mediation, cando.b2.listening | Passing on the arguments and stance of a news segment or radio discussion
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Claim, reasons, example and conclusion in spoken and written Cebuano
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | voice-selection-ceb | cando.b2.vocabulary | Fixed verb-noun pairs (make a decision, give an opinion) and their Bislish equivalents
professional-writing-register | Professional writing register | register | B2 | formal-register | cando.b2.writing, cando.b2.online | Emails, reports and notices at work: mostly English or formal Cebuano, and when each is expected
bisaya-social-varieties | Davao Bisaya, conyo and other styles | register | B2 | bislish-register-choice | cando.b2.listening, cando.b2.reading | Recognising Davao Bisaya with Tagalog words, Davao conyo, English-heavy Cebu City speech, provincial speech and youth styles, and what each signals; recognition only
```

### C1 (22 concepts)

```concepts
deep-affixation-recognition-ceb | Rare and literary affixes | grammar | C1 | stacked-affixes-ceb, word-building | cando.c1.grammar, cando.c1.reading | Affixes met mainly in literature, radio drama and formal prose; recognition only
creative-affixation-ceb | Creative affixes on English and slang | grammar | C1 | bislish-verbs, stacked-affixes-ceb | cando.c1.grammar, cando.c1.vocabulary | The productive play of comedy and comments: pa- for pretending, affixed English roots and slang
formal-syntax-control-ceb | Long formal sentences | grammar | C1 | formal-connectors-ceb, nominalised-predicates-ceb | cando.c1.grammar, cando.c1.writing | Keeping control of long sentences, stacked relative clauses and nominalisations in essays and speeches
academic-lexicon | Academic lexicon | vocabulary | C1 | formal-register, word-building | cando.c1.vocabulary | The Cebuano of school and university, with the English terms that usually replace it
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Panultihon (sayings), and references to classic songs, comedy, film and local history
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing among near-synonyms of native, Spanish, English and Tagalog origin
youth-slang-recognition-ceb | Youth slang and gay lingo | vocabulary | C1 | bisaya-social-varieties | cando.c1.vocabulary, cando.c1.listening | Bisaya gay lingo and fast-changing online slang; recognition only, never graded as production
deep-binisaya-lexicon | Deep Binisaya | vocabulary | C1 | synonym-precision | cando.c1.vocabulary, cando.c1.reading | Literary and purist Cebuano words that natives recognise but rarely say; recognition only
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-and-particles-ceb | cando.c1.phonology, cando.c1.speaking | Intonation for sarcasm, teasing, surprise and emphasis
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Arguing a case and persuading, in formal Cebuano and in Bislish
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining Bisaya cultural references to outsiders, and outside references to Bisaya speakers
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, discourse-particles-ceb | cando.c1.interaction, cando.c1.vocabulary | Using idiom and particles naturally in fast conversation
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Teasing, sarcasm and understatement in comedy, radio and comments
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions, summarising and weighing views
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking, cando.c1.listening | Istorya and sugilanon: the long, funny or scary story of conversation, vlogs and radio drama
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.reading | Combining Cebuano, Tagalog and English sources on one topic
wordplay-and-humour | Wordplay and humour | phrasing | C1 | irony-and-understatement | cando.c1.listening, cando.c1.vocabulary | Bisaya jokes, parody songs, puns and the comedy of vines and live comedy duos
written-cohesion | Written cohesion | phrasing | C1 | formal-syntax-control-ceb | cando.c1.writing | Linking paragraphs and references across a long Cebuano text
register-switching | Register switching | register | C1 | bislish-register-choice, professional-writing-register | cando.c1.interaction, cando.c1.speaking | Moving between formal Cebuano, everyday Bislish, Tagalog and English as people and settings change
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online, cando.c1.writing | Tone in comments, group chats and posts: respect, teasing and the risk of seeming arrogant
strong-language-awareness | Strong language awareness | register | C1 | youth-slang-recognition-ceb | cando.c1.listening, cando.c1.vocabulary | Recognising swearing and insults, how strong they are, and why learners should not use them; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | formal-register, news-and-media-vocab | cando.c1.reading, cando.c1.writing | The registers of tabloid, broadsheet and radio news, and of balak (poetry) and sugilanon (short stories)
```

### C2 (17 concepts)

```concepts
regional-cebuano-recognition | Regional Cebuano | grammar | C2 | bisaya-social-varieties | cando.c2.grammar, cando.c2.listening | Recognising Boholano, Leyte, Davao and other Mindanao, Negros and southern Cebu forms; recognition only
archaic-literary-forms-ceb | Older and literary Cebuano | grammar | C2 | deep-affixation-recognition-ceb | cando.c2.grammar, cando.c2.reading | Forms found in older literature, songs and prayers, and older Spanish-style spellings; recognition only
voice-and-focus-for-style-ceb | Voice and focus for style | grammar | C2 | formal-syntax-control-ceb, nominalised-predicates-ceb, agentless-object-voice-ceb | cando.c2.grammar, cando.c2.writing | Choosing voice, clefts, fronting and the topic for emphasis, cohesion and tone across a long text or speech, and recasting the same content in another voice without losing control; productive
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary, cando.c2.reading | What a native, Spanish, English or Tagalog word choice says about the speaker and the moment
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | deep-binisaya-lexicon | cando.c2.vocabulary, cando.c2.reading | The vocabulary of literature, poetry and oratory
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Full control of stress, glottal stops and melody so that every shade of meaning is clear
regional-accents | Regional accents | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.listening | Recognising the Cebuano of Bohol, Leyte, Mindanao and Negros, and Cebuano spoken by speakers of other Philippine languages; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.interaction, cando.c2.listening | Layered allusions to songs, films, politics and religion
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding a group to agreement while saving everyone's face
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining slant, register and irony in a news piece, radio commentary or column
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking, cando.c2.interaction | Precise qualification with particles, adverbs and verb forms
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Writing to the conventions of column, speech, review and formal letter
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming bashers and handling misunderstandings with tact
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | register-switching | cando.c2.speaking, cando.c2.interaction | Rephrasing mid-sentence so smoothly that listeners barely notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, bisaya-social-varieties | cando.c2.listening, cando.c2.speaking | What Bislish, Tagalog-mixing, provincial and deep Binisaya say about class, region and identity, including the relationship with Manila
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Government, church and diplomatic Cebuano
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between the Visayas and Mindanao, Manila, the diaspora and foreign partners
```

