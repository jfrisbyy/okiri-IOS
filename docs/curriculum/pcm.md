# Nigerian Pidgin (pcm, Naijá): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do
ids of its §1. It implements the owner's decision of 8 December 2026 that **Nigerian Pidgin
launches at full launch level**: no beta label, and as much immersive content as French or
Spanish. Where live speaking or pronunciation feedback has to be routed differently or is
less exact, that is accepted (`docs/languages/pcm.md` §4). It supersedes the "measure first"
recommendation in `language-opportunity-research.md` §6 for this language.

**Revision (9 Dec 2026, session 8).** Completeness check against the languages-B checklist
(`notes/README.md` §5; full table now in this map's "Completeness checklist", formerly `notes/pcm.md` §1). **Added (5):** `quantifiers-pcm`,
`place-words-on-top-pcm` and `time-words-and-duration-pcm` (A2 grammar: G14, G15 and G16 had no
grammar concept of their own), `culture-and-ceremony-vocab-pcm` (B1 vocabulary: V4) and
`reference-and-ellipsis-pcm` (B2 grammar: G28). **Re-described (1):** `comparative-pass` now also
names the superlative and equality (G13). **Re-levelled:** none. No id renamed or removed. New
rows carry [V computed] counts from the UD_Naija-NSC train and dev files, re-downloaded and counted
on 9 December 2026 (91,083 orthographic words). Total 182 → 187.

**Revision (9 Dec 2026, session 8 resolver, after two AI reviews; `reviews/pcm.md`).**
**Re-levelled (1):** `complement-sey` B1 → A2 (*sey* is among the ten most frequent spoken forms and
the A1–A2 relay frames already use it; prerequisite `anterior-bin` dropped). **Re-described (about 35):**
every Naija clause in the "What it covers" column and the implementation list was replaced by a slot
frame (SUBJ + *dey* + PLACE) or by a citation of the APiCS example by number; `pronouns-pcm` adds subject
*de* "they" and *me*; `possessive-before-noun-pcm` adds *your*, *our*; `questions-pcm` adds tag *abi*;
`negation-no-pcm` and `negation-with-markers-pcm` give the *for* + *no* order; `relative-clauses-wey`
teaches the gap and the resumptive pronoun as equals; `deep-naija-recognition` no longer lists *kom*,
which is the mainstream *con*; `serial-verbs-pcm` and `take-instrument-chains` add comitative *follow*;
`comparative-pass` drops the unsourced "*pass* alone for 'too much'"; `body-vocab`, `everyday-spelling-pcm`,
`interjections-and-clicks-pcm`, `everyday-connectors`, `make-subjunctive`, `quantifiers-pcm` corrected.
**Recognition-only flag added (4):** `regional-variety-recognition`, `strong-language-awareness`,
`sung-and-chanted-naija`, `regional-accents`. **Prerequisites changed (6):** `complement-sey` (none),
`if-clauses-pcm` (`future-go`), `hopes-plans-ambitions` (`future-go`, `modals-wan-fit`), `weather-vocab`
(none), `likes-and-dislikes` (+ `progressive-habitual-dey`), `relaying-the-main-point` (+ `complement-sey`).
**Can-dos:** `self-repair-and-restructuring` also serves `cando.c2.grammar`, `building-consensus` also
serves `cando.c2.interaction`. The five rows added earlier today were recounted on the full treebank
(train, dev and test; the test split downloaded on the second try) and are now tagged [M UD] like the
rest of the map. No id renamed or removed. Totals: A2 38, B1 35, total 187.

**Revision (9 Dec 2026, session 8 migration to `docs/languages/STANDARD.md`).** Added the
`## Completeness checklist` section (coverage block, plus the interim checklist table moved here from
the notes) and judgement calls 14–25 (the items the review resolution left to the owner,
`reviews/pcm.md` disagreement log). No concept added, re-levelled, renamed or removed; total 187. The
notes, pronunciation notes (`phonology/pcm.md`), frequency plan (`frequency/pcm.md`) and review record
now follow the standard.

It is drafted by Claude from reference descriptions, a spoken corpus and general knowledge.
**It has not been reviewed by a Nigerian speaker or linguist**, and I am not a Naija speaker.
Every Naija-specific claim is tied to a source in its row or marked *(judgement)*; every example
form is tagged [V] (checked against a cited source today), [M] (counted today in a cited corpus)
or [I] (unverified: needs a published source or a corpus check).

**What this map is not.**
- **Not a translation of the French, English or Patwa maps.** It was worked backwards from the
  can-dos to what Naija needs. Shared communicative ids from `can-do.md` §2 are reused; all
  grammar and pronunciation ids are Naija's own (suffix `-pcm` where a name could collide).
  Its design is paired with `jam.md` where the two creoles share a problem (spelling
  normalisation, the English continuum, English-cognate inflation), and diverges where Naija
  differs (tone, the particles, *con*, *na*, Nigerian-language insertions).
- **Not a course in "broken English".** Naija is taught as a language with its own grammar, sound
  system and history. Its speakers do call it "Broken" and "Pidgin" themselves [V AP17
  autoglossonyms], but Okiri's copy never uses those words as judgements, and never presents it as
  slang, an accent or a failed attempt at English (`docs/languages/pcm.md` §6).
- **No example sentences in Naija written by me.** Following `can-do.md` §3, rows use morphemes
  and single words as labels. Where a full example helps, the row quotes an APiCS example by
  number (*ex 17-62*): those are the contributor's naturalistic or elicited data, in Faraclas's
  phonemic spelling with tone marks, not invented sentences. Frequency counts come from the
  NaijaSynCor spoken treebank (UD), not from my intuition.

## Decisions stated up front

**1. Variety taught: everyday urban Naija, the "common" Naija of national media.** Naija runs from
deep first-language varieties (Warri, Sapele, Port Harcourt) through the everyday urban speech of
Lagos, Benin, Port Harcourt and Abuja to English-leaning, "decreolised" speech [V W; V AP17
language description]. Okiri teaches the **mainstream urban variety** heard in BBC News Pidgin,
Wazobia FM, skits and Afrobeats interviews *(judgement)*: *dey* progressive and locative, *go*
future, *don* completive, *bin* past, *wey* relative, *na* copula and focus, *sey* complementiser,
*una* plural "you". All of these are documented in APiCS language 17 (Faraclas 2013), whose default
lect is first-language Port Harcourt Naija [V AP17]. All but *bin* are among the 80 most frequent
forms of the spoken corpus; *bin* is rarer (87 tokens) because the bare verb already reads as past [M UD].
- **Accepted in production:** every regional variety (Warri, Port Harcourt, Lagos, Eastern,
  Northern), English-leaning forms (*the*, *is*, plural *-s*, *-ing*), and Yoruba, Igbo or Hausa words
  where natives insert them. The grader never marks a form wrong because it is deeper, more regional
  or more English-like than the taught form.
- **Recognition only** (heard, explained and quizzed, never required): `deep-naija-recognition`,
  `afrobeats-and-street-lexicon`, `lagos-street-slang`. Following the Lingala, Swahili and Patwa
  convention, each ends its description with "Recognition only." so the mastery rule and the
  proving-card planner can read the flag (`ln.md` §12). Since 9 December 2026 also
  `regional-variety-recognition`, `strong-language-awareness` (so nobody is ever asked to produce an
  insult), `sung-and-chanted-naija` and `regional-accents`. Tone is taught for listening and imitation
  but scored only coarsely (`tone-and-pitch-pcm`).

**2. Spelling: BBC News Pidgin-style everyday spelling shown, the NLA orthography as the sound
layer, both accepted.**
- **Display default:** the English-based everyday spelling that BBC News Pidgin, captions and chat
  use: *dey, wey, wetin, pipo, afta, govment, kpai, wahala* [V BBC headlines read today]. The task
  brief calls BBC News Pidgin the de facto written reference, and its house style is the most
  widely read consistent spelling *(judgement)*. Where BBC and speech transcripts differ (*pipo* vs
  *people*, *sey* vs *say*), both are shown as variants.
- **Pronunciation layer:** the Naijá Langwej Akedemi's **Standard Naijá Orthography** (SNO): 23 single
  letters plus *ch, gb, kp, sh, zh*; *e* and *o* each cover two vowel qualities; low tone unmarked and
  an acute accent on high tone only where meaning needs it (*bába* "barber" vs *baba* "father")
  [V SNO guide]. It follows the 2009 NLA conference [V SNO guide, ifra-nigeria.org, read 2026-12-09]. Shown on the
  pronunciation card, as a caption toggle, and under every taught word.
- **Grader:** accepts BBC-style spelling, every common variant (*sey/say/se* for the complementiser, *make/mek/meh*, *wan/wanna*, *pipo/people/pipul*, *dem/de* for subject "they"), SNO, and plain English spelling of
  English-derived words, through one normalisation table of the same shape as Patwa's. The table
  defines equivalence, not a norm.
- **ASR output varies by model** (MMS and Omnilingual were trained largely on Bible-domain text;
  Naija Wikipedia uses SNO-like spellings such as *pipul* and *chenj* [M FW2 counts]), so captions are
  normalised to the display spelling before display.

**3. English is part of the language's real usage, and so are Nigerian languages.** Naija speakers
move along a continuum towards Nigerian English, and insert Yoruba, Igbo and Hausa words and
particles (*oya*, *abi*, *wahala*, *jare*). Okiri teaches this as `naija-and-english` (A1),
`continuum-shifting-pcm` and `local-language-insertions` (B1), `code-switching-for-effect` (B2) and
`register-switching` (C1). Learner English inside a Naija answer is graded like a native switch
where a native would switch, and as a gap only where the Naija form is a taught, frequent one the
learner is avoiding (*no* avoided for "don't", *dey* avoided for "-ing") *(judgement)*.

**4. Frequency first, from real speech.** Vocabulary order comes from a spoken frequency list
(`docs/languages/pcm.md` §2). A first count is already possible: the UD Naija-NSC treebank of the
NaijaSynCor project is 9,240 transcribed spoken sentences (monologues and dialogues recorded in
Nigerian cities), 101,088 words in its orthographic tier, CC BY-SA 4.0 [M UD]. Its head (*de* in it is the subject pronoun "they", not a spelling of *dey*: 1,193 of its 1,226 tokens are subjects [M UD]) is *dey, I,
go, di, you, na, no, for, sey, e, wey, we, am, de, so, con, be, dat* [M UD]: exactly the A1–A2
grammar concepts. Its top 100 forms cover 66.8% of running words, the top 500 cover 86.8% and the top
1,000 cover 92.5% [M UD], almost the same curve as Lingala's (66.4%, 84.2%, 88.9%,
`lingala-frequency.md`).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. **English natives are central.** Naija's
vocabulary is overwhelmingly English-derived, so an English speaker recognises much of it once the
sound correspondences are known, but its grammar is not English: preverbal markers, *am* objects,
*na* clefts, optional plurals, serial verbs and pitch. Two English-native groups matter most:
- **Nigerian-heritage learners** (271,390 people of Nigerian ethnicity in England and Wales [V-doc
  `language-opportunity-research.md` §3.3]; a large US community [I]) who often understand Naija and
  speak some, but were told at school to avoid it. They place in through a level check and get a
  confidence-first path *(judgement)*.
- **Afrobeats and skit fans** with no Nigerian link, who already know a handful of words from lyrics
  and memes [I].

**Reference descriptions used** (full entries in Sources):
- **AP17**: Faraclas, *Nigerian Pidgin structure dataset*, APiCS Online language 17 (2013), read
  today through the CLDF export: feature values 1–130 with comments, and 269 examples (most of them
  "naturalistic spoken") [V]. The single strongest source here. Its spelling is a phonemic one with
  tone marks; its default lect is first-language Port Harcourt speech, sometimes deeper than the
  taught variety.
- **UD**: UD_Naija-NSC (NaijaSynCor, dir. Bernard Caron), read and counted today [M]; README read
  today [V]. Lexical words follow English spelling; grammatical words follow conventions agreed by
  the annotators [V README].
- **W**: Wikipedia, "Nigerian Pidgin", read today [V, secondary]: speaker numbers (4.65M L1, 116M L2,
  Ethnologue 26th ed.), dialects, BBC News Pidgin (2017), tone, no official status.
- **BBC**: BBC News Pidgin home page, headlines read today [V] (spelling evidence only).
- **SNO**: Ofulue and Esizimetor, *Guide to Standard Naijá Orthography: an NLA harmonized writing system*
  (IFRA-Nigeria page read today) [V].
- **FW2**: FineWeb-2 `pcm_Latn`, measured today: 1,209 documents, 621,984 words; 166 documents
  (133,844 words) from pidginbible.com, 203 from bbc.com, 89 from Naija Wikipedia, and about 51 spam
  documents [M]. Comparison only.
- **Faraclas 1996** (*Nigerian Pidgin*, Routledge Descriptive Grammars), **Deuber 2005** (*Nigerian
  Pidgin in Lagos*), **Elugbe and Omamor 1991**, **Mensah et al. 2021** (a working orthography): named
  in AP17 or in search results; none read here [I].
- **CEFR**: a communicative target from `can-do.md` §2.

**No CEFR reference description for Naija exists** that I found, and I know of no levelled syllabus.
Placement rests on the can-do scales, on the order of the APiCS features, on spoken frequency, and on
judgement.

**Evidence tags.** [V] checked today (source named; "secondary" means a secondary summary); [M]
measured today by me; [V-doc] verified in an earlier Okiri study; [I] my knowledge, not checked;
(verify) a content claim to check before content is written on it; *(judgement)* a placement or
design decision of mine.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets, introduces self, buys at a market and takes a keke with help; reads BBC-style captions | Talks about the past, habits and plans with *bin*, *don*, *never*, *con* and *go*; handles routine exchanges | Independent on familiar topics; follows BBC Pidgin video and skits at moderate speed; moves along the continuum | Follows fast skits, call-ins and most lyrics; argues and focuses with *na* | Practical fluency: proverbs, banter, particles, sung Naija, church register | Understands everything, including deep Delta speech; mediates between regions, the diaspora and outsiders |
| **Concepts** | 48 | 38 | 35 | 27 | 23 | 16 |
| Grammar | 18 | 20 | 10 | 5 | 2 | 1 |
| Vocabulary | 15 | 8 | 7 | 8 | 4 | 2 |
| Pronunciation | 8 | 2 | 2 | 1 | 2 | 2 |
| Phrasing | 5 | 5 | 12 | 10 | 10 | 7 |
| Register | 2 | 3 | 4 | 3 | 5 | 4 |
| **Counted for level-up** (pronunciation excluded, D8) | 40 | 36 | 33 | 26 | 21 | 14 |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~1,000 | ~2,000 | ~3,000 | ~4,500 | ~6,500+ | ~9,000+ |
| **Feed media** | Learner channels, BBC Pidgin explainers, children's stories, song hooks with captions | Family and food vlogs, simple vox pops, skits with captions | BBC Pidgin video, Wazobia FM call-ins, podcasts, skits | Interviews, fast skits, Afrobeats and street-pop lyrics, political speech | Stand-up, sermons, Fela, satire | Anything: Delta storytelling, dense lyric wordplay, overlapping argument |

**Total:** 187 concepts (182 before the 9 December 2026 revision). Morphology is light, so grammar shrinks fast above B1 and phrasing and
register carry the upper levels, as in the Haitian Creole, Lingala and Patwa maps *(judgement)*.

**Shared ids.** All of `can-do.md` §2's shared ids are used at their default levels.
`question-intonation` is kept because a final rise alone marks 70% of yes/no questions (AP17 F103)
[V]. `alphabet-and-spelling-aloud` is kept for names and numbers, spelled with English letter names.

**Lower upper targets.** As for Patwa, receptive targets above B1 are planning numbers: written Naija
borrows English vocabulary on demand above everyday topics *(judgement)*. They will be replaced by rank
bands from the spoken list.

---

## Level by level

### A1: Breakthrough

Can-do statements: `can-do.md` §1, A1 (`cando.a1.*`). **Setting adaptation:** a market stall or
roadside shop, a buka, a keke or danfo, the family compound, church or mosque, a family video call
between Nigeria and the diaspora; prices in naira.

- Grammar (18): `no-inflection-pcm`, `pronouns-pcm`, `object-clitic-am`, `bare-verb-reading-pcm`, `possessive-before-noun-pcm`, `determiners-di-one`, `plural-dem-pcm`, `stative-verbs-as-adjectives`, `copula-na-be`, `locative-dey`, `negation-no-pcm`, `progressive-habitual-dey`, `future-go`, `questions-pcm`, `have-get`, `modals-wan-fit`, `imperative-make-we`, `preposition-for-pcm`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (8): `vowel-system-pcm`, `th-stopping-pcm`, `final-consonants-pcm`, `labial-velars-kp-gb`, `everyday-spelling-pcm`, `sno-spelling-layer`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (2): `greetings-politeness`, `naija-and-english`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `no-inflection-pcm` | grammar | Verbs take no person or tense endings and nouns no gender or case; time, aspect and mood are separate words before the verb, and plural is optional | — | — | AP17 F40, F54, F58 [V] |
| `pronouns-pcm` | grammar | I (unstressed a), me (object; mi in SNO), you, im or e, we, una (plural you), dem, and de for they as a subject before a marker or verb; one third-person form for he, she and it; subject, object and emphatic forms differ mainly by tone, not spelling | *I/a, me, you/yu, im, e, we, una, dem, de* [M UD: una 247, dem 869; e 1,579; me 958, mi 2; de 1,226, of which 1,193 subject (UPOS PRON, nsubj)] / *à, mí, yù, ìm, ì, wì, dè̱m* [V AP17 ex 17-19, 17-63, 17-97] | — | AP17 F13, F17 [V]; UD [M] |
| `object-clitic-am` | grammar | am attached to the verb for a third-person object (VERB + am); one of the most frequent words in speech and the first thing an English ear misses | *am* [M UD 1,346] / *-am* [V AP17 ex 17-92] | `pronouns-pcm` | AP17 F59, ex 17-92 [V]; UD [M] |
| `bare-verb-reading-pcm` | grammar | With no marker an action verb reads as completed past and a state verb (like, know, want, be tasty) as present; time words settle the rest | — | `no-inflection-pcm` | AP17 F51, ex 17-75, 17-76 [V] |
| `possessive-before-noun-pcm` | grammar | The possessor goes first: my, your, im (or his, her), our (awa in SNO), una, dem or a name directly before the thing owned; a name may also take im before the noun (NAME + im + NOUN); English-leaning his, her and their are accepted | *my, your, our, im, una, dem* [M UD nmod:poss tokens: your 559, our 237] / *mà hand; dì wuman ìm mòto* [V AP17 ex 17-57, 17-2] | `pronouns-pcm` | AP17 F37, F38 [V] |
| `determiners-di-one` | grammar | di (the) and one (a, one) before the noun, both optional; a bare noun can be singular, plural, definite or generic | *di, one* [M UD: di 2,776, one 881; V BBC 'di'] / *dì, wo̱n* [V AP17 ex 17-45, 17-47] | `no-inflection-pcm` | AP17 F28, F29, F30 [V] |
| `plural-dem-pcm` | grammar | Plural is usually unmarked; dem after a noun marks it when it matters, the same word as they; English plural -s is common and accepted | NOUN + *dem* (frame) / *got dè̱m* [V AP17 ex 17-31] | `determiners-di-one`, `pronouns-pcm` | AP17 F22, F23, F25 [V] |
| `stative-verbs-as-adjectives` | grammar | Words like sweet, big, small and fine follow the subject directly with no be, and take the same markers as verbs (SUBJ + QUALITY, no be) | *swit, big, smo̱l* [V-att APiCS 17 ex 17-9, 17-62, 17-120, examples.csv, read 2026-12-09] / *Dì sup swit wé̱l wé̱l* [V AP17 ex 17-9] | `pronouns-pcm` | AP17 F3, F74, ex 17-120 [V] |
| `copula-na-be` | grammar | na and be link a subject to a noun (a name, a job, what something is); na is also the everyday 'it's' at the start of a sentence; no be is the negative | *na, be, no be* [M UD: na 2,042, no be 231] / *nà, bì* [V AP17 ex 17-118, 17-119] | `stative-verbs-as-adjectives` | AP17 F73, F76 [V] |
| `locative-dey` | grammar | dey for where someone or something is (SUBJ + dey + PLACE), for being well (SUBJ + dey alone) and for existing; the same spelling as the progressive, told apart by position and tone | *dey* [V BBC; M UD 4,064] / *de* (locative), *dè* (progressive) [V AP17 ex 17-122, 17-214] | `copula-na-be` | AP17 F75, F76, ex 17-214 [V] |
| `negation-no-pcm` | grammar | no before the verb or marker for nearly every negative statement (SUBJ + no + VERB); the irrealis for comes before no; no be negates na; one negator, no do-support | *no* [M UD 1,843] / *no* [V AP17 ex 17-172] | `pronouns-pcm` | AP17 F100, F101 [V] |
| `progressive-habitual-dey` | grammar | dey before the verb for an action in progress and for habits; with a state verb it means becoming | *dey go, dey do* [M UD dey go 139] / *À dè wo̱sh plet* [V AP17 ex 17-70] | `bare-verb-reading-pcm` | AP17 F46, F47, F48, F52 [V] |
| `future-go` | grammar | go before the verb for what will happen or is intended; go dey for will be doing; no go for will not | *go, go dey, no go* [M UD: go dey 190, no go 237] / *gò* [V AP17 ex 17-25] | `progressive-habitual-dey` | AP17 F43, F44, ex 17-96 [V] |
| `questions-pcm` | grammar | Yes/no questions by rising intonation alone, with abi or shebi before the statement, or with abi as a tag after it; question words usually first: wetin (what), who, where, when, how, why, how much | *wetin, abi, shebi* [M UD: wetin 430, abi 55 (10 sentence-initial, 35 medial, 10 final), shebi 8; V BBC wetin] / *àbì, shèbí* [V AP17 ex 17-179, 17-233] | `no-inflection-pcm` | AP17 F12, F19, F103 [V] |
| `have-get` | grammar | get for possession (SUBJ + get + NOUN), e get for 'there is', no get for 'have not' and 'there is no' | *get, e get* [M UD e get 125] / *ge̱t, Ì ge̱t* [V AP17 ex 17-126, 17-98] | `pronouns-pcm`, `negation-no-pcm` | AP17 F64, F77, F78 [V] |
| `modals-wan-fit` | grammar | wan before a verb for want to or be about to; fit for can, be able and may; no fit for cannot | *wan, fit, no fit* [M UD: wan 382, fit 391] / *fit* [V AP17 ex 17-80] | `no-inflection-pcm` | AP17 F55, F97 [V]; UD [M] |
| `imperative-make-we` | grammar | The bare verb as a command, no plus verb for don't, make we for let's, softened with abeg (please); used to follow and pass on simple instructions | *make we, abeg* [M UD: make we 55, abeg 42] / *No go tawn; Mek yù go tawn* [V AP17 ex 17-82, 17-83] | `no-inflection-pcm`, `negation-no-pcm` | AP17 F56 [V] |
| `preposition-for-pcm` | grammar | for covers in, at, on and to (for house, for road, for Lagos); with, from and inside add precision; going to a place often needs no preposition | *for, from, with/wit, inside* [M UD: for 1,799, inside 304] / *fò̱r, frò̱m, wìt, insayd* [V AP17 ex 17-5, 17-132] | `no-inflection-pcm` | AP17 F4, F79, F80, F81 [V] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life; mostly English-derived, with a high-frequency layer from Portuguese (pikin, sabi) and Nigerian languages (wahala, oga) | *pikin, sabi, wahala, oga* [M UD: 117, 63, 48, 77] | — | CEFR; AP17 F109, F110 [V]; frequency list (to build) |
| `numbers-time` | vocabulary | Numbers, prices in naira and kobo, clock times and dates; ordinals with number one, number two as well as first, second, third | *naira* [M UD 96] / *no̱mba wo̱n* [V AP17 ex 17-56] | — | CEFR; AP17 F35 [V] |
| `family-vocab` | vocabulary | Family and extended kin; mama, papa, pikin, brother and sister used widely for non-relatives too | *mama, pikin* [M UD: 101, 117] | — | CEFR; [I] (verify address uses) |
| `food-drink-vocab` | vocabulary | Everyday Nigerian food and drink, the buka and the market; chop as eat and as food; tea for any hot drink | *chop, soup* [M UD: 126, 91] / *gàri, dòdó, àkàrá, ti* [V AP17 ex 17-224, 17-221, 17-218, 17-244] | — | CEFR; AP17 lexicon [V] |
| `home-vocab` | vocabulary | The house, the compound, rooms and everyday objects; NEPA or light for electricity supply (verify current usage) | — | — | CEFR; [I] (verify) |
| `colors-vocab` | vocabulary | The basic colour words, used like state verbs; green can cover blue for some speakers | *grin, blu* [V AP17 ex 17-200, 17-201] | — | CEFR; AP17 F116 [V] |
| `body-vocab` | vocabulary | Body parts and saying where it hurts; hand covers hand and arm; finger and toe are separate words; leg is said to cover leg and foot (to verify); the body part as the subject of pain | *hand, finga* [V AP17 ex 17-193, 17-195] | — | CEFR; AP17 F112 (hand/arm identity), F113 (finger/toe differentiated), F66 [V]; leg/foot [I] (verify) |
| `clothing-vocab` | vocabulary | Clothes, shoes, native wear and wrappers | — | — | CEFR; [I] |
| `weather-vocab` | vocabulary | Sun, heat, rain and harmattan; rain is said to fall (rain + dey + fall) | *Ren dè fò̱dó̱n* [V AP17 ex 17-99] | — | CEFR; AP17 F65 [V] |
| `places-town-vocab` | vocabulary | Market, junction, bus stop, park, church, mosque, school, hospital, office | — | — | CEFR; [I] |
| `directions-vocab` | vocabulary | Asking and giving simple directions with go, come, reach, enter, turn and junction landmarks | *reach, enter* [M UD: 134, 141] | `preposition-for-pcm` | CEFR; AP17 F79, F84 [V] |
| `jobs-vocab` | vocabulary | Naming common jobs and trades with na or be; oga for boss | *oga* [M UD 77] | `copula-na-be` | CEFR |
| `days-months-seasons` | vocabulary | Days, months, dates, and the rainy and dry (harmattan) seasons in place of four seasons | — | `numbers-time` | CEFR; [I] |
| `common-adjectives` | vocabulary | The most frequent describing words (big, small, fine, sweet, bad, plenty), with degree words after them or doubled for intensity | *small, plenty* [M UD: 212, 71] | `stative-verbs-as-adjectives` | CEFR; AP17 F8 [V] |
| `common-verbs` | vocabulary | The most frequent verbs, each with one form: go, come, get, make, know/sabi, see, talk/yarn, take, put, carry, give, chop, comot, waka | *carry, comot, chop, yarn, waka* [M UD: 313, 136, 126, 86, 57] | `no-inflection-pcm` | CEFR; UD [M] |
| `vowel-system-pcm` | pronunciation | Seven oral vowels with open and closed e and o written alike; full vowels in every syllable and no English schwa | — | — | W [V, secondary]; SNO guide [V]; AP17 F121, F123 [V] |
| `th-stopping-pcm` | pronunciation | No th sounds: English th corresponds to t and d (ting, dat, dis, dem); English th is heard in English-leaning speech and is never marked wrong | *dis, dat, ting* [M UD: 919, 990, 251] | `vowel-system-pcm` | AP17 F127 [V] |
| `final-consonants-pcm` | pronunciation | Final consonants are partly or fully dropped in most positions and come back before a vowel and before am or o; the grader accepts both | — | `vowel-system-pcm` | AP17 F119 [V] |
| `labial-velars-kp-gb` | pronunciation | The double-closure sounds kp and gb from Nigerian languages, in frequent words and in many ideophones, with the other consonants English lacks: the palatal nasal ny and prenasalised sounds in African-origin words | *kpai, gbege* [V BBC kpai; M UD gbege 5] / *kpákpá, kpàtàkpátá* [V AP17 ex 17-260, 17-220] | `vowel-system-pcm` | SNO guide (kp, gb digraphs) [V] |
| `everyday-spelling-pcm` | pronunciation | The English-based spelling of BBC News Pidgin, captions and chat: Okiri's display default; spellings vary (sey/say/se for the complementiser, make/meh, wan/wanna) and every common variant is accepted; de is kept apart from dey, because in speech transcripts de is the subject pronoun they | *dey, wey, wetin, pipo, afta, govment* [V BBC headlines today] | `vowel-system-pcm` | BBC [V]; UD README (English-based spelling of lexical words) [V] |
| `sno-spelling-layer` | pronunciation | The NLA's Standard Naijá Orthography (23 letters, digraphs ch gb kp sh zh, acute accent on high tone only where meaning needs it) shown as a pronunciation layer; accepted, never required | *bába vs baba* [V SNO guide] | `everyday-spelling-pcm` | SNO guide [V] |
| `alphabet-and-spelling-aloud` | pronunciation | English letter names in a Nigerian accent to spell a name, a street or a phone number aloud | — | `everyday-spelling-pcm` | CEFR; [I] |
| `question-intonation` | pronunciation | The final rise that alone, or after abi, turns a statement into a yes/no question | — | `questions-pcm` | AP17 F103 [V] |
| `introducing-yourself` | phrasing | Name, age, where you come from, where you dey stay, what you do, and family links to Nigeria | — | `copula-na-be`, `pronouns-pcm`, `greetings-politeness` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like or cannot stand, including the construction where the thing 'sweets' the person (THING + dey + sweet + PERSON) | *Màngo dè swit mì* [V AP17 ex 17-103] | `negation-no-pcm`, `pronouns-pcm`, `progressive-habitual-dey` | CEFR; AP17 F67 [V] |
| `everyday-transactions` | phrasing | Buying at a market stall or shop, asking how much, bargaining a little, and taking a bus, keke or okada | — | `numbers-time`, `questions-pcm`, `modals-wan-fit` | CEFR; [I] |
| `simple-online-posts` | phrasing | A short post, greeting or reaction in a comment thread or group chat in everyday spelling; forms are in English | — | `introducing-yourself`, `likes-and-dislikes` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, time, price or place from a sign (in English) or another person, in Naija; the reporting chunk dem sey is learned here whole, before sey is taught | — | `numbers-time`, `imperative-make-we` | CEFR (as French D9) |
| `greetings-politeness` | register | Greeting by time of day and greeting elders with respect, the peer greetings how far and how body, thanks, sorry and leave-taking; o softens and warms a greeting | *how far, how body* [M UD how far 8] / *haw bò̱di* [V AP17 ex 17-187] | — | AP17 F107 [V]; norms [I] (verify against Deuber 2005 and BBC News Pidgin usage; stays [I] until then) |
| `naija-and-english` | register | Naija is a full language spoken across Nigeria, a first language for millions and a second for most; English is the official language of school, government and most writing; speakers move between them | — | — | AP17 language description [V]; W [V] |

**Placement.** *(judgement)* Naija's core grammar is front-loaded because every first exchange needs it,
and because the spoken corpus says so: *dey*, *go*, *di*, *na*, *no*, *for*, *e*, *am* are all in the top
15 forms [M UD]. `object-clitic-am` is A1 for that reason (1,346 occurrences, rank 13). Three ways to
say "is" (*na/be* before nouns, nothing before describing words, *dey* for places) are taught together
because English speakers otherwise translate every "is" as *be*. English natives read much of the
vocabulary on sight, so A1 spends its room on grammar and sound. Two spelling concepts sit here
because the learner meets BBC-style spelling in the first clip; SNO is offered as the sound guide but
never required. Pronunciation is 8 of 48 and stays outside level-up (D8).

### A2: Waystage

Can-do statements: `can-do.md` §1, A2 (`cando.a2.*`).

- Grammar (20): `completive-don`, `anterior-bin`, `marker-combinations-pcm`, `negative-completive-never`, `negation-with-markers-pcm`, `negative-concord-pcm`, `sequential-con`, `emphatic-possessive-own`, `demonstratives-dis-dat`, `reflexive-self-body`, `comparative-pass`, `serial-verbs-pcm`, `obligation-must-suppose`, `make-subjunctive`, `time-clauses-wen`, `sentence-particles-o-sha`, `quantifiers-pcm`, `place-words-on-top-pcm`, `time-words-and-duration-pcm`, `complement-sey`.
- Vocabulary (8): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`.
- Pronunciation (2): `tone-and-pitch-pcm`, `stress-and-rhythm-pcm`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (3): `polite-requests`, `informal-messages`, `respect-and-address-terms`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `completive-don` | grammar | don before the verb for something completed or a new state reached (SUBJ + don + VERB or QUALITY); don dey for has started doing | *don, don dey* [M UD: don 813, don dey 119] / *do̱n* [V AP17 ex 17-72, 17-78] | `bare-verb-reading-pcm` | AP17 F43, F52 [V] |
| `anterior-bin` | grammar | bin (also been) before a verb or state for the past, especially a past before another past or a state that no longer holds | *bin* [M UD 87] / *bin* [V AP17 ex 17-8, 17-66] | `bare-verb-reading-pcm` | AP17 F45, F49 [V] |
| `marker-combinations-pcm` | grammar | bin dey (was doing), go dey (will be doing), don dey (has started doing), bin don (had done); markers keep a fixed order before the verb | *bin dey, go dey, don dey* [M UD: 25, 190, 119] / *À bìn dè wósh plét* [V AP17 ex 17-215] | `anterior-bin`, `progressive-habitual-dey`, `future-go`, `completive-don` | AP17 F44, ex 17-65, 17-67 [V] |
| `negative-completive-never` | grammar | never (spelled never or neva) replaces no + don: it means haven't yet or didn't, not only 'never'; the classic misreading for English speakers | *never, neva* [M UD never 73] / *ne̱va* [V AP17 ex 17-173] | `negation-no-pcm`, `completive-don` | AP17 F100, ex 17-72, 17-173 [V] |
| `negation-with-markers-pcm` | grammar | no dey (isn't doing, doesn't usually), no go (won't), no bin (didn't, wasn't); no comes before dey, go and bin, but after the irrealis for (for + no + bin + dey) | *no dey, no go* [M UD: 260, 237] / *Ìm no dè go tawn* [V AP17 ex 17-86] | `negation-no-pcm`, `progressive-habitual-dey`, `future-go` | AP17 F50 [V] |
| `negative-concord-pcm` | grammar | Negative words (nobody, nothing, anybody) keep no on the verb (SUBJ + no + VERB + anybody); this is the grammar, not an error | *Nobo̱di si mì; À no si e̱nibo̱di* [V AP17 ex 17-176, 17-175] | `negation-with-markers-pcm` | AP17 F102 [V] |
| `sequential-con` | grammar | con (also kon, come) before a verb moves a story on: then, and so, ended up; one of the most frequent words in spoken narrative | *con* [M UD 1,135] / *ko̱m* (realis) [V AP17 ex 17-87, 17-78] | `bare-verb-reading-pcm` | UD [M]; AP17 F44, F52 [V] |
| `emphatic-possessive-own` | grammar | my own, im own, una own for mine, his, yours; also for contrast (my own + na + THING) | *own* [M UD 162] / *ìm on* [V AP17 ex 17-59] | `possessive-before-noun-pcm` | AP17 F39 [V] |
| `demonstratives-dis-dat` | grammar | dis and dat before the noun for this and that (also these and those); dis one and dat one as pronouns | *dis, dat, dis one* [M UD: 919, 990] / *diswo̱n, datwo̱n* [V AP17 ex 17-50, 17-53] | `determiners-di-one` | AP17 F31, F32, F33 [V] |
| `reflexive-self-body` | grammar | Possessive plus self or body for reflexives (im self, im body), sef after a word for emphasis (even, -self), and each other | *sef* [M UD 165] / *ìm-sé̱f, ìm bò̱di, ìchó̱da* [V AP17 ex 17-151, 17-152, 17-154] | `pronouns-pcm`, `possessive-before-noun-pcm` | AP17 F87, F88, F89 [V] |
| `comparative-pass` | grammar | pass after the describing word for 'more than' (QUALITY + pass + STANDARD); pass all or pass everybody for the most; like, reach and the same for equality, and no reach for 'not as much as' (verify); too and too much for excess | *pass* [M UD 110], *too much* [M UD 20] / *À big pas yù* [V AP17 ex 17-62] | `stative-verbs-as-adjectives` | AP17 F41, F42 [V]; equality forms [I] (verify); 'pass' alone for 'too much' removed 9 Dec 2026 (no source) |
| `serial-verbs-pcm` | grammar | Two or more verbs with one subject: carry come (bring), carry go (take away), go buy, give in second place for the receiver, and follow + PERSON + VERB for 'with, along with' | *carry come, carry go* [M UD: 7, 6] / *Ìm kari nayf ko̱m* [V AP17 ex 17-145]; *follow* [M UD 95] | `no-inflection-pcm` | AP17 F84, F86, F70 (follow comitative) [V] |
| `obligation-must-suppose` | grammar | must for have to and suppose for should or be expected to; no suppose for shouldn't | *must, suppose* [M UD: 53, 72] | `modals-wan-fit` | UD [M]; [I] (verify suppose readings) |
| `make-subjunctive` | grammar | make (meh in some transcripts) before a clause for wishes, purpose and indirect commands (wan + make + CLAUSE; tell + PERSON + make + CLAUSE) | *make* [M UD 757; *meh* 191, AUX or SCONJ in 179] / *À want se mek dè̱m go tawn* [V AP17 ex 17-171] | `imperative-make-we` | AP17 F97, F98, ex 17-83 [V] |
| `time-clauses-wen` | grammar | when/wen, afta, before, till and since to join clauses about time | *afta* [V BBC]; *when* [M UD 328] | `anterior-bin` | [I] |
| `sentence-particles-o-sha` | grammar | Particles that carry warmth, insistence or doubt: o for emphasis and warmth, sha for 'anyway, though', sef for 'even', abi and shebi for 'right?', ehen for 'yes, go on' | *o, sha, sef, ehen* [M UD: 711, 72, 165, 118] / *o, shà, bà, kwà* [V AP17 F107, F104 comments] | `questions-pcm` | AP17 F104, F107 [V]; UD [M] |
| `quantifiers-pcm` | grammar | How much and how many: all, plenty, some, many, every, each, everybody, nobody, half, small (a little), how many and how much; plenty also works as a state verb after the subject (SUBJ + plenty); added 9 Dec 2026 | *all, some, everybody, plenty, many* [M UD: 367, 244, 109, 71, 81] | `determiners-di-one`, `numbers-time` | UD [M]; plenty as 'be plenty' AP17 F23 [V]; position of small [I] (verify) |
| `place-words-on-top-pcm` | grammar | Exact location with place words (on top, under, front, back, side, inside, middle, near), after for or on their own, with dey for where things are; added 9 Dec 2026 | *on top, inside, back, side* [M UD: 79, 304, 151, 54] | `preposition-for-pcm`, `locative-dey` | UD [M]; AP17 F79–F81 [V-doc rows above]; word order [I] (verify) |
| `time-words-and-duration-pcm` | grammar | When, how long and how often: now, now now (right away), today, tomorrow, yesterday, before (earlier, formerly), since, till, sometimes, always, and don tay (it has been a long time); added 9 Dec 2026 | *now now, since, till, don tay* [M UD: 28, 45, 38, 5] | `numbers-time`, `completive-don` | UD [M]; readings [I] (verify) |
| `complement-sey` | grammar | sey after say, tell, know, think, hear and want to introduce a clause, first learned as a chunk after say and tell; optional after know and think; the verb say and the complementiser sey are spelled apart in transcripts, and say or se for sey is accepted in learner writing; re-levelled from B1 on 9 Dec 2026 | *sey* [M UD 1,711, all SCONJ: mark 1,067, discourse or quotative 258] / *se* [V AP17 ex 17-165, 17-167] | — | AP17 F95, F96, F98 [V]; UD [M] |
| `shopping-money-vocab` | vocabulary | Markets, prices in naira, change, transfers and POS, phone credit and data | — | `numbers-time` | CEFR; [I] |
| `travel-transport-vocab` | vocabulary | Danfo, keke, okada, park, go-slow (traffic jam), travelling between cities and to the village | — | `directions-vocab` | CEFR; [I] (verify terms per city) |
| `health-vocab` | vocabulary | Symptoms, the clinic, chemist and hospital; the body part as the subject (BODY PART + dey + pain + PERSON) | *(Mà) he̱d dè pen mì* [V AP17 ex 17-101] | `body-vocab` | CEFR; AP17 F66 [V] |
| `daily-routine-vocab` | vocabulary | Daily activities, chores, work and the order of the day | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football and the Super Eagles, music, owambe parties, church and community events | — | — | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character, including Naija words for attitude, cleverness and cunning | *yabas, jìbìtí, kòni* [V AP17 ex 17-242, 17-246, 17-258] | `common-adjectives` | CEFR; AP17 lexicon [V] |
| `feelings-vocab` | vocabulary | Emotions and states; the feeling as subject (fear + dey + do + PERSON) or the experiencer as subject (PERSON + dey + fear) | *Fyar dè du mì; À dè yar* [V AP17 ex 17-105, 17-104] | — | CEFR; AP17 F68 [V] |
| `nature-and-animals-vocab` | vocabulary | Farms, rivers, bush and animals; man and woman before an animal for male and female | *man got, wuman got* [V AP17 ex 17-202, 17-203] | — | CEFR; AP17 F117 [V] |
| `tone-and-pitch-pcm` | pronunciation | Words carry a high or low pitch that can change meaning (sister vs nurse, the two dey) and mark pronoun emphasis; heard and imitated, scored only coarsely | *sista vs sìsta; de vs dè* [V AP17 ex 17-213, 17-214] | `vowel-system-pcm` | AP17 F120 [V]; W (two tones, contested) [V] |
| `stress-and-rhythm-pcm` | pronunciation | Full vowels in unstressed syllables give an even rhythm; phrasal stress interacts with tone to give falling and rising contours | — | `vowel-system-pcm` | AP17 F120 comment [V] |
| `everyday-connectors` | phrasing | and, but, or (also abi), because, so, den (then) and also, to join simple sentences | *so, because* [M UD: 1,186, 385]; *abi* as 'or' [M UD: 25 of 55 tagged CCONJ cc] | — | CEFR; abi 'or' reading [I] (verify) |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining and fixing a time and place | — | `future-go`, `modals-wan-fit` | CEFR |
| `online-transactions` | phrasing | Ordering and paying online and by transfer; forms and receipts are in English | — | `shopping-money-vocab` | CEFR; [I] |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice (usually in English), voice note or announcement, in Naija | — | `everyday-connectors`, `complement-sey` | CEFR |
| `group-task-language` | phrasing | Asking what others think and making suggestions in a simple shared task (make we + VERB; wetin + you + think) | — | `modals-wan-fit` | CEFR |
| `polite-requests` | register | Asking politely with abeg, please, you fit, and asking permission; abeg is polite among equals but is still not deference to an elder | *abeg* [M UD 42] | `modals-wan-fit`, `greetings-politeness` | [I] (verify) |
| `informal-messages` | register | Chat and social-media Naija: free spelling, abbreviations, mixing with English and emoji conventions | — | `everyday-connectors`, `everyday-spelling-pcm` | [I] |
| `respect-and-address-terms` | register | oga, madam, sir, aunty, uncle, mama, baba, bros and sisi; pronouns carry no politeness, so respect comes from titles, kin words and greeting form | *oga* [M UD 77]; *àgbà* [V AP17 ex 17-261] | `greetings-politeness`, `family-vocab` | AP17 F18 [V]; titles [I] |

**Placement.** *(judgement)* The marker system is A2's spine: *don*, *bin*, their combinations,
*never* for "haven't yet" (a classic misreading for English speakers, so it is taught explicitly), and
negation with the markers. `sequential-con` is placed at A2, earlier than its grammar books would
suggest, because it is the 16th most frequent spoken form [M UD] and the backbone of every story a
learner hears. `sentence-particles-o-sha` is also A2: *o* alone is in the top 40 forms [M UD] and
carries tone of voice that a learner must read from the first skit. `tone-and-pitch-pcm` is placed
here for listening, with coarse scoring only (pronunciation notes below).
The three A2 grammar concepts added on 9 December 2026 (`quantifiers-pcm`, `place-words-on-top-pcm`,
`time-words-and-duration-pcm`) fill checklist gaps G14–G16: *all* (367), *on top* (79) and *now now*
(28) are frequent in the spoken corpus [M UD], and A2 stories and directions need them.
`complement-sey` moved here from B1 on 9 December 2026: *sey* (1,711 tokens, all complementiser or
quotative [M UD]) is among the ten most frequent spoken forms, and the A1 relay chunk *dem sey* is
analysed here. Full reported speech stays at B1.

### B1: Threshold

Can-do statements: `can-do.md` §1, B1 (`cando.b1.*`). **Setting adaptation:** a Wazobia FM call-in,
a comment thread under a skit, a family gathering with relatives from different states and from
abroad.

- Grammar (10): `relative-clauses-wey`, `focus-na-cleft`, `reported-speech-pcm`, `irrealis-for-conditional`, `if-clauses-pcm`, `causative-make`, `passive-dem-impersonal`, `reduplication-pcm`, `take-instrument-chains`, `naim-sequencing`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `word-origins-pcm`, `culture-and-ceremony-vocab-pcm`.
- Pronunciation (2): `connected-speech-pcm`, `continuum-pronunciation-pcm`.
- Phrasing (12): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `interjections-and-clicks-pcm`.
- Register (4): `formal-register`, `continuum-shifting-pcm`, `regional-variety-recognition`, `local-language-insertions`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-wey` | grammar | wey after the noun for who, which and that, followed either directly by the verb or marker or by a resumptive pronoun (deeper and Port Harcourt speech); both are accepted (NOUN + wey + VERB; NOUN + wey + PRONOUN + VERB) | *wey* [V BBC; M UD 1,501; next token PRON 709, AUX or VERB 589] / *we̱* [V AP17 ex 17-157 (resumptive), 17-158 (gap)] | `determiners-di-one` | AP17 F92 (resumptive 90%, gap 10% in the Port Harcourt lect), F93, F94 [V] |
| `focus-na-cleft` | grammar | na before a word or phrase to put it in focus (it's X who, it's X that); na im (naim) for 'that's the one, that's when'; na so for 'that's how it is' | *na im/naim, na so* [M UD: na im 279, naim 147, na so 202] / *Nà mà fada we̱ byud dì haws* [V AP17 ex 17-180] | `copula-na-be`, `relative-clauses-wey` | AP17 F104 [V]; UD [M] |
| `reported-speech-pcm` | grammar | Reporting statements with sey, questions with if, and commands with make; markers chosen from the speaker's viewpoint | — | `complement-sey` | AP17 F95, F98 [V]; backshift [I] (verify) |
| `irrealis-for-conditional` | grammar | for before the verb (often with bin or don) for what would or should have happened (SUBJ + for + VERB; SUBJ + for + don + VERB); for comes before no | *for* [I as modal] / *À fò̱ no bin dè go* [V AP17 ex 17-73, 17-65] | `marker-combinations-pcm` | AP17 F44 comment, ex 17-65, 17-73 [V] |
| `if-clauses-pcm` | grammar | Real and unreal conditions with if and if to say, with for in the result clause of an unreal condition | *if, if to say* [M UD: if 720, if to 7] | `future-go` | UD [M]; rule [I] (verify) |
| `causative-make` | grammar | make plus a person plus a verb for causing or letting; wetin make for why | *wetin make* [M UD 6] | `make-subjunctive` | [I] (verify) |
| `passive-dem-impersonal` | grammar | No passive form: impersonal dem as subject (dem + VERB + am for 'he or she was ...') and the patient as subject with a plain verb | *Dem kpai...* [V BBC headline] | `pronouns-pcm` | AP17 F90 (no passive construction) [V] |
| `reduplication-pcm` | grammar | Repeating a word for intensity, plurality, distribution or a new word class (small small, quick quick, tre tre 'three each', waka waka) | *small small* [M UD 42] / *got got; tre tre pìkín* [V AP17 ex 17-34, 17-54] | `common-adjectives` | AP17 F26, F34 [V] |
| `take-instrument-chains` | grammar | take plus an object before the main verb for the instrument or the moved thing (take + TOOL + VERB + OBJECT); with as the alternative; follow + PERSON + VERB is the 'together with' chain | *À tek nayf ko̱t nyam* [V AP17 ex 17-106] | `serial-verbs-pcm` | AP17 F69, F70 (take instrumental vs follow comitative), F85 [V] |
| `naim-sequencing` | grammar | naim (from na im) and den to sequence events and mark the turning point of a story, alongside con | *naim, den* [M UD: 147, 184] | `focus-na-cleft`, `sequential-con` | UD [M]; function [I] (verify) |
| `work-and-study-vocab` | vocabulary | Work, school, WAEC and JAMB exams, hustle and business | — | `jobs-vocab` | CEFR; [I] |
| `technology-internet-vocab` | vocabulary | Phones, data, network, apps, posting and going viral | — | — | CEFR |
| `housing-vocab` | vocabulary | Renting, landlords, compounds, land and building a house | — | `home-vocab` | CEFR; [I] |
| `everyday-admin-vocab` | vocabulary | Offices, IDs, forms and banks, all in English; talking about them in Naija | — | — | CEFR |
| `false-friends` | vocabulary | English-looking words with Naija meanings or ranges (hand and leg, hear for any sense, carry, tea, sister for nurse) | *hyar* [V AP17 F115, ex 17-198] | `everyday-vocab` | CEFR; AP17 F112, F115 [V]; others [I] (verify) |
| `word-origins-pcm` | vocabulary | English as the main source, Portuguese (pikin, sabi), and Yoruba, Igbo, Hausa, Edo and Efik words; what they say about history and trade | *pìkín, sàbi* [V AP17 F109, F110] | `everyday-vocab` | AP17 F109, F110, contributing languages [V] |
| `culture-and-ceremony-vocab-pcm` | vocabulary | Culture-bound words of Nigerian life: naming ceremonies, traditional and church weddings, burials, parties and party cloth, church and mosque, the village and hometown, and the titles that go with them; added 9 Dec 2026 | *church, village* [M UD: 49, 30] | `family-vocab`, `respect-and-address-terms` | CEFR; terms such as owambe and aso-ebi [I] (verify) |
| `connected-speech-pcm` | pronunciation | How pronouns, markers and particles shorten and fuse at normal speed (a for I, e for im, naim), and how everyday spelling writes them | — | `stress-and-rhythm-pcm`, `final-consonants-pcm` | AP17 F17, F119 [V]; [I] |
| `continuum-pronunciation-pcm` | pronunciation | The same word said the Naija way and the English-leaning way (vowels, th, final consonants); hearing both and choosing the Naija one | — | `vowel-system-pcm`, `th-stopping-pcm` | AP17 language description [V]; [I] |
| `spoken-fillers` | phrasing | Fillers and tags of everyday talk (ehn, as in, you know, abi, so) | *ehn, as in* [M UD: 362, 43] | — | CEFR; UD [M] |
| `idioms` | phrasing | Frequent everyday idioms and set phrases, taught from real clips, never invented | — | — | CEFR; [I] |
| `sequencing-a-story` | phrasing | Telling events in order with con, den, afta and naim | — | `anterior-bin`, `time-clauses-wen`, `sequential-con` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions (tink + sey + CLAUSE; wetin + you + tink) | *tink* [M UD 36] | `complement-sey` | CEFR |
| `cause-and-consequence` | phrasing | because, so, na why, dat na why | — | `everyday-connectors` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a wahala and complaining firmly but politely | *wahala* [V BBC; M UD 48] | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Plans, wishes and ambitions, including hustle and japa talk (verify japa usage) | — | `future-go`, `modals-wan-fit` | CEFR; [I] |
| `online-comments-and-replies` | phrasing | Comment-thread Naija: reacting, agreeing, disagreeing and joking | — | `informal-messages` | CEFR; [I] |
| `summarising-a-short-text` | phrasing | Retelling a short English news item or post in Naija, as BBC News Pidgin does | — | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Checking and confirming (abi as a tag; short check-backs built on get and talk) and asking someone to repeat | — | `questions-pcm` | CEFR |
| `informal-go-between` | phrasing | Relaying between a Naija speaker and someone who speaks only English or another language | — | `relaying-the-main-point` | CEFR |
| `interjections-and-clicks-pcm` | phrasing | na wa, chai, haba, kai, ehen, A'a, an alveolar click meaning no, and the teeth-sucking click for disapproval; when they are friendly and when rude; skits in the feed from A2 on use them, so the A2 feed carries a content-strength label | *Nà wa o!, Chay!, Kay!, Ehen!, A'a!* [V AP17 ex 17-268, 17-227, 17-223, 17-250, 17-225]; alveolar click 'no' [V AP17 ex 17-189] | — | AP17 F108 [V] |
| `formal-register` | register | Formal situations mostly switch to Nigerian English; formal Naija exists in BBC News Pidgin, Wazobia FM news, public-health campaigns and the Pidgin Bible | — | `naija-and-english` | BBC [V]; W [V]; [I] |
| `continuum-shifting-pcm` | register | Natural switching between Naija and Nigerian English inside a conversation, and what each switch signals; English is never a mistake | — | `naija-and-english` | W (acrolect and decreolisation) [V]; [I] |
| `regional-variety-recognition` | register | Warri and Sapele (the deepest), Port Harcourt, Lagos (Yoruba-coloured), Onitsha and the East (Igbo-coloured), and Northern Naija; all are accepted in production. Recognition only. | — | `continuum-pronunciation-pcm` | W (dialects) [V]; AP17 language description [V] |
| `local-language-insertions` | register | Words and phrases from Nigerian languages used inside Naija (oya, abi, jare, wahala, nna, wetin dey); recognised everywhere, produced where a native would | *oya, wahala* [M UD: 31, 48] | `naija-and-english` | UD [M]; origins [I] (verify each) |

**Placement.** *(judgement)* B1 adds clause-building: *wey* relatives, *na* focus and *naim*, reported
speech (built on A2 *sey*), *for* conditionals and the instrument chain with *take*. `focus-na-cleft` is B1 rather
than B2 because *na im* (279) and *na so* (202) are frequent spoken chunks [M UD]; the verb-copy cleft
waits for B2. The continuum and Nigerian-language insertions are named here so that learners stop
treating English or Yoruba words as "mistakes" in clips.

### B2: Vantage

Can-do statements: `can-do.md` §1, B2 (`cando.b2.*`). **Setting adaptation:** news in Naija is real
here, unlike Patwa: BBC News Pidgin publishes daily text and video in Naija [V BBC], and Wazobia FM
broadcasts in it [I].

- Grammar (5): `predicate-cleft-pcm`, `full-marker-system-pcm`, `topic-and-dislocation-pcm`, `deep-naija-recognition`, `reference-and-ellipsis-pcm`.
- Vocabulary (8): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `ideophones-pcm`, `afrobeats-and-street-lexicon`.
- Pronunciation (1): `fast-speech-reductions-pcm`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `naija-in-media-and-politics`, `code-switching-for-effect`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `predicate-cleft-pcm` | grammar | A verb fronted after na with a copy left in the clause, for emphasis on the action (na + VERB + wey + SUBJ + VERB) | *Nà wàka we̱ à wàka* [V AP17 ex 17-184] | `focus-na-cleft` | AP17 F105 [V] |
| `full-marker-system-pcm` | grammar | All marker combinations and their readings, including for + bin + don + dey chains and completive finish after the verb | *finish* [M UD 98] / *À gò do̱n ko̱m cho̱p dì nyam finish* [V AP17 ex 17-64] | `marker-combinations-pcm`, `irrealis-for-conditional`, `negative-completive-never` | AP17 F44, F49, ex 17-64, 17-65 [V] |
| `topic-and-dislocation-pcm` | grammar | Putting a topic first and picking it up with a pronoun (TOPIC + PRONOUN + CLAUSE), very frequent in spoken argument | *Mi à sàbi yù* [V AP17 ex 17-19] | `focus-na-cleft` | AP17 F17 [V]; UD macrosyntax (dislocation marked) [V] |
| `deep-naija-recognition` | grammar | Forms of first-language Naija from Warri, Sapele and Port Harcourt (the completives kpakpa and taya, ideophone-rich speech, deeper sound forms; kom/con itself is the mainstream marker of sequential-con) heard in Delta comedy and storytelling. Recognition only. | *kpákpá* [V AP17 ex 17-260]; completives *finish, taya, kpákpá* [V AP17 F100] | `full-marker-system-pcm` | AP17 language description, F100 [V]; kom = con [V AP17 F44, F52, ex 17-87] |
| `reference-and-ellipsis-pcm` | grammar | Keeping track of people and things across sentences: resumptive e and am, dat one and di one wey for 'the one', na so and so as pro-forms, short answers without the verb, and too versus also; added 9 Dec 2026 | *dat one, na so, too, di one* [M UD: 150, 202, 146, 53] | `topic-and-dislocation-pcm`, `demonstratives-dis-dat` | UD [M]; functions [I] (verify) |
| `news-and-media-vocab` | vocabulary | News words as used by BBC News Pidgin and Wazobia FM | *govment* [V BBC] | — | BBC [V]; CEFR |
| `society-politics-vocab` | vocabulary | Elections, states and zones, parties, security and community | — | — | CEFR; BBC [V] |
| `business-and-economy-vocab` | vocabulary | Prices, fuel, exchange rate, salaries, small business and the hustle economy | — | — | CEFR; [I] |
| `science-environment-vocab` | vocabulary | Health campaigns, flooding, oil and the Delta, farming | — | — | CEFR; [I] |
| `arts-culture-vocab` | vocabulary | Afrobeats, Afrobeat, highlife, fuji, Nollywood, comedy skits and festivals | — | — | CEFR; [I] |
| `word-building` | vocabulary | Compounds, reduplication and suffixes (wok, woka), and the high-tone compounds for indefinites (somebody, sometin) | *wok, woka* [V SNO guide]; *so̱mbo̱di* [V AP17 ex 17-26] | `everyday-vocab` | SNO guide [V]; AP17 F21, F26 [V] |
| `ideophones-pcm` | vocabulary | Sound-symbolic words for manner, intensity and completeness (kpatakpata 'completely', zawai 'sharply'), mostly from Nigerian languages | *kpàtàkpátá, zàwáy, nyàfùnyáfú* [V AP17 ex 17-220, 17-232, 17-229] | `reduplication-pcm` | AP17 F26 comment, lexicon [V] |
| `afrobeats-and-street-lexicon` | vocabulary | Words and phrases of Afrobeats, street-pop and skit culture, through the content filter; attested forms only. Recognition only. | — | `idioms` | [I] |
| `fast-speech-reductions-pcm` | pronunciation | Fast, overlapping talk in skits, call-ins and vox pops; what drops out and what never does | — | `connected-speech-pcm` | AP17 F119 [V]; [I] |
| `argument-connectors` | phrasing | Linking points in an argument | — | `cause-and-consequence` | CEFR |
| `concession-and-opposition` | phrasing | Even so, still, all the same, sha | — | `argument-connectors` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting others in and building on their ideas | — | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with e be like, fit, maybe and small | *Ì bí làyk se* [V AP17 ex 17-97] | `obligation-must-suppose` | CEFR; AP17 F63 [V] |
| `online-collaboration` | phrasing | Working with several people online and handling disagreement | — | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without giving offence | — | `expressing-opinion` | CEFR |
| `reformulating` | phrasing | Saying it another way when not understood (as in) | — | — | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on a detailed argument from an English source in Naija | — | `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Opening, developing and closing an argument | — | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Frequent verb and noun pairings (take, make, carry, give, put) | — | `common-verbs` | CEFR |
| `professional-writing-register` | register | Where professional writing is in English, and where Naija now appears (BBC News Pidgin, advertising, public campaigns) | — | `formal-register` | BBC [V]; [I] |
| `naija-in-media-and-politics` | register | BBC News Pidgin (since 2017), Wazobia FM, adverts and campaign speech in Naija | — | `continuum-shifting-pcm` | W (BBC News Pidgin 2017) [V]; BBC [V]; Wazobia FM site [V reachable] |
| `code-switching-for-effect` | register | Switching to Naija or to English for emphasis, humour, authority or closeness | — | `continuum-shifting-pcm` | [I] |

**Placement.** *(judgement)* Grammar is nearly complete by B2: verb-copy focus (AP17 F105) [V], the
full marker system and topic-first structure. `deep-naija-recognition` and
`afrobeats-and-street-lexicon` are recognition only. `ideophones-pcm` is B2 vocabulary because
ideophones are rare in the spoken corpus (*kpatakpata* 0 in UD [M]) but frequent in comedy and
storytelling [I]. `reference-and-ellipsis-pcm` (added 9 December 2026, G28) is B2 because tracking
*dat one*, *na so* and resumptive *e*/*am* across turns is what fast argument and call-ins demand.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-do statements: `can-do.md` §1, C1 (`cando.c1.*`).

- Grammar (2): `aspect-nuance-pcm`, `stance-particles-nuance`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `lagos-street-slang`.
- Pronunciation (2): `expressive-intonation`, `sung-and-chanted-naija`.
- Phrasing (10): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`, `yabis-and-banter`.
- Register (5): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `religious-register-pcm`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `aspect-nuance-pcm` | grammar | Inchoative readings of dey and don, aspect changes inside verb chains, and the factative default in discourse | *Im do̱n go tawn dè bay nyam* [V AP17 ex 17-79] | `full-marker-system-pcm` | AP17 F51, F52, F53 [V] |
| `stance-particles-nuance` | grammar | Fine stance distinctions between o, sha, ba, kwa, naw, sef and abi; vocative o after a name; particles in clefts | *Àdé (o), haw bò̱di?* [V AP17 ex 17-187] | `sentence-particles-o-sha`, `spoken-fillers` | AP17 F104, F107 [V]; [I] |
| `academic-lexicon` | vocabulary | Academic and technical Naija as used by Naija Wikipedia, NLA writing and science outreach | — | — | pcm Wikipedia (1,743 articles) [V]; [I] |
| `proverbs-and-references` | vocabulary | Proverbs and cultural references, attested only, many translated from Nigerian languages | — | `idioms` | CEFR; [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms (talk, yarn, tok; know, sabi) | *talk, yarn* [M UD: 362, 86] | — | CEFR |
| `lagos-street-slang` | vocabulary | Fast-changing slang of Lagos streets, skits and social media; attested forms only. Recognition only. | — | `afrobeats-and-street-lexicon` | [I] |
| `expressive-intonation` | pronunciation | Pitch and stress for emphasis, irony and emotion, layered on lexical pitch | — | `tone-and-pitch-pcm` | CEFR; AP17 F120 [V] |
| `sung-and-chanted-naija` | pronunciation | Following Naija in Afrobeats, Fela's Afrobeat and street-pop, where melody reshapes word pitch and length. Recognition only. | — | `fast-speech-reductions-pcm` | [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating at length | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining Nigerian references to outsiders without caricature | — | — | CEFR |
| `idiomatic-fluency` | phrasing | Idioms used naturally in real time | — | `idioms` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony | — | — | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group discussion | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story the Naija way, with con, naim, ideophones and audience particles | — | `sequencing-a-story` | CEFR; [I] |
| `synthesis-of-sources` | phrasing | Combining several sources into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Jokes, punning and skit humour | — | — | CEFR |
| `written-cohesion` | phrasing | Linking longer written Naija text | — | — | CEFR |
| `yabis-and-banter` | phrasing | Teasing, roasting and verbal sparring (yabis): recognising play against real insult, and responding in kind | — | `interjections-and-clicks-pcm` | [I] (verify term and norms) |
| `register-switching` | register | Moving smoothly between Naija, Nigerian English and local-language insertions to suit the listener | — | `code-switching-for-effect` | CEFR |
| `online-tone-and-register` | register | Tone in comments and chats, where Naija signals warmth, humour or anger | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | The strength and social weight of insults and swear words in skits and lyrics; recognised, never taught for use. Recognition only. | — | — | CEFR; [I] |
| `literary-and-journalistic-register` | register | Naija in BBC News Pidgin features, poetry, fiction (from Ken Saro-Wiwa's Sozaboy on) and Nollywood scripts | — | — | BBC [V]; Sozaboy [I] |
| `religious-register-pcm` | register | Sermons, prayers and the Pidgin Bible: a large, distinctive register heard in many clips | *pidginbible.com* [M FW2: 166 documents] | `formal-register` | FW2 [M]; [I] |

**Placement.** *(judgement)* C1 is carried by phrasing and register: proverbs, banter (`yabis-and-banter`),
fine particle stance, sung Naija and the religious register, which is large in Nigerian media (the
Pidgin Bible site alone is 166 FineWeb-2 documents [M FW2]). `lagos-street-slang` is recognition only
and generated items may use attested forms only. `strong-language-awareness` is recognition only in
practice.

### C2: Mastery

Can-do statements: `can-do.md` §1, C2 (`cando.c2.*`).

- Grammar (1): `deep-naija-production`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `language-status-and-standardisation`.

| Id | Category | What it covers | Forms (everyday / APiCS phonemic) | Prerequisites | Source |
|---|---|---|---|---|---|
| `deep-naija-production` | grammar | Using first-language Delta forms deliberately, for storytelling, closeness or effect, with control | — | `deep-naija-recognition` | AP17 [V]; (judgement) |
| `connotation-and-nuance` | vocabulary | The social and emotional weight of words | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Older and literary words, Fela's lyrics, Sozaboy and Delta storytelling | — | `literary-and-journalistic-register` | CEFR; [I] |
| `prosody-for-precision` | pronunciation | Fine control of pitch and rhythm for meaning | — | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Every regional and diaspora accent at full speed, including Cameroonian and Ghanaian Pidgin for recognition. Recognition only. | — | `regional-variety-recognition` | CEFR; AP languages 16, 18 [V exist] |
| `allusion-and-wordplay` | phrasing | Lyrics, skits, sayings and political catch-phrases alluded to in passing | — | `wordplay-and-humour` | CEFR |
| `building-consensus` | phrasing | Guiding a group to agreement | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Slant, register and irony in a text, skit or lyric | — | — | CEFR |
| `fine-modification` | phrasing | Precise shades of meaning | — | `hedging-and-nuance` | CEFR |
| `genre-conventions` | phrasing | Conventions of song, skit, sermon, news and column | — | — | CEFR |
| `managing-online-friction` | phrasing | Handling hostility and misunderstanding online | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring smoothly around a difficulty while keeping full control of markers, clefts and reference | — | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What deep, middle and English-like speech, and regional colour, say about the speaker | — | `register-switching` | CEFR; W [V] |
| `institutional-and-diplomatic-register` | register | Institutional language, mostly English, and its Naija equivalents in public communication | — | `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Nigerians of different regions and languages, the diaspora and outsiders | — | `explaining-cultural-references` | CEFR |
| `language-status-and-standardisation` | register | The debate over official status, the NLA orthography and Naija in education, argued from several sides | — | `naija-in-media-and-politics` | W [V]; SNO guide [V] |

**Placement.** *(judgement)* C2 is the only level that asks for deliberate production of deep Delta
forms, and the level that treats the status and standardisation debate as material to argue from
several sides.

---

## Vocabulary targets per level

**One measured coverage curve exists** for spoken Naija (UD Naija-NSC, 101,088 words, 4,709 word
types): top 100 forms 66.8%, top 500 86.8%, top 1,000 92.5%, top 2,000 96.6% [M UD]. It is a small,
single-project corpus of monologues and a few dialogues, so treat it as an upper bound for
conversation, as Lingala's WAXAL curve was (`lingala-frequency.md` §3.2). The per-level targets above
are planning numbers *(judgement)*.

- **Word forms are almost lemmas.** No inflection; the folds needed are spelling variants (BBC ↔ SNO ↔
  transcript conventions: *sey/say*, *pipo/people/pipul*, *dey/de*), pronoun forms (*I/a*, *im/e*), the
  object clitic *am*, and the English *-s*, *-ing* and *-ed* that English-leaning speech adds.
- **The English-cognate effect.** For English natives most receptive vocabulary is recognisable once
  the sound correspondences (`th-stopping-pcm`, `final-consonants-pcm`, `vowel-system-pcm`) are known.
  Recognition will inflate level estimates, so receptive and productive mastery are tracked separately
  *(judgement)*, and `false-friends` is the counterweight.
- **What Naija adds that English does not have** is small in count and high in frequency: the
  function words (*dey, don, bin, wey, na, sey, con, am, una, abi, sef, sha, o*) and a few hundred
  Naija-only words (*pikin, sabi, wahala, oga, comot, chop, waka, yarn, oya*). These are front-loaded at
  A1–A2 even where an English cognate exists, because they carry the identity of the language.
- **Corpora** (`docs/languages/pcm.md` §2 has URLs and licences): UD Naija-NSC first (spoken, CC BY-SA),
  then the clip pool's corrected captions, Common Voice `pcm` transcripts (13 validated hours [V]; CC0 [I]),
  BBC News Pidgin text (counted only), FineWeb-2 `pcm_Latn` (measured above; Bible and spam excluded),
  and Naija Wikipedia (1,743 articles [V]).

---

## Pronunciation inventory notes (for the pronunciation card)

- **Vowels** (`vowel-system-pcm`): seven oral vowels [V W], written with five letters in SNO, where *e*
  and *o* each cover two qualities [V SNO]. APiCS codes four vowel heights and no schwa [V AP17 F121,
  F123]; nasal vowels are only minor allophones [V AP17 F122], unlike Patwa.
- **Consonants:** no interdental fricatives [V AP17 F127] (`th-stopping-pcm`); labial-velar *kp* and *gb*
  [V SNO digraphs] (`labial-velars-kp-gb`); [ɲ] as a major allophone (*nyash*, *nyam*) [V AP17 F128];
  prenasalised segments exist [V AP17 F129]; *h* present [V AP17 F130], so no Patwa-style *h* variation.
  Codas are "partially or completely deleted in most environments" and resurface before vowels, *-am*
  and *o* [V AP17 F119] (`final-consonants-pcm`).
- **Tone** (`tone-and-pitch-pcm`): APiCS describes a simple two-tone system used for lexical and
  grammatical distinctions, with contour tones from the interaction of tone and phrasal stress; words
  from African languages are specified for tone on every syllable [V AP17 F120]. Minimal pairs: *sista*
  "sister" vs *sìsta* "nurse"; locative *de* vs progressive *dè* [V AP17 ex 17-213, 17-214]. Other
  linguists argue for pitch accent [V W]. Most writing marks no tone [V W]; SNO marks only contrastive
  high tones [V SNO].
- **What can be scored.** From a transcript alone: nothing phonetic. With forced alignment (Omnilingual
  or MMS `pcm`, `docs/languages/pcm.md` §4): gross vowel identity, *kp*/*gb* against *k*/*b*, *th*
  produced where Naija has *t*/*d* (a marker of English-leaning speech, **shown, never scored as an
  error**), and coda deletion (never an error). **Pitch:** an F0 contour check on taught minimal pairs and
  on the final rise of `question-intonation` only; no general tone score until rated tone data exist.
  As for Patwa, the card scores against a **set of accepted realisations** (Naija, regional, English-like)
  and shows which one the learner produced *(judgement)*. Pronunciation concepts stay outside level-up
  (D8).

---

## Contrast notes per native language

Notes on concepts, not new concepts; keyed to ids.

### en (English), including heritage learners — central

- `bare-verb-reading-pcm`: an unmarked action verb is past (SUBJ + VERB with no marker = "went"; AP17 ex 17-75); English speakers
  read it as present.
- `negative-completive-never`: *never* means "haven't yet, didn't", not only "never"; the most
  frequent misreading *(judgement)*.
- `object-clitic-am`: *am* is "him, her, it", not "I am".
- `copula-na-be`, `stative-verbs-as-adjectives`, `locative-dey`: three ways to say "is" against English's
  one, and *dey* also means "-ing".
- `negative-concord-pcm`: double negation is the grammar; English schooling taught learners to "correct" it.
- `false-friends`: *hear* for any sense, *hand* and *leg*, *carry*, *sister* (nurse), *tea*.
- `th-stopping-pcm`, `final-consonants-pcm`: Naija phonology, not "lazy English"; content must say so.
- **Heritage learners:** strong listening and `greetings-politeness`; gaps in the marker system in
  production and in confident speaking; many carry the "speak proper English" stigma from school. Place by
  level check; Kiri's tone is encouraging, and corrections favour "here is how your aunty would say it"
  over "wrong" *(judgement)*.

### es (Spanish)

- `no-inflection-pcm`: no conjugation or gender; Spanish natives over-mark.
- `vowel-system-pcm`: Spanish's five vowels transfer well; the open/closed *e* and *o* contrast is new.
- `th-stopping-pcm`: easy, a positive transfer.
- `everyday-vocab`: the English-cognate route is weaker; teach sound correspondences early.
- `word-origins-pcm`: *sabi* and *pikin* are Portuguese-derived and recognisable via *saber*/*pequeño* [V
  AP17 F109, F110 for the etyma; Spanish link I].

### zh-Hans (Mandarin)

- `no-inflection-pcm`, `bare-verb-reading-pcm`, `completive-don`: separate aspect words and a completive
  marker (like 了) transfer well.
- `stative-verbs-as-adjectives`: Mandarin adjectives also need no copula; positive transfer.
- `serial-verbs-pcm`, `take-instrument-chains`: Mandarin serial verbs and 把/用 constructions transfer well.
- `tone-and-pitch-pcm`: Naija pitch is far lighter than Mandarin tone; learners must not over-tone every
  syllable.

### hi (Hindi)

- `determiners-di-one`: no articles in Hindi; *di* and *one* are new, but optional.
- word order: Naija is SVO with prepositions (90%) [V AP17 F1, F4]; Hindi is SOV with postpositions.
- `respect-and-address-terms`: no pronoun politeness (Hindi has *tu/tum/aap*); respect comes from titles
  and greeting form [V AP17 F18].
- `th-stopping-pcm`: Hindi dental stops make Naija *t*/*d* easy.

### pt-BR (Brazilian Portuguese)

- `word-origins-pcm`: *sabi* (saber) and *pikin* (pequeno) are Portuguese-derived [V AP17 F109, F110], a
  memorable bridge.
- `no-inflection-pcm`: no conjugation; Portuguese natives over-mark.
- `vowel-system-pcm`: Portuguese open/closed *e* and *o* transfer well.

### fr (French)

- `no-inflection-pcm`: the same shift as French → Haitian Creole; French natives who know Kreyòl find the
  preverbal markers familiar (`ht.md`), with different words.
- `everyday-vocab`, `false-friends`: the English lexicon is the hurdle; recognition depends on the
  learner's English.
- `regional-accents`: Cameroonian Pidgin (spoken in a French-official country) is a recognition bridge for
  francophone learners [V AP language 18 exists; link I].

---

## Judgement calls to verify

1. **Variety choice.** Teaching mainstream urban Naija (BBC/Wazobia register) rather than APiCS's Port
   Harcourt first-language lect *(judgement)*. Open, stays [I]: settle from BBC News Pidgin usage and the UD counts whether *bin* or *been*, *sey*
   or *say*, and *con* or *come* are the better display forms.
2. **Display spelling.** Following BBC News Pidgin house style; check whether learners and creators prefer
   it to the transcript conventions (UD) or SNO. Every everyday form not tagged [V BBC] or [M UD] is [I].
3. **`sequential-con` at A2 and `object-clitic-am` at A1**: justified by frequency [M UD]; check that
   learners can absorb them that early.
4. **`irrealis-for-conditional`:** the everyday readings of *for* + verb (would, should have) and how far
   learners should produce it (verify against AP17 F44 and Faraclas 1996).
5. **`obligation-must-suppose`, `causative-make`, `naim-sequencing`:** readings are [I]; verify against
   Faraclas 1996 and Deuber 2005, and by UD deprel counts; until then they stay [I].
6. **Tone.** How much tone to teach, given APiCS's two-tone analysis and the pitch-accent alternative [V W];
   whether the minimal pairs chosen are the most useful ones.
7. **`food-drink-vocab`, `home-vocab`, `travel-transport-vocab`, `false-friends`:** current senses of
   *tea*, *light*/*NEPA*, *go-slow*, *carry* (verify).
8. **Grader leniency on English and Nigerian-language insertions** (decision 3): needs a test set of
   attested UD and BBC lines with English and Nigerian-language spans, checked against published
   descriptions (Deuber 2005); AI-rated only, so it stays open.
9. **Slang and lyric vocabulary** (`afrobeats-and-street-lexicon`, `lagos-street-slang`): attested forms
   only; which words are shown, with what warning, at what age rating.
10. **Heritage path.** Whether heritage learners need a separate entry path (level check, speaking-confidence
    track) rather than the A1 sequence.
11. **`respect-and-address-terms` and `greetings-politeness`:** which forms are respectful to elders
    (verify), including when *abeg* is too casual.
12. **`religious-register-pcm` at C1:** whether it should be offered earlier as an optional track, given how
    much church and mosque content is in the feed.
13. **Recognition of Cameroonian and Ghanaian Pidgin** (`regional-accents`): whether to include clips from
    those varieties at all, and how to label them.

Items 14–25 were added on 9 December 2026 from the review record (`reviews/pcm.md`, disagreement log,
status `owner`); each needs an owner decision, a published source or a corpus test.

14. **Simple *wey* relatives at A2** (log 3): `relative-clauses-wey` starts at B1 (coverage row
    `g-relative-basic` is `late:`). Settle by checking the share of A2 feed lines that need *wey*.
15. ***abi* as "or"** (log 4): UD tags 25 of 55 *abi* as CCONJ cc [M UD]; read those sentences against
    their English glosses before teaching the reading as fact.
16. **Does `deep-naija-production` count for level-up?** (log 6): its only proof is a typed scene and
    no rated reference data exist.
17. **Words beyond the topic concepts** (log 7): confirm that the vocabulary model and feed word cards
    ship for pcm (frequency plan, "Lessons and feed").
18. **Feed and Text-scene items** (log 9): the typed slot fills and scene targets named in the notes
    must be built for every grammar concept before a pcm level is certified.
19. **`docs/curriculum/README.md` index row** (log 10): should read 48 | 38 | 35 | 27 | 23 | 16 = 187.
20. **Readings still [I]** (log 11): *abi* "or", *leg* for leg and foot, the equality forms and *no
    reach* in `comparative-pass`, the position of *small*, place-word order, *don tay*, *now now*, the
    functions in `reference-and-ellipsis-pcm`, and the readings in `obligation-must-suppose`,
    `causative-make` and `naim-sequencing` (Faraclas 1996, Deuber 2005, UD deprels).
21. **Common Voice CC0 licence and Leipzig `pcm`** (log 12): re-read at the Mozilla Data Collective;
    Common Voice stays an internal cross-check until then.
22. **FE-21 exemption** for the recognition-only grammar concept `deep-naija-recognition` (log 13).
23. **Habitual *kin*** (log 15): 0 tokens in UD; stays out unless a published source confirms it.
24. **`strong-language-awareness` at C1** while skits reach learners from A2 (log 16): keep with the
    early warnings and A2 content-strength label, or add an earlier awareness concept.
25. **Fields written during the migration** (log 17): **resolved 9 December 2026.** An independent
    third AI pass (`reviews/pcm.md`, "Post-migration check (reviewer C)") checked the Use and Pitfalls
    of the vocabulary and pronunciation notes, the Pitfalls of the phrasing and register notes, the
    coverage mapping choices, the phonology tables and the frequency licence; its 15 findings were
    applied and none needs an owner decision.

---

## Sources

- Faraclas, Nicholas. 2013. "Nigerian Pidgin structure dataset." In Michaelis, Maurer, Haspelmath and Huber
  (eds.), *Atlas of Pidgin and Creole Language Structures Online*, language 17.
  https://apics-online.info/contributions/17 ; CLDF export https://github.com/cldf-datasets/apics (CC BY
  4.0) [V: language description, feature values 1–130 and examples read today]
- UD_Naija-NSC (NaijaSynCor, ANR-16-CE27-0007, dir. Bernard Caron): https://github.com/UniversalDependencies/UD_Naija-NSC
  (CC BY-SA 4.0 [V LICENSE.txt]); https://universaldependencies.org/treebanks/pcm_nsc [M: train, dev and
  test `text_orthographic` tiers counted today]
- Wikipedia, "Nigerian Pidgin": https://en.wikipedia.org/wiki/Nigerian_Pidgin [V, secondary, read today]
- BBC News Pidgin: https://www.bbc.com/pidgin [V: home-page headlines read today, spelling evidence only]
- Ofulue, Christine I., and David O. Esizimetor. *Guide to Standard Naijá Orthography: an NLA harmonized
  writing system for common Naijá publications.* IFRA-Nigeria:
  https://ifra-nigeria.org/research/former-projects/89-guide-to-standard-naija-orthography-an-nla-harmonized-writing-system-for-common-naija-publications
  [V, read today]
- FineWeb-2 `pcm_Latn`: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (ODC-By 1.0) [M: downloaded
  and counted today]
- Naija Wikipedia (pcm.wikipedia.org), site statistics: 1,743 articles [V, API read today]
- Common Voice languages statistics (`pcm`: 13 validated hours, 60 speakers, open for contribution):
  https://commonvoice.mozilla.org/api/v1/stats/languages [V, read today]
- Faraclas, Nicholas. *Nigerian Pidgin.* Routledge Descriptive Grammars, 1996. [I]
- Deuber, Dagmar. *Nigerian Pidgin in Lagos.* Battlebridge, 2005. [I]
- Elugbe, Ben, and Augusta Omamor. *Nigerian Pidgin: Background and Prospects.* Heinemann, 1991. [I]
- Council of Europe. *Common European Framework of Reference for Languages: Companion Volume.* Strasbourg,
  2020 (via `can-do.md`).

---

## Completeness checklist

The coverage block of `docs/languages/STANDARD.md` §3.4, built on 9 December 2026 (migration to the
standard) from the interim completeness table (formerly `notes/pcm.md` §1, items G1–G30, P1–P6, V1–V4,
R1–R4, S1–S3) and this map. Every universal domain of STANDARD §3.3 has a row; every shared id of
`can-do.md` §2 is in the map, so there are no `shared:` rows; the `specific` rows list the
Naija-specific concepts that no domain names. Evidence tags in the notes column follow the map's legend.
The single `late:` row (`g-relative-basic`) is a resolver decision logged in `reviews/pcm.md`.

```coverage
g-nominal-classification | no-inflection-pcm | No grammatical gender, noun class or animacy marking (no gender in pronouns, AP17 F13; no adjective agreement, F40 [V]; noun classes and animacy [I]); the concept teaches the absence
g-determiners-definiteness | determiners-di-one | di and one, both optional; a bare noun can be definite, indefinite or generic (AP17 F28-F30 [V])
g-number | plural-dem-pcm, numbers-time | Plural usually unmarked; NOUN + dem when it matters; English -s accepted
g-personal-reference | pronouns-pcm, object-clitic-am | Not pro-drop; subject, object and emphatic forms differ mainly by tone; object am
g-present-nonpast | bare-verb-reading-pcm, progressive-habitual-dey | Stative bare verb = present; dey + VERB for ongoing and habitual
g-core-irregular-verbs | common-verbs, copula-na-be, have-get | No irregular or suppletive verbs (AP17 F54 [V]); the high-frequency verbs (go, come, get, make, be) are invariant and taught with their marker frames
g-copula-existential | copula-na-be, stative-verbs-as-adjectives, locative-dey, have-get | Three ways to say "is" (na/be, nothing, dey); e get for "there is"
g-possession | possessive-before-noun-pcm, have-get, emphatic-possessive-own | Possessor before the noun; get for "have"
g-negation-basic | negation-no-pcm | One negator no before the verb and nearly every marker (irrealis for precedes it; the word never replaces no + don; AP17 F44, F100, F101 [V])
g-questions-basic | questions-pcm | Rise alone, abi/shebi, fronted question words
g-modification-basic | stative-verbs-as-adjectives, common-adjectives | Quality words are state verbs: no copula, no agreement
g-space-basic | preposition-for-pcm, directions-vocab, place-words-on-top-pcm | for as all-purpose preposition; motion verbs often take none
g-modality-basic | modals-wan-fit | wan (want, about to), fit (can, may), no fit
g-future-near | future-go | go + VERB for future and intention
g-past-core | bare-verb-reading-pcm, completive-don, anterior-bin | Action bare verb = completed past; don completive; bin anterior
g-past-aspect | progressive-habitual-dey, marker-combinations-pcm, anterior-bin, aspect-nuance-pcm | Aspect is marked by preverbal markers (bin dey = was doing), not by a past tense split
g-future-simple | future-go | No separate future: go covers near and simple future
g-object-reference | object-clitic-am, pronouns-pcm | am for third-person objects; other object pronouns by tone
g-reflexive-middle | reflexive-self-body | POSS + self or body; reciprocal each other
g-imperative | imperative-make-we | Bare verb; no + VERB; make we for let's
g-comparison | comparative-pass | QUALITY + pass + STANDARD; pass all; equality forms [I]
g-adverbs | common-adjectives, time-words-and-duration-pcm, reduplication-pcm | No adverb-forming morphology: degree words after the word, doubling, and time words
g-time-relations | time-words-and-duration-pcm, completive-don, progressive-habitual-dey | since, till, don tay, now now; don and dey for "just" and "in progress"
g-deixis | demonstratives-dis-dat | dis, dat; dis one, dat one
g-quantity | quantifiers-pcm, numbers-time | No measure words or classifiers
g-relative-basic | relative-clauses-wey | late: all clause-building starts at B1 (resolver decision, reviews disagreement log 3, owner); wey is met as chunks in A2 clips
g-necessity-obligation | obligation-must-suppose | must, suppose; readings [I]
g-word-order-clauses | marker-combinations-pcm, serial-verbs-pcm, questions-pcm, topic-and-dislocation-pcm | SVO in main and subordinate clauses (AP17 F1 [V]); fixed preverbal marker order; question words fronted; topic-first dislocation
g-case-system | n/a | No case marking on full noun phrases (AP17 F58 [V]); pronoun subject and object forms (F59 [V]) are covered in g-personal-reference
g-conditional-hypothesis | if-clauses-pcm, irrealis-for-conditional | if / if to say; for in the result of an unreal condition
g-mood-intro | make-subjunctive, irrealis-for-conditional | make + CLAUSE for wishes and indirect commands; irrealis for
g-anteriority-past | anterior-bin, marker-combinations-pcm | bin for the past before the past; bin don
g-pronoun-system-extended | emphatic-possessive-own, demonstratives-dis-dat, questions-pcm, reference-and-ellipsis-pcm | my own, dis one, wetin, dat one
g-relative-extended | relative-clauses-wey | Gap and resumptive pronoun both taught; no preposition-stranding system beyond wey
g-nonfinite-basic | serial-verbs-pcm, modals-wan-fit, make-subjunctive | No infinitive or gerund morphology; verb chains and make clauses do the work
g-reported-speech-basic | complement-sey, reported-speech-pcm | sey after say, tell, know, think
g-negation-extended | negation-with-markers-pcm, negative-concord-pcm, negative-completive-never | Negative concord is the grammar; never = haven't yet
g-passive | passive-dem-impersonal | No passive form (AP17 F90 [V]); impersonal dem and patient subjects
g-counterfactual-past | irrealis-for-conditional, if-clauses-pcm | for + bin / don for would have, should have
g-mood-full | full-marker-system-pcm, make-subjunctive | No mood inflection; irrealis for chains and make clauses carry the mood contrasts
g-reported-speech-full | reported-speech-pcm, relaying-detailed-arguments | if for reported questions, make for commands; markers from the speaker's viewpoint
g-future-anteriority | marker-combinations-pcm, full-marker-system-pcm | go + don chains (AP17 ex 17-64 [V])
g-causative | causative-make | make + PERSON + VERB; readings [I]
g-information-structure | focus-na-cleft, predicate-cleft-pcm, topic-and-dislocation-pcm | na clefts, verb-copy clefts, dislocation
g-nonfinite-advanced | take-instrument-chains, serial-verbs-pcm | No participles; instrument and comitative chains do the work
g-indefinites | quantifiers-pcm, negative-concord-pcm, word-building | everybody, nobody; high-tone compounds somebody, sometin (AP17 F21 [V])
g-literary-forms | literary-and-journalistic-register, religious-register-pcm | No separate literary tenses [I]; each register concept carries one recognition item on written-register grammar (notes G30)
g-sequence-of-tenses | reported-speech-pcm, full-marker-system-pcm | No tense morphology to agree; markers across clauses are chosen from the speaker's viewpoint (backshift [I])
g-formal-syntax | formal-register, literary-and-journalistic-register | Formal settings mostly switch to Nigerian English; formal Naija uses fuller forms and fewer particles
g-aspectual-periphrases | aspect-nuance-pcm, full-marker-system-pcm, completive-don | Inchoative dey and don, post-verbal finish
g-nominal-style | institutional-and-diplomatic-register | Condensed nominal writing is mostly done in English; the Naija equivalents in public communication are taught here
p-segmental-inventory | vowel-system-pcm, th-stopping-pcm, final-consonants-pcm, labial-velars-kp-gb | Seven vowels, no schwa, no th, coda deletion, kp/gb, ny, prenasalised sounds
p-sound-spelling | everyday-spelling-pcm, sno-spelling-layer | BBC-style display spelling; SNO as the sound layer
p-alphabet-script | alphabet-and-spelling-aloud | Latin script; English letter names; no script track
p-prosody-word | tone-and-pitch-pcm, stress-and-rhythm-pcm | Two tones interacting with phrasal stress (AP17 F120 [V])
p-intonation | question-intonation, expressive-intonation, prosody-for-precision | Final rise marks most yes/no questions (AP17 F103 [V])
p-connected-speech | connected-speech-pcm, fast-speech-reductions-pcm | Pronoun reduction, naim, coda resurfacing
p-varieties | continuum-pronunciation-pcm, regional-accents | English-leaning and regional realisations, all accepted
r-address-system | greetings-politeness, respect-and-address-terms | No T/V: pronouns carry no politeness (AP17 F18 [V]); titles, kin words and greeting form
r-spoken-vs-written | informal-messages, formal-register, everyday-spelling-pcm | Most writing is chat or BBC-style; formal writing is English
r-register-levels | formal-register, continuum-shifting-pcm, register-switching | The scale runs from deep Naija to Nigerian English
r-informal-and-youth | afrobeats-and-street-lexicon, lagos-street-slang, yabis-and-banter, strong-language-awareness | Recognition only for slang and strong language
v-variety-and-borrowing | word-origins-pcm, local-language-insertions, regional-variety-recognition, naija-and-english | English, Portuguese and Nigerian-language sources; insertions
v-confusable-verbs | common-verbs, false-friends, synonym-precision | know/sabi, talk/yarn, carry, hear
v-institutional-lexicon | everyday-admin-vocab, institutional-and-diplomatic-register | Offices and forms are in English; talking about them in Naija
specific | sequential-con, naim-sequencing, time-clauses-wen | Narrative sequencing with con and naim; time clauses (see the notes)
specific | sentence-particles-o-sha, stance-particles-nuance, interjections-and-clicks-pcm, ideophones-pcm | Particles, interjections, clicks and ideophones
specific | culture-and-ceremony-vocab-pcm, religious-register-pcm, naija-in-media-and-politics, code-switching-for-effect, continuum-shifting-pcm, language-status-and-standardisation | Naija's cultural, religious, media and continuum concepts
specific | deep-naija-recognition, deep-naija-production, reference-and-ellipsis-pcm | Deep Delta Naija (recognition at B2, production at C2); cross-sentence reference
specific | sung-and-chanted-naija | Naija in Afrobeats, Afrobeat and street-pop, where melody reshapes word pitch (recognition only)
```

### Interim checklist (G1–S3), moved from `notes/pcm.md` §1

Kept verbatim from the interim notes, so nothing of the reviewed completeness check is lost; the
coverage block above is the gate's version of the same check.

One row per checklist item of `notes/README.md` §5. "Added" marks the five concepts added to the
map on 9 December 2026 (revision note in the map header). Section references "§4" in this table point
to the frequency plan, now `docs/curriculum/frequency/pcm.md`.

#### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-na-be`, `stative-verbs-as-adjectives`, `locative-dey`, `have-get` | Three ways to say "is" taught together at A1; *e get* for "there is" |
| G2 | Nominal marking | `determiners-di-one`, `plural-dem-pcm`, `no-inflection-pcm` | No gender, case or classifiers (N/A); optional definiteness and plural |
| G3 | Pronouns; pro-drop | `pronouns-pcm`, `object-clitic-am`, `possessive-before-noun-pcm`, `emphatic-possessive-own`, `demonstratives-dis-dat`, `reflexive-self-body` | Not a pro-drop language; expletive *e* is taught inside `pronouns-pcm` and `have-get` |
| G4 | Verb agreement | `no-inflection-pcm` | N/A as morphology: no agreement; the concept teaches its absence |
| G5 | Present / non-past | `bare-verb-reading-pcm`, `progressive-habitual-dey` | Stative bare verb = present |
| G6 | Past / perfective | `bare-verb-reading-pcm`, `anterior-bin`, `completive-don` | Action bare verb = past |
| G7 | Future / intention | `future-go`, `modals-wan-fit` | *wan* also "about to" |
| G8 | Aspect | `progressive-habitual-dey`, `completive-don`, `marker-combinations-pcm`, `full-marker-system-pcm`, `aspect-nuance-pcm`, `sequential-con` | Completive *finish* in `full-marker-system-pcm` |
| G9 | Negation | `negation-no-pcm`, `negation-with-markers-pcm`, `negative-completive-never`, `negative-concord-pcm` | Negative concord is the grammar |
| G10 | Questions | `questions-pcm`, `question-intonation`, `checking-understanding` | Tags *abi*, *shebi* inside `questions-pcm` |
| G11 | Imperatives, hortatives | `imperative-make-we`, `make-subjunctive`, `polite-requests` | |
| G12 | Modality | `modals-wan-fit`, `obligation-must-suppose`, `irrealis-for-conditional`, `hedging-and-nuance` | |
| G13 | Comparison | `comparative-pass` | **Re-described today** to name superlative and equality |
| G14 | Quantity | `numbers-time`, `plural-dem-pcm`, `reduplication-pcm`, **added: `quantifiers-pcm`** | No measure words (N/A) |
| G15 | Spatial relations, motion | `preposition-for-pcm`, `directions-vocab`, `serial-verbs-pcm`, **added: `place-words-on-top-pcm`** | *carry come / carry go* for direction |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-wen`, **added: `time-words-and-duration-pcm`** | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-wen`, `make-subjunctive` (purpose), `cause-and-consequence`, `concession-and-opposition`, `if-clauses-pcm` | |
| G19 | Relative clauses | `relative-clauses-wey` | |
| G20 | Complements, reported speech | `complement-sey` (A2 since the resolver pass), `reported-speech-pcm` | Indirect questions with *if* inside `reported-speech-pcm` |
| G21 | Conditionals | `if-clauses-pcm`, `irrealis-for-conditional` | |
| G22 | Voice and valency | `passive-dem-impersonal`, `causative-make`, `serial-verbs-pcm` (*give* for the receiver), `reflexive-self-body` (reciprocal) | No passive or applicative morphology (N/A) |
| G23 | Mood, evidentials | `make-subjunctive`, `irrealis-for-conditional` | No grammatical evidential (N/A); hearsay *dem sey* is lexical, taught in `reported-speech-pcm` |
| G24 | Non-finite forms, serial verbs | `serial-verbs-pcm`, `take-instrument-chains`, `make-subjunctive`, `modals-wan-fit` | No infinitive or participle morphology; verb chains do the work |
| G25 | Information structure | `focus-na-cleft`, `predicate-cleft-pcm`, `topic-and-dislocation-pcm`, `naim-sequencing` | SVO |
| G26 | Word formation | `reduplication-pcm`, `word-building`, `ideophones-pcm` | |
| G27 | Discourse particles | `sentence-particles-o-sha`, `stance-particles-nuance`, `spoken-fillers`, `interjections-and-clicks-pcm` | |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, `topic-and-dislocation-pcm`, **added: `reference-and-ellipsis-pcm`** | |
| G29 | Honorifics | `respect-and-address-terms`, `greetings-politeness`, `polite-requests` | Not grammaticalised: pronouns carry no politeness [V-doc AP17 F18 in map] |
| G30 | Literary, archaic, formal written | `religious-register-pcm`, `literary-and-journalistic-register`, `rare-and-literary-lexicon`, `deep-naija-recognition` | No separate literary grammar [I]; the Pidgin Bible and SNO prose are the written registers, and each register concept carries one recognition item on their grammar |

#### Pronunciation, vocabulary, register, script

| # | Covered by | Note |
|---|---|---|
| P1 | `vowel-system-pcm`, `th-stopping-pcm`, `final-consonants-pcm`, `labial-velars-kp-gb` | `labial-velars-kp-gb` re-described to cover the consonants English lacks (*ny*, prenasalised sounds) |
| P2 | `tone-and-pitch-pcm`, `stress-and-rhythm-pcm` | Two tones per APiCS; pitch-accent analysis noted |
| P3 | `connected-speech-pcm`, `fast-speech-reductions-pcm` | |
| P4 | `question-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | `everyday-spelling-pcm`, `sno-spelling-layer`, `alphabet-and-spelling-aloud` | |
| P6 | `continuum-pronunciation-pcm`, `regional-variety-recognition`, `regional-accents` | |
| V1 | All shared ids of `can-do.md` §2 at their default levels | None left out |
| V2 | Map summary table (~1,000 / 2,000 / 3,000 / 4,500 / 6,500+ / 9,000+) | Rank bands in §4. The topic concepts carry only part of each band; the rest is taught and counted through the vocabulary model and the feed, not as concepts (§4, "Words beyond the topic concepts") |
| V3 | `word-building`, `reduplication-pcm`, `verb-noun-collocations`, `serial-verbs-pcm` | |
| V4 | `family-vocab`, `respect-and-address-terms`, `food-drink-vocab`, `religious-register-pcm`, **added: `culture-and-ceremony-vocab-pcm`** | |
| R1 | `greetings-politeness`, `respect-and-address-terms`, `polite-requests` | |
| R2 | `informal-messages`, `online-comments-and-replies`, `everyday-spelling-pcm`, `formal-register` | |
| R3 | `naija-and-english`, `continuum-shifting-pcm`, `local-language-insertions`, `code-switching-for-effect`, `register-switching`, `regional-variety-recognition` | |
| R4 | `strong-language-awareness`, `interjections-and-clicks-pcm`, `yabis-and-banter` | Shared default C1 kept, now flagged "Recognition only."; B1 interjections carry early warnings and the A2 feed a content-strength label on skits *(judgement)* |
| S1 | `everyday-spelling-pcm`, `sno-spelling-layer` | Latin script; no script track |
| S2 | `everyday-spelling-pcm` | Everyday spelling needs no special characters; SNO's optional acute accent by long-press. No separate concept needed *(judgement)* |
| S3 | `sno-spelling-layer` | The SNO tone-accent caption toggle is the reading aid; fading rule in its block |

#### Language-specific concepts beyond the checklist

Naija needs, and the map has: the preverbal marker system (`progressive-habitual-dey`,
`future-go`, `completive-don`, `anterior-bin`, `marker-combinations-pcm`,
`full-marker-system-pcm`, `aspect-nuance-pcm`, `irrealis-for-conditional`); the bare-verb
reading (`bare-verb-reading-pcm`); the object clitic (`object-clitic-am`); *never* as negative
completive (`negative-completive-never`); sequential *con* and *naim* (`sequential-con`,
`naim-sequencing`); *na* focus and verb-copy clefts (`focus-na-cleft`, `predicate-cleft-pcm`);
serial verbs and instrument chains (`serial-verbs-pcm`, `take-instrument-chains`);
reduplication and ideophones (`reduplication-pcm`, `ideophones-pcm`); lexical tone
(`tone-and-pitch-pcm`); labial-velars (`labial-velars-kp-gb`); the English continuum and
Nigerian-language insertions (`naija-and-english`, `continuum-shifting-pcm`,
`continuum-pronunciation-pcm`, `local-language-insertions`); deep Delta Naija
(`deep-naija-recognition`, `deep-naija-production`); the two spellings (`everyday-spelling-pcm`,
`sno-spelling-layer`); the religious register (`religious-register-pcm`); banter
(`yabis-and-banter`). Not applicable to Naija: noun classes, case, grammatical gender,
classifiers, honorific morphology, evidential morphology, script track.

---

## Implementation list

One ```concepts block per level, in the seven-field format of `can-do.md` §4. Ids are permanent once
content uses them. Shared communicative ids follow `can-do.md` §2; all grammar and pronunciation ids are
Naija-specific. This map is a per-language bundle loaded by language code `pcm`, not part of the French
`ConceptTaxonomy.swift`. Recognition-only concepts end their description with "Recognition only."

### A1 (48 concepts)

```concepts
no-inflection-pcm | Words that do not change form | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | Verbs take no person or tense endings and nouns no gender or case; time, aspect and mood are separate words before the verb, and plural is optional
pronouns-pcm | Personal pronouns | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | I (unstressed a), me (object; mi in SNO), you, im or e, we, una (plural you), dem, and de for they as a subject before a marker or verb; one third-person form for he, she and it; subject, object and emphatic forms differ mainly by tone, not spelling
object-clitic-am | am for him, her and it after a verb | grammar | A1 | pronouns-pcm | cando.a1.grammar, cando.a1.listening | am attached to the verb for a third-person object (VERB + am); one of the most frequent words in speech and the first thing an English ear misses
bare-verb-reading-pcm | The bare verb: present or past by verb type | grammar | A1 | no-inflection-pcm | cando.a1.grammar, cando.a1.listening | With no marker an action verb reads as completed past and a state verb (like, know, want, be tasty) as present; time words settle the rest
possessive-before-noun-pcm | Possession by a word in front | grammar | A1 | pronouns-pcm | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | The possessor goes first: my, your, im (or his, her), our (awa in SNO), una, dem or a name directly before the thing owned; a name may also take im before the noun (NAME + im + NOUN); English-leaning his, her and their are accepted
determiners-di-one | di for the and one for a | grammar | A1 | no-inflection-pcm | cando.a1.grammar, cando.a1.reading | di (the) and one (a, one) before the noun, both optional; a bare noun can be singular, plural, definite or generic
plural-dem-pcm | Plural with dem, when needed | grammar | A1 | determiners-di-one, pronouns-pcm | cando.a1.grammar, cando.a1.reading | Plural is usually unmarked; dem after a noun marks it when it matters, the same word as they; English plural -s is common and accepted
stative-verbs-as-adjectives | Describing words act like verbs | grammar | A1 | pronouns-pcm | cando.a1.grammar, cando.a1.speaking | Words like sweet, big, small and fine follow the subject directly with no be, and take the same markers as verbs (SUBJ + QUALITY, no be)
copula-na-be | na and be for 'is' before a noun | grammar | A1 | stative-verbs-as-adjectives | cando.a1.grammar, cando.a1.speaking, cando.a1.writing | na and be link a subject to a noun (a name, a job, what something is); na is also the everyday 'it's' at the start of a sentence; no be is the negative
locative-dey | dey for being somewhere and existing | grammar | A1 | copula-na-be | cando.a1.grammar, cando.a1.speaking | dey for where someone or something is (SUBJ + dey + PLACE), for being well (SUBJ + dey alone) and for existing; the same spelling as the progressive, told apart by position and tone
negation-no-pcm | Negation with no | grammar | A1 | pronouns-pcm | cando.a1.grammar, cando.a1.speaking, cando.a1.interaction | no before the verb or marker for nearly every negative statement (SUBJ + no + VERB); the irrealis for comes before no; no be negates na; one negator, no do-support
progressive-habitual-dey | dey before a verb: doing now or usually | grammar | A1 | bare-verb-reading-pcm | cando.a1.grammar, cando.a1.speaking | dey before the verb for an action in progress and for habits; with a state verb it means becoming
future-go | go before a verb for the future | grammar | A1 | progressive-habitual-dey | cando.a1.grammar, cando.a1.speaking | go before the verb for what will happen or is intended; go dey for will be doing; no go for will not
questions-pcm | Questions | grammar | A1 | no-inflection-pcm | cando.a1.grammar, cando.a1.interaction | Yes/no questions by rising intonation alone, with abi or shebi before the statement, or with abi as a tag after it; question words usually first: wetin (what), who, where, when, how, why, how much
have-get | get for 'have' and 'there is' | grammar | A1 | pronouns-pcm, negation-no-pcm | cando.a1.grammar, cando.a1.speaking | get for possession (SUBJ + get + NOUN), e get for 'there is', no get for 'have not' and 'there is no'
modals-wan-fit | wan (want) and fit (can) | grammar | A1 | no-inflection-pcm | cando.a1.grammar, cando.a1.interaction | wan before a verb for want to or be about to; fit for can, be able and may; no fit for cannot
imperative-make-we | Commands, 'don't' and 'let's' | grammar | A1 | no-inflection-pcm, negation-no-pcm | cando.a1.grammar, cando.a1.listening, cando.a1.mediation | The bare verb as a command, no plus verb for don't, make we for let's, softened with abeg (please); used to follow and pass on simple instructions
preposition-for-pcm | for as the all-purpose preposition | grammar | A1 | no-inflection-pcm | cando.a1.grammar, cando.a1.speaking | for covers in, at, on and to (for house, for road, for Lagos); with, from and inside add precision; going to a place often needs no preposition
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Core words for people, things and daily life; mostly English-derived, with a high-frequency layer from Portuguese (pikin, sabi) and Nigerian languages (wahala, oga)
numbers-time | Numbers, prices and time | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening, cando.a1.mediation | Numbers, prices in naira and kobo, clock times and dates; ordinals with number one, number two as well as first, second, third
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Family and extended kin; mama, papa, pikin, brother and sister used widely for non-relatives too
food-drink-vocab | Food and drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Everyday Nigerian food and drink, the buka and the market; chop as eat and as food; tea for any hot drink
home-vocab | Home | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | The house, the compound, rooms and everyday objects; NEPA or light for electricity supply (verify current usage)
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colour words, used like state verbs; green can cover blue for some speakers
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Body parts and saying where it hurts; hand covers hand and arm; finger and toe are separate words; leg is said to cover leg and foot (to verify); the body part as the subject of pain
clothing-vocab | Clothes | vocabulary | A1 | - | cando.a1.vocabulary | Clothes, shoes, native wear and wrappers
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Sun, heat, rain and harmattan; rain is said to fall (rain + dey + fall)
places-town-vocab | Places in town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Market, junction, bus stop, park, church, mosque, school, hospital, office
directions-vocab | Directions | vocabulary | A1 | preposition-for-pcm | cando.a1.vocabulary, cando.a1.listening | Asking and giving simple directions with go, come, reach, enter, turn and junction landmarks
jobs-vocab | Jobs | vocabulary | A1 | copula-na-be | cando.a1.vocabulary, cando.a1.speaking | Naming common jobs and trades with na or be; oga for boss
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.writing | Days, months, dates, and the rainy and dry (harmattan) seasons in place of four seasons
common-adjectives | Common describing words | vocabulary | A1 | stative-verbs-as-adjectives | cando.a1.vocabulary, cando.a1.speaking | The most frequent describing words (big, small, fine, sweet, bad, plenty), with degree words after them or doubled for intensity
common-verbs | Common verbs | vocabulary | A1 | no-inflection-pcm | cando.a1.vocabulary, cando.a1.speaking | The most frequent verbs, each with one form: go, come, get, make, know/sabi, see, talk/yarn, take, put, carry, give, chop, comot, waka
vowel-system-pcm | Vowels: seven sounds, five letters | pronunciation | A1 | - | cando.a1.phonology | Seven oral vowels with open and closed e and o written alike; full vowels in every syllable and no English schwa
th-stopping-pcm | th as t and d | pronunciation | A1 | vowel-system-pcm | cando.a1.phonology | No th sounds: English th corresponds to t and d (ting, dat, dis, dem); English th is heard in English-leaning speech and is never marked wrong
final-consonants-pcm | Final consonants in fast speech | pronunciation | A1 | vowel-system-pcm | cando.a1.phonology, cando.a1.listening | Final consonants are partly or fully dropped in most positions and come back before a vowel and before am or o; the grader accepts both
labial-velars-kp-gb | kp and gb | pronunciation | A1 | vowel-system-pcm | cando.a1.phonology | The double-closure sounds kp and gb from Nigerian languages, in frequent words and in many ideophones, with the other consonants English lacks: the palatal nasal ny and prenasalised sounds in African-origin words
everyday-spelling-pcm | Everyday spelling (BBC Pidgin style) | pronunciation | A1 | vowel-system-pcm | cando.a1.reading, cando.a1.writing, cando.a1.phonology | The English-based spelling of BBC News Pidgin, captions and chat: Okiri's display default; spellings vary (sey/say/se for the complementiser, make/meh, wan/wanna) and every common variant is accepted; de is kept apart from dey, because in speech transcripts de is the subject pronoun they
sno-spelling-layer | Standard Naijá Orthography as a sound guide | pronunciation | A1 | everyday-spelling-pcm | cando.a1.phonology, cando.a1.reading | The NLA's Standard Naijá Orthography (23 letters, digraphs ch gb kp sh zh, acute accent on high tone only where meaning needs it) shown as a pronunciation layer; accepted, never required
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | everyday-spelling-pcm | cando.a1.phonology, cando.a1.writing | English letter names in a Nigerian accent to spell a name, a street or a phone number aloud
question-intonation | Question intonation | pronunciation | A1 | questions-pcm | cando.a1.phonology, cando.a1.interaction | The final rise that alone, or after abi, turns a statement into a yes/no question
introducing-yourself | Introducing yourself | phrasing | A1 | copula-na-be, pronouns-pcm, greetings-politeness | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, age, where you come from, where you dey stay, what you do, and family links to Nigeria
likes-and-dislikes | Likes and dislikes | phrasing | A1 | negation-no-pcm, pronouns-pcm, progressive-habitual-dey | cando.a1.speaking, cando.a1.online | Saying what you like or cannot stand, including the construction where the thing 'sweets' the person (THING + dey + sweet + PERSON)
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, questions-pcm, modals-wan-fit | cando.a1.interaction, cando.a1.listening | Buying at a market stall or shop, asking how much, bargaining a little, and taking a bus, keke or okada
simple-online-posts | Simple posts and online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes | cando.a1.online, cando.a1.writing | A short post, greeting or reaction in a comment thread or group chat in everyday spelling; forms are in English
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, imperative-make-we | cando.a1.mediation, cando.a1.listening | Passing on a name, time, price or place from a sign (in English) or another person, in Naija; the reporting chunk dem sey is learned here whole, before sey is taught
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening, cando.a1.speaking | Greeting by time of day and greeting elders with respect, the peer greetings how far and how body, thanks, sorry and leave-taking; o softens and warms a greeting
naija-and-english | Naija and English | register | A1 | - | cando.a1.listening, cando.a1.reading | Naija is a full language spoken across Nigeria, a first language for millions and a second for most; English is the official language of school, government and most writing; speakers move between them
```

### A2 (38 concepts)

```concepts
completive-don | don for 'already, has done' | grammar | A2 | bare-verb-reading-pcm | cando.a2.grammar, cando.a2.speaking | don before the verb for something completed or a new state reached (SUBJ + don + VERB or QUALITY); don dey for has started doing
anterior-bin | bin for the past | grammar | A2 | bare-verb-reading-pcm | cando.a2.grammar, cando.a2.speaking | bin (also been) before a verb or state for the past, especially a past before another past or a state that no longer holds
marker-combinations-pcm | Combining markers | grammar | A2 | anterior-bin, progressive-habitual-dey, future-go, completive-don | cando.a2.grammar, cando.a2.speaking | bin dey (was doing), go dey (will be doing), don dey (has started doing), bin don (had done); markers keep a fixed order before the verb
negative-completive-never | never for 'didn't, haven't yet' | grammar | A2 | negation-no-pcm, completive-don | cando.a2.grammar, cando.a2.listening | never (spelled never or neva) replaces no + don: it means haven't yet or didn't, not only 'never'; the classic misreading for English speakers
negation-with-markers-pcm | Negation with the markers | grammar | A2 | negation-no-pcm, progressive-habitual-dey, future-go | cando.a2.grammar, cando.a2.speaking | no dey (isn't doing, doesn't usually), no go (won't), no bin (didn't, wasn't); no comes before dey, go and bin, but after the irrealis for (for + no + bin + dey)
negative-concord-pcm | Negative words keep no | grammar | A2 | negation-with-markers-pcm | cando.a2.grammar, cando.a2.speaking | Negative words (nobody, nothing, anybody) keep no on the verb (SUBJ + no + VERB + anybody); this is the grammar, not an error
sequential-con | con: 'and then, so' | grammar | A2 | bare-verb-reading-pcm | cando.a2.grammar, cando.a2.speaking, cando.a2.listening | con (also kon, come) before a verb moves a story on: then, and so, ended up; one of the most frequent words in spoken narrative
emphatic-possessive-own | own for 'mine, yours' | grammar | A2 | possessive-before-noun-pcm | cando.a2.grammar, cando.a2.speaking | my own, im own, una own for mine, his, yours; also for contrast (my own + na + THING)
demonstratives-dis-dat | dis and dat | grammar | A2 | determiners-di-one | cando.a2.grammar, cando.a2.speaking | dis and dat before the noun for this and that (also these and those); dis one and dat one as pronouns
reflexive-self-body | Myself, yourself: self and body | grammar | A2 | pronouns-pcm, possessive-before-noun-pcm | cando.a2.grammar, cando.a2.speaking | Possessive plus self or body for reflexives (im self, im body), sef after a word for emphasis (even, -self), and each other
comparative-pass | Comparing with pass | grammar | A2 | stative-verbs-as-adjectives | cando.a2.grammar, cando.a2.speaking | pass after the describing word for 'more than' (QUALITY + pass + STANDARD); pass all or pass everybody for the most; like, reach and the same for equality, and no reach for 'not as much as'; too and too much for excess
serial-verbs-pcm | Verbs in a row | grammar | A2 | no-inflection-pcm | cando.a2.grammar, cando.a2.speaking | Two or more verbs with one subject: carry come (bring), carry go (take away), go buy, give in second place for the receiver, and follow + PERSON + VERB for 'with, along with'
obligation-must-suppose | must and suppose | grammar | A2 | modals-wan-fit | cando.a2.grammar, cando.a2.interaction | must for have to and suppose for should or be expected to; no suppose for shouldn't
make-subjunctive | make for 'so that, let' | grammar | A2 | imperative-make-we | cando.a2.grammar, cando.a2.speaking | make (meh in some transcripts) before a clause for wishes, purpose and indirect commands (wan + make + CLAUSE; tell + PERSON + make + CLAUSE)
time-clauses-wen | Time clauses | grammar | A2 | anterior-bin | cando.a2.grammar, cando.a2.writing | when/wen, afta, before, till and since to join clauses about time
quantifiers-pcm | Quantifiers: all, plenty, some | grammar | A2 | determiners-di-one, numbers-time | cando.a2.grammar, cando.a2.speaking | How much and how many: all, plenty, some, many, every, each, everybody, nobody, half, small (a little), how many and how much; plenty also works as a state verb after the subject (SUBJ + plenty)
place-words-on-top-pcm | Place words: on top, under, inside | grammar | A2 | preposition-for-pcm, locative-dey | cando.a2.grammar, cando.a2.speaking | Exact location with place words (on top, under, front, back, side, inside, middle, near), after for or on their own, with dey for where things are
time-words-and-duration-pcm | Time words: now now, since, don tay | grammar | A2 | numbers-time, completive-don | cando.a2.grammar, cando.a2.listening | When, how long and how often: now, now now (right away), today, tomorrow, yesterday, before (earlier, formerly), since, till, sometimes, always, and don tay (it has been a long time)
complement-sey | sey (say) for 'that' | grammar | A2 | - | cando.a2.grammar, cando.a2.speaking | sey after say, tell, know, think, hear and want to introduce a clause, first learned as a chunk after say and tell; optional after know and think; the verb say and the complementiser sey are spelled apart in transcripts, and say or se for sey is accepted in learner writing
sentence-particles-o-sha | o, sha, sef, abi: sentence particles | grammar | A2 | questions-pcm | cando.a2.grammar, cando.a2.interaction | Particles that carry warmth, insistence or doubt: o for emphasis and warmth, sha for 'anyway, though', sef for 'even', abi and shebi for 'right?', ehen for 'yes, go on'
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time | cando.a2.vocabulary | Markets, prices in naira, change, transfers and POS, phone credit and data
travel-transport-vocab | Travel and transport | vocabulary | A2 | directions-vocab | cando.a2.vocabulary | Danfo, keke, okada, park, go-slow (traffic jam), travelling between cities and to the village
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, the clinic, chemist and hospital; the body part as the subject (BODY PART + dey + pain + PERSON)
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Daily activities, chores, work and the order of the day
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | - | cando.a2.vocabulary | Football and the Super Eagles, music, owambe parties, church and community events
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Appearance and character, including Naija words for attitude, cleverness and cunning
feelings-vocab | Feelings | vocabulary | A2 | - | cando.a2.vocabulary | Emotions and states; the feeling as subject (fear + dey + do + PERSON) or the experiencer as subject (PERSON + dey + fear)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | - | cando.a2.vocabulary | Farms, rivers, bush and animals; man and woman before an animal for male and female
tone-and-pitch-pcm | High and low pitch on words | pronunciation | A2 | vowel-system-pcm | cando.a2.phonology, cando.a2.listening | Words carry a high or low pitch that can change meaning (sister vs nurse, the two dey) and mark pronoun emphasis; heard and imitated, scored only coarsely
stress-and-rhythm-pcm | Rhythm and phrasal stress | pronunciation | A2 | vowel-system-pcm | cando.a2.phonology | Full vowels in unstressed syllables give an even rhythm; phrasal stress interacts with tone to give falling and rising contours
everyday-connectors | Everyday connectors | phrasing | A2 | - | cando.a2.writing, cando.a2.speaking | and, but, or (also abi), because, so, den (then) and also, to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | future-go, modals-wan-fit | cando.a2.interaction | Inviting, accepting, declining and fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Ordering and paying online and by transfer; forms and receipts are in English
relaying-the-main-point | Relaying the main point | phrasing | A2 | everyday-connectors, complement-sey | cando.a2.mediation, cando.a2.listening | Passing on the main point of a short notice (usually in English), voice note or announcement, in Naija
group-task-language | Group task language | phrasing | A2 | modals-wan-fit | cando.a2.mediation, cando.a2.online | Asking what others think and making suggestions in a simple shared task (make we + VERB; wetin + you + think)
polite-requests | Polite requests | register | A2 | modals-wan-fit, greetings-politeness | cando.a2.interaction | Asking politely with abeg, please, you fit, and asking permission; abeg is polite among equals but is still not deference to an elder
informal-messages | Informal messages | register | A2 | everyday-connectors, everyday-spelling-pcm | cando.a2.writing, cando.a2.online, cando.a2.reading | Chat and social-media Naija: free spelling, abbreviations, mixing with English and emoji conventions
respect-and-address-terms | Respect and address terms | register | A2 | greetings-politeness, family-vocab | cando.a2.interaction, cando.a2.speaking | oga, madam, sir, aunty, uncle, mama, baba, bros and sisi; pronouns carry no politeness, so respect comes from titles, kin words and greeting form
```

### B1 (35 concepts)

```concepts
relative-clauses-wey | Relative clauses with wey | grammar | B1 | determiners-di-one | cando.b1.grammar, cando.b1.writing | wey after the noun for who, which and that, followed either directly by the verb or marker or by a resumptive pronoun (deeper and Port Harcourt speech); both are accepted (NOUN + wey + VERB; NOUN + wey + PRONOUN + VERB)
focus-na-cleft | Focus with na | grammar | B1 | copula-na-be, relative-clauses-wey | cando.b1.grammar, cando.b1.speaking | na before a word or phrase to put it in focus (it's X who, it's X that); na im (naim) for 'that's the one, that's when'; na so for 'that's how it is'
reported-speech-pcm | Reporting what was said | grammar | B1 | complement-sey | cando.b1.grammar, cando.b1.mediation | Reporting statements with sey, questions with if, and commands with make; markers chosen from the speaker's viewpoint
irrealis-for-conditional | for + verb: 'would, should have' | grammar | B1 | marker-combinations-pcm | cando.b1.grammar, cando.b1.speaking | for before the verb (often with bin or don) for what would or should have happened (SUBJ + for + VERB; SUBJ + for + don + VERB); for comes before no
if-clauses-pcm | If-clauses | grammar | B1 | future-go | cando.b1.grammar, cando.b1.writing | Real and unreal conditions with if and if to say, with for in the result clause of an unreal condition
causative-make | make for causing | grammar | B1 | make-subjunctive | cando.b1.grammar, cando.b1.speaking | make plus a person plus a verb for causing or letting; wetin make for why
passive-dem-impersonal | Passive meaning with dem | grammar | B1 | pronouns-pcm | cando.b1.grammar, cando.b1.reading | No passive form: impersonal dem as subject (dem + VERB + am for 'he or she was ...') and the patient as subject with a plain verb
reduplication-pcm | Doubling words | grammar | B1 | common-adjectives | cando.b1.grammar, cando.b1.listening | Repeating a word for intensity, plurality, distribution or a new word class (small small, quick quick, tre tre 'three each', waka waka)
take-instrument-chains | take ... verb for 'with' | grammar | B1 | serial-verbs-pcm | cando.b1.grammar, cando.b1.speaking | take plus an object before the main verb for the instrument or the moved thing (take + TOOL + VERB + OBJECT); with as the alternative; follow + PERSON + VERB is the 'together with' chain
naim-sequencing | naim and den in narrative | grammar | B1 | focus-na-cleft, sequential-con | cando.b1.grammar, cando.b1.speaking | naim (from na im) and den to sequence events and mark the turning point of a story, alongside con
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Work, school, WAEC and JAMB exams, hustle and business
technology-internet-vocab | Technology and the internet | vocabulary | B1 | - | cando.b1.vocabulary | Phones, data, network, apps, posting and going viral
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, landlords, compounds, land and building a house
everyday-admin-vocab | Everyday admin | vocabulary | B1 | - | cando.b1.vocabulary | Offices, IDs, forms and banks, all in English; talking about them in Naija
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | English-looking words with Naija meanings or ranges (hand and leg, hear for any sense, carry, tea, sister for nurse)
word-origins-pcm | Where Naija words come from | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | English as the main source, Portuguese (pikin, sabi), and Yoruba, Igbo, Hausa, Edo and Efik words; what they say about history and trade
culture-and-ceremony-vocab-pcm | Ceremonies, faith and hometown | vocabulary | B1 | family-vocab, respect-and-address-terms | cando.b1.vocabulary, cando.b1.listening | Culture-bound words of Nigerian life: naming ceremonies, traditional and church weddings, burials, parties and party cloth, church and mosque, the village and hometown, and the titles that go with them
connected-speech-pcm | Connected speech | pronunciation | B1 | stress-and-rhythm-pcm, final-consonants-pcm | cando.b1.phonology, cando.b1.listening | How pronouns, markers and particles shorten and fuse at normal speed (a for I, e for im, naim), and how everyday spelling writes them
continuum-pronunciation-pcm | Naija and English-like pronunciation | pronunciation | B1 | vowel-system-pcm, th-stopping-pcm | cando.b1.phonology, cando.b1.listening | The same word said the Naija way and the English-leaning way (vowels, th, final consonants); hearing both and choosing the Naija one
spoken-fillers | Spoken fillers | phrasing | B1 | - | cando.b1.interaction, cando.b1.speaking | Fillers and tags of everyday talk (ehn, as in, you know, abi, so)
idioms | Idioms | phrasing | B1 | - | cando.b1.vocabulary, cando.b1.listening | Frequent everyday idioms and set phrases, taught from real clips, never invented
sequencing-a-story | Telling a story in order | phrasing | B1 | anterior-bin, time-clauses-wen, sequential-con | cando.b1.speaking, cando.b1.writing | Telling events in order with con, den, afta and naim
expressing-opinion | Expressing an opinion | phrasing | B1 | complement-sey | cando.b1.speaking, cando.b1.interaction | Giving and asking for opinions (tink + sey + CLAUSE; wetin + you + tink)
cause-and-consequence | Cause and consequence | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.writing | because, so, na why, dat na why
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a wahala and complaining firmly but politely
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | future-go, modals-wan-fit | cando.b1.speaking | Plans, wishes and ambitions, including hustle and japa talk (verify japa usage)
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online, cando.b1.writing | Comment-thread Naija: reacting, agreeing, disagreeing and joking
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Retelling a short English news item or post in Naija, as BBC News Pidgin does
checking-understanding | Checking understanding | phrasing | B1 | questions-pcm | cando.b1.interaction, cando.b1.online | Checking and confirming (abi as a tag; short check-backs built on get and talk) and asking someone to repeat
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point | cando.b1.mediation | Relaying between a Naija speaker and someone who speaks only English or another language
interjections-and-clicks-pcm | Interjections and clicks | phrasing | B1 | - | cando.b1.listening, cando.b1.interaction | na wa, chai, haba, kai, ehen, A'a, an alveolar click meaning no, and the teeth-sucking click for disapproval; when they are friendly and when rude; skits in the feed from A2 on use them, so the A2 feed carries a content-strength label
formal-register | Formal register | register | B1 | naija-and-english | cando.b1.writing, cando.b1.interaction | Formal situations mostly switch to Nigerian English; formal Naija exists in BBC News Pidgin, Wazobia FM news, public-health campaigns and the Pidgin Bible
continuum-shifting-pcm | Moving between Naija and English | register | B1 | naija-and-english | cando.b1.interaction, cando.b1.listening | Natural switching between Naija and Nigerian English inside a conversation, and what each switch signals; English is never a mistake
regional-variety-recognition | Regional varieties | register | B1 | continuum-pronunciation-pcm | cando.b1.listening | Warri and Sapele (the deepest), Port Harcourt, Lagos (Yoruba-coloured), Onitsha and the East (Igbo-coloured), and Northern Naija; all are accepted in production. Recognition only.
local-language-insertions | Yoruba, Igbo and Hausa inside Naija | register | B1 | naija-and-english | cando.b1.listening, cando.b1.vocabulary | Words and phrases from Nigerian languages used inside Naija (oya, abi, jare, wahala, nna, wetin dey); recognised everywhere, produced where a native would
```

### B2 (27 concepts)

```concepts
predicate-cleft-pcm | Verb focus with na | grammar | B2 | focus-na-cleft | cando.b2.grammar, cando.b2.speaking | A verb fronted after na with a copy left in the clause, for emphasis on the action (na + VERB + wey + SUBJ + VERB)
full-marker-system-pcm | The full marker system | grammar | B2 | marker-combinations-pcm, irrealis-for-conditional, negative-completive-never | cando.b2.grammar, cando.b2.listening | All marker combinations and their readings, including for + bin + don + dey chains and completive finish after the verb
topic-and-dislocation-pcm | Topic first | grammar | B2 | focus-na-cleft | cando.b2.grammar, cando.b2.speaking | Putting a topic first and picking it up with a pronoun (TOPIC + PRONOUN + CLAUSE), very frequent in spoken argument
deep-naija-recognition | Deep Naija forms | grammar | B2 | full-marker-system-pcm | cando.b2.grammar, cando.b2.listening | Forms of first-language Naija from Warri, Sapele and Port Harcourt (the completives kpakpa and taya, ideophone-rich speech, deeper sound forms; kom/con itself is the mainstream marker of sequential-con) heard in Delta comedy and storytelling. Recognition only.
reference-and-ellipsis-pcm | Reference and ellipsis across sentences | grammar | B2 | topic-and-dislocation-pcm, demonstratives-dis-dat | cando.b2.grammar, cando.b2.listening | Keeping track of people and things across sentences: resumptive e and am, dat one and di one wey for 'the one', na so and so as pro-forms, short answers without the verb, and too versus also
news-and-media-vocab | News and media | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.listening | News words as used by BBC News Pidgin and Wazobia FM
society-politics-vocab | Society and politics | vocabulary | B2 | - | cando.b2.vocabulary | Elections, states and zones, parties, security and community
business-and-economy-vocab | Business and economy | vocabulary | B2 | - | cando.b2.vocabulary | Prices, fuel, exchange rate, salaries, small business and the hustle economy
science-environment-vocab | Science and environment | vocabulary | B2 | - | cando.b2.vocabulary | Health campaigns, flooding, oil and the Delta, farming
arts-culture-vocab | Arts and culture | vocabulary | B2 | - | cando.b2.vocabulary, cando.b2.reading | Afrobeats, Afrobeat, highlife, fuji, Nollywood, comedy skits and festivals
word-building | Word building | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary | Compounds, reduplication and suffixes (wok, woka), and the high-tone compounds for indefinites (somebody, sometin)
ideophones-pcm | Ideophones | vocabulary | B2 | reduplication-pcm | cando.b2.vocabulary, cando.b2.listening | Sound-symbolic words for manner, intensity and completeness (kpatakpata 'completely', zawai 'sharply'), mostly from Nigerian languages
afrobeats-and-street-lexicon | Afrobeats and street words | vocabulary | B2 | idioms | cando.b2.vocabulary, cando.b2.listening | Words and phrases of Afrobeats, street-pop and skit culture, through the content filter; attested forms only. Recognition only.
fast-speech-reductions-pcm | Fast speech | pronunciation | B2 | connected-speech-pcm | cando.b2.phonology, cando.b2.listening | Fast, overlapping talk in skits, call-ins and vox pops; what drops out and what never does
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Linking points in an argument
concession-and-opposition | Concession and opposition | phrasing | B2 | argument-connectors | cando.b2.speaking | Even so, still, all the same, sha
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting others in and building on their ideas
hedging-and-nuance | Hedging and nuance | phrasing | B2 | obligation-must-suppose | cando.b2.speaking | Softening claims with e be like, fit, maybe and small
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction | Disagreeing without giving offence
reformulating | Reformulating | phrasing | B2 | - | cando.b2.interaction | Saying it another way when not understood (as in)
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text | cando.b2.mediation | Passing on a detailed argument from an English source in Naija
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | Opening, developing and closing an argument
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | common-verbs | cando.b2.vocabulary | Frequent verb and noun pairings (take, make, carry, give, put)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Where professional writing is in English, and where Naija now appears (BBC News Pidgin, advertising, public campaigns)
naija-in-media-and-politics | Naija in media and politics | register | B2 | continuum-shifting-pcm | cando.b2.listening, cando.b2.reading | BBC News Pidgin (since 2017), Wazobia FM, adverts and campaign speech in Naija
code-switching-for-effect | Switching for effect | register | B2 | continuum-shifting-pcm | cando.b2.interaction, cando.b2.speaking | Switching to Naija or to English for emphasis, humour, authority or closeness
```

### C1 (23 concepts)

```concepts
aspect-nuance-pcm | Aspect nuance | grammar | C1 | full-marker-system-pcm | cando.c1.grammar, cando.c1.listening | Inchoative readings of dey and don, aspect changes inside verb chains, and the factative default in discourse
stance-particles-nuance | Particles and stance | grammar | C1 | sentence-particles-o-sha, spoken-fillers | cando.c1.grammar, cando.c1.interaction | Fine stance distinctions between o, sha, ba, kwa, naw, sef and abi; vocative o after a name; particles in clefts
academic-lexicon | Academic lexicon | vocabulary | C1 | - | cando.c1.vocabulary, cando.c1.reading | Academic and technical Naija as used by Naija Wikipedia, NLA writing and science outreach
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs and cultural references, attested only, many translated from Nigerian languages
synonym-precision | Synonym precision | vocabulary | C1 | - | cando.c1.vocabulary | Choosing between near-synonyms (talk, yarn, tok; know, sabi)
lagos-street-slang | Street and youth slang | vocabulary | C1 | afrobeats-and-street-lexicon | cando.c1.vocabulary, cando.c1.listening | Fast-changing slang of Lagos streets, skits and social media; attested forms only. Recognition only.
expressive-intonation | Expressive intonation | pronunciation | C1 | tone-and-pitch-pcm | cando.c1.phonology | Pitch and stress for emphasis, irony and emotion, layered on lexical pitch
sung-and-chanted-naija | Naija in song | pronunciation | C1 | fast-speech-reductions-pcm | cando.c1.phonology, cando.c1.listening | Following Naija in Afrobeats, Fela's Afrobeat and street-pop, where melody reshapes word pitch and length. Recognition only.
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking | Persuading and debating at length
explaining-cultural-references | Explaining cultural references | phrasing | C1 | - | cando.c1.mediation | Explaining Nigerian references to outsiders without caricature
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms | cando.c1.interaction | Idioms used naturally in real time
irony-and-understatement | Irony and understatement | phrasing | C1 | - | cando.c1.listening | Recognising and using irony
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group discussion
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a story the Naija way, with con, naim, ideophones and audience particles
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | - | cando.c1.listening, cando.c1.online | Jokes, punning and skit humour
written-cohesion | Written cohesion | phrasing | C1 | - | cando.c1.writing | Linking longer written Naija text
yabis-and-banter | Yabis and banter | phrasing | C1 | interjections-and-clicks-pcm | cando.c1.interaction, cando.c1.listening | Teasing, roasting and verbal sparring (yabis): recognising play against real insult, and responding in kind
register-switching | Register switching | register | C1 | code-switching-for-effect | cando.c1.interaction | Moving smoothly between Naija, Nigerian English and local-language insertions to suit the listener
online-tone-and-register | Online tone and register | register | C1 | online-collaboration | cando.c1.online | Tone in comments and chats, where Naija signals warmth, humour or anger
strong-language-awareness | Strong language awareness | register | C1 | - | cando.c1.listening | The strength and social weight of insults and swear words in skits and lyrics; recognised, never taught for use. Recognition only.
literary-and-journalistic-register | Literary and journalistic register | register | C1 | - | cando.c1.reading | Naija in BBC News Pidgin features, poetry, fiction (from Ken Saro-Wiwa's Sozaboy on) and Nollywood scripts
religious-register-pcm | Naija in church and mosque | register | C1 | formal-register | cando.c1.listening, cando.c1.reading | Sermons, prayers and the Pidgin Bible: a large, distinctive register heard in many clips
```

### C2 (16 concepts)

```concepts
deep-naija-production | Using deep Naija by choice | grammar | C2 | deep-naija-recognition | cando.c2.grammar, cando.c2.speaking | Using first-language Delta forms deliberately, for storytelling, closeness or effect, with control
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The social and emotional weight of words
rare-and-literary-lexicon | Rare and literary lexicon | vocabulary | C2 | literary-and-journalistic-register | cando.c2.vocabulary, cando.c2.reading | Older and literary words, Fela's lyrics, Sozaboy and Delta storytelling
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Fine control of pitch and rhythm for meaning
regional-accents | Regional accents | pronunciation | C2 | regional-variety-recognition | cando.c2.phonology, cando.c2.listening | Every regional and diaspora accent at full speed, including Cameroonian and Ghanaian Pidgin for recognition. Recognition only.
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour | cando.c2.listening | Lyrics, skits, sayings and political catch-phrases alluded to in passing
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation, cando.c2.interaction | Guiding a group to agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | - | cando.c2.mediation, cando.c2.reading | Slant, register and irony in a text, skit or lyric
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance | cando.c2.speaking | Precise shades of meaning
genre-conventions | Genre conventions | phrasing | C2 | - | cando.c2.writing | Conventions of song, skit, sermon, news and column
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Handling hostility and misunderstanding online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.grammar | Restructuring smoothly around a difficulty while keeping full control of markers, clefts and reference
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching | cando.c2.mediation | What deep, middle and English-like speech, and regional colour, say about the speaker
institutional-and-diplomatic-register | Institutional register | register | C2 | professional-writing-register | cando.c2.writing | Institutional language, mostly English, and its Naija equivalents in public communication
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation, cando.c2.online | Mediating between Nigerians of different regions and languages, the diaspora and outsiders
language-status-and-standardisation | Status and standardisation | register | C2 | naija-in-media-and-politics | cando.c2.mediation, cando.c2.writing | The debate over official status, the NLA orthography and Naija in education, argued from several sides
```
