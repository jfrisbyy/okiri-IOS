# Jamaican Patwa (jam, Jamaican Patois): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do
ids of its §1. It implements the owner's decision of 8 December 2026 that **Jamaican Patwa
launches at full launch level**: no beta label, and as much immersive content as French or
Spanish. Where live speaking or pronunciation feedback has to be routed differently or is
less exact, that is accepted (`docs/languages/jam.md` §4). It supersedes the "labelled beta"
verdict in `language-opportunity-research.md` §2.7 for this language.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`docs/curriculum/notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the teaching notes
are in `docs/curriculum/notes/jam.md`. AI-only review: no Jamaican speaker has checked this
revision. **Added (6):** `associative-plural-dem`, `indefinite-pronouns-jam`, `tag-questions-jam`
(A2 grammar); `reciprocals-jam` (B1 grammar); `faith-and-folk-belief-vocab` (B1 vocabulary);
`historical-dialect-texts-recognition` (C1 register, recognition only). **Re-described (2):**
`comparatives-dan` now names equality as well; `palatal-ky-gy` now names the matching w-glide
after *b*. **Re-levelled:** none. **Renamed or removed:** none. Evidence for the additions:
APiCS language 8 features 24, 89, 106 and 107 and examples 8-36, 8-138, 8-159, 8-160, read today
through the CLDF export [V]; attestation counts in FineWeb-2 `jam_Latn` with bible.is removed,
computed today [V computed]. Totals: 182 → 188.

**Resolver pass (9 Dec 2026, session 8).** After two independent AI reviews
(`docs/curriculum/reviews/jam.md`). No concept added, re-levelled, renamed or removed; totals
stay 188. **Re-described (19):** `pronouns-jam` (adds *i/it*, mesolect *ar*, the subject-only
forms), `determiners-di-wan` (article *wahn* vs numeral *wan*; English-leaning *a* accepted),
`zero-copula-adjectives` (progressive + adjective reading, AP8 F52), `negation-no` (*nah* met as an
A1 chunk), `questions-jam` and `question-intonation` (sentence-initial *a*, AP8 F103; compound
question words, F19), `modals-waan-kyan`, `nasal-vowels-jam` and `stress-and-rhythm-jam`
(can/can't cue is length and pitch, one pair), `palatal-ky-gy` (*tr*/*dr* affrication),
`continuum-pronunciation` (*v*~*b*, *s*-cluster reduction), `negative-concord-jam` (negative
determiner *no*), `anterior-en-wehn` (fused *nehn*), `conditional-wuda` (*uda*), `if-clauses`
(counterfactual pattern, ex 8-67), `complement-se` (*piik*; zero after cognition verbs),
`comparatives-dan` (*dahn*, forms column), `serial-verbs-jam` (forms column), and the table text of
`indefinite-pronouns-jam` and `tag-questions-jam` aligned with the implementation list.
**Recognition-only flag added (10):** `h-variation`, `word-origins-jam`,
`regional-variety-recognition`, `fast-speech-reductions`, `academic-lexicon`,
`sung-and-chanted-patwa`, `labrish-and-tracing`, `strong-language-awareness`,
`rare-and-literary-lexicon`, `regional-accents` (none is grammar, so the FE-21 list is unchanged).
**Prerequisites added (9):** see the resolution table in the review. **Can-dos added:**
`cando.a2.reading` on `shopping-money-vocab` and `relaying-the-main-point`. Judgement calls 1, 6,
7, 8, 12 and 13 reworded so that nothing depends on a native or community reviewer (AI only).
APiCS examples cited in the new wording were read today by the resolver in the CLDF export [V].

**Migration (9 Dec 2026, session 8).** Moved to the shared standard `docs/languages/STANDARD.md`:
the "Completeness checklist" section (coverage block, plus the interim checklist moved here from
the notes) was added before the implementation list; the teaching notes were split into
`docs/curriculum/notes/jam.md`, `docs/curriculum/phonology/jam.md` and
`docs/curriculum/frequency/jam.md`; the review file was rewritten to the standard's tables
(`docs/curriculum/reviews/jam.md`). **Added (1):** `adverbs-jam` (A2 grammar), because the
checklist domain `g-adverbs` had no concept (AP8 F8, F11, ex 8-9, 8-10, 8-13, read in the
migration [V]). **Re-levelled, renamed or removed:** none. Totals: 188 → 189. Judgement calls 14–22
were added for the owner rows of the review's disagreement log. The frequency plan's primary is now
the Patwa Wikipedia dump (CC BY-SA 4.0), since FineWeb-2's ODC-By 1.0 is not in the standard's
allowed licence set (judgement call 21).

It is drafted by Claude from reference descriptions and general knowledge. **It has not been
reviewed by a Jamaican speaker or linguist**, and I am not a Patwa speaker. Every
Patwa-specific claim is tied to a source in its row or marked *(judgement)*; every example
form is tagged [V] (checked against a cited source) or [I] (unverified; to check against a
published source).

**What this map is not.**
- **Not a translation of the French or English maps.** It was worked backwards from the
  can-dos to what Patwa needs. Shared communicative ids from `can-do.md` §2 are reused; all
  grammar and pronunciation ids are Patwa's own.
- **Not a course in "broken English".** Patwa is taught as a language with its own grammar,
  sound system and history. Content never presents it as slang, an accent, or a deviation from
  English, and never uses caricature (`docs/languages/jam.md` §6).
- **No example sentences in Patwa.** Following `can-do.md` §3, rows use morphemes and single
  words as labels only. Where a full example helps, the row cites an APiCS example number
  (for example *ex 8-4*), as the Lingala map does, rather than an invented sentence.

## Decisions stated up front

**1. Variety taught: the everyday urban mesolect.** Patwa runs along a continuum from deep
rural speech (the basilect) through a middle range (the mesolect) to Jamaican English (the
acrolect), and the three "cannot be systematically distinguished" [V W]. Okiri teaches the
**central/urban mesolect**: the Patwa of Kingston and Spanish Town talk, comedy skits, most
dancehall, talk-radio call-ins and diaspora family speech *(judgement)*. Concretely: *did* as the
past marker, *a* as progressive, *a go* as future, *dem* as plural with English *-s* also
accepted. APiCS describes exactly this split: its default lect is western basilect (*wehn*
anterior, *de* progressive) and its mesolect has *did*, *-in* progressive and variable *-s*
plural, sometimes with *dem* [V AP8].
- **Accepted in production:** western and deeper forms (*de*, *wehn*, *en*, *ben*), English-leaning
  forms (*is*, *-s* plural, *-in*), and English words mixed in where natives mix them. The grader
  never marks a form as wrong because it is deeper or more English-like than the taught form.
- **Recognition only** (heard, explained and quizzed, never required): `anterior-en-wehn`,
  `progressive-de`, `deep-patwa-recognition`, `diaspora-patwa-recognition`,
  `dancehall-and-music-lexicon`, `rastafari-iyaric`, `youth-and-street-slang`,
  `historical-dialect-texts-recognition`, and (resolver pass) `h-variation`, `word-origins-jam`,
  `regional-variety-recognition`, `fast-speech-reductions`, `academic-lexicon`,
  `sung-and-chanted-patwa`, `labrish-and-tracing`, `strong-language-awareness`,
  `rare-and-literary-lexicon`, `regional-accents`. Following the
  Lingala and Swahili convention, each of these ends its description with "Recognition only."
  so the mastery rule and the proving-card planner can read the flag (`ln.md` §12).

**2. Spelling: everyday spelling shown, JLU as the pronunciation layer, both accepted.**
- **Display default:** the everyday English-based spelling most Jamaicans write, in the
  Louise "Miss Lou" Bennett tradition (*wah gwaan*, *nuh*, *cyaan*, *deh*, *pickney*) [V that
  ordinary writers use "an English etymological style", AP8 language description; forms I].
  This is what learners meet in lyrics, captions, comments and memes.
- **Pronunciation layer:** the **Cassidy/JLU** phonemic spelling (Cassidy, first proposed 1961;
  adapted by the Jamaican Language Unit at UWI Mona, set up in 2002) [V WO, W]: short vowels
  *i e a o u*, long *ii aa uu*, glides *ie uo ai ou*, nasal vowels with *-hn* (*kyaahn* "can't"),
  digraphs *ch sh ng zh* [V WO]. Shown on the pronunciation card, as a toggle on captions, and
  under every taught word. It is the spelling of *Di Jamiekan Nyuu Testiment* (2012) [V W].
- **Grader:** accepts everyday spelling, every common variant of it (*nuh*/*no*, *deh*/*de*,
  *yuh*/*yu*, *cyaan*/*kyaan*, *gwaan*/*gwan*), and JLU, through a normalisation table
  (everyday ↔ JLU ↔ English cognate) of the same shape as the Haitian Creole variant-spelling
  table. Neither spelling is "the correct one"; the table defines equivalence, not a norm.
- **ASR output is JLU-like** (the MMS `jam` vocabulary has no *q* or *x* and counts long vowels as
  letter pairs, consistent with JLU training text [V MMS vocab file; inference I]), so captions
  are converted JLU → everyday before display.

**3. English is part of the language's real usage, not an interference.** Natives move along the
continuum and switch into Jamaican English within a sentence. Okiri teaches this as
`patwa-and-english` (A1), `continuum-shifting` (B1), `code-switching-for-effect` (B2) and
`register-switching` (C1). Learner English inside a Patwa answer is graded like a native
switch when a native would switch there, and as a gap only when the Patwa form is a taught,
frequent one the learner is avoiding *(judgement)*.

**4. Frequency first.** Vocabulary order comes from a spoken frequency list (`docs/languages/jam.md`
§2), not from a phrasebook. Function words (*mi*, *di*, *dem*, *a*, *fi*, *no*, *wi*, *unu*, *se*,
*mek*, *pan*, *ina*) are the head of every count made so far [M FW2], and they are exactly the
grammar concepts of A1–A2.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. **English natives are central.**
Patwa's vocabulary is overwhelmingly English-derived, so an English speaker recognises much of
it once the sound correspondences are known, but its grammar is not English: preverbal
markers, no verb agreement, *dem* plurals, *a*/*de*/zero copula. Two English-native groups
matter most:
- **Jamaican-heritage learners** (about 1.23M people of Jamaican ancestry in the US, 249,070 in
  Canada, 142,154 Jamaica-born in England and Wales [V, via `language-opportunity-research.md`
  §2.1]) who often understand a lot and speak little. They place in through a level check and
  get a confidence-first path, never corrected "like foreigners" (judgement call 10).
- **UK and Canadian learners** whose own slang already carries Patwa words through Multicultural
  London English and Toronto slang [V W diaspora note].

**Reference descriptions used** (full entries in Sources):
- **AP8**: Farquharson, *Jamaican structure dataset*, APiCS Online language 8 (2013), read today
  through the CLDF export: 130 feature values, comments and glossed examples [V]. The single
  strongest source here; its default lect is western basilect, so its forms are sometimes deeper
  than the taught mesolect.
- **W**: Wikipedia, "Jamaican Patois", read 8 December 2026 [V 8 Dec, secondary; re-read refused
  9 December, HTTP 429]: pronouns, markers, copula,
  negation, *fi*, orthography, continuum, 2025 manifesto.
- **WO**: Wikipedia, "Cassidy/JLU orthography", read 8 December 2026 [V 8 Dec, secondary].
- **FW2**: FineWeb-2 `jam_Latn`, measured today: 1,410 documents, 707,883 words; 530
  documents from bible.is and 367 from Patwa Wikipedia [M]. Used only for the head of the
  frequency list; it is mostly Bible and encyclopedia text in JLU spelling.
- **DJE**: Cassidy & Le Page, *Dictionary of Jamaican English* (1967; 2nd ed. 1980) [I; existence
  V via AP8 description].
- **Bai66** (Bailey, *Jamaican Creole Syntax*, 1966), **Pat07** (Patrick on the urban mesolect),
  **Dur08** (Durrleman-Tame, *The Syntax of Jamaican Creole*, 2008), **Ake81** (Akers 1981): named
  in AP8's description [V that AP8 cites them]; none read here [I].
- **JLU09**: Jamaican Language Unit, *Writing Jamaican the Jamaican Way* (2009) [I].
- **JNT**: *Di Jamiekan Nyuu Testiment*, Bible Society of the West Indies, 2012 [V W, YouVersion
  listing].
- **CEFR**: a communicative target from `can-do.md` §2.

**No CEFR reference description for Patwa exists** that I found, and I know of no levelled
syllabus. Placement rests on the can-do scales, on the order of the APiCS features (what a
learner needs first to say anything), and on judgement.

**Evidence tags.** [V] checked today (source named; "secondary" means a secondary summary;
every [V] that rests on W or WO, including the "[V W …]" and "[V WO …]" forms in the Forms
column, means read on 8 December 2026, since the 9 December re-read was refused);
[M] measured today by me; [I] my knowledge, not checked; (verify) a content claim to check
before content is written on it; *(judgement)* a placement or design decision of mine.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets, introduces self, buys at a shop and takes a route taxi with help; reads everyday-spelled captions | Talks about the past, habits and plans with *did*, *don*, *neva* and *a go*; handles routine exchanges | Independent on familiar topics; follows call-ins and comedy at moderate speed; moves along the continuum | Follows fast talk, interviews and most lyrics; argues and focuses with verb doubling | Practical fluency: proverbs, humour, quarrel and gossip genres, sung Patwa | Understands everything, including deep rural speech; mediates between Jamaica, the diaspora and outsiders |
| **Concepts** | 48 | 37 | 38 | 26 | 24 | 16 |
| Grammar | 17 | 19 | 13 | 5 | 2 | 1 |
| Vocabulary | 15 | 8 | 7 | 7 | 4 | 2 |
| Pronunciation | 9 | 2 | 2 | 1 | 2 | 2 |
| Phrasing | 5 | 5 | 12 | 10 | 10 | 7 |
| Register | 2 | 3 | 4 | 3 | 6 | 4 |
| **Counted for level-up** (pronunciation excluded, D8) | 39 | 35 | 36 | 25 | 22 | 14 |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~4,500 | ~6,500+ | ~9,000+ |
| **Feed media** | Learner channels, slow vlogs, children's stories, song hooks with captions | Cooking and family vlogs, simple interviews, comedy skits with captions | Talk-radio call-ins, vox pops, comedy, podcasts, reggae lyrics | Interviews, fast comedy, dancehall lyrics, political speech | Deejaying, verbal quarrels on camera, satire, dub poetry | Anything: rural storytelling, dense lyric wordplay, overlapping argument |

**Total:** 189 concepts (182 before the 9 December revision; 188 after it; 189 since the migration to `docs/languages/STANDARD.md` added `adverbs-jam`). Morphology is light, so grammar shrinks fast above B1 and phrasing
and register carry the upper levels, as in the Haitian Creole and Lingala maps *(judgement)*.

**Shared ids.** All of `can-do.md` §2's shared ids are used at their default levels.
`question-intonation` is kept because a final rise with no other change is one of the two
yes/no-question strategies APiCS codes for Jamaican (F103: interrogative intonation only, ex 8-155,
and a sentence-initial particle *a*, ex 8-154, at an equal share) [V]. `alphabet-and-spelling-aloud` is kept for names and
addresses, which are spelled with English letter names.

**Lower upper targets.** The receptive targets above B1 are lower than French's because written
Patwa borrows English vocabulary on demand above everyday topics, and frequency lists thin out
early *(judgement)*. They are planning numbers, to be replaced by rank bands once the spoken
list exists.

---

## Level by level

### A1: Breakthrough

Can-do statements: `can-do.md` §1, A1 (`cando.a1.*`). **Setting adaptation:** a corner shop
or cook shop, a route taxi, the yard, church, a family video call between Jamaica and the
diaspora; prices in Jamaican dollars.

- Grammar (17): `no-inflection-jam`, `pronouns-jam`, `bare-verb-reading-jam`, `possessive-pronoun-before-noun`, `determiners-di-wan`, `plural-dem`, `zero-copula-adjectives`, `copula-a-identity`, `locative-de`, `negation-no`, `progressive-a`, `future-a-go`, `questions-jam`, `have-gat-and-ave`, `modals-waan-kyan`, `imperative-mek-wi`, `prepositions-ina-pan-wid`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `vowel-system-jam`, `th-stopping`, `palatal-ky-gy`, `h-variation`, `final-consonants-jam`, `informal-spelling-conventions`, `jlu-spelling-layer`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (2): `greetings-politeness`, `patwa-and-english`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `no-inflection-jam` | grammar | Verbs take no person or tense endings and nouns no gender; time, aspect, number and definiteness are separate words before the verb or after the noun | — | — | AP8 F40, F54 [V]; W [V 8 Dec] |
| `pronouns-jam` | grammar | The personal pronouns mi, yu, im, shi, i or it ("it"), wi, unu and dem, mostly one form for subject, object and possessor; unu for plural "you"; im for "he, him" and in deeper speech also "she" and "it"; shi as the everyday feminine in town speech, with object and possessive ar (har) in English-leaning speech; the subject-only forms ihn and dehn come at B1 | *mi, yu, im, shi, i/it, wi, unu, dem* / *mi, yu, im, shi, i, wi, unu, dem* [V W 8 Dec; AP8 ex 8-17 *shi*, ex 8-140 *i*, F86 comment *ar*] | — | W [V 8 Dec]; AP8 F13 (no gender distinctions, 100%), F17 (subject-only *ihn*, *dehn*), ex 8-17, 8-140, F86 comment [V] |
| `bare-verb-reading-jam` | grammar | With no marker a state verb reads as present and an action verb as completed past; time words settle the rest. The key to reading unmarked sentences | — | `no-inflection-jam` | AP8 F51 [V] |
| `possessive-pronoun-before-noun` | grammar | The possessor goes first with no marking: a pronoun or a name directly before the thing possessed; the emphatic fi form comes at A2 | pronoun + noun (AP8 ex 8-65 *im sister*) [V] | `pronouns-jam` | AP8 F37 (preceding word, 90%), F38 (no marking) [V] |
| `determiners-di-wan` | grammar | Definite di and indefinite wahn (everyday wan) before the noun, with the English-leaning indefinite a also accepted; a bare singular noun for things in general; the article wahn (nasal vowel) and the number wan (final n) differ in sound | *di, wan, a* / *di, wahn, a* [V AP8 F29 comment, ex 8-46 *wahn*, ex 8-150 *a* INDF] | `no-inflection-jam` | AP8 F9, F10, F28, F29, F30, ex 8-46, 8-150 [V] |
| `plural-dem` | grammar | Definite plural nouns take dem after the noun, the same word as "they"; the English plural ending also occurs in town speech, sometimes with dem, and is accepted | *di pickney dem* / *di pikni-dem* [V AP8 ex 8-4; informal spelling I] | `determiners-di-wan`, `pronouns-jam` | AP8 F22, F23, F25, ex 8-4, 8-31 [V]; AP8 mesolect note [V] |
| `zero-copula-adjectives` | grammar | Adjectives follow the subject directly and behave like verbs of state, taking the same markers; with progressive a an adjective reads as "getting X" or "being X right now" (recognised from A1; nuance at C1) | — | `pronouns-jam` | AP8 F74, F52, ex 8-81 [V]; W [V 8 Dec] |
| `copula-a-identity` | grammar | a links a subject to a noun predicate (a name, a job, what something is); English-leaning speech uses is, which is accepted | *a* / *a* [V AP8 ex 8-111; W] | `zero-copula-adjectives` | AP8 F73 (invariant copula) [V]; W [V 8 Dec] |
| `locative-de` | grammar | de for where someone or something is; place prepositions can also stand alone as the predicate and take markers | *deh* / *de* [V W, AP8 ex 8-59; informal spelling I] | `copula-a-identity` | AP8 F75, F76 [V]; W [V 8 Dec] |
| `negation-no` | grammar | no before the verb or predicate (spelled nuh or no in everyday writing); one negator for statements; nah (no plus progressive a: "isn't doing", "won't") is met here as a recognition chunk and analysed at A2; negative words keep no (A2) | *nuh, no; nah* / *no; naa* [V W 8 Dec, AP8 ex 8-22, ex 8-53 *naa*; nuh spelling I] | `pronouns-jam` | AP8 F100, F101, ex 8-53 [V]; W [V 8 Dec] |
| `progressive-a` | grammar | a (written a or ah) before the verb for an action in progress; the same marker also carries habitual and near-future readings; western de is taught for recognition at B1 | *a, ah* / *a* [V AP8 ex 8-4; W] | `bare-verb-reading-jam` | AP8 F46, F47 [V]; W (Bailey 1966: a, da, de) [V 8 Dec] |
| `future-a-go` | grammar | a go (often run together as ago, guh or a guh) before the verb for what will happen or is planned | *a go, ago, guh* / *a go, ago* [V AP8 ex 8-44; W] | `progressive-a` | AP8 ex 8-44, 8-97 [V]; W [V 8 Dec] |
| `questions-jam` | grammar | Yes/no questions by rising intonation with no inversion and no "do", or with a sentence-initial a (coded as a question particle in APiCS, close to focus a); question words come first: the simple forms (what, where, who, when, how, why) and the frequent compounds which-part (where), what-time (when) and which-way (how); a before a fronted question word is met as a chunk here and analysed at B1 | *wah, weh, who, wen, how, wa mek; wich paat, wa taim, wich wie* / *wa, we, huu, wen, ou, wa mek; wich-paat, wa-taim, wich-wie* [V AP8 ex 8-23, 8-24, 8-25; simple forms I] | `no-inflection-jam` | AP8 F12, F19, F103, ex 8-14, 8-23 to 8-25, 8-154, 8-155 [V]; simple forms [I] |
| `have-gat-and-ave` | grammar | gat or ave for possession; "there is" uses yu or dem (sometimes wi) plus gat or ave, the pronoun showing the speaker's attitude to what exists | *gat, ave* / *gat, av* [V AP8 F64 comment] | `pronouns-jam`, `negation-no` | AP8 F64, F77, F78, ex 8-98 [V] |
| `modals-waan-kyan` | grammar | waan and kyan before the bare verb; kyaan "can't" is told apart from kyan "can" mainly by vowel length and pitch, since nasality can occur in both | *waan, can, cyaan* / *waahn, kyan, kyaahn* [V WO 8 Dec kyaahn; AP8 ex 8-5 waahn, ex 8-119 *kyahn* "can"; others I] | `no-inflection-jam` | W [V 8 Dec]; WO [V 8 Dec]; AP8 F120 comment, ex 8-119 [V] |
| `imperative-mek-wi` | grammar | The bare verb as a command, no plus verb for "don't", mek wi for "let's", softened with please or a name; used to follow and pass on simple instructions | *mek wi* / *mek wi* [I] | `no-inflection-jam`, `negation-no` | AP8 F56 (normal imperative and negator) [V]; mek wi [I] |
| `prepositions-ina-pan-wid` | grammar | ina or inna (in), pan or pon (on), wid (with), fi (for), a (to, at) and fram (from) for places and company | *inna, pon, wid, fi, a* / *ina, pan, wid, fi, a* [M FW2 counts; V AP8 ex 8-4, 8-59] | `no-inflection-jam` | FW2 [M]; AP8 F4, F79, F80 [V] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life; most are English-derived in form, some come from Akan, Kikongo, Gbe and other languages, and some English-looking words have Jamaican meanings | — | — | CEFR; AP8 contributing languages [V]; frequency list (to build) |
| `numbers-time` | vocabulary | Numbers, prices in Jamaican dollars, clock times and dates; ordinals first and second are suppletive | *wan, two, tree* / *wan, tuu, chrii* [V AP8 F35 comment] | — | CEFR; AP8 F35 [V] |
| `family-vocab` | vocabulary | Family and extended kin, including words for children, grandparents and siblings used as warm address | *pickney, granny, bredda* / *pikni, grani, breda* [V AP8 F109 pikni; others I] | — | CEFR; AP8 F109 [V] |
| `food-drink-vocab` | vocabulary | Everyday Jamaican food and drink, the cook shop and the market; food also meaning starchy staples, tea meaning any hot drink (verify) | *nyam* / *nyam* [V AP8 F128] | — | CEFR; senses [I] (verify) |
| `home-vocab` | vocabulary | The house, the yard and everyday objects; yaad for home and for Jamaica itself | *yaad* / *yaad* [I] | — | CEFR; [I] |
| `colors-vocab` | vocabulary | The basic colour terms, invariable like all adjectives; green and blue are distinct | — | — | CEFR; AP8 F116 [V] |
| `body-vocab` | vocabulary | Body parts and saying where it hurts; han covers hand and arm, and foot covers foot and leg (verify foot) | *han* / *han* [V AP8 F112] | — | CEFR; AP8 F112, F113 [V]; foot sense [I] |
| `clothing-vocab` | vocabulary | Clothes, shoes and school uniform | — | — | CEFR |
| `weather-vocab` | vocabulary | Sun, heat, breeze, rain and hurricane season; rain is said to fall rather than "it rains" | — | `days-months-seasons` | CEFR; AP8 F65 (rain falls) [V] |
| `places-town-vocab` | vocabulary | Shop, market, square, taxi and bus stop, church, school, clinic; town for downtown and for Kingston (verify) | — | — | CEFR; [I] |
| `directions-vocab` | vocabulary | Asking and giving simple directions with go and come, up and down, near and far | — | `prepositions-ina-pan-wid` | CEFR; AP8 F79, F84 [V] |
| `jobs-vocab` | vocabulary | Naming common jobs with the copula a | — | `copula-a-identity` | CEFR |
| `days-months-seasons` | vocabulary | Days, months, dates, and the rainy and hurricane seasons in place of four seasons | — | `numbers-time` | CEFR; [I] |
| `common-adjectives` | vocabulary | The most frequent describing words, used as predicates with no linking verb, with degree words before or after them | *likkle* / *likl, lili* [V AP8 ex 8-9 lili; likkle I] | `zero-copula-adjectives` | CEFR; AP8 F8 [V] |
| `common-verbs` | vocabulary | The most frequent verbs, each with one invariable form (eat, take, give, know, make, come, go, say, tell) | *nyam, tek, gi, know, mek, come* / *nyam, tek, gi, nuo, mek, kom* [M FW2 counts] | `no-inflection-jam` | CEFR; FW2 [M] |
| `vowel-system-jam` | pronunciation | Five short vowels, three long vowels and the gliding vowels heard in words like cake and boat; vowel length changes meaning, and there is no English schwa | JLU *i e a o u, ii aa uu, ie uo ai ou* [V WO] | — | WO [V 8 Dec]; AP8 F121, F123 [V] |
| `th-stopping` | pronunciation | No th sounds: English th corresponds to t and d (thing, that, the); the English th is a marker of English, not of Patwa | *ting, dat, di* [I] | `vowel-system-jam` | AP8 F127 [V] |
| `palatal-ky-gy` | pronunciation | k and g followed by a y-glide before some a vowels (can't, girl, cart), the matching w-glide after b in words like boy, and tr and dr said as chr and jr (tree, three, dry); defining sounds of the language | *cyaan, gyal, bwoy, chree* / *kyaahn, gyal, bwai, chrii* [V W 8 Dec palatalisation, WO kyaahn; AP8 ex 8-140 *chrii* "tree"; bwoy 95×, bwai 37× in FW2 [V computed]; *jr* I] | `vowel-system-jam` | W [V 8 Dec]; AP8 ex 8-140, F35 comment [V]; w-glide and *dr* [I] |
| `h-variation` | pronunciation | h is unstable: absent in central speech and kept in the west, and sometimes added; a missing or extra h is never marked as an error. Recognition only. | — | `vowel-system-jam` | WO [V 8 Dec]; AP8 F130 [V] |
| `final-consonants-jam` | pronunciation | Final consonant clusters are often simplified in everyday speech (just, hand, best) though complex codas exist; the grader accepts both | *jus, han* [I] | `vowel-system-jam` | AP8 F118, F119 [V]; simplification [I] (verify) |
| `informal-spelling-conventions` | pronunciation | The English-based spelling most Jamaicans write in lyrics, captions and chat (the Miss Lou tradition): Okiri's display default; spellings vary and every common variant is accepted | *wah gwaan, nuh, cyaan, deh, pickney* [I] | `vowel-system-jam` | AP8 language description [V]; W [V 8 Dec] |
| `jlu-spelling-layer` | pronunciation | The Cassidy/JLU phonemic spelling (one letter or digraph per sound, long vowels doubled, nasal vowels written -hn) shown as a pronunciation layer; accepted by the grader, never required | *wa gwaan, no, kyaahn, de, pikni* [V WO for system; forms I] | `informal-spelling-conventions` | WO [V 8 Dec]; W [V 8 Dec]; JLU09 [I] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names (English letter names in a Jamaican accent) to spell a name, a street or a number plate aloud | — | `informal-spelling-conventions` | CEFR; [I] |
| `question-intonation` | pronunciation | The final rise that turns a statement into a yes/no question with no other change; the other strategy, a sentence-initial a, is in questions-jam | — | `questions-jam` | AP8 F103, ex 8-154, 8-155 [V] |
| `introducing-yourself` | phrasing | Name, age, where you are from, where you live, what you do, and whether you have family in Jamaica | — | `copula-a-identity`, `pronouns-jam`, `greetings-politeness`, `have-gat-and-ave` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like, love or cannot stand, including the "sweet" construction for what pleases you | — | `negation-no`, `pronouns-jam` | CEFR; AP8 F67 comment (swiit) [V] |
| `everyday-transactions` | phrasing | Buying at a shop, cook shop or market stall, asking a price, and taking a route taxi or bus | — | `numbers-time`, `questions-jam`, `modals-waan-kyan`, `greetings-politeness` | CEFR; [I] |
| `simple-online-posts` | phrasing | A short post, greeting or reaction in a comment thread or group chat in everyday spelling, and a simple form (forms are in English) | — | `introducing-yourself`, `likes-and-dislikes` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place from a sign (in English) or another person, in Patwa | — | `numbers-time`, `imperative-mek-wi` | CEFR (as French D9) |
| `greetings-politeness` | register | Greeting by time of day and greeting elders properly, the casual "what's going on" greeting among peers, thanks and leave-taking, and greeting everyone on arrival | *wah gwaan, mawnin* / *wa gwaan, maanin* [I] | — | [I] (verify norms against published descriptions and attested clips; AI-only review, open item) |
| `patwa-and-english` | register | Patwa is a full language and the everyday language of most Jamaicans; English is the official language of writing, school and the state; speakers move along a continuum between them | — | — | AP8 language description [V]; W [V 8 Dec] |

**Placement.** *(judgement)* Patwa's core grammar is front-loaded because every first exchange
needs it: the bare-verb reading, *a* before nouns against nothing before adjectives against
*de* for places, the pronouns (with *unu*), *di*/*wan* and plural *dem*, *no*, progressive *a*
and future *a go*. All of these are described for the language in APiCS (AP8) [V]. English
natives can read much of the vocabulary on sight, so A1 spends its room on grammar and sound,
not on words. Two spelling concepts sit here because the learner meets everyday spelling in
the very first clip; JLU is offered as the sound guide from day one but never required.
`palatal-ky-gy`, `th-stopping` and `h-variation` are the sounds a learner hears at once in any
clip. Pronunciation is 9 of 48 and stays outside level-up (D8). Two forms are met at A1 as
unanalysed recognition chunks so that first clips are readable: *nah* (`negation-no`, analysed in
`negation-with-markers`) and *a* before a fronted question word (`questions-jam`, analysed in
`focus-a-cleft`) *(judgement, resolver pass)*.

### A2: Waystage

Can-do statements: `can-do.md` §1, A2 (`cando.a2.*`).

- Grammar (19): `anterior-did`, `marker-combinations`, `completive-don`, `habitual-yuusta`, `negation-with-markers`, `negative-concord-jam`, `fi-possessive`, `demonstratives-dis-dat`, `reflexive-self`, `comparatives-dan`, `serial-verbs-jam`, `haffi-obligation`, `fi-purpose`, `time-clauses-wen`, `quantifiers-nuff`, `associative-plural-dem`, `indefinite-pronouns-jam`, `tag-questions-jam`, `adverbs-jam`.
- Vocabulary (8): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`.
- Pronunciation (2): `nasal-vowels-jam`, `stress-and-rhythm-jam`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (3): `polite-requests`, `informal-messages`, `respect-and-address-terms`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `anterior-did` | grammar | did before a state verb or adjective for the past, and before an action verb for a past before the past or a completed past; the everyday town form | *did* / *did* [V W; AP8 mesolect note] | `bare-verb-reading-jam` | W [V 8 Dec]; AP8 mesolect note [V] |
| `marker-combinations` | grammar | did a for "was doing" and did a go for "was going to"; markers keep a fixed order before the verb | *did a* [I]; AP8 ex 8-66 (western equivalent) [V] | `anterior-did`, `progressive-a`, `future-a-go` | AP8 ex 8-66 [V]; mesolect forms [I] |
| `completive-don` | grammar | don before the verb (or after it) for something finished or already done | *done, don* / *don* [V AP8 F43 comment] | `anterior-did` | AP8 F43 [V] |
| `habitual-yuusta` | grammar | The bare verb or a for habits now; useta for habits in the past | *useta* / *yuusta* [V W juusta] | `bare-verb-reading-jam`, `progressive-a` | W [V 8 Dec]; AP8 F47, F48 [V] |
| `negation-with-markers` | grammar | neva for "didn't" in any past (not only "never"), nah (no plus a) for "isn't doing" and "won't", and no before did and a go | *neva, nah* / *neva, naa* [V W 8 Dec neva; AP8 ex 8-53 *naa* NEG.PROG] | `negation-no`, `anterior-did`, `progressive-a` | W [V 8 Dec]; AP8 F50, ex 8-53, 8-78 [V] |
| `negative-concord-jam` | grammar | Negative words (nothing, nobody, nowhere) and the negative determiner no before a noun keep no on the verb: double negation is standard grammar, not an error | *notn, nobady, no* + noun / *notn, nobadi, no* + noun [V AP8 ex 8-26, 8-144 determiner *no*; pronoun forms I] | `negation-with-markers` | AP8 F102, ex 8-26, 8-144, 8-153 [V] |
| `fi-possessive` | grammar | fi plus a pronoun before the noun for contrastive possession ("my own, not yours"), and alone for "mine, yours" | *fi mi* / *fi-mi* [V W, AP8 ex 8-59] | `possessive-pronoun-before-noun` | AP8 F37, F39 [V]; W [V 8 Dec] |
| `demonstratives-dis-dat` | grammar | dis and dat before the noun, often with ya (here) or de (there) added; a demonstrative replaces di | *dis ya, dat deh* / *dis-ya, dat-de* [V AP8 F5 comment, ex 8-49] | `determiners-di-wan` | AP8 F5, F31, F32, F33 [V] |
| `reflexive-self` | grammar | Pronoun plus self (miself, imself, unuself), also used for emphasis | *miself, unuself* [V AP8 ex 8-44, 8-136] | `pronouns-jam` | AP8 F87, F88 [V] |
| `comparatives-dan` | grammar | The -a ending on short adjectives with dan (also dahn, "than"), more for longer ones, the superlative, and equality (as, same like) | *bigga dan* / *biga dan, dahn* [V AP8 ex 8-64 *dahn*, 8-65 *dan*] | `common-adjectives` | AP8 F41, F42, ex 8-64, 8-65 [V]; superlative [I]; *same like* attested 16× in FW2 without bible.is [V computed] |
| `serial-verbs-jam` | grammar | Two verbs in a row with one subject: go and come for direction, carry plus come for "bring", and give in second position for the receiver | *carry* + *come* (labels) / *kyar, kyari* + *kom* [V AP8 ex 8-145, 8-154 *kyar*; *kyari* I] | `no-inflection-jam` | AP8 F84, F86, ex 8-133, 8-154 [V] |
| `haffi-obligation` | grammar | haffi (have to) before the bare verb; fi for "should" comes at B1 | *haffi* / *afi* [V W] | `modals-waan-kyan` | W [V 8 Dec] |
| `fi-purpose` | grammar | fi before a verb for "to, in order to", and after want and similar verbs | *fi* / *fi* [V W 8 Dec, AP8 ex 8-5] | `prepositions-ina-pan-wid`, `modals-waan-kyan` | W [V 8 Dec]; AP8 ex 8-5 [V] |
| `time-clauses-wen` | grammar | wen (when), afta, before, till and from (since) to join clauses about time | *wen, afta* [I] | `anterior-did` | [I] |
| `quantifiers-nuff` | grammar | nuff (a lot, many), likkle (a little), some, every, none and any; which go before the noun | *nuff* / *nof* [V AP8 ex 8-35] | `plural-dem` | AP8 ex 8-35 [V]; others [I] |
| `associative-plural-dem` | grammar | dem after a person's name for "that person and the people with them", the same marker as the plural; an dem after a noun or name for "and the rest" | *-dem* / *-dem* [V AP8 ex 8-36]; *an dem* [I] | `plural-dem` | AP8 F24 (associative = additive plural marker), F25 [V] |
| `indefinite-pronouns-jam` | grammar | Somebody, something, everybody and anything as single words (smaddy, sinting); with no they give the negative forms of negative concord | *smaddy, sinting* / *smadi, sinting* [V AP8 ex 8-159 smadi; FW2 smadi 142×, smaddy 85×, sinting 78× [V computed]] | `pronouns-jam`, `negation-no`, `negative-concord-jam` | AP8 ex 8-159 [V]; FW2 [V computed]; others [I] |
| `tag-questions-jam` | grammar | Tags that ask for agreement at the end of a statement (iihn, and a tag built on no plus true), and nuh after a command or request to soften or urge it | *iihn* [V WO 8 Dec; FW2 47× [V computed]]; tag on *no* + *true*, softening *nuh* [I] | `questions-jam`, `negation-no`, `imperative-mek-wi` | WO [V 8 Dec]; FW2 [V computed]; [I] |
| `adverbs-jam` | grammar | Adverbs of frequency and manner come after the verb and its object; degree words sit before a predicate adjective (tuu, "too") or after it (bad, "very"), and only predicative adjectives take them; no adverb-forming ending is needed | *aaftin* "often" after the object [V AP8 ex 8-13]; *tuu* before, *bad* after the adjective [V AP8 F8 comment, ex 8-9, 8-10] | `common-adjectives`, `common-verbs` | AP8 F8 (50/50 before/after), F11 (verb-object-adverb, coded for frequency adverbs), ex 8-9, 8-10, 8-13 [V 9 Dec]; manner adverbs in the same slot and no adverb-forming ending [I] |
| `shopping-money-vocab` | vocabulary | Shops, markets, prices in Jamaican dollars, change, phone credit and bank apps | — | `numbers-time` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Route taxis, buses, roads, parishes and travelling between town and country | — | `directions-vocab` | CEFR; [I] |
| `health-vocab` | vocabulary | Symptoms, the clinic and the pharmacy, and home remedies; the body part as the subject of "hurt" | — | `body-vocab` | CEFR; AP8 F66 [V] |
| `daily-routine-vocab` | vocabulary | Daily activities, chores and the order of the day | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Athletics, cricket, football, dominoes, music and dance, church and community events | — | — | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character, including Jamaican words for attitude and manners | — | `common-adjectives` | CEFR |
| `feelings-vocab` | vocabulary | Emotions and states; vex for angry; fear as subject or the experiencer as subject | *vex* [I] | — | CEFR; AP8 F68 [V] |
| `nature-and-animals-vocab` | vocabulary | Hills, rivers, sea, crops, yard animals; the sex word before the animal for male and female | — | — | CEFR; AP8 F117 [V] |
| `nasal-vowels-jam` | pronunciation | Vowels that turn nasal where a final n is lost (the subject forms of im and dem, the negative of can, the indefinite article wahn); written -hn in JLU, not in everyday spelling | *cyaan* / *kyaahn, ihn, dehn, wahn* [V WO 8 Dec, AP8 F17, F29 comment] | `vowel-system-jam` | AP8 F17, F29 comment, F122 [V]; WO [V 8 Dec] |
| `stress-and-rhythm-jam` | pronunciation | Full vowels in unstressed syllables, with no English-style reduction; pitch and length, not lexical tone, separate the one well-known pair can and can't (published pitch-accent analyses exist and are contested) | — | `vowel-system-jam` | AP8 F120 comment ("most works have only one (and the same) example"), F123 [V]; rhythm type and pitch-accent literature [I] |
| `everyday-connectors` | phrasing | And, but, or, because, so, then and also, to join simple sentences | — | — | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining and fixing a time and place | — | `future-a-go`, `modals-waan-kyan` | CEFR |
| `online-transactions` | phrasing | Ordering and paying online and through messaging; forms and receipts are in English | — | `shopping-money-vocab` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice (usually in English), voice note or announcement, in Patwa | — | `everyday-connectors` | CEFR |
| `group-task-language` | phrasing | Asking what others think and making suggestions in a simple shared task | — | `modals-waan-kyan` | CEFR |
| `polite-requests` | register | Asking politely with please, can and beg (as in "beg you a favour"); asking permission | — | `modals-waan-kyan`, `greetings-politeness` | [I] (verify) |
| `informal-messages` | register | Text and social-media Patwa: free spelling, abbreviations and mixing with English; JLU spelling almost never appears there | — | `everyday-connectors`, `informal-spelling-conventions` | AP8 language description [V]; [I] |
| `respect-and-address-terms` | register | Titles and kin words for adults and elders (Miss plus first name, Mister, aunty, uncle), and friendly address among peers, since pronouns carry no politeness distinction | — | `greetings-politeness`, `family-vocab` | AP8 F18 [V]; titles [I] |

**Placement.** *(judgement)* The past and the marker system are A2's spine: *did*, its
combinations, completive *don*, *useta*, and negation with the markers (*neva* for "didn't" is
a classic misreading for English speakers, so it is taught explicitly). `negative-concord-jam`
is placed here and framed as grammar, because English-speaking learners have been taught to
see double negatives as errors. `fi-possessive`, `fi-purpose` and `haffi-obligation` start the
many uses of *fi* (W lists four) [V]; *fi* for "should" waits for B1. `respect-and-address-terms`
is a register concept because Patwa pronouns carry no politeness distinction (AP8 F18) [V].
The 9 December additions fill checklist gaps found in the completeness pass: the associative
plural (AP8 F24) [V], indefinite pronouns, and tags with the softening *nuh* (G10 tags, G27 at
A2) *(judgement)*. `adverbs-jam` (added in the STANDARD migration, 9 December) answers the
checklist domain `g-adverbs`, which no concept covered: adverb and degree-word placement
(AP8 F8, F11) [V].

### B1: Threshold

Can-do statements: `can-do.md` §1, B1 (`cando.b1.*`). **Setting adaptation:** a talk-radio
call-in, a comment thread under a dancehall video, a family gathering with relatives from the
country and from abroad.

- Grammar (13): `anterior-en-wehn`, `progressive-de`, `conditional-wuda`, `if-clauses`, `relative-clauses-weh`, `focus-a-cleft`, `causative-mek`, `complement-se`, `reported-speech-jam`, `passive-and-impersonal`, `reduplication-jam`, `fi-should-and-modal-nuance`, `reciprocals-jam`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `word-origins-jam`, `faith-and-folk-belief-vocab`.
- Pronunciation (2): `connected-speech-jam`, `continuum-pronunciation`.
- Phrasing (12): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `kiss-teeth-and-interjections`.
- Register (4): `formal-register`, `continuum-shifting`, `regional-variety-recognition`, `diaspora-patwa-recognition`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `anterior-en-wehn` | grammar | The anterior markers of rural and deeper speech (en and ben, wehn in the west, and the fused negative anterior nehn) heard in songs, stories and rural talk. Recognition only. | *en, ben, nehn* / *en, wehn, nehn, ehn* [V W 8 Dec, AP8 ex 8-11, 8-67 *ehn*, 8-69, 8-78 *nehn*] | `anterior-did` | AP8 language description, ex 8-11, 8-66, 8-67, 8-69, 8-78, 8-144 [V]; W [V 8 Dec] |
| `progressive-de` | grammar | The progressive de of western and deeper speech in place of a, and its combination with the anterior. Recognition only. | *deh* / *de* [V AP8 ex 8-18, 8-66] | `progressive-a` | AP8 language description, ex 8-18 [V] |
| `conditional-wuda` | grammar | wuda (reduced uda), kuda and shuda for would, could and should, including "would have" readings and with place predicates | *woulda, coulda, shoulda* / *wuda, uda, kuda, shuda* [V AP8 F75 comment shuda, ex 8-67 *uda*; others I] | `marker-combinations` | AP8 F75 comment, ex 8-67 [V]; [I] |
| `if-clauses` | grammar | Real and unreal conditions with if (also ef); an unreal or past-counterfactual condition takes the anterior in the if-clause (did or en, neva in the negative) and wuda or uda plus the anterior in the main clause | *if, ef* [M FW2 ef 1,181; V AP8 ex 8-67 *ef*] | `conditional-wuda` | AP8 ex 8-67 [V]; FW2 [M]; mesolect *did* in the if-clause [I] (verify) |
| `relative-clauses-weh` | grammar | weh (and who for people) introduces subject and object relatives, with a preposition left at the end | *weh* / *we, huu* [V AP8 ex 8-98, 8-141] | `determiners-di-wan` | AP8 F92, F93, F94 [V] |
| `focus-a-cleft` | grammar | Fronting a noun phrase or question word after a to focus it ("it's X who"), very common in questions | *a* / *a* [V AP8 ex 8-14, 8-156] | `copula-a-identity`, `relative-clauses-weh` | AP8 F104 [V] |
| `causative-mek` | grammar | mek plus a bare verb for causing or letting, and wa mek for "why" | *mek* / *mek* [V AP8 ex 8-44] | `serial-verbs-jam` | AP8 ex 8-44 [V] |
| `complement-se` | grammar | se (seh) introduces what was said after verbs of telling, asking and other speech verbs, where it is required except after se "say" and piik "speak"; after know and think it is optional, and zero is the usual mesolect choice | *seh* / *se* [V AP8 ex 8-144, 8-145] | `anterior-did` | AP8 F95 and F96 comments, F98, ex 8-145, 8-197 [V] |
| `reported-speech-jam` | grammar | Reporting statements and questions with se and if, markers chosen from the speaker's viewpoint with no forced backshift (verify) | — | `complement-se` | [I] (verify) |
| `passive-and-impersonal` | grammar | The patient as subject with a plain verb, get-passives, and impersonal dem for "people, they" | — | `pronouns-jam` | AP8 F90, ex 8-140 [V]; get-passive [I] |
| `reduplication-jam` | grammar | Repeating a word to soften it or change its word class, and repeating short numerals for "one by one" | *wan-wan* [V AP8 F34 comment] | `common-adjectives` | AP8 F26, F34 [V] |
| `fi-should-and-modal-nuance` | grammar | fi after the subject for obligation or expectation, must for likelihood, and kuda for possibility | *fi* / *fi* [V W] | `haffi-obligation`, `conditional-wuda` | W [V 8 Dec]; others [I] |
| `reciprocals-jam` | grammar | wan aneda (one another) after the verb for "each other", optionally with dem before it; the self forms are reflexive, not reciprocal | *wan anedda* / *wan aneda* [V AP8 ex 8-138; FW2 23× [V computed]] | `reflexive-self` | AP8 F89 (special reciprocal based on "other") [V] |
| `work-and-study-vocab` | vocabulary | Work, school, exams (CSEC), hustling and the vocabulary of a job search | — | `jobs-vocab` | CEFR; [I] |
| `technology-internet-vocab` | vocabulary | Phones, data, apps, posting and going viral | — | — | CEFR |
| `housing-vocab` | vocabulary | Renting, the yard, family land and building a house | — | `home-vocab` | CEFR; [I] |
| `everyday-admin-vocab` | vocabulary | Offices, IDs and forms, all in English; talking about them in Patwa | — | — | CEFR |
| `false-friends` | vocabulary | English-looking words with Jamaican meanings or ranges (hand and foot, vex, tea, bad as praise in slang) | — | `everyday-vocab` | CEFR; AP8 F112 [V]; others [I] (verify) |
| `word-origins-jam` | vocabulary | Words from African languages (Akan, Kikongo, Gbe, a Senegambian source for eat), from Spanish and from older English, and what they say about history. Recognition only. | *nyam* [V AP8 F128] | `everyday-vocab` | AP8 contributing languages, F109, F110, F128 [V] |
| `faith-and-folk-belief-vocab` | vocabulary | Church life and denominations, Revival and Kumina as Afro-Jamaican religions, customs around death, and folk-belief words such as duppy; obeah explained as legally and socially sensitive, never played for laughs | *duppy* / *dopi* [FW2 duppy 40×, dopi 14×, kumina 9× [V computed]] | `everyday-vocab` | FW2 [V computed]; senses and customs [I] (verify) |
| `connected-speech-jam` | pronunciation | How pronouns, markers and negators shorten and fuse at normal speed (the subject forms ihn and dehn, ago, nah), and how everyday spelling writes them | — | `stress-and-rhythm-jam`, `nasal-vowels-jam` | AP8 F17 [V]; [I] |
| `continuum-pronunciation` | pronunciation | The same word said in a deep, a middle and an English-like way (vowels, th, h, v against b, and s-clusters with the sonorant dropped); hearing all three and choosing the middle one | — | `vowel-system-jam`, `h-variation` | W continuum [V 8 Dec]; AP8 F118 comment (*s*-clusters) [V]; *v*~*b* [I] |
| `spoken-fillers` | phrasing | Fillers and tags of everyday talk (you know, so, then, isn't it) | — | — | CEFR; WO iihn [V] |
| `idioms` | phrasing | Frequent everyday idioms and set phrases, taught from real clips, not invented | — | — | CEFR; [I] |
| `sequencing-a-story` | phrasing | Telling events in order with then, after and when | — | `anterior-did`, `time-clauses-wen` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with think and say | — | `complement-se` | CEFR |
| `cause-and-consequence` | phrasing | Because, so, that is why | — | `everyday-connectors`, `causative-mek` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining firmly but politely | — | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Plans, wishes and ambitions | — | `future-a-go`, `conditional-wuda` | CEFR |
| `online-comments-and-replies` | phrasing | Comment-thread Patwa: reacting, agreeing, disagreeing and joking | — | `informal-messages` | CEFR; [I] |
| `summarising-a-short-text` | phrasing | Retelling a short English news item or post in Patwa | — | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Checking and confirming what was said, and asking someone to repeat | — | `questions-jam`, `tag-questions-jam` | CEFR |
| `informal-go-between` | phrasing | Relaying between a Patwa speaker and someone who speaks only English or another language | — | `relaying-the-main-point` | CEFR |
| `kiss-teeth-and-interjections` | phrasing | The kiss-teeth click for annoyance or scorn and the common interjections; when they are rude | — | — | AP8 F108 [V]; interjections [I] |
| `formal-register` | register | Formal situations mostly switch to Jamaican English; formal Patwa exists on radio, in the Bible translation and in JLU texts | — | `patwa-and-english` | AP8 language description [V]; JNT [V] |
| `continuum-shifting` | register | Natural switching between Patwa and Jamaican English within a conversation, and what each switch signals; English is never a mistake | — | `patwa-and-english` | W continuum [V 8 Dec]; [I] |
| `regional-variety-recognition` | register | Western against central and eastern speech (de against a, wehn against en, h); western forms are accepted in production. Recognition only. | — | `continuum-pronunciation` | AP8 language description [V]; WO h [V] |
| `diaspora-patwa-recognition` | register | Patwa in London, Toronto and New York, and Patwa-derived words in Multicultural London English and Toronto slang. Recognition only. | — | `patwa-and-english` | W diaspora influence [V 8 Dec]; [I] |

**Placement.** *(judgement)* B1 adds clause-building (conditionals, *weh* relatives, focus
with *a*, *se* complements, causative *mek*) and the continuum itself: `continuum-shifting`,
`continuum-pronunciation` and `regional-variety-recognition` teach that moving towards English
is normal and that western forms (*de*, *wehn*) are correct Patwa. The deeper past markers and
western *de* are **recognition only**: learners hear them in songs and rural speech but are not
asked to produce them; the grader accepts them if produced. `diaspora-patwa-recognition` is
recognition only. `kiss-teeth-and-interjections` is here because it is everywhere in clips and
carries strong meaning (AP8 F108) [V]. `reciprocals-jam` (added 9 December; AP8 F89) [V] completes
G22 next to the passive and causative, and `faith-and-folk-belief-vocab` (added the same day) is
the V4 culture-bound concept for religion and folk belief *(judgement)*.

### B2: Vantage

Can-do statements: `can-do.md` §1, B2 (`cando.b2.*`). **Setting adaptation:** "news" in
Patwa is call-ins, vox pops, interviews and Okiri's own retellings of Jamaican English news
(`docs/languages/jam.md`), not bulletins, which are in English.

- Grammar (5): `predicate-cleft-jam`, `full-marker-system`, `topic-and-dislocation`, `take-and-give-chains`, `deep-patwa-recognition`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `dancehall-and-music-lexicon`.
- Pronunciation (1): `fast-speech-reductions`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `patwa-in-media-and-politics`, `code-switching-for-effect`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `predicate-cleft-jam` | grammar | A verb fronted after a with a copy left in the clause, for emphasis on the action or its degree | — | `focus-a-cleft` | AP8 F105 [V]; F99 [V] |
| `full-marker-system` | grammar | All marker combinations, including past future, past conditional and completive with past, and their readings | — | `marker-combinations`, `conditional-wuda`, `completive-don` | AP8 F43 to F49 [V]; combinations [I] (verify) |
| `topic-and-dislocation` | grammar | Putting a topic first and picking it up with a pronoun, in speech and argument | — | `focus-a-cleft` | [I] |
| `take-and-give-chains` | grammar | Take plus a second verb for the instrument, give in second position for the receiver, and the double-object order | — | `serial-verbs-jam` | AP8 F60, F61, F69, F85, F86 [V] |
| `deep-patwa-recognition` | grammar | Basilect features: im for all third persons, a as preposition and copula, deeper vocabulary and vowels, in rural speech, folk song and oral storytelling. Recognition only. | — | `anterior-en-wehn`, `progressive-de` | AP8 language description, F13 [V]; W [V 8 Dec] |
| `news-and-media-vocab` | vocabulary | News words as heard in Patwa call-ins, vox pops and retellings of English news | — | — | CEFR; [I] |
| `society-politics-vocab` | vocabulary | Elections, parishes, parties, crime and community, and the language debate | — | — | CEFR; W [V 8 Dec] |
| `business-and-economy-vocab` | vocabulary | Prices, wages, remittances, tourism, the informal economy | — | — | CEFR; [I] |
| `science-environment-vocab` | vocabulary | Hurricanes, drought, the sea and farming | — | — | CEFR; [I] |
| `arts-culture-vocab` | vocabulary | Reggae, dancehall, mento, ska, dub poetry, theatre and festivals | — | — | CEFR; [I] |
| `word-building` | vocabulary | Compounds, reduplication and the main English-derived suffixes | — | `everyday-vocab` | CEFR; AP8 F26 [V] |
| `dancehall-and-music-lexicon` | vocabulary | Words and phrases of reggae and dancehall lyrics, through the content filter. Recognition only. | — | `idioms` | [I] |
| `fast-speech-reductions` | pronunciation | Fast, overlapping talk in comedy, call-ins and vox pops; what drops out and what never does. Recognition only. | — | `connected-speech-jam` | [I] |
| `argument-connectors` | phrasing | Linking points in an argument | — | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Even so, still, all the same | — | `argument-connectors` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting others in and building on their ideas | — | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with seem, maybe, kind of | — | `fi-should-and-modal-nuance` | CEFR; AP8 F63 [V] |
| `online-collaboration` | phrasing | Working with several people online and handling disagreement | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without giving offence | — | `expressing-opinion`, `respect-and-address-terms` | CEFR |
| `reformulating` | phrasing | Saying it another way when not understood | — | — | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on a detailed argument from an English source in Patwa | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Opening, developing and closing an argument | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Frequent verb and noun pairings (take, make, give, carry) | — | `common-verbs` | CEFR |
| `professional-writing-register` | register | Where professional writing is in English, and where Patwa now appears (advertising, signage, public campaigns) | — | `formal-register` | AP8 language description [V]; [I] |
| `patwa-in-media-and-politics` | register | Talk-radio call-ins, ads, campaign speech and the 2025 manifesto audio in Patwa | — | `continuum-shifting` | W (2025 manifesto) [V 8 Dec]; AP8 (radio, TV, ads) [V] |
| `code-switching-for-effect` | register | Switching to Patwa or to English for emphasis, humour, authority or closeness | — | `continuum-shifting` | [I] |

**Placement.** *(judgement)* Grammar is nearly complete by B2: verb-doubling focus (AP8
F105) [V], the full marker system and take/give chains. `deep-patwa-recognition` and
`dancehall-and-music-lexicon` are recognition only. Media register (`patwa-in-media-and-politics`)
is here because Patwa news content is talk, not bulletins.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-do statements: `can-do.md` §1, C1 (`cando.c1.*`).

- Grammar (2): `aspect-nuance-jam`, `discourse-particles-jam`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `rastafari-iyaric`.
- Pronunciation (2): `expressive-intonation`, `sung-and-chanted-patwa`.
- Phrasing (10): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`, `labrish-and-tracing`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `youth-and-street-slang`, `historical-dialect-texts-recognition`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `aspect-nuance-jam` | grammar | Inchoative readings of the progressive, habitual and future uses of a, and completive nuance | — | `full-marker-system` | AP8 F47, F52 [V] |
| `discourse-particles-jam` | grammar | Tags and particles that carry stance (isn't it, you know, man, so, then); the vocative after a name | — | `spoken-fillers` | WO iihn [V]; AP8 F107 [V]; [I] |
| `academic-lexicon` | vocabulary | Academic and technical Patwa as written by the JLU and in education debates. Recognition only. | — | — | CEFR; JLU [I] |
| `proverbs-and-references` | vocabulary | Jamaican proverbs and cultural references, attested only | — | `idioms` | CEFR; DJE [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms | — | — | CEFR |
| `rastafari-iyaric` | vocabulary | Rastafari vocabulary and word-making (I-words), its meaning to the community, and why outsiders should not play-act it. Recognition only. | — | `word-origins-jam` | [I]; attested forms from cited published sources only (AI-only review; open item) |
| `expressive-intonation` | pronunciation | Pitch and stress for emphasis, irony and emotion | — | `stress-and-rhythm-jam` | CEFR |
| `sung-and-chanted-patwa` | pronunciation | Following deejaying, toasting and sung lyrics, where rhythm reshapes words. Recognition only. | — | `fast-speech-reductions` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Jamaican references to outsiders without caricature | — | — | CEFR |
| `idiomatic-fluency` | phrasing | Idioms used naturally in real time | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony | — | — | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group discussion | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story the Jamaican way, including Anansi-style folktale framing | — | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining several sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Jokes, punning and comedy-sketch humour | — | — | CEFR |
| `written-cohesion` | phrasing | Linking longer written Patwa text | — | — | CEFR |
| `labrish-and-tracing` | phrasing | Gossip and the verbal-quarrel genre: recognising escalation, insult and comic performance. Recognition only. | — | `kiss-teeth-and-interjections`, `strong-language-awareness` | [I] (verify) |
| `register-switching` | register | Moving smoothly up and down the continuum to suit the listener | — | `code-switching-for-effect` | CEFR |
| `online-tone-and-register` | register | Tone in comments and chats, where Patwa signals warmth, humour or anger | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | The strength and social weight of Jamaican swear words and slackness in lyrics; recognised, never taught for use. Recognition only. | — | — | CEFR; [I] |
| `literary-and-journalistic-register` | register | Patwa in poetry, fiction, columns and the Bible translation | — | — | CEFR; JNT [V] |
| `youth-and-street-slang` | register | Fast-changing youth slang from dancehall and social media; attested forms only. Recognition only. | — | `dancehall-and-music-lexicon` | [I] |
| `historical-dialect-texts-recognition` | register | Patwa as printed in older public-domain collections and poems (Jekyll 1907, McKay 1912): English-based spellings with apostrophes, older words and forms, read for Rhymes & tales items. Recognition only. | — | `literary-and-journalistic-register` | [V-doc `content-sources/by-language/african-creole.md` §4]; spellings [I] |

**Placement.** *(judgement)* C1 is carried by phrasing and register: proverbs, humour,
verbal-quarrel and gossip genres, sung Patwa, and switching up and down the continuum.
`rastafari-iyaric` and `youth-and-street-slang` are recognition only and generated items may use
attested forms only (judgement call 8). `strong-language-awareness` is recognition only in
practice: Okiri explains strength and offence but never drills swear words.
`historical-dialect-texts-recognition` (added 9 December) covers G30 for Patwa: the
public-domain sources Okiri's Rhymes & tales items draw on (Jekyll 1907, McKay 1912) are printed
in older English-based spellings that a learner of today's everyday spelling must be taught to
read *(judgement)*. Recognition only. Rhymes & tales items shown below C1 always carry a modern
everyday and JLU line and are never used as proof of this concept (resolver pass).

### C2: Mastery

Can-do statements: `can-do.md` §1, C2 (`cando.c2.*`).

- Grammar (1): `deep-patwa-production`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `language-rights-and-standardisation`.

| Id | Category | What it covers | Forms (everyday / JLU) | Prerequisites | Source |
|---|---|---|---|---|---|
| `deep-patwa-production` | grammar | Using basilect forms deliberately (for storytelling, closeness or effect) with control | — | `deep-patwa-recognition` | AP8 [V]; (judgement) |
| `connotation-and-nuance` | vocabulary | The social and emotional weight of words | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Older and literary words, folk song, Miss Lou and dub poetry. Recognition only. | — | `literary-and-journalistic-register` | CEFR; DJE [I] |
| `prosody-for-precision` | pronunciation | Fine control of pitch and rhythm for meaning | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | All parishes and diaspora accents at full speed. Recognition only. | — | `regional-variety-recognition` | CEFR |
| `allusion-and-wordplay` | phrasing | Lyrics, sayings and political catch-phrases alluded to in passing | — | `wordplay-and-humour` | CEFR |
| `building-consensus` | phrasing | Guiding a group to agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Slant, register and irony in a text or lyric | — | — | CEFR |
| `fine-modification` | phrasing | Precise shades of meaning | — | `hedging-and-nuance` | CEFR |
| `genre-conventions` | phrasing | Conventions of song, poem, speech and column | — | — | CEFR |
| `managing-online-friction` | phrasing | Handling hostility and misunderstanding online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring smoothly around a difficulty | — | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What deep, middle and English-like speech say about the speaker | — | `register-switching` | CEFR; W [V 8 Dec] |
| `institutional-and-diplomatic-register` | register | Institutional language, mostly English, and its Patwa equivalents | — | `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Jamaica, the diaspora and outsiders | — | `explaining-cultural-references` | CEFR |
| `language-rights-and-standardisation` | register | The recognition debate, the JLU spelling and bilingual education, argued from several sides | — | `patwa-in-media-and-politics` | W [V 8 Dec]; AP8 [V] |

**Placement.** *(judgement)* C2 is the only level that asks for deliberate production of deep
forms (`deep-patwa-production`), proved by controlled use of labelled deep markers checked against
attested APiCS forms, never by a "no lect mixing" judgement (resolver pass), and the level that treats the language-rights debate and the
standardisation question as material to argue from several sides.

---

## Vocabulary targets per level

**No measured per-level vocabulary figures for Patwa exist that I found.** The targets above are
planning numbers *(judgement)*.

- **Word forms are almost lemmas.** No inflection; the folds needed are spelling variants
  (everyday ↔ JLU ↔ variant everyday spellings), pronoun subject forms (*ihn*, *dehn*), marker
  fusions (*ago*, *nah*) and the English *-s* and *-in* that mesolect speech adds.
- **The English-cognate effect.** For English natives most receptive vocabulary is recognisable
  once the sound correspondences (`th-stopping`, `palatal-ky-gy`, `vowel-system-jam`) are known.
  Recognition will inflate level estimates, so receptive and productive mastery are tracked
  separately *(judgement)*, and `false-friends` is the counterweight.
- **What Patwa adds that English does not have** is small in count and high in frequency: the
  function words and a few hundred Patwa-only words (*nyam*, *unu*, *pikni*, *duppy*, *yaad*). These
  are front-loaded at A1–A2 even when an English cognate exists, because they carry the identity
  of the language.
- **Corpora** (`docs/languages/jam.md` §2 has URLs and licences): the clip pool's corrected
  captions first (spoken, Okiri's own), then the Okiri-collected spoken corpus (comedy, call-ins,
  vlogs), FineWeb-2 `jam_Latn` (measured above; Bible-heavy), Patwa Wikipedia (1,721 articles
  [V, site statistics today]), with the Bible excluded from ranking as for Lingala.

---

## Pronunciation inventory notes (for the pronunciation card)

- **Vowels** (`vowel-system-jam`): JLU writes five short vowels, three long ones and four
  diphthongs [V WO]; APiCS codes four vowel heights and no schwa [V AP8 F121, F123]. The absence of
  schwa is audible: unstressed syllables keep full vowels (`stress-and-rhythm-jam`).
- **Nasal vowels** (`nasal-vowels-jam`): "present in a prominent way" [V AP8 F122], including the
  subject forms *ihn* and *dehn* [V AP8 F17]; written *-hn* in JLU only.
- **Consonants:** no interdental fricatives [V AP8 F127] (`th-stopping`); *h* a minor allophone
  [V AP8 F130], dropped in central speech and kept in the west [V WO] (`h-variation`); palatal
  glides after *k* and *g* [V W] (`palatal-ky-gy`); [ɲ] only in loanwords such as *nyam* [V AP8 F128];
  [ʃ] and [ʒ] limited [V AP8 F125].
- **No tone** [V AP8 F120, coded "tentatively"]. Pitch and vowel length separate *kyan* "can" and
  *kyaahn* "can't" [V AP8 F120 comment, citing Cassidy 1961]; nasality is not the cue, since AP8
  writes positive "can" as *kyahn* too [V ex 8-119]. It is one well-known pair ("most works have
  only one (and the same) example") [V]. Published pitch-accent analyses of Jamaican word prosody
  exist and are contested [I]. This matters for listening and for the grader.
- **What can be scored.** From a transcript alone: nothing phonetic. With forced alignment
  (Omnilingual or MMS `jam`, `docs/languages/jam.md` §4): vowel length (short against long), the
  *kyan*/*kyaahn* pair, *th* produced where Patwa has *t*/*d* (a marker of English-leaning speech,
  **never scored as an error**, only shown), palatal glides, and gross vowel identity. Stress and
  intonation: only coarse checks (final rise for `question-intonation`). Because speakers move
  along the continuum, the pronunciation card scores against a **set of accepted realisations**
  (deep, middle and English-like) rather than one target, and shows which one the learner
  produced *(judgement)*. Pronunciation concepts stay outside level-up (D8).

---

## Contrast notes per native language

Notes on concepts, not new concepts; keyed to ids.

### en (English), including heritage learners — central

- `bare-verb-reading-jam`: an unmarked action verb is past; English speakers read it as present.
- `negation-with-markers`: *neva* means "didn't" in any past, not only "never"; the most frequent
  misreading for English speakers *(judgement)*.
- `negative-concord-jam`: double negation is the grammar; English schooling has taught learners
  to "correct" it.
- `zero-copula-adjectives`, `copula-a-identity`, `locative-de`: three ways to say "is" against
  English's one.
- `plural-dem`, `pronouns-jam`: *unu* fills the gap of plural "you"; *im* may cover "she" and
  "it" in deeper speech.
- `false-friends`: *han*, foot, *vex*, tea, bad as praise.
- `th-stopping`, `palatal-ky-gy`: these are not "lazy English"; they are Patwa phonology. Content
  must say so.
- **Heritage learners:** strong listening and `greetings-politeness`; gaps in the marker system
  in production, in confident speaking, and often in reading everyday spelling quickly. Many
  carry the stigma they grew up with ("talk properly"). Place by level check; Kiri's tone is
  encouraging, and corrections favour "here is how your grandmother would say it" over "wrong"
  *(judgement)*.
- **UK learners** know Patwa-derived words through MLE; `diaspora-patwa-recognition` explains
  where they come from and how Jamaican use differs.

### es (Spanish)

- `no-inflection-jam`: no conjugation or gender; Spanish natives over-mark.
- `vowel-system-jam`: five short vowels transfer well; long vowels and glides are new.
- `th-stopping`: easier than English *th* for Spanish natives, a positive transfer.
- `everyday-vocab`: the English-cognate route is weaker than for English natives; teach sound
  correspondences early.
- `word-origins-jam`: a few Spanish-origin words are a recognisable bridge (verify which).

### zh-Hans (Mandarin)

- `no-inflection-jam`, `bare-verb-reading-jam`, `completive-don`: separate aspect words and a
  completive marker transfer well.
- `zero-copula-adjectives`: Mandarin also uses no copula with adjectives; positive transfer.
- `determiners-di-wan`, `plural-dem`: articles are new; plural marking with a word is familiar.
- `serial-verbs-jam`, `take-and-give-chains`: Mandarin serial verbs transfer well.
- `stress-and-rhythm-jam`: no lexical tone; learners must not assign tones.

### hi (Hindi)

- `determiners-di-wan`: no articles in Hindi; *di* and *wan* are new.
- `no-inflection-jam`: no gender or agreement, unlike Hindi verbs.
- word order: Patwa is SVO with prepositions [V AP8 F1, F4]; Hindi is SOV with postpositions.
- `respect-and-address-terms`: no pronoun politeness levels; respect comes from titles.
- `palatal-ky-gy`, `th-stopping`: Hindi speakers hear these easily.

### pt-BR (Brazilian Portuguese)

- `nasal-vowels-jam`: positive transfer.
- `no-inflection-jam`: no conjugation; Portuguese natives over-mark.
- `h-variation`: Brazilian learners may hear Patwa *h* and *r* through their own sounds.

### fr (French)

- `no-inflection-jam`: no conjugation, no gender; the same shift as French → Haitian Creole, which
  French natives who know Kreyòl will find familiar.
- `progressive-a`, `future-a-go`, `anterior-did`: preverbal markers in fixed order, as in Kreyòl
  (`ht.md`), with different words.
- `everyday-vocab`, `false-friends`: the English lexicon is the hurdle; English-cognate
  recognition depends on the learner's English.

---

## Judgement calls to verify

1. **Variety choice.** Teaching the urban mesolect (*did*, *a*, *a go*, *dem* with *-s* accepted) is
   *(judgement)*. Whether *did* or *en* is the better everyday default, and whether *-in*
   progressive should be taught or only accepted, is to be checked against Patrick's
   urban-mesolect description (1999) when it can be read; AI review cannot settle it (open).
2. **Everyday spelling variants.** The normalisation table (everyday ↔ JLU) must be built from
   real captions and comments, not from my lists. Every everyday form in this map is [I].
3. **Recognition-only set.** Whether `anterior-en-wehn` and `progressive-de` should become
   productive for learners who want western Patwa (a "western mode" setting).
4. **`negation-with-markers`:** the exact uses of *nah* (progressive negative and future
   negative) and of *neva* (verify against AP8 F50 examples and DJE).
5. **`have-gat-and-ave`:** the pronoun choice in existentials (*yu*, *dem*, *wi*) as AP8 F64
   describes; check how far learners should produce it.
6. **`food-drink-vocab`, `places-town-vocab`, `false-friends`:** the senses of food, tea, town,
   foot and bad (verify against DJE and attested clips).
7. **Grader leniency on English.** Where an English word inside a Patwa answer is natural and
   where it signals avoidance (decision 3 above) needs a test set of attested native switches
   from the clip pool, labelled by two AI reviewers; open (no native rating is assumed).
8. **Slang and Rastafari speech** (`youth-and-street-slang`, `rastafari-iyaric`): attested forms
   only: Rastafari items use forms attested in cited published sources, are checked by two AI
   reviewers, and stay logged as an open item (no community review is assumed).
9. **Strong language and slackness** (`strong-language-awareness`): which words are shown, with
   what warning, and at what age rating.
10. **Heritage path.** Whether heritage learners need a separate entry path (level check,
    speaking-confidence track, everyday spelling reading drills) rather than the A1 sequence.
11. **Upper-level targets** (about 6,500 and 9,000 lemmas at C1 and C2): revisit once the spoken
    frequency list exists.
12. **Greeting norms** (`greetings-politeness`): which greeting is respectful to an elder and
    which is peer-only (verify against published descriptions and attested clips; open).
13. **Pronunciation scoring against a set of realisations** (pronunciation notes above): confirm
    that scoring the middle realisation as target, while accepting deep and English-like
    realisations, is consistent with published descriptions of the continuum; open, since AI
    review cannot confirm how Jamaican teachers would judge.

Owner rows of the review's disagreement log (`docs/curriculum/reviews/jam.md`), added in the
migration to the standard:

14. **The can/can't pitch shape** (log row 3): pitch and length are stated; the shape stays [I]
    until Cassidy (1961: 29–32) or Devonish is read.
15. **Sentence-initial *a*** (AP8 ex 8-154; log row 4): question particle or focus *a*? Taught as a
    recognition chunk either way.
16. **Recognition-only flags** (log row 5): whether `kiss-teeth-and-interjections` and
    `patwa-and-english` should also be flagged, and confirmation of the 10 flags added on 9 December.
17. **Feed path and per-entry R/C/P** (log row 6): the feed cannot complete mastery today
    (`curriculum-map.md` open problem 3); whether every notes entry should repeat the R/C/P default.
18. **Unverified forms** (log row 8): *wi* "will", the *p*-glide, *dr* → *jr* stay [I]; deep *v* → *b*
    now has AP8 F190 support for older varieties.
19. **Index files** (log row 9): `docs/curriculum/README.md` and `docs/languages/jam.md` still say 182
    concepts; the map has 189.
20. **Single-concept can-dos** (log row 10): `cando.b2.phonology` (only `fast-speech-reductions`,
    recognition only) and `cando.c2.grammar` (only `deep-patwa-production`).
21. **Frequency primary** (log row 11): confirm the Patwa Wikipedia dump (CC BY-SA 4.0) as primary,
    or have `odc-by-1.0` added to the standard's allowed set so that FineWeb-2 can return for the
    A1–A2 head (`docs/curriculum/frequency/jam.md`).
22. **`adverbs-jam`** (log row 12, resolved): added in the migration; checked afterwards by an
    independent AI reviewer C (post-migration check in the review file), who confirmed the A2
    placement, the prerequisites and the AP8 F8, F11 evidence against the CLDF export. Still [I]
    and open to a published source: manner adverbs in the frequency-adverb slot (F11 covers
    frequency adverbs only) and the no-adverb-ending claim.

---

## Sources

- Farquharson, Joseph T. 2013. "Jamaican structure dataset." In Michaelis, Maurer, Haspelmath and
  Huber (eds.), *Atlas of Pidgin and Creole Language Structures Online*, language 8.
  https://apics-online.info/contributions/8 ; CLDF export https://github.com/cldf-datasets/apics
  (CC BY 4.0) [V: language description, feature values 1–130 and examples read today]
- Wikipedia, "Jamaican Patois": https://en.wikipedia.org/wiki/Jamaican_Patois [V, secondary, read
  8 Dec 2026; re-read refused 9 Dec, HTTP 429]
- Wikipedia, "Cassidy/JLU orthography": https://en.wikipedia.org/wiki/Cassidy/JLU_orthography
  [V, secondary, read 8 Dec 2026]
- Cassidy, Frederic G., and R. B. Le Page. *Dictionary of Jamaican English.* Cambridge
  University Press, 1967; 2nd ed. 1980. [I]
- Bailey, Beryl Loftman. *Jamaican Creole Syntax: A Transformational Approach.* Cambridge
  University Press, 1966. [I]
- Patrick, Peter L. *Urban Jamaican Creole: Variation in the Mesolect.* John Benjamins, 1999. [I]
- Durrleman-Tame, Stephanie. *The Syntax of Jamaican Creole: A Cartographic Perspective.* John
  Benjamins, 2008. [I]
- Jamaican Language Unit, UWI Mona. *Writing Jamaican the Jamaican Way* (2009). [I]; the Unit's
  2002 founding [V W].
- Bible Society of the West Indies. *Di Jamiekan Nyuu Testiment* (2012); audio listing on
  YouVersion https://www.bible.com/versions/476 [V, listing]
- FineWeb-2 `jam_Latn`: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (ODC-By 1.0)
  [M: downloaded and counted today]
- MMS-1b-all `jam` adapter vocabulary: https://huggingface.co/facebook/mms-1b-all (CC-BY-NC 4.0)
  [V: file read today]
- Wikipedia in Patwa (jam.wikipedia.org), site statistics: 1,721 articles [V, API read today]
- Patwa Wikipedia articles dump of 1 December 2026,
  https://dumps.wikimedia.org/jamwiki/20261201/ (CC BY-SA 4.0): the frequency primary since the
  migration; 1,791 articles with text, 165,475 tokens [V computed, 9 Dec 2026]
- APiCS segment and phonology features for language 8 (CLDF `values.csv`, `codes.csv`), read in the
  migration for the coverage block and `adverbs-jam` [V, 9 Dec 2026]
- Council of Europe. *Common European Framework of Reference for Languages: Companion Volume.*
  Strasbourg, 2020 (via `can-do.md`).

---

## Completeness checklist

The coverage block below is the checklist of `docs/languages/STANDARD.md` §3: one row per
universal domain of §3.3 (concept ids, or `n/a` with a reason true of Patwa; `late:` where a
domain's first concept is above its latest level), and `specific` rows for the Patwa concepts no
domain or shared id covers. All 103 shared ids of `can-do.md` §2 are in the map, so no `shared:`
row is needed. Written in the migration to the standard (9 December 2026, session 8) from the
interim checklist that follows it, which was moved here from the teaching notes. One domain had no
concept: `g-adverbs`; `adverbs-jam` (A2 grammar) was added for it (see the review file,
"Post-review changes").

```coverage
g-nominal-classification | no-inflection-jam | No grammatical gender, noun class, animacy marking or classifiers (AP8 F13, F36, F40) [V]; taught as an absence in no-inflection-jam
g-determiners-definiteness | determiners-di-wan, demonstratives-dis-dat | Definite di, indefinite wahn/wan, English-leaning a accepted; bare nouns for generic reference (AP8 F28, F29, F30) [V]
g-number | plural-dem, associative-plural-dem, quantifiers-nuff | Plural dem after the noun, the same word as "they" (AP8 F22, F25) [V]; associative plural (F24) [V]
g-personal-reference | pronouns-jam, connected-speech-jam | One pronoun set for subject, object and possessor; subject-only ihn, dehn (AP8 F17) [V]; no pro-drop (F62) [V]
g-present-nonpast | bare-verb-reading-jam, progressive-a, habitual-yuusta | Bare verb: state verbs present, action verbs past (AP8 F51) [V]; progressive a
g-core-irregular-verbs | have-gat-and-ave, copula-a-identity, common-verbs | No inflection and no suppletion by tense or aspect (AP8 F54) [V], so no irregular verbs; the high-frequency be and have verbs are the copulas and gat/ave (AP8 F73 to F78) [V]
g-copula-existential | zero-copula-adjectives, copula-a-identity, locative-de, have-gat-and-ave | Three copula strategies plus the expletive-subject existential (AP8 F64, F73 to F76) [V]
g-possession | possessive-pronoun-before-noun, fi-possessive, have-gat-and-ave | Possessor before the noun, contrastive fi-forms, gat/ave for "have" (AP8 F37 to F39, F77) [V]
g-negation-basic | negation-no | Preverbal no; nah met as an A1 chunk (AP8 F100, F101, ex 8-53) [V]
g-questions-basic | questions-jam, question-intonation | Rising intonation or sentence-initial a; question words first, incl. compounds (AP8 F12, F19, F103) [V]
g-modification-basic | zero-copula-adjectives, common-adjectives | Adjective before the noun, no agreement, predicative with no copula (AP8 F3, F40, F74) [V]
g-space-basic | prepositions-ina-pan-wid, locative-de, directions-vocab | Prepositions (AP8 F4) [V]; locative predicate de
g-modality-basic | modals-waan-kyan | waan and kyan before the bare verb
g-future-near | future-a-go | a go before the verb
g-past-core | bare-verb-reading-jam, anterior-did, negation-with-markers | Bare action verb as completed past; anterior did; neva for "didn't"
g-past-aspect | marker-combinations, habitual-yuusta, anterior-did | did a for past progressive, useta for past habit; aspect by marker, not tense
g-future-simple | future-a-go | No separate future: a go is the everyday future; English-leaning wi "will" is accepted and noted in the notes [I]
g-object-reference | pronouns-jam | Object pronouns have the same forms as subject pronouns, except subject-only ihn and dehn (AP8 F17, F59) [V]
g-reflexive-middle | reflexive-self | Pronoun plus self (AP8 F87, F88) [V]
g-imperative | imperative-mek-wi | Bare verb, no plus verb, mek wi for "let's" (AP8 F56) [V]
g-comparison | comparatives-dan | -a/more plus dan or dahn; superlative; equality (AP8 F41, F42) [V]
g-adverbs | adverbs-jam, common-adjectives | Added in the STANDARD migration: verb-object-adverb order and degree words before or after the predicate adjective (AP8 F8, F11) [V]
g-time-relations | time-clauses-wen, completive-don, progressive-a | wen, afta, till, from (since); don for "already, just"; progressive a for "in progress"
g-deixis | demonstratives-dis-dat | dis and dat with ya and de (AP8 F5, F31 to F33) [V]
g-quantity | quantifiers-nuff, numbers-time | nuff, likkle, some, every, none; numerals before the noun (AP8 F6) [V]
g-relative-basic | relative-clauses-weh | late: weh relatives are placed with the B1 clause-building set (conditionals, focus, se complements); A2 learners meet them only inside chunks *(judgement)*
g-necessity-obligation | haffi-obligation, fi-should-and-modal-nuance | haffi "have to"; fi for "should" at B1
g-word-order-clauses | questions-jam, focus-a-cleft, complement-se, relative-clauses-weh, topic-and-dislocation | SVO with prepositions in main and subordinate clauses (AP8 F1, F4) [V]; no inversion in questions; fronting only by focus a and topicalisation
g-case-system | n/a | No case morphology on nouns or pronouns: neutral alignment (AP8 F58, F59) [V]; the subject-only pronoun forms are in g-personal-reference
g-conditional-hypothesis | conditional-wuda, if-clauses | wuda, kuda, shuda; if/ef with plain markers or the anterior (AP8 ex 8-67) [V]
g-mood-intro | conditional-wuda, causative-mek | No subjunctive or mood morphology [I]; irrealis is carried by the modal markers wuda/uda and jussive mek
g-anteriority-past | anterior-did, anterior-en-wehn | did before an action verb for a past before the past; deeper en, wehn for recognition
g-pronoun-system-extended | fi-possessive, demonstratives-dis-dat, questions-jam, indefinite-pronouns-jam | Independent possessives fi-mi (AP8 F39) [V], pronominal demonstratives (F32) [V], interrogatives (F19) [V]
g-relative-extended | relative-clauses-weh | Stranded prepositions with weh relatives (AP8 F92 to F94) [V]
g-nonfinite-basic | fi-purpose, serial-verbs-jam, modals-waan-kyan | fi plus verb, serial verbs and verb plus bare verb complements (AP8 F84 to F86, F97, F98) [V]
g-reported-speech-basic | complement-se, reported-speech-jam | se after speech verbs except se and piik (AP8 F95) [V]
g-negation-extended | negation-with-markers, negative-concord-jam, indefinite-pronouns-jam | Negation with markers and negative concord (AP8 F50, F102) [V]
g-passive | passive-and-impersonal | Passive without verbal coding and a typical passive construction, coded at an equal share (AP8 F90, ex 8-139, 8-140) [V]
g-counterfactual-past | if-clauses, conditional-wuda, full-marker-system | Anterior or neva in the if-clause, wuda/uda plus anterior in the main clause (AP8 ex 8-67) [V]
g-mood-full | fi-should-and-modal-nuance, full-marker-system | No mood category [I]; the full modal system (would, could, should, likelihood) and its past forms are marker combinations
g-reported-speech-full | reported-speech-jam | Indirect questions with if and question words and shifts of the markers are inside reported-speech-jam
g-future-anteriority | full-marker-system, time-clauses-wen | Anteriority in the future by marker combination, with wen clauses; combinations [I] (verify)
g-causative | causative-mek | mek plus bare verb
g-information-structure | focus-a-cleft, predicate-cleft-jam, topic-and-dislocation | Focus a, verb doubling, topic first (AP8 F104, F105) [V]
g-nonfinite-advanced | take-and-give-chains, fi-purpose | No participles or converbs [I]; non-finite subordination is fi plus verb and serial chains (AP8 F85, F86) [V]
g-indefinites | indefinite-pronouns-jam | smaddy, sinting and their negative forms (AP8 F21, ex 8-159) [V]
g-literary-forms | historical-dialect-texts-recognition, deep-patwa-recognition, literary-and-journalistic-register | No literary tenses; older dialect print and deep forms met in reading, recognition only
g-sequence-of-tenses | full-marker-system, aspect-nuance-jam | No tense agreement across clauses [I]; markers read relative to the clause they are in
g-formal-syntax | formal-register, professional-writing-register, literary-and-journalistic-register | No separate formal syntax [I]; formal registers move along the continuum towards English
g-aspectual-periphrases | completive-don, habitual-yuusta, aspect-nuance-jam | Completive don, useta, inchoative progressive (AP8 F43, F47, F52) [V]
g-nominal-style | word-building, institutional-and-diplomatic-register | Condensed nominal style lives in English-leaning institutional writing; word-building covers noun formation
p-segmental-inventory | vowel-system-jam, th-stopping, palatal-ky-gy, h-variation, final-consonants-jam, nasal-vowels-jam | See phonology/jam.md, Inventory
p-sound-spelling | informal-spelling-conventions, jlu-spelling-layer | Two spellings: everyday English-based display and the JLU sound layer
p-alphabet-script | alphabet-and-spelling-aloud | Latin script, English letter names
p-prosody-word | stress-and-rhythm-jam, vowel-system-jam | No lexical tone (AP8 F120) [V]; vowel length and the can/can't pitch pair
p-intonation | question-intonation, expressive-intonation, prosody-for-precision | Final rise for polar questions (AP8 F103) [V]
p-connected-speech | connected-speech-jam, fast-speech-reductions | Marker and pronoun fusion, cluster simplification, h loss
p-varieties | continuum-pronunciation, regional-variety-recognition, regional-accents | The continuum and western vs central speech
r-address-system | greetings-politeness, respect-and-address-terms | No T/V: no politeness distinction in pronouns (AP8 F18) [V]; respect is greetings, titles and kin terms
r-spoken-vs-written | patwa-and-english, informal-messages, formal-register | Patwa speech vs English writing and the free spelling of online Patwa
r-register-levels | continuum-shifting, register-switching, code-switching-for-effect | The register scale is the creole continuum
r-informal-and-youth | youth-and-street-slang, strong-language-awareness, labrish-and-tracing, kiss-teeth-and-interjections | Slang, strong language, quarrel genres; recognition only where flagged
v-variety-and-borrowing | word-origins-jam, diaspora-patwa-recognition, regional-variety-recognition | African, Spanish and other origins; diaspora and regional vocabulary
v-confusable-verbs | serial-verbs-jam, false-friends | carry plus come/go for bring/take (AP8 F84) [V]; English-looking words with Jamaican senses in false-friends
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, institutional-and-diplomatic-register | Institutions work in English; Patwa admin talk borrows English terms
specific | tag-questions-jam, discourse-particles-jam | Discourse tags and particles: agreement tags, softening nuh, vocative -oi and focus "also" tu (AP8 F106, F107) [V]
specific | progressive-de, deep-patwa-production | Western and deep preverbal markers: recognition at B1, controlled production at C2 (map decision 1)
specific | reduplication-jam | Reduplication with attenuating and word-class-changing functions (AP8 F26, ex 8-40, 8-41) [V]
specific | reciprocals-jam | Reciprocal wan aneda (AP8 F89) [V]
specific | faith-and-folk-belief-vocab, rastafari-iyaric, dancehall-and-music-lexicon | Culture-bound lexicons: church and folk belief, Rastafari speech, the language of songs
specific | sung-and-chanted-patwa | Deejaying and chanted delivery reshaping words; recognition only
specific | patwa-in-media-and-politics, language-rights-and-standardisation | The status of Patwa: in media and politics, and the language-rights and standardisation debate
```

### Interim checklist (record)

The G/P/V/R/S checklist of the interim format (`docs/curriculum/notes/README.md` §5), as the
author and resolver left it on 9 December 2026; "added" there means added in the 9 December
completeness pass. The coverage block above is the one the acceptance suite reads.



#### Interim grammar checklist (G1–G30)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `zero-copula-adjectives`, `copula-a-identity`, `locative-de`, `have-gat-and-ave` | Three "be"s plus the expletive-subject existential (AP8 F64, ex 8-98) [V] |
| G2 | Nominal marking | `determiners-di-wan`, `plural-dem`, **added: `associative-plural-dem`**, `no-inflection-jam` | No gender, case, noun class or classifier: N/A. Associative plural uses the plural marker (AP8 F24) [V] |
| G3 | Pronouns | `pronouns-jam`, `possessive-pronoun-before-noun`, `fi-possessive`, `demonstratives-dis-dat`, `reflexive-self`, **added: `indefinite-pronouns-jam`** | No pro-drop in finite clauses (AP8 F62 "Obligatory pronoun words") [V APiCS Online Jamaican F62, apics-online.info/contributions/8 via github.com/cldf-datasets/apics, read 2026-12-09]; subject forms *ihn*, *dehn* in `connected-speech-jam` |
| G4 | Agreement and person marking | `no-inflection-jam` | No agreement: taught as an absence |
| G5 | Present / non-past | `bare-verb-reading-jam`, `progressive-a`, `habitual-yuusta` | |
| G6 | Past / perfective | `bare-verb-reading-jam`, `anterior-did`, `anterior-en-wehn` (recognition) | |
| G7 | Future / intention | `future-a-go`, `marker-combinations` | |
| G8 | Aspect | `progressive-a`, `habitual-yuusta`, `completive-don`, `marker-combinations`, `full-marker-system`, `aspect-nuance-jam`, `progressive-de` (recognition) | |
| G9 | Negation | `negation-no`, `negation-with-markers`, `negative-concord-jam` | Scope of *no* before markers in `negation-with-markers` |
| G10 | Questions | `questions-jam`, `question-intonation`, `focus-a-cleft`, **added: `tag-questions-jam`** | AP8 F103 codes two polar strategies at an equal share: intonation only (ex 8-155) and a sentence-initial *a* glossed Q (ex 8-154) [V]; compound question words (F19, ex 8-23 to 8-25) [V] |
| G11 | Imperatives, prohibitions, hortatives | `imperative-mek-wi`, `tag-questions-jam` (softening *nuh*) | |
| G12 | Modality | `modals-waan-kyan`, `haffi-obligation`, `fi-should-and-modal-nuance`, `conditional-wuda` | |
| G13 | Comparison | `comparatives-dan` (**re-described** to name equality) | Particle marking of the standard (AP8 F42) [V] |
| G14 | Quantity | `numbers-time`, `quantifiers-nuff`, `reduplication-jam` (distributive numerals) | No measure words: N/A |
| G15 | Space, motion, direction | `prepositions-ina-pan-wid`, `directions-vocab`, `serial-verbs-jam` | |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-wen`, `sequencing-a-story` | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `everyday-connectors` (A2 "because"), `time-clauses-wen`, `fi-purpose`, `if-clauses`, `cause-and-consequence`, `concession-and-opposition`, `argument-connectors` | Cause and concession taught through the phrasing ids; the clause grammar has no special marking beyond the connector [I] |
| G19 | Relative clauses | `relative-clauses-weh` | |
| G20 | Complements, reported speech, indirect questions | `complement-se`, `reported-speech-jam` | Indirect questions with *if* and question words inside `reported-speech-jam` |
| G21 | Conditionals | `if-clauses`, `conditional-wuda`, `full-marker-system` | Counterfactual: anterior (or *neva*) in the if-clause, *wuda/uda* + anterior in the main clause (AP8 ex 8-67) [V]; mesolect *did* there [I] |
| G22 | Voice and valency | `passive-and-impersonal`, `causative-mek`, `reflexive-self`, `take-and-give-chains`, **added: `reciprocals-jam`** | Applicative: none exists (AP8 F91) [V]: N/A |
| G23 | Mood, evidentiality | `conditional-wuda`, `causative-mek` (jussive *mek*) | No subjunctive or evidential morphology [I]: N/A beyond these |
| G24 | Non-finite forms, serial verbs | `fi-purpose`, `serial-verbs-jam`, `take-and-give-chains` | No participles or converbs [I] |
| G25 | Information structure | `focus-a-cleft`, `predicate-cleft-jam`, `topic-and-dislocation` | Verb doubling not possible in temporal clauses (AP8 F99) [V] |
| G26 | Word formation | `reduplication-jam`, `word-building` | Reduplication attenuates and changes word class (AP8 F26, ex 8-40, 8-41) [V]; ideophones: no productive class described [I] |
| G27 | Discourse and final particles | `tag-questions-jam` (A2), `spoken-fillers` (B1), `kiss-teeth-and-interjections` (B1), `discourse-particles-jam` (C1) | Vocative *-oi* (AP8 F107, ex 8-160) and focus "also" *tu* (F106, ex 8-159) go in `discourse-particles-jam` [V] |
| G28 | Ellipsis, cohesion, reference | `topic-and-dislocation` (spoken reference tracking and subject ellipsis, B2), `written-cohesion` (written, C1) | *(judgement)*: no separate grammar id; both blocks carry a concrete reference-tracking item |
| G29 | Honorific morphology | N/A: no pronominal politeness distinction (AP8 F18) [V]; politeness is lexical, in `respect-and-address-terms` | |
| G30 | Literary, archaic, formal-written (recognition) | `deep-patwa-recognition`, `literary-and-journalistic-register`, `rare-and-literary-lexicon`, **added: `historical-dialect-texts-recognition`** | |

#### Interim pronunciation, vocabulary, register and script checklist

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `vowel-system-jam`, `th-stopping`, `palatal-ky-gy` (**re-described**: w-glide after *b*), `h-variation`, `final-consonants-jam`, `nasal-vowels-jam` | |
| P2 | Stress, length, tone, pitch | `vowel-system-jam` (length), `stress-and-rhythm-jam` | No tone, coded "tentatively" (AP8 F120) [V]; pitch and length on the one *kyan*/*kyaahn* pair [V]; pitch-accent analyses exist [I] |
| P3 | Connected speech | `connected-speech-jam`, `fast-speech-reductions`, `sung-and-chanted-patwa` | |
| P4 | Intonation | `question-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | `informal-spelling-conventions`, `jlu-spelling-layer`, `alphabet-and-spelling-aloud` | |
| P6 | Regional accents (recognition) | `regional-variety-recognition`, `continuum-pronunciation`, `regional-accents` | |
| V1 | Shared vocabulary ids | All `can-do.md` §2 shared ids present at default levels [V computed: map against §2 table] | |
| V2 | Cumulative lemma target per level | Map summary table: ~1,000 / 2,000 / 3,000 / 4,500 / 6,500 / 9,000 | Planning numbers; rank bands in §4 |
| V3 | Word formation, collocation | `word-building`, `reduplication-jam`, `verb-noun-collocations` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `respect-and-address-terms`, `word-origins-jam`, `rastafari-iyaric`, **added: `faith-and-folk-belief-vocab`** | Religion and folk belief had no concept before today |
| R1 | Address and politeness | `greetings-politeness`, `polite-requests`, `respect-and-address-terms` | No T/V: respect is titles and kin terms |
| R2 | Spoken vs written, online writing | `informal-messages`, `formal-register`, `professional-writing-register`, `online-comments-and-replies`, `online-tone-and-register` | |
| R3 | Varieties and code-switching | `patwa-and-english`, `continuum-shifting`, `code-switching-for-effect`, `register-switching`, `regional-variety-recognition`, `diaspora-patwa-recognition`, `social-meaning-of-variation` | The continuum is the language's core register fact |
| R4 | Strong language and taboo | `strong-language-awareness`, `kiss-teeth-and-interjections`, `labrish-and-tracing` | Placement of strong-language awareness at C1 is an open question (§5) |
| S1 | Orthography | `informal-spelling-conventions`, `jlu-spelling-layer` | Latin script; JLU uses no diacritics, nasal vowels written *-hn* [V-doc map] |
| S2 | Typing and input | N/A as a concept: plain ASCII keyboard for both spellings. The grader's normalisation table absorbs autocorrect damage (English autocorrect "fixes" everyday spellings) *(judgement)* | |
| S3 | Reading aids and fading | `jlu-spelling-layer` (the JLU line under every taught word) | Fading rule proposed in §3 and §5; no new concept |

#### Language-specific concepts Patwa needs beyond the checklist

- **Preverbal marker system** (the TMA core): `bare-verb-reading-jam`, `progressive-a`,
  `future-a-go`, `anterior-did`, `completive-don`, `marker-combinations`, `full-marker-system`,
  `aspect-nuance-jam`; deeper markers `anterior-en-wehn`, `progressive-de` (recognition).
- **Three copulas and zero copula:** `zero-copula-adjectives`, `copula-a-identity`, `locative-de`.
- **The many uses of *fi*:** `prepositions-ina-pan-wid`, `fi-possessive`, `fi-purpose`,
  `fi-should-and-modal-nuance`.
- **Serial verbs:** `serial-verbs-jam`, `take-and-give-chains` (AP8 F85, F86) [V].
- **Focus and verb doubling:** `focus-a-cleft`, `predicate-cleft-jam` (AP8 F104, F105) [V].
- **Negative concord as grammar:** `negative-concord-jam`.
- **Reduplication:** `reduplication-jam` (AP8 F26) [V].
- **The creole continuum and code-switching with English:** `patwa-and-english`,
  `continuum-shifting`, `continuum-pronunciation`, `code-switching-for-effect`,
  `register-switching`, `social-meaning-of-variation`, `deep-patwa-recognition`,
  `deep-patwa-production`.
- **Two spellings:** `informal-spelling-conventions`, `jlu-spelling-layer`,
  `historical-dialect-texts-recognition`.
- **Paralinguistic click:** `kiss-teeth-and-interjections` (AP8 F108) [V-doc map].
- **Segmental correspondences with English** (resolver pass): `th-stopping`, `palatal-ky-gy`
  (now also *tr*/*dr* affrication), `continuum-pronunciation` (*v*~*b*, *s*-cluster reduction).
- **Genres and communities:** `labrish-and-tracing`, `sung-and-chanted-patwa`,
  `dancehall-and-music-lexicon`, `rastafari-iyaric`, `youth-and-street-slang`,
  `diaspora-patwa-recognition`, `language-rights-and-standardisation`.
- **Not applicable to Patwa:** tones, noun classes, classifiers, case, gender agreement,
  honorific morphology, evidentials, applicatives (AP8 F91) [V], a productive ideophone class
  [I], a non-Latin script.

---

## Implementation list

One ```concepts block per level, in the seven-field format of `can-do.md` §4. Ids are permanent
once content uses them. Shared communicative ids follow `can-do.md` §2; all grammar and
pronunciation ids are Patwa-specific. This map is a per-language bundle loaded by language code
`jam`, not part of the French `ConceptTaxonomy.swift`. Recognition-only concepts end their
description with "Recognition only."

### A1 (48 concepts)

```concepts
no-inflection-jam | Words that do not change form | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Verbs take no person or tense endings and nouns no gender; time, aspect, number and definiteness are separate words before the verb or after the noun
pronouns-jam | Personal pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | The personal pronouns mi, yu, im, shi, i or it ("it"), wi, unu and dem, mostly one form for subject, object and possessor; unu for plural "you"; im for "he, him" and in deeper speech also "she" and "it"; shi as the everyday feminine in town speech, with object and possessive ar (har) in English-leaning speech; the subject-only forms ihn and dehn come at B1
bare-verb-reading-jam | The bare verb: present or past by verb type | grammar | A1 | no-inflection-jam | cando.a1.grammar, cando.a1.listening | With no marker a state verb reads as present and an action verb as completed past; time words settle the rest. The key to reading unmarked sentences
possessive-pronoun-before-noun | Possession by a word in front | grammar | A1 | pronouns-jam | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | The possessor goes first with no marking: a pronoun or a name directly before the thing possessed; the emphatic fi form comes at A2
determiners-di-wan | Articles di and wan | grammar | A1 | no-inflection-jam | cando.a1.grammar, cando.a1.reading | Definite di and indefinite wahn (everyday wan) before the noun, with the English-leaning indefinite a also accepted; a bare singular noun for things in general; the article wahn (nasal vowel) and the number wan (final n) differ in sound
plural-dem | Plural with dem | grammar | A1 | determiners-di-wan, pronouns-jam | cando.a1.grammar, cando.a1.reading | Definite plural nouns take dem after the noun, the same word as "they"; the English plural ending also occurs in town speech, sometimes with dem, and is accepted
zero-copula-adjectives | No "be" before adjectives | grammar | A1 | pronouns-jam | cando.a1.grammar, cando.a1.speaking | Adjectives follow the subject directly and behave like verbs of state, taking the same markers; with progressive a an adjective reads as "getting X" or "being X right now" (recognised from A1; nuance at C1)
copula-a-identity | a as "is" before a noun | grammar | A1 | zero-copula-adjectives | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | a links a subject to a noun predicate (a name, a job, what something is); English-leaning speech uses is, which is accepted
locative-de | de as "is (at a place)" | grammar | A1 | copula-a-identity | cando.a1.grammar, cando.a1.speaking | de for where someone or something is; place prepositions can also stand alone as the predicate and take markers
negation-no | Negation with no | grammar | A1 | pronouns-jam | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | no before the verb or predicate (spelled nuh or no in everyday writing); one negator for statements; nah (no plus progressive a: "isn't doing", "won't") is met here as a recognition chunk and analysed at A2; negative words keep no (A2)
progressive-a | Progressive a | grammar | A1 | bare-verb-reading-jam | cando.a1.grammar, cando.a1.speaking | a (written a or ah) before the verb for an action in progress; the same marker also carries habitual and near-future readings; western de is taught for recognition at B1
future-a-go | Future with a go | grammar | A1 | progressive-a | cando.a1.grammar, cando.a1.speaking | a go (often run together as ago, guh or a guh) before the verb for what will happen or is planned
questions-jam | Questions | grammar | A1 | no-inflection-jam | cando.a1.grammar, cando.a1.interaction | Yes/no questions by rising intonation with no inversion and no "do", or with a sentence-initial a (coded as a question particle in APiCS, close to focus a); question words come first: the simple forms (what, where, who, when, how, why) and the frequent compounds which-part (where), what-time (when) and which-way (how); a before a fronted question word is met as a chunk here and analysed at B1
have-gat-and-ave | gat and ave for "have" and "there is" | grammar | A1 | pronouns-jam, negation-no | cando.a1.grammar, cando.a1.speaking | gat or ave for possession; "there is" uses yu or dem (sometimes wi) plus gat or ave, the pronoun showing the speaker's attitude to what exists
modals-waan-kyan | Want and can | grammar | A1 | no-inflection-jam | cando.a1.grammar, cando.a1.interaction | waan and kyan before the bare verb; kyaan "can't" is told apart from kyan "can" mainly by vowel length and pitch, since nasality can occur in both
imperative-mek-wi | Commands and "let's" | grammar | A1 | no-inflection-jam, negation-no | cando.a1.grammar, cando.a1.listening, cando.a1.mediation | The bare verb as a command, no plus verb for "don't", mek wi for "let's", softened with please or a name; used to follow and pass on simple instructions
prepositions-ina-pan-wid | Basic prepositions | grammar | A1 | no-inflection-jam | cando.a1.grammar, cando.a1.speaking | ina or inna (in), pan or pon (on), wid (with), fi (for), a (to, at) and fram (from) for places and company
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Core words for people, things and daily life; most are English-derived in form, some come from Akan, Kikongo, Gbe and other languages, and some English-looking words have Jamaican meanings
numbers-time | Numbers, prices and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Numbers, prices in Jamaican dollars, clock times and dates; ordinals first and second are suppletive
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Family and extended kin, including words for children, grandparents and siblings used as warm address
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Everyday Jamaican food and drink, the cook shop and the market; food also meaning starchy staples, tea meaning any hot drink (verify)
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | The house, the yard and everyday objects; yaad for home and for Jamaica itself
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colour terms, invariable like all adjectives; green and blue are distinct
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and saying where it hurts; han covers hand and arm, and foot covers foot and leg (verify foot)
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Clothes, shoes and school uniform
weather-vocab | Weather | vocabulary | A1 | days-months-seasons | cando.a1.vocabulary, cando.a1.listening | Sun, heat, breeze, rain and hurricane season; rain is said to fall rather than "it rains"
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Shop, market, square, taxi and bus stop, church, school, clinic; town for downtown and for Kingston (verify)
directions-vocab | Directions | vocabulary | A1 | prepositions-ina-pan-wid | cando.a1.vocabulary, cando.a1.listening | Asking and giving simple directions with go and come, up and down, near and far
jobs-vocab | Jobs | vocabulary | A1 | copula-a-identity | cando.a1.vocabulary, cando.a1.speaking | Naming common jobs with the copula a
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.writing | Days, months, dates, and the rainy and hurricane seasons in place of four seasons
common-adjectives | Common adjectives | vocabulary | A1 | zero-copula-adjectives | cando.a1.vocabulary, cando.a1.speaking | The most frequent describing words, used as predicates with no linking verb, with degree words before or after them
common-verbs | Common verbs | vocabulary | A1 | no-inflection-jam | cando.a1.vocabulary, cando.a1.speaking | The most frequent verbs, each with one invariable form (eat, take, give, know, make, come, go, say, tell)
vowel-system-jam | Vowels: short, long and gliding | pronunciation | A1 | - | cando.a1.phonology | Five short vowels, three long vowels and the gliding vowels heard in words like cake and boat; vowel length changes meaning, and there is no English schwa
th-stopping | th as t and d | pronunciation | A1 | vowel-system-jam | cando.a1.phonology | No th sounds: English th corresponds to t and d (thing, that, the); the English th is a marker of English, not of Patwa
palatal-ky-gy | ky and gy | pronunciation | A1 | vowel-system-jam | cando.a1.phonology | k and g followed by a y-glide before some a vowels (can't, girl, cart), the matching w-glide after b in words like boy, and tr and dr said as chr and jr (tree, three, dry); defining sounds of the language
h-variation | Dropping and adding h | pronunciation | A1 | vowel-system-jam | cando.a1.phonology, cando.a1.listening | h is unstable: absent in central speech and kept in the west, and sometimes added; a missing or extra h is never marked as an error. Recognition only.
final-consonants-jam | Final consonants in fast speech | pronunciation | A1 | vowel-system-jam | cando.a1.phonology | Final consonant clusters are often simplified in everyday speech (just, hand, best) though complex codas exist; the grader accepts both
informal-spelling-conventions | Everyday spelling | pronunciation | A1 | vowel-system-jam | cando.a1.reading, cando.a1.writing, cando.a1.phonology | The English-based spelling most Jamaicans write in lyrics, captions and chat (the Miss Lou tradition): Okiri's display default; spellings vary and every common variant is accepted
jlu-spelling-layer | The JLU spelling as a sound guide | pronunciation | A1 | informal-spelling-conventions | cando.a1.phonology, cando.a1.reading | The Cassidy/JLU phonemic spelling (one letter or digraph per sound, long vowels doubled, nasal vowels written -hn) shown as a pronunciation layer; accepted by the grader, never required
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | informal-spelling-conventions | cando.a1.phonology, cando.a1.writing | Letter names (English letter names in a Jamaican accent) to spell a name, a street or a number plate aloud
question-intonation | Question intonation | pronunciation | A1 | questions-jam | cando.a1.phonology, cando.a1.interaction | The final rise that turns a statement into a yes/no question with no other change; the other strategy, a sentence-initial a, is in questions-jam
introducing-yourself | Introducing yourself | phrasing | A1 | copula-a-identity, pronouns-jam, greetings-politeness, have-gat-and-ave | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, age, where you are from, where you live, what you do, and whether you have family in Jamaica
likes-and-dislikes | Likes and dislikes | phrasing | A1 | negation-no, pronouns-jam | cando.a1.speaking, cando.a1.online | Saying what you like, love or cannot stand, including the "sweet" construction for what pleases you
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, questions-jam, modals-waan-kyan, greetings-politeness | cando.a1.interaction, cando.a1.listening | Buying at a shop, cook shop or market stall, asking a price, and taking a route taxi or bus
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post, greeting or reaction in a comment thread or group chat in everyday spelling, and a simple form (forms are in English)
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, imperative-mek-wi | cando.a1.mediation, cando.a1.listening | Passing on a name, time, price or place from a sign (in English) or another person, in Patwa
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening, cando.a1.speaking | Greeting by time of day and greeting elders properly, the casual "what's going on" greeting among peers, thanks and leave-taking, and greeting everyone on arrival
patwa-and-english | Patwa, English and who uses which | register | A1 | - | cando.a1.mediation, cando.a1.reading | Patwa is a full language and the everyday language of most Jamaicans; English is the official language of writing, school and the state; speakers move along a continuum between them
```

### A2 (37 concepts)

```concepts
anterior-did | Past with did | grammar | A2 | bare-verb-reading-jam | cando.a2.grammar, cando.a2.speaking | did before a state verb or adjective for the past, and before an action verb for a past before the past or a completed past; the everyday town form
marker-combinations | Combining did with a and a go | grammar | A2 | anterior-did, progressive-a, future-a-go | cando.a2.grammar, cando.a2.speaking | did a for "was doing" and did a go for "was going to"; markers keep a fixed order before the verb
completive-don | Completive don | grammar | A2 | anterior-did | cando.a2.grammar | don before the verb (or after it) for something finished or already done
habitual-yuusta | Habits and "used to" | grammar | A2 | bare-verb-reading-jam, progressive-a | cando.a2.grammar, cando.a2.speaking | The bare verb or a for habits now; useta for habits in the past
negation-with-markers | Negation with markers: neva, nah | grammar | A2 | negation-no, anterior-did, progressive-a | cando.a2.grammar, cando.a2.speaking | neva for "didn't" in any past (not only "never"), nah (no plus a) for "isn't doing" and "won't", and no before did and a go
negative-concord-jam | Double negatives | grammar | A2 | negation-with-markers | cando.a2.grammar | Negative words (nothing, nobody, nowhere) and the negative determiner no before a noun keep no on the verb: double negation is standard grammar, not an error
fi-possessive | fi for "my own" and "mine" | grammar | A2 | possessive-pronoun-before-noun | cando.a2.grammar, cando.a2.speaking | fi plus a pronoun before the noun for contrastive possession ("my own, not yours"), and alone for "mine, yours"
demonstratives-dis-dat | This and that | grammar | A2 | determiners-di-wan | cando.a2.grammar | dis and dat before the noun, often with ya (here) or de (there) added; a demonstrative replaces di
reflexive-self | Reflexives with self | grammar | A2 | pronouns-jam | cando.a2.grammar | Pronoun plus self (miself, imself, unuself), also used for emphasis
comparatives-dan | Comparisons | grammar | A2 | common-adjectives | cando.a2.grammar, cando.a2.speaking | The -a ending on short adjectives with dan (also dahn, "than"), more for longer ones, the superlative, and equality (as, same like)
serial-verbs-jam | Verb chains: come, go, carry, give | grammar | A2 | no-inflection-jam | cando.a2.grammar | Two verbs in a row with one subject: go and come for direction, carry plus come for "bring", and give in second position for the receiver
haffi-obligation | haffi for "have to" | grammar | A2 | modals-waan-kyan | cando.a2.grammar, cando.a2.interaction | haffi (have to) before the bare verb; fi for "should" comes at B1
fi-purpose | fi plus a verb for purpose | grammar | A2 | prepositions-ina-pan-wid, modals-waan-kyan | cando.a2.grammar | fi before a verb for "to, in order to", and after want and similar verbs
time-clauses-wen | Time clauses | grammar | A2 | anterior-did | cando.a2.grammar | wen (when), afta, before, till and from (since) to join clauses about time
quantifiers-nuff | Quantity words | grammar | A2 | plural-dem | cando.a2.grammar, cando.a2.vocabulary | nuff (a lot, many), likkle (a little), some, every, none and any; which go before the noun
associative-plural-dem | Name plus dem: "X and company" | grammar | A2 | plural-dem | cando.a2.grammar, cando.a2.listening | dem after a person's name for "that person and the people with them", the same marker as the plural; an dem after a noun or name for "and the rest"
indefinite-pronouns-jam | Somebody, something, everybody | grammar | A2 | pronouns-jam, negation-no, negative-concord-jam | cando.a2.grammar, cando.a2.speaking | Somebody, something, everybody and anything as single words (smaddy, sinting); with no they give the negative forms of negative concord
tag-questions-jam | Tags and the softening nuh | grammar | A2 | questions-jam, negation-no, imperative-mek-wi | cando.a2.grammar, cando.a2.interaction | Tags that ask for agreement at the end of a statement (iihn, and a tag built on no plus true), and nuh after a command or request to soften or urge it
adverbs-jam | Adverbs and degree words | grammar | A2 | common-adjectives, common-verbs | cando.a2.grammar | Adverbs of frequency and manner come after the verb and its object; degree words sit before a predicate adjective (tuu, "too") or after it (bad, "very"), and only predicative adjectives take them; no adverb-forming ending is needed
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary, cando.a2.reading | Shops, markets, prices in Jamaican dollars, change, phone credit and bank apps
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Route taxis, buses, roads, parishes and travelling between town and country
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, the clinic and the pharmacy, and home remedies; the body part as the subject of "hurt"
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Daily activities, chores and the order of the day
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | - | cando.a2.vocabulary | Athletics, cricket, football, dominoes, music and dance, church and community events
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character, including Jamaican words for attitude and manners
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Emotions and states; vex for angry; fear as subject or the experiencer as subject
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Hills, rivers, sea, crops, yard animals; the sex word before the animal for male and female
nasal-vowels-jam | Nasal vowels | pronunciation | A2 | vowel-system-jam | cando.a2.phonology | Vowels that turn nasal where a final n is lost (the subject forms of im and dem, the negative of can, the indefinite article wahn); written -hn in JLU, not in everyday spelling
stress-and-rhythm-jam | Rhythm and pitch | pronunciation | A2 | vowel-system-jam | cando.a2.phonology | Full vowels in unstressed syllables, with no English-style reduction; pitch and length, not lexical tone, separate the one well-known pair can and can't (published pitch-accent analyses exist and are contested)
everyday-connectors | Everyday connectors | phrasing | A2 | - | cando.a2.writing, cando.a2.speaking | And, but, or, because, so, then and also, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | future-a-go, modals-waan-kyan | cando.a2.interaction | Inviting, accepting, declining and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Ordering and paying online and through messaging; forms and receipts are in English
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors | cando.a2.mediation, cando.a2.listening, cando.a2.reading | Passing on the main point of a short notice (usually in English), voice note or announcement, in Patwa
group-task-language | Group-task language | phrasing | A2 | modals-waan-kyan | cando.a2.mediation, cando.a2.online | Asking what others think and making suggestions in a simple shared task
polite-requests | Polite requests | register | A2 | modals-waan-kyan, greetings-politeness | cando.a2.interaction | Asking politely with please, can and beg (as in "beg you a favour"); asking permission
informal-messages | Informal messages | register | A2 | everyday-connectors, informal-spelling-conventions | cando.a2.writing, cando.a2.online, cando.a2.reading | Text and social-media Patwa: free spelling, abbreviations and mixing with English; JLU spelling almost never appears there
respect-and-address-terms | Respect and address terms | register | A2 | greetings-politeness, family-vocab | cando.a2.interaction, cando.a2.speaking | Titles and kin words for adults and elders (Miss plus first name, Mister, aunty, uncle), and friendly address among peers, since pronouns carry no politeness distinction
```

### B1 (38 concepts)

```concepts
anterior-en-wehn | Deeper past markers en, ben and wehn | grammar | B1 | anterior-did | cando.b1.listening, cando.b1.grammar | The anterior markers of rural and deeper speech (en and ben, wehn in the west, and the fused negative anterior nehn) heard in songs, stories and rural talk. Recognition only.
progressive-de | Western progressive de | grammar | B1 | progressive-a | cando.b1.listening, cando.b1.grammar | The progressive de of western and deeper speech in place of a, and its combination with the anterior. Recognition only.
conditional-wuda | Would, could and should | grammar | B1 | marker-combinations | cando.b1.grammar, cando.b1.speaking | wuda (reduced uda), kuda and shuda for would, could and should, including "would have" readings and with place predicates
if-clauses | Conditions with if | grammar | B1 | conditional-wuda | cando.b1.grammar, cando.b1.speaking | Real and unreal conditions with if (also ef); an unreal or past-counterfactual condition takes the anterior in the if-clause (did or en, neva in the negative) and wuda or uda plus the anterior in the main clause
relative-clauses-weh | Relative clauses with weh | grammar | B1 | determiners-di-wan | cando.b1.grammar, cando.b1.reading | weh (and who for people) introduces subject and object relatives, with a preposition left at the end
focus-a-cleft | Focus with a | grammar | B1 | copula-a-identity, relative-clauses-weh | cando.b1.grammar, cando.b1.speaking | Fronting a noun phrase or question word after a to focus it ("it's X who"), very common in questions
causative-mek | mek for "make" and "let" | grammar | B1 | serial-verbs-jam | cando.b1.grammar | mek plus a bare verb for causing or letting, and wa mek for "why"
complement-se | se for "that" | grammar | B1 | anterior-did | cando.b1.grammar, cando.b1.speaking | se (seh) introduces what was said after verbs of telling, asking and other speech verbs, where it is required except after se "say" and piik "speak"; after know and think it is optional, and zero is the usual mesolect choice
reported-speech-jam | Reported speech | grammar | B1 | complement-se | cando.b1.grammar, cando.b1.mediation | Reporting statements and questions with se and if, markers chosen from the speaker's viewpoint with no forced backshift (verify)
passive-and-impersonal | Passive meaning without a passive | grammar | B1 | pronouns-jam | cando.b1.grammar | The patient as subject with a plain verb, get-passives, and impersonal dem for "people, they"
reduplication-jam | Repetition for meaning | grammar | B1 | common-adjectives | cando.b1.grammar | Repeating a word to soften it or change its word class, and repeating short numerals for "one by one"
fi-should-and-modal-nuance | fi for "should", and likelihood | grammar | B1 | haffi-obligation, conditional-wuda | cando.b1.grammar | fi after the subject for obligation or expectation, must for likelihood, and kuda for possibility
reciprocals-jam | Each other: wan aneda | grammar | B1 | reflexive-self | cando.b1.grammar | wan aneda (one another) after the verb for "each other", optionally with dem before it; the self forms are reflexive, not reciprocal
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Work, school, exams (CSEC), hustling and the vocabulary of a job search
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary | Phones, data, apps, posting and going viral
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, the yard, family land and building a house
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Offices, IDs and forms, all in English; talking about them in Patwa
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | English-looking words with Jamaican meanings or ranges (hand and foot, vex, tea, bad as praise in slang)
word-origins-jam | Where words come from | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words from African languages (Akan, Kikongo, Gbe, a Senegambian source for eat), from Spanish and from older English, and what they say about history. Recognition only.
faith-and-folk-belief-vocab | Church, faith and folk belief | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Church life and denominations, Revival and Kumina as Afro-Jamaican religions, customs around death, and folk-belief words such as duppy; obeah explained as legally and socially sensitive, never played for laughs
connected-speech-jam | Connected speech | pronunciation | B1 | stress-and-rhythm-jam, nasal-vowels-jam | cando.b1.phonology, cando.b1.listening | How pronouns, markers and negators shorten and fuse at normal speed (the subject forms ihn and dehn, ago, nah), and how everyday spelling writes them
continuum-pronunciation | Pronunciation along the continuum | pronunciation | B1 | vowel-system-jam, h-variation | cando.b1.phonology, cando.b1.listening | The same word said in a deep, a middle and an English-like way (vowels, th, h, v against b, and s-clusters with the sonorant dropped); hearing all three and choosing the middle one
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction, cando.b1.speaking | Fillers and tags of everyday talk (you know, so, then, isn't it)
idioms | Idioms | phrasing | B1 | - | cando.b1.vocabulary, cando.b1.listening | Frequent everyday idioms and set phrases, taught from real clips, not invented
sequencing-a-story | Sequencing a story | phrasing | B1 | anterior-did, time-clauses-wen | cando.b1.speaking, cando.b1.writing | Telling events in order with then, after and when
expressing-opinion | Expressing opinion | phrasing | B1 | complement-se | cando.b1.speaking, cando.b1.interaction | Giving and asking for opinions with think and say
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors, causative-mek | cando.b1.speaking, cando.b1.writing | Because, so, that is why
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining firmly but politely
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | future-a-go, conditional-wuda | cando.b1.speaking | Plans, wishes and ambitions
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online, cando.b1.writing | Comment-thread Patwa: reacting, agreeing, disagreeing and joking
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Retelling a short English news item or post in Patwa
checking-understanding | Checking understanding | phrasing | B1 | questions-jam, tag-questions-jam | cando.b1.mediation, cando.b1.interaction | Checking and confirming what was said, and asking someone to repeat
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point | cando.b1.mediation | Relaying between a Patwa speaker and someone who speaks only English or another language
kiss-teeth-and-interjections | Kiss-teeth and interjections | phrasing | B1 | - | cando.b1.listening, cando.b1.interaction | The kiss-teeth click for annoyance or scorn and the common interjections; when they are rude
formal-register | Formal register | register | B1 | patwa-and-english | cando.b1.writing, cando.b1.interaction | Formal situations mostly switch to Jamaican English; formal Patwa exists on radio, in the Bible translation and in JLU texts
continuum-shifting | Moving between Patwa and English | register | B1 | patwa-and-english | cando.b1.interaction, cando.b1.listening | Natural switching between Patwa and Jamaican English within a conversation, and what each switch signals; English is never a mistake
regional-variety-recognition | Regional varieties | register | B1 | continuum-pronunciation | cando.b1.listening | Western against central and eastern speech (de against a, wehn against en, h); western forms are accepted in production. Recognition only.
diaspora-patwa-recognition | Patwa abroad | register | B1 | patwa-and-english | cando.b1.listening, cando.b1.online | Patwa in London, Toronto and New York, and Patwa-derived words in Multicultural London English and Toronto slang. Recognition only.
```

### B2 (26 concepts)

```concepts
predicate-cleft-jam | Focus by doubling the verb | grammar | B2 | focus-a-cleft | cando.b2.grammar, cando.b2.speaking | A verb fronted after a with a copy left in the clause, for emphasis on the action or its degree
full-marker-system | The full marker system | grammar | B2 | marker-combinations, conditional-wuda, completive-don | cando.b2.grammar | All marker combinations, including past future, past conditional and completive with past, and their readings
topic-and-dislocation | Topic first | grammar | B2 | focus-a-cleft | cando.b2.grammar, cando.b2.speaking | Putting a topic first and picking it up with a pronoun, in speech and argument
take-and-give-chains | Chains with take and give | grammar | B2 | serial-verbs-jam | cando.b2.grammar | Take plus a second verb for the instrument, give in second position for the receiver, and the double-object order
deep-patwa-recognition | Deep Patwa | grammar | B2 | anterior-en-wehn, progressive-de | cando.b2.listening, cando.b2.grammar | Basilect features: im for all third persons, a as preposition and copula, deeper vocabulary and vowels, in rural speech, folk song and oral storytelling. Recognition only.
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.listening | News words as heard in Patwa call-ins, vox pops and retellings of English news
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Elections, parishes, parties, crime and community, and the language debate
business-and-economy-vocab | Business and economy | vocabulary | B2 | - | cando.b2.vocabulary | Prices, wages, remittances, tourism, the informal economy
science-environment-vocab | Science and environment | vocabulary | B2 | - | cando.b2.vocabulary | Hurricanes, drought, the sea and farming
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Reggae, dancehall, mento, ska, dub poetry, theatre and festivals
word-building | Word building | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary | Compounds, reduplication and the main English-derived suffixes
dancehall-and-music-lexicon | The language of songs | vocabulary | B2 | idioms | cando.b2.listening, cando.b2.vocabulary | Words and phrases of reggae and dancehall lyrics, through the content filter. Recognition only.
fast-speech-reductions | Fast speech | pronunciation | B2 | connected-speech-jam | cando.b2.phonology, cando.b2.listening | Fast, overlapping talk in comedy, call-ins and vox pops; what drops out and what never does. Recognition only.
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Linking points in an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | argument-connectors | cando.b2.speaking | Even so, still, all the same
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting others in and building on their ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | fi-should-and-modal-nuance | cando.b2.speaking | Softening claims with seem, maybe, kind of
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion, respect-and-address-terms | cando.b2.interaction | Disagreeing without giving offence
reformulating | Reformulating | phrasing | B2 | - | cando.b2.interaction | Saying it another way when not understood
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on a detailed argument from an English source in Patwa
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | Opening, developing and closing an argument
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | common-verbs | cando.b2.vocabulary | Frequent verb and noun pairings (take, make, give, carry)
professional-writing-register | Professional writing register | register | B2 | formal-register | cando.b2.writing | Where professional writing is in English, and where Patwa now appears (advertising, signage, public campaigns)
patwa-in-media-and-politics | Patwa in media and politics | register | B2 | continuum-shifting | cando.b2.listening, cando.b2.reading | Talk-radio call-ins, ads, campaign speech and the 2025 manifesto audio in Patwa
code-switching-for-effect | Switching for effect | register | B2 | continuum-shifting | cando.b2.speaking, cando.b2.interaction | Switching to Patwa or to English for emphasis, humour, authority or closeness
```

### C1 (24 concepts)

```concepts
aspect-nuance-jam | Aspect nuance | grammar | C1 | full-marker-system | cando.c1.grammar | Inchoative readings of the progressive, habitual and future uses of a, and completive nuance
discourse-particles-jam | Discourse particles | grammar | C1 | spoken-fillers | cando.c1.grammar, cando.c1.interaction | Tags and particles that carry stance (isn't it, you know, man, so, then); the vocative after a name
academic-lexicon | Academic lexicon | vocabulary | C1 | - | cando.c1.vocabulary, cando.c1.reading | Academic and technical Patwa as written by the JLU and in education debates. Recognition only.
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Jamaican proverbs and cultural references, attested only
synonym-precision | Synonym precision | vocabulary | C1 | - | cando.c1.vocabulary | Choosing between near-synonyms
rastafari-iyaric | Rastafari speech | vocabulary | C1 | word-origins-jam | cando.c1.vocabulary, cando.c1.listening | Rastafari vocabulary and word-making (I-words), its meaning to the community, and why outsiders should not play-act it. Recognition only.
expressive-intonation | Expressive intonation | pronunciation | C1 | stress-and-rhythm-jam | cando.c1.phonology | Pitch and stress for emphasis, irony and emotion
sung-and-chanted-patwa | Sung and chanted Patwa | pronunciation | C1 | fast-speech-reductions | cando.c1.phonology, cando.c1.listening | Following deejaying, toasting and sung lyrics, where rhythm reshapes words. Recognition only.
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking | Persuading and debating at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | - | cando.c1.mediation | Explaining Jamaican references to outsiders without caricature
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction | Idioms used naturally in real time
irony-and-understatement | Irony and understatement | phrasing | C1 | - | cando.c1.listening | Recognising and using irony
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group discussion
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story the Jamaican way, including Anansi-style folktale framing
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | - | cando.c1.listening, cando.c1.online | Jokes, punning and comedy-sketch humour
written-cohesion | Written cohesion | phrasing | C1 | - | cando.c1.writing | Linking longer written Patwa text
labrish-and-tracing | Gossip and verbal quarrels | phrasing | C1 | kiss-teeth-and-interjections, strong-language-awareness | cando.c1.listening, cando.c1.interaction | Gossip and the verbal-quarrel genre: recognising escalation, insult and comic performance. Recognition only.
register-switching | Register switching | register | C1 | code-switching-for-effect | cando.c1.interaction | Moving smoothly up and down the continuum to suit the listener
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online | Tone in comments and chats, where Patwa signals warmth, humour or anger
strong-language-awareness | Strong language awareness | register | C1 | - | cando.c1.listening | The strength and social weight of Jamaican swear words and slackness in lyrics; recognised, never taught for use. Recognition only.
literary-and-journalistic-register | Literary and journalistic register | register | C1 | - | cando.c1.reading | Patwa in poetry, fiction, columns and the Bible translation
youth-and-street-slang | Youth and street slang | register | C1 | dancehall-and-music-lexicon | cando.c1.listening, cando.c1.vocabulary | Fast-changing youth slang from dancehall and social media; attested forms only. Recognition only.
historical-dialect-texts-recognition | Older written Patwa | register | C1 | literary-and-journalistic-register | cando.c1.reading | Patwa as printed in older public-domain collections and poems (Jekyll 1907, McKay 1912): English-based spellings with apostrophes, older words and forms, read for Rhymes & tales items. Recognition only.
```

### C2 (16 concepts)

```concepts
deep-patwa-production | Producing deep Patwa | grammar | C2 | deep-patwa-recognition | cando.c2.grammar, cando.c2.speaking | Using basilect forms deliberately (for storytelling, closeness or effect) with control
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The social and emotional weight of words
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | literary-and-journalistic-register | cando.c2.vocabulary, cando.c2.reading | Older and literary words, folk song, Miss Lou and dub poetry. Recognition only.
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Fine control of pitch and rhythm for meaning
regional-accents | Regional accents | pronunciation | C2 | regional-variety-recognition | cando.c2.phonology, cando.c2.listening | All parishes and diaspora accents at full speed. Recognition only.
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening | Lyrics, sayings and political catch-phrases alluded to in passing
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding a group to agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | - | cando.c2.mediation, cando.c2.reading | Slant, register and irony in a text or lyric
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking | Precise shades of meaning
genre-conventions | Genre conventions | phrasing | C2 | - | cando.c2.writing | Conventions of song, poem, speech and column
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Handling hostility and misunderstanding online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction | Restructuring smoothly around a difficulty
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching | cando.c2.mediation | What deep, middle and English-like speech say about the speaker
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | professional-writing-register | cando.c2.writing | Institutional language, mostly English, and its Patwa equivalents
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Jamaica, the diaspora and outsiders
language-rights-and-standardisation | Language rights and standardisation | register | C2 | patwa-in-media-and-politics | cando.c2.reading, cando.c2.interaction | The recognition debate, the JLU spelling and bilingual education, argued from several sides
```

