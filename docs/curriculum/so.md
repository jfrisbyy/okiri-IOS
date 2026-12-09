# Somali (so): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids of
its §1. Each concept was worked backwards from a can-do to what Somali needs to do it: gender
and the article suffixes, the sentence markers *waa*, *baa*/*ayaa* and *waxaa*, subject and
object clitics, the preverbal prepositions and their fusions, the verb's tenses and moods,
relative clauses without a relative pronoun, pitch, the pharyngeal consonants, vowel length,
and the respect and religious formulas of everyday speech. It is not a translation of the
French map. Claude drafted it from reference grammars and general knowledge; no native speaker
or Somali linguist has reviewed it, and it says so concept by concept.

**Launch level.** The owner decided on 8 December 2026 that Somali launches at full launch
level, with no beta label and content as immersive as French or Spanish. Nothing in this map
is labelled beta. Speech routes differently from Spanish (captions and live recognition are the
weak leg; see `docs/languages/so.md` §4), and the owner has accepted that speaking and
pronunciation feedback may be less exact.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (notes in `docs/curriculum/notes/so.md` §1). **13 concepts
added, none renamed, deleted or re-levelled; 206 → 219.**
- A1 pronunciation: `diphthongs-so`.
- A2 grammar: `vocative-ow-ey-so` (G2, R1), `indefinite-and-negative-pronouns-so` (G3, G9),
  `quantifiers-so` (G14), `directional-soo-sii` (G15), `equality-and-similarity-so` (G13),
  `time-frequency-duration-so` (G16), `adjective-plural-reduplication-so` (G26),
  `need-and-permission-so` (G12).
- B1 grammar: `already-still-yet-so` (G8), `indirect-questions-so` (G20),
  `discourse-particles-so` (G27), `standard-spelling-and-word-division-so` (S1).
- **Re-described (example column only, no id or level change):** 13 example cells in the A1
  and A2 tables held short sentences or phrases tagged [I]; they are replaced by the morpheme or
  marker labels they illustrated, to meet the no-invented-sentences rule (`can-do.md` §3).
- All added forms are labels tagged [I], except *ka soo* and *sida* (attested in
  the FLEURS `so_so` transcripts, counted 9 December 2026) and *waaweyn* (BBC Somali,
  8 December), and are marked (verify) where the inventory is uncertain. AI only: no native
  speaker has reviewed them.

**Revision (9 Dec 2026, session 8, resolver).** Findings of two AI reviewers resolved
(`docs/curriculum/reviews/so.md`). **No concept added, renamed, deleted or re-levelled; still
219.** Re-described (map row and implementation list): `reduced-verb-paradigm` (3f keeps t-),
`imperative-so` (plural -a/-ya/-ada; *-ina* is the negative plural), `noun-gender-so` and
`pitch-accent-so` (mora rule, pitch and gender), `glottal-stop-apostrophe` (orthographic, not
phonetic), `yes-no-questions-ma` (*miyaa* = *ma* + focus; tag-like *ma aha?*, *saw*),
`negation-ma-so` and `negative-paradigms-full` (person forms, negative progressive),
`connected-speech-so` (b/d/g lenition), `directional-soo-sii` (adds *wada*, *kala*),
`preposition-fusion`, `stacked-prepositions` (verbal-group order), `question-words-so` (why,
*kuma*/*tuma*, *xaggee*), `numbers-with-nouns` (*kow*/*hal*), `focus-baa-ayaa-intro`,
`focus-baa-ayaa` and `subject-case-ku-tu` (A1 chunks of later forms), `potential-mood-show`.
Four example cells still holding clauses became labels. `pitch-accent-so`,
`pitch-in-connected-speech` and `expressive-intonation` joined the recognition-only list.
Promises of native review were replaced by gates that the AI reviewers and caption attestation
can meet.

**Revision (9 Dec 2026, session 8, migration to `docs/languages/STANDARD.md`).** No concept
added, renamed, deleted or re-levelled; still 219. Added `## Completeness checklist` (the
coverage block) before the implementation list, and judgement calls 13–26 (the review's owner
rows and two migration calls). The notes were split into the standard's notes, phonology and
frequency files (`docs/curriculum/notes/so.md`, `phonology/so.md`, `frequency/so.md`).

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources; "[V, secondary]"
  means checked through a secondary summary (Wikipedia's Somali language and Somali alphabet
  articles), not the primary text.
- **[V-att: source]** the form is attested today in a native Somali text named in Sources
  (a FLEURS `so_so` transcript, or a Somali news headline or page title read today). The form is
  real usage; the gloss and the grammatical analysis are still [I].
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine; **(verify)** marks a
  specific claim a reviewer should check first.
- **Every Somali example form without [V-att] is [I]** and must pass the two AI reviewer passes (checked against Sae99/Orw95) and be attested in Okiri captions or a cited source before content is written on it; no native speaker is available and none is promised. Forms are
  kept minimal: single words, morphemes and short chunks, never invented dialogue presented as
  authoritative. In line with `can-do.md` §3, morphemes, markers and particles appear as labels.

---

## Dialect, orthography and the code-switching decision

**Variety taught: Standard Somali, the Northern-based standard** [V, secondary: "Northern
Somali forms the basis for Standard Somali"]. It is the Somali of national radio and TV, BBC
Somali and VOA Somali, schoolbooks and most writing, and is understood across Somalia,
Somaliland, Djibouti, Ethiopia's Somali Region and north-eastern Kenya [I]. Okiri calls the
language "Somali" (*Af-Soomaali*) and treats it as the language of all those places, never as
the language of one state *(judgement; see `docs/languages/so.md` §6 on Somaliland)*.

**Accepted in grading and labelled in content, not required:**
- **Benaadir (Mogadishu and the southern coast)** forms and pronunciation. The most visible
  difference is **dh against r between vowels** (*yidhi*/*yiri* 'said', *odhan*/*oran* 'to
  say'): the North keeps dh, much of the South says and writes r [I]. The grader accepts both
  spellings at every level (`dh-r-variation`, A2). Content written by Okiri uses dh, the
  Northern standard *(judgement; to be checked against Northern- and Benaadir-origin captions in the clip pool)*.
- **Northern and Southern everyday words** (B2 `north-south-lexical-differences`), including
  the English loan layer more common in the North and the diaspora and the Italian layer more
  common in the South [V, secondary for the Italian loans; regional split I].
- **Djibouti, Ethiopian and Kenyan Somali** accents in listening from B1, named at C2.

**Not taught: Maay.** Maay (*Af-Maay*), spoken in the South-west, is treated as a separate
language that is partly intelligible with Somali; its speakers often use Standard Somali as a
lingua franca [V, secondary]. It appears only at C2 for recognition
(`maay-and-benaadir-recognition`). Maay is not a "dialect error" and is never graded.

**Orthography: the official Latin alphabet of October 1972** [V, secondary: formally introduced
by the Supreme Revolutionary Council in October 1972]. What it means for Okiri:
- **Letters.** All the letters of the English alphabet except p, v and z; 21 consonants and five
  vowels; the digraphs dh, kh and sh [V, secondary]. c and x write the pharyngeals [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09].
- **Long vowels** are written double (aa, ee, ii, oo, uu) [I]. **Tone is not written**, and
  neither are the front and back vowel qualities of vowel harmony [V, secondary].
- **The glottal stop** is written with an apostrophe and does not occur word-initially
  [V, secondary].
- **Real spelling is less consistent than the standard.** The FLEURS `so_so` test transcripts
  read today write *aya* for *ayaa*, *mamulayasha* and *dhamanaay* among standard forms
  [V-att: FLEURS]: long vowels are often written short and the apostrophe is often dropped.
  Chat spelling goes further [I].
- **Okiri's policy** *(judgement)*: Okiri's own text follows the standard spelling. The grader
  accepts at every level: single for double vowels in chat-style answers (flagged, not failed,
  from B1 in formal items); a missing apostrophe; dh or r; and the common spellings of loans.
  It never accepts c/x/h confusions, because they change words.
- **Other scripts** (Osmanya, created 1920–1922, and Arabic-script "Wadaad's writing") are
  history and culture, not taught [V, secondary].

**Code-switching: taught as real usage, with these rules** *(judgement)*:
1. **Frequency decides.** Diaspora Somali (UK, US, Canada, Nordic countries) mixes English
   words into Somali sentences, and everyday speech everywhere carries Arabic religious formulas
   [I]. Where natives normally say a thing with the English or Arabic word, Okiri teaches it
   that way: technology words, many school and work words in the diaspora, and *inshaa Allaah*.
   English mixing is far less common in news and formal speech, so formal items expect Somali.
2. **Somali grammar carries the sentence.** English words go into the Somali frame (articles,
   clitics, focus markers, verb endings). Learners are never required to insert English, and
   pure Somali is never marked wrong.
3. **Register is taught explicitly.**
   - A1 `islamic-everyday-formulas`: the religious formulas everyone uses.
   - A2 `diaspora-english-mixing`: mixing is normal in diaspora speech; accepted, never required.
   - B2 `code-switching-awareness-so`: where mixing fits and where it does not.
   - C1 `youth-and-diaspora-slang` (recognition only) and `register-switching`.
   - C2 `social-meaning-of-variation`.
4. **Captions and grading.** Feed captions keep English and Arabic spans as spoken and tag them
   (`launch-languages.md` §2.5 span detection). Tap-to-learn targets Somali words; English spans
   are not counted as Somali vocabulary.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).

**Heritage learners are the core audience.** The opportunity research counts 156,200 US home
speakers and 62,240 England and Wales home speakers, with about 176,000 people of Somali or
Somalilander ethnicity in England and Wales [V-doc: `language-opportunity-research.md` S6–S8].
Many heritage learners understand family speech, speak some, and lack the focus markers,
pharyngeals, vowel length, writing and formal register, and the confidence to answer in
Somali. They should place in through a level check, not start at A1 (judgement call 9). Kiri's
tone with them must be warm and never corrective about "not speaking properly"
(`docs/languages/so.md` §6).

**Reference descriptions.** No CEFR reference description exists for Somali that I know of [I].
The ordering rests on:
- **Sae99:** Saeed, J. I. (1999), *Somali*, London Oriental and African Language Library 10,
  John Benjamins. Bibliographic details checked [V]; content cited from memory [I].
- **Sae93:** Saeed, J. I. (1993), *Somali Reference Grammar*, 2nd revised ed., Dunwoody Press.
  Bibliographic details checked [V]; content [I].
- **Orw95:** Orwin, M. (1995), *Colloquial Somali*, Routledge: a learner course, for the A1–B1
  order [I].
- **Z&O93:** Zorc, R. D. & Osman, M. M. (1993), *Somali-English Dictionary with English Index*,
  Dunwoody Press, for spellings and senses [I].
- **Somali language [V, secondary]** and **Somali alphabet [V, secondary]:** the Wikipedia
  articles, read today, for dialect groups, official status, loan layers, focus markers, vowel
  harmony, pitch and the 1972 alphabet.
- **Attested forms [V-att]:** FLEURS `so_so` transcripts and the Somali news headlines and page
  titles read today (BBC News Somali, VOA Somali, Hiiraan Online, Caasimada Online, Goobjoog,
  Horseed Media, Radio Ergo, Hadhwanaag).
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels


| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 24 | 29 | 18 | 8 | 3 | 3 | 85 |
| Vocabulary | 14 | 10 | 7 | 7 | 5 | 2 | 45 |
| Pronunciation | 8 | 3 | 2 | 2 | 2 | 2 | 19 |
| Phrasing | 5 | 5 | 11 | 10 | 9 | 7 | 47 |
| Register | 4 | 4 | 3 | 4 | 5 | 3 | 23 |
| **All concepts** | 55 | 51 | 41 | 31 | 24 | 17 | 219 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 48 | 39 | 29 | 22 | 15 | 200 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets properly, introduces self and family, buys at the market, asks *immisa*, with help | Talks about the past, habits and plans; uses focus with *baa*/*ayaa* and *waxaa*, the preverbal prepositions and object pronouns | Independent on familiar topics: relative clauses, *in*-clauses, conditions, reported speech; follows radio and slow news | Follows TV news, talk shows and dramas; argues and hedges; reads headline style; knows Northern and Southern words | Fluent: proverbs, poetry genres, irony, register switching, slang recognised | Understands everything, including classical verse and Maay forms by ear; mediates between regions, generations and the diaspora |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~7,000+ | ~10,000+ |
| **Feed media the learner can follow** | Learner-directed Somali, children's songs, slow family and cooking vlogs with strong visuals | Vlogs, cooking, simple interviews, adverts, slow songs with lyrics | Talk shows, radio magazine shows, BBC and VOA Somali read clearly, simple drama | TV news (SNTV, Universal, Horn Cable), dramas, podcasts, diaspora talk shows | Fast comedy and sketches, poetry recitals, song lyrics, satire | Anything: classical *gabay*, parliament, regional radio, wordplay-heavy comedy |

**Total:** 219 concepts (206 before the 9 December 2026 revision). Grammar is front-loaded:
- **A1–B1** carry gender and articles, the sentence markers and focus, clitics, the preverbal
  prepositions, the tenses, relatives and subordinate verb forms.
- **B2 and up** lean on register, regional variation and phrasing, as in the Swahili, Haitian
  Creole and Tagalog maps *(judgement)*.

**Shared ids moved, kept or left out.**
- **Moved to A2:** `clothing-vocab`, to keep A1 near 55 while the marker system gets room
  *(judgement)*. `weather-vocab` stays at A1 because rain and drought are everyday talk [I].
- **Left out:** `question-intonation`. Somali marks yes/no questions with the marker *ma* (and
  *miyaa*, *ma* with the focus marker; tag-like *ma aha?* and *saw*), not by intonation alone [I]. If reviewers find intonation-only questions
  frequent in casual speech, add it back at A1 (judgement call 6).
- **Somali-specific additions** (examples): the sentence-marker system (`waa-declarative`,
  `focus-baa-ayaa`, `waxaa-cleft`, `information-structure-choice`), the preverbal prepositions
  (`preverbal-prepositions`, `preposition-fusion`, `stacked-prepositions`), `pitch-accent-so`,
  `pharyngeals-c-x`, `dh-r-variation`, `islamic-everyday-formulas`, `kin-and-address-terms`,
  `diaspora-english-mixing`, `camel-and-pastoral-vocab`, `clan-and-lineage-awareness` and
  `alliteration-and-verse-forms`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:**
- places: the market (*suuq*), a small shop, the mosque, a money-transfer office, a bus or bajaaj;
- money: Somali or Somaliland shillings and US dollars, which are widely used [I];
- people: addressing strangers as *walaal*, older people as *adeer* and *eedo*;
- for diaspora learners: a family visit, a wedding, a family group chat.

**Concepts (55)**
- Grammar (24): `noun-gender-so`, `definite-article-ka-ta`, `independent-pronouns-so`, `inclusive-exclusive-we-so`, `waa-declarative`, `subject-clitics-so`, `copula-ahay-present`, `verb-agreement-so`, `present-general-aa`, `present-progressive-ayaa`, `past-simple-ay`, `negation-ma-so`, `yes-no-questions-ma`, `focus-baa-ayaa-intro`, `question-words-so`, `possessive-suffixes-so`, `demonstratives-so`, `adjective-after-noun`, `numbers-with-nouns`, `have-leeyahay`, `location-joog-and-yaal`, `iyo-and-la-with`, `imperative-so`, `existential-waxaa-jira`
- Vocabulary (14): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`
- Pronunciation (8): `five-vowels-and-length`, `pharyngeals-c-x`, `uvular-q-and-kh`, `retroflex-dh`, `glottal-stop-apostrophe`, `geminate-consonants`, `alphabet-and-spelling-aloud`, `diphthongs-so`
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`
- Register (4): `greetings-politeness`, `islamic-everyday-formulas`, `kin-and-address-terms`, `northern-standard-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `noun-gender-so` | grammar | Every noun is masculine or feminine; the written bare noun rarely shows which, so gender is learnt with each noun through its article (-ka or -ta) and the verb agreement it triggers; in speech the pitch position largely predicts it (high on the second-last mora for most masculines, on the last mora for most feminines; verify), and endings give weak tendencies | *nin* 'man', *naag* 'woman' [I] | — | Sae99 [I]; Orw95 [I] |
| `definite-article-ka-ta` | grammar | The definite suffix -ka (masculine) and -ta (feminine) and their sound-conditioned variants (-ga, -ha, -a; -da, -sha, -dha); there is no separate word for a or the | *ninka*, *naagta* [I]; *magaalada* [V-att: BBC Somali] | `noun-gender-so` | Sae99 [I]; Sae93 [I] |
| `independent-pronouns-so` | grammar | aniga, adiga, isaga, iyada, annaga, innaga, idinka, iyaga: used alone, for emphasis, after iyo and in one-word answers; he and she are distinct | *aniga*, *adiga* [I] | — | Sae99 [I]; Orw95 [I] |
| `inclusive-exclusive-we-so` | grammar | Two words for we: annaga leaves the listener out and innaga includes them, with matching subject clitics; check how consistently Southern and diaspora speakers keep the contrast (verify) | *annaga*, *innaga* [I] | `independent-pronouns-so` | Sae99 [I] |
| `waa-declarative` | grammar | A main-clause statement carries a sentence marker; waa marks a plain statement with no focused phrase and fuses with the subject clitics (waan, waad, wuu, way) | *waan* (waa + aan), *wuu*, *way* [I] | — | Sae99 [I]; Orw95 [I] |
| `subject-clitics-so` | grammar | The short subject pronouns aan, aad, uu, ay, aannu, aynu, aydin, ay that attach to waa, baa, ma, in and conjunctions; the independent pronoun is optional, the clitic normally is not | *wuu*, *way* [I] | `waa-declarative`, `independent-pronouns-so` | Sae99 [I] |
| `copula-ahay-present` | grammar | The present of be (ahay, tahay, yahay, nahay, tihiin, yihiin) after a noun or adjective; with waa and a third-person noun predicate the copula is usually left out | *waa* + noun with no copula [I] | `subject-clitics-so` | Sae99 [I]; Orw95 [I] |
| `verb-agreement-so` | grammar | The verb agrees with its subject in person, number and gender: t-forms for you (singular) and she, n-forms for we, -aan or -een for they; you and she share one form | *keentaa* 'you/she bring(s)' [I] | `subject-clitics-so` | Sae99 [I] |
| `present-general-aa` | grammar | Habits, facts and timeless statements with root + -aa and the person endings | root + *-aa* [I] | `verb-agreement-so` | Sae99 [I]; Orw95 [I] |
| `present-progressive-ayaa` | grammar | Actions happening now and arranged plans with root + -ayaa and the person endings; very frequent in speech and news | root + *-ayaa* [I] | `verb-agreement-so` | Sae99 [I]; Orw95 [I] |
| `past-simple-ay` | grammar | Completed past events with root + -ay and the person endings: what you did, in a post or a message | root + *-ay* [I] | `verb-agreement-so` | Sae99 [I]; Orw95 [I] |
| `negation-ma-so` | grammar | Main-clause negation with ma and the negative verb forms (present by person: -o, -tid, -o, -to, -no, -taan, -aan; past in -in for all persons), the negative progressive met as chunks (-ayo, -aysid, -ayso; verify), the negative copula, and maya for no | *ma* with *-o* and *-in* [I]; *maya* [I] | `present-general-aa`, `past-simple-ay` | Sae99 [I]; Orw95 [I] |
| `yes-no-questions-ma` | grammar | Questions with the marker ma fused with the clitics (miyaad, muu), miyaa (ma with the focus marker, for a question about a focused phrase or a stand-alone really?), the tag-like ma aha? and sentence-initial saw, and the answers haa and maya | *miyaad*, *muu*, *miyaa*, *ma aha* [I] | `subject-clitics-so` | Sae99 [I]; Orw95 [I] |
| `focus-baa-ayaa-intro` | grammar | baa and ayaa follow the phrase that is new or asked about, instead of waa; met first as chunks in question-word questions and their answers, including subject questions with yaa whose verb takes the reduced form (chunks only at A1); A1 mastery is recognition plus the listed answer chunks; full use at A2 | *baa*, *ayaa* [I] | `subject-clitics-so` | Sae99 [I] |
| `question-words-so` | grammar | maxaa (what), yaa (who; subject questions, verb in the reduced form, met as chunks), kuma or tuma (who, in waa-type questions), maxaa or maxay with u (why), xaggee (standard; xagee accepted) or halkee (where), goorma (when), immisa or meeqa (how many, how much), sidee (how), kee or tee (which); they take the focus position and fuse with clitics | *Yaa* [V-att: BBC Somali]; *Immisa?* [I] | `focus-baa-ayaa-intro` | Sae99 [I]; Orw95 [I] |
| `possessive-suffixes-so` | grammar | my, your, his, her, our (two forms), your (plural) and their as suffixes on the noun, in k- and t- forms by the noun's gender, with the short forms used on kin terms | *magacayga* 'my name' [I]; *hooyaday* [I] | `definite-article-ka-ta` | Sae99 [I]; Orw95 [I] |
| `demonstratives-so` | grammar | Demonstrative suffixes -kan/-tan (this) and -kaas/-taas (that) and the free forms kan, tan, kaas, taas; the noun's gender chooses k or t | *buuggan* [I] | `definite-article-ka-ta` | Sae99 [I] |
| `adjective-after-noun` | grammar | Adjectives follow the noun and do not take the article themselves; a second adjective is joined with oo | noun + adjective (*dheer* 'tall') [I] | `noun-gender-so` | Sae99 [I]; Orw95 [I] |
| `numbers-with-nouns` | grammar | The number comes first and the counted noun follows in its counting form (singular for many nouns, a genitive form in -ood for some feminines); kow is the counting 'one', hal the 'one' before a noun; numerals from two up are feminine nouns and can take articles (verify the feminine rules) | *laba* + noun [I] | `noun-gender-so` | Sae99 [I] |
| `have-leeyahay` | grammar | Have with the irregular leeyahay paradigm and its negative, and leh (having, with) after a noun | *leeyahay*, *leh* [I] | `subject-clitics-so` | Sae99 [I]; Orw95 [I] |
| `location-joog-and-yaal` | grammar | Being somewhere: joog (be at, stay) for people, yaal (be placed) for things, ku nool (live in) for where you live, and xagee in questions | *ku nool* [V-att: Radio Ergo] | `subject-clitics-so` | Orw95 [I] |
| `iyo-and-la-with` | grammar | iyo joins nouns (and); la before the verb means with someone; joining clauses uses -na and oo (A2) | *iyo*, *la* [I] | — | Sae99 [I] |
| `imperative-so` | grammar | Commands with the bare root (one person) and the plural -a, -ya or -ada by verb class (several), the negative with ha + -in (one person) and ha + -ina (several), and the irregular kaalay, kaalaya (come) | *Ha wiiqin* [V-att: Hadhwanaag]; *kaalay*/*kaalaya* [I] | `verb-agreement-so` | Sae99 [I]; Orw95 [I] |
| `existential-waxaa-jira` | grammar | There is and there are with jir (exist), most often as the chunks waxaa jira and baa jira | *waxaa jira* [I] | `waa-declarative` | Sae99 [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life, each noun learnt with its gender | — | — | CEFR; frequency list |
| `numbers-time` | vocabulary | Numbers into the thousands, prices in shillings and US dollars, phone numbers, clock times and dates | — | — | CEFR; [I] |
| `family-vocab` | vocabulary | Close and extended kin, with separate words for father's-side and mother's-side relatives (paternal uncle, maternal uncle, aunts) | *adeer*, *abti*, *eedo*, *habaryar* [I] | — | CEFR; Orw95 [I] |
| `food-drink-vocab` | vocabulary | Everyday foods and drinks, mealtimes and the words of a small restaurant | *canjeero*, *shaah*, *caano* [I] | — | CEFR; [I] |
| `home-vocab` | vocabulary | House, rooms, furniture and everyday objects | — | — | CEFR |
| `colors-vocab` | vocabulary | The basic colour words and how they follow the noun like adjectives | — | — | CEFR; [I] |
| `body-vocab` | vocabulary | Body parts, with their gender | — | — | CEFR |
| `weather-vocab` | vocabulary | Heat, rain, wind and dry spells, the weather that matters in the Horn of Africa | — | — | CEFR; [I] |
| `places-town-vocab` | vocabulary | Market, mosque, shop, hospital, school, bus station and money-transfer office, as on signs | *suuq* [I] | — | CEFR; [I] |
| `directions-vocab` | vocabulary | Left, right, straight on, near and far, and the place nouns for in front of, behind and next to | — | `location-joog-and-yaal` | CEFR |
| `jobs-vocab` | vocabulary | Naming jobs, with masculine and feminine forms | *macallin* [I] | `noun-gender-so` | CEFR |
| `days-months-seasons` | vocabulary | The days of the week (Arabic-origin names), Gregorian and Islamic months, and the four seasons of the pastoral year | *gu'*, *xagaa*, *dayr*, *jiilaal* [I] | `numbers-time` | CEFR; [I] (verify presentation) |
| `common-adjectives` | vocabulary | The most frequent adjectives (big, small, good, new, long, hot) | — | `adjective-after-noun` | CEFR; frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, learnt as the root (the singular command form) | — | `verb-agreement-so` | CEFR; frequency list |
| `five-vowels-and-length` | pronunciation | Five vowels, each short or long; long vowels are written double and length changes meaning, so it is the first thing the card checks | — | — | Sae99 [I] |
| `pharyngeals-c-x` | pronunciation | c is the voiced pharyngeal and x the voiceless pharyngeal, both made deep in the throat; learners drop c and say h for x, which changes words and names | *Cali*, *xoolo* [I] | `five-vowels-and-length` | Sae99 [I] |
| `uvular-q-and-kh` | pronunciation | q is made further back than k (and often voiced or fricative between vowels); kh is the throat fricative of Arabic loans | *qalin* [I] | `five-vowels-and-length` | Sae99 [I] |
| `retroflex-dh` | pronunciation | dh is a retroflex d (tongue tip curled back); between vowels many speakers, especially in the South, say r instead (A2 `dh-r-variation`) | *dhul* [I] | `five-vowels-and-length` | Sae99 [I] |
| `glottal-stop-apostrophe` | pronunciation | The apostrophe marks a glottal stop inside or at the end of a word; it is never written word-initially, where every vowel-initial word starts with an unwritten glottal onset; often left out in chat | *lo'* [I] | `five-vowels-and-length` | Somali alphabet [V] |
| `geminate-consonants` | pronunciation | Double consonants (bb, dd, gg, ll, mm, nn, rr) are held longer than single ones and are written double | — | `five-vowels-and-length` | Sae99 [I] |
| `diphthongs-so` | pronunciation | The diphthongs written ay, aw, ey, ow and oy, said as one syllable and kept apart from the long vowels (ay against ee, aw against oo), because endings such as the past -ay depend on them | — | `five-vowels-and-length` | Sae99 [I] |
| `alphabet-and-spelling-aloud` | pronunciation | The 1972 Latin alphabet with no p, v or z in native words, the digraphs dh, kh and sh, c and x for the pharyngeals, doubled vowels, and spelling a name aloud | — | `five-vowels-and-length` | Somali alphabet [V] |
| `introducing-yourself` | phrasing | Name, where you are from and live, your work and the languages you speak, with waxaan ahay and the address terms | *magac* 'name' + *-ayg-* (my) + subject article *-u*, met as a chunk [I] | `copula-ahay-present`, `location-joog-and-yaal`, `greetings-politeness` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like, love, want or do not like, with jecel and rab and a noun or infinitive | — | `present-general-aa`, `negation-ma-so` | CEFR |
| `everyday-transactions` | phrasing | Buying at the market or a shop, asking the price (immisa) and bargaining politely, and taking a bus, taxi or bajaaj | *Immisa?* [I] | `numbers-time`, `question-words-so`, `demonstratives-so` | CEFR; [I] |
| `simple-online-posts` | phrasing | Short posts and reactions about what you did and liked, greetings in a family group chat, and a simple form with personal details | — | `past-simple-ay`, `likes-and-dislikes` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent | — | `numbers-time` | CEFR |
| `greetings-politeness` | register | Greetings by time of day, the how-are-you exchange with its expected positive replies, thanks and leave-taking; a greeting comes before any question or request | *Iska warran?* *Nabad.* *Mahadsanid.* [I] | — | Orw95 [I]; [I] |
| `islamic-everyday-formulas` | register | The salaam greeting and its reply, God willing, praise be to God and similar formulas woven into ordinary speech; learners understand them and may use them, and they are never required | *inshaa Allaah*, *mashaa Allaah* [I] | `greetings-politeness` | [I] |
| `kin-and-address-terms` | register | There is no polite you; respect comes from address terms: walaal (sibling) for peers and strangers, adeer and eedo for older men and women, hooyo and aabbe for elders | *walaal* [I] | `family-vocab`, `greetings-politeness` | Orw95 [I]; [I] |
| `northern-standard-awareness` | register | Okiri teaches Standard (Northern-based) Somali; Benaadir (Mogadishu) forms and the dh/r spellings are accepted in grading and labelled in content; Maay is a separate language | *yidhi* / *yiri* [I] | — | Somali language [V, secondary] |

**Placement.**
- **The sentence markers start at A1** *(judgement)*. Every main-clause statement needs *waa*,
  *baa*/*ayaa* or *waxaa* [I], so a learner cannot say "I'm fine" or ask "who?" without them.
  A1 teaches *waa* fully and focus as chunks in questions and answers; the choice between them
  is A2 and B1.
- **Three tenses at A1** (present general, present progressive, simple past): they are regular
  suffixes on the same root and `cando.a1.online` asks for what the learner did *(judgement)*.
- **Gender is taught through the article** (`definite-article-ka-ta`), because the bare noun
  rarely shows it [I]. Pitch differences between gender pairs wait for A2 (`pitch-accent-so`).
- **Pronunciation is heavy at A1** (eight concepts): the pharyngeals, *q*, *dh*, vowel length
  and double consonants carry meaning, and heritage learners often lack exactly these
  *(judgement)*. Pronunciation does not count for level-up (D8).
- **Register has two Somali-specific A1 concepts** (`islamic-everyday-formulas`,
  `kin-and-address-terms`): they are in nearly every real exchange in the feed [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1. **Setting:** mobile money and money transfer, buses
and flights, the clinic and pharmacy, Eid and family occasions.

**Concepts (51)**
- Grammar (29): `subject-case-ku-tu`, `remote-article-kii-tii`, `noun-plurals-so`, `plural-gender-polarity`, `genitive-possession-so`, `preverbal-prepositions`, `object-clitics-so`, `preposition-fusion`, `impersonal-la`, `reflexive-is`, `past-progressive-ayay`, `past-habitual-jiray`, `future-doon`, `optative-ha-and-lets`, `irregular-verbs-so`, `focus-baa-ayaa`, `waxaa-cleft`, `clause-linking-na-oo`, `adjectival-verbs-yahay`, `comparatives-ka-ugu`, `can-want-modals`, `vocative-ow-ey-so`, `indefinite-and-negative-pronouns-so`, `quantifiers-so`, `directional-soo-sii`, `equality-and-similarity-so`, `time-frequency-duration-so`, `adjective-plural-reduplication-so`, `need-and-permission-so`
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `clothing-vocab`, `loanword-layers`
- Pronunciation (3): `pitch-accent-so`, `vowel-harmony-so`, `dh-r-variation`
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`
- Register (4): `polite-requests`, `informal-messages`, `occasion-and-condolence-formulas`, `diaspora-english-mixing`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `subject-case-ku-tu` | grammar | A definite subject before the verb that is not focused takes the subject form of the article (-ku, -tu), and many nouns change pitch; a subject focused with baa or ayaa does not; met as chunks at A1 (the -gu in the introduction frame), analysed here | *ninku* [I] | `definite-article-ka-ta`, `waa-declarative` | Sae99 [I] |
| `remote-article-kii-tii` | grammar | The remote article for something already mentioned, absent or in the past; it carries stories and news | *maalintii* [V-att: Caasimada] | `definite-article-ka-ta` | Sae99 [I] |
| `noun-plurals-so` | grammar | The main plural patterns (-o, -yaal, -ooyin, partial reduplication for many one-syllable masculine nouns, and plurals marked only by pitch); the plural is learnt with each noun | *buugag* [I]; *waaweyn* [V-att: BBC Somali] | `definite-article-ka-ta` | Sae99 [I]; Orw95 [I] |
| `plural-gender-polarity` | grammar | Many plurals take the opposite gender's article to their singular, and verbs take plural agreement | — | `noun-plurals-so` | Sae99 [I]; Somali language [V, secondary] |
| `genitive-possession-so` | grammar | The possessed noun with its article comes first and the possessor follows; some feminine possessors take a genitive ending; names of institutions and places are built this way | *Codka Mareykanka* [V-att: VOA Somali]; *Isha Dadweynaha* [V-att: Goobjoog] | `definite-article-ka-ta` | Sae99 [I] |
| `preverbal-prepositions` | grammar | Four prepositions stand before the verb, not the noun: u (to, for), ku (in, on, with), ka (from, about, than), la (with); each verb has its usual ones | *ka imid* [I] | `waa-declarative` | Sae99 [I]; Orw95 [I] |
| `object-clitics-so` | grammar | i (me), ku (you), na or ina (us, two forms), idin (you plural) before the verb; no pronoun for him, her or them | *i*, *ku*, *na*, *ina*, *idin* [I] | `subject-clitics-so` | Sae99 [I] |
| `preposition-fusion` | grammar | Prepositions fuse with object pronouns and with each other (ii, kuu, noo, idiin, ugu, uga, ula, kaga, kula, kala = ka + la, a homonym of the adverbial kala); learnt as chunks from frequent requests | *ii* (*i* + *u*) + imperative [I] | `preverbal-prepositions`, `object-clitics-so` | Sae99 [I] |
| `impersonal-la` | grammar | The impersonal subject la (someone, one), which is how Somali says it was done; frequent on signs and in news, and fused with prepositions (loo, lagu, laga) | *loo hadlayo* [V-att: FLEURS] | `subject-clitics-so` | Sae99 [I] |
| `reflexive-is` | grammar | is for oneself and each other, and isku for together or alike | — | `object-clitics-so` | Sae99 [I] |
| `past-progressive-ayay` | grammar | The -ayay forms for background actions in the past (was doing) | — | `present-progressive-ayaa`, `past-simple-ay` | Sae99 [I] |
| `past-habitual-jiray` | grammar | Infinitive + jiray for past habits, the usual tense for childhood and how things were | — | `past-simple-ay` | Sae99 [I]; Orw95 [I] |
| `future-doon` | grammar | Infinitive + doonaa for the future, alongside the progressive for arranged plans | *keeni doonaa* [I] | `present-general-aa` | Sae99 [I] |
| `optative-ha-and-lets` | grammar | ha + the -o forms for wishes and indirect commands, and aan + -no for let's | *aan* + *-no* [I] | `imperative-so` | Sae99 [I] |
| `irregular-verbs-so` | grammar | The verbs that change at the front: be, say (yidhi or yiri), come (yimid), be placed (yiil) and know (yiqiin); among the most frequent verbs in speech | *yimid*, *yidhi* [I] | `verb-agreement-so` | Sae99 [I] |
| `focus-baa-ayaa` | grammar | Choosing the focused phrase, the fused forms (baan, baad, buu, bay), subject focus with the reduced verb (produced here for the frequent persons; full paradigm at B1), and the style difference: baa is more common in speech, ayaa in news and writing (verify) | *ayaa* [V-att: news headlines] | `focus-baa-ayaa-intro` | Sae99 [I]; Somali language [V, secondary] |
| `waxaa-cleft` | grammar | waxa(a) with the clitics (waxaan, waxaad, wuxuu, waxay) puts the focus after the verb; the normal way to say I want, my name is, I am a | *waxaan* + verb [I]; *wuxuu* [V-att: FLEURS] | `focus-baa-ayaa` | Sae99 [I] |
| `clause-linking-na-oo` | grammar | -na (and) on the first word of the second clause, oo between verbs and clauses sharing a subject, laakiin (but), and ama or mise (or) | — | `iyo-and-la-with` | Sae99 [I]; Orw95 [I] |
| `adjectival-verbs-yahay` | grammar | Adjectives used as predicates combine with the copula into one verb-like word, with their own negative forms | — | `copula-ahay-present`, `adjective-after-noun` | Sae99 [I] |
| `comparatives-ka-ugu` | grammar | ka + adjective for comparison (bigger than) and ugu + adjective for the superlative | *ugu waaweyn* [V-att: BBC Somali] | `adjectival-verbs-yahay`, `preverbal-prepositions` | Sae99 [I] |
| `can-want-modals` | grammar | kar (can) after the infinitive, rab and doon (want), and jecel (like, love) | *ka soo bixi kara* [V-att: FLEURS] | `present-general-aa` | Sae99 [I]; Orw95 [I] |
| `vocative-ow-ey-so` | grammar | Vocative endings for calling or addressing someone: masculine -ow and feminine -ey or -ay on names and address terms (verify the variants); the blunt calling words waryaa (to a man) and naa (to a woman) are recognised, not taught for use | *-ow*, *-ey* [I] | `noun-gender-so`, `kin-and-address-terms` | Sae99 [I] |
| `indefinite-and-negative-pronouns-so` | grammar | General nouns used as indefinites (qof someone, wax something, meel somewhere, mar some time, cid anyone) and their negative use with -na or -ba under ma for nobody, nothing, nowhere and never; there are no separate negative pronouns (verify the -na and -ba split) | *qof*, *wax*, *waxba* [I] | `negation-ma-so`, `question-words-so` | Sae99 [I] |
| `quantifiers-so` | grammar | Quantity words and their place: dhammaan and oo dhan (all), kasta and walba (every, each), qaar (some), badan (many, much), yar (few, little), and kuwa (the ones) as the plural pronoun head | *kasta*, *qaar* [I] | `numbers-with-nouns`, `adjective-after-noun` | Sae99 [I]; Orw95 [I] |
| `directional-soo-sii` | grammar | The preverbal adverbials: directional soo (towards the speaker or the point of reference) and sii (away, onwards), alone and with the prepositions (ka soo, u soo, ku soo), plus wada (together, all, completely) and kala (apart, separately; distinct from kala = ka + la); coming back, bringing, sending and going on depend on them | *ka soo* [V-att: FLEURS] | `preverbal-prepositions` | Sae99 [I] |
| `equality-and-similarity-so` | grammar | Equality and similarity: sida (like, as), la mid (the same as), isku mid (alike) and le'eg (equal in size or amount; verify), the partners of ka for comparison | *sida* [V-att: FLEURS] | `comparatives-ka-ugu` | Sae99 [I] |
| `time-frequency-duration-so` | grammar | Frequency and duration: mar (time, occasion) with numbers, kasta for every (every day, every time), muddo (a period), ka hor after a time phrase for ago, and ilaa for until and since (verify the since use) | *ka hor* [I] | `numbers-time`, `days-months-seasons` | Orw95 [I]; [I] |
| `adjective-plural-reduplication-so` | grammar | Many short adjectives describing a plural noun repeat their first syllable (weyn, waaweyn); not every adjective does, so the plural is learnt with the adjective | *waaweyn* [V-att: BBC Somali] | `adjective-after-noun`, `noun-plurals-so` | Sae99 [I] |
| `need-and-permission-so` | grammar | Need with u baahan (with a noun or a verbal noun), asking permission as a ma question with kar (may I), and allowed and forbidden on signs and in rules with oggol, bannaan and mamnuuc (verify which are most common) | *u baahan* [I] | `can-want-modals` | Orw95 [I]; [I] |
| `shopping-money-vocab` | vocabulary | Shops, quantities, change, mobile money and money transfer (xawaalad), the normal ways to pay and send money | *xawaalad* [I] | `numbers-time` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Buses, taxis, bajaaj, flights, tickets and fares | — | `directions-vocab` | CEFR |
| `health-vocab` | vocabulary | Illness, pain, the pharmacy and the clinic | — | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | Daily activities, including the prayer times many days are organised around | — | `common-verbs` | CEFR; [I] |
| `leisure-sports-vocab` | vocabulary | Football, music, visits, the weekend and family events | — | — | CEFR |
| `describing-people` | vocabulary | Appearance and character | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states, many as adjectival verbs | — | `adjectival-verbs-yahay` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Animals, plants and landscape, with the livestock words (camels, goats, sheep, cattle) at the centre | *geel*, *ari* [I] | — | CEFR; [I] |
| `clothing-vocab` | vocabulary | Everyday clothes and Somali garments | *garbasaar*, *guntiino*, *macawis* [I] | — | CEFR; [I] |
| `loanword-layers` | vocabulary | How loans are adapted and given a gender; the Arabic layer of religion, law and education, the Italian layer heard more in the South, and the English layer of technology and the diaspora | *garawati* [V, secondary]; *raadiyaha* [V, secondary] | `noun-gender-so` | Somali language [V, secondary] |
| `pitch-accent-so` | pronunciation | Pitch is part of the word: one high mora within the last two morae (a long vowel counts two); for most nouns high on the second-last mora goes with masculine and high on the last with feminine; it can separate gender pairs, singular and some plurals, and subject from object, and shifts or is lost in phrases; not written, modelled in audio, not scored at launch. Recognition only | — | `five-vowels-and-length` | Sae99 [I]; Somali language [V, secondary] |
| `vowel-harmony-so` | pronunciation | Each vowel has a front and a back quality that harmonise across a word, not shown in spelling; recognition only, never scored **Recognition only.** | — | `five-vowels-and-length` | Somali language [V, secondary] |
| `dh-r-variation` | pronunciation | Between vowels the North keeps dh and much of the South says and writes r (yidhi or yiri, odhan or oran); both are understood and both spellings are accepted | *yidhi* / *yiri* [I] | `retroflex-dh` | [I] |
| `everyday-connectors` | phrasing | and, but, then, after that, because and so, to join simple sentences | — | `clause-linking-na-oo` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, suggesting, accepting and declining, and fixing a time and place | — | `optative-ha-and-lets`, `numbers-time` | CEFR |
| `online-transactions` | phrasing | Paying and confirming with mobile money, sending money through a transfer company, and booking a ticket | — | `shopping-money-vocab` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, voice note or announcement | — | `everyday-connectors` | CEFR |
| `group-task-language` | phrasing | Suggesting, asking what others think and dividing a simple task | — | `optative-ha-and-lets` | CEFR |
| `polite-requests` | register | Requests with fadlan, with ii + verb, and as ma questions; softening with address terms | *fadlan* [I] | `preposition-fusion`, `imperative-so` | Orw95 [I]; [I] |
| `informal-messages` | register | Chat and voice-note style: shortened greetings, single letters for long vowels, dropped apostrophes and English words; recognised, and accepted in chat-style answers | — | `greetings-politeness` | [I]; FLEURS spelling [V] |
| `occasion-and-condolence-formulas` | register | Condolence after a death, wishes for Eid and Ramadan, congratulations on a wedding or a birth, and the replies each expects | *Allaha u naxariisto* [I] | `islamic-everyday-formulas` | [I] |
| `diaspora-english-mixing` | register | Diaspora speakers in the UK, US and elsewhere mix English words into Somali sentences; Okiri accepts the English words natives use and never requires them | — | `loanword-layers` | [I] |

**Placement.**
- **The preverbal prepositions and object pronouns are A2** *(judgement)*: the everyday requests
  (tell me, give me, help me) need them, and A2 interaction is about requests and invitations.
- **`subject-case-ku-tu` is A2, not A1**: A1 learners can avoid it by using *waa* and pronouns;
  storytelling at A2 cannot.
- **`waxaa-cleft` is A2** because *waxaan* + *rab* (I want) and the name chunk (*magac* + *-ayg-* + *-u*) style
  introductions are among the most frequent sentence frames [I]. Learners meet *waxaan* as a
  chunk at A1.
- **`pitch-accent-so` and `vowel-harmony-so` are recognition first.** The card plays models
  but does not score pitch or harmony at launch (`docs/languages/so.md` §4).
- **`diaspora-english-mixing` is A2** *(judgement)*: diaspora clips in the feed mix from the
  start, so the learner needs to know it is normal and accepted.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1. **Setting:** renting, offices and forms, radio
news (BBC Somali, VOA Somali, Radio Ergo), relaying between an elder and an English-speaking
relative.

**Concepts (41)**
- Grammar (18): `relative-clauses-so`, `reduced-verb-paradigm`, `in-complement-clauses`, `subordinate-verb-forms`, `conditional-haddii`, `conditional-lahaa`, `time-clauses-markii`, `reported-speech-yidhi`, `obligation-waa-in`, `purpose-si-u`, `verb-derivation-classes`, `verbal-nouns-so`, `negative-paradigms-full`, `information-structure-choice`, `already-still-yet-so`, `indirect-questions-so`, `discourse-particles-so`, `standard-spelling-and-word-division-so`
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `camel-and-pastoral-vocab`, `large-numbers-and-ordinals`
- Pronunciation (2): `connected-speech-so`, `north-south-accent-recognition`
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`
- Register (3): `formal-register`, `indirectness-and-face-so`, `formal-letter-conventions`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-so` | grammar | No relative pronoun: the clause follows the noun, the verb takes its relative form, and the article sits on the noun | *Qoysas ku nool Mudug* [V-att: Radio Ergo] | `remote-article-kii-tii`, `focus-baa-ayaa` | Sae99 [I] |
| `reduced-verb-paradigm` | grammar | Verbs whose subject is focused or relativised take the reduced paradigm: final -aa shortened to -a, the second-person t- forms and plural agreement neutralised toward the third-person masculine form, while third-person feminine keeps t- and first-person plural keeps n- (verify per tense); frequent in headlines and speech; met as chunks with yaa at A1 and produced for frequent persons at A2 | — | `relative-clauses-so` | Sae99 [I] |
| `in-complement-clauses` | grammar | Complement clauses with in (that), fused with clitics (inaan, inaad, inuu), after verbs of saying, wanting and knowing | *inuu* [V-att: FLEURS] | `waxaa-cleft` | Sae99 [I] |
| `subordinate-verb-forms` | grammar | The verb forms of subordinate and negative clauses (endings in -o) after in, haddii, si and ha | — | `in-complement-clauses`, `negation-ma-so` | Sae99 [I] |
| `conditional-haddii` | grammar | Real conditions with haddii and the subordinate verb, and haddii kale (otherwise) | *haddii kale* [I] | `subordinate-verb-forms` | Sae99 [I]; Orw95 [I] |
| `conditional-lahaa` | grammar | Infinitive + lahaa for would and would have, in hypotheticals and polite wishes | — | `conditional-haddii` | Sae99 [I] |
| `time-clauses-markii` | grammar | markii (when, past), marka (when, whenever), ka hor (before), kadib (after) and ilaa (until) | *marka* [V-att: FLEURS] | `subordinate-verb-forms`, `remote-article-kii-tii` | Sae99 [I] |
| `reported-speech-yidhi` | grammar | Direct quotation with yidhi is the norm in speech and news; indirect speech uses in-clauses after sheeg (say, tell); tenses are not shifted back | *sheegtay in* [V-att: Hiiraan] | `in-complement-clauses`, `irregular-verbs-so` | Sae99 [I] |
| `obligation-waa-in` | grammar | Obligation with waa in + subordinate verb (waa inaad), waa in la (it must be done), and khasab (compulsory) | — | `in-complement-clauses` | Sae99 [I] |
| `purpose-si-u` | grammar | Purpose with si + clitic + u + subordinate verb (so that, in order to), and si for the way something is done | *si* + clitic + *u* + subordinate verb [I] | `subordinate-verb-forms`, `preverbal-prepositions` | Sae99 [I] |
| `verb-derivation-classes` | grammar | The verb classes: plain verbs, causatives and middle verbs that mean doing for or to oneself (teach versus learn), and verbs of becoming made from adjectives | *bar*, *baro* [I] | `irregular-verbs-so`, `reflexive-is` | Sae99 [I] |
| `verbal-nouns-so` | grammar | The infinitive and the common verbal-noun endings used as subjects and objects and in news style | — | `future-doon` | Sae99 [I] |
| `negative-paradigms-full` | grammar | Negatives of the progressive (by person: -ayo, -aysid, -ayso, -ayno, -aysaan, -ayaan; verify), habitual, future and conditional, and aan in subordinate negatives | — | `negation-ma-so`, `past-progressive-ayay`, `future-doon` | Sae99 [I] |
| `information-structure-choice` | grammar | Choosing waa (no focus), baa or ayaa (focus before the verb) or waxaa (focus after) by what is new; the wrong choice sounds foreign even when it is understood | — | `focus-baa-ayaa`, `waxaa-cleft` | Sae99 [I] |
| `already-still-yet-so` | grammar | Somali has no perfect tense; already, still, not yet and recently are said with adverbs around the simple and progressive forms (weli still or yet, hore or horay before or already, dhowaan recently, hadda now; verify the inventory) | *weli* [I] | `past-simple-ay`, `negative-paradigms-full` | Sae99 [I] |
| `indirect-questions-so` | grammar | Questions inside a sentence (I don't know where, ask whether): the question word becomes a head noun with a relative clause (meesha, waxa, qofka, goorta), and whether is haddii or in with a yes-or-no frame (verify) | *meesha* [I] | `relative-clauses-so`, `in-complement-clauses` | Sae99 [I] |
| `discourse-particles-so` | grammar | The small spoken particles that soften, urge or seek agreement: bal (just, let's see), dee (come on, then), saw (isn't it so?, at the front), and haye and haa for agreement and back-channelling; inventory and force from attested captions only (verify) | *bal*, *dee*, *saw* [I] | `yes-no-questions-ma`, `imperative-so` | [I] |
| `standard-spelling-and-word-division-so` | grammar | Writing to the standard: long vowels doubled, fused markers and clitics written as one word (waan, buu, loo, ugu), the hyphen in compounds such as Af-Soomaali, the apostrophe kept; the target in formal items from B1, while chat spellings stay accepted in chat items | *Af-Soomaali* [I] | `alphabet-and-spelling-aloud`, `informal-messages` | Somali alphabet [V, secondary]; [I] |
| `work-and-study-vocab` | vocabulary | Workplace, school, university and exam words | — | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Phones, apps and the internet: Somali coinages next to the English loans most people use | — | `loanword-layers` | CEFR; [I] |
| `housing-vocab` | vocabulary | Renting, rooms, rent, utilities, repairs and neighbours | — | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Forms, ID, passports and travel documents, offices, appointments and fees; Somali names (given, father's, grandfather's) on forms | — | — | CEFR; [I] |
| `false-friends` | vocabulary | Loans whose Somali meaning has shifted from the source, keyed by native language (English, Arabic, Italian) | — | `loanword-layers` | [I] |
| `camel-and-pastoral-vocab` | vocabulary | The pastoral vocabulary that runs through poetry, proverbs and news: camels and their ages, herds, wells, grazing, nomadic moves | — | `nature-and-animals-vocab` | [I] |
| `large-numbers-and-ordinals` | vocabulary | Thousands and millions, ordinals (first, third), percentages, years and the money amounts in news | *saddexaad* [V-att: Caasimada] | `numbers-with-nouns` | CEFR; [I] |
| `connected-speech-so` | pronunciation | Clitics fusing with markers (waan, buu, loo), vowels merging across word edges, the voiced stops b, d, g softening to fricatives between vowels, and the shortened forms of fast speech | — | `pharyngeals-c-x`, `geminate-consonants` | [I] |
| `north-south-accent-recognition` | pronunciation | Recognising Northern (Hargeisa and Djibouti) and Benaadir (Mogadishu) accents in the feed, and Somali spoken in Kenya and Ethiopia's Somali Region; recognition only **Recognition only.** | — | `dh-r-variation` | [I] |
| `spoken-fillers` | phrasing | The frequent discourse markers used to hold the floor, soften and stall | — | — | [I]; CEFR |
| `idioms` | phrasing | Frequent fixed expressions, many from pastoral life, taken from attested captions only | — | `everyday-vocab` | CEFR; [I] |
| `sequencing-a-story` | phrasing | Telling a story or a film plot with the past forms, -kii/-tii, time clauses and sequence words | — | `remote-article-kii-tii`, `time-clauses-markii` | CEFR |
| `expressing-opinion` | phrasing | I think, in my view and I agree, with brief reasons | — | `in-complement-clauses` | CEFR |
| `cause-and-consequence` | phrasing | because, since, so, therefore and as a result | — | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining and asking for a fix, politely and indirectly | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Plans and hopes with the future, rab (want) + in + subordinate verb, and inshaa Allaah | — | `future-doon`, `in-complement-clauses` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts and videos, and asking and answering clarifications | — | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information of a clear short text or news item | — | `reported-speech-yidhi` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking do you mean, and confirming details | — | `yes-no-questions-ma` | CEFR |
| `informal-go-between` | phrasing | Relaying what is said between two people, for example between an elder and an English-speaking relative | — | `reported-speech-yidhi` | CEFR; [I] |
| `formal-register` | register | The register of news, offices and public speech: Mudane and Marwo as titles, Arabic-origin formal words, full forms and ayaa | — | `kin-and-address-terms` | [I] |
| `indirectness-and-face-so` | register | Softening refusals and bad news, not saying no bluntly, and reading indirect answers | — | `polite-requests` | [I] |
| `formal-letter-conventions` | register | Opening and closing formulas of formal letters and emails (applications, requests, complaints) | — | `formal-register` | [I] |

**Placement.**
- **Relatives and the reduced verb forms are B1** because news and radio (`cando.b1.listening`)
  are full of them, and headlines use them in every line [V-att: headlines read today].
- **`information-structure-choice` is B1** *(judgement)*: by B1 the learner knows each marker;
  choosing among them by what is new is what makes speech sound Somali.
- **`camel-and-pastoral-vocab` is B1**: it runs through proverbs, poetry and news on drought and
  livestock trade [I], and B1 is where the learner follows those.
- `north-south-accent-recognition` is recognition only; the grader never penalises either accent.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1. **Setting:** TV news and headlines, talk shows,
dramas, regional differences, politics reported neutrally.

**Concepts (31)**
- Grammar (8): `headline-news-style`, `relatives-with-prepositions`, `concessive-inkastoo`, `counterfactual-past`, `stacked-prepositions`, `modifier-linkers-oo-ee`, `topic-and-word-order`, `potential-mood-show`
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `arabic-loan-layer`
- Pronunciation (2): `focus-prosody-so`, `pitch-in-connected-speech`
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`
- Register (4): `professional-writing-register`, `north-south-lexical-differences`, `code-switching-awareness-so`, `clan-and-lineage-awareness`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `headline-news-style` | grammar | The news headline pattern (subject + oo + reduced verb), heavy ayaa, the la passive and verbal nouns in news writing and broadcasts | *Trump oo ku hanjabay* [V-att: Caasimada]; *Wasaaradda Gaashaandhigga oo sheegtay in* [V-att: Hiiraan] | `focus-baa-ayaa`, `impersonal-la`, `reduced-verb-paradigm` | News sites [V]; [I] |
| `relatives-with-prepositions` | grammar | Relative clauses whose gap is a place, instrument or person, kept by the preverbal preposition (the house I live in) | — | `relative-clauses-so`, `preposition-fusion` | Sae99 [I] |
| `concessive-inkastoo` | grammar | inkastoo, xitaa haddii and the like for although and even if | *inkastoo* [I] | `subordinate-verb-forms` | Sae99 [I] |
| `counterfactual-past` | grammar | Past counterfactuals with haddii and lahaa in both clauses, and regrets | — | `conditional-lahaa` | Sae99 [I] |
| `stacked-prepositions` | grammar | The order and meaning of two-preposition clusters and their fusions with la and object pronouns in long verb complexes; the fixed order of the verbal group (marker, subject clitic, object clitic and prepositions, adverbial soo, sii, wada or kala, verb; verify) | — | `preposition-fusion` | Sae99 [I] |
| `modifier-linkers-oo-ee` | grammar | oo and ee joining a noun to adjectives, relative clauses and appositions, and what the choice signals | — | `adjective-after-noun`, `relative-clauses-so` | Sae99 [I] |
| `topic-and-word-order` | grammar | Fronting a topic, moving phrases around the verb, and how word order and focus combine in long sentences | — | `information-structure-choice` | Sae99 [I] |
| `potential-mood-show` | grammar | show (perhaps) and the potential mood for possibility; show is produced at B2 and the potential paradigm is recognised at B2 and produced from C1 (forms to be checked by the AI reviewer passes against Saeed 1999 and attested captions) | — | `optative-ha-and-lets` | Sae99 [I] |
| `news-and-media-vocab` | vocabulary | Broadcast and online news vocabulary | *Wararka Maanta* [V-att: Hiiraan] | — | CEFR |
| `society-politics-vocab` | vocabulary | Government, parliament, federal member states, elections, security and humanitarian terms, in neutral wording for every polity | — | — | CEFR; [I] |
| `business-and-economy-vocab` | vocabulary | Trade, remittances, livestock export, prices and jobs | — | `shopping-money-vocab` | CEFR; [I] |
| `science-environment-vocab` | vocabulary | Drought, rainfall, climate, health and agriculture | *abaar* [I] | `weather-vocab` | CEFR; [I] |
| `arts-culture-vocab` | vocabulary | Songs, theatre, poetry, film and the names of their genres | *hees*, *gabay* [I] | — | CEFR; [I] |
| `word-building` | vocabulary | Nouns from verbs and adjectives (agent, abstract and place nouns) and verb families from derivation | — | `verb-derivation-classes`, `verbal-nouns-so` | Sae99 [I] |
| `arabic-loan-layer` | vocabulary | The Arabic-origin vocabulary of religion, law, administration and education, and its Somali near-synonyms with a different register | — | `loanword-layers` | Somali language [V, secondary]; [I] |
| `focus-prosody-so` | pronunciation | Pitch and stress on the focused phrase, the melody of lists and unfinished utterances, and how focus markers carry prosody | — | `pitch-accent-so` | [I] |
| `pitch-in-connected-speech` | pronunciation | Hearing subject marking, plural and gender pitch in normal-speed speech where spelling gives no clue. Recognition only | — | `pitch-accent-so`, `connected-speech-so` | Sae99 [I] |
| `argument-connectors` | phrasing | Moreover, however, on the other hand, in addition, consequently | — | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Although, even if, despite, whereas | — | `concessive-inkastoo` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions and building on others' ideas | — | `expressing-opinion` | CEFR |
| `hedging-and-nuance` | phrasing | Perhaps, it seems, as far as I know, and the conditional for tentativeness | — | `potential-mood-show` | CEFR |
| `online-collaboration` | phrasing | Linking to others' contributions and handling misunderstandings in a group thread | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing while keeping face, in person and online | — | `indirectness-and-face-so` | CEFR |
| `reformulating` | phrasing | In other words, that is to say, and restating to clear a misunderstanding | — | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments and significance of a detailed text or talk | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb and noun pairings that differ from the learner's language | — | — | CEFR; [I] |
| `professional-writing-register` | register | Reports, minutes and official email in standard Somali | — | `formal-letter-conventions` | CEFR; [I] |
| `north-south-lexical-differences` | register | Everyday words that differ between the North (Somaliland, Djibouti) and the South (Mogadishu and Benaadir), including the English and Italian loan layers; both are accepted | — | `northern-standard-awareness`, `dh-r-variation` | [I]; (verify list) |
| `code-switching-awareness-so` | register | Somali-English mixing in diaspora talk shows and vlogs, Arabic in religious speech, and where each is or is not appropriate | — | `diaspora-english-mixing` | [I] |
| `clan-and-lineage-awareness` | register | Recognising lineage and clan references in news and conversation, why asking someone's clan is sensitive, and why Okiri never asks; recognition only **Recognition only.** | — | `society-politics-vocab` | [I] |

**Placement.**
- **`headline-news-style` is B2** because `cando.b2.reading` and `cando.b2.listening` are news.
  The pattern "subject + *oo* + verb" opens a large share of Somali headlines [V-att: Caasimada,
  Hiiraan, Horseed headlines read today].
- **`clan-and-lineage-awareness` is recognition only** *(judgement)*. Learners need to recognise
  lineage references in news and conversation; producing them is never taught, and Kiri never
  asks about a learner's lineage (`docs/languages/so.md` §6).
- **`potential-mood-show` is recognition first at B2**, produced from C1; its forms need a
  reviewer's check (verify).

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1. **Setting:** proverbs in speech, poetry and song,
editorials, comedy and youth media.

**Concepts (24)**
- Grammar (3): `reference-tracking-long-text`, `literary-word-order`, `impersonal-la-formal`
- Vocabulary (5): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `poetry-genres-vocab`, `youth-and-diaspora-slang`
- Pronunciation (2): `expressive-intonation`, `fast-colloquial-speech-so`
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `religious-register-recognition`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `reference-tracking-long-text` | grammar | Keeping reference clear over long sentences with -kii/-tii, demonstratives and clitics instead of repeated nouns | — | `remote-article-kii-tii`, `modifier-linkers-oo-ee` | [I] |
| `literary-word-order` | grammar | Fronting, inversion and the freer order of literary prose, song and formal oratory | — | `topic-and-word-order` | [I] |
| `impersonal-la-formal` | grammar | la-passives and verbal nouns in official statements, reports and academic writing | — | `impersonal-la`, `verbal-nouns-so` | [I] |
| `academic-lexicon` | vocabulary | The vocabulary of academic and specialised writing in standard Somali | — | `word-building` | CEFR; [I] |
| `proverbs-and-references` | vocabulary | Proverbs (maahmaah) as used in speech, media and writing, and their shortened allusions; attested sources only | *maahmaah* [I] | `idioms` | [I] |
| `synonym-precision` | vocabulary | Choosing among Somali, Arabic-origin and English-origin near-synonyms by register and meaning | — | `arabic-loan-layer` | [I] |
| `poetry-genres-vocab` | vocabulary | The names and roles of the main verse and song forms (gabay, geeraar, jiifto, buraambur, hees) and the vocabulary used to talk about poets and poems | *gabay*, *buraambur* [I] | `arts-culture-vocab` | [I] |
| `youth-and-diaspora-slang` | vocabulary | Current slang of Somali youth in the Horn and the diaspora, including mixed Somali-English forms; recognition only, never graded as production **Recognition only.** | — | `code-switching-awareness-so` | [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, doubt and emphasis, and expressive vowel lengthening. Recognition only | — | `focus-prosody-so` | [I] |
| `fast-colloquial-speech-so` | pronunciation | Following fast, overlapping speech in talk shows, comedy and vlogs | — | `connected-speech-so`, `pitch-in-connected-speech` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and countering at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining proverbs, poems, religious and historical references and customs to outsiders and to diaspora relatives | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Fluent use of idioms and fixed expressions in conversation | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony, indirect criticism and understatement | — | `hedging-and-nuance` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing views | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Oral storytelling (sheeko) conventions and anecdotes | — | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining long, complex sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, double meanings and comic registers in media and conversation | — | — | CEFR |
| `written-cohesion` | phrasing | Linking long written text with connectors, reference and paragraphing | — | `argument-connectors` | CEFR |
| `register-switching` | register | Moving between formal, everyday and mixed Somali as the situation changes | — | `formal-register`, `code-switching-awareness-so` | CEFR; [I] |
| `online-tone-and-register` | register | Adapting tone and register to online audiences and platforms | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults, curses and taboo words and how strong they are, and why learners should not use them; recognition only **Recognition only.** | — | `youth-and-diaspora-slang` | CEFR; [I] |
| `literary-and-journalistic-register` | register | The registers of the novel, the short story, the editorial and broadcast news | — | `formal-register` | CEFR |
| `religious-register-recognition` | register | Recognising the register of sermons, religious programmes and quoted Arabic in news and speech, treated with respect; recognition only **Recognition only.** | — | `islamic-everyday-formulas`, `arabic-loan-layer` | [I] |

**Placement.** Proverbs (*maahmaah*) and the poetry genres are C1 concepts but appear in
content from B1 as recognised chunks *(judgement)*. Somali culture gives poetry an unusually
central place [I], so C1 is about using and explaining them. Slang, strong language and the
religious register are recognition only.

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1. **Setting:** classical verse, parliament and
diplomacy, regional radio, mediating between regions, generations and the diaspora.

**Concepts (17)**
- Grammar (3): `alliteration-and-verse-forms`, `maay-and-benaadir-recognition`, `fine-aspect-mood-choice`
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`
- Pronunciation (2): `prosody-for-precision`, `regional-accents`
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `alliteration-and-verse-forms` | grammar | How classical verse works: one alliterating sound carried through a whole poem, metre, and the poetic licence it allows in word forms; recognition and analysis only **Recognition only.** | — | `literary-word-order`, `poetry-genres-vocab` | [I] |
| `maay-and-benaadir-recognition` | grammar | Recognising Benaadir grammar and vocabulary and, as a separate language, Maay forms heard alongside Somali in the South; recognition only **Recognition only.** | — | `north-south-lexical-differences` | Somali language [V, secondary]; [I] |
| `fine-aspect-mood-choice` | grammar | Choosing among the tenses, moods and focus constructions to convey exact stance and emphasis, even under pressure | — | `counterfactual-past`, `information-structure-choice` | [I] |
| `connotation-and-nuance` | vocabulary | Connotation and social meaning of near-synonyms and loans | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Literary, archaic, pastoral and poetic vocabulary | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Using pitch, stress and timing so finer points of meaning are clear | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following Northern, Benaadir, Djibouti, Ethiopian Somali Region and Kenyan Somali accents, and Somali spoken by Maay speakers; recognition only **Recognition only.** | — | `north-south-accent-recognition` | CEFR; [I] |
| `allusion-and-wordplay` | phrasing | Allusions to proverbs, poems and songs, and wordplay | — | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining a text's slant, register, understatement and irony | — | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise degree and qualification | — | `synonym-precision` | CEFR |
| `genre-conventions` | phrasing | Conventions of reviews, reports, speeches and the main verse forms | — | `literary-and-journalistic-register` | CEFR; [I] |
| `managing-online-friction` | phrasing | Anticipating and calming misunderstandings and emotional reactions online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly others hardly notice | — | `idiomatic-fluency` | CEFR |
| `social-meaning-of-variation` | register | What Northern or Southern speech, English mixing, Arabic-heavy speech and youth slang say about a speaker, in the Horn and in the diaspora | — | `register-switching`, `north-south-lexical-differences` | [I] |
| `institutional-and-diplomatic-register` | register | Parliamentary, legal and diplomatic Somali | — | `professional-writing-register` | CEFR; [I] |
| `cross-cultural-mediation` | register | Mediating between communities: Somali-speaking regions, the Horn and the diaspora, generations within a family, and the learner's own | — | `explaining-cultural-references` | CEFR |

**Placement.** C2 adds three Somali grammar concepts (verse form, Maay and Benaadir
recognition, fine aspect and mood choice) to the shared C2 ids. Classical verse is analysis,
not production *(judgement)*.

---

## Vocabulary targets per level

**No measured CEFR-level Somali vocabulary figures exist, as far as I know** [I]. The map uses
the planning numbers of the Tagalog and creole maps: about **1,000, 2,000, 3,000, 5,000,
7,000+ and 10,000+ receptive lemmas**, cumulative, for A1 to C2. They are planning numbers, not
research findings, and should be revised once the spoken Somali frequency list exists
(`docs/languages/so.md` §2).

**What counts as a lemma in Somali** (a proposal for the lemmatiser) *(judgement)*:
- **Nouns:** the bare singular is the lemma; the article, demonstrative, possessive and subject
  forms (-ka, -kii, -kan, -kayga, -ku and their t- and assimilated variants) are inflection. The
  plural is the same lemma, but irregular plurals are listed so learners meet them.
- **Verbs:** the root (the singular command form) is the lemma. Tense, mood and agreement
  endings, fused clitics and preverbal prepositions never count. Derived verbs whose meaning is
  not predictable (many causatives and middle verbs, as in teach and learn) count as their own
  lemmas, as dictionaries list them.
- **Adjectives:** the bare form is the lemma, including its use with the copula.
- **Clitics and markers** (*waa*, *baa*, *ayaa*, *waxaa*, *ma*, *u*, *ku*, *ka*, *la* and their
  fusions) are function words, one lemma each, pinned so a noisy corpus cannot drop them.
- **Loans** count as lemmas and are tagged by origin (Arabic, Italian, English) so content can
  track the formal Arabic layer. English spans in diaspora speech are counted separately and do
  not count as Somali lemmas.
- **Spelling variants** (short for long vowels, dh/r, a missing apostrophe) are folded to one
  lemma by the normaliser before counting.

Somali suffixes article, possessive and demonstrative forms to nouns and fuses clitics with
markers, so **word-form frequency lists badly under-rank nouns and verbs**. Counts must be made
on lemmas after suffix stripping and normalisation, then checked by hand for the top 2,000.

---

## Pronunciation inventory notes (for the pronunciation card)

The full pronunciation and phoneme notes (IPA tables, sound and spelling, prosody, connected
speech, varieties, one entry per pronunciation concept, speech technology) are in
`docs/curriculum/phonology/so.md`; the frequency plan is `docs/curriculum/frequency/so.md`.

- **Vowels:** five vowel qualities, each short or long [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09]; length is written double and is
  contrastive [I]. Each vowel also has a front and a back variant that harmonise across the
  word [V, secondary]; harmony is not written and is not scored (`vowel-harmony-so`).
- **Pharyngeals:** c (voiced, [ʕ]) and x (voiceless, [ħ]) [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09]. The most important consonant feedback for
  English, Spanish, Chinese, Portuguese and French speakers, who have neither; Hindi speakers
  also lack them. Learners delete c and replace x with h.
- **q** is uvular and is [χ] in syllable coda [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09]; its variation between a stop and a voiced
  fricative between vowels in speech is [I]; **kh** is a
  velar or uvular fricative in Arabic loans; **g** is always hard.
- **dh** is retroflex (/ɖ/, a flap [ɽ] between vowels) [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09] and alternates with **r** between vowels in much of the South [I]
  (`dh-r-variation`). Both are accepted.
- **The glottal stop** is written (') only inside and at the end of words [V, secondary];
  vowel-initial words begin with an unwritten glottal onset, so word-initial *c* contrasts with
  that onset [I].
- **b, d, g between vowels** soften to fricatives (roughly [β ð ɣ]) [V Wikipedia Somali language, en.wikipedia.org/wiki/Somali_language, read 2026-12-09]; intervocalic *d* can sound
  like English *th* in *the* [I] (`connected-speech-so`).
- **Double consonants** are longer and contrastive [I].
- **Pitch:** pitch is phonemic; scholars disagree on whether Somali is a pitch-accent or a tone
  language [V, secondary]. One mora (the final or penultimate) carries the single high pitch of the word [V Wikipedia Somali phonology, en.wikipedia.org/wiki/Somali_phonology, read 2026-12-09] (a long vowel
  counts two [I]); for most nouns, high on the second-last mora goes with masculine and high on
  the last with feminine, and phrases shift or remove the accent [I, Sae99; verify]. It can
  distinguish gender pairs, singular and plural, and subject and object forms [I]. The card plays the pitch pattern but does not score it at launch.
- **No p, v or z** in native words [V, secondary]; English loans with p and v are usually said
  with b and f [I].
- **Stress** is not a separate system from pitch for teaching purposes *(judgement)*.

The pronunciation card can align with Omnilingual `som_Latn` (Apache-2.0) or MMS `som`
(pre-commercial only) (`docs/languages/so.md` §4). Reference audio should come from Northern
standard speakers, with a Benaadir alternative for each recognition concept.

---

## Contrast notes per native language

Notes on concepts, not new concepts, keyed by id.

### English (en), including Somali-British and Somali-American heritage learners

- `pharyngeals-c-x`, `uvular-q-and-kh`, `retroflex-dh`: none exist in English; the most
  frequent heritage gap too [I]. Prioritise in feedback.
- `five-vowels-and-length`: English vowel reduction blurs final vowels, which carry tense and
  agreement (-aa, -ay, -o). Length must be heard before it can be spelled.
- `noun-gender-so`, `plural-gender-polarity`: English has no grammatical gender; plurals that
  switch gender surprise everyone.
- `waa-declarative`, `focus-baa-ayaa`, `information-structure-choice`: English marks focus with
  stress; Somali marks it with a word. Heritage speakers often overuse *waa* or drop markers.
- `preverbal-prepositions`: English prepositions sit before the noun; Somali's sit before the
  verb.
- `relative-clauses-so`: no who, which or that.
- `diaspora-english-mixing`: heritage learners already mix; reassure them that the mixed Somali
  they hear at home is real Somali, and teach the Somali word alongside.

### Spanish (es)

- `five-vowels-and-length`: the same five qualities, an advantage; length is new.
- `noun-gender-so`: grammatical gender is familiar, but the Somali gender of a noun rarely
  matches the Spanish one, and plurals can switch gender.
- `subject-clitics-so`: pro-drop transfers well; the clitics are like a second set of pronouns.
- `pharyngeals-c-x`: Spanish *j* is close to *kh*, not to *x*; the throat sounds are new.
- `geminate-consonants`: Spanish *rr* helps with *rr*; other double consonants are new.

### Chinese, Simplified (zh-Hans)

- `pitch-accent-so`: pitch matters, which Mandarin speakers grasp quickly; warn that Somali
  pitch marks grammar (gender, case), not each syllable's meaning.
- `verb-agreement-so`, `definite-article-ka-ta`: Mandarin has almost no inflection; the suffixes
  are the main load. Teach them visually, one slot at a time.
- `focus-baa-ayaa`: Mandarin *shì … de* gives a useful parallel for focus.
- `question-words-so`: question words in the focus position, not in place as in Mandarin.
- `alphabet-and-spelling-aloud`: pinyin letter values mislead (x, q, c are different sounds).

### Hindi (hi)

- `alphabet-and-spelling-aloud`: Roman-script Hindi habits (dh for an aspirated stop, x for
  ks) mislead; Somali dh is retroflex and unaspirated, x is pharyngeal.
- `retroflex-dh`: Hindi retroflex ड is close, an advantage.
- `islamic-everyday-formulas`, `arabic-loan-layer`: Urdu-influenced speakers recognise many
  Arabic-origin words and formulas; check false friends (`false-friends`).
- `preverbal-prepositions`: Hindi postpositions follow the noun; Somali's stand before the verb.
- Word order: both languages are verb-final in many clauses [I], a real advantage.
- `kin-and-address-terms`: respect through kin terms is familiar.

### Portuguese, Brazil (pt-BR)

- `five-vowels-and-length`: Brazilian vowel reduction and nasal vowels must be suppressed;
  Somali has neither.
- `retroflex-dh`, `pharyngeals-c-x`: new sounds; Brazilian initial r (a back fricative) is
  sometimes heard as x by learners.
- `noun-gender-so`: gender helps the idea of agreement but not the assignments.
- `loanword-layers`: Italian loans in Somali are often transparent to Portuguese speakers.

### French (fr)

- `noun-gender-so`: gender is familiar but assignments differ.
- `pharyngeals-c-x`: the French uvular r is not *x*; *x* is further down in the throat.
- `uvular-q-and-kh`: the French r position helps with q, an advantage.
- `five-vowels-and-length`: French has no contrastive length; Djibouti Somali carries French
  loans [I], which French speakers may hear in the feed.
- `focus-baa-ayaa`: *c'est … qui* gives a useful parallel.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These are proved by listening and multiple choice, never by
   typed or spoken production:

   - `vowel-harmony-so`
   - `north-south-accent-recognition`
   - `clan-and-lineage-awareness`
   - `youth-and-diaspora-slang`
   - `strong-language-awareness`
   - `religious-register-recognition`
   - `alliteration-and-verse-forms`
   - `maay-and-benaadir-recognition`
   - `regional-accents`
   - `pitch-accent-so` (added 9 Dec 2026, resolver; pronunciation, not counted for level-up)
   - `pitch-in-connected-speech` (added 9 Dec 2026, resolver)
   - `expressive-intonation` (added 9 Dec 2026, resolver)

   `vowel-harmony-so` is proved by a listen-and-choose item (front or back variant). Two of them are grammar (`alliteration-and-verse-forms`, `maay-and-benaadir-recognition`), and the mastery rule
   wants one productive use for grammar. They need the same recognition-only exemption that
   `ln.md` §12 asks the FE-21 owner for.
2. **Spelling tolerance.**
   - **Double vowels:** single-for-double accepted in chat-style answers at every level; flagged
     (not failed) in formal items from B1.
   - **Apostrophe:** never required.
   - **Word division of fused markers:** below B1, split clitics (*waa aan* for *waan*, *ma aad*
     for *miyaad*) are accepted and flagged, never failed; from B1, formal items score word
     division (`standard-spelling-and-word-division-so`).
   - **dh or r:** both accepted at every level.
   - **c, x, h, q, k:** confusions are errors, because they change words.
3. **Sentence-marker grading.** Grammar items on *waa*, *baa*/*ayaa* and *waxaa* need matchers at
   the marker level: the marker, the fused clitic, and the verb form it requires (full or
   reduced). "Wrong marker but understandable" is a different error from a wrong verb ending.
4. **Code-switching grading.**
   - **Accept:** answers whose Somali frame is right and whose English words are ones natives
     use; any pure-Somali answer.
   - **Flag, don't fail:** heavy English where the item asks for formal register (B1 and up).
   - **Never require:** an English insertion.
5. **Regional forms.** Benaadir words and forms are accepted and labelled; Maay is never graded.
6. **Attestation for idiom, proverb and slang.** Following `ln.md` §12, idiom, proverb, poetry
   and slang items use only expressions attested in Okiri's captions or a cited source, never
   invented ones.

---

## Judgement calls to verify

1. **Every level placement tagged [I] or *(judgement)*,** starting with:
   - the sentence markers at A1 (`waa-declarative`, `focus-baa-ayaa-intro`);
   - three tenses at A1;
   - the preverbal prepositions and object pronouns at A2;
   - `subject-case-ku-tu` at A2.

   Check them against Orwin's *Colloquial Somali* order (AI reviewer passes) and against the
   order in which the forms appear in graded clip-pool content. No native speaker is available.
2. **Every example form in this file without [V-att]** (all [I]) needs the AI reviewer check plus an attestation ([V-att]) in captions or a cited source
   before content is written on it. In particular:
   - the possessive suffix forms and their short kin-term forms;
   - the plural examples and `plural-gender-polarity`;
   - `numbers-with-nouns` (the feminine counting form);
   - `potential-mood-show`.
3. **The baa versus ayaa style claim** (speech against news): confirm with the spoken frequency
   list (`focus-baa-ayaa`).
4. **The dh/r policy:** Okiri writes dh and accepts r. Check against Northern and Southern
   caption counts in the clip pool, and watch learner reports, that neither group finds Okiri's
   text marked. No native reviewer is available.
5. **The recognition-only list:** confirm which items natives do not produce, especially
   `clan-and-lineage-awareness` (should any of it be productive, for example understanding
   kinship terms in genealogy talk?) and `alliteration-and-verse-forms`.
6. **`question-intonation` left out:** check whether intonation-only yes/no questions are
   frequent in casual speech.
7. **`inclusive-exclusive-we-so`:** how consistently Southern and diaspora speakers keep the
   annaga/innaga contrast; the grader may need to accept either.
8. **Vocabulary targets:** no Somali per-level vocabulary measurement exists that I know of; the
   planning numbers follow the Tagalog and creole maps.
9. **Heritage placement:** place heritage speakers by what they produce, not what they
   understand. Their receptive level may be two bands above their productive one.
10. **Moved and omitted shared ids:** `clothing-vocab` to A2; `question-intonation` left out.
11. **Pronunciation scoring:** confirm that no vendor offers Somali pronunciation assessment
    (Azure's list does not [V]) and choose the own-model route (`docs/languages/so.md` §4).
12. **Days of the week** (`days-months-seasons`): check how learner materials present the
    Arabic-origin day names and whether the week is taught from Saturday.

13. **Relative clauses at B1** (coverage `g-relative-basic`, `late:`; migration, 9 Dec 2026):
    the domain's latest level is A2. Check against clip-pool A2 lines whether relative clauses
    beyond chunks are needed earlier.
14. **[I] forms added during the resolution** (review owner row; old verdict open item 1): the
    reduced paradigm per tense, the plural imperative classes (*-ya*, *-ada*), the pitch–gender
    rule and the *-e*/*-o* tendencies, the negative present and progressive person forms,
    *-ood*, *kuma*/*tuma*, 'why' with *u*, *xaggee* as standard, the verbal-group order and the
    glosses of *wada*/*kala*; and the forms of the 13 concepts added on 9 December. Each needs
    caption attestation or a grammar read at the source before content is written on it.
15. **Legal** (review owner row; old open item 2): whether the FLEURS text inherits FLoRes's
    CC BY-SA 4.0 (treated as yes); Common Crawl's advice to take counsel before commercial use
    of FineWeb-2; whether the ODC-By notice in Credits is enough for a bundled table.
16. **Ranking source** (review owner row; old open item 3): the pool and radio transcripts that
    replace FLEURS as the ranking primary do not exist in volume; A1–A2 lists stay hand-pinned
    until they do; the FineWeb-2 lemma yield is to be computed once the analyser exists.
17. ***baa* in speech** (review owner row, log D2; see call 3): spoken frequency and
    cliticised *baa* in writing are uncounted.
18. **`question-intonation`** (review owner row, log D6; see call 6): settle by counting
    intonation-only yes/no questions in clip-pool captions and audio.
19. **Code follow-up** (review owner row; old open item 6): `recognitionOnlyIds` must carry the
    12 recognition-only ids when Somali is coded, and FE-21 owes the exemption for
    `alliteration-and-verse-forms` and `maay-and-benaadir-recognition`.
20. **Attested multi-word fragments** in example cells (review owner row, log D4): a ruling from
    the `can-do.md` §3 owner.
21. **`docs/curriculum/README.md` index row** (review owner row, B10): still 206; should read
    55/51/41/31/24/17 = 219. Outside session 8's files.
22. **Per-block mastery criteria** (review owner row, log D7): 183 notes entries use the
    category default; refining them is content-authoring work.
23. **Leipzig Somali corpus** (review owner row; old open item 10): try the download page by
    ordinary means as a CC BY written cross-check; never bypass the bot check.
24. **Pitch mark on pronunciation cards** (old notes question 5): an acute on the high-pitched
    vowel on cards only, or audio only.
25. **Osmanya and Wadaad's writing** (old notes question 7): culture notes only, or a C2
    recognition concept.
26. **Frequency primary** (migration, 9 Dec 2026): the gate names FLEURS `so_so` (text treated
    as CC BY-SA 4.0) as the primary because the interim primary, Okiri's own pool transcripts,
    does not exist yet; confirm the switch to the pool once it reaches about 1.5–2M words
    (`docs/curriculum/frequency/so.md`).

---

## Sources

**Checked today (8 December 2026):**
- **Saeed, J. I. (1999).** *Somali.* London Oriental and African Language Library 10.
  Amsterdam and Philadelphia: John Benjamins. Bibliographic details checked through Glottolog
  (https://glottolog.org/resource/reference/id/14892). The text was not re-read.
- **Saeed, J. I. (1993).** *Somali Reference Grammar.* 2nd revised ed. Kensington, MD: Dunwoody
  Press. Glottolog (https://glottolog.org/resource/reference/id/80343). Not re-read.
- **Somali language** (Wikipedia, https://en.wikipedia.org/wiki/Somali_language) [V, secondary],
  read for: dialect groups and the Northern basis of the standard; Maay's status; official
  status by country; Arabic (about 20%), Italian (about 300 words) and English loans; focus
  markers; vowel harmony; pitch.
- **Somali phonology** (Wikipedia, https://en.wikipedia.org/wiki/Somali_phonology), read
  2026-12-09 in the evidence pass for the single high mora on the final or penultimate mora and
  the epenthetic glottal stop before word-initial vowels (its tone and phonotactics sections
  carry a no-sources notice) [V, secondary]; "Somali language" and "Somali alphabet" were
  re-read the same day.
- **Somali alphabet** (Wikipedia, https://en.wikipedia.org/wiki/Somali_alphabet)
  [V, secondary], read for: October 1972; no p, v, z; 21 consonants and five vowels; the
  digraphs; the apostrophe; tone not marked; Osmanya and Wadaad's writing.
- **FLEURS `so_so`** transcripts (https://huggingface.co/datasets/google/fleurs/tree/main/data/so_so),
  for attested forms and the spelling-variation evidence.
- **Somali news pages read today** for attested forms: BBC News Somali
  (https://www.bbc.com/somali), VOA Somali (https://www.voasomali.com/), Hiiraan Online
  (https://www.hiiraan.com/), Caasimada Online (https://www.caasimada.net/), Goobjoog
  (https://goobjoog.com/), Horseed Media (https://www.horseedmedia.net/), Radio Ergo
  (https://www.radioergo.org/), Hadhwanaag (https://www.hadhwanaag.ca/).
- **Azure Speech language support** (pronunciation assessment: 33 locales, no so-SO):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support.

**From knowledge, not checked in this session [I]:**
- Orwin, M. (1995). *Colloquial Somali.* London: Routledge.
- Zorc, R. D. & Osman, M. M. (1993). *Somali-English Dictionary with English Index.* 3rd ed.
  Kensington, MD: Dunwoody Press.
- Saeed, J. I. (1984). *The Syntax of Focus and Topic in Somali.* Hamburg: Buske.
- Lecarme, J. on Somali nominal tense and the determiner system (articles 1990s–2000s).
- Andrzejewski, B. W. on Somali poetry and the alliteration rule.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`;
- `docs/curriculum/es.md`, `sw.md`, `ht.md`, `tl.md`, `ln.md` (format, recognition-only
  convention);
- `docs/language-opportunity-research.md` (Somali row, §4.4, S6–S8);
- `docs/african-languages.md` (Somali ASR, TTS, text and rubric rows);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/vocabulary-frequency-plan.md` and `docs/lingala-frequency.md`;
- `docs/languages/so.md` (the launch brief that goes with this map).

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, built on 9 December 2026 (session 8
migration) from the interim completeness check (old `notes/so.md` §1, checklist G1–G30, P1–P6,
V1–V4, R1–R4, S1–S3) and this map. Every universal domain of STANDARD §3.3 has a row; the one
shared id the map leaves out (`question-intonation`) has an `n/a` row; every Somali concept that
is neither a shared id nor named in a domain row is in a `specific` row. Two domains start after
their latest level and carry `late:` (`g-relative-basic`, `p-intonation`); both are judgement
calls below. No domain needed a new concept. Notes on what each row means are in
`docs/curriculum/notes/so.md`; evidence tags as in the header.

```coverage
g-nominal-classification | noun-gender-so, plural-gender-polarity | Two genders, carried by the article (-ka/-ta), agreement and, in speech, pitch; many plurals take the other gender's article [I, Sae99]; no noun classes or classifiers
g-determiners-definiteness | definite-article-ka-ta, remote-article-kii-tii, demonstratives-so | Definiteness by noun suffix (-ka/-ta and variants, remote -kii/-tii); no indefinite article (bare noun = a, some) [I]
g-number | noun-plurals-so, numbers-with-nouns, adjective-plural-reduplication-so | Plural patterns learnt per noun; counted noun after the numeral in a counting form [I]
g-personal-reference | independent-pronouns-so, subject-clitics-so, inclusive-exclusive-we-so, verb-agreement-so | Independent pronouns optional, subject clitics near-obligatory; inclusive/exclusive we [I]
g-present-nonpast | present-general-aa, present-progressive-ayaa | Present general (-aa) and present progressive (-ayaa) [I]
g-core-irregular-verbs | copula-ahay-present, have-leeyahay, irregular-verbs-so | be and have at A1; the prefixing verbs (say, come, be placed, know) at A2 [I]
g-copula-existential | waa-declarative, copula-ahay-present, existential-waxaa-jira, location-joog-and-yaal | Zero copula after waa with a third-person noun predicate; there is = waxaa jira; location by joog/yaal [I]
g-possession | possessive-suffixes-so, have-leeyahay, genitive-possession-so | Possessive suffixes by gender; leeyahay/leh for have; possessed-possessor genitive at A2 [I]
g-negation-basic | negation-ma-so | ma + negative verb forms; maya for no [I]
g-questions-basic | yes-no-questions-ma, question-words-so, focus-baa-ayaa-intro | Yes/no questions by the marker ma; question words take the focus position [I]
g-modification-basic | adjective-after-noun, adjectival-verbs-yahay | Adjective after the noun; predicative adjectives fuse with the copula (A2) [I]
g-space-basic | location-joog-and-yaal, preverbal-prepositions, directional-soo-sii | A1 location verbs and place nouns; the four preverbal prepositions and soo/sii direction at A2 [I]
g-modality-basic | likes-and-dislikes, can-want-modals, need-and-permission-so | A1 want and like (rab, jecel + infinitive) in likes-and-dislikes; kar (can) and the modal system analysed at A2 [I]
g-future-near | present-progressive-ayaa, future-doon | Arranged plans with the present progressive at A1; infinitive + doonaa at A2 [I]
g-past-core | past-simple-ay | Simple past root + -ay [I]
g-past-aspect | past-progressive-ayay, past-habitual-jiray | Past progressive (-ayay) for background and infinitive + jiray for past habits [I]
g-future-simple | future-doon | Infinitive + doonaa [I]
g-object-reference | object-clitics-so, preposition-fusion | Object clitics i, ku, na/ina, idin; no third-person object clitic; fusion with prepositions [I]
g-reflexive-middle | reflexive-is, verb-derivation-classes | is (self, each other) and isku at A2; middle verbs (-o, -an) at B1 [I]
g-imperative | imperative-so, optative-ha-and-lets | Bare-root singular, class-based plural, ha + -in/-ina prohibitions; ha + -o optative and aan + -no let's [I]
g-comparison | comparatives-ka-ugu, equality-and-similarity-so | ka + adjective (than), ugu + adjective (most); sida, la mid for equality [I]
g-adverbs | directional-soo-sii, time-frequency-duration-so, purpose-si-u | No adverb-forming suffix [I]: preverbal adverbials (soo, sii, wada, kala) and time/frequency phrases at A2; manner with si + noun or adjective in purpose-si-u (B1)
g-time-relations | present-progressive-ayaa, time-frequency-duration-so, already-still-yet-so | In progress with -ayaa (A1); ago (ka hor), since/until (ilaa), duration (muddo) at A2; already, still, yet by adverb at B1 (no perfect) [I]
g-deixis | demonstratives-so | Demonstrative suffixes -kan/-tan, -kaas/-taas and free forms [I]
g-quantity | quantifiers-so, numbers-with-nouns | dhammaan, oo dhan, kasta, walba, qaar, badan, yar, kuwa [I]
g-relative-basic | relative-clauses-so, reduced-verb-paradigm | late: Somali relatives have no relative pronoun and need the relative and reduced verb forms, which the map teaches together at B1 where news and radio need them (map B1 placement note); A2 meets them only inside chunks; map judgement call 13 [I]
g-necessity-obligation | need-and-permission-so, obligation-waa-in | u baahan (need) at A2; waa in + subordinate verb (must) at B1 [I]
g-word-order-clauses | waa-declarative, information-structure-choice, subordinate-verb-forms, topic-and-word-order | Main clauses carry a sentence marker (waa, baa/ayaa, waxaa) and are verb-final by default with the verbal group (clitics, prepositions, adverbials) before the verb; subordinate clauses use the subordinate verb forms; topic and order variation at B2 [I, Sae99]
g-case-system | subject-case-ku-tu, genitive-possession-so | Subject (nominative) vs absolutive marked on the article (-ku/-tu) and by pitch; genitive endings on some feminine possessors [I, Sae99]
g-conditional-hypothesis | conditional-haddii, conditional-lahaa | Real conditions with haddii; infinitive + lahaa for would [I]
g-mood-intro | optative-ha-and-lets, subordinate-verb-forms, potential-mood-show | Optative (ha + -o) at A2, subordinate forms at B1, potential (show) at B2 [I]
g-anteriority-past | already-still-yet-so, time-clauses-markii | No separate pluperfect in the map's description [I]: anteriority by the simple past with hore/horay and ka hor/kadib time clauses
g-pronoun-system-extended | demonstratives-so, possessive-suffixes-so, indefinite-and-negative-pronouns-so, quantifiers-so | Free demonstrative and possessive forms, kuwa (the ones), general nouns as indefinites; interrogatives in question-words-so [I]
g-relative-extended | relative-clauses-so, relatives-with-prepositions, modifier-linkers-oo-ee | Prepositions in relatives and the oo/ee linkers at B2 [I]
g-nonfinite-basic | verbal-nouns-so, can-want-modals, future-doon, clause-linking-na-oo | Infinitive + auxiliary (kar, doon, jir) and oo verb chains; verbal nouns at B1 [I]
g-reported-speech-basic | reported-speech-yidhi | Direct quotation with yidhi; in-clauses after sheeg [I]
g-negation-extended | negative-paradigms-full, indefinite-and-negative-pronouns-so | Negatives of every tense and mood; nobody, nothing, never with -na/-ba under ma [I]
g-passive | impersonal-la, impersonal-la-formal | No morphological passive; the impersonal subject la does the work [I, Sae99]
g-counterfactual-past | counterfactual-past, conditional-lahaa | lahaa forms for would have [I]
g-mood-full | potential-mood-show, subordinate-verb-forms, fine-aspect-mood-choice | Potential, subordinate and optative choice; fine mood choice at C2 [I]
g-reported-speech-full | reported-speech-yidhi, indirect-questions-so | Tenses are not shifted back; indirect questions by head noun + relative or haddii [I]
g-future-anteriority | time-clauses-markii, future-doon | No future-perfect form in the map's description [I]: marka/kadib clauses with the future or progressive
g-causative | verb-derivation-classes | Causative derivation (-i, -sii) in the verb classes [I]
g-information-structure | focus-baa-ayaa-intro, focus-baa-ayaa, waxaa-cleft, information-structure-choice, topic-and-word-order | The core of Somali grammar: focus markers, the waxaa cleft and topics [I, Sae99]
g-nonfinite-advanced | verbal-nouns-so, relative-clauses-so, reduced-verb-paradigm | No participle class: relative verb forms and verbal nouns fill the role [I]
g-indefinites | indefinite-and-negative-pronouns-so, quantifiers-so | General nouns (qof, wax, meel, mar, cid) as indefinites [I]
g-literary-forms | alliteration-and-verse-forms, literary-word-order | Verse alliteration and freer literary order (recognition) [I]
g-sequence-of-tenses | reported-speech-yidhi, fine-aspect-mood-choice | No backshift in reported speech; tense and mood choice across clauses at C2 [I]
g-formal-syntax | headline-news-style, literary-word-order, impersonal-la-formal | Headline and formal written syntax [I]
g-aspectual-periphrases | past-habitual-jiray, present-progressive-ayaa, fine-aspect-mood-choice | Infinitive + jir (habitual), -ayaa progressive, fine aspect choice at C2 [I]
g-nominal-style | headline-news-style, verbal-nouns-so | Verbal nouns and headline compression [I]
p-segmental-inventory | five-vowels-and-length, pharyngeals-c-x, uvular-q-and-kh, retroflex-dh, glottal-stop-apostrophe, geminate-consonants, diphthongs-so | Pharyngeals, uvular q, retroflex dh, vowel length, geminates [I]
p-sound-spelling | alphabet-and-spelling-aloud, glottal-stop-apostrophe, standard-spelling-and-word-division-so, dh-r-variation | 1972 Latin alphabet; doubled vowels; apostrophe; dh/r [V-doc: so.md, secondary reading]
p-alphabet-script | alphabet-and-spelling-aloud | Latin script; no script-* track
p-prosody-word | pitch-accent-so, vowel-harmony-so | Pitch accent (recognition only) and vowel harmony (recognition only) [I]
p-intonation | focus-prosody-so, expressive-intonation, prosody-for-precision | late: yes/no questions are marked by ma, not intonation (shared:question-intonation is n/a); the map teaches intonation of focus and emphasis after pitch, from B2 to C2 (focus-prosody-so B2, expressive-intonation C1, prosody-for-precision C2; map judgement calls 6 and 18)
p-connected-speech | connected-speech-so, fast-colloquial-speech-so, pitch-in-connected-speech | Clitic fusion, vowel merging, b/d/g lenition [I]
p-varieties | dh-r-variation, north-south-accent-recognition, regional-accents, maay-and-benaadir-recognition | Northern standard taught; Benaadir accepted; Maay recognised at C2 [I]
r-address-system | kin-and-address-terms, vocative-ow-ey-so, greetings-politeness | No T/V pronoun: respect by address terms and vocatives [I]
r-spoken-vs-written | informal-messages, standard-spelling-and-word-division-so, formal-register | Chat spelling vs the standard; baa more in speech, ayaa in writing (verify) [I]
r-register-levels | formal-register, indirectness-and-face-so, register-switching | Formal news and office register vs everyday speech [I]
r-informal-and-youth | youth-and-diaspora-slang, informal-messages, diaspora-english-mixing, strong-language-awareness | Diaspora and youth speech, recognition first [I]
v-variety-and-borrowing | loanword-layers, arabic-loan-layer, north-south-lexical-differences, diaspora-english-mixing | Arabic, Italian and English loan layers; Northern and Southern words [V-doc: so.md, secondary reading]
v-confusable-verbs | verb-derivation-classes, directional-soo-sii, location-joog-and-yaal | The confusions are lexical-derivational: teach/learn (bar/baro), the soo/sii direction of bring, send and come back, and joog/yaal (be at, people vs things) [I]
v-institutional-lexicon | everyday-admin-vocab, formal-letter-conventions, institutional-and-diplomatic-register | Offices, forms and three-part names; formal letters; parliamentary and legal register at C2 [I]
shared:question-intonation | n/a | Yes/no questions are marked by the marker ma (miyaa, ma aha?, saw), not by intonation alone [I]; left out by map judgement call 6, re-added at A1 if clip-pool captions show intonation-only questions are frequent (call 18)
specific | iyo-and-la-with, in-complement-clauses, discourse-particles-so, concessive-inkastoo, stacked-prepositions, reference-tracking-long-text | Somali grammar concepts with no single domain: iyo vs preverbal la, in-clauses, spoken particles, inkastoo concessives, stacked preverbal prepositions, long-text reference tracking
specific | islamic-everyday-formulas, northern-standard-awareness, occasion-and-condolence-formulas, code-switching-awareness-so, clan-and-lineage-awareness, religious-register-recognition | Somali register concepts: religious formulas, the Northern standard and its accepted variants, occasion formulas, code-switching, clan sensitivity
specific | camel-and-pastoral-vocab, large-numbers-and-ordinals, poetry-genres-vocab | Culture-bound and news vocabulary with no domain: pastoral lexicon, news numbers, poetry genres
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Somali bundle loaded by language code (`so`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (55 concepts)

```concepts
noun-gender-so | Masculine and feminine nouns | grammar | A1 | - | cando.a1.grammar, cando.a1.vocabulary | Every noun is masculine or feminine; the written bare noun rarely shows which, so gender is learnt with each noun through its article (-ka or -ta) and the verb agreement it triggers; in speech the pitch position largely predicts it (high on the second-last mora for most masculines, on the last mora for most feminines; verify), and endings give weak tendencies
definite-article-ka-ta | The definite article -ka/-ta | grammar | A1 | noun-gender-so | cando.a1.grammar, cando.a1.reading | The definite suffix -ka (masculine) and -ta (feminine) and their sound-conditioned variants (-ga, -ha, -a; -da, -sha, -dha); there is no separate word for a or the
independent-pronouns-so | Independent pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | aniga, adiga, isaga, iyada, annaga, innaga, idinka, iyaga: used alone, for emphasis, after iyo and in one-word answers; he and she are distinct
inclusive-exclusive-we-so | annaga vs innaga | grammar | A1 | independent-pronouns-so | cando.a1.grammar, cando.a1.interaction | Two words for we: annaga leaves the listener out and innaga includes them, with matching subject clitics; check how consistently Southern and diaspora speakers keep the contrast (verify)
waa-declarative | Waa statements | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | A main-clause statement carries a sentence marker; waa marks a plain statement with no focused phrase and fuses with the subject clitics (waan, waad, wuu, way)
subject-clitics-so | Subject clitic pronouns | grammar | A1 | waa-declarative, independent-pronouns-so | cando.a1.grammar | The short subject pronouns aan, aad, uu, ay, aannu, aynu, aydin, ay that attach to waa, baa, ma, in and conjunctions; the independent pronoun is optional, the clitic normally is not
copula-ahay-present | Be: ahay, tahay, yahay | grammar | A1 | subject-clitics-so | cando.a1.grammar, cando.a1.speaking | The present of be (ahay, tahay, yahay, nahay, tihiin, yihiin) after a noun or adjective; with waa and a third-person noun predicate the copula is usually left out
verb-agreement-so | Verb endings for person and gender | grammar | A1 | subject-clitics-so | cando.a1.grammar | The verb agrees with its subject in person, number and gender: t-forms for you (singular) and she, n-forms for we, -aan or -een for they; you and she share one form
present-general-aa | Present general (-aa) | grammar | A1 | verb-agreement-so | cando.a1.grammar, cando.a1.speaking | Habits, facts and timeless statements with root + -aa and the person endings
present-progressive-ayaa | Present progressive (-ayaa) | grammar | A1 | verb-agreement-so | cando.a1.grammar | Actions happening now and arranged plans with root + -ayaa and the person endings; very frequent in speech and news
past-simple-ay | Simple past (-ay) | grammar | A1 | verb-agreement-so | cando.a1.grammar, cando.a1.online | Completed past events with root + -ay and the person endings: what you did, in a post or a message
negation-ma-so | Negation with ma | grammar | A1 | present-general-aa, past-simple-ay | cando.a1.grammar | Main-clause negation with ma and the negative verb forms (present by person: -o, -tid, -o, -to, -no, -taan, -aan; past in -in for all persons), the negative progressive met as chunks (-ayo, -aysid, -ayso; verify), the negative copula, and maya for no
yes-no-questions-ma | Yes/no questions with ma | grammar | A1 | subject-clitics-so | cando.a1.grammar, cando.a1.interaction | Questions with the marker ma fused with the clitics (miyaad, muu), miyaa (ma with the focus marker, for a question about a focused phrase or a stand-alone really?), the tag-like ma aha? and sentence-initial saw, and the answers haa and maya
focus-baa-ayaa-intro | Focus with baa and ayaa (first steps) | grammar | A1 | subject-clitics-so | cando.a1.grammar, cando.a1.listening | baa and ayaa follow the phrase that is new or asked about, instead of waa; met first as chunks in question-word questions and their answers, including subject questions with yaa whose verb takes the reduced form (chunks only at A1); A1 mastery is recognition plus the listed answer chunks; full use at A2
question-words-so | Question words | grammar | A1 | focus-baa-ayaa-intro | cando.a1.grammar, cando.a1.interaction | maxaa (what), yaa (who; subject questions, verb in the reduced form, met as chunks), kuma or tuma (who, in waa-type questions), maxaa or maxay with u (why), xaggee (standard; xagee accepted) or halkee (where), goorma (when), immisa or meeqa (how many, how much), sidee (how), kee or tee (which); they take the focus position and fuse with clitics
possessive-suffixes-so | Possessive suffixes | grammar | A1 | definite-article-ka-ta | cando.a1.grammar, cando.a1.speaking | my, your, his, her, our (two forms), your (plural) and their as suffixes on the noun, in k- and t- forms by the noun's gender, with the short forms used on kin terms
demonstratives-so | This and that | grammar | A1 | definite-article-ka-ta | cando.a1.grammar | Demonstrative suffixes -kan/-tan (this) and -kaas/-taas (that) and the free forms kan, tan, kaas, taas; the noun's gender chooses k or t
adjective-after-noun | Adjectives after the noun | grammar | A1 | noun-gender-so | cando.a1.grammar | Adjectives follow the noun and do not take the article themselves; a second adjective is joined with oo
numbers-with-nouns | Counting nouns | grammar | A1 | noun-gender-so | cando.a1.grammar, cando.a1.vocabulary | The number comes first and the counted noun follows in its counting form (singular for many nouns, a genitive form in -ood for some feminines); kow is the counting 'one', hal the 'one' before a noun; numerals from two up are feminine nouns and can take articles (verify the feminine rules)
have-leeyahay | Have: leeyahay and leh | grammar | A1 | subject-clitics-so | cando.a1.grammar, cando.a1.speaking | Have with the irregular leeyahay paradigm and its negative, and leh (having, with) after a noun
location-joog-and-yaal | Where people and things are | grammar | A1 | subject-clitics-so | cando.a1.grammar, cando.a1.interaction | Being somewhere: joog (be at, stay) for people, yaal (be placed) for things, ku nool (live in) for where you live, and xagee in questions
iyo-and-la-with | And and with | grammar | A1 | - | cando.a1.grammar | iyo joins nouns (and); la before the verb means with someone; joining clauses uses -na and oo (A2)
imperative-so | Commands | grammar | A1 | verb-agreement-so | cando.a1.grammar, cando.a1.interaction | Commands with the bare root (one person) and the plural -a, -ya or -ada by verb class (several), the negative with ha + -in (one person) and ha + -ina (several), and the irregular kaalay, kaalaya (come)
existential-waxaa-jira | There is | grammar | A1 | waa-declarative | cando.a1.grammar, cando.a1.reading | There is and there are with jir (exist), most often as the chunks waxaa jira and baa jira
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life, each noun learnt with its gender
numbers-time | Numbers and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Numbers into the thousands, prices in shillings and US dollars, phone numbers, clock times and dates
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary | Close and extended kin, with separate words for father's-side and mother's-side relatives (paternal uncle, maternal uncle, aunts)
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary | Everyday foods and drinks, mealtimes and the words of a small restaurant
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | House, rooms, furniture and everyday objects
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colour words and how they follow the noun like adjectives
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts, with their gender
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Heat, rain, wind and dry spells, the weather that matters in the Horn of Africa
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary | Market, mosque, shop, hospital, school, bus station and money-transfer office, as on signs
directions-vocab | Directions | vocabulary | A1 | location-joog-and-yaal | cando.a1.vocabulary | Left, right, straight on, near and far, and the place nouns for in front of, behind and next to
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-so | cando.a1.vocabulary | Naming jobs, with masculine and feminine forms
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | The days of the week (Arabic-origin names), Gregorian and Islamic months, and the four seasons of the pastoral year
common-adjectives | Common adjectives | vocabulary | A1 | adjective-after-noun | cando.a1.vocabulary | The most frequent adjectives (big, small, good, new, long, hot)
common-verbs | Common verbs | vocabulary | A1 | verb-agreement-so | cando.a1.vocabulary | The most frequent verbs, learnt as the root (the singular command form)
five-vowels-and-length | Five vowels, short and long | pronunciation | A1 | - | cando.a1.phonology | Five vowels, each short or long; long vowels are written double and length changes meaning, so it is the first thing the card checks
pharyngeals-c-x | c and x | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | c is the voiced pharyngeal and x the voiceless pharyngeal, both made deep in the throat; learners drop c and say h for x, which changes words and names
uvular-q-and-kh | q and kh | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | q is made further back than k (and often voiced or fricative between vowels); kh is the throat fricative of Arabic loans
retroflex-dh | dh | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | dh is a retroflex d (tongue tip curled back); between vowels many speakers, especially in the South, say r instead (A2 `dh-r-variation`)
glottal-stop-apostrophe | The glottal stop | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | The apostrophe marks a glottal stop inside or at the end of a word; it is never written word-initially, where every vowel-initial word starts with an unwritten glottal onset; often left out in chat
geminate-consonants | Double consonants | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | Double consonants (bb, dd, gg, ll, mm, nn, rr) are held longer than single ones and are written double
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology, cando.a1.writing | The 1972 Latin alphabet with no p, v or z in native words, the digraphs dh, kh and sh, c and x for the pharyngeals, doubled vowels, and spelling a name aloud
introducing-yourself | Introducing yourself | phrasing | A1 | copula-ahay-present, location-joog-and-yaal, greetings-politeness | cando.a1.speaking, cando.a1.interaction | Name, where you are from and live, your work and the languages you speak, with waxaan ahay and the address terms
likes-and-dislikes | Likes and dislikes | phrasing | A1 | present-general-aa, negation-ma-so | cando.a1.speaking, cando.a1.online | Saying what you like, love, want or do not like, with jecel and rab and a noun or infinitive
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, question-words-so, demonstratives-so | cando.a1.interaction, cando.a1.listening | Buying at the market or a shop, asking the price (immisa) and bargaining politely, and taking a bus, taxi or bajaaj
simple-online-posts | Simple online posts | phrasing | A1 | past-simple-ay, likes-and-dislikes | cando.a1.online, cando.a1.writing | Short posts and reactions about what you did and liked, greetings in a family group chat, and a simple form with personal details
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time | cando.a1.mediation, cando.a1.reading | Passing on a name, price, place or time from a sign or another person, for example for a parent or grandparent
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.speaking | Greetings by time of day, the how-are-you exchange with its expected positive replies, thanks and leave-taking; a greeting comes before any question or request
islamic-everyday-formulas | Religious formulas in daily speech | register | A1 | greetings-politeness | cando.a1.interaction, cando.a1.listening | The salaam greeting and its reply, God willing, praise be to God and similar formulas woven into ordinary speech; learners understand them and may use them, and they are never required
kin-and-address-terms | walaal, adeer and eedo as address | register | A1 | family-vocab, greetings-politeness | cando.a1.interaction, cando.a1.speaking | There is no polite you; respect comes from address terms: walaal (sibling) for peers and strangers, adeer and eedo for older men and women, hooyo and aabbe for elders
northern-standard-awareness | Standard Somali and its varieties | register | A1 | - | cando.a1.listening, cando.a1.reading | Okiri teaches Standard (Northern-based) Somali; Benaadir (Mogadishu) forms and the dh/r spellings are accepted in grading and labelled in content; Maay is a separate language
diphthongs-so | Diphthongs ay, aw, ey, ow, oy | pronunciation | A1 | five-vowels-and-length | cando.a1.phonology | The diphthongs written ay, aw, ey, ow and oy, said as one syllable and kept apart from the long vowels (ay against ee, aw against oo), because endings such as the past -ay depend on them
```

### A2 (51 concepts)

```concepts
subject-case-ku-tu | Subject marking on nouns | grammar | A2 | definite-article-ka-ta, waa-declarative | cando.a2.grammar | A definite subject before the verb that is not focused takes the subject form of the article (-ku, -tu), and many nouns change pitch; a subject focused with baa or ayaa does not; met as chunks at A1 (the -gu in the introduction frame), analysed here
remote-article-kii-tii | -kii/-tii: the one mentioned, the past | grammar | A2 | definite-article-ka-ta | cando.a2.grammar, cando.a2.listening | The remote article for something already mentioned, absent or in the past; it carries stories and news
noun-plurals-so | Plural patterns | grammar | A2 | definite-article-ka-ta | cando.a2.grammar, cando.a2.vocabulary | The main plural patterns (-o, -yaal, -ooyin, partial reduplication for many one-syllable masculine nouns, and plurals marked only by pitch); the plural is learnt with each noun
plural-gender-polarity | Gender of plurals | grammar | A2 | noun-plurals-so | cando.a2.grammar | Many plurals take the opposite gender's article to their singular, and verbs take plural agreement
genitive-possession-so | X of Y | grammar | A2 | definite-article-ka-ta | cando.a2.grammar, cando.a2.reading | The possessed noun with its article comes first and the possessor follows; some feminine possessors take a genitive ending; names of institutions and places are built this way
preverbal-prepositions | u, ku, ka, la | grammar | A2 | waa-declarative | cando.a2.grammar | Four prepositions stand before the verb, not the noun: u (to, for), ku (in, on, with), ka (from, about, than), la (with); each verb has its usual ones
object-clitics-so | Object pronouns | grammar | A2 | subject-clitics-so | cando.a2.grammar | i (me), ku (you), na or ina (us, two forms), idin (you plural) before the verb; no pronoun for him, her or them
preposition-fusion | ii, kuu, ugu, kala | grammar | A2 | preverbal-prepositions, object-clitics-so | cando.a2.grammar | Prepositions fuse with object pronouns and with each other (ii, kuu, noo, idiin, ugu, uga, ula, kaga, kula, kala = ka + la, a homonym of the adverbial kala); learnt as chunks from frequent requests
impersonal-la | la: someone, one, the passive | grammar | A2 | subject-clitics-so | cando.a2.grammar, cando.a2.reading | The impersonal subject la (someone, one), which is how Somali says it was done; frequent on signs and in news, and fused with prepositions (loo, lagu, laga)
reflexive-is | is and isku | grammar | A2 | object-clitics-so | cando.a2.grammar | is for oneself and each other, and isku for together or alike
past-progressive-ayay | Past progressive | grammar | A2 | present-progressive-ayaa, past-simple-ay | cando.a2.grammar, cando.a2.speaking | The -ayay forms for background actions in the past (was doing)
past-habitual-jiray | Used to | grammar | A2 | past-simple-ay | cando.a2.grammar, cando.a2.speaking | Infinitive + jiray for past habits, the usual tense for childhood and how things were
future-doon | Future with doon | grammar | A2 | present-general-aa | cando.a2.grammar | Infinitive + doonaa for the future, alongside the progressive for arranged plans
optative-ha-and-lets | Let him, let's | grammar | A2 | imperative-so | cando.a2.grammar, cando.a2.interaction | ha + the -o forms for wishes and indirect commands, and aan + -no for let's
irregular-verbs-so | The five irregular verbs | grammar | A2 | verb-agreement-so | cando.a2.grammar | The verbs that change at the front: be, say (yidhi or yiri), come (yimid), be placed (yiil) and know (yiqiin); among the most frequent verbs in speech
focus-baa-ayaa | Focus with baa and ayaa | grammar | A2 | focus-baa-ayaa-intro | cando.a2.grammar, cando.a2.speaking | Choosing the focused phrase, the fused forms (baan, baad, buu, bay), subject focus with the reduced verb (produced here for the frequent persons; full paradigm at B1), and the style difference: baa is more common in speech, ayaa in news and writing (verify)
waxaa-cleft | waxaa: what I want is | grammar | A2 | focus-baa-ayaa | cando.a2.grammar, cando.a2.speaking | waxa(a) with the clitics (waxaan, waxaad, wuxuu, waxay) puts the focus after the verb; the normal way to say I want, my name is, I am a
clause-linking-na-oo | Joining clauses: -na and oo | grammar | A2 | iyo-and-la-with | cando.a2.grammar, cando.a2.writing | -na (and) on the first word of the second clause, oo between verbs and clauses sharing a subject, laakiin (but), and ama or mise (or)
adjectival-verbs-yahay | Adjectives as predicates | grammar | A2 | copula-ahay-present, adjective-after-noun | cando.a2.grammar | Adjectives used as predicates combine with the copula into one verb-like word, with their own negative forms
comparatives-ka-ugu | Bigger than, the biggest | grammar | A2 | adjectival-verbs-yahay, preverbal-prepositions | cando.a2.grammar | ka + adjective for comparison (bigger than) and ugu + adjective for the superlative
can-want-modals | Can, want, like | grammar | A2 | present-general-aa | cando.a2.grammar, cando.a2.interaction | kar (can) after the infinitive, rab and doon (want), and jecel (like, love)
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Shops, quantities, change, mobile money and money transfer (xawaalad), the normal ways to pay and send money
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Buses, taxis, bajaaj, flights, tickets and fares
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Illness, pain, the pharmacy and the clinic
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Daily activities, including the prayer times many days are organised around
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | - | cando.a2.vocabulary | Football, music, visits, the weekend and family events
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | adjectival-verbs-yahay | cando.a2.vocabulary | Emotions and states, many as adjectival verbs
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Animals, plants and landscape, with the livestock words (camels, goats, sheep, cattle) at the centre
clothing-vocab | Clothing | vocabulary | A2 | - | cando.a2.vocabulary | Everyday clothes and Somali garments
loanword-layers | Arabic, Italian and English loans | vocabulary | A2 | noun-gender-so | cando.a2.vocabulary, cando.a2.reading | How loans are adapted and given a gender; the Arabic layer of religion, law and education, the Italian layer heard more in the South, and the English layer of technology and the diaspora
pitch-accent-so | Pitch that marks gender and case | pronunciation | A2 | five-vowels-and-length | cando.a2.phonology, cando.a2.listening | Pitch is part of the word: one high mora within the last two morae (a long vowel counts two); for most nouns high on the second-last mora goes with masculine and high on the last with feminine; it can separate gender pairs, singular and some plurals, and subject from object, and shifts or is lost in phrases; not written, modelled in audio, not scored at launch. Recognition only
vowel-harmony-so | Front and back vowel harmony | pronunciation | A2 | five-vowels-and-length | cando.a2.phonology | Each vowel has a front and a back quality that harmonise across a word, not shown in spelling; recognition only, never scored
dh-r-variation | dh or r: North and South | pronunciation | A2 | retroflex-dh | cando.a2.phonology, cando.a2.listening | Between vowels the North keeps dh and much of the South says and writes r (yidhi or yiri, odhan or oran); both are understood and both spellings are accepted
everyday-connectors | Everyday connectors | phrasing | A2 | clause-linking-na-oo | cando.a2.writing, cando.a2.speaking | and, but, then, after that, because and so, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | optative-ha-and-lets, numbers-time | cando.a2.interaction, cando.a2.online | Inviting, suggesting, accepting and declining, and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online, cando.a2.reading | Paying and confirming with mobile money, sending money through a transfer company, and booking a ticket
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice, voice note or announcement
group-task-language | Group task language | phrasing | A2 | optative-ha-and-lets | cando.a2.mediation, cando.a2.interaction | Suggesting, asking what others think and dividing a simple task
polite-requests | Polite requests | register | A2 | preposition-fusion, imperative-so | cando.a2.interaction, cando.a2.writing | Requests with fadlan, with ii + verb, and as ma questions; softening with address terms
informal-messages | Informal messages and chat | register | A2 | greetings-politeness | cando.a2.writing, cando.a2.online | Chat and voice-note style: shortened greetings, single letters for long vowels, dropped apostrophes and English words; recognised, and accepted in chat-style answers
occasion-and-condolence-formulas | Occasion and condolence formulas | register | A2 | islamic-everyday-formulas | cando.a2.interaction, cando.a2.online | Condolence after a death, wishes for Eid and Ramadan, congratulations on a wedding or a birth, and the replies each expects
diaspora-english-mixing | English in diaspora Somali | register | A2 | loanword-layers | cando.a2.speaking, cando.a2.online | Diaspora speakers in the UK, US and elsewhere mix English words into Somali sentences; Okiri accepts the English words natives use and never requires them
vocative-ow-ey-so | Calling someone: -ow and -ey | grammar | A2 | noun-gender-so, kin-and-address-terms | cando.a2.interaction, cando.a2.grammar | Vocative endings for calling or addressing someone: masculine -ow and feminine -ey or -ay on names and address terms (verify the variants); the blunt calling words waryaa (to a man) and naa (to a woman) are recognised, not taught for use
indefinite-and-negative-pronouns-so | Someone, something, nobody, nothing | grammar | A2 | negation-ma-so, question-words-so | cando.a2.grammar | General nouns used as indefinites (qof someone, wax something, meel somewhere, mar some time, cid anyone) and their negative use with -na or -ba under ma for nobody, nothing, nowhere and never; there are no separate negative pronouns (verify the -na and -ba split)
quantifiers-so | All, every, some, many, few | grammar | A2 | numbers-with-nouns, adjective-after-noun | cando.a2.grammar, cando.a2.vocabulary | Quantity words and their place: dhammaan and oo dhan (all), kasta and walba (every, each), qaar (some), badan (many, much), yar (few, little), and kuwa (the ones) as the plural pronoun head
directional-soo-sii | Towards and away: soo and sii | grammar | A2 | preverbal-prepositions | cando.a2.grammar, cando.a2.speaking | The preverbal adverbials: directional soo (towards the speaker or the point of reference) and sii (away, onwards), alone and with the prepositions (ka soo, u soo, ku soo), plus wada (together, all, completely) and kala (apart, separately; distinct from kala = ka + la); coming back, bringing, sending and going on depend on them
equality-and-similarity-so | As, like and the same as | grammar | A2 | comparatives-ka-ugu | cando.a2.grammar | Equality and similarity: sida (like, as), la mid (the same as), isku mid (alike) and le'eg (equal in size or amount; verify), the partners of ka for comparison
time-frequency-duration-so | How often and how long | grammar | A2 | numbers-time, days-months-seasons | cando.a2.grammar, cando.a2.speaking | Frequency and duration: mar (time, occasion) with numbers, kasta for every (every day, every time), muddo (a period), ka hor after a time phrase for ago, and ilaa for until and since (verify the since use)
adjective-plural-reduplication-so | Plural adjectives by reduplication | grammar | A2 | adjective-after-noun, noun-plurals-so | cando.a2.grammar | Many short adjectives describing a plural noun repeat their first syllable (weyn, waaweyn); not every adjective does, so the plural is learnt with the adjective
need-and-permission-so | Need, may and allowed | grammar | A2 | can-want-modals | cando.a2.grammar, cando.a2.interaction | Need with u baahan (with a noun or a verbal noun), asking permission as a ma question with kar (may I), and allowed and forbidden on signs and in rules with oggol, bannaan and mamnuuc (verify which are most common)
```

### B1 (41 concepts)

```concepts
relative-clauses-so | Relative clauses | grammar | B1 | remote-article-kii-tii, focus-baa-ayaa | cando.b1.grammar, cando.b1.reading | No relative pronoun: the clause follows the noun, the verb takes its relative form, and the article sits on the noun
reduced-verb-paradigm | Reduced verb forms | grammar | B1 | relative-clauses-so | cando.b1.grammar | Verbs whose subject is focused or relativised take the reduced paradigm: final -aa shortened to -a, the second-person t- forms and plural agreement neutralised toward the third-person masculine form, while third-person feminine keeps t- and first-person plural keeps n- (verify per tense); frequent in headlines and speech; met as chunks with yaa at A1 and produced for frequent persons at A2
in-complement-clauses | in: that | grammar | B1 | waxaa-cleft | cando.b1.grammar, cando.b1.writing | Complement clauses with in (that), fused with clitics (inaan, inaad, inuu), after verbs of saying, wanting and knowing
subordinate-verb-forms | Subordinate verb forms | grammar | B1 | in-complement-clauses, negation-ma-so | cando.b1.grammar | The verb forms of subordinate and negative clauses (endings in -o) after in, haddii, si and ha
conditional-haddii | If: haddii | grammar | B1 | subordinate-verb-forms | cando.b1.grammar, cando.b1.speaking | Real conditions with haddii and the subordinate verb, and haddii kale (otherwise)
conditional-lahaa | Would: lahaa | grammar | B1 | conditional-haddii | cando.b1.grammar | Infinitive + lahaa for would and would have, in hypotheticals and polite wishes
time-clauses-markii | When, before, after, until | grammar | B1 | subordinate-verb-forms, remote-article-kii-tii | cando.b1.grammar, cando.b1.speaking | markii (when, past), marka (when, whenever), ka hor (before), kadib (after) and ilaa (until)
reported-speech-yidhi | Reporting speech | grammar | B1 | in-complement-clauses, irregular-verbs-so | cando.b1.grammar, cando.b1.mediation | Direct quotation with yidhi is the norm in speech and news; indirect speech uses in-clauses after sheeg (say, tell); tenses are not shifted back
obligation-waa-in | Must: waa in | grammar | B1 | in-complement-clauses | cando.b1.grammar, cando.b1.interaction | Obligation with waa in + subordinate verb (waa inaad), waa in la (it must be done), and khasab (compulsory)
purpose-si-u | So that: si ... u | grammar | B1 | subordinate-verb-forms, preverbal-prepositions | cando.b1.grammar | Purpose with si + clitic + u + subordinate verb (so that, in order to), and si for the way something is done
verb-derivation-classes | Verb families: bar and baro | grammar | B1 | irregular-verbs-so, reflexive-is | cando.b1.grammar, cando.b1.vocabulary | The verb classes: plain verbs, causatives and middle verbs that mean doing for or to oneself (teach versus learn), and verbs of becoming made from adjectives
verbal-nouns-so | Infinitives and verbal nouns | grammar | B1 | future-doon | cando.b1.grammar | The infinitive and the common verbal-noun endings used as subjects and objects and in news style
negative-paradigms-full | The full negative | grammar | B1 | negation-ma-so, past-progressive-ayay, future-doon | cando.b1.grammar | Negatives of the progressive (by person: -ayo, -aysid, -ayso, -ayno, -aysaan, -ayaan; verify), habitual, future and conditional, and aan in subordinate negatives
information-structure-choice | waa, baa or waxaa? | grammar | B1 | focus-baa-ayaa, waxaa-cleft | cando.b1.grammar, cando.b1.speaking | Choosing waa (no focus), baa or ayaa (focus before the verb) or waxaa (focus after) by what is new; the wrong choice sounds foreign even when it is understood
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Workplace, school, university and exam words
technology-internet-vocab | Technology and the internet | vocabulary | B1 | loanword-layers | cando.b1.vocabulary | Phones, apps and the internet: Somali coinages next to the English loans most people use
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, rooms, rent, utilities, repairs and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Forms, ID, passports and travel documents, offices, appointments and fees; Somali names (given, father's, grandfather's) on forms
false-friends | False friends | vocabulary | B1 | loanword-layers | cando.b1.vocabulary | Loans whose Somali meaning has shifted from the source, keyed by native language (English, Arabic, Italian)
camel-and-pastoral-vocab | Camels and pastoral life | vocabulary | B1 | nature-and-animals-vocab | cando.b1.vocabulary, cando.b1.listening | The pastoral vocabulary that runs through poetry, proverbs and news: camels and their ages, herds, wells, grazing, nomadic moves
large-numbers-and-ordinals | Large numbers, ordinals, dates | vocabulary | B1 | numbers-with-nouns | cando.b1.vocabulary, cando.b1.listening | Thousands and millions, ordinals (first, third), percentages, years and the money amounts in news
connected-speech-so | Connected speech | pronunciation | B1 | pharyngeals-c-x, geminate-consonants | cando.b1.phonology, cando.b1.listening | Clitics fusing with markers (waan, buu, loo), vowels merging across word edges, the voiced stops b, d, g softening to fricatives between vowels, and the shortened forms of fast speech
north-south-accent-recognition | Northern and Southern accents | pronunciation | B1 | dh-r-variation | cando.b1.phonology, cando.b1.listening | Recognising Northern (Hargeisa and Djibouti) and Benaadir (Mogadishu) accents in the feed, and Somali spoken in Kenya and Ethiopia's Somali Region; recognition only
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.listening, cando.b1.interaction | The frequent discourse markers used to hold the floor, soften and stall
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Frequent fixed expressions, many from pastoral life, taken from attested captions only
sequencing-a-story | Sequencing a story | phrasing | B1 | remote-article-kii-tii, time-clauses-markii | cando.b1.speaking, cando.b1.writing | Telling a story or a film plot with the past forms, -kii/-tii, time clauses and sequence words
expressing-opinion | Expressing opinions | phrasing | B1 | in-complement-clauses | cando.b1.speaking, cando.b1.online | I think, in my view and I agree, with brief reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | because, since, so, therefore and as a result
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem, complaining and asking for a fix, politely and indirectly
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | future-doon, in-complement-clauses | cando.b1.speaking, cando.b1.writing | Plans and hopes with the future, rab (want) + in + subordinate verb, and inshaa Allaah
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online, cando.b1.reading | Commenting on posts and videos, and asking and answering clarifications
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-yidhi | cando.b1.mediation, cando.b1.reading | Passing on the information of a clear short text or news item
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions-ma | cando.b1.interaction, cando.b1.mediation | Repeating back, asking do you mean, and confirming details
informal-go-between | Informal go-between | phrasing | B1 | reported-speech-yidhi | cando.b1.mediation, cando.b1.interaction | Relaying what is said between two people, for example between an elder and an English-speaking relative
formal-register | Formal register | register | B1 | kin-and-address-terms | cando.b1.writing, cando.b1.reading | The register of news, offices and public speech: Mudane and Marwo as titles, Arabic-origin formal words, full forms and ayaa
indirectness-and-face-so | Indirectness and face | register | B1 | polite-requests | cando.b1.interaction | Softening refusals and bad news, not saying no bluntly, and reading indirect answers
formal-letter-conventions | Formal letters and emails | register | B1 | formal-register | cando.b1.writing | Opening and closing formulas of formal letters and emails (applications, requests, complaints)
already-still-yet-so | Already, still, yet and recently | grammar | B1 | past-simple-ay, negative-paradigms-full | cando.b1.grammar | Somali has no perfect tense; already, still, not yet and recently are said with adverbs around the simple and progressive forms (weli still or yet, hore or horay before or already, dhowaan recently, hadda now; verify the inventory)
indirect-questions-so | Indirect questions | grammar | B1 | relative-clauses-so, in-complement-clauses | cando.b1.grammar, cando.b1.interaction | Questions inside a sentence (I don't know where, ask whether): the question word becomes a head noun with a relative clause (meesha, waxa, qofka, goorta), and whether is haddii or in with a yes-or-no frame (verify)
discourse-particles-so | Discourse particles: bal, dee, saw | grammar | B1 | yes-no-questions-ma, imperative-so | cando.b1.grammar, cando.b1.interaction | The small spoken particles that soften, urge or seek agreement: bal (just, let's see), dee (come on, then), saw (isn't it so?, at the front), and haye and haa for agreement and back-channelling; inventory and force from attested captions only (verify)
standard-spelling-and-word-division-so | Standard spelling and word division | grammar | B1 | alphabet-and-spelling-aloud, informal-messages | cando.b1.writing, cando.b1.grammar | Writing to the standard: long vowels doubled, fused markers and clitics written as one word (waan, buu, loo, ugu), the hyphen in compounds such as Af-Soomaali, the apostrophe kept; the target in formal items from B1, while chat spellings stay accepted in chat items
```

### B2 (31 concepts)

```concepts
headline-news-style | Headline and news style | grammar | B2 | focus-baa-ayaa, impersonal-la, reduced-verb-paradigm | cando.b2.grammar, cando.b2.reading | The news headline pattern (subject + oo + reduced verb), heavy ayaa, the la passive and verbal nouns in news writing and broadcasts
relatives-with-prepositions | Relatives with prepositions | grammar | B2 | relative-clauses-so, preposition-fusion | cando.b2.grammar | Relative clauses whose gap is a place, instrument or person, kept by the preverbal preposition (the house I live in)
concessive-inkastoo | Although: inkastoo | grammar | B2 | subordinate-verb-forms | cando.b2.grammar, cando.b2.writing | inkastoo, xitaa haddii and the like for although and even if
counterfactual-past | If it had happened | grammar | B2 | conditional-lahaa | cando.b2.grammar | Past counterfactuals with haddii and lahaa in both clauses, and regrets
stacked-prepositions | Preposition clusters | grammar | B2 | preposition-fusion | cando.b2.grammar | The order and meaning of two-preposition clusters and their fusions with la and object pronouns in long verb complexes; the fixed order of the verbal group (marker, subject clitic, object clitic and prepositions, adverbial soo, sii, wada or kala, verb; verify)
modifier-linkers-oo-ee | oo and ee before modifiers | grammar | B2 | adjective-after-noun, relative-clauses-so | cando.b2.grammar, cando.b2.reading | oo and ee joining a noun to adjectives, relative clauses and appositions, and what the choice signals
topic-and-word-order | Topic and word order | grammar | B2 | information-structure-choice | cando.b2.grammar, cando.b2.speaking | Fronting a topic, moving phrases around the verb, and how word order and focus combine in long sentences
potential-mood-show | Maybe: show and the potential | grammar | B2 | optative-ha-and-lets | cando.b2.grammar, cando.b2.listening | show (perhaps) and the potential mood for possibility; show is produced at B2 and the potential paradigm is recognised at B2 and produced from C1 (forms to be checked by the AI reviewer passes against Saeed 1999 and attested captions)
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Broadcast and online news vocabulary
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Government, parliament, federal member states, elections, security and humanitarian terms, in neutral wording for every polity
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Trade, remittances, livestock export, prices and jobs
science-environment-vocab | Science and environment | vocabulary | B2 | weather-vocab | cando.b2.vocabulary | Drought, rainfall, climate, health and agriculture
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary | Songs, theatre, poetry, film and the names of their genres
word-building | Word building | vocabulary | B2 | verb-derivation-classes, verbal-nouns-so | cando.b2.vocabulary | Nouns from verbs and adjectives (agent, abstract and place nouns) and verb families from derivation
arabic-loan-layer | The Arabic formal layer | vocabulary | B2 | loanword-layers | cando.b2.vocabulary, cando.b2.reading | The Arabic-origin vocabulary of religion, law, administration and education, and its Somali near-synonyms with a different register
focus-prosody-so | Focus and sentence melody | pronunciation | B2 | pitch-accent-so | cando.b2.phonology | Pitch and stress on the focused phrase, the melody of lists and unfinished utterances, and how focus markers carry prosody
pitch-in-connected-speech | Pitch in fast speech | pronunciation | B2 | pitch-accent-so, connected-speech-so | cando.b2.phonology, cando.b2.listening | Hearing subject marking, plural and gender pitch in normal-speed speech where spelling gives no clue. Recognition only
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Moreover, however, on the other hand, in addition, consequently
concession-and-opposition | Concession and opposition | phrasing | B2 | concessive-inkastoo | cando.b2.speaking, cando.b2.writing | Although, even if, despite, whereas
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | expressing-opinion | cando.b2.mediation, cando.b2.interaction | Inviting reactions and building on others' ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | potential-mood-show | cando.b2.speaking, cando.b2.interaction | Perhaps, it seems, as far as I know, and the conditional for tentativeness
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking to others' contributions and handling misunderstandings in a group thread
polite-disagreement | Polite disagreement | phrasing | B2 | indirectness-and-face-so | cando.b2.interaction, cando.b2.online | Disagreeing while keeping face, in person and online
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | In other words, that is to say, and restating to clear a misunderstanding
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation, cando.b2.listening | Passing on the arguments and significance of a detailed text or talk
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding an argument
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | - | cando.b2.vocabulary | Fixed verb and noun pairings that differ from the learner's language
professional-writing-register | Professional writing register | register | B2 | formal-letter-conventions | cando.b2.writing, cando.b2.online | Reports, minutes and official email in standard Somali
north-south-lexical-differences | Northern and Southern words | register | B2 | northern-standard-awareness, dh-r-variation | cando.b2.vocabulary, cando.b2.listening | Everyday words that differ between the North (Somaliland, Djibouti) and the South (Mogadishu and Benaadir), including the English and Italian loan layers; both are accepted
code-switching-awareness-so | Code-switching awareness | register | B2 | diaspora-english-mixing | cando.b2.listening, cando.b2.interaction | Somali-English mixing in diaspora talk shows and vlogs, Arabic in religious speech, and where each is or is not appropriate
clan-and-lineage-awareness | Clan and lineage references | register | B2 | society-politics-vocab | cando.b2.listening, cando.b2.reading | Recognising lineage and clan references in news and conversation, why asking someone's clan is sensitive, and why Okiri never asks; recognition only
```

### C1 (24 concepts)

```concepts
reference-tracking-long-text | Reference across long text | grammar | C1 | remote-article-kii-tii, modifier-linkers-oo-ee | cando.c1.grammar, cando.c1.writing | Keeping reference clear over long sentences with -kii/-tii, demonstratives and clitics instead of repeated nouns
literary-word-order | Literary word order | grammar | C1 | topic-and-word-order | cando.c1.grammar, cando.c1.reading | Fronting, inversion and the freer order of literary prose, song and formal oratory
impersonal-la-formal | Formal impersonal style | grammar | C1 | impersonal-la, verbal-nouns-so | cando.c1.grammar, cando.c1.writing | la-passives and verbal nouns in official statements, reports and academic writing
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary | The vocabulary of academic and specialised writing in standard Somali
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs (maahmaah) as used in speech, media and writing, and their shortened allusions; attested sources only
synonym-precision | Synonym precision | vocabulary | C1 | arabic-loan-layer | cando.c1.vocabulary | Choosing among Somali, Arabic-origin and English-origin near-synonyms by register and meaning
poetry-genres-vocab | Poetry and song genres | vocabulary | C1 | arts-culture-vocab | cando.c1.vocabulary, cando.c1.listening | The names and roles of the main verse and song forms (gabay, geeraar, jiifto, buraambur, hees) and the vocabulary used to talk about poets and poems
youth-and-diaspora-slang | Youth and diaspora slang | vocabulary | C1 | code-switching-awareness-so | cando.c1.vocabulary, cando.c1.listening | Current slang of Somali youth in the Horn and the diaspora, including mixed Somali-English forms; recognition only, never graded as production
expressive-intonation | Expressive intonation | pronunciation | C1 | focus-prosody-so | cando.c1.phonology, cando.c1.speaking | Intonation for surprise, irony, doubt and emphasis, and expressive vowel lengthening. Recognition only
fast-colloquial-speech-so | Fast colloquial speech | pronunciation | C1 | connected-speech-so, pitch-in-connected-speech | cando.c1.phonology, cando.c1.listening | Following fast, overlapping speech in talk shows, comedy and vlogs
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and countering at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining proverbs, poems, religious and historical references and customs to outsiders and to diaspora relatives
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction, cando.c1.vocabulary | Fluent use of idioms and fixed expressions in conversation
irony-and-understatement | Irony and understatement | phrasing | C1 | hedging-and-nuance | cando.c1.listening, cando.c1.online | Recognising and using irony, indirect criticism and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions, summarising and weighing views
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking, cando.c1.listening | Oral storytelling (sheeko) conventions and anecdotes
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.reading | Combining long, complex sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | - | cando.c1.listening, cando.c1.vocabulary | Puns, double meanings and comic registers in media and conversation
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking long written text with connectors, reference and paragraphing
register-switching | Register switching | register | C1 | formal-register, code-switching-awareness-so | cando.c1.interaction, cando.c1.speaking | Moving between formal, everyday and mixed Somali as the situation changes
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online, cando.c1.writing | Adapting tone and register to online audiences and platforms
strong-language-awareness | Strong language awareness | register | C1 | youth-and-diaspora-slang | cando.c1.listening, cando.c1.vocabulary | Recognising insults, curses and taboo words and how strong they are, and why learners should not use them; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | formal-register | cando.c1.reading, cando.c1.writing | The registers of the novel, the short story, the editorial and broadcast news
religious-register-recognition | Religious register | register | C1 | islamic-everyday-formulas, arabic-loan-layer | cando.c1.listening, cando.c1.reading | Recognising the register of sermons, religious programmes and quoted Arabic in news and speech, treated with respect; recognition only
```

### C2 (17 concepts)

```concepts
alliteration-and-verse-forms | Alliteration and verse forms | grammar | C2 | literary-word-order, poetry-genres-vocab | cando.c2.grammar, cando.c2.reading | How classical verse works: one alliterating sound carried through a whole poem, metre, and the poetic licence it allows in word forms; recognition and analysis only; recognition only
maay-and-benaadir-recognition | Maay and Benaadir forms | grammar | C2 | north-south-lexical-differences | cando.c2.grammar, cando.c2.listening | Recognising Benaadir grammar and vocabulary and, as a separate language, Maay forms heard alongside Somali in the South; recognition only
fine-aspect-mood-choice | Fine aspect and mood choice | grammar | C2 | counterfactual-past, information-structure-choice | cando.c2.grammar, cando.c2.speaking | Choosing among the tenses, moods and focus constructions to convey exact stance and emphasis, even under pressure
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary, cando.c2.reading | Connotation and social meaning of near-synonyms and loans
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Literary, archaic, pastoral and poetic vocabulary
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using pitch, stress and timing so finer points of meaning are clear
regional-accents | Regional accents | pronunciation | C2 | north-south-accent-recognition | cando.c2.phonology, cando.c2.listening | Following Northern, Benaadir, Djibouti, Ethiopian Somali Region and Kenyan Somali accents, and Somali spoken by Maay speakers; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.interaction, cando.c2.listening | Allusions to proverbs, poems and songs, and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation, cando.c2.reading | Explaining a text's slant, register, understatement and irony
fine-modification | Fine modification | phrasing | C2 | synonym-precision | cando.c2.speaking, cando.c2.interaction | Precise degree and qualification
genre-conventions | Genre conventions | phrasing | C2 | literary-and-journalistic-register | cando.c2.writing | Conventions of reviews, reports, speeches and the main verse forms
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and calming misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | idiomatic-fluency | cando.c2.speaking, cando.c2.interaction | Restructuring around a difficulty so smoothly others hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, north-south-lexical-differences | cando.c2.listening, cando.c2.speaking | What Northern or Southern speech, English mixing, Arabic-heavy speech and youth slang say about a speaker, in the Horn and in the diaspora
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing, cando.c2.online | Parliamentary, legal and diplomatic Somali
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between communities: Somali-speaking regions, the Horn and the diaspora, generations within a family, and the learner's own
```
