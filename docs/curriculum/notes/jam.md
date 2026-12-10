# Jamaican Patwa (jam): grammar and usage notes

```gate
language: jam
concepts: 189
written_by: Claude (AI), session 8 (languages B): author and resolver 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 on 9 Dec 2026
```

**Status:** file 2 of 5 of the jam curriculum (`docs/languages/STANDARD.md` §2.2). Written by
Claude (AI) on 9 December 2026, revised by the resolver after two independent AI reviews
(`docs/curriculum/reviews/jam.md`), then **migrated the same day** from the interim format
(`docs/curriculum/notes/README.md`) to the standard: one entry per concept of the map
(`docs/curriculum/jam.md`, 189 concepts), in map order, each with the five fields Form, Use,
Pitfalls, Teach and prove and Sources. The interim completeness table moved to the map's
"Completeness checklist", the pronunciation section to `docs/curriculum/phonology/jam.md`, and
the frequency plan to `docs/curriculum/frequency/jam.md`. **No Jamaican speaker or linguist has
checked any of this, and none is assumed or promised**; what an AI cannot settle is listed under
"Open questions and owner decisions" at the end.

**What the migration changed in substance** (the reviewers did not see these; listed again in
the review file, "Post-review changes (migration)"): the new concept `adverbs-jam` (A2 grammar)
and its entry; **Pitfalls** written for 131 entries whose interim block had no "Typical errors"
line, and **Form** for 7 register and phrasing entries that had none (all marked *(judgement)* or
tagged); **Use** filled from the map row's description for 60 vocabulary and pronunciation entries
whose block had no use line; **Sources** assembled for every entry from the map row's source cell
and the citations inside the block. Everything else is the interim text, regrouped into the five
fields (Band and Entry data under Form; Register boundary and Sensitivity under Use; Scoring and
minimal pairs under Teach and prove).

**Variety taught** (from the map, decision 1): the everyday **urban mesolect** of Kingston-area
speech (*did* past, *a* progressive, *a go* future, *dem* plural, English *-s* accepted). Western
and deeper forms (*wehn*, *en*, *de*) and English-leaning forms are accepted everywhere; deep
forms are taught for recognition. **Spelling** (decision 2): everyday English-based spelling is
the display default; the Cassidy/JLU phonemic spelling is the pronunciation layer; the grader
accepts both through one normalisation table.

**What was verified (9 Dec 2026):**
- APiCS language 8 (Farquharson 2013) through the CLDF export on GitHub: `parameters.csv`,
  `codes.csv`, `values.csv`, `examples.csv` downloaded and filtered for Jamaican; features 13,
  18, 24, 25, 26, 35, 41, 42, 64, 85–91, 99, 104–107, 124, 126 and examples 8-34, 8-36, 8-37,
  8-40, 8-41, 8-136, 8-138 to 8-140, 8-159, 8-160 read [V].
- **Resolver pass (same day):** features 17, 19, 29, 46, 47, 50, 52, 56, 84, 90, 95, 96, 102,
  103, 118, 120 and examples 8-4, 8-5, 8-11, 8-14, 8-17, 8-22 to 8-26, 8-31, 8-35, 8-44, 8-46,
  8-47, 8-49, 8-53, 8-59, 8-64, 8-65, 8-67, 8-69, 8-78, 8-81, 8-98, 8-119, 8-133 to 8-136, 8-139,
  8-140, 8-144, 8-145, 8-150, 8-153 to 8-158 and 8-197 read [V].
- **Migration pass (same day):** the four CLDF files downloaded again; the coded values of every
  feature cited in the map's coverage block (1–6, 8–13, 17–19, 21, 22, 24–26, 28–33, 36–43, 47,
  50–52, 54, 56, 58, 59, 62, 64, 73–78, 84–90, 92–98, 100–107, 120) and examples 8-1, 8-9, 8-10,
  8-13, 8-34, 8-40, 8-41 read [V].
- FineWeb-2 `jam_Latn` counted with bible.is removed [V computed]; the Patwa Wikipedia dump of
  1 December 2026 counted [V computed]; licence texts read in `frequency/jam.md`.
- English Wikipedia's "Jamaican Patois" article was **not** re-read (HTTP 429 on 9 Dec); claims
  from it are tagged [V 8 Dec] (read 8 December by the map's author).

**Evidence tags:** [V] read on the date given at a named source (URLs under Sources); [V computed]
computed from a named file; [V-doc] from another Okiri document (named); [I] the author's
knowledge, not checked; *(judgement)* a placement or policy choice. **No Patwa sentences** appear
in this file: forms are morphemes, function words and single citation forms used as labels.
Where a whole example helps, the APiCS example number is cited ("AP8 ex 8-67"), as the map does.
"AP8" is APiCS language 8; "FW2" is FineWeb-2 `jam_Latn`; "W" and "WO" are the Wikipedia
articles "Jamaican Patois" and "Cassidy/JLU orthography"; "map" is `docs/curriculum/jam.md`.

## How to read the entries

**Mastery rule** (`MasteryRule`; `docs/curriculum-map.md` §8): correct answers on **two
different days**, covering **both recognition and recall**, and, **for grammar, one productive
use** (a typed answer, Say it, or correct use in a scene). Concepts whose map description ends
"Recognition only." are mastered on recognition and comprehension evidence and are never asked
for in production. **Teach and prove** names items in these terms: **R** recognition item, **C**
recall item, **P** productive use (required for grammar). Where an entry names no R/C/P split,
the default applies: R and C on two different days, plus P for grammar. Where it names a scene,
simulation, role-play or Kiri conversation, that is the target item once Talk and Text scenes
exist; **until then the concept is proved on the lesson path only**, with a typed answer or a
Say-it prompt in the same frame. **Feed path:** the feed can supply recognition only today
(concept-tagged micro-lesson multiple-choice items); it cannot complete mastery of any concept
until concept-tagged recall checks, Say-it lines and scenes are built (`curriculum-map.md`, open
problem 3). No entry sets its own numeric threshold. Native-language notes in Pitfalls use en, es,
zh-Hans, hi, pt-BR, fr; where nothing language-specific is known, the note says "all".

## A1

### `no-inflection-jam`
- **Form:** no endings: one verb form, one noun form; meaning carried by separate words (*di*, *dem*, *a*, *did*, *a go*).
- **Use:** the frame for everything else; English *-s*, *-ed*, *-ing* heard in mesolect speech are English-leaning variants, accepted.
- **Pitfalls:** es, pt-BR, fr, hi: adding person or tense endings by analogy; en: carrying *-ed*/*-s* across and treating bare forms as "wrong".
- **Teach and prove:** taught as a reassurance card first, then proved through the marker concepts; recognition: spot the word that carries time; no standalone production test.
- **Sources:** map row: AP8 F40, F54 [V]; W [V 8 Dec].

### `pronouns-jam`
- **Form:** *mi, yu, im, shi, i/it* ("it"), *wi, unu, dem*; mostly one form for subject, object and possessor, with three exceptions: subject-only *ihn* and *dehn* (AP8 F17, taught in `connected-speech-jam`, B1) and English-leaning object/possessive *ar* (*har*) beside *shi* (AP8 F86 comment) [V]. *i* "it" is in ex 8-140 and *shi* (3SG.F) in ex 8-17 [V]; F13 codes "no gender distinctions" (100%) for the default lect [V].
- **Use:** *unu* is plural "you"; *shi* is the everyday feminine in town speech; *im* covers "she/it" in deeper speech; no politeness distinction (AP8 F18) [V].
- **Pitfalls:** en: *I/me* split, missing *unu*, missing *i* "it" by ear; es, pt-BR, fr: expecting a polite "you"; hi: expecting gendered agreement elsewhere.
- **Teach and prove:** chunk with greetings and `introducing-yourself`; R: *im* = he/she/it and *i* = it in clips; C: choose and type the pronoun for a pictured referent; P (grammar): *unu* for a group in a typed or Say-it answer. Feed: concept-tagged MC on pronoun reference.
- **Sources:** map row: W [V 8 Dec]; AP8 F13 (no gender distinctions, 100%), F17 (subject-only *ihn*, *dehn*), ex 8-17, 8-140, F86 comment [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `bare-verb-reading-jam`
- **Form:** the unmarked verb; reading depends on verb type (AP8 F51) [V-doc map].
- **Use:** state verbs (know, like, have) read as present; action verbs read as completed past; context and time words settle it.
- **Pitfalls:** en (central): reading an unmarked action verb as present; zh-Hans transfers well (aspect by context).
- **Teach and prove:** contrast pairs of state vs action verbs by label; R: "now or already?" on clip lines (feed: tagged MC); C: choose the reading; P: a typed past event with a bare action verb. Mastery is the app rule (preamble); no separate threshold.
- **Sources:** map row: AP8 F51 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `possessive-pronoun-before-noun`
- **Form:** possessor + noun, no marker (pronoun + noun, as *im* + *sister* in AP8 ex 8-65; AP8 F37, F38) [V].
- **Use:** everyday possession with pronouns and names; emphatic *fi*-forms wait for A2.
- **Pitfalls:** en: adding *'s* or *my*; fr, es, pt-BR: putting a **noun** possessor after the noun (*de*-phrases); pronoun possessors already come first in these languages (*mon*, *mi*, *meu*) [I], so only noun possessors need the warning.
- **Teach and prove:** after `pronouns-jam`; R: whose is it, from a clip; C: put possessor and noun in order; P: name two family members' things in `introducing-yourself`.
- **Sources:** map row: AP8 F37 (preceding word, 90%), F38 (no marking) [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `determiners-di-wan`
- **Form:** definite *di*; indefinite article *wahn* (everyday *wan*, nasal vowel) [V AP8 ex 8-46], distinct in sound from the numeral *wan* (final *n*) (AP8 F29 comment) [V]; English-leaning indefinite *a* is attested (AP8 ex 8-150, glossed INDF) [V] and **accepted** like the other mesolect forms (map decision 1).
- **Use:** *di* never inflects; bare noun for generic reference; no article before generic plurals.
- **Pitfalls:** hi, zh-Hans: omitting articles where *di* is needed; en: none to correct for *a*, but the learner must still recognise *wahn/wan* and separate the article *a* from the other *a*s by position (`progressive-a`).
- **Teach and prove:** with `plural-dem`; R: definite or not, in captions; C: pick the determiner; P: name shop items in `everyday-transactions` (either *wan* or *a* scores).
- **Sources:** map row: AP8 F9, F10, F28, F29, F30, ex 8-46, 8-150 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `plural-dem`
- **Form:** noun + *dem* (same word as "they"; AP8 F25 identity) [V]; English *-s* accepted (mesolect note) [V-doc map]; *dem* pluralises non-human nouns too (*pus-dem* ex 8-35, *lai dem* ex 8-156) [V].
- **Use:** marks definite plurals; generic plurals stay bare; *-s* plus *dem* also occurs.
- **Pitfalls:** en: *-s* only (accepted, but the learner must recognise *dem*); zh-Hans: partial transfer only: *-men* is limited to humans and pronouns, while *dem* also marks non-human definite plurals [I for Mandarin]; fr, es: plural on the article.
- **Teach and prove:** contrast *dem* "they" vs plural *dem* by position; R: "one or many?" listening; C: add the plural to a pictured noun; P: describe family members.
- **Sources:** map row: AP8 F22, F23, F25, ex 8-4, 8-31 [V]; AP8 mesolect note [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `zero-copula-adjectives`
- **Form:** subject + adjective, no linking word (AP8 F74) [V-doc map].
- **Use:** adjectives behave like state verbs and take markers (*did*, *a*, negation), but the readings differ: progressive *a*/*de* + adjective means "getting X" or "being X right now" (AP8 F52, ex 8-81 "becoming tired") [V], and the anterior + adjective is a simple past state. Recognised from A1; full nuance in `aspect-nuance-jam` (C1).
- **Pitfalls:** en, es, fr, pt-BR, hi: inserting a copula (*is*, *a*); all: reading progressive + adjective as a plain progressive; zh-Hans: positive transfer for the zero copula.
- **Teach and prove:** one of "three ways to say is" with `copula-a-identity` and `locative-de`; R: "is he tired, or getting tired?" items; C/P: sorting and producing the predicate type.
- **Sources:** map row: AP8 F74, F52, ex 8-81 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `copula-a-identity`
- **Form:** *a* before a noun predicate; English-leaning *is* accepted (AP8 F73) [V-doc map].
- **Use:** names, jobs, "what something is"; the same *a* is also the focus marker (B1), introduced later.
- **Pitfalls:** all: using *a* before adjectives; en: using *is* everywhere (accepted, but the sorting test needs *a*).
- **Teach and prove:** contrast with `zero-copula-adjectives`; production in `introducing-yourself` and `jobs-vocab`.
- **Sources:** map row: AP8 F73 (invariant copula) [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `locative-de`
- **Form:** *de* (everyday *deh*) for location; a place phrase can also stand as predicate (AP8 F75, F76, ex 8-59) [V].
- **Use:** "where someone or something is"; distinct from `progressive-de` (western, B1), which learners must not confuse.
- **Pitfalls:** es, pt-BR: *estar*-style overuse for states; en: *is* before places (accepted variant).
- **Teach and prove:** three-copula sorting; route-taxi and "where are you" items; R/C: choose the predicate type; P: say where something is (typed or Say it; a scene once scenes exist).
- **Sources:** map row: AP8 F75, F76 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `negation-no`
- **Form:** *no* before the verb or predicate (everyday *nuh*, *no*) (AP8 F100, F101) [V-doc map]; *nah/naa* (= *no* + progressive *a*, glossed NEG.PROG in AP8 ex 8-53) [V] met here as a recognition chunk.
- **Use:** single negator for statements; no auxiliary "do"; *nah* ("isn't doing", "won't") is the everyday way to decline in a transaction; its analysis and scope before markers come at A2 (`negation-with-markers`).
- **Pitfalls:** en: inserting *don't*/*didn't*; fr: two-part negation; hi: verb-final negation order; all: reading *nah* as English slang "no".
- **Teach and prove:** first with *waan*, *nuo*, *laik* chunks; R: *nuh* vs tag *nuh* later (`tag-questions-jam`) and *nah* as "not doing/won't" in clips; P: negate a like/dislike.
- **Sources:** map row: AP8 F100, F101, ex 8-53 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `progressive-a`
- **Form:** *a* (everyday *a*, *ah*) before the verb (AP8 F46, F47) [V-doc map].
- **Use:** ongoing action; also habitual and near-future readings by context; western *de* is the recognition variant.
- **Pitfalls:** en, es, fr: hearing *a* as an article; all: confusing the many *a*s: copula (`copula-a-identity`), progressive/habitual (here), focus (`focus-a-cleft`), the preposition "to/at" (`prepositions-ina-pan-wid`), the sentence-initial question *a* (`questions-jam`, AP8 ex 8-154) and the English-leaning indefinite article (`determiners-di-wan`, ex 8-150) [V].
- **Teach and prove:** after `bare-verb-reading-jam`; "doing now vs done" contrast; R: position-based discrimination of the *a*s staged across A1–B1 (before a verb, before a noun predicate, at the start of a question, before a place); P: say what someone is doing.
- **Sources:** map row: AP8 F46, F47 [V]; W (Bailey 1966: a, da, de) [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `future-a-go`
- **Form:** *a go*, fused *ago*, *guh* (AP8 ex 8-44, 8-97) [V-doc map]. English-leaning *wi* "will" before the verb for promises and volition is accepted and recognised [I] (verify; not attested in the APiCS examples).
- **Use:** plans and predictions; the everyday future.
- **Pitfalls:** en: reading *go* as motion; fr, es: future endings; all: reading preverbal *wi* "will" as *wi* "we" (position decides: *wi* "will" follows a subject) [I].
- **Teach and prove:** taught as a chunk; R: fused spellings in captions; P: a plan in `invitations-and-arrangements` (A2).
- **Sources:** map row: AP8 ex 8-44, 8-97 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `questions-jam`
- **Form:** no inversion, no "do"; polar questions by final rise (AP8 ex 8-155) or with a sentence-initial *a* that APiCS glosses Q (ex 8-154; its translation shows a focus reading, so it overlaps with focus *a*) [V]. Question words first: simple *wa/wah*, *we/weh*, *huu/who*, *wen*, *ou/how*, *wa mek* (why) [I forms], and the compounds *wich-paat* (where), *wa-taim* (when), *wich-wie* (how) (AP8 F19, "three compound expressions", ex 8-23 to 8-25) [V].
- **Use:** APiCS gives intonation-only polar questions a 50% share alongside the initial-particle strategy (F103) [V]; *a* before a fronted question word (ex 8-14) is very frequent [V].
- **Pitfalls:** en, fr: inversion or "do"; hi: question word in situ; zh-Hans: final particles where Patwa uses intonation; all: reading *a* + question word as progressive or copula.
- **Teach and prove:** with `question-intonation`; *a* + question word taught as an unanalysed recognition chunk at A1, analysed at B1 (`focus-a-cleft`); R: *weh* = where vs relative *weh* (B1); C: choose the question word, including the compounds; P: ask a price or a place in transactions.
- **Sources:** map row: AP8 F12, F19, F103, ex 8-14, 8-23 to 8-25, 8-154, 8-155 [V]; simple forms [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `have-gat-and-ave`
- **Form:** *gat*, *ave*; existential with an expletive subject (*yu*, *dem*, sometimes *wi*) + *gat/ave* (AP8 F64, ex 8-98) [V].
- **Use:** possession and "there is"; the pronoun in the existential carries attitude (AP8 F64 comment) [V-doc map].
- **Pitfalls:** en, es, fr: "there is" with a place word (*de*) or a copula; hi: dative possession.
- **Teach and prove:** possession first, existential recognition at A1 with production optional until A2 *(judgement)*; judgement call 5 in the map.
- **Sources:** map row: AP8 F64, F77, F78, ex 8-98 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `modals-waan-kyan`
- **Form:** *waan/waahn*, *kyan*, *kyaan/kyaahn* (WO [V 8 Dec]); the can/can't cue is pitch (AP8 F120 comment, after Cassidy 1961) [V] together with vowel length (long *aa* in the JLU spelling of "can't", WO [V 8 Dec]); the exact pitch shape is [I]; nasality is not a reliable cue, since AP8 writes positive "can" as *kyahn* too (ex 8-119) [V].
- **Use:** wants, abilities, permission; first chunks for transactions.
- **Pitfalls:** all: missing the can/can't contrast by ear; en: inserting *to* after *waan* (the *fi* frame comes at A2).
- **Teach and prove:** minimal-pair listening (labelled *kyan* vs *kyaahn*, length and pitch); P: a request in `everyday-transactions`; pronunciation tie-in to `stress-and-rhythm-jam`.
- **Sources:** map row: W [V 8 Dec]; WO [V 8 Dec]; AP8 F120 comment, ex 8-119 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified.

### `imperative-mek-wi`
- **Form:** bare verb; *no* + verb for prohibition; *mek wi* for "let's" (AP8 F56) [V-doc map]; softening *nuh* is in `tag-questions-jam`.
- **Use:** instructions, directions, group suggestions; softened with names and *please*.
- **Pitfalls:** en: *don't*; fr, es: imperative endings; all: bare imperatives sound rude without softeners.
- **Teach and prove:** follow-the-instruction listening; relay an instruction (mediation can-do); production of *mek wi* in group tasks.
- **Sources:** map row: AP8 F56 (normal imperative and negator) [V]; mek wi [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `prepositions-ina-pan-wid`
- **Form:** *ina/inna*, *pan/pon*, *wid*, *fi*, *a* (to/at), *fram* (FW2 counts *ina* 2,644, *inna* 982, *pan* 932, *pon* 613 without bible.is [V computed]).
- **Use:** location, accompaniment; *a* as "to/at" is one more *a* to separate by position.
- **Pitfalls:** en: *in/on* spellings (accepted English-leaning); es, pt-BR: *en* overuse; hi: postposition order.
- **Teach and prove:** picture-location items; variant spellings taught as equal; production in `directions-vocab`.
- **Sources:** map row: FW2 [M]; AP8 F4, F79, F80 [V]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `everyday-vocab`
- **Form:** the head of the frequency list (`frequency/jam.md`), ranks 1–~500 after function words, about 300 content lemmas *(judgement)*. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday spelling, JLU form, English gloss, origin flag (English, African, other), variant spellings; no gender/class/tone fields (none exist).
- **Use:** Patwa-only items (*nyam*, *pikni*, *yaad*) are front-loaded even when an English cognate exists (map, vocabulary targets).
- **Pitfalls:** en: assuming an English-looking word has its English sense (see `false-friends`); all: skipping the Patwa-only items (*nyam*, *pikni*, *yaad*) because an English cognate is known; heritage learners: knowing items by ear but not in everyday spelling *(judgement)*.
- **Teach and prove:** recognition first (English natives decode much on sight), then recall; separate receptive and productive mastery because cognate recognition inflates scores.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 contributing languages [V]; frequency list (to build); teaching and placement choices *(judgement)*.

### `numbers-time`
- **Form:** cardinals, prices in Jamaican dollars, clock time, dates; ordinals with suppletive *fos*, *sekan* and English-derived others (AP8 F35 comment) [V]; about 40 items. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); numerals sit at the head. *Entry data:* JLU forms (*wan, tuu, chrii*) for sound; everyday digits in writing.
- **Use:** Numbers, prices in Jamaican dollars, clock times and dates; ordinals first and second are suppletive (map row).
- **Pitfalls:** en: *th* in three (accepted English-leaning; the card shows the Patwa form).
- **Teach and prove:** R: price dictation by ear; C: type a heard price; production in `everyday-transactions`.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F35 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `family-vocab`
- **Form:** about 30 kin terms incl. *pikni/pickney*, grandparents, siblings (*breda*), aunty/uncle as address (AP8 F109 *pikni*) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU spelling, register tag (address term or not), origin flag.
- **Use:** links to `respect-and-address-terms`; heritage learners know many by ear.
- **Pitfalls:** en: using kin terms only for relatives, when aunty and uncle are also respectful address for older adults; all: reading *pikni* as a diminutive only *(judgement)*; the address uses are [I] (verify).
- **Teach and prove:** family-tree recognition; production in `introducing-yourself`.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F109 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `food-drink-vocab`
- **Form:** about 50 items: dishes, staples, fruit, drinks, the cook shop; *nyam* "eat" (AP8 F128) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, origin flag (several African-origin items), a culture note where the dish needs one.
- **Use:** Everyday Jamaican food and drink, the cook shop and the market; food also meaning starchy staples, tea meaning any hot drink (verify) (map row).
- **Pitfalls:** en: narrowing "food" and "tea" to their English senses; all: dish names learned without the culture note, so they are misread in clips *(judgement)*. *Senses to verify:* "food" for starchy staples, "tea" for any hot drink (map judgement call 6) [I].
- **Teach and prove:** picture match, menu reading; production in ordering scenes.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; senses [I] (verify); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `home-vocab`
- **Form:** about 40 items: rooms, yard, objects; *yaad* for home and for Jamaica (FW2 *yaad* 145× [V computed]; sense [I]). *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, English gloss, sense note for *yaad*.
- **Use:** The house, the yard and everyday objects; yaad for home and for Jamaica itself (map row).
- **Pitfalls:** all: taking *yaad* only as "yard", missing "home" and "Jamaica" (sense [I]); en: English spellings for Patwa sound shapes (accepted, but the JLU line must be read) *(judgement)*.
- **Teach and prove:** picture match; production in describing where you live.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `colors-vocab`
- **Form:** basic colour terms, invariable; green and blue distinct (AP8 F116) [V-doc map]; reduplicated colour forms (*yala~yala*, ex 8-40) [V] meet at B1. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU.
- **Use:** The basic colour terms, invariable like all adjectives; green and blue are distinct (map row).
- **Pitfalls:** es, fr, pt-BR: making colour words agree (Patwa adjectives are invariable, AP8 F40) [V]; all: inserting a copula before a colour predicate *(judgement)*.
- **Teach and prove:** picture match; production as predicates (no copula: links to `zero-copula-adjectives`).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F116 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `body-vocab`
- **Form:** about 30 parts; *han* covers hand and arm (AP8 F112) [V-doc map]; foot covering leg is [I] (verify). *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, sense-range note.
- **Use:** Body parts and saying where it hurts; han covers hand and arm, and foot covers foot and leg (verify foot) (map row).
- **Pitfalls:** en: narrowing *han*/*fut* to English senses (this feeds `false-friends`).
- **Teach and prove:** picture labelling with range check; production "where it hurts" (A2 `health-vocab`).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F112, F113 [V]; foot sense [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `clothing-vocab`
- **Form:** about 25 items incl. school uniform. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU; most are English cognates with Patwa sound shapes.
- **Use:** Clothes, shoes and school uniform (map row).
- **Pitfalls:** en: missing English cognates when they appear in Patwa sound shapes (*th*-stopping, vowel changes); all: spelling-only recognition that fails by ear *(judgement)*.
- **Teach and prove:** picture match; sound-correspondence spotting.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `weather-vocab`
- **Form:** sun, heat, breeze, rain, hurricane season; rain "falls" (AP8 F65) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, construction note for rain.
- **Use:** Sun, heat, breeze, rain and hurricane season; rain is said to fall rather than "it rains" (map row).
- **Pitfalls:** en, fr, es: dummy-subject "it rains" frames.
- **Teach and prove:** after `days-months-seasons`; listening to a weather clip; production of a one-line report.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F65 (rain falls) [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `places-town-vocab`
- **Form:** about 30 places; "town" for downtown and Kingston [I] (verify). *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, local sense note.
- **Use:** Shop, market, square, taxi and bus stop, church, school, clinic; town for downtown and for Kingston (verify) (map row).
- **Pitfalls:** all: taking "town" as any town where it means downtown or Kingston [I] (verify); en: English-only place words where a Patwa word is frequent *(judgement)*.
- **Teach and prove:** map tasks; production in directions.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `directions-vocab`
- **Form:** go/come, up/down, near/far, left/right, landmarks (AP8 F79, F84) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, serial-verb pattern note (*go*/*come* after another verb, A2).
- **Use:** Asking and giving simple directions with go and come, up and down, near and far (map row).
- **Pitfalls:** en: leaving out the directional *go*/*come* after another verb (AP8 F84: "come" and "go" directionals exist) [V]; any deixis difference from English is [I] *(judgement)*; all: missing the landmark-based way routes are given [I] *(judgement)*.
- **Teach and prove:** route-taxi listening; production giving a simple route.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F79, F84 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `jobs-vocab`
- **Form:** about 25 jobs incl. informal-economy roles (vendor, taxi man) [I]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU; used with *a* copula.
- **Use:** Naming common jobs with the copula a (map row).
- **Pitfalls:** all: dropping the copula *a* before a job noun, or using *a* before an adjective instead (`copula-a-identity`) *(judgement)*; en: formal job titles where an everyday term is used [I].
- **Teach and prove:** production with `copula-a-identity`; recognition in vox pops.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `days-months-seasons`
- **Form:** days, months, dates; rainy and hurricane seasons instead of four seasons [I]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU; days and months are English-derived.
- **Use:** Days, months, dates, and the rainy and hurricane seasons in place of four seasons (map row).
- **Pitfalls:** es, fr, pt-BR, hi: expecting four seasons where Jamaican talk uses rainy and hurricane seasons [I]; all: misreading English-derived day and month names in Patwa sound shapes *(judgement)*.
- **Teach and prove:** dates in listening; writing a date (A1 writing can-do).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `common-adjectives`
- **Form:** about 60 adjectives; degree words before or after; *likl/lili* (AP8 ex 8-9) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, comparative form where irregular.
- **Use:** The most frequent describing words, used as predicates with no linking verb, with degree words before or after them (map row).
- **Pitfalls:** all: inserting a copula before a predicate adjective (AP8 F74, no copula) [V]; es, fr, pt-BR: agreement endings (AP8 F40, none) [V]; all: putting a degree word on the wrong side (`adverbs-jam`, AP8 F8) [V].
- **Teach and prove:** as predicates without copula; production in `describing-people` (A2).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F8 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `common-verbs`
- **Form:** about 60 verbs, one form each: *nyam, tek, gi, nuo, mek, kom*, go, say, tell (FW2 counts) [V-doc map]. *Band:* ranks 1–1,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, state/action flag (drives `bare-verb-reading-jam`), serial-verb role flag.
- **Use:** The most frequent verbs, each with one invariable form (eat, take, give, know, make, come, go, say, tell) (map row).
- **Pitfalls:** es, fr, pt-BR, hi: conjugating; en: adding *-ed*/*-s* (accepted English-leaning, but the bare form is taught); all: ignoring the state/action flag, which decides the bare-verb reading (AP8 F51) [V].
- **Teach and prove:** the state/action flag is taught with each verb; recall and productive use with markers.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; FW2 [M]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `vowel-system-jam`
- **Form:** short *i e a o u* vs long *ii aa uu*; glides *ie uo ai ou*; no schwa (AP8 F121, F123; WO) [V-doc map].
- **Use:** Five short vowels, three long vowels and the gliding vowels heard in words like cake and boat; vowel length changes meaning, and there is no English schwa (map row).
- **Pitfalls:** en: reducing unstressed vowels to schwa (Patwa has none, AP8 F123) [V]; es, pt-BR, fr: ignoring length; all: pronouncing the glides of the cake- and boat-classes as English monophthongs *(judgement)*.
- **Teach and prove:** JLU letters as the sound key; discrimination before production; never scored against English vowels. *Scoring:* transcript-only today (word identity); later forced alignment on the JLU form for length and gross vowel identity (`docs/languages/jam.md` §4) [V-doc]. *Minimal pairs:* short/long *a/aa*, *i/ii*, *u/uu*; *ie* (cake-class) and *uo* (boat-class) glides vs English monophthongs.
- **Sources:** map row: WO [V 8 Dec]; AP8 F121, F123 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; readiness brief `docs/languages/jam.md` [V-doc]; teaching and placement choices *(judgement)*.

### `th-stopping`
- **Form:** English *th* corresponds to *t* and *d* (AP8 F127, no interdental fricatives) [V-doc map].
- **Use:** No th sounds: English th corresponds to t and d (thing, that, the); the English th is a marker of English, not of Patwa (map row).
- **Pitfalls:** en, es: treating *t*/*d* for *th* as an error to fix or as "lazy English" (content rule, `docs/languages/jam.md` §6) [V-doc]; all: reading the JLU *t*/*d* spellings with English *th* *(judgement)*.
- **Teach and prove:** framed as Patwa phonology, not "lazy English" (content rule); recognition first. *Scoring:* a produced English *th* is shown as an English-leaning realisation, never an error (map pronunciation notes). *Minimal pairs:* the *t*/*d* family for thing/that-class words, by label.
- **Sources:** map row: AP8 F127 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); readiness brief `docs/languages/jam.md` [V-doc]; teaching and placement choices *(judgement)*.

### `palatal-ky-gy`
- **Form:** *ky*, *gy* before some *a* vowels (can't-, girl-, cart-class) [V W 8 Dec]; w-glide after *b* in the boy-class (FW2 *bwoy* 95×, *bwai* 37× [V computed]; phonetics [I]), possibly also after *p* [I] (verify); *tr* and *dr* affricated to *chr* and *jr* (JLU *chrii* "tree", AP8 ex 8-140 [V]; *jr* [I]).
- **Use:** k and g followed by a y-glide before some a vowels (can't, girl, cart), the matching w-glide after b in words like boy, and tr and dr said as chr and jr (tree, three, dry); defining sounds of the language (map row).
- **Pitfalls:** en, es, fr: dropping the *y*-glide after *k*/*g* (accepted in English-leaning speech) and not recognising *ky*/*gy* words by ear *(judgement)*; the glide is not the can/can't cue (both forms have it; the cue is length and pitch, `stress-and-rhythm-jam`) [V 8 Dec, WO]; all: reading JLU *ch*/*j* before *r* as unrelated words *(judgement)*; the *p*-glide and *jr* are [I] (verify).
- **Teach and prove:** listening first; production accepted with or without glide or affrication in English-leaning speech. *Scoring:* later alignment can detect glide and affrication; today transcript-only. *Minimal pairs:* none for the glide (the can/can't pair differs by length and pitch, not the glide, and is taught in `stress-and-rhythm-jam`); glide vs no glide and *chr* vs *tr* as accepted realisations; the JLU spellings *ch*/*j* before *r* explained so the reading layer is not a surprise.
- **Sources:** map row: W [V 8 Dec]; AP8 ex 8-140, F35 comment [V]; w-glide and *dr* [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `h-variation`
- **Form:** *h* is a minor allophone (AP8 F130) [V-doc map]; dropped in central speech, kept in the west, sometimes added (WO) [V 8 Dec]. Recognition only.
- **Use:** h is unstable: absent in central speech and kept in the west, and sometimes added; a missing or extra h is never marked as an error. Recognition only (map row).
- **Pitfalls:** en: "correcting" a missing *h* or hearing an added *h* as a different word; fr: hearing every *h* as silent *(judgement)*. Never scored (recognition only).
- **Teach and prove:** R: the same word with and without *h*; C: match an *h*-less spelling to its word; no production target (map flag added in the resolver pass). *Scoring:* never marked wrong in either direction.
- **Sources:** map row: WO [V 8 Dec]; AP8 F130 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `final-consonants-jam`
- **Form:** cluster simplification in fast speech (just-, hand-, best-class) [I] alongside complex codas (AP8 F118, F119) [V-doc map]; the *s* + obstruent + sonorant onset pattern is in `continuum-pronunciation` (AP8 F118 comment) [V].
- **Use:** Final consonant clusters are often simplified in everyday speech (just, hand, best) though complex codas exist; the grader accepts both (map row).
- **Pitfalls:** zh-Hans: dropping codas everywhere, not only where speakers simplify; en: hearing simplified codas as different words (*jus*, *han*) *(judgement)*.
- **Teach and prove:** R: simplified forms in captions (*jus*, *han*); grader leniency rule documented. *Scoring:* both full and simplified codas accepted.
- **Sources:** map row: AP8 F118, F119 [V]; simplification [I] (verify); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `informal-spelling-conventions`
- **Form:** everyday English-based spelling (Miss Lou tradition): *wah gwaan, nuh, cyaan, deh, pickney* class [I spellings; FW2 shows *nuh* 618, *no* 2,749, *cyaan* 53, *kyaan* 13 without bible.is, V computed].
- **Use:** The English-based spelling most Jamaicans write in lyrics, captions and chat (the Miss Lou tradition): Okiri's display default; spellings vary and every common variant is accepted (map row).
- **Pitfalls:** all: looking for one correct spelling; en: reading everyday spellings with English values; heritage learners: knowing the words by ear but not recognising them written *(judgement)*.
- **Teach and prove:** reading captions from day one; variant-equivalence items ("same word?"); no single "correct" spelling. *Scoring:* every common variant accepted via the normalisation table (to build: `docs/languages/jam.md` §2) [V-doc].
- **Sources:** map row: AP8 language description [V]; W [V 8 Dec]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; readiness brief `docs/languages/jam.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `jlu-spelling-layer`
- **Form:** one symbol per sound; long vowels doubled; nasal vowels *-hn*; digraphs *ch sh ng zh* (WO) [V-doc map].
- **Use:** The Cassidy/JLU phonemic spelling (one letter or digraph per sound, long vowels doubled, nasal vowels written -hn) shown as a pronunciation layer; accepted by the grader, never required (map row).
- **Pitfalls:** en: reading JLU letters with English values (double vowels, *-hn*); all: thinking JLU is required in writing (it is accepted, never required) *(judgement)*.
- **Teach and prove:** shown under every taught word as the sound key (the S3 reading aid); fading in `phonology/jam.md`; recognition item: match JLU to audio. *Scoring:* JLU input accepted, never required.
- **Sources:** map row: WO [V 8 Dec]; W [V 8 Dec]; JLU09 [I]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `alphabet-and-spelling-aloud`
- **Form:** English letter names in a Jamaican accent [I].
- **Use:** Letter names (English letter names in a Jamaican accent) to spell a name, a street or a number plate aloud (map row).
- **Pitfalls:** es, fr, pt-BR, hi: using their own letter names; all: confusing the spoken letter names with Patwa words that sound alike *(judgement)*.
- **Teach and prove:** spelling a name or street aloud; dictation of a number plate. *Scoring:* transcript of letters.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `question-intonation`
- **Form:** a final rise with no other change marks a polar question (AP8 F103, ex 8-155) [V]; the other coded strategy, sentence-initial *a* (ex 8-154), belongs to `questions-jam`.
- **Use:** The final rise that turns a statement into a yes/no question with no other change; the other strategy, a sentence-initial a, is in questions-jam (map row).
- **Pitfalls:** zh-Hans: adding a final particle instead of the rise; en, fr: adding inversion or "do" on top of the rise; all: missing that a sentence-initial *a* marks a question (AP8 F103, ex 8-154) [V]; whether the *a*-question also rises is not described [I] *(judgement)*.
- **Teach and prove:** statement/question discrimination by ear; production paired with `questions-jam`. *Scoring:* coarse final-rise check after alignment; transcript cannot show it.
- **Sources:** map row: AP8 F103, ex 8-154, 8-155 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `introducing-yourself`
- **Form:** name with *a*-copula; origin and residence with *de*; job with *a*; family with *gat* (`have-gat-and-ave`).
- **Use:** first meeting, family video call between Jamaica and the diaspora. *Register boundary:* peers vs elders (greeting first, titles with elders).
- **Pitfalls:** all: *a* before an adjective or *de* before a job (mixing the three copulas); en: a full English *I am* frame (accepted, but the Patwa frame is the target); with elders, skipping the greeting first *(judgement)*.
- **Teach and prove:** chunk first; R: understand a clip introduction; C/P: a typed or spoken self-introduction covering name, place and one family fact.
- **Sources:** map row: CEFR (as French D3); teaching and placement choices *(judgement)*; map row and level placement [V-doc `docs/curriculum/jam.md`].

### `likes-and-dislikes`
- **Form:** *laik*, *lov*, negation with *no*; the pleaser-as-subject "sweet" frame.
- **Use:** chat, comments; the "sweet" construction for what pleases (AP8 F67 comment) [V-doc map].
- **Pitfalls:** en: subject/object roles in the "sweet" frame.
- **Teach and prove:** recognition of the "sweet" frame in clips; production of two likes and one dislike.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F67 comment (swiit) [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `everyday-transactions`
- **Form:** greeting first (`greetings-politeness`), *waan*, *kyan*, price question, numbers; *nah* to decline.
- **Use:** shop, cook shop, market stall, route taxi. *Register boundary:* greeting the vendor first is expected [I].
- **Pitfalls:** all: opening with the request before greeting the vendor (expected norm [I]); missing *kyan*/*kyaahn* by ear; reading *nah* as a plain "no" rather than "won't, not doing" *(judgement)*.
- **Teach and prove:** R: follow a purchase clip; C: complete the vendor exchange by typing the missing line; P: a typed or Say-it request with a price check; Kiri scene once scenes exist.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `simple-online-posts`
- **Form:** greeting, reaction, like/dislike in everyday spelling.
- **Use:** comment threads, group chat; forms are in English.
- **Pitfalls:** all: switching to JLU spelling in chat, where it almost never appears (map) [V-doc]; over-correcting everyday spellings towards English *(judgement)*.
- **Teach and prove:** write a two-line post; graded by normalisation, never spelling-penalised.
- **Sources:** map row: CEFR (as French D9); teaching and placement choices *(judgement)*; map row and level placement [V-doc `docs/curriculum/jam.md`].

### `relaying-simple-information`
- **Form:** imperative and number chunks.
- **Use:** passing on a name, time, price or place from an English sign or a person.
- **Pitfalls:** all: translating the English sign word for word instead of passing on the point; dropping numbers or names in the relay *(judgement)*.
- **Teach and prove:** mediation item: English sign in, Patwa relay out.
- **Sources:** map row: CEFR (as French D9); teaching and placement choices *(judgement)*; map row and level placement [V-doc `docs/curriculum/jam.md`].

### `greetings-politeness`
- **Form:** time-of-day greetings, the peer greeting *wah gwaan* (a lexicalised greeting formula, kept as a citation form) [I], thanks and leave-taking by label; greeting everyone on arrival [I].
- **Use:** time-of-day greetings, greeting elders properly, the peer greeting *wah gwaan* class [I], greeting everyone on arrival [I]. *Register boundary:* which greeting is peer-only vs respectful (map judgement call 12, verify).
- **Pitfalls:** all: using the peer greeting to an elder, or skipping the greeting on arrival (norms [I], map judgement call 12); en: treating greetings as optional small talk *(judgement)*.
- **Teach and prove:** chunk first; scene item choosing greeting by listener age.
- **Sources:** map row: [I] (verify norms against published descriptions and attested clips; AI-only review, open item); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `patwa-and-english`
- **Form:** no grammatical form: the concept is the continuum itself, from deep Patwa through the mesolect to Jamaican English (AP8 language description) [V-doc map]; markers that signal the position (*did*/*was*, *a*/*-in*, *dem*/*-s*) by label.
- **Use:** who uses Patwa and English, where; the continuum (AP8 language description) [V-doc map]. framing card: a full language, never "broken English" (`docs/languages/jam.md` §6) [V-doc]. *Register boundary:* official writing, school and the state in English; yard, street, family and most media talk in Patwa.
- **Pitfalls:** all: treating Patwa as "broken English" or slang (content rule, `docs/languages/jam.md` §6) [V-doc]; heritage learners: carrying the stigma of "talk properly"; en: assuming English is always the polite choice *(judgement)*.
- **Teach and prove:** R: sort real clip lines by where they sit on the continuum; C: given a named setting (a form, a family call), choose and state which language fits; no production of sentences required. Feed: tagged MC.
- **Sources:** map row: AP8 language description [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); readiness brief `docs/languages/jam.md` [V-doc]; teaching and placement choices *(judgement)*.

## A2

### `anterior-did`
- **Form:** *did* before the predicate (mesolect; AP8 mesolect note) [V-doc map]; FW2 *did* 1,914 vs *en* 685, *wehn* 68 without bible.is [V computed].
- **Use:** with states and adjectives: simple past; with action verbs: past-before-past or emphatic completed past.
- **Pitfalls:** en: *did* as emphatic English "did"; all: overusing *did* with action verbs where the bare verb is the past.
- **Teach and prove:** contrast with `bare-verb-reading-jam`; timeline items; production of a past state.
- **Sources:** map row: W [V 8 Dec]; AP8 mesolect note [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `marker-combinations`
- **Form:** *did a* (past progressive), *did a go* (past future); fixed order before the verb [I]; western equivalents in AP8 ex 8-66 [V-doc map].
- **Use:** "was doing", "was going to".
- **Pitfalls:** all: wrong order; fr: compound-tense analogies.
- **Teach and prove:** order-building items with marker labels; recognition in stories.
- **Sources:** map row: AP8 ex 8-66 [V]; mesolect forms [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `completive-don`
- **Form:** *don* before (or after) the verb (AP8 F43) [V-doc map].
- **Use:** finished, already done; with *did* in combinations at B2.
- **Pitfalls:** en: reading *don* as "done" participle with "have"; zh-Hans: positive transfer (cf. *le*).
- **Teach and prove:** "finished or not?" listening; production in routine talk.
- **Sources:** map row: AP8 F43 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `habitual-yuusta`
- **Form:** bare verb or *a* for present habits; *yuusta/useta* for past habits (W *juusta*) [V-doc map].
- **Use:** routines now and then.
- **Pitfalls:** en: *used to* plus *to*-verb shapes; es, pt-BR: imperfect endings.
- **Teach and prove:** then-vs-now contrast; production about childhood routines.
- **Sources:** map row: W [V 8 Dec]; AP8 F47, F48 [V]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary].

### `negation-with-markers`
- **Form:** *neva* (didn't, any past; NEG.PST in AP8 ex 8-197) [V], *nah/naa* (*no* + *a*; NEG.PROG, AP8 ex 8-53) [V], *no* before *did* and *a go* (W [V 8 Dec], AP8 F50 "same TAM marking in negated clauses", ex 8-78) [V]; FW2 *neva* 373, *nah* 208, *naa* 211 [V computed].
- **Use:** *neva* is the everyday past negative, not only "never"; *nah* is "isn't doing" and "won't" (met as an A1 chunk in `negation-no`).
- **Pitfalls:** en (central): reading *neva* as "never"; all: *nah* as English slang "no".
- **Teach and prove:** explicit misreading drill; R before C; P: negate a past event with *neva* (typed or Say it); map judgement call 4 keeps the future-negative use of *nah* to verify.
- **Sources:** map row: W [V 8 Dec]; AP8 F50, ex 8-53, 8-78 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary].

### `negative-concord-jam`
- **Form:** negative indefinites (*notn/nutten*, *nobadi*) and the negative determiner *no* before a noun keep *no* on the verb (AP8 F102, ex 8-26 NEG have NEG sense, ex 8-144 NEG.ANT … NEG lie, ex 8-153) [V]; FW2 *notn* 136, *nutten* 115, *nobadi* 68 [V computed].
- **Use:** standard grammar, not an error; *no* + noun is the most frequent concord pattern [V for attestation; frequency claim I].
- **Pitfalls:** en: "correcting" to single negation; fr: positive transfer (*ne… rien*).
- **Teach and prove:** framed explicitly as grammar; R, then C; P: one typed concord frame with *no* + noun.
- **Sources:** map row: AP8 F102, ex 8-26, 8-144, 8-153 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `fi-possessive`
- **Form:** *fi* + pronoun before the noun; *fi*-pronoun alone for "mine/yours" (AP8 F37, F39) [V-doc map].
- **Use:** contrastive possession ("my own, not yours").
- **Pitfalls:** all: using *fi*-forms everywhere (sounds emphatic).
- **Teach and prove:** contrast with `possessive-pronoun-before-noun`; "whose is it?" items.
- **Sources:** map row: AP8 F37, F39 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `demonstratives-dis-dat`
- **Form:** *dis*, *dat* before the noun; reinforcers *ya* (here), *de* (there) after (AP8 F5, ex 8-49) [V-doc map].
- **Use:** the demonstrative replaces *di*.
- **Pitfalls:** all: *di* + *dis* doubling; en: *th* forms (accepted English-leaning).
- **Teach and prove:** pointing items; production in shopping.
- **Sources:** map row: AP8 F5, F31, F32, F33 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `reflexive-self`
- **Form:** pronoun + *self* (*miself*, *unuself*); intensifier and reflexive identical (AP8 F87, F88, ex 8-136) [V].
- **Use:** reflexive and emphasis; not reciprocal (`reciprocals-jam`).
- **Pitfalls:** es, fr, pt-BR: clitic *se*; en: *myself* spelling (accepted).
- **Teach and prove:** recognition of both uses; production of a reflexive action.
- **Sources:** map row: AP8 F87, F88 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `comparatives-dan`
- **Form:** *-a* on adjectives of up to two syllables (AP8 F41 comment) [V], *more* for longer ones, standard with particle *dan* or *dahn* (F42, ex 8-64 *dahn*, ex 8-65 *dan*) [V]; equality *as*/*same like* (FW2 *same like* 16× [V computed]; use [I]).
- **Use:** comparing prices, people, places; superlative [I].
- **Pitfalls:** en: *than* with *th* (accepted); hi: postposed standard; zh-Hans: *bi*-order.
- **Teach and prove:** compare-two-items cards; R/C: choose and type the comparative; P: compare two items in shopping or describing people.
- **Sources:** map row: AP8 F41, F42, ex 8-64, 8-65 [V]; superlative [I]; *same like* attested 16× in FW2 without bible.is [V computed]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified.

### `serial-verbs-jam`
- **Form:** two verbs, one subject: direction with *go/kom* (AP8 F84, ex 8-133) [V], *kyar(i)* + *kom* for "bring" (*kyar* in AP8 ex 8-145, 8-154 [V]; JLU citation *kyari* [I]), *gi* in second position for recipients (F86) [V].
- **Use:** everyday motion and transfer; *kya* is a spoken reduction, shown only as an everyday spelling.
- **Pitfalls:** en, fr, es: adding *and* or *to*; zh-Hans: positive transfer.
- **Teach and prove:** chunk the commonest chains; R: picture items for direction; P: a typed or spoken "bring" chain.
- **Sources:** map row: AP8 F84, F86, ex 8-133, 8-154 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `haffi-obligation`
- **Form:** *haffi/afi* before the bare verb (W) [V-doc map]; FW2 *haffi* 142, *afi* 89 [V computed].
- **Use:** strong obligation; "should" with *fi* waits for B1.
- **Pitfalls:** en: *have to* with person forms.
- **Teach and prove:** rules and duties items; production in arrangements.
- **Sources:** map row: W [V 8 Dec]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary].

### `fi-purpose`
- **Form:** *fi* + verb for purpose and after *waan* and similar verbs (W, AP8 ex 8-5) [V-doc map].
- **Use:** "to, in order to".
- **Pitfalls:** en: *to* (accepted English-leaning but the *fi* frame is taught).
- **Teach and prove:** after `prepositions-ina-pan-wid`; production of reasons and wants.
- **Sources:** map row: W [V 8 Dec]; AP8 ex 8-5 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary].

### `time-clauses-wen`
- **Form:** *wen*, *afta*, *bifuo/before*, *til*, *from* (since) [I].
- **Use:** linking events in time.
- **Pitfalls:** all: tense backshift habits from their L1.
- **Teach and prove:** sequencing items; feeds `sequencing-a-story`.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified.

### `quantifiers-nuff`
- **Form:** *nof/nuff*, *likl*, some, every, none, any before the noun (AP8 ex 8-35) [V-doc map].
- **Use:** amounts in daily talk.
- **Pitfalls:** en: *nuff* read as "enough" only.
- **Teach and prove:** picture amounts; production in shopping.
- **Sources:** map row: AP8 ex 8-35 [V]; others [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `associative-plural-dem`
- **Form:** name + *-dem* (associative = additive plural marker, AP8 F24, ex 8-36) [V]; *an dem* "and the rest" (FW2 188 hits, mixed uses [V computed]; sense [I]).
- **Use:** "Rose and her group", "X and company"; very frequent in family talk.
- **Pitfalls:** en, es, fr: reading name + *dem* as "them"; zh-Hans: partial transfer: Mandarin has an associative-like *-men* with names in some uses, but it is human-only and not a general plural [I].
- **Teach and prove:** R first (one person or a group?); C: choose the reading; P: refer to a family group by name.
- **Sources:** map row: AP8 F24 (associative = additive plural marker), F25 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified.

### `indefinite-pronouns-jam`
- **Form:** *smadi/smaddy* (somebody; AP8 ex 8-159) [V], *sinting* (something), *evribadi*, *eniting* [I]; FW2 *smadi* 142, *smaddy* 85, *sinting* 78 [V computed].
- **Use:** everyday reference to unknown people and things; negatives via `negative-concord-jam`.
- **Pitfalls:** en: decoding *sinting* (not a cognate shape); all: dropping *no* with negative forms.
- **Teach and prove:** recognition in clips; production in describing an event.
- **Sources:** map row: AP8 ex 8-159 [V]; FW2 [V computed]; others [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified.

### `tag-questions-jam`
- **Form:** tag *iihn* (WO [V 8 Dec]; FW2 47× [V computed]), a tag built on *no* + *true* [I]; softening or urging *nuh* after an imperative or request [I].
- **Use:** seeking agreement; softening a command (*nuh* after the verb is not negation; it follows `imperative-mek-wi`).
- **Pitfalls:** all: reading post-verbal *nuh* as "not"; en: English *isn't it* (accepted).
- **Teach and prove:** contrast pre-verbal *no* (negation) vs post-verbal *nuh* (softener) by position; R first; C: add the tag; P: a softened request (typed or Say it).
- **Sources:** map row: WO [V 8 Dec]; FW2 [V computed]; [I]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified.

### `adverbs-jam`
- **Form:** frequency adverbs after the verb and its object (verb, object, adverb: *aaftin* "often" in AP8 ex 8-13; F11 "verb – object – adverb", 100%) [V]; manner adverbs in the same slot [I] (F11 covers frequency adverbs only); degree words with predicative adjectives only, some before (*tuu* "too", ex 8-9), some after (*bad* "very", ex 8-10), coded 50/50 (F8 comment: "only predicative adjectives … may be modified with a degree word") [V]; no adverb-forming ending in everyday speech: a bare adjective serves as a manner adverb [I] (verify). Added in the STANDARD migration (9 Dec 2026).
- **Use:** saying how often and how something is done, and how much a quality holds; post-adjectival *bad* is an intensifier, "very", not "bad" (ex 8-10 "The food is very hot") [V]; any further stance reading is [I].
- **Pitfalls:** en: adding *-ly* (accepted as English-leaning, not taught), and putting a frequency adverb between subject and verb *(judgement)*; es, fr, pt-BR: adverb-forming endings (*-mente*, *-ment*); all: a degree word on the wrong side of the adjective, or before an attributive adjective, which AP8 has no example of (F8 comment) [V]; en: reading post-adjectival *bad* as "bad" (`false-friends`) *(judgement)*.
- **Teach and prove:** after `common-adjectives` and `common-verbs`; R: "how often?" and "how much?" items on clip lines (feed: tagged MC); C: place the adverb or degree word in a given frame (choose-the-position); P (grammar): one typed or Say-it answer with a frequency adverb after the object or a degree word with a predicate adjective. Mastery follows the preamble rule.
- **Sources:** APiCS language 8 (Farquharson 2013), features 8 and 11 with their comments and examples 8-9, 8-10, 8-13, read 9 Dec 2026 in the CLDF export (`values.csv`, `codes.csv`, `examples.csv`) [V]; the no-ending claim is the author's knowledge [I]; placement at A2 *(judgement)*.

### `shopping-money-vocab`
- **Form:** about 40 items: shops, markets, change, phone credit, bank apps. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU; English-only items tagged `en`.
- **Use:** Shops, markets, prices in Jamaican dollars, change, phone credit and bank apps (map row).
- **Pitfalls:** all: hearing prices in Jamaican dollars with the wrong order of magnitude; en: English shop terms where the Patwa word is the frequent one *(judgement)*.
- **Teach and prove:** price dialogues; production in `online-transactions`.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `travel-transport-vocab`
- **Form:** about 40: route taxis, buses, parishes, town vs country. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, parish names as proper nouns.
- **Use:** Route taxis, buses, roads, parishes and travelling between town and country (map row).
- **Pitfalls:** all: assuming a route taxi works like a private taxi (shared, fixed routes [I]); parish names in English sound shapes misheard by ear *(judgement)*.
- **Teach and prove:** route-taxi scene; map items.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `health-vocab`
- **Form:** about 40: symptoms, clinic, pharmacy, home remedies; body part as subject of "hurt" (AP8 F66) [V-doc map]. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU, construction note.
- **Use:** Symptoms, the clinic and the pharmacy, and home remedies; the body part as the subject of "hurt" (map row).
- **Pitfalls:** en, fr: an "I have a headache" frame where Patwa makes the body part the subject of "hurt" (AP8 F66) [V] (es *me duele la cabeza* already has the body part as subject [I]); all: narrowing *han*/foot to English senses (`false-friends`).
- **Teach and prove:** "where does it hurt" production with the Patwa frame.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F66 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `daily-routine-vocab`
- **Form:** about 40 activities and chores. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* state/action flag for verbs.
- **Use:** Daily activities, chores and the order of the day (map row).
- **Pitfalls:** es, fr, pt-BR: reflexive verbs carried over for daily actions (Patwa uses *self* only for reflexive meaning, AP8 F87) [V]; all: marking habits with endings instead of the bare verb or *a* *(judgement)*.
- **Teach and prove:** routine description with habitual markers.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `leisure-sports-vocab`
- **Form:** about 40: athletics, cricket, football, dominoes, music, church and community events. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU.
- **Use:** Athletics, cricket, football, dominoes, music and dance, church and community events (map row).
- **Pitfalls:** en (US): assuming baseball and American-football terms; all: English sport words where Jamaican talk uses its own (athletics and cricket terms [I]) *(judgement)*.
- **Teach and prove:** vlog and sports-clip listening.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `describing-people`
- **Form:** about 40 appearance and character words, incl. attitude and manners terms [I]. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* connotation flag (some are insults; links to `strong-language-awareness` for the strongest).
- **Use:** Appearance and character, including Jamaican words for attitude and manners (map row).
- **Pitfalls:** all: inserting a copula before adjectives; en: missing praise and blame words whose sense differs from English ("bad" as praise, `false-friends`); judging appearance words without their register tag *(judgement)*.
- **Teach and prove:** describe a person in clip; avoid body-shaming items *(judgement)*.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `feelings-vocab`
- **Form:** about 30; *vex* for angry; fear with either experiencer or stimulus as subject (AP8 F68) [V-doc map]. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* construction note per emotion verb.
- **Use:** Emotions and states; vex for angry; fear as subject or the experiencer as subject (map row).
- **Pitfalls:** en: "vex" read as mildly annoyed rather than angry [I]; all: one fixed subject for "fear" where Patwa allows either the experiencer or the stimulus (AP8 F68) [V].
- **Teach and prove:** emotion recognition in clips; production of one's own state.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F68 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `nature-and-animals-vocab`
- **Form:** about 40: hills, rivers, sea, crops, yard animals; sex word before the animal for male/female (AP8 F117) [V-doc map]. *Band:* ranks 1,001–2,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* everyday + JLU.
- **Use:** Hills, rivers, sea, crops, yard animals; the sex word before the animal for male and female (map row).
- **Pitfalls:** es, fr, pt-BR: gender endings for male and female animals, where Patwa puts the sex word before the animal (AP8 F117) [V]; all: English plural *-s* only (accepted) without *dem* *(judgement)*.
- **Teach and prove:** picture match; country-life vlog listening.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F117 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `nasal-vowels-jam`
- **Form:** nasal vowels where final *n* is lost: subject forms *ihn*, *dehn* (AP8 F17) [V], the article *wahn* vs numeral *wan* (F29 comment) [V], *kyaahn* (WO [V 8 Dec]); F122 "present in a prominent way" [V-doc map].
- **Use:** Vowels that turn nasal where a final n is lost (the subject forms of im and dem, the negative of can, the indefinite article wahn); written -hn in JLU, not in everyday spelling (map row).
- **Pitfalls:** en, es, hi: not recognising *dehn* as the subject-only variant of *dem* (they are one pronoun, AP8 F17 comment) [V]; all: using nasality as the can/can't cue (it is not reliable: AP8 writes positive "can" *kyahn* too, ex 8-119) [V]; reading JLU *-hn* as a consonant *(judgement)*.
- **Teach and prove:** discrimination first; JLU *-hn* as visual cue. *Scoring:* later alignment on JLU; today transcript-only. *Minimal pairs:* *wan*/*wahn* (numeral vs article, F29 comment) [V]; *dem*/*dehn* is a variant pair, not a contrast (*dehn* is subject-only, *dem* is used in every position, F17 comment) [V]; the can/can't pair is cued by length and pitch, not nasality (`stress-and-rhythm-jam`).
- **Sources:** map row: AP8 F17, F29 comment, F122 [V]; WO [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `stress-and-rhythm-jam`
- **Form:** full vowels in unstressed syllables, no schwa reduction (F123) [V-doc map]; rhythm type not established [I]; pitch and length on the one well-known can/can't pair (AP8 F120 comment: "most works have only one (and the same) example") [V]; published pitch-accent analyses exist and are contested [I].
- **Use:** Full vowels in unstressed syllables, with no English-style reduction; pitch and length, not lexical tone, separate the one well-known pair can and can't (published pitch-accent analyses exist and are contested) (map row).
- **Pitfalls:** en: reducing unstressed vowels; zh-Hans: assigning lexical tones (Patwa has none, AP8 F120) [V]; all: missing the length and pitch cue of the can/can't pair *(judgement)*.
- **Teach and prove:** shadowing; no tone teaching (zh-Hans learners must not assign tones). *Scoring:* coarse rhythm only after alignment. *Minimal pairs:* *kyan*/*kyaahn* by length and pitch.
- **Sources:** map row: AP8 F120 comment ("most works have only one (and the same) example"), F123 [V]; rhythm type and pitch-accent literature [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `everyday-connectors`
- **Form:** *an*, *bot*, *ar*, *kaaz/bikaaz* (because), *so*, *den*, *tu*/*aalso* [I forms].
- **Use:** joining simple sentences in talk and short messages. *Register boundary:* neutral; English *because*/*and* accepted as mesolect.
- **Pitfalls:** all: overusing "and" where the frame uses *so*/*den*; en: accepted English *because* used to avoid *kaaz* every time (decision 3) *(judgement)*; the connector forms are [I].
- **Teach and prove:** R: which connector joins these two clip lines; C: type the missing connector; P: two joined sentences in a short message.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `invitations-and-arrangements`
- **Form:** *a go*, *waan*, *kyan*, *mek wi*.
- **Use:** inviting, accepting, declining, fixing time and place. *Register boundary:* declining politely to elders.
- **Pitfalls:** all: a bare "no" to decline an elder's invitation without softening; reading *a go* as motion rather than future *(judgement)*.
- **Teach and prove:** R: follow an invitation clip; C/P: type an invitation and a polite decline with a time and place (lesson path; Kiri scene once scenes exist).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `online-transactions`
- **Form:** *waan* + item, *ou moch*-type price question by label, *kyan* for delivery requests.
- **Use:** ordering and paying via messaging or a vendor's social page; forms and receipts in English. *Register boundary:* friendly vendor chat in Patwa; form fields stay English.
- **Pitfalls:** all: writing the form fields in Patwa (forms and receipts are in English); mixing vendor chat and form registers *(judgement)*.
- **Teach and prove:** R: read a vendor's reply; C/P: type an order message (graded through normalisation); English form fields left English.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `relaying-the-main-point`
- **Form:** main point + one detail joined with *an*/*bot*; reporting with *se* is analysed at B1 (`complement-se`).
- **Use:** an English notice, sign or voice note relayed as a Patwa summary to a friend. *Register boundary:* informal relay; the English source is read, not translated word for word (this is where `cando.a2.reading` is served).
- **Pitfalls:** all: word-for-word translation of the English notice; relaying several details and losing the main point *(judgement)*.
- **Teach and prove:** R: read the English notice; C/P: type or say the main point in Patwa; graded on content, not spelling.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `group-task-language`
- **Form:** *mek wi* for suggestions; a what-do-you-think question built from question word *wa* + *yu* + a verb of thinking (*tingk*) [I].
- **Use:** suggestions and asking opinions in a shared task. *Register boundary:* peers in a group chat; with elders, suggestions are softened.
- **Pitfalls:** all: bare suggestions to older group members without softening; en: an English what-do-you-think frame instead of the question-word-first Patwa frame *(judgement)*.
- **Teach and prove:** R: follow a group-chat exchange; C/P: type a suggestion and an opinion question (lesson path); group-chat scene once scenes exist.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `polite-requests`
- **Form:** *please*, *kyan* + bare verb, *beg* (as in "beg a favour") [I] (verify), a name or title as softener; by label only.
- **Use:** asking politely: *please*, *kyan*, *beg* (as in "beg a favour") [I] (verify). *Register boundary:* bare imperatives to elders are rude [I].
- **Pitfalls:** all: bare imperatives to elders or strangers (rude [I]); en: English "could you possibly" frames that sound stiff in Patwa *(judgement)*; *beg* in requests is [I] (verify).
- **Teach and prove:** request scene with an elder vs a peer.
- **Sources:** map row: [I] (verify); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `informal-messages`
- **Form:** everyday spellings (*nuh*, *deh*, *yuh*), common abbreviations [I], emoji-and-text norms.
- **Use:** texts and social media: free spelling, abbreviations, English mixing; JLU almost never [V-doc map]. *Register boundary:* peers only; messages to institutions are in English.
- **Pitfalls:** all: JLU spelling in chat (almost never used there) [V-doc map]; using Patwa messages to institutions, which are written in English *(judgement)*.
- **Teach and prove:** R: read real comment spellings (attested only); C/P: write a message graded through normalisation.
- **Sources:** map row: AP8 language description [V]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `respect-and-address-terms`
- **Form:** Miss + first name, Mister, aunty, uncle; peer address terms by label [I]; no pronoun politeness distinction (AP8 F18) [V].
- **Use:** Miss + first name, Mister, aunty, uncle; peer address terms; no pronoun politeness (AP8 F18) [V]. *Register boundary:* using a first name alone to an elder is disrespectful [I] (verify).
- **Pitfalls:** all: a first name alone to an elder (disrespectful [I], verify); es, pt-BR, fr: looking for a polite pronoun, which Patwa does not have (AP8 F18) [V].
- **Teach and prove:** address-choice items by listener; heritage learners often know these.
- **Sources:** map row: AP8 F18 [V]; titles [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

## B1

### `anterior-en-wehn`
- **Form:** *en*, *ben*, western *wehn* (AP8 ex 8-11, 8-66, 8-69) [V]; fused negative anterior *nehn* (NEG.ANT, ex 8-78, 8-144) and reduced *ehn* (ANT, ex 8-67) [V]; FW2 *en* 685 (ambiguous with English "and" spellings), *wehn* 68, *ben* 14 [V computed].
- **Use:** the anterior of deeper and western speech; in songs, stories, rural talk. Recognition only.
- **Pitfalls:** all: hearing *en* as "and" and *nehn* as a name or "nine"; en: *ben* as "been".
- **Teach and prove:** recognition only: map to *did* (and *nehn* to *neva*/*no did*); grader accepts if produced; needs the FE-21 exemption (curriculum README).
- **Sources:** map row: AP8 language description, ex 8-11, 8-66, 8-67, 8-69, 8-78, 8-144 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `progressive-de`
- **Form:** *de* before the verb (AP8 ex 8-18; APiCS default lect) [V-doc map].
- **Use:** western/deeper progressive, same meaning as *a*; collides in form with `locative-de`. Recognition only.
- **Pitfalls:** all: reading progressive *de* as "there".
- **Teach and prove:** recognition by position (before a verb vs before a place); accepted if produced.
- **Sources:** map row: AP8 language description, ex 8-18 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `conditional-wuda`
- **Form:** *wuda* (reduced *uda*, AP8 ex 8-67) [V], *kuda*, *shuda* (AP8 F75 comment *shuda*) [V]; others [I].
- **Use:** would, could, should, incl. "would have" readings (with the anterior: *uda ehn* in ex 8-67) [V].
- **Pitfalls:** en: adding *have*; fr, es: conditional endings; all: missing *uda* as a form of *wuda*.
- **Teach and prove:** hypothetical-plan items; R: *uda* in clips; P: one typed hypothetical in `hopes-plans-ambitions`.
- **Sources:** map row: AP8 F75 comment, ex 8-67 [V]; [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `if-clauses`
- **Form:** *if*, *ef* (FW2 counts, map; *ef* in AP8 ex 8-67 [V]) with *wuda/uda* in the main clause.
- **Use:** real conditions with plain markers; unreal and past-counterfactual conditions take the anterior in the if-clause (*did* or *en*; *neva* in the negative) and *wuda/uda* + anterior in the main clause (ex 8-67: *ef* … *neva* …, *uda ehn de*) [V]; mesolect *did* in the if-clause [I] (verify).
- **Pitfalls:** es, fr, pt-BR: subjunctive or tense-shift transfer.
- **Teach and prove:** real vs unreal sorting; R: counterfactual frame by label; P: one typed real and one unreal condition.
- **Sources:** map row: AP8 ex 8-67 [V]; FW2 [M]; mesolect *did* in the if-clause [I] (verify); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified.

### `relative-clauses-weh`
- **Form:** *we/weh*, *huu/who* for people; preposition stranded at the end (AP8 F92–F94, ex 8-98, 8-141) [V-doc map]; FW2 *weh* 947 [V computed].
- **Use:** subject and object relatives; *weh* also means "where".
- **Pitfalls:** fr, es: pied-piped prepositions; hi: correlative structures.
- **Teach and prove:** combine-two-clauses items; recognition of *weh* = where vs relative.
- **Sources:** map row: AP8 F92, F93, F94 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `focus-a-cleft`
- **Form:** *a* + focused phrase fronted (AP8 F104, cleft with copula before focus, ex 8-156) [V]; with question words (ex 8-14) [V], already met as an A1 chunk in `questions-jam`.
- **Use:** "it's X who/that"; very frequent in questions.
- **Pitfalls:** all: missing that this *a* is not progressive, "to", or the article; the full list of *a*s is in `progressive-a`.
- **Teach and prove:** "which part is stressed?" items; R: analyse the A1 chunk; P: a typed focused answer.
- **Sources:** map row: AP8 F104 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `causative-mek`
- **Form:** *mek* + bare verb (AP8 ex 8-44) [V-doc map]; *wa mek* = why.
- **Use:** cause, let, jussive "let him".
- **Pitfalls:** en: *make … to*; fr: *faire* order transfers well.
- **Teach and prove:** cause/permission items; *wa mek* recognition.
- **Sources:** map row: AP8 ex 8-44 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `complement-se`
- **Form:** *se/seh* after speech verbs, where it is required except after *se* "say" and *piik* "speak" (AP8 F95 comment, ex 8-145) [V]; after know/think it is optional and zero is "generally" taken as the mesolect form (F96 comment, ex 8-197) [V]; FW2 *se* 1,975, *seh* 1,103 [V computed].
- **Use:** introduces reported content.
- **Pitfalls:** en: reading *se* as "say" every time; all: adding *se* after *se* "say".
- **Teach and prove:** R by position; C: insert or omit *se*; P: in `expressing-opinion` (zero after think scores).
- **Sources:** map row: AP8 F95 and F96 comments, F98, ex 8-145, 8-197 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `reported-speech-jam`
- **Form:** *se* for statements, *if* and question words for questions; no forced backshift [I] (verify).
- **Use:** relaying talk; mediation can-do.
- **Pitfalls:** es, fr, pt-BR, en: backshifting markers.
- **Teach and prove:** relay items from audio; graded on content and frame.
- **Sources:** map row: [I] (verify); forms and senses tagged [I] are the author's knowledge, unverified.

### `passive-and-impersonal`
- **Form:** passive without verbal coding (patient as subject with a plain verb, ex 8-140) and *get*-passive (ex 8-139), 50% each in AP8 F90 [V]; impersonal *dem*.
- **Use:** agent-less events; "they say" with *dem*.
- **Pitfalls:** en, fr, es: *be* + participle; all: reading the plain-verb passive as active.
- **Teach and prove:** "who did it?" recognition; production of an impersonal report.
- **Sources:** map row: AP8 F90, ex 8-140 [V]; get-passive [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `reduplication-jam`
- **Form:** attenuating and class-changing reduplication (*yala~yala*, *swiit~swiit*; AP8 F26, ex 8-40, 8-41) [V]; plurality *buk-buk* (ex 8-34) [V]; distributive numerals *wan-wan* (F34) [V-doc map].
- **Use:** "-ish", "spotted with", things that have the quality; one by one.
- **Pitfalls:** hi, zh-Hans: intensifying instead of attenuating reading.
- **Teach and prove:** meaning-choice items; recognition before production.
- **Sources:** map row: AP8 F26, F34 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `fi-should-and-modal-nuance`
- **Form:** subject + *fi* (should, supposed to) (W) [V-doc map]; *mos* (must, likelihood; FW2 *mos* 40 [V computed]); *kuda* (possibility) [I].
- **Use:** obligation and expectation vs probability.
- **Pitfalls:** all: confusing purpose *fi* and modal *fi* (position decides).
- **Teach and prove:** position-contrast items; hedged claims at B2.
- **Sources:** map row: W [V 8 Dec]; others [I]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified.

### `reciprocals-jam`
- **Form:** *wan aneda* after the verb, optionally with *dem* before it (AP8 F89, special construction based on "other", ex 8-138) [V]; FW2 *wan aneda* 23× [V computed].
- **Use:** "each other"; the *-self* forms are reflexive, not reciprocal.
- **Pitfalls:** es, fr, pt-BR: reciprocal *se*; en: *each other* (accepted English-leaning).
- **Teach and prove:** after `reflexive-self`; contrast reflexive/reciprocal pictures; production with fight, love, help-class verbs.
- **Sources:** map row: AP8 F89 (special reciprocal based on "other") [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026].

### `work-and-study-vocab`
- **Form:** about 60: work, school, CSEC exams, hustling, job search. *Band:* ranks 2,001–3,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* English-only admin terms tagged `en`.
- **Use:** Work, school, exams (CSEC), hustling and the vocabulary of a job search (map row).
- **Pitfalls:** all: school and exam terms from other systems (CSEC is the regional exam) [I]; "hustling" taken in its negative English sense only [I] *(judgement)*.
- **Teach and prove:** interview and vox-pop listening.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `technology-internet-vocab`
- **Form:** about 40: phone, data, credit, apps, posting, going viral (mostly English loans in Patwa sound shapes). *Band:* 2,001–3,000 of the normalised list (`frequency/jam.md`), with English-only items tagged `en`. *Entry data:* everyday + JLU, English source word.
- **Use:** Phones, data, apps, posting and going viral (map row).
- **Pitfalls:** all: English loans pronounced with English vowels instead of Patwa sound shapes; spelling English loans in JLU in chat *(judgement)*.
- **Teach and prove:** R: comment-thread reading; C: recall the word for a pictured action.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `housing-vocab`
- **Form:** about 40: renting, yard, family land, building a house [I]. *Band:* 2,001–3,000 (`frequency/jam.md`). *Entry data:* everyday + JLU; culture note on family land [I].
- **Use:** Renting, the yard, family land and building a house (map row).
- **Pitfalls:** all: "yard" read only as a garden; family land read as a commercial term (sense [I]) *(judgement)*.
- **Teach and prove:** R: a landlord or building-site clip; C: recall; problem-solving scene with a landlord once scenes exist.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `everyday-admin-vocab`
- **Form:** about 30: offices, IDs, forms (in English), talked about in Patwa. *Band:* 2,001–3,000 (`frequency/jam.md`); English-only form terms tagged `en`. *Entry data:* English form term + how it is said in Patwa talk.
- **Use:** Offices, IDs and forms, all in English; talking about them in Patwa (map row).
- **Pitfalls:** all: writing forms in Patwa (they are in English); en: formal English office terms where Patwa talk about them uses everyday words *(judgement)*.
- **Teach and prove:** R: read an English form label; C: explain it in Patwa (mediation).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `false-friends`
- **Form:** English-looking words with Jamaican ranges: *han*, foot, *vex*, tea, "bad" as praise [I senses; *han* AP8 F112 V-doc map]; contents keyed by native language (es/pt-BR/fr learners also meet English false friends). *Band:* ranks 2,001–3,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* sense-range note and English-sense contrast.
- **Use:** English-looking words with Jamaican meanings or ranges (hand and foot, vex, tea, bad as praise in slang) (map row).
- **Pitfalls:** en (central): narrowing *han*, foot, *vex*, tea and "bad" to English senses (*han* AP8 F112 [V]; the others [I]); es, pt-BR, fr: double false friends through English *(judgement)*.
- **Teach and prove:** sense-choice items in context; counterweight to cognate over-confidence.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F112 [V]; others [I] (verify); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `word-origins-jam`
- **Form:** African-origin (Akan, Kikongo, Gbe), Senegambian *nyam*, Spanish and older English words (AP8 contributing languages, F109, F110, F128) [V-doc map]; about 30 culture cards. Recognition only. *Band:* outside the rank bands (selected by origin, not frequency). *Entry data:* origin field with source; no folk etymologies without a source *(judgement)*.
- **Use:** Words from African languages (Akan, Kikongo, Gbe, a Senegambian source for eat), from Spanish and from older English, and what they say about history. Recognition only (map row).
- **Pitfalls:** all: presenting an origin claim as settled when it is only proposed (attested origins only); treating African-origin words as exotic rather than everyday *(judgement)*.
- **Teach and prove:** R: match a word to its origin card; C: recall the meaning; never produced as a test (map flag added in the resolver pass).
- **Sources:** map row: AP8 contributing languages, F109, F110, F128 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `faith-and-folk-belief-vocab`
- **Form:** about 40: church life and denominations, Revival and Kumina, customs around death (wakes, nine-night [I]), folk-belief words (*duppy/dopi*); FW2 *duppy* 40, *dopi* 14, *kumina* 9, *obeah* 24 [V computed]. *Band:* ranks 2,001–3,000 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward. *Entry data:* sense, community, sensitivity flag.
- **Use:** Church life and denominations, Revival and Kumina as Afro-Jamaican religions, customs around death, and folk-belief words such as duppy; obeah explained as legally and socially sensitive, never played for laughs (map row). *Sensitivity:* obeah is legally and socially sensitive [I] (verify current law); never played for laughs; Rastafari as faith is cross-referenced to `rastafari-iyaric`.
- **Pitfalls:** all: treating obeah or *duppy* talk as a joke (content rule) [V-doc `docs/languages/jam.md` §6]; conflating Revival, Kumina and Rastafari; legal status of obeah [I] (verify).
- **Teach and prove:** recognition and explanation items; production limited to neutral church and custom words *(judgement)*.
- **Sources:** map row: FW2 [V computed]; senses and customs [I] (verify); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; readiness brief `docs/languages/jam.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `connected-speech-jam`
- **Form:** fused and shortened markers and pronouns: *ihn*, *dehn*, *ago*, *nah* (AP8 F17) [V-doc map]; FW2 *ihn* 14, *dehn* 22 (rare in writing) [V computed].
- **Use:** How pronouns, markers and negators shorten and fuse at normal speed (the subject forms ihn and dehn, ago, nah), and how everyday spelling writes them (map row).
- **Pitfalls:** all: not recognising *ihn*/*dehn* as subject forms of *im*/*dem* (AP8 F17) [V]; hearing fused *ago* or *nah* as one unknown word *(judgement)*.
- **Teach and prove:** slow vs normal-speed pairs; caption-spelling mapping. *Scoring:* transcript shows the fused or full form; both accepted.
- **Sources:** map row: AP8 F17 [V]; [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `continuum-pronunciation`
- **Form:** deep, middle and English-like realisations of the same word: vowels, *th*, *h*; deep-speech *v*→*b* (AP8 F190 comment: older varieties used the voiced bilabial plosive where speakers now use [v]) [V, read in the migration]; *s* + obstruent + sonorant onsets with the sonorant dropped in conservative lects (AP8 F118 comment, straight-class) [V].
- **Use:** The same word said in a deep, a middle and an English-like way (vowels, th, h, v against b, and s-clusters with the sonorant dropped); hearing all three and choosing the middle one (map row).
- **Pitfalls:** en: hearing deep realisations as errors; all: aiming at the English-like realisation as "correct"; *v*~*b* and the *s*-cluster drop are [I]/[V] as noted in Form *(judgement)*.
- **Teach and prove:** "which one is more English?" listening; target the middle one. *Scoring:* the card scores against the set of realisations and shows which one the learner used (map pronunciation notes). *Minimal pairs:* families by label: *v*/*b*, *str*/*s.chr*/*s.ch*, *th*/*t*.
- **Sources:** map row: W continuum [V 8 Dec]; AP8 F118 comment (*s*-clusters) [V]; *v*~*b* [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `spoken-fillers`
- **Form:** clause-final tag, clause-initial *so*/*den*, hesitation fillers.
- **Use:** fillers and tags of talk (you know, so, then, isn't it; *iihn* WO [V 8 Dec]). *Register boundary:* natural in talk; over-use sounds put on.
- **Pitfalls:** all: overusing tags and fillers so speech sounds put on; en: English fillers only, which are accepted but miss the Patwa tags *(judgement)*.
- **Teach and prove:** R: spot fillers in call-ins; C: choose the filler that fits; natural use in speaking tasks (not over-used).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; WO iihn [V]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `idioms`
- **Form:** each idiom stored as a citation form with its clip source and English gloss.
- **Use:** frequent idioms, taught only from real clips with timestamps, never invented (map). *Register boundary:* register tag per idiom (peer-only, neutral, rude).
- **Pitfalls:** all: translating idioms word for word; using a peer-only or rude idiom in a neutral setting (register tag per idiom) *(judgement)*.
- **Teach and prove:** R: meaning-in-context items; C: match idiom to situation; each idiom carries its clip source.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `sequencing-a-story`
- **Form:** *did*, *den*, *afta*, *wen*.
- **Use:** retelling what happened (a trip, a quarrel, a clip). *Register boundary:* neutral; storytelling style deepens at C1.
- **Pitfalls:** en: marking every past event with *did* (the bare action verb already reads as past, AP8 F51) [V]; all: losing the order by omitting *den*/*afta* *(judgement)*.
- **Teach and prove:** R: order the events of a clip; C/P: retell three events in order (typed or Say it).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `expressing-opinion`
- **Form:** think/say (*tingk*, *se*) + optional complementiser *se* (`complement-se`).
- **Use:** giving and asking for opinions in comments and talk. *Register boundary:* softened with elders.
- **Pitfalls:** all: blunt opinions to elders without softening; en: forcing *se* after every verb of thinking (zero is the usual mesolect choice, AP8 F96 comment) [V].
- **Teach and prove:** R: whose opinion is it, in a call-in; C/P: a typed comment-thread reply giving an opinion; spoken opinion with Kiri once scenes exist.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `cause-and-consequence`
- **Form:** because, so, that is why; *wa mek* for why (`causative-mek`).
- **Use:** explaining why and what followed. *Register boundary:* neutral.
- **Pitfalls:** all: reading *wa mek* as "what make" rather than "why"; en: English "that is why" frames used throughout (accepted, not the target) *(judgement)*.
- **Teach and prove:** R: cause-effect linking in a clip; C/P: join a cause and a result in one typed answer.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `complaints-and-problems`
- **Form:** problem statement + request by label (*kyan* + verb, *please*), with an address term for the listener; no fixed formula [I].
- **Use:** firm but polite complaint (shop, taxi, landlord). *Register boundary:* escalation to quarrel style is C1 (`labrish-and-tracing`), not taught for use here.
- **Pitfalls:** all: escalating into quarrel style (C1 recognition, `labrish-and-tracing`) instead of a firm polite complaint; en: over-formal English complaint frames *(judgement)*.
- **Teach and prove:** complaint scene.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `hopes-plans-ambitions`
- **Form:** *a go*, *wuda*, *waan*, and *hope* + complementiser *se*.
- **Use:** plans, wishes and ambitions (school, work, migration, family). *Register boundary:* neutral; with elders, plans are framed respectfully.
- **Pitfalls:** all: reading *a go* as motion; en: "I hope that" frames that force *se* (*hope* + complementiser *se* is optional) [I]; plans to elders framed without respect *(judgement)*.
- **Teach and prove:** R: a vlog about plans; C/P: type or say two plans and one wish (lesson path; Kiri scene once scenes exist).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `online-comments-and-replies`
- **Form:** agreement and disagreement openers by label, tags, interjections.
- **Use:** reacting, agreeing, disagreeing and joking in comment threads (everyday spelling). *Register boundary:* peer register; mocking crosses into `labrish-and-tracing`, not taught for use.
- **Pitfalls:** all: mocking replies that cross into quarrel style; JLU spelling in comments, where everyday spelling is the norm [V-doc map] *(judgement)*.
- **Teach and prove:** R: read real comments (attested, not invented); C/P: type a reply.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `summarising-a-short-text`
- **Form:** *se*-reporting, connectors, main point first.
- **Use:** English news item or post retold in Patwa (the `social-news` English-source model) [V-doc `docs/languages/jam.md` §3.3]. *Register boundary:* informal retelling, not a formal summary.
- **Pitfalls:** all: translating the English text line by line instead of retelling the main point; dropping the source attribution *(judgement)*.
- **Teach and prove:** R: read the English item; P: type or say a three-point Patwa retelling, graded for content and Patwa frame.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; readiness brief `docs/languages/jam.md` [V-doc]; teaching and placement choices *(judgement)*.

### `checking-understanding`
- **Form:** repeat requests, confirmation tags (`tag-questions-jam`), reformulation openers by label.
- **Use:** checking and confirming what was said; asking someone to repeat. *Register boundary:* repeat requests to elders are softened.
- **Pitfalls:** all: bare repeat requests to elders; en: "pardon"-type English frames only; confirmation tags misread as real questions *(judgement)*.
- **Teach and prove:** R: spot the clarification request in a clip; C/P: type a confirmation question; clarification scene once scenes exist.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `informal-go-between`
- **Form:** *im se* reporting, switching to English for the other party.
- **Use:** relaying between a Patwa speaker and an English-only (or other) speaker. *Register boundary:* the switch to English for the outsider is expected, not a lapse.
- **Pitfalls:** all: treating the switch to English for the outsider as a lapse (it is expected); relaying in the first person instead of reporting with *im se* *(judgement)*.
- **Teach and prove:** R: what did each side say; C/P: relay one turn each way in typed form (lesson path only until scenes exist; three-party scene later).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `kiss-teeth-and-interjections`
- **Form:** interjection + situation (surprise, annoyance, sympathy).
- **Use:** the kiss-teeth click (AP8 F108) [V-doc map] and common interjections; when they are rude. *Register boundary:* kiss-teeth at an elder is highly disrespectful [I] (verify).
- **Pitfalls:** all: producing the kiss-teeth click at an elder (highly disrespectful [I], verify); reading every interjection as rude; en: missing that the click carries strong meaning (AP8 F108) [V].
- **Teach and prove:** R: meaning and rudeness of a heard click or interjection; C: choose or type the interjection that fits a described situation; the click itself is never drilled for production (concept stays productive for the interjections).
- **Sources:** map row: AP8 F108 [V]; interjections [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `formal-register`
- **Form:** fuller forms, fewer fused markers, more English-leaning vocabulary.
- **Use:** formal settings switch to Jamaican English; formal Patwa on radio, in the JNT and JLU texts (AP8 description; JNT) [V-doc map]. *Register boundary:* court, school and office talk in English; radio and church in either.
- **Pitfalls:** all: assuming formal Patwa does not exist (radio, the JNT and JLU texts use it) [V-doc map]; using fused markers in formal talk *(judgement)*.
- **Teach and prove:** R/C: "which would you use here?" items.
- **Sources:** map row: AP8 language description [V]; JNT [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `continuum-shifting`
- **Form:** marker swaps (*did*/*was*, *a*/*-in*), pronoun swaps, *th* vs *t*.
- **Use:** switching to Jamaican English and back within a conversation; English never a mistake. *Register boundary:* what each direction signals (distance, authority, closeness).
- **Pitfalls:** all: treating a switch to English as a mistake, or switching so often that the Patwa frame is lost; heritage learners: shifting to English under pressure *(judgement)*.
- **Teach and prove:** R: spot-the-switch in clips; C: explain what the switch signals.
- **Sources:** map row: W continuum [V 8 Dec]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `regional-variety-recognition`
- **Form:** the marker pairs and *h* by label.
- **Use:** western vs central/eastern (*de* vs *a*, *wehn* vs *en*, *h*) (AP8 description; WO) [V]. Recognition only. *Register boundary:* western forms are correct Patwa and accepted if produced.
- **Pitfalls:** all: hearing western *de* or *wehn* as errors (they are correct Patwa, AP8 default lect) [V]; confusing progressive *de* with locative *de* *(judgement)*.
- **Teach and prove:** R: west or central?; C: map a western marker to its central equivalent; no production required (flag added in the resolver pass).
- **Sources:** map row: AP8 language description [V]; WO h [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `diaspora-patwa-recognition`
- **Form:** loan words by label with their Jamaican source.
- **Use:** London, Toronto, New York Patwa; Patwa words in MLE and Toronto slang (W) [V 8 Dec]. Recognition only. *Register boundary:* diaspora use often differs in meaning or register.
- **Pitfalls:** UK and Canadian learners: assuming MLE or Toronto-slang meanings are the Jamaican ones; all: using diaspora forms as if they were Jamaican norms *(judgement)*.
- **Teach and prove:** R: recognition items; heritage and UK learners get "where it comes from" cards.
- **Sources:** map row: W diaspora influence [V 8 Dec]; [I]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

## B2

### `predicate-cleft-jam`
- **Form:** *a* + verb fronted with a copy left in the clause (AP8 F105, ex 8-157, 8-158) [V]; not possible in temporal clauses (F99) [V].
- **Use:** emphasis on the action or its degree.
- **Pitfalls:** all: deleting the copy; hi, zh-Hans: unfamiliar structure.
- **Teach and prove:** recognition first; production of one doubled-verb focus.
- **Sources:** map row: AP8 F105 [V]; F99 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `full-marker-system`
- **Form:** all combinations (past future, past conditional, completive + past) (AP8 F43–F49) [V-doc map]; the counterfactual *wuda/uda* + anterior + progressive (ex 8-67) [V]; other combinations [I] (verify).
- **Use:** fine time reference in narratives.
- **Pitfalls:** all: order errors.
- **Teach and prove:** timeline items; P: a typed narrative with two combined markers.
- **Sources:** map row: AP8 F43 to F49 [V]; combinations [I] (verify); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `topic-and-dislocation`
- **Form:** topic first, picked up by a pronoun (*im*, *dem*, *i*) [I].
- **Use:** argument and storytelling; also the spoken G28 device: reference tracking with *im*/*dem*/*i* and ellipsis of a shared subject across turns [I].
- **Pitfalls:** fr: positive transfer (dislocation); en: resisting the resumptive pronoun; all: losing track of which *im* is meant.
- **Teach and prove:** R: "who is *im* here?" items on call-in stretches; P: a typed two-sentence argument with a dislocated topic and a resumptive pronoun.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified.

### `take-and-give-chains`
- **Form:** *tek* + second verb, instrument of the second verb, no resumptive (AP8 F85, ex 8-134) [V]; *gi* in second position, recipient only (F86, ex 8-135) [V]; double-object order (F60, F61, F69) [V-doc map].
- **Use:** instruments and recipients.
- **Pitfalls:** en, es, fr: *with* and *to* prepositions.
- **Teach and prove:** picture items; production of an instrument chain.
- **Sources:** map row: AP8 F60, F61, F69, F85, F86 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `deep-patwa-recognition`
- **Form:** *im* for every third-person singular, whatever the gender, and for "it" (AP8 F13 "no gender distinctions"; ex 8-15 *im* = "she", "him", "it") [V]; plural stays *dem*; *a* as preposition and copula, deeper vowels and vocabulary (AP8 description, F13) [V-doc map]. Recognition only.
- **Use:** rural speech, folk song, oral storytelling.
- **Pitfalls:** all: reading deep *im* (any third-person singular: he, she, it; AP8 ex 8-15) as "him" only [V]; reading *a* as an article where it is a preposition or copula *(judgement)*.
- **Teach and prove:** recognition with gloss support; needs the FE-21 exemption.
- **Sources:** map row: AP8 language description, F13 [V]; W [V 8 Dec]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `news-and-media-vocab`
- **Form:** about 80 terms heard in call-ins, vox pops and retellings. *Band:* 3,001–4,500 (`frequency/jam.md`); English-loan topical words enter on demand. *Entry data:* everyday + JLU, English source.
- **Use:** News words as heard in Patwa call-ins, vox pops and retellings of English news (map row).
- **Pitfalls:** all: English news terms read with English sound shapes; missing the Patwa paraphrases used on call-ins *(judgement)*.
- **Teach and prove:** R: call-in listening; C: recall in a retelling.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `society-politics-vocab`
- **Form:** about 80: elections, parishes, parties, crime, community, the language debate. *Band:* ranks 3,001–4,500 of the normalised Patwa list (`frequency/jam.md`); Patwa-only items pulled forward.
- **Use:** Elections, parishes, parties, crime and community, and the language debate (map row). *Sensitivity:* party politics balanced *(judgement)*.
- **Pitfalls:** all: party-political terms used with a slant (balance rule); English institutional terms where Patwa talk uses everyday words *(judgement)*.
- **Teach and prove:** vox pops; summarising.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; W [V 8 Dec]; teaching and placement choices *(judgement)*.

### `business-and-economy-vocab`
- **Form:** about 60: prices, wages, remittances, tourism, the informal economy. *Band:* 3,001–4,500 (`frequency/jam.md`). *Entry data:* everyday + JLU, English source.
- **Use:** Prices, wages, remittances, tourism, the informal economy (map row).
- **Pitfalls:** all: "hustling" and informal-economy terms read with English connotations [I]; remittance terms misread *(judgement)*.
- **Teach and prove:** R: interview listening; C: recall in a summary.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `science-environment-vocab`
- **Form:** about 60: hurricanes, drought, sea, farming. *Band:* 3,001–4,500 (`frequency/jam.md`). *Entry data:* everyday + JLU, English source.
- **Use:** Hurricanes, drought, the sea and farming (map row).
- **Pitfalls:** all: technical English terms where Patwa talk uses descriptive everyday words; hurricane and drought terms without the local frame *(judgement)*.
- **Teach and prove:** R: disaster-preparedness clips; C: recall.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `arts-culture-vocab`
- **Form:** about 60: reggae, dancehall, mento, ska, dub poetry, theatre, festivals. *Band:* 3,001–4,500 (`frequency/jam.md`). *Entry data:* everyday + JLU, culture note.
- **Use:** Reggae, dancehall, mento, ska, dub poetry, theatre and festivals (map row).
- **Pitfalls:** all: merging reggae, dancehall, mento and ska; using genre words as slang without their cultural meaning *(judgement)*.
- **Teach and prove:** R: culture interviews; C: recall.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `word-building`
- **Form:** compounds, reduplication (AP8 F26) [V], English-derived suffixes; about 30 patterns. *Band:* patterns, not ranked items. *Entry data:* pattern label, meaning, attested examples only.
- **Use:** Compounds, reduplication and the main English-derived suffixes (map row).
- **Pitfalls:** es, fr, pt-BR: expecting derivational endings; all: reading reduplication as plural only (it attenuates and changes word class, AP8 F26) [V].
- **Teach and prove:** R: decode-the-compound items; C: give the meaning of a new compound.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F26 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `dancehall-and-music-lexicon`
- **Form:** lyric vocabulary through the dancehall content filter (`docs/languages/jam.md` §6) [V-doc]; about 80 items. Recognition only. *Band:* outside the rank bands (selected by attestation in lyrics). *Entry data:* attested lyric source, register and content flag.
- **Use:** Words and phrases of reggae and dancehall lyrics, through the content filter. Recognition only (map row).
- **Pitfalls:** all: producing lyric slang or slackness outside songs (recognition only); taking lyric meanings as everyday ones *(judgement)*.
- **Teach and prove:** song cards; never production drills of slackness or violence terms.
- **Sources:** map row: [I]; readiness brief `docs/languages/jam.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `fast-speech-reductions`
- **Form:** what drops at speed (vowels, codas, *h*) and what never drops (markers' presence) [I]. Recognition only.
- **Use:** Fast, overlapping talk in comedy, call-ins and vox pops; what drops out and what never does. Recognition only (map row).
- **Pitfalls:** all: thinking markers drop at speed and so missing them; hearing reduced forms as new words *(judgement)*; what drops is [I].
- **Teach and prove:** comedy and call-in clips at full speed with JLU toggle; R: restore the full form. This is the only concept serving `cando.b2.phonology` (open questions below, item 13). *Scoring:* listening only.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `argument-connectors`
- **Form:** first/next/also, *bot*, *so*, *kaaz*, English-leaning *however* (accepted).
- **Use:** linking points in a structured spoken argument (call-in, debate). *Register boundary:* spoken argument in Patwa; written argument usually in English.
- **Pitfalls:** all: written English connectors in spoken Patwa argument (accepted, not the target); overusing *so* *(judgement)*.
- **Teach and prove:** R: spot the moves in a call-in; C: choose the connector; P: a typed three-point argument.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `concession-and-opposition`
- **Form:** even so, still, all the same; *bot* + concession [I forms].
- **Use:** conceding a point while holding a position. *Register boundary:* neutral.
- **Pitfalls:** all: conceding so strongly that the position is lost; en: English concessive frames throughout *(judgement)*; concessive forms are [I].
- **Teach and prove:** R first; C: choose the concessive frame; P: one typed concession.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `facilitating-a-discussion`
- **Form:** questions to named people, opinion questions (question word *wa* + a verb of thinking) by label, agreement tags.
- **Use:** inviting others in and building on their ideas. *Register boundary:* elders invited first [I].
- **Pitfalls:** all: inviting peers before elders (expected order [I]); en: direct-address frames that sound abrupt *(judgement)*.
- **Teach and prove:** R: who is facilitating, in a clip; C/P: type two inviting turns (lesson path only until scenes exist; group scene later).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `hedging-and-nuance`
- **Form:** *mos*, *kuda*, *maybe*, seem (AP8 F63) [V-doc map].
- **Use:** softening claims. *Register boundary:* hedging is expected when contradicting elders.
- **Pitfalls:** all: unhedged contradiction of an elder; en: stacking English hedges in a Patwa frame *(judgement)*.
- **Teach and prove:** R: hedged or certain?; P: soften a typed claim.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; AP8 F63 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `online-collaboration`
- **Form:** suggestions (*mek wi*), agreement and disagreement openers.
- **Use:** working with several people online and handling disagreement. *Register boundary:* peer register; tone in `online-tone-and-register`.
- **Pitfalls:** all: tone escalating in threads; switching to quarrel style when disagreeing *(judgement)*.
- **Teach and prove:** R: read a multi-person thread; C/P: type a reply that resolves a disagreement.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `polite-disagreement`
- **Form:** hedge + disagreement + reason; address terms (`respect-and-address-terms`).
- **Use:** disagreeing without giving offence. *Register boundary:* elder vs peer is the key item.
- **Pitfalls:** all: missing the elder vs peer distinction; disagreement with no reason given; en: English formulae that sound sarcastic in Patwa *(judgement)*.
- **Teach and prove:** R: polite or rude?; C/P: type a disagreement to an elder and to a peer.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `reformulating`
- **Form:** paraphrase, simpler words, shifting toward English.
- **Use:** saying it another way when not understood. *Register boundary:* shifting to English for an outsider is a skill, not a failure.
- **Pitfalls:** all: repeating the same words louder instead of paraphrasing; treating a shift to English for an outsider as failure *(judgement)*.
- **Teach and prove:** R: spot the reformulation; P: rephrase a typed sentence two ways.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `relaying-detailed-arguments`
- **Form:** *se*-reporting, connectors, attribution.
- **Use:** an English op-ed or interview relayed point by point in Patwa. *Register boundary:* keeps the source's stance neutral.
- **Pitfalls:** all: adding the relayer's stance to a neutral relay; losing attribution of who said what *(judgement)*.
- **Teach and prove:** R: read the English source; P: a typed point-by-point relay.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `structuring-an-argument`
- **Form:** opening move, connectors, closing summary.
- **Use:** opening, developing, closing an argument; spoken and written. *Register boundary:* spoken Patwa; written Patwa argument is rarer.
- **Pitfalls:** all: no opening move or closing summary; en: written English argument structure imposed on spoken Patwa *(judgement)*.
- **Teach and prove:** R: identify the parts; P: a typed short argument with three parts.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `verb-noun-collocations`
- **Form:** *tek*, *mek*, *gi*, *kyari* + noun pairings, from the corpus (`frequency/jam.md`). *Band:* collocations of verbs ranked 1–1,000. *Entry data:* attested pairing with source count.
- **Use:** Frequent verb and noun pairings (take, make, give, carry) (map row).
- **Pitfalls:** en: English light-verb pairings (*have* a bath, *do* homework) carried over where Patwa pairs *tek*, *mek*, *gi* differently [I]; all: inventing pairings not attested in the corpus *(judgement)*.
- **Teach and prove:** R/C: collocation choice items.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `professional-writing-register`
- **Form:** slogan-style Patwa vs English body text.
- **Use:** professional writing in English; Patwa in advertising, signage, public campaigns [V-doc map; I]. *Register boundary:* Patwa for warmth and reach; English for formal content.
- **Pitfalls:** all: writing the body of professional text in Patwa when English is expected; missing that slogan Patwa is a deliberate choice *(judgement)*.
- **Teach and prove:** R/C: "which language for this?" items; reading Patwa ads.
- **Sources:** map row: AP8 language description [V]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `patwa-in-media-and-politics`
- **Form:** switching patterns in public speech.
- **Use:** call-ins, ads, campaign speech, the 2025 manifesto audio (W) [V 8 Dec]. *Register boundary:* party politics balanced *(judgement)*.
- **Pitfalls:** all: reading every switch in public speech as a lapse; taking a party-political stance in a teaching item (balance rule) *(judgement)*.
- **Teach and prove:** R: media clips; C: explain a register choice.
- **Sources:** map row: W (2025 manifesto) [V 8 Dec]; AP8 (radio, TV, ads) [V]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `code-switching-for-effect`
- **Form:** the switch point and its function.
- **Use:** switching for emphasis, humour, authority or closeness. *Register boundary:* deliberate, not avoidance (map decision 3).
- **Pitfalls:** all: switching out of avoidance rather than for effect (decision 3); missing what the switch signals (emphasis, humour, authority) *(judgement)*.
- **Teach and prove:** R: explain why a speaker switched; P: produce one deliberate switch in a typed reply.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

## C1

### `aspect-nuance-jam`
- **Form:** inchoative readings of the progressive, habitual and future uses of *a*, completive nuance (AP8 F47, F52) [V-doc map].
- **Use:** fine aspect choices in narrative.
- **Pitfalls:** all: reading every progressive + adjective as inchoative, or never: AP8 F52 codes the inchoative reading (ex 8-81 "He is becoming tired") but its comment says some statives give a current-state reading instead (*bad*: "is being bad") [V]; en: reading habitual *a* as "is doing now" *(judgement)*.
- **Teach and prove:** paraphrase-choice items.
- **Sources:** map row: AP8 F47, F52 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); teaching and placement choices *(judgement)*.

### `discourse-particles-jam`
- **Form:** stance tags; vocative *-oi* after a name (optional, AP8 F107, ex 8-160) [V]; focus "also" *tu*, non-adjacent following (F106, ex 8-159) [V].
- **Use:** stance and attitude in talk.
- **Pitfalls:** all: overusing the vocative *-oi* or stance tags; missing that *tu* "also" follows its focus non-adjacently (AP8 F106) [V].
- **Teach and prove:** recognition and meaning; natural use in speaking.
- **Sources:** map row: WO iihn [V]; AP8 F107 [V]; [I]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); forms and senses tagged [I] are the author's knowledge, unverified.

### `academic-lexicon`
- **Form:** JLU academic and technical Patwa, education-debate terms [I]; about 80 items. Recognition only. *Band:* 4,501–6,500 where ranked; most items fall outside the written list and are selected from JLU texts. *Entry data:* everyday + JLU, English equivalent, source text.
- **Use:** Academic and technical Patwa as written by the JLU and in education debates. Recognition only (map row).
- **Pitfalls:** all: producing JLU coinages as if they were everyday words (recognition only); en: taking JLU technical terms for English *(judgement)*.
- **Teach and prove:** R: reading JLU texts; C: give the English meaning.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; JLU [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `proverbs-and-references`
- **Form:** attested proverbs only, with source (DJE, Jekyll 1907 [V-doc content sources]); about 60; never invented. *Band:* outside the rank bands (selected by attestation). *Entry data:* citation form, source, literal and real meaning.
- **Use:** Jamaican proverbs and cultural references, attested only (map row).
- **Pitfalls:** all: inventing or paraphrasing a proverb as if attested (attested forms only); using a proverb with the literal instead of the real meaning *(judgement)*.
- **Teach and prove:** R/C: meaning and use-in-context items.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; DJE [I]; `docs/content-sources/by-language/african-creole.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `synonym-precision`
- **Form:** near-synonym sets (Patwa vs English-leaning doublets); about 60 sets. *Band:* draws on ranks 1–6,500. *Entry data:* set, register difference.
- **Use:** Choosing between near-synonyms (map row).
- **Pitfalls:** all: choosing the English-leaning doublet where the Patwa word carries the intended warmth or force, or the reverse *(judgement)*.
- **Teach and prove:** R/C: choose-the-best-word items.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `rastafari-iyaric`
- **Form:** Rastafari vocabulary and I-word formation; community meaning. Recognition only. *Band:* outside the rank bands (selected by attestation).
- **Use:** Rastafari vocabulary and word-making (I-words), its meaning to the community, and why outsiders should not play-act it. Recognition only (map row). *Sensitivity:* attested forms from cited published sources only; two AI reviewers check every item and what they cannot settle stays an open item (no community review is assumed); never play-acted (`docs/languages/jam.md` §6) [V-doc].
- **Pitfalls:** all: play-acting Rastafari speech or using I-words as a joke (content rule) [V-doc `docs/languages/jam.md` §6]; treating it as slang rather than the speech of a faith community *(judgement)*.
- **Teach and prove:** recognition and explanation only.
- **Sources:** map row: [I]; attested forms from cited published sources only (AI-only review; open item); readiness brief `docs/languages/jam.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `expressive-intonation`
- **Form:** pitch and stress for emphasis, irony, emotion.
- **Use:** Pitch and stress for emphasis, irony and emotion (map row).
- **Pitfalls:** en: English emphasis patterns carried over; zh-Hans: hearing expressive pitch as tone; all: missing irony carried by pitch *(judgement)*.
- **Teach and prove:** "what attitude?" listening items. *Scoring:* coarse; mostly listening.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `sung-and-chanted-patwa`
- **Form:** deejaying and toasting rhythm reshaping words [I]. Recognition only.
- **Use:** Following deejaying, toasting and sung lyrics, where rhythm reshapes words. Recognition only (map row).
- **Pitfalls:** all: expecting sung words to keep their spoken shape; producing chanted delivery as a speech model (recognition only) *(judgement)*.
- **Teach and prove:** song cards with lyric lines (max two per card, per `social-song` practice); R: what was sung, with the JLU toggle. *Scoring:* listening only.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `debate-and-persuasion`
- **Form:** argument structure, concession, rhetorical questions.
- **Use:** persuading and debating at length (call-in, family argument). *Register boundary:* heat without insult (insult belongs to `labrish-and-tracing`).
- **Pitfalls:** all: heat turning into insult (insult belongs to `labrish-and-tracing`); en: written-debate structure in a call-in *(judgement)*.
- **Teach and prove:** R: who persuaded whom?; P: a typed persuasive reply (lesson path only until scenes exist; extended Kiri scene later).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `explaining-cultural-references`
- **Form:** reference + context + why it matters.
- **Use:** explaining a Jamaican reference to an outsider without caricature. *Register boundary:* respectful, never mocking.
- **Pitfalls:** all: caricature or mocking explanation (content rule) [V-doc `docs/languages/jam.md` §6]; explaining without the context that makes the reference matter *(judgement)*.
- **Teach and prove:** R: identify the reference; P: a typed explanation.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; readiness brief `docs/languages/jam.md` [V-doc]; teaching and placement choices *(judgement)*.

### `idiomatic-fluency`
- **Form:** idioms from `idioms` and `proverbs-and-references` in context.
- **Use:** idioms used naturally in live conversation. *Register boundary:* register tag per idiom respected.
- **Pitfalls:** all: overusing idioms; using a peer-only or rude idiom in the wrong setting (register tag per idiom) *(judgement)*.
- **Teach and prove:** R: does this idiom fit?; P: use an idiom in a typed reply.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `irony-and-understatement`
- **Form:** tone, praise words used as criticism, understatement.
- **Use:** irony and understatement in comedy and talk. *Register boundary:* irony toward elders is risky.
- **Pitfalls:** all: taking praise-as-criticism literally; irony aimed at elders *(judgement)*.
- **Teach and prove:** R: detect irony in comedy clips; C: explain it.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `steering-a-discussion`
- **Form:** redirecting moves, summarising, inviting quieter people.
- **Use:** guiding a group discussion back to the point. *Register boundary:* firm but respectful with elders.
- **Pitfalls:** all: steering an elder bluntly; summarising with a slant *(judgement)*.
- **Teach and prove:** R: spot the steering move; P: type two steering turns (lesson path only until scenes exist; group simulation later).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `storytelling-and-anecdote`
- **Form:** traditional openings and closings by label, marker choices, dialogue.
- **Use:** Jamaican storytelling, Anansi framing (Jekyll 1907 PD; `content-sources` §4) [V-doc]. *Register boundary:* deep forms welcome here (`deep-patwa-production`).
- **Pitfalls:** all: inventing "traditional" openings or closings (attested ones only); avoiding deep forms that are welcome in storytelling *(judgement)*.
- **Teach and prove:** R: story structure; P: tell a short story with traditional framing (typed or Say it).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; `docs/content-sources/by-language/african-creole.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `synthesis-of-sources`
- **Form:** attribution, comparison, connectors.
- **Use:** combining several English and Patwa sources into one Patwa account. *Register boundary:* neutral.
- **Pitfalls:** all: losing attribution when combining English and Patwa sources; translating instead of synthesising *(judgement)*.
- **Teach and prove:** R: read the sources; P: a typed combined account.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `wordplay-and-humour`
- **Form:** sound-based puns, exaggeration, comic register shifts.
- **Use:** jokes, punning, comedy-sketch humour. *Register boundary:* humour about groups follows the content filter.
- **Pitfalls:** all: humour about groups that breaks the content filter; puns that only work in English spelling *(judgement)*.
- **Teach and prove:** R: comedy-skit analysis; C: explain the pun.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `written-cohesion`
- **Form:** connectors, pronoun reference (*im*/*dem*/*i*), paragraphing (G28).
- **Use:** linking a longer written Patwa text (column, post). *Register boundary:* written Patwa is mostly informal; JLU in formal texts.
- **Pitfalls:** all: ambiguous *im*/*dem*/*i* reference in long texts; mixing JLU and everyday spelling in one text *(judgement)*.
- **Teach and prove:** R: who does this *im* refer to?; P: a typed paragraph with clear reference.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `labrish-and-tracing`
- **Form:** escalation markers, insult forms and the comic turn, by label only.
- **Use:** gossip and the verbal-quarrel genre; escalation and comic performance [I] (verify). Recognition only. *Register boundary:* recognition and explanation; learners are not drilled to insult; strong words are rated via `strong-language-awareness`.
- **Pitfalls:** all: producing insults or strong words (recognition only); taking comic performance as real hostility, or the reverse *(judgement)*.
- **Teach and prove:** R: on real clips (who is winning, is it play or real anger?).
- **Sources:** map row: [I] (verify); forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `register-switching`
- **Form:** marker, pronoun and vocabulary choices along the continuum.
- **Use:** moving along the continuum for a given listener. *Register boundary:* listener age, status, closeness.
- **Pitfalls:** all: switching by habit rather than by listener; heritage learners: defaulting to English with strangers *(judgement)*.
- **Teach and prove:** R: what register is this?; P: rewrite a typed line for a different listener.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `online-tone-and-register`
- **Form:** Patwa for warmth, humour or anger; English for distance.
- **Use:** tone in comments and chats. *Register boundary:* escalation cues.
- **Pitfalls:** all: missing escalation cues in Patwa threads; reading English as cold when it is merely distant *(judgement)*.
- **Teach and prove:** R: read warmth, humour or anger; P: adjust a typed reply's tone.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `strong-language-awareness`
- **Form:** the strength scale of swear words and slackness, by label and rating only; no form is listed or produced in this file. Recognition only.
- **Use:** strength of Jamaican swear words and slackness; recognised, never taught for use (map). Recognition only. *Register boundary:* never produced; strength rating and context only. *Note:* learners meet these earlier in comedy and music; earlier awareness is an open question (open questions below).
- **Pitfalls:** all: underestimating the strength of Jamaican swear words heard in comedy and music; producing them (never taught for use) *(judgement)*.
- **Teach and prove:** R: strength-rating items, age-gated; no recall of the words themselves.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `literary-and-journalistic-register`
- **Form:** JLU vs everyday spelling in print; literary devices.
- **Use:** Patwa poetry, fiction, columns (Gleaner columns appear in FW2: 59 documents [V computed]), the JNT. *Register boundary:* printed Patwa as a choice with meaning.
- **Pitfalls:** all: treating printed Patwa as a mistake for English; reading JLU and everyday spellings in print as different words *(judgement)*.
- **Teach and prove:** R: reading items with JLU toggle; C: explain a stylistic choice.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; JNT [V]; FineWeb-2 `jam_Latn` counts, bible.is removed [V computed, 9 Dec 2026]; teaching and placement choices *(judgement)*.

### `youth-and-street-slang`
- **Form:** each item with date-stamped attestation and source.
- **Use:** fast-changing slang; attested forms only. Recognition only. *Register boundary:* never produced; content filter applies.
- **Pitfalls:** all: using dated slang as current; producing slang (recognition only; content filter) *(judgement)*.
- **Teach and prove:** R: recognition with date-stamped attestation.
- **Sources:** map row: [I]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `historical-dialect-texts-recognition`
- **Form:** English-based spellings with apostrophes and older words in Jekyll (1907) and McKay (1912), by label [V-doc `docs/content-sources/by-language/african-creole.md` §4.1]. Recognition only.
- **Use:** older printed Patwa (Jekyll 1907, McKay 1912), English-based spellings with apostrophes, older words [V-doc content sources §4.1]. Recognition only. It lets learners read the PD sources of Rhymes & tales items; the app shows a modern everyday and JLU line beside the old print *(judgement)*. Rhymes & tales items shown below C1 (Jekyll is served at all levels and McKay for B2 recitation in `african-creole.md`) always carry that modern line and are never used to prove this concept.
- **Pitfalls:** all: reading old apostrophe spellings as modern forms; taking older words as current usage *(judgement)*.
- **Teach and prove:** old-to-modern spelling matching; recognition only.
- **Sources:** map row: [V-doc `content-sources/by-language/african-creole.md` §4]; spellings [I]; `docs/content-sources/by-language/african-creole.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

## C2

### `deep-patwa-production`
- **Form:** labelled deep markers: *im* for all third persons, *en*/*wehn*, *de* (AP8 default lect; ex 8-11, 8-18, 8-69) [V].
- **Use:** storytelling, closeness, effect; the only level asking for deep production. Mixing lects within talk is native behaviour (map decision 3) and is never penalised.
- **Pitfalls:** all: using a deep marker in the wrong slot (e.g. *de* before a place vs before a verb).
- **Teach and prove:** R: identify deep markers in a story clip; C: map each to its mesolect equivalent; P: controlled production of the labelled markers in a storytelling frame, checked against attested APiCS basilect forms (form and slot only; no "consistency" or "no lect mixing" criterion).
- **Sources:** map row: AP8 [V]; (judgement); APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `connotation-and-nuance`
- **Form:** social and emotional weight, incl. Patwa vs English doublets; about 60 sets. *Band:* draws on ranks 1–9,000. *Entry data:* connotation tag, register tag.
- **Use:** The social and emotional weight of words (map row).
- **Pitfalls:** all: treating a Patwa vs English doublet as exact synonyms when the choice signals closeness or distance *(judgement)*.
- **Teach and prove:** R/C: connotation-ranking items.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `rare-and-literary-lexicon`
- **Form:** older and literary words, folk song, Miss Lou (link only, copyrighted) and dub poetry [V-doc content sources]; about 80 items. Recognition only. *Band:* 6,501–9,000 and beyond (the written list cannot rank this band reliably, `frequency/jam.md`).
- **Use:** Older and literary words, folk song, Miss Lou and dub poetry. Recognition only (map row).
- **Pitfalls:** all: using literary or archaic words in conversation (recognition only); quoting copyrighted Miss Lou texts instead of linking *(judgement)*.
- **Teach and prove:** R in literary texts; C: give the meaning.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; DJE [I]; `docs/content-sources/by-language/african-creole.md` [V-doc]; forms and senses tagged [I] are the author's knowledge, unverified; teaching and placement choices *(judgement)*.

### `prosody-for-precision`
- **Form:** fine pitch and rhythm control.
- **Use:** Fine control of pitch and rhythm for meaning (map row).
- **Pitfalls:** all: flat prosody that loses contrastive focus; en: English stress patterns that shift focus *(judgement)*; not machine-scorable today.
- **Teach and prove:** shadowing of expert speech. *Scoring:* not machine-scorable today; listening and self-assessment.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `regional-accents`
- **Form:** parish and diaspora accents at full speed. Recognition only.
- **Use:** All parishes and diaspora accents at full speed. Recognition only (map row).
- **Pitfalls:** all: stereotyping a parish or diaspora accent; treating one accent as the correct one *(judgement)*.
- **Teach and prove:** identify-the-region items (recognition). *Scoring:* listening only.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `allusion-and-wordplay`
- **Form:** the alluded source and how it is twisted.
- **Use:** lyrics, sayings and political catch-phrases alluded to in passing. *Register boundary:* attested allusions only.
- **Pitfalls:** all: alluding to unattested sources or misattributing a lyric; missing the twist on the original *(judgement)*.
- **Teach and prove:** R: decode lyric and political allusions; C: name the source.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `building-consensus`
- **Form:** summarising positions, proposing compromise, checking agreement.
- **Use:** guiding a group to agreement. *Register boundary:* respectful with elders.
- **Pitfalls:** all: forcing agreement; ignoring the elder's view in the summary *(judgement)*.
- **Teach and prove:** R: spot the consensus move; P: type a compromise proposal (lesson path only until scenes exist).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `explaining-how-a-text-works`
- **Form:** analysis vocabulary (in Patwa or English).
- **Use:** slant, register and irony in a lyric or column. *Register boundary:* analytic, neutral.
- **Pitfalls:** all: confusing slant with register; reading irony literally *(judgement)*.
- **Teach and prove:** R: read the text; P: a typed analysis.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `fine-modification`
- **Form:** hedges, intensifiers, degree words.
- **Use:** precise shading of claims. *Register boundary:* neutral.
- **Pitfalls:** all: stacking degree words; putting a degree word on the wrong side of the adjective (AP8 F8) [V].
- **Teach and prove:** R: rank claims by strength; P: shade a typed claim.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map).

### `genre-conventions`
- **Form:** structural features by genre.
- **Use:** conventions of song, poem, speech, column. *Register boundary:* genre-specific.
- **Pitfalls:** all: applying song conventions to a column or speech, or the reverse *(judgement)*.
- **Teach and prove:** R: identify the genre; C: name its conventions.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `managing-online-friction`
- **Form:** acknowledging, reframing, exiting.
- **Use:** de-escalating a hostile thread. *Register boundary:* never insulting back.
- **Pitfalls:** all: insulting back or switching to quarrel style; exiting without acknowledging *(judgement)*.
- **Teach and prove:** R: spot escalation; P: type a de-escalating reply.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `self-repair-and-restructuring`
- **Form:** repair markers, restarts, switching to English when stuck.
- **Use:** restructuring smoothly mid-utterance. *Register boundary:* natural repair is not an error.
- **Pitfalls:** all: treating a natural repair or a switch to English as an error; restarting so often that the thread is lost *(judgement)*.
- **Teach and prove:** R: spot the repair in a clip; P: Say-it response with a planned restart.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `social-meaning-of-variation`
- **Form:** continuum features by label.
- **Use:** what deep, middle and English-like speech say about the speaker (W) [V 8 Dec]. *Register boundary:* never caricature.
- **Pitfalls:** all: caricaturing deep speech or treating it as uneducated; treating English-like speech as the only prestige form *(judgement)*.
- **Teach and prove:** R: what does this choice signal?; P: a typed explanation.
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; W [V 8 Dec]; Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

### `institutional-and-diplomatic-register`
- **Form:** institutional English terms and how they are said in Patwa.
- **Use:** institutional language (mostly English) and Patwa equivalents. *Register boundary:* English in documents; Patwa in outreach.
- **Pitfalls:** all: Patwa in documents that must be in English; English jargon in outreach where Patwa is wanted *(judgement)*.
- **Teach and prove:** R: read institutional English; P: mediate it into Patwa (typed).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `cross-cultural-mediation`
- **Form:** explanation, switching, cultural framing.
- **Use:** mediating between Jamaica, the diaspora and outsiders. *Register boundary:* respectful to all parties.
- **Pitfalls:** all: explaining Jamaica to outsiders through stereotype; siding with one party *(judgement)*.
- **Teach and prove:** R: what was misunderstood?; P: a typed mediation turn (lesson path only until scenes exist; mediation scene later).
- **Sources:** map row: CEFR Companion Volume scale via `can-do.md` §1 [V-doc]; teaching and placement choices *(judgement)*.

### `language-rights-and-standardisation`
- **Form:** argument moves from `structuring-an-argument`.
- **Use:** recognition debate, JLU spelling, bilingual education (W, AP8) [V-doc map]. *Register boundary:* balanced sources, several sides.
- **Pitfalls:** all: presenting one side of the recognition debate as settled; treating JLU spelling as the only legitimate one *(judgement)*.
- **Teach and prove:** R: identify the positions; P: argue two sides in a typed answer.
- **Sources:** map row: W [V 8 Dec]; AP8 [V]; APiCS language 8 (Farquharson 2013) through the CLDF export, items as cited above ([V] = read 9 Dec 2026; [V-doc map] = taken from the map); Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography" [V 8 Dec 2026, secondary]; teaching and placement choices *(judgement)*.

## Open questions and owner decisions

Each item is also an owner row in `docs/curriculum/reviews/jam.md` (Disagreement log) or a
judgement call in the map. Items 1–16 are from the author and resolver passes; 17–18 were added in
the migration.

1. **Index counts.** `docs/curriculum/README.md` (row "jam", 48/33/36/26/23/16 = 182) and
   `docs/languages/jam.md` ("182 concepts") now disagree with the map (188 after the resolver pass, 189 since the migration). This session may
   not edit them; the resolver or the index owner should update them.
2. **FE-21 exemption:** `historical-dialect-texts-recognition` is a recognition-only register
   concept (no grammar exemption needed); the three grammar recognition-only ids still need it.
3. **`strong-language-awareness` at C1:** learners meet the strongest Jamaican swear words in
   comedy and music from B1. Should an awareness card be shown at first exposure (feed-driven),
   or the concept be re-levelled to B1? Not changed here *(judgement: owner decision)*.
4. **Reading-aid fading (S3):** the JLU-line schedule in `phonology/jam.md` (Sound and spelling) is a proposal; owner to confirm.
5. **Senses to verify** (no native speaker available; second AI reviewer plus dictionary
   sources): food, tea, town, foot, bad (map judgement call 6); *an dem*; softening *nuh*; tag
   the tag on *no* + *true*; *wan aneda* with or without *dem* in the mesolect.
6. **Obeah and folk belief** (`faith-and-folk-belief-vocab`): current legal status and how to
   present it; whether nine-night belongs here.
7. **Rhoticity and the *b*-glide:** not verified. The Wikipedia article "Jamaican Patois" was re-read on 2026-12-09 and mentions neither rhoticity nor a *b*-glide; both stay [I].
8. **Frequency source quality:** the FineWeb-2 list is written and English-mixed; it should
   order only the A1–A2 function words and the top content words until the spoken list exists.
9. **Whether *did* or *en* is the better everyday default** (map judgement call 1) cannot be
   settled by AI review; Patrick (1999) is the source to read if obtainable.
10. **Heritage path** (map judgement call 10): unchanged; still open.
11. **FineWeb-2 promoted** from "comparison only" (`docs/languages/jam.md` §2) to interim primary
    for the A1–A2 head only: owner to confirm. *Superseded in the migration:* FineWeb-2's ODC-By 1.0
    is not in the standard's allowed licence set, so the primary is now Patwa Wikipedia (CC BY-SA
    4.0) and FineWeb-2 is an internal cross-check (item 17).
12. **No native or community review exists for this work.** Rastafari items, greeting norms, the
    grader's English-leniency test set and the pronunciation target set are AI-checked only
    (two reviewers); what they cannot settle stays here, not promised to a reviewer.
13. **`cando.b2.phonology`** is served only by `fast-speech-reductions`, now recognition-only;
    `cando.c2.grammar` only by `deep-patwa-production`. Pronunciation is outside level-up (D8),
    but the owner may want a second B2 pronunciation concept with a production item.
14. **Sentence-initial question *a*** (AP8 ex 8-154, glossed Q but translated with a focus
    reading): particle or focus *a*? Taught as a recognition chunk either way.
15. **Unverified forms added in the resolver pass:** *wi* "will" (`future-a-go`), the *p*-glide,
    *dr* → *jr*, deep *v* → *b*; all [I], verify before content is written on them. *Migration:*
    deep *v* → *b* is now supported for older varieties by the AP8 F190 comment [V]; the other three
    stay [I].
16. **Recognition-only flags** added to 10 concepts in the resolver pass (map revision note):
    owner to confirm, especially `academic-lexicon` and `word-origins-jam`.
17. **Frequency primary (migration):** `docs/languages/STANDARD.md` §2.4 allows CC0, CC BY, CC BY-SA,
    ODbL, PDDL, MIT, Apache-2.0, public domain and Okiri's own data; ODC-By 1.0 (FineWeb-2) is not
    in the list although it allows commercial use (§3.1, re-read 9 Dec 2026 [V]). The migration
    therefore made the Patwa Wikipedia dump (CC BY-SA 4.0) the primary and kept FineWeb-2 as an
    internal, server-side cross-check (`frequency/jam.md`). Owner: either confirm, or ask session 7
    to add `odc-by-1.0` to the allowed set, after which FineWeb-2 can return as primary for the
    A1–A2 head.
18. **`adverbs-jam`** (added in the migration for the checklist domain `g-adverbs`): placement at A2
    and the claim that no adverb-forming ending is used in everyday speech [I] are unreviewed by the
    two AI reviewers; owner to confirm or order a review pass.

---

## Sources

- APiCS Online, Jamaican (language 8), Farquharson 2013; CLDF export
  https://github.com/cldf-datasets/apics — files fetched today:
  https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/parameters.csv ,
  .../codes.csv , .../values.csv , .../examples.csv [V, 9 Dec 2026]
- FineWeb-2 dataset card https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md
  and `jam_Latn` train file
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/resolve/main/data/jam_Latn/train/000_00000.parquet
  [V, V computed, 9 Dec 2026]
- Open Data Commons Attribution License v1.0 https://opendatacommons.org/licenses/by/1-0/ [V, 9 Dec 2026; re-read in the migration]
- Patwa Wikipedia dump https://dumps.wikimedia.org/jamwiki/latest/jamwiki-latest-pages-articles.xml.bz2
  (dump of 1 Dec 2026, 957,333 bytes) and CC BY-SA 4.0 legal code
  https://creativecommons.org/licenses/by-sa/4.0/legalcode.en [V, V computed, 9 Dec 2026; see `frequency/jam.md`]
- Common Crawl terms of use https://commoncrawl.org/terms-of-use [V, 9 Dec 2026]
- Leipzig Corpora Collection API corpus list https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora
  (104 corpora, none Jamaican) [V]; download page https://wortschatz.uni-leipzig.de/en/download
  (anti-bot page, not read) [9 Dec 2026]
- GitHub search, UniversalDependencies organisation, "Jamaican"
  https://api.github.com/search/repositories?q=org:UniversalDependencies+Jamaican (0 results) [V, 9 Dec 2026]
- Storybooks Jamaica https://global-asp.github.io/storybooks-jamaica/ (fetched 9 Dec 2026: one
  site-level creativecommons.org/licenses/by/4.0 link [V]; per-story licences not verified);
  29/40 CC BY, 11 BY-NC [V-doc `content-sources/by-language/african-creole.md`]
- Wikipedia, "Jamaican Patois" and "Cassidy/JLU orthography": [V-doc `docs/curriculum/jam.md`];
  re-read attempted today, HTTP 429
- Okiri documents: `docs/curriculum/jam.md`, `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/languages/jam.md`,
  `docs/content-sources/by-language/african-creole.md` §4, `docs/vocabulary-frequency-plan.md` §1
  [V-doc]
- Patrick, Peter L. *Urban Jamaican Creole: Variation in the Mesolect.* John Benjamins, 1999 [I]
- Cassidy, F. G., and R. B. Le Page. *Dictionary of Jamaican English.* CUP, 1967; 2nd ed. 1980 [I]
