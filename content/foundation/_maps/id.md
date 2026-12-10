<!-- Source commit: cd099a1da3b7ae549aa89448cc62e19ea8acbbcd; path: docs/curriculum/id.md -->
# Indonesian (id): the A1–C2 concept map

**Status:** proposal for owner review, 8 December 2026 (mapping round 3). Documents only; nothing
here changes code. It follows the structure in `can-do.md` §3 and is the Indonesian bundle that
`launch-languages.md` §3.1 calls for. Indonesian is a full launch language with no beta label
(owner decision, 8 December 2026). The readiness brief is `docs/languages/id.md`.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the per-item table
and a teaching-notes block for every concept are in `docs/curriculum/notes/id.md`. AI only: no
native-speaker review was done or is assumed. No id was renamed or deleted.
- **Added (18):** A1 `place-nouns-atas-bawah-dalam` (G15), `unaspirated-stops-and-final-h` (P1);
  A2 `negative-pronouns-and-scope` (G9), `frequency-and-habit-words` (G8, G16),
  `ordinals-fractions-and-approximates` (G14), `holidays-and-calendar-vocab` (V4),
  `beliau-and-respectful-reference` (G29, R1); B1 `aspect-telah-sempat-baru` (G8),
  `si-and-sang` (G2), `relatives-whose-and-where` (G19), `embedded-questions` (G20),
  `yang-clefts-and-fronting` (G25), `eyd-spelling-and-capitals` (S1); B2
  `counterfactual-conditionals` (G21), `tersebut-and-written-reference` (G28),
  `compounds-and-their-spelling` (G26), `borrowed-affixes` (G26, V3), `taboo-topics-and-sara`
  (R4). 17 of the 18 are Indonesian-only; `yang-clefts-and-fronting` also exists in `ms.md` (the Malay pass added it the same day), so the two descriptions must agree.
- **Re-levelled (1):** `verb-chains` B2 → A2: two-verb sequences of the go-and-buy type are
  ordinary everyday speech and are needed for `cando.a2.speaking` *(judgement)*.
- **Counts:** 202 → 220 concepts (grammar 83, vocabulary 44, pronunciation 20, phrasing 49,
  register 24); 200 count for level-up. Validated with `validate.py` on 9 December 2026.

**Resolver revision (9 Dec 2026, session 8).** After two independent AI reviews
(`docs/curriculum/reviews/id.md`). No id renamed or deleted.
- **Added (1):** B1 `adverbs-dengan-secara-and-se-nya` (G26; reviewer A4). 220 → 221 concepts
  (grammar 84; B1 47); 201 count for level-up.
- **Prerequisites:** `numbers-time` now has none and `numeral-classifiers` needs it (B3);
  `complaints-and-problems` needs `ter-prefix` instead of `ke-accidental-colloquial` (B9);
  `polite-requests` adds `di-passive` (A12).
- **Re-described:** `personal-pronouns` (subject and object drop, *kau*/*engkau* recognised;
  A2, B5), `address-terms` (*Om*, *Tante*, neutral *Kak*, capitals; A7, B10),
  `pronoun-clitics-ku-mu`, `object-focus` and `literary-forms-recognition` (*ku-*/*kau-*
  recognised from B1, not C1; A2), `ke-an-nouns`, `shopping-money-vocab`, `places-town-vocab`
  (too-X sense and sign nouns; A3, A14), `juga-and-pun`, `written-focus-particles` (EYD joined
  *pun* list read today [V]; A5), `borrowed-affixes` (origins; *antar-* native; A6),
  `discourse-particles` (KBBI labels re-read today [V]; spoken *-lah*; A9, A12),
  `old-spellings-and-classical-texts` (A10), `loanword-layers`, `hedging-adverbs`,
  `formal-clause-linking` (Tamil, Persian; *seakan-akan* moved; *sehingga*; A11, B7),
  `polite-requests`, `suffix-in-colloquial`, `reciprocal-and-rhyming-doubles` (A12),
  `invitations-and-arrangements` (clause-like frame replaced by a label; A13), `se-prefix-uses`
  (pointer to the new concept).
- **§6 rewritten** so that every check is done by the two AI reviewers and corpus evidence; no
  native review is promised (B4). `ms.md` overlap recomputed: 178 shared, 43 Indonesian-only (B11).

**Migration revision (9 Dec 2026, session 8).** The language files were moved from the interim
format (`docs/curriculum/notes/README.md`) to the shared standard `docs/languages/STANDARD.md`:
notes in `notes/id.md`, pronunciation in `phonology/id.md`, the frequency plan in
`frequency/id.md`, reviews in `reviews/id.md`, and the completeness table of the old notes §1 is
now the `## Completeness checklist` coverage block of this map. No id was renamed or deleted.
- **Added (1):** A2 vocabulary `tahu-kenal-and-confusable-verbs`, because the universal domain
  `v-confusable-verbs` (STANDARD §3.3) had no concept. 221 → 222 concepts (vocabulary 45; A2 46);
  202 count for level-up. `ms.md` has no such id, so Indonesian-only ids are now 44. This concept
  was not seen by the two reviewers (logged in `reviews/id.md`, post-review changes).
- **§6** gains the owner items that the interim review left as open items.

**Variety and orthography.**
- **Taught for reading, writing and formal speech:** Standard Indonesian (*Bahasa Indonesia*, in
  its *baku* form), the national language of Indonesia, as used in national news, schools and
  official writing [I].
- **Taught alongside it for listening and everyday speech:** colloquial Indonesian as heard in
  Jakarta-based media, YouTube, podcasts and social video. That is the urban speech of Jakarta,
  shaped by Betawi and spread nationally by television and online video (often called *bahasa
  gaul*) [I; CJI]. Real feed content uses it heavily, so a learner who knows only *baku* forms
  will not follow it. Two layers are taught *(judgement)*:
  - **neutral colloquial forms used across Indonesia** are produced from A1. KBBI VI marks them
    *cak* (colloquial), for example *nggak* or *enggak*, *udah*, *aja*, *gimana*, *kayak*,
    *bikin*, *banget*, *nih*, *tuh* [V KBBI, read 8 December 2026];
  - **Jakarta-specific forms** are recognised from A1 and produced optionally later: *gue* and
    *lo* (A2), the suffix *-in* and the accidental *ke-* (B1), prokem and youth words (B2).
- **Orthography:** *Ejaan Bahasa Indonesia yang Disempurnakan*, fifth edition (EYD V), as
  published online by Badan Pengembangan dan Pembinaan Bahasa (Badan Bahasa) at
  https://ejaan.kemendikdasmen.go.id [V, read 8 December 2026]. It is the 1972 Roman spelling
  shared with Malaysia, with EYD V's rules. Those used in this map [V EYD]:
  - four diphthongs (*ai*, *au*, *ei*, *oi*);
  - an optional *ê* for the schwa where a word would be ambiguous;
  - *kh*, *ng*, *ny* and *sy* as single sounds;
  - *di*, *ke* and *dari* written apart from the next word, *di-* joined to a verb;
  - *-lah*, *-kah* and *-tah* joined to the word before, *pun* apart except in a fixed list of
    conjunctions;
  - a dot for thousands and a comma for decimals.
  Dictionary: KBBI VI Daring (https://kbbi.kemendikdasmen.go.id, last updated October 2026
  [V]).
- **Accepted in grading:** standard and neutral colloquial forms both, in any answer
  (`formal-and-colloquial-pairs`). Jakarta forms are accepted in casual tasks, chat spellings in
  informal-message tasks only, and regional accents always.
- **Recognition only:**
  - regional accents and regional words inside Indonesian (C1);
  - Malaysian and Singapore Malay (C1);
  - literary markers (C1) and the pre-1972 spellings and classical texts (C2);
  - strong language (C1).
  Javanese, Sundanese, Betawi and the other languages of Indonesia are separate languages, not
  taught here.

**Relation to Malay (`docs/curriculum/ms.md`).** Indonesian and Malaysian Malay are two standard
forms of one language. They share the 1972 spelling, the affix system and most grammar, and
differ most in everyday vocabulary, pronouns and address, loanword spelling, pronunciation (final
*-a*) and spoken particles [I]. The Malay map anticipated this file and proposed sharing ids; this
map does that *(judgement)*:
- **Ids:** 178 of the 222 ids here are also in `ms.md` [V computed, 9 Dec 2026]: the 103 shared ids of `can-do.md` §2,
  plus 75 Malay-specific ids reused because the concept is the same. The affix and voice concepts
  are among them (`men-prefix`, `ber-prefix`, `di-passive`, `suffix-kan`, `suffix-i`,
  `ter-prefix`, `memper-verbs`, `ke-an-nouns`, `pe-and-an-nouns`, `object-focus`,
  `yang-relative-clauses`, `stacked-affixes`). Authored explanations can be forked, not
  rewritten, but every description and example must be checked per variety: the descriptions
  here already differ (spoken *sama* for "by", *biar* for "so that").
- **Indonesian-only ids (25 in round 3; 43 of 221 after the 9 December revisions, 44 of 222 after the migration):** the colloquial layer (`formal-and-colloquial-pairs`,
  `negation-tidak-nggak-bukan`, `nasal-prefix-colloquial`, `suffix-in-colloquial`,
  `ke-accidental-colloquial`, `jakarta-gue-lo`, `jakarta-slang-and-prokem`,
  `particle-ya-and-tags`), the sound system (`full-final-a`, `digraphs-ng-ny-kh-sy`,
  `diphthongs-ai-au-ei-oi`) and Indonesian settings (`acronyms-and-blends`,
  `titles-and-acronyms-in-the-news`, `regional-languages-in-indonesian`,
  `malaysian-malay-recognition` and the rest).
- **Malay ids not used here:** for example `final-a-as-schwa`, `royal-language`,
  `jawi-script-recognition` and `singapore-and-brunei-malay`, which are Malaysian features.
  *kena* plus a verb is used in Indonesian speech too [I], but here it sits inside
  `ke-accidental-colloquial` rather than in its own concept (`kena-passive` in `ms.md`).
- **Engine:** one morphological analyser and affix stripper for both, with a per-language lexicon
  so Malaysian words are flagged in Indonesian answers and the reverse (brief §2.3).
- **Content:** Malaysian clips enter the Indonesian feed only at C1, as tagged recognition
  material (`malaysian-malay-recognition`). *Upin & Ipin* and *Didi & Friends* are popular in
  Indonesia, but their Malaysian channels speak Malaysian Malay, so they are tagged `ms`, never
  `id` (brief §3.1).

**Frequency-first and real usage.** Indonesian has a wide gap between *baku* writing and everyday
speech [I; CJI]. Three policies follow *(judgement)*:
1. vocabulary order comes from spoken sources first (brief §2), and the colloquial forms of the
   most frequent words are taught for production from A1;
2. forms natives rarely produce in conversation are recognition-only at first:
   - the copulas *adalah* and *ialah* (production from B2, `formal-copulas`);
   - the written question suffix *-kah*;
   - old sentence markers and literary pronoun forms (`literary-forms-recognition`); the
     everyday *ku-*/*kau-* verb forms of songs and captions are recognised from B1
     (`pronoun-clitics-ku-mu`, `object-focus`), not C1.
3. no learner is marked wrong for a standard form or a neutral colloquial form. A Jakarta form in
   a formal task gets a register note, not an error.

**Native languages served:** English (en), Spanish (es), Simplified Chinese (zh-Hans), Hindi (hi),
Brazilian Portuguese (pt-BR), French (fr). Contrast notes are in §5.

**Reference descriptions** (full entries in §7). Indonesia has its own course framework for
learners, BIPA (*Bahasa Indonesia bagi Penutur Asing*), run by Badan Bahasa, whose online portal
https://bipa.kemendikdasmen.go.id is reachable [V]. As far as I know, the BIPA graduate competency
standard (Permendikbud 27/2017) sets seven levels, BIPA 1 to 7 [V Permendikbud 27/2017 PDF copy, journal.uinjkt.ac.id, read 2026-12-09]. The regulation says the BIPA competencies were adapted from CEFR and that the levelling follows that of UKBI; it gives no A1-C2 table, so the mapping of BIPA 1-7 to CEFR stays unverified [V, silent on a mapping]. Its one-sentence descriptors per level (BIPA 1: self-introduction and concrete daily needs with a very cooperative partner; BIPA 7: understands almost every field and distinguishes nuances) were read; the level contents (topics, grammar) are not in it. Placement rests on:
- **TBBBI:** Alwi et al., *Tata Bahasa Baku Bahasa Indonesia*, the reference grammar of the
  standard (4th ed., Badan Bahasa, 2017) [I];
- **SAD:** Sneddon, Adelaar, Djenar and Ewing, *Indonesian: A Comprehensive Grammar*, 2nd ed.,
  Routledge, 2010 [I];
- **CJI:** Sneddon, *Colloquial Jakartan Indonesian*, Pacific Linguistics, 2006, the main
  description of the colloquial layer [I];
- **EYD:** the EYD V spelling rules, read online today [V];
- **KBBI:** KBBI VI Daring, read today for colloquial labels: the label *cak* marks colloquial
  forms and *Jk* marks Jakarta forms [V];
- **MAL:** MALINDO Morph, a morphological dictionary for Malay and Indonesian [V, secondary];
- **IC:** IndoCollex, a dataset of Indonesian informal word formation, MIT licence [V licence];
- **LL §3.4:** the Indonesian planning ids in `launch-languages.md` [V-doc];
- **BIPA:** the BIPA programme as above [V portal; V seven levels, Permendikbud 27/2017, read 2026-12-09];
- **CEFR:** a communicative target from the can-do layer, as in the French map;
- **UKBI:** *Uji Kemahiran Berbahasa Indonesia*, the national proficiency test with bands from
  *Terbatas* to *Istimewa* [I]; to be read and used as a cross-check on level placement
  (added by the resolver, 9 Dec 2026).

**Evidence tags.**
- **[V]** means checked on 8 December 2026 with the source named. **[V KBBI]** means the form is
  an entry in KBBI VI Daring, with its label. **[V EYD]** means stated in EYD V online.
- **[V, secondary]** means checked only through a secondary source; **[V-doc]** means stated in
  another Okiri document.
- **[I]** means my knowledge, unchecked.
- *(judgement)* marks a placement or policy of mine.

Example forms are kept to labels and function words, as `can-do.md` §3 requires. Every form is
[I] unless marked, and **no form has been checked by a native speaker**.

**How the map was built.** Backwards from each can-do in `can-do.md` §1. First, what Indonesian
needs to do it:
- no inflection, head-first noun phrases and time words instead of tense;
- the affix system and the voice system (*di-* passive, object focus);
- particles and address terms;
- the gap between *baku* and colloquial speech.

Then a teaching order from the grammars and the Malay map, then the difficulties per native
language as contrast notes.

The map has 222 concepts (202 before the 9 December revision, 220 after the author's pass, 221 after the
resolver, 222 after the migration): grammar 84, vocabulary 45,
pronunciation 20, phrasing 49, register 24. Of these, 202 count for level-up. All 103 shared ids of `can-do.md` §2 are used; the rest are
Indonesian-specific or shared with `ms.md`.

---

## 1. Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 23 | 21 | 24 | 11 | 3 | 2 | 84 |
| Vocabulary | 15 | 10 | 6 | 8 | 4 | 2 | 45 |
| Pronunciation | 9 | 3 | 2 | 2 | 2 | 2 | 20 |
| Phrasing | 5 | 6 | 12 | 10 | 9 | 7 | 49 |
| Register | 3 | 6 | 3 | 3 | 6 | 3 | 24 |
| **All concepts** | 55 | 46 | 47 | 34 | 24 | 16 | 222 |
| **Counted for level-up** (pronunciation excluded, D8) | 46 | 43 | 45 | 32 | 22 | 14 | 202 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges with time words, *ada*, *nggak*, *mau* and titles instead of "you" | Uses the main affixes (meN-, ber-, di-, -kan, ter-) and *yang*; tells what happened; hears the spoken nasal prefix | Follows clear speech and vlogs on familiar topics; object focus, -i, the particles, the Jakarta *-in* and *ke-* | Follows news and argument; writes formal Indonesian with nominal style; reads acronyms | Follows fast colloquial and regional speech; switches register; follows Malaysian Malay | Controls style and variation; mediates between Indonesia's communities and between Indonesia and Malaysia |
| **Okiri receptive target, cumulative lemmas** (as French D5; §3) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Indonesian, children's songs and cartoons, very slow, with Indonesian and native-language subtitles | Children's series, slow vlogs and cooking clips, simple explainers | Clear speech: explainers, calm vlogs, interviews on familiar topics | Normal-speed news, talk shows, most sinetron and films | Fast Jakarta speech, comedy, podcasts with English mixing, regional speech and Malaysian clips with subtitles | Anything: political debate, literary readings, satire |

**Why the shape differs from German.** Indonesian has no inflection for person, number, tense,
gender or case. The A1 grammar count is therefore not about endings. It is about:
- word order (the noun first);
- time words;
- the pairs of written and spoken forms;
- the first particles.

The grammatical weight moves to A2–B1, where the affix system and the voice system are taught. That
is where learners stall [I]. The affixes are meN-, ber-, di-, -kan, -i, ter-, memper-, ke-...-an and
pe-...-an; the voice system is the active, the *di-* passive and object focus. Indonesian adds a
second, spoken affix layer the Malay map does not need: the nasal prefix, *-in* and the accidental
*ke-* [CJI, I]. Pronunciation is light at A1 (nine concepts), because spelling is regular apart
from the two *e*'s.

**Feed media.** Same thresholds as `curriculum-map.md` §10, with Indonesian specifics
*(judgement)*:
- **A1–A2:** clear clips only, preferably with Indonesian subtitles, colloquial or standard;
- **from B1:** clips with heavy English mixing ("Jaksel" style), tagged as mixed so the
  recommender can hold them back, and so mixed speech never counts as evidence for the variety;
- **from C1:** clips with heavy regional language (Javanese or Sundanese stretches), tagged.

The speech-rate and code-switch thresholds should be set from Indonesian clips, not copied from
Malaysian ones.

---

## 2. Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Indonesian life: a warung, the pasar, an ojek or ride-hailing trip, a kos (rented room),
Lebaran *mudik* (going home for Eid), the KRL commuter train. The can-dos themselves are unchanged.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (55)**
- Grammar (23): `no-verb-inflection`, `svo-word-order`, `head-first-noun-phrase`, `personal-pronouns`, `kami-vs-kita`, `zero-copula`, `ada-existential`, `negation-tidak-nggak-bukan`, `time-words-not-tense`, `yes-no-questions`, `question-words`, `no-plural-and-reduplication`, `numeral-classifiers`, `demonstratives-ini-itu`, `possession-and-nya`, `modal-words-mau-bisa-harus`, `imperatives-and-ayo`, `basic-prepositions-di-ke-dari`, `particle-ya-and-tags`, `verbs-as-whole-words`, `adjective-predicates`, `yang-the-one`, `place-nouns-atas-bawah-dalam`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `six-vowels`, `full-final-a`, `final-k-glottal-stop`, `digraphs-ng-ny-kh-sy`, `r-sound`, `even-stress`, `alphabet-and-spelling-aloud`, `question-intonation`, `unaspirated-stops-and-final-h`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `address-terms`, `formal-and-colloquial-pairs`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `no-verb-inflection` | grammar | A verb has one form for every person, number and time; who and when come from pronouns, names and time words | — | TBBBI [I]; SAD [I] |
| `svo-word-order` | grammar | Subject, verb, object order in statements, with time words at the start or end of the sentence | `no-verb-inflection` | TBBBI [I] |
| `head-first-noun-phrase` | grammar | The noun comes first; adjectives, owners and ini or itu follow it, the reverse of English order | — | TBBBI [I]; SAD [I] |
| `personal-pronouns` | grammar | saya, aku, kamu, Anda, dia, kami, kita, mereka: one form for subject, object and owner; subject and object are often left out when context shows who is meant, which is recognised and accepted from A1; gue and lo recognised as Jakarta forms, not yet produced; kau and engkau recognised for songs and subtitles | — | TBBBI [I]; KBBI gue, lu (cak) [V]; pro-drop and kau re-described, resolver 9 Dec 2026 |
| `kami-vs-kita` | grammar | kita includes the listener and kami leaves the listener out; Jakarta speech often uses kita for both, so kami is taught for clarity and kita accepted | `personal-pronouns` | SAD [I]; CJI [I] |
| `zero-copula` | grammar | Nouns, adjectives and places follow the subject directly; adalah belongs to definitions and formal writing and is recognition-only at A1 | `svo-word-order` | TBBBI [I]; spoken list (verify) |
| `ada-existential` | grammar | ada for existence, possession and being present, and tidak ada or nggak ada for none | `svo-word-order` | TBBBI [I]; LL §3.4 [V-doc] |
| `negation-tidak-nggak-bukan` | grammar | tidak in writing and nggak or enggak in speech negate verbs and adjectives; bukan negates nouns and corrects; all accepted everywhere, gak and ga read as chat spellings | `zero-copula` | TBBBI [I]; KBBI enggak, variant nggak (cak) [V] |
| `time-words-not-tense` | grammar | Aspect and time by words: sudah or udah, sedang or lagi, akan or mau, tadi, kemarin, besok; the spoken forms taught with the written ones | `no-verb-inflection` | TBBBI [I]; KBBI udah (cak) [V]; LL §3.4 [V-doc] |
| `yes-no-questions` | grammar | Questions by rising intonation, by apa at the start, or by a tag (ya, kan, nggak); the written -kah is recognition-only at A1 | `svo-word-order` | TBBBI [I]; EYD particles [V] |
| `question-words` | grammar | apa, siapa, di mana, kapan, kenapa or mengapa, bagaimana or gimana, berapa; in speech they often stay where the answer would go | `yes-no-questions` | TBBBI [I]; KBBI gimana [V] |
| `no-plural-and-reduplication` | grammar | Nouns do not change for plural; numbers, banyak and semua show quantity, and doubling with a hyphen marks plurality or variety | `head-first-noun-phrase` | TBBBI [I]; EYD hyphen [V] |
| `numeral-classifiers` | grammar | seorang, sebuah, seekor and the se- of one; speech often uses satu or drops the classifier, which is accepted | `no-plural-and-reduplication`, `numbers-time` | TBBBI [I]; usage *(judgement)* |
| `demonstratives-ini-itu` | grammar | ini and itu after the noun or alone, and the emphatic spoken nih and tuh | `head-first-noun-phrase` | TBBBI [I]; KBBI nih, tuh (cak) [V] |
| `possession-and-nya` | grammar | The owner after the thing owned; -nya for his, her or its; spoken punya shown for recognition | `head-first-noun-phrase`, `personal-pronouns` | TBBBI [I]; EYD -nya joined [V] |
| `modal-words-mau-bisa-harus` | grammar | mau for want or about to (ingin in writing), bisa for can, boleh for may, harus and perlu for must and need | `time-words-not-tense` | TBBBI [I]; spoken list (verify) |
| `imperatives-and-ayo` | grammar | Bare-verb instructions, tolong for asking a favour, jangan for don't, ayo and yuk for let's, silakan for please go ahead, mari in formal invitations | `no-verb-inflection` | TBBBI [I] |
| `basic-prepositions-di-ke-dari` | grammar | di for at, ke for to, dari for from, dengan or spoken sama for with, untuk for for; di, ke and dari written apart from the next word | — | TBBBI [I]; EYD kata depan [V] |
| `particle-ya-and-tags` | grammar | ya as a softener and a tag, kan as "right?", learnt in fixed uses before the full particle set at B1 | `yes-no-questions` | CJI [I]; usage [I] |
| `verbs-as-whole-words` | grammar | The commonest verbs learnt as units, with and without meN-; speech often drops it or uses a bare nasal form, both accepted for frequent verbs | `no-verb-inflection` | TBBBI [I]; CJI [I] |
| `adjective-predicates` | grammar | Adjectives straight after the subject, with sangat, sekali, agak, kurang and spoken banget | `zero-copula` | TBBBI [I]; KBBI banget [V] |
| `yang-the-one` | grammar | yang plus an adjective to pick something out in shops and menus, before full relative clauses at A2 | `head-first-noun-phrase` | TBBBI [I]; placement *(judgement)* |
| `place-nouns-atas-bawah-dalam` | grammar | di, ke or dari plus a place noun (atas, bawah, dalam, luar, depan, belakang, samping or sebelah, antara, dekat) for on, under, in, outside, in front of, behind, next to, between and near; the place noun can also stand alone | `basic-prepositions-di-ke-dari` | TBBBI [I]; SAD [I]; added 9 Dec 2026 (G15) |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, things and daily life, in the order of the spoken frequency list | — | Frequency list (brief §2) |
| `numbers-time` | vocabulary | se- for one, belas, puluh, ratus, ribu and juta; rupiah prices with a dot for thousands; clock times with jam or pukul, and setengah meaning half before the hour | — | TBBBI [I]; EYD numbers [V] |
| `family-vocab` | vocabulary | Family members, with sibling words that carry relative age (kakak, adik) | `personal-pronouns` | CEFR |
| `food-drink-vocab` | vocabulary | Everyday dishes and drinks as at a warung or on a delivery app, with the ordering words | — | CEFR; setting *(judgement)* |
| `home-vocab` | vocabulary | Rooms, furniture and household objects | — | CEFR |
| `colors-vocab` | vocabulary | Colour words after the noun, often with warna | `head-first-noun-phrase` | CEFR |
| `body-vocab` | vocabulary | Parts of the body | — | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes, including batik and kebaya by name | — | CEFR |
| `weather-vocab` | vocabulary | Heat, rain, floods and the rainy and dry seasons of a tropical climate | — | CEFR; setting |
| `places-town-vocab` | vocabulary | The warung, pasar, minimarket, mosque and church, station and puskesmas, as named on signs, and the most frequent ke-...-an sign nouns (health, cleanliness, security) recognised as whole words | — | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on, turn, near and far inside instructions | `basic-prepositions-di-ke-dari`, `imperatives-and-ayo` | CEFR |
| `jobs-vocab` | vocabulary | Common jobs, with pe- words recognised as job words before the prefix is taught | — | CEFR |
| `days-months-seasons` | vocabulary | Days, months, and the rainy and dry seasons; dates written day, month, year | `numbers-time` | CEFR; setting |
| `common-adjectives` | vocabulary | Frequent describing words and their opposites | `adjective-predicates` | Frequency list |
| `common-verbs` | vocabulary | The most frequent verbs, each with its spoken and written form where they differ (bikin and membuat) | `verbs-as-whole-words` | Frequency list; KBBI bikin (cak) [V] |
| `six-vowels` | pronunciation | a, i, u, o, the schwa e (e pepet) and the é (e taling); spelling writes both as e, and the optional mark ê shows the schwa where needed | — | EYD vowels [V]; SAD [I] |
| `full-final-a` | pronunciation | Final -a is a full [a] in Indonesian, unlike the weak schwa-like final a of Malaysian speech | `six-vowels` | SAD [I]; ms map [V-doc] |
| `final-k-glottal-stop` | pronunciation | k at the end of a native word is a glottal stop, not a k sound; final p and t are unreleased | — | SAD [I] |
| `digraphs-ng-ny-kh-sy` | pronunciation | ng and ny as single sounds, also at the start of a word; kh and sy in Arabic loans, often said as k or h and s in everyday speech | — | EYD consonant digraphs [V]; usage [I] |
| `r-sound` | pronunciation | A tapped or trilled r, pronounced in every position including the end of a word | — | SAD [I] |
| `even-stress` | pronunciation | Light word stress, usually on the next-to-last syllable unless it holds a schwa; the end of the phrase carries the prominence | — | SAD [I] (stress is disputed; verify) |
| `alphabet-and-spelling-aloud` | pronunciation | The Indonesian letter names (be, ce, de, ef, ha, je, ka, ki for q, fe for v, eks, ye, zet), for names, emails and plates | `digraphs-ng-ny-kh-sy` | EYD letter names [V] |
| `question-intonation` | pronunciation | A final rise marks yes/no questions that look like statements; questions with a question word end level or falling | `yes-no-questions` | SAD [I] |
| `unaspirated-stops-and-final-h` | pronunciation | p, t and k without the puff of air English speakers add; h said between like vowels and lightly at the end of a word | — | SAD [I]; added 9 Dec 2026 (P1) |
| `introducing-yourself` | phrasing | Name, where you are from, where you live, job and languages, and asking others the same | `personal-pronouns`, `zero-copula`, `question-words`, `greetings-politeness`, `address-terms` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | suka, nggak suka and senang, with banget and sekali for strength | `adjective-predicates`, `negation-tidak-nggak-bukan` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices, choosing, paying, bargaining gently at the market, and asking for takeaway with bungkus | `numbers-time`, `modal-words-mau-bisa-harus`, `yang-the-one` | CEFR; setting |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and Indonesian form fields (name, identity or passport number, address, postcode) | `introducing-yourself`, `likes-and-dislikes`, `time-words-not-tense` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or person | `numbers-time`, `basic-prepositions-di-ke-dari` | CEFR (as French D9) |
| `greetings-politeness` | register | Selamat pagi, siang, sore and malam, halo and apa kabar; terima kasih, sama-sama, maaf and permisi; religious greetings recognised | — | CEFR; usage [I] |
| `address-terms` | register | Bapak or Pak, Ibu or Bu, Mas, Mbak, Kak, Bang, Dik, Om and Tante where English says you; Kak also as a neutral term in shops and online service; Anda in ads and forms; kamu only to friends and younger people; titles of address written with a capital (EYD) | `personal-pronouns` | SAD [I]; usage [I]; Om, Tante and capitals added, resolver 9 Dec 2026 |
| `formal-and-colloquial-pairs` | register | The pairs met from the first day: tidak and nggak, sudah and udah, saja and aja, bagaimana and gimana, seperti and kayak, membuat and bikin; say either, read both | `negation-tidak-nggak-bukan`, `time-words-not-tense` | KBBI cak labels [V]; CJI [I] |

**Placement.** Everything here is needed for the A1 can-dos, and none of it needs an affix
paradigm. Five choices are mine *(judgement)*:
- **Both layers from the first day.** `formal-and-colloquial-pairs`,
  `negation-tidak-nggak-bukan`, `time-words-not-tense` and `adjective-predicates` teach the
  colloquial and standard forms together. The colloquial ones (*nggak*, *udah*, *aja*, *banget*)
  dominate everyday speech, and KBBI records them as colloquial [V KBBI]. A frequency check on the
  spoken list (brief §2) should confirm the ratios.
- **Jakarta pronouns are recognised, not produced, at A1** (inside `personal-pronouns`). *gue*
  and *lo* are everywhere in video [I], but from a learner they can sound brash to older people and
  outside Jakarta. Production starts at A2 (`jakarta-gue-lo`), in peer scenes only.
- **Verbs as whole words.** The meN- system waits for A2 (`men-prefix`). At A1 frequent verbs are
  learnt as units, in both their prefixed and bare forms (`verbs-as-whole-words`).
- **`particle-ya-and-tags` at A1,** because *ya* and *kan* carry politeness in almost every
  spoken turn [I]. The full particle set waits for B1 (`discourse-particles`).
- **`address-terms` at A1,** because Indonesian avoids "you" in polite speech, and *Bapak*,
  *Ibu*, *Mas*, *Mbak* and *Kak* do that job [I]. *kamu* to an older stranger sounds rude.

**`numbers-time`.** I believe *setengah* plus an hour means half an hour before it, as in
German [I] (verify). EYD V writes thousands with a dot and decimals with a comma
(*Rp5.000,00*) [V EYD], which the grader must respect (brief §2.3).

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (46)**
- Grammar (21): `men-prefix`, `ber-prefix`, `di-passive`, `di-joined-or-apart`, `suffix-kan`, `ter-prefix`, `belum-pernah-masih`, `yang-relative-clauses`, `comparatives`, `conjunctions-and-sequence`, `kalau-and-waktu`, `nya-functions`, `doubling-for-meaning`, `juga-and-pun`, `purpose-untuk-and-biar`, `pe-and-an-nouns`, `nasal-prefix-colloquial`, `negative-pronouns-and-scope`, `frequency-and-habit-words`, `ordinals-fractions-and-approximates`, `verb-chains`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `holidays-and-calendar-vocab`, `tahu-kenal-and-confusable-verbs`.
- Pronunciation (3): `two-e-sounds`, `diphthongs-ai-au-ei-oi`, `loanword-sounds`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (6): `polite-requests`, `informal-messages`, `everyday-religious-formulas`, `indonesia-malaysia-differences`, `jakarta-gue-lo`, `beliau-and-respectful-reference`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `men-prefix` | grammar | The active prefix meN- and its shapes (me-, mem-, men-, meng-, meny-, menge-), with p, t, k and s dropping; finding the root for the dictionary | `verbs-as-whole-words` | TBBBI [I]; MAL [V, secondary] |
| `ber-prefix` | grammar | ber- for intransitive actions, having or wearing something, and doing together | `verbs-as-whole-words` | TBBBI [I] |
| `di-passive` | grammar | di- plus the root for an action done to something, with oleh or spoken sama for the doer; common in speech and very common in news and signs | `men-prefix` | TBBBI [I]; SAD [I] |
| `di-joined-or-apart` | grammar | di- is joined to a verb and written apart before a place; a frequent spelling slip among native writers too | `di-passive`, `basic-prepositions-di-ke-dari` | EYD kata depan [V] |
| `suffix-kan` | grammar | -kan for causing or for doing something for someone, and in requests with tolong | `men-prefix` | TBBBI [I] |
| `ter-prefix` | grammar | ter- for something done by accident, a resulting state, and the superlative | `ber-prefix` | TBBBI [I] |
| `belum-pernah-masih` | grammar | Not yet, ever or never, still, just; belum as the polite "not yet" that leaves the door open | `time-words-not-tense` | TBBBI [I]; usage [I] |
| `yang-relative-clauses` | grammar | yang for who, which and that after the noun, with a passive verb when the noun is the object | `yang-the-one`, `di-passive` | TBBBI [I] |
| `comparatives` | grammar | lebih ... daripada (spoken dari), paling, ter-, sama ... dengan, and se- for as ... as | `adjective-predicates` | TBBBI [I] |
| `conjunctions-and-sequence` | grammar | dan, tapi (tetapi), atau, karena (spoken soalnya), jadi, terus and habis itu in speech and writing | `svo-word-order` | TBBBI [I]; CJI [I] |
| `kalau-and-waktu` | grammar | kalau (jika) for if and waktu or pas (ketika) for when, with no change to the verb | `conjunctions-and-sequence` | TBBBI [I] |
| `nya-functions` | grammar | -nya as object pronoun, owner and definite marker, and in fixed answers such as kayaknya and katanya | `possession-and-nya` | TBBBI [I]; SAD [I] |
| `doubling-for-meaning` | grammar | Doubling for intensity, manner and every, and words that exist only doubled | `no-plural-and-reduplication` | TBBBI [I] |
| `juga-and-pun` | grammar | juga for also, pun for even, and pun after question words for any (written apart), except the conjunctions on EYD's joined list (bagaimanapun, walaupun, maupun and the rest) | `svo-word-order` | TBBBI [I]; EYD pun [V]; EYD partikel [V 9 Dec 2026] |
| `purpose-untuk-and-biar` | grammar | untuk for in order to and for someone; supaya and agar in writing, biar in speech, for so that | `modal-words-mau-bisa-harus` | TBBBI [I]; CJI [I] |
| `pe-and-an-nouns` | grammar | pe- for doers and tools, -an for results and things; read as word families from one root | `men-prefix` | TBBBI [I]; MAL [V, secondary] |
| `nasal-prefix-colloquial` | grammar | In everyday speech meN- often shrinks to a bare nasal (ng-, ny-, m-, n-) on the root; understood from A2, produced in casual tasks, never required | `men-prefix` | CJI [I]; KBBI ngomong (cak) [V] |
| `negative-pronouns-and-scope` | grammar | tidak ada yang for nobody or nothing, doubled apa-apa and siapa-siapa after a negative, sama sekali for not at all, and where tidak or bukan sits to negate one part of the sentence | `negation-tidak-nggak-bukan`, `juga-and-pun` | TBBBI [I]; added 9 Dec 2026 (G9) |
| `frequency-and-habit-words` | grammar | selalu, sering, biasanya, kadang-kadang, jarang and tidak pernah for habits, with the spoken habitual suka recognised; setiap or tiap with time words; duration with selama | `time-words-not-tense` | TBBBI [I]; usage [I]; added 9 Dec 2026 (G8, G16) |
| `ordinals-fractions-and-approximates` | grammar | pertama, and ke- plus a numeral after the noun for ordinals (ke-2 in figures); setengah, seperempat and per for fractions; puluhan, ratusan and ribuan for tens, hundreds and thousands of; kedua-duanya and ketiganya for both and all three | `numeral-classifiers`, `numbers-time` | TBBBI [I]; added 9 Dec 2026 (G14) |
| `verb-chains` | grammar | Two verbs in a row without a joining word (go and buy, come and fetch), frequent in everyday speech | `verbs-as-whole-words` | TBBBI [I]; re-levelled B2 to A2, 9 Dec 2026 |
| `shopping-money-vocab` | vocabulary | Prices, discounts, cash, QR and e-wallet payment, quantities and receipts; the commonest ke-...-an forms for too X (too big, too small, too expensive) recognised as whole words before ke-an-nouns | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Train, bus, ojek and ride-hailing, ferries and flights, tickets and announcements | `directions-vocab` | CEFR; setting |
| `health-vocab` | vocabulary | Feeling ill, the clinic, puskesmas and pharmacy, sakit with body parts | `body-vocab` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine, with ber- verbs and time words | `ber-prefix`, `time-words-not-tense` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, badminton, football, nongkrong and going out | `ber-prefix` | CEFR; usage [I] |
| `describing-people` | vocabulary | Appearance and character | `comparatives` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, including ter- states and the spoken rasa and kesel | `ter-prefix` | CEFR; usage [I] |
| `nature-and-animals-vocab` | vocabulary | Forest, sea, volcanoes, plants and animals, with the doubled names | `doubling-for-meaning` | CEFR |
| `holidays-and-calendar-vocab` | vocabulary | National days and the holidays of each recognised faith (Lebaran, Natal, Nyepi, Waisak, Imlek), puasa and mudik, the holiday bonus THR and cuti bersama, with Islamic month names recognised | `days-months-seasons`, `everyday-religious-formulas` | Usage [I]; setting *(judgement)*; added 9 Dec 2026 (V4) |
| `tahu-kenal-and-confusable-verbs` | vocabulary | tahu for knowing a fact and kenal for knowing a person or place; pinjam (borrow) against meminjamkan (lend); membawa for both bring and take; pergi and berangkat for leaving; the pair chosen by what is known, lent or left, not by the English verb | `common-verbs`, `suffix-kan` | TBBBI [I]; SAD [I]; added 9 Dec 2026 in the migration to `docs/languages/STANDARD.md` (domain `v-confusable-verbs`) |
| `two-e-sounds` | pronunciation | Words that differ only in schwa or é, and the most frequent words of each kind | `six-vowels` | EYD ê examples [V]; SAD [I] |
| `diphthongs-ai-au-ei-oi` | pronunciation | The four written diphthongs ai, au, ei and oi; in speech final -ai and -au often become e and o (pake, kalo), both accepted | `six-vowels` | EYD diphthongs [V]; CJI [I] |
| `loanword-sounds` | pronunciation | f, v and z in loans (v usually said as f), clusters said the Indonesian way, and English words kept with English sounds in mixed speech | `digraphs-ng-ny-kh-sy` | EYD letter v [V]; usage [I] |
| `everyday-connectors` | phrasing | Joining simple sentences with dan, tapi, karena, jadi and terus | `conjunctions-and-sequence` | CEFR |
| `invitations-and-arrangements` | phrasing | yuk and ayo, inviting, accepting, and declining softly with a reason or with nanti as a non-committal deferral | `modal-words-mau-bisa-harus`, `belum-pernah-masih` | CEFR; usage [I] |
| `online-transactions` | phrasing | Booking, ordering and paying online and through delivery apps, and the confirmation messages | `simple-online-posts`, `shopping-money-vocab` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement | `relaying-simple-information`, `yang-relative-clauses` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting, agreeing and dividing up a simple task | `invitations-and-arrangements` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events with udah, tadi, kemarin and terus | `belum-pernah-masih`, `conjunctions-and-sequence` | CEFR |
| `polite-requests` | register | tolong, minta, bisa ... nggak and boleh, requests with -kan, softening with ya, dong and sebentar, and the di- verb used as a polite request or offer after silakan or tolong | `suffix-kan`, `address-terms`, `di-passive` | CEFR; usage [I] |
| `informal-messages` | register | Chat spelling (gak, yg, dgn, udh, bgt), laughter written as wkwk, emoji, and English words mixed in | `formal-and-colloquial-pairs` | IndoCollex [V licence]; usage [I] |
| `everyday-religious-formulas` | register | Recognising Insyaallah, Alhamdulillah, Assalamualaikum and the greetings of other faiths in Indonesia; when a learner may use them; never in jokes | `greetings-politeness` | Usage [I]; respect *(judgement)* |
| `indonesia-malaysia-differences` | register | The frequent words that differ (car, office, free) and the false friends; Malaysian forms recognised, Indonesian forms produced | `formal-and-colloquial-pairs` | ms map [V-doc]; MAL [V, secondary] |
| `jakarta-gue-lo` | register | The Jakarta pronouns gue and lo (also lu) among peers and online; when they fit, when they sound brash, and aku and kamu as the safe informal pair | `personal-pronouns`, `address-terms` | KBBI gue, lu (cak) [V]; CJI [I] |
| `beliau-and-respectful-reference` | register | beliau as the respectful he or she for elders, teachers and officials, Bapak or Ibu plus a name in the third person, and avoiding dia for people of standing | `address-terms`, `personal-pronouns` | TBBBI [I]; SAD [I]; added 9 Dec 2026 (G29, R1) |

**Placement.** A2 is the affix band: meN- with its sound changes, ber-, di-, -kan and ter-, with
the noun-forming pe- and -an as reading aids. That is the order I believe Indonesian courses use
[I]. Three placements are mine *(judgement)*:
- **The *di-* passive is A2, not B1,** because signs, notices and news use it constantly and
  `cando.a2.reading` needs it.
- **`nasal-prefix-colloquial` is A2.** It comes right after `men-prefix`, because the spoken
  nasal forms are the commonest verb forms in casual video [I; CJI]. A learner who knows only
  *meN-* cannot find them in a dictionary.
- **`jakarta-gue-lo` is a register concept.** It teaches when *gue* and *lo* fit, with
  *aku*/*kamu* as the safe informal pair.

Two more register concepts:
- `everyday-religious-formulas`: Indonesia is religiously diverse, and learners will hear Islamic
  formulas daily, and Christian, Hindu and other greetings in some regions and settings [I].
- `indonesia-malaysia-differences` is A2, because learners meet Malaysian material online from
  the start and need to know which words to produce.

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (47)**
- Grammar (24): `suffix-i`, `memper-verbs`, `ke-an-nouns`, `pe-an-and-per-an-nouns`, `object-focus`, `ke-accidental-colloquial`, `suffix-in-colloquial`, `reporting-bilang-and-bahwa`, `time-clauses`, `concession-and-condition`, `reciprocal-and-rhyming-doubles`, `quantifiers`, `se-prefix-uses`, `nya-exclamations-and-topics`, `guessing-and-advice-words`, `sendiri-and-diri`, `pronoun-clitics-ku-mu`, `aspect-telah-sempat-baru`, `si-and-sang`, `relatives-whose-and-where`, `embedded-questions`, `yang-clefts-and-fronting`, `eyd-spelling-and-capitals`, `adverbs-dengan-secara-and-se-nya`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `root-word-families`.
- Pronunciation (2): `connected-speech-reductions`, `particle-intonation`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `code-switching-with-english`, `titles-and-acronyms-in-the-news`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `suffix-i` | grammar | -i for acting on a place or person or acting repeatedly, and how it differs from -kan | `suffix-kan` | TBBBI [I] |
| `memper-verbs` | grammar | memper-, memper-...-kan and memper-...-i for making more or making happen, and their passives | `men-prefix`, `suffix-kan` | TBBBI [I] |
| `ke-an-nouns` | grammar | ke-...-an for abstract nouns, for being affected by something (caught in the rain, left behind), and on adjectives for too X (too big, too expensive) in standard and colloquial speech | `pe-and-an-nouns` | TBBBI [I]; too-X sense added, resolver 9 Dec 2026 |
| `pe-an-and-per-an-nouns` | grammar | Process and result nouns that fill news reports and forms | `pe-and-an-nouns` | TBBBI [I] |
| `object-focus` | grammar | With a pronoun doer, the object comes first and the pronoun sits right before the bare verb; di- is for third-person doers; the joined ku- and kau- as pronoun doers recognised (songs, captions, writing) | `di-passive` | SAD [I]; TBBBI [I] |
| `ke-accidental-colloquial` | grammar | In speech ke- (sometimes with -an) often does the job of ter- for things that happen by accident or to you, and kena plus a verb marks something unpleasant done to you; understood at B1, produced optionally | `ter-prefix` | CJI [I] |
| `suffix-in-colloquial` | grammar | In Jakarta speech and online, -in replaces -kan and -i on spoken verbs; recognised everywhere, produced only in casual tasks, never in formal writing; the Jakarta -an on adjectives and verbs for more X or get on with it, recognised | `suffix-kan`, `suffix-i`, `nasal-prefix-colloquial` | CJI [I]; IndoCollex [I] |
| `reporting-bilang-and-bahwa` | grammar | kata and spoken bilang for said, bahwa in writing and nothing in speech; katanya for hearsay; time words stay as they were | `conjunctions-and-sequence` | TBBBI [I]; CJI [I] |
| `time-clauses` | grammar | waktu, ketika, sebelum, sesudah or setelah, sejak, sampai, sambil and selama | `conjunctions-and-sequence` | TBBBI [I] |
| `concession-and-condition` | grammar | walaupun, meskipun and biarpun for although, kalau nggak for otherwise, seandainya and andaikan for hypotheses | `kalau-and-waktu` | TBBBI [I]; EYD pun joined [V] |
| `reciprocal-and-rhyming-doubles` | grammar | Doubles for each other, rhyming pairs and partial doubles, and ber-...-an for many doers or scattered action (recognised) | `doubling-for-meaning`, `men-prefix` | TBBBI [I] |
| `quantifiers` | grammar | semua, setiap, tiap, beberapa, sebagian, segala and para before nouns | `no-plural-and-reduplication` | TBBBI [I] |
| `se-prefix-uses` | grammar | se- for as ... as, the same, and as soon as; se-...-nya adverbs are in adverbs-dengan-secara-and-se-nya | `comparatives` | TBBBI [I] |
| `nya-exclamations-and-topics` | grammar | Adjective plus -nya for exclamations, and -nya to point at a topic (masalahnya, sebenarnya) | `nya-functions` | TBBBI [I]; usage [I] |
| `guessing-and-advice-words` | grammar | Guessing and advising with mungkin, kayaknya or sepertinya, pasti, harusnya, sebaiknya and spoken mending | `modal-words-mau-bisa-harus` | TBBBI [I]; usage [I] |
| `sendiri-and-diri` | grammar | sendiri for own and by oneself, and diri sendiri for the self | `personal-pronouns` | TBBBI [I] |
| `pronoun-clitics-ku-mu` | grammar | The short forms of aku and kamu joined to words, common in casual speech, chat, songs and literature; produced with aku and kamu, never with saya; ku- and kau- joined before a bare verb (songs, captions, object focus in writing) and the free kau and engkau recognised from B1 | `personal-pronouns`, `possession-and-nya` | EYD kata ganti [V]; SAD [I]; ku-/kau- moved here from C1, resolver 9 Dec 2026 |
| `aspect-telah-sempat-baru` | grammar | telah as the written sudah, sempat for managed to or had the chance to, baru for just or only then, terlanjur (KBBI: standard; telanjur is the non-standard form) for already past undoing, and spoken keburu for before one could | `belum-pernah-masih` | TBBBI [I]; CJI [I]; added 9 Dec 2026 (G8) |
| `si-and-sang` | grammar | si before a name, nickname or adjective in familiar speech and stories, sang for honour, irony or literary weight, and kaum for a class of people | `head-first-noun-phrase`, `address-terms` | TBBBI [I]; added 9 Dec 2026 (G2) |
| `relatives-whose-and-where` | grammar | yang plus a noun with -nya for whose, tempat or yang for where, headless yang, and the di mana and yang mana relatives of news speech that style guides discourage: understood, not modelled | `yang-relative-clauses`, `nya-functions` | TBBBI [I]; usage [I]; added 9 Dec 2026 (G19) |
| `embedded-questions` | grammar | Questions inside sentences: apakah or spoken apa for whether, question words kept in place after tahu, tanya and lupa, and the spoken tag nggak at the end | `question-words`, `reporting-bilang-and-bahwa` | TBBBI [I]; added 9 Dec 2026 (G20) |
| `yang-clefts-and-fronting` | grammar | Putting the focus first: noun plus yang for it is X who, the predicate moved to the front in speech and headlines, and -lah on the fronted part in writing | `yang-relative-clauses`, `zero-copula` | TBBBI [I]; SAD [I]; added 9 Dec 2026 (G25) |
| `eyd-spelling-and-capitals` | grammar | Capitals for titles and for Bapak and Ibu used in address, hyphens in doubles and before figures and capitals (ke-2, se-Indonesia), loanword spelling, italics for foreign words, and the dot and comma in numbers | `di-joined-or-apart` | EYD hyphen and numbers [V-doc: map header]; capitals and italics [I]; added 9 Dec 2026 (S1) |
| `adverbs-dengan-secara-and-se-nya` | grammar | Manner with dengan or secara plus an adjective (secara is very frequent in news), se-...-nya for as X as possible and as sentence adverbs (sebaiknya, sebenarnya, setidaknya), and ber- plus a doubled time word for for hours or for years | `adjective-predicates`, `se-prefix-uses` | TBBBI [I]; added by the resolver, 9 Dec 2026 (reviewer A4, G26) |
| `work-and-study-vocab` | vocabulary | Jobs, offices, applications, schools and universities | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps and online services, with the English loans and their Indonesian spelling | `everyday-vocab` | CEFR |
| `housing-vocab` | vocabulary | Renting a kos or a house, deposits, utilities and neighbours | `home-vocab` | CEFR; setting |
| `everyday-admin-vocab` | vocabulary | Identity cards, permits, banks, forms and official letters | `everyday-vocab` | CEFR |
| `false-friends` | vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language | `everyday-vocab` | CEFR; contrast notes |
| `root-word-families` | vocabulary | One root and its family (to learn, to teach, student, lesson), to guess unknown words from affixes | `men-prefix`, `ber-prefix`, `pe-and-an-nouns` | TBBBI [I]; MAL [V, secondary] |
| `connected-speech-reductions` | pronunciation | Recognising the contracted forms of fast speech (dropped first syllables, gitu and gini, emang); production of full or contracted forms accepted | `formal-and-colloquial-pairs`, `diphthongs-ai-au-ei-oi` | CJI [I]; KBBI gimana [V] |
| `particle-intonation` | pronunciation | The pitch that goes with ya, kan, dong, sih and question tags, which changes their meaning | `question-intonation`, `particle-ya-and-tags` | SAD [I] |
| `discourse-particles` | phrasing | sih, dong, kok, deh, kan, lho, nih and tuh: what each adds about the speaker's attitude and the listener; spoken -lah after verbs and particles for giving in or settling a matter, recognised | `particle-ya-and-tags`, `yes-no-questions` | KBBI dong *cak*, sih *cak*, deh Jk (Melayu Jakarta) [V 9 Dec 2026]; CJI [I] |
| `spoken-fillers` | phrasing | Hesitation words and fillers such as apa namanya, gitu and kayak that buy time | — | CEFR; usage [I] |
| `idioms` | phrasing | High-frequency fixed idiomatic phrases of everyday speech, with their register | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with time clauses and sequence words | `time-clauses` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with brief reasons (menurut saya, rasanya, kayaknya) | `reporting-bilang-and-bahwa` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results with karena, soalnya, jadi, makanya and akibatnya | `conjunctions-and-sequence`, `concession-and-condition` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining politely and asking for a fix in shops, offices, a kos and online stores | `polite-requests`, `ter-prefix` | CEFR |
| `hopes-plans-ambitions` | phrasing | Hopes and plans with semoga, berharap, pengin and rencana | `modal-words-mau-bisa-harus`, `guessing-and-advice-words` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting on posts, replying to others and asking for clarification | `expressing-opinion` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information in a clear, short text on a familiar subject | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking for repetition and confirming details | `yes-no-questions` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what one person says to another in everyday situations | `relaying-the-main-point`, `address-terms` | CEFR |
| `formal-register` | register | Formal emails and letters: Bapak, Ibu and Anda, standard forms only, the layout of an official letter | `address-terms`, `polite-requests` | CEFR; TBBBI [I] |
| `code-switching-with-english` | register | When Indonesians mix English into speech (urban youth, work, social media) and when they do not; following mixed speech without treating it as wrong | `informal-messages` | Usage [I] |
| `titles-and-acronyms-in-the-news` | register | The titles and short forms that fill news reports (Presiden, Menteri, Gubernur, Bapak and Ibu before names, institution acronyms); recognition | `address-terms` | Usage [I]; EYD acronyms [V] |

**Placement.** B1 completes the standard affix system (-i, memper-, ke-...-an, pe-...-an and
per-...-an) and the voice system (`object-focus`). It also adds the two Jakarta affixes,
`suffix-in-colloquial` and `ke-accidental-colloquial` *(judgement)*:
- both are understood from B1, because vlogs and podcasts use them constantly [I; CJI];
- production is optional, in casual tasks only;
- they are never taught as standard, and Kiri uses them only when the learner chooses a casual
  style (brief §5).

`discourse-particles` gets its own phrasing concept, as the German map does with modal particles.
*sih*, *dong*, *kok* and *deh* carry attitude in almost every spoken turn [I]; KBBI labels
*dong* and *sih* colloquial and *deh* Jakarta [V KBBI].

`pronoun-clitics-ku-mu` is **productive** in Indonesian, unlike in the Malay map. The forms
*-ku* and *-mu* are normal with *aku* and *kamu* in casual speech and chat [I], but must not
be mixed with *saya*.

`titles-and-acronyms-in-the-news` is recognition: Indonesian news is dense with titles and
abbreviated institution names [I].

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (34)**
- Grammar (11): `stacked-affixes`, `formal-copulas`, `nominal-style`, `formal-clause-linking`, `written-focus-particles`, `choosing-the-voice`, `large-numbers-and-figures`, `hedging-adverbs`, `counterfactual-conditionals`, `tersebut-and-written-reference`, `compounds-and-their-spelling`.
- Vocabulary (8): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `acronyms-and-blends`, `borrowed-affixes`.
- Pronunciation (2): `contrastive-emphasis`, `broadcast-pronunciation`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `jakarta-slang-and-prokem`, `taboo-topics-and-sara`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `stacked-affixes` | grammar | Reading long derived words back to the root (negated abstract nouns, double-affixed passives) | `memper-verbs`, `ke-an-nouns` | TBBBI [I]; MAL [V, secondary] |
| `formal-copulas` | grammar | The formal linking verbs of writing and broadcast speech, and when each fits | `zero-copula`, `formal-register` | TBBBI [I] |
| `nominal-style` | grammar | Turning actions into nouns for reports and news, and unpacking them when reading | `pe-an-and-per-an-nouns`, `ke-an-nouns` | TBBBI [I] |
| `formal-clause-linking` | grammar | sedangkan, sementara, sekalipun, seolah-olah and seakan-akan, agar and supaya, padahal, and the result links sehingga and oleh karena itu | `time-clauses`, `concession-and-condition` | TBBBI [I] |
| `written-focus-particles` | grammar | The written uses of the focus particles; -lah, -kah and -tah joined, pun apart except in EYD's fixed list of fourteen joined conjunctions | `particle-ya-and-tags`, `juga-and-pun` | EYD partikel [V] |
| `choosing-the-voice` | grammar | How news and reports choose the voice to keep the topic first, and what the spoken ke- adds | `object-focus`, `ke-accidental-colloquial`, `ter-prefix` | TBBBI [I]; SAD [I] |
| `large-numbers-and-figures` | grammar | ribu, juta, miliar, triliun and persen; the dot for thousands and the comma for decimals; how figures are read aloud in the news | `numbers-time` | EYD tanda titik, tanda koma [V] |
| `hedging-adverbs` | grammar | barangkali, kemungkinan besar, rupanya, tampaknya, agaknya and konon (so they say) | `guessing-and-advice-words` | TBBBI [I] |
| `counterfactual-conditionals` | grammar | seandainya, andaikan and kalau saja with sudah or tadi for what did not happen, and pasti, tentu or mungkin in the result; the verb never changes, so these words carry the unreality | `concession-and-condition`, `belum-pernah-masih` | TBBBI [I]; SAD [I]; added 9 Dec 2026 (G21) |
| `tersebut-and-written-reference` | grammar | tersebut after a noun for the one just mentioned, hal ini and hal itu, berikut for what follows, and -nya pointing back: the reference words of news and reports | `demonstratives-ini-itu`, `nya-functions` | TBBBI [I]; added 9 Dec 2026 (G28) |
| `compounds-and-their-spelling` | grammar | Compound nouns written apart, the fixed list of compounds written joined, and compounds that take a prefix and a suffix together and are then written joined | `word-building` | EYD gabungan kata [I]; added 9 Dec 2026 (G26) |
| `news-and-media-vocab` | vocabulary | Broadcast and press vocabulary and the wording of news reports | `everyday-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | National and regional institutions, parties, elections and social questions | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, jobs market, prices, finance and trade | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Climate, floods, earthquakes and volcanoes, energy and health research in the news | `news-and-media-vocab` | CEFR; setting |
| `arts-culture-vocab` | vocabulary | Film, sinetron, music, literature and reviews | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Using affixes to understand and form words never seen before | `root-word-families`, `stacked-affixes` | TBBBI [I] |
| `acronyms-and-blends` | vocabulary | The syllable blends and acronyms that run through Indonesian news, administration and daily life, read as words | `titles-and-acronyms-in-the-news`, `word-building` | EYD singkatan dan akronim [V]; usage [I] |
| `borrowed-affixes` | vocabulary | Affixes borrowed from Sanskrit (-wan and -wati, -man, pra-, pasca-), Arabic (-i and -iah) and Dutch or English (-isme, -isasi, -is, non-), with the native bound form antar- (from antara) taught beside them: what each means and the register it carries | `word-building` | TBBBI [I]; added 9 Dec 2026 (G26, V3) |
| `contrastive-emphasis` | pronunciation | Moving the prominence and using particles and pun to contrast or correct | `even-stress`, `particle-intonation` | SAD [I] |
| `broadcast-pronunciation` | pronunciation | The careful speech of news readers (full diphthongs, clear finals, few reductions), understood and optionally produced | `full-final-a`, `two-e-sounds` | Usage [I] |
| `argument-connectors` | phrasing | Adding, contrasting, conceding and concluding in an argument | `formal-clause-linking` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and setting out the opposite | `concession-and-condition`, `formal-clause-linking` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, building on others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with modal words, adverbs and particles | `hedging-adverbs` | CEFR |
| `online-collaboration` | phrasing | Linking contributions to others' in group work online, handling misunderstandings | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without causing loss of face, since direct refusal is often avoided | `expressing-opinion`, `hedging-adverbs` | CEFR; usage [I] |
| `reformulating` | phrasing | Saying it another way, clarifying and correcting yourself | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `summarising-a-short-text`, `reporting-bilang-and-bahwa` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding a line of argument | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb and noun pairs of formal Indonesian (making a decision, taking action) | `nominal-style` | CEFR |
| `professional-writing-register` | register | Reports, minutes and work emails in standard Indonesian | `formal-register`, `formal-copulas` | CEFR |
| `jakarta-slang-and-prokem` | register | Prokem and youth words (bokap, cewek, kepo, mager, baper, gabut, santuy) and number slang of Hokkien origin; when they fit and how fast they date | `jakarta-gue-lo`, `discourse-particles`, `suffix-in-colloquial` | KBBI bokap, cewek, kepo, mager, baper, gabut, santuy (cak) [V]; CJI [I] |
| `taboo-topics-and-sara` | register | Recognising the topics Indonesians treat as sensitive (ethnicity, religion, race and group relations, known as SARA), the euphemisms used around them, and why jokes about religion are avoided | `everyday-religious-formulas`, `polite-disagreement` | Usage [I]; brief §0 [V-doc]; added 9 Dec 2026 (R4) |

**Placement.** B2 is formal Indonesian: the copulas, nominal style, written focus particles and
formal linking. `formal-copulas` moves *adalah*, *ialah* and *merupakan* from recognition to
production here *(judgement)*. `acronyms-and-blends` is vocabulary: syllable blends and acronyms
are read as words and are hard to look up [I]; EYD V gives the rules for writing them [V EYD].

`jakarta-slang-and-prokem` serves `cando.b2.listening` (most films and TV), with words KBBI
already lists as colloquial [V KBBI]. Slang dates fast, so the list is refreshed from the pool
captions every six months *(judgement)*. `broadcast-pronunciation` is optional in production and
never required of a learner.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (24)**
- Grammar (3): `legal-and-official-formulas`, `ellipsis-in-speech`, `literary-forms-recognition`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `loanword-layers`.
- Pronunciation (2): `expressive-intonation`, `regional-accent-recognition`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `regional-languages-in-indonesian`, `malaysian-malay-recognition`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `legal-and-official-formulas` | grammar | The formulas of notices, contracts, regulations and court reports | `nominal-style` | TBBBI [I]; EYD numbers in laws [V] |
| `ellipsis-in-speech` | grammar | Dropped subjects, objects and affixes in fast conversation, and how context fills them in | `connected-speech-reductions`, `discourse-particles` | CJI [I] |
| `literary-forms-recognition` | grammar | maka, adapun, hatta and other markers of old and ceremonial texts, and the literary pronoun forms (dikau, engkau in verse); recognition only. The everyday ku- and kau- verb forms are recognised from B1 (pronoun-clitics-ku-mu) | `written-focus-particles` | EYD kata ganti [V]; TBBBI [I] |
| `academic-lexicon` | vocabulary | The vocabulary of university and specialist texts | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Peribahasa and the pantun quatrain, used in speeches, weddings, adverts and banter | `idioms` | TBBBI [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms of different origin and register | `word-building` | CEFR |
| `loanword-layers` | vocabulary | Sanskrit, Tamil, Arabic, Persian, Portuguese, Dutch, Chinese, Javanese and English layers and the register each carries | `loanword-sounds`, `root-word-families` | SAD [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, impatience and warmth | `contrastive-emphasis` | SAD [I] |
| `regional-accent-recognition` | pronunciation | Recognising Javanese-influenced (medok), Sundanese, Batak and Medan, Makassar, Balinese, Ambonese and Papuan accents of Indonesian | `broadcast-pronunciation` | Usage [I] |
| `debate-and-persuasion` | phrasing | Persuading, rebutting and holding the floor | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining festivals, customs and references to people outside the culture | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idioms and colloquial phrases naturally | `idioms`, `jakarta-slang-and-prokem` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony, sarcasm and understatement | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and summaries | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story with timing and effect | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining information from several sources | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, plesetan and the humour of Indonesian stand-up and sketch comedy | `idiomatic-fluency` | CEFR; usage [I] |
| `written-cohesion` | phrasing | Linking a long text so it reads smoothly | `argument-connectors` | CEFR |
| `register-switching` | register | Moving between formal, neutral and colloquial Indonesian within one exchange | `professional-writing-register`, `jakarta-slang-and-prokem` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register in online writing | `code-switching-with-english` | CEFR |
| `strong-language-awareness` | register | Recognising rude and offensive words and softened swear forms and how strong they are, never taught for use | `jakarta-slang-and-prokem` | CEFR |
| `literary-and-journalistic-register` | register | The registers of literature and journalism | `nominal-style` | CEFR |
| `regional-languages-in-indonesian` | register | Javanese, Sundanese and Betawi words and particles that enter everyday Indonesian, recognised and placed by region | `jakarta-slang-and-prokem`, `address-terms` | Usage [I] |
| `malaysian-malay-recognition` | register | Following Malaysian and Singapore Malay clips (cartoons, songs, news) with their different words, pronouns and final a | `indonesia-malaysia-differences` | ms map [V-doc] |

**Placement.** C1 is recognition of the less frequent varieties, plus the shared C1 phrasing and
register ids:
- regional accents (`regional-accent-recognition`);
- regional words inside Indonesian (`regional-languages-in-indonesian`);
- Malaysian Malay (`malaysian-malay-recognition`);
- literary markers (`literary-forms-recognition`, recognition only).

`regional-languages-in-indonesian` is a register concept. Words from Javanese, Sundanese and
Betawi mark region and intimacy more than they add grammar [I]. It is taught with respect for
those languages, which are languages in their own right (brief §6).

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (16)**
- Grammar (2): `old-spellings-and-classical-texts`, `stylistic-choice`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `old-spellings-and-classical-texts` | grammar | Reading names and texts in the pre-1972 spellings (oe for u, dj for j, tj for c, j for y, nj for ny, sj for sy, ch for kh) and excerpts of classical Malay with support | `literary-forms-recognition` | Usage [I] |
| `stylistic-choice` | grammar | Choosing voice, affix and word order for style and emphasis | `choosing-the-voice`, `stacked-affixes` | TBBBI [I] |
| `connotation-and-nuance` | vocabulary | Awareness of connotation across near-synonyms and loan layers | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Literary, archaic and specialist words | `academic-lexicon`, `loanword-layers` | CEFR |
| `prosody-for-precision` | pronunciation | Using prosody to make finer points of meaning clear | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following regional Indonesian at natural speed, including eastern Indonesian varieties of Malay | `regional-accent-recognition` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding allusions to pantun, films, songs and memes | `wordplay-and-humour` | CEFR |
| `building-consensus` | phrasing | Guiding discussion towards agreement (musyawarah and mufakat) | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining slant, register and irony in a text | `synthesis-of-sources` | CEFR |
| `fine-modification` | phrasing | Precise qualification of meaning | `hedging-and-nuance` | CEFR |
| `genre-conventions` | phrasing | Conventions of genres from speeches to reviews | `written-cohesion` | CEFR |
| `managing-online-friction` | phrasing | Handling misunderstandings and heated reactions online with tact | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly others hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional accents, Jakarta speech, English mixing and standard speech signal about speakers and situations | `register-switching`, `regional-accent-recognition` | CEFR |
| `institutional-and-diplomatic-register` | register | The language of institutions, ceremonies and diplomacy | `legal-and-official-formulas`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Indonesia's many communities and between Indonesia and Malaysia | `explaining-cultural-references` | CEFR |

**Placement.** C2 uses all the shared C2 ids. `old-spellings-and-classical-texts` covers the
spellings before 1972, which survive in personal names and older print, and classical Malay
excerpts [I]. Names keep their own spelling from A1; the concept is about reading whole texts.
The mediation contexts are Indonesia's many ethnic, regional and religious communities and the
Indonesia–Malaysia relationship (`cross-cultural-mediation`).

---

## 3. Vocabulary targets per level

**Official per-level lists.** I do not know of a published CEFR-graded word list for Indonesian
as a foreign language [I]. Verify with Badan Bahasa's BIPA programme, which may publish level
materials (*Sahabatku Indonesia* textbooks [I]). Okiri therefore uses its own frequency list
(brief §2) for order and the French receptive targets (D5) for size: about 1,000, 2,000, 3,000,
5,000, 8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These targets are planning numbers,
not research findings.**

**How Indonesian words are counted** *(judgement; the Malay rules in `ms.md` §3, plus two
colloquial rules)*:
- **Roots and derived words.** The list is ranked by **root plus affix pattern**:
  - a derived word whose meaning follows from its root and a taught affix counts as known when
    both are known, and does not count toward the target;
  - a derived word with its own meaning counts as its own lemma.
- **Standard and colloquial pairs** (*tidak*/*nggak*/*enggak*, *sudah*/*udah*, *saja*/*aja*,
  *membuat*/*bikin*) are one lemma with several forms, so the list does not split their
  frequency. KBBI's *cak* label and variant links seed the pair table [V KBBI].
- **Colloquial affixes.** A nasal-prefix form (the spoken form of a meN- verb) and an *-in* form
  count with their standard derived form, not as new lemmas. IndoCollex supplies the patterns
  [IC].
- **Doubling.** A plural or intensive double counts with its base; a word that exists only
  doubled, or has its own meaning when doubled, is its own lemma.
- **English insertions** in mixed speech are tagged and kept out of the Indonesian ranking.
  Established loans spelt the Indonesian way are Indonesian lemmas.
- **Acronyms and blends** that behave as words count as lemmas from B2.

**Frequency resources.** The source table, licences and build order are in
`docs/languages/id.md` §2. In short:
1. Indonesian speech transcripts first: pool captions, and an Indonesian colloquial speech set if
   its provenance checks out;
2. subtitles second;
3. web and news text third, never the ranking source.

---

## 4. Pronunciation inventory notes (for the pronunciation card)

**Vowels.**
- **Six vowels, five letters** (`six-vowels`, `two-e-sounds`): *a*, *i*, *u*, *o*, schwa and *é*.
  The letter *e* writes both. EYD V allows *ê* for the schwa where a word is ambiguous, and gives
  minimal pairs [V EYD]. Okiri's word cards should show the vowel on every *e* word.
- **Final -a** (`full-final-a`): a full *a*, unlike Malaysian speech; a learner who studied
  Malaysian Malay should not reduce it [I].
- **Diphthongs** *ai*, *au*, *ei*, *oi* [V EYD]: final *-ai* and *-au* are often *e* and *o* in
  speech (`diphthongs-ai-au-ei-oi`); both accepted.

**Consonants.**
- **Final k** (`final-k-glottal-stop`): a glottal stop in native words; final *p*, *t*, *k* are
  unreleased [I].
- **ng and ny** (`digraphs-ng-ny-kh-sy`): single sounds, also at the start of a word [V EYD],
  which English and French speakers find hard [I].
- **kh and sy** in Arabic loans: often *k*/*h* and *s* in everyday speech [I]; both accepted.
- **r** (`r-sound`): tapped or trilled, pronounced in every position [I].
- **f and v** (`loanword-sounds`): EYD V gives *v* the spoken letter name *fe* [V EYD], and *v*
  is usually said as *f* [I].

**Prosody.**
- **Stress** (`even-stress`): light; the end of the phrase carries prominence. Where word stress
  falls in Indonesian is disputed among linguists [I], so it is never scored. Indonesian is not
  a tone language.
- **Intonation:** `question-intonation` (A1), `particle-intonation` (B1), `contrastive-emphasis`
  (B2), `expressive-intonation` (C1).

**Spelling aloud** (`alphabet-and-spelling-aloud`): EYD V lists the letter names, which differ
from English: for example *ce*, *je*, *ka*, *ki* for q, *fe* for v, *ye* for y [V EYD].

**What can be scored automatically** *(judgement; verify with the speech provider)*:
- **reliably:** final glottal stop vs released *k*; *ng* and *ny* at the start of a word; schwa vs
  *é* in minimal pairs; full final *a* vs schwa; tapped *r*; unwanted inserted vowels in loan
  clusters;
- **with care:** reduced diphthongs (both forms accepted);
- **not scored, feedback only:** intonation, particle pitch, word stress, regional features
  (accepted, never marked wrong), connected-speech reductions.

Reference recordings use a neutral Jakarta-standard accent; regional accents are accepted
alternatives, not targets. Azure's pronunciation-assessment list does not include `id-ID` [V],
so scoring is Okiri's own (brief §4).

---

## 5. Contrast notes per native language

Notes on concepts, not new concepts. Each starts with the concept id it attaches to. All are [I].

### English (en)

- `head-first-noun-phrase`, `demonstratives-ini-itu`, `possession-and-nya`: the noun comes first,
  the reverse of English; the most persistent early error.
- `no-verb-inflection`, `time-words-not-tense`: no tense. English speakers over-use *sudah* as a
  past tense; teach that time words are added only when the time is not clear.
- `personal-pronouns`, `address-terms`, `jakarta-gue-lo`: English *you* has no safe Indonesian
  equivalent; teach names and titles, and when *gue*/*lo* fit.
- `di-passive`, `object-focus`: Indonesian uses the passive far more than English, including in
  speech; English speakers avoid it.
- `code-switching-with-english`: learners understand the English insertions, but must not assume
  every English word is acceptable in formal Indonesian.
- `false-friends`: English loans spelt the Indonesian way are easy to read, but a few shift
  meaning; the list is built with reviewers, not from intuition.
- Pronunciation: released final stops (`final-k-glottal-stop`), *ng* at the start of a word,
  aspirated *p*, *t*, *k* (Indonesian stops are unaspirated), *r*, and stress-timed rhythm.

### Spanish (es)

- `head-first-noun-phrase`: adjectives after the noun, as in Spanish (positive transfer).
- `no-verb-inflection`: relief from conjugation; learners still try to mark person.
- `zero-copula`: no *ser* or *estar*. Learners insert *adalah* everywhere, which is why it is
  recognition-only until B2.
- `six-vowels`: the five Spanish vowels map well; the schwa is new (`two-e-sounds`). *r* is close
  to Spanish *r* (positive).
- `final-k-glottal-stop`: Spanish has few final consonants; the glottal stop is new.

### Simplified Chinese (zh-Hans)

- `numeral-classifiers`: Mandarin has classifiers too (strong positive transfer); the Indonesian
  set is smaller and often dropped in speech.
- `no-verb-inflection`, `time-words-not-tense`: very close to Mandarin aspect marking with time
  words (positive). *sudah* overlaps with Mandarin *le*, but not fully.
- `head-first-noun-phrase`, `yang-relative-clauses`: Mandarin puts modifiers and relative clauses
  before the noun; Indonesian puts them after. The main structural difference.
- `discourse-particles`, `particle-ya-and-tags`: Mandarin speakers already use sentence-final
  particles (positive), but the meanings do not map one to one.
- `jakarta-slang-and-prokem`: some Jakarta slang, including number words, comes from Hokkien [I];
  a point of interest, not a transfer.
- Pronunciation: Indonesian is not tonal, so pitch carries questions and particles instead of word
  meaning. Mandarin speakers often drop final consonants (`final-k-glottal-stop`); *r* is new.

### Hindi (hi)

- `loanword-layers`, `everyday-vocab`: Indonesian has many Sanskrit loans [I] (verify each pair),
  a positive transfer for vocabulary.
- `svo-word-order`, `basic-prepositions-di-ke-dari`: Hindi is verb-final with postpositions;
  Indonesian is verb-medial with prepositions.
- `address-terms`: Hindi's levels of *you* prepare learners for Indonesian's avoidance of *you*
  (positive), but the Indonesian solution is titles, not pronouns.
- `no-verb-inflection`: relief from gender and number agreement on verbs.
- Pronunciation: Hindi aspirated and retroflex stops must not carry over; the schwa is familiar
  (positive).

### Brazilian Portuguese (pt-BR)

- `loanword-layers`, `everyday-vocab`: Portuguese loans from the 16th–17th centuries [I] (verify
  each), a positive transfer.
- `head-first-noun-phrase`: adjectives after the noun (positive).
- `zero-copula`: no *ser* or *estar*; the same over-use of *adalah* as Spanish speakers.
- `address-terms`: Brazilian *você* is informal; *Bapak* and *Ibu* work more like *o senhor* and
  *a senhora* (a useful bridge).
- Pronunciation: no nasal vowels in Indonesian. Brazilian palatalised *t* and *d* before *i*, and
  reduced final *a*, must not carry over (`full-final-a`).

### French (fr)

- `head-first-noun-phrase`: adjectives mostly after the noun (positive).
- `no-verb-inflection`, `time-words-not-tense`: no tense or agreement; learners over-mark time.
- `address-terms`: the *tu*/*vous* habit helps learners notice register, but Indonesian avoids
  pronouns of address altogether in polite speech.
- `di-passive`: the Indonesian passive is far more frequent than the French passive.
- Pronunciation: French phrase-final stress resembles Indonesian phrase prominence (positive).
  *h* is pronounced; *r* is tapped, not uvular; *ng* at the start of a word is new.

---

## 6. Judgement calls to verify

In rough order of impact. **All checks are AI-only** (resolver revision, 9 Dec 2026): two
independent AI reviewers plus corpus evidence (Okiri pool captions, KBBI labels, FrequencyWords
ranks). No native-speaker review is done or promised; what they cannot settle stays open in
`docs/curriculum/reviews/id.md`.
1. **Two layers from A1** (`formal-and-colloquial-pairs`, *nggak*, *udah*, *aja*, *banget*,
   *bikin*). Check against the spoken frequency list and the pool captions once they reach ~3M
   tokens; both AI reviewers re-check the pair table.
2. **When Jakarta forms become productive:** *gue*/*lo* at A2; *-in* and the accidental *ke-* at
   B1; prokem at B2. Check with pool captions from non-Jakarta channels that this does not make
   learners sound brash outside Jakarta; AI reviewers judge the register notes.
3. **The di- passive at A2 and object focus at B1.** Check against the BIPA level contents and
   the order of the main Indonesian-as-a-foreign-language courses.
4. **BIPA levels and CEFR:** read the BIPA competency standard and map BIPA 1–7 to A1–C2 before
   the store listing names a level.
5. **The *setengah* rule for clock times** (`numbers-time`): confirmed [I] by AI reviewer A and
   the resolver (half before the hour); not checked at a source.
6. **Sharing with `ms.md`:** 178 shared ids (recomputed 9 Dec 2026 [V computed]). Check that every shared description is true of both
   varieties before content is forked.
7. **Recognition-only list:**
   - *adalah*/*ialah* until B2;
   - *-kah*;
   - old sentence markers and literary pronoun forms (`literary-forms-recognition`; the
     everyday *ku-*/*kau-* forms are recognised from B1);
   - old spellings;
   - Malaysian Malay.
8. **Religious formulas at A2** (`everyday-religious-formulas`): the wording, and guidance on use
   by learners of any faith, is checked by both AI reviewers for balance across the six
   recognised faiths; items stay on the never-auto list.
9. **Vocabulary counting rules** (§3), especially colloquial affix forms counted with their
   standard forms.
10. **What the speech provider can score** (§4), especially schwa vs *é* and final *a*.
11. **Every example form** (all [I] unless KBBI- or EYD-tagged) is checked by the AI reviewers
    and against corpus evidence (KBBI labels, FrequencyWords ranks, pool captions). **Flagged for
    AI-reviewer and corpus check** in particular:
    - the spoken forms in `kalau-and-waktu` (*pas*);
    - `purpose-untuk-and-biar` (*biar*);
    - `guessing-and-advice-words` (*mending*);
    - `reporting-bilang-and-bahwa` (*bilang*);
    - `hopes-plans-ambitions` (*pengin*);
    - the chat spellings in `informal-messages`.

**Owner items from the reviews** (migration, 9 Dec 2026). Each is an owner row in
`docs/curriculum/reviews/id.md`; none is a blocker.

12. **Upstream subtitle rights** (O1): OPUS gives no formal licence for the OpenSubtitles text
    behind FrequencyWords; lawyer question shared with French Lexique.
13. **Leipzig licence and Stanza model share-alike** (O2): Leipzig not cleared; nlp-id (MIT) is
    the lemmatiser of record until the Stanza question is settled.
14. **Clitic guard, lemma yield and the C2 band** (O3): run the top-2,000 before/after
    comparison and compute the lemma yield (`frequency/id.md`).
15. **UKBI and BIPA level contents** (O4): read them at the source and check level placement.
16. **KBBI/EYD look-ups still [I]** (O5; *telanjur*/*terlanjur* done 2026-12-09, see §7 and notes): the *ke-* hyphen with figures,
    *gabungan kata*, capitals and italics.
17. **[I] claims from the resolution** (O6): *Om*, *Tante*, *Bang*, *Kak*; the *di-* request;
    Jakarta *-an*; affix origins; check against pool captions.
18. **Religious and SARA balance** (O7): a dedicated AI balance pass over
    `everyday-religious-formulas`, `holidays-and-calendar-vocab`, `taboo-topics-and-sara`.
19. **Index files** (O8): `docs/curriculum/README.md` and `docs/languages/id.md` still say 202
    concepts; the map has 222.
20. **Malay alignment** (O9): `yang-clefts-and-fronting` must agree with `ms.md`; the `ms`
    resolver should reuse Indonesian-only ids for the same concepts.
21. **Mastery defaults** (O10): 120 notes entries carry category defaults; refine per entry.
22. **Flagged colloquial forms** (O11): see item 11.
23. **Colloquial ranks and the pair table** (O12): check the top 500 pairs until pool captions
    reach ~3M tokens.
24. **Migration additions** (O13, resolved 9 Dec 2026): `tahu-kenal-and-confusable-verbs` and
    the [I] Use, Pitfalls and Common-errors text written in the migration were read by a third AI
    checker (reviewer C); eight minor fixes applied (`reviews/id.md`, "Post-migration check
    (reviewer C)").

---

## 7. Sources

- Alwi, H., Dardjowidjojo, S., Lapoliwa, H. and Moeliono, A. M. *Tata Bahasa Baku Bahasa
  Indonesia*, 4th ed., Badan Pengembangan dan Pembinaan Bahasa, 2017. [I]
- Badan Pengembangan dan Pembinaan Bahasa. *Ejaan Bahasa Indonesia yang Disempurnakan, Edisi
  Kelima* (EYD V), https://ejaan.kemendikdasmen.go.id. Read 8 December 2026 through the site's
  search index for vowels, diphthongs, consonant digraphs, letter names, prepositions, particles,
  pronoun clitics, numbers and punctuation. [V]
- Badan Pengembangan dan Pembinaan Bahasa. *KBBI VI Daring*, https://kbbi.kemendikdasmen.go.id
  ("Pemutakhiran terakhir: Oktober 2026"). Entries read 8 December 2026 for *enggak* (variant
  *nggak*), *gue*, *lu*, *udah*, *banget*, *dong*, *sih*, *deh*, *nih*, *tuh*, *bikin*, *gimana*,
  *aja*, *kayak*, *cewek*, *bokap*, *kepo*, *mager*, *baper*, *gabut*, *santuy*, *ngomong*,
  *gede*. *ngapain* is not an entry. Re-read 2026-12-09: *enggak* (cak, variant *nggak*), *udah* (cak), *gue* (cak), *ngapain* ("Entri tidak ditemukan"), and *telanjur* (non-standard form, refers to *terlanjur*) [V]. The site states that its content is copyrighted: look-ups
  only, no bulk copying. [V]
- BIPA Daring, https://bipa.kemendikdasmen.go.id (reachable 8 December 2026; re-fetched 2026-12-09:
  the page carries only a one-line portal description and a link to "Standar Pelayanan", no level
  contents) [V]; its page https://bipa.kemendikdasmen.go.id/belajar_info.php?id=OTY%3D lists
  Permendikbud 27/2017 with the field "Bahasa Indonesia bagi Penutur Asing" [V].
- Permendikbud No. 27 Tahun 2017 (Standar Kompetensi Lulusan Kursus dan Pelatihan, including
  BIPA), copy at https://journal.uinjkt.ac.id/index.php/dialektika/article/download/24771/16779 (a "Salinan" PDF copy), read
  2026-12-09: seven levels BIPA 1 to BIPA 7, adapted from CEFR with levelling following UKBI;
  no A1-C2 table [V].
- Sneddon, J. N. *Colloquial Jakartan Indonesian*. Pacific Linguistics, 2006. [I]
- Sneddon, J. N., Adelaar, A., Djenar, D. N. and Ewing, M. C. *Indonesian: A Comprehensive
  Grammar*, 2nd ed., Routledge, 2010. [I]
- Nomoto, H., Choi, H., Moeljadi, D. and Bond, F. (2018). MALINDO Morph. LREC 2018. Dataset card:
  https://huggingface.co/datasets/SEACrowd/malindo_morph (licence tag CC BY 4.0; a conflicting
  listing is noted in `ms.md`). [V, secondary]
- Wibowo, H. A. et al. (2021). IndoCollex: a testbed for morphological transformation of
  Indonesian colloquial words. Findings of ACL 2021 [I]. Code and data:
  https://github.com/haryoa/indo-collex (MIT licence file read 8 December 2026). [V licence]
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/ms.md`; `docs/curriculum-map.md`
  §7, §9, §10; `docs/launch-languages.md` §1.2, §2.2, §3.4 (Indonesian notes);
  `docs/language-opportunity-research.md` (Indonesian row); `docs/languages/id.md`.

---

## Completeness checklist

Coverage of the universal domains of `docs/languages/STANDARD.md` §3.3, built in the migration
(9 Dec 2026) from the old completeness table (`notes/id.md` §1 of the interim format, items
G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) and this map. All 103 shared ids of `can-do.md` §2 are in
the map, so there are no `shared:` rows. Every other concept is named in a domain row or a
`specific` row. One domain, `v-confusable-verbs`, had no concept; `tahu-kenal-and-confusable-verbs`
was added for it (A2). The three `n/a` domains are true of Indonesian: it has no case and no
grammatical mood [I; TBBBI, SAD]. Items of the old table that are not domains: S2 (typing and
input) needs no concept, since EYD's only diacritic *ê* is optional and equal to *e*; S3 (reading
aids) lives in `six-vowels` and `two-e-sounds`.

```coverage
g-nominal-classification | numeral-classifiers | No grammatical gender, noun class or case; nouns are classified only by numeral classifiers (orang, buah, ekor) [I; TBBBI]
g-determiners-definiteness | demonstratives-ini-itu, nya-functions, si-and-sang, tersebut-and-written-reference | No articles; itu, -nya and written tersebut mark a known referent, si and sang mark persons [I; TBBBI]
g-number | no-plural-and-reduplication, numeral-classifiers | Bare nouns for one or many; doubling, numerals and quantity words show number [I; TBBBI]
g-personal-reference | personal-pronouns, kami-vs-kita, jakarta-gue-lo, pronoun-clitics-ku-mu, beliau-and-respectful-reference | One pronoun form for all roles; pro-drop taught from A1 inside personal-pronouns
g-present-nonpast | no-verb-inflection, time-words-not-tense | No tense inflection; the bare verb is the non-past
g-core-irregular-verbs | verbs-as-whole-words, ada-existential, zero-copula | No irregular or suppletive verbs; the be/have/go/do jobs are done by the zero copula, ada and frequent verbs learnt whole
g-copula-existential | zero-copula, ada-existential, formal-copulas | Zero copula in speech; adalah and ialah recognised at A1, produced from B2
g-possession | possession-and-nya, ada-existential | Owner after the thing owned; -nya; ada and punya for have
g-negation-basic | negation-tidak-nggak-bukan | tidak/nggak against bukan
g-questions-basic | yes-no-questions, question-words | Intonation, apa/apakah, tags; question words often in situ in speech
g-modification-basic | head-first-noun-phrase, adjective-predicates, yang-the-one | Modifiers follow the noun; no agreement
g-space-basic | basic-prepositions-di-ke-dari, place-nouns-atas-bawah-dalam | Prepositions plus place nouns
g-modality-basic | modal-words-mau-bisa-harus | Modal words before the bare verb
g-future-near | time-words-not-tense | akan, mau and nanti; no future tense form
g-past-core | time-words-not-tense, belum-pernah-masih | Past by time words and sudah; no past tense form
g-past-aspect | time-words-not-tense, frequency-and-habit-words, aspect-telah-sempat-baru | Aspect is lexical (sudah, sedang, pernah, biasanya), never inflectional
g-future-simple | time-words-not-tense | No future distinct from the near future; akan in writing, mau and nanti in speech
g-object-reference | personal-pronouns, nya-functions, object-focus | Full pronouns or -nya after the verb; object focus from B1
g-reflexive-middle | ber-prefix, ter-prefix, sendiri-and-diri | Middle and intransitive senses by ber- and ter-; reflexive diri sendiri at B1
g-imperative | imperatives-and-ayo, polite-requests | Bare verb, tolong, jangan, ayo, silakan; -lah and the di- request at A2
g-comparison | comparatives, se-prefix-uses | lebih, paling, ter-, se-
g-adverbs | frequency-and-habit-words, doubling-for-meaning, adverbs-dengan-secara-and-se-nya | Frequency adverbs and manner doubles at A2; dengan/secara and se-...-nya at B1
g-time-relations | time-words-not-tense, belum-pernah-masih, time-clauses | sudah, baru, masih, belum, sejak, selama
g-deixis | demonstratives-ini-itu | ini, itu, sini, situ, sana
g-quantity | numeral-classifiers, ordinals-fractions-and-approximates, quantifiers | Quantity words before the noun
g-relative-basic | yang-the-one, yang-relative-clauses | yang for all relatives
g-necessity-obligation | modal-words-mau-bisa-harus, guessing-and-advice-words | harus and perlu at A1; harusnya and sebaiknya at B1
g-word-order-clauses | svo-word-order, object-focus, yang-clefts-and-fronting, choosing-the-voice | SVO in main and subordinate clauses alike; voice and fronting move the object or predicate first
g-case-system | n/a | No case morphology on nouns or pronouns; roles are shown by word order and the voice affixes (g-word-order-clauses, g-passive) [I; TBBBI]
g-conditional-hypothesis | kalau-and-waktu, concession-and-condition | kalau/jika and seandainya with no change to the verb
g-mood-intro | n/a | No grammatical mood: wishes (semoga) and hearsay (katanya) are lexical, in hopes-plans-ambitions and reporting-bilang-and-bahwa; hypotheses are in g-conditional-hypothesis [I; TBBBI]
g-anteriority-past | aspect-telah-sempat-baru, time-words-not-tense | sudah and telah with a past time frame; no pluperfect form
g-pronoun-system-extended | possession-and-nya, demonstratives-ini-itu, question-words, sendiri-and-diri | No separate possessive pronoun forms; punya, ini/itu alone and question words do the work
g-relative-extended | relatives-whose-and-where | -nya for whose, tempat or yang for where; the di mana calque
g-nonfinite-basic | verb-chains, purpose-untuk-and-biar | No infinitive; bare verbs in a row and after untuk
g-reported-speech-basic | reporting-bilang-and-bahwa | kata, bilang, bahwa, katanya
g-negation-extended | negative-pronouns-and-scope, juga-and-pun | apa-apa, tidak ada yang, sama sekali, pun
g-passive | di-passive, object-focus, ter-prefix, ke-accidental-colloquial, choosing-the-voice | di- passive at A2 and object focus at B1; very frequent in speech as well as writing [I; SAD]
g-counterfactual-past | counterfactual-conditionals | Marked by sudah or tadi, not by verb form
g-mood-full | n/a | No grammatical mood (see g-mood-intro); the irrealis is lexical and handled in g-counterfactual-past and g-conditional-hypothesis [I; TBBBI]
g-reported-speech-full | reporting-bilang-and-bahwa, embedded-questions | apakah/apa for whether; no tense shift
g-future-anteriority | time-clauses, time-words-not-tense | sudah with a future time word or a setelah clause; no future perfect form [I]
g-causative | suffix-kan, memper-verbs | -kan and memper- causatives
g-information-structure | yang-clefts-and-fronting, nya-exclamations-and-topics, choosing-the-voice, written-focus-particles | yang clefts, fronting, -nya topics, -lah and pun
g-nonfinite-advanced | time-clauses, nominal-style | No participles; bare-verb clauses after sambil, setelah and the like, and nominalisation, do this work [I]
g-indefinites | negative-pronouns-and-scope, juga-and-pun, quantifiers | Doubled question words, pun for any, beberapa and sebagian
g-literary-forms | literary-forms-recognition, old-spellings-and-classical-texts | Recognition only
g-sequence-of-tenses | reporting-bilang-and-bahwa | No tense or mood to agree; only time words shift in reported speech, taught there
g-formal-syntax | formal-clause-linking, written-focus-particles, legal-and-official-formulas | Formal linking, -lah/-kah, official formulas
g-aspectual-periphrases | aspect-telah-sempat-baru, belum-pernah-masih | telah, sempat, baru, terlanjur; masih, pernah
g-nominal-style | nominal-style, pe-an-and-per-an-nouns | Taught at B2 for news and reports; pe-an and per-an nouns from B1
p-segmental-inventory | six-vowels, final-k-glottal-stop, digraphs-ng-ny-kh-sy, r-sound, unaspirated-stops-and-final-h, full-final-a, two-e-sounds, loanword-sounds | Schwa against é, final glottal stop, initial ng, tapped r, unaspirated stops
p-sound-spelling | six-vowels, digraphs-ng-ny-kh-sy, two-e-sounds, diphthongs-ai-au-ei-oi | Near one-to-one; the letter e is the one ambiguity [V EYD]
p-alphabet-script | alphabet-and-spelling-aloud, eyd-spelling-and-capitals | Latin script, EYD V; no script track
p-prosody-word | even-stress | No tone, no length; stress light and never scored
p-intonation | question-intonation, particle-intonation, contrastive-emphasis, expressive-intonation, prosody-for-precision | Phrase-level only
p-connected-speech | connected-speech-reductions, nasal-prefix-colloquial, diphthongs-ai-au-ei-oi | Recognised, never required
p-varieties | regional-accent-recognition, regional-accents | Recognition only
r-address-system | address-terms, personal-pronouns, beliau-and-respectful-reference, jakarta-gue-lo | Titles instead of you; lexical, not affixal
r-spoken-vs-written | formal-and-colloquial-pairs, informal-messages, ellipsis-in-speech | The baku/colloquial gap is the map's backbone
r-register-levels | formal-register, formal-and-colloquial-pairs, register-switching, professional-writing-register | baku, neutral colloquial, Jakarta
r-informal-and-youth | jakarta-gue-lo, jakarta-slang-and-prokem, suffix-in-colloquial, ke-accidental-colloquial | Jakarta forms produced optionally A2–B2
v-variety-and-borrowing | loanword-layers, borrowed-affixes, regional-languages-in-indonesian, malaysian-malay-recognition, indonesia-malaysia-differences | Malay boundary and the loan layers
v-confusable-verbs | tahu-kenal-and-confusable-verbs, false-friends | tahu/kenal, pinjam/meminjamkan, membawa, pergi/berangkat (added in the migration)
v-institutional-lexicon | everyday-admin-vocab, legal-and-official-formulas, titles-and-acronyms-in-the-news | KTP, KK, permits; official formulas
specific | men-prefix, pe-and-an-nouns, suffix-i, ke-an-nouns, stacked-affixes, compounds-and-their-spelling, root-word-families | The affix system and word formation, the core of Indonesian grammar (old notes §1 G22, G26; language-specific needs)
specific | reciprocal-and-rhyming-doubles | Reduplication beyond plural: reciprocal, rhyming and partial doubles, ber-...-an
specific | particle-ya-and-tags, discourse-particles | Spoken discourse particles (old notes §1 G27)
specific | conjunctions-and-sequence, hedging-adverbs, stylistic-choice, telling-what-you-did | Linking, hedging and style concepts with no universal domain
specific | di-joined-or-apart, large-numbers-and-figures, acronyms-and-blends | EYD spelling of di-/di, reading figures (dot for thousands, comma for decimals) and acronyms and blends [V EYD]
specific | everyday-religious-formulas, holidays-and-calendar-vocab, taboo-topics-and-sara, code-switching-with-english, broadcast-pronunciation | Indonesian social setting: faith formulas and holidays of the recognised faiths, SARA topics, English mixing, broadcast speech
```

### Interim checklist, kept from the old notes §1

The per-item table of the interim format (`notes/README.md` §5), moved here unchanged in the
migration so that no content is lost. "Added" means added to the map on 9 December 2026 by the
author's pass (or the resolver, where stated). The coverage block above is the gated form.

#### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `zero-copula`, `ada-existential`, `basic-prepositions-di-ke-dari`, `formal-copulas` | Zero copula in speech; *adalah*/*ialah*/*merupakan* recognition at A1, produced from B2 |
| G2 | Nominal marking | `no-plural-and-reduplication`, `numeral-classifiers`, `demonstratives-ini-itu`, `possession-and-nya`, `nya-functions`, `quantifiers`; **added: `si-and-sang`** | No gender or case. Definiteness by *-nya*, *itu* and *tersebut*; the personal articles *si*/*sang* were missing |
| G3 | Pronouns, pro-drop | `personal-pronouns`, `kami-vs-kita`, `demonstratives-ini-itu`, `possession-and-nya`, `sendiri-and-diri`, `pronoun-clitics-ku-mu`, `jakarta-gue-lo`, `address-terms` | Subject and object drop is taught from A1 in `personal-pronouns` (recognised and accepted, with a mastery item) and supported by `address-terms` (titles replace "you"); fast-speech ellipsis stays in `ellipsis-in-speech` (C1). Corrected by the resolver (reviewer B5) |
| G4 | Verb agreement | `no-verb-inflection` | N/A as morphology: verbs never agree; the concept teaches that |
| G5 | Present / non-past | `no-verb-inflection`, `time-words-not-tense` | |
| G6 | Past / perfective | `time-words-not-tense`, `belum-pernah-masih`, `telling-what-you-did` | |
| G7 | Future / intention | `time-words-not-tense` (*akan*, *mau*), `modal-words-mau-bisa-harus` | |
| G8 | Aspect | `time-words-not-tense`, `belum-pernah-masih`; **added: `frequency-and-habit-words`, `aspect-telah-sempat-baru`** | Habitual and the finer aspect words (*telah*, *sempat*, *baru*, *terlanjur*) were missing |
| G9 | Negation | `negation-tidak-nggak-bukan`, `juga-and-pun`; **added: `negative-pronouns-and-scope`** | Negative pronouns (*apa-apa*, *tidak ada yang*) and scope were missing |
| G10 | Questions | `yes-no-questions`, `question-words`, `particle-ya-and-tags` | Indirect questions under G20 |
| G11 | Imperatives | `imperatives-and-ayo`, `polite-requests`, `written-focus-particles` | *-lah* as softener in writing |
| G12 | Modality | `modal-words-mau-bisa-harus`, `guessing-and-advice-words`, `hedging-adverbs` | |
| G13 | Comparison | `comparatives`, `se-prefix-uses`, `ter-prefix` | |
| G14 | Quantity | `numeral-classifiers`, `numbers-time`, `quantifiers`, `large-numbers-and-figures`; **added: `ordinals-fractions-and-approximates`** | Ordinals, fractions and *puluhan*-type approximates were missing |
| G15 | Space, motion | `basic-prepositions-di-ke-dari`, `directions-vocab`; **added: `place-nouns-atas-bawah-dalam`** | Locative nouns after *di*/*ke*/*dari* were missing |
| G16 | Time | `time-words-not-tense`, `time-clauses`, `days-months-seasons`, `numbers-time`; **added: `frequency-and-habit-words`** | Frequency and duration |
| G17 | Coordination | `conjunctions-and-sequence`, `everyday-connectors` | |
| G18 | Adverbial subordination | `kalau-and-waktu`, `purpose-untuk-and-biar`, `time-clauses`, `concession-and-condition`, `formal-clause-linking`, `cause-and-consequence` | Result *sehingga* and *oleh karena itu* are now in the map row of `formal-clause-linking` (resolver, reviewer B7) |
| G19 | Relative clauses | `yang-the-one`, `yang-relative-clauses`; **added: `relatives-whose-and-where`** | *-nya* "whose" and the *di mana* calque were missing |
| G20 | Complements, reported speech | `reporting-bilang-and-bahwa`; **added: `embedded-questions`** | |
| G21 | Conditionals | `kalau-and-waktu`, `concession-and-condition`; **added: `counterfactual-conditionals`** | Counterfactuals marked by *sudah*/*tadi*, not by verb form |
| G22 | Voice and valency | `men-prefix`, `ber-prefix`, `di-passive`, `object-focus`, `ter-prefix`, `ke-accidental-colloquial`, `suffix-kan`, `suffix-i`, `memper-verbs`, `reciprocal-and-rhyming-doubles`, `choosing-the-voice` | The core of Indonesian grammar; well covered |
| G23 | Mood, evidentials | `hopes-plans-ambitions` (*semoga*), `reporting-bilang-and-bahwa` (*katanya*), `hedging-adverbs` (*konon*) | N/A as morphology: no grammatical mood; optative and hearsay are lexical |
| G24 | Non-finite forms, serial verbs | `verb-chains` (**re-levelled B2 → A2**), `nominal-style`, `purpose-untuk-and-biar`, `time-clauses` (*sambil*) | No infinitive or participle; bare verbs and nominalisations do the work |
| G25 | Information structure | `object-focus`, `choosing-the-voice`, `nya-exclamations-and-topics`, `written-focus-particles`, `contrastive-emphasis`; **added: `yang-clefts-and-fronting`** | The *yang* cleft and predicate fronting were missing |
| G26 | Word formation | `root-word-families`, `word-building`, `stacked-affixes`, `doubling-for-meaning`, `pe-and-an-nouns`, `ke-an-nouns`, `acronyms-and-blends`, `reciprocal-and-rhyming-doubles`; **added: `compounds-and-their-spelling`, `borrowed-affixes`; resolver added `adverbs-dengan-secara-and-se-nya`** | Adverb formation (*dengan*/*secara*, *se-...-nya*) was missing (reviewer A4) |
| G27 | Discourse particles | `particle-ya-and-tags`, `discourse-particles`, `written-focus-particles`, `particle-intonation` | |
| G28 | Ellipsis, cohesion | `ellipsis-in-speech`, `written-cohesion`, `nya-functions`; **added: `tersebut-and-written-reference`** | *tersebut* is among the commonest words of news [I] |
| G29 | Honorific morphology | `address-terms`; **added: `beliau-and-respectful-reference`** | N/A as morphology: politeness is lexical (titles, *beliau*), not affixal |
| G30 | Literary, archaic | `literary-forms-recognition`, `old-spellings-and-classical-texts`, `literary-and-journalistic-register` | Recognition only |

#### Pronunciation (P)

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments, hard contrasts | `six-vowels`, `two-e-sounds`, `final-k-glottal-stop`, `digraphs-ng-ny-kh-sy`, `r-sound`, `loanword-sounds`; **added: `unaspirated-stops-and-final-h`** | Aspiration was only in the contrast notes |
| P2 | Stress, length, tone | `even-stress` | Not a tone language; no length contrast; stress disputed and never scored |
| P3 | Connected speech | `connected-speech-reductions`, `diphthongs-ai-au-ei-oi`, `nasal-prefix-colloquial` | |
| P4 | Intonation | `question-intonation`, `particle-intonation`, `contrastive-emphasis`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, `six-vowels`, `two-e-sounds`, `large-numbers-and-figures`, `acronyms-and-blends`, `broadcast-pronunciation` | The one ambiguity is the letter *e* |
| P6 | Regional accents | `regional-accent-recognition`, `regional-accents` | Recognition |

#### Vocabulary (V)

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 used | |
| V2 | Lemma target per level | Map §1 and §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+ | Planning numbers; bands in `frequency/id.md` |
| V3 | Word formation, collocation | `root-word-families`, `word-building`, `verb-noun-collocations`, `stacked-affixes`; **added: `borrowed-affixes`** | |
| V4 | Culture-bound vocabulary | `family-vocab` (relative-age siblings), `address-terms`, `food-drink-vocab`, `everyday-religious-formulas`; **added: `holidays-and-calendar-vocab`** | Holidays of six recognised faiths, *mudik*, *THR* |

#### Register (R)

| # | Area | Covered by | Note |
|---|---|---|---|
| R1 | Address and politeness | `address-terms`, `greetings-politeness`, `polite-requests`, `jakarta-gue-lo`; **added: `beliau-and-respectful-reference`** | |
| R2 | Spoken vs written, online | `formal-and-colloquial-pairs`, `informal-messages`, `formal-register`, `online-tone-and-register` | The baku/colloquial gap is the map's backbone |
| R3 | Varieties, code-switching | `code-switching-with-english`, `regional-languages-in-indonesian`, `malaysian-malay-recognition`, `indonesia-malaysia-differences`, `social-meaning-of-variation` | |
| R4 | Strong language, taboo | `strong-language-awareness`; **added: `taboo-topics-and-sara`** | Taboo topics (SARA) needed their own concept |

#### Script and orthography (S)

| # | Area | Covered by | Note |
|---|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, `di-joined-or-apart`, `written-focus-particles`, `acronyms-and-blends`, `old-spellings-and-classical-texts`; **added: `eyd-spelling-and-capitals`** | Latin script, EYD V; no script track |
| S2 | Typing and input | N/A: standard keyboard; no required diacritics (*ê* optional and equal to *e*); chat abbreviations live in `informal-messages` | Brief §2.3 |
| S3 | Reading aids and fading | `six-vowels` introduces the aid (A1); `two-e-sounds` tests it before the fade (reviewer B8) | The only aid is the schwa/é mark on word cards and the register badge on tap cards; the vowel mark fades at B1 *(judgement)* |

#### Language-specific needs beyond the checklist

Indonesian needs, and the map has: the affix system (`men-prefix`, `ber-prefix`, `suffix-kan`,
`suffix-i`, `ter-prefix`, `memper-verbs`, `ke-an-nouns`, `pe-and-an-nouns`,
`pe-an-and-per-an-nouns`, `stacked-affixes`); the voice system (`di-passive`, `object-focus`,
`choosing-the-voice`); reduplication (`no-plural-and-reduplication`, `doubling-for-meaning`,
`reciprocal-and-rhyming-doubles`); classifiers (`numeral-classifiers`); the spoken affix layer
(`nasal-prefix-colloquial`, `suffix-in-colloquial`, `ke-accidental-colloquial`); the
baku/colloquial pairs (`formal-and-colloquial-pairs`); particles (`particle-ya-and-tags`,
`discourse-particles`); *-nya* (`possession-and-nya`, `nya-functions`,
`nya-exclamations-and-topics`); the clusivity of "we" (`kami-vs-kita`); acronyms
(`acronyms-and-blends`, `titles-and-acronyms-in-the-news`); and the Malay boundary
(`indonesia-malaysia-differences`, `malaysian-malay-recognition`). Not applicable: tones, noun
classes, case, gender, evidential morphology, honorific verb morphology. Ideophones are marginal
in Indonesian [I] and sit inside `doubling-for-meaning` (sound-symbolic doubles) rather than in
their own concept *(judgement)*.

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/id.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (55 concepts)

```concepts
no-verb-inflection | Verbs without endings | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | A verb has one form for every person, number and time; who and when come from pronouns, names and time words
svo-word-order | Subject, verb, object | grammar | A1 | no-verb-inflection | cando.a1.grammar, cando.a1.writing | Subject, verb, object order in statements, with time words at the start or end of the sentence
head-first-noun-phrase | Noun first, describer after | grammar | A1 | - | cando.a1.grammar, cando.a1.reading | The noun comes first; adjectives, owners and ini or itu follow it, the reverse of English order
personal-pronouns | Personal pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | saya, aku, kamu, Anda, dia, kami, kita, mereka: one form for subject, object and owner; subject and object are often left out when context shows who is meant, which is recognised and accepted from A1; gue and lo recognised as Jakarta forms, not yet produced; kau and engkau recognised for songs and subtitles
kami-vs-kita | Two words for we | grammar | A1 | personal-pronouns | cando.a1.interaction, cando.a1.grammar | kita includes the listener and kami leaves the listener out; Jakarta speech often uses kita for both, so kami is taught for clarity and kita accepted
zero-copula | No "to be" in everyday speech | grammar | A1 | svo-word-order | cando.a1.grammar, cando.a1.speaking | Nouns, adjectives and places follow the subject directly; adalah belongs to definitions and formal writing and is recognition-only at A1
ada-existential | ada: there is, have, be there | grammar | A1 | svo-word-order | cando.a1.speaking, cando.a1.reading | ada for existence, possession and being present, and tidak ada or nggak ada for none
negation-tidak-nggak-bukan | Negation: tidak, nggak and bukan | grammar | A1 | zero-copula | cando.a1.grammar, cando.a1.interaction | tidak in writing and nggak or enggak in speech negate verbs and adjectives; bukan negates nouns and corrects; all accepted everywhere, gak and ga read as chat spellings
time-words-not-tense | Time words instead of tense | grammar | A1 | no-verb-inflection | cando.a1.grammar, cando.a1.speaking | Aspect and time by words: sudah or udah, sedang or lagi, akan or mau, tadi, kemarin, besok; the spoken forms taught with the written ones
yes-no-questions | Yes/no questions | grammar | A1 | svo-word-order | cando.a1.interaction, cando.a1.grammar | Questions by rising intonation, by apa at the start, or by a tag (ya, kan, nggak); the written -kah is recognition-only at A1
question-words | Question words | grammar | A1 | yes-no-questions | cando.a1.interaction, cando.a1.listening | apa, siapa, di mana, kapan, kenapa or mengapa, bagaimana or gimana, berapa; in speech they often stay where the answer would go
no-plural-and-reduplication | Plural from context and doubling | grammar | A1 | head-first-noun-phrase | cando.a1.grammar, cando.a1.reading | Nouns do not change for plural; numbers, banyak and semua show quantity, and doubling with a hyphen marks plurality or variety
numeral-classifiers | Counting words: orang, buah, ekor | grammar | A1 | no-plural-and-reduplication, numbers-time | cando.a1.grammar, cando.a1.vocabulary | seorang, sebuah, seekor and the se- of one; speech often uses satu or drops the classifier, which is accepted
demonstratives-ini-itu | ini and itu, nih and tuh | grammar | A1 | head-first-noun-phrase | cando.a1.grammar, cando.a1.interaction | ini and itu after the noun or alone, and the emphatic spoken nih and tuh
possession-and-nya | Possession and -nya | grammar | A1 | head-first-noun-phrase, personal-pronouns | cando.a1.grammar, cando.a1.speaking | The owner after the thing owned; -nya for his, her or its; spoken punya shown for recognition
modal-words-mau-bisa-harus | mau, bisa, boleh, harus and perlu | grammar | A1 | time-words-not-tense | cando.a1.interaction, cando.a1.speaking | mau for want or about to (ingin in writing), bisa for can, boleh for may, harus and perlu for must and need
imperatives-and-ayo | Instructions, tolong and ayo | grammar | A1 | no-verb-inflection | cando.a1.listening, cando.a1.interaction | Bare-verb instructions, tolong for asking a favour, jangan for don't, ayo and yuk for let's, silakan for please go ahead, mari in formal invitations
basic-prepositions-di-ke-dari | di, ke, dari and sama | grammar | A1 | - | cando.a1.grammar, cando.a1.mediation | di for at, ke for to, dari for from, dengan or spoken sama for with, untuk for for; di, ke and dari written apart from the next word
particle-ya-and-tags | ya, kan and question tags | grammar | A1 | yes-no-questions | cando.a1.speaking, cando.a1.interaction | ya as a softener and a tag, kan as "right?", learnt in fixed uses before the full particle set at B1
verbs-as-whole-words | Frequent verbs learnt whole | grammar | A1 | no-verb-inflection | cando.a1.vocabulary, cando.a1.grammar | The commonest verbs learnt as units, with and without meN-; speech often drops it or uses a bare nasal form, both accepted for frequent verbs
adjective-predicates | Describing with adjectives | grammar | A1 | zero-copula | cando.a1.speaking, cando.a1.writing | Adjectives straight after the subject, with sangat, sekali, agak, kurang and spoken banget
yang-the-one | yang: the one that | grammar | A1 | head-first-noun-phrase | cando.a1.interaction, cando.a1.reading | yang plus an adjective to pick something out in shops and menus, before full relative clauses at A2
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Core high-frequency words for people, things and daily life, in the order of the spoken frequency list
numbers-time | Numbers, rupiah and time | vocabulary | A1 | - | cando.a1.listening, cando.a1.mediation | se- for one, belas, puluh, ratus, ribu and juta; rupiah prices with a dot for thousands; clock times with jam or pukul, and setengah meaning half before the hour
family-vocab | Family | vocabulary | A1 | personal-pronouns | cando.a1.speaking, cando.a1.vocabulary | Family members, with sibling words that carry relative age (kakak, adik)
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Everyday dishes and drinks as at a warung or on a delivery app, with the ordering words
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms, furniture and household objects
colors-vocab | Colours | vocabulary | A1 | head-first-noun-phrase | cando.a1.vocabulary | Colour words after the noun, often with warna
body-vocab | Body | vocabulary | A1 | - | cando.a1.vocabulary | Parts of the body
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes, including batik and kebaya by name
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.online | Heat, rain, floods and the rainy and dry seasons of a tropical climate
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | The warung, pasar, minimarket, mosque and church, station and puskesmas, as named on signs, and the most frequent ke-...-an sign nouns (health, cleanliness, security) recognised as whole words
directions-vocab | Directions | vocabulary | A1 | basic-prepositions-di-ke-dari, imperatives-and-ayo | cando.a1.listening, cando.a1.vocabulary | Left, right, straight on, turn, near and far inside instructions
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.speaking, cando.a1.vocabulary | Common jobs, with pe- words recognised as job words before the prefix is taught
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.writing | Days, months, and the rainy and dry seasons; dates written day, month, year
common-adjectives | Common adjectives | vocabulary | A1 | adjective-predicates | cando.a1.vocabulary, cando.a1.speaking | Frequent describing words and their opposites
common-verbs | Common verbs | vocabulary | A1 | verbs-as-whole-words | cando.a1.vocabulary | The most frequent verbs, each with its spoken and written form where they differ (bikin and membuat)
six-vowels | Six vowels and the two e's | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | a, i, u, o, the schwa e (e pepet) and the é (e taling); spelling writes both as e, and the optional mark ê shows the schwa where needed
full-final-a | A full final a | pronunciation | A1 | six-vowels | cando.a1.phonology, cando.a1.listening | Final -a is a full [a] in Indonesian, unlike the weak schwa-like final a of Malaysian speech
final-k-glottal-stop | Final k as a catch | pronunciation | A1 | - | cando.a1.phonology, cando.a1.listening | k at the end of a native word is a glottal stop, not a k sound; final p and t are unreleased
digraphs-ng-ny-kh-sy | ng, ny, kh and sy | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | ng and ny as single sounds, also at the start of a word; kh and sy in Arabic loans, often said as k or h and s in everyday speech
r-sound | The r sound | pronunciation | A1 | - | cando.a1.phonology | A tapped or trilled r, pronounced in every position including the end of a word
even-stress | Light, even stress | pronunciation | A1 | - | cando.a1.phonology | Light word stress, usually on the next-to-last syllable unless it holds a schwa; the end of the phrase carries the prominence
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | digraphs-ng-ny-kh-sy | cando.a1.writing, cando.a1.phonology | The Indonesian letter names (be, ce, de, ef, ha, je, ka, ki for q, fe for v, eks, ye, zet), for names, emails and plates
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions | cando.a1.phonology, cando.a1.interaction | A final rise marks yes/no questions that look like statements; questions with a question word end level or falling
introducing-yourself | Introducing yourself | phrasing | A1 | personal-pronouns, zero-copula, question-words, greetings-politeness, address-terms | cando.a1.speaking, cando.a1.interaction | Name, where you are from, where you live, job and languages, and asking others the same
likes-and-dislikes | Likes and dislikes | phrasing | A1 | adjective-predicates, negation-tidak-nggak-bukan | cando.a1.speaking, cando.a1.online | suka, nggak suka and senang, with banget and sekali for strength
everyday-transactions | At the warung, the pasar and the shop | phrasing | A1 | numbers-time, modal-words-mau-bisa-harus, yang-the-one | cando.a1.interaction, cando.a1.listening | Ordering, asking prices, choosing, paying, bargaining gently at the market, and asking for takeaway with bungkus
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes, time-words-not-tense | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and Indonesian form fields (name, identity or passport number, address, postcode)
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, basic-prepositions-di-ke-dari | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening | Selamat pagi, siang, sore and malam, halo and apa kabar; terima kasih, sama-sama, maaf and permisi; religious greetings recognised
address-terms | Names and titles instead of "you" | register | A1 | personal-pronouns | cando.a1.interaction, cando.a1.writing | Bapak or Pak, Ibu or Bu, Mas, Mbak, Kak, Bang, Dik, Om and Tante where English says you; Kak also as a neutral term in shops and online service; Anda in ads and forms; kamu only to friends and younger people; titles of address written with a capital (EYD)
formal-and-colloquial-pairs | Written and spoken pairs | register | A1 | negation-tidak-nggak-bukan, time-words-not-tense | cando.a1.listening, cando.a1.reading | The pairs met from the first day: tidak and nggak, sudah and udah, saja and aja, bagaimana and gimana, seperti and kayak, membuat and bikin; say either, read both
place-nouns-atas-bawah-dalam | Place words: atas, bawah, dalam | grammar | A1 | basic-prepositions-di-ke-dari | cando.a1.grammar, cando.a1.listening | di, ke or dari plus a place noun (atas, bawah, dalam, luar, depan, belakang, samping or sebelah, antara, dekat) for on, under, in, outside, in front of, behind, next to, between and near; the place noun can also stand alone
unaspirated-stops-and-final-h | Unaspirated p, t, k and final h | pronunciation | A1 | - | cando.a1.phonology | p, t and k without the puff of air English speakers add; h said between like vowels and lightly at the end of a word
```

### A2 (46 concepts)

```concepts
men-prefix | meN- verbs | grammar | A2 | verbs-as-whole-words | cando.a2.grammar, cando.a2.reading | The active prefix meN- and its shapes (me-, mem-, men-, meng-, meny-, menge-), with p, t, k and s dropping; finding the root for the dictionary
ber-prefix | ber- verbs | grammar | A2 | verbs-as-whole-words | cando.a2.grammar, cando.a2.speaking | ber- for intransitive actions, having or wearing something, and doing together
di-passive | The di- passive | grammar | A2 | men-prefix | cando.a2.grammar, cando.a2.reading | di- plus the root for an action done to something, with oleh or spoken sama for the doer; common in speech and very common in news and signs
di-joined-or-apart | di- joined, di apart | grammar | A2 | di-passive, basic-prepositions-di-ke-dari | cando.a2.writing | di- is joined to a verb and written apart before a place; a frequent spelling slip among native writers too
suffix-kan | The suffix -kan | grammar | A2 | men-prefix | cando.a2.grammar, cando.a2.interaction | -kan for causing or for doing something for someone, and in requests with tolong
ter-prefix | ter- for accident, state and most | grammar | A2 | ber-prefix | cando.a2.grammar, cando.a2.speaking | ter- for something done by accident, a resulting state, and the superlative
belum-pernah-masih | belum, pernah, masih and baru | grammar | A2 | time-words-not-tense | cando.a2.grammar, cando.a2.speaking | Not yet, ever or never, still, just; belum as the polite "not yet" that leaves the door open
yang-relative-clauses | Relative clauses with yang | grammar | A2 | yang-the-one, di-passive | cando.a2.grammar, cando.a2.writing | yang for who, which and that after the noun, with a passive verb when the noun is the object
comparatives | Comparing: lebih, paling, sama | grammar | A2 | adjective-predicates | cando.a2.grammar, cando.a2.speaking | lebih ... daripada (spoken dari), paling, ter-, sama ... dengan, and se- for as ... as
conjunctions-and-sequence | Joining: dan, tapi, karena, terus | grammar | A2 | svo-word-order | cando.a2.writing, cando.a2.speaking | dan, tapi (tetapi), atau, karena (spoken soalnya), jadi, terus and habis itu in speech and writing
kalau-and-waktu | kalau and waktu | grammar | A2 | conjunctions-and-sequence | cando.a2.grammar, cando.a2.interaction | kalau (jika) for if and waktu or pas (ketika) for when, with no change to the verb
nya-functions | -nya as it, the and his or hers | grammar | A2 | possession-and-nya | cando.a2.grammar, cando.a2.listening | -nya as object pronoun, owner and definite marker, and in fixed answers such as kayaknya and katanya
doubling-for-meaning | Doubling for meaning | grammar | A2 | no-plural-and-reduplication | cando.a2.grammar, cando.a2.vocabulary | Doubling for intensity, manner and every, and words that exist only doubled
juga-and-pun | juga and pun | grammar | A2 | svo-word-order | cando.a2.speaking, cando.a2.grammar | juga for also, pun for even, and pun after question words for any (written apart), except the conjunctions on EYD's joined list (bagaimanapun, walaupun, maupun and the rest)
purpose-untuk-and-biar | Purpose: untuk, supaya and biar | grammar | A2 | modal-words-mau-bisa-harus | cando.a2.speaking, cando.a2.writing | untuk for in order to and for someone; supaya and agar in writing, biar in speech, for so that
pe-and-an-nouns | Nouns with pe- and -an | grammar | A2 | men-prefix | cando.a2.vocabulary, cando.a2.reading | pe- for doers and tools, -an for results and things; read as word families from one root
nasal-prefix-colloquial | The spoken nasal prefix | grammar | A2 | men-prefix | cando.a2.listening, cando.a2.speaking | In everyday speech meN- often shrinks to a bare nasal (ng-, ny-, m-, n-) on the root; understood from A2, produced in casual tasks, never required
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary, cando.a2.interaction | Prices, discounts, cash, QR and e-wallet payment, quantities and receipts; the commonest ke-...-an forms for too X (too big, too small, too expensive) recognised as whole words before ke-an-nouns
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary, cando.a2.listening | Train, bus, ojek and ride-hailing, ferries and flights, tickets and announcements
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary, cando.a2.interaction | Feeling ill, the clinic, puskesmas and pharmacy, sakit with body parts
daily-routine-vocab | Daily routine | vocabulary | A2 | ber-prefix, time-words-not-tense | cando.a2.speaking, cando.a2.vocabulary | The day's routine, with ber- verbs and time words
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | ber-prefix | cando.a2.vocabulary | Hobbies, badminton, football, nongkrong and going out
describing-people | Describing people | vocabulary | A2 | comparatives | cando.a2.speaking, cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | ter-prefix | cando.a2.vocabulary | Feelings and moods, including ter- states and the spoken rasa and kesel
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | doubling-for-meaning | cando.a2.vocabulary, cando.a2.reading | Forest, sea, volcanoes, plants and animals, with the doubled names
two-e-sounds | Telling the two e's apart | pronunciation | A2 | six-vowels | cando.a2.phonology, cando.a2.listening | Words that differ only in schwa or é, and the most frequent words of each kind
diphthongs-ai-au-ei-oi | Diphthongs and their spoken forms | pronunciation | A2 | six-vowels | cando.a2.phonology, cando.a2.listening | The four written diphthongs ai, au, ei and oi; in speech final -ai and -au often become e and o (pake, kalo), both accepted
loanword-sounds | Sounds in loanwords | pronunciation | A2 | digraphs-ng-ny-kh-sy | cando.a2.phonology, cando.a2.reading | f, v and z in loans (v usually said as f), clusters said the Indonesian way, and English words kept with English sounds in mixed speech
everyday-connectors | Everyday connectors | phrasing | A2 | conjunctions-and-sequence | cando.a2.writing, cando.a2.speaking | Joining simple sentences with dan, tapi, karena, jadi and terus
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | modal-words-mau-bisa-harus, belum-pernah-masih | cando.a2.interaction, cando.a2.online | yuk and ayo, inviting, accepting, and declining softly with a reason or with nanti as a non-committal deferral
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, shopping-money-vocab | cando.a2.online | Booking, ordering and paying online and through delivery apps, and the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, yang-relative-clauses | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement
group-task-language | Group task language | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | belum-pernah-masih, conjunctions-and-sequence | cando.a2.speaking, cando.a2.writing | A short series of past events with udah, tadi, kemarin and terus
polite-requests | Polite requests | register | A2 | suffix-kan, address-terms, di-passive | cando.a2.interaction, cando.a2.writing | tolong, minta, bisa ... nggak and boleh, requests with -kan, softening with ya, dong and sebentar, and the di- verb used as a polite request or offer after silakan or tolong
informal-messages | Informal messages | register | A2 | formal-and-colloquial-pairs | cando.a2.online, cando.a2.writing | Chat spelling (gak, yg, dgn, udh, bgt), laughter written as wkwk, emoji, and English words mixed in
everyday-religious-formulas | Everyday formulas of faith | register | A2 | greetings-politeness | cando.a2.listening, cando.a2.interaction | Recognising Insyaallah, Alhamdulillah, Assalamualaikum and the greetings of other faiths in Indonesia; when a learner may use them; never in jokes
indonesia-malaysia-differences | Indonesian and Malaysian words | register | A2 | formal-and-colloquial-pairs | cando.a2.reading, cando.a2.listening | The frequent words that differ (car, office, free) and the false friends; Malaysian forms recognised, Indonesian forms produced
jakarta-gue-lo | gue and lo with friends | register | A2 | personal-pronouns, address-terms | cando.a2.interaction, cando.a2.online | The Jakarta pronouns gue and lo (also lu) among peers and online; when they fit, when they sound brash, and aku and kamu as the safe informal pair
negative-pronouns-and-scope | Nothing, nobody, not at all | grammar | A2 | negation-tidak-nggak-bukan, juga-and-pun | cando.a2.grammar, cando.a2.interaction | tidak ada yang for nobody or nothing, doubled apa-apa and siapa-siapa after a negative, sama sekali for not at all, and where tidak or bukan sits to negate one part of the sentence
frequency-and-habit-words | How often: sering, jarang, biasanya | grammar | A2 | time-words-not-tense | cando.a2.speaking, cando.a2.grammar | selalu, sering, biasanya, kadang-kadang, jarang and tidak pernah for habits, with the spoken habitual suka recognised; setiap or tiap with time words; duration with selama
ordinals-fractions-and-approximates | Ordinals, fractions and tens of | grammar | A2 | numeral-classifiers, numbers-time | cando.a2.grammar, cando.a2.reading | pertama, and ke- plus a numeral after the noun for ordinals (ke-2 in figures); setengah, seperempat and per for fractions; puluhan, ratusan and ribuan for tens, hundreds and thousands of; kedua-duanya and ketiganya for both and all three
verb-chains | Verb chains | grammar | A2 | verbs-as-whole-words | cando.a2.speaking, cando.a2.grammar | Two verbs in a row without a joining word (go and buy, come and fetch), frequent in everyday speech
holidays-and-calendar-vocab | Holidays and the calendar | vocabulary | A2 | days-months-seasons, everyday-religious-formulas | cando.a2.vocabulary, cando.a2.reading | National days and the holidays of each recognised faith (Lebaran, Natal, Nyepi, Waisak, Imlek), puasa and mudik, the holiday bonus THR and cuti bersama, with Islamic month names recognised
tahu-kenal-and-confusable-verbs | tahu and kenal, and other verb pairs | vocabulary | A2 | common-verbs, suffix-kan | cando.a2.vocabulary, cando.a2.speaking | tahu for knowing a fact and kenal for knowing a person or place; pinjam (borrow) against meminjamkan (lend); membawa for both bring and take; pergi and berangkat for leaving; the pair chosen by what is known, lent or left, not by the English verb
beliau-and-respectful-reference | beliau and speaking of elders | register | A2 | address-terms, personal-pronouns | cando.a2.interaction, cando.a2.listening | beliau as the respectful he or she for elders, teachers and officials, Bapak or Ibu plus a name in the third person, and avoiding dia for people of standing
```

### B1 (47 concepts)

```concepts
suffix-i | The suffix -i | grammar | B1 | suffix-kan | cando.b1.grammar, cando.b1.reading | -i for acting on a place or person or acting repeatedly, and how it differs from -kan
memper-verbs | memper- and diper- | grammar | B1 | men-prefix, suffix-kan | cando.b1.grammar, cando.b1.reading | memper-, memper-...-kan and memper-...-i for making more or making happen, and their passives
ke-an-nouns | ke-...-an nouns and states | grammar | B1 | pe-and-an-nouns | cando.b1.grammar, cando.b1.vocabulary | ke-...-an for abstract nouns, for being affected by something (caught in the rain, left behind), and on adjectives for too X (too big, too expensive) in standard and colloquial speech
pe-an-and-per-an-nouns | pe-...-an and per-...-an nouns | grammar | B1 | pe-and-an-nouns | cando.b1.reading, cando.b1.vocabulary | Process and result nouns that fill news reports and forms
object-focus | Object first with a pronoun doer | grammar | B1 | di-passive | cando.b1.grammar, cando.b1.writing | With a pronoun doer, the object comes first and the pronoun sits right before the bare verb; di- is for third-person doers; the joined ku- and kau- as pronoun doers recognised (songs, captions, writing)
ke-accidental-colloquial | The spoken ke- for accidents | grammar | B1 | ter-prefix | cando.b1.listening, cando.b1.speaking | In speech ke- (sometimes with -an) often does the job of ter- for things that happen by accident or to you, and kena plus a verb marks something unpleasant done to you; understood at B1, produced optionally
suffix-in-colloquial | The Jakarta suffix -in | grammar | B1 | suffix-kan, suffix-i, nasal-prefix-colloquial | cando.b1.listening, cando.b1.online | In Jakarta speech and online, -in replaces -kan and -i on spoken verbs; recognised everywhere, produced only in casual tasks, never in formal writing; the Jakarta -an on adjectives and verbs for more X or get on with it, recognised
reporting-bilang-and-bahwa | Reporting with bilang, kata and bahwa | grammar | B1 | conjunctions-and-sequence | cando.b1.mediation, cando.b1.grammar | kata and spoken bilang for said, bahwa in writing and nothing in speech; katanya for hearsay; time words stay as they were
time-clauses | Time clauses | grammar | B1 | conjunctions-and-sequence | cando.b1.writing, cando.b1.speaking | waktu, ketika, sebelum, sesudah or setelah, sejak, sampai, sambil and selama
concession-and-condition | walaupun, kalau nggak, seandainya | grammar | B1 | kalau-and-waktu | cando.b1.grammar, cando.b1.interaction | walaupun, meskipun and biarpun for although, kalau nggak for otherwise, seandainya and andaikan for hypotheses
reciprocal-and-rhyming-doubles | Reciprocal and rhyming doubles | grammar | B1 | doubling-for-meaning, men-prefix | cando.b1.vocabulary, cando.b1.reading | Doubles for each other, rhyming pairs and partial doubles, and ber-...-an for many doers or scattered action (recognised)
quantifiers | Quantity words | grammar | B1 | no-plural-and-reduplication | cando.b1.grammar, cando.b1.reading | semua, setiap, tiap, beberapa, sebagian, segala and para before nouns
se-prefix-uses | The prefix se- | grammar | B1 | comparatives | cando.b1.grammar, cando.b1.writing | se- for as ... as, the same, and as soon as; se-...-nya adverbs are in adverbs-dengan-secara-and-se-nya
nya-exclamations-and-topics | -nya for exclamations and topics | grammar | B1 | nya-functions | cando.b1.speaking, cando.b1.listening | Adjective plus -nya for exclamations, and -nya to point at a topic (masalahnya, sebenarnya)
guessing-and-advice-words | mungkin, kayaknya, harusnya, mending | grammar | B1 | modal-words-mau-bisa-harus | cando.b1.speaking, cando.b1.grammar | Guessing and advising with mungkin, kayaknya or sepertinya, pasti, harusnya, sebaiknya and spoken mending
sendiri-and-diri | sendiri and diri | grammar | B1 | personal-pronouns | cando.b1.grammar | sendiri for own and by oneself, and diri sendiri for the self
pronoun-clitics-ku-mu | -ku, -mu and ku- | grammar | B1 | personal-pronouns, possession-and-nya | cando.b1.listening, cando.b1.reading | The short forms of aku and kamu joined to words, common in casual speech, chat, songs and literature; produced with aku and kamu, never with saya; ku- and kau- joined before a bare verb (songs, captions, object focus in writing) and the free kau and engkau recognised from B1
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary, cando.b1.reading | Jobs, offices, applications, schools and universities
technology-internet-vocab | Technology and the internet | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.online | Devices, apps and online services, with the English loans and their Indonesian spelling
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting a kos or a house, deposits, utilities and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | Identity cards, permits, banks, forms and official letters
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language
root-word-families | Root word families | vocabulary | B1 | men-prefix, ber-prefix, pe-and-an-nouns | cando.b1.vocabulary, cando.b1.reading | One root and its family (to learn, to teach, student, lesson), to guess unknown words from affixes
connected-speech-reductions | Reductions in fast speech | pronunciation | B1 | formal-and-colloquial-pairs, diphthongs-ai-au-ei-oi | cando.b1.phonology, cando.b1.listening | Recognising the contracted forms of fast speech (dropped first syllables, gitu and gini, emang); production of full or contracted forms accepted
particle-intonation | Particles and intonation | pronunciation | B1 | question-intonation, particle-ya-and-tags | cando.b1.phonology, cando.b1.listening | The pitch that goes with ya, kan, dong, sih and question tags, which changes their meaning
discourse-particles | Discourse particles | phrasing | B1 | particle-ya-and-tags, yes-no-questions | cando.b1.interaction, cando.b1.listening | sih, dong, kok, deh, kan, lho, nih and tuh: what each adds about the speaker's attitude and the listener; spoken -lah after verbs and particles for giving in or settling a matter, recognised
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction | Hesitation words and fillers such as apa namanya, gitu and kayak that buy time
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | High-frequency fixed idiomatic phrases of everyday speech, with their register
sequencing-a-story | Sequencing a story | phrasing | B1 | time-clauses | cando.b1.speaking, cando.b1.writing | Telling a story or a film plot in order with time clauses and sequence words
expressing-opinion | Expressing an opinion | phrasing | B1 | reporting-bilang-and-bahwa | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with brief reasons (menurut saya, rasanya, kayaknya)
cause-and-consequence | Cause and consequence | phrasing | B1 | conjunctions-and-sequence, concession-and-condition | cando.b1.speaking, cando.b1.writing | Reasons and results with karena, soalnya, jadi, makanya and akibatnya
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests, ter-prefix | cando.b1.interaction | Explaining a problem, complaining politely and asking for a fix in shops, offices, a kos and online stores
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | modal-words-mau-bisa-harus, guessing-and-advice-words | cando.b1.speaking | Hopes and plans with semoga, berharap, pengin and rencana
online-comments-and-replies | Online comments and replies | phrasing | B1 | expressing-opinion | cando.b1.online | Commenting on posts, replying to others and asking for clarification
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the information in a clear, short text on a familiar subject
checking-understanding | Checking understanding | phrasing | B1 | yes-no-questions | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for repetition and confirming details
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point, address-terms | cando.b1.mediation | Relaying the main sense of what one person says to another in everyday situations
formal-register | Formal register | register | B1 | address-terms, polite-requests | cando.b1.writing, cando.b1.interaction | Formal emails and letters: Bapak, Ibu and Anda, standard forms only, the layout of an official letter
code-switching-with-english | Mixing with English | register | B1 | informal-messages | cando.b1.listening, cando.b1.online | When Indonesians mix English into speech (urban youth, work, social media) and when they do not; following mixed speech without treating it as wrong
titles-and-acronyms-in-the-news | Titles and acronyms in the news | register | B1 | address-terms | cando.b1.listening, cando.b1.reading | The titles and short forms that fill news reports (Presiden, Menteri, Gubernur, Bapak and Ibu before names, institution acronyms); recognition
aspect-telah-sempat-baru | telah, sempat, baru and terlanjur | grammar | B1 | belum-pernah-masih | cando.b1.grammar, cando.b1.speaking | telah as the written sudah, sempat for managed to or had the chance to, baru for just or only then, terlanjur (KBBI: standard; telanjur is the non-standard form) for already past undoing, and spoken keburu for before one could
si-and-sang | si and sang before names | grammar | B1 | head-first-noun-phrase, address-terms | cando.b1.grammar, cando.b1.reading | si before a name, nickname or adjective in familiar speech and stories, sang for honour, irony or literary weight, and kaum for a class of people
relatives-whose-and-where | Relatives with -nya, tempat and di mana | grammar | B1 | yang-relative-clauses, nya-functions | cando.b1.grammar, cando.b1.writing | yang plus a noun with -nya for whose, tempat or yang for where, headless yang, and the di mana and yang mana relatives of news speech that style guides discourage: understood, not modelled
embedded-questions | Indirect questions | grammar | B1 | question-words, reporting-bilang-and-bahwa | cando.b1.grammar, cando.b1.mediation | Questions inside sentences: apakah or spoken apa for whether, question words kept in place after tahu, tanya and lupa, and the spoken tag nggak at the end
yang-clefts-and-fronting | Focus with yang and fronting | grammar | B1 | yang-relative-clauses, zero-copula | cando.b1.grammar, cando.b1.speaking | Putting the focus first: noun plus yang for it is X who, the predicate moved to the front in speech and headlines, and -lah on the fronted part in writing
eyd-spelling-and-capitals | EYD V spelling rules | grammar | B1 | di-joined-or-apart | cando.b1.writing, cando.b1.grammar | Capitals for titles and for Bapak and Ibu used in address, hyphens in doubles and before figures and capitals (ke-2, se-Indonesia), loanword spelling, italics for foreign words, and the dot and comma in numbers
adverbs-dengan-secara-and-se-nya | Adverbs: dengan, secara, se-...-nya | grammar | B1 | adjective-predicates, se-prefix-uses | cando.b1.grammar, cando.b1.writing | Manner with dengan or secara plus an adjective (secara is very frequent in news), se-...-nya for as X as possible and as sentence adverbs (sebaiknya, sebenarnya, setidaknya), and ber- plus a doubled time word for for hours or for years
```

### B2 (34 concepts)

```concepts
stacked-affixes | Stacked affixes | grammar | B2 | memper-verbs, ke-an-nouns | cando.b2.reading, cando.b2.grammar | Reading long derived words back to the root (negated abstract nouns, double-affixed passives)
formal-copulas | adalah, ialah and merupakan | grammar | B2 | zero-copula, formal-register | cando.b2.writing, cando.b2.grammar | The formal linking verbs of writing and broadcast speech, and when each fits
nominal-style | Nominal style | grammar | B2 | pe-an-and-per-an-nouns, ke-an-nouns | cando.b2.writing, cando.b2.reading | Turning actions into nouns for reports and news, and unpacking them when reading
formal-clause-linking | Formal clause linking | grammar | B2 | time-clauses, concession-and-condition | cando.b2.writing, cando.b2.grammar | sedangkan, sementara, sekalipun, seolah-olah and seakan-akan, agar and supaya, padahal, and the result links sehingga and oleh karena itu
written-focus-particles | -lah, -kah, -tah and pun in writing | grammar | B2 | particle-ya-and-tags, juga-and-pun | cando.b2.reading, cando.b2.grammar | The written uses of the focus particles; -lah, -kah and -tah joined, pun apart except in EYD's fixed list of fourteen joined conjunctions
choosing-the-voice | Choosing active, passive or object focus | grammar | B2 | object-focus, ke-accidental-colloquial, ter-prefix | cando.b2.grammar, cando.b2.writing | How news and reports choose the voice to keep the topic first, and what the spoken ke- adds
large-numbers-and-figures | Large numbers and figures | grammar | B2 | numbers-time | cando.b2.listening, cando.b2.reading | ribu, juta, miliar, triliun and persen; the dot for thousands and the comma for decimals; how figures are read aloud in the news
hedging-adverbs | Hedging adverbs | grammar | B2 | guessing-and-advice-words | cando.b2.speaking, cando.b2.grammar | barangkali, kemungkinan besar, rupanya, tampaknya, agaknya and konon (so they say)
news-and-media-vocab | News and media | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary, cando.b2.listening | Broadcast and press vocabulary and the wording of news reports
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | National and regional institutions, parties, elections and social questions
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, jobs market, prices, finance and trade
science-environment-vocab | Science and environment | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Climate, floods, earthquakes and volcanoes, energy and health research in the news
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Film, sinetron, music, literature and reviews
word-building | Word building | vocabulary | B2 | root-word-families, stacked-affixes | cando.b2.vocabulary | Using affixes to understand and form words never seen before
acronyms-and-blends | Acronyms and blends | vocabulary | B2 | titles-and-acronyms-in-the-news, word-building | cando.b2.vocabulary, cando.b2.reading | The syllable blends and acronyms that run through Indonesian news, administration and daily life, read as words
contrastive-emphasis | Contrastive emphasis | pronunciation | B2 | even-stress, particle-intonation | cando.b2.phonology | Moving the prominence and using particles and pun to contrast or correct
broadcast-pronunciation | Broadcast pronunciation | pronunciation | B2 | full-final-a, two-e-sounds | cando.b2.phonology, cando.b2.listening | The careful speech of news readers (full diphthongs, clear finals, few reductions), understood and optionally produced
argument-connectors | Argument connectors | phrasing | B2 | formal-clause-linking | cando.b2.writing, cando.b2.speaking | Adding, contrasting, conceding and concluding in an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | concession-and-condition, formal-clause-linking | cando.b2.speaking, cando.b2.writing | Conceding a point and setting out the opposite
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, building on others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | hedging-adverbs | cando.b2.speaking, cando.b2.interaction | Softening claims with modal words, adverbs and particles
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking contributions to others' in group work online, handling misunderstandings
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion, hedging-adverbs | cando.b2.interaction | Disagreeing without causing loss of face, since direct refusal is often avoided
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction | Saying it another way, clarifying and correcting yourself
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reporting-bilang-and-bahwa | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding a line of argument
verb-noun-collocations | Verb–noun collocations | phrasing | B2 | nominal-style | cando.b2.vocabulary, cando.b2.writing | Fixed verb and noun pairs of formal Indonesian (making a decision, taking action)
professional-writing-register | Professional writing | register | B2 | formal-register, formal-copulas | cando.b2.writing | Reports, minutes and work emails in standard Indonesian
jakarta-slang-and-prokem | Jakarta slang and youth words | register | B2 | jakarta-gue-lo, discourse-particles, suffix-in-colloquial | cando.b2.listening, cando.b2.interaction | Prokem and youth words (bokap, cewek, kepo, mager, baper, gabut, santuy) and number slang of Hokkien origin; when they fit and how fast they date
counterfactual-conditionals | Unreal and past conditions | grammar | B2 | concession-and-condition, belum-pernah-masih | cando.b2.grammar, cando.b2.writing | seandainya, andaikan and kalau saja with sudah or tadi for what did not happen, and pasti, tentu or mungkin in the result; the verb never changes, so these words carry the unreality
tersebut-and-written-reference | tersebut and written reference | grammar | B2 | demonstratives-ini-itu, nya-functions | cando.b2.reading, cando.b2.writing | tersebut after a noun for the one just mentioned, hal ini and hal itu, berikut for what follows, and -nya pointing back: the reference words of news and reports
compounds-and-their-spelling | Compounds and how they are written | grammar | B2 | word-building | cando.b2.grammar, cando.b2.writing | Compound nouns written apart, the fixed list of compounds written joined, and compounds that take a prefix and a suffix together and are then written joined
borrowed-affixes | Borrowed affixes: -wan, -isasi, pra- | vocabulary | B2 | word-building | cando.b2.vocabulary, cando.b2.reading | Affixes borrowed from Sanskrit (-wan and -wati, -man, pra-, pasca-), Arabic (-i and -iah) and Dutch or English (-isme, -isasi, -is, non-), with the native bound form antar- (from antara) taught beside them: what each means and the register it carries
taboo-topics-and-sara | Sensitive topics and SARA | register | B2 | everyday-religious-formulas, polite-disagreement | cando.b2.interaction, cando.b2.online | Recognising the topics Indonesians treat as sensitive (ethnicity, religion, race and group relations, known as SARA), the euphemisms used around them, and why jokes about religion are avoided
```

### C1 (24 concepts)

```concepts
legal-and-official-formulas | Legal and official formulas | grammar | C1 | nominal-style | cando.c1.reading, cando.c1.writing | The formulas of notices, contracts, regulations and court reports
ellipsis-in-speech | What fast speech leaves out | grammar | C1 | connected-speech-reductions, discourse-particles | cando.c1.listening, cando.c1.interaction | Dropped subjects, objects and affixes in fast conversation, and how context fills them in
literary-forms-recognition | Literary and old sentence markers | grammar | C1 | written-focus-particles | cando.c1.reading, cando.c1.grammar | maka, adapun, hatta and other markers of old and ceremonial texts, and the literary pronoun forms (dikau, engkau in verse); recognition only. The everyday ku- and kau- verb forms are recognised from B1 (pronoun-clitics-ku-mu)
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | The vocabulary of university and specialist texts
proverbs-and-references | Proverbs, pantun and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.listening | Peribahasa and the pantun quatrain, used in speeches, weddings, adverts and banter
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Choosing between near-synonyms of different origin and register
loanword-layers | Layers of loanwords | vocabulary | C1 | loanword-sounds, root-word-families | cando.c1.vocabulary, cando.c1.reading | Sanskrit, Tamil, Arabic, Persian, Portuguese, Dutch, Chinese, Javanese and English layers and the register each carries
expressive-intonation | Expressive intonation | pronunciation | C1 | contrastive-emphasis | cando.c1.phonology, cando.c1.speaking | Intonation for surprise, irony, impatience and warmth
regional-accent-recognition | Hearing regional Indonesian | pronunciation | C1 | broadcast-pronunciation | cando.c1.phonology, cando.c1.listening | Recognising Javanese-influenced (medok), Sundanese, Batak and Medan, Makassar, Balinese, Ambonese and Papuan accents of Indonesian
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading, rebutting and holding the floor
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining festivals, customs and references to people outside the culture
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, jakarta-slang-and-prokem | cando.c1.vocabulary, cando.c1.interaction | Using idioms and colloquial phrases naturally
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony, sarcasm and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and summaries
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story with timing and effect
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining information from several sources
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idiomatic-fluency | cando.c1.listening | Puns, plesetan and the humour of Indonesian stand-up and sketch comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking a long text so it reads smoothly
register-switching | Register switching | register | C1 | professional-writing-register, jakarta-slang-and-prokem | cando.c1.interaction, cando.c1.speaking | Moving between formal, neutral and colloquial Indonesian within one exchange
online-tone-and-register | Online tone and register | register | C1 | code-switching-with-english | cando.c1.online | Adapting tone and register in online writing
strong-language-awareness | Strong language awareness | register | C1 | jakarta-slang-and-prokem | cando.c1.listening | Recognising rude and offensive words and softened swear forms and how strong they are, never taught for use
literary-and-journalistic-register | Literary and journalistic register | register | C1 | nominal-style | cando.c1.reading | The registers of literature and journalism
regional-languages-in-indonesian | Regional words inside Indonesian | register | C1 | jakarta-slang-and-prokem, address-terms | cando.c1.listening, cando.c1.mediation | Javanese, Sundanese and Betawi words and particles that enter everyday Indonesian, recognised and placed by region
malaysian-malay-recognition | Following Malaysian Malay | register | C1 | indonesia-malaysia-differences | cando.c1.listening, cando.c1.reading | Following Malaysian and Singapore Malay clips (cartoons, songs, news) with their different words, pronouns and final a
```

### C2 (16 concepts)

```concepts
old-spellings-and-classical-texts | Old spellings and classical texts | grammar | C2 | literary-forms-recognition | cando.c2.reading | Reading names and texts in the pre-1972 spellings (oe for u, dj for j, tj for c, j for y, nj for ny, sj for sy, ch for kh) and excerpts of classical Malay with support
stylistic-choice | Stylistic choice | grammar | C2 | choosing-the-voice, stacked-affixes | cando.c2.writing, cando.c2.grammar | Choosing voice, affix and word order for style and emphasis
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Awareness of connotation across near-synonyms and loan layers
rare-and-literary-lexicon | Rare and literary vocabulary | vocabulary | C2 | academic-lexicon, loanword-layers | cando.c2.vocabulary, cando.c2.reading | Literary, archaic and specialist words
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Using prosody to make finer points of meaning clear
regional-accents | Regional accents | pronunciation | C2 | regional-accent-recognition | cando.c2.listening, cando.c2.phonology | Following regional Indonesian at natural speed, including eastern Indonesian varieties of Malay
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening, cando.c2.reading | Understanding allusions to pantun, films, songs and memes
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion towards agreement (musyawarah and mufakat)
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources | cando.c2.mediation | Explaining slant, register and irony in a text
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking | Precise qualification of meaning
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of genres from speeches to reviews
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Handling misunderstandings and heated reactions online with tact
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction | Restructuring around a difficulty so smoothly others hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, regional-accent-recognition | cando.c2.listening, cando.c2.interaction | What regional accents, Jakarta speech, English mixing and standard speech signal about speakers and situations
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | legal-and-official-formulas, professional-writing-register | cando.c2.writing | The language of institutions, ceremonies and diplomacy
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Indonesia's many communities and between Indonesia and Malaysia
```
