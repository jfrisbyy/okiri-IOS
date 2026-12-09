# Nigerian Pidgin (pcm, Naijá): grammar and usage notes

```gate
language: pcm
concepts: 187
written_by: session 8 author agent (languages B), 9 December 2026; resolver pass after two AI reviews, 9 December 2026; migrated to STANDARD.md §2.2 by the session 8 migration agent, 9 December 2026
```

**Format.** `docs/languages/STANDARD.md` §2.2: one entry per concept id of the map, in map order,
under `## A1` … `## C2`, each with **Form**, **Use**, **Pitfalls**, **Teach and prove** and
**Sources**. Migrated on 9 December 2026 from the interim format (`notes/README.md` §3). What moved:
the completeness table (old §1) is now the map's `## Completeness checklist` (coverage block plus the
interim table, kept verbatim); the pronunciation notes (old §3) are `docs/curriculum/phonology/pcm.md`;
the frequency plan (old §4) is `docs/curriculum/frequency/pcm.md`. Field mapping: grammar entries keep
their interim fields (Form; Meaning and use → Use; Typical errors → Pitfalls; Teach and test → Teach
and prove). Vocabulary entries put Scope and Size and band in Form and "Each entry carries" in Teach
and prove; phrasing and register entries put Frame by label in Form and Situation plus Register
boundary in Use; pronunciation entries put Contrast in Form and Scoring and pair families in Teach and
prove. **Written during the migration, not seen by the reviewers:** the Use and Pitfalls of the 44
vocabulary and 17 pronunciation entries, the Pitfalls of the 70 phrasing and register entries, and
every Sources field (built from the map's source column, with the map's [M] tags shown as
[V computed]); they are listed in `reviews/pcm.md`, "Post-review changes (migration)".

## About these notes

**Status:** author draft, revised by the resolver after two AI reviews, session 8 (languages B), 9 December 2026. AI-written; **no native
speaker has reviewed it, and none is assumed or promised.** Two independent AI reviewer passes
follow in `docs/curriculum/reviews/pcm.md` (resolver's job). Interim format: `notes/README.md` §3 (migrated; see Format above).

**Variety taught** (from the map, `docs/curriculum/pcm.md`, decision 1): everyday urban Naija of
BBC News Pidgin, Wazobia FM, skits and Afrobeats interviews; BBC-style everyday spelling on
screen; the NLA Standard Naijá Orthography (SNO) as the sound layer; every regional, deep and
English-leaning form accepted in production.

**What was verified today (9 December 2026).**
- The map was re-read in full and re-validated with `validate.py` after this session's
  additions (187 concepts, OK) [V computed].
- UD_Naija-NSC: `LICENSE.txt` and `README.md` fetched from the GitHub repository; the train and
  dev `.conllu` files downloaded and counted (the test file was refused with HTTP 429 at first, so
  the counts below cover train + dev: 8,268 sentences, 91,083 words in the `text_orthographic`
  tier) [V computed]. Every count in this file tagged [V computed UD] comes from that run, or from
  the UPOS/deprel columns of the same two files where a part of speech is named.
- **Resolver pass (same day):** the test split was downloaded on a second try (HTTP 200) and
  `LICENSE.txt` and `README.md` re-fetched. The full treebank (9,240 sentences, 101,090
  orthographic words) reproduces the map's [M UD] figures, and the five rows added today were
  recounted on it in the map. This file keeps its train + dev counts, labelled as such.
- FineWeb-2 dataset card (`license: odc-by`) and the Nigerian Pidgin ASR 1.0 card
  (`license: cc-by-4.0`) fetched on Hugging Face [V].
- Common Voice language statistics API: `pcm` 16 h recorded, 13 h validated, 60 speakers,
  987 sentences [V]. The Common Voice licence page could not be read (JavaScript app; the Hugging
  Face card now points to the Mozilla Data Collective), so CC0 stays [I].
- Leipzig Corpora Collection: the download page returned an anti-bot challenge; whether a `pcm`
  corpus exists there is unknown [V that the page was blocked].
- Everything else is [V-doc] (taken from the map, `docs/languages/pcm.md`,
  `docs/content-sources/by-language/african-creole.md` or `docs/vocabulary-frequency-plan.md`)
  or [I].

**Rules kept.** No Naija sentences are written here. Morphemes, particles, function words,
fixed two-word labels already used as concept names in the map (*make we*, *na so*, *how far*)
and single citation forms appear as labels only. Frames are given as slots (SUBJ + *dey* + VERB).

**Mastery evidence (applies to every block; `MasteryRule.swift`, `curriculum-map.md` §2).** A
concept is mastered when the estimate reaches the earn line (about 85%) and the learner has correct
graded answers on **two different days**, covering **recognition** (picking the right answer) and
**recall** (typing or arranging the form), plus, for a **grammar** concept, **one productive use**:
a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`. A concept flagged
"Recognition only." in the map is mastered on recognition alone, on two days. No block sets its own
percentage; where a block names an item type, it says which of these three it supplies. By
category, unless a block says otherwise:
- **Grammar:** recognition = a clip-line choice; recall = a typed slot fill or card arrangement with
  the form; productive = a typed answer or a Text-scene target that needs the form.
- **Vocabulary:** recognition = picture or clip choice; recall = typing the word (everyday spelling,
  every variant accepted).
- **Phrasing and register:** recognition = choosing the fitting frame for a situation; recall and
  the proof turn = a Text-scene target judged by `SceneJudge`.
- **Pronunciation:** practice only, outside level-up (D8); never a proof route.

**Feed path.** The For you feed proves mastery only through concept-tagged graded items booked via
`AppStore.recordConceptAnswer`: grammar by a tagged recall quick check on a clip line plus a
Text-scene target for the productive use; vocabulary by tagged recognition and recall quick checks;
phrasing and register by a scene target; recognition-only concepts by tagged clip recognition checks
on two days. Watching never counts, and **Say it attempts are practice: they prove nothing**.

**Speech is not a proof route for pcm at launch.** No live pcm recogniser is built and ElevenLabs
Agents do not accept pcm ([V-doc `docs/languages/pcm.md` §4]). Every block whose task is spoken also
has a typed Text-scene route, which is the proof; speaking becomes a proof route only after the
chunked recogniser passes its 50-attempt check.

**Counts.** Counts tagged [V computed UD] in these entries are from the train + dev run described
above; counts tagged [V-doc map] or shown in the Sources line as [V computed UD, full treebank] are
the map's full-treebank counts.

## A1

### `no-inflection-pcm`
*A1 · grammar*
- **Form:** one invariant form per verb and noun; tense, aspect and mood as separate preverbal words (*dey, go, don, bin*); plural optional.
- **Use:** the frame for everything else: the learner stops looking for endings and starts listening for the word before the verb.
- **Pitfalls:** es, pt-BR, fr, hi natives add person or tense endings or English *-ed/-s* by analogy; English *-s, -ing, -ed* in English-leaning speech is accepted, not an error [V-doc map decision 1].
- **Teach and prove:** taught as an orientation card; recognition: spot the time word or marker that carries tense in a clip line; recall and productive use (its own items, not credited from other concepts): type a marker-only frame for an English prompt with no English ending (SUBJ + *go* + VERB, not VERB + *-ed*), on two days.
- **Sources:** Map row source: AP17 F40, F54, F58 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `pronouns-pcm`
*A1 · grammar*
- **Form:** *I/a, me* (object; *mi* in SNO and APiCS), *you/yu, im, e, we, una, dem*, and *de* "they" as a subject before a marker or verb; subject, object and emphatic forms differ mainly by tone [V-doc AP17 F13, F17]; *una* 233, *dem* 810, *me* 867 (*mi* 2), *de* 1,104 of which 1,076 are subjects (UPOS PRON, deprel nsubj) [V computed UD].
- **Use:** one third-person form for he, she and it; *una* is plural "you" and the everyday form, not polite or rude; *e* also serves as the dummy subject for weather and "there is".
- **Pitfalls:** en learners use *im* for objects only or avoid *e*; es/pt-BR/hi/fr expect a gender split; zh-Hans transfers well (one spoken third person).
- **Teach and prove:** chunk first (subject + *dey*); recognition of *a* for *I* and of *de* for "they" in fast speech; recall: choose the pronoun in a slot; productive: a typed answer with *una* or *dem/de* as subject.
- **Sources:** Map row source: AP17 F13, F17 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `object-clitic-am`
*A1 · grammar*
- **Form:** *am* after the verb for a third-person object (him, her, it) [V-doc AP17 F59]; 1,235 [V computed UD], rank 12.
- **Use:** the everyday third-person object; the coda of the verb resurfaces before it (`phonology/pcm.md`).
- **Pitfalls:** en hear "I am" and misparse; learners drop it and leave the verb bare; es/pt-BR/fr try to place it before the verb like their clitics.
- **Teach and prove:** contrast with *me, you, dem* objects; recognition: who/what is *am* in a clip; recall and productive: type VERB + *am* in a slot.
- **Sources:** Map row source: AP17 F59, ex 17-92 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `bare-verb-reading-pcm`
*A1 · grammar*
- **Form:** no marker: action verb = completed past, state verb (*like, know, want, sabi*) = present [V-doc AP17 F51].
- **Use:** the factative default; context and time words settle the reading.
- **Pitfalls:** en read an unmarked action verb as present (central error, map contrast notes); zh-Hans transfers well.
- **Teach and prove:** recognition: sort clip lines by "already happened" vs "true now"; then contrast with *dey* + VERB; recall: type the bare verb (no marker, no *-ed*) for an English past prompt; productive: a Text-scene turn telling what happened yesterday with bare verbs.
- **Sources:** Map row source: AP17 F51, ex 17-75, 17-76 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `possessive-before-noun-pcm`
*A1 · grammar*
- **Form:** possessor + noun: *my, your, im* (or *his/her*), *our* (*awa* in SNO), *una, dem* or a name before the possessed noun; NAME + *im* + NOUN also occurs [V-doc AP17 F37, F38]; *my* 757, *your* 504, *our* 207 as possessors [V computed UD]; English-leaning *his, her, their* accepted.
- **Use:** all possession, kin and body parts; *my* 757 [V computed UD].
- **Pitfalls:** fr/es/pt-BR put the possessor after (*de*-constructions); hi transfers order; en use *'s*, which is accepted from English-leaning speakers.
- **Teach and prove:** with `family-vocab`; recognition of the NAME + *im* + NOUN pattern; productive: build possessive phrase from two cards.
- **Sources:** Map row source: AP17 F37, F38 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `determiners-di-one`
*A1 · grammar*
- **Form:** *di* "the", *one* "a, one", both before the noun and both optional [V-doc AP17 F28–F30]; *di* 2,504, *one* 801 [V computed UD].
- **Use:** a bare noun can be definite, indefinite, singular, plural or generic; *di* marks known referents.
- **Pitfalls:** hi and zh-Hans learners omit them (fine); en, es, fr over-use *di* where a bare noun is natural; nobody is marked wrong for either.
- **Teach and prove:** recognition first (spelling *di* vs English *the*); accept bare or marked nouns in production; recall: type *di* or *one* in a slot where English needs an article; productive: one typed noun phrase in a Text-scene turn.
- **Sources:** Map row source: AP17 F28, F29, F30 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `plural-dem-pcm`
*A1 · grammar*
- **Form:** NOUN + *dem* for plural when it matters; English *-s* accepted [V-doc AP17 F22, F23].
- **Use:** plural is usually unmarked with numbers or context; *dem* after a noun is the same word as "they".
- **Pitfalls:** es/fr/pt-BR/en mark plural everywhere; learners misread NOUN + *dem* as "them".
- **Teach and prove:** listening contrast: *dem* as pronoun vs plural; productive item accepts unmarked, *dem* or *-s*.
- **Sources:** Map row source: AP17 F22, F23, F25 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `stative-verbs-as-adjectives`
*A1 · grammar*
- **Form:** SUBJ + quality word with no copula; quality words take markers like verbs (*don*, *go*, *dey*) [V-doc AP17 F3, F74].
- **Use:** describing people, food and things; *dey* + quality reads "becoming".
- **Pitfalls:** en/es/fr/pt-BR and hi (Hindi predicate adjectives need *hai*) insert *be* or *na*; zh-Hans transfers well (bare predicate adjectives).
- **Teach and prove:** taught with `copula-na-be` and `locative-dey` as the three "is" (map placement note); recognition: which slot takes nothing; recall: type SUBJ + QUALITY with no copula; productive: describe a pictured dish or person in a Text-scene turn.
- **Sources:** Map row source: AP17 F3, F74, ex 17-120 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `copula-na-be`
*A1 · grammar*
- **Form:** *na* and *be* between subject and noun; *no be* negative; sentence-initial *na* as "it's" [V-doc AP17 F73]; *na* 1,839, *be* 985 [V computed UD].
- **Use:** identity, names, jobs, what something is; *na* is also the focus marker later (`focus-na-cleft`).
- **Pitfalls:** learners use *be* or *na* before quality words; en natives translate every "is" as *be*.
- **Teach and prove:** three-way "is" sort (noun / quality / place) as recognition; recall and productive: type name + job with *na*.
- **Sources:** Map row source: AP17 F73, F76 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `locative-dey`
*A1 · grammar*
- **Form:** SUBJ + *dey* + place; *dey* alone for "being well, existing" [V-doc AP17 F75]; same spelling as progressive, tone differs (low-tone progressive in AP17 notation).
- **Use:** where someone is, "I'm fine", existence.
- **Pitfalls:** learners use *na* before places; es/pt-BR natives expect a separate locative verb (*estar*) and do well once mapped.
- **Teach and prove:** after `copula-na-be`; recognition: place vs action reading of *dey* in clips; recall: type SUBJ + *dey* + PLACE for a "where is" prompt; productive: say where you are in a Text-scene turn; no tone production is scored.
- **Sources:** Map row source: AP17 F75, F76, ex 17-214 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `negation-no-pcm`
*A1 · grammar*
- **Form:** *no* before the verb or marker in nearly every negative; the irrealis *for* comes before *no* (`irrealis-for-conditional`) [V-doc AP17 F44 comment]; *no be* negates *na* [V-doc AP17 F100]; 1,644 [V computed UD].
- **Use:** the single negator; no auxiliary support.
- **Pitfalls:** en insert *don't* (English-leaning, accepted in recognition, flagged as avoidance in production per decision 3); fr/es/pt-BR transfer *no/não/ne* well.
- **Teach and prove:** negate a slot frame; recognition of *no* + marker order (A2 builds on it).
- **Sources:** Map row source: AP17 F100, F101 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `progressive-habitual-dey`
*A1 · grammar*
- **Form:** *dey* + VERB for ongoing and habitual action; *dey* + state for becoming [V-doc AP17 F46–F48].
- **Use:** the most frequent form in speech (3,608 for *dey* overall [V computed UD]); covers "is doing" and "usually does".
- **Pitfalls:** en over-use it as a plain present for states; learners confuse it with locative *dey*.
- **Teach and prove:** contrast with bare verb (past) in pairs; recognition: now/usually/already in clips; recall: type *dey* + VERB for an "is doing" prompt; productive: a Text-scene turn about what you are doing.
- **Sources:** Map row source: AP17 F46, F47, F48, F52 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `future-go`
*A1 · grammar*
- **Form:** *go* + VERB; *go dey* "will be doing"; *no go* "won't" [V-doc AP17 F43, F44].
- **Use:** future and intention; *go* is also the motion verb, so *go go* sequences occur.
- **Pitfalls:** learners read marker *go* as motion; fr/es/pt-BR map to their *aller/ir* futures well.
- **Teach and prove:** distinguish marker from motion verb in clips; productive: plan with *go*.
- **Sources:** Map row source: AP17 F43, F44, ex 17-96 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `questions-pcm`
*A1 · grammar*
- **Form:** rising intonation; *abi*, *shebi* before the statement, or *abi* as a tag after it (UD *abi*: 10 sentence-initial, 30 medial, 8 final [V computed UD]); question words first: *wetin* (393 [V computed UD]), *who, where, when, how, why, how much*, *which*.
- **Use:** everyday questions; *abi/shebi* seek agreement; *wetin* is the identity word of Naija questions.
- **Pitfalls:** en invert or add *do*; hi and zh-Hans keep question words in place (in-situ), so the fronting rule needs practice.
- **Teach and prove:** chunked questions first (*wetin* + noun); listening for the rise (with `question-intonation`); productive: ask price, place, name.
- **Sources:** Map row source: AP17 F12, F19, F103 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `have-get`
*A1 · grammar*
- **Form:** *get* for possession; *e get* for "there is"; *no get* for "have not / there is no" [V-doc AP17 F64, F77, F78]; *get* 648 [V computed UD].
- **Use:** possession and existence share one verb.
- **Pitfalls:** en learners use *have* (English-leaning, accepted) or read *get* as "obtain"; es/fr/pt-BR existentials (*hay, il y a, tem*) map well to *e get*.
- **Teach and prove:** pair with `locative-dey` (existence vs location); productive: what you have / what there is.
- **Sources:** Map row source: AP17 F64, F77, F78 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `modals-wan-fit`
*A1 · grammar*
- **Form:** *wan* + VERB "want to, about to"; *fit* + VERB "can, may"; *no fit* "cannot" [V-doc AP17 F55, F97]; *wan* 347, *fit* 369 [V computed UD].
- **Use:** wishes, ability, permission and possibility.
- **Pitfalls:** *wan* as "about to" is missed by all groups; en confuse *fit* with "suitable".
- **Teach and prove:** listening: wish vs imminent; productive: request and ability frames.
- **Sources:** Map row source: AP17 F55, F97 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `imperative-make-we`
*A1 · grammar*
- **Form:** bare VERB for commands; *no* + VERB for "don't"; *make we* for "let's"; *abeg* softens [V-doc AP17 F56].
- **Use:** instructions, suggestions, passing on simple instructions (mediation can-do).
- **Pitfalls:** fr/es/pt-BR natives look for imperative forms; en misread *make* as "cause".
- **Teach and prove:** follow a three-step instruction clip; productive: suggest with *make we*.
- **Sources:** Map row source: AP17 F56 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `preposition-for-pcm`
*A1 · grammar*
- **Form:** *for* as general locative and goal (in, at, on, to); *from, with/wit, inside*; often no preposition after motion verbs [V-doc AP17 F79–F81]; *for* 1,595, *inside* 292 [V computed UD].
- **Use:** location, time and purpose; English-like prepositions are accepted.
- **Pitfalls:** en read *for* as purpose only; fr/es/pt-BR over-specify (*in/on/at*).
- **Teach and prove:** map one *for* to several English prepositions on picture cards; productive: where people are.
- **Sources:** Map row source: AP17 F4, F79, F80, F81 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `everyday-vocab`
*A1 · vocabulary*
- **Form:** Scope: core nouns, verbs and function words of daily life; the Naija-only layer front-loaded (*pikin* 108, *sabi* 53, *wahala* 45, *oga* 70 [V computed UD]). Size and band: ~400 lemmas of the A1 ~1,000 band (`frequency/pcm.md`), ranks 1–1,000 of the spoken list.
- **Use:** Every first exchange: people, things, daily life; the Naija-only layer (*pikin, sabi, wahala, oga*) carries the language's identity and is front-loaded even where an English cognate exists [V-doc map vocabulary section].
- **Pitfalls:** English natives recognise cognates and over-estimate their level (cognate inflation, map vocabulary section [V-doc]); es/zh-Hans/hi natives lack the English route and need sound correspondences early (map contrast notes [V-doc]); no gender or class traps (none exist) *(judgement)*.
- **Teach and prove:** English-cognate words get recognition drills; Naija-only words get recall and production; the concept is proven on its Naija-only layer (recognition and recall on two days); receptive and productive word counts tracked apart (map vocabulary section). Each entry carries: display spelling, SNO spelling, variants, origin tag (en / pt / yo / ig / ha / other), tone pattern only where contrastive, English gloss.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F109, F110 [V]; frequency list (to build); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `numbers-time`
*A1 · vocabulary*
- **Form:** Scope: English-derived numerals, naira and kobo, clock times, dates; ordinals with *number* + numeral and English ordinals [V-doc AP17 F35]. Size and band: ~60 items; all within ranks 1–2,000.
- **Use:** Prices at a market or shop, fares, phone numbers, clock times and dates.
- **Pitfalls:** Market shorthand for thousands is unverified [I]; ordinals with *number* + numeral are missed by learners who expect only *first, second* *(judgement)*; prices heard fast in clips lose final consonants (`final-consonants-pcm`).
- **Teach and prove:** listening to prices and times in clips (recognition); recall: type a heard price; productive: say or type a price and a time. Each entry carries: display and SNO spelling, how prices are said aloud in markets (thousands shorthand to verify [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F35 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `family-vocab`
*A1 · vocabulary*
- **Form:** Scope: parents, children, siblings, extended kin; *mama, papa, pikin, brother, sister*, also used for non-relatives. Size and band: ~30 items, A1 band.
- **Use:** Talking about family; kin words as address terms for non-relatives (with `respect-and-address-terms`).
- **Pitfalls:** *sister* also means "nurse" (AP17 ex 17-213 [V-doc map]); *brother*, *sister*, *mama* used for non-relatives are misread as real kin by every group *(judgement)*; address uses to verify [I].
- **Teach and prove:** family-tree recall; recognition of kin words used for strangers in clips. Each entry carries: literal kin meaning and address use (with `respect-and-address-terms`); *sister* also "nurse" flagged for `false-friends`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I] (verify address uses); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `food-drink-vocab`
*A1 · vocabulary*
- **Form:** Scope: Nigerian everyday food and drink, the buka and the market; *chop* (verb and noun), *tea* for hot drinks [V-doc map, AP17 lexicon]. Size and band: ~60 items, A1–A2 band; Yoruba/Igbo/Hausa-origin food names tagged.
- **Use:** Eating at a buka, buying food at the market, cooking talk.
- **Pitfalls:** *chop* is both "eat" and "food"; *tea* covers any hot drink (current sense to verify [I], map judgement call 7); African-origin food names carry tone on every syllable (AP17 F120 [V-doc]) and are mispronounced with English stress *(judgement)*.
- **Teach and prove:** picture match, then ordering at a buka in `everyday-transactions`. Each entry carries: origin tag, tone pattern for African-origin words (fully tone-specified per AP17 F120), regional variant names (verify [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 lexicon [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `home-vocab`
*A1 · vocabulary*
- **Form:** Scope: house, compound, rooms, objects; electricity words (*light*, *NEPA*) flagged (verify current use [I]). Size and band: ~50 items, A1 band.
- **Use:** Describing where you live, rooms and objects; talking about power cuts.
- **Pitfalls:** *light* and *NEPA* for the electricity supply: current usage unverified [I]; *compound* has a Nigerian sense English learners miss *(judgement)*.
- **Teach and prove:** mostly recognition for en natives; recall for others. Each entry carries: display and SNO spelling; English-cognate flag.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I] (verify); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `colors-vocab`
*A1 · vocabulary*
- **Form:** Scope: basic colour words used as state verbs [V-doc AP17 F116]; green/blue overlap for some speakers. Size and band: ~12 items.
- **Use:** Describing things and clothes; colours used as state verbs.
- **Pitfalls:** Learners insert *be* before a colour (it works like `stative-verbs-as-adjectives`); green/blue overlap for some speakers (AP17 F116 [V-doc map]) *(judgement)*.
- **Teach and prove:** colour + no-copula slot; recognition only for the green/blue note. Each entry carries: stative use (no copula) linked to `stative-verbs-as-adjectives`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F116 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `body-vocab`
*A1 · vocabulary*
- **Form:** Scope: body parts; *hand* covers hand and arm [V-doc AP17 F112]; finger and toe are separate words (*to* "toe" in acrolectal speech) [V AP17 F113 comment]; *leg* for leg and foot [I] (verify); body part as subject of pain. Size and band: ~30 items.
- **Use:** Saying where it hurts, describing people, health talk (A2).
- **Pitfalls:** *hand* covers hand and arm (AP17 F112 [V-doc]); *leg* for leg and foot is unverified [I]; English learners map them one to one *(judgement)*; the body part as subject of pain reverses the English frame.
- **Teach and prove:** point-to-picture items with the wide ranges; productive with `health-vocab` at A2. Each entry carries: the wider range where it differs from English; `false-friends` link.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F112 (hand/arm identity), F113 (finger/toe differentiated), F66 [V]; leg/foot [I] (verify); APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `clothing-vocab`
*A1 · vocabulary*
- **Form:** Scope: clothes, shoes, native wear, wrappers. Size and band: ~30 items.
- **Use:** Buying clothes at the market, describing what people wear, ceremonies.
- **Pitfalls:** Local garment names are often Yoruba, Igbo or Hausa words and carry tone [I]; English cognates may have Nigerian senses (to verify [I]) *(judgement)*.
- **Teach and prove:** picture match; market-buying role-play. Each entry carries: origin tag for local garment names; English-cognate flag.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `weather-vocab`
*A1 · vocabulary*
- **Form:** Scope: sun, heat, rain, harmattan; rain "falls" [V-doc AP17 F65]; dummy *e* for weather. Size and band: ~20 items.
- **Use:** Small talk about heat, rain and the harmattan; planning around the seasons.
- **Pitfalls:** Rain is said to fall (AP17 F65 [V-doc]), and learners translate English "it is raining" with *be* *(judgement)*; dummy *e* for weather is missed *(judgement)*.
- **Teach and prove:** weather clip listening; productive with the dry/rainy seasons. Each entry carries: the verb that collocates (fall, shine, hot).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F65 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `places-town-vocab`
*A1 · vocabulary*
- **Form:** Scope: market, junction, bus stop, park, church, mosque, school, hospital, office. Size and band: ~40 items.
- **Use:** Finding places in town, directions, arranging to meet.
- **Pitfalls:** *park* as motor park (to verify [I]); *junction* as a landmark is used more than street names *(judgement)*.
- **Teach and prove:** map labelling; directions role-play. Each entry carries: Nigerian sense where it differs (*park* as motor park, verify [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `directions-vocab`
*A1 · vocabulary*
- **Form:** Scope: *go, come, reach, enter, turn*, junctions and landmarks; *reach* 119 [V computed UD]. Size and band: ~25 items.
- **Use:** Asking the way, giving landmarks, taking a keke or danfo.
- **Pitfalls:** Learners add *to* after *go* or *reach*; whether a verb takes *for* or nothing before the place is a trap for es/fr/pt-BR natives *(judgement)*.
- **Teach and prove:** follow a directions clip on a map; give two-step directions. Each entry carries: whether the verb takes *for* or nothing before the place.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F79, F84 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `jobs-vocab`
*A1 · vocabulary*
- **Form:** Scope: common jobs and trades with *na/be*; *oga* for boss. Size and band: ~30 items.
- **Use:** Saying what you or someone does; talking about work.
- **Pitfalls:** *oga* is both "boss" and a respectful address term; learners use *be* or *na* inconsistently with jobs (both accepted) *(judgement)*.
- **Teach and prove:** introduce a person's job; recognition of *oga* as boss and as address term. Each entry carries: English cognate flag; local trade names tagged by origin.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `days-months-seasons`
*A1 · vocabulary*
- **Form:** Scope: English day and month names in Naija pronunciation; rainy and dry (harmattan) seasons. Size and band: ~25 items.
- **Use:** Dates, appointments, talking about the rainy and dry seasons.
- **Pitfalls:** Four-season natives (zh-Hans, fr, es, en) expect spring and autumn; harmattan is the dry-season wind, not "winter" *(judgement)*.
- **Teach and prove:** dates in listening; season contrast with four-season natives (zh-Hans, fr, es, en). Each entry carries: SNO spelling where it reflects the Naija vowels.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `common-adjectives`
*A1 · vocabulary*
- **Form:** Scope: big, small, fine, sweet, bad, plenty; degree after the word (*well well* 111 [V computed UD]) or doubling. Size and band: ~40 items.
- **Use:** Describing food, people and things; intensifying.
- **Pitfalls:** Learners add *be* or *very*; degree comes after the word or by doubling (*well well* [V computed UD]) *(judgement)*; *plenty* is also a state verb (AP17 F23 [V-doc]).
- **Teach and prove:** describe food and people; recognition of doubling for intensity (B1 `reduplication-pcm` formalises). Each entry carries: stative use; common intensifier collocate.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F8 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `common-verbs`
*A1 · vocabulary*
- **Form:** Scope: *go, come, get, make, know/sabi, see, talk/yarn, take, put, carry, give, chop, comot, waka*. Size and band: ~80 verbs, A1 band; all in UD top 1,000 [V computed UD].
- **Use:** Every action talked about at A1; the base of serial-verb chains.
- **Pitfalls:** English natives add *-ed*, *-s* or *-ing* (accepted from English-leaning speech, but taught forms are invariant); *carry*, *chop* and *hear* have wider ranges than English (`false-friends`) *(judgement)*.
- **Teach and prove:** recall for the Naija-only verbs; productive use in marker frames. Each entry carries: Naija-only vs cognate flag; serial-verb partners (*carry come*).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `vowel-system-pcm`
*A1 · pronunciation*
- **Form:** seven oral vowels written with five letters; open vs closed *e* and *o*; full vowels, no schwa [V Wikipedia Nigerian Pidgin, en.wikipedia.org, read 2026-12-09; V SNO guide, ifra-nigeria.org, read 2026-12-09; V-doc AP17 F121, F123]. The consonant notes (palatal nasal *ny*, prenasalised sounds, *h*) now sit in `labial-velars-kp-gb`.
- **Use:** Every word; full vowels in every syllable give Naija its sound and keep cognates intelligible.
- **Pitfalls:** en reduce unstressed vowels to schwa (AP17 F123: no schwa [V]); the open/closed *e* and *o* contrast is new for es (positive transfer otherwise), easy for pt-BR and fr (map contrast notes [V-doc]); everyday spelling hides the contrast *(judgement)*.
- **Teach and prove:** listen-and-repeat; recognition: pick the vowel heard; outside level-up (D8). Scoring today: transcript-only (no phonetic score); later alignment-based gross vowel identity (`phonology/pcm.md`). Pairs and families: open/closed *e*; open/closed *o*; English schwa words said with full vowels. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: W [V, secondary]; SNO guide [V]; AP17 F121, F123 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `th-stopping-pcm`
*A1 · pronunciation*
- **Form:** English *th* corresponds to *t* and *d* (*ting, dis, dat*) [V-doc AP17 F127]; *dat* 902, *dis* 844 [V computed UD].
- **Use:** Reading cognates the Naija way; recognising English-leaning speech.
- **Pitfalls:** en produce *th* (accepted, never marked wrong); hi dental stops make *t/d* easy (map contrast notes [V-doc]); content must never call it "lazy English" *(judgement)*.
- **Teach and prove:** reading BBC-style spelling aloud; framing as Naija phonology, never "lazy English". Scoring today: English *th* is shown, never scored wrong (map decision). Pairs and families: *t/th*, *d/th* in cognates. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F127 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `final-consonants-pcm`
*A1 · pronunciation*
- **Form:** codas partly or fully deleted; they resurface before vowels, *am* and *o* [V-doc AP17 F119].
- **Use:** Hearing the same word with and without its coda; linking before *am* and *o*.
- **Pitfalls:** Learners fail to recognise a verb whose coda resurfaces before *am* (AP17 F119 [V]); en hear "dropped letters" as errors *(judgement)*.
- **Teach and prove:** listening: hear the verb before *am*; teaches recognition of the same word in two shapes. Scoring today: both realisations accepted. Pairs and families: verb + *am* vs verb alone (coda present vs absent). Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F119 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `labial-velars-kp-gb`
*A1 · pronunciation*
- **Form:** double-closure *kp* and *gb* vs plain *k, p, g, b* [V SNO guide digraphs, ifra-nigeria.org, read 2026-12-09]; also the other consonants English lacks: palatal nasal *ny* [V-doc AP17 F128] and prenasalised sounds in African-origin words [V-doc AP17 F129]; *h* is present [V-doc AP17 F130] (map re-described 9 Dec 2026).
- **Use:** Frequent words and ideophones of African origin (*kpai*, *gbege*).
- **Pitfalls:** en, hi and zh-Hans have no labial-velars and say *k* or *p*, *g* or *b* *(judgement)*; *ny* is said as *n* + *y* *(judgement)*.
- **Teach and prove:** articulation video; recognition in frequent words (*kpai*); hi and zh-Hans have no labial-velars, en neither. Scoring today: later alignment check of *kp/gb* vs *k/b* (`phonology/pcm.md`); none today. Pairs and families: *kp* vs *k*; *gb* vs *b*, in loans and ideophones. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: SNO guide (kp, gb digraphs) [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `everyday-spelling-pcm`
*A1 · pronunciation*
- **Form:** BBC-style everyday spelling (*dey, wey, wetin*) as display; variants *sey/say/se* (complementiser), *make/meh*, *wan/wanna* all accepted [V-doc BBC]; *de* is NOT a variant of *dey* in a subject slot: in UD it is the subject pronoun "they" (1,076 of 1,104 nsubj [V computed UD]), so the normaliser folds *de* into *dey* only in a marker or verb slot.
- **Use:** Reading captions, BBC News Pidgin and chat; writing in the app.
- **Pitfalls:** Learners treat variants as errors; *de* in a subject slot is the pronoun "they", not *dey* ([V computed UD], notes `pronouns-pcm`) *(judgement)*.
- **Teach and prove:** reading captions; matching variants; typing needs no special characters (S2). Scoring today: grader normalisation table (map decision 2); never a spelling penalty for a common variant. Pairs and families: English-spelled vs Naija-spelled cognates (*people/pipo*). Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: BBC [V]; UD README (English-based spelling of lexical words) [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `sno-spelling-layer`
*A1 · pronunciation*
- **Form:** SNO letters and digraphs (*ch, gb, kp, sh, zh*), acute accent on contrastive high tone only [V SNO guide, ifra-nigeria.org, read 2026-12-09].
- **Use:** A sound guide under taught words and as a caption toggle.
- **Pitfalls:** Learners read SNO letters with English values; the acute marks only contrastive high tone (SNO guide [V-doc]), so unmarked syllables are not "toneless" *(judgement)*.
- **Teach and prove:** match SNO to everyday spelling; recognition only. Scoring today: accepted, never required. Full entry in `phonology/pcm.md`. Reading aid and fading (S3): SNO line shown under every taught word and as a caption toggle; default on for A1–A2 taught items, off by default from B1, learner can turn it back on *(judgement)*.
- **Sources:** Map row source: SNO guide [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `alphabet-and-spelling-aloud`
*A1 · pronunciation*
- **Form:** English letter names in Nigerian pronunciation.
- **Use:** Spelling names, streets and phone numbers aloud.
- **Pitfalls:** Letter names in a Nigerian accent differ in vowel quality from British or American names (to verify [I]).
- **Teach and prove:** spell a name or phone number aloud; dictation item. Scoring today: transcript-only (letters recognised). Pairs and families: letters that differ in vowel quality from British/American names (verify [I]). Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `question-intonation`
*A1 · pronunciation*
- **Form:** final rise turns a statement into a yes/no question (70% of yes/no questions per AP17 F103 [V-doc map]).
- **Use:** Asking yes/no questions without a question word.
- **Pitfalls:** zh-Hans and hi natives may add a particle instead of the rise; en natives add *do* *(judgement)*; the rise alone marks about 70% of yes/no questions (AP17 F103 [V-doc map]).
- **Teach and prove:** classify clip lines as question or statement; imitate the rise. Scoring today: coarse F0 final-rise check only (`phonology/pcm.md`). Pairs and families: statement vs question pairs from clips. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F103 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `introducing-yourself`
*A1 · phrasing*
- **Form:** *name* + *na* + NAME; SUBJ + *dey stay* + *for* + PLACE, taught as a fixed chunk before `progressive-habitual-dey` and `preposition-for-pcm` are analysed; SUBJ + *be* + JOB.
- **Use:** name, age, origin, where you stay, work, family links to Nigeria. Register limits: peer-level; to elders add greeting and title first (`greetings-politeness`).
- **Pitfalls:** en and fr natives use *be* before every complement, or *na* before places; *dey stay* is a fixed chunk at A1 and is misread as "is staying" *(judgement)*.
- **Teach and prove:** guided self-introduction; proof route: a typed Text-scene turn with four facts, judged by SceneJudge; speaking it is practice until the chunked pcm recogniser passes its 50-attempt check (`docs/languages/pcm.md` §4).
- **Sources:** Map row source: CEFR (as French D3); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `likes-and-dislikes`
*A1 · phrasing*
- **Form:** SUBJ + *like* + THING; THING + *dey sweet* + PERSON (experiencer as object) [V-doc AP17 F67].
- **Use:** food, music, people, places. Register limits: neutral; strong dislike words wait for B1.
- **Pitfalls:** The reversed experiencer frame (THING + *dey sweet* + PERSON, AP17 F67 [V-doc]) is misread as the thing being sweet; learners produce only the English-like *like* frame (accepted) *(judgement)*.
- **Teach and prove:** recognise the reversed experiencer frame (THING + *dey sweet* + PERSON, a chunk at A1; prerequisite `progressive-habitual-dey` added); recall: pick and type the frame; productive: two likes and one dislike in a Text scene.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F67 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `everyday-transactions`
*A1 · phrasing*
- **Form:** *how much* + NOUN; *abeg* + request; *make* + price as a fixed counter-offer chunk (A2 `make-subjunctive` analyses it; bargaining routines [I], verify).
- **Use:** market stall, shop, bus, keke, okada; asking price, mild bargaining. Register limits: buyer–seller banter is normal; keep *abeg* polite.
- **Pitfalls:** Bargaining routines are unverified [I]; learners drop *abeg* or use it with elders as if it were deference *(judgement)*.
- **Teach and prove:** role-play with Kiri as seller as a typed Text scene (SceneJudge target: a price agreed and confirmed); voice is optional practice until the pcm recogniser is built.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `simple-online-posts`
*A1 · phrasing*
- **Form:** greeting + particle *o*, used as a fixed chunk at A1 (`sentence-particles-o-sha` analyses *o* at A2); reaction interjections (B1 formalises).
- **Use:** a greeting, reaction or short post in a group chat or comment thread. Register limits: forms and official fields stay in English.
- **Pitfalls:** Learners fear chat spelling is wrong and write English; particle *o* over-used *(judgement)*.
- **Teach and prove:** write a two-line post in everyday spelling; grader accepts variants.
- **Sources:** Map row source: CEFR (as French D9); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `relaying-simple-information`
*A1 · phrasing*
- **Form:** *e sey* + information; *dem sey* + information, both taught as fixed lexical chunks at A1 (recall accepts the chunk); *sey* itself is analysed in `complement-sey` (A2).
- **Use:** pass on a name, price, time or place from an English sign or another person. Register limits: informal relay between peers.
- **Pitfalls:** Learners translate English signs word for word; *dem sey* read as "they said" only rather than "it is said" *(judgement)*.
- **Teach and prove:** read an English sign, type the relay in Naija (Text-scene target: all key facts kept).
- **Sources:** Map row source: CEFR (as French D9); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `greetings-politeness`
*A1 · register*
- **Form:** greeting + *o* (a fixed chunk at A1; *o* is analysed at A2); greeting + title (*sir, ma*: *ma* 40 [V computed UD]).
- **Use:** time-of-day greetings, greeting elders, *how far*, *how body*, thanks, sorry, leave-taking; *o* warms [V-doc AP17 F107]. Register limits: *how far* is peer-level and not for elders *(judgement)*, to check against Deuber 2005 and BBC News Pidgin usage, otherwise stays [I]; greeting elders first is expected [I].
- **Pitfalls:** *how far* to an elder is a register error *(judgement)*, to check against Deuber 2005 and BBC usage, stays [I]; skipping the greeting before a request is rude [I].
- **Teach and prove:** pick the right greeting for a pictured person; produce greeting + title.
- **Sources:** Map row source: AP17 F107 [V]; norms [I] (verify against Deuber 2005 and BBC News Pidgin usage; stays [I] until then); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `naija-and-english`
*A1 · register*
- **Form:** none; orientation concept.
- **Use:** where Naija and English are used; status as a full language. Register limits: school, government and forms in English; daily life in Naija; switching is normal.
- **Pitfalls:** Heritage learners carry the school stigma; others think Naija is slang or broken English (map "What this map is not" [V-doc]) *(judgement)*.
- **Teach and prove:** short explainer card; recognition quiz on where each is used; heritage learners get the stigma note in Kiri's voice.
- **Sources:** Map row source: AP17 language description [V]; W [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

## A2

### `completive-don`
*A2 · grammar*
- **Form:** *don* + VERB/state; *don dey* "has started doing" [V-doc AP17 F43, F52]; *don* 743 [V computed UD].
- **Use:** completed action or newly reached state ("already", "has become").
- **Pitfalls:** en read *don* as "done" only and miss the new-state reading; zh-Hans map it well to 了.
- **Teach and prove:** contrast bare verb vs *don* + VERB; recognition: finished vs ongoing in clips; recall: type *don* + VERB for an "already" prompt; productive: rewrite a clip line with *don* in a typed answer.
- **Sources:** Map row source: AP17 F43, F52 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `anterior-bin`
*A2 · grammar*
- **Form:** *bin* (also *been*) before verb or state [V-doc AP17 F45, F49]; rare: 85 [V computed UD].
- **Use:** past before past; a past state that no longer holds.
- **Pitfalls:** learners over-use *bin* as a general past (bare verb already reads past).
- **Teach and prove:** contrast "was true then, not now" pairs; production limited to state verbs first.
- **Sources:** Map row source: AP17 F45, F49 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `marker-combinations-pcm`
*A2 · grammar*
- **Form:** fixed order: *bin* > *go* > *don* > *dey*; *bin dey, go dey, don dey, bin don* [V-doc AP17 F44].
- **Use:** layered time and aspect in narratives.
- **Pitfalls:** wrong order; fr and es learners who know Haitian Creole transfer the idea (map contrast note).
- **Teach and prove:** order-the-tiles item; listening: decode two-marker chains.
- **Sources:** Map row source: AP17 F44, ex 17-65, 17-67 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `negative-completive-never`
*A2 · grammar*
- **Form:** *never/neva* replacing *no* + *don*; *never* 63 [V computed UD].
- **Use:** "haven't yet, didn't", not only "never ever".
- **Pitfalls:** the central en misreading; every group misreads it through English.
- **Teach and prove:** explicit contrast card; recognition: "not yet" vs "never" items; recall: type *never* + VERB for "haven't yet"; productive: rewrite a clip line with *no* + *don* as *never* in a typed answer.
- **Sources:** Map row source: AP17 F100, ex 17-72, 17-173 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `negation-with-markers-pcm`
*A2 · grammar*
- **Form:** *no dey, no go, no bin*; *no* before these markers, but after the irrealis *for* (*for* + *no* + *bin* + *dey*) [V-doc AP17 F50; V AP17 F44 comment, ex 17-73].
- **Use:** negating ongoing, habitual, future and past.
- **Pitfalls:** marker before *no*; en insert *don't/won't*.
- **Teach and prove:** negate given marker frames; listening for *no* + marker.
- **Sources:** Map row source: AP17 F50 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `negative-concord-pcm`
*A2 · grammar*
- **Form:** *nobody, nothing, anybody* + *no* on the verb [V-doc AP17 F102]; *nobody* 22 [V computed UD].
- **Use:** the grammar of negative indefinites.
- **Pitfalls:** en (taught at school to avoid it) and hi learners drop *no*; es/fr/pt-BR transfer concord well.
- **Teach and prove:** recognise concord as correct; production accepts concord, never marks it as an error.
- **Sources:** Map row source: AP17 F102 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `sequential-con`
*A2 · grammar*
- **Form:** *con* (also *kon, come*) + VERB; 1,038 [V computed UD], rank 16.
- **Use:** "then, and so, ended up" in narrative.
- **Pitfalls:** read as motion verb "come"; skipped in listening.
- **Teach and prove:** story retell with *con* slots; listening: count the events; with `sequencing-a-story`.
- **Sources:** Map row source: UD [V computed]; AP17 F44, F52 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `emphatic-possessive-own`
*A2 · grammar*
- **Form:** POSS + *own* for "mine, yours"; contrastive *own* [V-doc AP17 F39].
- **Use:** standalone possession and contrast.
- **Pitfalls:** en say *mine* (English-leaning, accepted).
- **Teach and prove:** whose-is-it items; productive contrast.
- **Sources:** Map row source: AP17 F39 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `demonstratives-dis-dat`
*A2 · grammar*
- **Form:** *dis, dat* before the noun; *dis one, dat one* as pronouns [V-doc AP17 F31–F33].
- **Use:** no singular/plural split.
- **Pitfalls:** en add *these/those* (accepted); fr/es/pt-BR look for gender forms.
- **Teach and prove:** point-and-name; *dat one* also anaphoric (B2 `reference-and-ellipsis-pcm`).
- **Sources:** Map row source: AP17 F31, F32, F33 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `reflexive-self-body`
*A2 · grammar*
- **Form:** POSS + *self* or POSS + *body*; *sef* "even"; reciprocal with *each other* [V-doc AP17 F87–F89].
- **Use:** reflexives, emphasis, reciprocity; *sef* 156 [V computed UD].
- **Pitfalls:** *body* reflexive misread literally.
- **Teach and prove:** recognition of *body* as reflexive; productive *self*.
- **Sources:** Map row source: AP17 F87, F88, F89 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `comparative-pass`
*A2 · grammar*
- **Form:** QUALITY + *pass* + STANDARD; *pass all* for superlative; *like*, *reach*, *the same* for equality; *no reach* "not as much as" (verify [I]); *too*, *too much* for excess [V-doc AP17 F41, F42]; *pass* 96 [V computed UD]. "*pass* alone for too much" was removed (no source).
- **Use:** comparing people, prices, places.
- **Pitfalls:** en and es insert *more* (accepted as English-leaning); zh-Hans: the standard follows the adjective after *pass*, the reverse of Mandarin A 比 B ADJ (Cantonese 過 has the Naija order) [I].
- **Teach and prove:** compare two pictured items (recognition); recall: type QUALITY + *pass* + STANDARD; productive: a comparative and a superlative in a Text-scene turn.
- **Sources:** Map row source: AP17 F41, F42 [V]; equality forms [I] (verify); 'pass' alone for 'too much' removed 9 Dec 2026 (no source); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `serial-verbs-pcm`
*A2 · grammar*
- **Form:** VERB + (OBJ) + VERB with one subject: *carry come, carry go*; *give* second for the receiver [V-doc AP17 F84, F86]; *follow* + PERSON + VERB for "with, along with" (comitative) [V AP17 F70 comment].
- **Use:** direction, purpose, benefactive.
- **Pitfalls:** es/fr/pt-BR/en insert *and* or *to*; zh-Hans transfer well.
- **Teach and prove:** picture: bring vs take away; productive chain with *carry*.
- **Sources:** Map row source: AP17 F84, F86, F70 (follow comitative) [V]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `obligation-must-suppose`
*A2 · grammar*
- **Form:** *must* + VERB; *suppose* + VERB; *no suppose* (readings [I], verify).
- **Use:** obligation and expectation; *suppose* 68 [V computed UD].
- **Pitfalls:** en read *suppose* as "assume".
- **Teach and prove:** rule cards (should / must) for recognition; recall: type *must* or *suppose* in a slot; productive: a typed advice turn. Readings to check against Faraclas 1996 and UD deprel counts; [I] until then.
- **Sources:** Map row source: UD [V computed]; [I] (verify suppose readings); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `make-subjunctive`
*A2 · grammar*
- **Form:** *make* + CLAUSE after *wan, tell, beg*; purpose *make* [V-doc AP17 F97, F98]; *make* 701, and UD's *meh* 185 (AUX 136, SCONJ 37) is the same word [V computed UD].
- **Use:** wishes about others, indirect commands, purpose.
- **Pitfalls:** en and fr map *make* to "cause"; es/pt-BR/fr subjunctive natives transfer the idea.
- **Teach and prove:** transform a command into "tell X *make*..."; listening: purpose vs causative.
- **Sources:** Map row source: AP17 F97, F98, ex 17-83 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `time-clauses-wen`
*A2 · grammar*
- **Form:** *when/wen, afta/after, before, till, since* + CLAUSE; *when* 290, *wen* 62, *before* 137, *after* 91 [V computed UD].
- **Use:** linking events in time; *before* also means "formerly" (see `time-words-and-duration-pcm`).
- **Pitfalls:** BBC spelling *afta* vs transcript *after*: both accepted.
- **Teach and prove:** order two events; with `sequencing-a-story`.
- **Sources:** Map row source: [I]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `quantifiers-pcm`
*A2 · grammar*
- **Form:** *all, some, plenty, many, every, each, everybody, nobody, half, small*, *how many, how much*; *all* 341, *some* 219, *everybody* 102, *plenty* 69, *many* 64 [V computed UD].
- **Use:** amounts in shopping, families and stories; *plenty* is also a state verb after the subject ("be plenty") [V AP17 F23 comment], which UD supports (*plenty* as clause head, deprel root, 15 of 69 [V computed UD]); *small* "a little" (position [I], verify).
- **Pitfalls:** en and fr add *of* constructions; zh-Hans add classifiers (none exist).
- **Teach and prove:** quantity pictures (recognition); *how many* vs *how much*; recall: type the quantifier in a slot; productive: a Text-scene shopping turn with *how many* or *plenty*; added 9 Dec 2026 (G14).
- **Sources:** Map row source: UD [V computed]; plenty as 'be plenty' AP17 F23 [V]; position of small [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `place-words-on-top-pcm`
*A2 · grammar*
- **Form:** *on top, under, front, back, side, inside, middle, near*, after *for* or alone; *on top* 74, *inside* 292, *back* 136, *side* 50 [V computed UD].
- **Use:** exact location with *dey*; word order of place word and noun varies (verify [I]).
- **Pitfalls:** learners stack English prepositions; hi natives expect postpositions.
- **Teach and prove:** where-is-it picture items (recognition); recall: type *for* + place word for a pictured object; productive: give a location in a Text-scene directions task; added 9 Dec 2026 (G15).
- **Sources:** Map row source: UD [V computed]; AP17 F79–F81 [V-doc rows above]; word order [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `time-words-and-duration-pcm`
*A2 · grammar*
- **Form:** *now, now now, today, tomorrow, yesterday, before, since, till, sometimes, always*, *don tay*; *now now* 26, *since* 44, *till* 35, *don tay* 5 [V computed UD].
- **Use:** *now now* = right away (reduplication), *don tay* = it has been long; readings [I] (verify).
- **Pitfalls:** *now now* read as "just now"; *before* read only as a conjunction.
- **Teach and prove:** timeline cards (recognition); listening for duration; recall: type the time word for a timeline gap; productive: a Text-scene turn on how long something took (*don tay* or *since*); added 9 Dec 2026 (G16).
- **Sources:** Map row source: UD [V computed]; readings [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `complement-sey`
*A2 · grammar*
- **Form:** VERB + *sey* + CLAUSE after *say, tell, know, think, hear, want*; optional after *know, think* [V-doc AP17 F95, F96]; *sey* 1,595 tokens, all SCONJ (mark 982, discourse or quotative 250) [V computed UD]. The verb *say* (630, all VERB) is a different word and is not evidence for the complementiser; *say* and *se* are still accepted for *sey* in learner writing.
- **Use:** reporting, believing, hearing; the quotative *dem sey* "they say, it is said". Re-levelled from B1 on 9 December 2026 (frequency; the A1–A2 relay frames use it).
- **Pitfalls:** read as the verb "say"; en insert *that*; all spelling variants accepted.
- **Teach and prove:** chunk first (*dem sey*, *e sey*, met at A1), then analysed after *tell* and *think*; recognition: *sey* as "that" in clips; recall: type *sey* in a slot after *tell* or *think*; productive: report a thought in a typed Text-scene turn.
- **Sources:** Map row source: AP17 F95, F96, F98 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `sentence-particles-o-sha`
*A2 · grammar*
- **Form:** *o* (657), *sha* (62), *sef* (156), *abi* (48), *shebi* (8), *ehen* (98) [V computed UD].
- **Use:** warmth, insistence, concession, agreement-seeking, go-ahead.
- **Pitfalls:** learners over-use *o* or read it as "oh"; zh-Hans natives map them to 啊/吧 well (sentence-final particles) [I].
- **Teach and prove:** match particle to the speaker's attitude in clips; production limited to *o* and *abi* at A2.
- **Sources:** Map row source: AP17 F104, F107 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `shopping-money-vocab`
*A2 · vocabulary*
- **Form:** Scope: markets, prices, change, transfers, POS, phone credit and data. Size and band: ~50 items, A2 band (ranks to 2,000).
- **Use:** Market and shop transactions, transfers and POS, buying data.
- **Pitfalls:** Fast-changing money talk (POS, transfers) needs dated entries [I]; learners confuse *change* (coins) with the verb *(judgement)*.
- **Teach and prove:** transaction role-plays; listening to prices. Each entry carries: English-loan flag; current naira usage notes (verify [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `travel-transport-vocab`
*A2 · vocabulary*
- **Form:** Scope: danfo, keke, okada, park, go-slow, inter-city and village travel. Size and band: ~40 items.
- **Use:** Getting around a city, travelling home to the village.
- **Pitfalls:** Terms vary by city (danfo is Lagos-centred [I], verify); *go-slow* is traffic, not "slowly" *(judgement)*.
- **Teach and prove:** route planning role-play. Each entry carries: city where the term is used (verify per city [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I] (verify terms per city); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `health-vocab`
*A2 · vocabulary*
- **Form:** Scope: symptoms, clinic, chemist, hospital; body part + *dey pain* + PERSON [V-doc AP17 F66]. Size and band: ~40 items.
- **Use:** Describing symptoms at a clinic or chemist; asking after someone's health.
- **Pitfalls:** The body part is the subject (BODY PART + *dey pain* + PERSON, AP17 F66 [V-doc]), the reverse of English; learners put the person first *(judgement)*.
- **Teach and prove:** describe a symptom; recognise the experiencer-object frame. Each entry carries: experiencer frame flag.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F66 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `daily-routine-vocab`
*A2 · vocabulary*
- **Form:** Scope: daily activities, chores, work, order of the day. Size and band: ~40 items.
- **Use:** Narrating a day, habits and chores.
- **Pitfalls:** Learners mark every habitual verb with English *-s* instead of *dey*; serial-verb partners (*go buy*) are missed *(judgement)*.
- **Teach and prove:** narrate a day with *dey* (habitual) and *con*. Each entry carries: serial-verb partner where relevant.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `leisure-sports-vocab`
*A2 · vocabulary*
- **Form:** Scope: football, Super Eagles, music, owambe parties, church and community events. Size and band: ~40 items.
- **Use:** Talking about football, music, parties and weekends.
- **Pitfalls:** Culture-bound words (owambe) need explanation, not translation [I]; football talk mixes English heavily, which is normal *(judgement)*.
- **Teach and prove:** match clips to activity; say what you do at weekends. Each entry carries: origin tag; cultural note link to `culture-and-ceremony-vocab-pcm`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `describing-people`
*A2 · vocabulary*
- **Form:** Scope: appearance and character; attitude, cleverness and cunning words (*yabas, jibiti, koni* as labels [V-doc AP17 lexicon]). Size and band: ~50 items.
- **Use:** Describing appearance and character; recognising teasing.
- **Pitfalls:** Connotation traps: some words are praise, tease or insult depending on context (*yabas, jibiti, koni* [V-doc AP17 lexicon]); learners use teasing words as neutral *(judgement)*.
- **Teach and prove:** describe a pictured person; recognise teasing words. Each entry carries: connotation flag (praise / tease / insult).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 lexicon [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `feelings-vocab`
*A2 · vocabulary*
- **Form:** Scope: emotions; fear as subject or experiencer as subject [V-doc AP17 F68]. Size and band: ~35 items.
- **Use:** Saying how you feel; reading emotions in clips.
- **Pitfalls:** Two frames: the feeling as subject (fear + *dey do* + PERSON) or the experiencer as subject (AP17 F68 [V-doc]); learners produce only the English-like one (accepted) and misread the other *(judgement)*.
- **Teach and prove:** match feeling to clip; say how you feel. Each entry carries: both frames where they exist.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F68 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `nature-and-animals-vocab`
*A2 · vocabulary*
- **Form:** Scope: farm, river, bush, animals; *man* / *woman* before an animal for sex [V-doc AP17 F117]. Size and band: ~40 items.
- **Use:** Farms, rivers, the bush and animals; folk tales.
- **Pitfalls:** Sex of animals with *man* / *woman* before the noun (AP17 F117 [V-doc]) is read literally by learners *(judgement)*.
- **Teach and prove:** picture match; Rhymes & tales items. Each entry carries: origin tag; folk-tale use (tortoise tales).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F117 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `tone-and-pitch-pcm`
*A2 · pronunciation*
- **Form:** high vs low on contrastive pairs (*sista* "sister" vs "nurse"; locative vs progressive *dey*) [V-doc AP17 F120, ex 17-213, 17-214]; pronoun emphasis by tone.
- **Use:** Telling apart the few contrastive pairs; pronoun emphasis.
- **Pitfalls:** zh-Hans over-tone every syllable (Naija tone is sparse, map contrast notes [V-doc]); en ignore pitch entirely *(judgement)*.
- **Teach and prove:** listening discrimination first; imitation with pitch trace; never blocks level-up. Scoring today: coarse F0 check on taught minimal pairs only (`phonology/pcm.md`). Pairs and families: kin vs job word; locative vs progressive marker; plain vs emphatic pronoun. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F120 [V]; W (two tones, contested) [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `stress-and-rhythm-pcm`
*A2 · pronunciation*
- **Form:** full unstressed vowels give an even rhythm; most English-origin items carry one underlying tone that phrasal stress turns into a contour (stressed H becomes HL, stressed L becomes LH), while African-origin items are tone-specified on every syllable and do not shift; a rare downstepped high also occurs [V AP17 F120 comment]. This is why tone is scored only on taught minimal pairs.
- **Use:** An even, full-vowel rhythm in every utterance.
- **Pitfalls:** en import English stress-timing and reduce vowels; pt-BR reduce final vowels (interim notes old §3, now `phonology/pcm.md` [V-doc]) *(judgement)*.
- **Teach and prove:** shadowing short clip lines. Scoring today: none automatic today; shadowing feedback is qualitative. Pairs and families: English-stress cognates vs Naija rhythm. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F120 comment [V]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `everyday-connectors`
*A2 · phrasing*
- **Form:** *and, but, or, because, so, den, also*; *abi* also as "or" (UD tags 24 of 48 *abi* as CCONJ cc [V computed UD]; reading [I], verify); *so* 1,087, *because* 332 [V computed UD].
- **Use:** joining simple sentences. Register limits: neutral.
- **Pitfalls:** *so* as a filler vs *so* as "therefore"; *abi* as "or" unverified [I] *(judgement)*.
- **Teach and prove:** join two clauses; listening for *so* as filler vs result.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); abi 'or' reading [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `invitations-and-arrangements`
*A2 · phrasing*
- **Form:** *go* + VERB with a final rise; *make we* + VERB; refusals with *no fit* + VERB + reason.
- **Use:** invite, accept, decline, fix time and place. Register limits: declining elders needs a softer route (verify [I]).
- **Pitfalls:** Declining an elder bluntly with *no fit* (softer route to verify [I]); the final rise on *go* + VERB missed *(judgement)*.
- **Teach and prove:** chat role-play as a typed Text scene (SceneJudge target: arrangement fixed with time and place).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `online-transactions`
*A2 · phrasing*
- **Form:** *don* + *send* + amount; checking status with *don* + VERB.
- **Use:** ordering and paying online, transfers. Register limits: forms and receipts stay English.
- **Pitfalls:** Learners translate English receipt wording into invented Naija *(judgement)*.
- **Teach and prove:** chat with a seller; read an English receipt and relay it.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `relaying-the-main-point`
*A2 · phrasing*
- **Form:** *dem sey* + gist (prerequisite `complement-sey`, now A2); *wetin* + reporting verb as the lead-in.
- **Use:** pass on the gist of an English notice, a voice note or an announcement. Register limits: informal.
- **Pitfalls:** Learners relay word for word instead of the gist; *sey* dropped after reporting verbs *(judgement)*.
- **Teach and prove:** mediation item: type the gist (Text-scene target: key points kept).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `group-task-language`
*A2 · phrasing*
- **Form:** *make we* + VERB; *wetin* + *you* + *tink*.
- **Use:** a simple shared task. Register limits: peers; with elders, ask rather than propose *(judgement)*.
- **Pitfalls:** Proposing directly to elders instead of asking *(judgement)*.
- **Teach and prove:** group-planning scenario with Kiri.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `polite-requests`
*A2 · register*
- **Form:** *abeg* + request; *you fit* + VERB; *please*.
- **Use:** asking politely and for permission. Register limits: *abeg* is polite among equals but not deference to elders (verify [I]).
- **Pitfalls:** *abeg* is polite among equals but not deference to elders (to verify [I]); en natives translate "could you possibly" literally *(judgement)*.
- **Teach and prove:** choose the request form by pictured listener.
- **Sources:** Map row source: [I] (verify); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `informal-messages`
*A2 · register*
- **Form:** free spelling, abbreviations, English mixing, emoji.
- **Use:** chat and social media. Register limits: chat spelling is never marked wrong; formal messages go to English or `formal-register`.
- **Pitfalls:** Learners correct native chat spelling or think mixing with English is an error *(judgement)*.
- **Teach and prove:** read and answer chat threads; grader normalises spelling.
- **Sources:** Map row source: [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `respect-and-address-terms`
*A2 · register*
- **Form:** *oga, madam, sir, aunty, uncle, mama, baba, bros, sisi*; *madam* 19 [V computed UD].
- **Use:** addressing bosses, elders, strangers and peers. Register limits: respect from titles, kin terms and greeting form, not pronouns [V-doc AP17 F18]; hi natives drop the *aap* reflex.
- **Pitfalls:** hi natives look for a polite pronoun (*aap*): Naija pronouns carry no politeness (AP17 F18 [V-doc]); bare names to elders *(judgement)*.
- **Teach and prove:** pick the address term per picture (recognition); recall: type the term for a pictured person; productive: address an elder in a Text scene (SceneJudge target: no bare name to an elder).
- **Sources:** Map row source: AP17 F18 [V]; titles [I]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

## B1

### `relative-clauses-wey`
*B1 · grammar*
- **Form:** NOUN + *wey* + CLAUSE, followed either directly by the verb or marker or by a resumptive pronoun; both are accepted and neither is marked [V AP17 F92: resumptive 90% in the Port Harcourt lect, ex 17-157 and 17-158]; *wey* 1,359; next token PRON 645 vs AUX/VERB 541 [V computed UD] (not every PRON is resumptive).
- **Use:** who, which, that for all nouns.
- **Pitfalls:** en and fr insert *who/qui*; learners think the gap is wrong or that the resumptive pronoun is an error (both are accepted).
- **Teach and prove:** combine two clauses; listening: what *wey* refers to.
- **Sources:** Map row source: AP17 F92 (resumptive 90%, gap 10% in the Port Harcourt lect), F93, F94 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `focus-na-cleft`
*B1 · grammar*
- **Form:** *na* + FOCUS (+ *wey* + CLAUSE); *na im/naim*, *na so* [V-doc AP17 F104]; *na so* 183, *naim* 139 [V computed UD].
- **Use:** contrast and emphasis; "that's the one / that's how".
- **Pitfalls:** learners confuse focus *na* with copula *na*; fr natives map to *c'est … qui* well.
- **Teach and prove:** answer "who did it" with focus; listening for the focused element.
- **Sources:** Map row source: AP17 F104 [V]; UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `reported-speech-pcm`
*B1 · grammar*
- **Form:** *sey* for statements, *if* for yes/no questions, *make* for commands; hearsay *dem sey*.
- **Use:** relaying talk; markers from the speaker's viewpoint (backshift rules [I], verify).
- **Pitfalls:** es/fr/pt-BR backshift tense by habit.
- **Teach and prove:** relay a voice note's three sentence types.
- **Sources:** Map row source: AP17 F95, F98 [V]; backshift [I] (verify); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `irrealis-for-conditional`
*B1 · grammar*
- **Form:** *for* + VERB, often *for* + *bin*/*don* [V-doc AP17 F44 comment, ex 17-65, 17-73].
- **Use:** "would have, should have" (everyday readings to verify [I]).
- **Pitfalls:** read as preposition *for*.
- **Teach and prove:** regret and missed-chance clips (recognition first); recall: type *for* + VERB for a "should have" prompt; productive: one typed regret turn in a Text scene.
- **Sources:** Map row source: AP17 F44 comment, ex 17-65, 17-73 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `if-clauses-pcm`
*B1 · grammar*
- **Form:** *if* / *if to say* + CLAUSE, result with *go* or *for*; *if* 630 [V computed UD].
- **Use:** real and unreal conditions (rule [I], verify).
- **Pitfalls:** learners add English *would*.
- **Teach and prove:** complete conditional frames; listening real vs unreal.
- **Sources:** Map row source: UD [V computed]; rule [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `causative-make`
*B1 · grammar*
- **Form:** *make* + PERSON + VERB; *wetin make* "why" (readings [I], verify).
- **Use:** causing, letting.
- **Pitfalls:** confused with `make-subjunctive`.
- **Teach and prove:** contrast pair cards (cause vs wish) for recognition; recall: type *make* + PERSON + VERB; productive: one typed "it made me ..." turn. Readings to check against Faraclas 1996; [I] until then.
- **Sources:** Map row source: [I] (verify); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `passive-dem-impersonal`
*B1 · grammar*
- **Form:** impersonal *dem* + VERB + *am*; patient as subject with a plain verb [V-doc AP17 F90].
- **Use:** news headlines and reports.
- **Pitfalls:** en/es/fr look for a passive form and misread *dem* as specific people.
- **Teach and prove:** headline reading (BBC-style); rewrite English passive into impersonal *dem*.
- **Sources:** Map row source: AP17 F90 (no passive construction) [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `reduplication-pcm`
*B1 · grammar*
- **Form:** doubled word for intensity, plurality, distribution, new word class [V-doc AP17 F26, F34]; *small small* 31 [V computed UD].
- **Use:** "gradually", "each", "very".
- **Pitfalls:** zh-Hans/hi natives transfer well; en read it as baby talk.
- **Teach and prove:** match doubled form to meaning (recognition); recall: type the doubled form for a "little by little" prompt; productive: one distributive or intensive use in a typed answer.
- **Sources:** Map row source: AP17 F26, F34 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `take-instrument-chains`
*B1 · grammar*
- **Form:** *take* + OBJ + VERB for instrument or moved object; *with* alternative; *follow* + PERSON + VERB is the comitative counterpart [V-doc AP17 F69, F85; V AP17 F70 comment]; *take* 316 [V computed UD].
- **Use:** "with" and "bring/put X" chains.
- **Pitfalls:** zh-Hans 把/用 transfer well; en insert *with* (accepted).
- **Teach and prove:** describe a cooking sequence with *take* chains.
- **Sources:** Map row source: AP17 F69, F70 (take instrumental vs follow comitative), F85 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `naim-sequencing`
*B1 · grammar*
- **Form:** *naim*, *den* in narrative; *naim* 139 [V computed UD].
- **Use:** turning point, "and that's when" (function [I]; check against published descriptions and UD deprels).
- **Pitfalls:** read as "name".
- **Teach and prove:** story clips: mark the turning point (recognition); recall: type *naim* at the turning point of a gapped story; productive: a typed three-event retelling with *naim*. Function [I], to check against Faraclas 1996 and UD.
- **Sources:** Map row source: UD [V computed]; function [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `work-and-study-vocab`
*B1 · vocabulary*
- **Form:** Scope: work, school, WAEC, JAMB, hustle, business. Size and band: ~60 items, B1 band (2,001–3,000).
- **Use:** Talking about school, exams, jobs and business.
- **Pitfalls:** Acronyms (WAEC, JAMB) need expansion for non-Nigerians; *hustle* has a positive Nigerian sense [I] *(judgement)*.
- **Teach and prove:** talk about your work or study. Each entry carries: acronym expansions; Nigerian sense.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `technology-internet-vocab`
*B1 · vocabulary*
- **Form:** Scope: phones, data, network, apps, posting, going viral. Size and band: ~40 items.
- **Use:** Phones, data, apps and posting.
- **Pitfalls:** Mostly English loans, so the risk is pronunciation and Nigerian senses (*network* for signal) [I] *(judgement)*.
- **Teach and prove:** troubleshoot-a-phone role-play. Each entry carries: English-loan flag (mostly recognition for en).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `housing-vocab`
*B1 · vocabulary*
- **Form:** Scope: rent, landlord, compound, land, building. Size and band: ~40 items.
- **Use:** Renting, landlords, building a house.
- **Pitfalls:** Rent practices (paid yearly) are unverified [I]; *compound* and *land* have Nigerian senses *(judgement)*.
- **Teach and prove:** complain to a landlord (with `complaints-and-problems`). Each entry carries: Nigerian sense (rent paid yearly etc. verify [I]).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `everyday-admin-vocab`
*B1 · vocabulary*
- **Form:** Scope: offices, IDs, forms, banks (English terms, Naija talk). Size and band: ~40 items.
- **Use:** Explaining English forms and offices in Naija.
- **Pitfalls:** The terms stay English; the trap is translating them into invented Naija words *(judgement)*.
- **Teach and prove:** explain an English form in Naija. Each entry carries: English term + Naija framing verbs.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `false-friends`
*B1 · vocabulary*
- **Form:** Scope: *hear* for any sense, *hand/leg*, *carry*, *tea*, *sister* "nurse" [V-doc AP17 F112, F115]. Size and band: ~40 items, keyed by native language.
- **Use:** Reading and listening where English-looking words mean something else.
- **Pitfalls:** *hear* for any sense (AP17 F115 [V-doc]), *hand* for hand and arm (F112 [V-doc]), *leg* for leg and foot ([I], map judgement call 20), *carry*, *tea*, *sister* "nurse"; every English-reading group falls into them, which is the point of the concept *(judgement)*.
- **Teach and prove:** trap items in reading and listening; counterweight to cognate inflation. Each entry carries: English meaning vs Naija range; per-native notes.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F112, F115 [V]; others [I] (verify); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `word-origins-pcm`
*B1 · vocabulary*
- **Form:** Scope: English, Portuguese (*pikin, sabi*), Yoruba, Igbo, Hausa, Edo, Efik sources [V-doc AP17 F109, F110]. Size and band: ~50 showcase items.
- **Use:** Explaining where words come from; bridges for pt-BR and es learners.
- **Pitfalls:** Etyma must be verified before display (*pikin*, *sabi* from Portuguese, AP17 F109, F110 [V-doc]); folk etymologies are a risk *(judgement)*.
- **Teach and prove:** origin quiz; pt-BR/es bridge (*saber*). Each entry carries: origin tag and etymon where verified.
- **Sources:** Map row source: AP17 F109, F110, contributing languages [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `culture-and-ceremony-vocab-pcm`
*B1 · vocabulary*
- **Form:** Scope: naming ceremonies, weddings (traditional and church), burials, parties and party cloth, church and mosque, village and hometown, titles; *church* 48, *village* 30 [V computed UD]. Size and band: ~60 items; terms such as owambe and aso-ebi to verify [I].
- **Use:** Describing ceremonies, church and mosque, the village and hometown.
- **Pitfalls:** Terms such as owambe and aso-ebi are unverified [I]; religious and ethnic sensitivity; learners over-generalise one region's customs *(judgement)*.
- **Teach and prove:** describe a ceremony from a clip; added 9 Dec 2026 (V4). Each entry carries: origin tag, region, religious context; sensitivity note.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); terms such as owambe and aso-ebi [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `connected-speech-pcm`
*B1 · pronunciation*
- **Form:** reduction and fusion of pronouns, markers, particles (*a* for *I*, *e* for *im*, *naim*).
- **Use:** Following normal-speed speech; reading fused spellings.
- **Pitfalls:** Learners do not recognise *a* for *I*, *e* for *im*, *naim* for *na im* *(judgement)*.
- **Teach and prove:** dictation of fast lines; shadowing. Scoring today: transcript-only; normaliser maps fused spellings. Pairs and families: full vs reduced pronoun; *na im* vs *naim*. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F17, F119 [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `continuum-pronunciation-pcm`
*B1 · pronunciation*
- **Form:** Naija vs English-leaning realisations of vowels, *th*, codas.
- **Use:** Hearing both realisations and choosing the Naija one when speaking Naija.
- **Pitfalls:** Learners think the English-leaning form is "more correct"; both are accepted *(judgement)*.
- **Teach and prove:** identify which way a speaker said it. Scoring today: both accepted; the card shows which was produced. Pairs and families: cognate pairs said both ways. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 language description [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `spoken-fillers`
*B1 · phrasing*
- **Form:** *ehn* (289), *as in* (42), *you know* (147), *abi*, *so* [V computed UD].
- **Use:** holding the floor. Register limits: informal speech; fewer in news.
- **Pitfalls:** Over-use of *ehn* and *as in* in writing; fillers read as content *(judgement)*.
- **Teach and prove:** spot fillers (recognition); recall: pick the filler that fits a pause; productive: one filler in a typed Text-scene turn (a recorded turn is practice only until the pcm recogniser is built).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); UD [V computed]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `idioms`
*B1 · phrasing*
- **Form:** none invented; each idiom shown with its source clip.
- **Use:** everyday idioms from real clips only. Register limits: flagged by register.
- **Pitfalls:** Literal reading; invented idioms are forbidden, so only clip-attested idioms are shown *(judgement)*.
- **Teach and prove:** meaning from clip context; no invented idioms anywhere.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `sequencing-a-story`
*B1 · phrasing*
- **Form:** *con*, *den*, *afta*, *naim*.
- **Use:** telling events in order. Register limits: neutral.
- **Pitfalls:** Learners use only *and then*; *con* read as "come" (`sequential-con`) *(judgement)*.
- **Teach and prove:** retell a skit's plot as a typed Text scene (SceneJudge target: the events in order with sequencers).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `expressing-opinion`
*B1 · phrasing*
- **Form:** *tink* + *sey* + CLAUSE; *wetin* + *you* + *tink* as the question frame.
- **Use:** give and ask opinions. Register limits: blunt opinions are common among peers [I].
- **Pitfalls:** *sey* dropped after *tink*; blunt opinions with elders [I] *(judgement)*.
- **Teach and prove:** opinion on a clip topic.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `cause-and-consequence`
*B1 · phrasing*
- **Form:** *because, so, na why, dat na why*.
- **Use:** explaining reasons and results. Register limits: neutral.
- **Pitfalls:** *na why* read as a question *(judgement)*.
- **Teach and prove:** explain why something happened in a clip.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `complaints-and-problems`
*B1 · phrasing*
- **Form:** *abeg* + problem; NOUN + *no dey* + VERB (negated habitual) for what is failing.
- **Use:** explaining a *wahala*, complaining firmly but politely. Register limits: escalation to English with officials *(judgement)*.
- **Pitfalls:** Complaining too bluntly, or switching to English too early with peers *(judgement)*.
- **Teach and prove:** complaint role-play with Kiri.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `hopes-plans-ambitions`
*B1 · phrasing*
- **Form:** *wan* + VERB; *go* + VERB (*for* + VERB means "would/should have" and is not a plans frame). Prerequisites now `future-go`, `modals-wan-fit`.
- **Use:** plans and wishes, hustle and japa talk (japa usage verify [I]). Register limits: neutral; emigration talk can be sensitive.
- **Pitfalls:** Using *for* + VERB (would have, should have) as a plans frame (removed after review B11); japa usage unverified [I] *(judgement)*.
- **Teach and prove:** talk about next year's plans.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `online-comments-and-replies`
*B1 · phrasing*
- **Form:** reaction interjections, agreeing with *na so*, disagreeing softly.
- **Use:** comment threads. Register limits: play vs insult (C1 `yabis-and-banter`).
- **Pitfalls:** Reading banter as insult or insult as banter (`yabis-and-banter`) *(judgement)*.
- **Teach and prove:** reply to three real comments (attested, content-filtered).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `summarising-a-short-text`
*B1 · phrasing*
- **Form:** impersonal *dem*, *sey* reporting.
- **Use:** retelling an English news item in Naija, as BBC Pidgin does. Register limits: semi-formal news register.
- **Pitfalls:** Copying English passives instead of impersonal *dem* (`passive-dem-impersonal`) *(judgement)*.
- **Teach and prove:** mediation item graded on content and Naija grammar.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `checking-understanding`
*B1 · phrasing*
- **Form:** *abi*; *get* with a final rise; *wetin* + *talk* for 'say again'.
- **Use:** checking, confirming, asking for repetition. Register limits: the *wetin* + *talk* repair can sound abrupt to elders (verify [I]).
- **Pitfalls:** The *wetin* + *talk* repair can sound abrupt to elders (verify [I]) *(judgement)*.
- **Teach and prove:** repair scenarios.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `informal-go-between`
*B1 · phrasing*
- **Form:** *e sey*; *dey ask* + *if*.
- **Use:** relaying between a Naija speaker and an English or other-language speaker. Register limits: informal.
- **Pitfalls:** Relaying in English to the Naija speaker; losing who said what *(judgement)*.
- **Teach and prove:** three-way scenario with Kiri.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `interjections-and-clicks-pcm`
*B1 · phrasing*
- **Form:** interjection alone or + *o*.
- **Use:** reactions: *na wa, chai, haba, kai, ehen, A'a*, an alveolar click meaning "no" [V AP17 F108, ex 17-189], the teeth-suck for disapproval [V-doc AP17 F108]. Register limits: the teeth-suck and some interjections are rude to elders [I]; early R4 warning here, and the A2 feed carries a content-strength label on skits.
- **Pitfalls:** The teeth-suck and some interjections are rude to elders [I]; the alveolar click meaning "no" (AP17 F108, ex 17-189 [V-doc]) is missed by learners who do not expect clicks *(judgement)*.
- **Teach and prove:** match interjection to emotion; recognition of rudeness.
- **Sources:** Map row source: AP17 F108 [V]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `formal-register`
*B1 · register*
- **Form:** fewer particles, fuller forms, English loans.
- **Use:** formal settings mostly switch to Nigerian English; formal Naija in BBC Pidgin, radio news, campaigns, the Pidgin Bible. Register limits: official writing stays English.
- **Pitfalls:** Learners think formal Naija does not exist, or force particles into formal speech *(judgement)*.
- **Teach and prove:** classify clips as formal or informal Naija.
- **Sources:** Map row source: BBC [V]; W [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `continuum-shifting-pcm`
*B1 · register*
- **Form:** none; recognition of switch points.
- **Use:** natural switching to English and back. Register limits: English is never a mistake (map decision 3).
- **Pitfalls:** Treating English inside Naija as a mistake (map decision 3 [V-doc]) *(judgement)*.
- **Teach and prove:** mark switches in a clip and say what they signal.
- **Sources:** Map row source: W (acrolect and decreolisation) [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `regional-variety-recognition`
*B1 · register*
- **Form:** distinctive markers per region as labels (verify each [I]).
- **Use:** Warri/Sapele, Port Harcourt, Lagos, Eastern, Northern Naija. Register limits: all accepted in production.
- **Pitfalls:** Stereotyping regions; regional markers per region are unverified [I] *(judgement)*.
- **Teach and prove:** guess-the-region listening on two days. Recognition only (flag now in the map).
- **Sources:** Map row source: W (dialects) [V]; AP17 language description [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `local-language-insertions`
*B1 · register*
- **Form:** insertion + Naija frame.
- **Use:** Yoruba, Igbo, Hausa words inside Naija (*oya* 25, *wahala* 45, *jare* 2 [V computed UD]). Register limits: produce where a native would; regional colour.
- **Pitfalls:** Producing insertions where a native would not; wrong origin attributions [I] *(judgement)*.
- **Teach and prove:** identify origin; accept insertions in production.
- **Sources:** Map row source: UD [V computed]; origins [I] (verify each); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

## B2

### `predicate-cleft-pcm`
*B2 · grammar*
- **Form:** *na* + VERB (+ *wey*) + SUBJ + VERB copy [V-doc AP17 F105].
- **Use:** emphasis on the action itself.
- **Pitfalls:** learners drop the copy; en have no model.
- **Teach and prove:** recognise in skits; productive with a given verb.
- **Sources:** Map row source: AP17 F105 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `full-marker-system-pcm`
*B2 · grammar*
- **Form:** all combinations incl. *for* + *bin* + *don* + *dey*; post-verbal *finish* (92 [V computed UD]) [V-doc AP17 F44, F49].
- **Use:** complete time and aspect control.
- **Pitfalls:** order errors in long chains.
- **Teach and prove:** decode three-marker chains; produce two-marker chains.
- **Sources:** Map row source: AP17 F44, F49, ex 17-64, 17-65 [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `topic-and-dislocation-pcm`
*B2 · grammar*
- **Form:** TOPIC + resumptive pronoun + CLAUSE (left), CLAUSE + TOPIC (right) [V-doc AP17 F17; UD macrosyntax marks dislocation].
- **Use:** spoken argument and contrast.
- **Pitfalls:** fr natives transfer well; others treat it as a repetition error.
- **Teach and prove:** identify the topic in argument clips (recognition); recall: reorder cards into TOPIC + PRONOUN + CLAUSE; productive: one typed argument turn with a fronted topic.
- **Sources:** Map row source: AP17 F17 [V]; UD macrosyntax (dislocation marked) [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `deep-naija-recognition`
*B2 · grammar*
- **Form:** deep Delta forms: the completives *kpakpa* and *taya* (with *finish*) [V AP17 F100 comment], ideophone-rich speech, deeper sound forms. Not *kom*: AP17's *ko̱m* is the mainstream *con* of `sequential-con` [V AP17 F44, F52, ex 17-87]; its inchoative reading belongs to `aspect-nuance-pcm`. Recognition only.
- **Use:** Delta comedy and storytelling.
- **Pitfalls:** learners treat deep forms as errors or slang.
- **Teach and prove:** recognition items only; needs FE-21 exemption from "one productive use" [V-doc README].
- **Sources:** Map row source: AP17 language description, F100 [V]; kom = con [V AP17 F44, F52, ex 17-87]; APiCS 17 CLDF values and examples re-read by the resolver on 9 Dec 2026 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `reference-and-ellipsis-pcm`
*B2 · grammar*
- **Form:** resumptive *e*/*am*, *dat one*, *di one* + *wey*, *na so*, *so*, short answers, *too* vs *also*; *dat one* 134, *too* 137, *also* 32 [V computed UD].
- **Use:** tracking referents across turns (functions [I], verify).
- **Pitfalls:** over-explicit noun repetition; misreading *dat one* as a demonstrative only.
- **Teach and prove:** "who/what is meant" items over three-turn clips (recognition); recall: choose *dat one* / *di one* + *wey* / *na so* for a gap; productive: a typed reply that refers back without repeating the noun; added 9 Dec 2026 (G28).
- **Sources:** Map row source: UD [V computed]; functions [I] (verify); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `news-and-media-vocab`
*B2 · vocabulary*
- **Form:** Scope: news words as BBC Pidgin and Wazobia FM use them. Size and band: ~80 items, B2 band (3,001–4,500).
- **Use:** Following BBC News Pidgin and radio news.
- **Pitfalls:** BBC spelling (*govment*) vs English spelling; learners skip the Naija framing verbs *(judgement)*.
- **Teach and prove:** headline comprehension. Each entry carries: BBC spelling; English equivalent.
- **Sources:** Map row source: BBC [V]; CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `society-politics-vocab`
*B2 · vocabulary*
- **Form:** Scope: elections, states and zones, parties, security, community. Size and band: ~80 items.
- **Use:** Following and summarising political news.
- **Pitfalls:** Partisan framing; zone and state terms unfamiliar to outsiders *(judgement)*.
- **Teach and prove:** news summary items. Each entry carries: neutrality note (no partisan framing).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); BBC [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `business-and-economy-vocab`
*B2 · vocabulary*
- **Form:** Scope: prices, fuel, exchange rate, salaries, small business. Size and band: ~70 items.
- **Use:** Prices, fuel, exchange rate and small business.
- **Pitfalls:** Fast-dating figures; English loans with Nigerian senses [I] *(judgement)*.
- **Teach and prove:** discuss a price-rise clip (UD has a fuel-price recording [V README file list]). Each entry carries: loan flag.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `science-environment-vocab`
*B2 · vocabulary*
- **Form:** Scope: health campaigns, flooding, oil and the Delta, farming. Size and band: ~60 items.
- **Use:** Health campaigns, flooding, oil and farming.
- **Pitfalls:** Delta oil topics are sensitive; mostly English loans *(judgement)*.
- **Teach and prove:** campaign clip comprehension. Each entry carries: loan flag; sensitivity note for Delta oil topics.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `arts-culture-vocab`
*B2 · vocabulary*
- **Form:** Scope: Afrobeats, Afrobeat, highlife, fuji, Nollywood, skits, festivals. Size and band: ~60 items.
- **Use:** Talking about music, films and festivals.
- **Pitfalls:** Afrobeats vs Afrobeat (Fela's genre) are different things *(judgement)*; genre names are loans.
- **Teach and prove:** describe a song or film. Each entry carries: genre and era.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `word-building`
*B2 · vocabulary*
- **Form:** Scope: compounds, reduplication, suffixes (*wok/woka*), high-tone indefinite compounds [V SNO guide (wok, woka), ifra-nigeria.org, read 2026-12-09; V-doc AP17 F21, F26]. Size and band: ~40 patterns.
- **Use:** Understanding and forming agent nouns, compounds and indefinites.
- **Pitfalls:** High-tone indefinite compounds (*so̱mbo̱di*, AP17 F21 [V-doc]) lose their tone in English-like reading; suffix *-a* in *woka* is not English *-er* spelling (SNO [V-doc]) *(judgement)*.
- **Teach and prove:** derive agent nouns; recognise compounds. Each entry carries: pattern label and tone note.
- **Sources:** Map row source: SNO guide [V]; AP17 F21, F26 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `ideophones-pcm`
*B2 · vocabulary*
- **Form:** Scope: manner and intensity words (*kpatakpata, zawai* labels) [V-doc AP17]; *kpatakpata* 0 in UD [V computed UD]. Size and band: ~40 items; frequency from comedy clips, not UD.
- **Use:** Comedy, storytelling and intensity.
- **Pitfalls:** Ideophones are rare in the spoken corpus (*kpatakpata* 0 in UD [V computed UD]), so frequency lists under-rank them; tone on every syllable (AP17 F120 [V-doc]) *(judgement)*.
- **Teach and prove:** match ideophone to meaning; recognition first. Each entry carries: tone on every syllable; origin tag.
- **Sources:** Map row source: AP17 F26 comment, lexicon [V]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `afrobeats-and-street-lexicon`
*B2 · vocabulary*
- **Form:** Scope: Afrobeats, street-pop and skit words, attested only, content-filtered. Recognition only. Size and band: ~100 items, from feed lyrics counts (count only).
- **Use:** Understanding lyrics and skits. Recognition only.
- **Pitfalls:** Fast-dating, age-sensitive words; learners reuse them in the wrong register *(judgement)*.
- **Teach and prove:** recognition items only. Each entry carries: source clip, date, age rating.
- **Sources:** Map row source: [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `fast-speech-reductions-pcm`
*B2 · pronunciation*
- **Form:** what drops in fast overlapping talk and what never does (markers stay).
- **Use:** Skits, call-ins and vox pops at full speed.
- **Pitfalls:** Learners lose the markers in fast chains, though markers do not drop [I] *(judgement)*.
- **Teach and prove:** dictation of skit lines; gist under speed. Scoring today: transcript-only. Pairs and families: reduced vs full marker chains. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: AP17 F119 [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `argument-connectors`
*B2 · phrasing*
- **Form:** *first*, *again*, *because*, *so*, *na why*.
- **Use:** linking points. Register limits: semi-formal speech.
- **Pitfalls:** Translating English connectors word for word *(judgement)*.
- **Teach and prove:** structure a two-point case.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `concession-and-opposition`
*B2 · phrasing*
- **Form:** *even sef*, *still*, *sha*, *but*.
- **Use:** conceding and opposing. Register limits: neutral.
- **Pitfalls:** *sha* read as "anyway" only; *even sef* misplaced *(judgement)*.
- **Teach and prove:** concede then counter.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `facilitating-a-discussion`
*B2 · phrasing*
- **Form:** *wetin* + *you* + *tink*; NAME + *o*; *abi*.
- **Use:** inviting others in. Register limits: turn-giving to elders first [I].
- **Pitfalls:** Inviting juniors before elders [I] *(judgement)*.
- **Teach and prove:** group-discussion scenario.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `hedging-and-nuance`
*B2 · phrasing*
- **Form:** *e be like*, *fit*, *maybe*, *small* [V-doc AP17 F63].
- **Use:** softening claims. Register limits: neutral.
- **Pitfalls:** *fit* read only as "can", missing "may" (AP17 F63 [V-doc]) *(judgement)*.
- **Teach and prove:** rephrase a blunt claim.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F63 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `online-collaboration`
*B2 · phrasing*
- **Form:** task frames with *make we*, disagreement softeners.
- **Use:** working online with several people. Register limits: chat register.
- **Pitfalls:** Over-direct task orders in chat *(judgement)*.
- **Teach and prove:** shared-task chat.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `polite-disagreement`
*B2 · phrasing*
- **Form:** *no be* + CLAUSE as a softened denial; *abeg* + objection.
- **Use:** disagreeing without offence. Register limits: elders not contradicted directly [I].
- **Pitfalls:** Contradicting elders directly [I]; *no be* read as plain negation, not a softener *(judgement)*.
- **Teach and prove:** disagree in a role-play.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `reformulating`
*B2 · phrasing*
- **Form:** *as in* (42 [V computed UD]), *I mean*.
- **Use:** saying it another way. Register limits: neutral.
- **Pitfalls:** *as in* read as "for example" only *(judgement)*.
- **Teach and prove:** repair when Kiri does not understand.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `relaying-detailed-arguments`
*B2 · phrasing*
- **Form:** *sey*, *dem sey*, *add* + *sey*.
- **Use:** detailed English argument retold in Naija. Register limits: semi-formal.
- **Pitfalls:** Dropping the structure of the English argument *(judgement)*.
- **Teach and prove:** mediation graded on argument structure.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `structuring-an-argument`
*B2 · phrasing*
- **Form:** sequence words + focus *na*.
- **Use:** opening, developing, closing. Register limits: speech and comment register.
- **Pitfalls:** No signposting; focus *na* over-used *(judgement)*.
- **Teach and prove:** a typed argument (opening, two points, close) as a Text-scene target judged by SceneJudge; a spoken version is practice until the recogniser is built.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `verb-noun-collocations`
*B2 · phrasing*
- **Form:** VERB + NOUN by slot, attested pairs only.
- **Use:** frequent pairings with *take, make, carry, give, put*. Register limits: neutral.
- **Pitfalls:** English collocations transferred (*do* where Naija uses *make* or *carry*); only corpus-attested pairs are taught *(judgement)*.
- **Teach and prove:** collocation matching from corpus pairs.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `professional-writing-register`
*B2 · register*
- **Form:** written Naija conventions.
- **Use:** professional writing (mostly English) and Naija in BBC Pidgin, advertising, campaigns. Register limits: contracts and official writing stay English.
- **Pitfalls:** Writing contracts or official text in Naija *(judgement)*.
- **Teach and prove:** classify texts; write a short notice in Naija.
- **Sources:** Map row source: BBC [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `naija-in-media-and-politics`
*B2 · register*
- **Form:** none.
- **Use:** BBC Pidgin (since 2017), Wazobia FM, adverts, campaign speech. Register limits: neutrality in political content.
- **Pitfalls:** Partisan framing; treating BBC Pidgin style as the only correct Naija *(judgement)*.
- **Teach and prove:** compare a news item in Naija and English.
- **Sources:** Map row source: W (BBC News Pidgin 2017) [V]; BBC [V]; Wazobia FM site [V reachable]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `code-switching-for-effect`
*B2 · register*
- **Form:** switch points.
- **Use:** switching for emphasis, humour, authority, closeness. Register limits: never graded as error.
- **Pitfalls:** Marking switches as errors, or switching where it signals distance *(judgement)*.
- **Teach and prove:** explain why a speaker switched in a clip.
- **Sources:** Map row source: [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

## C1

### `aspect-nuance-pcm`
*C1 · grammar*
- **Form:** inchoative *dey*/*don*, aspect inside verb chains, factative default [V-doc AP17 F51–F53].
- **Use:** fine aspect control in narration.
- **Pitfalls:** over-marking where the bare verb is natural.
- **Teach and prove:** choose bare vs marked in narrative gaps (recognition); recall: type the right marker (or none) in a gap; productive: a typed narrative paragraph with inchoative *don* and *dey* (serves `cando.c1.grammar`).
- **Sources:** Map row source: AP17 F51, F52, F53 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `stance-particles-nuance`
*C1 · grammar*
- **Form:** *o, sha, ba, kwa, naw, sef, abi*; vocative *o* [V-doc AP17 F104, F107].
- **Use:** fine attitude distinctions.
- **Pitfalls:** mismatched stance (insistence where warmth was meant).
- **Teach and prove:** stance-matching with clip audio (recognition); recall: type the particle that gives the stated stance; productive: a Text-scene turn whose target is a stated stance (warmth vs insistence) (serves `cando.c1.grammar`).
- **Sources:** Map row source: AP17 F104, F107 [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `academic-lexicon`
*C1 · vocabulary*
- **Form:** Scope: academic and technical Naija (Naija Wikipedia, NLA writing). Size and band: ~150 items, C1 band (4,501–6,500).
- **Use:** Reading Naija Wikipedia and NLA writing.
- **Pitfalls:** SNO-like spellings (*pipul*, *chenj* [V-doc map FW2 counts]) look unfamiliar to BBC-spelling readers *(judgement)*.
- **Teach and prove:** read a Naija Wikipedia paragraph (licence CC BY-SA; quote with attribution). Each entry carries: SNO spelling (Wikipedia uses SNO-like spelling).
- **Sources:** Map row source: pcm Wikipedia (1,743 articles) [V]; [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `proverbs-and-references`
*C1 · vocabulary*
- **Form:** Scope: attested proverbs and references, many from Nigerian languages. Size and band: ~60 items.
- **Use:** Understanding proverbs in speech, sermons and skits.
- **Pitfalls:** Never invented; literal translation misses the intended meaning *(judgement)*.
- **Teach and prove:** meaning from context; never invented. Each entry carries: source, literal and intended meaning.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `synonym-precision`
*C1 · vocabulary*
- **Form:** Scope: *talk/yarn/tok*, *know/sabi*; *talk* 333, *yarn* 66, *know* 414, *sabi* 53 [V computed UD]. Size and band: ~50 sets.
- **Use:** Choosing the right near-synonym for register and effect.
- **Pitfalls:** *talk/yarn/tok*, *know/sabi*: learners treat them as free variants; register differences unverified [I] *(judgement)*.
- **Teach and prove:** choose the word for a context. Each entry carries: register and connotation.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `lagos-street-slang`
*C1 · vocabulary*
- **Form:** Scope: fast-changing Lagos slang, attested only. Recognition only. Size and band: rolling list, dated.
- **Use:** Understanding fast-changing slang. Recognition only.
- **Pitfalls:** Dates quickly; age-sensitive; learners reuse it out of place *(judgement)*.
- **Teach and prove:** recognition only. Each entry carries: first-seen date, source, age rating.
- **Sources:** Map row source: [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `expressive-intonation`
*C1 · pronunciation*
- **Form:** pitch and stress for emphasis, irony, emotion over lexical pitch.
- **Use:** Emphasis, irony and emotion in talk and skits.
- **Pitfalls:** Learners read an ironic contour literally; expressive pitch is layered on lexical pitch [I] *(judgement)*.
- **Teach and prove:** identify attitude from audio. Scoring today: qualitative; no automatic score. Pairs and families: same words, different attitudes. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP17 F120 [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `sung-and-chanted-naija`
*C1 · pronunciation*
- **Form:** melody overriding word pitch and length.
- **Use:** Understanding lyrics. Recognition only.
- **Pitfalls:** Melody overrides word pitch and length, so taught tone cues fail in songs *(judgement)*.
- **Teach and prove:** song-card comprehension on two days. Recognition only (flag now in the map). Scoring today: none; listening only. Pairs and families: spoken vs sung lines (lyrics count-only, copyright). Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `debate-and-persuasion`
*C1 · phrasing*
- **Form:** focus, concession, rhetorical *abi*.
- **Use:** persuading at length. Register limits: heated debate norms (verify [I]).
- **Pitfalls:** Heated debate norms unverified [I]; overuse of rhetorical *abi* *(judgement)*.
- **Teach and prove:** a typed debate turn with Kiri in a Text scene (SceneJudge target: a claim, a concession, a rebuttal); live voice is practice until the recogniser is built.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `explaining-cultural-references`
*C1 · phrasing*
- **Form:** *na* + definition frames.
- **Use:** explaining Nigerian references to outsiders without caricature. Register limits: respectful.
- **Pitfalls:** Caricature and over-generalising one region *(judgement)*.
- **Teach and prove:** mediation item.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `idiomatic-fluency`
*C1 · phrasing*
- **Form:** attested idioms only.
- **Use:** idioms in real time. Register limits: by idiom.
- **Pitfalls:** Forcing idioms where they do not fit *(judgement)*.
- **Teach and prove:** idioms in spontaneous replies.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `irony-and-understatement`
*C1 · phrasing*
- **Form:** none.
- **Use:** irony in skits and talk. Register limits: irony with elders risky [I].
- **Pitfalls:** Irony with elders is risky [I]; literal reading of skit irony *(judgement)*.
- **Teach and prove:** spot irony in clips.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `steering-a-discussion`
*C1 · phrasing*
- **Form:** topic-shifters, *make we*.
- **Use:** guiding a group. Register limits: seniority norms [I].
- **Pitfalls:** Ignoring seniority norms [I] *(judgement)*.
- **Teach and prove:** chair a scenario.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `storytelling-and-anecdote`
*C1 · phrasing*
- **Form:** *con*, *naim*, ideophones, audience particles.
- **Use:** telling a story the Naija way. Register limits: informal performance.
- **Pitfalls:** Flat sequencing without *con* and *naim*; ideophones used without tone *(judgement)*.
- **Teach and prove:** a typed anecdote in a Text scene, judged on sequencers (*con*, *naim*) and particles; a recorded version is practice only.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `synthesis-of-sources`
*C1 · phrasing*
- **Form:** reporting frames.
- **Use:** combining sources. Register limits: semi-formal.
- **Pitfalls:** Losing source attribution; copying English structure *(judgement)*.
- **Teach and prove:** two English sources into one Naija account.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `wordplay-and-humour`
*C1 · phrasing*
- **Form:** none.
- **Use:** jokes, puns, skit humour. Register limits: content filter.
- **Pitfalls:** Jokes that cross the content filter; puns that work only in English *(judgement)*.
- **Teach and prove:** explain a skit joke.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `written-cohesion`
*C1 · phrasing*
- **Form:** connectors and reference (B2 `reference-and-ellipsis-pcm`).
- **Use:** linking longer written Naija. Register limits: BBC-style written register.
- **Pitfalls:** Repeating nouns instead of using reference forms (`reference-and-ellipsis-pcm`) *(judgement)*.
- **Teach and prove:** write a short feature paragraph.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `yabis-and-banter`
*C1 · phrasing*
- **Form:** none invented.
- **Use:** teasing and roasting (term and norms verify [I]). Register limits: play vs real insult.
- **Pitfalls:** Taking play as real insult or escalating play into insult; term and norms to verify [I] *(judgement)*.
- **Teach and prove:** classify exchanges as play or insult.
- **Sources:** Map row source: [I] (verify term and norms); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `register-switching`
*C1 · register*
- **Form:** none.
- **Use:** moving between Naija, Nigerian English and insertions. Register limits: listener-driven.
- **Pitfalls:** Using one register for every listener *(judgement)*.
- **Teach and prove:** say the same thing to three listeners.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `online-tone-and-register`
*C1 · register*
- **Form:** particles and spelling as tone signals.
- **Use:** tone in comments and chats. Register limits: warmth vs anger cues.
- **Pitfalls:** Misreading spelling and particles as anger or warmth *(judgement)*.
- **Teach and prove:** rate the tone of comments.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `strong-language-awareness`
*C1 · register*
- **Form:** none shown beyond content-filter policy.
- **Use:** insults and swearing in skits and lyrics; recognised, never taught for use. Register limits: age-rated.
- **Pitfalls:** Reusing heard insults; under-estimating their strength. Never produced (recognition only) *(judgement)*.
- **Teach and prove:** strength-rating items on two days; nothing is ever produced. Recognition only (flag now in the map).
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `literary-and-journalistic-register`
*C1 · register*
- **Form:** none.
- **Use:** BBC Pidgin features, poetry, fiction (Sozaboy [I]), Nollywood scripts. Register limits: written registers.
- **Pitfalls:** Treating SNO prose spellings and English-leaning sentence structure as errors [I] *(judgement)*.
- **Teach and prove:** read short licensed extracts; one recognition item on written-register grammar (SNO prose spellings and English-leaning sentence structure) [I] (G30).
- **Sources:** Map row source: BBC [V]; Sozaboy [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `religious-register-pcm`
*C1 · register*
- **Form:** religious formulae by label (verify [I]).
- **Use:** sermons, prayers, the Pidgin Bible; *God* 289 [V computed UD]. Register limits: respectful; never parodied.
- **Pitfalls:** Parody of religious language; Bible text is excluded from ranking (frequency plan) *(judgement)*.
- **Teach and prove:** sermon clip comprehension; one recognition item on the grammar of the Pidgin Bible register (formulaic openings, English-leaning connectors) [I] (G30); Bible text excluded from ranking (`frequency/pcm.md`).
- **Sources:** Map row source: FW2 [V computed]; [I]; counts in this entry: UD_Naija-NSC train + dev, `text_orthographic` tier, counted 9 Dec 2026 [V computed UD]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

## C2

### `deep-naija-production`
*C2 · grammar*
- **Form:** deliberate deep Delta forms.
- **Use:** storytelling, closeness, effect, with control.
- **Pitfalls:** mixing deep forms inconsistently.
- **Teach and prove:** controlled retelling in a deep style as a typed Text scene. An AI rubric rating of deep forms is NOT mastery evidence yet: no rated reference data exist (open item). `cando.c2.grammar` is now also served by `self-repair-and-restructuring`, so C2 grammar does not depend on this concept.
- **Sources:** Map row source: AP17 [V]; (judgement); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `connotation-and-nuance`
*C2 · vocabulary*
- **Form:** Scope: social and emotional weight of words. Size and band: C2 band (6,501–9,000).
- **Use:** Choosing words for their social and emotional weight.
- **Pitfalls:** Connotations differ by region and generation [I] *(judgement)*.
- **Teach and prove:** choose the word by effect. Each entry carries: connotation notes.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `rare-and-literary-lexicon`
*C2 · vocabulary*
- **Form:** Scope: older and literary words, Fela lyrics, Sozaboy, Delta storytelling. Size and band: C2 band.
- **Use:** Reading Fela's lyrics, Sozaboy and Delta storytelling.
- **Pitfalls:** Older forms read as errors; source and date must be shown *(judgement)*.
- **Teach and prove:** recognition in texts. Each entry carries: source and date.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); [I]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `prosody-for-precision`
*C2 · pronunciation*
- **Form:** fine pitch and rhythm control.
- **Use:** Shifting focus and meaning by pitch and rhythm.
- **Pitfalls:** Over-marking focus with *na* where prosody alone would do [I] *(judgement)*.
- **Teach and prove:** shadowing with rubric. Scoring today: none automatic. Pairs and families: focus shifts by prosody. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `regional-accents`
*C2 · pronunciation*
- **Form:** all regional and diaspora accents; Cameroonian and Ghanaian Pidgin for recognition.
- **Use:** Following every regional and diaspora accent. Recognition only.
- **Pitfalls:** Learners stereotype accents; Cameroonian and Ghanaian Pidgin are related but distinct languages (APiCS 16, 18 [V-doc map]) *(judgement)*.
- **Teach and prove:** listening only, on two days. Recognition only (flag now in the map). Scoring today: recognition only. Pairs and families: region-identification sets. Full entry in `phonology/pcm.md`.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); AP languages 16, 18 [V exist]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `allusion-and-wordplay`
*C2 · phrasing*
- **Form:** none.
- **Use:** allusions to lyrics, skits, catch-phrases. Register limits: dated references flagged.
- **Pitfalls:** Dated references presented as current *(judgement)*.
- **Teach and prove:** explain an allusion.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `building-consensus`
*C2 · phrasing*
- **Form:** *make we*, summarising frames.
- **Use:** guiding to agreement. Register limits: seniority norms.
- **Pitfalls:** Ignoring seniority norms [I] *(judgement)*.
- **Teach and prove:** consensus scenario.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `explaining-how-a-text-works`
*C2 · phrasing*
- **Form:** analysis in Naija.
- **Use:** slant, register, irony in text, skit or lyric. Register limits: semi-formal.
- **Pitfalls:** Analysing in English instead of Naija *(judgement)*.
- **Teach and prove:** analyse a clip.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `fine-modification`
*C2 · phrasing*
- **Form:** hedges, particles.
- **Use:** precise shades of meaning. Register limits: neutral.
- **Pitfalls:** Stacking hedges and particles until meaning blurs *(judgement)*.
- **Teach and prove:** rewrite to shift nuance.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `genre-conventions`
*C2 · phrasing*
- **Form:** genre markers.
- **Use:** song, skit, sermon, news, column. Register limits: per genre.
- **Pitfalls:** Using news register in skit or song contexts *(judgement)*.
- **Teach and prove:** identify genre from a fragment.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `managing-online-friction`
*C2 · phrasing*
- **Form:** de-escalating frames.
- **Use:** hostility and misunderstanding online. Register limits: chat.
- **Pitfalls:** Escalating with insults or clicks in text *(judgement)*.
- **Teach and prove:** respond to hostile comment scenario.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `self-repair-and-restructuring`
*C2 · phrasing*
- **Form:** *as in*, restarts.
- **Use:** restructuring around a difficulty. Register limits: neutral.
- **Pitfalls:** Restarting in English instead of restructuring in Naija *(judgement)*.
- **Teach and prove:** spontaneous turn with forced repair.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `social-meaning-of-variation`
*C2 · register*
- **Form:** none.
- **Use:** what deep, middle and English-like speech say about the speaker. Register limits: avoid stereotyping.
- **Pitfalls:** Stereotyping speakers by depth or region *(judgement)*.
- **Teach and prove:** discuss clip speakers' choices.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); W [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `institutional-and-diplomatic-register`
*C2 · register*
- **Form:** public-communication frames.
- **Use:** institutional language (mostly English) and Naija equivalents. Register limits: formal.
- **Pitfalls:** Inventing Naija terms where institutions use English *(judgement)*.
- **Teach and prove:** render a public notice in Naija.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `cross-cultural-mediation`
*C2 · register*
- **Form:** explanation frames.
- **Use:** mediating between regions, diaspora and outsiders. Register limits: respectful.
- **Pitfalls:** Caricature; flattening regional differences *(judgement)*.
- **Teach and prove:** mediation scenario.
- **Sources:** Map row source: CEFR (`can-do.md` §1 [V-doc]); map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

### `language-status-and-standardisation`
*C2 · register*
- **Form:** none.
- **Use:** status debate, NLA orthography, Naija in education. Register limits: argued from several sides.
- **Pitfalls:** Arguing only one side; presenting SNO as the only correct spelling *(judgement)*.
- **Teach and prove:** balanced spoken or written argument. ---
- **Sources:** Map row source: W [V]; SNO guide [V]; map `docs/curriculum/pcm.md` and interim notes of 9 Dec 2026 [V-doc].

---

## Open questions and owner decisions

1. **README index row.** `docs/curriculum/README.md` still lists pcm as 48 | 34 | 35 | 26 | 23 | 16 |
   182; after the resolver pass it is 48 | 38 | 35 | 27 | 23 | 16 | 187. Session 8 may not edit that file;
   the resolver or session 7 should update it.
2. **New concepts' readings** (`quantifiers-pcm`, `place-words-on-top-pcm`,
   `time-words-and-duration-pcm`, `reference-and-ellipsis-pcm`, the equality forms in
   `comparative-pass`): counts are [V computed], readings and word orders are [I].
3. **`dey` vs `de`**: closed by the resolver. *de* is the subject pronoun "they" (PRON, 1,076 of
   1,104 nsubj [V computed UD]); two keys, decided by slot (`frequency/pcm.md`, Build, rule 2; map `pronouns-pcm`).
4. **`meh`**: closed. It is UD's spelling of *make* (AUX 136, SCONJ 37 [V computed UD]); folded.
5. **Habitual *kin*** reported for some varieties [I]: 0 tokens in UD train + dev [V computed];
   leave out unless a source confirms it.
6. **`strong-language-awareness` at C1** while skits expose learners from A2: keep, with warnings
   in `interjections-and-clicks-pcm` (B1), or add an earlier awareness concept.
7. **Common Voice licence** to re-check at the Mozilla Data Collective.
8. **UD test split**: closed. Downloaded on the second try; the map's new rows now carry
   full-treebank counts.
9. **Map judgement calls 1–13** (map §"Judgement calls to verify") remain open; no native speaker
   is available, so each needs a published source (Faraclas 1996, Deuber 2005, the BBC News Pidgin
   style guide) or a corpus test, or stays [I].
11. **Feed and Text-scene items** named in the blocks (typed slot fills, scene targets) must be
    built for every grammar concept before its level can be certified (§2 preamble).
12. **AI rubric for deep forms:** no rated reference data exist, so `deep-naija-production` has no
    proof route beyond a typed scene; whether it should count for level-up is an owner decision.
13. **Readings still [I]:** *abi* as "or", *leg* for leg and foot, the equality forms and *no
    reach* in `comparative-pass`, the position of *small*, place-word order, *don tay*, *now now*.
10. **FE-21 exemption** for the recognition-only grammar concept `deep-naija-recognition`.

Since the migration every item above that is not marked closed is an `owner` row in the
disagreement log of `reviews/pcm.md` and a numbered item in the map's "Judgement calls to verify".

---

## Sources

- UD_Naija-NSC: https://github.com/UniversalDependencies/UD_Naija-NSC; `LICENSE.txt` and
  `README.md` fetched via raw.githubusercontent.com on 9 December 2026 [V] (re-fetched by the
  resolver, HTTP 200, same wording); `pcm_nsc-ud-train.conllu` and `pcm_nsc-ud-dev.conllu`
  downloaded and counted the same day [V computed]; `pcm_nsc-ud-test.conllu` downloaded by the
  resolver (HTTP 200) [V computed].
- APiCS CLDF export (`values.csv`, `parameters.csv`, `codes.csv`, `examples.csv`):
  https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/, fetched by Reviewer A on
  9 December 2026; the resolver re-read the same files from the session copy that day [V]: F23, F41, F42, F44, F52, F70, F92, F100, F103, F108, F112, F113,
  F120; examples 17-8, 17-9, 17-73, 17-75, 17-78, 17-87, 17-99, 17-101, 17-103 to 17-106, 17-157,
  17-158, 17-184, 17-189, 17-260.
- `ios/Okiri/Services/MasteryRule.swift` (header comment, the mastery rule) [V-doc].
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README fetched
  9 December 2026) [V].
- Nigerian Pidgin ASR 1.0 dataset card:
  https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 (README fetched
  9 December 2026) [V].
- Common Voice language statistics: https://commonvoice.mozilla.org/api/v1/stats/languages
  (fetched 9 December 2026) [V].
- Leipzig Corpora Collection download page: https://wortschatz.uni-leipzig.de/en/download/ (anti-bot
  page only, 9 December 2026).
- Creative Commons BY-SA 4.0 legal code: http://creativecommons.org/licenses/by-sa/4.0/legalcode
  (clauses as read for `vocabulary-frequency-plan.md` §1.2) [V-doc].
- Okiri documents [V-doc]: `docs/curriculum/pcm.md` (map, incl. its APiCS 17, BBC, SNO, Wikipedia
  and FineWeb-2 sources), `docs/curriculum/can-do.md`, `docs/curriculum/README.md`,
  `docs/languages/pcm.md`, `docs/content-sources/by-language/african-creole.md` §5,
  `docs/vocabulary-frequency-plan.md` §1.
- Faraclas, N. 2013. Nigerian Pidgin structure dataset. APiCS Online, language 17,
  https://apics-online.info/contributions/17 [V-doc, read for the map on 8 December 2026].
- Evidence pass, 2026-12-09: Ofulue and Esizimetor, *Guide to Standard Naijá Orthography*,
  https://ifra-nigeria.org/research/former-projects/89-guide-to-standard-naija-orthography-an-nla-harmonized-writing-system-for-common-naija-publications ;
  Wikipedia, "Nigerian Pidgin", https://en.wikipedia.org/wiki/Nigerian_Pidgin [V].
