# Lingala (ln): grammar and usage notes

```gate
language: ln
concepts: 218
written_by: session 8 author agent (languages B), 9 Dec 2026; resolver pass 9 Dec 2026; migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 9 Dec 2026
```

**Status.** Grammar and usage notes for the 218 concepts of `docs/curriculum/ln.md`, one entry
per concept in map order, in the format of `docs/languages/STANDARD.md` §2.2. AI-written. No
native-speaker review is assumed or promised: none exists for this work, and the map's own
header records the owner decision that there are no native or volunteer reviewers. Two
independent AI reviewer passes and their resolution are in `docs/curriculum/reviews/ln.md`.

**Migration (9 December 2026).** This file was written in the interim format of
`docs/curriculum/notes/README.md` and moved to the standard the same day, without dropping
content:
- the completeness table (old §1) is now the map's `## Completeness checklist` ```` ```coverage ````
  block;
- the pronunciation, tone and phoneme notes (old §3) are now `docs/curriculum/phonology/ln.md`;
- the frequency vocabulary plan (old §4) is now `docs/curriculum/frequency/ln.md`;
- the per-concept blocks (old §2) are the entries below. Field mapping: grammar *Form / Meaning
  and use / Typical errors / Teach and test* became **Form / Use / Pitfalls / Teach and prove**;
  vocabulary *Scope* and *Size and band* became **Form**, *Entry data* moved into **Pitfalls**;
  phrasing and register *Frame by label* became **Form**, *Situation* **Use**, *Register
  boundary* **Pitfalls**; pronunciation *Contrast* became **Form**, and *Minimal-pair families*,
  *Scoring* (and the reading aid) moved into **Teach and prove**. The **Use** of vocabulary and
  pronunciation entries, the learner pitfalls of vocabulary and pronunciation entries, and every
  **Sources** field were added at the migration: Sources gives the map §6 row's source column
  with an evidence tag, plus the tags of the claims in the entry. The added Use and Pitfalls
  lines are [I] unless tagged. These additions are listed in the review file's "Post-review
  changes (migration)".

**Levels:** no Lingala CEFR or exam inventory exists. Placements follow the CEFR can-dos,
the balanced v2 frequency ranks and judgement; Bokamba & Bokamba 2004 (NALRC, *Tósolola na
Lingála*) is the nearest functional syllabus and was named but not read [V-doc map §2.3].

**Variety taught** (from the map, `docs/curriculum/ln.md` §1): everyday Kinshasa
(south-western) Lingala, five vowels, reduced noun-class concord, *-ko-* for the future only,
tone taught by ear and never typed. The formal register of news, church and print (seven
vowels, fuller concord, *-ko-* also for the present) is recognised from B1, understood at B2
and produced only at C1–C2 in prepared text. French insertion is part of the variety, taught
as normal Kinshasa speech with explicit norms (map §8).

**What was verified (9 December 2026).**
- The map passes `validate.py` with **218 concepts** (207 before the author pass, 11 added), 202
  counted for level-up [V computed, `python3 docs/curriculum/validate.py docs/curriculum/ln.md`].
- At the resolver pass, APiCS examples 60-173 and 60-135 were re-read at the source
  (https://apics-online.info/sentences/60-173, …/60-135) [V]: 60-173 gives the subjunctive
  ná-li-a against na-li-á (-í form, glossed PRS.PRF), and 60-135 glosses the complementiser
  as short *te*.
- At the migration, the APiCS Lingala datapoints for tone (60-120), vowel heights (60-121),
  nasal vowels (60-122), schwa (60-123), syllable onsets (60-118) and polar questions (60-103)
  were re-read at https://apics-online.info/valuesets/60-NNN [V] (see the phonology file), and
  the WAXAL dataset card and the CC BY-SA 4.0 legal code were re-read with curl (see the
  frequency file) [V].
- Ranks of individual forms in Okiri's balanced v2 Lingala list were read from
  `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed].

**Evidence tags** (`docs/languages/STANDARD.md` ground rules). [V] opened at a source on the date
given; [V computed] computed from a named file; [V-doc] taken from an Okiri document (named;
"map" is `docs/curriculum/ln.md`); [V-att] attested in a named corpus; [I] my own knowledge,
unchecked; *(judgement)* a placement or policy choice, equivalent to [I]. **Every grammar, usage
and error claim below is [I] unless it carries another tag.** Where a claim restates the map, the
map's row cites APiCS (Meeuwis 2013, read for the map on 7 December) or a WAXAL count; those
are tagged [V-doc map] here. Typical-error notes by native language are [I] throughout: no
learner-corpus evidence exists for Lingala as a foreign language that I know of.

**No invented Lingala sentences.** Forms below are morphemes, particles, affixes, function
words and single citation forms, used as labels (`can-do.md` §3). Where an example would help,
the map cites an APiCS example number instead; content generation must use attested text only
(map §12, item 2).

## How the entries prove mastery

**Mastery and evidence (added at the resolver pass).** Every "Mastery" clause below is written
against the rule the app enforces (`ios/Okiri/Services/MasteryRule.swift` [V-doc]): correct
answers on **two different days**, with **both recognition and recall**, and for a grammar
concept **one productive use** (a typed answer or correct use in a Talk/Text scene). Say it is
practice and proves nothing. A concept on the recognition-only list (map §12 item 1, carried
to the bundle's `recognitionOnlyIds`) is mastered on recognition alone, on two days; a
recognition-only **grammar** concept also needs the FE-21 exemption. A block's own threshold
(for example "8 of 10") is added to its profile; it never replaces it.

**Default profile.** Every block uses the profile of its category: G for grammar, V for
vocabulary, P for pronunciation, F for phrasing and register at A1–B1, O for phrasing and
register at B2–C2, and R for the 15 recognition-only ids of map §12, whatever its category.
A block that names a profile says so. Where a block's Mastery clause names only understanding
("follows", "understands", "recognised"), that is its listening or reading threshold; the
profile's recall item, and for grammar its productive item, still apply.

| Profile | Used for | Lesson path evidence | Feed evidence today |
|---|---|---|---|
| G | grammar | recognition: choose-the-form; recall: typed gap fill; productive: typed answer in a frame that forces the form, or a scene target matched at morpheme level (`lingala-pilot.md` §8.2) | recognition by micro-lesson MCQ; recall and productive through concept-tagged quick checks that reuse the authored typed items (`curriculum-map.md` §2 gap 3, §3 status) |
| V | vocabulary | recognition: audio or picture choice; recall: typed form from gloss or picture; per lemma through the vocabulary model | the same, per lemma |
| P | pronunciation | audio choice (two recordings, pick one) for recognition; recall where a typed spelling can carry it; tone never typed | **lesson only** until audio-choice quick checks exist; not counted for level-up (D8) |
| F | phrasing, register (A1–B1) | recognition: pick the fitting turn; recall: typed turn or frame; scene target forms for the situation | recognition and recall as for G; scene targets wait for Talk/Text cards |
| O | phrasing, register and production tasks (B2–C2) | F, plus one open task scored on its machine-checkable parts (below) on two days | **lesson only** until the mediation format (g) and scene cards exist |
| R | recognition-only ids (map §12) | recognition on two days, from attested audio or text | micro-lesson MCQ; audio items lesson only |

**Profile O, the open-task check.** A pass needs all of: (1) the required target forms,
found by morpheme matchers; (2) the task's structural moves (for example claim, reason,
concession, close), each tagged by the checker; (3) every Lingala word form attested in the
§12 attestation lists, with no unattested proverb, idiom or slang; (4) the length or time
limit. Any AI judge checks only structure and target forms, **never Lingala naturalness or
quality**: no C1/C2-quality judgement exists without a native judge (map §12 item 3;
`lingala-pilot.md` §5.3). Items keep the experimental label; the label is not evidence.

**Item types and the feed.** Audio-choice items (tone, clicks, contractions, question
intonation, yes/no exchanges, "statement or question?") have no feed format today, nor do
free responses (B2–C2 mediation and open tasks). The concepts that today can be proved **on
the lesson path only** are: the 16 pronunciation concepts; `yes-no-answers-and-tags`,
`spoken-contractions`, `vocatives-clicks-and-interjections` (audio); and every B2–C2 concept
on profile O. This list is an engine dependency: audio-choice quick checks, the mediation
format (g) and Talk/Text scene cards (`curriculum-map.md` §3 item 0).

---

## A1

47 concepts, in implementation-list order.

### `noun-classes-and-plurals`
- **Form:** singular/plural prefix pairs mo-/ba- (people), mo-/mi-, li-/ma-, lo-/ma-, e-/bi-; class 9/10 nouns (often N-initial) with no number change [V-doc map].
- **Use:** every noun is stored with its pair; the plural is a prefix swap, not a suffix. In Kinshasa, agreement beyond the plural is light, so the class matters mostly for forming the plural.
- **Pitfalls:** en, es, pt-BR, fr: adding a plural suffix or leaving the singular prefix on; fr: hunting for gender; zh-Hans, hi: dropping the plural where context gives number.
- **Teach and prove:** two pairs at a time with frequent nouns (people first); sg/pl recall, sort-by-prefix, listening for the plural. Mastery: correct plurals on unseen nouns of a regular pair, and no plural forced on class 9/10.
- **Sources:** Map §6 row: M20 ch. 3; APiCS F22, F23, F25; ex. 60-32–40 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `subject-markers`
- **Form:** one prefix per person and number on every verb (na-, o-, a-, to-, bo-, ba- in the frequency build's analysis [V-doc `lingala-frequency.md` §1.3]); a distinct third-person prefix for inanimate subjects (e-) [V-doc map].
- **Use:** the prefix is the subject; a free pronoun is added only for emphasis or contrast.
- **Pitfalls:** en, fr, pt-BR: adding a free pronoun every time; all: using the animate prefix for things (the animacy split, not he/she).
- **Teach and prove:** persons with one form (-í) first; transformation drills (change the subject), "who did it" listening. Mastery: correct prefix, including animate/inanimate, in short free answers.
- **Sources:** Map §6 row: APiCS F13, F62; ex. 60-21; M20 ch. 6 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `independent-pronouns`
- **Form:** one free pronoun for each of the six persons, plus the inanimate third-person *yango* (rank 7 in balanced v2 [V computed]); the third person thus splits animate and inanimate. Short forms of "I" and "it" in fast speech [V-doc map, WAXAL count].
- **Use:** emphasis, contrast, one-word answers, after na, and as objects. No polite "you": the plural is only rarely used for one person (APiCS F18 [V-doc map]).
- **Pitfalls:** fr, es, pt-BR: using the plural as a polite singular (vous/usted logic); all: using the animate third person for objects.
- **Teach and prove:** contrastive "me / you" chunks, answers to "who?"; recognise the short forms by ear before producing them; *yango* recognised as "it, that" from A1 (its discourse uses are B1, `reference-tracking-yango`). Mastery: pronouns used where emphatic or after na, not as default subjects.
- **Sources:** Map §6 row: APiCS F13, F17, F18; ex. 60-20; short forms: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `infinitive-ko`
- **Form:** ko- + root + final vowel; written joined or apart in informal text [V-doc `lingala-frequency.md` §1.3].
- **Use:** the dictionary form, and the form after "want to", "go to", auxiliaries and the prohibitive.
- **Pitfalls:** all: confusing the infinitive ko- with the future marker -ko- (different slot: before the root after a subject prefix); en: dropping ko- after "want".
- **Teach and prove:** every verb is introduced in the infinitive; recognise ko- in two positions (start of word vs after the subject prefix). Mastery: correct infinitive after "want", "go" and "must" in gap fills.
- **Sources:** Map §6 row: APiCS F43; ex. 60-39, 60-139; M20 ch. 6 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `copula-to-be`
- **Form:** one verb "be" (citation form with -zal-), contracted short forms with -za in everyday speech; the short third-person inanimate form outnumbers the full one about 3:1 in the map's WAXAL sample [V-doc map].
- **Use:** identity, description and location; may be left out only in the present.
- **Pitfalls:** es, pt-BR: looking for a ser/estar split; fr, en: producing only the full form and not recognising the short form; hi: verb-final placement.
- **Teach and prove:** short form first for listening, both forms accepted in writing; identity, description and location chunks. Mastery: recognises short and full forms in audio; uses the copula correctly in all three functions.
- **Sources:** Map §6 row: APiCS F73–76; ex. 60-104–108; contraction: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `having-and-there-is`
- **Form:** "be" + na ("be with") for possession; existence stated with no dummy subject (APiCS F64, F77 [V-doc map]).
- **Use:** owning, having children or time, and "there is / there are".
- **Pitfalls:** en, fr, es, pt-BR: looking for a "have" verb or a dummy "there/il y a"; fr: literal *il y a* calques.
- **Teach and prove:** chunk "be with" with family and objects; contrast with location ("be at"). Mastery: possession and existence produced without a dummy subject.
- **Sources:** Map §6 row: APiCS F64, F77, F78; ex. 60-89, 60-109 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `present-perfect-i`
- **Form:** high-tone -í ending after the subject prefix and root (Brisard & Meeuwis 2009, via APiCS F51 [V-doc map]). After a vowel-final root it surfaces as a high final -á: na-li-á, ex. 60-173 [V, re-read today], so with those roots it is spelt like the subjunctive and the unmarked form.
- **Use:** on state verbs the present state ("know", "be afraid", "be tired"); on action verbs a past action whose result holds now [V APiCS F51 Meeuwis comment: on a stative verb a present state, on a dynamic verb perfect, the past action backgrounded and the present situation foregrounded, apics-online.info/valuesets/60-51, read 2026-12-09]. The central everyday form.
- **Pitfalls:** en: reading it as "have done" only; fr: mapping it to the *passé composé*; es, pt-BR: using it for every past.
- **Teach and prove:** state verbs first, as present-tense chunks; then action verbs with a visible result; contrast with -ákí at A2. Mastery: chooses -í for current states in free answers.
- **Sources:** Map §6 row: B&M09 (as summarised in APiCS F51); APiCS F48, F51; ex. 60-67, 60-96; ex. 60-173 re-read 9 Dec 2026 [V] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. APiCS examples 60-173 and 60-135 re-read at apics-online.info on 9 Dec 2026 [V]. Untagged grammar, usage and error claims above are [I] (header).

### `progressive-be-ko`
- **Form:** "be" + infinitive, and the contracted -zo- form (802 tokens in the map's 43,693-token WAXAL sample [V-doc map]).
- **Use:** an action in progress now; also a habit limited in time (map `habitual-aka`).
- **Pitfalls:** all: producing only the full form and failing to hear -zo-; zh-Hans: leaving the action unmarked.
- **Teach and prove:** -zo- forms in listening first; production of either form accepted. Mastery: identifies -zo- in fast audio; describes what someone is doing.
- **Sources:** Map §6 row: APiCS F43, F46, F47; ex. 60-61–64; frequency: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `future-ko`
- **Form:** -ko- between subject prefix and root, the only tense marker before the root in Kinshasa Lingala [V-doc map, APiCS F43]. The contracted progressive -zo- (an aspect form, from "be" + ko-) also sits in that slot.
- **Use:** future plans and predictions. In north-western Lingala -ko- also marks the present, under early-twentieth-century missionary prescriptions [V APiCS F328, apics-online.info/valuesets/60-328, read 2026-12-09]; the file's reading of that variety as the formal register of news, church and print is [I] (B1 recognition, `formal-register`).
- **Pitfalls:** all: confusing -ko- with the infinitive ko-; all: mishearing -zo- and -ko- in fast speech (same slot, one consonant apart); fr, es: using "go + infinitive" calques.
- **Teach and prove:** contrast -zo- (now) and -ko- (later) in listening; plans for tomorrow. Mastery: correct future in short plans; the two ko's told apart.
- **Sources:** Map §6 row: APiCS F43, F328; ex. 60-59, 60-71 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `negation-te`
- **Form:** clause-final particle té after the verb and its object; the tense form is unchanged (APiCS F100, F101 [V-doc map]).
- **Use:** negating any clause; also the bare "no" answer (`yes-no-answers-and-tags`).
- **Pitfalls:** fr: placing té right after the verb, before the object; en, es, pt-BR, hi: putting the negator before the verb; all: changing the tense in the negative.
- **Teach and prove:** affirmative/negative pairs with an object present, so placement is tested; té also as the tag. Mastery: té placed after the object in free answers.
- **Sources:** Map §6 row: APiCS F50, F100, F101; ex. 60-15–18, 60-70, 60-71 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `questions-lingala`
- **Form:** yes/no by intonation only; question words for who, what, where, when, how, how many, why, at the start or in place; "when" and "how" built on nouns for "moment" and "manner" [V-doc map].
- **Use:** basic information exchange; in-place questions are frequent in speech.
- **Pitfalls:** en: do-support calques; fr, es: inverting the verb; all: adding a question particle that does not exist.
- **Teach and prove:** question-word chunks with answers; in-place and fronted orders both accepted. Mastery: asks and answers the six basic questions.
- **Sources:** Map §6 row: APiCS F12, F19, F103; ex. 60-13, 60-14, 60-24–27, 60-148 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `connective-ya`
- **Form:** noun + ya + noun, owned thing first; ya invariable for noun class in Kinshasa [V-doc map]. ya is rank 1 in balanced v2 [V computed].
- **Use:** "of", and descriptions (a colour, the sex of an animal, a material).
- **Pitfalls:** en: possessor-first order; fr: fine order but expects agreement in formal texts; all: using ya for pronoun possessors (see `possessive-na-pronoun`).
- **Teach and prove:** "X of Y" chunks with family and objects. Mastery: correct order in description tasks.
- **Sources:** Map §6 row: M20 ch. 5; APiCS F2, F38, F117; ex. 60-2, 60-52, 60-166–169; invariance: APiCS examples with nouns of several classes (ex. 60-166; the F28 and F42 comments) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `possessive-na-pronoun`
- **Form:** noun + na + independent pronoun (443 vs 5 against ya + pronoun in the map's WAXAL sample [V-doc map]); ya + pronoun for stand-alone "mine" and for contrast before the noun.
- **Use:** "my", "your", "our" in everyday speech.
- **Pitfalls:** all: ya + pronoun by analogy with `connective-ya`; fr, es: pronoun before the noun.
- **Teach and prove:** family members with the na pattern; "mine/yours" separately later. Mastery: na pattern used by default for pronoun possessors.
- **Sources:** Map §6 row: APiCS F37, F39; ex. 60-50, 60-51, 60-53, 60-54; WAXAL sample [M]: noun + *na* + pronoun 443 times (mostly possessive, some "with"), *ya* + pronoun 5 times [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `demonstratives-lingala`
- **Form:** two-way contrast; demonstrative after the noun, before it for contrast; same stems as pronouns with a plural prefix [V-doc map]. The form oyo is rank 4 in balanced v2 [V computed].
- **Use:** pointing, choosing at the market, and introducing relatives (`relative-clauses-lingala`).
- **Pitfalls:** en, fr, es: placing it before the noun by default; all: three-way systems imposed (es, pt-BR).
- **Teach and prove:** pointing tasks with pictures; contrastive order heard, not drilled early. Mastery: correct post-nominal order.
- **Sources:** Map §6 row: APiCS F5, F32, F33; ex. 60-5, 60-6, 60-41–44 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `adjectives-after-noun`
- **Form:** adjective after the noun; a few change for plural, none for class in Kinshasa [V-doc map].
- **Use:** a small adjective set; many qualities are verbs or ya phrases.
- **Pitfalls:** en, zh-Hans, hi: adjective before the noun; fr, es: agreement for gender.
- **Teach and prove:** describe-the-picture; recognise quality verbs. Mastery: post-nominal order in descriptions.
- **Sources:** Map §6 row: APiCS F3, F40; ex. 60-3; "many qualities" (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `preposition-na`
- **Form:** one preposition na for with, and (between nouns only), at/in/to/from, by (agent); optional after motion verbs [V-doc map]. Rank 2 in balanced v2 [V computed].
- **Use:** the all-purpose link; direction comes from the verb, not the preposition.
- **Pitfalls:** en, fr, es, pt-BR: joining clauses with na; all: looking for separate into/out of; reading: in unmarked informal text the 1sg subject prefix na- is often written detached, so it looks like the preposition na; it is resolved by position (directly before a verb root) [I].
- **Teach and prove:** meaning-from-context tasks (with / at / and); a "never between clauses" contrast item. Mastery: na used for its noun-level functions, not clause linking.
- **Sources:** Map §6 row: M20 ch. 5; APiCS F70–72, F79–83; ex. 60-97–102, 60-110–120 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `no-articles-specific-reference`
- **Form:** no articles; "one" or "other" after the noun for "a certain" [V-doc map].
- **Use:** definiteness from context; specific plurals with ba- at A2.
- **Pitfalls:** fr, es, pt-BR, en: inserting a word for "the"; hi, zh-Hans: little interference.
- **Teach and prove:** translation-recognition items where the article disappears. Mastery: no inserted article in free writing.
- **Sources:** Map §6 row: APiCS F9, F10, F28 (comment); ex. 60-30, 60-31 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `imperative-lingala`
- **Form:** bare root + final vowel for one person; a plural form for several; softeners (map: plural and softening are *(judgement)*).
- **Use:** instructions, invitations to eat or sit, directions.
- **Pitfalls:** all: using the bare imperative to elders (politeness is `polite-requests`, A2); fr: tu/vous imperative logic.
- **Teach and prove:** classroom and taxi commands; singular vs plural. Mastery: correct number; softened form with an elder.
- **Sources:** Map §6 row: APiCS ex. 60-76; FSI; plural and softening (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `locative-relational-nouns`
- **Form:** na + relational noun + ya + noun for inside, on top of, under, in front of, behind, beside (kati, likoló, nsé, liboso, sima, pembeni: ranks 15, 37, 451, 22, 188, 260 in balanced v2); place adverbs awa, wana, kuna (ranks 27, 17, 70) [V computed]. Added today.
- **Use:** where things and people are; liboso and sima also mean "before" and "after" in time [I].
- **Pitfalls:** en, fr, es: looking for a single preposition ("in", "sur"); all: dropping ya; hi: postposition order.
- **Teach and prove:** picture-location tasks (WAXAL-style descriptions are exactly this); listen-and-place. Mastery: produces the three-part pattern for five positions.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). Relational nouns kati, likoló, nsé, liboso, sima, pembeni and adverbs awa, wana, kuna: ranks 15, 37, 451, 22, 188, 260, 27, 17, 70 in balanced v2 [V computed, `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`]; no locative classes (judgement, [I]) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `yes-no-answers-and-tags`
- **Form:** the yes words (iyo and ee, [I]); in balanced v2 ee is rank 831 (perhaps as an interjection; its meaning there is unverified) and iyo is absent from the top 1,000 [V computed, corrected at the resolver pass]; té as "no", echo questions, and té? as a tag [I]. Added today.
- **Use:** answering and confirming; the tag invites agreement. Whether a negative question is answered by polarity or by agreement is unverified (Open questions, below).
- **Pitfalls:** zh-Hans: answering by repeating the verb only; en: overusing the tag; all: confusing té the negator with the tag in listening.
- **Teach and prove:** audio exchanges only, from attested sources; recognition before production. Interim attested sources until conversational captions are counted: the FSI *Lingala Basic Course* dialogues (US government work, public domain in the US [I], by analogy with FSI Swahili in `african-creole.md` §2.2 [V-doc]) and the CC BY 4.0 African Storybook Lingala books (`african-creole.md` §2.2 [V-doc]). Mastery: answers yes/no questions (typed recall of the answer word in a frame) and recognises the tag. Lesson path only today (audio). Not in the reading-unlock base set until items exist (map §13 companion item 3).
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). (judgement, [I]): of the yes words, ee is rank 831 in balanced v2 (possibly as an interjection; its meaning there is unverified) and iyo is absent from the top 1,000 [V computed, corrected at the resolver pass] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `everyday-vocab`
- **Form:** core nouns and function words of daily life: people, things, here/there, all/some. Size and band: about 300 lemmas from ranks 1–500 of the radio-free ranking (`frequency/ln.md`, Sources), stem-grouped (`frequency/ln.md`, Targets and bands). Frequent function words in this band whose grammar comes later (yango 7, ete 18, ndé 28, soki 35, kaka 69 [V computed]) are glossed as chunks here; their grammar is proved in their own concepts.
- **Use:** Naming people and things around you, pointing (here/there) and quantifying (all/some) in the first market, taxi and family exchanges [I].
- **Pitfalls:** All: learning a noun without its class pair, so the plural cannot be formed; treating the A1-band function words (yango, ete, ndé, soki, kaka) as content words to translate one-to-one [I]. Entry data that guards against these traps: class pair (nouns), tone pattern from audio (not typed), French-loan flag, variant spellings (pe/mpe, o/u).
- **Teach and prove:** frequency order within the concept; listening recognition first, recall second. Mastery: profile V per lemma; the concept is mastered at 90% recognition and 70% typed recall over a sample of the band, on two days *(judgement on the thresholds)*.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `numbers-time`
- **Form:** Lingala numerals (after the noun) and the French numbers Kinshasa speakers use for prices, times, dates and phone numbers [V-doc map]. Size and band: 1–10, tens, hundred, thousand in Lingala; French numbers as a recognition-plus-production set. Digits are not ranked in the frequency build [V-doc `lingala-frequency.md` §7].
- **Use:** Prices, times, dates and phone numbers, which Kinshasa speakers mostly say in French, and small counts of things, where Lingala numerals follow the noun [V-doc map §6; I].
- **Pitfalls:** en, es, pt-BR, fr: putting the numeral before the noun; all: expecting Lingala numerals for prices and times and failing to understand the French ones [I]. Entry data that guards against these traps: which numerals take a class prefix [I], the French equivalent, typical context (price, time).
- **Teach and prove:** prices and times in French first for survival, Lingala numerals for counting things. Mastery: understands a spoken price in either language.
- **Sources:** Map §6 row: APiCS F6; ex. 60-7, 60-47; French numbers (judgement; to be measured on the "French in Kinshasa speech" list) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `family-vocab`
- **Form:** nuclear and extended kin, and kin terms used as respectful titles (mother, father, elder sibling) [V-doc map]. Size and band: about 30 lemmas; kin terms are high-frequency in conversation, under-ranked in picture and news corpora [V-doc `lingala-frequency.md` §7].
- **Use:** Talking about one's family and addressing older people by kin terms used as titles [V-doc map §6; I].
- **Pitfalls:** en, fr: using a kin title only for real kin and calling an older stranger by name; all: assuming a sex-specific term where Lingala has a sex-neutral one [I]. Entry data that guards against these traps: class pair, title use, sex-neutral vs specific terms [I].
- **Teach and prove:** family tree, then address use in `respectful-address`. Mastery: describes own family; recognises titles in greetings.
- **Sources:** Map §6 row: CEFR; titles (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `food-drink-vocab`
- **Form:** everyday Congolese foods (staples, cassava leaves, fish), drinks, meals. Size and band: about 40 lemmas; some are prompt-skew in WAXAL (flagged in the build) [V-doc `lingala-frequency.md` §6].
- **Use:** Ordering, buying and talking about meals, with Congolese staples named in Lingala and many packaged goods named in French [I].
- **Pitfalls:** All: translating dish names literally; fr: assuming the French word is used with its French meaning (see `false-friends`) [I]. Entry data that guards against these traps: class pair, French loans flagged, culture note for dishes.
- **Teach and prove:** market and meal scenes; picture matching, ordering. Mastery: orders and names a meal.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `home-vocab`
- **Form:** house, compound, rooms, everyday objects; many object names are French loans with ba-. Size and band: about 40 lemmas.
- **Use:** Describing where one lives and asking for everyday objects, many of them French loans with the ba- plural [V-doc map §6; I].
- **Pitfalls:** fr: leaving a French loan unmarked for plural (French marks the plural in speech mainly on the article), or writing a French -s, instead of adding the ba- prefix; all: giving loans a class prefix they do not take [I]. Entry data that guards against these traps: class pair or ba- plural, loan flag.
- **Teach and prove:** room-and-object pictures with `locative-relational-nouns`. Mastery: describes where things are at home.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `body-vocab`
- **Form:** body parts; one word for hand/arm, one for finger/toe, one for body hair/feather (APiCS F112–114 [V-doc map]). Size and band: about 25 lemmas.
- **Use:** Saying where it hurts, describing people and following health talk [I].
- **Pitfalls:** en, fr, es, pt-BR: looking for separate words for hand and arm or finger and toe, which Lingala names with one word each (APiCS F112–114 [V-doc map]) [I for the error]. Entry data that guards against these traps: class pair; polysemy note keyed by native language.
- **Teach and prove:** point-and-name; the polysemous words with pictures of both meanings. Mastery: names body parts; resolves hand/arm with ya when needed.
- **Sources:** Map §6 row: APiCS F112–114; ex. 60-161–164, 60-176 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `colors-vocab`
- **Form:** a few basic colour terms; other colours as ya + noun or a French loan (APiCS F116 [V-doc map]). French colour loans are frequent in WAXAL (couleur 319, rouge 132, bleu 125) [V-doc `lingala-frequency.md` §3.1]. Size and band: about 10 items, loans included.
- **Use:** Describing clothes, cars and objects, often with French colour loans [V-doc map §6].
- **Pitfalls:** All: expecting a full native set of basic colour terms; fr: marking French colour loans for gender or number [I]. Entry data that guards against these traps: native vs loan, the ya pattern.
- **Teach and prove:** both systems accepted. Mastery: describes colours of clothes and objects.
- **Sources:** Map §6 row: APiCS F116; ex. 60-166, 60-167; the basic-term inventory (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `market-money-vocab`
- **Form:** goods, prices, money, quantities, small units. Size and band: about 40 lemmas; thin in every corpus (the word for price is absent from the spoken build) [V-doc `lingala-frequency.md` §6], so ranks come later from captions.
- **Use:** Buying and bargaining at the market, asking prices and quantities [I].
- **Pitfalls:** All: expecting standard metric units where market measure words are used; mishearing French prices said fast [I]. Entry data that guards against these traps: loan flag, measure words used at the market [I].
- **Teach and prove:** market role-plays (audio from captions). Mastery: understands and asks a price.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `places-transport-vocab`
- **Form:** town places, taxi, bus, motorbike taxi, stops, basic directions. Size and band: about 40 lemmas; taxi, bus are loans (taxi 100, bus 125 in the spoken build) [V-doc `lingala-frequency.md` §3.1].
- **Use:** Taking a taxi, bus or motorbike taxi, asking for a stop and naming town places [I].
- **Pitfalls:** All: translating Kinshasa place and transport names that are used as proper names; en: expecting prepositions where the motion verb carries direction [I]. Entry data that guards against these traps: loan flag, Kinshasa-specific names flagged.
- **Teach and prove:** taxi scenes; map tasks with `locative-relational-nouns`. Mastery: names destinations and asks the way.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `days-and-time-words`
- **Form:** days, parts of the day, time words; lobí for both "yesterday" and "tomorrow", the tense decides, and lelo "today" [I; lelo rank 100 in balanced v2, V computed]. The stemmer groups the form lobi under the verb "say" (rank 196), so its rank is not usable [V computed]. Size and band: about 25 items; days often said in French [I].
- **Use:** Saying when something happens: days, parts of the day, today, yesterday and tomorrow [I].
- **Pitfalls:** en, fr, es, pt-BR: expecting two words for yesterday and tomorrow, where one word serves and the tense decides [I]; all: using Lingala day names where French ones are usual in town [I]. Entry data that guards against these traps: Lingala and French forms, the yesterday/tomorrow note.
- **Teach and prove:** schedule tasks; the yesterday/tomorrow item paired with -ákí vs -ko-. Mastery: says when something happened or will happen.
- **Sources:** Map §6 row: *lobí*, *lelo*: [I], named at the resolver pass (Reviewer A6); *lelo* is rank 100 in balanced v2 [V computed]. (judgement): widely taught, but not found in a source read here, and not attestable in the WAXAL sample, whose picture descriptions carry no time reference [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `common-verbs`
- **Form:** the most frequent verbs, in the infinitive; polysemous ones (hear/smell) [V-doc map]. Size and band: about 80 verbs from the radio-free ranking's stems (`frequency/ln.md`, Sources and Targets and bands).
- **Use:** The verbs every early exchange needs, met first in the infinitive [I].
- **Pitfalls:** All: treating an extended verb as unrelated to its base, or a polysemous verb (hear/smell) as two verbs [V-doc map §6; I for the error]. Entry data that guards against these traps: infinitive, tone of root [I], extensions listed as linked lemmas.
- **Teach and prove:** verb + -í and -zo- chunks; picture actions. Mastery: recognises the top 80 verbs in audio and produces 50.
- **Sources:** Map §6 row: CEFR; APiCS F115; ex. 60-165; frequency list (lingala-pilot §3.2) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `quality-words`
- **Form:** the small set of true adjectives plus frequent describing verbs and ya phrases. Size and band: about 30 items.
- **Use:** Describing people and things in the first descriptions [I].
- **Pitfalls:** en, fr, es, pt-BR: expecting a large class of adjectives, where many qualities are verbs or ya phrases; fr, es, pt-BR: adding gender agreement [I]. Entry data that guards against these traps: adjective vs verb vs ya phrase; plural behaviour.
- **Teach and prove:** describe-the-picture. Mastery: describes people and things with all three means.
- **Sources:** Map §6 row: APiCS F40; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `clothing-vocab`
- **Form:** clothes, cloth (the pagne), shoes, colours of clothing; many items are French loans with ba- (robe 170, pantalon 111, chemise 93 in the spoken build) [V-doc `lingala-frequency.md` §3.1]. Added today. Size and band: about 25 items; over-ranked in WAXAL (picture prompts), so order by the radio-free ranking with its prompt-skew flags (`frequency/ln.md`, Sources).
- **Use:** Buying clothes and cloth, describing what people wear [I].
- **Pitfalls:** fr: French plural on loans instead of ba-; all: missing that one native word family covers both cloth and clothes [V computed for the rank; I for the error]. Entry data that guards against these traps: native vs loan, ba- plural, the elamba (cloth, clothes) family (rank 549) [V computed].
- **Teach and prove:** dress-the-person pictures; links to `arts-culture-vocab` (sape) at B2. Mastery: describes what someone is wearing.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). WAXAL head is rich in clothing words and French clothing loans [V-doc `lingala-frequency.md` §3.1] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `two-level-tones`
- **Form:** high vs low on every syllable; falls and rises are H+L and L+H on one syllable, never a third level (APiCS F120 [V-doc map]).
- **Use:** Tone distinguishes words and grammatical forms on every syllable; everyday writing does not show it, so it is learnt by ear (map §1) [V-doc map].
- **Pitfalls:** en, es, pt-BR: hearing pitch as stress or intonation and ignoring it; fr: final-syllable prominence overriding tone; zh-Hans: imposing Mandarin contours on a two-level system; hi: tone is new [I].
- **Teach and prove:** hear-and-choose (two recordings), contour imitation. Mastery: 80% on two-way tone discrimination items, on two days (profile P). **Release gate:** it is a prerequisite of `subjunctive-hortative` and `question-intonation`, so 40 concepts wait on it (A1 2, A2 5, B1 5, B2 9, C1 10, C2 9; Reviewer B4, re-computed at the resolver pass from the implementation list [V computed]). No ln A2 content ships until this concept has native-audio items on the lesson path; relaxing the edge is an owner decision (Open questions, below). Minimal-pair families: two-syllable patterns HH, HL, LH, LL first. Scoring: transcript-only today: tone cannot be scored, because ASR output and everyday spelling carry no tone. Pitch-contour view against native audio, no score (map §10.2). Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F120; M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `lexical-tone-pairs`
- **Form:** words that differ only in tone, from the attested pairs (APiCS ex. 60-171–175 [V-doc map]).
- **Use:** Telling apart words spelt alike that differ only in tone (APiCS ex. 60-171–175) [V-doc map].
- **Pitfalls:** All non-tonal natives (en, fr, es, pt-BR, hi): treating the pair as one word and relying on context; zh-Hans: mapping the pair onto Mandarin contours [I].
- **Teach and prove:** pick-the-picture from audio. Mastery: correct on the attested pairs. Minimal-pair families: noun pairs, then verb roots. Scoring: audio choice only; never typed (map §12). Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F120; ex. 60-171–175 (the pairs to use); M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `vowels-and-open-syllables`
- **Form:** five pure vowels, no nasal vowels, no schwa, no length; CV syllables, no codas (APiCS [V-doc map]).
- **Use:** Every syllable is consonant + vowel with a full, pure vowel; loans are fitted to this shape [V-doc map §10].
- **Pitfalls:** en: gliding e and o, reducing unstressed vowels to schwa; fr, pt-BR: nasalising vowels before nasal consonants; pt-BR: reducing unstressed vowels; hi: schwa-deletion habits; all: keeping final consonants in loans [I].
- **Teach and prove:** listen-and-repeat; English natives against gliding; French natives against nasalising. Mastery: no glides or reductions in read-aloud. Minimal-pair families: vowel-only word differences (by label), loan words fitted to CV. Scoring: transcript match for words; vowel quality by phoneme scoring later. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F118, F119, F121–123, F252–259, F274–291 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `prenasalised-consonants`
- **Form:** mb, nd, ng [ŋg], nz as single onsets (APiCS F118 [V-doc map]).
- **Use:** mb, nd, ng, nz start very frequent words and are single onsets [V-doc map §10.3].
- **Pitfalls:** en: inserting a vowel or a syllabic nasal before word-initial mb/nd; fr: nasalising the preceding vowel; zh-Hans: confusing voicing with aspiration [I].
- **Teach and prove:** word-initial drills; no epenthetic vowel before the nasal. Mastery: word-initial mb/nd said as one sound. Minimal-pair families: word-initial prenasalised vs plain stop. Scoring: transcript match; later phoneme scoring on word-initial clusters. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F118, F129, F231, F232, F235, F243 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `question-intonation`
- **Form:** statement vs yes/no question by melody alone (APiCS F103 [V-doc map]).
- **Use:** Yes/no questions are marked by intonation alone, so the melody is the only cue (APiCS F103, re-read 9 Dec 2026 [V]).
- **Pitfalls:** en: expecting inversion or do-support and missing a melody-only question (fr, es and pt-BR also mark yes/no questions by intonation in speech, so for them the risk is only the next point); all: rising pitch that overrides lexical tone [I].
- **Teach and prove:** "statement or question?" listening. Mastery: 80% on recognition, two days (profile P); lesson path only today. Minimal-pair families: same clause as statement and question (from captions, attested only). Scoring: recognition items; production judged by ASR punctuation is unreliable, so no score *(judgement)*. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F103; ex. 60-148 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `alphabet-and-spelling-aloud`
- **Form:** letter-to-sound mapping (one letter, one sound except mb/nd/ng/nz and ny), tone marks absent in everyday writing, ɛ/ɔ and accents in dictionaries and courses, spelling variants (pe/mpe, o/u, ndaku/ndako) [V-doc `lingala-frequency.md` §1.3, §7]; the detached 1sg prefix na- against the preposition na in unmarked informal text, resolved by position before a verb root [I]. Added today.
- **Use:** Reading unmarked everyday text aloud, typing answers, and spelling names and addresses aloud [V-doc map §6].
- **Pitfalls:** fr: giving letters their French values (é/è, silent finals); en: English letter values; all: expecting tone marks in everyday text; reading a detached 1sg na- as the preposition na [I].
- **Teach and prove:** read-aloud of known words, dictation of names and addresses. Mastery: spells a name and an address aloud; reads unmarked text aloud at word level. Scoring: typed answers normalised (accents stripped, ɛ→e, ɔ→o) as `lingala-pilot.md` §8.1 [V-doc]; spelling-aloud items scored on the letter sequence. Reading aid: tone-marked forms (acute = high) shown with audio at A1–A2, faded from the start of B1 (a level trigger, named in the map row) *(judgement)*. Letter names said aloud are commonly French in Kinshasa [I]. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2), widened to the orthography (checklist S1–S3). Spelling variation: `lingala-frequency.md` §1.2, §7 [V-doc]; letter names said aloud (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Grading rules: `docs/lingala-pilot.md` §8 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `introducing-yourself`
- **Form:** Frame by label: greeting → name with "be" or "call" → origin with na → family with `possessive-na-pronoun`.
- **Use:** meeting someone: name, origin, where you live, family, languages.
- **Pitfalls:** Register limits and the slips they guard against: add a kin title to an older person (`respectful-address`).
- **Teach and prove:** scripted dialogue from attested captions, then personalised. Mastery: profile F; in a scene, a self-introduction that hits the target forms (name, origin with na, one family item with the na + pronoun possessive) on two days.
- **Sources:** Map §6 row: CEFR (as French D3). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `likes-wants-needs`
- **Form:** Frame by label: that verb in -í + noun, or + infinitive for "want to".
- **Use:** saying what you like, want and need; one verb covers like, want and love (APiCS F67 [V-doc map]).
- **Pitfalls:** Register limits and the slips they guard against: blunt "I want" to elders is softened at A2 (`polite-requests`).
- **Teach and prove:** preference surveys, menu choices. Mastery: states three likes and one need.
- **Sources:** Map §6 row: APiCS F67, F97; ex. 60-94, 60-139; "love" and "need" (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `everyday-transactions`
- **Form:** Frame by label: greeting → "how much" question → number (often French) → thanks.
- **Use:** market, shop, taxi: asking a price, paying, giving a destination.
- **Pitfalls:** Register limits and the slips they guard against: greet before asking; a kin title to the seller [I] (hence the `respectful-address` prerequisite added at the resolver pass).
- **Teach and prove:** role-play with attested audio: Okiri captions once counted; until then the FSI *Lingala Basic Course* dialogues and African Storybook Lingala (see `yes-no-answers-and-tags`). Mastery: profile F; scene targets greeting, the "how much" question and a number, on two days.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `simple-online-posts`
- **Form:** Frame by label: greeting + one statement; emoji and French reactions are normal.
- **Use:** a short post, greeting or reaction in a group chat; a simple form.
- **Pitfalls:** Register limits and the slips they guard against: spelling is free; no tone marks expected.
- **Teach and prove:** write a greeting post; fill a form. Mastery: profile F; a two-line post containing a greeting and one statement with a correct subject prefix (matcher-checked), on two days.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `relaying-simple-information`
- **Form:** Frame by label: "he/she says" + the item; numbers in French accepted.
- **Use:** passing on a price, time, name or place from a sign or a person, often heard in French.
- **Pitfalls:** All: translating the message word for word instead of passing on the price, time or place; dropping the French number the listener expects [I]. Register limits: none at this level.
- **Teach and prove:** listen-and-pass-on tasks. Mastery: relays one item correctly.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `greetings-politeness`
- **Form:** Frame by label: greeting → health question → family question → reply; greeting is expected before business [I].
- **Use:** greetings by time and relation, asking after health and family, thanks, leave-taking.
- **Pitfalls:** Register limits and the slips they guard against: extended greeting with elders; short forms among peers; French greetings common in town.
- **Teach and prove:** audio from captions; sequencing tasks. Mastery: a full greeting exchange with an older person.
- **Sources:** Map §6 row: FSI; CEFR [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `respectful-address`
- **Form:** Frame by label: kin titles (mother, father, elder, uncle) as address terms; French titles in offices.
- **Use:** addressing elders and strangers without a polite pronoun (APiCS F18 [V-doc map]).
- **Pitfalls:** Register limits and the slips they guard against: a first name alone to an elder is rude [I].
- **Teach and prove:** choose-the-address-form scenarios. Mastery: picks the right title for age and setting.
- **Sources:** Map §6 row: APiCS F18 (no pronoun distinction); titles (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `french-in-lingala-awareness`
- **Form:** Frame by label: French nouns with Lingala plurals; French numbers.
- **Use:** hearing French words, numbers and phrases inside Lingala; loans are 3.3% of running words but sit in 44% of WAXAL utterances [V-doc `lingala-frequency.md` §3.1].
- **Pitfalls:** Register limits and the slips they guard against: French share varies with speaker and setting (map §8).
- **Teach and prove:** recognition; French-native learners get the loans as known items. Mastery: understands Lingala speech with French insertions at A1 topics.
- **Sources:** Map §6 row: M20 ch. 10; APiCS F326, F333–335; Bok88; M&B98; lingala-pilot §7.3 [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

---

## A2

44 concepts, in implementation-list order.

### `past-aki`
- **Form:** -ákí after the root (extensions between root and -ákí) [V-doc map].
- **Use:** completed past events, as against -í, which foregrounds the present result.
- **Pitfalls:** fr: mapping -í/-ákí to passé composé/passé simple; en: -ákí for "have done"; all: forgetting that extensions come before -ákí.
- **Teach and prove:** "yesterday" narratives vs "it is done now" contrasts. Mastery: correct -ákí vs -í choice in 8 of 10 contexts.
- **Sources:** Map §6 row: APiCS F45, F51; ex. 60-1, 60-22, 60-60, 60-70; B&M09; M95 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `habitual-aka`
- **Form:** -aka ending; 362 habitual forms in the map's WAXAL sample, 74 of them "they call it …" [V-doc map].
- **Use:** repeated, discontinuous habits; how things are usually called or done.
- **Pitfalls:** en, fr: using the progressive or -í for habits; all: hearing -aka as -ákí (tone and vowel).
- **Teach and prove:** routines and "what do they call it" chunks. Mastery: habitual in routine descriptions.
- **Sources:** Map §6 row: APiCS F47, F48; ex. 60-11, 60-65, 60-66; naming use: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `past-progressive`
- **Form:** past of "be" + infinitive [V-doc map].
- **Use:** "was doing" for background in stories.
- **Pitfalls:** fr: imparfait for all background; en: overuse.
- **Teach and prove:** background/foreground in picture stories. Mastery: one background clause in a short story.
- **Sources:** Map §6 row: APiCS F46; ex. 60-69, 60-90, 60-101 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `subjunctive-hortative`
- **Form:** final -a with a high tone on the subject prefix (APiCS ex. 60-140 [V-doc map]; ex. 60-173 ná-li-a [V, re-read today]); same spelling as the unmarked form, and, with vowel-final roots, as the -í form.
- **Use:** let's, so that, wishes, soft commands, "want someone to".
- **Pitfalls:** all: not hearing it (tone only); fr, es, pt-BR: looking for conjunction triggers.
- **Teach and prove:** audio-only recognition first. Typed answers cannot check the tone (the grader strips tone marks, `lingala-pilot.md` §8.1 [V-doc]), so productive evidence comes from context-forced frames ("let's", "so that", "want someone to") where only the subjunctive's spelling fits against -ko-, -í (consonant-final roots) or the infinitive; the tone itself is proved in `grammatical-tone` (audio). Mastery: profile G with those frames.
- **Sources:** Map §6 row: APiCS F97; ex. 60-140, 60-143, 60-144, 60-173 (comments: high tone on the subject prefix marks the subjunctive) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. APiCS examples 60-173 and 60-135 re-read at apics-online.info on 9 Dec 2026 [V]. Grading rules: `docs/lingala-pilot.md` §8 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `prohibitive`
- **Form:** infinitive + té [V-doc map].
- **Use:** "don't …" to one or many.
- **Pitfalls:** all: negating the imperative with té after the bare root; fr: ne… pas logic.
- **Teach and prove:** sign and rule tasks. Mastery: correct prohibitive for five verbs.
- **Sources:** Map §6 row: APiCS F56; ex. 60-78 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `objects-after-the-verb`
- **Form:** objects as nouns or independent pronouns after the verb; no object prefixes in Kinshasa; both orders after "give" [V-doc map].
- **Use:** who does what to whom.
- **Pitfalls:** fr, es, pt-BR: clitic pronoun before the verb; hi: object-before-verb order.
- **Teach and prove:** pronoun replacement drills. Mastery: correct post-verbal pronoun objects.
- **Sources:** Map §6 row: APiCS F17, F57, F60, F61; ex. 60-84–87 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `supplementary-ba-plural`
- **Form:** ba- added to a noun (singular or plural) for a specific/definite plural; not on nouns already in ba- [V-doc map].
- **Use:** "the (those) Xs"; very frequent with French loans.
- **Pitfalls:** fr: using ba- for generic plurals; all: doubling ba-.
- **Teach and prove:** specific vs generic contrasts with pictures. Mastery: ba- for specific plurals only.
- **Sources:** Map §6 row: APiCS F28 (comment); loans: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `associative-plural-ba`
- **Form:** ba- + a person's name [V-doc map].
- **Use:** "X and co., X's group or family".
- **Pitfalls:** all: reading it as a plural of the name.
- **Teach and prove:** recognition in captions, then production with names. Mastery: understands and uses it with names.
- **Sources:** Map §6 row: APiCS F24; ex. 60-36 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `relative-clauses-lingala`
- **Form:** relative after the noun, introduced by the "this" form or nothing; gap for subject and object; resumptive na + pronoun for instruments [V-doc map].
- **Use:** identifying people and things.
- **Pitfalls:** en: "who/which" calques; zh-Hans, hi: prenominal relatives.
- **Teach and prove:** "the one who …" picture identification. Mastery: subject and object relatives in descriptions.
- **Sources:** Map §6 row: M20 ch. 5; APiCS F7, F92–94; ex. 60-8, 60-129–134 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `comparison-surpass`
- **Form:** the verb "surpass" as main verb or as infinitive after the adjective (APiCS F42 [V-doc map]).
- **Use:** comparing people, prices, places.
- **Pitfalls:** fr, es, pt-BR, en: "more … than" calques.
- **Teach and prove:** compare-two-pictures. Mastery: comparative sentences with both patterns recognised.
- **Sources:** Map §6 row: M20 ch. 7; APiCS F41, F42; ex. 60-55–57 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `ability-and-obligation`
- **Form:** two "can" verbs (circumstantial, also "may" and permission; know-how); "must" with impersonal "it is necessary" + subjunctive; French faut in speech [V-doc map].
- **Use:** ability, permission, obligation. The "must" frame is taught as a chunk here; no `subjunctive-hortative` prerequisite was added, so as not to lengthen the tone chain (reviews D3).
- **Pitfalls:** en, fr: one "can" for both; all: infinitive instead of subjunctive after "must".
- **Teach and prove:** can/know-how contrasts; rules. Mastery: right "can" verb in context.
- **Sources:** Map §6 row: APiCS F55; ex. 60-74, 60-75; "must" (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `reflexive-mi`
- **Form:** -mí- before the root [V-doc map].
- **Use:** "oneself"; distinct from the intensifier "himself".
- **Pitfalls:** fr: se-verbs carried over where Lingala has none; all: confusing reflexive and intensifier.
- **Teach and prove:** grooming verbs. Mastery: reflexive on five verbs.
- **Sources:** Map §6 row: APiCS F87, F88; ex. 60-121, 60-123, 60-125 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `applicative-el`
- **Form:** -el- extension. In Kinshasa spelling the extensions show one shape; dictionaries and formal (seven-vowel) text show harmony variants with ɛ/ɔ after open-vowel roots (-ɛl-/-el- type). The grader folds ɛ→e and ɔ→o, so the variants are recognition only [I; to check against Meeuwis 2020 ch. 6; Open questions, below].
- **Use:** for/to someone, at a place, for a purpose.
- **Pitfalls:** en, fr: adding a preposition instead of the extension.
- **Teach and prove:** verb pairs base/applicative with pictures. Mastery: recognises and forms applicatives of taught verbs.
- **Sources:** Map §6 row: M20 ch. 6; APiCS F69, F91; ex. 60-127, 60-128 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `causative-is`
- **Form:** -is- extension; many lexicalised causatives [V-doc map]. Harmony variants with ɛ/ɔ in dictionaries and formal text, recognition only, as in `applicative-el` [I].
- **Use:** make or let someone do; drifted meanings learnt as words.
- **Pitfalls:** fr: faire + infinitive calque; all: over-generalising to lexicalised verbs.
- **Teach and prove:** base/causative pairs. Mastery: forms causatives of taught verbs.
- **Sources:** Map §6 row: M20 ch. 6; APiCS ex. 60-80, 60-95; lexicalised causatives: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `reciprocal-an`
- **Form:** -an- extension.
- **Use:** "each other"; same form as the neuter at B1.
- **Pitfalls:** fr: se + verb; en: "each other" phrase.
- **Teach and prove:** pictures of mutual action. Mastery: reciprocal on five verbs.
- **Sources:** Map §6 row: M20 ch. 6; APiCS F89; ex. 60-124 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `indefinites-and-negation`
- **Form:** generic noun + "one" for someone/something; with té for nobody/nothing; nanu … té "not yet" (7 of 12 nanu with té nearby in the map's sample [V-doc map]); "never", "no longer" *(judgement)*.
- **Use:** negative indefinites without special pronouns.
- **Pitfalls:** fr, es, pt-BR: negative concord words (personne, nada) looked for; en: "anybody" calques.
- **Teach and prove:** question-answer pairs (who came? nobody). Mastery: nobody/nothing/not yet produced.
- **Sources:** Map §6 row: APiCS F21, F102; ex. 60-30, 60-31, 60-147; *nanu* … *té*: WAXAL sample [M]; "never", "no longer" (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `ordinals-and-dates`
- **Form:** ya + cardinal for ordinals, "first" special; dates often in French [V-doc map].
- **Use:** order, floors, dates.
- **Pitfalls:** all: ordinal suffix calques.
- **Teach and prove:** calendars and queues. Mastery: says and understands a date.
- **Sources:** Map §6 row: APiCS F35; ex. 60-45–48; dates (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `french-nouns-in-lingala`
- **Form:** French noun + ba- plural, Lingala modifiers after it, Lingala pronunciation for many speakers [V-doc map].
- **Use:** everyday objects, jobs, technology.
- **Pitfalls:** fr: French article and plural kept; en: English loans substituted.
- **Teach and prove:** loan recognition and plural formation. Mastery: loans used with Lingala morphology.
- **Sources:** Map §6 row: M20 ch. 10; Bok88; WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `degree-words`
- **Form:** degree words after the adjective; mwâ "a bit" before it and before nouns (187 tokens in the map's sample [V-doc map]).
- **Use:** very, too, a bit, a little.
- **Pitfalls:** en, fr: "very" before the adjective; all: mwâ after.
- **Teach and prove:** grading tasks. Mastery: correct position of both kinds.
- **Sources:** Map §6 row: APiCS F8; ex. 60-9, 60-10; *mwâ* before nouns: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `inclusory-conjunction`
- **Form:** plural pronoun + na + other person ("we with Marie") (APiCS F20 [V-doc map]).
- **Use:** "Marie and I", "you and your brother".
- **Pitfalls:** en, fr, es: "Marie and I" calque read as three people.
- **Teach and prove:** count-the-people listening items. Mastery: produces and interprets the pattern.
- **Sources:** Map §6 row: APiCS F20; ex. 60-28, 60-29 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `quantifiers-and-distributives`
- **Form:** nyonso "all", mingi "many/much", moke "few/little", mosusu "other/some" after the noun (ranks 49, 26, 93, 34 in balanced v2 [V computed]); repeated numeral for "one by one", "each" [I]. Added today.
- **Use:** quantity and distribution; mingi also "very" after verbs [I].
- **Pitfalls:** fr, es, en: quantifier before the noun; all: plural agreement on the quantifier.
- **Teach and prove:** count-and-share pictures. Mastery: four quantifiers in place.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). nyonso, mingi, moke, mosusu: ranks 49, 26, 93, 34 in balanced v2 [V computed]; distributive repetition (judgement, [I]) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `superlative-and-equality`
- **Form:** "surpass" + all/everyone for the superlative; lokola "like, as" (rank 75 [V computed]) and "the same" for equality [I]. Added today.
- **Use:** the best, the biggest, as big as, like.
- **Pitfalls:** fr, es, en: "the most" calques; all: lokola misused as "because".
- **Teach and prove:** ranking pictures. Mastery: superlative and equality in descriptions.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). lokola rank 75 in balanced v2 [V computed]; superlative with "surpass" extends APiCS F42 (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `duration-frequency-and-since`
- **Form:** mbala "time(s)" with numbers and mingi (rank 77); banda "since, from" (rank 320) [V computed]; "until" and durations with time nouns [I]. Added today.
- **Use:** how often, how long, since when; French time phrases common.
- **Pitfalls:** en, fr: "for/depuis" calques; all: tense choice with "since" (-í vs progressive) [I].
- **Teach and prove:** routines and timelines. Mastery: answers how often / how long / since when.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). mbala rank 77, banda rank 320 in balanced v2 [V computed]; the rest (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `health-vocab`
- **Form:** illness, symptoms, doctor, pharmacy; many medical terms French. Size and band: about 40 items.
- **Use:** Describing symptoms at a pharmacy or clinic, where many terms are French [I].
- **Pitfalls:** All: using only the 'have' ("be with") frame for pain and missing the experiencer pattern ("the head hurts me", map row `experiencer-constructions` [V-doc map]) [I for the error]. Entry data that guards against these traps: loan flag; experiencer pattern note (`experiencer-constructions`).
- **Teach and prove:** pharmacy role-play. Mastery: describes a symptom.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `daily-routine-vocab`
- **Form:** routine actions and household tasks. Size and band: about 40 items, mostly verbs.
- **Use:** Describing one's day and household tasks, often with habitual -aka [I].
- **Pitfalls:** All: using the plain present for routines where the habitual form is natural [I]. Entry data that guards against these traps: verb infinitive, habitual -aka use.
- **Teach and prove:** describe-your-day. Mastery: a routine in 6 steps.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `travel-directions-vocab`
- **Form:** travel in and out of town, directions, landmarks (covers shared `directions-vocab` and `travel-transport-vocab`). Size and band: about 40 items.
- **Use:** Asking and giving directions and travelling in and out of town [I].
- **Pitfalls:** en, fr: adding 'into', 'out of' prepositions that Lingala does not have; the direction is in the motion verb (map `preposition-na`, F81–83 [V-doc map]) [I for the error]. Entry data that guards against these traps: motion verbs with built-in direction.
- **Teach and prove:** route tasks on a map. Mastery: gives a 3-step direction.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `describing-people`
- **Form:** appearance and character. Size and band: about 40 items.
- **Use:** Describing appearance and character [I].
- **Pitfalls:** All: forcing adjectives where Lingala uses a describing verb or a ya phrase; fr, es: gender agreement [I]. Entry data that guards against these traps: adjective vs verb vs ya phrase.
- **Teach and prove:** describe-a-person. Mastery: 5-line description.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `feelings-vocab`
- **Form:** emotions and states, many as state verbs in -í. Size and band: about 30 items.
- **Use:** Saying how one feels, mostly with state verbs in -í [V-doc map §6; I].
- **Pitfalls:** en, fr: using the progressive or 'be + adjective' for states that take -í; all: missing the experiencer pattern [I]. Entry data that guards against these traps: state verb flag, experiencer pattern.
- **Teach and prove:** emotion faces; "how do you feel". Mastery: three feelings with -í.
- **Sources:** Map §6 row: CEFR; APiCS ex. 60-96 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `leisure-music-sport-vocab`
- **Form:** music, dance, football, going out. Size and band: about 40 items; sport is a frequent loan (200 in the spoken build) [V-doc `lingala-frequency.md` §3.1].
- **Use:** Talking about music, dance, football and going out [I].
- **Pitfalls:** All: assuming French or English sports terms keep their source meaning and plural [I]. Entry data that guards against these traps: loan flag.
- **Teach and prove:** weekend-plans tasks. Mastery: talks about a hobby.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `jobs-vocab`
- **Form:** jobs and workplaces, many French. Size and band: about 30 items.
- **Use:** Saying what one does and where one works, many jobs named in French [I].
- **Pitfalls:** All: forming agent nouns with a prefix where only a French loan is used, or the reverse [I]. Entry data that guards against these traps: loan flag, agent-noun prefix where native.
- **Teach and prove:** who-does-what. Mastery: says own and family jobs.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `weather-nature-vocab`
- **Form:** weather, rainy/dry seasons, river, animals; rain "falls" or "hits"; animal sex with ya (APiCS F65, F117 [V-doc map]). Size and band: about 40 items.
- **Use:** Talking about rain, seasons, the river and animals [I].
- **Pitfalls:** en, fr: 'it rains' calques; rain 'falls' or 'hits' (APiCS F65 [V-doc map]); all: marking an animal's sex with an adjective instead of ya [I for the errors]. Entry data that guards against these traps: class pair, collocating verb.
- **Teach and prove:** weather reports, animal pictures. Mastery: describes the weather.
- **Sources:** Map §6 row: APiCS F65, F117; ex. 60-90, 60-168–170; CEFR [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `grammatical-tone`
- **Form:** (1) subjunctive vs the unmarked verb form: same spelling, subject-prefix tone only (the unmarked form is B2, `unmarked-verb-form`; recognition here) [V-doc map]; (2) subjunctive vs the -í form of vowel-final roots: the prefix tone and the final tone both differ (ná-li-a vs na-li-á, ex. 60-173 [V, re-read today]); with consonant-final roots the two are spelt differently, so they are not a tone pair; (3) complementiser te vs negator té (te, ex. 60-135 [V]) [V-doc map §10.2].
- **Use:** Tone alone separates the subjunctive from the unmarked form, and the complementiser te from the negator té (APiCS ex. 60-173, 60-135) [V-doc map §10.2].
- **Pitfalls:** All: relying on spelling to tell the subjunctive from the unmarked form; en, fr: hearing the prefix tone as emphasis; all: reading te as the negator [I].
- **Teach and prove:** "which meaning?" listening on attested pairs. Mastery: 75% over the three attested families, on two days (profile P); this carries the subjunctive's audio evidence. Minimal-pair families: prefix-tone-only (subjunctive / unmarked); prefix-and-final-tone (subjunctive / -í on vowel-final roots); te / té. Scoring: audio choice only; the scene judge never scores tone (`lingala-pilot.md` §8.2 [V-doc]). Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F120; ex. 60-173; M20 ch. 2 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. APiCS examples 60-173 and 60-135 re-read at apics-online.info on 9 Dec 2026 [V]. Grading rules: `docs/lingala-pilot.md` §8 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `french-sounds-in-loanwords`
- **Form:** r (trilled or uvular), sh, zh in loans and names; adapted vs French-like pronunciation (APiCS F333 [V-doc map]).
- **Use:** French loans and names keep r, sh and zh for many speakers, adapted or French-like by speaker and setting (APiCS F333) [V-doc map].
- **Pitfalls:** fr: over-Frenchifying loans, which sounds educated or distant; en: English r; all: treating adapted forms as mistakes [I].
- **Teach and prove:** recognition of both; note on social meaning. Mastery: understands loans in either pronunciation. Minimal-pair families: none; social contrast. Scoring: both pronunciations accepted. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F125, F183, F195, F196, F333 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `open-and-close-e-o`
- **Form:** five vowels in Kinshasa vs seven (ɛ, ɔ) in north-western and formal Lingala; close o raised towards u in Kinshasa (APiCS F327 [V-doc map]).
- **Use:** Recognising the seven-vowel system of north-western and formal Lingala against Kinshasa's five (APiCS F327) [V-doc map].
- **Pitfalls:** fr: expecting é/è and o/ɔ to carry meaning in Kinshasa speech; all: believing ɛ and ɔ must be typed (the grader folds them) [I].
- **Teach and prove:** "which variety?" listening. Mastery: recognises both systems. Minimal-pair families: none taught as meaningful in Kinshasa *(judgement)*. Scoring: recognition only (map §12); grader folds ɛ→e, ɔ→o. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F121, F253, F254, F258, F259, F327 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `everyday-connectors`
- **Form:** Frame by label: clause + connector + clause; French mais, donc frequent.
- **Use:** joining short clauses: and, or, but, because, so, then, when; juxtaposition or pé, never na (APiCS F72 [V-doc map]). "Or" (to, rank 21 [V computed]) named in today's re-description.
- **Pitfalls:** Register limits and the slips they guard against: French connectors are unmarked in speech; Lingala ones in formal text.
- **Teach and prove:** join-the-sentences tasks with an explicit na trap. Mastery: 5 connectors in a short text, no na between clauses.
- **Sources:** Map §6 row: M20 ch. 8; APiCS F72; ex. 60-102, 60-103; French connectors: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `invitations-and-arrangements`
- **Form:** Frame by label: subjunctive "let's" → time/place → accept/decline with reason.
- **Use:** suggesting, accepting, declining, fixing time and place.
- **Pitfalls:** Register limits and the slips they guard against: declining an elder needs a reason and a title.
- **Teach and prove:** chat-message tasks. Mastery: makes and declines an invitation politely.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `bargaining`
- **Form:** Frame by label: price question → reaction → counter-offer with numbers (often French) → agreement.
- **Use:** market haggling: offer, counter-offer, close.
- **Pitfalls:** Register limits and the slips they guard against: joking and kin titles are normal; aggression is not [I].
- **Teach and prove:** scripted then free role-play with caption audio. Mastery: reaches a price in a role-play.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `mobile-money-and-online-transactions`
- **Form:** Frame by label: mostly French technical terms in a Lingala frame.
- **Use:** paying, transferring, ordering by phone or online.
- **Pitfalls:** Register limits and the slips they guard against: service messages are often French; Lingala for confirming with a person.
- **Teach and prove:** follow-the-steps tasks. Mastery: completes a simulated transfer.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `relaying-the-main-point`
- **Form:** Frame by label: "they said that" + main point.
- **Use:** passing on the gist of a short text or announcement, including one heard in French.
- **Pitfalls:** All: relaying details instead of the main point; switching to French for the whole message [I]. Register limits: none.
- **Teach and prove:** listen-summarise-in-one-line. Mastery: main point relayed accurately.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `group-task-language`
- **Form:** Frame by label: "what do you think?" → suggestion with subjunctive → agreement.
- **Use:** asking opinions, suggesting, agreeing in a shared task.
- **Pitfalls:** All: bare imperatives to group members who are older [I]. Register limits: deference to older group members.
- **Teach and prove:** group-chat simulation. Mastery: three moves in a shared task.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `polite-requests`
- **Form:** Frame by label: subjunctive + title + courtesy word [V-doc map].
- **Use:** asking for things politely.
- **Pitfalls:** Register limits and the slips they guard against: bare imperatives to elders are rude [I].
- **Teach and prove:** "rephrase politely" items. Mastery: polite request to an elder.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `informal-messages`
- **Form:** Frame by label: no tone marks; variant spellings accepted.
- **Use:** texting: spelling variation, abbreviations, French mixed in.
- **Pitfalls:** Register limits and the slips they guard against: chat spelling is not used in formal writing. **Words to avoid:** a short note on the strong words learners will meet in chats and in rumba and street-talk feed clips from A2, for recognition and avoidance only (attested items, never taught for use); the A2 feed policy carries the same note *(judgement)*.
- **Teach and prove:** read real-style messages (attested only); write a reply. Mastery: profile F; a reply that answers the message's question with a correct subject prefix and té placement (matcher-checked), on two days.
- **Sources:** Map §6 row: M20 ch. 2 (orthographic variation); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `spoken-contractions`
- **Form:** Frame by label: short form ↔ full form pairs.
- **Use:** the short copula, -zo-, short pronouns, short "and/also" (735 vs 46) and "because" (52 vs 7) in the map's sample [V-doc map].
- **Pitfalls:** Register limits and the slips they guard against: full forms in formal register (B1).
- **Teach and prove:** match short to full; dictation from fast audio. Mastery: understands contracted speech at A2 topics.
- **Sources:** Map §6 row: WAXAL sample [M]; M20 ch. 2 (contractions written or not) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `vocatives-clicks-and-interjections`
- **Form:** Frame by label: audio only.
- **Use:** calling someone (optional vocative particle after the name); dental click for disapproval, bilabial click for attention (APiCS F108 [V-doc map]).
- **Pitfalls:** Register limits and the slips they guard against: the dental click can be rude to elders [I].
- **Teach and prove:** recognise the meaning of each click in audio. Mastery: profile R (recognition only, map §12 since the resolver pass); lesson path only (audio).
- **Sources:** Map §6 row: APiCS F107, F108; ex. 60-155–158 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

---

## B1

37 concepts, in implementation-list order.

### `passive-am`
- **Form:** -am- extension; agent with na; some passives are everyday words ("be born") [V-doc map].
- **Use:** promoting the patient; less frequent in speech than `impersonal-they` [I].
- **Pitfalls:** en, fr, es: "be + participle" calques; all: forgetting na for the agent.
- **Teach and prove:** active/passive pairs from news captions. Mastery: forms passives of taught verbs; understands agent na.
- **Sources:** Map §6 row: M20 ch. 6; APiCS F90; ex. 60-4, 60-126 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `agentless-neuter`
- **Form:** -an- with neuter meaning, same shape as the reciprocal [V-doc map].
- **Use:** "be known", "be visible": affected subject, no agent possible.
- **Pitfalls:** all: reading every -an- as "each other".
- **Teach and prove:** disambiguation items (reciprocal or neuter?). Mastery: 80% on disambiguation.
- **Sources:** Map §6 row: APiCS F90 (comment); M20 ch. 6; WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `impersonal-they`
- **Form:** active verb with the third-person plural subject prefix for "people in general" [V-doc map].
- **Use:** the everyday alternative to the passive; also hearsay "they say".
- **Pitfalls:** en, fr: forcing a passive; fr: "on" mapped to a pronoun.
- **Teach and prove:** rewrite passives as "they" forms. Mastery: uses "they" for unknown agents.
- **Sources:** Map §6 row: APiCS F90 (comment); M20 ch. 6 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `reversive-ol`
- **Form:** -ol- pairs learnt lexically (open/close and similar; 11 tokens of a reversive "open" in the map's sample [V-doc map]); -ɔl- spellings in dictionaries and formal text, recognition only (`applicative-el`) [I].
- **Use:** undoing an action; not productive.
- **Pitfalls:** all: over-generalising -ol- to new verbs.
- **Teach and prove:** pair cards. Mastery: knows the taught pairs.
- **Sources:** Map §6 row: APiCS ex. 60-74 (a reversive verb); WAXAL sample [M]; productivity (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `combined-extensions`
- **Form:** two extensions on one verb, fixed order; reflexive + causative; passive inside the progressive [V-doc map].
- **Use:** "get oneself …-ed", "do for someone each other" type meanings.
- **Pitfalls:** all: wrong order; en, fr: adding prepositions as well.
- **Teach and prove:** build-the-verb tasks with known roots. Mastery: correct order on taught combinations.
- **Sources:** Map §6 row: M20 ch. 6 ("single or combined root extensions"); APiCS F90, F42 (comments) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `focus-nde`
- **Form:** highlighter ndé after the focused phrase (rank 28 in balanced v2 [V computed]; 161 in the map's sample [V-doc map]); a focused object moves to the front, a focused subject stays.
- **Use:** contrast and correction ("it is X that …").
- **Pitfalls:** en, fr: clefts calqued word for word; all: placing ndé before the phrase.
- **Teach and prove:** "who/what exactly?" answer tasks. Mastery: focus on subject and object correctly placed.
- **Sources:** Map §6 row: M20 ch. 9; APiCS F104; ex. 60-149, 60-150; *ndé*: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `additive-focus-pe`
- **Form:** pé (mpe in full; ranks 6 and 11 [V computed]) before or after the focused word; subject focus needs a pronoun subject [V-doc map].
- **Use:** "also, too".
- **Pitfalls:** all: pé on a prefix-only subject; fr: aussi position calque.
- **Teach and prove:** "me too" exchanges. Mastery: "also" on subject and object.
- **Sources:** Map §6 row: APiCS F106; ex. 60-152–154 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `if-clauses`
- **Form:** sókí (rank 35 [V computed]) for "if" and "whether"; French si in speech [V-doc map].
- **Use:** real and hypothetical conditions.
- **Pitfalls:** fr, es: tense-sequence rules imported; en: will in the if-clause.
- **Teach and prove:** plan-with-conditions tasks. Mastery: real conditions produced; hypothetical recognised.
- **Sources:** Map §6 row: M20 ch. 8; *sókí*: WAXAL sample [M]; hypothetical forms (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `that-clauses-and-reported-speech`
- **Form:** complementiser in a short form te (APiCS ex. 60-135 [V, re-read today]) and a full form ete (rank 18 [V computed]), or none; direct quotation common; no backshift [V-doc map]. Only the short te is homographic with the negator té, and the two differ by tone, not spelling (map §10.2, `grammatical-tone`); unaccented te is rank 8 in balanced v2 and pools both [V computed].
- **Use:** reporting speech, thought, knowledge; "seem" via "think".
- **Pitfalls:** en, fr: backshifting tenses; all: reading the short complementiser te as the negator in unmarked text (a clause-initial te after a verb of saying is "that"; a clause-final té is "not") *(judgement)*.
- **Teach and prove:** report-what-she-said tasks. Mastery: reports a statement without backshift.
- **Sources:** Map §6 row: M20 ch. 8; APiCS F63, F95–98; ex. 60-103, 60-135–144 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. APiCS examples 60-173 and 60-135 re-read at apics-online.info on 9 Dec 2026 [V]. Untagged grammar, usage and error claims above are [I] (header).

### `time-and-purpose-clauses`
- **Form:** when, before, after, until; "so that" + subjunctive [V-doc map]; mpo/mpona (ranks 24, 19 [V computed]) for purpose and cause [I].
- **Use:** sequencing and purpose.
- **Pitfalls:** fr: pour que with indicative; all: infinitive where subjunctive is needed.
- **Teach and prove:** timeline and purpose tasks. Mastery: purpose with subjunctive.
- **Sources:** Map §6 row: M20 ch. 8; APiCS F28 (comment: purpose), F99; the time-clause forms (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `imminence-and-volition`
- **Form:** constructions for "about to", "nearly", overlapping with "want" (Meeuwis 1997, not read [V-doc map]).
- **Use:** something is on the point of happening.
- **Pitfalls:** all: reading "want" literally for inanimate subjects.
- **Teach and prove:** recognition from captions, then choose-and-type the construction in "about to" frames. Mastery: profile G; recognition of imminence readings plus typed recall and one productive use in a frame where only "about to" fits.
- **Sources:** Map §6 row: M97 (title and APiCS bibliography only); the forms (judgement until M97 is read) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `noun-derivation-and-class-shifts`
- **Form:** class prefixes deriving agent, abstract and instrument nouns from verbs; class shifts that change meaning [V-doc map].
- **Use:** vocabulary expansion; abstract nouns of news.
- **Pitfalls:** all: wrong prefix for the derived type.
- **Teach and prove:** verb → noun derivation with known roots. Mastery: profile G; recognition (meaning of derived nouns), typed recall of the derived noun from a known verb, and one productive use, all only for derived forms attested in the frequency list or captions.
- **Sources:** Map §6 row: M20 ch. 3 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `french-verbs-in-lingala`
- **Form:** French verbs inside Lingala verb frames (Lingala prefixes and tense/aspect) [V-doc map].
- **Use:** technical and modern actions.
- **Pitfalls:** fr: conjugating in French; en: English verbs substituted.
- **Teach and prove:** recognition then production with attested verbs only. Mastery: profile G; recognises French verbs in Lingala frames and types one attested French verb with the right Lingala prefix and tense in a frame.
- **Sources:** Map §6 row: M20 ch. 10; Bok88; APiCS F334 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `iconic-reduplication`
- **Form:** repeated word or root for intensity or repetition; only iconic uses (APiCS [V-doc map]).
- **Use:** emphasis, repetition.
- **Pitfalls:** all: reduplicating for plural.
- **Teach and prove:** recognition with attested items, then typed recall. Mastery: profile G; interprets reduplicated forms, and types an attested reduplicated form in an intensity or repetition frame (never for plural).
- **Sources:** Map §6 row: APiCS F26; ex. 60-39 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `experiencer-constructions`
- **Form:** "I like X" or "X pleases me" (causative); "I feel pain in the head" or "the head hurts me" (APiCS F66–68 [V-doc map]).
- **Use:** feelings and pain.
- **Pitfalls:** es, pt-BR: gustar-type calques where Lingala uses the experiencer subject; en: "I have pain".
- **Teach and prove:** doctor and preference tasks with both patterns. Mastery: both patterns recognised; one produced.
- **Sources:** Map §6 row: APiCS F66–68; ex. 60-91–95 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `reference-tracking-yango`
- **Form:** the discourse uses of yango (rank 7 in balanced v2 [V computed]), the inanimate free pronoun already recognised from A1 (`independent-pronouns`): anaphora across sentences ("that one, the aforementioned"), and the fixed links for "that is why", yango wana (wana rank 17) and yango ndé [I]. Added today; re-described at the resolver pass.
- **Use:** pointing back across sentences; the backbone of cohesion in speech and news.
- **Pitfalls:** en, fr: repeating the full noun or using a subject pronoun where yango is expected; all: reading yango as a person.
- **Teach and prove:** "what does yango refer to?" items on attested passages; summary tasks. Mastery: profile G; resolves yango correctly in 8 of 10 passages, plus typed recall and one productive use of a "that is why" link in a cause-result frame.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8). yango rank 7 in balanced v2 [V computed]; its discourse uses (judgement, [I]) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `work-and-study-vocab`
- **Form:** work, school, university; mostly French terms. Size and band: about 60 items.
- **Use:** Talking about work, school and university, mostly in French terms in a Lingala frame [I].
- **Pitfalls:** All: inventing Lingala coinages where speakers use the French term [I]. Entry data that guards against these traps: loan flag; Lingala coinages where attested.
- **Teach and prove:** CV and timetable tasks. Mastery: talks about work or study.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `technology-phone-vocab`
- **Form:** phones, internet, social media, much of it French (covers shared `technology-internet-vocab`). Size and band: about 40 items.
- **Use:** Phones, mobile money, the internet and social media, much of it French [I].
- **Pitfalls:** fr: conjugating French verbs French-style instead of in a Lingala frame (`french-verbs-in-lingala`) [I]. Entry data that guards against these traps: loan flag; French verbs in Lingala frames.
- **Teach and prove:** phone-problem tasks. Mastery: explains a phone problem.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `news-and-public-life-vocab`
- **Form:** politics, society, events in news; about 43 of the balanced v2 top 500 are news-skew [V-doc `lingala-frequency.md` §8.5]. Size and band: about 80 items, recognition first.
- **Use:** Following public-life talk and the first news items (recognition) [I].
- **Pitfalls:** All: producing news-register words in everyday talk, where they sound formal [I]. Entry data that guards against these traps: skew flag, formal-register flag.
- **Teach and prove:** headline matching. Mastery: follows a headline.
- **Sources:** Map §6 row: CEFR; APiCS F315 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `music-and-lyrics-vocab`
- **Form:** rumba and gospel lyric vocabulary. Size and band: about 60 items; web lyric pages skew the web list [V-doc `lingala-frequency.md` §5.2].
- **Use:** Understanding rumba and gospel lyrics with help [I].
- **Pitfalls:** All: using lyrical or churchly words in everyday speech; taking lyric lines as everyday usage [I]. Entry data that guards against these traps: register (lyrical, churchly), attestation source.
- **Teach and prove:** lyric gap-fills from licensed clips only. Mastery: understands a chorus.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `church-and-religion-vocab`
- **Form:** church vocabulary for recognition; religious sites were 18% of web documents before filtering [V-doc `lingala-frequency.md` §5.2]. Size and band: about 50 items.
- **Use:** Recognising church vocabulary, which is very frequent in written Lingala [V-doc `lingala-frequency.md` §5.2; I].
- **Pitfalls:** All: over-learning churchly words because they are frequent on the web, and using them in everyday talk [I]. Entry data that guards against these traps: register flag (churchly), recognition-first.
- **Teach and prove:** sermon-excerpt recognition. Mastery: follows announcements in church settings.
- **Sources:** Map §6 row: lingala-pilot §5.1 [M] (religious share of web text); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `housing-and-admin-vocab`
- **Form:** renting, services, offices, forms (covers shared `housing-vocab`, `everyday-admin-vocab`). Size and band: about 50 items, French-heavy.
- **Use:** Renting, paying for services and dealing with offices and forms [I].
- **Pitfalls:** All: expecting Lingala terms where offices use French [I]. Entry data that guards against these traps: loan flag.
- **Teach and prove:** rent-a-room tasks. Mastery: handles a rental conversation.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `false-friends`
- **Form:** French words used in Kinshasa Lingala with shifted or narrower meanings, keyed by native language (French natives first). Added today. Size and band: open; only meanings attested in Okiri's captions are taught (map §12) *(judgement)*.
- **Use:** Understanding French words whose meaning has shifted in Kinshasa Lingala [I].
- **Pitfalls:** fr first, then en, es, pt-BR: reading a French loan with its French meaning; items wait for attested examples (map §12 item 2) [I]. Entry data that guards against these traps: French meaning, Kinshasa meaning, attestation reference.
- **Teach and prove:** meaning-in-context choice. Mastery: picks the Kinshasa meaning in context.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). Content gated by attestation (§12) (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `tone-in-connected-speech`
- **Form:** tone spreading and stability across words (Meeuwis 2020 ch. 2 topic only [V-doc map]).
- **Use:** Tones change or hold across word boundaries in phrases (Meeuwis 2020 ch. 2, topic only) [V-doc map].
- **Pitfalls:** All: carrying citation tones rigidly into phrases; zh-Hans: applying Mandarin sandhi habits [I].
- **Teach and prove:** shadowing of attested phrases, then audio discrimination. Mastery: 75% on phrase-pair discrimination, on two days (profile P); carries cando.b1.phonology's scored evidence. Minimal-pair families: phrase pairs from captions. Scoring: audio choice on attested phrase pairs (pick the phrase you heard, or "same or different tone?"); shadowing with contour view is practice, not scored. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: M20 ch. 2 (tone spreading and stability) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `expressing-opinion`
- **Form:** Frame by label: "think that" + clause; "what do you think?".
- **Use:** giving and asking opinions, agreeing, disagreeing.
- **Pitfalls:** Register limits and the slips they guard against: open disagreement with elders is softened (B2).
- **Teach and prove:** opinion prompts. Mastery: opinion with one reason.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `sequencing-a-story`
- **Form:** Frame by label: -ákí events + time links (then, after, when).
- **Use:** telling events in order.
- **Pitfalls:** All: listing events without time links, or switching tense form at random within the sequence [I]. Register limits: none.
- **Teach and prove:** picture-story telling. Mastery: 6-event story in order.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `cause-and-consequence`
- **Form:** Frame by label: because, that is why (yango-based), so.
- **Use:** reasons and results.
- **Pitfalls:** Register limits and the slips they guard against: French donc and parce que in speech.
- **Teach and prove:** why-chains. Mastery: two causes and a result.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `complaints-and-problems`
- **Form:** Frame by label: problem → past event → request with subjunctive.
- **Use:** saying what is wrong, asking for a fix.
- **Pitfalls:** Register limits and the slips they guard against: indirectness with superiors (B2).
- **Teach and prove:** complaint role-plays. Mastery: complains and gets a fix.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `hopes-plans-ambitions`
- **Form:** Frame by label: -ko- future, "want to", if-clauses.
- **Use:** wishes, intentions, plans.
- **Pitfalls:** Register limits and the slips they guard against: religious formulas for wishes are common [I].
- **Teach and prove:** plan-your-year task. Mastery: three plans with a condition.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `online-comments-and-replies`
- **Form:** Frame by label: reaction + opinion + reason.
- **Use:** commenting and replying in detail.
- **Pitfalls:** Register limits and the slips they guard against: Lingala/French mixing is normal online.
- **Teach and prove:** reply-to-a-post. Mastery: a reasoned reply.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `summarising-a-short-text`
- **Form:** Frame by label: reported speech + main points.
- **Use:** passing on information from a clear text.
- **Pitfalls:** All: copying the source's sentences instead of summarising; adding the learner's own opinion [I]. Register limits: none.
- **Teach and prove:** summarise a story card. Mastery: accurate 3-point summary.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `checking-understanding`
- **Form:** Frame by label: echo questions, "you mean …?".
- **Use:** repeating back, asking for clarification.
- **Pitfalls:** Register limits and the slips they guard against: polite clarification with elders.
- **Teach and prove:** clarification dialogues. Mastery: clarifies a misunderstanding.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `informal-go-between`
- **Form:** Frame by label: reported speech, simplifications.
- **Use:** passing on in Lingala what someone said in French.
- **Pitfalls:** Register limits and the slips they guard against: keep French terms the listener knows.
- **Teach and prove:** French audio → Lingala relay. Mastery: relays the gist accurately.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement: a common Kinshasa situation) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `spoken-fillers`
- **Form:** Frame by label: turn-initial and turn-final fillers.
- **Use:** fillers and discourse words ("like this", "so", "only", "really"; French bon, donc) [V-doc map]; kaka "only" rank 69, bongo rank 59 [V computed].
- **Pitfalls:** Register limits and the slips they guard against: fewer in formal register.
- **Teach and prove:** "what does this filler do?" items. Mastery: recognises and uses three fillers.
- **Sources:** Map §6 row: WAXAL sample [M] (counts of the Lingala items); the French items and their functions (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `formal-register`
- **Form:** Frame by label: short ↔ full form pairs; concord markers.
- **Use:** recognising news, church and print: fuller concord, -ko- for present, full forms, formal words [V-doc map]. Recognition only (map §12).
- **Pitfalls:** Register limits and the slips they guard against: not produced before C1.
- **Teach and prove:** "street or formal?" listening. Mastery: recognition.
- **Sources:** Map §6 row: APiCS F315, F328; full and short forms: WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `spoken-vs-written-lingala`
- **Form:** Frame by label: variant tables (pe/mpe, eza/ezali) [V-doc `lingala-frequency.md` §7].
- **Use:** how written Lingala varies: spelling variants, no tone marks, contractions written or not.
- **Pitfalls:** Register limits and the slips they guard against: formal print uses fuller forms.
- **Teach and prove:** match variants. Mastery: reads variants without stalling.
- **Sources:** Map §6 row: M20 ch. 2 (orthography); language-expansion §3.1 [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `code-switching-norms`
- **Form:** Frame by label: numbers, times, technical words unmarked; whole French clauses marked (map §8).
- **Use:** when French insertion is natural, marked or signals social position.
- **Pitfalls:** Register limits and the slips they guard against: rural, church and elder settings want less French.
- **Teach and prove:** "natural or marked?" judgements. Mastery: 80% agreement with map §8 rules.
- **Sources:** Map §6 row: M&B94; M&B98; APiCS F333–335 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

---

## B2

43 concepts, in implementation-list order.

### `verb-doubling-focus`
- **Form:** the verb repeated as an infinitive for contrastive focus on the action; impossible in time clauses [V-doc map].
- **Use:** "she LENT it (not gave)".
- **Pitfalls:** en, fr: stress or a cleft instead; all: doubling in a time clause.
- **Teach and prove:** contrast-correction items with attested audio. Mastery: recognises and produces doubling for contrast.
- **Sources:** Map §6 row: M20 ch. 9; APiCS F99, F105; ex. 60-151 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `clefts-and-highlighters`
- **Form:** subject and object clefts; "it is … that" built on the inanimate pronoun + ndé; choice of highlighter [V-doc map].
- **Use:** strong focus in argument and news.
- **Pitfalls:** fr: c'est … que calqued with the wrong pronoun; all: overuse.
- **Teach and prove:** choose-the-highlighter tasks. Mastery: appropriate cleft in argument.
- **Sources:** Map §6 row: APiCS F104; M20 ch. 9; the pronoun + *ndé* pattern: WAXAL sample [M]; the choice between highlighters (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `topic-fronting`
- **Form:** topic fronted with a resumptive pronoun; contrastive pronoun-first possessive [V-doc map].
- **Use:** organising talk by topic, distinct from focus.
- **Pitfalls:** all: confusing topic with focus; dropping the resumptive.
- **Teach and prove:** topic vs focus judgement items. Mastery: correct choice in 8 of 10.
- **Sources:** Map §6 row: APiCS F2, F37 (contrastive order); fronting with a resumptive pronoun (judgement; check M20 ch. 9) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `advanced-relative-clauses`
- **Form:** relatives on instruments, places, times (resumptive na + pronoun, or applicative verb); headless relatives; nested relatives [V-doc map].
- **Use:** dense description and argument.
- **Pitfalls:** en, fr: "where/when" calques; all: missing the resumptive.
- **Teach and prove:** combine-the-sentences. Mastery: place and instrument relatives produced.
- **Sources:** Map §6 row: APiCS F91 (comment), F94; ex. 60-133, 60-134; headless and stacked relatives (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `counterfactual-conditions`
- **Form:** unreal and past-unreal conditions; "even if" with ata [V-doc map]; the exact TAM combination is not documented in sources read *(judgement)*.
- **Use:** regret, speculation, concession.
- **Pitfalls:** fr, es: conditional mood looked for.
- **Teach and prove:** recognition from captions first. Mastery: understands past-unreal conditions; produces "even if".
- **Sources:** Map §6 row: M20 ch. 8 (to check); *ata*: WAXAL sample [M]; the forms (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `reported-questions-and-commands`
- **Form:** indirect questions with sókí or a question word; reported commands with subjunctive [V-doc map].
- **Use:** relaying questions and requests.
- **Pitfalls:** en: backshift; all: infinitive for reported commands.
- **Teach and prove:** relay-the-question tasks. Mastery: both types reported correctly.
- **Sources:** Map §6 row: APiCS F97; ex. 60-143, 60-144; *sókí* "whether": WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `extension-stacking`
- **Form:** applicative + passive, causative + applicative, reciprocal + applicative, causative + passive; attested orders only [V-doc map].
- **Use:** beneficiary as subject, and other complex valency.
- **Pitfalls:** all: unattested orders.
- **Teach and prove:** decompose-the-verb tasks, then build-the-verb. Mastery: profile G; analyses stacked verbs in news text, types the stacked form of a taught verb from its parts, and uses one attested stacked form in a frame (only attested orders and forms).
- **Sources:** Map §6 row: M20 ch. 6; APiCS F90 (comment); the specific combinations (judgement; to check with the segmenter on WAXAL and captions) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `aspect-choice-present`
- **Form:** -í vs -aka vs progressive for present reference [V-doc map].
- **Use:** continuous state, discontinuous habit, time-limited habit; speaker's view.
- **Pitfalls:** all: one form for everything; fr: présent mapped to the progressive.
- **Teach and prove:** choose-the-form with context. Mastery: 80% appropriate choice.
- **Sources:** Map §6 row: APiCS F47, F48, F51; B&M09 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `past-distinctions`
- **Form:** past habitual, recent vs remote past, past before past, some by tone (Meeuwis 1995, not read [V-doc map]). Recognition only.
- **Use:** finer time reference in narrative.
- **Pitfalls:** all: forcing English/French tense distinctions.
- **Teach and prove:** recognition from captions. Mastery: recognition; needs the FE-21 exemption (map §12).
- **Sources:** Map §6 row: M95, M01 (not read); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `unmarked-verb-form`
- **Form:** no tense marker; signals an unconditional future (APiCS [V-doc map]).
- **Use:** certainty, promises.
- **Pitfalls:** all: confusing it with the subjunctive (tone) or the -ko- future.
- **Teach and prove:** audio discrimination. Mastery: profile R. Recognition only (map §12 since the resolver pass): it is spelt like the subjunctive, so a typed answer cannot show it was meant; as a grammar id it needs the FE-21 exemption.
- **Sources:** Map §6 row: APiCS F51 (comment); B&M09 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `aspectual-auxiliaries`
- **Form:** begin, finish, keep on + infinitive; still and already; nanu (rank 371 [V computed]) [V-doc map].
- **Use:** phase of an action.
- **Pitfalls:** fr: déjà/encore calques.
- **Teach and prove:** timeline items. Mastery: four auxiliaries used.
- **Sources:** Map §6 row: "finish" + *té* and *nanu*: WAXAL sample [M]; the rest (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `infinitives-as-nouns`
- **Form:** infinitive as subject, object, after ya; verb-derived abstract nouns [V-doc map].
- **Use:** argument and headlines.
- **Pitfalls:** en: gerund calques with -ing logic.
- **Teach and prove:** nominalise-the-sentence. Mastery: infinitive used as a noun.
- **Sources:** Map §6 row: M20 ch. 3 and ch. 6 (expected); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `formal-morphology-recognition`
- **Form:** class concord on adjectives, connectives and demonstratives; -ko- for present (APiCS F328 [V-doc map]). Recognition only.
- **Use:** understanding news and church Lingala.
- **Pitfalls:** all: reading -ko- as future in formal text.
- **Teach and prove:** formal-text comprehension. Mastery: comprehension; needs the FE-21 exemption.
- **Sources:** Map §6 row: APiCS F315, F328; the concord forms: G&C88 (not read; judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `news-and-media-vocab`
- **Form:** bulletin vocabulary: politics, security, health campaigns, economy, sport results. Size and band: about 150 items from the web and FLEURS columns (radio-free, `frequency/ln.md` Sources) until the radio is re-transcribed with a commercially licensed model; news-skew flags from `lingala-frequency.md` §8.5 [V-doc].
- **Use:** Following bulletins on politics, security, health campaigns, the economy and sport [I].
- **Pitfalls:** All: missing French terms said with Lingala morphology; mistaking news-register words for everyday ones [I]. Entry data that guards against these traps: news-skew flag, French loan flag.
- **Teach and prove:** bulletin comprehension. Mastery: follows a bulletin item.
- **Sources:** Map §6 row: APiCS F315; Radio Okapi Lingala journal (lingala-pilot §3.1, existence); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `society-politics-vocab`
- **Form:** government, elections, rights, churches in public life. Size and band: about 100 items.
- **Use:** Discussing government, elections, rights and the churches in public life [I].
- **Pitfalls:** All: using partisan or loaded terms without knowing their charge [I]. Entry data that guards against these traps: partisan-sensitivity flag *(judgement)*.
- **Teach and prove:** article reading. Mastery: discusses a social issue.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `business-and-economy-vocab`
- **Form:** trade, prices, wages, informal economy, mobile money. Size and band: about 80 items.
- **Use:** Talking about trade, prices, wages, informal work and mobile money [I].
- **Pitfalls:** All: translating French economic terms where the French term itself is used [I]. Entry data that guards against these traps: loan flag.
- **Teach and prove:** market-economy discussion. Mastery: explains a price rise.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `word-building`
- **Form:** class prefixes as word-building; diminutive mwâ; guessing words from root + prefix [V-doc map]. Size and band: productive patterns, not a list.
- **Use:** Guessing and forming words from a root and a class prefix, and the diminutive mwâ [V-doc map §6; I].
- **Pitfalls:** All: over-generalising class shifts to roots that do not take them; using mwâ as an adjective after the noun [I]. Entry data that guards against these traps: root links in the lexicon.
- **Teach and prove:** guess-the-meaning items. Mastery: 70% correct guesses.
- **Sources:** Map §6 row: M20 ch. 3; APiCS F8; WAXAL sample [M] [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `lexicalised-extensions`
- **Form:** extended verbs with drifted meaning, learnt as their own lemmas linked to the base [V-doc map §9 counting rule]. Size and band: about 60 items.
- **Use:** Understanding extended verbs whose meaning has drifted from the base [V-doc map §9].
- **Pitfalls:** All: computing the meaning from base + extension when it has drifted [I]. Entry data that guards against these traps: base verb, extension, drift note.
- **Teach and prove:** pair cards. Mastery: knows the taught set.
- **Sources:** Map §6 row: WAXAL sample [M] (lexicalised causatives among the most frequent verbs); lingala-pilot §3.2 (lemma decision); the meanings (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `arts-culture-vocab`
- **Form:** rumba, gospel, theatre, dance, fashion and the sape, film and TV. Size and band: about 80 items.
- **Use:** Talking about rumba, gospel, theatre, dance, fashion and the sape, film and TV [I].
- **Pitfalls:** All: translating culture-bound terms (sape) instead of keeping them [I]. Entry data that guards against these traps: culture note.
- **Teach and prove:** culture articles and clips. Mastery: discusses an artist.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `science-environment-vocab`
- **Form:** public-health campaigns, river and forest, floods and erosion, climate, basic science; mostly French in a Lingala frame. Added today. Size and band: about 60 items from the news-skew forms of the web and FLEURS columns (radio-free, `frequency/ln.md` Sources) [V-doc `lingala-frequency.md` §8.5 for the flags].
- **Use:** Following public-health campaigns and talk about the river, forest, floods and climate [I].
- **Pitfalls:** All: inventing Lingala coinages; only attested coinages are taught [I]. Entry data that guards against these traps: loan flag; Lingala coinages only where attested.
- **Teach and prove:** health-campaign and environment news items. Mastery: follows a health-campaign announcement.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2). News skew of the radio list [V-doc `lingala-frequency.md` §8.5]; contents (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `spoken-reductions`
- **Form:** contractions, dropped syllables and vowel merging across words in fast speech.
- **Use:** Fast speech contracts and merges forms; talk shows and vlogs are full of them [V-doc map §2.2].
- **Pitfalls:** All: expecting full forms and failing to segment merged vowels; fr: mis-segmenting at word boundaries [I].
- **Teach and prove:** talk-show dictation. Mastery: 80% dictation accuracy on reduced phrases. Minimal-pair families: reduced vs full phrases (attested). Scoring: dictation from fast audio, transcript scored. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: WAXAL sample [M] (contractions); the rest (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `emphatic-prosody`
- **Form:** stress and pitch for emphasis while keeping lexical tones (APiCS ex. 60-151 comment [V-doc map]).
- **Use:** Emphasis is carried by stress and pitch on top of the lexical tones (APiCS ex. 60-151 comment) [V-doc map].
- **Pitfalls:** en, fr: raising pitch for emphasis in a way that flattens the lexical tones [I].
- **Teach and prove:** shadowing. Mastery: 75% on attested emphatic-against-neutral audio pairs, on two days (profile P); shadowing is practice, self-assessed. Minimal-pair families: neutral vs emphatic versions. Scoring: none automated; imitation with contour view. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS ex. 60-151 (comment: stress marks contrast); the interaction with tone (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `variety-pronunciation`
- **Form:** Brazzaville, north-western and formal pronunciations: seven vowels, less o-raising [V APiCS F327 for north-western Lingala: 7 vowel phonemes, less upward shift of the mid-close back vowel than in Kinshasa, apics-online.info/valuesets/60-327, read 2026-12-09], French-like phonology [V APiCS F333 for social variation: the higher the social class, the more the phonology tends towards French, apics-online.info/valuesets/60-333, read 2026-12-09].
- **Use:** Recognising Brazzaville, north-western and formal pronunciations in media [I].
- **Pitfalls:** All: hearing seven vowels or less o-raising as errors; fr: preferring the French-like variety as 'correct' [I].
- **Teach and prove:** "which variety?" listening. Mastery: recognition. Minimal-pair families: variety pairs of the same word. Scoring: recognition only. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F327, F330, F333 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `argument-connectors`
- **Form:** Frame by label: in addition, however, therefore, on the other hand, finally.
- **Use:** linking an argument; Lingala and French connectors (kasi rank 16 vs French mais [V computed; V-doc map]).
- **Pitfalls:** Register limits and the slips they guard against: French connectors unmarked in speech; Lingala ones in formal text.
- **Teach and prove:** connect-the-argument. Mastery: five connectors in an argument.
- **Sources:** Map §6 row: WAXAL sample [M] (French connectors in speech); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Frequency ranks: `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed, 9 Dec 2026]. Untagged grammar, usage and error claims above are [I] (header).

### `structuring-an-argument`
- **Form:** Frame by label: announcing structure; yango-based conclusions.
- **Use:** claim, reasons, example, conclusion.
- **Pitfalls:** Register limits and the slips they guard against: proverbs can close arguments (C1).
- **Teach and prove:** short spoken argument. Mastery: four-part argument.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `hedging-and-nuance`
- **Form:** Frame by label: think + ete clause.
- **Use:** softening claims: "I think that", the circumstantial "can" for "may", "a bit", "maybe" [V-doc map].
- **Pitfalls:** Register limits and the slips they guard against: more hedging with elders.
- **Teach and prove:** hedge-the-claim items. Mastery: three hedges.
- **Sources:** Map §6 row: APiCS F55, F63; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `polite-disagreement`
- **Form:** Frame by label: title + concession + softened counterpoint.
- **Use:** disagreeing without offence, especially upward.
- **Pitfalls:** Register limits and the slips they guard against: blunt disagreement with elders is face-threatening [I].
- **Teach and prove:** disagreement role-plays. Mastery: disagrees politely with a senior.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `concession-and-opposition`
- **Form:** Frame by label: concession clause + main clause.
- **Use:** conceding and contrasting: even if (ata), although, whereas, however.
- **Pitfalls:** Register limits and the slips they guard against: French bien que and quand même common [I].
- **Teach and prove:** contrast tasks. Mastery: concession in argument.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `narrating-with-tense-shifts`
- **Form:** Frame by label: foreground/background marking.
- **Use:** keeping a story's time frame with past, habitual, progressive and -í; quoting speech directly.
- **Pitfalls:** All: forcing English or French tense sequence onto Lingala narrative; overusing -ákí for background, where the habitual or progressive is natural, or for results that matter now, where the -í form is natural (map row `narrating-with-tense-shifts` [V-doc map]) [I for the error]. Register limits: none.
- **Teach and prove:** retell a story from audio. Mastery: consistent time frame.
- **Sources:** Map §6 row: B&M09; APiCS F95; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `reformulating`
- **Form:** Frame by label: "I mean", "in other words".
- **Use:** saying something again in other words.
- **Pitfalls:** All: repeating the same words louder instead of rephrasing; switching wholly to French [I]. Register limits: none.
- **Teach and prove:** paraphrase tasks. Mastery: two paraphrases of one idea.
- **Sources:** Map §6 row: CEFR. No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `following-news-broadcasts`
- **Form:** Frame by label: recognition of bulletin formulas.
- **Use:** bulletin structure: headlines, reports, quoted officials, French sound bites.
- **Pitfalls:** Register limits and the slips they guard against: formal register throughout.
- **Teach and prove:** bulletin comprehension (licensed audio only: CSRC is CC BY 4.0 [V]; Radio Okapi has no reuse licence [V-doc `lingala-frequency.md` §8.1]). Mastery: main points of a bulletin at broadcast speed.
- **Sources:** Map §6 row: APiCS F315; Radio Okapi Lingala journal (existence); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. APiCS examples 60-173 and 60-135 re-read at apics-online.info on 9 Dec 2026 [V]. Build and spelling facts: `docs/lingala-frequency.md` [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `call-in-and-talk-show-talk`
- **Form:** Frame by label: greeting the host → taking the floor → point → closing.
- **Use:** radio and TV call-ins and talk shows.
- **Pitfalls:** Register limits and the slips they guard against: partisan shows need a label (`african-creole.md` §2.2 [V-doc]).
- **Teach and prove:** simulated call-in. Mastery: makes a point on air.
- **Sources:** Map §6 row: APiCS F316 (call-ins: widespread); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `everyday-idioms`
- **Form:** Frame by label: idiom as a unit with literal gloss.
- **Use:** figurative everyday expressions, many on body parts and on eat, see, hear [V-doc map].
- **Pitfalls:** Register limits and the slips they guard against: attested idioms only (map §12).
- **Teach and prove:** meaning-in-context. Mastery: understands 30 idioms.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `proverbs-recognition`
- **Form:** Frame by label: introducing formulas.
- **Use:** noticing a proverb, its introducing formula, its gist. Recognition only.
- **Pitfalls:** Register limits and the slips they guard against: no proverb item without attestation (map §12; `african-creole.md` §2.2a [V-doc]).
- **Teach and prove:** "is this a proverb? what does it advise?". Mastery: recognition.
- **Sources:** Map §6 row: (judgement; no proverb collection was found or read) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `relaying-detailed-arguments`
- **Form:** Frame by label: reported speech + argument connectors.
- **Use:** passing on detailed arguments of a longer text or talk.
- **Pitfalls:** All: losing the argument's structure (claim, reason, concession) when relaying; adding one's own view [I]. Register limits: none.
- **Teach and prove:** relay tasks. Mastery: accurate relay of three arguments.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `facilitating-a-discussion`
- **Form:** Frame by label: invitation → summary → question.
- **Use:** inviting reactions, building on ideas, keeping disagreement civil.
- **Pitfalls:** All: calling on elders by first name or cutting them off [I]. Register limits: deference to elders.
- **Teach and prove:** group simulation. Mastery: facilitates a 5-turn discussion.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `online-collaboration`
- **Form:** Frame by label: linking to others' posts, resolving misunderstandings.
- **Use:** coordinating in a chat thread.
- **Pitfalls:** Register limits and the slips they guard against: mixed Lingala/French normal.
- **Teach and prove:** thread tasks. Mastery: coordinates a task.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `french-to-lingala-mediation`
- **Form:** Frame by label: French term kept + Lingala explanation.
- **Use:** passing on official, medical or administrative French information in Lingala (APiCS F321, F322 [V-doc map]).
- **Pitfalls:** Register limits and the slips they guard against: accuracy over fluency for medical content.
- **Teach and prove:** French notice → Lingala relay. Mastery: accurate relay of a notice.
- **Sources:** Map §6 row: APiCS F321, F322 (comment: switching to Lingala to ensure comprehension); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `verb-noun-collocations`
- **Form:** Frame by label: collocation cards with a literal gloss; attested pairs only (map §12).
- **Use:** fixed verb + noun pairs on light verbs (hit, do, take, give, eat) learnt as units. Added today.
- **Pitfalls:** Register limits and the slips they guard against: some pairs are street register.
- **Teach and prove:** "which verb goes with this noun?" items. Mastery: 20 collocations recognised, 10 produced.
- **Sources:** Map §6 row: Added 9 Dec 2026 (session 8): shared id (`can-do.md` §2), checklist V3. Which pairs: attested items only (§12) (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `broadcast-and-church-register`
- **Form:** Frame by label: full forms, concord, Bible-derived words.
- **Use:** formal Lingala in news, sermons and announcements; news broadcasts mostly use a variety other than the Kinshasa default [V APiCS F315, apics-online.info/valuesets/60-315, read 2026-12-09].
- **Pitfalls:** Register limits and the slips they guard against: comprehension, not production.
- **Teach and prove:** comprehension of sermons and bulletins. Mastery: follows a sermon excerpt.
- **Sources:** Map §6 row: APiCS F315, F328; WAXAL sample [M] (full against short forms); lingala-pilot §5.1 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `kinshasa-street-register`
- **Form:** Frame by label: recognition of slang (attested only).
- **Use:** fast informal Kinshasa talk: French insertion, contractions, nicknames, common slang.
- **Pitfalls:** Register limits and the slips they guard against: carries the early "words to avoid" note for R4 *(judgement)*.
- **Teach and prove:** street-talk listening. Mastery: follows a casual exchange.
- **Sources:** Map §6 row: APiCS F333–335; WAXAL sample [M]; slang (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `code-switching-in-practice`
- **Form:** Frame by label: setting × topic grid.
- **Use:** when French is unmarked (numbers, technical, school, discourse words) and when it is marked (whole French clauses with elders, in rural or church settings) [V-doc map].
- **Pitfalls:** en: avoiding French altogether, which sounds unnatural in Kinshasa; fr: switching whole clauses to French where a single insertion is the norm (map §8) [I]. Register limits: map §8.
- **Teach and prove:** scenario judgements. Mastery: 80% agreement with map §8.
- **Sources:** Map §6 row: M&B94; M&B98; Bok88; APiCS F333–335; the specific settings (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `respect-and-indirectness`
- **Form:** Frame by label: titles, subjunctive, indirect formulas.
- **Use:** deference to elders, in-laws, authorities; refusing and criticising without loss of face.
- **Pitfalls:** Register limits and the slips they guard against: in-law avoidance norms vary [I].
- **Teach and prove:** refusal scenarios. Mastery: refuses an elder's request politely.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

---

## C1

29 concepts, in implementation-list order.

### `narrative-aspect-control`
- **Form:** the full TAM set across long narrative: foreground/background, flashback, vivid present.
- **Use:** storytelling and reports.
- **Pitfalls:** all: drifting time frame; en, fr: present for vividness overused.
- **Teach and prove:** long retelling, checked on its machine-checkable parts (profile O). Mastery: profile O with the target forms -ákí, -aka, -í and the progressive each used and matched by morpheme matchers in a 2-minute retelling; no AI judgement of naturalness. Experimental label (map §12).
- **Sources:** Map §6 row: B&M09; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `information-structure-control`
- **Form:** word order, topic, focus, verb doubling combined.
- **Use:** steering emphasis across extended speech.
- **Pitfalls:** all: overusing ndé.
- **Teach and prove:** rewrite-for-emphasis tasks. Mastery: appropriate emphasis choices.
- **Sources:** Map §6 row: M20 ch. 9; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `formal-concord-production`
- **Form:** formal class concord and -ko- for present in prepared text.
- **Use:** speeches, announcements, letters.
- **Pitfalls:** all: mixing street and formal forms (`dual-grammar-control` at C2).
- **Teach and prove:** prepared announcement; grader expects formal forms (map §12, item 4). Mastery: consistent formal concord in a short prepared text.
- **Sources:** Map §6 row: APiCS F328; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `clause-chaining`
- **Form:** consecutive verbs with no connector, juxtaposed clauses, embedded relatives and purpose clauses [V-doc map].
- **Use:** long spoken sentences.
- **Pitfalls:** en, fr: over-connecting with et/and.
- **Teach and prove:** listening analysis, then production. Mastery: chains three clauses naturally.
- **Sources:** Map §6 row: APiCS F72, F85 (comment); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `modality-nuance`
- **Form:** epistemic "can", necessity, the unconditional future, subjunctive wishes.
- **Use:** degrees of certainty and obligation.
- **Pitfalls:** all: binary certainty.
- **Teach and prove:** "how sure is the speaker?" items. Mastery: 80% correct.
- **Sources:** Map §6 row: APiCS F51, F55; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `ideophones-and-expressive-words`
- **Form:** ideophones and expressive adverbs for sound, manner, intensity. No source read [V-doc map §0]. Size and band: attested items only; size open.
- **Use:** Recognising ideophones for sound, manner and intensity in stories, comedy and songs (recognition only, map §12) [I].
- **Pitfalls:** All: producing ideophones out of their verb or register; no source read, so only attested forms are used (map §0) [I]. Entry data that guards against these traps: register, typical verb, audio.
- **Teach and prove:** recognition from captions. Mastery: profile R (recognition only, map §12 since the resolver pass).
- **Sources:** Map §6 row: (judgement; not covered by APiCS or by the summaries read) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `kinshasa-slang-lexicon`
- **Form:** street and youth slang; sources (French, English, other languages, inversion); dates fast. Recognition, sparing use. Size and band: attested items only.
- **Use:** Recognising street and youth slang in vlogs, comedy and songs [I].
- **Pitfalls:** All: using slang that has dated or that is offensive; using it with elders [I]. Entry data that guards against these traps: first-attested date, source language, offensiveness flag.
- **Teach and prove:** recognition. Mastery: recognition; recognition-only list (map §12).
- **Sources:** Map §6 row: K&M04; Nas15 (recalled citations, not read); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `lingala-varieties-lexicon`
- **Form:** lexical differences between Kinshasa, Brazzaville and north-western Lingala. Size and band: attested pairs only.
- **Use:** Recognising Kinshasa, Brazzaville and north-western words for the same thing (recognition only, map §12) [I].
- **Pitfalls:** All: correcting another variety's word as an error [I]. Entry data that guards against these traps: variety tags.
- **Teach and prove:** "which variety?" items. Mastery: profile R (recognition only, map §12 since the resolver pass).
- **Sources:** Map §6 row: APiCS F329, F332; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `synonym-precision`
- **Form:** near-synonyms and Lingala/French doublets. Size and band: about 100 pairs.
- **Use:** Choosing between near-synonyms and Lingala/French doublets for register and precision [I].
- **Pitfalls:** All: treating a Lingala word and its French doublet as interchangeable in every register [I]. Entry data that guards against these traps: register and connotation tags.
- **Teach and prove:** choose-the-word tasks. Mastery: 80% appropriate choice.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `academic-and-administrative-lingala`
- **Form:** Lingala of school, health, courts and administration: mostly French in a Lingala frame plus existing coinages. Size and band: about 150 items.
- **Use:** Understanding and producing the Lingala of school, health, courts and administration [I].
- **Pitfalls:** All: inventing coinages where French is used in a Lingala frame [I]. Entry data that guards against these traps: coinage vs loan.
- **Teach and prove:** administrative explanations. Mastery: explains a procedure.
- **Sources:** Map §6 row: APiCS F321, F322, F324; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `expressive-intonation`
- **Form:** irony, surprise, anger, teasing, storyteller voice, over tone.
- **Use:** Hearing irony, surprise, anger, teasing and the storyteller's voice over tone [I].
- **Pitfalls:** All: reading attitude with the native language's intonation patterns, which tone may contradict [I].
- **Teach and prove:** "which attitude?" listening. Mastery: recognition 80%. Minimal-pair families: attitude pairs. Scoring: none automated. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `french-accented-lingala`
- **Form:** educated speakers' French r, vowel quality, French stress (APiCS F333 [V-doc map]). Recognition only.
- **Use:** Recognising the French-like phonology of educated speakers and its social meaning (APiCS F333) [V-doc map].
- **Pitfalls:** fr: taking French-like phonology as the model to imitate; all: missing its social meaning [I].
- **Teach and prove:** speaker-profile listening. Mastery: recognition. Minimal-pair families: none. Scoring: recognition. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: APiCS F183, F333 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]. Untagged grammar, usage and error claims above are [I] (header).

### `proverbs-in-use`
- **Form:** Frame by label: introducing formula + first half.
- **Use:** advising, rebuking or closing an argument with a proverb; quoting the first half.
- **Pitfalls:** Register limits and the slips they guard against: age and status govern who may use proverbs with whom [I]; attested proverbs only.
- **Teach and prove:** "which proverb fits?" items. Mastery: appropriate use of three attested proverbs.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `figurative-language-of-songs`
- **Form:** Frame by label: quoting a line in talk.
- **Use:** rumba and gospel imagery; libanga (names called out in songs).
- **Pitfalls:** Register limits and the slips they guard against: lyrics are copyrighted: two lines at most, as in the social-song rules [V-doc `african-creole.md` §2.1].
- **Teach and prove:** lyric interpretation. Mastery: explains an image.
- **Sources:** Map §6 row: lingala-pilot §2.7 (candidate); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `oral-storytelling-conventions`
- **Form:** Frame by label: formulas (attested only; none recorded yet [V-doc `african-creole.md` §2.2a]).
- **Use:** telling a tale the Kinshasa way: openings, closings, participation, voices.
- **Pitfalls:** All: telling a tale with written-narrative habits (no audience calls, no formulaic opening and closing); only attested formulas are taught (map §12) [I]. Register limits: none.
- **Teach and prove:** retelling of an attested tale. Mastery: profile O; structural moves (an opening formula, a narrative past, the audience-response turn and a closing formula, each only in its attested form) found by the checker, on two days. The experimental label stays; it is not evidence.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `debate-and-persuasion`
- **Form:** Frame by label: structure + concession + rebuttal.
- **Use:** arguing at length, rebutting, persuading.
- **Pitfalls:** All: rebutting an older speaker head-on without the softeners of `respect-and-indirectness` [I]. Register limits: respect norms persist.
- **Teach and prove:** debate simulation. Mastery: profile O (claim, reason, concession, rebuttal moves; target connectors matched); AI judges check structure and target forms only, never Lingala quality.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `wordplay-and-humour`
- **Form:** Frame by label: none fixed.
- **Use:** teasing, banter, puns, théâtre populaire comedy.
- **Pitfalls:** Register limits and the slips they guard against: teasing elders is limited [I].
- **Teach and prove:** "why is it funny?" items from licensed clips. Mastery: explains a joke.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `media-commentary`
- **Form:** Frame by label: reported speech + evaluation.
- **Use:** discussing news: summary, fact vs opinion, comparing Lingala and French outlets.
- **Pitfalls:** Register limits and the slips they guard against: partisan sources labelled.
- **Teach and prove:** compare two reports. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `public-speaking-and-ceremony`
- **Form:** Frame by label: address → opening → thanks → closing.
- **Use:** weddings, mourning, church and community meetings.
- **Pitfalls:** Register limits and the slips they guard against: formal concord expected in some settings.
- **Teach and prove:** prepared speech. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `written-cohesion`
- **Form:** Frame by label: yango reference, connectors, paragraphing.
- **Use:** writing a longer Lingala text that hangs together with consistent spelling.
- **Pitfalls:** Register limits and the slips they guard against: few written models exist [V-doc map].
- **Teach and prove:** 200-word text. Mastery: profile O.
- **Sources:** Map §6 row: APiCS F318, F319; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `synthesis-of-sources`
- **Form:** Frame by label: attribution + synthesis.
- **Use:** combining Lingala and French sources into one Lingala account.
- **Pitfalls:** All: listing sources one by one instead of synthesising; mixing in unattested formal-register forms [I]. Register limits: none.
- **Teach and prove:** two-source summary. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `steering-a-discussion`
- **Form:** Frame by label: summary → proposal.
- **Use:** weighing viewpoints, summarising, steering to a conclusion.
- **Pitfalls:** All: steering too directly where status calls for deference [I]. Register limits: deference.
- **Teach and prove:** group simulation. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `explaining-cultural-references`
- **Form:** Frame by label: reference → literal → meaning → context.
- **Use:** explaining a proverb, song reference or custom to an outsider.
- **Pitfalls:** All: explaining a reference from the learner's own culture's frame; asserting meanings of proverbs or songs that are not attested [I]. Register limits: none.
- **Teach and prove:** explain-to-a-friend tasks. Mastery: accurate explanation.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `register-switching`
- **Form:** Frame by label: marker sets per register.
- **Use:** moving between street, neutral and formal Lingala in one conversation.
- **Pitfalls:** All: switching register mid-turn without a cue, or carrying street forms into formal settings (map §8) [I]. Register limits: map §8.
- **Teach and prove:** audience-change role-play. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `youth-language-awareness`
- **Form:** Frame by label: none.
- **Use:** Indoubil, Langila, Yabacrâne: origins, users, processes. Recognition only; sources recalled, not read [V-doc map §14].
- **Pitfalls:** Register limits and the slips they guard against: never produced.
- **Teach and prove:** recognition. Mastery: recognition.
- **Sources:** Map §6 row: K&M04; Nas14; Nas15; Ses90 (recalled citations, none read); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `code-switching-as-strategy`
- **Form:** Frame by label: switch functions.
- **Use:** switching to French for authority, quotation, precision, distance; back to Lingala for solidarity and humour.
- **Pitfalls:** All: using French to sound authoritative where it distances the listener (map §8) [I]. Register limits: map §8.
- **Teach and prove:** "why did they switch?" items. Mastery: 80% correct.
- **Sources:** Map §6 row: M&B94; M&B98; Bok88; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `strong-language-awareness`
- **Form:** Frame by label: strength scale.
- **Use:** insults, taboo words, euphemism around death, sex, illness. Recognition only.
- **Pitfalls:** Register limits and the slips they guard against: never produced in items.
- **Teach and prove:** strength ranking. Mastery: recognition.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `online-tone-and-register`
- **Form:** Frame by label: tone cues.
- **Use:** spelling choices, mixing, reading tone online.
- **Pitfalls:** All: carrying spoken bluntness into public posts; misreading teasing as hostility [I]. Register limits: none.
- **Teach and prove:** tone judgement on messages. Mastery: 80% correct.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `political-speech-register`
- **Form:** Frame by label: rhetorical devices.
- **Use:** speeches and rallies: slogans, call-and-response, proverbs, religious allusion.
- **Pitfalls:** Register limits and the slips they guard against: partisan content labelled; no endorsement.
- **Teach and prove:** analysis of licensed clips. Mastery: identifies three devices.
- **Sources:** Map §6 row: lingala-pilot §2.7 (candidate); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

---

## C2

18 concepts, in implementation-list order.

### `dual-grammar-control`
- **Form:** consistent street and formal concord, switched deliberately.
- **Use:** native-like register control.
- **Pitfalls:** all: accidental mixing.
- **Teach and prove:** paired tasks in both registers. Mastery: profile O; in the formal task the formal concord and the formal -ko- present appear where the matcher expects them, and in the Kinshasa task they do not, on two days. No native judgement exists (map §12, item 3); the experimental label stays and is not evidence.
- **Sources:** Map §6 row: APiCS F328; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `headline-and-announcement-style`
- **Form:** compressed, noun-heavy style.
- **Use:** headlines, captions, announcements.
- **Pitfalls:** all: full clauses where nominal style is expected.
- **Teach and prove:** write-the-headline. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `connotation-and-nuance`
- **Form:** social and emotional charge of near-synonyms and doublets. Size and band: open.
- **Use:** Choosing words for their social and emotional charge [I].
- **Pitfalls:** All: missing the charge of a near-synonym; no native judge exists, so production is checked on attested uses only (map §12) [I]. Entry data that guards against these traps: connotation tags.
- **Teach and prove:** connotation judgement. Mastery: 80% agreement with tagged items.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `archaic-and-religious-lexicon`
- **Form:** older missionary and Bible vocabulary; older orthography of 1900s–1930s print (the 1904 grammar and 1937 reader on archive.org [V-doc `african-creole.md` §2.1]). Recognition only. Size and band: open.
- **Use:** Reading older missionary and Bible texts and their orthography [V-doc map §6; I].
- **Pitfalls:** All: taking archaic or old-orthography forms as current usage [I]. Entry data that guards against these traps: period and source tags.
- **Teach and prove:** recognition in hymns and sermons. Mastery: recognition.
- **Sources:** Map §6 row: lingala-pilot §3.2 (Bible text, excluded from ranking); (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Source survey: `docs/content-sources/by-language/african-creole.md` §2 [V-doc]. Untagged grammar, usage and error claims above are [I] (header).

### `prosody-for-precision`
- **Form:** tone, pitch and rhythm together for fine meaning.
- **Use:** Using tone, pitch and rhythm together to make fine distinctions of focus and attitude [I].
- **Pitfalls:** All: shifting a lexical tone to mark focus instead of adding emphatic prosody over it [I].
- **Teach and prove:** shadowing of expert speakers, then audio discrimination. Mastery: 75% on attested prosodic pairs, on two days (profile P); carries cando.c2.phonology's scored evidence. Minimal-pair families: attested prosodic pairs from captions (focus placement, emphatic vs neutral). Scoring: audio choice on attested pairs of the same words said with different prosody (which meaning was meant?); shadowing is practice only. Full pronunciation entry: `docs/curriculum/phonology/ln.md`.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `allusion-and-wordplay`
- **Form:** Frame by label: none fixed; attested only.
- **Use:** twisted proverbs, allusions to songs, sermons, politics.
- **Pitfalls:** All: building allusions or puns on unattested forms; missing that a line alludes to a song or proverb [I]. Register limits: none.
- **Teach and prove:** explain-the-allusion. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `fine-modification`
- **Form:** Frame by label: hedges + degree words.
- **Use:** degree, limitation, modal nuance to pin down claims.
- **Pitfalls:** All: stacking French intensifiers where Lingala degree words or ideophones are used [I]. Register limits: none.
- **Teach and prove:** refine-the-claim. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `self-repair-and-restructuring`
- **Form:** Frame by label: repair markers.
- **Use:** backtracking and rebuilding a sentence smoothly.
- **Pitfalls:** All: abandoning the sentence or switching to French instead of repairing in Lingala [I]. Register limits: none.
- **Teach and prove:** spontaneous speaking with interruptions. Mastery: profile O.
- **Sources:** Map §6 row: CEFR; (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `genre-conventions`
- **Form:** Frame by label: genre templates.
- **Use:** sermon, bulletin, mourning speech, song dedication, theatre scene.
- **Pitfalls:** All: mixing genre markers (sermon, news, tale) in one text [I]. Register limits: sacred genres handled respectfully.
- **Teach and prove:** produce a non-professional genre. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `writing-for-broadcast`
- **Form:** Frame by label: bulletin template; formal concord expected.
- **Use:** news item, announcement or communiqué in broadcast Lingala.
- **Pitfalls:** Register limits and the slips they guard against: formal grader mode (map §12).
- **Teach and prove:** write a 100-word item. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `explaining-how-a-text-works`
- **Form:** Frame by label: analysis frame.
- **Use:** slant, register, understatement and irony in a report, sermon or speech.
- **Pitfalls:** All: describing content instead of how the text achieves its effect [I]. Register limits: none.
- **Teach and prove:** text analysis. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `building-consensus`
- **Form:** Frame by label: linking and weighing contributions.
- **Use:** guiding complex discussion to agreement.
- **Pitfalls:** All: pressing for agreement without the deference that age and status expect [I]. Register limits: deference.
- **Teach and prove:** group simulation. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `managing-online-friction`
- **Form:** Frame by label: de-escalation moves.
- **Use:** defusing misunderstandings and emotional reactions online.
- **Pitfalls:** All: escalating with street or strong language in public threads (`strong-language-awareness`) [I]. Register limits: none.
- **Teach and prove:** thread simulation. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `social-meaning-of-variation`
- **Form:** Frame by label: variable × meaning grid.
- **Use:** what French share, contractions, vowel quality and slang signal (APiCS F333 [V-doc map]).
- **Pitfalls:** All: treating French-like phonology or north-western forms as simply 'better' or 'wrong' rather than socially marked (APiCS F333–335 [V-doc map]) [I for the error]. Register limits: none.
- **Teach and prove:** speaker-profile analysis. Mastery: profile O.
- **Sources:** Map §6 row: APiCS F333–335; M&B98 [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

### `institutional-and-diplomatic-register`
- **Form:** Frame by label: institutional formulas.
- **Use:** official statements, communiqués, formal addresses, euphemism.
- **Pitfalls:** All: using street or contracted forms in institutional text; inventing formal coinages [I]. Register limits: formal concord.
- **Teach and prove:** draft a communiqué. Mastery: profile O.
- **Sources:** Map §6 row: (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `cross-cultural-mediation`
- **Form:** Frame by label: cultural explanation + reformulation.
- **Use:** mediating between Lingala speakers and another community.
- **Pitfalls:** All: explaining from one side's frame only; omitting the respect forms the Lingala side expects [I]. Register limits: none.
- **Teach and prove:** mediation simulation. Mastery: profile O.
- **Sources:** Map §6 row: CEFR (as French D9); (judgement). No reference read covers it; description and placement are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `mediating-between-varieties`
- **Form:** Frame by label: variety correspondences.
- **Use:** between Kinshasa, Brazzaville, north-western and formal written Lingala.
- **Pitfalls:** All: 'correcting' one variety into another instead of mediating between them [I]. Register limits: none.
- **Teach and prove:** variety-to-variety relay. Mastery: profile O.
- **Sources:** Map §6 row: APiCS F327–332; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]. Untagged grammar, usage and error claims above are [I] (header).

### `code-switching-native-control`
- **Form:** Frame by label: map §8.
- **Use:** matching French amount and kind to listener and setting; knowing when not to switch.
- **Pitfalls:** All: inserting French where the setting (church, elders, rural listeners) wants little of it, or avoiding it where Kinshasa peers expect it (map §8) [I]. Register limits: none.
- **Teach and prove:** scenario production judged against map §8. Mastery: profile O; experimental label (not evidence). ---
- **Sources:** Map §6 row: M&B98; APiCS F333–335; (judgement) [V-doc `docs/curriculum/ln.md` §6; APiCS read for the map through the CLDF export on 7 Dec 2026, WAXAL counts measured for the map]; the parts marked (judgement) are [I]; the keys M20, M95, M97, M01, M&B, Bok88, G&C88, FSI and the youth-language studies are named, not read [V-doc map §2.1]. Untagged grammar, usage and error claims above are [I] (header).

---

## Open questions and owner decisions

Carried from the interim file (old §5). Each open item is also an `owner` row in the review
file's disagreement log and a line in the map's "Judgement calls to verify". Section numbers
in the items refer to the old layout: old §2 = the entries above, old §3 = `phonology/ln.md`,
old §4 = `frequency/ln.md` (4.2 = "Sources", 4.3 = "Build", 4.6 = "Targets and bands",
4.7 = "Licence obligations").

1. **Standard migration.** Done on 9 December 2026: the five files now follow
   `docs/languages/STANDARD.md` (see "Migration" in the header).
2. **`docs/curriculum/README.md`** still says `ln.md` fails `validate.py` because of Swift
   blocks; it passes (218 concepts). Not edited here (outside this session's files).
3. **The 11 additions** need reviewer confirmation, especially: the yes words, tag té? and the
   answer-polarity rule (`yes-no-answers-and-tags`, all [I]); distributive repetition of
   numerals (`quantifiers-and-distributives`); the superlative pattern; the "that is why"
   use of yango.
4. **Radio column licence.** Either re-transcribe the CSRC sample with Omnilingual ASR
   (Apache-2.0) after measuring its Lingala WER, or keep balanced v2 pre-commercial and ship
   the radio-free ranking (§4.2). Owner decision.
5. **Recognition-only grammar exemption** (FE-21) for `past-distinctions` and
   `formal-morphology-recognition` (map §12) is still open.
6. **Meeuwis 2020** (about €150) would settle tone in connected speech, the finer pasts, the
   time words and much of §3; still the cheapest fix (map §0).
7. **TTS tone check:** does the ElevenLabs Lingala voice produce the subjunctive's high
   prefix? Until checked, tone items use caption audio only.
8. **Conversation data:** no corpus has greetings, market talk or family talk; Okiri captions
   are the only route. Market and kin vocabulary ranks are placeholders.
9. **Attested-only content** for idioms, proverbs, slang, collocations and false friends: the
   attestation gate (map §12, item 2) must exist before any item in these concepts ships.
10. **(Resolver pass) Tone chain.** `two-level-tones` gates 40 concepts (A1–C2) through
    `subjunctive-hortative` and `question-intonation`. Either tone-audio items are a release
    gate for ln A2 (the position taken in §2), or the owner relaxes those edges (a prerequisite
    removal, outside the add-only rule of this session). Owner decision.
11. **(Resolver pass) Recognition-only list.** Map §12 now lists 15 ids; the bundle's
    `recognitionOnlyIds` must carry them, and FE-21 must exempt the three grammar ids
    (`past-distinctions`, `formal-morphology-recognition`, `unmarked-verb-form`).
12. **(Resolver pass) True radio-free ranking.** Rebuild from the full per-source counts with
    the radio input left out (§4.2 caveat); then re-check the vocabulary bands.
13. **(Resolver pass) Extension harmony.** Check the ɛ/ɔ harmony variants of -el-, -is-, -ol-
    in formal and dictionary spelling against Meeuwis 2020 ch. 6 (`applicative-el`).
14. **(Resolver pass) Engine dependencies for the feed:** audio-choice quick checks and the
    mediation format (g); until they exist, the concepts listed in the §2 preamble are proved
    on the lesson path only.
15. **(Resolver pass) yango "that is why" links, lobí/lelo and the te/ete split** rest on [I]
    and APiCS; no reference grammar was opened. Meeuwis 2020 would settle them.

---

## Sources

**Opened today, 9 December 2026 [V]:**
- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (raw `README.md`):
  licence metadata, ASR provider table, source table, version line.
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (raw `README.md`):
  `license: cc-by-4.0`.
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (raw
  `README.md`): licence line and the `lin_Latn` config.
- ODC-By 1.0: https://opendatacommons.org/licenses/by/1-0/ (§3, §4.2, §4.3).
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
  (§3(b), §4, definition of Adapter's License).
- CSRC repackaging card: https://huggingface.co/datasets/BantuLanguagesInitiative/CSRC (raw
  `README.md`): licence section.
- MMS model card: https://huggingface.co/facebook/mms-1b-all (raw `README.md`): CC-BY-NC 4.0.
- Omnilingual ASR model card: https://huggingface.co/facebook/omniASR-CTC-1B (raw
  `README.md`): Apache-2.0; and the corpus card
  https://huggingface.co/datasets/facebook/omnilingual-asr-corpus: CC-BY-4.0.
- FrequencyWords: `https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ln/ln_50k.txt`
  → 404. The GitHub LICENSE of omnilingual-asr was read in the evidence pass (below); the FrequencyWords
  repository's own LICENSE was not read.

- APiCS Online examples 60-173 and 60-135 (resolver pass):
  https://apics-online.info/sentences/60-173, https://apics-online.info/sentences/60-135.
- Evidence pass, read 2026-12-09: APiCS value sets https://apics-online.info/valuesets/60-51 (F51),
  https://apics-online.info/valuesets/60-315 (F315), https://apics-online.info/valuesets/60-327 (F327),
  https://apics-online.info/valuesets/60-328 (F328), https://apics-online.info/valuesets/60-333 (F333);
  omnilingual-asr LICENSE https://raw.githubusercontent.com/facebookresearch/omnilingual-asr/main/LICENSE;
  see `reviews/ln.md`, "Evidence pass (sources fetched)".

**Computed today [V computed]:**
- `python3 docs/curriculum/validate.py docs/curriculum/ln.md` → 218 concepts, OK.
- Form ranks and the radio-free re-weighting from
  `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`.
- Block count check: 218 notes blocks, same ids, levels, categories and order as the map's
  implementation list (re-checked at the migration by `ios/tools/languages/acceptance.py --lang ln`, check C3).

**Okiri documents [V-doc]:**
- `docs/curriculum/ln.md` (the map, its APiCS and WAXAL evidence, §8–§12).
- `docs/lingala-frequency.md` (§1–§8: build, coverage, radio, licences).
- `docs/lingala-pilot.md` (§3.2, §5.3, §8.1, §8.2 as cited through the map).
- `docs/vocabulary-frequency-plan.md` §1 (CC BY-SA reasoning, cases A–D).
- `docs/content-sources/by-language/african-creole.md` §2 (Lingala sources and gaps).
- `docs/curriculum/can-do.md` §2–§4; `docs/curriculum/notes/README.md`;
  `docs/curriculum/frequency/sw.md`, Sources table (Leipzig access; formerly `notes/sw.md` §4.2).

**Named, not read today:** Meeuwis 2013 (APiCS Lingala, read for the map on 7 December);
Meeuwis 2020; Brisard & Meeuwis 2009; Meeuwis 1995, 1997, 2001; Bokamba 1988; Meeuwis &
Blommaert 1994, 1998; Guthrie & Carrington 1988; FSI *Lingala Basic Course* (1963); the
youth-language studies listed in map §14.
